"""LR3: plane + two insert contours; specific to the supplied day-1 PLY.
Run from repository root; NumPy, SciPy, Matplotlib. No input file is modified.
The ROI is in original scan coordinates, not a generic automatic detector.
"""
import argparse, hashlib, json
from pathlib import Path
import numpy as np
from scipy.optimize import least_squares

SOURCE = 'scan/source/Mesh_day1_uploaded.ply'
VERIFIED_SHA = '3d0e0605ecaa03235518bf66b7fd8d4985faf40672d517338e3eeed11495dbb8'
FACES = np.dtype([('n','u1'),('v','<i4',(3,))])
STL = np.dtype([('n','<f4',(3,)),('v','<f4',(3,3)),('attr','<u2')])

def hash_file(path):
    h=hashlib.sha256()
    with path.open('rb') as f:
        for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
    return h.hexdigest()

def read_ply(path):
    with path.open('rb') as f:
        header=[]
        while True:
            line=f.readline()
            if not line: raise ValueError('Invalid PLY header')
            header.append(line)
            if line.strip()==b'end_header': break
        h=b''.join(header); lines=h.decode('ascii').splitlines()
        expected=['property float x','property float y','property float z','property float nx','property float ny','property float nz','property list uchar int vertex_indices']
        if lines[1]!='format binary_little_endian 1.0' or [l for l in lines if l.startswith('property ')]!=expected: raise ValueError('Unexpected PLY layout')
        nv=int(next(l for l in lines if l.startswith('element vertex ')).split()[-1]); nf=int(next(l for l in lines if l.startswith('element face ')).split()[-1]); v=np.fromfile(f,dtype='<f4',count=nv*6).reshape(nv,6); faces=np.fromfile(f,dtype=FACES,count=nf)
        if len(faces)!=nf or f.read(1) or not np.all(faces['n']==3) or not np.isfinite(v).all() or faces['v'].min()<0 or faces['v'].max()>=nv: raise ValueError('Invalid PLY data')
    return h,v,faces

def plane(a):
    c=a.mean(0);_,s,vt=np.linalg.svd(a-c,full_matrices=False); n=vt[-1]; n*=np.sign(n[2]); r=(a-c)@n
    if s[1]<1e-8: raise ValueError('Degenerate plane')
    return c,n,float(np.sqrt(np.mean(r*r)))

def roi(p):
    return (p[:,2]<367)&(p[:,1]>-73)&(p[:,1]<-47)&(((p[:,0]>-16)&(p[:,0]<-8))|((p[:,0]>5)&(p[:,0]<10)))

def sample_surface(p,n,fs,density):
    areas=np.empty(len(fs));
    for i in range(0,len(fs),200000):
        tri=p[fs[i:i+200000]];areas[i:i+len(tri)]=np.linalg.norm(np.cross(tri[:,1]-tri[:,0],tri[:,2]-tri[:,0]),axis=1)/2
    total=areas.sum(); count=int(np.ceil(total*density)); rng=np.random.default_rng(2026); idx=rng.choice(len(fs),count,p=areas/total); uv=rng.random((count,2)); flip=uv.sum(1)>1;uv[flip]=1-uv[flip]; w=np.column_stack((1-uv.sum(1),uv)); tri=fs[idx]; pos=np.einsum('ij,ijk->ik',w,p[tri]); normals=np.einsum('ij,ijk->ik',w,n[tri]); lens=np.linalg.norm(normals,axis=1); bad=lens<1e-12
    if np.any(bad):
        t=p[tri[bad]]; normals[bad]=np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]);lens=np.linalg.norm(normals,axis=1)
    if np.any(lens<1e-12): raise ValueError('Zero normals in sample')
    normals/=lens[:,None];return pos,normals,float(total)

def circle_sections(p,fs,c,n,seed):
    # Use an orthonormal basis of the actual plane, not distorted source XY.
    e=np.array([1.,0,0]);e-=e@n*n;e/=np.linalg.norm(e); f=np.cross(n,e); basis=np.column_stack((e,f));d=(p-c)@n
    mask=(np.linalg.norm(p[:,:2]-seed,axis=1)<5)&(p[:,2]<370); tri=fs[np.all(mask[fs],axis=1)]; initial=(np.array([*seed,c[2]])-c)@basis
    rows=[]; contours=[]
    for h in [.25,.4,.6,.8]:
        out=[]
        for i,j in [(0,1),(1,2),(2,0)]:
            u,w=tri[:,i],tri[:,j]; t=(d[u]-h)*(d[w]-h)<0;u,w=u[t],w[t];out.append(p[u]+((h-d[u])/(d[w]-d[u]))[:,None]*(p[w]-p[u]))
        pts=np.unique(np.round(np.concatenate(out),6),axis=0); xy=(pts-c)@basis;rad=np.linalg.norm(xy-initial,axis=1); keep=(rad>.6)&(rad<3.3);xy=xy[keep];pts=pts[keep]
        if len(xy)<30: raise ValueError('Insufficient contour points')
        fit=least_squares(lambda z:np.linalg.norm(xy-z[:2],axis=1)-z[2],[*initial,1.8],loss='soft_l1',f_scale=.12).x;err=np.linalg.norm(xy-fit[:2],axis=1)-fit[2]; ang=np.arctan2(*(xy-fit[:2])[:,::-1].T);bins=len(np.unique(np.floor((ang+np.pi)/(2*np.pi)*24).astype(int)))
        if bins<20 or np.sqrt(np.mean(err**2))>.2: raise ValueError('Unreliable insert contour')
        center=c+basis@fit[:2];rows.append(dict(depth_mm=h,center_on_A=center.tolist(),radius_mm=float(fit[2]),rms_mm=float(np.sqrt(np.mean(err**2))),points=len(pts),angular_bins=bins));contours.append(pts)
    return rows,contours

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--mesh',type=Path,default=Path(SOURCE));ap.add_argument('--outdir',type=Path,default=Path('scan/alignment_v1'));a=ap.parse_args(); src=a.mesh;out=a.outdir
    sha=hash_file(src)
    if sha!=VERIFIED_SHA: raise ValueError(f'Unexpected source SHA256 {sha}; ROI is verified only for {VERIFIED_SHA}')
    if out.exists() and any(out.iterdir()): raise FileExistsError(f'Output directory not empty: {out}')
    out.mkdir(parents=True,exist_ok=True); h,v,faces=read_ply(src); p=v[:,:3].astype(float);fs=faces['v'];norm=v[:,3:].astype(float)
    pos,nn,area=sample_surface(p,norm,fs,12); A=pos[roi(pos)];c,n,rms=plane(A);rawA=p[roi(p)]; _,raw_n,raw_rms=plane(rawA)
    h1,s1=circle_sections(p,fs,c,n,(-22,-66.5));h2,s2=circle_sections(p,fs,c,n,(16,-66.5));u=np.array(h1[1]['center_on_A']);w=np.array(h2[1]['center_on_A']);origin=(u+w)/2;x=w-u;distance=np.linalg.norm(x);x/=distance;y=np.cross(n,x);y/=np.linalg.norm(y); R=np.stack([x,y,n]);M=np.eye(4);M[:3,:3]=R;M[:3,3]=-R@origin
    def tr(q):return (q-origin)@R.T
    transformed=tr(p); after=tr(A);_,na,rmsa=plane(after); # plane() sign by +Z; independent SVD of transformed points
    # Recompute distances along all triangle edges, not just a few landmarks.
    edge_max=0.
    outv=np.column_stack((transformed,norm@R.T)).astype('<f4'); quant=outv[:,:3].astype(float); qerr=float(np.max(np.linalg.norm(quant-transformed,axis=1)))
    for i in range(0,len(fs),150000):
        t=fs[i:i+150000]; before=p[t];aft=quant[t];edge_max=max(edge_max,float(np.max(np.abs(np.linalg.norm(np.roll(before,1,axis=1)-before,axis=2)-np.linalg.norm(np.roll(aft,1,axis=1)-aft,axis=2)))))
    with (out/'scan_aligned_full_v1.ply').open('wb') as f:f.write(h);outv.tofile(f);faces.tofile(f)
    with (out/'scan_aligned_full_v1.stl').open('wb') as f:
        f.write(b'LR3 aligned full mesh; nominal millimetres'.ljust(80,b' '));f.write(len(fs).to_bytes(4,'little'))
        for i in range(0,len(fs),150000):
            t=quant[fs[i:i+150000]]; ntri=np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]);lens=np.linalg.norm(ntri,axis=1);ntri/=np.where(lens>0,lens,1)[:,None];records=np.zeros(len(t),dtype=STL);records['n']=ntri;records['v']=t;records.tofile(f)
    np.savetxt(out/'matrix_321_v1.txt',M,fmt='%.12f');np.savetxt(out/'A.xyz',A,fmt='%.7f');np.savetxt(out/'H1.xyz',s1[1],fmt='%.7f');np.savetxt(out/'H2.xyz',s2[1],fmt='%.7f')
    cloud=np.column_stack((tr(pos),nn@R.T)).astype('<f4')
    with (out/'cloud_aligned_v1.ply').open('wb') as f:f.write(('ply\nformat binary_little_endian 1.0\nelement vertex %d\n'%len(cloud)+'\n'.join('property float '+k for k in ['x','y','z','nx','ny','nz'])+'\nend_header\n').encode());cloud.tofile(f)
    # Local sampling density (actual sample count / selected area on A approximated by projection).
    area_A=(8+5)*26/abs(n[2]);density_A=len(A)/area_A
    report=dict(source_sha256=sha,source_size_bytes=src.stat().st_size,source_path=str(src),method='A plane + H1/H2 contours at 0.4 mm inward; derived 3+1+2 frame',vertices=len(p),faces=len(fs),source_bbox_mm=np.ptp(p,axis=0).tolist(),aligned_bbox_mm=np.ptp(quant,axis=0).tolist(),sample_surface_area_mm2=area,sampled_points=len(pos),global_density_per_mm2=len(pos)/area,A_density_estimate_per_mm2=density_A,A_points=len(A),A_plane_centroid=c.tolist(),A_normal_source=n.tolist(),A_rms_mm=rms,A_raw_vertex_rms_mm=raw_rms,A_raw_normal=raw_n.tolist(),A_normal_after=na.tolist(),A_rms_after_mm=rmsa,A_mean_z_after_mm=float(after[:,2].mean()),H1=h1,H2=h2,center_distance_mm=float(distance),reference_D5_mm=38.5,D5_difference_mm=float(distance-38.5),origin_source=origin.tolist(),matrix=M.tolist(),rotation_determinant=float(np.linalg.det(R)),orthogonality_max_error=float(np.max(abs(R@R.T-np.eye(3)))),float32_max_coordinate_error_mm=qerr,max_edge_length_change_mm=edge_max,limitations=['Nominal mm from scanner; no scanner calibration performed','Circle sections are approximate scan contours, not thread diameters','B/C are derived; no physical interplane angles measured','Previously filled regions not identified; do not claim metrological certification','Only selected A patch local density verified; other critical surfaces need local verification'])
    report['outputs_sha256']={p.name:hash_file(p) for p in out.iterdir() if p.is_file()};(out/'metrics.json').write_text(json.dumps(report,indent=2,ensure_ascii=False),encoding='utf-8')
    # Data-driven illustration in the aligned frame.
    import matplotlib;matplotlib.use('Agg');import matplotlib.pyplot as plt
    fig,ax=plt.subplots(figsize=(10,7));m=(p[:,1]>-78)&(p[:,1]<-37)&(p[:,2]<368);pp=transformed[m];order=np.argsort(-pp[:,2]);g=ax.scatter(pp[order,0],pp[order,1],c=pp[order,2],s=.3,cmap='viridis',vmin=-.15,vmax=1.5);aa=after;ax.scatter(aa[:,0],aa[:,1],s=.9,c='orange',label='A samples');
    for label,pts,ctr,row in [('H1',s1[1],u,h1[1]),('H2',s2[1],w,h2[1])]:
        b=tr(pts);cc=tr(ctr);ax.scatter(b[:,0],b[:,1],s=8,c='red');ax.add_patch(plt.Circle(cc[:2],row['radius_mm'],fill=False,color='white',lw=1.5));ax.annotate(label,cc[:2],xytext=(0,-15),textcoords='offset points',ha='center',color='white',weight='bold')
    ax.axhline(0,color='red',lw=1,label='X');ax.axvline(0,color='cyan',lw=1,label='Y');ax.scatter([0],[0],c='white',s=35,edgecolors='black',label='O');ax.set_aspect('equal');ax.invert_yaxis();ax.set_xlabel('X, mm');ax.set_ylabel('Y, mm');ax.set_title('Mounting datum A and two fitted insert contours (0.4 mm)');ax.legend(loc='lower right');fig.colorbar(g,ax=ax,label='Z relative to A, mm');fig.tight_layout();fig.savefig(out/'datum_alignment.png',dpi=140);plt.close(fig)
    print(json.dumps({k:v for k,v in report.items() if k not in ['H1','H2','outputs_sha256']},indent=2),flush=True)
if __name__=='__main__':main()
