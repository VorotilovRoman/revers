"""Compare native V5.2/V5.3 STL neck sections to scan and radial design.
Only fixed V2 coordinates and millimetres; never align or scale automatically.
"""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np
import trimesh

ROOT = Path(__file__).resolve().parents[1]
CENTER = np.array([.25, .15])
ANGLES = np.arange(180) * np.pi / 90
DIRS = np.column_stack((np.cos(ANGLES), np.sin(ANGLES)))


def intersections(segments):
    s = np.asarray(segments, dtype=float).reshape(-1, 2, 2) - CENTER
    a, b = s[:, 0], s[:, 1]
    v = b - a
    output = []
    for dx, dz in DIRS:
        den = dx*v[:, 1] - dz*v[:, 0]
        ok = np.abs(den) > 1e-12
        aa, vv, dd = a[ok], v[ok], den[ok]
        t = (aa[:, 0]*vv[:, 1] - aa[:, 1]*vv[:, 0])/dd
        u = (aa[:, 0]*dz-aa[:, 1]*dx)/dd
        hit = np.sort(t[(t > 0) & (u >= -1e-9) & (u <= 1+1e-9)])
        hit = hit[np.r_[True, np.diff(hit) > 1e-6]] if len(hit) else hit
        output.append(hit.tolist())
    return output


def stats(e):
    e = np.asarray(e, dtype=float)
    if not len(e):
        return None
    a = np.sort(np.abs(e))
    return dict(n=len(e), mean=float(e.mean()), rms=float(np.sqrt(np.mean(e*e))),
                p95=float(a[int(np.ceil(.95*len(e)))-1]), max=float(a[-1]))


def load_reference():
    d = json.loads((ROOT/'scan/lr6/neck_junction_dense_check.json').read_text(encoding='utf-8'))
    j = json.loads((ROOT/'scan/lr6/neck_transverse_radial_check.json').read_text(encoding='utf-8'))
    controls = {float(y):np.asarray(v['inner']) for y,v in d['control_radii'].items()}
    controls.update({float(y):np.asarray(v) for y,v in j['control_radii'].items() if float(y)>30.5})
    keys = sorted(controls)
    def pred(y):
        lo = max(k for k in keys if k<=y)
        hi = min(k for k in keys if k>=y)
        return controls[lo] if lo==hi else controls[lo]+(controls[hi]-controls[lo])*(y-lo)/(hi-lo)
    result = {}
    for y in d['hold_y']:
        hits = d['sections'][str(y)]['hits']
        result[y] = (np.array([h[0] if len(h)==1 else np.nan for h in hits]), pred(y))
    for y in j['hold_y']:
        result[y] = (np.asarray(j['measured_radii'][str(y)]), pred(y))
    return result, np.asarray(j['nominal_radii'])


def inspect(path, refs, nominal, version):
    mesh = trimesh.load(path, force='mesh', process=False)
    if mesh.is_empty or not np.isfinite(mesh.vertices).all():
        raise ValueError(f'Invalid mesh: {path}')
    report = {}
    combined_scan, combined_design = [], []
    for y,(scan,pred) in sorted(refs.items()):
        seg = trimesh.intersections.mesh_plane(mesh,[0,1,0],[0,y,0])
        hits = intersections(seg[:,:, [0,2]])
        measured = np.array([h[0] if len(h)==1 else np.nan for h in hits])
        valid = np.isfinite(scan) & np.isfinite(measured)
        expected = nominal if version=='v52' else pred
        scan_e = measured[valid]-scan[valid]
        design_e = measured[np.isfinite(measured)]-expected[np.isfinite(measured)]
        combined_scan.extend(scan_e.tolist())
        combined_design.extend(design_e.tolist())
        report[str(y)] = dict(segments=len(seg), scan_excluded=int((~np.isfinite(scan)).sum()),
            cad_nonunique=int((~np.isfinite(measured)).sum()), compared=int(valid.sum()),
            cad_to_scan=stats(scan_e), cad_to_design=stats(design_e))
    return dict(path=str(path),sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                bounds=mesh.bounds.tolist(),sections=report,
                cad_to_scan=stats(combined_scan),cad_to_design=stats(combined_design),
                all_cad_rays_unique=all(v['cad_nonunique']==0 for v in report.values()))


def self_test():
    mesh = trimesh.creation.box(extents=[4,8,6])
    mesh.apply_translation([CENTER[0],0,CENTER[1]])
    seg = trimesh.intersections.mesh_plane(mesh,[0,1,0],[0,.25,0])
    hits = intersections(seg[:,:, [0,2]])
    assert all(len(h)==1 for h in hits)
    r = np.array([h[0] for h in hits])
    with np.errstate(divide='ignore'):
        expected = np.minimum(2/np.abs(DIRS[:,0]),3/np.abs(DIRS[:,1]))
    assert np.allclose(r,expected,atol=1e-9,rtol=0)
    assert all(not h for h in intersections(np.empty((0,2,2))))
    refs, nominal = load_reference()
    assert len(refs)==10 and len(nominal)==180
    assert sum(np.isfinite(s).sum() for s,p in refs.values())==1792
    print('PASS: synthetic box rays, empty section, reference coverage')


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--v52',type=Path)
    p.add_argument('--v53',type=Path)
    p.add_argument('--output',type=Path,default=ROOT/'scan/lr6/local_native_neck_comparison.json')
    p.add_argument('--confirm-fixed-mm-frame',action='store_true')
    p.add_argument('--self-test',action='store_true')
    a=p.parse_args()
    if a.self_test:
        self_test()
        return
    if not (a.v52 and a.v53 and a.confirm_fixed_mm_frame):
        p.error('Provide both native STL files and --confirm-fixed-mm-frame')
    if a.output.exists():
        raise FileExistsError(a.output)
    refs, nominal=load_reference()
    result=dict(method='radial residuals in fixed V2 frame, not closest surface distances',
                caveat='only selected neck planes; no full assembly certification; no automated acceptance threshold',
                v52=inspect(a.v52,refs,nominal,'v52'),v53=inspect(a.v53,refs,nominal,'v53'))
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    for k in ('v52','v53'):
        print(k,'scan',result[k]['cad_to_scan'],'design',result[k]['cad_to_design'],
              'unique rays',result[k]['all_cad_rays_unique'])
    print('Saved:',a.output)


if __name__=='__main__':
    main()
