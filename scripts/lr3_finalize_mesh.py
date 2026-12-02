import argparse,itertools,json
from pathlib import Path
from collections import Counter
import numpy as np
import vtk
from vtk.util.numpy_support import numpy_to_vtk,numpy_to_vtkIdTypeArray,vtk_to_numpy
from shapely.geometry import Polygon,Point,LineString
from shapely.ops import unary_union
from lr3_check_and_patch_v2 import read,topology,normals,sha,DT,EXPECTED
HOLE=[457137,485182,471078,471077]
def polydata(p,f):
    pts=vtk.vtkPoints();pts.SetData(numpy_to_vtk(np.ascontiguousarray(p),deep=True));ca=vtk.vtkCellArray();ca.SetData(numpy_to_vtkIdTypeArray(np.arange(0,3*(len(f)+1),3,dtype=np.int64),deep=True),numpy_to_vtkIdTypeArray(np.ascontiguousarray(f,dtype=np.int64).ravel(),deep=True));o=vtk.vtkPolyData();o.SetPoints(pts);o.SetPolys(ca);return o
def tris(seq):
    if len(seq)<3:yield [];return
    for k in range(1,len(seq)-1):
        for a in tris(seq[:k+1]):
            for b in tris(seq[k:]):yield a+b+[(seq[0],seq[k],seq[-1])]
def bad(a,b,p,tol=1e-6):
    aa,bb=p[a],p[b]; shared=np.intersect1d(a,b); cop=vtk.reference(0);x=[0.]*3;y=[0.]*3;sid=[0.]*2
    hit=vtk.vtkIntersectionPolyDataFilter.TriangleTriangleIntersection(*aa,*bb,cop,x,y,sid,tol)
    if cop:
        _,_,vh=np.linalg.svd(aa-aa.mean(0));inter=Polygon((aa-aa[0])@vh[:2].T).intersection(Polygon((bb-aa[0])@vh[:2].T))
        if inter.area>tol*tol:return True
        if inter.is_empty:return False
        if not len(shared):return True
        uv=(p[shared]-aa[0])@vh[:2].T;allowed=Point(uv[0]) if len(shared)==1 else LineString(uv[:2]);return not inter.difference(allowed.buffer(tol)).is_empty
    if not hit:return False
    if not len(shared):return True
    xy=np.array([x,y]);u=p[shared[0]]
    if len(shared)==1:return np.max(np.linalg.norm(xy-u,axis=1))>tol
    w=p[shared[1]]-u;proj=np.clip((xy-u)@w/(w@w),0,1);return np.max(np.linalg.norm(xy-u-proj[:,None]*w,axis=1))>tol
def nearest(points,p,f):
    surf=polydata(p,f);loc=vtk.vtkStaticCellLocator();loc.SetDataSet(surf);loc.BuildLocator();out=[]
    for x in points:
        q=[0.]*3;ci=vtk.reference(0);si=vtk.reference(0);d=vtk.reference(0.);loc.FindClosestPoint(x,q,ci,si,d);out.append(np.sqrt(float(d)))
    return np.array(out)
def sample(p,f):
    uv=np.array([(i/12,j/12) for i in range(13) for j in range(13-i)]);t=p[f];return (t[:,0,None,:]+uv[None,:,0,None]*(t[:,1]-t[:,0])[:,None,:]+uv[None,:,1,None]*(t[:,2]-t[:,0])[:,None,:]).reshape(-1,3)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--mesh',type=Path,default=Path('scan/alignment_v2/scan_aligned_full_v2.ply'));ap.add_argument('--out',type=Path,default=Path('scan/final'));a=ap.parse_args();assert sha(a.mesh)==EXPECTED;a.out.mkdir(parents=True,exist_ok=False)
    header,v,f=read(a.mesh);p=v[:,:3].astype(float);removed=np.flatnonzero(np.isin(f,HOLE).any(axis=1));old=f[removed];keep=np.ones(len(f),bool);keep[removed]=False;rest=f[keep];e=np.concatenate([old[:,[0,1]],old[:,[1,2]],old[:,[2,0]]]);counts=Counter(map(tuple,np.sort(e,axis=1)));b=[tuple(map(int,x)) for x in e if counts[tuple(sorted(x))]==1 and not all(i in HOLE for i in x)];adj=dict(b);cy=[min(adj)]
    for _ in range(len(b)-1):cy.append(adj[cy[-1]])
    assert len(set(cy))==len(b) and adj[cy[-1]]==cy[0];xyz=p[cy];ctr=xyz.mean(0);_,_,vh=np.linalg.svd(xyz-ctr);uv=(xyz-ctr)@vh[:2].T;polygon=Polygon(uv);assert polygon.is_valid
    lo=xyz.min(0)-1e-6;hi=xyz.max(0)+1e-6;near=[]
    for j in range(0,len(rest),100000):
        t=p[rest[j:j+100000]];near.extend((j+np.flatnonzero(np.all(t.max(1)>=lo,axis=1)&np.all(t.min(1)<=hi,axis=1))).tolist())
    candidates=[];report=[]
    for pat in tris(list(range(len(cy)))):
        ff=np.asarray(cy)[pat];polys=[Polygon(uv[list(x)]) for x in pat]
        if not (all(x.area>1e-10 for x in polys) and abs(sum(x.area for x in polys)-polygon.area)<1e-8 and unary_union(polys).symmetric_difference(polygon).area<1e-8):continue
        ne=np.concatenate([ff[:,[0,1]],ff[:,[1,2]],ff[:,[2,0]]]);nc=Counter(map(tuple,np.sort(ne,axis=1)));internal=[x for x,k in nc.items() if k==2];existing=any(np.any(np.isin(rest[near],x).sum(1)==2) for x in internal)
        hits=[(i,int(j)) for i,x in enumerate(ff) for j in near if bad(x,rest[j],p)];selfhits=[(i,j) for i,j in itertools.combinations(range(len(ff)),2) if bad(ff[i],ff[j],p)]
        areas=np.linalg.norm(np.cross(p[ff[:,1]]-p[ff[:,0]],p[ff[:,2]]-p[ff[:,0]]),axis=1)/2;lengths=np.linalg.norm(p[ff]-np.roll(p[ff],1,axis=1),axis=2);quality=4*np.sqrt(3)*areas/(lengths**2).sum(1)
        report.append(dict(faces=ff.tolist(),existing_diagonal=bool(existing),intersections=hits,patch_self_intersections=selfhits,min_quality=float(quality.min())))
        if not existing and not hits and not selfhits:candidates.append((float(quality.min()),ff))
    print('candidates',len(candidates),'of',len(report),'near',len(near),flush=True);assert candidates,'No safe patch'
    _,patch=max(candidates,key=lambda x:x[0]);nf=np.vstack([rest,patch]);used=np.unique(nf);omitted=np.setdiff1d(np.arange(len(p)),used);mapping=np.full(len(p),-1,dtype=np.int32);mapping[used]=np.arange(len(used));nf=mapping[nf];nv=v[used].copy();newp=nv[:,:3];after,nb,lab=topology(newp,nf);print(after,flush=True);assert after['boundary_edges']==after['nonmanifold_edges']==after['inconsistent_regular_edges']==0 and after['components']==2
    _,ln,vn,good=normals(newp,nf);assert np.all(ln>0) and good.all();nv[:,3:]=vn
    small=int(np.argmin(after['component_vertex_counts']));mainfaces=nf[lab[nf[:,0]]!=small];smallpts=newp[lab==small];surf=polydata(newp,mainfaces);sel=vtk.vtkSelectEnclosedPoints();sel.SetInputData(polydata(smallpts,np.empty((0,3),int)));sel.SetSurfaceData(surf);sel.SetTolerance(1e-8);sel.CheckSurfaceOn();sel.Update();inside=vtk_to_numpy(sel.GetOutput().GetPointData().GetArray('SelectedPoints'));print('inside',inside.sum(),len(inside),flush=True)
    out=a.out/'scan_final.ply';hh=header.replace(f'element vertex {len(v)}'.encode(),f'element vertex {len(nv)}'.encode()).replace(f'element face {len(f)}'.encode(),f'element face {len(nf)}'.encode());fr=np.empty(len(nf),dtype=DT);fr['n']=3;fr['v']=nf
    with out.open('wb') as h:h.write(hh);nv.tofile(h);fr.tofile(h)
    _,rv,rf=read(out);assert np.array_equal(rv[:,:3],v[used,:3]) and np.array_equal(used[rf[:len(rest)]],rest)
    stl=a.out/'scan_final.stl';writer=vtk.vtkSTLWriter();writer.SetFileName(str(stl));writer.SetFileTypeToBinary();writer.SetInputData(polydata(newp,nf));assert writer.Write()==1
    dt=np.dtype([('normal','<f4',(3,)),('v','<f4',(3,3)),('attr','<u2')]);sr=np.memmap(stl,dtype=dt,mode='r',offset=84);assert len(sr)==len(nf) and np.array_equal(sr['v'],newp[nf]);del sr
    d1=nearest(sample(p,old),p,patch);d2=nearest(sample(p,patch),p,old);summary=lambda d:dict(n=len(d),median=float(np.median(d)),p95=float(np.quantile(d,.95)),max=float(d.max()))
    result=dict(source_sha256=EXPECTED,removed_faces=removed.tolist(),removed_unused_vertices=omitted.tolist(),boundary_vertex_indices=cy,boundary_coordinates_mm=xyz.tolist(),new_faces_source_indices=patch.tolist(),new_face_indices_final=list(range(len(rest),len(nf))),candidates=report,retained_neighbor_triangles=len(near),topology=after,unchanged_retained_vertex_coordinates=True,unchanged_retained_faces=True,patch_area_mm2=float(ln[-len(patch):].sum()/2),old_region_area_mm2=float(np.linalg.norm(np.cross(p[old[:,1]]-p[old[:,0]],p[old[:,2]]-p[old[:,0]]),axis=1).sum()/2),old_to_patch_sample_mm=summary(d1),patch_to_old_sample_mm=summary(d2),small_component_inside_main_vertices=int(inside.sum()),small_component_vertices=len(inside),small_component_policy='retained; excluded from metrology',output_sha256={out.name:sha(out),stl.name:sha(stl)},limits='Local intersection checks; no global self-intersection certification; previous CrealityScan patches unknown.')
    (a.out/'repair_metrics.json').write_text(json.dumps(result,indent=2),encoding='utf8')
    regions=dict(coordinate_system='V2',units='mm',mesh_sha256=sha(out),new_patches=[dict(id='R1',face_indices_zero_based=result['new_face_indices_final'],source_removed_faces=removed.tolist(),bbox_mm=[xyz.min(0).tolist(),xyz.max(0).tolist()],exclude_from_measurements=True)],excluded_regions=[dict(id='R1_buffer',center_mm=p[HOLE].mean(0).tolist(),radius_mm=2.0,note='conservative screening radius, not measured extent'),dict(id='R2',reason='unconfirmed separate shell',component_vertex_count=len(smallpts),component_face_count=int((lab[nf[:,0]]==small).sum()),bbox_mm=[smallpts.min(0).tolist(),smallpts.max(0).tolist()],exclude_from_measurements=True)],previous_reconstruction='unknown locations; do not treat uncertain surfaces as measured')
    (a.out/'reconstructed_regions.json').write_text(json.dumps(regions,indent=2),encoding='utf8')
    np.savez_compressed(a.out/'repair_selection.npz',removed_faces=removed,removed_vertices=omitted,new_faces_source=patch,new_faces_final=nf[-len(patch):],source_vertex_indices=used,small_component_vertices=np.flatnonzero(lab==small))
    import matplotlib;matplotlib.use('Agg');import matplotlib.pyplot as plt
    from matplotlib.collections import PolyCollection
    fig,ax=plt.subplots(1,2,figsize=(11,5));coords=(p-ctr)@vh[:2].T
    for i,ff in enumerate([old,patch]):
        ax[i].add_collection(PolyCollection(coords[rest[near]],facecolors='#dce3e8',edgecolors='#8495a4',linewidths=.5));ax[i].add_collection(PolyCollection(coords[ff],facecolors='#e78b79' if i==0 else '#78c7a3',edgecolors='#263746',alpha=.8,linewidths=1));ax[i].plot(*coords[HOLE+[HOLE[0]]].T,'--',color='#a33131',lw=1.6,label='Original open contour');ax[i].plot(*coords[cy+[cy[0]]].T,'-',color='#1264a3',lw=2,label='Preserved boundary');ax[i].set_xlim(uv[:,0].min()-.4,uv[:,0].max()+.4);ax[i].set_ylim(uv[:,1].min()-.4,uv[:,1].max()+.4);ax[i].set_aspect('equal');ax[i].set_xlabel('Local PCA u, mm');ax[i].set_ylabel('Local PCA v, mm');ax[i].set_title(['Before: removed 12 faces','After: inferred patch, 4 faces'][i]);ax[i].legend(loc='lower right',fontsize=8)
    fig.suptitle('V2 local repair — measured boundary retained; patch excluded from metrology');fig.tight_layout();fig.savefig(a.out/'local_repair.png',dpi=160);plt.close(fig)
    print(json.dumps({k:x for k,x in result.items() if k!='candidates'},indent=2),flush=True)
if __name__=='__main__':main()
