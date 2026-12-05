"""Reproduce LR4 final series and export coordinate subsets. Usage: python lr4_finalize.py PLY OUT."""
import sys,json,hashlib
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.optimize import least_squares
p=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
sha=hashlib.sha256(p.read_bytes()).hexdigest()
if sha!='d9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51':raise ValueError('Unexpected mesh SHA256')
with p.open('rb') as f:
 while True:
  l=f.readline()
  if not l:raise ValueError('Invalid PLY header')
  if l.strip()==b'end_header':break
 v=np.fromfile(f,'<f4',1157602*6).reshape(-1,6);t=np.fromfile(f,dtype=[('n','u1'),('i','<i4',(3,))])['i']
_,lab=connected_components(coo_matrix((np.ones(len(t)*2,dtype=bool),(t[:,[0,1]].ravel(),t[:,[1,2]].ravel())),shape=(len(v),len(v))).tocsr(),directed=False)
ok=(lab==np.bincount(lab).argmax())&(np.linalg.norm(v[:,:3]-[-21.784461975,64.641546249,-11.221804619],axis=1)>2)
q=v[ok];x,y,z,nx,ny,nz=q.T
arrays={}; manifest=[]
def save(name,mask,axis,center,thickness,selection):
 a=q[mask]; arrays[name]=a;manifest.append(dict(key=name,axis=axis,center=float(center),thickness=float(thickness),selection=selection,vertices=len(a)));return a
series={}; heights=[];base=[];F2=[]
for h in [-3,-1.5,0,1.5,3]:
 slab=abs(z-h)<.5
 a=save(f'protrusion_{h}_top',slab&(y<-14)&(np.hypot(x-.55,z-.12)<6),'Z',h,1,'Y<-14; radial<6')
 b=save(f'protrusion_{h}_P0',slab&(abs(y+10.1)<.6)&(ny<-.9)&(abs(x)>8),'Z',h,1,'P0; abs(X)>8; ny<-.9')
 lo=float(a[:,1].min());med=float(np.median(b[:,1]));heights.append([h,len(a),len(b),lo,med,med-lo])
for h in [109.8,110,112,114,116,118,119]:
 a=save(f'base_{h}',(y>=h)&(y<h+1),'Y',h+.5,1,'whole slab');base.append([h,len(a),float(np.ptp(a[:,0])),float(np.diff(np.quantile(a[:,0],[.005,.995]))[0])])
for label,shift in [('A',0),('B',1)]:
 rows={k:[] for k in ['D1','D2','D3','D4','D6']}
 for h in np.arange(110+shift,120+shift,2):
  a=save(f'{label}_D1_{h}',abs(y-h)<.125,'Y',h,.25,'whole slab');rows['D1'].append([int(h),float(np.ptp(a[:,0]))])
 for h in np.arange(-8+2*shift,9+2*shift,4):
  slab=abs(y-h)<.15
  for k,c,n,axis in [('D2',z,nz,2),('D3',x,nx,0)]:
   # save both selected sides separately; keep masks explicit
   lo=save(f'{label}_{k}_{h}_minus',slab&(c<-18)&(n<-.85),'Y',h,.3,'coordinate<-18; normal<-.85')
   hi=save(f'{label}_{k}_{h}_plus',slab&(c>18)&(n>.85),'Y',h,.3,'coordinate>18; normal>.85')
   rows[k].append([int(h),float(np.median(hi[:,axis])-np.median(lo[:,axis]))])
 for h in np.arange(104+shift*.5,109+shift*.5,1):
  ds=[]
  for j,(zl,zh) in enumerate([(-23,-18),(18,23)]):
   slab=(abs(y-h)<.125)&(z>zl)&(z<zh)
   lo=save(f'{label}_D4_{h}_{j}_minus',slab&(x<-24)&(nx<-.85),'Y',h,.25,f'Z in ({zl},{zh}); X<-24; nx<-.85')
   hi=save(f'{label}_D4_{h}_{j}_plus',slab&(x>24)&(nx>.85),'Y',h,.25,f'Z in ({zl},{zh}); X>24; nx>.85')
   if min(len(lo),len(hi))<5:raise ValueError('D4 insufficient points')
   ds.append(float(np.median(hi[:,0])-np.median(lo[:,0])))
  rows['D4'].append([float(h),float(np.mean(ds))])
 for h in np.arange(-4+shift,5+shift,2):
  a=save(f'{label}_D6_{h}',abs(x-h)<.125,'X',h,.25,'whole slab');rows['D6'].append([int(h),float(np.ptp(a[:,1]))])
 series[label]=rows
for th in [.3,.35,.4,.5]:
 seed=np.array([.673496,98.410476]);rr=np.linalg.norm(q[:,:2]-seed,axis=1)
 for h in [-36.8,-36,-35.2,-34.4,-33.6]:
  a=save(f'F2_{th}_{h}',(abs(z-h)<th/2)&(rr>3)&(rr<7),'Z',h,th,'radial 3..7 from F2 seed')[:,:2].astype(float)-seed
  def fun(b):
   ang=b[2]+np.arange(6)*np.pi/3;n=np.column_stack((np.cos(ang),np.sin(ang)));return np.max((a-b[:2])@n.T,axis=1)-b[3]
  f=min([least_squares(fun,[0,0,w,5],bounds=([-1,-1,-np.pi,3],[1,1,np.pi,7]),loss='soft_l1',f_scale=.1) for w in np.linspace(0,np.pi/3,7)],key=lambda f:f.cost)
  b=f.x;ang=b[2]+np.arange(6)*np.pi/3;n=np.column_stack((np.cos(ang),np.sin(ang)));vv=(a-b[:2])@n.T;labels=vv.argmax(1);offs=[]
  for k in range(6):
   sel=(labels==k)&(abs(vv[:,k]-b[3])<.2)&(abs((a-b[:2])@np.array([-n[k,1],n[k,0]]))<b[3]*.35)
   offs.append([int(sel.sum()),float(np.median(vv[sel,k])) if sel.any() else None])
  pairs=[offs[k][1]+offs[k+3][1] if min(offs[k][0],offs[k+3][0])>=5 else None for k in range(3)]
  F2.append([th,h,len(a),float(2*b[3]),float(np.sqrt(np.mean(f.fun**2))),pairs])
# Additional full slabs through insert centres and axes. Not fitted hole axes.
centers=[[-18.390955628,.19635794,-19.7445597],[19.461914622,.03545562,-19.7250691],[-19.326693675,-.19578315,19.74138228],[18.25573468,-.03603041,19.72257018]]
for k,(cx,cy,cz) in enumerate(centers,1):
 sign=1 if cz<0 else -1
 for depth in [.25,.5,.75,1,1.25]+([.2,.4,.6,.8] if k<=2 else []):
  th=.25 if depth in [.25,.5,.75,1,1.25] else .2
  h=cz+sign*depth;save(f'H{k}_depth_{depth}_th_{th}',(abs(z-h)<th/2)&(np.hypot(x-cx,y-cy)<4),'Z',h,th,'radial<4; full diagnostic ROI, not exact fit subset')
 if k<=2:
  h=cz+sign;save(f'H{k}_depth_1_th_0.2',(abs(z-h)<.1)&(np.hypot(x-cx,y-cy)<4),'Z',h,.2,'radial<4; full diagnostic ROI')
 for ax,c,co in [('X',cx,x),('Y',cy,y)]:
  save(f'H{k}_axial_{ax}',(abs(co-c)<.125)&(np.hypot(x-cx,y-cy)<4)&(abs(z-cz)<3),ax,c,.25,'through reference centre; nominal Z direction, not verified physical axis')
for h in [76,78,80,82,84,86,88,38,39,40,41,42,43,44]:save(f'body_Y_{h}',abs(y-h)<.125,'Y',h,.25,'full slab, not fit subset')
for h in [-36.8,-36,-35.2,-34.4,-33.6]:save(f'F1_{h}',(abs(z-h)<.15)&(np.hypot(x-.261387,y-68.007746)>3)&(np.hypot(x-.261387,y-68.007746)<7),'Z',h,.3,'radial 3..7 from F1 seed')
for h in np.arange(49.25,51.51,.25):save(f'mount_Y_{h}',abs(y-h)<.125,'Y',h,.25,'full slab; mounting diagnostic')
# Original baseline and control slabs; full point sets are provided even where
# the earlier fit-specific subset was not serialized.
for ax,c in [('X',x),('Y',y),('Z',z)]:
 save(f'baseline_{ax}_0',abs(c)<.15,ax,0,.3,'full baseline slab')
for h in [-5,0,5,10,15]:
 save(f'original_D2D3_Y_{h}',abs(y-h)<.15,'Y',h,.3,'full original control slab')
for k,(h,sgn) in enumerate([(-10.1,-1),(29.85,1),(44.7,-1),(49.65,-1),(109.2,-1),(119.25,1)]):
 save(f'P{k}_terrace',(abs(y-h)<.6)&(sgn*ny>.9),'Y',h,1.2,f'normal sign {sgn}; use Z strips +/-1 mm at -8,-4,0,4,8')
np.savez_compressed(out/'section_bands.npz',**arrays)
(out/'section_bands_manifest.json').write_text(json.dumps(dict(sha256=sha,columns=['X','Y','Z','nx','ny','nz'],units='mm',bands=manifest),indent=2))
(out/'final_series_recomputed.json').write_text(json.dumps(dict(sha256=sha,vertices=int(ok.sum()),height_rows=heights,base_rows=base,F2=F2,series=series),indent=2))
print('Bands',len(arrays),'points',sum(len(a) for a in arrays.values()))
