"""Embed the published repair image without modifying original geometry."""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
image=ROOT/'scan/final/local_repair.png'
if not image.is_file():raise FileNotFoundError(image)
marker='<!-- lr3-final-repair-original -->'
for p,url in [('ЛР3_Воротилов.md','scan/final/local_repair.png'),('scan/final/README.md','local_repair.png')]:
    path=ROOT/p;s=path.read_text(encoding='utf-8')
    if marker not in s:
        s+='\n\n'+marker+'\n\n![Локальный ремонт: исходная и восстановленная триангуляция]('+url+')\n'
        path.write_text(s,encoding='utf-8')
