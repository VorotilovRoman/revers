import sys,json,hashlib
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection
p=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
d=np.load(p);rows=[]
fig,axs=plt.subplots(1,5,figsize=(15,4),layout='constrained')
for ax,x in zip(axs,[-4,-2,0,2,4]):
 s=d[f'X_{x}'][:,:,[2,1]]
 q=np.concatenate([a+(b-a)*((np.arange(n)+.5)/n)[:,None] for a,b in s for n in [max(1,int(np.ceil(np.linalg.norm(b-a)/.05)))]])
 a=q[(q[:,0]>15)&(q[:,0]<18.5)&(q[:,1]>30)&(q[:,1]<34.5)]
 c=a.mean(0);_,_,v=np.linalg.svd(a-c,full_matrices=False);u=v[0];n=v[-1];angle=float(np.degrees(np.arctan2(abs(u[1]),abs(u[0]))));rms=float(np.sqrt(np.mean(((a-c)@n)**2)));extent=np.ptp(a,axis=0)
 rows.append([x,len(a),angle,rms,*extent.tolist()])
 ax.add_collection(LineCollection(s[(abs(s[:,:,1]-31)<5).any(1)],colors='#64748b',linewidths=.8));ax.scatter(*a.T,s=4,color='#bf5b28');t=(a-c)@u;line=c+np.array([t.min(),t.max()])[:,None]*u;ax.plot(*line.T,color='#1764a0',lw=1.5);ax.set(xlim=(12,22),ylim=(36,26),aspect='equal',title=f'X={x} mm\n{angle:.2f}°, RMS={rms:.3f} mm',xlabel='Z, mm');ax.grid(alpha=.2)
axs[0].set_ylabel('Y, mm');fig.suptitle('P1: inclined contour, five exact sections');fig.savefig(out/'lr4_chamfer_sections.png',dpi=180);plt.close(fig)
(out/'chamfer_metrics.json').write_text(json.dumps(dict(source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),columns=['X','n','angle_to_Z_deg','rms_mm','span_Z','span_Y'],rows=rows),indent=2))
