"""LR4 axial terraces; usage: python scripts/lr4_axial_heights.py PLY OUTPUT_JSON."""
import sys,json,hashlib
import numpy as np
from pathlib import Path
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
p=Path(sys.argv[1]);sha=hashlib.sha256(p.read_bytes()).hexdigest()
assert sha=='d9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51'
with p.open('rb') as f:
 while True:
  line=f.readline()
  if not line:raise ValueError('Missing PLY end_header')
  if line.strip()==b'end_header':break
 v=np.fromfile(f,'<f4',1157602*6).reshape(-1,6);t=np.fromfile(f,dtype=[('n','u1'),('i','<i4',(3,))])['i']
_,lab=connected_components(coo_matrix((np.ones(len(t)*2,dtype=bool),(t[:,[0,1]].ravel(),t[:,[1,2]].ravel())),shape=(len(v),len(v))).tocsr(),directed=False)
ok=(lab==np.bincount(lab).argmax())&(np.linalg.norm(v[:,:3]-[-21.784461975,64.641546249,-11.221804619],axis=1)>2)
q=v[ok];x,y,z,nx,ny,nz=q.T;planes=[]
for name,h,sgn in [('P0',-10.1,-1),('P1',29.85,1),('P2',44.7,-1),('P3',49.65,-1),('P4',109.2,-1),('P5',119.25,1)]:
 a=q[(abs(y-h)<.6)&(sgn*ny>.9),:3].astype(float);c=a.mean(0);_,_,vh=np.linalg.svd(a-c,full_matrices=False);n=vh[-1];n*=np.sign(n[1]);res=(a-c)@n
 med=[float(np.median(a[abs(a[:,2]-zc)<1,1])) for zc in [-8,-4,0,4,8]]
 planes.append(dict(id=name,h=h,sign=sgn,n=len(a),center=c.tolist(),normal=n.tolist(),rms=float(np.sqrt(np.mean(res**2))),medians=med))
rows=[]
for i,j in [(0,1),(1,2),(2,3),(3,4),(4,5),(1,3)]:
 a=np.array(planes[j]['medians'])-planes[i]['medians'];rows.append(dict(pair=[planes[i]['id'],planes[j]['id']],values=a.tolist(),mean=float(a.mean()),range=float(np.ptp(a)),sd=float(a.std(ddof=1))))
Path(sys.argv[2]).write_text(json.dumps(dict(sha256=sha,vertices=int(ok.sum()),planes=planes,rows=rows),indent=2))
