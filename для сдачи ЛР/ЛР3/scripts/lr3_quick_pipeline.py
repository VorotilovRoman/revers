"""LR3: reproducible scale, smoothing/decimation, and 3-2-1 plane alignment.

Requires numpy and vtk (pip install numpy vtk). This script preserves original meshes;
outputs are new PLY/STL files. Metrics are sampled, NOT exact Hausdorff distances.
"""
from __future__ import annotations
import argparse
import csv
import json
from pathlib import Path
import numpy as np
import vtk
from vtk.util.numpy_support import vtk_to_numpy


def read_mesh(path):
    path = Path(path)
    readers = {".obj": vtk.vtkOBJReader, ".ply": vtk.vtkPLYReader, ".stl": vtk.vtkSTLReader}
    if path.suffix.lower() not in readers:
        raise ValueError(f"Unsupported mesh type: {path.suffix}")
    reader = readers[path.suffix.lower()]()
    reader.SetFileName(str(path.resolve()))
    reader.Update()
    triangulate = vtk.vtkTriangleFilter()
    triangulate.SetInputConnection(reader.GetOutputPort())
    triangulate.Update()
    poly = vtk.vtkPolyData()
    poly.DeepCopy(triangulate.GetOutput())
    if poly.GetNumberOfPoints() < 3 or poly.GetNumberOfPolys() == 0:
        raise ValueError(f"Empty mesh: {path}")
    return poly


def write_mesh(poly, path):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    cls = vtk.vtkPLYWriter if path.suffix.lower() == '.ply' else vtk.vtkSTLWriter
    if path.suffix.lower() not in ('.ply', '.stl'):
        raise ValueError('Output must be .ply or .stl')
    writer = cls()
    writer.SetInputData(poly)
    writer.SetFileName(str(path.resolve()))
    writer.SetFileTypeToBinary()
    if not writer.Write():
        raise RuntimeError(f'Export failed: {path}')
    return path


def read_xyz(path, min_points):
    pts = np.loadtxt(path, comments='#', usecols=(0, 1, 2), ndmin=2)
    if pts.shape[0] < min_points or not np.isfinite(pts).all():
        raise ValueError(f'{path}: expected >= {min_points} finite XYZ points, no headers')
    return pts


def transform(poly, matrix):
    matrix = np.asarray(matrix, dtype=np.float64)
    m = vtk.vtkMatrix4x4()
    for i in range(4):
        for j in range(4):
            m.SetElement(i, j, float(matrix[i,j]))
    t = vtk.vtkTransform(); t.SetMatrix(m)
    f = vtk.vtkTransformPolyDataFilter(); f.SetTransform(t); f.SetInputData(poly); f.Update()
    out = vtk.vtkPolyData(); out.DeepCopy(f.GetOutput())
    return out


def do_scale(a):
    mesh = read_mesh(a.mesh)
    marks = read_xyz(a.ruler, 2)
    if len(marks) != 2:
        raise ValueError('Ruler file must contain EXACTLY 2 XYZ rows: 0 mm and 200 mm')
    dist = float(np.linalg.norm(marks[1] - marks[0]))
    if not np.isfinite(dist) or dist < 1e-9:
        raise ValueError('Two ruler points coincide')
    scale = a.length_mm / dist
    M = np.diag([scale, scale, scale, 1.0])
    out = transform(mesh, M)
    path = write_mesh(out, a.output)
    data = {'input':str(a.mesh),'ruler':str(a.ruler),'measured_units':dist,
            'reference_length_mm':a.length_mm,'scale_factor':scale,
            'output_mm':str(path),'vertices':out.GetNumberOfPoints(),'faces':out.GetNumberOfPolys()}
    if a.check_points:
        check = read_xyz(a.check_points, 2)
        if len(check) != 2:
            raise ValueError('Independent check must have exactly 2 XYZ rows')
        mm = float(np.linalg.norm(check[1]-check[0]) * scale)
        data['independent_mm_measured'] = mm
        data['independent_mm_expected'] = a.check_mm
        data['independent_error_mm'] = mm - a.check_mm
    report = path.with_suffix('.json')
    report.write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(data,ensure_ascii=False,indent=2))


def smooth(poly, iterations, passband):
    f = vtk.vtkWindowedSincPolyDataFilter()
    f.SetInputData(poly)
    f.SetNumberOfIterations(iterations)
    f.SetPassBand(passband)
    f.BoundarySmoothingOff()
    f.FeatureEdgeSmoothingOff()
    f.NonManifoldSmoothingOff()
    f.NormalizeCoordinatesOn()
    f.Update()
    out = vtk.vtkPolyData(); out.DeepCopy(f.GetOutput())
    if out.GetNumberOfPolys() != poly.GetNumberOfPolys():
        raise RuntimeError('Unexpected smoothing face count change')
    return out


def decimate(poly, keep_fraction):
    f = vtk.vtkQuadricDecimation(); f.SetInputData(poly)
    f.SetTargetReduction(1.0-keep_fraction)
    f.VolumePreservationOn()
    f.Update()
    out = vtk.vtkPolyData(); out.DeepCopy(f.GetOutput())
    if out.GetNumberOfPolys() == 0:
        raise RuntimeError('Decimation produced empty mesh')
    return out


def sample_vertices(poly, n, seed):
    pts = vtk_to_numpy(poly.GetPoints().GetData())
    rng = np.random.default_rng(seed)
    ids = rng.choice(len(pts), min(n, len(pts)), replace=False)
    return pts[ids].astype(float)


def sampled_distance(reference, candidate, n):
    # Symmetric point-to-triangle-surface distances; deliberately a sampled estimate.
    to_candidate = vtk.vtkImplicitPolyDataDistance(); to_candidate.SetInput(candidate)
    to_reference = vtk.vtkImplicitPolyDataDistance(); to_reference.SetInput(reference)
    forward = [abs(to_candidate.EvaluateFunction(p)) for p in sample_vertices(reference,n,2026)]
    reverse = [abs(to_reference.EvaluateFunction(p)) for p in sample_vertices(candidate,n,2027)]
    values = np.asarray(forward+reverse,dtype=float)
    return {'rms_sampled_mm':float(np.sqrt(np.mean(values**2))),
            'max_sampled_mm':float(np.max(values)),
            'p95_sampled_mm':float(np.percentile(values,95)),
            'samples_total':int(len(values))}


def do_experiment(a):
    mesh = read_mesh(a.mesh)
    output = Path(a.outdir); output.mkdir(parents=True, exist_ok=True)
    rows=[]
    tests=[('smooth_weak',lambda:smooth(mesh,3,0.1)),
           ('smooth_strong',lambda:smooth(mesh,10,0.05)),
           ('decimate_50',lambda:decimate(mesh,0.50)),
           ('decimate_20',lambda:decimate(mesh,0.20)),
           ('decimate_10',lambda:decimate(mesh,0.10))]
    for label,run in tests:
        print('Running',label,flush=True)
        result=run()
        filename=output/(label+'.ply')
        write_mesh(result,filename)
        metrics=sampled_distance(mesh,result,a.samples)
        rows.append({'variant':label,'input_faces':mesh.GetNumberOfPolys(),
                     'output_faces':result.GetNumberOfPolys(),
                     'percent_faces':round(100*result.GetNumberOfPolys()/mesh.GetNumberOfPolys(),3),
                     **metrics,'output':str(filename)})
        print(label,'F=',result.GetNumberOfPolys(),'sample max(mm)=',metrics['max_sampled_mm'],flush=True)
    csvpath=output/'LR3_experiment_metrics.csv'
    with csvpath.open('w',newline='',encoding='utf-8-sig') as f:
        w=csv.DictWriter(f,fieldnames=rows[0].keys());w.writeheader();w.writerows(rows)
    (output/'LR3_experiment_metrics.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2),encoding='utf-8')
    try:
        import matplotlib.pyplot as plt
        names=[r['variant'] for r in rows if r['variant'].startswith('decimate_')]
        subset=[r for r in rows if r['variant'] in names]
        fig,ax=plt.subplots(figsize=(7,4))
        ax.plot([r['percent_faces'] for r in subset],[r['max_sampled_mm'] for r in subset],marker='o')
        ax.set_xlabel('Retained faces, %');ax.set_ylabel('Sampled maximum deviation, mm')
        ax.grid(True,alpha=.25);fig.tight_layout()
        fig.savefig(output/'LR3_decimation_error.png',dpi=180);plt.close(fig)
    except ImportError:
        print('matplotlib unavailable, chart skipped')
    print('Metrics:',csvpath)
    print('WARNING: max_sampled_mm is a finite-sample approximation, NOT exact Hausdorff maximum.')


def fit_plane(points):
    center=points.mean(axis=0)
    _,ss,vt=np.linalg.svd(points-center,full_matrices=False)
    if len(ss)<3 or ss[1]<1e-10*max(ss[0],1):
        raise ValueError('Points are nearly collinear; plane undefined')
    normal=vt[-1];normal/=np.linalg.norm(normal)
    rms=float(np.sqrt(np.mean(((points-center)@normal)**2)))
    return center,normal,rms


def plane_angle(u,v):
    return float(np.degrees(np.arccos(np.clip(abs(u@v),0.0,1.0))))


def do_align(a):
    A,B,C=(read_xyz(path,3) for path in (a.A,a.B,a.C))
    (ca,na,ra),(cb,nb,rb),(cc,nc,rc)=[fit_plane(x) for x in (A,B,C)]
    # Orient plane normals toward the remaining two plane centers (same convention as method).
    for n,ctr,other1,other2 in [(na,ca,cb,cc),(nb,cb,ca,cc),(nc,cc,ca,cb)]:
        if n@((other1+other2)/2-ctr) < 0: n *= -1
    z=na.copy()
    y=nb-(nb@z)*z
    if np.linalg.norm(y)<1e-4:
        raise ValueError('A and B normals are nearly parallel; cannot construct frame')
    y/=np.linalg.norm(y);x=np.cross(y,z);x/=np.linalg.norm(x)
    plane_normals=np.stack([na,nb,nc])
    condition=float(np.linalg.cond(plane_normals))
    if condition>1e3:
        raise ValueError(f'Bases nearly parallel, 3-plane intersection is unstable (cond={condition:.1f})')
    origin=np.linalg.solve(plane_normals,np.array([na@ca,nb@cb,nc@cc]))
    R=np.stack([x,y,z]);M=np.eye(4);M[:3,:3]=R;M[:3,3]=-R@origin
    result={'A_rms_mm':ra,'B_rms_mm':rb,'C_rms_mm':rc,
            'angle_A_B_deg':plane_angle(na,nb),'angle_A_C_deg':plane_angle(na,nc),
            'angle_B_C_deg':plane_angle(nb,nc),'condition_number':condition,
            'origin_source_units':origin.tolist(),
            'A_normal_after':(R@na).tolist(),'matrix_4x4':M.tolist(),
            'input_A':a.A,'input_B':a.B,'input_C':a.C}
    path=Path(a.outdir);path.mkdir(parents=True,exist_ok=True)
    np.savetxt(path/'LR3_alignment_matrix.txt',M,fmt='%.10f')
    if a.scan:
        scan=read_mesh(a.scan)
        transformed=transform(scan,M)
        write_mesh(transformed,path/'scan_aligned_lr3.ply')
        write_mesh(transformed,path/'scan_aligned_lr3.stl')
        result['scan_source']=str(a.scan)
        result['scan_output_ply']=str(path/'scan_aligned_lr3.ply')
        result['scan_output_stl']=str(path/'scan_aligned_lr3.stl')
        result['scan_faces']=transformed.GetNumberOfPolys()
    (path/'LR3_alignment_metrics.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(result,ensure_ascii=False,indent=2))
    if any(abs(result[k]-90)>5 for k in ['angle_A_B_deg','angle_A_C_deg','angle_B_C_deg']):
        print('WARNING: planes differ from orthogonality by >5 degrees, verify landmark choice')


def main():
    p=argparse.ArgumentParser(description='LR3 reproducible 3D processing')
    sub=p.add_subparsers(dest='task',required=True)
    sc=sub.add_parser('scale',help='Use TWO XYZ picks on ruler to scale OBJ to mm')
    sc.add_argument('--mesh',required=True);sc.add_argument('--ruler',required=True)
    sc.add_argument('--length-mm',type=float,default=200.0);sc.add_argument('--output',required=True)
    sc.add_argument('--check-points');sc.add_argument('--check-mm',type=float,default=38.5)
    sc.set_defaults(run=do_scale)
    ex=sub.add_parser('experiment',help='two smoothing + 50/20/10%% decimations; sampled distances')
    ex.add_argument('--mesh',required=True);ex.add_argument('--outdir',required=True)
    ex.add_argument('--samples',type=int,default=3000)
    ex.set_defaults(run=do_experiment)
    al=sub.add_parser('align',help='3-plane A/B/C fit and transform scan')
    for v in ['A','B','C']:al.add_argument('--'+v,required=True)
    al.add_argument('--scan');al.add_argument('--outdir',required=True);al.set_defaults(run=do_align)
    args=p.parse_args()
    if args.task=='scale' and args.length_mm<=0: p.error('--length-mm must be positive')
    if args.task=='experiment' and args.samples<100: p.error('--samples must be >=100')
    args.run(args)
if __name__=='__main__': main()
