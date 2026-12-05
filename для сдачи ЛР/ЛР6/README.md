# ЛР6 — комплект сдачи

**[Итоговый отчёт MD](%D0%9B%D0%A06_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2_%D0%9C%D0%B5%D1%82%D0%B5%D0%BB%D0%BA%D0%B8%D0%BD.md)** · [Методические указания](%D0%9C%D0%A3_%D0%BB%D0%B0%D0%B1%D0%BE%D1%80%D0%B0%D1%82%D0%BE%D1%80%D0%BD%D0%B0%D1%8F_6.md)

## Итоговые чертежи

[Комплект V5.5: чертежи PDF/SVG, DXF, ведомость состава и модель](drawings/README.md).

## Основные материалы

- [Zahvat_Parametric_V5_5_test.dwg](model/00_%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C_%D0%B7%D0%B0%D1%85%D0%B2%D0%B0%D1%82%D0%B0/Zahvat_Parametric_V5_5_test.dwg)
- [Zahvat_Parametric_V5_5_candidate.lsp](model/00_%D0%9C%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C_%D0%B7%D0%B0%D1%85%D0%B2%D0%B0%D1%82%D0%B0/Zahvat_Parametric_V5_5_candidate.lsp)
- [Plank_L80_B20_AutoCAD.dwg](model/01_%D0%9F%D0%BB%D0%B0%D0%BD%D0%BA%D0%B0/Plank_L80_B20_AutoCAD.dwg)
- [Plank_L120_B30_AutoCAD.dwg](model/01_%D0%9F%D0%BB%D0%B0%D0%BD%D0%BA%D0%B0/Plank_L120_B30_AutoCAD.dwg)
- [KD-01_AutoCAD.dwg](model/02_%D0%9A%D0%94-01/KD-01_AutoCAD.dwg)
- [KD-01_assembly_verified.dwg](model/03_%D0%A1%D0%B1%D0%BE%D1%80%D0%BA%D0%B0/KD-01_assembly_verified.dwg)
- [V2_Y-5.dxf](scan/sections/%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2/V2_Y-5.dxf)
- [V2_Y0.dxf](scan/sections/%D0%9C%D0%B5%D1%82%D0%B5%D0%BB%D0%BA%D0%B8%D0%BD/V2_Y0.dxf)
- [KD-01_OCCT_same_drawing.step](export/STEP/KD-01_OCCT_same_drawing.step)
- [KD-01_AutoCAD.stl](export/STL/KD-01_AutoCAD.stl)
- [Zahvat_V55_OCCT.step](export/STEP/Zahvat_V55_OCCT.step) — аналитическая сборка V5.5; [протокол проверки](export/STEP/README_V55.md).
- [cad_v55_fixed.stl](scan/lr6/v55_native/cad_v55_fixed.stl)

## Состав

| Раздел | Файлов |
|---|---:|
| audit | 6 |
| export | 2 |
| md_assets | 7 |
| model | 9 |
| scan | 38 |
| scripts | 4 |
| tables | 2 |
| Файлы в корне | 4 |

Окончательная V5.5. Промежуточные CAD-кандидаты, резервные копии и временные модели исключены. Ассоциативная спецификация не найдена.

Источник: `b4f1a80094ca2f1346dedbe2f15e7ec9b104fad5`. Для полных объектов LFS: `git lfs pull`. Ссылки отчёта на другие ЛР ведут в соседние папки.

## Дополнительные материалы

- [МУ_лабораторная_6.docx](%D0%9C%D0%A3_%D0%BB%D0%B0%D0%B1%D0%BE%D1%80%D0%B0%D1%82%D0%BE%D1%80%D0%BD%D0%B0%D1%8F_6.docx)
- [image13.png](md_assets/%D0%9B%D0%A06_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2_%D0%9C%D0%B5%D1%82%D0%B5%D0%BB%D0%BA%D0%B8%D0%BD/media/image13.png)
- [image14.png](md_assets/%D0%9B%D0%A06_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2_%D0%9C%D0%B5%D1%82%D0%B5%D0%BB%D0%BA%D0%B8%D0%BD/media/image14.png)
- [Протокол_ЛР6_Воротилов_Метелкин_AutoCAD.xlsx](%D0%9F%D1%80%D0%BE%D1%82%D0%BE%D0%BA%D0%BE%D0%BB_%D0%9B%D0%A06_%D0%92%D0%BE%D1%80%D0%BE%D1%82%D0%B8%D0%BB%D0%BE%D0%B2_%D0%9C%D0%B5%D1%82%D0%B5%D0%BB%D0%BA%D0%B8%D0%BD_AutoCAD.xlsx)

Оригинальные DOCX методичек сохранены. Старые иллюстрации в md_assets — дополнительные материалы, не новая редакция отчёта. XLSX-протокол включён как исходный файл; его актуальность и заполненность не удостоверены, окончательный протокол содержится в MD. Дополнительные геометрические исследования и предыдущие кандидаты находятся в [архиве ЛР6](../../%D0%90%D1%80%D1%85%D0%B8%D0%B2/%D0%A0%D0%B0%D0%B1%D0%BE%D1%87%D0%B8%D0%B9_%D0%BF%D1%80%D0%BE%D0%B5%D0%BA%D1%82/scan/lr6/). Ссылки вспомогательных MD перепривязаны к локальным материалам или архиву. Исходных неразрешённых ссылок: 0; перечень в manifest.json.

Аналитические рисунки по сохранённым результатам: 5, каталог [figures_report](figures_report/). Источники и алгоритмы указаны в manifest.json (generated_report_figures). Новых измерений или испытаний нет.
