"""LR4 catalog follow-up. Python + NumPy + SciPy + Matplotlib.
Usage: python scripts/lr4_catalog_followup.py scan/final/scan_final.ply OUTPUT_DIR
"""
import sys,hashlib,json
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
p=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
sha=hashlib.sha256(p.read_bytes()).hexdigest()
assert sha=="d9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51"
with p.open("rb") as f:
 while f.readline().strip()!=b'end_header':pass
 v=np.fromfile(f,dtype='<f4',count=1157602*6).reshape(-1,6)
 t=np.fromfile(f,dtype=[('n','u1'),('i','<i4',(3,))])['i']
_,lab=connected_components(coo_matrix((np.ones(len(t)*2,dtype=bool),(t[:,[0,1]].ravel(),t[:,[1,2]].ravel())),shape=(len(v),len(v))).tocsr(),directed=False)
ok=(lab==np.bincount(lab).argmax())&(np.linalg.norm(v[:,:3]-[-21.784461975,64.641546249,-11.221804619],axis=1)>2)
q=v[ok];x,y,z,nx,ny,nz=q.T
rows=[];fig,ax=plt.subplots(figsize=(8,7),layout='constrained')
for h in [76,78,80,82,84,86,88]:
 a=q[abs(y-h)<.125,:3];rows.append([h,len(a),*np.ptp(a[:,[0,2]],axis=0).tolist()]);ax.scatter(a[:,0],a[:,2],s=.7,label=str(h))
ax.set(xlabel='X, mm',ylabel='Z, mm',aspect='equal',title='Cylinder body: seven XZ slices (0.25 mm)');ax.legend(title='Y, mm');ax.grid(alpha=.2)
fig.savefig(out/'body_sections.png',dpi=180);plt.close(fig)
adapter=[]
for h in range(36,46):
 a=q[(abs(y-h)<.125)&(abs(x)<6)&(abs(z)>8)&(abs(nz)>.85)];b=a[a[:,2]<0];c=a[a[:,2]>0]
 if len(b) and len(c):adapter.append([h,len(b),len(c),float(np.median(c[:,2])-np.median(b[:,2])),float(np.std(b[:,2])),float(np.std(c[:,2]))])
def stats(a):
 return dict(mean=float(np.mean(a)),range=float(np.ptp(a)),sample_sd=float(np.std(a,ddof=1)))
result=dict(source_sha256=sha,vertices_after_exclusions=int(ok.sum()),thickness_mm=.25,body_columns=['Y','n','X_extent','Z_extent'],body=rows,body_stats={'E':stats(np.array(rows)[:,2]),'W':stats(np.array(rows)[:,3])},adapter_columns=['Y','n_negZ','n_posZ','median_distance','sd_negZ_population','sd_posZ_population'],adapter=adapter,adapter_selected_Y=list(range(38,45)),adapter_stats=stats([a[3] for a in adapter if 38<=a[0]<=44]))
(out/'catalog_followup.json').write_text(json.dumps(result,indent=2))
fig,ax=plt.subplots(figsize=(11,5),layout='constrained');a=q[::9];ax.scatter(a[:,1],a[:,0],s=.2,c=a[:,2],cmap='viridis');ax.set(xlabel='Y, mm',ylabel='X, mm',title='XY projection: axial transitions');ax.axvspan(60,109,alpha=.15,color='orange',label='candidate visible metal region');ax.legend();ax.set_aspect('equal');fig.savefig(out/'axial_transition.png',dpi=180);plt.close(fig)
