"""LR4 full-mesh follow-up. python scripts/lr4_closeout_geometry.py PLY OUTPUT_JSON"""
import sys,json,hashlib
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.spatial import cKDTree
p=Path(sys.argv[1]);sha=hashlib.sha256(p.read_bytes()).hexdigest()
assert sha=='d9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51'
with p.open('rb') as f:
 while True:
  line=f.readline()
  if not line: raise ValueError('Missing PLY end_header')
  if line.strip()==b'end_header':break
 v=np.fromfile(f,'<f4',1157602*6).reshape(-1,6)
 t=np.fromfile(f,dtype=[('n','u1'),('i','<i4',(3,))])['i']
_,lab=connected_components(coo_matrix((np.ones(len(t)*2,dtype=bool),(t[:,[0,1]].ravel(),t[:,[1,2]].ravel())),shape=(len(v),len(v))).tocsr(),directed=False)
q=v[(lab==np.bincount(lab).argmax())&(np.linalg.norm(v[:,:3]-[-21.784461975,64.641546249,-11.221804619],axis=1)>2)].astype(float)
x,y,z,nx,ny,nz=q.T
b=q[y>109.8];base=[b[np.argmin(b[:,0])].tolist(),b[np.argmax(b[:,0])].tolist()]
height=[q[np.argmin(y)].tolist(),q[np.argmax(y)].tolist()]
tree=cKDTree(q[:,:3]);density=[];tiles=[]
masks=[('A2',(abs(z-19.7455)<.2)&(nz>.85)&(y>-6)&(y<17))]
for k,(cx,cy,cz) in enumerate([(-18.391,.196,-19.745),(19.462,.035,-19.725),(-19.327,-.196,19.741),(18.256,-.036,19.723)],1):
 masks.append(('H'+str(k),(np.hypot(x-cx,y-cy)<4)&(abs(z-cz)<2)))
for k,(cx,cy) in enumerate([(.3,68),(.6,98.4)],1):
 masks.append(('F'+str(k),(np.hypot(x-cx,y-cy)<7)&(z<-33)&(z>-37)))
for name,mask in masks:
 a=q[mask,:3];dist=tree.query(a,k=2)[0][:,1]
 density.append([name,len(a),float(dist.mean()),float(np.median(dist)),*np.quantile(dist,[.05,.95]).tolist()])
 if name=='A2':
  for lo,hi in [(-6,0),(0,6),(6,12),(12,17),(-6,17)]:
   b=a[(a[:,1]>=lo)&(a[:,1]<hi)];c=b.mean(0);n=np.linalg.svd(b-c,full_matrices=False)[2][-1];e=(b-c)@n
   tiles.append([lo,hi,len(b),float(np.sqrt(np.mean(e**2))),float(np.quantile(abs(e),.95))])
Path(sys.argv[2]).write_text(json.dumps(dict(sha256=sha,vertices=len(q),base=base,height=height,density=density,A2_tiles=tiles),indent=2))
