"""Fixed-frame, bidirectional area-weighted scan/CAD surface comparison."""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np
import trimesh


def load_mesh(path):
    with path.open('rb') as f:
        if f.read(128).startswith(b'version https://git-lfs.github.com/spec/v1'):
            raise ValueError(f'Git LFS pointer, not geometry: {path}')
    m = trimesh.load_mesh(path, process=False)
    if not isinstance(m, trimesh.Trimesh) or not len(m.faces):
        raise ValueError(f'Expected a nonempty triangle mesh: {path}')
    if not np.isfinite(m.vertices).all():
        raise ValueError(f'Nonfinite vertices: {path}')
    keep = m.area_faces > 1e-12
    removed = int((~keep).sum())
    if not keep.any():
        raise ValueError(f'No positive-area faces: {path}')
    m.update_faces(keep)
    m.remove_unreferenced_vertices()
    meta = dict(path=str(path), sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                vertices=len(m.vertices), faces=len(m.faces), degenerate_removed=removed,
                bounds_mm=m.bounds.tolist(), area_mm2=float(m.area), watertight=bool(m.is_watertight))
    return m, meta


def direction(source, target, count, seed, chunk, naive=False):
    pts, _ = trimesh.sample.sample_surface(source, count, seed=seed)
    distance = trimesh.proximity.closest_point_naive if naive else trimesh.proximity.closest_point
    ds = []
    for start in range(0, count, chunk):
        _, d, _ = distance(target, pts[start:start+chunk])
        ds.append(d)
    d = np.concatenate(ds)
    if not np.isfinite(d).all():
        raise ValueError('Nonfinite distances')
    return dict(n=len(d), mean_mm=float(d.mean()), rms_mm=float(np.sqrt(np.mean(d*d))),
                p50_mm=float(np.quantile(d,.5)), p95_mm=float(np.quantile(d,.95)),
                p99_mm=float(np.quantile(d,.99)), max_sampled_mm=float(d.max()),
                fraction_within={str(t):float(np.mean(d<=t)) for t in (.1,.25,.5,1.,2.)})


def self_test():
    a = trimesh.creation.box(extents=[10, 10, 10])
    r = direction(a, a, 200, 42, 50, naive=True)
    assert r['rms_mm'] < 1e-10 and r['fraction_within']['0.1'] == 1
    # A nested parallel-faced cube has exact inner-to-outer distance 1 mm.
    b = trimesh.creation.box(extents=[8, 8, 8])
    r = direction(b, a, 200, 43, 50, naive=True)
    assert abs(r['rms_mm']-1) < 1e-10 and abs(r['p95_mm']-1) < 1e-10
    print('Synthetic exact-distance tests: PASS')


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--scan', type=Path)
    p.add_argument('--cad', type=Path)
    p.add_argument('--output', type=Path)
    p.add_argument('--samples', type=int, default=100000)
    p.add_argument('--chunk', type=int, default=1000)
    p.add_argument('--seed', type=int, default=42)
    p.add_argument('--confirm-fixed-mm-frame', action='store_true')
    p.add_argument('--self-test', action='store_true')
    a = p.parse_args()
    self_test()
    if a.self_test:
        return
    if not all((a.scan, a.cad, a.output, a.confirm_fixed_mm_frame)):
        p.error('Supply scan, CAD, output and confirm same fixed millimetre frame')
    if a.samples < 1000 or a.chunk < 1 or a.seed < 0:
        p.error('Invalid samples, chunk or seed')
    if a.output.exists() or a.output.resolve() in (a.scan.resolve(),a.cad.resolve()):
        p.error('Output must be a new file')
    try:
        import rtree  # required for accelerated exact closest-triangle distances
    except ImportError:
        p.error('Install rtree: python -m pip install rtree')
    scan, sm = load_mesh(a.scan)
    cad, cm = load_mesh(a.cad)
    s = direction(scan,cad,a.samples,a.seed,a.chunk)
    c = direction(cad,scan,a.samples,a.seed+1,a.chunk)
    report = dict(method='area-uniform sampling, exact closest triangle distance, unsigned; no alignment or scaling',
                  limitation='whole exported surfaces including hidden and internal CAD faces; not uncertainty or a certified tolerance; maximum is sampled only',
                  scan=sm,cad=cm,seed=a.seed,scan_to_cad=s,cad_to_scan=c,
                  symmetric_rms_mm=float(np.sqrt((s['rms_mm']**2+c['rms_mm']**2)/2)))
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(report,indent=2,allow_nan=False)+'\n',encoding='utf-8')
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
