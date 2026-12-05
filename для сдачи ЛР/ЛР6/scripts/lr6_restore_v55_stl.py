"""Undo the explicit +100 mm AutoCAD export translation of the nominal V5.5."""
import argparse
from pathlib import Path
import hashlib
import json
import numpy as np
import trimesh

EXPECTED = np.array([[-28., -20., -42.7], [28.5, 120., 28.]])
SHIFT = np.array([100., 100., 100.])
TOL = 0.15

def check(mesh, expected):
    if not isinstance(mesh, trimesh.Trimesh) or not len(mesh.faces):
        raise ValueError("Expected a nonempty triangle mesh")
    if not np.isfinite(mesh.vertices).all():
        raise ValueError("Nonfinite vertices")
    if not np.allclose(mesh.bounds, expected, atol=TOL, rtol=0):
        raise ValueError(f"Unexpected bounds {mesh.bounds.tolist()}; expected {expected.tolist()}. "
                         "Do not align or scale automatically. Check export coordinates.")

def restore(mesh):
    check(mesh, EXPECTED + SHIFT)
    result = mesh.copy()
    result.apply_translation(-SHIFT)
    check(result, EXPECTED)
    return result

def self_test():
    original = trimesh.creation.box(extents=EXPECTED[1]-EXPECTED[0])
    original.apply_translation(EXPECTED.mean(axis=0))
    shifted = original.copy()
    shifted.apply_translation(SHIFT)
    recovered = restore(shifted)
    assert np.allclose(recovered.vertices, original.vertices, atol=1e-10, rtol=0)
    try:
        restore(original)
    except ValueError:
        pass
    else:
        raise AssertionError("Unexpected unshifted export accepted")
    print("V5.5 translation self-test: PASS")

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input", type=Path)
    p.add_argument("--output", type=Path)
    p.add_argument("--self-test", action="store_true")
    a = p.parse_args()
    self_test()
    if a.self_test:
        return
    if not a.input or not a.output:
        p.error("Supply --input and --output")
    if a.output.exists() or a.input.resolve() == a.output.resolve():
        p.error("Output must be a new file")
    if a.input.suffix.lower() != ".stl" or a.output.suffix.lower() != ".stl":
        p.error("STL files required")
    mesh = trimesh.load_mesh(a.input, process=False)
    result = restore(mesh)
    # Re-read exported STL before publication to check binary quantization.
    raw = result.export(file_type="stl")
    import io
    check(trimesh.load_mesh(io.BytesIO(raw), file_type="stl", process=False), EXPECTED)
    a.output.parent.mkdir(parents=True, exist_ok=True)
    with a.output.open("xb") as f:
        f.write(raw)
    print(json.dumps(dict(input_sha256=hashlib.sha256(a.input.read_bytes()).hexdigest(),
                          output_sha256=hashlib.sha256(raw).hexdigest(),
                          input_bounds_mm=mesh.bounds.tolist(),
                          output_bounds_mm=result.bounds.tolist(),
                          faces=len(result.faces),
                          translation_mm=(-SHIFT).tolist()), indent=2))

if __name__ == "__main__":
    main()
