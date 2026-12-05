"""LR4 mounting diagnostic: python scripts/lr4_mounting_check.py PLY OUTPUT_JSON"""
import sys,json,hashlib
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.optimize import least_squares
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
q=v[ok];y=q[:,1];rows=[]
for h in np.arange(49.25,51.51,.25):
 for k,seed in enumerate([(-20,20),(20,20),(-20,-20),(20,-20)],1):
  d=q[:,[0,2]]-seed;r=np.linalg.norm(d,axis=1);inward=np.sum(d*q[:,[3,5]],axis=1)/np.maximum(r,1e-9)
  a=d[(abs(y-h)<.125)&(r>1.5)&(r<4)&(inward<-.65)]
  if len(a)<10:continue
  f=least_squares(lambda b:np.linalg.norm(a-b[:2],axis=1)-b[2],[0,0,2.75],bounds=([-1.5,-1.5,.5],[1.5,1.5,4]))
  b=f.x;ang=np.arctan2(*(a-b[:2]).T[::-1]);sec=len(np.unique(np.floor((ang+np.pi)*24/(2*np.pi)).astype(int)%24));rms=np.sqrt(np.mean(f.fun**2))
  rows.append([float(h),k,len(a),*(b[:2]+seed).tolist(),float(2*b[2]),float(rms),sec,bool(sec>=22 and rms<=.2 and not f.active_mask.any())])
Path(sys.argv[2]).write_text(json.dumps(dict(sha256=sha,columns=['Y','zone','n','cx','cz','diameter','rms','sectors','accepted'],rows=rows),indent=2))
