"""LR4 geometry checks; Python + numpy scipy matplotlib.
Run: python scripts/lr4_geometry_checks.py scan/final/scan_final.ply OUTPUT_DIR
Reconstructs section segments, plane residuals and robust cylinder fits.
"""
import sys,hashlib,json
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.optimize import least_squares
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection
p=Path(sys.argv[1]); out=Path(sys.argv[2]); out.mkdir(parents=True,exist_ok=True)
assert hashlib.sha256(p.read_bytes()).hexdigest()=='d9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51'
with p.open('rb') as f:
 while f.readline().strip()!=b'end_header': pass
 v=np.fromfile(f,dtype='<f4',count=1157602*6).reshape(-1,6)
 t=np.fromfile(f,dtype=[('n','u1'),('i','<i4',(3,))])['i']
_,lab=connected_components(coo_matrix((np.ones(len(t)*2,dtype=bool),(t[:,[0,1]].ravel(),t[:,[1,2]].ravel())),shape=(len(v),len(v))).tocsr(),directed=False)
ok=(lab==np.bincount(lab).argmax())&(np.linalg.norm(v[:,:3]-[-21.784461975,64.641546249,-11.221804619],axis=1)>2)
t=t[ok[t].all(axis=1)]; q=v[ok].astype(float); x,y,z,nx,ny,nz=q.T
def cut(axis,h):
 a=v[t,axis]; mask=(a.min(1)<h)&(a.max(1)>h); tri=v[t[mask],:3].astype(float); d=tri[:,:,axis]-h; seg=[]
 for i,j in [(0,1),(1,2),(2,0)]:
  m=d[:,i]*d[:,j]<0; ids=np.flatnonzero(m)
  pts=tri[m,i]+(tri[m,j]-tri[m,i])*(-d[m,i]/(d[m,j]-d[m,i]))[:,None]
  seg.extend(zip(ids,pts))
 seg.sort(key=lambda a:a[0]); assert len(seg)==2*len(tri)
 return np.array([a[1] for a in seg]).reshape(-1,2,3)
sections=[(0,0),(1,0),(2,0)]+[(1,h) for h in [104,105,106,107,108,110,112,114,116,118,-5,5,10,15,-18,-16,-14,34,38,42]]+[(0,h) for h in [-4,-2,2,4]]+[(2,h) for h in [-33,-35,-37]]
fig,axs=plt.subplots(1,3,figsize=(13,6),layout='constrained'); arrays={}
for axis,h in sections:
 s=cut(axis,h); key=f'{"XYZ"[axis]}_{h}'; arrays[key]=s
 if h==0:
  ax=axs[axis]; dims=[i for i in range(3) if i!=axis]
  ax.add_collection(LineCollection(s[:,:,dims],linewidths=.45,colors='#19344c'))
  ax.autoscale(); ax.set_aspect('equal'); ax.set(title=key+' mm',xlabel='XYZ'[dims[0]],ylabel='XYZ'[dims[1]]); ax.grid(alpha=.2)
fig.savefig(out/'central_sections.svg'); plt.close(fig)
np.savez_compressed(out/'sections.npz',**arrays)
m=(y>-6)&(y<16)&(abs(z)<14)&(abs(x-27.8)<.8)&(nx>.95)
a=q[m,:3]; c=a.mean(0); _,_,vh=np.linalg.svd(a-c,full_matrices=False); n=vh[-1]; n*=np.sign(n[0]); res=(a-c)@n
plane=dict(n=len(a),centroid=c.tolist(),normal=n.tolist(),rms=float(np.sqrt(np.mean(res**2))),p95_abs=float(np.quantile(abs(res),.95)),tiles=[])
for yl in [-6,0,6,12]:
 for zl in [-14,-7,0,7]:
  b=(a[:,1]>=yl)&(a[:,1]<min(yl+6,16))&(a[:,2]>=zl)&(a[:,2]<zl+7)
  if b.sum(): plane['tiles'].append([yl,zl,int(b.sum()),float(np.mean(res[b])),float(np.sqrt(np.mean(res[b]**2)))])
fig,ax=plt.subplots(figsize=(8,5),layout='constrained'); im=ax.scatter(a[:,2],a[:,1],c=res,s=4,cmap='coolwarm',vmin=-.3,vmax=.3); fig.colorbar(im,ax=ax,label='Residual, mm'); ax.set(xlabel='Z, mm',ylabel='Y, mm',aspect='equal'); fig.savefig(out/'xplus.svg');plt.close(fig)
results=[]; fig,axs=plt.subplots(2,2,figsize=(10,8),layout='constrained')
for ax,(name,axis,lo,hi,c0,rlo,rhi) in zip(axs.flat,[('Upper stud',1,-19,-15,(.55,.12),3.5,6),('Adapter',1,34,42,(.5,0),8,16),('Fitting 1',2,-37,-33,(.3,68),3,7.5),('Fitting 2',2,-37,-33,(.6,98.4),3,7.5)]):
 dims=[i for i in range(3) if i!=axis]; h=(lo+hi)/2; u=q[:,dims]-c0; rr=np.linalg.norm(u,axis=1)
 mask=(q[:,axis]>=lo)&(q[:,axis]<=hi)&(rr>rlo)&(rr<rhi)
 pts=np.column_stack([u[mask],q[mask,axis]-h])
 def residual(b):
  a=np.array([b[2],b[3],1.]); a/=np.linalg.norm(a); d=pts-np.array([b[0],b[1],0])
  return np.linalg.norm(d-(d@a)[:,None]*a,axis=1)-b[4]
 f=least_squares(residual,[0,0,0,0,np.median(rr[mask])],bounds=([-3,-3,-.268,-.268,.5],[3,3,.268,.268,20]),loss='soft_l1',f_scale=.15)
 b=f.x; res=residual(b); direction=np.zeros(3);direction[dims]=b[2:4];direction[axis]=1;direction/=np.linalg.norm(direction)
 center=np.zeros(3);center[dims]=b[:2]+c0;center[axis]=h
 circles=[]
 for hh in np.linspace(lo+.3,hi-.3,5):
  a=pts[abs(pts[:,2]-(hh-h))<=.15,:2]
  if len(a)<20:continue
  fun=lambda w:np.linalg.norm(a-w[:2],axis=1)-w[2]
  ff=least_squares(fun,[0,0,b[4]],bounds=([-3,-3,.5],[3,3,20]),loss='soft_l1',f_scale=.15);w=ff.x
  ang=np.arctan2(a[:,1]-w[1],a[:,0]-w[0]);sec=len(np.unique(np.floor((ang+np.pi)*24/(2*np.pi)).astype(int)%24))
  circles.append([float(hh),len(a),float(2*w[2]),float(np.sqrt(np.mean(ff.fun**2))),sec])
 results.append(dict(name=name,axis='XYZ'[axis],bounds=[lo,hi],radial_filter=[rlo,rhi],seed_center=c0,n=len(pts),center=center.tolist(),direction=direction.tolist(),diameter=2*b[4],rms=float(np.sqrt(np.mean(res**2))),p95=float(np.quantile(abs(res),.95)),active=f.active_mask.tolist(),sections=circles))
 ax.scatter(pts[:,2]+h,res,s=2,alpha=.4);ax.axhline(0,color='k');ax.set(title=name,xlabel='XYZ'[axis]+', mm',ylabel='Residual, mm');ax.grid(alpha=.2)
fig.savefig(out/'cylinder_residuals.png',dpi=150)
(out/'geometry_metrics.json').write_text(json.dumps(dict(vertices=int(ok.sum()),faces=int(len(t)),sections=[[k,len(a)] for k,a in arrays.items()],plane=plane,cylinders=results),indent=2))
