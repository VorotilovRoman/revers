"""Sensitivity of corner fits. Usage: python scripts/lr4_radius_sensitivity.py scan/lr4/sections.npz output.json"""
import sys,json,hashlib
import numpy as np
from scipy.optimize import least_squares
from pathlib import Path
p=Path(sys.argv[1]); d=np.load(p); rows=[]
for y in range(104,109):
 s=d[f'Y_{y}'][:,:,[0,2]]
 pts=np.concatenate([a+(b-a)*((np.arange(n)+.5)/n)[:,None] for a,b in s for n in [max(1,int(np.ceil(np.linalg.norm(b-a)/.05)))]])
 for k,(sx,sz) in enumerate([(-1,-1),(-1,1),(1,-1),(1,1)],1):
  for x,z in [(18,16),(19,17),(20,18),(21,19)]:
   q=pts[(sx*pts[:,0]>x)&(sz*pts[:,1]>z)]
   f=least_squares(lambda b:np.linalg.norm(q-b[:2],axis=1)-b[2],[sx*19,sz*19,7],bounds=([-50,-50,.1],[50,50,100]))
   ang=np.sort(np.arctan2(*(q-f.x[:2]).T[::-1]))
   cov=360-np.degrees(np.max(np.diff(np.r_[ang,ang[0]+2*np.pi])))
   rows.append([y,k,x,z,len(q),*f.x.tolist(),float(np.sqrt(np.mean(f.fun**2))),float(cov)])
Path(sys.argv[2]).write_text(json.dumps(dict(source_npz_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),columns=['Y','corner','min_abs_X','min_abs_Z','n','cx','cz','radius','rms','coverage_deg'],rows=rows),indent=2))
