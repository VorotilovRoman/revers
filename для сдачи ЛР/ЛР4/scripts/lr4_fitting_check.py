"""LR4 fitting hexagon check. Usage: python scripts/lr4_fitting_check.py PLY OUT
Dependencies: numpy scipy matplotlib. Output: full JSON and PNG.
"""
import sys, hashlib,json
from pathlib import Path
import numpy as np
from scipy.optimize import least_squares
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
p=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
sha=hashlib.sha256(p.read_bytes()).hexdigest();assert sha=='d9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51'
with p.open('rb') as f:
 while f.readline().strip()!=b'end_header':pass
 q=np.fromfile(f,'<f4',1157602*6).reshape(-1,6)
 t=np.fromfile(f,dtype=[('n','u1'),('i','<i4',(3,))])['i']
_,lab=connected_components(coo_matrix((np.ones(len(t)*2,dtype=bool),(t[:,[0,1]].ravel(),t[:,[1,2]].ravel())),shape=(len(q),len(q))).tocsr(),directed=False)
ok=(lab==np.bincount(lab).argmax())&(np.linalg.norm(q[:,:3]-[-21.784461975,64.641546249,-11.221804619],axis=1)>2);q=q[ok];results=[]
fig,axs=plt.subplots(2,5,figsize=(15,6),layout='constrained')
for i,(cx,cy) in enumerate([(.261387,68.007746),(.673496,98.410476)]):
 seed=np.array([cx,cy]); rr=np.linalg.norm(q[:,:2]-seed,axis=1); rows=[]
 for j,z in enumerate([-36.8,-36,-35.2,-34.4,-33.6]):
  a=q[(abs(q[:,2]-z)<.15)&(rr>3)&(rr<7),:2].astype(float)-seed
  def fun(b):
   ang=b[2]+np.arange(6)*np.pi/3;n=np.column_stack((np.cos(ang),np.sin(ang)))
   return np.max((a-b[:2])@n.T,axis=1)-b[3]
  fits=[least_squares(fun,[0,0,v,5],bounds=([-1,-1,-np.pi,3],[1,1,np.pi,7]),loss='soft_l1',f_scale=.1) for v in np.linspace(0,np.pi/3,7)]
  f=min(fits,key=lambda f:f.cost);b=f.x;ang=b[2]+np.arange(6)*np.pi/3;n=np.column_stack((np.cos(ang),np.sin(ang)));v=(a-b[:2])@n.T;labels=v.argmax(1);counts=np.bincount(labels,minlength=6);offs=[]
  for k in range(6):
   sel=(labels==k)&(abs(v[:,k]-b[3])<.2)&(abs((a-b[:2])@np.array([-n[k,1],n[k,0]]))<b[3]*.35)
   offs.append([int(sel.sum()),float(np.median(v[sel,k])) if sel.any() else None])
  pairs=[offs[k][1]+offs[k+3][1] if min(offs[k][0],offs[k+3][0])>=5 else None for k in range(3)]
  row=dict(z=z,n=len(a),center=(b[:2]+seed).tolist(),angle_deg=float(np.degrees(b[2])%60),S=float(2*b[3]),rms=float(np.sqrt(np.mean(f.fun**2))),counts=counts.tolist(),central_faces=offs,pairs=pairs);rows.append(row)
  ax=axs[i,j];ax.scatter(*a.T,s=3);ang=b[2]+np.pi/6+np.arange(7)*np.pi/3;poly=b[:2]+b[3]/np.cos(np.pi/6)*np.column_stack((np.cos(ang),np.sin(ang)));ax.plot(*poly.T);ax.set(aspect='equal',xlim=(-7,7),ylim=(-7,7),title=f'F{i+1}, Z={z}\nS={2*b[3]:.2f}, RMS={row["rms"]:.2f}');ax.grid(alpha=.2)
 results.append(rows)
fig.savefig(out/'hex_sections.png',dpi=160);(out/'hex_metrics.json').write_text(json.dumps(dict(sha256=sha,vertices=int(ok.sum()),thickness=.3,results=results),indent=2));print(json.dumps(results))
