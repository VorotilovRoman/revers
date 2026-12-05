import argparse,json
from pathlib import Path
import numpy as np
from scipy.optimize import least_squares
from lr3_align_mount import read_ply,plane,hash_file,sample_surface,STL,VERIFIED_SHA,roi

def sections(p,fs,c,n,seed,side):
    inward=n*side; e=np.array([1.,0,0]);e-=e@n*n;e/=np.linalg.norm(e);f=np.cross(n,e);basis=np.column_stack([e,f]);d=(p-c)@inward
    mask=(np.linalg.norm(p[:,:2]-seed,axis=1)<5)&(abs(d)<4); tri=fs[np.all(mask[fs],axis=1)];initial=(np.array([*seed,c[2]])-c)@basis
    rows=[]; points=[]
    for h in np.arange(.2,1.21,.1):
        out=[]
        for i,j in [(0,1),(1,2),(2,0)]:
            u,w=tri[:,i],tri[:,j];t=(d[u]-h)*(d[w]-h)<0;u,w=u[t],w[t];out.append(p[u]+((h-d[u])/(d[w]-d[u]))[:,None]*(p[w]-p[u]))
        pts=np.unique(np.round(np.concatenate(out),6),axis=0);xy=(pts-c)@basis;rad=np.linalg.norm(xy-initial,axis=1);keep=(rad>.6)&(rad<3.3);xy=xy[keep];pts=pts[keep]
        if len(xy)<30:continue
        fit=least_squares(lambda z:np.linalg.norm(xy-z[:2],axis=1)-z[2],[*initial,1.8],loss='soft_l1',f_scale=.12).x;err=np.linalg.norm(xy-fit[:2],axis=1)-fit[2];ang=np.arctan2(*(xy-fit[:2])[:,::-1].T);bins=len(np.unique(np.floor((ang+np.pi)/(2*np.pi)*24).astype(int)%24)); rms=float(np.sqrt(np.mean(err**2)))
        rows.append(dict(depth_mm=round(float(h),2),center=(c+basis@fit[:2]).tolist(),radius_mm=float(fit[2]),rms_mm=rms,bins=bins,points=len(pts),accepted=bool(bins>=22 and rms<=.2 and .8<fit[2]<3)));points.append(pts)
    return rows,points

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--mesh',type=Path,default=Path('scan/source/Mesh_day1_uploaded.ply'));ap.add_argument('--outdir',type=Path,default=Path('scan/alignment_v2'));ap.add_argument('--inspect',action='store_true');a=ap.parse_args();src=a.mesh;out=a.outdir
    if hash_file(src)!=VERIFIED_SHA:raise ValueError('Unexpected source hash; ROI specific to verified mesh')
    h,v,faces=read_ply(src);p=v[:,:3].astype(float);fs=faces['v'];norm=v[:,3:].astype(float)
    mask1=roi(p);mask2=(p[:,2]>398)&(p[:,1]>-73)&(p[:,1]<-47)&(((p[:,0]>-16)&(p[:,0]<-8))|((p[:,0]>5)&(p[:,0]<10)))
    c1,n1,r1=plane(p[mask1]);c2,n2,r2=plane(p[mask2]);n=(n1+n2)/np.linalg.norm(n1+n2);mid=(c1+c2)/2
    fits=[sections(p,fs,c1,n1,(-22,-66.5),1),sections(p,fs,c1,n1,(16,-66.5),1),sections(p,fs,c2,n2,(-24,-68),-1),sections(p,fs,c2,n2,(14,-68),-1)]
    for i,(rows,_) in enumerate(fits):
        print('H',i+1,[(r['depth_mm'],round(r['rms_mm'],3),r['bins'],[round(x,3) for x in r['center'][:2]],r['accepted']) for r in rows],flush=True)
    if a.inspect:return
    # Identify common depths, then average accepted levels separately per insert; equal weights per insert.
    common=sorted(set.intersection(*[{r['depth_mm'] for r in rows if r['accepted']} for rows,_ in fits]));print('Common depths',common,flush=True)
    selected=[[r for r in rows if r['accepted']] for rows,_ in fits]
    if min(map(len,selected))<2:raise ValueError('Insufficient reliable depths')
    centers=np.array([np.mean([r['center'] for r in rows],axis=0) for rows in selected]);
    sensitivity=[float(np.max(np.linalg.norm(np.array([r['center'] for r in rows])-center,axis=1))) for rows,center in zip(selected,centers)]
    common_delta=[float(np.linalg.norm(np.array(next(r['center'] for r in rows if r['depth_mm']==common[0]))-center)) for rows,center in zip(selected,centers)] if common else [];  directions=centers[[1,3]]-centers[[0,2]]; projected=directions-(directions@n)[:,None]*n; lengths=np.linalg.norm(projected,axis=1);unit=projected/lengths[:,None];x=unit.sum(0);x/=np.linalg.norm(x);y=np.cross(n,x);y/=np.linalg.norm(y);o=centers.mean(0);o-=((o-mid)@n)*n;R=np.stack([x,y,n]);M=np.eye(4);M[:3,:3]=R;M[:3,3]=-R@o
    def tr(q):return (q-o)@R.T
    if out.exists() and any(out.iterdir()):raise FileExistsError(out)
    out.mkdir(parents=True,exist_ok=True);q=tr(p);outv=np.column_stack([q,norm@R.T]).astype('<f4');quant=outv[:,:3].astype(float);edge_max=0.
    for i in range(0,len(fs),150000):
        t=fs[i:i+150000];before=p[t];after=quant[t];edge_max=max(edge_max,float(np.max(np.abs(np.linalg.norm(np.roll(before,1,axis=1)-before,axis=2)-np.linalg.norm(np.roll(after,1,axis=1)-after,axis=2)))))
    ply=out/'scan_aligned_full_v2.ply';stl=out/'scan_aligned_full_v2.stl'
    with ply.open('wb') as f:f.write(h);outv.tofile(f);faces.tofile(f)
    with stl.open('wb') as f:
        f.write(b'LR3 bilateral V2 full mesh; nominal mm'.ljust(80,b' '));f.write(len(fs).to_bytes(4,'little'))
        for i in range(0,len(fs),150000):
            t=quant[fs[i:i+150000]];nt=np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]);ln=np.linalg.norm(nt,axis=1);nt/=np.where(ln>0,ln,1)[:,None];rec=np.zeros(len(t),dtype=STL);rec['n']=nt;rec['v']=t;rec.tofile(f)
    _,rv,rf=read_ply(ply);assert np.array_equal(rf,faces) and np.array_equal(rv,outv)
    sr=np.memmap(stl,dtype=STL,mode='r',offset=84,shape=(len(fs),));assert all(np.array_equal(sr['v'][i:i+150000],outv[fs[i:i+150000],:3]) for i in range(0,len(fs),150000))
    pos,nn,area=sample_surface(p,norm,fs,12);m1=roi(pos);m2=(pos[:,2]>398)&(pos[:,1]>-73)&(pos[:,1]<-47)&(((pos[:,0]>-16)&(pos[:,0]<-8))|((pos[:,0]>5)&(pos[:,0]<10)))
    cloud=np.column_stack([tr(pos),nn@R.T]).astype('<f4')
    with (out/'cloud_aligned_v2.ply').open('wb') as f:f.write(('ply\nformat binary_little_endian 1.0\nelement vertex %d\n'%len(cloud)+'\n'.join('property float '+k for k in ['x','y','z','nx','ny','nz'])+'\nend_header\n').encode());cloud.tofile(f)
    for name,mask in [('A1',m1),('A2',m2)]:np.savetxt(out/(name+'.xyz'),pos[mask],fmt='%.7f')
    for i,(rows,pts) in enumerate(fits):
        for row,points in zip(rows,pts):
            if row['accepted']:np.savetxt(out/f'H{i+1}_{row["depth_mm"]:.2f}.xyz',points,fmt='%.7f')
    np.savetxt(out/'matrix_v2.txt',M,fmt='%.12f');np.savetxt(out/'centers_source.xyz',centers,fmt='%.9f')
    ac1,an1,ar1=plane(rv[mask1,:3].astype(float));ac2,an2,ar2=plane(rv[mask2,:3].astype(float));an=(an1+an2)/np.linalg.norm(an1+an2);cc=tr(centers);pair_mid=(cc[[0,2]]+cc[[1,3]])/2
    metrics=dict(source_sha256=hash_file(src),vertices=len(p),faces=len(fs),common_depths_mm=common,accepted_depths_mm=[[r['depth_mm'] for r in rows] for rows in selected],center_max_deviation_mm=sensitivity,common_depth_center_delta_mm=common_delta,sections=[r for r,_ in fits],centers_source=centers.tolist(),centers_aligned=cc.tolist(),pair_distances_projected_mm=lengths.tolist(),pair_angle_deg=float(np.degrees(np.arccos(np.clip(unit[0]@unit[1],-1,1)))),pair_midpoint_offset_xy_mm=(pair_mid[1,:2]-pair_mid[0,:2]).tolist(),A1_rms_mm=r1,A2_rms_mm=r2,plane_angle_deg=float(np.degrees(np.arccos(np.clip(n1@n2,-1,1)))),centroid_distance_mm=float((c2-c1)@n),after_normals=[an1.tolist(),an2.tolist()],after_mean_normal=an.tolist(),after_centroid_z=[float(ac1[2]),float(ac2[2])],after_rms=[ar1,ar2],rotation_determinant=float(np.linalg.det(R)),matrix=M.tolist(),max_edge_length_change_mm=edge_max,sample_count=len(pos),sample_area_mm2=area,patch_counts=[int(m1.sum()),int(m2.sum())],patch_density_estimate=[float(m1.sum()*abs(n1[2])/338),float(m2.sum()*abs(n2[2])/338)],source_bbox_mm=np.ptp(p,axis=0).tolist(),aligned_bbox_mm=np.ptp(quant,axis=0).tolist(),output_sha256={f.name:hash_file(f) for f in out.iterdir() if f.is_file()})
    (out/'metrics.json').write_text(json.dumps(metrics,indent=2),encoding='utf8');print(json.dumps({k:v for k,v in metrics.items() if k not in ('sections','output_sha256')},indent=2),flush=True)
    import matplotlib;matplotlib.use('Agg');import matplotlib.pyplot as plt
    fig,axs=plt.subplots(1,2,figsize=(12,5),sharex=True,sharey=True)
    for j,ax in enumerate(axs):
        mask=(p[:,1]>-78)&(p[:,1]<-37)&((p[:,2]<368) if j==0 else (p[:,2]>398));pts=q[mask];depth=(pts[:,2]-ac1[2]) if j==0 else (ac2[2]-pts[:,2]);ax.scatter(pts[:,0],pts[:,1],c=depth,s=.35,cmap='viridis',vmin=-.2,vmax=2);ax.scatter(cc[2*j:2*j+2,0],cc[2*j:2*j+2,1],c='red',marker='+',s=100);ax.plot(cc[2*j:2*j+2,0],cc[2*j:2*j+2,1],c='orange');ax.axhline(0,c='red',lw=.8);ax.axvline(0,c='cyan',lw=.8);ax.set_title('A'+str(j+1)+' — aligned, multi-depth fits');ax.set_aspect('equal');ax.set_xlabel('X, mm');ax.set_ylabel('Y, mm')
    fig.tight_layout();fig.savefig(out/'bilateral_alignment.png',dpi=150);plt.close(fig)
    fig,axs=plt.subplots(1,2,figsize=(11,4));
    for i,(rows,_) in enumerate(fits):
        axs[0].plot([r['depth_mm'] for r in rows],[r['rms_mm'] for r in rows],marker='o',label=f'H{i+1}');axs[1].plot([r['depth_mm'] for r in rows],[r['bins'] for r in rows],marker='o',label=f'H{i+1}')
    for ax in axs:ax.set_xlabel('Depth, mm');ax.legend();ax.grid(alpha=.25)
    axs[0].set_ylabel('Circle RMS, mm');axs[1].set_ylabel('Occupied angular sectors / 24');fig.tight_layout();fig.savefig(out/'section_quality.png',dpi=150)
if __name__=='__main__':main()
