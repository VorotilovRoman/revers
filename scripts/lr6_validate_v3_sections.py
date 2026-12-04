"""LR6 V3: verify nominal mount contours against all 5 saved XZ sections.
Run from repository root: python scripts/lr6_validate_v3_sections.py
Requires numpy. Does not modify any original data or CAD files.
"""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np


def intersect_x(seg, z):
    """Intersections of 3D section segments with a horizontal XZ line."""
    if seg.ndim != 3 or seg.shape[1:] != (2, 3):
        raise ValueError("Expected segments of shape (N,2,3)")
    x1, z1 = seg[:, 0, 0], seg[:, 0, 2]
    x2, z2 = seg[:, 1, 0], seg[:, 1, 2]
    nonhorizontal = np.abs(z2-z1) > 1e-12
    crosses = nonhorizontal & (z >= np.minimum(z1,z2)) & (z <= np.maximum(z1,z2))
    xs = x1[crosses]+(x2[crosses]-x1[crosses])*(z-z1[crosses])/(z2[crosses]-z1[crosses])
    horizontal = ~nonhorizontal & np.isclose(z1,z,atol=1e-10,rtol=0)
    xs = np.concatenate((xs,x1[horizontal],x2[horizontal]))
    if len(xs) == 0:
        return None
    return float(xs.min()), float(xs.max()), int(len(xs))


def metrics(errors):
    a = np.asarray(errors, dtype=float)
    if not len(a):
        return None
    return dict(n=len(a), mean=float(a.mean()), rms=float(np.sqrt(np.mean(a*a))),
                p95_abs=float(np.quantile(np.abs(a),.95)), max_abs=float(np.max(np.abs(a))))


def analyse(seg, zgrid):
    rows = []
    for z in zgrid:
        z = float(z)
        hit = intersect_x(seg,z)
        if hit is None:
            rows.append(dict(z=z,status="missing"))
            continue
        lo, hi, n = hit
        if lo >= 0 or hi <= 0:
            rows.append(dict(z=z,status="insufficient bilateral coverage",intersections=n))
            continue
        row = dict(z=z,status="ok",xmin=lo,xmax=hi,intersections=n)
        # Distances along X, not Euclidean closest surface distances.
        # Exactly at a discontinuity, no single horizontal nominal value exists.
        for version,waist,flange in (("v2",15,7.5),("v3",16,10)):
            h = 20-flange
            if abs(abs(z)-h) < 1e-9:
                row[version] = None
            else:
                nominal = 28 if abs(z)>h else waist
                row[version] = [-lo-nominal,hi-nominal]
        rows.append(row)
    result = {}
    for name, subset in (
        ("all_comparable",[r for r in rows if r.get("v2") is not None and r.get("v3") is not None]),
        ("away_from_transitions",[r for r in rows if r.get("v2") is not None and r.get("v3") is not None
                                  and min(abs(abs(r["z"])-10),abs(abs(r["z"])-12.5))>=1]),
    ):
        result[name] = {v:metrics([d for r in subset for d in r[v]]) for v in ("v2","v3")}
    return dict(rows=rows,summary=result)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input", type=Path, default=Path("scan/lr4/sections.npz"))
    p.add_argument("--output", type=Path, default=Path("scan/lr6/local_v3_validation.json"))
    a = p.parse_args()
    if a.input.resolve() == a.output.resolve():
        raise ValueError("Output must not overwrite input")
    if a.output.exists():
        raise FileExistsError(f"Choose a new output path: {a.output}")
    zgrid = np.arange(-19,19.001,.25)
    results = {}
    with np.load(a.input,allow_pickle=False) as f:
        for y in (-5,0,5,10,15):
            key = f"Y_{y}"
            s = np.asarray(f[key],dtype=float)
            if not np.isfinite(s).all() or not np.allclose(s[:,:,1],y,atol=1e-5,rtol=0):
                raise ValueError(f"Invalid section coordinates: {key}")
            results[key] = dict(segments=len(s), role="candidate selection" if y in (-5,0)
                               else "additional section", **analyse(s,zgrid))
    report = dict(input=str(a.input),sha256=hashlib.sha256(a.input.read_bytes()).hexdigest(),
                  method="signed X deviation of bilateral outer intersections; fixed V2 coordinates",
                  caveat="not global surface accuracy; no fitting; transition boundaries excluded separately",
                  sections=results)
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(report,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
    for key,r in results.items():
        print(key,r["segments"],r["summary"])
    print("Saved:",a.output)


if __name__ == "__main__":
    main()
