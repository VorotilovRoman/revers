# 3D-модели: многопроекционные рендеры

Все изображения в этом каталоге — **снимки, реально созданные по 3D-геометрии**, а не скриншоты Word или Markdown. Исходные модели не изменялись. Для визуализации больших сеток применена временная децимация до ~30 000 граней, не затрагивающая сохранённый исходный файл.

**Виды на каждом изображении:** ISO (изометрия), +Z, +X, +Y. Обозначения относятся к системе координат исходного файла; это не утверждения об абсолютной ориентации магнитного захвата.

## Итоговая STL (локальный исходник, соответствует итоговой сетке CrealityScan)

![STL четыре вида](../rendered/04_STL_four_views.jpg)

## 552 кадров

Исходник: [photogrammetry/Модель 1.obj](../../photogrammetry/%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%201.obj)

![552 кадров](01_OBJ_Meshroom_552.jpg)

## 306 кадров

Исходник: [photogrammetry/Модель 2.obj](../../photogrammetry/%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%202.obj)

![306 кадров](02_OBJ_Meshroom_306.jpg)

## 80 фотографий

Исходник: [photogrammetry/Модель 3.obj](../../photogrammetry/%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%203.obj)

![80 фотографий](03_OBJ_Meshroom_80.jpg)

## Итоговое сканирование

Исходник: [Zahvat_mehanicheskyi_creality_scan/pyemN_IOeU_sCgn_loBB/result/Mesh.ply](../../Zahvat_mehanicheskyi_creality_scan/pyemN_IOeU_sCgn_loBB/result/Mesh.ply)

![Итоговое сканирование](04_CrealityScan_final_Mesh_PLY.jpg)

## Scan_3, необработанная сетка

Исходник: [Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/Fused.ply](../../Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/Fused.ply)

![Scan_3, необработанная сетка](05_Scan3_Fused_PLY.jpg)

## Scan_3, облако точек

Исходник: [Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/model.ply](../../Zahvat_mehanicheskyi_creality_scan/sbzjos5_kI8HAB_4M5BzS_oHFwJY/result/model.ply)

![Scan_3, облако точек](06_Scan3_model_PLY_points.jpg)

## Происхождение и ограничения

- `Mesh_Zahvat_mehanicheskyi.stl` поступил отдельным загруженным файлом; его изображение не следует приписывать другому STL из GitHub.
- Три OBJ — фотограмметрические реконструкции; их масштаб не подтверждён, а геометрия искажена.
- Для `Scan_3/Fused.ply` видны посторонние участки; это промежуточный результат, а не очищенный эталон.
- Для отсутствующих в рабочем окружении PLY и OBSCAN не создавались подменные рендеры.
- Эти JPG — компактные обзорные кадры 360×280. Крупные оригинальные снимки MeshLab и Meshroom сохранены в соседних каталогах.
