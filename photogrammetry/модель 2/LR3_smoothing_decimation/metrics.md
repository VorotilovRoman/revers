# LR3 — сглаживание и децимация

Uniform Laplacian Taubin lambda=0.5 mu=-0.53; fixed endpoints of open/nonmanifold edges; VTK quadric decimation with volume preservation and boundary weight 10 (where supported). Independently derived from SCALE. Bidirectional sampled unsigned point-to-triangle distance; not exact Hausdorff.

Единицы: условные мм после SCALE; максимум выборочный. Исходная сетка не изменялась.

Исходные V/F: 299226 / 590491; выборка 100000 точек на направление.

| Вариант | Вершин | Граней | Доля, % | Max, мм | RMS, мм | P95, мм |
|---|---:|---:|---:|---:|---:|---:|
| SMOOTH 3 | 299226 | 590491 | 100.000 | 0.304543 | 0.012856 | 0.024802 |
| SMOOTH 10 | 299226 | 590491 | 100.000 | 0.399801 | 0.021973 | 0.041108 |
| DECIMATE 50 | 149255 | 295245 | 50.000 | 5.001045 | 0.024232 | 0.017126 |
| DECIMATE 20 | 60182 | 118098 | 20.000 | 10.812515 | 0.041457 | 0.042583 |
| DECIMATE 10 | 30258 | 59048 | 10.000 | 10.752042 | 0.050927 | 0.074630 |

Точные глобальные границы отклонения не вычислялись. Выбор уровня и допустимый порог требуют оценки требований работы.
