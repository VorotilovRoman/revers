"""Export exact transverse scan sections in fixed V2 millimetre coordinates."""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np
import trimesh
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components

ROOT = Path(__file__).resolve().parents[1]
SHA = 'd9aa6828572b38cb9022b3f6dc0e5f7bda7f25e2b54465e0c25310e04f7fba51'
PLANES = tuple(np.arange(30., 36.01, .5)) + tuple(np.arange(116., 120.01, .25))


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as f:
        for chunk in iter(lambda: f.read(1024*1024), b''):
            h.update(chunk)
    return h.hexdigest()


def main_shell(mesh):
    f = np.asarray(mesh.faces)
    # Same largest vertex-connected component criterion as lr4_finalize.py.
    e = f[:, [0, 1, 1, 2, 2, 0]].reshape(-1, 2)
    graph = coo_matrix((np.ones(len(e), dtype=bool), (e[:,0], e[:,1])),
                       shape=(len(mesh.vertices),)*2).tocsr()
    _, labels = connected_components(graph, directed=False)
    keep = labels == np.bincount(labels).argmax()
    return trimesh.Trimesh(vertices=mesh.vertices, faces=f[keep[f].all(axis=1)], process=False)


def summarize(seg):
    if len(seg) == 0:
        return {'status':'empty','segments':0}
    p = seg.reshape(-1,3)[:,[0,2]]
    # Quantized endpoints are a graph diagnostic, not a geometric simplicity proof.
    _, ids = np.unique(np.rint(p/1e-5).astype(np.int64), axis=0, return_inverse=True)
    edges = ids.reshape(-1,2)
    degree = np.bincount(ids)
    graph = coo_matrix((np.ones(len(edges),dtype=bool),(edges[:,0],edges[:,1])),
                       shape=(len(degree),)*2).tocsr()
    n, lab = connected_components(graph,directed=False)
    components=[]
    for k in range(n):
        s=seg[lab[edges[:,0]]==k]
        q=s.reshape(-1,3)[:,[0,2]]
        deg=degree[lab==k]
        components.append(dict(segments=len(s),length_mm=float(np.linalg.norm(s[:,1]-s[:,0],axis=1).sum()),
                               bounds_xz=[*q.min(axis=0).tolist(),*q.max(axis=0).tolist()],
                               degree2=bool(np.all(deg==2)),endpoints=int((deg==1).sum()),
                               branch_nodes=int((deg>2).sum())))
    return dict(status='ok',segments=len(seg),components=sorted(components,key=lambda c:-c['length_mm']))


def cut(mesh, y):
    seg=np.asarray(trimesh.intersections.mesh_plane(mesh,[0,1,0],[0,y,0]),dtype=float).reshape(-1,2,3)
    if not np.isfinite(seg).all() or not np.allclose(seg[:,:,1],y,rtol=0,atol=1e-6):
        raise ValueError(f'invalid slice Y={y}')
    return seg


def self_test():
    box=trimesh.creation.box(extents=[4,8,6])
    other=trimesh.creation.icosphere(subdivisions=0,radius=.3)
    # Use a larger connected vertex count for the main synthetic box.
    box=box.subdivide().subdivide()
    other.apply_translation([10,0,0])
    m=main_shell(trimesh.util.concatenate([box,other]))
    for y in (-1.25,.25,1.25):
        s=summarize(cut(m,y)); c=s['components'][0]
        assert len(s['components'])==1 and c['degree2']
        assert np.allclose(c['bounds_xz'],[-2,-3,2,3])
        assert np.isclose(c['length_mm'],20)
    assert summarize(cut(m,5))['status']=='empty'
    print('PASS: exact box sections, perimeter, closed graph, separate shell, empty plane')


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--scan',type=Path,default=ROOT/'scan/final/scan_final.ply')
    p.add_argument('--output',type=Path,default=ROOT/'scan/lr6/local_transverse_sections')
    p.add_argument('--self-test',action='store_true')
    p.add_argument('--junction',action='store_true',help='extra Y=29.5..30.5 at 0.05 mm, separate output directory')
    a=p.parse_args()
    if a.self_test:
        self_test(); return
    if a.junction and a.output == ROOT/'scan/lr6/local_transverse_sections':
        a.output = ROOT/'scan/lr6/local_neck_junction'
    planes = tuple(round(29.5 + i*.05, 2) for i in range(21)) if a.junction else PLANES
    sha=digest(a.scan)
    if sha != SHA:
        raise ValueError('Wrong scan SHA-256; fetch original PLY with git lfs pull, do not use LFS pointer')
    mesh=trimesh.load(a.scan,force='mesh',process=False)
    shell=main_shell(mesh)
    # R1 buffer is Y=64.64 +/- 2; it cannot intersect these planes.
    assert all(abs(y-64.64154624938965)>2 for y in planes)
    arrays={f'Y_{y:g}':cut(shell,y) for y in planes}
    report=dict(sha256=sha,coordinate_system='V2',units='mm',method='triangle-plane intersections; largest vertex-connected component; no alignment or scaling',
                caveat='R1 buffer outside requested planes; R2 excluded by main component criterion; previous unknown repairs remain; degree2 is graph diagnostic only',
                sections={k:summarize(s) for k,s in arrays.items()})
    a.output.mkdir(parents=True,exist_ok=False)
    np.savez_compressed(a.output/'sections.npz',**arrays)
    (a.output/'sections.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    for k,s in report['sections'].items():
        print(k,s['status'],s['segments'],len(s.get('components',[])))
    print('Saved:',a.output)


if __name__=='__main__':
    main()
