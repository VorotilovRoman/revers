"""Rigid scan comparison, final ICP excludes mounting block. Run from repository root."""
import argparse,itertools,json
from pathlib import Path
import numpy as np
from scipy.spatial import cKDTree
from scipy.spatial.transform import Rotation
from lr3_align_mount import read_ply, STL, hash_file, plane
from lr3_align_bilateral import sections

def sample(p,f,n,seed):
 t=p[f]; a=np.linalg.norm(np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]),axis=1); rng=np.random.default_rng(seed); t=t[rng.choice(len(f),n,p=a/a.sum())]; uv=rng.random((n,2));flip=uv.sum(1)>1;uv[flip]=1-uv[flip];q=t[:,0]+uv[:,0,None]*(t[:,1]-t[:,0])+uv[:,1,None]*(t[:,2]-t[:,0]);nn=np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]);nn/=np.linalg.norm(nn,axis=1)[:,None];return q,nn,float(a.sum()/2)
def icp(src,dst,tree,r,t,it,trim,nn=None,body=False):
 for i in range(it):
  q=src@r.T+t;d,j=tree.query(q,workers=4);keep=(q[:,1]>30)&(dst[j,1]>30) if body else np.ones(len(q),bool);keep &= d<=np.quantile(d[keep],trim);a=q[keep];b=dst[j[keep]]
  if len(a)<100:raise ValueError('insufficient overlap')
  if nn is None:
   ac=a.mean(0);bc=b.mean(0);u,s,v=np.linalg.svd((a-ac).T@(b-bc));dr=v.T@u.T
   if np.linalg.det(dr)<0:v[-1]*=-1;dr=v.T@u.T
   dt=bc-dr@ac
  else:
   n=nn[j[keep]];res=np.einsum('ij,ij->i',a-b,n);w=np.sqrt(np.minimum(1,.3/np.maximum(abs(res),1e-12)));J=np.column_stack([np.cross(a,n),n]);step=np.linalg.lstsq(J*w[:,None],-res*w,rcond=None)[0];dr=Rotation.from_rotvec(step[:3]).as_matrix();dt=step[3:]
  r=dr@r;t=dr@t+dt
  if np.linalg.norm(dt)<1e-5 and np.linalg.norm(dr-np.eye(3))<1e-6:break
 d=tree.query(src@r.T+t,workers=4)[0];return r,t,float(np.sqrt(np.mean(np.sort(d)[:int(trim*len(d))]**2)))
def stats(d):return dict(n=len(d),median=float(np.median(d)),rms=float(np.sqrt(np.mean(d*d))),p95=float(np.quantile(d,.95)),max=float(d.max()),within_05=float(np.mean(d<=.5)),within_1=float(np.mean(d<=1)),within_2=float(np.mean(d<=2)))
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--reference',type=Path,default=Path('scan/alignment_v2/scan_aligned_full_v2.ply'));ap.add_argument('--moving',type=Path,default=Path('Еще проект CrealityScan/Detal_MSI2431_3.stl'));ap.add_argument('--metrics',type=Path,default=Path('scan/alignment_v2/metrics.json'));ap.add_argument('--out',type=Path,default=Path('scan/inter_scan'));a=ap.parse_args();a.out.mkdir(parents=True,exist_ok=False)
 m=json.loads(a.metrics.read_text());assert hash_file(a.reference)==m['output_sha256']['scan_aligned_full_v2.ply'];assert hash_file(a.moving)=='7910721770ab5a767f1ff6ef5b7bfa4cb202d8b566d87b2d7a6b79de19206609'
 _,v,f=read_ply(a.reference);p=v[:,:3].astype(float);f=f['v'];raw=np.memmap(a.moving,dtype=STL,mode='r',offset=84);s,g=np.unique(raw['v'].reshape(-1,3),axis=0,return_inverse=True);s=s.astype(float);g=g.reshape(-1,3)
 q,qn,area=sample(p,f,180000,2026);u,un,area2=sample(s,g,120000,2027);small=q[:12000];ss=u[:5000];tree=cKDTree(small);c=small.mean(0);b=ss.mean(0);_,_,v1=np.linalg.svd(small-c,full_matrices=False);_,_,v2=np.linalg.svd(ss-b,full_matrices=False)
 cand=[]
 for perm in itertools.permutations(range(3)):
  for signs in itertools.product([-1,1],repeat=3):
   R=v1.T@np.diag(signs)@v2[list(perm)]
   if np.linalg.det(R)<0:continue
   R,T,score=icp(ss,small,tree,R,c-R@b,12,.8);cand.append((score,R,T));print('candidate',len(cand),score,flush=True)
 cand.sort(key=lambda x:x[0]);tr=cKDTree(q);refined=[]
 for sc,R,T in cand[:4]:
  R,T,score=icp(u[:30000],q,tr,R,T,25,.8,qn);refined.append((score,R,T));print('refined',score,flush=True)
 refined.sort(key=lambda x:x[0]);_,R,T=refined[0];R,T,score=icp(u[:65000],q,tr,R,T,35,.9,qn,True);w=s@R.T+T;uq=u@R.T+T;print('final',score,R,T,flush=True)
 dq=tr.query(uq,workers=4)[0];du=cKDTree(uq).query(q,workers=4)[0];M=np.eye(4);M[:3,:3]=R;M[:3,3]=T
 result=dict(source_sha256=hash_file(a.moving),reference_sha256=hash_file(a.reference),matrix=M.tolist(),rotation_det=float(np.linalg.det(R)),source_faces=len(g),reference_faces=len(f),source_vertices=len(s),sample_areas=[area,area2],coarse_scores=[float(x[0]) for x in cand],refined_scores=[float(x[0]) for x in refined],regions={})
 for label,mask1,mask2 in [('all',np.ones(len(q),bool),np.ones(len(uq),bool)),('mount',q[:,1]<20,uq[:,1]<20),('body',q[:,1]>30,uq[:,1]>30)]:result['regions'][label]={'day1_to_day2':stats(du[mask1]),'day2_to_day1':stats(dq[mask2])}
 cts=np.asarray(m['centers_aligned']);results=[]
 for j in range(2):
  side=1 if j==0 else -1;z0=np.mean(cts[2*j:2*j+2,2]);mask=(abs(w[:,2]-z0)<1.5)&(w[:,1]>-5)&(w[:,1]<20)&(((w[:,0]>-12)&(w[:,0]<-4))|((w[:,0]>8)&(w[:,0]<14)))
  if mask.sum()<100:results.append(dict(side=j+1,points=int(mask.sum()),status='insufficient'));continue
  c,n,rms=plane(w[mask]);row=dict(side=j+1,points=int(mask.sum()),rms_mm=rms,center=c.tolist(),normal=n.tolist(),offset_at_origin_mm=float((c@n)/n[2]-z0),inserts=[])
  for i in range(2*j,2*j+2):
   rows,_=sections(w,g,c,n,cts[i,:2],side);valid=[r for r in rows if r['accepted']];rec=dict(H=i+1,sections=rows,accepted=len(valid))
   if len(valid)>=2:
    center=np.mean([r['center'] for r in valid],axis=0);rec.update(center=center.tolist(),delta_xy_mm=(center[:2]-cts[i,:2]).tolist(),delta_xy_norm_mm=float(np.linalg.norm(center[:2]-cts[i,:2])),center_spread_mm=float(np.max(np.linalg.norm(np.array([r['center'] for r in valid])-center,axis=1))))
   row['inserts'].append(rec)
  results.append(row)
 result['mount_validation']=results;(a.out/'metrics.json').write_text(json.dumps(result,indent=2),encoding='utf8');np.savetxt(a.out/'day2_to_v2.txt',M,fmt='%.12f');np.savez_compressed(a.out/'samples.npz',reference=q,moving=uq,reference_distance=du,moving_distance=dq)
 import matplotlib;matplotlib.use('Agg');import matplotlib.pyplot as plt
 fig,ax=plt.subplots(2,2,figsize=(11,10))
 for i,(pts,d,title) in enumerate([(q,du,'Day 1 to Day 2'),(uq,dq,'Day 2 to Day 1')]):
  for j,k in enumerate([2,0]):
   axy=ax[i,j];ix=np.argsort(pts[:,k]);sc=axy.scatter(pts[ix,0 if k==2 else 2],pts[ix,1],c=np.minimum(d[ix],3),s=.4,vmin=0,vmax=3,cmap='viridis');axy.set_aspect('equal');axy.invert_yaxis();axy.set_title(title+(' / XY' if k==2 else ' / ZY'));axy.set_xlabel('X, mm' if k==2 else 'Z, mm');axy.set_ylabel('Y, mm');fig.colorbar(sc,ax=axy,label='Nearest sample, mm (clipped at 3)')
 fig.tight_layout();fig.savefig(a.out/'distance_maps.png',dpi=150);plt.close(fig)
 fig,ax=plt.subplots(1,2,figsize=(12,5))
 for j in range(2):
  z=cts[2*j,2];sel=(abs(w[:,2]-z)<3)&(w[:,1]<25)&(w[:,1]>-15);ax[j].scatter(w[sel,0],w[sel,1],s=.4,c=abs(w[sel,2]-z),cmap='viridis',vmin=0,vmax=2);ax[j].scatter(cts[2*j:2*j+2,0],cts[2*j:2*j+2,1],marker='+',c='red',s=90,label='Day 1');
  for rec in results[j].get('inserts',[]):
   if 'center' in rec:ax[j].scatter(*rec['center'][:2],marker='x',c='orange',s=90,label='Day 2')
  ax[j].set_aspect('equal');ax[j].set_title('A'+str(j+1));ax[j].set_xlabel('X, mm');ax[j].set_ylabel('Y, mm');ax[j].legend()
 fig.tight_layout();fig.savefig(a.out/'insert_comparison.png',dpi=150)
if __name__=='__main__':main()
