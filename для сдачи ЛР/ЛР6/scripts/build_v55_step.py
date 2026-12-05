import cadquery as cq, math,re,json,hashlib,sys
from pathlib import Path
from collections import defaultdict
root=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parents[1]
lsp=(root/'model/00_Модель_захвата/Zahvat_Parametric_V5_5_candidate.lsp').read_text()
default=re.search(r"\(setq \*zh-default\* '\(([^)]+)\)\)",lsp)
assert default and [float(x) for x in default.group(1).split()]==[56,40,40,15,5,60,10,10,52,57,16,10,10,20,10,2.5,40,6,5,4,3.3,.7,10,30,30,28,3,.5,26.5,8,.5,1,1,.5,.25,.25,.15,8,0,10], 'Not the accepted V5.5 parameter set'
# Default LISP uses mode 1; accepted ZHACCEPT case 5 explicitly uses CapSeatMode=3.
# All other baseline values are unchanged; the detailed bodies below implement mode 3.
out=root/'export/STEP';out.mkdir(parents=True,exist_ok=True)
V=cq.Vector
def wire(pts,fn):
 ed=[]
 for i,p in enumerate(pts):
  x,z=p[:2];a,b=pts[(i+1)%len(pts)][:2];bulge=p[2] if len(p)>2 else 0
  s=fn(x,z);e=fn(a,b)
  if abs(bulge)>1e-10:
   mid=fn((x+a)/2+(b-z)*bulge/2,(z+b)/2-(a-x)*bulge/2)
   ed.append(cq.Edge.makeThreePointArc(s,mid,e))
  else:ed.append(cq.Edge.makeLine(s,e))
 return cq.Wire.assembleEdges(ed)
def prism(pts,y1,y2):
 return cq.Solid.extrudeLinear(wire(pts,lambda x,z:V(x,y1,z)),[],V(0,y2-y1,0))
def zpoly(pts,z1,z2):
 return cq.Solid.extrudeLinear(wire(pts,lambda x,y:V(x,y,z1)),[],V(0,0,z2-z1))
def pin(x,z,y1,y2,r):return cq.Solid.makeCylinder(r,y2-y1,V(x,y1,z),V(0,1,0))
def zcyl(x,y,z1,z2,r):
 return cq.Solid.makeCylinder(r,abs(z2-z1),V(x,y,z1),V(0,0,1 if z2>z1 else -1))
def hexagon(x,y,r):return [(x+r*math.cos(i*math.pi/3),y+r*math.sin(i*math.pi/3)) for i in range(6)]
def ring(r,y1,y2):return pin(.55,.12,y1,y2,r).cut(pin(.55,.12,y1-.02,y2+.02,4))
def single(s):
 ss=s.Solids()
 if len(ss)!=1:raise ValueError(f'{len(ss)} solids from operation')
 return ss[0]
parts=[]
colors={'ZH_MOUNT':0x303030,'ZH_NECK':0x303030,'ZH_SHOULDER':0x303030,'ZH_CAP':0x303030,'ZH_UPPER_COVER':0x303030,'ZH_BODY':0xc0c0c0,'ZH_NOSE':0xa0a0a0,'ZH_CENTRAL_WASHER':0xa0a0a0,'ZH_CENTRAL_SEAL_METAL':0xa0a0a0,'ZH_CENTRAL_SEAL_RUBBER':0x181818,'ZH_CAP_FASTENER_HEADS':0xa0a0a0,'ZH_UPPER_FASTENER_HEADS':0xa0a0a0,'ZH_THREADED_INSERTS':0xc4994b,'ZH_FITTINGS':0xb2b2b2,'ZH_FITTING_COLLETS':0x3366cc}
def add(name,s):
 s=single(s.clean());assert s.isValid(),name
 parts.append((name,s));print(name,s.Volume(),flush=True);return s
mountpts=[(-28,-20),(28,-20),(28,-10),(13.5,-10,.3),(13.5,10),(28,10),(28,20),(-28,20),(-28,10),(-12.5,10,.3),(-12.5,-10),(-28,-10)]
m=prism(mountpts,-10,20).fuse(prism([(-28,-20),(28,-20),(28,20),(-28,20)],20,30))
inserts=[(-18.391,.196,-1),(19.462,.035,-1),(-19.327,-.196,1),(18.256,-.036,1)]
for x,y,side in inserts:
 m=m.cut(zcyl(x,y,side*20+side*.01,side*15,3))
add('ZH_MOUNT',m)
# Sweep triangular thread groove along the same 0.7-mm helix. Frenet frame in OCCT;
# AutoCAD SWEEP uses another kernel, so confirm numerical agreement against saved native volume.
sleeve=zcyl(0,0,0,5,3).cut(zcyl(0,0,-.02,5.02,1.65))
pitch=.7;start=.35;plen=4.3;rad=1.65
hel=cq.Wire.makeHelix(pitch,plen,rad,center=V(0,0,start),dir=V(0,0,1))
profile=wire([(rad-.14,start-.34*pitch),(2,start),(rad-.14,start+.34*pitch)],lambda r,z:V(r,0,z))
try:
 cutter=cq.Solid.sweep(profile,[],hel,makeSolid=True,isFrenet=True)
 threaded=single(sleeve.cut(cutter).clean())
 assert threaded.isValid()
except Exception as e:raise RuntimeError('Thread sweep failed') from e
for x,y,side in inserts:
 t=threaded if side<0 else threaded.rotate((0,0,0),(1,0,0),180)
 add('ZH_THREADED_INSERTS',t.translate((x,y,side*20)))
add('ZH_CENTRAL_WASHER',ring(9,-11.75,-10))
add('ZH_CENTRAL_SEAL_RUBBER',ring(7.25,-13.5,-11.75))
add('ZH_CENTRAL_SEAL_METAL',ring(7.25,-14,-13.5))
add('ZH_NOSE',pin(.55,.12,-20,-14,5).cut(prism(hexagon(.55,.12,5/math.sqrt(3)),-20.02,-17)))
add('ZH_NECK',prism([(-7.75,-9.85),(8.25,-9.85,.48),(8.25,10.15),(-7.75,10.15,.48)],30,45))
add('ZH_SHOULDER',pin(0,0,45,50,15))
m=re.search(r"\(setq shape '\(\((.*?)\)\)\)",lsp,re.S)
assert m
bodypts=[tuple(map(float,q.split())) for q in re.findall(r'\(([^()]+)\)','('+m.group(1)+')')]
assert len(bodypts)==48,len(bodypts)
bodypts=[(x+.5,z,b) for x,z,b in bodypts]
cover=prism(bodypts,50,60)
heads=[]
for x in [-20,20]:
 for z in [-20,20]:
  cover=cover.fuse(pin(x,z,50,60,5.5)).cut(pin(x,z,49.98,52.5,5))
  heads.append(pin(x,z,50.25,52.25,4.75).cut(prism(hexagon(x,z,5/math.sqrt(3)),50.23,51.5)))
add('ZH_UPPER_COVER',cover)
for h in heads:add('ZH_UPPER_FASTENER_HEADS',h)
add('ZH_BODY',prism(bodypts,60,110))
# zh-cap e=56, neg=30, pos=28, mainneg=26.5, railhalf=8, cx=.5, c=1
l=-27.5;r=28.5;rl=-7.5;rr=8.5;neg=30;pos=28;mainneg=26.5;c=1
cappts=[(l+c,-mainneg),(rl,-mainneg),(rl,-neg),(rr,-neg),(rr,-mainneg),(r-c,-mainneg),(r,-mainneg+c),(r,pos-c),(r-c,pos),(l+c,pos),(l,pos-c),(l,-mainneg+c)]
cap=prism(cappts,110,120);heads=[]
for x in [-20,20]:
 for z in [-20,20]:
  cap=cap.cut(pin(x,z,117.5,120.02,5))
  heads.append(pin(x,z,117.75,119.75,4.75).cut(prism(hexagon(x,z,5/math.sqrt(3)),118.5,119.77)))
add('ZH_CAP',cap)
for h in heads:add('ZH_CAP_FASTENER_HEADS',h)
for x,y in [(.26,68),(.67,98)]:
 metal=zpoly(hexagon(x,y,10/math.sqrt(3)),-30.5,-38.5).fuse(zcyl(x,y,-38.5,-40.5,4.4)).cut(zcyl(x,y,-40.52,-38,2))
 add('ZH_FITTINGS',metal)
 plastic=zcyl(x,y,-40.5,-41.4,3.7).fuse(zcyl(x,y,-41.4,-42.7,4.7)).cut(zcyl(x,y,-42.72,-40.48,2))
 add('ZH_FITTING_COLLETS',plastic)
assert len(parts)==26
log=(root/'scan/lr6/v55_native/autocad_accept.log').read_text(errors='replace')
records=re.findall(r'ZH_SOLID (\w+) \(([\d.]+) \(([^)]+)\) \(([^)]+)\)\)',log)[-26:]
assert len(records)==26
checks=[]
for (name,s),(ref,vol,lo,hi) in zip(parts,records):
 assert name==ref,(name,ref)
 bb=s.BoundingBox();v=s.Volume();vref=float(vol)
 bounds=[bb.xmin,bb.ymin,bb.zmin,bb.xmax,bb.ymax,bb.zmax]
 refbounds=list(map(float,(lo+' '+hi).split()))
 delta=max(abs(a-b) for a,b in zip(bounds,refbounds))
 checks.append(dict(layer=name,occt_volume_mm3=v,autocad_volume_mm3=vref,relative_volume_pct=100*(v-vref)/vref,max_bbox_difference_mm=delta,occt_bounds_mm=bounds,native_bounds_mm=refbounds))
 print(name,'delta vol%',100*(v-vref)/vref,'BB',delta,flush=True)
assy=cq.Assembly(name='Zahvat_V55');n=defaultdict(int)
for name,s in parts:
 n[name]+=1;c=colors[name];assy.add(s,name=f'{name}_{n[name]:02d}',color=cq.Color(((c>>16)&255)/255,((c>>8)&255)/255,(c&255)/255))
assert max(abs(c['relative_volume_pct']) for c in checks)<.001 and max(c['max_bbox_difference_mm'] for c in checks)<.001
target=out/'Zahvat_V55_OCCT.step';assy.save(str(target),exportType='STEP',mode='default')
loaded=cq.importers.importStep(str(target)).val();solids=loaded.Solids()
assert len(solids)==26 and all(s.isValid() for s in solids)
bbox=loaded.BoundingBox()
report=dict(method='Analytical reconstruction in OCCT from accepted V5.5 LISP, not direct ACIS export. Thread sweep kernel differs.',solid_count=len(solids),all_valid=True,volume_mm3=sum(s.Volume() for s in solids),bounds_mm=[bbox.xmin,bbox.ymin,bbox.zmin,bbox.xmax,bbox.ymax,bbox.zmax],native_comparison=checks,max_relative_volume_pct=max(abs(c['relative_volume_pct']) for c in checks),max_bbox_difference_mm=max(c['max_bbox_difference_mm'] for c in checks),sha256=hashlib.sha256(target.read_bytes()).hexdigest())
(out/'Zahvat_V55_OCCT_validation.json').write_text(json.dumps(report,indent=2)+'\n')
print('STEP',target.stat().st_size,report['max_relative_volume_pct'],report['max_bbox_difference_mm'],flush=True)
