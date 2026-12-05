# LR3 — сглаживание и децимация

Uniform Laplacian Taubin lambda=0.5 mu=-0.53; fixed endpoints of open/nonmanifold edges; VTK quadric decimation with volume preservation and boundary weight 10 (where supported). Independently derived from SCALE. Bidirectional sampled unsigned point-to-triangle distance; not exact Hausdorff.

Единицы: условные мм после SCALE; максимум выборочный. Исходная сетка не изменялась.

Исходные V/F: 147101 / 287848; выборка 100000 точек на направление.

| Вариант | Вершин | Граней | Доля, % | Max, мм | RMS, мм | P95, мм |
|---|---:|---:|---:|---:|---:|---:|
| SMOOTH 3 | 147101 | 287848 | 100.000 | 0.910957 | 0.023327 | 0.043462 |
| SMOOTH 10 | 147101 | 287848 | 100.000 | 2.032953 | 0.046353 | 0.080632 |
| DECIMATE 50 | 74185 | 143923 | 50.000 | 2.281305 | 0.025032 | 0.019320 |
| DECIMATE 20 | 30418 | 57568 | 19.999 | 3.621818 | 0.039054 | 0.055251 |
| DECIMATE 10 | 15425 | 28783 | 9.999 | 3.552951 | 0.060054 | 0.105570 |

Точные глобальные границы отклонения не вычислялись. Выбор уровня и допустимый порог требуют оценки требований работы.
