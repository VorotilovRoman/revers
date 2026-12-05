"""LR3: batch process both SCALE meshes. Python 3.10+; numpy scipy vtk matplotlib.
Run from any working directory: python <path>/lr3_smooth_decimate.py
By default paths are relative to this script in the repository root.
An optional relative --root is resolved against the script directory. Originals are never overwritten. Outputs contain geometry,
not UVs/materials. Distances are bidirectional sampled point-to-triangle distances.
py -m pip install numpy scipy vtk matplotlib
"""
from pathlib import Path
import argparse
import hashlib
import json
import time
import numpy as np
from scipy.sparse import coo_matrix
import vtk
from vtk.util.numpy_support import numpy_to_vtk, numpy_to_vtkIdTypeArray, vtk_to_numpy

ROOT = Path(__file__).resolve().parent
OUTPUT_FOLDER = 'LR3_smoothing_decimation'
SAMPLES = 100000

FILES = {
    2: (299226, 590491, 'ea4a7f6eabd315df3f95a7fc9c6d63d1c0deb856d698cef165a593bb544040fc'),
    3: (147101, 287848, 'da9519308e136f69873729e3944d2a7f2aff66119287c679a48de8e250261ab4'),
}


def digest(path):
    with path.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest() if hasattr(hashlib, 'file_digest') else hash_chunks(f)


def hash_chunks(f):
    h = hashlib.sha256()
    for b in iter(lambda: f.read(1024*1024), b''):
        h.update(b)
    return h.hexdigest()


def load_obj(path):
    # Read original vertex indices without expanding the mesh at UV/normal seams.
    v, faces = [], []
    with path.open('rb') as f:
        for line_number, line in enumerate(f, 1):
            # Numeric OBJ fields are ASCII even when material names/comments
            # are encoded using Windows-1251 or another local code page.
            if line_number == 1:
                line = line.removeprefix(b'\xef\xbb\xbf')
            line = line.strip()
            if line.startswith(b'version https://git-lfs.github.com/spec/v1'):
                raise ValueError(f'Git LFS pointer, not a mesh: {path}. Run git lfs pull.')
            if not line or line.startswith(b'#'):
                continue
            s = line.split(b'#', 1)[0].split()
            if s[0] == b'v':
                v.append([float(t) for t in s[1:4]])
            elif s[0] == b'f':
                s = s[1:]
                if len(s) != 3:
                    raise ValueError('Expected a triangulated OBJ')
                ix = [int(t.split(b'/')[0]) for t in s]
                if any(j == 0 for j in ix):
                    raise ValueError('Invalid OBJ vertex index 0')
                faces.append([j-1 if j > 0 else len(v)+j for j in ix])
    v, faces = np.asarray(v, dtype=np.float64), np.asarray(faces, dtype=np.int64)
    if v.ndim != 2 or v.shape[1] != 3 or faces.ndim != 2 or faces.shape[1] != 3:
        raise ValueError('Empty or invalid mesh')
    if not np.isfinite(v).all() or faces.min() < 0 or faces.max() >= len(v):
        raise ValueError('Invalid coordinates/face indices')
    return v, faces


def polydata(v, f):
    points = vtk.vtkPoints()
    points.SetData(numpy_to_vtk(np.ascontiguousarray(v, dtype=np.float64), deep=True))
    cells = vtk.vtkCellArray()
    cells.SetData(numpy_to_vtkIdTypeArray(np.arange(0, 3*len(f)+1, 3, dtype=np.int64), deep=True),
                  numpy_to_vtkIdTypeArray(np.ascontiguousarray(f.ravel(), dtype=np.int64), deep=True))
    p = vtk.vtkPolyData(); p.SetPoints(points); p.SetPolys(cells)
    return p


def arrays(p):
    return (vtk_to_numpy(p.GetPoints().GetData()).copy(),
            vtk_to_numpy(p.GetPolys().GetConnectivityArray()).reshape(-1, 3).astype(np.int64, copy=True))


def write_obj(path, v, f):
    # Write only XYZ geometry and indexed triangles (no UVs/materials).
    if path.exists():
        raise FileExistsError(f'Will not overwrite: {path}')
    temp = path.with_suffix('.tmp')
    try:
        with temp.open('w', encoding='ascii', newline='\n') as out:
            out.write('# LR3 geometry-only mesh; coordinates in nominal millimeters\n')
            np.savetxt(out, v, fmt='v %.10g %.10g %.10g')
            np.savetxt(out, f + 1, fmt='f %d %d %d')
        temp.rename(path)
    finally:
        if temp.exists(): temp.unlink()


def laplacian(v, f):
    all_edges = np.sort(np.concatenate((f[:, [0,1]], f[:, [1,2]], f[:, [2,0]])), axis=1)
    all_edges = all_edges[all_edges[:,0] != all_edges[:,1]]
    edges, count = np.unique(all_edges, axis=0, return_counts=True)
    a,b = edges.T
    row = np.concatenate((a,b)); col = np.concatenate((b,a))
    A = coo_matrix((np.ones(len(row)), (row,col)), shape=(len(v),len(v))).tocsr()
    degree = np.asarray(A.sum(axis=1)).ravel()
    fixed = degree == 0
    fixed[edges[count != 2].ravel()] = True  # freeze boundary and non-manifold-edge endpoints
    inv = np.divide(1., degree, out=np.zeros_like(degree), where=degree > 0)
    return A, inv, fixed


def smooth(v, A, inv, fixed, steps):
    q = v.copy()
    for _ in range(steps):
        for alpha in (.5, -.53):
            delta = (A @ q) * inv[:,None] - q
            delta[fixed] = 0
            q += alpha * delta
    return q


def decimate(p, keep):
    f = vtk.vtkQuadricDecimation()
    f.SetInputData(p); f.SetTargetReduction(1-keep); f.VolumePreservationOn()
    if hasattr(f, 'SetBoundaryWeightFactor'): f.SetBoundaryWeightFactor(10.)
    f.Update()
    out = f.GetOutput()
    if out.GetNumberOfPolys() == 0: raise ValueError('Decimation produced an empty mesh')
    return arrays(out)


def sample(v, f, n, seed):
    rng = np.random.default_rng(seed)
    nv = min(len(v), n//2)
    points = v[rng.choice(len(v), nv, replace=False)]
    t = v[f]
    area = np.linalg.norm(np.cross(t[:,1]-t[:,0],t[:,2]-t[:,0]),axis=1)*.5
    if area.sum() <= 0: raise ValueError('Mesh has zero area')
    idx = rng.choice(len(f), n-nv, p=area/area.sum(), replace=True)
    r = rng.random((len(idx),2)); r[r.sum(axis=1)>1] = 1-r[r.sum(axis=1)>1]
    s = t[idx]
    return np.concatenate((points, s[:,0]+r[:,0,None]*(s[:,1]-s[:,0])+r[:,1,None]*(s[:,2]-s[:,0])))


def closest_dist(points, target):
    loc=vtk.vtkStaticCellLocator(); loc.SetDataSet(target); loc.BuildLocator()
    cp=[0.,0.,0.]; cell=vtk.reference(0); sub=vtk.reference(0); dist2=vtk.reference(0.)
    values=np.empty(len(points)); generic=vtk.vtkGenericCell()
    for i,p in enumerate(points):
        loc.FindClosestPoint(p, cp, generic, cell, sub, dist2)
        values[i]=np.sqrt(max(0.,float(dist2)))
    return values


def metrics(a,b):
    both=np.concatenate((a,b))
    def stats(d):
        return {'max':float(d.max()),'rms':float(np.sqrt(np.mean(d*d))), 'mean':float(d.mean()),'p95':float(np.percentile(d,95)), 'n':len(d)}
    return {'reference_to_variant':stats(a), 'variant_to_reference':stats(b), 'combined':stats(both)}


def experiment(v,f,outdir,prefix,n,threshold):
    outdir.mkdir(parents=True,exist_ok=True)
    variants=[('SMOOTH 3',3),('SMOOTH 10',10),('DECIMATE 50',.5),('DECIMATE 20',.2),('DECIMATE 10',.1)]
    for label,_ in variants:
        if (outdir/f'{prefix} {label}.obj').exists(): raise FileExistsError(f'Existing experiment in {outdir}; choose a new output directory')
    source=polydata(v,f); reference_sample=sample(v,f,n,2026)
    A,inv,fixed=laplacian(v,f)
    rows=[]
    for label,param in variants:
        started=time.monotonic()
        print(f'{prefix}: {label}',flush=True)
        if isinstance(param,int):
            w,g=smooth(v,A,inv,fixed,param),f
        else:
            w,g=decimate(source,param)
        candidate=polydata(w,g)
        m=metrics(closest_dist(reference_sample,candidate),closest_dist(sample(w,g,n,2027),source))
        path=outdir/f'{prefix} {label}.obj'
        write_obj(path,w,g)
        row={'variant':label,'vertices':len(w),'faces':len(g),'percent_faces':100*len(g)/len(f),'file':path.name, 'sha256':digest(path),'deviation_mm_nominal':m,'seconds':round(time.monotonic()-started,2)}
        rows.append(row)
        print(f"V={len(w)} F={len(g)} max={m['combined']['max']:.6f} RMS={m['combined']['rms']:.6f}",flush=True)
    info={'reference_vertices':len(v),'reference_faces':len(f),'sample_count_per_direction':n,'seed_reference':2026,'seed_variant':2027,'method':'Uniform Laplacian Taubin lambda=0.5 mu=-0.53; fixed endpoints of open/nonmanifold edges; VTK quadric decimation with volume preservation and boundary weight 10 (where supported). Independently derived from SCALE. Bidirectional sampled unsigned point-to-triangle distance; not exact Hausdorff.', 'units':'nominal mm, scale validity not independently verified', 'geometry_only':True, 'fixed_vertices_in_smoothing':int(fixed.sum()), 'trial_threshold_mm':threshold, 'variants':rows}
    if threshold is not None:
        allowed=[r for r in rows if r['variant'].startswith('DECIMATE') and r['deviation_mm_nominal']['combined']['max']<=threshold]
        info['candidate_by_sampled_max']=min(allowed,key=lambda r:r['faces'])['variant'] if allowed else None
    (outdir/'metrics.json').write_text(json.dumps(info,ensure_ascii=False,indent=2),encoding='utf-8')
    lines=['# LR3 — сглаживание и децимация','',info['method'],'','Единицы: условные мм после SCALE; максимум выборочный. Исходная сетка не изменялась.','',f"Исходные V/F: {len(v)} / {len(f)}; выборка {n} точек на направление.",'','| Вариант | Вершин | Граней | Доля, % | Max, мм | RMS, мм | P95, мм |','|---|---:|---:|---:|---:|---:|---:|']
    for r in rows:
        m=r['deviation_mm_nominal']['combined']
        lines.append(f"| {r['variant']} | {r['vertices']} | {r['faces']} | {r['percent_faces']:.3f} | {m['max']:.6f} | {m['rms']:.6f} | {m['p95']:.6f} |")
    lines+=['','Точные глобальные границы отклонения не вычислялись. Выбор уровня и допустимый порог требуют оценки требований работы.']
    if threshold is not None: lines.append(f"Пробный порог: {threshold} мм. Кандидат по выборочному максимуму: {info['candidate_by_sampled_max'] or 'нет'}. Не является гарантией допуска.")
    (outdir/'metrics.md').write_text('\n'.join(lines)+'\n',encoding='utf-8')
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    dec=sorted([r for r in rows if r['variant'].startswith('DECIMATE')],key=lambda r:r['percent_faces'])
    plt.figure(figsize=(7,4));plt.plot([r['percent_faces'] for r in dec],[r['deviation_mm_nominal']['combined']['max'] for r in dec],marker='o',label='Max sampled');plt.plot([r['percent_faces'] for r in dec],[r['deviation_mm_nominal']['combined']['rms'] for r in dec],marker='s',label='RMS');plt.xlabel('Retained triangles, %');plt.ylabel('Distance, nominal mm');plt.grid(alpha=.3);plt.legend();plt.tight_layout();plt.savefig(outdir/'decimation_error.png',dpi=180);plt.close()
    return info


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root',type=Path,default=ROOT);p.add_argument('--samples',type=int,default=SAMPLES)
    p.add_argument('--model',type=int,choices=[2,3]);p.add_argument('--threshold-mm',type=float);p.add_argument('--output-folder',default=OUTPUT_FOLDER)
    args=p.parse_args()
    root=(ROOT / args.root).resolve()
    output_folder=Path(args.output_folder)
    if output_folder.is_absolute() or output_folder == Path('.') or '..' in output_folder.parts or output_folder.drive:
        p.error('--output-folder must be a relative subdirectory of each model folder')
    print(f'Repository: {root}',flush=True)
    if args.samples<100 or (args.threshold_mm is not None and args.threshold_mm<=0):p.error('Invalid samples or threshold')
    # Fail early if either requested source is missing or differs from known Git LFS hashes.
    inputs=[]
    for i in ([args.model] if args.model else [2,3]):
        folder=root/'photogrammetry'/f'модель {i}'
        src=folder/f'Модель {i} объект и линейка Remove Duplicate Vertices SCALE.obj'
        if not src.is_file():raise FileNotFoundError(src)
        expected=FILES[i]
        with src.open('rb') as check:
            if check.read(64).startswith(b'version https://git-lfs.github.com/spec/v1'):
                raise ValueError(f'Git LFS pointer, not a mesh: {src}. Run git lfs pull.')
        if digest(src)!=expected[2]:raise ValueError(f'Source SHA256 mismatch: {src}')
        inputs.append((i,folder,src,expected))
    for i,folder,src,(nv,nf,_) in inputs:
        v,f=load_obj(src)
        if (len(v),len(f))!=(nv,nf):raise ValueError(f'Unexpected geometry counts: {src}: {len(v)}, {len(f)}')
        experiment(v,f,folder/output_folder,f'Модель {i} SCALE',args.samples,args.threshold_mm)

if __name__=='__main__': main()
