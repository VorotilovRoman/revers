"""Add original scan figures to Markdown after extracting the V2 publication bundle.
Run in repository root. Does not commit, push or modify source models.
"""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
MARK='<!-- lr3-original-figures-v2 -->'
sections={
 'ЛР1_Воротилов.md': [('bilateral_mount_depth.png','Карты глубины противоположных граней'),('bilateral_alignment.png','Четыре центра в системе V2')],
 'ЛР2_Воротилов.md': [('scan_day1_views.png','Шесть проекций первого скана'),('scan_day2_views.png','Шесть проекций второго скана')],
 'ЛР3_Воротилов.md': [('scan_day1_views.png','Проекции PLY первого дня'),('scan_day2_views.png','Проекции STL второго дня'),('mount_face_depth.png','Одностороннее исследование (исторический V1)'),('datum_alignment_v1.png','Одностороннее базирование V1 (не принято)'),('bilateral_mount_depth.png','Карты глубины двух граней'),('section_quality.png','Контроль качества сечений четырёх втулок'),('bilateral_alignment.png','Двустороннее базирование V2')],
 'scan/README.md': [('scan_day1_views.png','Первый скан'),('scan_day2_views.png','Второй скан'),('mount_face_depth.png','Исторический V1'),('datum_alignment_v1.png','Базирование V1'),('bilateral_mount_depth.png','Карты двух граней'),('section_quality.png','Контроль качества сечений'),('bilateral_alignment.png','Базирование V2')]
}
for rel,figures in sections.items():
    path=ROOT/rel
    if not path.is_file():raise FileNotFoundError(path)
    for name,_ in figures:
        if not (ROOT/'scan'/'figures'/name).is_file():raise FileNotFoundError(name)
for rel,figures in sections.items():
    path=ROOT/rel;content=path.read_text(encoding='utf-8');prefix='figures/' if rel.startswith('scan/') else 'scan/figures/'
    if MARK not in content:
        content+='\n\n'+MARK+'\n\n## Исходные иллюстрации исследования сканов V1/V2\n\n'+'\n\n'.join(f'![{caption}]({prefix}{name})\n\n*{caption}.*' for name,caption in figures)+'\n'
    path.write_text(content,encoding='utf-8');print('Updated:',rel)
print('Ready. Review git diff and stage only the intended files.')
