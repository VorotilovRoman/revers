"""Reproduce V5.5 distances and export coloured sampled clouds and local diagnostics."""
import argparse
import json
from pathlib import Path

import numpy as np
import trimesh
from lr6_compare_3d import load_mesh

ZONES = (
    "central_fastener_Y_lt_-10",
    "mount_-10_to_30",
    "neck_30_to_45",
    "collar_45_to_50",
    "upper_cover_50_to_60",
    "body_60_to_110",
    "bottom_cover_Y_ge_110",
    "fitting_side_Y60_to_110_Z_lt_-30.5",
)

def zone_ids(points):
    y, z = points[:, 1], points[:, 2]
    ids = np.searchsorted([-10, 30, 45, 50, 60, 110], y, side="right")
    ids[(y >= 60) & (y < 110) & (z < -30.5)] = 7
    return ids

def stats(d):
    if not len(d):
        return {"n": 0}
    return dict(n=len(d), mean_mm=float(d.mean()), rms_mm=float(np.sqrt(np.mean(d*d))),
                p50_mm=float(np.quantile(d,.5)), p95_mm=float(np.quantile(d,.95)),
                p99_mm=float(np.quantile(d,.99)), max_sampled_mm=float(d.max()),
                fraction_within={str(t):float(np.mean(d<=t)) for t in (.1,.25,.5,1.,2.)})

def samples(source, target, count, seed, chunk, naive=False):
    pts, _ = trimesh.sample.sample_surface(source, count, seed=seed)
    nearest = np.empty_like(pts)
    d = np.empty(count)
    query = trimesh.proximity.closest_point_naive if naive else trimesh.proximity.closest_point
    for i in range(0, count, chunk):
        j = min(i+chunk, count)
        nearest[i:j], d[i:j], _ = query(target, pts[i:j])
    if not np.isfinite(d).all() or not np.isfinite(nearest).all():
        raise ValueError("Nonfinite proximity result")
    return pts, nearest, d

def verify_against_reference(result, reference):
    for k in ("n","mean_mm","rms_mm","p50_mm","p95_mm","p99_mm","max_sampled_mm"):
        if not np.isclose(result[k], reference[k], atol=1e-6, rtol=0):
            raise ValueError(f"Reference mismatch: {k}: {result[k]} vs {reference[k]}")
    for k, v in result["fraction_within"].items():
        if not np.isclose(v, reference["fraction_within"][k], atol=1e-5, rtol=0):
            raise ValueError(f"Reference mismatch: fraction {k}")

def save_cloud(path, pts, d, cmap):
    rgb = np.rint(cmap(np.clip(d/2.,0.,1.))[:,:3]*255).astype(np.uint8)
    data = np.empty(len(d), dtype=[("x","<f4"),("y","<f4"),("z","<f4"),
                                  ("red","u1"),("green","u1"),("blue","u1"),
                                  ("distance_mm","<f4")])
    for i, k in enumerate(("x","y","z")):
        data[k] = pts[:,i]
    for i, k in enumerate(("red","green","blue")):
        data[k] = rgb[:,i]
    data["distance_mm"] = d
    header = ("ply\nformat binary_little_endian 1.0\n"
              f"element vertex {len(d)}\n"
              "property float x\nproperty float y\nproperty float z\n"
              "property uchar red\nproperty uchar green\nproperty uchar blue\n"
              "property float distance_mm\nend_header\n")
    with path.open("xb") as f:
        f.write(header.encode("ascii"))
        f.write(data.tobytes())

def save_maps(path, pts, d, name, plt, cmap):
    from matplotlib.colors import Normalize
    from matplotlib.cm import ScalarMappable
    fig, axes = plt.subplots(1, 4, figsize=(13, 7), constrained_layout=True)
    # View looking from +Z, -Z, +X, -X. Painter ordering is a projection, not a z-buffer.
    for ax, (horizontal, depth, sign, label) in zip(axes, (
        (0,2,1,"+Z: X-Y"),(0,2,-1,"-Z: X-Y"),
        (2,0,1,"+X: Z-Y"),(2,0,-1,"-X: Z-Y"))):
        order = np.argsort(sign*pts[:,depth], kind="stable")
        ax.scatter(sign*pts[order,horizontal], -pts[order,1],
                   c=d[order], cmap=cmap, vmin=0, vmax=2, s=1.2,
                   linewidths=0, rasterized=True)
        ax.set_title(label)
        ax.set_xlabel(("X" if horizontal==0 else "Z")+" (signed view), mm")
        ax.set_ylabel("-Y, mm")
        ax.set_aspect("equal")
        ax.set_xlim(-48,48)
        ax.set_ylim(-125,25)
        ax.grid(alpha=.15)
    fig.colorbar(ScalarMappable(norm=Normalize(0,2), cmap=cmap), ax=list(axes),
                 label="Unsigned nearest-surface distance, mm (>=2 clipped)", shrink=.65)
    fig.suptitle(name+" | fixed WCS, sampled projections; overlapping surfaces possible")
    fig.savefig(path, dpi=180)
    plt.close(fig)

def zone_report(pts, nearest, d):
    ids = zone_ids(pts)
    zones = {}
    for i, name in enumerate(ZONES):
        mask = ids==i
        z = stats(d[mask])
        z["fraction_of_source_samples"] = float(mask.mean())
        if mask.any():
            ix = np.flatnonzero(mask)
            ix = ix[np.argmax(d[ix])]
            z["max_sample_point_mm"] = pts[ix].tolist()
            z["nearest_target_point_mm"] = nearest[ix].tolist()
        zones[name] = z
    return zones

def self_test():
    a = trimesh.creation.box(extents=[10,10,10])
    b = trimesh.creation.box(extents=[8,8,8])
    p,q,d = samples(b,a,200,42,50,naive=True)
    assert np.allclose(d,1,atol=1e-10)
    assert np.allclose(np.linalg.norm(p-q,axis=1),d,atol=1e-10)
    test = np.array([[0,-11,0],[0,0,0],[0,30,0],[0,45,0],
                     [0,50,0],[0,60,0],[0,110,0],[0,70,-31]])
    assert zone_ids(test).tolist()==list(range(8))
    r = zone_report(p,q,d)
    assert sum(z["n"] for z in r.values())==200
    verify_against_reference(stats(d),stats(d))
    print("V5.5 deviation-map synthetic tests: PASS")

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--scan",type=Path)
    p.add_argument("--cad",type=Path)
    p.add_argument("--reference",type=Path)
    p.add_argument("--output-dir",type=Path)
    p.add_argument("--chunk",type=int,default=1000)
    p.add_argument("--self-test",action="store_true")
    a = p.parse_args()
    self_test()
    if a.self_test:
        return
    if not all((a.scan,a.cad,a.reference,a.output_dir)) or a.chunk<1:
        p.error("Supply scan, cad, reference JSON, new output directory and positive chunk")
    if a.output_dir.exists():
        p.error("Output directory must not already exist")
    import rtree
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    from matplotlib import colormaps
    ref = json.loads(a.reference.read_text(encoding="utf-8"))
    scan, sm = load_mesh(a.scan)
    cad, cm = load_mesh(a.cad)
    for key, meta in (("scan",sm),("cad",cm)):
        if meta["sha256"] != ref[key]["sha256"]:
            raise ValueError(f"{key} SHA-256 differs from reference")
    if "no alignment or scaling" not in ref["method"]:
        raise ValueError("Unexpected reference method")
    report = dict(method=ref["method"], reference=str(a.reference),
                  scan_sha256=sm["sha256"], cad_sha256=cm["sha256"],
                  zone_limitation="WCS coordinate bands, not segmented parts; boundary samples and hidden surfaces included",
                  projection_limitation="Point projections, not exact visible-surface renders; colours clip at 2 mm",
                  seed=ref["seed"], directions={})
    results = []
    for i, (name, source, target) in enumerate((
        ("scan_to_cad",scan,cad),("cad_to_scan",cad,scan))):
        print("Computing",name,flush=True)
        pts, nearest, d = samples(source,target,ref[name]["n"],ref["seed"]+i,a.chunk)
        global_stats = stats(d)
        verify_against_reference(global_stats,ref[name])
        zones = zone_report(pts,nearest,d)
        assert sum(z["n"] for z in zones.values())==len(d)
        report["directions"][name] = {"global":global_stats,"zones":zones}
        results.append((name,pts,nearest,d))
    a.output_dir.mkdir(parents=True,exist_ok=False)
    for name,pts,nearest,d in results:
        save_cloud(a.output_dir/(name+".ply"),pts,d,colormaps["viridis"])
        save_maps(a.output_dir/(name+".png"),pts,d,name,plt,colormaps["viridis"])
        np.savez_compressed(a.output_dir/(name+"_samples.npz"),points_mm=pts,
                            nearest_mm=nearest,distance_mm=d)
    (a.output_dir/"local_deviations.json").write_text(
        json.dumps(report,indent=2,allow_nan=False)+"\n",encoding="utf-8")
    print(json.dumps(report,indent=2,allow_nan=False))
    print("V5.5 deviation maps: PASS")

if __name__ == "__main__":
    main()
