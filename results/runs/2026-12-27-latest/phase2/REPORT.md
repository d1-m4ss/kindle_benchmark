# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase2`

Versions lock SHA-256: `2a1f0fb799d371b7a2c525012ecdec93621770e82f056c42d9da409a7e3575e3`
Reader flash setting: `unset`

Aggregated rows: 553; PASS=544; FAILED=0; UNSUPPORTED=9; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.441 | 23.836 | 11.577 | 26.407 | 15.295 | 23.834 | 9.242 | 26.128 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.121 | 28.078 | 7.872 | 31.804 | 24.555 | 38.254 | 16.737 | 50.690 |
| R11_project_title_vos | warm | real_2692 | 2692 | 7 | 73.000 | 1/1 | 30/30 | 14.724 | 25.112 | 11.593 | 26.080 | 18.685 | 27.700 | 9.361 | 29.305 |
| R13_m1n1mal | warm | real_2692 | 2692 | 6 | 85.000 | 1/1 | 30/30 | 15.933 | 16.148 | 9.144 | 16.210 | 15.401 | 15.751 | 9.125 | 21.290 |
| R14_cyberui | warm | real_2692 | 2692 | 8 | 64.000 | 1/1 | 30/30 | 16.145 | 16.165 | 15.547 | 16.185 | 16.110 | 16.225 | 6.602 | 23.042 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.042 | 22.936 | 10.270 | 27.837 | 14.944 | 23.815 | 10.164 | 27.950 |
| R2_simpleui | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.122 | 26.488 | 7.465 | 29.059 | 25.605 | 39.080 | 19.538 | 42.826 |
| R3_zenos | warm | real_2692 | 2692 | 5 | 101.000 | 1/1 | 30/30 | 16.101 | 25.101 | 7.150 | 25.628 | 15.644 | 25.427 | 6.690 | 25.873 |
| R4_project_title | warm | real_2692 | 2692 | 7 | 73.000 | 1/1 | 30/30 | 14.752 | 23.588 | 12.165 | 24.982 | 20.567 | 30.233 | 9.242 | 33.114 |
| R5_vos | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.816 | 24.714 | 12.649 | 26.100 | 15.497 | 24.464 | 8.859 | 27.182 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.128 | 26.972 | 8.062 | 29.287 | 24.723 | 39.838 | 18.199 | 49.358 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | 5 | 101.000 | 1/1 | 30/30 | 16.102 | 25.167 | 7.255 | 25.883 | 15.747 | 24.831 | 7.362 | 25.311 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.560 | 24.798 | 13.294 | 26.271 | 14.797 | 26.129 | 8.342 | 28.240 |
| R9_simpleui_vos | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.117 | 27.946 | 7.608 | 36.679 | 23.618 | 38.790 | 18.619 | 49.840 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 166.392 | 189.652 | 151.413 | 281.919 | 148.214 | 151.639 | 135.535 | 161.453 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 24.971 | 33.049 | 15.793 | 52.704 | 15.970 | 16.392 | 5.253 | 28.393 |
| R1_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 167.665 | 190.734 | 162.536 | 220.126 | 148.353 | 151.509 | 139.523 | 159.438 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 39.642 | 56.876 | 20.811 | 61.295 | 16.030 | 16.166 | 3.571 | 17.667 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 171.228 | 179.750 | 149.693 | 268.384 | 148.368 | 150.850 | 130.221 | 167.299 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 23.181 | 32.395 | 15.956 | 48.183 | 16.129 | 16.342 | 11.581 | 18.822 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 165.206 | 177.492 | 148.825 | 192.971 | 148.495 | 150.870 | 139.420 | 156.270 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 26.442 | 35.579 | 15.534 | 51.763 | 16.000 | 16.598 | 11.662 | 24.215 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 166.630 | 179.129 | 153.687 | 185.674 | 148.692 | 152.517 | 136.803 | 159.576 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 45.919 | 61.566 | 24.063 | 67.398 | 16.076 | 16.290 | 7.086 | 18.667 |

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| R0_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R11_project_title_vos | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R13_m1n1mal | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R14_cyberui | warm | real_2692 | 2692 | close_quick_settings | UNSUPPORTED | — |
| R14_cyberui | warm | real_2692 | 2692 | open_quick_settings | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R4_project_title | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R5_vos | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R8_vos_bookshelf | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## Comparative Findings

- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 14.944 ms vs 15.295 ms (2.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.042 ms vs 15.441 ms (2.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 25.605 ms (40.3% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.441 ms vs 16.122 ms (4.2% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 15.644 ms (2.2% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.441 ms vs 16.101 ms (4.1% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 20.567 ms (25.6% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.752 ms vs 15.441 ms (4.5% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 15.497 ms (1.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.441 ms vs 15.816 ms (2.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R6_simpleui_bookshelf` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 24.723 ms vs 25.605 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R6_simpleui_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.122 ms vs 16.128 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R7_zenos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.644 ms vs 15.747 ms (0.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R7_zenos_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.101 ms vs 16.102 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 14.797 ms vs 15.497 ms (4.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.560 ms vs 15.816 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 23.618 ms vs 25.605 ms (7.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.117 ms vs 16.122 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 23.618 ms vs 24.555 ms (3.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.117 ms vs 16.121 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 18.685 ms vs 20.567 ms (9.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.724 ms vs 14.752 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 32.121 | 32.121 | 32.121 | 32.121–32.121 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 33.042 | 33.042 | 33.042 | 33.042–33.042 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 24.664 | 23.866 | 25.196 | 23.667–25.329 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 25.337 | 24.955 | 25.399 | 24.859–25.415 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 52.174 | 39.756 | 68.507 | 37.474–80.688 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 32.295 | 27.958 | 41.944 | 25.207–47.143 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.663 | 16.634 | 16.695 | 16.626–16.697 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.772 | 25.046 | 34.307 | 25.020–35.034 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.295 | 12.457 | 23.834 | 9.242–26.128 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 26.272 | 24.523 | 34.274 | 23.278–38.030 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 32.377 | 30.446 | 44.921 | 30.206–46.971 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.337 | 15.404 | 34.221 | 14.311–34.612 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.441 | 13.960 | 23.836 | 11.577–26.407 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 53.925 | 44.970 | 61.503 | 43.507–77.133 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 92.782 | 49.745 | 109.765 | 48.512–165.086 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.672 | 16.655 | 16.701 | 16.636–16.717 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 588.555 | 588.555 | 588.555 | 588.555–588.555 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 17.885 | 17.885 | 17.885 | 17.885–17.885 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 56.352 | 56.352 | 56.352 | 56.352–56.352 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 89.432 | 86.382 | 93.685 | 85.620–94.748 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 69.263 | 60.958 | 85.633 | 58.882–89.725 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.214 | 143.199 | 151.639 | 135.535–161.453 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.970 | 10.913 | 16.392 | 5.253–28.393 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 21.353 | 19.987 | 48.467 | 19.239–49.758 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 166.392 | 154.125 | 189.652 | 151.413–281.919 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 24.971 | 20.479 | 33.049 | 15.793–52.704 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 58.819 | 54.597 | 81.151 | 53.420–88.513 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 20.480 | 19.973 | 21.409 | 19.520–21.598 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 25.556 | 21.023 | 28.564 | 18.732–32.161 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.712 | 16.683 | 16.747 | 16.674–16.750 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 24.102 | 22.844 | 38.516 | 20.962–40.699 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 24.555 | 18.649 | 38.254 | 16.737–50.690 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 57.644 | 50.990 | 75.960 | 49.846–81.069 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 48.888 | 46.332 | 76.312 | 43.273–79.567 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 9 | 28.050 | 24.762 | 36.895 | 20.560–54.413 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.121 | 8.796 | 28.078 | 7.872–31.804 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 68.716 | 58.551 | 79.000 | 58.038–94.596 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 121.481 | 81.773 | 143.525 | 73.134–189.151 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.217 | 25.672 | 36.744 | 24.514–36.830 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.578 | 16.517 | 16.599 | 16.512–16.603 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 923.224 | 923.224 | 923.224 | 923.224–923.224 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 9.501 | 7.177 | 14.136 | 3.257–14.669 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 45.529 | 45.529 | 45.529 | 45.529–45.529 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 48.513 | 48.513 | 48.513 | 48.513–48.513 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 45.660 | 45.308 | 46.824 | 45.220–47.115 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 48.042 | 46.920 | 48.402 | 46.639–48.492 |
| R11_project_title_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 61.138 | 50.379 | 73.105 | 47.649–79.257 |
| R11_project_title_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 55.568 | 47.526 | 67.767 | 41.429–71.592 |
| R11_project_title_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.658 | 16.639 | 16.681 | 16.637–16.683 |
| R11_project_title_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 47.680 | 45.692 | 54.645 | 44.889–55.734 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.685 | 12.019 | 27.700 | 9.361–29.305 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 46.862 | 45.068 | 54.141 | 45.000–54.857 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 48.728 | 39.240 | 62.398 | 39.137–79.307 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.117 | 17.738 | 26.456 | 15.567–27.570 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 14.724 | 12.921 | 25.112 | 11.593–26.080 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 53.465 | 46.493 | 61.500 | 44.380–72.611 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 102.503 | 55.475 | 122.822 | 52.649–176.578 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.664 | 16.640 | 16.684 | 16.636–16.698 |
| R11_project_title_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 760.748 | 760.748 | 760.748 | 760.748–760.748 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 17.147 | 17.147 | 17.147 | 17.147–17.147 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 15.982 | 15.982 | 15.982 | 15.982–15.982 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 8.856 | 4.581 | 10.655 | 3.512–11.105 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 16.379 | 16.298 | 16.401 | 16.278–16.406 |
| R13_m1n1mal | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 15.941 | 15.112 | 16.087 | 9.157–16.103 |
| R13_m1n1mal | warm | real_2692 | 2692 | close_book | PASS | 10 | 22.702 | 18.833 | 30.321 | 17.346–30.985 |
| R13_m1n1mal | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.679 | 16.583 | 16.730 | 16.578–16.738 |
| R13_m1n1mal | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 15.861 | 15.733 | 15.895 | 15.655–15.925 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.401 | 15.059 | 15.751 | 9.125–21.290 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.002 | 15.521 | 16.118 | 15.481–16.178 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.666 | 16.631 | 16.684 | 16.596–16.691 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 16.665 | 16.648 | 20.824 | 16.644–23.331 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.933 | 15.791 | 16.148 | 9.144–16.210 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.904 | 42.432 | 74.208 | 40.783–81.240 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 99.489 | 52.898 | 118.126 | 47.570–165.523 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.657 | 16.522 | 18.267 | 15.501–31.871 |
| R13_m1n1mal | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 500.053 | 500.053 | 500.053 | 500.053–500.053 |
| R14_cyberui | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 38.174 | 38.174 | 38.174 | 38.174–38.174 |
| R14_cyberui | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 12.316 | 12.316 | 12.316 | 12.316–12.316 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 41.901 | 41.851 | 43.454 | 41.839–43.842 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 6.246 | 6.083 | 6.828 | 6.042–6.973 |
| R14_cyberui | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 16.087 | 7.838 | 18.486 | 6.007–36.753 |
| R14_cyberui | warm | real_2692 | 2692 | close_book | PASS | 10 | 12.968 | 11.589 | 13.729 | 10.275–13.829 |
| R14_cyberui | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.668 | 15.877 | 16.775 | 9.011–17.302 |
| R14_cyberui | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.110 | 16.001 | 16.225 | 6.602–23.042 |
| R14_cyberui | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.121 | 16.078 | 16.150 | 16.040–16.209 |
| R14_cyberui | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.646 | 16.616 | 16.681 | 16.615–16.689 |
| R14_cyberui | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 16.672 | 16.658 | 16.691 | 16.636–16.733 |
| R14_cyberui | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.145 | 16.109 | 16.165 | 15.547–16.185 |
| R14_cyberui | warm | real_2692 | 2692 | open_book | PASS | 10 | 75.561 | 63.341 | 81.498 | 59.902–95.374 |
| R14_cyberui | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 104.785 | 78.168 | 135.702 | 77.482–184.292 |
| R14_cyberui | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 494.925 | 494.925 | 494.925 | 494.925–494.925 |
| R14_cyberui | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.660 | 16.636 | 16.688 | 16.628–16.719 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 32.343 | 32.343 | 32.343 | 32.343–32.343 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 33.718 | 33.718 | 33.718 | 33.718–33.718 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 26.598 | 25.356 | 26.729 | 25.046–26.762 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 25.027 | 24.921 | 26.271 | 24.894–26.582 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.353 | 141.661 | 151.509 | 139.523–159.438 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.030 | 15.475 | 16.166 | 3.571–17.667 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 29.904 | 23.803 | 63.730 | 22.542–65.930 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 167.665 | 164.019 | 190.734 | 162.536–220.126 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 39.642 | 32.570 | 56.876 | 20.811–61.295 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 59.513 | 49.540 | 73.121 | 49.128–75.716 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 29.226 | 24.010 | 76.393 | 23.960–98.547 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 11.366 | 7.419 | 12.996 | 6.351–13.170 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.651 | 16.639 | 16.860 | 16.630–18.369 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 25.867 | 23.260 | 33.241 | 22.814–34.083 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 14.944 | 11.544 | 23.815 | 10.164–27.950 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 25.535 | 23.117 | 35.229 | 22.922–37.192 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 33.608 | 30.416 | 44.256 | 30.113–45.579 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.704 | 14.431 | 24.193 | 14.330–35.160 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.042 | 13.259 | 22.936 | 10.270–27.837 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 72.787 | 60.430 | 89.962 | 57.972–91.843 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 101.035 | 58.730 | 128.821 | 54.597–173.056 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 25.782 | 24.031 | 28.777 | 23.251–31.491 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.659 | 16.645 | 16.691 | 16.608–16.727 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 729.270 | 729.270 | 729.270 | 729.270–729.270 |
| R2_simpleui | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 18.925 | 18.925 | 18.925 | 18.925–18.925 |
| R2_simpleui | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 57.184 | 57.184 | 57.184 | 57.184–57.184 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 80.074 | 78.620 | 80.876 | 78.256–81.076 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 95.976 | 85.676 | 102.749 | 83.101–104.442 |
| R2_simpleui | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 68.815 | 65.789 | 92.705 | 63.502–102.476 |
| R2_simpleui | warm | real_2692 | 2692 | close_book | PASS | 10 | 18.373 | 17.439 | 30.302 | 17.192–38.888 |
| R2_simpleui | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.727 | 16.678 | 16.749 | 16.666–16.782 |
| R2_simpleui | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 24.894 | 22.538 | 36.509 | 22.411–37.468 |
| R2_simpleui | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 25.605 | 21.191 | 39.080 | 19.538–42.826 |
| R2_simpleui | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 69.342 | 65.719 | 88.229 | 63.221–91.480 |
| R2_simpleui | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 54.386 | 51.810 | 76.348 | 50.753–80.528 |
| R2_simpleui | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 26.852 | 21.994 | 32.134 | 21.149–44.040 |
| R2_simpleui | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.122 | 8.821 | 26.488 | 7.465–29.059 |
| R2_simpleui | warm | real_2692 | 2692 | open_book | PASS | 10 | 58.973 | 48.704 | 68.285 | 47.091–70.164 |
| R2_simpleui | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 91.368 | 54.499 | 119.643 | 52.482–163.997 |
| R2_simpleui | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.567 | 15.439 | 16.617 | 6.084–16.658 |
| R2_simpleui | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 727.967 | 727.967 | 727.967 | 727.967–727.967 |
| R2_simpleui | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 8.025 | 4.343 | 10.748 | 3.324–14.130 |
| R3_zenos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 52.839 | 52.839 | 52.839 | 52.839–52.839 |
| R3_zenos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 21.482 | 21.482 | 21.482 | 21.482–21.482 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 38.138 | 35.353 | 40.783 | 34.657–41.444 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 15.475 | 14.437 | 16.938 | 14.178–17.304 |
| R3_zenos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 30.663 | 26.099 | 41.357 | 24.641–46.982 |
| R3_zenos | warm | real_2692 | 2692 | close_book | PASS | 10 | 25.166 | 23.669 | 44.714 | 23.494–46.362 |
| R3_zenos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.867 | 16.802 | 16.931 | 16.799–17.019 |
| R3_zenos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.699 | 16.642 | 16.732 | 16.637–16.745 |
| R3_zenos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.644 | 9.522 | 25.427 | 6.690–25.873 |
| R3_zenos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.685 | 14.665 | 18.566 | 14.202–18.577 |
| R3_zenos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 15.698 | 11.512 | 29.179 | 11.044–29.771 |
| R3_zenos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.438 | 9.371 | 29.345 | 7.711–33.726 |
| R3_zenos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.101 | 7.652 | 25.101 | 7.150–25.628 |
| R3_zenos | warm | real_2692 | 2692 | open_book | PASS | 10 | 73.841 | 43.745 | 79.178 | 38.062–85.923 |
| R3_zenos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 102.000 | 58.811 | 134.635 | 55.034–176.359 |
| R3_zenos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.368 | 15.019 | 16.901 | 8.576–20.617 |
| R3_zenos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 499.778 | 499.778 | 499.778 | 499.778–499.778 |
| R3_zenos | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.582 | 15.989 | 16.633 | 15.945–16.660 |
| R4_project_title | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 31.713 | 31.713 | 31.713 | 31.713–31.713 |
| R4_project_title | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 30.451 | 30.451 | 30.451 | 30.451–30.451 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 30.602 | 30.331 | 31.359 | 30.263–31.548 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 29.813 | 29.417 | 30.515 | 29.318–30.690 |
| R4_project_title | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 60.976 | 57.697 | 72.032 | 56.723–84.284 |
| R4_project_title | warm | real_2692 | 2692 | close_book | PASS | 10 | 26.620 | 22.851 | 33.294 | 22.546–33.631 |
| R4_project_title | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.651 | 16.633 | 16.718 | 16.621–16.749 |
| R4_project_title | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 30.886 | 29.716 | 39.398 | 28.542–41.079 |
| R4_project_title | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 20.567 | 13.547 | 30.233 | 9.242–33.114 |
| R4_project_title | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 29.851 | 28.537 | 40.373 | 28.511–40.686 |
| R4_project_title | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 45.533 | 43.688 | 56.692 | 42.442–59.344 |
| R4_project_title | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.462 | 16.531 | 34.437 | 15.077–37.767 |
| R4_project_title | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 14.752 | 13.341 | 23.588 | 12.165–24.982 |
| R4_project_title | warm | real_2692 | 2692 | open_book | PASS | 10 | 50.033 | 45.857 | 59.066 | 43.222–76.336 |
| R4_project_title | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 97.031 | 51.566 | 114.360 | 50.039–167.264 |
| R4_project_title | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.666 | 16.630 | 16.686 | 16.619–16.710 |
| R4_project_title | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 695.128 | 695.128 | 695.128 | 695.128–695.128 |
| R5_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 45.497 | 45.497 | 45.497 | 45.497–45.497 |
| R5_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 50.981 | 50.981 | 50.981 | 50.981–50.981 |
| R5_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 35.281 | 34.012 | 35.723 | 33.695–35.834 |
| R5_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 32.528 | 32.361 | 33.218 | 32.319–33.390 |
| R5_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 43.752 | 35.280 | 64.165 | 34.660–138.192 |
| R5_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 42.838 | 39.584 | 50.956 | 36.141–57.440 |
| R5_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.651 | 16.639 | 16.669 | 16.636–16.695 |
| R5_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 36.380 | 33.677 | 47.320 | 33.052–48.536 |
| R5_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.497 | 10.605 | 24.464 | 8.859–27.182 |
| R5_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 35.291 | 33.628 | 47.607 | 33.500–49.506 |
| R5_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.903 | 35.245 | 49.021 | 28.112–49.769 |
| R5_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.417 | 16.759 | 40.371 | 16.458–40.756 |
| R5_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.816 | 14.298 | 24.714 | 12.649–26.100 |
| R5_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 57.134 | 41.520 | 67.466 | 33.715–75.080 |
| R5_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 102.941 | 54.011 | 121.839 | 53.350–175.139 |
| R5_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.663 | 16.649 | 16.679 | 16.640–16.683 |
| R5_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 653.379 | 653.379 | 653.379 | 653.379–653.379 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 19.888 | 19.888 | 19.888 | 19.888–19.888 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 60.458 | 60.458 | 60.458 | 60.458–60.458 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 83.135 | 78.597 | 86.446 | 77.462–87.274 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 98.575 | 87.520 | 106.873 | 84.756–108.948 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.368 | 147.374 | 150.850 | 130.221–167.299 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.129 | 15.635 | 16.342 | 11.581–18.822 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 27.637 | 23.058 | 56.721 | 22.690–62.966 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 171.228 | 153.592 | 179.750 | 149.693–268.384 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 23.181 | 20.605 | 32.395 | 15.956–48.183 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 69.462 | 68.009 | 98.668 | 66.758–101.118 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 19.596 | 18.966 | 20.069 | 18.888–20.508 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 26.224 | 24.366 | 27.904 | 23.951–29.388 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.737 | 16.698 | 16.769 | 16.685–16.803 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 24.840 | 23.308 | 37.689 | 22.567–40.304 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 24.723 | 20.103 | 39.838 | 18.199–49.358 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 72.273 | 66.239 | 85.605 | 66.179–86.076 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 57.418 | 52.183 | 76.859 | 51.655–78.987 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 26.349 | 24.217 | 32.455 | 20.766–46.565 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.128 | 8.996 | 26.972 | 8.062–29.287 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 58.732 | 53.811 | 93.253 | 52.072–102.195 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 105.499 | 63.629 | 136.136 | 63.429–173.095 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.288 | 27.460 | 33.969 | 26.565–35.990 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.569 | 16.549 | 16.597 | 16.513–16.638 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 821.993 | 821.993 | 821.993 | 821.993–821.993 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 8.226 | 4.077 | 10.802 | 2.776–12.427 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 51.591 | 51.591 | 51.591 | 51.591–51.591 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 20.871 | 20.871 | 20.871 | 20.871–20.871 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 38.011 | 36.583 | 40.807 | 36.226–41.506 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 16.380 | 15.351 | 16.447 | 15.094–16.464 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.495 | 145.523 | 150.870 | 139.420–156.270 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.000 | 13.954 | 16.598 | 11.662–24.215 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 26.006 | 21.116 | 39.050 | 20.321–52.761 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 165.206 | 154.480 | 177.492 | 148.825–192.971 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 26.442 | 18.528 | 35.579 | 15.534–51.763 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 28.763 | 24.833 | 40.084 | 24.109–44.730 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 44.311 | 28.047 | 62.219 | 26.947–66.260 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 9.286 | 8.633 | 10.595 | 8.599–10.952 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.909 | 16.836 | 17.601 | 16.820–23.225 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.712 | 16.694 | 16.818 | 16.687–17.597 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.747 | 9.870 | 24.831 | 7.362–25.311 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.597 | 15.847 | 17.591 | 14.343–20.181 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.872 | 11.971 | 28.628 | 11.780–28.920 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 17.994 | 9.045 | 28.672 | 8.736–32.028 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.102 | 7.470 | 25.167 | 7.255–25.883 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 71.144 | 56.135 | 92.984 | 51.191–93.344 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 116.873 | 82.728 | 135.841 | 64.193–187.334 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 31.660 | 27.338 | 38.623 | 27.010–41.192 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.437 | 16.418 | 16.495 | 16.349–16.519 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 536.947 | 536.947 | 536.947 | 536.947–536.947 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.627 | 16.209 | 16.652 | 16.158–16.674 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 55.726 | 55.726 | 55.726 | 55.726–55.726 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 45.493 | 45.493 | 45.493 | 45.493–45.493 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 44.308 | 37.618 | 44.405 | 35.945–44.429 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 34.243 | 33.710 | 43.689 | 33.577–46.051 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.692 | 145.090 | 152.517 | 136.803–159.576 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.076 | 14.778 | 16.290 | 7.086–18.667 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 33.846 | 25.791 | 62.791 | 23.357–79.943 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 166.630 | 154.277 | 179.129 | 153.687–185.674 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 45.919 | 32.336 | 61.566 | 24.063–67.398 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 47.552 | 44.303 | 65.581 | 35.865–66.853 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 43.909 | 35.808 | 56.321 | 34.134–114.776 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 10.189 | 6.535 | 12.400 | 6.487–15.590 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.662 | 16.616 | 16.673 | 16.583–16.704 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 40.596 | 35.314 | 47.902 | 34.850–49.522 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 14.797 | 10.516 | 26.129 | 8.342–28.240 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 35.672 | 33.932 | 46.389 | 33.922–46.839 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.739 | 35.243 | 43.794 | 29.017–51.879 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.392 | 16.145 | 38.880 | 16.144–41.380 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.560 | 14.096 | 24.798 | 13.294–26.271 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 110.247 | 71.766 | 121.905 | 65.792–122.726 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 116.430 | 75.456 | 135.196 | 73.433–185.435 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 27.461 | 25.786 | 29.060 | 24.735–29.598 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.664 | 16.642 | 16.691 | 16.622–16.743 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 818.162 | 818.162 | 818.162 | 818.162–818.162 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 14.458 | 14.458 | 14.458 | 14.458–14.458 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 50.300 | 50.300 | 50.300 | 50.300–50.300 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 92.848 | 86.160 | 94.478 | 84.488–94.886 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 61.117 | 60.231 | 76.405 | 60.010–80.227 |
| R9_simpleui_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 57.114 | 52.882 | 77.218 | 52.468–83.738 |
| R9_simpleui_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 32.844 | 26.300 | 43.550 | 21.314–43.861 |
| R9_simpleui_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.716 | 16.637 | 16.737 | 16.632–16.737 |
| R9_simpleui_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 24.046 | 23.333 | 36.476 | 23.224–39.043 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 23.618 | 19.494 | 38.790 | 18.619–49.840 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 60.861 | 51.199 | 69.788 | 49.639–71.430 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 47.668 | 45.669 | 68.360 | 45.392–72.268 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 9 | 28.522 | 23.721 | 48.355 | 19.388–51.454 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.117 | 9.053 | 27.946 | 7.608–36.679 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 70.306 | 54.328 | 73.550 | 47.030–75.851 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 111.108 | 64.010 | 132.662 | 63.023–180.202 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.567 | 15.608 | 16.640 | 7.488–16.646 |
| R9_simpleui_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 818.814 | 818.814 | 818.814 | 818.814–818.814 |
| R9_simpleui_vos | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 9.427 | 3.393 | 11.805 | 3.355–15.062 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 229.497 | 229.497 | 229.497 | 229.497–229.497 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 302.107 | 302.107 | 302.107 | 302.107–302.107 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 310.038 | 310.038 | 310.038 | 310.038–310.038 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 364.516 | 364.516 | 364.516 | 364.516–364.516 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 197.840 | 195.038 | 210.314 | 194.337–213.433 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 251.867 | 248.386 | 264.765 | 247.516–267.990 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 257.527 | 254.129 | 270.379 | 253.280–273.592 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 266.374 | 262.940 | 279.294 | 262.082–282.525 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 194.021 | 194.021 | 194.021 | 194.021–194.021 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1218.596 | 1218.596 | 1218.596 | 1218.596–1218.596 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9753.988 | 9753.988 | 9753.988 | 9753.988–9753.988 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9771.059 | 9771.059 | 9771.059 | 9771.059–9771.059 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 318.373 | 318.373 | 318.373 | 318.373–318.373 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 456.742 | 456.742 | 456.742 | 456.742–456.742 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 475.216 | 475.216 | 475.216 | 475.216–475.216 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 948.472 | 948.472 | 948.472 | 948.472–948.472 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 251.155 | 249.691 | 266.860 | 249.325–270.787 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 421.294 | 410.287 | 447.527 | 407.535–454.085 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 430.432 | 419.101 | 457.766 | 416.269–464.599 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 442.387 | 431.265 | 470.965 | 428.485–478.110 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 260.557 | 260.557 | 260.557 | 260.557–260.557 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1915.157 | 1915.157 | 1915.157 | 1915.157–1915.157 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26810.803 | 26810.803 | 26810.803 | 26810.803–26810.803 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 29898.579 | 29898.579 | 29898.579 | 29898.579–29898.579 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 254.610 | 254.610 | 254.610 | 254.610–254.610 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 355.040 | 355.040 | 355.040 | 355.040–355.040 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 362.383 | 362.383 | 362.383 | 362.383–362.383 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 371.609 | 371.609 | 371.609 | 371.609–371.609 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 230.104 | 229.384 | 231.508 | 229.203–231.858 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 329.736 | 328.635 | 330.916 | 328.360–331.211 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 337.013 | 336.197 | 338.400 | 335.993–338.747 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 346.144 | 345.693 | 347.573 | 345.581–347.931 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 234.460 | 234.460 | 234.460 | 234.460–234.460 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2027.846 | 2027.846 | 2027.846 | 2027.846–2027.846 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12225.874 | 12225.874 | 12225.874 | 12225.874–12225.874 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12241.323 | 12241.323 | 12241.323 | 12241.323–12241.323 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 256.049 | 256.049 | 256.049 | 256.049–256.049 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 305.387 | 305.387 | 305.387 | 305.387–305.387 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 311.049 | 311.049 | 311.049 | 311.049–311.049 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 319.994 | 319.994 | 319.994 | 319.994–319.994 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 208.091 | 206.121 | 223.476 | 205.628–227.323 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 239.597 | 238.954 | 251.139 | 238.793–254.025 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 243.952 | 243.652 | 255.469 | 243.577–258.348 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 253.190 | 253.049 | 264.540 | 253.014–267.377 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 211.157 | 211.157 | 211.157 | 211.157–211.157 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 808.946 | 808.946 | 808.946 | 808.946–808.946 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 8044.133 | 8044.133 | 8044.133 | 8044.133–8044.133 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 8061.511 | 8061.511 | 8061.511 | 8061.511–8061.511 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 222.806 | 222.806 | 222.806 | 222.806–222.806 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 288.925 | 288.925 | 288.925 | 288.925–288.925 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 297.132 | 297.132 | 297.132 | 297.132–297.132 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 426.223 | 426.223 | 426.223 | 426.223–426.223 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 176.935 | 170.974 | 188.380 | 169.483–191.241 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 233.362 | 225.170 | 241.365 | 223.122–243.366 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 239.881 | 232.476 | 247.629 | 230.625–249.566 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 248.781 | 242.349 | 257.195 | 240.740–259.299 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 170.400 | 170.400 | 170.400 | 170.400–170.400 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1204.837 | 1204.837 | 1204.837 | 1204.837–1204.837 |
| R14_cyberui | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 7685.577 | 7685.577 | 7685.577 | 7685.577–7685.577 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 7700.804 | 7700.804 | 7700.804 | 7700.804–7700.804 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 246.866 | 246.866 | 246.866 | 246.866–246.866 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 321.016 | 321.016 | 321.016 | 321.016–321.016 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 329.719 | 329.719 | 329.719 | 329.719–329.719 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 385.255 | 385.255 | 385.255 | 385.255–385.255 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 201.887 | 200.959 | 216.771 | 200.727–220.492 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 258.433 | 255.885 | 274.856 | 255.248–278.962 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 264.408 | 261.800 | 281.194 | 261.149–285.391 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 273.973 | 271.269 | 290.668 | 270.593–294.841 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 198.414 | 198.414 | 198.414 | 198.414–198.414 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1193.616 | 1193.616 | 1193.616 | 1193.616–1193.616 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 24880.149 | 24880.149 | 24880.149 | 24880.149–24880.149 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 24902.931 | 24902.931 | 24902.931 | 24902.931–24902.931 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 450.036 | 450.036 | 450.036 | 450.036–450.036 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 580.736 | 580.736 | 580.736 | 580.736–580.736 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 597.096 | 597.096 | 597.096 | 597.096–597.096 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 997.333 | 997.333 | 997.333 | 997.333–997.333 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 239.217 | 239.102 | 254.728 | 239.073–258.606 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 422.715 | 412.961 | 443.498 | 410.523–448.694 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 436.790 | 424.355 | 454.259 | 421.246–458.626 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 470.570 | 440.140 | 486.829 | 432.533–490.894 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 238.666 | 238.666 | 238.666 | 238.666–238.666 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2050.985 | 2050.985 | 2050.985 | 2050.985–2050.985 |
| R2_simpleui | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 11904.300 | 11904.300 | 11904.300 | 11904.300–11904.300 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 11921.318 | 11921.318 | 11921.318 | 11921.318–11921.318 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 322.307 | 322.307 | 322.307 | 322.307–322.307 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 414.280 | 414.280 | 414.280 | 414.280–414.280 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 424.606 | 424.606 | 424.606 | 424.606–424.606 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 435.363 | 435.363 | 435.363 | 435.363–435.363 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 242.873 | 240.451 | 271.195 | 239.845–278.275 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 308.136 | 300.967 | 332.184 | 299.175–338.196 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 315.603 | 308.877 | 339.833 | 307.195–345.890 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 325.124 | 318.558 | 349.542 | 316.916–355.647 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 243.276 | 243.276 | 243.276 | 243.276–243.276 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1245.216 | 1245.216 | 1245.216 | 1245.216–1245.216 |
| R3_zenos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9224.098 | 9224.098 | 9224.098 | 9224.098–9224.098 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9253.125 | 9253.125 | 9253.125 | 9253.125–9253.125 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 228.584 | 228.584 | 228.584 | 228.584–228.584 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 295.906 | 295.906 | 295.906 | 295.906–295.906 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 301.926 | 301.926 | 301.926 | 301.926–301.926 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 311.290 | 311.290 | 311.290 | 311.290–311.290 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 209.670 | 208.928 | 209.874 | 208.743–209.925 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 275.354 | 274.209 | 275.383 | 273.923–275.391 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 281.190 | 280.222 | 281.303 | 279.980–281.332 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 289.912 | 288.910 | 289.960 | 288.659–289.972 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 207.461 | 207.461 | 207.461 | 207.461–207.461 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1373.736 | 1373.736 | 1373.736 | 1373.736–1373.736 |
| R4_project_title | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 10524.115 | 10524.115 | 10524.115 | 10524.115–10524.115 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 10546.043 | 10546.043 | 10546.043 | 10546.043–10546.043 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 260.422 | 260.422 | 260.422 | 260.422–260.422 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 365.027 | 365.027 | 365.027 | 365.027–365.027 |
| R5_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 374.589 | 374.589 | 374.589 | 374.589–374.589 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 403.700 | 403.700 | 403.700 | 403.700–403.700 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 220.704 | 217.821 | 232.351 | 217.101–235.262 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 291.502 | 290.783 | 305.405 | 290.603–308.880 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 298.415 | 297.569 | 312.132 | 297.358–315.561 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 307.712 | 306.693 | 321.286 | 306.439–324.679 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 214.800 | 214.800 | 214.800 | 214.800–214.800 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1657.627 | 1657.627 | 1657.627 | 1657.627–1657.627 |
| R5_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 10983.935 | 10983.935 | 10983.935 | 10983.935–10983.935 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 10998.449 | 10998.449 | 10998.449 | 10998.449–10998.449 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 314.320 | 314.320 | 314.320 | 314.320–314.320 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 448.229 | 448.229 | 448.229 | 448.229–448.229 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 465.648 | 465.648 | 465.648 | 465.648–465.648 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 872.184 | 872.184 | 872.184 | 872.184–872.184 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 246.532 | 246.118 | 261.010 | 246.014–264.630 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 435.455 | 428.162 | 454.374 | 426.338–459.104 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 449.299 | 438.502 | 465.061 | 435.803–469.002 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 481.854 | 454.940 | 502.560 | 448.211–507.736 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 246.035 | 246.035 | 246.035 | 246.035–246.035 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2037.090 | 2037.090 | 2037.090 | 2037.090–2037.090 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26466.772 | 26466.772 | 26466.772 | 26466.772–26466.772 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 29007.574 | 29007.574 | 29007.574 | 29007.574–29007.574 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 466.574 | 466.574 | 466.574 | 466.574–466.574 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 557.880 | 557.880 | 557.880 | 557.880–557.880 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 568.030 | 568.030 | 568.030 | 568.030–568.030 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 580.508 | 580.508 | 580.508 | 580.508–580.508 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 250.708 | 248.676 | 265.653 | 248.168–269.390 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 312.719 | 309.460 | 329.130 | 308.645–333.233 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 320.480 | 317.439 | 336.993 | 316.678–341.121 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 330.865 | 328.156 | 347.620 | 327.478–351.809 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.534 | 248.534 | 248.534 | 248.534–248.534 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1263.433 | 1263.433 | 1263.433 | 1263.433–1263.433 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 22687.481 | 22687.481 | 22687.481 | 22687.481–22687.481 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 22729.663 | 22729.663 | 22729.663 | 22729.663–22729.663 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 273.226 | 273.226 | 273.226 | 273.226–273.226 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 383.386 | 383.386 | 383.386 | 383.386–383.386 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 393.329 | 393.329 | 393.329 | 393.329–393.329 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 423.200 | 423.200 | 423.200 | 423.200–423.200 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 221.735 | 218.789 | 233.296 | 218.052–236.186 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 305.896 | 305.340 | 317.660 | 305.201–320.601 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 312.991 | 312.298 | 324.525 | 312.124–327.409 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 322.807 | 321.919 | 334.423 | 321.698–337.327 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 219.484 | 219.484 | 219.484 | 219.484–219.484 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1692.832 | 1692.832 | 1692.832 | 1692.832–1692.832 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26530.395 | 26530.395 | 26530.395 | 26530.395–26530.395 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 26571.025 | 26571.025 | 26571.025 | 26571.025–26571.025 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 295.808 | 295.808 | 295.808 | 295.808–295.808 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 421.820 | 421.820 | 421.820 | 421.820–421.820 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 438.907 | 438.907 | 438.907 | 438.907–438.907 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 871.280 | 871.280 | 871.280 | 871.280–871.280 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 247.408 | 244.473 | 263.892 | 243.739–268.013 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 409.141 | 406.947 | 434.339 | 406.399–440.638 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 418.391 | 415.921 | 444.356 | 415.304–450.848 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 429.759 | 427.463 | 456.084 | 426.889–462.665 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 243.186 | 243.186 | 243.186 | 243.186–243.186 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1872.937 | 1872.937 | 1872.937 | 1872.937–1872.937 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12345.597 | 12345.597 | 12345.597 | 12345.597–12345.597 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12362.522 | 12362.522 | 12362.522 | 12362.522–12362.522 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9114.762 | 9114.762 | 9114.762–9114.762 | 11965.408 | 83760.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10431.270 | 10431.270 | 10431.270–10431.270 | 15145.574 | 86608.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9327.113 | 9371.420 | 9228.016–9382.496 | 9991.410 | 81792.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9341.727 | 9377.264 | 9258.125–9386.148 | 15234.290 | 83536.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9437.023 | 9437.023 | 9437.023–9437.023 | 16281.457 | 80384.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9410.887 | 9410.887 | 9410.887–9410.887 | 9422.793 | 93648.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14378.941 | 14378.941 | 14378.941–14378.941 | 14533.371 | 227392.000 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14977.307 | 14977.307 | 14977.307–14977.307 | 18140.671 | 91008.000 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 18229.959 | 18229.959 | 18229.959–18229.959 | 32763.341 | 105296.000 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 14438.162 | 14454.056 | 14425.115–14458.029 | 20204.481 | 85152.000 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 17285.163 | 17835.069 | 17056.999–17972.546 | 20946.408 | 105856.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14446.744 | 14446.744 | 14446.744–14446.744 | 20136.412 | 85472.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17106.749 | 17106.749 | 17106.749–17106.749 | 27186.572 | 115152.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 26589.085 | 26589.085 | 26589.085–26589.085 | 31626.597 | 377568.000 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10734.714 | 10734.714 | 10734.714–10734.714 | 15527.207 | 84512.000 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10813.245 | 10813.245 | 10813.245–10813.245 | 18260.434 | 88880.000 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10553.683 | 10564.511 | 10503.069–10567.218 | 13642.868 | 82848.000 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10624.093 | 10635.058 | 10569.530–10637.800 | 17912.893 | 85424.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10600.460 | 10600.460 | 10600.460–10600.460 | 13767.567 | 82848.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10685.562 | 10685.562 | 10685.562–10685.562 | 11921.744 | 95008.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14858.227 | 14858.227 | 14858.227–14858.227 | 16418.558 | 248512.000 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10845.608 | 10845.608 | 10845.608–10845.608 | 15855.257 | 86400.000 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10793.097 | 10793.097 | 10793.097–10793.097 | 11257.599 | 86432.000 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10856.496 | 10856.762 | 10780.402–10856.828 | 14217.427 | 84464.000 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10768.379 | 10782.563 | 10709.090–10786.109 | 11195.111 | 84464.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10859.109 | 10859.109 | 10859.109–10859.109 | 11107.234 | 84672.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10758.895 | 10758.895 | 10758.895–10758.895 | 16818.707 | 84832.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 19423.669 | 19423.669 | 19423.669–19423.669 | 27767.255 | 284704.000 |
| R14_cyberui | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9156.071 | 9156.071 | 9156.071–9156.071 | 9838.785 | 82960.000 |
| R14_cyberui | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10436.953 | 10436.953 | 10436.953–10436.953 | 13955.718 | 82960.000 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9494.166 | 9517.447 | 9442.732–9523.268 | 15486.218 | 76688.000 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10623.185 | 10708.053 | 10560.712–10729.271 | 15728.317 | 78880.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9441.971 | 9441.971 | 9441.971–9441.971 | 15704.708 | 76688.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12383.798 | 12383.798 | 12383.798–12383.798 | 29404.520 | 93344.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15426.869 | 15426.869 | 15426.869–15426.869 | 24829.501 | 255920.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10121.342 | 10121.342 | 10121.342–10121.342 | 15307.089 | 83136.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11427.353 | 11427.353 | 11427.353–11427.353 | 16104.999 | 86016.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9978.785 | 9987.610 | 9942.016–9989.816 | 11442.459 | 81696.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9965.449 | 9983.334 | 9956.191–9987.805 | 15903.442 | 82896.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10084.297 | 10084.297 | 10084.297–10084.297 | 11315.196 | 81504.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10042.227 | 10042.227 | 10042.227–10042.227 | 23691.981 | 96512.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21679.347 | 21679.347 | 21679.347–21679.347 | 22376.142 | 406672.000 |
| R2_simpleui | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13729.656 | 13729.656 | 13729.656–13729.656 | 22405.874 | 91200.000 |
| R2_simpleui | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16649.368 | 16649.368 | 16649.368–16649.368 | 30857.605 | 102512.000 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13363.904 | 13415.329 | 13357.717–13428.186 | 18247.410 | 83440.000 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16028.854 | 16566.973 | 15955.905–16701.503 | 21491.078 | 105424.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13396.018 | 13396.018 | 13396.018–13396.018 | 18202.771 | 83328.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 15546.546 | 15546.546 | 15546.546–15546.546 | 25002.185 | 110592.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 18443.715 | 18443.715 | 18443.715–18443.715 | 22522.477 | 245712.000 |
| R3_zenos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 15178.874 | 15178.874 | 15178.874–15178.874 | 24046.984 | 93120.000 |
| R3_zenos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16672.991 | 16672.991 | 16672.991–16672.991 | 26696.738 | 102336.000 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 12975.999 | 13092.277 | 12864.468–13121.347 | 19158.861 | 85120.000 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 13891.597 | 13932.069 | 13886.147–13942.187 | 18620.383 | 89056.000 |
| R3_zenos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 12928.894 | 12928.894 | 12928.894–12928.894 | 19221.062 | 85040.000 |
| R3_zenos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14336.424 | 14336.424 | 14336.424–14336.424 | 19383.348 | 111952.000 |
| R3_zenos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21358.308 | 21358.308 | 21358.308–21358.308 | 22731.257 | 255344.000 |
| R4_project_title | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9326.965 | 9326.965 | 9326.965–9326.965 | 12252.777 | 83856.000 |
| R4_project_title | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9233.414 | 9233.414 | 9233.414–9233.414 | 15315.758 | 86048.000 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9543.043 | 9557.784 | 9478.773–9561.469 | 11065.942 | 82032.000 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9473.508 | 9555.323 | 9449.246–9575.777 | 15609.691 | 84384.000 |
| R4_project_title | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9498.965 | 9498.965 | 9498.965–9498.965 | 11215.786 | 81728.000 |
| R4_project_title | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9488.508 | 9488.508 | 9488.508–9488.508 | 15565.279 | 97424.000 |
| R4_project_title | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14201.228 | 14201.228 | 14201.228–14201.228 | 18032.856 | 241744.000 |
| R5_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10410.737 | 10410.737 | 10410.737–10410.737 | 12679.264 | 86368.000 |
| R5_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11916.210 | 11916.210 | 11916.210–11916.210 | 17334.577 | 87040.000 |
| R5_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10380.421 | 10438.612 | 10378.858–10453.159 | 11998.378 | 83344.000 |
| R5_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10421.140 | 10443.230 | 10407.140–10448.753 | 17338.000 | 84592.000 |
| R5_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10416.108 | 10416.108 | 10416.108–10416.108 | 11456.933 | 83136.000 |
| R5_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10490.007 | 10490.007 | 10490.007–10490.007 | 17378.114 | 97632.000 |
| R5_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14954.401 | 14954.401 | 14954.401–14954.401 | 15033.374 | 237920.000 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14361.745 | 14361.745 | 14361.745–14361.745 | 17151.380 | 90496.000 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17379.511 | 17379.511 | 17379.511–17379.511 | 31942.221 | 104208.000 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13933.577 | 13948.696 | 13908.878–13952.476 | 19707.569 | 84880.000 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16536.145 | 17101.954 | 16524.781–17243.406 | 21802.175 | 104560.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13915.921 | 13915.921 | 13915.921–13915.921 | 18739.439 | 83984.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16110.227 | 16110.227 | 16110.227–16110.227 | 29306.197 | 110704.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 25492.338 | 25492.338 | 25492.338–25492.338 | 28057.702 | 372816.000 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 15916.971 | 15916.971 | 15916.971–15916.971 | 25179.295 | 95552.000 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17239.732 | 17239.732 | 17239.732–17239.732 | 27230.685 | 103600.000 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13357.789 | 13388.770 | 13319.785–13396.516 | 18918.729 | 84672.000 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 14320.895 | 14329.245 | 14272.922–14331.332 | 19080.275 | 88720.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13330.539 | 13330.539 | 13330.539–13330.539 | 18899.053 | 84576.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14755.183 | 14755.183 | 14755.183–14755.183 | 19500.924 | 112976.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 28062.729 | 28062.729 | 28062.729–28062.729 | 29669.033 | 374704.000 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 11548.822 | 11548.822 | 11548.822–11548.822 | 18200.950 | 87120.000 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12759.868 | 12759.868 | 12759.868–12759.868 | 18553.350 | 88048.000 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10946.191 | 11023.473 | 10921.160–11042.793 | 13671.821 | 84496.000 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10944.578 | 10950.859 | 10905.848–10952.430 | 17945.666 | 85744.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10932.496 | 10932.496 | 10932.496–10932.496 | 12438.346 | 84048.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11022.363 | 11022.363 | 11022.363–11022.363 | 18024.749 | 97744.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 22142.900 | 22142.900 | 22142.900–22142.900 | 23702.116 | 400000.000 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14187.714 | 14187.714 | 14187.714–14187.714 | 15364.129 | 91408.000 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 18189.176 | 18189.176 | 18189.176–18189.176 | 31335.962 | 103552.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13948.165 | 13965.031 | 13905.829–13969.247 | 19516.947 | 84672.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16499.119 | 17301.854 | 16444.826–17502.537 | 20944.795 | 104208.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13884.911 | 13884.911 | 13884.911–13884.911 | 19574.568 | 84656.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16534.541 | 16534.541 | 16534.541–16534.541 | 21966.084 | 111744.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 20081.563 | 20081.563 | 20081.563–20081.563 | 23685.322 | 265488.000 |

## Data-derived comparisons

- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 14.944 ms vs 15.295 ms (2.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.042 ms vs 15.441 ms (2.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 25.605 ms (40.3% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.441 ms vs 16.122 ms (4.2% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 15.644 ms (2.2% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.441 ms vs 16.101 ms (4.1% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 20.567 ms (25.6% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.752 ms vs 15.441 ms (4.5% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.295 ms vs 15.497 ms (1.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.441 ms vs 15.816 ms (2.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R6_simpleui_bookshelf` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 24.723 ms vs 25.605 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R6_simpleui_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.122 ms vs 16.128 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R7_zenos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.644 ms vs 15.747 ms (0.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R7_zenos_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.101 ms vs 16.102 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 14.797 ms vs 15.497 ms (4.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.560 ms vs 15.816 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 23.618 ms vs 25.605 ms (7.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.117 ms vs 16.122 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 23.618 ms vs 24.555 ms (3.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.117 ms vs 16.121 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 18.685 ms vs 20.567 ms (9.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.724 ms vs 14.752 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
