#!/usr/bin/env python3
"""Render source-faithful screenshots of STL/OBJ/PLY; source geometry is never changed."""
from __future__ import annotations
import argparse
import math
import subprocess
from pathlib import Path
import vtk

READERS={'.stl':vtk.vtkSTLReader,'.obj':vtk.vtkOBJReader,'.ply':vtk.vtkPLYReader}
VIEWS=[
    ('iso',(1,1,.85)),
    ('plus_x',(1,0,0)),
    ('plus_y',(0,1,0)),
    ('plus_z',(0,0,1)),
    ('opposite_iso',(-1,-1,.85)),
    ('wireframe',(1,1,.85)),
]
def render(src:Path,out:Path,max_faces:int,width:int,height:int):
    with src.open('rb') as f:
        if f.read(64).startswith(b'version https://git-lfs.github.com/spec'):
            raise ValueError('Git LFS pointer; run git lfs pull')
    r=READERS[src.suffix.lower()]();r.SetFileName(str(src));r.Update()
    data=r.GetOutput();n=data.GetNumberOfPoints();f=data.GetNumberOfPolys()
    if not n: raise ValueError('empty mesh')
    bounds=data.GetBounds()
    center=[(bounds[2*i]+bounds[2*i+1])/2 for i in range(3)]
    diagonal=max(bounds[2*i+1]-bounds[2*i] for i in range(3))
    # Preview-only decimation, not a modification of the source file.
    preview=data
    if f>max_faces:
        clean=vtk.vtkCleanPolyData();clean.SetInputData(data);clean.Update()
        dec=vtk.vtkQuadricDecimation();dec.SetInputConnection(clean.GetOutputPort())
        dec.SetTargetReduction(max(0,1-max_faces/f));dec.Update();preview=dec.GetOutput()
    mapper=vtk.vtkPolyDataMapper();mapper.SetInputData(preview);mapper.ScalarVisibilityOff()
    actor=vtk.vtkActor();actor.SetMapper(mapper)
    actor.GetProperty().SetColor(.47,.73,.84)
    if f==0:
        g=vtk.vtkVertexGlyphFilter();g.SetInputData(data);g.Update()
        mapper.SetInputConnection(g.GetOutputPort())
        actor.GetProperty().SetRepresentationToPoints()
        actor.GetProperty().SetPointSize(2)
    ren=vtk.vtkRenderer();ren.SetBackground(.96,.975,.99);ren.SetBackground2(.87,.92,.96)
    ren.GradientBackgroundOn();ren.AddActor(actor)
    window=vtk.vtkRenderWindow();window.AddRenderer(ren);window.SetSize(width,height)
    window.SetOffScreenRendering(True);window.SetMultiSamples(0)
    out.mkdir(parents=True,exist_ok=True)
    for view,vec in VIEWS:
        mag=math.sqrt(sum(x*x for x in vec));direction=[x/mag for x in vec]
        camera=vtk.vtkCamera();camera.SetFocalPoint(*center)
        camera.SetPosition(*(center[i]+direction[i]*diagonal*3 for i in range(3)))
        camera.SetViewUp(0,1,0) if abs(direction[2])>.96 else camera.SetViewUp(0,0,1)
        camera.ParallelProjectionOn();camera.SetParallelScale(diagonal*.70)
        ren.SetActiveCamera(camera);ren.ResetCameraClippingRange()
        actor.GetProperty().SetEdgeVisibility(view=='wireframe' and f>0)
        window.Render()
        grab=vtk.vtkWindowToImageFilter();grab.SetInput(window)
        grab.ReadFrontBufferOff();grab.Update()
        writer=vtk.vtkPNGWriter();writer.SetInputConnection(grab.GetOutputPort())
        writer.SetFileName(str(out/(view+'.png')));writer.Write()
    window.Finalize();print(src,':',n,'points;',f,'faces;',len(VIEWS),'screenshots')
def main():
    p=argparse.ArgumentParser();p.add_argument('--repo',type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument('--max-faces',type=int,default=40000)
    p.add_argument('--width',type=int,default=800);p.add_argument('--height',type=int,default=600)
    p.add_argument('--commit',action='store_true')
    a=p.parse_args();root=a.repo.resolve();done=0
    for src in sorted(root.rglob('*')):
        if src.suffix.lower() not in READERS or any(x in src.parts for x in ('.git','md_assets','3d_screenshots')):continue
        dest=root/'3d_screenshots'/'generated'/src.relative_to(root).with_suffix('')
        try:render(src,dest,a.max_faces,a.width,a.height);done+=1
        except Exception as ex: print('SKIPPED',src,ex)
    if not done:raise SystemExit('No models rendered; check git lfs pull')
    if a.commit:
        subprocess.run(['git','add','--','3d_screenshots/generated'],cwd=root,check=True)
        r=subprocess.run(['git','diff','--cached','--quiet'],cwd=root)
        if r.returncode==1:
            subprocess.run(['git','commit','-m','docs: 3D model screenshots'],cwd=root,check=True)
        elif r.returncode:raise RuntimeError('git diff --cached failed')
if __name__=='__main__':main()
