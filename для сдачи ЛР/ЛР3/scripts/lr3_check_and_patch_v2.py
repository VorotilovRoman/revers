"""V2 audit; optional tiny-hole repair on separate copy, no geometry removal.
Run from repository root: python scripts/lr3_check_and_patch_v2.py --patch
Requires NumPy, SciPy. Original is never overwritten.
"""
from pathlib import Path
import argparse, hashlib, json
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
EXPECTED='4ce77e8e14b95d714e61b69458e54d3ac16827b0d3481d09052f22415ff3f0d0'
DT=np.dtype([('n','u1'),('v','<i4',(3,))])
def sha(p):
    with open(p,'rb') as f:
        h=hashlib.sha256()
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def read(p):
    with open(p,'rb') as h:
        lines=[]
        while True:
            line=h.readline();assert line
            lines.append(line)
            if line.strip()==b'end_header':break
        header=b''.join(lines); nv=int(next(x.split()[2] for x in lines if x.startswith(b'element vertex ')));nf=int(next(x.split()[2] for x in lines if x.startswith(b'element face ')))
        v=np.fromfile(h,dtype='<f4',count=nv*6).reshape(-1,6);f=np.fromfile(h,dtype=DT,count=nf);assert len(f)==nf and np.all(f['n']==3) and not h.read(1)
    return header,v,f['v'].copy()
def topology(p,f):
    e=np.concatenate([f[:,[0,1]],f[:,[1,2]],f[:,[2,0]]]);n=len(p);key=e.min(1).astype(np.int64)*n+e.max(1);u,ii,c=np.unique(key,return_inverse=True,return_counts=True);di=np.bincount(ii,weights=np.where(e[:,0]<e[:,1],1.,-1.));b=e[c[ii]==1].copy();edges=np.column_stack([u//n,u%n]);mat=coo_matrix((np.ones(len(edges),dtype=np.uint8),(edges[:,0],edges[:,1])),shape=(n,n)).tocsr();nc,lab=connected_components(mat,directed=False)
    return dict(vertices=n,faces=len(f),boundary_edges=int((c==1).sum()),nonmanifold_edges=int((c>2).sum()),inconsistent_regular_edges=int(((c==2)&(di!=0)).sum()),components=int(nc),component_vertex_counts=np.bincount(lab).tolist(),component_face_counts=np.bincount(lab[f[:,0]],minlength=nc).tolist()),b,lab
def normals(p,f):
    q=np.cross(p[f[:,1]]-p[f[:,0]],p[f[:,2]]-p[f[:,0]]);ln=np.linalg.norm(q,axis=1);vn=np.zeros((len(p),3),float)
    for j in range(3):np.add.at(vn,f[:,j],q)
    norm=np.linalg.norm(vn,axis=1); good=norm>0;vn[good]/=norm[good,None]
    return q,ln,vn,good
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--mesh',type=Path,default=Path('scan/alignment_v2/scan_aligned_full_v2.ply'));ap.add_argument('--out',type=Path,default=Path('scan/v2_quality'));ap.add_argument('--patch',action='store_true');a=ap.parse_args()
    assert sha(a.mesh)==EXPECTED,'Unexpected source SHA';a.out.mkdir(parents=True,exist_ok=False)
    header,v,f=read(a.mesh);p=v[:,:3];stats,b,lab=topology(p,f);q,ln,vn,good=normals(p,f);stored=v[:,3:].astype(float);cos=np.clip(np.einsum('ij,ij->i',stored,vn),-1,1);angs=np.degrees(np.arccos(cos));stats.update(duplicate_vertices=len(p)-len(np.unique(p,axis=0)),duplicate_faces=len(f)-len(np.unique(np.sort(f,axis=1),axis=0)),zero_area_faces=int((ln==0).sum()),unreferenced_vertices=len(p)-len(np.unique(f)),nonfinite_coordinates=int((~np.isfinite(p)).sum()),stored_normals_opposite_to_area_weighted=int((cos<0).sum()),stored_vs_recomputed_normal_angle_p50_p95_max_deg=np.quantile(angs,[.5,.95,1]).tolist(),zero_recomputed_normals=int((~good).sum()),component_area_mm2=[float(ln[lab[f[:,0]]==i].sum(dtype=float)/2) for i in range(stats['components'])],component_signed_volume_mm3=[float(np.einsum('ij,ij->i',p[f[lab[f[:,0]]==i,0]].astype(float),q[lab[f[:,0]]==i].astype(float)).sum()/6) for i in range(stats['components'])])
    small=np.argmin(stats['component_vertex_counts']);stats['small_component_bbox_mm']=[p[lab==small].min(0).tolist(),p[lab==small].max(0).tolist()]
    result={'source_sha256':EXPECTED,'original':stats,'boundary_directed_edges':b.tolist()}
    if len(b)==4:
        # Existing oriented boundary reversed for patch; verify single cycle.
        adj={int(end):int(start) for start,end in b};assert len(adj)==4;cy=[min(adj)]
        for _ in range(3):cy.append(adj[cy[-1]])
        assert len(set(cy))==4 and adj[cy[-1]]==cy[0]
        xyz=p[cy].astype(float);ctr=xyz.mean(0);_,_,vh=np.linalg.svd(xyz-ctr);uv=(xyz-ctr)@vh[:2].T; signed=lambda arr: .5*np.sum(arr[:,0]*np.roll(arr[:,1],-1)-arr[:,1]*np.roll(arr[:,0],-1));sa=signed(uv)
        tri=[]
        for pat in [[[0,1,2],[0,2,3]],[[0,1,3],[1,2,3]]]:
            aa=[signed(uv[t]) for t in pat]
            if all(x*sa>0 for x in aa) and abs(sum(aa)-sa)<1e-10:
                ff=np.asarray(cy)[pat];pq=np.cross(p[ff[:,1]]-p[ff[:,0]],p[ff[:,2]]-p[ff[:,0]]);area=np.linalg.norm(pq,axis=1)/2;tri.append((float(area.sum()),ff,pq))
        assert tri,'No valid projected triangulation';ar,ff,pq=min(tri,key=lambda x:x[0]);result['hole']={'cycle_vertex_indices_zero_based':cy,'coordinates_mm':xyz.tolist(),'centroid_mm':ctr.tolist(),'perimeter_mm':float(np.linalg.norm(xyz-np.roll(xyz,1,axis=0),axis=1).sum()),'max_span_mm':float(np.linalg.norm(xyz[:,None]-xyz[None,:],axis=2).max()),'plane_rms_mm':float(np.sqrt(np.mean(((xyz-ctr)@vh[-1])**2))),'projected_area_mm2':abs(sa),'patch_area_mm2':ar,'patch_faces_vertex_indices':ff.tolist()}
        if a.patch:
            nf=np.vstack([f,ff]).astype(np.int32);after,nb,nlab=topology(p,nf)
            if after['boundary_edges'] or after['nonmanifold_edges'] or after['inconsistent_regular_edges'] or after['components']!=stats['components']:
                result['repair_attempt']={'status':'rejected; no mesh exported','topology':after,'reason':'triangulation does not pass edge topology checks'}
                (a.out/'topology.json').write_text(json.dumps(result,indent=2),encoding='utf-8');print(json.dumps(result,indent=2));return
            _,_,nn,ng=normals(p,nf);assert ng.all(); vv=v.copy();vv[:,3:]=nn;out=a.out/'scan_aligned_v2_repair_candidate.ply';hh=header.replace(f'element face {len(f)}'.encode(),f'element face {len(nf)}'.encode());fr=np.empty(len(nf),dtype=DT);fr['n']=3;fr['v']=nf
            with open(out,'wb') as h:h.write(hh);vv.tofile(h);fr.tofile(h)
            _,rv,rf=read(out);assert np.array_equal(rv[:,:3],p) and np.array_equal(rf[:len(f)],f) and np.array_equal(rf[len(f):],ff)
            result['repair_candidate']={'topology':after,'sha256':sha(out),'new_face_indices_zero_based':list(range(len(f),len(nf))),'unchanged_vertex_positions':True,'unchanged_original_faces':True,'vertex_normals_recomputed':'area weighted; no change to coordinates','status':'candidate; patch inferred, not measured; do not use patch for metrology; small component retained'}
    (a.out/'topology.json').write_text(json.dumps(result,indent=2),encoding='utf-8');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
