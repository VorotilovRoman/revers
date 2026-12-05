import numpy as np,struct,math,html,hashlib
from pathlib import Path
from collections import defaultdict
import ezdxf
from ezdxf.enums import TextEntityAlignment
from pypdf import PdfWriter
import subprocess,tempfile
root=Path(__file__).resolve().parents[1]
out=root/'drawings';out.mkdir(exist_ok=True)
src=root/'scan/lr6/v55_native/cad_v55_fixed.stl'
b=src.read_bytes();nt=struct.unpack_from('<I',b,80)[0]
tri=np.frombuffer(b,dtype=np.dtype([('n','<f4',(3,)),('v','<f4',(3,3)),('a','<u2')]),offset=84)['v'].astype(float)
assert len(tri)==nt==15116
verts,ids=np.unique(np.round(tri.reshape(-1,3),5),axis=0,return_inverse=True);ids=ids.reshape(-1,3)
norm=np.cross(tri[:,1]-tri[:,0],tri[:,2]-tri[:,0]);norm/=np.maximum(np.linalg.norm(norm,axis=1)[:,None],1e-12)
adj=defaultdict(list)
for i,f in enumerate(ids):
 for a,c in [(f[0],f[1]),(f[1],f[2]),(f[2],f[0])]:
  if a!=c:adj[tuple(sorted((a,c)))].append(i)
def visible(u,v,view):
 mat=np.array([u,v,view]);p=verts@mat.T;t=p[ids];n=norm@mat.T
 lo=p[:,:2].min(0)-1;hi=p[:,:2].max(0)+1
 sc=7;sz=np.ceil((hi-lo)*sc).astype(int)+1
 z=np.full((sz[1],sz[0]),-1e9,dtype=np.float32)
 for f in t:
  q=(f[:,:2]-lo)*sc
  mn=np.maximum(np.floor(q.min(0)).astype(int),0);mx=np.minimum(np.ceil(q.max(0)).astype(int),sz-1)
  x,y=np.meshgrid(np.arange(mn[0],mx[0]+1),np.arange(mn[1],mx[1]+1))
  a,c,d=q;den=(c[0]-a[0])*(d[1]-a[1])-(c[1]-a[1])*(d[0]-a[0])
  if abs(den)<1e-7:continue
  s=((x-a[0])*(d[1]-a[1])-(y-a[1])*(d[0]-a[0]))/den
  r=((c[0]-a[0])*(y-a[1])-(c[1]-a[1])*(x-a[0]))/den
  mask=(s>=-.002)&(r>=-.002)&(s+r<=1.002)
  dep=f[0,2]+s*(f[1,2]-f[0,2])+r*(f[2,2]-f[0,2])
  patch=z[mn[1]:mx[1]+1,mn[0]:mx[0]+1];np.maximum(patch,np.where(mask,dep,-1e9),out=patch)
 seg=[]
 for (a,c),ff in adj.items():
  nn=n[ff];sharp=len(ff)!=2 or np.dot(norm[ff[0]],norm[ff[-1]])<math.cos(math.radians(22))
  sil=nn[:,2].min()<=1e-7 and nn[:,2].max()>1e-7
  if not (sharp or sil):continue
  a,c=p[a],p[c];length=np.linalg.norm(c[:2]-a[:2])
  if length<.025:continue
  k=max(2,math.ceil(length*sc*2));d=np.linspace(a,c,k+1)
  q=(d[:,:2]-lo)*sc;pix=np.clip(np.rint(q).astype(int),0,sz-1)
  # tolerate pixel quantization; evaluate nearest covered depth
  zz=z[pix[:,1],pix[:,0]]
  ok=d[:,2]>=zz-.30
  start=None
  for j,o in enumerate(ok):
   if o and start is None:start=j
   if start is not None and (not o or j==k):
    end=j if o else j-1
    if end>start:seg.append((d[start,:2],d[end,:2]))
    start=None
 print('view segments',len(seg),flush=True);return seg
def section(axis,value,u,v):
 result=[]
 for t in tri:
  q=t[:,axis]-value
  if q.min()>0 or q.max()<0:continue
  hits=[]
  for i,j in [(0,1),(1,2),(2,0)]:
   if q[i]*q[j]<0:hits.append(t[i]+q[i]/(q[i]-q[j])*(t[j]-t[i]))
   elif abs(q[i])<1e-9:hits.append(t[i])
  if len(hits)>=2:
   a,c=hits[:2];a=np.array([a@u,a@v]);c=np.array([c@u,c@v])
   if np.linalg.norm(a-c)>.002:result.append((a,c))
 return result
X=np.array([1,0,0]);Y=np.array([0,1,0]);Z=np.array([0,0,1])
# horizontal coordinate X, vertical -Y (mount up); negative Z front.
front=visible(X,-Y,-Z);side=visible(Z,-Y,X);end=visible(X,Z,-Y)
iso_u=np.array([1.,0.,1.])/np.sqrt(2);iso_v=np.array([-1.,-2.,1.])/np.sqrt(6);iso_n=np.cross(iso_u,iso_v)
iso=visible(iso_u,iso_v,iso_n)
sec_mount=section(1,0.123,X,Z);sec_body=section(1,80.123,X,Z)
# actual requested planes: choose exact non-coplanar interior sections at Y=0 and 80
sec_mount=section(1,0,X,Z);sec_body=section(1,80,X,Z)
class Sheet:
 def __init__(self,title,num):
  self.s=['<svg xmlns="http://www.w3.org/2000/svg" width="420mm" height="297mm" viewBox="0 0 420 297"><rect width="420" height="297" fill="white"/>'];self.num=num
  self.rect(10,10,400,277,.5)
  self.text(15,19,title,6,bold=True)
  self.text(15,25,'Учебная реконструкция | V5.5 | размеры в мм | не для изготовления',3.4)
 def line(self,x,y,a,b,w=.3,col='#101010',dash=''):
  self.s.append(f'<path d="M{x:.3f},{y:.3f} L{a:.3f},{b:.3f}" fill="none" stroke="{col}" stroke-width="{w}"'+(f' stroke-dasharray="{dash}"' if dash else '')+'/>')
 def rect(self,x,y,w,h,sw=.3):
  self.s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="none" stroke="#111" stroke-width="{sw}"/>')
 def text(self,x,y,t,size=3.5,anchor='start',bold=False,rotate=None):
  self.s.append(f'<text x="{x}" y="{y}" font-family="DejaVu Sans" font-size="{size}" text-anchor="{anchor}"'+(' font-weight="bold"' if bold else '')+(f' transform="rotate({rotate} {x} {y})"' if rotate else '')+'>'+html.escape(t)+'</text>')
 def geom(self,seg,ox,oy,k=1):
  d=' '.join(f'M{ox+a[0]*k:.3f},{oy-a[1]*k:.3f}L{ox+c[0]*k:.3f},{oy-c[1]*k:.3f}' for a,c in seg)
  self.s.append(f'<path d="{d}" stroke="#111" stroke-width="0.27" fill="none" stroke-linecap="round"/>')
 def dim(self,x1,y1,x2,y2,off,label):
  # horizontal or vertical, dimension line on offset from original
  if abs(y2-y1)<.001:
   y=y1+off;self.line(x1,y1,x1,y+np.sign(off)*2,.18);self.line(x2,y2,x2,y+np.sign(off)*2,.18);self.line(x1,y,x2,y,.18);self.arrow(x1,y,1,0);self.arrow(x2,y,-1,0);self.text((x1+x2)/2,y-1.5,label,3.5,'middle')
  else:
   x=x1+off;self.line(x1,y1,x+np.sign(off)*2,y1,.18);self.line(x2,y2,x+np.sign(off)*2,y2,.18);self.line(x,y1,x,y2,.18);self.arrow(x,y1,0,1);self.arrow(x,y2,0,-1);self.text(x-1.5,(y1+y2)/2,label,3.5,'middle',rotate=-90)
 def arrow(self,x,y,dx,dy):
  self.s.append(f'<path d="M{x},{y} L{x+3*dx+0.7*dy},{y+3*dy-0.7*dx} L{x+3*dx-0.7*dy},{y+3*dy+0.7*dx} Z" fill="#111"/>')
 def finish(self,name,notes):
  self.line(10,255,410,255,.5);self.line(260,255,260,287,.5)
  for i,t in enumerate(notes):self.text(15,262+i*5,t,3.3)
  self.text(265,263,'МТУСИ • МСИ 2431 • Бригада № 1',3.5,bold=True)
  self.text(265,270,'Воротилов Р. Ю. / Метелкин Ю. Г.',3.5)
  self.text(265,277,f'Захват магнитный | V5.5 | Лист {self.num}/4',3.5)
  self.text(265,283,'06.12.2026 | Учебный чертёж',3.2)
  path=out/name;path.write_text('\n'.join(self.s+['</svg>']))
  return path
s=Sheet('Магнитный захват — сборочный чертёж',1)
# front and side origins with Y coordinate drawn down.
s.geom(front,75,67);s.geom(side,190,67);s.geom(end,75,220,.75);s.geom(iso,325,80,.85)
s.text(75,32,'Вид со стороны фитингов (−Z)',3.5,'middle');s.text(190,32,'Вид справа (+X)',3.5,'middle');s.text(325,32,'Аксонометрия (М 0,85:1)',3.5,'middle')
s.text(75,195,'Вид с торца (−Y), М 0,75:1',3.5,'middle')
s.dim(47,47,103.5,47,-7,'56,5*')
s.dim(47,47,47,187,-14,'140')
s.dim(147.3,47,218,47,-7,'70,7*')
# chain dimension on right of second view (all nominal).
ys=[-20,-10,30,45,50,60,110,120]
for a,c in zip(ys,ys[1:]):
 if c-a>=10:s.dim(218,67+a,218,67+c,11,str(c-a))
 else:s.text(233,67+(a+c)/2+1.2,'5',3)
s.line(229,112,229,117,.18);s.line(218,112,231,112,.18);s.line(218,117,231,117,.18)
# cutting planes referenced by the second sheet; use separate calls to avoid ambiguous projection.
for label,y in [('А',67),('Б',147)]:
 s.line(44,y,107,y,.18,'#666','4 1 1 1')
 s.text(43,y-1,label,3.2,'end',True);s.text(108,y-1,label,3.2,'start',True)
s.text(260,216,'Осевая цепь: 10 + 40 + 15 + 5 + 10 + 50 + 10 = 140',3.4)
s.text(260,223,'* 56,5 и 70,7 — габариты экспортированной CAD-сетки.',3.2)
s.text(260,230,'Полный габарит Z включает выступы фитингов.',3.2)
f1=s.finish('V55_assembly.svg',['М 1:1 — фронтальный и боковой виды. Осевая координата Y направлена вниз.','Контуры получены из принятого STL V5.5; скрытые линии не показаны.','Условные номиналы и скрытые посадки не являются производственными допусками.'])
s=Sheet('Магнитный захват — сечения и центральный узел',2)
s.geom(sec_mount,85,98,2);s.geom(sec_body,220,98,2)
s.text(85,40,'Сечение А–А: Y = 0 (М 2:1)',4,'middle');s.text(220,32,'Сечение Б–Б: Y = 80 (М 2:1)',4,'middle')
s.dim(29,58,141,58,-7,'56');s.dim(29,58,29,138,-9,'40')
s.dim(168,45,272,45,-7,'52');s.text(220,164,'Номинальный профиль корпуса: 52 × 57',3.3,'middle')
s.text(85,151,'Полки 10; ширина перемычки в середине 32',3.2,'middle')
# Central stack: schematic axial section to scale 4:1; rings as two halves, no hidden bolt inferred.
ox=338; oy=55;k=4
parts=[(-20,-14,5,'Головка Ø10 × 6'),(-14,-13.5,7.25,'Металл Ø14,5 × 0,5'),(-13.5,-11.75,7.25,'Резина Ø14,5 × 1,75'),(-11.75,-10,9,'Шайба Ø18 × 1,75')]
s.text(338,40,'Узел В (М 4:1)',4,'middle')
for i,(y0,y1,r,label) in enumerate(parts):
 yy=oy+(y0+20)*k;hh=(y1-y0)*k
 if i==0:s.rect(ox-r*k,yy,2*r*k,hh,.35)
 else:
  for sign in [-1,1]:
   x=ox-r*k if sign<0 else ox+4*k;s.rect(x,yy,(r-4)*k,hh,.35)
 s.text(296,113+i*8,label,3.4)
s.dim(302,55,302,95,-6,'10');s.text(338,149,'Кольца: условный проход Ø8',3.2,'middle')
s.text(15,183,'Специальные признаки профиля',4.5,bold=True)
for i,t in enumerate(['А–А: 56 × 40; полки по 10; дугообразная перемычка.', 'Б–Б: восемь открытых круглых пазов R1,4 (условные номиналы).','Центральный узел: Ø10 × 6 + три кольцевых слоя; внутренний стержень не восстановлен.','Сечения показывают контуры сетки, без штриховки материалов и без допусков.']):
 s.text(15,192+7*i,t,3.5)
f2=s.finish('V55_sections.svg',['Сечения А–А и Б–Б вычислены пересечением принятого STL соответствующими плоскостями.','Узел В — номинальная схема по central_stack_v55.json, не натурный разрез.','Размеры условных частей приведены для учебного восстановления.'])
s=Sheet('Магнитный захват — профили деталей',3)
profiles=[('Переходник',35,92,83,'25,6 × 20; длина 15'),('Буртик',47,302,83,'Ø30; длина 5'),('Верхняя крышка',55,92,191,'52 × 57; длина 10'),('Нижняя крышка',115,302,191,'56 × 58; длина 10')]
detail=[]
for name,y,x0,y0,nom in profiles:
 seg=section(1,y,X,Z);detail.append((name,seg))
 q=np.array(seg).reshape(-1,2);print(name,y,q.min(0),q.max(0))
 s.geom(seg,x0,y0,1.5)
 s.text(x0,y0-52,f'{name} | Y = {y}',3.8,'middle',True)
 s.text(x0,y0+(38 if y<50 else 53),nom,3.8,'middle')
 lo=q.min(0);hi=q.max(0)
 # Extents of actual mesh slice, not external assembly nominal.
 s.dim(x0+lo[0]*1.5,y0-hi[1]*1.5,x0+hi[0]*1.5,y0-hi[1]*1.5,-5,f'{hi[0]-lo[0]:.1f}'.replace('.',','))
 s.dim(x0+lo[0]*1.5,y0-hi[1]*1.5,x0+lo[0]*1.5,y0-lo[1]*1.5,-6,f'{hi[1]-lo[1]:.1f}'.replace('.',','))
f3=s.finish('V55_profiles.svg',['М 1,5:1. Контуры деталей получены пересечением STL в указанных плоскостях Y.','Размеры у размерных линий - габариты сечений сетки; подписи - номиналы V5.5.','Крышки и скрытые отверстия имеют условную геометрию; производственные допуски не установлены.'])
parts_bom=[
('01','Монтажный блок','56 × 40 × 40; полки 10; перемычка 32',1),
('02','Резьбовая вставка','Ø6 × 5; условная M4 × 0,7; проход Ø3,3',4),
('03','Переходник','25,6 × 20 × 15',1),
('04','Буртик','Ø30 × 5',1),
('05','Верхняя крышка','52 × 57 × 10',1),
('06','Корпус','52 × 57 × 50; 8 пазов R1,4',1),
('07','Нижняя крышка','56 × 58 × 10',1),
('08','Головка винта крышки','Ø9,5 × 2; посадка Ø10 × 2,5; сетка 40 × 40',8),
('09','Фитинг (условная модель PC04-01)','S10; проход Ø4; выступ вместе с цангой 12,2',2),
('10','Цанга фитинга','Условная геометрия, часть узла фитинга',2),
('11','Головка центрального болта','Ø10 × 6; скрытый стержень не восстановлен',1),
('12','Верхнее кольцо металлическое','Ø14,5 × 0,5; проход Ø8',1),
('13','Резиновое кольцо','Ø14,5 × 1,75; проход Ø8',1),
('14','Нижняя шайба','Ø18 × 1,75; проход Ø8',1)]
assert sum(p[3] for p in parts_bom)==26
s=Sheet('Магнитный захват — ведомость состава модели',4)
cols=[15,38,165,370,403];top=40;rh=12
for x in cols:s.line(x,top,x,top+rh*(len(parts_bom)+2),.25)
for j in range(len(parts_bom)+3):s.line(cols[0],top+j*rh,cols[-1],top+j*rh,.25)
for x,head in zip([26,42,169,386],['Поз.','Наименование','Номинальные размеры, мм / примечание','Кол.']):s.text(x,top+8,head,3.6,'middle' if x in [26,386] else 'start',True)
for j,(pos,name,nom,n) in enumerate(parts_bom,1):
 y=top+j*rh+8
 s.text(26,y,pos,3.5,'middle');s.text(42,y,name,3.5);s.text(169,y,nom,3.5);s.text(386,y,str(n),3.5,'middle')
s.text(42,top+(len(parts_bom)+1)*rh+8,'ИТОГО: тела ACIS',3.8,bold=True);s.text(386,top+(len(parts_bom)+1)*rh+8,'26',3.8,'middle',True)
f4=s.finish('V55_bom.svg',['Ведомость учебной модели, состав по таблице 5 отчёта ЛР6.','Номера позиций относятся к данной ведомости, не к библиотечным атрибутам DWG.','Точные марки материалов, длины реальных винтов, резьбы и допуски не установлены.'])
# Editable 2D DXF in model space (true mm, no scaling).
doc=ezdxf.new('R2013');doc.units=4;doc.layers.new('OUTLINE',dxfattribs={'color':7});doc.layers.new('LABEL',dxfattribs={'color':3})
ms=doc.modelspace()
for name,seg,ox,oy in [('FRONT -Z',front,0,0),('SIDE +X',side,130,0),('END -Y',end,0,-190),('SECTION Y=0',sec_mount,130,-190),('SECTION Y=80',sec_body,250,-190)]+[(f'SECTION Y={y}',seg,ox,-310) for (name,y,_,_,_),(_,seg),ox in zip(profiles,detail,[0,100,200,300])]:
 # connect contiguous matching endpoints without changing any source coordinates
 links=defaultdict(list);edges=[]
 for a,c in seg:
  aa=tuple(np.round(a,5));cc=tuple(np.round(c,5))
  if aa==cc:continue
  idx=len(edges);edges.append((aa,cc));links[aa].append(idx);links[cc].append(idx)
 used=set()
 def chain(start,idx):
  pts=[start];cur=start
  while idx not in used:
   used.add(idx);aa,cc=edges[idx];cur=cc if cur==aa else aa;pts.append(cur)
   options=[j for j in links[cur] if j not in used]
   if len(links[cur])!=2 or not options:break
   idx=options[0]
  return pts
 for start in list(links):
  if len(links[start])==2:continue
  for idx in links[start]:
   if idx not in used:
    pts=chain(start,idx);ms.add_lwpolyline([(ox+x,oy+y) for x,y in pts],dxfattribs={'layer':'OUTLINE'})
 for idx,(aa,cc) in enumerate(edges):
  if idx not in used:
   pts=chain(aa,idx);ms.add_lwpolyline([(ox+x,oy+y) for x,y in pts],dxfattribs={'layer':'OUTLINE'})
 ms.add_text(name,dxfattribs={'height':3,'layer':'LABEL'}).set_placement((ox,oy+35),align=TextEntityAlignment.MIDDLE_CENTER)
dxf=out/'V55_views_1to1.dxf';doc.saveas(dxf)
check=ezdxf.readfile(dxf);assert check.units==4;print('DXF',len(check.modelspace()),'entities, audit',len(check.audit().errors))
with tempfile.TemporaryDirectory() as tmp:
 for f in [f1,f2,f3,f4]:subprocess.run(['inkscape',str(f),f'--export-filename={Path(tmp)/(f.stem+".pdf")}'],check=True,stdout=subprocess.DEVNULL)
 writer=PdfWriter()
 for f in [f1,f2,f3,f4]:writer.append(str(Path(tmp)/(f.stem+'.pdf')))
 writer.write(out/'V55_drawings.pdf');writer.close()
print('STL SHA256',hashlib.sha256(b).hexdigest())
