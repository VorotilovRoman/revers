"""LR3 independent D-6 check of the two exact SCALE OBJ exports.
Run from any working directory: python scripts/lr3_check_height.py
Dependencies: numpy scipy. Read-only inputs; output to stdout.
"""
from pathlib import Path
import hashlib
import json
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.optimize import least_squares

ROOT = Path(__file__).resolve().parents[1]
EXPECTED = {
    2: ("ea4a7f6eabd315df3f95a7fc9c6d63d1c0deb856d698cef165a593bb544040fc", 299226, 590491),
    3: ("da9519308e136f69873729e3944d2a7f2aff66119287c679a48de8e250261ab4", 147101, 287848),
}
D6 = 140.5

def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()

def load(path):
    v, f = [], []
    with path.open("rb") as stream:
        for line in stream:
            if line.startswith(b"v "):
                v.append([float(x) for x in line.split()[1:4]])
            elif line.startswith(b"f "):
                f.append([int(x.split(b"/")[0]) - 1 for x in line.split()[1:]])
    v, f = np.asarray(v), np.asarray(f, dtype=np.int64)
    if not len(v) or not len(f) or f.shape[1] != 3 or f.min() < 0 or f.max() >= len(v):
        raise ValueError(f"Invalid triangular OBJ: {path}")
    return v, f

def fit_lower_contour(p, width):
    origin = p[:, [0, 2]].mean(0)
    b = p[p[:, 1] < p[:, 1].min() + 6]
    keys, idx = np.unique(np.floor((b[:, [0, 2]] - origin) / width).astype(int), axis=0, return_inverse=True)
    points = []
    for i in range(len(keys)):
        q = b[idx == i]
        if len(q) >= 8:
            q = q[np.argsort(q[:, 1])[:max(3, int(len(q) * .05))]]
            points.append(np.median(q, axis=0))
    q = np.asarray(points)
    X = np.c_[q[:, 0] - origin[0], q[:, 2] - origin[1], np.ones(len(q))]
    initial = np.linalg.lstsq(X, q[:, 1], rcond=None)[0]
    coef = least_squares(lambda c: X @ c - q[:, 1], initial, loss="soft_l1", f_scale=.35).x
    normal = np.array([-coef[0], 1., -coef[1]])
    normal /= np.linalg.norm(normal)
    anchor = np.array([origin[0], coef[2], origin[1]])
    heights = (p - anchor) @ normal
    residual = (q - anchor) @ normal
    return {
        "bin_width_mm_nominal": width,
        "contour_sample_count": len(q),
        "plane_anchor_xyz": anchor.tolist(),
        "plane_normal_xyz": normal.tolist(),
        "contour_fit_rms_mm_nominal": float(np.sqrt(np.mean(residual ** 2))),
        "height_mm_nominal": float(heights.max()),
        "uppermost_vertex_xyz": p[heights.argmax()].tolist(),
        "p99_9_height_mm_nominal": float(np.quantile(heights, .999)),
    }

def main():
    result = []
    for n, (sha, nv, nf) in EXPECTED.items():
        path = ROOT / "photogrammetry" / f"модель {n}" / f"Модель {n} объект и линейка Remove Duplicate Vertices SCALE.obj"
        if digest(path) != sha:
            raise ValueError(f"SHA256 mismatch or unresolved LFS pointer: {path}")
        v, f = load(path)
        if (len(v), len(f)) != (nv, nf):
            raise ValueError("Unexpected V/F")
        a, b = f[:, [0, 1, 2]].ravel(), f[:, [1, 2, 0]].ravel()
        nc, lab = connected_components(coo_matrix((np.ones(len(a), dtype=np.uint8), (a, b)), shape=(len(v), len(v))).tocsr(), directed=False)
        order = np.argsort(np.bincount(lab))[::-1]
        p = v[lab == order[0]]
        # Largest component is the gripper for these exact exports; confirmed by visual projections.
        # Y is approximately vertical in both models. Bottom underside is missing:
        # this fits a lower edge envelope, not a fully observed physical base plane.
        fits = [fit_lower_contour(p, w) for w in (2, 3, 5)]
        height = fits[1]["height_mm_nominal"]
        result.append({"model": n, "source_sha256": sha, "vertices": nv, "faces": nf,
                       "vertex_graph_components": int(nc), "largest_component_vertices": len(p),
                       "largest_component_y_min": float(p[:,1].min()),
                       "largest_component_y_max": float(p[:,1].max()),
                       "y_span_mm_nominal": float(np.ptp(p[:,1])),
                       "accepted_D6_mm": D6, "height_mm_nominal": height,
                       "signed_difference_mm": height-D6, "relative_difference_percent": 100*(height-D6)/D6,
                       "fits": fits})
    print(json.dumps(result, ensure_ascii=False, indent=2))

if __name__ == "__main__":
    main()
