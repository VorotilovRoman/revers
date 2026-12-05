from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
marker="<!-- v2-quality-original-figures -->"
figs={"datum_axonometric.png":"Аксонометрия фактической сетки и базы V2","datum_orthographic.png":"Ортогональные проекции сетки и базы V2","hole_location.png":"Расположение открытого контура и локальная триангуляция","small_component.png":"Проекции малой компоненты"}
for name in figs:
    if not (ROOT/"scan/v2_quality"/name).is_file():raise FileNotFoundError(name)
for path, names, prefix in [("ЛР1_Воротилов.md",list(figs)[:2],"scan/v2_quality/"),("ЛР3_Воротилов.md",list(figs),"scan/v2_quality/"),("scan/v2_quality/README.md",list(figs),"")]:
    file=ROOT/path; s=file.read_text(encoding="utf-8")
    if marker not in s:
        s+="\n\n"+marker+"\n\n## Оригинальные иллюстрации диагностики V2\n\n"+"\n\n".join(f"![{figs[n]}]({prefix}{n})" for n in names)+"\n"
        file.write_text(s,encoding="utf-8")
    print(path)
