"""Render the accepted LR5/LR6 Markdown reports as standalone Word documents.
Run from any directory. No changes to source reports, figures or CAD data.
Dependencies: python-docx, markdown-it-py, Pillow, PyMuPDF.
"""
from __future__ import annotations

import argparse
import hashlib
import io
import json
import re
import tempfile
import zipfile
from pathlib import Path
from urllib.parse import quote, unquote, urlsplit

from docx import Document
from docx.enum.table import WD_TABLE_ALIGNMENT, WD_CELL_VERTICAL_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.opc.constants import RELATIONSHIP_TYPE as RT
from docx.shared import Cm, Pt, RGBColor
from markdown_it import MarkdownIt
from PIL import Image
import fitz

ROOT = Path(__file__).resolve().parents[1]
FONT = 'Times New Roman'
REPO_URL = 'https://github.com/VorotilovRoman/revers/blob/main/'
REPORTS = {
    5: ('ЛР5_Воротилов_Метелкин.md', 'ЛР5_Воротилов_Метелкин_Итоговый_отчёт.docx', 3, 8),
    6: ('ЛР6_Воротилов_Метелкин.md', 'ЛР6_Воротилов_Метелкин_Итоговый_отчёт.docx', 10, 11),
}
# Keep existing LR5 table numbers (3 and 5) consistent with source references.
CAPTIONS = {
    5: ['Паспортная оценка и остатки подгонки', 'Цепочка фотограмметрических попыток',
        'Средние, размах R и выборочное СКО s по ручному обмеру и скану, мм',
        'Составляющие бюджета погрешности', 'Условные суммы трёх количественно оценённых составляющих, мм',
        'Чувствительность бюджета к выбору полос', 'Сводный протокол по методическим указаниям',
        'Первичные измерительные ряды'],
    6: ['Конфигурации учебной планки', 'Построение контрольной детали КД-01',
        'Проверка файлов обмена КД-01', 'Подписанные отклонения в индивидуальных сечениях',
        'Принятые номиналы и состав V5.5', 'Нативные испытания V5.5',
        'Контрольные объёмы центрального крепёжного узла', 'Двунаправленные отклонения поверхностей',
        'Доля выборочных точек в пределах порога', 'Локальная оценка отклонений по восьми зонам',
        'Сводный протокол бригады'],
}
PARSER = MarkdownIt('commonmark', {'html': False}).enable('table')


def xml(tag, **attrs):
    e = OxmlElement(tag)
    for k, v in attrs.items():
        e.set(qn(k.replace('_', ':')), str(v))
    return e


def setup(doc):
    sec = doc.sections[0]
    sec.page_width, sec.page_height = Cm(21), Cm(29.7)
    sec.left_margin, sec.right_margin = Cm(2.5), Cm(1.5)
    sec.top_margin = sec.bottom_margin = Cm(2)
    sec.footer_distance = Cm(0.8)
    sec.different_first_page_header_footer = True
    for name in ['Normal', 'Title', 'Heading 1', 'Heading 2', 'Caption', 'List Bullet', 'List Number']:
        style = doc.styles[name]
        style.font.name, style.font.size = FONT, Pt(14)
        style.font.color.rgb = RGBColor(0, 0, 0)
        rf = style._element.get_or_add_rPr().rFonts
        for key in ('asciiTheme', 'hAnsiTheme', 'eastAsiaTheme', 'cstheme', 'csTheme'):
            rf.attrib.pop(qn('w:'+key), None)
        for key in ('ascii', 'hAnsi', 'eastAsia', 'cs'):
            rf.set(qn('w:'+key), FONT)
    normal = doc.styles['Normal'].paragraph_format
    normal.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
    normal.first_line_indent = Cm(1.25)
    normal.line_spacing = 1.5
    normal.space_after = Pt(3)
    normal.widow_control = True
    for name, size in [('Heading 1', 14), ('Heading 2', 13)]:
        s = doc.styles[name]
        s.font.bold, s.font.size = True, Pt(size)
        p = s.paragraph_format
        p.alignment = WD_ALIGN_PARAGRAPH.LEFT
        p.first_line_indent = Cm(0)
        p.space_before, p.space_after = Pt(9), Pt(5)
        p.keep_with_next = p.keep_together = True
        p.line_spacing = 1.15
    cap = doc.styles['Caption']
    cap.font.size, cap.font.italic = Pt(11), False
    p = cap.paragraph_format
    p.first_line_indent = Cm(0)
    p.space_before, p.space_after = Pt(4), Pt(6)
    p.line_spacing = 1.0
    p.keep_together = True
    footer = sec.footer.paragraphs[0]
    footer.alignment = WD_ALIGN_PARAGRAPH.CENTER
    footer.paragraph_format.first_line_indent = Cm(0)
    field = xml('w:fldSimple', w_instr='PAGE')
    r = xml('w:r')
    t = xml('w:t'); t.text = '2'; r.append(t); field.append(r)
    footer._p.append(field)


def link(p, title, dest):
    parsed = urlsplit(dest)
    if parsed.scheme not in ('http', 'https'):
        dest = REPO_URL + quote(unquote(dest), safe='/#')
    h = xml('w:hyperlink', r_id=p.part.relate_to(dest, RT.HYPERLINK, is_external=True))
    r = xml('w:r'); rp = xml('w:rPr')
    rp.append(xml('w:color', w_val='222222')); rp.append(xml('w:u', w_val='single'))
    r.append(rp); t = xml('w:t'); t.text = title; r.append(t); h.append(r); p._p.append(h)


def inline(p, text):
    tokens = PARSER.parseInline(text)[0].children or []
    bold = italic = False
    i = 0
    while i < len(tokens):
        t = tokens[i]; typ = t.type
        if typ == 'strong_open': bold = True
        elif typ == 'strong_close': bold = False
        elif typ == 'em_open': italic = True
        elif typ == 'em_close': italic = False
        elif typ == 'link_open':
            j = i + 1
            while j < len(tokens) and tokens[j].type != 'link_close': j += 1
            if j == len(tokens): raise ValueError('Unclosed link')
            link(p, ''.join(x.content for x in tokens[i+1:j]), t.attrGet('href'))
            i = j
        elif typ in ('text', 'code_inline', 'softbreak', 'hardbreak'):
            r = p.add_run(' ' if typ == 'softbreak' else '\n' if typ == 'hardbreak' else t.content)
            r.bold, r.italic = bold, italic
            if typ == 'code_inline': r.font.name = 'Consolas'; r.font.size = Pt(11)
        else:
            raise ValueError(f'Unsupported inline token {typ}: {text[:100]}')
        i += 1


def image_path(root, target):
    path = (root / unquote(target)).resolve()
    if not path.is_relative_to(root.resolve()) or not path.is_file():
        raise FileNotFoundError(f'Missing/local image required: {target}')
    return path


def image_bytes(path):
    if path.suffix.lower() == '.svg':
        with fitz.open(stream=path.read_bytes(), filetype='svg') as svg:
            if len(svg) != 1: raise ValueError(f'Expected one SVG page: {path}')
            raw = svg[0].get_pixmap(matrix=fitz.Matrix(2.5, 2.5), alpha=False).tobytes('png')
        return raw
    return path.read_bytes()


def picture(doc, root, target, alt, logo=False):
    path = image_path(root, target)
    raw = image_bytes(path)
    with Image.open(io.BytesIO(raw)) as im:
        w, h = im.size
    width = min(2.8 if logo else 16.9, (2.1 if logo else 12.3)*w/h)
    p = doc.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.first_line_indent = Cm(0)
    p.paragraph_format.line_spacing = 1
    p.paragraph_format.space_before = Pt(4)
    p.paragraph_format.space_after = Pt(2)
    p.paragraph_format.keep_with_next = not logo
    pic = p.add_run().add_picture(io.BytesIO(raw), width=Cm(width))
    pic._inline.docPr.set('descr', alt)
    return {'path': target, 'sha256': hashlib.sha256(path.read_bytes()).hexdigest(), 'pixels': [w, h]}


def caption(doc, text, table=False):
    p = doc.add_paragraph(style='Caption')
    p.alignment = WD_ALIGN_PARAGRAPH.LEFT if table else WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.keep_with_next = table
    inline(p, text.strip('*'))
    return p


def table(doc, lines, number, lab):
    data = [x.strip().strip('|').split('|') for x in lines]
    head = [x.strip() for x in data[0]]
    rows = [head] + [[x.strip() for x in r] for r in data[2:]]
    n = len(head)
    if len(data)<3 or any(len(r)!=n for r in rows):
        raise ValueError(f'Invalid Markdown table {number}')
    cap_text = f'Таблица {number} — {CAPTIONS[lab][number-1]}'
    if lab == 6 and number == 10:
        # Short headers preserve the complete data without splitting long words.
        rows[0] = ['Зона', 'n', 'RMS S→C, мм', 'P95 S→C, мм', '≤1 мм, %',
                   'RMS C→S, мм', 'P95 C→S, мм', 'Вклад, %']
        cap_text += ' (S — скан, C — CAD; вклад — доля суммы квадратов S→C)'
    caption(doc, cap_text, table=True)
    t = doc.add_table(rows=len(rows), cols=n)
    t.style = 'Table Grid'; t.alignment = WD_TABLE_ALIGNMENT.CENTER; t.autofit = False
    # Allocate width to the label/prose columns and keep numeric columns readable.
    weights = [max(1.0, min(3.8, (max(len(r[k]) for r in rows)/12)**0.55)) for k in range(n)]
    if lab == 6 and number == 10:
        weights = [2.6, .85, 1.15, 1.15, 1.05, 1.15, 1.15, 1.05]
    widths = [17*weight/sum(weights) for weight in weights]
    for col, width in zip(t.columns, widths): col.width = Cm(width)
    for ri, row in enumerate(t.rows):
        row._tr.get_or_add_trPr().append(xml('w:cantSplit'))
        if ri == 0: row._tr.get_or_add_trPr().append(xml('w:tblHeader'))
        for ci, cell in enumerate(row.cells):
            cell.width = Cm(widths[ci]); cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
            p = cell.paragraphs[0]; p.paragraph_format.first_line_indent = Cm(0)
            p.paragraph_format.line_spacing = 1.0
            p.paragraph_format.space_before = p.paragraph_format.space_after = Pt(3)
            p.alignment = WD_ALIGN_PARAGRAPH.LEFT if ci == 0 else WD_ALIGN_PARAGRAPH.CENTER
            if ri and len(rows[ri][ci]) > 38: p.alignment = WD_ALIGN_PARAGRAPH.LEFT
            inline(p, rows[ri][ci])
            if ri == 0:
                cell._tc.get_or_add_tcPr().append(xml('w:shd', w_fill='EEEEEE'))
            for run in p.runs:
                run.font.size = Pt(10 if n>=7 else 11 if n>=4 else 12)
                if ri == 0: run.bold = True
            # Keep the header with the first data row only; allow table pagination.
            p.paragraph_format.keep_with_next = (ri==0)
    return len(rows)


IMAGE = re.compile(r'^!\[(.*?)\]\((.+)\)$')


def title_page(doc, root, lines):
    images = []
    nonempty = [x.strip() for x in lines if x.strip()]
    for idx, line in enumerate(nonempty):
        match = IMAGE.fullmatch(line)
        if match:
            images.append(picture(doc, root, match[2], match[1], logo=True)); continue
        p = doc.add_paragraph(); p.paragraph_format.first_line_indent = Cm(0)
        p.paragraph_format.line_spacing = 1.1
        p.paragraph_format.space_after = Pt(5)
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        text = line.lstrip('# ')
        run = p.add_run(text)
        if line.startswith('# '):
            p.paragraph_format.space_before = Pt(32); run.font.size = Pt(18); run.bold = True
        elif text.startswith('«') and idx > 5:
            run.bold = True; run.font.size = Pt(15)
        elif text.startswith('Выполнили:'):
            p.paragraph_format.space_before = Pt(32); p.alignment = WD_ALIGN_PARAGRAPH.RIGHT
        elif text.startswith(('Студенты', 'Группы', 'Воротилов', 'Метелкин')):
            p.alignment = WD_ALIGN_PARAGRAPH.RIGHT
        elif text.startswith('Москва'):
            # Keep the city/year on the first-page footer, not among authors.
            p._element.getparent().remove(p._element)
            footer = doc.sections[0].first_page_footer.paragraphs[0]
            footer.alignment = WD_ALIGN_PARAGRAPH.CENTER
            footer.paragraph_format.first_line_indent = Cm(0)
            footer.add_run(text).font.size = Pt(13)
        elif text.startswith('МИНИСТЕРСТВО'):
            run.font.size = Pt(12); run.bold = True
        else:
            run.font.size = Pt(13)
    doc.add_page_break()
    return images


def build(root, lab, output, strict=True):
    source, _, exp_images, exp_tables = REPORTS[lab]
    raw = (root/source).read_bytes()
    lines = raw.decode('utf-8-sig').splitlines()
    start = next(i for i,l in enumerate(lines) if l.startswith('## 1.'))
    doc = Document(); setup(doc)
    doc.core_properties.title = f'Отчёт по лабораторной работе №{lab}'
    doc.core_properties.author = 'Воротилов Роман Юрьевич; Метелкин Юрий Геннадьевич'
    doc.core_properties.subject = 'Реверс-инжиниринг'
    images = title_page(doc, root, lines[:start]); num = 0; i = start
    while i < len(lines):
        l = lines[i].strip()
        if not l: i += 1; continue
        if l == '---':
            # The final LR5 source-editor note is not report content.
            if lab == 5 and any(x.startswith('Источник этой редакции:') for x in lines[i+1:]): break
            i += 1; continue
        m = IMAGE.fullmatch(l)
        if m:
            images.append(picture(doc, root, m[2], m[1])); i += 1; continue
        if l.startswith('*Рисунок '): caption(doc, l); i += 1; continue
        if l.startswith('*Таблица '): i += 1; continue  # replaced by consistent numbered caption
        if l.startswith('|'):
            j = i+1
            while j < len(lines) and lines[j].strip().startswith('|'): j += 1
            num += 1; table(doc, lines[i:j], num, lab); i = j; continue
        if l.startswith('## '):
            doc.add_heading(l[3:], level=1); i += 1; continue
        if l.startswith('### '):
            doc.add_heading(l[4:], level=2); i += 1; continue
        p = doc.add_paragraph()
        if l.startswith('- '):
            p.paragraph_format.first_line_indent = Cm(0); p.paragraph_format.left_indent = Cm(.6)
            p.add_run('• '); inline(p, l[2:])
        else:
            inline(p, l)
            if re.match(r'^\d+\.\s', l) and len(l)<120:
                p.paragraph_format.keep_with_next = True
        i += 1
    if strict and (len(images) != exp_images or num != exp_tables):
        raise ValueError(f'LR{lab}: expected {exp_images} images/{exp_tables} tables, got {len(images)}/{num}')
    doc.save(output)
    # Re-open and validate ZIP and actual embedded image/table counts.
    with zipfile.ZipFile(output) as z:
        if z.testzip() is not None: raise ValueError('Corrupt DOCX ZIP')
    check = Document(output)
    if len(check.inline_shapes)!=len(images) or len(check.tables)!=num:
        raise ValueError('DOCX lost figures or tables')
    return {'lab':lab, 'source':source, 'source_sha256':hashlib.sha256(raw).hexdigest(),
            'file':output.name, 'sha256':hashlib.sha256(output.read_bytes()).hexdigest(),
            'images':images, 'tables':num, 'bytes':output.stat().st_size}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', type=Path, default=ROOT)
    p.add_argument('--output-dir', type=Path, default=None)
    p.add_argument('--replace', action='store_true', help='Replace only generated final files, never original DOCX')
    a = p.parse_args(); root = a.root.resolve(); out = (a.output_dir or root).resolve()
    out.mkdir(parents=True, exist_ok=True)
    names = [x[1] for x in REPORTS.values()] + ['LR5_LR6_word_manifest.json']
    if not a.replace and any((out/x).exists() for x in names):
        p.error('Final files already exist; use --replace after review')
    # Stage both reports before publishing either of them.
    with tempfile.TemporaryDirectory(dir=out) as tmp:
        tmp = Path(tmp); reports = []
        for lab, (_, dest, _, _) in REPORTS.items():
            reports.append(build(root, lab, tmp/dest))
        manifest = {'format':'DOCX; A4; Times New Roman; numbered captions and pages',
                    'note':'Structure verified; visual Word/PDF review required', 'reports':reports}
        (tmp/names[-1]).write_text(json.dumps(manifest, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
        for name in names: (tmp/name).replace(out/name)
    print(json.dumps(manifest, ensure_ascii=False, indent=2))
    print('LR5/LR6 DOCX BUILD PASS')


if __name__ == '__main__':
    main()
