# ЛР3 — комплект сдачи

**[Итоговый отчёт MD](%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2.md)** · [Методические указания](%D0%9C%D0%A3_%D0%BB%D0%B0%D0%B1%D0%BE%D1%80%D0%B0%D1%82%D0%BE%D1%80%D0%BD%D0%B0%D1%8F_3.md)

## Основные материалы

- [scan_final.ply](scan/final/scan_final.ply)
- [scan_final.stl](scan/final/scan_final.stl)
- [reconstructed_regions.json](scan/final/reconstructed_regions.json)
- [metrics.json](photogrammetry/%D0%BC%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%202/LR3_smoothing_decimation/metrics.json)
- [metrics.json](photogrammetry/%D0%BC%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C%203/LR3_smoothing_decimation/metrics.json)

## Состав

| Раздел | Файлов |
|---|---:|
| 3d_screenshots | 6 |
| audit | 2 |
| md_assets | 20 |
| photogrammetry | 85 |
| scan | 83 |
| scripts | 11 |
| Сканы отчетов | 3 |
| Файлы в корне | 7 |

Рабочий набор: scan_final.ply и scan_final.stl. Индивидуальные P2/P3 и фильтры — доказательная база.

Источник: `b4f1a80094ca2f1346dedbe2f15e7ec9b104fad5`. Для полных объектов LFS: `git lfs pull`. Ссылки отчёта на другие ЛР ведут в соседние папки.

## Дополнительные материалы

- [МУ_лабораторная_3.docx](%D0%9C%D0%A3_%D0%BB%D0%B0%D0%B1%D0%BE%D1%80%D0%B0%D1%82%D0%BE%D1%80%D0%BD%D0%B0%D1%8F_3.docx)
- [Протокол_ЛР_03.xlsx](%D0%9F%D1%80%D0%BE%D1%82%D0%BE%D0%BA%D0%BE%D0%BB_%D0%9B%D0%A0_03.xlsx)
- [image1.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image1.jpg)
- [image10.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image10.jpg)
- [image11.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image11.jpg)
- [image12.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image12.jpg)
- [image13.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image13.jpg)
- [image14.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image14.jpg)
- [image15.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image15.jpg)
- [image16.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image16.jpg)
- [image17.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image17.jpg)
- [image2.png](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image2.png)
- [image3.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image3.jpg)
- [image4.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image4.jpg)
- [image5.png](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image5.png)
- [image6.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image6.jpg)
- [image7.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image7.jpg)
- [image8.jpg](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image8.jpg)
- [image9.png](md_assets/%D0%9B%D0%A03_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/media/image9.png)
- [03_STL_orthographic_projections.png](3d_screenshots/rendered/03_STL_orthographic_projections.png)
- [run_lr3_smooth_decimate.cmd](run_lr3_smooth_decimate.cmd)

Оригинальные DOCX методичек сохранены. Старые иллюстрации в md_assets — дополнительные материалы, не новая редакция отчёта. XLSX-протокол включён как исходный файл; его актуальность и заполненность не удостоверены, окончательный протокол содержится в MD. Ссылки вспомогательных MD перепривязаны к локальным материалам или архиву, когда исходная цель существует. Исходных неразрешённых ссылок вспомогательных файлов: 0. Перечень — в manifest.json.
