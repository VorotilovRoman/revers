"""Verify the exported repair and identify excluded shell faces. Run from repository root."""
import argparse,itertools,json
from pathlib import Path
import numpy as np
from lr3_finalize_mesh import bad,read,sha

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--directory',type=Path,default=Path('scan/final'));ap.add_argument('--out',type=Path,default=Path('scan/final_postcheck.json'));a=ap.parse_args();out=a.directory
    m=json.loads((out/'repair_metrics.json').read_text(encoding='utf-8'))
    for name,h in m['output_sha256'].items():
        if sha(out/name)!=h:raise ValueError('SHA mismatch: '+name)
    _,v,f=read(out/'scan_final.ply');p=v[:,:3].astype(float);patch=np.array(m['new_face_indices_final']);xyz=p[f[patch]].reshape(-1,3);lo=xyz.min(0)-1e-6;hi=xyz.max(0)+1e-6;near=[]
    for j in range(0,len(f),100000):
        t=p[f[j:j+100000]];near.extend((j+np.flatnonzero(np.all(t.max(1)>=lo,axis=1)&np.all(t.min(1)<=hi,axis=1))).tolist())
    hits=[(x,y) for x,y in itertools.combinations(near,2) if bad(f[x],f[y],p)];links=[]
    for vi in np.unique(f[patch]):
        faces=f[(f==vi).any(1)];adj={}
        for face in faces:
            x,y=[int(q) for q in face if q!=vi];adj.setdefault(x,[]).append(y);adj.setdefault(y,[]).append(x)
        seen=set();stack=[next(iter(adj))]
        while stack:
            x=stack.pop()
            if x in seen:continue
            seen.add(x);stack.extend(adj[x])
        links.append({'vertex':int(vi),'incident_faces':len(faces),'one_closed_cycle':len(seen)==len(adj) and all(len(x)==2 for x in adj.values())})
    sel=np.load(out/'repair_selection.npz');sf=np.flatnonzero(np.isin(f[:,0],sel['small_component_vertices']));ranges=[]
    for x in sf:
        if ranges and ranges[-1][1]+1==int(x):ranges[-1][1]=int(x)
        else:ranges.append([int(x),int(x)])
    result={'final_local_faces':len(near),'local_pairs_checked':len(near)*(len(near)-1)//2,'local_intersections':hits,'patch_vertex_links':links,'shell_face_count':len(sf),'shell_face_index_ranges_inclusive_zero_based':ranges}
    with a.out.open('x',encoding='utf-8') as h:json.dump(result,h,indent=2)
    if hits or not all(x['one_closed_cycle'] for x in links):raise RuntimeError('Local check failed')
    print('PASS:',len(near),'local faces;',len(sf),'excluded shell faces')
if __name__=='__main__':main()
