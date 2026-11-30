# 3D-модели: четырёхракурсные обзорные изображения

**Только модельная геометрия**, без страниц Word/Markdown. Файлы JPEG ниже реально закоммичены в Git. Каждое изображение содержит четыре ракурса одного исходного файла: ISO, +Z, +X, +Y.

Обзорные JPEG имеют низкое разрешение 240 × 187 пикселей. Для подробного осмотра используйте исходную модель и `scripts/render_3d_screenshots.py`, который создаёт 6 отдельных кадров 800 × 600. Скрипт не изменяет геометрию. Оси — координаты файлов, без подтверждения физических направлений.

## STL

Исходник: Mesh_Zahvat_mehanicheskyi.stl (переданный исходный STL)

![STL — изометрия, X/Y/Z](01_STL_four_views.jpg)

## OBJ 1

Исходник: [photogrammetry/Модель 1.obj](../../photogrammetry/%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%201.obj)

![OBJ 1 — изометрия, X/Y/Z](02_OBJ_552_frames_four_views.jpg)

## OBJ 2

Исходник: [photogrammetry/Модель 2.obj](../../photogrammetry/%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%202.obj)

![OBJ 2 — изометрия, X/Y/Z](03_OBJ_306_frames_four_views.jpg)

## OBJ 3

Исходник: [photogrammetry/Модель 3.obj](../../photogrammetry/%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%203.obj)

![OBJ 3 — изометрия, X/Y/Z](04_OBJ_80_photos_four_views.jpg)

## CrealityScan final

Исходник: [Zahvat_mehanicheskyi_creality_scan/pyemN_IOeU_sCgn_loBB/result/Mesh.ply](../../Zahvat_mehanicheskyi_creality_scan/pyemN_IOeU_sCgn_loBB/result/Mesh.ply)

![CrealityScan final — изометрия, X/Y/Z](05_final_CrealityScan_PLY_four_views.jpg)

## Scan_3 Fused

Исходник: [Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/Fused.ply](../../Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/Fused.ply)

![Scan_3 Fused — изометрия, X/Y/Z](06_scan3_Fused_PLY_four_views.jpg)

## Scan_3 points

Исходник: [Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/model.ply](../../Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/model.ply)

![Scan_3 points — изометрия, X/Y/Z](07_scan3_point_cloud_four_views.jpg)

## Ограничения

- Для трёх OBJ масштаб и качество геометрии фотограмметрии не подтверждены; видны искажения.
- Scan_3/Fused содержит посторонние участки и не является очищенной моделью.
- Неизвестные и не загруженные сеансы не заменяются фотографиями другого скана.
- Для оригинальных крупных скриншотов MeshLab/Meshroom см. [каталог 3d_screenshots](../README.md).
- GitHub Actions не используются.
