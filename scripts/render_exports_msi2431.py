#!/usr/bin/env python3
"""Render actual exported OBJ/STL geometry to six comparable views.

Reads only original meshes; simplifies only temporary preview geometry.
Does not run via GitHub Actions. Requires vtk, pillow and numpy.
"""
from __future__ import annotations

import argparse
import math
import subprocess
import tempfile
from pathlib import Path

import numpy as np
import vtk
from PIL import Image, ImageDraw, ImageFont

MODEL_RELATIVE = [
    ('OBJ_2', 'Еще проект CrealityScan/Detal_MSI2431_2.obj', (.35, .67, .76)),
    ('STL_3', 'Еще проект CrealityScan/Detal_MSI2431_3.stl', (.59, .69, .73)),
]
VIEWS = [
    ('01_iso_front', (1.3, .8, 1.55), (0, 1, 0)),
    ('02_iso_reverse', (-1.3, .75, -1.4), (0, 1, 0)),
    ('03_front_z', (0, 0, 1), (0, 1, 0)),
    ('04_side_x', (1, 0, 0), (0, 1, 0)),
    ('05_top_y', (0, 1, 0), (0, 0, 1)),
    ('06_wireframe_iso', (1.3, .8, 1.55), (0, 1, 0)),
]


def render_model(src: Path, out: Path, label: str, color: tuple[float, float, float],
                 max_faces: int, webp_quality: int) -> None:
    with src.open('rb') as f:
        if f.read(96).startswith(b'version https://git-lfs.github.com/spec'):
            raise ValueError(f'Git LFS pointer instead of mesh: {src}; run git lfs pull')
    reader = vtk.vtkSTLReader() if src.suffix.lower() == '.stl' else vtk.vtkOBJReader()
    reader.SetFileName(str(src))
    reader.Update()
    poly = reader.GetOutput()
    nfaces = poly.GetNumberOfPolys()
    if not nfaces:
        raise ValueError(f'Empty mesh: {src}')
    tris = vtk.vtkTriangleFilter()
    tris.SetInputData(poly)
    dec = vtk.vtkQuadricDecimation()
    dec.SetInputConnection(tris.GetOutputPort())
    dec.SetTargetReduction(max(0.0, 1.0 - max_faces / nfaces))
    dec.Update()
    normals = vtk.vtkPolyDataNormals()
    normals.SetInputConnection(dec.GetOutputPort())
    normals.ComputePointNormalsOn()
    normals.SplittingOff()
    normals.Update()
    mapper = vtk.vtkPolyDataMapper()
    mapper.SetInputConnection(normals.GetOutputPort())
    mapper.ScalarVisibilityOff()
    actor = vtk.vtkActor()
    actor.SetMapper(mapper)
    prop = actor.GetProperty()
    prop.SetColor(*color)
    prop.SetSpecular(.22)
    prop.SetSpecularPower(25)
    prop.SetAmbient(.14)
    prop.SetDiffuse(.86)
    prop.SetInterpolationToPhong()
    renderer = vtk.vtkRenderer()
    renderer.SetBackground(.970, .974, .978)
    renderer.AddActor(actor)
    window = vtk.vtkRenderWindow()
    window.SetOffScreenRendering(True)
    window.SetMultiSamples(0)
    window.SetSize(1280, 1080)
    window.AddRenderer(renderer)
    center = poly.GetCenter()
    bounds = poly.GetBounds()
    span = max(bounds[1] - bounds[0], bounds[3] - bounds[2], bounds[5] - bounds[4])
    out.mkdir(parents=True, exist_ok=True)
    try:
        font = ImageFont.truetype('DejaVuSans.ttf', 34)
        small = ImageFont.truetype('DejaVuSans.ttf', 24)
    except OSError:
        font = small = ImageFont.load_default()
    with tempfile.TemporaryDirectory() as d:
        temp_png = Path(d) / 'scene.png'
        for item, vec, up in VIEWS:
            norm = math.sqrt(sum(c * c for c in vec))
            unit = [c / norm for c in vec]
            cam = vtk.vtkCamera()
            cam.SetFocalPoint(*center)
            cam.SetPosition(*(center[j] + unit[j] * span * 2.7 for j in range(3)))
            cam.SetViewUp(*up)
            cam.ParallelProjectionOn()
            cam.SetParallelScale(span * .66)
            renderer.SetActiveCamera(cam)
            renderer.ResetCameraClippingRange()
            prop.SetEdgeVisibility(item == '06_wireframe_iso')
            prop.SetEdgeColor(.16, .22, .25)
            prop.SetLineWidth(.5)
            window.Render()
            capture = vtk.vtkWindowToImageFilter()
            capture.SetInput(window)
            capture.ReadFrontBufferOff()
            capture.Update()
            writer = vtk.vtkPNGWriter()
            writer.SetFileName(str(temp_png))
            writer.SetInputConnection(capture.GetOutputPort())
            writer.Write()
            base = Image.open(temp_png).convert('RGB')
            array = np.asarray(base)
            y, x = np.nonzero((array[:, :, 0] < 235) | (array[:, :, 1] < 238) | (array[:, :, 2] < 240))
            if not len(x):
                raise RuntimeError(f'Blank rendering: {src} {item}')
            crop = base.crop((max(0, int(x.min()) - 40), max(0, int(y.min()) - 40),
                              min(base.width, int(x.max()) + 40), min(base.height, int(y.max()) + 40)))
            canvas = Image.new('RGB', (1400, 1080), (247, 248, 250))
            scale = min(1310 / crop.width, 930 / crop.height)
            picture = crop.resize((round(crop.width * scale), round(crop.height * scale)), Image.Resampling.LANCZOS)
            canvas.paste(picture, ((1400 - picture.width) // 2, 90 + (930 - picture.height) // 2))
            draw = ImageDraw.Draw(canvas)
            draw.text((30, 25), f'{label}  |  {item}', font=font, fill=(32, 47, 61))
            draw.text((30, 1036), 'Источник: собственная сетка; оси в координатах файла; масштаб изображений условный',
                      font=small, fill=(88, 94, 102))
            output = out / (item + '.webp')
            canvas.save(output, 'WEBP', quality=webp_quality, method=6)
            print(output, output.stat().st_size)
    window.Finalize()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--max-faces', type=int, default=100_000)
    parser.add_argument('--webp-quality', type=int, default=54)
    parser.add_argument('--commit', action='store_true', help='Commit images locally after generation; does not push')
    args = parser.parse_args()
    root = args.root.resolve()
    for label, relative, color in MODEL_RELATIVE:
        render_model(root / relative, root / '3d_screenshots' / 'exports_msi2431' / label,
                     label, color, args.max_faces, args.webp_quality)
    if args.commit:
        subprocess.run(['git', 'add', '--', '3d_screenshots/exports_msi2431'], cwd=root, check=True)
        diff = subprocess.run(['git', 'diff', '--cached', '--quiet'], cwd=root)
        if diff.returncode == 1:
            subprocess.run(['git', 'commit', '-m', 'docs: render confirmed scan exports'], cwd=root, check=True)
        elif diff.returncode:
            raise RuntimeError('git diff --cached failed')


if __name__ == '__main__':
    main()