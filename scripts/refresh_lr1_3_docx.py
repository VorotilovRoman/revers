"""Regenerate LR1-3 DOCX from Markdown with embedded repository images.
Windows/Linux: python -m pip install python-docx Pillow
python scripts/refresh_lr1_3_docx.py [--publish]
Use --publish to commit and push only the three regenerated DOCX files.
"""
from __future__ import annotations
import argparse, html, io, math, os, re, subprocess, tempfile, zipfile
from pathlib import Path
from urllib.parse import quote, unquote
from xml.etree import ElementTree as ET
from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT, WD_CELL_VERTICAL_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.opc.constants import RELATIONSHIP_TYPE as RT
from docx.shared import Cm, Pt, RGBColor
from PIL import Image, ImageDraw, ImageFont, ImageOps

IMG = re.compile(r'!\[([^\]]*)\]\(([^)\n]+)\)|<img\b([^>]+)>')
INLINE = re.compile(r'\[([^\]\n]+)\]\(([^)\n]+)\)|\*\*([^*]+)\*\*|' + chr(96) + r'([^' + chr(96) + r']+)' + chr(96) + r'|\*([^*]+)\*')
BASE = 'https://github.com/VorotilovRoman/revers/blob/main/'

def attr(s, key):
    m = re.search(r'\b'+key+r'="([^"]*)"', s or '')
    return html.unescape(m[1]) if m else ''

def refs(s):
    return [(unquote(m[2] or attr(m[3], 'src')), m[1] or attr(m[3], 'alt')) for m in IMG.finditer(s)]

def clean(s):
    return html.unescape(re.sub(r'\\([_\[\]*\\])', r'\1', s))

def inline(p, text, bold=False, size=None):
    def run(s, b=False, i=False):
        r = p.add_run(clean(s)); r.bold = b or bold; r.italic = i
        if size: r.font.size = Pt(size)
    pos = 0
    for m in INLINE.finditer(text):
        run(text[pos:m.start()])
        if m[1] is not None:
            label, target = m[1], m[2]
            if target.startswith('#'): run(label)
            else:
                url = target if re.match(r'https?://', target) else BASE + quote(unquote(target), safe='/#')
                link = OxmlElement('w:hyperlink'); link.set(qn('r:id'), p.part.relate_to(url, RT.HYPERLINK, is_external=True))
                r = OxmlElement('w:r'); rp = OxmlElement('w:rPr'); c = OxmlElement('w:color'); c.set(qn('w:val'), '215E99'); rp.append(c)
                u = OxmlElement('w:u'); u.set(qn('w:val'), 'single'); rp.append(u); r.append(rp)
                t = OxmlElement('w:t'); t.text = clean(label); r.append(t); link.append(r); p._p.append(link)
        else: run(m[3] or m[4] or m[5], m[3] is not None, m[5] is not None)
        pos = m.end()
    run(text[pos:])

def font(size, bold=False):
    windir = Path(os.environ.get('WINDIR', 'C:/Windows')) / 'Fonts'
    names = [windir / ('arialbd.ttf' if bold else 'arial.ttf'), Path('/usr/share/fonts/truetype/liberation2') / ('LiberationSans-Bold.ttf' if bold else 'LiberationSans-Regular.ttf'), Path('/usr/share/fonts/truetype/dejavu') / ('DejaVuSans-Bold.ttf' if bold else 'DejaVuSans.ttf')]
    for name in names:
        if name.is_file(): return ImageFont.truetype(str(name), size)
    return ImageFont.truetype('DejaVuSans.ttf', size)

def svg_png(path):
    # Current LR3 charts contain simple SVG rectangles, lines, M/V/H paths and text.
    root = ET.parse(path).getroot(); scale = 2
    w, h = int(float(root.attrib['width'])), int(float(root.attrib['height']))
    im = Image.new('RGB', (w*scale, h*scale), 'white'); d = ImageDraw.Draw(im)
    def visit(el, inherited):
        a = {**inherited, **el.attrib}; tag = el.tag.split('}')[-1]
        def v(k, default=0): return float(a.get(k, default))*scale
        fill = a.get('fill', 'black'); stroke = a.get('stroke', '#000000')
        if tag == 'rect':
            d.rectangle((v('x'),v('y'),v('x')+v('width'),v('y')+v('height')),fill=None if fill=='none' else fill)
        elif tag == 'line': d.line((v('x1'),v('y1'),v('x2'),v('y2')),fill=stroke,width=max(1,round(v('stroke-width',1))))
        elif tag == 'path':
            m = re.fullmatch(r'M([\d.]+) ([\d.]+)V([\d.]+)H([\d.]+)', a['d'])
            if not m: raise ValueError(f'Unsupported SVG path in {path}')
            x,y,y2,x2 = [float(x)*scale for x in m.groups()]; d.line([(x,y),(x,y2),(x2,y2)],fill=stroke,width=max(1,round(v('stroke-width',1))))
        elif tag == 'text':
            anchor = {'middle':'ms','end':'rs'}.get(a.get('text-anchor'),'ls')
            d.text((v('x'),v('y')), ''.join(el.itertext()), fill=fill, font=font(round(v('font-size',14)),a.get('font-weight')=='bold'), anchor=anchor)
        elif tag not in {'svg','g','title','desc'}: raise ValueError(f'Unsupported SVG element {tag}: {path}')
        styles = {k:a[k] for k in ('fill','stroke','stroke-width','font-size','font-weight','text-anchor') if k in a}
        for child in el: visit(child, styles)
    visit(root,{})
    out=io.BytesIO(); im.save(out,format='PNG'); out.seek(0); return out, im.size

def picture_stream(path):
    if path.suffix.lower()=='.svg': return svg_png(path)
    with Image.open(path) as im:
        orientation=im.getexif().get(274,1)
        if orientation==1 and im.format in ('JPEG','PNG'): return str(path), im.size
        im=ImageOps.exif_transpose(im).convert('RGB'); out=io.BytesIO(); im.save(out,format='PNG'); out.seek(0); return out, im.size

def config(d):
    s=d.sections[0]; s.page_width=Cm(21); s.page_height=Cm(29.7)
    s.top_margin=s.bottom_margin=s.left_margin=s.right_margin=Cm(2)
    s.header_distance=s.footer_distance=Cm(0.9); s.different_first_page_header_footer=True
    for name in ('Normal','Caption','Heading 1','Heading 2','Heading 3'):
        st=d.styles[name]; st.font.name='Times New Roman'; st.font.color.rgb=RGBColor(0,0,0)
        st.font.size=Pt({'Normal':12,'Caption':10,'Heading 1':16,'Heading 2':14,'Heading 3':12}[name]); f=st.paragraph_format
        f.space_after=Pt(5); f.line_spacing=1.15; f.widow_control=True
        if name.startswith('Heading'): st.font.bold=True; f.keep_with_next=True; f.keep_together=True; f.space_before=Pt(10)
    d.styles['Normal'].paragraph_format.alignment=WD_ALIGN_PARAGRAPH.JUSTIFY
    p=s.footer.paragraphs[0]; p.alignment=WD_ALIGN_PARAGRAPH.CENTER
    fld=OxmlElement('w:fldSimple'); fld.set(qn('w:instr'),'PAGE'); p._p.append(fld)

def add_table(d, rows):
    if any(len(r)!=len(rows[0]) for r in rows): raise ValueError('Invalid Markdown table')
    n=len(rows[0]); t=d.add_table(rows=len(rows),cols=n); t.style='Table Grid'; t.alignment=WD_TABLE_ALIGNMENT.CENTER; t.autofit=False
    weights=[max(1,min(4.5,math.sqrt(sum(min(130,len(r[i])) for r in rows[1:])/max(1,len(rows)-1)/4))) for i in range(n)]
    widths=[Cm(17*w/sum(weights)) for w in weights]; sz=9 if n>=8 else 10
    for j,w in enumerate(widths): t.columns[j].width=w
    for i,row in enumerate(rows):
        trpr=t.rows[i]._tr.get_or_add_trPr(); trpr.append(OxmlElement('w:cantSplit'))
        if i==0: trpr.append(OxmlElement('w:tblHeader'))
        for j,v in enumerate(row):
            c=t.cell(i,j); c.width=widths[j]; c.vertical_alignment=WD_CELL_VERTICAL_ALIGNMENT.CENTER
            p=c.paragraphs[0]; p.paragraph_format.space_after=Pt(2); p.paragraph_format.space_before=Pt(2); p.paragraph_format.line_spacing=1.0
            p.alignment=WD_ALIGN_PARAGRAPH.CENTER if i==0 or re.fullmatch(r'[+\-−±\d., /%°]+',v) else WD_ALIGN_PARAGRAPH.LEFT
            inline(p,v,bold=i==0,size=sz)
            if i==0:
                sh=OxmlElement('w:shd'); sh.set(qn('w:fill'),'E7E6E6'); c._tc.get_or_add_tcPr().append(sh)
    d.add_paragraph().paragraph_format.space_after=Pt(0)

def build(root,n,target):
    source=root/f'ЛР{n}_Воротилов.md'; text=source.read_text(encoding='utf-8-sig'); lines=text.splitlines()
    expected=refs(text); d=Document(); config(d); d.core_properties.title=f'Лабораторная работа № {n}'; d.core_properties.author='Воротилов Р. Ю.; Метелкин Ю. Г.'
    start=next(i for i,x in enumerate(lines) if x.startswith('# ')); cover='\n'.join(lines[:start]); cover=re.sub(r'(?m)(\*\*«[^\n]*?)\s*\n([^\n]*?»\*\*)',r'\1 \2',cover)
    for s in cover.splitlines():
        if not s.strip(): continue
        s=s.strip().removeprefix('- '); p=d.add_paragraph(); p.alignment=WD_ALIGN_PARAGRAPH.RIGHT if re.match(r'Выполнили|Воротилов|Метелкин|Группа|Проверил|Дата',s) else WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.space_after=Pt(12); major=bool(re.search(r'ОТЧ[ЁЕ]Т|^\*\*«',s)); p.paragraph_format.space_before=Pt(14 if major else 50 if 'Москва' in s else 0)
        inline(p,s,bold=major,size=16 if major else 12)
    d.add_page_break(); count=0; tables=0
    def fig(path,caption):
        nonlocal count
        f=(root/path).resolve(); f.relative_to(root); stream,(w,h)=picture_stream(f)
        signed=path.startswith('Сканы отчетов/'); factor=min(16.8/w,(22 if signed else 16.5)/h)
        p=d.add_paragraph(); p.alignment=WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.keep_with_next=True; p.paragraph_format.space_before=Pt(6); p.paragraph_format.space_after=Pt(2)
        p.add_run().add_picture(stream,width=Cm(w*factor),height=Cm(h*factor)); cp=d.add_paragraph(style='Caption'); cp.alignment=WD_ALIGN_PARAGRAPH.CENTER; cp.paragraph_format.keep_together=True
        inline(cp,caption or Path(path).name); count+=1
    i=start
    while i<len(lines):
        s=lines[i].strip(); i+=1
        if not s or re.match(r'<a id=',s): continue
        if s=='<table>':
            j=i
            while j<len(lines) and lines[j].strip()!='</table>': j+=1
            block='\n'.join(lines[i:j]); cap=re.findall(r'<em>(.*?)</em>',block,re.S); im=refs(block)
            for k,(path,alt) in enumerate(im): fig(path,cap[k] if k<len(cap) else alt)
            i=j+1; continue
        if s.startswith('|'):
            block=[s]
            while i<len(lines) and lines[i].strip().startswith('|'): block.append(lines[i].strip()); i+=1
            add_table(d,[[x.strip() for x in row.split('|')[1:-1]] for k,row in enumerate(block) if k!=1]); tables+=1; continue
        im=refs(s)
        if im:
            for path,alt in im:
                j=i
                while j<len(lines) and not lines[j].strip(): j+=1
                cap=alt
                if j<len(lines) and (re.match(r'^(Рисунок|Фото|\*График)',lines[j]) or (alt and lines[j].strip().rstrip('.')==alt.rstrip('.'))): cap=lines[j].strip(); i=j+1
                fig(path,cap)
            continue
        h=re.match(r'^(#{1,3})\s+(.*)$',s)
        if h: p=d.add_paragraph(style='Heading '+str(len(h[1]))); inline(p,h[2]); continue
        p=d.add_paragraph(style='Caption' if re.match(r'^(Рисунок|\*Модель №)',s) else 'Normal'); inline(p,re.sub(r'^- ','• ',s))
        if re.fullmatch(r'\*\*[^*]+\*\*',s): p.paragraph_format.keep_with_next=True
    if count!=len(expected): raise RuntimeError(f'{source}: expected {len(expected)} images, inserted {count}')
    d.save(target)
    with zipfile.ZipFile(target) as z:
        bad=z.testzip()
        if bad: raise RuntimeError(f'DOCX CRC error: {bad}')
    check=Document(target)
    if len(check.inline_shapes)!=count or len(check.tables)!=tables: raise RuntimeError('DOCX verification failed')
    print(f'[OK] {target.name}: {tables} tables; {count} embedded images; {target.stat().st_size:,} bytes')

def git(root,*args):
    return subprocess.check_output(['git','-C',str(root),*args],text=True,encoding='utf-8').strip()

def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument('--root',type=Path,default=None); ap.add_argument('--publish',action='store_true'); a=ap.parse_args()
    root=(a.root or Path(__file__).resolve().parent.parent).resolve(); names=[f'ЛР{i}_Воротилов.docx' for i in (1,2,3)]
    if a.publish:
        if git(root,'branch','--show-current')!='main' or 'VorotilovRoman/revers' not in git(root,'remote','get-url','origin'): raise SystemExit('Wrong repository or branch')
        if git(root,'status','--porcelain'): raise SystemExit('Working tree must be clean before --publish; commit or stash your changes first')
    with tempfile.TemporaryDirectory(prefix='.lr_word_',dir=root) as tmp:
        out=Path(tmp)
        for i,name in enumerate(names,1): build(root,i,out/name)
        for name in names: os.replace(out/name,root/name)
    if a.publish:
        subprocess.run(['git','-C',str(root),'add','--',*names],check=True)
        subprocess.run(['git','-C',str(root),'commit','--only','-m','docs: regenerate LR1-3 Word reports from current Markdown','--',*names],check=True)
        subprocess.run(['git','-C',str(root),'push','origin','main'],check=True)
    print('[DONE] Three Word reports regenerated. Markdown and source images unchanged.')
if __name__=='__main__': main()
