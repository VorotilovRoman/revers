"""Reproduce the LR6 neck-entry diagnostic from the existing longitudinal JSON.
No CAD, alignment, extrapolation outside X=[-4,4], or 3D distance is implied.
Run from repository root: python scripts/lr6_neck_entry_candidates.py
"""
import argparse
import bisect
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
XS = (-4, 0, 4)
YS = tuple(30.5 + i * .5 for i in range(10)) + (36.,)
FLAT = 10.15
MODELS = ("baseline", "wedge", "linear", "quadratic")


def stats(rows, predict):
    errors = [predict(x, y) - z for x, y, z in rows]
    if not errors:
        raise ValueError("empty validation group")
    n = len(errors)
    ordered = sorted(map(abs, errors))
    return dict(n=n, rms=math.sqrt(math.fsum(e*e for e in errors)/n),
                mean=math.fsum(errors)/n, p95=ordered[math.ceil(.95*n)-1],
                max=ordered[-1])


def analyze(source):
    rows = {}
    for key, section in source["sections"].items():
        x = int(key.removeprefix("X_"))
        for row in section["rows"]:
            y = float(row["y"])
            if -4 <= x <= 4 and 30.5 <= y <= 38:
                z = float(row["max"])
                if len(row["z"]) != 2 or not math.isfinite(z) or z != max(row["z"]):
                    raise ValueError(f"ambiguous or invalid scan section {x}, {y}")
                if (x, y) in rows:
                    raise ValueError("duplicate sample")
                rows[x, y] = z
    expected = {(x, 30.5 + i*.25) for x in (-4,-2,0,2,4) for i in range(31)}
    if set(rows) != expected:
        raise ValueError("unexpected section coverage")
    d = [(x,y,z) for (x,y),z in rows.items()]
    train = [(x,y,z) for x,y,z in d if x in XS and y in YS[:-1]]
    def wedge(x, y, slope, end):
        return FLAT + max(0., slope*(end-y))
    rms, slope, end = min((stats(train, lambda x,y: wedge(x,y,s/20,k/20))["rms"], s/20, k/20)
                          for s in range(20,61) for k in range(690,731))
    net = [[rows[x,y] if y != 36 else FLAT for y in YS] for x in XS]
    def surface(x,y,quadratic):
        if not -4 <= x <= 4 or y < YS[0]:
            raise ValueError("outside diagnostic domain")
        if y >= 36:
            return FLAT
        i = max(1, bisect.bisect_left(YS,y))
        q = (y-YS[i-1])/(YS[i]-YS[i-1])
        a,b,c = [r[i-1]*(1-q)+r[i]*q for r in net]
        u = x/4
        v = (b+u*(c-a)/2+u*u*(c+a-2*b)/2 if quadratic
             else b-u*(a-b) if u<0 else b+u*(c-b))
        return max(FLAT,v)
    predictors = (lambda x,y: FLAT, lambda x,y: wedge(x,y,slope,end),
                  lambda x,y: surface(x,y,False), lambda x,y: surface(x,y,True))
    groups = dict(train=train,
                  hold_x_minus2=[t for t in d if t[0]==-2 and t[1]<36],
                  hold_x_plus2=[t for t in d if t[0]==2 and t[1]<36],
                  hold_x=[t for t in d if abs(t[0])==2 and t[1]<36],
                  hold_y=[t for t in d if t[0] in XS and t[1] not in YS and t[1]<36],
                  settled=[t for t in d if t[1]>=36])
    return dict(wedge=dict(s=slope,end=end,rms=rms), control_net=dict(x=list(XS),y=list(YS),z=net),
                metrics={k:{m:stats(g,p) for m,p in zip(MODELS,predictors)} for k,g in groups.items()})


def verify(actual, reference, path=""):
    if isinstance(actual, dict):
        for k,v in actual.items():
            verify(v,reference[k],f"{path}/{k}")
    elif isinstance(actual,list):
        if len(actual)!=len(reference):
            raise ValueError(f"length mismatch {path}")
        for i,v in enumerate(actual):
            verify(v,reference[i],f"{path}/{i}")
    elif not math.isclose(actual,reference,rel_tol=1e-10,abs_tol=1e-8):
        raise ValueError(f"mismatch {path}: {actual} != {reference}")


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--source",type=Path,default=ROOT/"scan/lr6/neck_entry_longitudinal.json")
    p.add_argument("--reference",type=Path,default=ROOT/"scan/lr6/neck_entry_candidate_check.json")
    args=p.parse_args()
    result=analyze(json.loads(args.source.read_text(encoding="utf-8")))
    verify(result,json.loads(args.reference.read_text(encoding="utf-8")))
    print(json.dumps(result,indent=2))
    print("PASS: published diagnostic reproduced (absolute tolerance 1e-8 mm)")


if __name__=="__main__":
    main()
