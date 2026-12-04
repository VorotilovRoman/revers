"""Reproduce V5.1/V5.2 point-to-profile band metrics from repository inputs."""
import argparse
import json
from pathlib import Path

import numpy as np


def edges(poly):
    out = []
    for i, row in enumerate(poly):
        a = np.array(row[:2], dtype=float)
        b = np.array(poly[(i+1) % len(poly)][:2], dtype=float)
        bulge = float(row[2]) if len(row) > 2 else 0.
        d = b-a
        length = np.linalg.norm(d)
        if length <= 0:
            raise ValueError('Zero-length profile edge')
        if not bulge:
            out.append([a, b])
            continue
        theta = 4*np.arctan(bulge)
        center = (a+b)/2 + np.array([-d[1], d[0]])*(1-bulge**2)/(4*bulge)
        radius = np.linalg.norm(a-center)
        angle = np.arctan2(*(a-center)[::-1])
        n = max(1, int(np.ceil(abs(theta)*radius/.1)))
        angles = angle + theta*np.arange(n+1)/n
        pts = center + radius*np.column_stack([np.cos(angles), np.sin(angles)])
        pts[0], pts[-1] = a, b
        out.extend(zip(pts[:-1], pts[1:]))
    return np.asarray(out)


def distances(points, segments):
    a = segments[:,0]
    d = segments[:,1]-a
    dd = np.einsum('ij,ij->i', d, d)
    out = []
    for start in range(0,len(points),256):
        q = points[start:start+256,None,:]-a[None,:,:]
        t = np.clip(np.einsum('nki,ki->nk',q,d)/dd,0,1)
        r = q-t[:,:,None]*d
        out.extend(np.sqrt(np.min(np.sum(r*r,axis=2),axis=1)))
    return np.array(out)


def stats(d):
    if not len(d):
        return None
    return dict(n=len(d), mean=float(d.mean()), rms=float(np.sqrt(np.mean(d*d))),
                p95=float(np.sort(d)[int(np.ceil(.95*len(d)))-1]), max=float(d.max()))


def self_test():
    e = edges([[0,0],[2,0],[2,2],[0,2]])
    assert np.allclose(distances(np.array([[1,1],[0,1],[3,1]]),e),[1,0,1])
    e = edges([[0,0,1],[2,0],[1,2]])
    assert distances(np.array([[1,-1]]),e)[0] < .002
    print('Profile distance tests: PASS')


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bands',type=Path,default=Path('scan/lr4/section_bands.npz'))
    p.add_argument('--profiles',type=Path,default=Path('scan/lr6/body_neck_profile_check.json'))
    p.add_argument('--reference',type=Path,default=Path('scan/lr6/v52_band_validation.json'))
    p.add_argument('--output',type=Path,default=Path('scan/lr6/local_v52_band_validation.json'))
    p.add_argument('--self-test',action='store_true')
    a = p.parse_args()
    self_test()
    if a.self_test:
        return
    if a.output.exists():
        raise FileExistsError(a.output)
    profiles = json.loads(a.profiles.read_text(encoding='utf-8'))
    ref = json.loads(a.reference.read_text(encoding='utf-8'))
    body = profiles['body']['profile']
    neck = profiles['neck']['profile']
    # Undo exactly the selected V5.2 changes, preserving the original bulges.
    bp = profiles['body']['best']
    orig_body = []
    for x,z,*rest in body:
        u = x-bp['cx']
        if abs(abs(u)-(23.5+bp['side'])) < 1e-9:
            u -= np.sign(u)*bp['side']
        orig_body.append([float(u),z-bp['cz'],*rest])
    orig_neck = [[-8.2,-10],[8.2,-10,.48],[8.2,10],[-8.2,10,.48]]
    models = {'body':list(map(edges,[orig_body,body])), 'neck':list(map(edges,[orig_neck,neck]))}
    out = {}
    with np.load(a.bands,allow_pickle=False) as bands:
        for key,expected in ref['profiles'].items():
            rows = np.asarray(bands[key],dtype=float)
            if rows.ndim != 2 or rows.shape[1] != 6 or not np.isfinite(rows).all():
                raise ValueError(f'Invalid band: {key}')
            side = np.abs(rows[:,4]) <= .5
            if len(rows) != expected['total'] or int(side.sum()) != expected['side']:
                raise ValueError(f'Band count mismatch: {key}')
            kind = 'body' if int(key.rsplit('_',1)[1]) > 70 else 'neck'
            out[key] = {}
            for name,es in zip(('v51','v52'),models[kind]):
                d = distances(rows[:,[0,2]],es)
                out[key][name] = dict(all=stats(d),side=stats(d[side]))
                for subset in ('all','side'):
                    for metric in ('mean','rms','p95','max'):
                        if not np.isclose(out[key][name][subset][metric],expected[name][subset][metric],atol=1e-8,rtol=1e-8):
                            raise ValueError(f'Metric mismatch: {key}/{name}/{subset}/{metric}')
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(out,indent=2,allow_nan=False)+'\n',encoding='utf-8')
    print('Reproduced',len(out),'bands; all metrics match')


if __name__ == '__main__':
    main()
