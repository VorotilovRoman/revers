"""LR6: compare V3/V4 base envelopes on all five saved lower-base sections.

Run from repository root:
    python scripts/lr6_validate_v4_base.py
    python scripts/lr6_validate_v4_base.py --self-test

Requires NumPy. No input is modified. The diagnostic compares outer coordinate
intersections, not closest-surface distances; corner roundings and holes
are not inferred from the rectangular nominal model.
"""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np

from lr6_validate_v3_sections import intersect_x, metrics


def evaluate(seg, grid, nominal):
    rows = []
    for pos in grid:
        pos = float(pos)
        hit = intersect_x(seg, pos)
        if hit is None:
            rows.append(dict(position=pos, status="missing"))
            continue
        lo, hi, n = hit
        # The nominal region straddles zero; a one-sided section is inadequate.
        if not lo < 0 < hi:
            rows.append(dict(position=pos, status="insufficient bilateral coverage",
                             intersections=n))
            continue
        row = dict(position=pos, status="ok", scan_min=lo, scan_max=hi,
                   intersections=n)
        for key, (low, high) in nominal.items():
            row[key] = [low-lo, hi-high]
        rows.append(row)
    valid = [row for row in rows if row["status"] == "ok"]
    return dict(rows=rows, valid_probes=len(valid), total_probes=len(rows),
                summary={key: metrics([v for row in valid for v in row[key]])
                         for key in nominal})


def analyse(seg):
    # Avoid nominal outer edges and distinguish corner-sensitive probes.
    v3 = 61*26.5/57
    n_x = {"v3": (-28,28), "v4": (-28,28)}
    n_z = {"v3": (-v3,v3), "v4": (-30,28)}
    return dict(
        x_extent=evaluate(seg, np.arange(-26,26.001,.5), n_x),
        z_extent=evaluate(seg[:,:,[2,1,0]], np.arange(-26,26.001,.5), n_z),
        z_central=evaluate(seg[:,:,[2,1,0]], np.arange(-15,15.001,.5), n_z),
    )


def self_test():
    pts = np.array([[-28,112,-30],[28,112,-30],
                    [28,112,28],[-28,112,28]],dtype=float)
    seg = np.stack([pts,np.roll(pts,-1,axis=0)],axis=1)
    out = analyse(seg)
    assert out["x_extent"]["summary"]["v4"]["rms"] < 1e-12
    assert out["z_extent"]["summary"]["v4"]["rms"] < 1e-12
    assert out["z_extent"]["summary"]["v3"]["rms"] > 1
    assert out["z_extent"]["valid_probes"] == 105
    print("Synthetic rectangle: PASS")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input",type=Path,default=Path("scan/lr4/sections.npz"))
    p.add_argument("--output",type=Path,default=Path("scan/lr6/local_v4_base_validation.json"))
    p.add_argument("--self-test",action="store_true")
    a = p.parse_args()
    if a.self_test:
        self_test()
        return
    self_test()
    if a.input.resolve() == a.output.resolve():
        raise ValueError("Output must not overwrite input")
    if a.output.exists():
        raise FileExistsError(f"Choose a new output path: {a.output}")
    sections = {}
    with np.load(a.input,allow_pickle=False) as f:
        for y in (110,112,114,116,118):
            key = f"Y_{y}"
            s = np.asarray(f[key],dtype=float)
            if s.ndim != 3 or s.shape[1:] != (2,3) or not np.isfinite(s).all():
                raise ValueError(f"Invalid section {key}")
            if not np.allclose(s[:,:,1],y,atol=1e-5,rtol=0):
                raise ValueError(f"Unexpected plane for {key}")
            sections[key] = dict(segments=len(s), **analyse(s))
    report = dict(input=str(a.input),sha256=hashlib.sha256(a.input.read_bytes()).hexdigest(),
                  method="outer coordinate intersections, fixed V2 frame",
                  limitations="single scan, rectangular nominal profiles; not global accuracy",
                  sections=sections)
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    for key,r in sections.items():
        print(key, "Z:", r["z_extent"]["summary"], "X:", r["x_extent"]["summary"])
    print("Saved:",a.output)


if __name__ == "__main__":
    main()
