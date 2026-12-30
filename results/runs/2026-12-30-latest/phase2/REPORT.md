# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase2`

Versions lock SHA-256: `6defcf2b154f3192c3561219713e96d69ee70df6e1c6a6ff39ca4f62f9f0f406`
Reader flash setting: `unset`

Aggregated rows: 553; PASS=544; FAILED=0; UNSUPPORTED=9; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 14.882 | 23.678 | 10.981 | 25.395 | 15.598 | 24.661 | 9.500 | 28.424 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.112 | 27.950 | 7.422 | 33.002 | 25.050 | 40.143 | 18.493 | 52.788 |
| R11_project_title_vos | warm | real_2692 | 2692 | 7 | 73.000 | 1/1 | 30/30 | 13.957 | 24.092 | 11.482 | 25.422 | 19.083 | 28.540 | 8.944 | 30.797 |
| R13_m1n1mal | warm | real_2692 | 2692 | 6 | 85.000 | 1/1 | 30/30 | 15.918 | 16.114 | 8.698 | 16.208 | 15.415 | 15.789 | 8.759 | 21.937 |
| R14_cyberui | warm | real_2692 | 2692 | 8 | 64.000 | 1/1 | 30/30 | 16.125 | 16.157 | 16.075 | 16.693 | 16.105 | 16.209 | 6.125 | 23.638 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.869 | 24.239 | 12.897 | 25.330 | 15.756 | 25.238 | 11.631 | 26.079 |
| R2_simpleui | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.095 | 26.631 | 9.335 | 31.484 | 28.591 | 45.546 | 22.002 | 55.202 |
| R3_zenos | warm | real_2692 | 2692 | 5 | 101.000 | 1/1 | 30/30 | 16.087 | 24.610 | 6.988 | 25.595 | 15.780 | 24.587 | 7.774 | 25.016 |
| R4_project_title | warm | real_2692 | 2692 | 7 | 73.000 | 1/1 | 30/30 | 14.846 | 22.732 | 10.709 | 29.227 | 20.957 | 31.639 | 10.757 | 33.652 |
| R5_vos | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.818 | 24.919 | 13.377 | 27.147 | 15.942 | 25.308 | 10.185 | 29.422 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.138 | 26.742 | 7.392 | 29.804 | 28.625 | 41.247 | 20.287 | 51.136 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | 5 | 101.000 | 1/1 | 30/30 | 16.068 | 25.802 | 6.927 | 26.171 | 15.719 | 25.358 | 6.885 | 28.953 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.483 | 25.088 | 11.768 | 27.600 | 16.002 | 25.295 | 8.633 | 27.768 |
| R9_simpleui_vos | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.111 | 29.254 | 8.592 | 35.243 | 27.328 | 41.462 | 18.125 | 50.821 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 160.971 | 192.674 | 149.265 | 226.455 | 148.585 | 153.441 | 143.147 | 163.526 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 26.467 | 33.742 | 18.120 | 41.124 | 16.102 | 16.714 | 13.817 | 18.098 |
| R1_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 171.579 | 189.389 | 154.317 | 231.968 | 148.803 | 154.705 | 135.987 | 163.459 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 41.266 | 55.964 | 28.723 | 60.612 | 16.083 | 16.655 | 12.480 | 18.438 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 168.463 | 181.175 | 149.666 | 246.448 | 148.654 | 151.895 | 133.808 | 164.083 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 24.380 | 30.721 | 17.259 | 33.244 | 16.097 | 16.713 | 8.741 | 17.894 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 155.153 | 162.925 | 141.850 | 166.284 | 149.175 | 152.854 | 141.490 | 167.875 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 16.113 | 22.800 | 9.497 | 31.997 | 15.838 | 16.720 | 14.552 | 17.050 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 162.146 | 175.837 | 151.980 | 185.776 | 148.543 | 154.233 | 134.610 | 162.545 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 43.701 | 52.165 | 23.602 | 67.492 | 16.002 | 16.665 | 9.533 | 18.449 |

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

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 15.756 ms (1.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 15.869 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 28.591 ms (45.4% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 16.095 ms (7.5% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 15.780 ms (1.2% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 16.087 ms (7.5% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 20.957 ms (25.6% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.846 ms vs 14.882 ms (0.2% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 15.942 ms (2.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 15.818 ms (5.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R6_simpleui_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 28.591 ms vs 28.625 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R6_simpleui_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.095 ms vs 16.138 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R7_zenos_bookshelf` has a lower descriptive median than `R3_zenos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.719 ms vs 15.780 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R7_zenos_bookshelf` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.068 ms vs 16.087 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R8_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.942 ms vs 16.002 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.483 ms vs 15.818 ms (2.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 27.328 ms vs 28.591 ms (4.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R9_simpleui_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.095 ms vs 16.111 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R10_simpleui_vos_bookshelf` has a lower descriptive median than `R9_simpleui_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 25.050 ms vs 27.328 ms (8.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.111 ms vs 16.112 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 19.083 ms vs 20.957 ms (8.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_sequential_paging` (warm, real_2692, 2692 books): 13.957 ms vs 14.846 ms (6.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 32.578 | 32.578 | 32.578 | 32.578–32.578 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 33.892 | 33.892 | 33.892 | 33.892–33.892 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 29.599 | 28.745 | 29.716 | 28.532–29.745 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 26.728 | 26.292 | 29.613 | 26.183–30.334 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.140 | 44.170 | 70.725 | 42.948–93.175 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 28.524 | 26.556 | 37.885 | 22.352–47.063 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.646 | 16.622 | 16.686 | 16.540–16.702 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 28.612 | 26.742 | 38.858 | 26.053–39.447 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.598 | 11.924 | 24.661 | 9.500–28.424 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 28.595 | 26.507 | 36.660 | 26.349–36.949 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.755 | 32.604 | 37.004 | 30.215–45.636 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.209 | 17.318 | 25.794 | 14.006–35.552 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 14.882 | 12.184 | 23.678 | 10.981–25.395 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 52.064 | 47.856 | 61.397 | 46.845–83.729 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 98.162 | 54.283 | 116.936 | 52.479–168.359 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.650 | 16.407 | 16.670 | 14.804–16.692 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 587.278 | 587.278 | 587.278 | 587.278–587.278 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 21.489 | 21.489 | 21.489 | 21.489–21.489 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 51.240 | 51.240 | 51.240 | 51.240–51.240 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 89.446 | 86.892 | 89.519 | 86.253–89.537 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 66.873 | 64.879 | 75.914 | 64.381–78.174 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.585 | 147.309 | 153.441 | 143.147–163.526 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.102 | 15.467 | 16.714 | 13.817–18.098 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 31.273 | 28.846 | 60.023 | 28.545–61.990 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 160.971 | 154.135 | 192.674 | 149.265–226.455 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 26.467 | 21.289 | 33.742 | 18.120–41.124 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 52.159 | 49.155 | 78.628 | 48.308–78.653 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 21.736 | 20.581 | 33.294 | 19.932–70.689 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 25.106 | 23.291 | 26.585 | 21.642–31.915 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.745 | 16.621 | 17.148 | 16.171–17.184 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 24.982 | 23.805 | 39.368 | 23.027–39.686 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 25.050 | 20.457 | 40.143 | 18.493–52.788 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 55.611 | 49.525 | 66.789 | 48.083–72.669 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 43.933 | 41.539 | 69.601 | 41.359–72.206 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 9 | 25.006 | 23.137 | 46.553 | 18.731–47.843 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.112 | 8.813 | 27.950 | 7.422–33.002 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 98.769 | 76.608 | 115.160 | 76.551–119.478 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 122.516 | 82.754 | 145.001 | 73.080–190.996 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.627 | 28.354 | 37.586 | 25.489–48.356 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.624 | 16.530 | 17.033 | 16.112–17.117 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 878.894 | 878.894 | 878.894 | 878.894–878.894 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 5.692 | 3.468 | 9.163 | 3.266–11.800 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 48.601 | 48.601 | 48.601 | 48.601–48.601 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 48.571 | 48.571 | 48.571 | 48.571–48.571 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 49.553 | 47.027 | 49.964 | 46.395–50.067 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 49.318 | 46.697 | 49.412 | 46.042–49.436 |
| R11_project_title_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 61.000 | 52.202 | 70.636 | 51.399–76.555 |
| R11_project_title_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 53.486 | 44.041 | 65.278 | 41.900–67.579 |
| R11_project_title_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.659 | 16.639 | 16.677 | 16.592–16.702 |
| R11_project_title_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 47.170 | 45.937 | 58.658 | 45.363–58.878 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 19.083 | 11.033 | 28.540 | 8.944–30.797 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 47.870 | 45.686 | 57.335 | 43.278–57.674 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 49.639 | 45.159 | 64.527 | 40.603–85.549 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.058 | 18.732 | 28.266 | 18.629–40.990 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 13.957 | 12.864 | 24.092 | 11.482–25.422 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 53.575 | 45.853 | 65.161 | 40.108–73.950 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 107.116 | 56.398 | 120.093 | 53.189–172.050 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.671 | 16.649 | 16.688 | 16.644–16.689 |
| R11_project_title_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 741.153 | 741.153 | 741.153 | 741.153–741.153 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 21.527 | 21.527 | 21.527 | 21.527–21.527 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 18.436 | 18.436 | 18.436 | 18.436–18.436 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 17.724 | 10.402 | 18.350 | 8.571–18.506 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 17.384 | 16.195 | 17.437 | 15.898–17.450 |
| R13_m1n1mal | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 15.979 | 15.226 | 16.018 | 9.565–16.147 |
| R13_m1n1mal | warm | real_2692 | 2692 | close_book | PASS | 10 | 26.041 | 20.442 | 36.473 | 15.537–38.960 |
| R13_m1n1mal | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.663 | 16.634 | 16.700 | 16.629–16.723 |
| R13_m1n1mal | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 15.731 | 15.585 | 16.278 | 15.539–16.299 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.415 | 15.124 | 15.789 | 8.759–21.937 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 15.824 | 15.540 | 16.136 | 15.293–16.141 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.640 | 16.611 | 16.706 | 16.590–16.712 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 16.686 | 16.653 | 19.826 | 16.644–21.649 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.918 | 15.788 | 16.114 | 8.698–16.208 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_book | PASS | 10 | 53.626 | 45.789 | 72.486 | 40.959–79.029 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 92.160 | 51.108 | 119.698 | 46.928–166.517 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.651 | 16.275 | 18.221 | 13.179–31.930 |
| R13_m1n1mal | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 500.134 | 500.134 | 500.134 | 500.134–500.134 |
| R14_cyberui | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 41.908 | 41.908 | 41.908 | 41.908–41.908 |
| R14_cyberui | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 10.102 | 10.102 | 10.102 | 10.102–10.102 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 42.736 | 41.796 | 43.761 | 41.561–44.017 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 6.053 | 5.747 | 9.431 | 5.671–10.275 |
| R14_cyberui | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 15.183 | 7.979 | 18.292 | 5.452–37.606 |
| R14_cyberui | warm | real_2692 | 2692 | close_book | PASS | 10 | 12.934 | 11.674 | 14.087 | 11.132–14.347 |
| R14_cyberui | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.640 | 15.092 | 16.808 | 11.387–17.506 |
| R14_cyberui | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.105 | 16.017 | 16.209 | 6.125–23.638 |
| R14_cyberui | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.127 | 16.099 | 16.140 | 16.075–16.148 |
| R14_cyberui | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.668 | 16.629 | 17.888 | 16.623–24.182 |
| R14_cyberui | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 16.672 | 16.638 | 23.021 | 16.610–24.878 |
| R14_cyberui | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.125 | 16.088 | 16.157 | 16.075–16.693 |
| R14_cyberui | warm | real_2692 | 2692 | open_book | PASS | 10 | 74.811 | 62.295 | 80.695 | 55.229–96.917 |
| R14_cyberui | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 110.983 | 74.956 | 130.735 | 66.383–176.440 |
| R14_cyberui | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 492.365 | 492.365 | 492.365 | 492.365–492.365 |
| R14_cyberui | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.657 | 16.614 | 16.681 | 16.609–16.718 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 35.032 | 35.032 | 35.032 | 35.032–35.032 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 34.741 | 34.741 | 34.741 | 34.741–34.741 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 28.517 | 27.886 | 30.943 | 27.728–31.550 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 28.254 | 28.048 | 29.690 | 27.996–30.049 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.803 | 145.024 | 154.705 | 135.987–163.459 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.083 | 15.526 | 16.655 | 12.480–18.438 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 35.671 | 26.156 | 55.677 | 25.327–60.191 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 171.579 | 163.667 | 189.389 | 154.317–231.968 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 41.266 | 35.909 | 55.964 | 28.723–60.612 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.553 | 43.112 | 70.964 | 42.494–98.324 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.892 | 27.585 | 77.260 | 23.738–100.894 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 11.345 | 10.007 | 13.938 | 9.486–15.054 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.658 | 16.572 | 17.527 | 16.186–17.590 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 27.939 | 25.285 | 37.628 | 24.960–38.153 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.756 | 13.035 | 25.238 | 11.631–26.079 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 26.900 | 25.630 | 37.143 | 24.423–39.036 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 35.166 | 33.176 | 47.945 | 32.320–49.139 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.139 | 16.556 | 25.650 | 16.378–37.058 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.869 | 13.549 | 24.239 | 12.897–25.330 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 78.656 | 67.607 | 122.898 | 63.806–123.399 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 106.790 | 60.219 | 132.467 | 56.312–176.319 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 27.063 | 25.734 | 28.777 | 25.660–31.802 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.666 | 16.470 | 17.529 | 15.857–17.629 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 769.637 | 769.637 | 769.637 | 769.637–769.637 |
| R2_simpleui | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 21.312 | 21.312 | 21.312 | 21.312–21.312 |
| R2_simpleui | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 59.108 | 59.108 | 59.108 | 59.108–59.108 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 83.389 | 76.375 | 85.319 | 74.622–85.801 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 95.758 | 87.244 | 106.232 | 85.115–108.851 |
| R2_simpleui | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 66.400 | 58.890 | 91.867 | 58.584–93.542 |
| R2_simpleui | warm | real_2692 | 2692 | close_book | PASS | 10 | 20.115 | 18.623 | 28.768 | 17.947–38.740 |
| R2_simpleui | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.731 | 16.664 | 16.779 | 16.654–16.784 |
| R2_simpleui | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.735 | 24.672 | 39.172 | 24.559–40.462 |
| R2_simpleui | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 28.591 | 22.965 | 45.546 | 22.002–55.202 |
| R2_simpleui | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 69.452 | 65.529 | 86.756 | 62.596–86.772 |
| R2_simpleui | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 51.727 | 50.396 | 75.202 | 48.976–80.008 |
| R2_simpleui | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.282 | 20.589 | 25.055 | 17.885–27.364 |
| R2_simpleui | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.095 | 10.388 | 26.631 | 9.335–31.484 |
| R2_simpleui | warm | real_2692 | 2692 | open_book | PASS | 10 | 53.849 | 49.257 | 71.194 | 48.875–71.905 |
| R2_simpleui | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 102.396 | 69.935 | 123.037 | 48.348–165.962 |
| R2_simpleui | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.582 | 15.361 | 16.615 | 6.824–16.631 |
| R2_simpleui | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 776.291 | 776.291 | 776.291 | 776.291–776.291 |
| R2_simpleui | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 7.822 | 5.699 | 11.799 | 3.076–14.061 |
| R3_zenos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 54.416 | 54.416 | 54.416 | 54.416–54.416 |
| R3_zenos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 40.246 | 40.246 | 40.246 | 40.246–40.246 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 58.837 | 44.527 | 62.936 | 40.949–63.961 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 20.479 | 15.586 | 37.749 | 14.363–42.066 |
| R3_zenos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 32.677 | 27.618 | 39.555 | 27.105–41.117 |
| R3_zenos | warm | real_2692 | 2692 | close_book | PASS | 10 | 26.400 | 25.156 | 45.678 | 24.998–54.718 |
| R3_zenos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.914 | 16.860 | 17.044 | 16.847–17.094 |
| R3_zenos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.709 | 16.665 | 16.816 | 16.653–17.561 |
| R3_zenos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.780 | 10.247 | 24.587 | 7.774–25.016 |
| R3_zenos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 19.154 | 15.799 | 21.509 | 15.625–22.378 |
| R3_zenos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 15.757 | 13.769 | 28.286 | 13.008–28.350 |
| R3_zenos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 13.352 | 9.566 | 28.166 | 8.644–33.202 |
| R3_zenos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.087 | 8.004 | 24.610 | 6.988–25.595 |
| R3_zenos | warm | real_2692 | 2692 | open_book | PASS | 10 | 69.302 | 44.823 | 78.908 | 38.298–81.586 |
| R3_zenos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 102.950 | 79.757 | 156.507 | 57.457–171.109 |
| R3_zenos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.321 | 12.934 | 16.798 | 5.427–19.760 |
| R3_zenos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 532.687 | 532.687 | 532.687 | 532.687–532.687 |
| R3_zenos | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.603 | 16.127 | 16.662 | 16.112–16.747 |
| R4_project_title | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 31.708 | 31.708 | 31.708 | 31.708–31.708 |
| R4_project_title | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 30.517 | 30.517 | 30.517 | 30.517–30.517 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 32.191 | 32.021 | 33.413 | 31.978–33.718 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 32.030 | 30.572 | 32.640 | 30.207–32.792 |
| R4_project_title | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 63.085 | 59.549 | 75.072 | 56.690–87.670 |
| R4_project_title | warm | real_2692 | 2692 | close_book | PASS | 10 | 27.602 | 26.265 | 34.073 | 22.157–34.256 |
| R4_project_title | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.662 | 16.631 | 16.680 | 16.545–16.688 |
| R4_project_title | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 32.149 | 29.952 | 41.217 | 29.885–41.968 |
| R4_project_title | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 20.957 | 12.208 | 31.639 | 10.757–33.652 |
| R4_project_title | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 31.689 | 30.365 | 40.230 | 29.799–42.368 |
| R4_project_title | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 44.661 | 42.835 | 47.680 | 42.605–54.587 |
| R4_project_title | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 21.220 | 15.659 | 34.047 | 13.908–36.362 |
| R4_project_title | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 14.846 | 13.187 | 22.732 | 10.709–29.227 |
| R4_project_title | warm | real_2692 | 2692 | open_book | PASS | 10 | 52.231 | 47.492 | 58.596 | 45.835–82.008 |
| R4_project_title | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 95.781 | 50.462 | 114.826 | 49.222–166.608 |
| R4_project_title | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.663 | 16.644 | 16.670 | 16.630–16.672 |
| R4_project_title | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 755.805 | 755.805 | 755.805 | 755.805–755.805 |
| R5_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 48.833 | 48.833 | 48.833 | 48.833–48.833 |
| R5_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 47.920 | 47.920 | 47.920 | 47.920–47.920 |
| R5_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 36.610 | 34.118 | 41.054 | 33.495–42.165 |
| R5_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 34.578 | 34.036 | 35.487 | 33.900–35.714 |
| R5_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 45.891 | 33.457 | 67.810 | 32.463–114.165 |
| R5_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 45.058 | 42.601 | 55.949 | 40.237–56.287 |
| R5_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.666 | 16.626 | 16.684 | 16.612–16.707 |
| R5_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 45.788 | 34.488 | 49.477 | 34.412–49.510 |
| R5_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.942 | 12.512 | 25.308 | 10.185–29.422 |
| R5_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 40.302 | 33.587 | 48.115 | 33.457–49.410 |
| R5_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.351 | 35.091 | 45.562 | 29.527–51.189 |
| R5_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.878 | 16.583 | 39.652 | 16.176–41.457 |
| R5_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.818 | 14.268 | 24.919 | 13.377–27.147 |
| R5_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.453 | 40.139 | 66.140 | 32.297–70.850 |
| R5_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 101.480 | 55.290 | 126.094 | 51.046–169.252 |
| R5_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.666 | 16.645 | 16.682 | 16.645–16.717 |
| R5_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 641.454 | 641.454 | 641.454 | 641.454–641.454 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 23.168 | 23.168 | 23.168 | 23.168–23.168 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 63.100 | 63.100 | 63.100 | 63.100–63.100 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 81.114 | 78.564 | 83.682 | 77.926–84.324 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 100.919 | 93.333 | 105.016 | 91.436–106.040 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.654 | 146.732 | 151.895 | 133.808–164.083 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.097 | 14.765 | 16.713 | 8.741–17.894 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 27.619 | 25.391 | 56.904 | 25.071–57.074 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 168.463 | 154.204 | 181.175 | 149.666–246.448 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 24.380 | 20.318 | 30.721 | 17.259–33.244 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 60.478 | 57.169 | 87.088 | 56.733–89.956 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 19.986 | 19.332 | 20.894 | 19.024–21.454 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 24.550 | 21.849 | 25.431 | 21.437–26.865 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.727 | 16.278 | 16.792 | 16.241–17.222 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.078 | 24.603 | 39.610 | 24.077–40.447 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 28.625 | 22.874 | 41.247 | 20.287–51.136 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 68.661 | 63.810 | 92.493 | 63.653–98.149 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 54.474 | 50.400 | 76.021 | 49.190–78.777 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 21.512 | 19.854 | 24.608 | 19.787–26.077 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.138 | 10.423 | 26.742 | 7.392–29.804 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 61.533 | 55.464 | 89.077 | 55.213–115.582 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 107.958 | 60.217 | 137.219 | 58.586–183.277 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.172 | 27.378 | 34.029 | 26.974–36.197 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.575 | 16.125 | 16.655 | 16.072–17.143 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 867.260 | 867.260 | 867.260 | 867.260–867.260 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 6.319 | 3.990 | 10.938 | 3.922–12.769 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 54.045 | 54.045 | 54.045 | 54.045–54.045 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 41.361 | 41.361 | 41.361 | 41.361–41.361 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 61.327 | 45.846 | 61.524 | 41.976–61.573 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 22.076 | 16.556 | 22.912 | 15.176–23.121 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 149.175 | 144.844 | 152.854 | 141.490–167.875 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.838 | 14.892 | 16.720 | 14.552–17.050 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 16.553 | 12.710 | 38.193 | 10.610–55.391 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 155.153 | 143.906 | 162.925 | 141.850–166.284 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.113 | 12.691 | 22.800 | 9.497–31.997 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 29.923 | 24.986 | 41.574 | 24.645–44.478 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 57.907 | 18.743 | 64.985 | 17.377–68.165 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 15.934 | 11.007 | 16.583 | 6.821–17.178 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 17.011 | 16.791 | 17.281 | 15.961–17.970 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.707 | 16.666 | 16.846 | 16.645–17.666 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.719 | 10.084 | 25.358 | 6.885–28.953 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.172 | 15.501 | 19.114 | 15.078–20.928 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.841 | 12.156 | 29.170 | 12.066–29.420 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 21.425 | 9.213 | 29.189 | 7.684–32.659 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.068 | 7.578 | 25.802 | 6.927–26.171 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 85.125 | 57.108 | 131.676 | 55.454–136.452 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 116.941 | 80.384 | 143.828 | 61.707–184.303 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 17.770 | 16.863 | 25.113 | 16.849–36.494 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.318 | 15.866 | 16.463 | 15.236–17.227 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 582.843 | 582.843 | 582.843 | 582.843–582.843 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.633 | 16.188 | 16.694 | 15.814–16.705 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 48.794 | 48.794 | 48.794 | 48.794–48.794 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 49.350 | 49.350 | 49.350 | 49.350–49.350 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 41.259 | 37.325 | 42.410 | 36.341–42.698 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 35.449 | 34.883 | 46.651 | 34.742–49.451 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 148.543 | 143.282 | 154.233 | 134.610–162.545 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.002 | 15.230 | 16.665 | 9.533–18.449 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 33.760 | 22.988 | 58.673 | 21.326–65.967 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 162.146 | 153.200 | 175.837 | 151.980–185.776 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 43.701 | 35.998 | 52.165 | 23.602–67.492 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 45.892 | 38.709 | 74.811 | 35.216–122.525 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 46.492 | 39.173 | 129.867 | 35.193–139.353 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 9.521 | 5.905 | 11.185 | 5.704–11.412 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.664 | 16.009 | 16.773 | 15.880–17.515 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 40.941 | 35.129 | 47.612 | 33.786–49.803 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.002 | 11.943 | 25.295 | 8.633–27.768 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 47.665 | 34.791 | 49.487 | 34.409–49.564 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 39.883 | 37.051 | 52.117 | 32.402–53.032 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.794 | 16.650 | 38.434 | 15.394–39.221 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.483 | 13.168 | 25.088 | 11.768–27.600 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 108.503 | 73.287 | 126.513 | 70.204–128.416 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 112.852 | 73.788 | 154.451 | 65.635–188.500 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 26.936 | 23.961 | 30.294 | 21.887–31.593 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.670 | 16.564 | 17.408 | 15.871–17.445 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 823.894 | 823.894 | 823.894 | 823.894–823.894 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 22.528 | 22.528 | 22.528 | 22.528–22.528 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 52.362 | 52.362 | 52.362 | 52.362–52.362 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 91.446 | 87.386 | 105.147 | 86.371–108.572 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 69.053 | 63.757 | 81.894 | 62.433–85.104 |
| R9_simpleui_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 53.197 | 47.633 | 76.817 | 47.346–84.781 |
| R9_simpleui_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 30.811 | 26.007 | 43.092 | 20.271–44.530 |
| R9_simpleui_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.732 | 16.720 | 16.761 | 16.714–16.767 |
| R9_simpleui_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 27.127 | 25.775 | 41.656 | 25.638–42.283 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 27.328 | 20.687 | 41.462 | 18.125–50.821 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 53.836 | 50.608 | 75.971 | 50.532–78.018 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 44.614 | 41.374 | 66.340 | 37.763–68.282 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 9 | 25.186 | 20.684 | 50.866 | 19.029–52.612 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.111 | 9.764 | 29.254 | 8.592–35.243 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 71.427 | 55.417 | 75.095 | 47.805–77.273 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 112.986 | 64.040 | 130.257 | 63.273–182.095 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.568 | 16.179 | 16.648 | 13.373–16.660 |
| R9_simpleui_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 871.232 | 871.232 | 871.232 | 871.232–871.232 |
| R9_simpleui_vos | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 7.252 | 4.323 | 10.025 | 4.066–13.819 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 237.799 | 237.799 | 237.799 | 237.799–237.799 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 310.700 | 310.700 | 310.700 | 310.700–310.700 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 318.632 | 318.632 | 318.632 | 318.632–318.632 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 376.952 | 376.952 | 376.952 | 376.952–376.952 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 202.084 | 200.362 | 217.730 | 199.931–221.642 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 266.799 | 261.222 | 278.846 | 259.828–281.857 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 273.095 | 267.266 | 284.974 | 265.808–287.944 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 281.644 | 276.289 | 293.655 | 274.951–296.658 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 199.125 | 199.125 | 199.125 | 199.125–199.125 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1290.946 | 1290.946 | 1290.946 | 1290.946–1290.946 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9901.733 | 9901.733 | 9901.733 | 9901.733–9901.733 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9918.946 | 9918.946 | 9918.946 | 9918.946–9918.946 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 322.307 | 322.307 | 322.307 | 322.307–322.307 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 457.855 | 457.855 | 457.855 | 457.855–457.855 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 476.483 | 476.483 | 476.483 | 476.483–476.483 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 945.477 | 945.477 | 945.477 | 945.477–945.477 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 257.556 | 257.027 | 276.789 | 256.895–281.597 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 421.567 | 420.217 | 447.972 | 419.880–454.573 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 429.179 | 427.726 | 460.031 | 427.363–467.744 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 441.715 | 439.936 | 473.252 | 439.492–481.136 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 272.968 | 272.968 | 272.968 | 272.968–272.968 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1896.232 | 1896.232 | 1896.232 | 1896.232–1896.232 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26648.088 | 26648.088 | 26648.088 | 26648.088–26648.088 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 27478.035 | 27478.035 | 27478.035 | 27478.035–27478.035 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 251.357 | 251.357 | 251.357 | 251.357–251.357 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 354.863 | 354.863 | 354.863 | 354.863–354.863 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 362.145 | 362.145 | 362.145 | 362.145–362.145 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 371.619 | 371.619 | 371.619 | 371.619–371.619 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 232.234 | 231.648 | 232.449 | 231.502–232.502 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 336.984 | 330.822 | 337.260 | 329.282–337.329 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 344.323 | 338.176 | 344.662 | 336.640–344.747 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 353.981 | 347.445 | 354.217 | 345.811–354.276 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 231.078 | 231.078 | 231.078 | 231.078–231.078 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2065.550 | 2065.550 | 2065.550 | 2065.550–2065.550 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12234.508 | 12234.508 | 12234.508 | 12234.508–12234.508 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12249.201 | 12249.201 | 12249.201 | 12249.201–12249.201 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 257.124 | 257.124 | 257.124 | 257.124–257.124 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 313.343 | 313.343 | 313.343 | 313.343–313.343 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 319.770 | 319.770 | 319.770 | 319.770–319.770 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 328.797 | 328.797 | 328.797 | 328.797–328.797 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 209.334 | 207.743 | 227.447 | 207.345–231.976 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 250.371 | 240.284 | 269.232 | 237.762–273.947 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 256.106 | 244.913 | 275.068 | 242.115–279.808 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 265.699 | 254.271 | 284.574 | 251.414–289.293 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 207.280 | 207.280 | 207.280 | 207.280–207.280 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 805.305 | 805.305 | 805.305 | 805.305–805.305 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 8122.316 | 8122.316 | 8122.316 | 8122.316–8122.316 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 8139.470 | 8139.470 | 8139.470 | 8139.470–8139.470 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 225.677 | 225.677 | 225.677 | 225.677–225.677 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 291.584 | 291.584 | 291.584 | 291.584–291.584 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 299.456 | 299.456 | 299.456 | 299.456–299.456 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 428.705 | 428.705 | 428.705 | 428.705–428.705 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 172.732 | 172.458 | 190.669 | 172.390–195.153 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 227.219 | 226.338 | 248.897 | 226.118–254.317 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 233.819 | 232.598 | 255.458 | 232.293–260.868 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 243.359 | 241.908 | 264.838 | 241.545–270.208 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 170.638 | 170.638 | 170.638 | 170.638–170.638 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1203.958 | 1203.958 | 1203.958 | 1203.958–1203.958 |
| R14_cyberui | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 7701.998 | 7701.998 | 7701.998 | 7701.998–7701.998 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 7716.890 | 7716.890 | 7716.890 | 7716.890–7716.890 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 247.417 | 247.417 | 247.417 | 247.417–247.417 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 325.750 | 325.750 | 325.750 | 325.750–325.750 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 334.390 | 334.390 | 334.390 | 334.390–334.390 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 392.937 | 392.937 | 392.937 | 392.937–392.937 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 210.397 | 208.313 | 224.229 | 207.791–227.687 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 275.146 | 271.598 | 287.334 | 270.711–290.381 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 281.882 | 277.965 | 293.467 | 276.986–296.363 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 291.530 | 287.907 | 303.161 | 287.001–306.069 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 206.885 | 206.885 | 206.885 | 206.885–206.885 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1280.850 | 1280.850 | 1280.850 | 1280.850–1280.850 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 25561.862 | 25561.862 | 25561.862 | 25561.862–25561.862 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 25610.381 | 25610.381 | 25610.381 | 25610.381–25610.381 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 302.028 | 302.028 | 302.028 | 302.028–302.028 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 431.157 | 431.157 | 431.157 | 431.157–431.157 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 448.784 | 448.784 | 448.784 | 448.784–448.784 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 850.691 | 850.691 | 850.691 | 850.691–850.691 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 246.191 | 245.384 | 270.405 | 245.183–276.458 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 432.018 | 426.246 | 460.734 | 424.803–467.913 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 445.234 | 436.040 | 471.181 | 433.742–477.667 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 490.467 | 454.558 | 498.727 | 445.581–500.792 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.987 | 244.987 | 244.987 | 244.987–244.987 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2061.639 | 2061.639 | 2061.639 | 2061.639–2061.639 |
| R2_simpleui | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 11956.915 | 11956.915 | 11956.915 | 11956.915–11956.915 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 11974.347 | 11974.347 | 11974.347 | 11974.347–11974.347 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 330.516 | 330.516 | 330.516 | 330.516–330.516 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 443.240 | 443.240 | 443.240 | 443.240–443.240 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 454.053 | 454.053 | 454.053 | 454.053–454.053 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 465.172 | 465.172 | 465.172 | 465.172–465.172 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 250.547 | 249.285 | 269.301 | 248.970–273.989 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 335.970 | 317.880 | 377.196 | 313.358–387.503 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 345.584 | 325.963 | 387.291 | 321.058–397.718 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 355.778 | 336.214 | 397.924 | 331.323–408.461 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 250.002 | 250.002 | 250.002 | 250.002–250.002 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1286.973 | 1286.973 | 1286.973 | 1286.973–1286.973 |
| R3_zenos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9361.131 | 9361.131 | 9361.131 | 9361.131–9361.131 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9390.465 | 9390.465 | 9390.465 | 9390.465–9390.465 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 237.867 | 237.867 | 237.867 | 237.867–237.867 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 305.052 | 305.052 | 305.052 | 305.052–305.052 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 310.950 | 310.950 | 310.950 | 310.950–310.950 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 319.681 | 319.681 | 319.681 | 319.681–319.681 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 213.950 | 212.705 | 215.579 | 212.393–215.987 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 284.277 | 281.713 | 284.949 | 281.072–285.117 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 290.525 | 287.832 | 291.116 | 287.159–291.264 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 299.660 | 296.662 | 300.012 | 295.912–300.099 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 215.173 | 215.173 | 215.173 | 215.173–215.173 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1438.223 | 1438.223 | 1438.223 | 1438.223–1438.223 |
| R4_project_title | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 10703.111 | 10703.111 | 10703.111 | 10703.111–10703.111 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 10718.832 | 10718.832 | 10718.832 | 10718.832–10718.832 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 266.901 | 266.901 | 266.901 | 266.901–266.901 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 372.344 | 372.344 | 372.344 | 372.344–372.344 |
| R5_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 382.509 | 382.509 | 382.509 | 382.509–382.509 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 412.038 | 412.038 | 412.038 | 412.038–412.038 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 218.185 | 217.340 | 242.251 | 217.128–248.267 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 292.790 | 291.897 | 324.040 | 291.674–331.852 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 299.555 | 298.859 | 330.596 | 298.685–338.357 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 309.006 | 308.116 | 339.868 | 307.894–347.584 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 218.774 | 218.774 | 218.774 | 218.774–218.774 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1690.519 | 1690.519 | 1690.519 | 1690.519–1690.519 |
| R5_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 11056.244 | 11056.244 | 11056.244 | 11056.244–11056.244 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 11070.528 | 11070.528 | 11070.528 | 11070.528–11070.528 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 311.646 | 311.646 | 311.646 | 311.646–311.646 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 451.056 | 451.056 | 451.056 | 451.056–451.056 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 469.436 | 469.436 | 469.436 | 469.436–469.436 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 885.954 | 885.954 | 885.954 | 885.954–885.954 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 255.038 | 253.445 | 274.945 | 253.047–279.922 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 443.111 | 439.692 | 466.061 | 438.837–471.798 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 456.296 | 449.455 | 476.530 | 447.745–481.589 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 494.788 | 467.214 | 509.371 | 460.321–513.017 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 253.167 | 253.167 | 253.167 | 253.167–253.167 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2082.832 | 2082.832 | 2082.832 | 2082.832–2082.832 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26377.686 | 26377.686 | 26377.686 | 26377.686–26377.686 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 29709.634 | 29709.634 | 29709.634 | 29709.634–29709.634 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 339.782 | 339.782 | 339.782 | 339.782–339.782 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 454.435 | 454.435 | 454.435 | 454.435–454.435 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 466.025 | 466.025 | 466.025 | 466.025–466.025 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 491.685 | 491.685 | 491.685 | 491.685–491.685 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 257.985 | 253.845 | 279.148 | 252.809–284.439 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 344.362 | 327.288 | 370.617 | 323.019–377.181 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 354.262 | 335.654 | 380.972 | 331.002–387.649 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 365.357 | 346.829 | 392.576 | 342.197–399.380 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 254.609 | 254.609 | 254.609 | 254.609–254.609 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1265.083 | 1265.083 | 1265.083 | 1265.083–1265.083 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 21761.744 | 21761.744 | 21761.744 | 21761.744–21761.744 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 21817.478 | 21817.478 | 21817.478 | 21817.478–21817.478 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 264.384 | 264.384 | 264.384 | 264.384–264.384 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 371.983 | 371.983 | 371.983 | 371.983–371.983 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 382.684 | 382.684 | 382.684 | 382.684–382.684 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 411.121 | 411.121 | 411.121 | 411.121–411.121 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 225.579 | 223.809 | 242.323 | 223.367–246.508 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 322.141 | 310.394 | 323.862 | 307.458–324.293 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 330.221 | 317.813 | 331.231 | 314.711–331.484 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 340.668 | 327.945 | 341.210 | 324.765–341.345 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 225.933 | 225.933 | 225.933 | 225.933–225.933 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1771.081 | 1771.081 | 1771.081 | 1771.081–1771.081 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26616.216 | 26616.216 | 26616.216 | 26616.216–26616.216 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 26663.569 | 26663.569 | 26663.569 | 26663.569–26663.569 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 310.669 | 310.669 | 310.669 | 310.669–310.669 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 444.853 | 444.853 | 444.853 | 444.853–444.853 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 462.736 | 462.736 | 462.736 | 462.736–462.736 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 909.000 | 909.000 | 909.000 | 909.000–909.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 276.365 | 268.171 | 299.467 | 266.123–305.243 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 456.251 | 433.809 | 488.967 | 428.198–497.146 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 469.843 | 443.616 | 501.209 | 437.059–509.051 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 484.226 | 456.110 | 514.648 | 449.081–522.254 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 254.384 | 254.384 | 254.384 | 254.384–254.384 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1906.893 | 1906.893 | 1906.893 | 1906.893–1906.893 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12372.145 | 12372.145 | 12372.145 | 12372.145–12372.145 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12389.570 | 12389.570 | 12389.570 | 12389.570–12389.570 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9190.454 | 9190.454 | 9190.454–9190.454 | 11643.145 | 84080.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10468.782 | 10468.782 | 10468.782–10468.782 | 15209.489 | 86848.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9313.552 | 9343.836 | 9309.927–9351.407 | 10035.824 | 82112.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9329.458 | 9356.421 | 9328.767–9363.161 | 15289.150 | 83824.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9246.196 | 9246.196 | 9246.196–9246.196 | 9870.353 | 80768.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9311.931 | 9311.931 | 9311.931–9311.931 | 9323.837 | 93312.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14335.333 | 14335.333 | 14335.333–14335.333 | 14381.036 | 235280.000 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 15331.288 | 15331.288 | 15331.288–15331.288 | 18233.513 | 91440.000 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 18717.690 | 18717.690 | 18717.690–18717.690 | 33475.486 | 105408.000 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 14772.159 | 14784.884 | 14735.351–14788.065 | 21371.445 | 86608.000 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 17379.488 | 18146.620 | 17303.199–18338.402 | 19926.524 | 106816.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14752.284 | 14752.284 | 14752.284–14752.284 | 21596.235 | 86992.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17471.148 | 17471.148 | 17471.148–17471.148 | 22535.750 | 113152.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 27291.428 | 27291.428 | 27291.428–27291.428 | 30236.896 | 384784.000 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10521.457 | 10521.457 | 10521.457–10521.457 | 15146.920 | 84384.000 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10556.836 | 10556.836 | 10556.836–10556.836 | 18026.075 | 88304.000 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10594.875 | 10612.441 | 10562.004–10616.832 | 12631.695 | 83616.000 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10575.660 | 10682.876 | 10538.898–10709.680 | 18047.325 | 85568.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10452.742 | 10452.742 | 10452.742–10452.742 | 13363.576 | 82880.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10616.746 | 10616.746 | 10616.746–10616.746 | 11924.243 | 95088.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14820.149 | 14820.149 | 14820.149–14820.149 | 16289.642 | 242480.000 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10637.832 | 10637.832 | 10637.832–10637.832 | 15696.406 | 86224.000 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10562.863 | 10562.863 | 10562.863–10562.863 | 15569.118 | 86256.000 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10609.169 | 10766.391 | 10581.657–10805.696 | 15116.468 | 84672.000 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10610.251 | 10644.667 | 10578.255–10653.271 | 15453.769 | 84672.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10666.642 | 10666.642 | 10666.642–10666.642 | 13889.684 | 83984.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10681.216 | 10681.216 | 10681.216–10681.216 | 16667.399 | 84000.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 17981.212 | 17981.212 | 17981.212–17981.212 | 27372.721 | 283664.000 |
| R14_cyberui | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9120.280 | 9120.280 | 9120.280–9120.280 | 16530.239 | 82752.000 |
| R14_cyberui | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10348.408 | 10348.408 | 10348.408–10348.408 | 13857.687 | 82960.000 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9409.012 | 9459.596 | 9378.848–9472.242 | 15244.251 | 77136.000 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10543.671 | 10628.212 | 10453.628–10649.347 | 15596.218 | 78672.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9420.480 | 9420.480 | 9420.480–9420.480 | 15580.942 | 76528.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12225.675 | 12225.675 | 12225.675–12225.675 | 19104.706 | 93904.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15351.895 | 15351.895 | 15351.895–15351.895 | 24616.812 | 251664.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10389.896 | 10389.896 | 10389.896–10389.896 | 15311.765 | 83072.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11623.684 | 11623.684 | 11623.684–11623.684 | 16443.462 | 86256.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10057.058 | 10082.186 | 10010.261–10088.468 | 11998.828 | 81888.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10109.429 | 10139.613 | 10077.890–10147.159 | 16070.792 | 83104.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10108.257 | 10108.257 | 10108.257–10108.257 | 11492.468 | 81920.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10131.706 | 10131.706 | 10131.706–10131.706 | 10143.612 | 96592.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 22035.934 | 22035.934 | 22035.934–22035.934 | 22792.632 | 392080.000 |
| R2_simpleui | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13736.897 | 13736.897 | 13736.897–13736.897 | 17479.836 | 91200.000 |
| R2_simpleui | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16792.066 | 16792.066 | 16792.066–16792.066 | 31417.528 | 103360.000 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13494.450 | 13528.100 | 13486.399–13536.513 | 18555.229 | 83696.000 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16131.193 | 16696.665 | 16090.693–16838.033 | 20734.131 | 104208.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13442.458 | 13442.458 | 13442.458–13442.458 | 18137.520 | 83344.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 15684.100 | 15684.100 | 15684.100–15684.100 | 27848.912 | 110416.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 18408.485 | 18408.485 | 18408.485–18408.485 | 24469.624 | 250736.000 |
| R3_zenos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 15114.910 | 15114.910 | 15114.910–15114.910 | 23844.054 | 92736.000 |
| R3_zenos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17913.895 | 17913.895 | 17913.895–17913.895 | 30120.292 | 105056.000 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 12805.457 | 12908.410 | 12789.195–12934.148 | 18782.430 | 84704.000 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 14390.977 | 15420.467 | 13729.566–15677.840 | 25752.635 | 95984.000 |
| R3_zenos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 12842.336 | 12842.336 | 12842.336–12842.336 | 19054.191 | 84848.000 |
| R3_zenos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14256.632 | 14256.632 | 14256.632–14256.632 | 19398.930 | 111232.000 |
| R3_zenos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21340.820 | 21340.820 | 21340.820–21340.820 | 22861.643 | 254224.000 |
| R4_project_title | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9259.169 | 9259.169 | 9259.169–9259.169 | 11928.087 | 83760.000 |
| R4_project_title | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9148.716 | 9148.716 | 9148.716–9148.716 | 15343.336 | 85968.000 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9432.372 | 9474.506 | 9430.751–9485.040 | 10290.187 | 81952.000 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9442.360 | 9443.945 | 9383.231–9444.341 | 15519.882 | 84304.000 |
| R4_project_title | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9520.509 | 9520.509 | 9520.509–9520.509 | 11129.104 | 81648.000 |
| R4_project_title | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9520.208 | 9520.208 | 9520.208–9520.208 | 15512.045 | 96000.000 |
| R4_project_title | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14260.811 | 14260.811 | 14260.811–14260.811 | 14305.408 | 237936.000 |
| R5_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10442.930 | 10442.930 | 10442.930–10442.930 | 13787.972 | 86816.000 |
| R5_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11982.160 | 11982.160 | 11982.160–11982.160 | 17354.369 | 90208.000 |
| R5_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10311.188 | 10358.278 | 10280.055–10370.051 | 12322.604 | 82656.000 |
| R5_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10338.297 | 10353.487 | 10310.906–10357.285 | 17103.912 | 83936.000 |
| R5_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10462.973 | 10462.973 | 10462.973–10462.973 | 11761.262 | 83024.000 |
| R5_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10476.312 | 10476.312 | 10476.312–10476.312 | 17410.254 | 98048.000 |
| R5_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15014.871 | 15014.871 | 15014.871–15014.871 | 15094.238 | 237552.000 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14762.496 | 14762.496 | 14762.496–14762.496 | 23683.933 | 93456.000 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17671.551 | 17671.551 | 17671.551–17671.551 | 32822.817 | 107408.000 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 14188.266 | 14208.728 | 14139.262–14213.844 | 19698.555 | 84944.000 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16811.692 | 17457.311 | 16786.923–17618.716 | 20700.502 | 105744.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14170.504 | 14170.504 | 14170.504–14170.504 | 19552.986 | 84608.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16465.442 | 16465.442 | 16465.442–16465.442 | 25342.579 | 110576.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 26495.229 | 26495.229 | 26495.229–26495.229 | 29123.245 | 360688.000 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 16185.548 | 16185.548 | 16185.548–16185.548 | 25532.626 | 94640.000 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 18760.185 | 18760.185 | 18760.185–18760.185 | 31114.729 | 106208.000 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13478.358 | 13692.693 | 13476.159–13746.276 | 20487.012 | 86416.000 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 15026.237 | 15113.531 | 14507.429–15135.354 | 26459.215 | 96560.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13504.702 | 13504.702 | 13504.702–13504.702 | 20510.213 | 86416.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14970.436 | 14970.436 | 14970.436–14970.436 | 19413.774 | 114576.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 30377.620 | 30377.620 | 30377.620–30377.620 | 31250.629 | 357584.000 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 11278.118 | 11278.118 | 11278.118–11278.118 | 16851.485 | 85744.000 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12815.922 | 12815.922 | 12815.922–12815.922 | 18273.530 | 87680.000 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 11090.229 | 11103.673 | 11012.269–11107.034 | 14248.979 | 83392.000 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 11086.944 | 11109.669 | 11059.675–11115.351 | 17961.420 | 85328.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 11179.612 | 11179.612 | 11179.612–11179.612 | 14635.739 | 82800.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11090.698 | 11090.698 | 11090.698–11090.698 | 18218.906 | 97504.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 22787.354 | 22787.354 | 22787.354–22787.354 | 24432.564 | 396368.000 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14307.768 | 14307.768 | 14307.768–14307.768 | 15522.157 | 91728.000 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17679.757 | 17679.757 | 17679.757–17679.757 | 32016.248 | 103728.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 14001.055 | 14029.705 | 13979.812–14036.867 | 19558.601 | 85584.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16628.716 | 17370.363 | 16548.243–17555.774 | 19435.425 | 106224.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13953.559 | 13953.559 | 13953.559–13953.559 | 19751.598 | 84944.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16693.302 | 16693.302 | 16693.302–16693.302 | 26080.155 | 111808.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 20308.453 | 20308.453 | 20308.453–20308.453 | 23954.146 | 253680.000 |

## Data-derived comparisons

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 15.756 ms (1.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 15.869 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 28.591 ms (45.4% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 16.095 ms (7.5% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 15.780 ms (1.2% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 16.087 ms (7.5% lower) (UX-level comparison: books/page differs, 10.000 vs 5.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 20.957 ms (25.6% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.846 ms vs 14.882 ms (0.2% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.598 ms vs 15.942 ms (2.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 14.882 ms vs 15.818 ms (5.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R6_simpleui_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 28.591 ms vs 28.625 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R6_simpleui_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.095 ms vs 16.138 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R7_zenos_bookshelf` has a lower descriptive median than `R3_zenos` for `library_cached_paging` (warm, real_2692, 2692 books): 15.719 ms vs 15.780 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R7_zenos_bookshelf` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.068 ms vs 16.087 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R8_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.942 ms vs 16.002 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.483 ms vs 15.818 ms (2.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 27.328 ms vs 28.591 ms (4.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R9_simpleui_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.095 ms vs 16.111 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R10_simpleui_vos_bookshelf` has a lower descriptive median than `R9_simpleui_vos` for `library_cached_paging` (warm, real_2692, 2692 books): 25.050 ms vs 27.328 ms (8.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.111 ms vs 16.112 ms (0.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 19.083 ms vs 20.957 ms (8.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_sequential_paging` (warm, real_2692, 2692 books): 13.957 ms vs 14.846 ms (6.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
