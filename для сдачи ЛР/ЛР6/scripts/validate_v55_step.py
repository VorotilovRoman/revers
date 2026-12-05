import cadquery as cq, numpy as np, json,struct
from pathlib import Path
import vtk
from vtk.util.numpy_support import numpy_to_vtk,numpy_to_vtkIdTypeArray
root=Path(__file__).resolve().parents[1];p=root/'export/STEP/Zahvat_V55_OCCT.step'
rpath=p.with_name('Zahvat_V55_OCCT_validation.json');r=json.loads(rpath.read_text())
parts=cq.importers.importStep(str(p)).val().Solids()
a=[(s.Volume(),s.BoundingBox()) for s in parts]
# Match each imported body to its original reconstructed OCCT body by bbox + volume.
remaining=list(range(len(a)));maxvol=0;maxbbox=0
for rec in r['native_comparison']:
 ref=np.array(rec['occt_bounds_mm'])
 def bounds(b):return np.array([b.xmin,b.ymin,b.zmin,b.xmax,b.ymax,b.zmax])
 k=min(remaining,key=lambda i:np.max(abs(bounds(a[i][1])-ref))+abs(a[i][0]-rec['occt_volume_mm3'])/max(1,rec['occt_volume_mm3']))
 remaining.remove(k);maxvol=max(maxvol,abs(a[k][0]-rec['occt_volume_mm3']));maxbbox=max(maxbbox,float(np.max(abs(bounds(a[k][1])-ref))))
# Only intersect pairs with positive overlap in bounding-box interiors; all others excluded mathematically.
test=0;overlap=[];tol=1e-5
for i,s in enumerate(parts):
 for j,t in enumerate(parts[:i]):
  x,y=a[i][1],a[j][1]
  common=[min(getattr(x,k+'max'),getattr(y,k+'max'))-max(getattr(x,k+'min'),getattr(y,k+'min')) for k in ['x','y','z']]
  if min(common)<tol:continue
  test+=1
  v=s.intersect(t).Volume()
  if v>1e-5:overlap.append([i,j,v])
print('roundtrip max',maxvol,maxbbox,'interference',test,overlap,flush=True)
# Use two independently tessellated surfaces and exact closest-point queries on triangles.
def vtk_mesh(verts,faces):
 pts=vtk.vtkPoints();pts.SetData(numpy_to_vtk(np.ascontiguousarray(verts),deep=True))
 cell=vtk.vtkCellArray();cell.SetCells(len(faces),numpy_to_vtkIdTypeArray(np.ascontiguousarray(np.c_[np.full(len(faces),3),faces].ravel(),dtype=np.int64),deep=True))
 pd=vtk.vtkPolyData();pd.SetPoints(pts);pd.SetPolys(cell);return pd
tri=[];vlist=[];n=0
for s in parts:
 v,f=s.tessellate(.03,.10);vlist.append(np.array([x.toTuple() for x in v]));tri.append(np.array(f)+n);n+=len(v)
v=np.concatenate(vlist);f=np.concatenate(tri);stp=vtk_mesh(v,f)
b=(root/'scan/lr6/v55_native/cad_v55_fixed.stl').read_bytes()
orig=np.frombuffer(b,dtype=np.dtype([('n','<f4',(3,)),('v','<f4',(3,3)),('a','<u2')]),offset=84)['v'].astype(float)
orig_pd=vtk_mesh(orig.reshape(-1,3),np.arange(len(orig)*3).reshape(-1,3))
rng=np.random.default_rng(20261206)
def sample(t,n=30000):
 area=np.linalg.norm(np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]),axis=1);k=rng.choice(len(t),n,p=area/area.sum())
 q=rng.random((n,2));q[q.sum(1)>1]=1-q[q.sum(1)>1];return t[k,0]+q[:,0,None]*(t[k,1]-t[k,0])+q[:,1,None]*(t[k,2]-t[k,0])
def distance(p,pd):
 loc=vtk.vtkStaticCellLocator();loc.SetDataSet(pd);loc.BuildLocator();res=[]
 cp=[0.,0.,0.];cell=vtk.reference(0);sub=vtk.reference(0);d=vtk.reference(0.)
 for x in p:loc.FindClosestPoint(x,cp,cell,sub,d);res.append(float(d)**.5)
 d=np.array(res);return {'n':len(d),'rms_mm':float(np.sqrt(np.mean(d*d))),'p95_mm':float(np.percentile(d,95)),'max_mm':float(d.max())}
r['post_import']={'max_abs_body_volume_delta_mm3':maxvol,'max_bbox_delta_mm':maxbbox,'pair_count':325,'boolean_test_count':test,'overlaps_above_1e_5_mm3':overlap,'bbox_excluded_count':325-test,'tessellated_comparison':{'stl_to_step_mesh':distance(sample(orig),stp),'step_mesh_to_stl':distance(sample(v[f]),orig_pd),'step_tessellation_linear_mm':.03,'step_tessellation_angular_rad':.1}}
# Original STLOUT surface lacks coincident contact faces. Fuse solely for comparison,
# not for export: the exchange file deliberately retains all 26 independent bodies.
joint=parts[0].fuse(*parts[1:]).clean()
assert joint.isValid()
tri=[];vlist=[];n=0
for s in joint.Solids():
 vv,ff=s.tessellate(.03,.10);vlist.append(np.array([x.toTuple() for x in vv]));tri.append(np.array(ff)+n);n+=len(vv)
v=np.concatenate(vlist);f=np.concatenate(tri);union_pd=vtk_mesh(v,f)
rng=np.random.default_rng(20261206)
r['post_import']['union_external_surface_comparison']={'solid_count':len(joint.Solids()),'valid':joint.isValid(),'stl_to_union_mesh':distance(sample(orig),union_pd),'union_mesh_to_stl':distance(sample(v[f]),orig_pd)}
r['source_sha256']={str(q.relative_to(root)):__import__('hashlib').sha256(q.read_bytes()).hexdigest() for q in [root/'model/00_Модель_захвата/Zahvat_Parametric_V5_5_candidate.lsp',root/'model/00_Модель_захвата/Zahvat_Parametric_V5_5_test.dwg',root/'scan/lr6/v55_native/cad_v55_fixed.stl',root/'scan/lr6/v55_native/autocad_accept.log']}
assert not overlap and maxvol<.0001 and maxbbox<.001
assert max(r['post_import']['union_external_surface_comparison'][k]['max_mm'] for k in ['stl_to_union_mesh','union_mesh_to_stl'])<.02
rpath.write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r['post_import'],indent=2),flush=True)
