# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase2`

Versions lock SHA-256: `968e960ad97765727b269df551a38c8fd06bcf9cb9c033effba3627227e6be82`
Reader flash setting: `unset`

Aggregated rows: 553; PASS=544; FAILED=0; UNSUPPORTED=9; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 19.314 | 30.743 | 13.100 | 36.456 | 17.283 | 27.872 | 11.576 | 31.262 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 15.915 | 32.291 | 8.109 | 36.425 | 28.761 | 45.393 | 18.620 | 57.253 |
| R11_project_title_vos | warm | real_2692 | 2692 | 7 | 73.000 | 1/1 | 30/30 | 18.062 | 29.918 | 12.587 | 31.281 | 21.986 | 34.495 | 10.785 | 35.612 |
| R13_m1n1mal | warm | real_2692 | 2692 | 6 | 85.000 | 1/1 | 30/30 | 16.082 | 16.145 | 10.858 | 16.211 | 16.099 | 16.178 | 13.255 | 18.955 |
| R14_cyberui | warm | real_2692 | 2692 | 8 | 64.000 | 1/1 | 30/30 | 16.092 | 16.136 | 14.395 | 18.183 | 16.096 | 16.146 | 9.413 | 22.781 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.577 | 28.034 | 13.336 | 29.519 | 17.293 | 26.382 | 12.533 | 30.141 |
| R2_simpleui | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.075 | 24.651 | 8.940 | 32.515 | 28.749 | 45.275 | 18.989 | 54.027 |
| R3_zenos | warm | real_2692 | 2692 | 5 | 101.000 | 1/1 | 30/30 | 16.036 | 25.554 | 6.852 | 30.339 | 15.625 | 25.986 | 7.424 | 26.586 |
| R4_project_title | warm | real_2692 | 2692 | 7 | 73.000 | 1/1 | 30/30 | 17.536 | 26.795 | 14.521 | 29.122 | 23.440 | 34.563 | 9.751 | 35.466 |
| R5_vos | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 19.215 | 29.320 | 15.774 | 34.053 | 17.180 | 28.412 | 11.889 | 32.168 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 15.948 | 28.153 | 8.783 | 32.686 | 27.531 | 37.764 | 17.991 | 49.072 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | 5 | 101.000 | 1/1 | 30/30 | 16.007 | 29.898 | 7.453 | 30.609 | 15.779 | 30.455 | 8.635 | 49.501 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 17.483 | 28.176 | 14.258 | 30.076 | 17.380 | 26.417 | 10.587 | 31.392 |
| R9_simpleui_vos | warm | real_2692 | 2692 | 9 | 57.000 | 1/1 | 30/30 | 16.099 | 28.785 | 8.812 | 33.228 | 27.428 | 39.064 | 17.245 | 70.582 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 133.024 | 157.630 | 130.834 | 198.623 | 132.677 | 133.568 | 126.858 | 138.854 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 28.409 | 34.307 | 19.609 | 57.414 | 16.091 | 16.441 | 5.468 | 17.435 |
| R1_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 147.601 | 159.034 | 131.632 | 201.501 | 132.457 | 134.168 | 124.981 | 138.770 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 48.280 | 60.662 | 21.494 | 71.420 | 16.179 | 23.537 | 12.838 | 35.977 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 134.364 | 150.877 | 130.804 | 212.552 | 132.663 | 133.532 | 125.808 | 139.419 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 27.589 | 37.345 | 19.117 | 43.416 | 16.068 | 16.280 | 4.156 | 24.599 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 140.656 | 159.178 | 131.535 | 163.534 | 132.632 | 133.545 | 126.934 | 139.771 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 27.840 | 36.707 | 18.479 | 58.258 | 16.098 | 16.894 | 12.348 | 21.970 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | on | 8 | 337.000 | 1/1 | 30/30 | 132.793 | 151.126 | 129.679 | 166.977 | 132.709 | 138.227 | 129.354 | 143.715 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | off | 8 | 337.000 | 1/1 | 30/30 | 49.922 | 63.047 | 36.442 | 89.764 | 19.409 | 27.295 | 12.241 | 43.032 |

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

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 17.283 ms vs 17.293 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 18.577 ms vs 19.314 ms (3.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 17.283 ms vs 28.749 ms (39.9% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.075 ms vs 19.314 ms (16.8% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 15.625 ms vs 17.283 ms (9.6% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.036 ms vs 19.314 ms (17.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 17.283 ms vs 23.440 ms (26.3% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 17.536 ms vs 19.314 ms (9.2% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 17.180 ms vs 17.283 ms (0.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 19.215 ms vs 19.314 ms (0.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R6_simpleui_bookshelf` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 27.531 ms vs 28.749 ms (4.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R6_simpleui_bookshelf` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.948 ms vs 16.075 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R7_zenos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.625 ms vs 15.779 ms (1.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R7_zenos_bookshelf` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.007 ms vs 16.036 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R8_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 17.180 ms vs 17.380 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 17.483 ms vs 19.215 ms (9.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 27.428 ms vs 28.749 ms (4.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R9_simpleui_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.075 ms vs 16.099 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 27.428 ms vs 28.761 ms (4.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R10_simpleui_vos_bookshelf` has a lower descriptive median than `R9_simpleui_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.915 ms vs 16.099 ms (1.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 21.986 ms vs 23.440 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R11_project_title_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 17.536 ms vs 18.062 ms (2.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 38.486 | 38.486 | 38.486 | 38.486–38.486 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 39.435 | 39.435 | 39.435 | 39.435–39.435 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 30.108 | 29.613 | 30.412 | 29.489–30.488 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 29.470 | 29.435 | 29.957 | 29.426–30.079 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 66.370 | 57.169 | 82.900 | 55.147–89.006 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 34.323 | 29.703 | 45.677 | 29.409–57.412 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.663 | 16.608 | 16.688 | 16.603–16.689 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 32.520 | 29.678 | 45.846 | 28.649–47.594 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.283 | 14.231 | 27.872 | 11.576–31.262 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 32.856 | 31.791 | 47.522 | 31.003–48.477 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 40.931 | 39.052 | 57.595 | 38.517–58.901 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.838 | 18.297 | 35.718 | 18.042–40.121 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 19.314 | 17.617 | 30.743 | 13.100–36.456 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 63.269 | 48.591 | 71.677 | 47.246–81.384 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 109.373 | 57.219 | 126.857 | 56.535–191.932 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.644 | 16.296 | 16.670 | 13.507–16.670 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 641.463 | 641.463 | 641.463 | 641.463–641.463 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 22.672 | 22.672 | 22.672 | 22.672–22.672 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 55.779 | 55.779 | 55.779 | 55.779–55.779 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 108.787 | 108.653 | 108.965 | 108.620–109.010 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 79.627 | 79.328 | 89.801 | 79.253–92.345 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 132.677 | 131.610 | 133.568 | 126.858–138.854 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.091 | 15.728 | 16.441 | 5.468–17.435 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 24.005 | 22.351 | 49.289 | 19.432–55.492 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 133.024 | 132.189 | 157.630 | 130.834–198.623 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 28.409 | 22.368 | 34.307 | 19.609–57.414 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 60.776 | 57.714 | 88.060 | 56.479–95.866 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 28.275 | 23.600 | 41.081 | 23.338–86.607 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 25.610 | 22.919 | 28.921 | 21.156–32.012 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.653 | 16.613 | 16.676 | 16.584–16.714 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.436 | 28.532 | 31.085 | 27.804–31.264 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 28.761 | 19.970 | 45.393 | 18.620–57.253 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 66.096 | 64.533 | 81.502 | 61.754–88.037 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 55.457 | 49.812 | 76.166 | 47.838–80.681 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 9 | 29.457 | 26.308 | 33.263 | 21.721–33.471 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.915 | 9.060 | 32.291 | 8.109–36.425 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 136.081 | 99.252 | 146.418 | 80.698–149.165 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 136.961 | 93.020 | 155.374 | 81.965–207.762 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.708 | 29.684 | 34.992 | 29.075–39.775 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.657 | 16.601 | 16.697 | 16.595–16.737 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 955.428 | 955.428 | 955.428 | 955.428–955.428 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 8.761 | 7.663 | 17.051 | 7.484–29.009 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 63.404 | 63.404 | 63.404 | 63.404–63.404 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 62.817 | 62.817 | 62.817 | 62.817–62.817 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 62.175 | 55.988 | 64.236 | 54.441–64.751 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 61.660 | 60.273 | 63.093 | 59.926–63.451 |
| R11_project_title_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 72.710 | 59.481 | 79.045 | 58.108–92.626 |
| R11_project_title_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 61.748 | 58.498 | 75.077 | 53.434–84.934 |
| R11_project_title_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.650 | 16.622 | 16.710 | 16.610–16.733 |
| R11_project_title_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 58.806 | 55.851 | 78.428 | 54.513–91.683 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 21.986 | 12.978 | 34.495 | 10.785–35.612 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 58.816 | 51.504 | 72.675 | 51.049–75.747 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 59.583 | 55.171 | 71.701 | 54.980–72.016 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 28.742 | 21.331 | 45.574 | 18.237–48.159 |
| R11_project_title_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.062 | 16.263 | 29.918 | 12.587–31.281 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.430 | 59.857 | 67.362 | 49.557–87.443 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 119.439 | 83.041 | 146.988 | 66.864–199.663 |
| R11_project_title_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.663 | 16.610 | 16.680 | 16.580–16.696 |
| R11_project_title_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 877.114 | 877.114 | 877.114 | 877.114–877.114 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 24.061 | 24.061 | 24.061 | 24.061–24.061 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 21.825 | 21.825 | 21.825 | 21.825–21.825 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 8.752 | 4.164 | 19.699 | 3.017–22.436 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 15.952 | 14.370 | 19.822 | 13.974–20.789 |
| R13_m1n1mal | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 16.083 | 14.698 | 16.117 | 3.228–16.146 |
| R13_m1n1mal | warm | real_2692 | 2692 | close_book | PASS | 10 | 37.825 | 26.562 | 49.303 | 24.394–52.848 |
| R13_m1n1mal | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.654 | 16.568 | 16.694 | 16.155–16.697 |
| R13_m1n1mal | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.037 | 15.798 | 16.396 | 15.682–16.673 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.099 | 15.993 | 16.178 | 13.255–18.955 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.088 | 16.013 | 16.221 | 15.998–16.249 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.649 | 16.597 | 16.727 | 16.592–16.757 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 16.700 | 16.633 | 22.178 | 16.564–25.680 |
| R13_m1n1mal | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.082 | 15.960 | 16.145 | 10.858–16.211 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_book | PASS | 10 | 70.556 | 48.521 | 78.988 | 40.994–83.187 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 114.980 | 64.241 | 139.497 | 54.492–187.316 |
| R13_m1n1mal | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.649 | 16.190 | 16.686 | 12.519–16.702 |
| R13_m1n1mal | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 500.035 | 500.035 | 500.035 | 500.035–500.035 |
| R14_cyberui | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 44.691 | 44.691 | 44.691 | 44.691–44.691 |
| R14_cyberui | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 11.845 | 11.845 | 11.845 | 11.845–11.845 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 47.248 | 45.025 | 48.933 | 44.469–49.354 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 8.185 | 5.975 | 8.659 | 5.422–8.778 |
| R14_cyberui | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 16.061 | 8.817 | 18.339 | 7.393–38.285 |
| R14_cyberui | warm | real_2692 | 2692 | close_book | PASS | 10 | 14.433 | 13.644 | 15.192 | 13.476–15.909 |
| R14_cyberui | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.661 | 16.643 | 16.698 | 16.618–16.768 |
| R14_cyberui | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.096 | 15.988 | 16.146 | 9.413–22.781 |
| R14_cyberui | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 16.085 | 16.061 | 16.125 | 16.041–16.144 |
| R14_cyberui | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.647 | 16.589 | 16.688 | 16.567–16.694 |
| R14_cyberui | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 16.678 | 16.627 | 16.723 | 16.612–16.945 |
| R14_cyberui | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.092 | 16.027 | 16.136 | 14.395–18.183 |
| R14_cyberui | warm | real_2692 | 2692 | open_book | PASS | 10 | 76.578 | 68.156 | 85.755 | 65.594–96.495 |
| R14_cyberui | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 113.380 | 79.731 | 140.444 | 78.243–193.243 |
| R14_cyberui | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 492.988 | 492.988 | 492.988 | 492.988–492.988 |
| R14_cyberui | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.629 | 16.587 | 16.662 | 16.486–16.705 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 37.240 | 37.240 | 37.240 | 37.240–37.240 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 39.634 | 39.634 | 39.634 | 39.634–39.634 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 30.161 | 28.343 | 30.965 | 27.888–31.166 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 29.596 | 29.525 | 31.459 | 29.507–31.925 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 132.457 | 127.747 | 134.168 | 124.981–138.770 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.179 | 14.524 | 23.537 | 12.838–35.977 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 26.477 | 25.300 | 55.407 | 24.959–59.377 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 147.601 | 132.246 | 159.034 | 131.632–201.501 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 48.280 | 22.948 | 60.662 | 21.494–71.420 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 56.529 | 47.287 | 86.490 | 46.498–124.834 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 34.656 | 29.147 | 107.373 | 29.073–115.071 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 9.668 | 8.157 | 12.615 | 7.000–15.342 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.620 | 16.579 | 16.669 | 16.574–16.673 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.708 | 28.414 | 40.268 | 28.318–42.292 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.293 | 13.404 | 26.382 | 12.533–30.141 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 30.005 | 28.203 | 40.893 | 27.646–41.316 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 39.868 | 35.714 | 49.171 | 35.272–51.078 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.492 | 17.670 | 38.683 | 17.170–39.680 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.577 | 15.680 | 28.034 | 13.336–29.519 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 90.781 | 76.539 | 146.903 | 74.579–158.965 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 122.579 | 105.880 | 164.062 | 77.748–195.021 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 29.059 | 26.416 | 31.650 | 22.956–31.894 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.636 | 16.621 | 16.664 | 16.616–16.668 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 849.336 | 849.336 | 849.336 | 849.336–849.336 |
| R2_simpleui | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 24.261 | 24.261 | 24.261 | 24.261–24.261 |
| R2_simpleui | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 63.431 | 63.431 | 63.431 | 63.431–63.431 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 94.132 | 92.042 | 94.642 | 91.520–94.769 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 97.155 | 95.777 | 114.814 | 95.433–119.229 |
| R2_simpleui | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 74.931 | 72.211 | 99.266 | 71.716–99.322 |
| R2_simpleui | warm | real_2692 | 2692 | close_book | PASS | 10 | 23.182 | 20.686 | 34.919 | 19.067–54.253 |
| R2_simpleui | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.660 | 16.618 | 16.720 | 16.611–16.753 |
| R2_simpleui | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.203 | 28.010 | 44.002 | 26.376–44.919 |
| R2_simpleui | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 28.749 | 21.173 | 45.275 | 18.989–54.027 |
| R2_simpleui | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 81.075 | 80.081 | 104.354 | 78.582–105.383 |
| R2_simpleui | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 43.892 | 42.297 | 65.973 | 41.261–69.627 |
| R2_simpleui | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.427 | 20.124 | 30.775 | 17.098–38.455 |
| R2_simpleui | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.075 | 10.308 | 24.651 | 8.940–32.515 |
| R2_simpleui | warm | real_2692 | 2692 | open_book | PASS | 10 | 72.654 | 48.870 | 91.497 | 46.913–94.513 |
| R2_simpleui | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 106.282 | 57.210 | 138.065 | 54.748–173.521 |
| R2_simpleui | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.646 | 15.893 | 16.703 | 9.550–16.716 |
| R2_simpleui | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 835.787 | 835.787 | 835.787 | 835.787–835.787 |
| R2_simpleui | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 9.646 | 7.306 | 15.966 | 7.304–16.548 |
| R3_zenos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 59.271 | 59.271 | 59.271 | 59.271–59.271 |
| R3_zenos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 23.809 | 23.809 | 23.809 | 23.809–23.809 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 46.967 | 43.856 | 51.877 | 43.078–53.105 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 19.453 | 19.363 | 19.939 | 19.340–20.060 |
| R3_zenos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 33.311 | 31.316 | 55.748 | 30.871–62.782 |
| R3_zenos | warm | real_2692 | 2692 | close_book | PASS | 10 | 52.633 | 29.896 | 58.373 | 29.265–60.360 |
| R3_zenos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.912 | 16.862 | 16.933 | 16.842–16.938 |
| R3_zenos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.694 | 16.651 | 16.715 | 16.632–16.720 |
| R3_zenos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.625 | 8.028 | 25.986 | 7.424–26.586 |
| R3_zenos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 18.410 | 17.489 | 22.267 | 16.056–22.376 |
| R3_zenos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 15.777 | 13.754 | 30.887 | 13.549–31.355 |
| R3_zenos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.826 | 10.771 | 31.803 | 9.815–32.420 |
| R3_zenos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.036 | 8.220 | 25.554 | 6.852–30.339 |
| R3_zenos | warm | real_2692 | 2692 | open_book | PASS | 10 | 70.867 | 52.072 | 81.368 | 44.579–87.160 |
| R3_zenos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 115.386 | 77.987 | 158.170 | 65.152–185.945 |
| R3_zenos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.292 | 15.674 | 16.435 | 12.336–16.501 |
| R3_zenos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 516.882 | 516.882 | 516.882 | 516.882–516.882 |
| R3_zenos | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.514 | 15.820 | 16.576 | 15.792–16.589 |
| R4_project_title | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 32.803 | 32.803 | 32.803 | 32.803–32.803 |
| R4_project_title | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 33.324 | 33.324 | 33.324 | 33.324–33.324 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 33.935 | 32.752 | 35.709 | 32.456–36.152 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 32.574 | 32.488 | 34.300 | 32.466–34.732 |
| R4_project_title | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 71.460 | 63.898 | 86.047 | 62.886–97.586 |
| R4_project_title | warm | real_2692 | 2692 | close_book | PASS | 10 | 30.711 | 28.727 | 42.382 | 26.604–49.550 |
| R4_project_title | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.651 | 16.626 | 16.673 | 16.622–16.688 |
| R4_project_title | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 33.647 | 32.120 | 40.574 | 31.282–45.313 |
| R4_project_title | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 23.440 | 12.198 | 34.563 | 9.751–35.466 |
| R4_project_title | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 33.710 | 31.672 | 45.084 | 31.302–52.165 |
| R4_project_title | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 47.100 | 45.217 | 58.953 | 45.025–61.226 |
| R4_project_title | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.326 | 17.279 | 24.206 | 15.449–25.955 |
| R4_project_title | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 17.536 | 15.367 | 26.795 | 14.521–29.122 |
| R4_project_title | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.845 | 49.443 | 68.801 | 49.125–82.830 |
| R4_project_title | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 104.293 | 64.019 | 127.301 | 60.448–174.748 |
| R4_project_title | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.665 | 16.638 | 16.677 | 16.613–16.701 |
| R4_project_title | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 838.246 | 838.246 | 838.246 | 838.246–838.246 |
| R5_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 46.913 | 46.913 | 46.913 | 46.913–46.913 |
| R5_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 50.292 | 50.292 | 50.292 | 50.292–50.292 |
| R5_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 40.442 | 39.323 | 43.976 | 39.043–44.859 |
| R5_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 38.052 | 37.917 | 42.878 | 37.883–44.084 |
| R5_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 50.977 | 47.143 | 64.514 | 39.229–69.575 |
| R5_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 53.947 | 43.701 | 68.073 | 41.962–82.023 |
| R5_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.655 | 16.635 | 16.679 | 16.627–16.688 |
| R5_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 44.623 | 37.676 | 49.453 | 37.609–49.504 |
| R5_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.180 | 13.833 | 28.412 | 11.889–32.168 |
| R5_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 45.324 | 36.643 | 49.535 | 36.314–50.267 |
| R5_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 42.287 | 39.403 | 56.790 | 38.157–57.335 |
| R5_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.605 | 18.515 | 26.977 | 17.247–29.484 |
| R5_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 19.215 | 16.908 | 29.320 | 15.774–34.053 |
| R5_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 59.921 | 52.392 | 70.414 | 45.582–79.864 |
| R5_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 120.653 | 66.249 | 146.487 | 61.861–189.073 |
| R5_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.663 | 16.602 | 16.677 | 16.499–16.683 |
| R5_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 657.435 | 657.435 | 657.435 | 657.435–657.435 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 24.603 | 24.603 | 24.603 | 24.603–24.603 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 61.904 | 61.904 | 61.904 | 61.904–61.904 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 99.089 | 97.071 | 104.379 | 96.566–105.702 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 101.686 | 98.319 | 125.820 | 97.477–131.854 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 132.663 | 131.028 | 133.532 | 125.808–139.419 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.068 | 12.600 | 16.280 | 4.156–24.599 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 31.306 | 28.361 | 56.668 | 27.672–60.336 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 134.364 | 132.401 | 150.877 | 130.804–212.552 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 27.589 | 22.867 | 37.345 | 19.117–43.416 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 75.380 | 70.920 | 102.514 | 68.048–104.519 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 23.249 | 21.743 | 29.447 | 21.585–38.540 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 21.144 | 19.624 | 23.794 | 19.086–31.492 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.645 | 16.604 | 16.679 | 16.568–16.698 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 28.985 | 28.240 | 45.891 | 28.105–47.128 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 27.531 | 19.860 | 37.764 | 17.991–49.072 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 83.390 | 79.302 | 103.832 | 77.822–107.104 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 44.245 | 41.703 | 63.583 | 40.437–64.556 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 21.688 | 14.370 | 29.352 | 14.297–42.567 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.948 | 9.363 | 28.153 | 8.783–32.686 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 77.192 | 65.814 | 90.502 | 63.521–101.516 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 110.726 | 75.471 | 145.192 | 71.466–195.350 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 32.188 | 29.968 | 43.745 | 29.658–46.982 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.658 | 16.628 | 16.712 | 16.616–16.730 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 886.102 | 886.102 | 886.102 | 886.102–886.102 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 11.521 | 7.720 | 18.045 | 7.469–33.211 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 65.321 | 65.321 | 65.321 | 65.321–65.321 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 26.091 | 26.091 | 26.091 | 26.091–26.091 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 43.535 | 41.617 | 44.343 | 41.138–44.545 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 17.636 | 17.183 | 20.257 | 17.070–20.912 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 132.632 | 130.847 | 133.545 | 126.934–139.771 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.098 | 15.273 | 16.894 | 12.348–21.970 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 25.409 | 21.960 | 44.130 | 20.284–51.466 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 140.656 | 132.403 | 159.178 | 131.535–163.534 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 27.840 | 22.421 | 36.707 | 18.479–58.258 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 36.999 | 31.530 | 55.689 | 31.076–57.997 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 32.005 | 31.040 | 33.053 | 29.519–34.204 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 11.944 | 10.721 | 14.877 | 10.615–15.793 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.993 | 16.119 | 17.136 | 12.209–17.192 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 16.717 | 16.661 | 16.736 | 16.658–16.744 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.779 | 9.233 | 30.455 | 8.635–49.501 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 24.446 | 17.642 | 46.308 | 17.637–60.686 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 16.718 | 14.407 | 25.584 | 14.307–36.488 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.090 | 10.661 | 37.670 | 9.850–40.992 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.007 | 8.626 | 29.898 | 7.453–30.609 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 119.064 | 87.239 | 132.028 | 62.597–133.597 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 131.769 | 100.609 | 167.701 | 79.432–214.635 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.306 | 26.862 | 37.351 | 26.581–48.269 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.319 | 16.173 | 16.389 | 16.114–16.397 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 646.308 | 646.308 | 646.308 | 646.308–646.308 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 16.595 | 16.055 | 16.628 | 15.930–16.715 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 55.610 | 55.610 | 55.610 | 55.610–55.610 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 54.738 | 54.738 | 54.738 | 54.738–54.738 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 42.663 | 42.313 | 47.061 | 42.226–48.160 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 49.382 | 39.642 | 49.425 | 37.207–49.436 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 132.709 | 131.532 | 138.227 | 129.354–143.715 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 19.409 | 16.279 | 27.295 | 12.241–43.032 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 28.874 | 24.658 | 61.141 | 23.897–64.528 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | PASS | 30 | 132.793 | 132.003 | 151.126 | 129.679–166.977 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | PASS | 30 | 49.922 | 44.698 | 63.047 | 36.442–89.764 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 54.489 | 50.274 | 79.018 | 49.019–81.002 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 53.427 | 39.949 | 128.366 | 38.314–145.954 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 9.369 | 7.396 | 12.713 | 7.290–13.476 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.666 | 16.469 | 17.380 | 15.101–23.459 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 49.375 | 39.849 | 49.959 | 37.226–54.545 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.380 | 12.824 | 26.417 | 10.587–31.392 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 49.374 | 43.139 | 54.708 | 38.117–55.010 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 46.931 | 43.283 | 70.799 | 40.766–77.841 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 29.218 | 19.445 | 57.819 | 18.191–58.207 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 17.483 | 15.802 | 28.176 | 14.258–30.076 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 134.046 | 115.243 | 154.882 | 98.720–162.250 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 133.025 | 109.176 | 170.776 | 92.044–257.778 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 30.534 | 27.930 | 33.617 | 26.209–34.035 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.676 | 16.589 | 16.706 | 16.587–16.719 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 1028.436 | 1028.436 | 1028.436 | 1028.436–1028.436 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 21.644 | 21.644 | 21.644 | 21.644–21.644 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 52.803 | 52.803 | 52.803 | 52.803–52.803 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 114.373 | 104.191 | 119.766 | 101.645–121.114 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 85.530 | 74.564 | 101.217 | 71.823–105.139 |
| R9_simpleui_vos | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 61.743 | 56.544 | 89.291 | 56.445–92.256 |
| R9_simpleui_vos | warm | real_2692 | 2692 | close_book | PASS | 10 | 36.758 | 22.653 | 48.690 | 22.036–52.183 |
| R9_simpleui_vos | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.636 | 16.608 | 16.692 | 16.607–16.703 |
| R9_simpleui_vos | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 28.338 | 27.272 | 31.460 | 27.104–45.164 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 27.428 | 19.714 | 39.064 | 17.245–70.582 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 66.091 | 64.529 | 84.300 | 58.956–90.191 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 52.694 | 51.109 | 78.223 | 50.374–89.593 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_folder_enter | PASS | 9 | 28.615 | 25.686 | 31.342 | 20.496–31.624 |
| R9_simpleui_vos | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.099 | 9.846 | 28.785 | 8.812–33.228 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_book | PASS | 10 | 77.935 | 53.260 | 84.742 | 46.298–105.967 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 124.117 | 83.255 | 143.155 | 69.531–191.990 |
| R9_simpleui_vos | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.666 | 16.625 | 16.704 | 16.615–16.706 |
| R9_simpleui_vos | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 935.776 | 935.776 | 935.776 | 935.776–935.776 |
| R9_simpleui_vos | warm | real_2692 | 2692 | start_to_home | PASS | 10 | 9.989 | 7.661 | 16.351 | 7.429–16.459 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 284.988 | 284.988 | 284.988 | 284.988–284.988 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 370.680 | 370.680 | 370.680 | 370.680–370.680 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 379.462 | 379.462 | 379.462 | 379.462–379.462 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 448.553 | 448.553 | 448.553 | 448.553–448.553 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 235.003 | 224.995 | 249.395 | 222.493–252.993 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 300.865 | 291.447 | 315.851 | 289.093–319.597 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 309.044 | 299.492 | 323.363 | 297.105–326.943 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 319.772 | 310.060 | 333.767 | 307.632–337.266 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 233.345 | 233.345 | 233.345 | 233.345–233.345 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1497.701 | 1497.701 | 1497.701 | 1497.701–1497.701 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 11420.860 | 11420.860 | 11420.860 | 11420.860–11420.860 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 11438.438 | 11438.438 | 11438.438 | 11438.438–11438.438 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 486.203 | 486.203 | 486.203 | 486.203–486.203 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 644.623 | 644.623 | 644.623 | 644.623–644.623 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 664.482 | 664.482 | 664.482 | 664.482–664.482 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 1254.516 | 1254.516 | 1254.516 | 1254.516–1254.516 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 289.665 | 288.771 | 322.116 | 288.548–330.229 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 487.851 | 486.376 | 530.930 | 486.007–541.700 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 499.998 | 497.861 | 543.909 | 497.327–554.887 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 514.119 | 511.769 | 558.683 | 511.181–569.824 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 288.456 | 288.456 | 288.456 | 288.456–288.456 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2269.292 | 2269.292 | 2269.292 | 2269.292–2269.292 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 27297.183 | 27297.183 | 27297.183 | 27297.183–27297.183 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 28827.011 | 28827.011 | 28827.011 | 28827.011–28827.011 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 366.093 | 366.093 | 366.093 | 366.093–366.093 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 501.751 | 501.751 | 501.751 | 501.751–501.751 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 512.601 | 512.601 | 512.601 | 512.601–512.601 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 525.189 | 525.189 | 525.189 | 525.189–525.189 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 324.536 | 310.358 | 328.455 | 306.813–329.435 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 454.601 | 437.156 | 463.321 | 432.795–465.502 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 465.360 | 447.701 | 473.839 | 443.286–475.959 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 482.199 | 460.531 | 486.839 | 455.114–488.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 314.512 | 314.512 | 314.512 | 314.512–314.512 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2565.993 | 2565.993 | 2565.993 | 2565.993–2565.993 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14588.734 | 14588.734 | 14588.734 | 14588.734–14588.734 |
| R11_project_title_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14607.948 | 14607.948 | 14607.948 | 14607.948–14607.948 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 447.391 | 447.391 | 447.391 | 447.391–447.391 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 509.571 | 509.571 | 509.571 | 509.571–509.571 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 517.366 | 517.366 | 517.366 | 517.366–517.366 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 527.971 | 527.971 | 527.971 | 527.971–527.971 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 246.851 | 233.612 | 264.102 | 230.303–268.415 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 270.463 | 263.777 | 309.938 | 262.105–319.806 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 275.786 | 269.203 | 316.712 | 267.557–326.944 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 286.523 | 279.712 | 327.168 | 278.009–337.329 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.394 | 244.394 | 244.394 | 244.394–244.394 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 835.702 | 835.702 | 835.702 | 835.702–835.702 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 8698.221 | 8698.221 | 8698.221 | 8698.221–8698.221 |
| R13_m1n1mal | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 8715.529 | 8715.529 | 8715.529 | 8715.529–8715.529 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 264.856 | 264.856 | 264.856 | 264.856–264.856 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 333.370 | 333.370 | 333.370 | 333.370–333.370 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 343.955 | 343.955 | 343.955 | 343.955–343.955 |
| R14_cyberui | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 499.927 | 499.927 | 499.927 | 499.927–499.927 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 206.019 | 195.101 | 223.333 | 192.371–227.661 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 265.202 | 254.588 | 286.543 | 251.935–291.879 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 272.869 | 262.261 | 293.992 | 259.608–299.273 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 283.631 | 272.659 | 305.327 | 269.917–310.751 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 199.233 | 199.233 | 199.233 | 199.233–199.233 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1283.988 | 1283.988 | 1283.988 | 1283.988–1283.988 |
| R14_cyberui | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 8045.861 | 8045.861 | 8045.861 | 8045.861–8045.861 |
| R14_cyberui | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 8063.061 | 8063.061 | 8063.061 | 8063.061–8063.061 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 463.312 | 463.312 | 463.312 | 463.312–463.312 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 552.501 | 552.501 | 552.501 | 552.501–552.501 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 562.987 | 562.987 | 562.987 | 562.987–562.987 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 638.031 | 638.031 | 638.031 | 638.031–638.031 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 229.255 | 228.454 | 240.441 | 228.253–243.237 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 295.731 | 291.974 | 309.643 | 291.035–313.121 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 305.058 | 299.304 | 317.147 | 297.866–320.169 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 318.334 | 311.061 | 329.235 | 309.243–331.960 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 219.704 | 219.704 | 219.704 | 219.704–219.704 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1390.457 | 1390.457 | 1390.457 | 1390.457–1390.457 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 25633.882 | 25633.882 | 25633.882 | 25633.882–25633.882 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 25679.979 | 25679.979 | 25679.979 | 25679.979–25679.979 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 465.956 | 465.956 | 465.956 | 465.956–465.956 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 624.717 | 624.717 | 624.717 | 624.717–624.717 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 639.865 | 639.865 | 639.865 | 639.865–639.865 |
| R2_simpleui | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 1118.476 | 1118.476 | 1118.476 | 1118.476–1118.476 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 270.896 | 269.952 | 296.698 | 269.716–303.148 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 470.487 | 469.061 | 512.442 | 468.705–522.931 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 481.169 | 479.185 | 522.857 | 478.689–533.279 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 494.387 | 492.454 | 537.095 | 491.970–547.772 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 271.168 | 271.168 | 271.168 | 271.168–271.168 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2440.710 | 2440.710 | 2440.710 | 2440.710–2440.710 |
| R2_simpleui | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12690.930 | 12690.930 | 12690.930 | 12690.930–12690.930 |
| R2_simpleui | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12711.778 | 12711.778 | 12711.778 | 12711.778–12711.778 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 462.368 | 462.368 | 462.368 | 462.368–462.368 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 563.270 | 563.270 | 563.270 | 563.270–563.270 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 575.206 | 575.206 | 575.206 | 575.206–575.206 |
| R3_zenos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 588.417 | 588.417 | 588.417 | 588.417–588.417 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 317.717 | 299.155 | 396.928 | 294.515–416.731 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 395.360 | 371.026 | 480.369 | 364.942–501.621 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 407.715 | 380.356 | 490.934 | 373.516–511.739 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 424.861 | 392.832 | 504.706 | 384.825–524.668 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 366.013 | 366.013 | 366.013 | 366.013–366.013 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1403.363 | 1403.363 | 1403.363 | 1403.363–1403.363 |
| R3_zenos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 10060.190 | 10060.190 | 10060.190 | 10060.190–10060.190 |
| R3_zenos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 10094.155 | 10094.155 | 10094.155 | 10094.155–10094.155 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 255.512 | 255.512 | 255.512 | 255.512–255.512 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 327.490 | 327.490 | 327.490 | 327.490–327.490 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 334.016 | 334.016 | 334.016 | 334.016–334.016 |
| R4_project_title | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 343.633 | 343.633 | 343.633 | 343.633–343.633 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 233.315 | 232.458 | 234.208 | 232.244–234.431 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 306.325 | 305.446 | 309.685 | 305.226–310.525 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 313.236 | 312.048 | 316.868 | 311.751–317.776 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 323.291 | 322.382 | 327.435 | 322.155–328.471 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 233.123 | 233.123 | 233.123 | 233.123–233.123 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1552.657 | 1552.657 | 1552.657 | 1552.657–1552.657 |
| R4_project_title | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 11649.559 | 11649.559 | 11649.559 | 11649.559–11649.559 |
| R4_project_title | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 11751.696 | 11751.696 | 11751.696 | 11751.696–11751.696 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 337.815 | 337.815 | 337.815 | 337.815–337.815 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 443.589 | 443.589 | 443.589 | 443.589–443.589 |
| R5_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 453.387 | 453.387 | 453.387 | 453.387–453.387 |
| R5_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 503.922 | 503.922 | 503.922 | 503.922–503.922 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 241.122 | 234.621 | 258.962 | 232.996–263.422 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 329.802 | 320.907 | 348.201 | 318.683–352.801 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 337.838 | 329.088 | 356.203 | 326.900–360.794 |
| R5_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 348.409 | 339.263 | 366.790 | 336.977–371.386 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 237.790 | 237.790 | 237.790 | 237.790–237.790 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1928.799 | 1928.799 | 1928.799 | 1928.799–1928.799 |
| R5_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12546.925 | 12546.925 | 12546.925 | 12546.925–12546.925 |
| R5_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12563.421 | 12563.421 | 12563.421 | 12563.421–12563.421 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 483.041 | 483.041 | 483.041 | 483.041–483.041 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 632.811 | 632.811 | 632.811 | 632.811–632.811 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 650.629 | 650.629 | 650.629 | 650.629–650.629 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 1245.974 | 1245.974 | 1245.974 | 1245.974–1245.974 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 305.872 | 283.518 | 326.178 | 277.929–331.254 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 518.811 | 491.718 | 561.186 | 484.945–571.779 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 530.003 | 502.043 | 572.437 | 495.053–583.045 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 543.875 | 515.477 | 587.698 | 508.377–598.654 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 278.287 | 278.287 | 278.287 | 278.287–278.287 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2470.154 | 2470.154 | 2470.154 | 2470.154–2470.154 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 26101.942 | 26101.942 | 26101.942 | 26101.942–26101.942 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 29134.654 | 29134.654 | 29134.654 | 29134.654–29134.654 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 481.278 | 481.278 | 481.278 | 481.278–481.278 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 592.807 | 592.807 | 592.807 | 592.807–592.807 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 604.950 | 604.950 | 604.950 | 604.950–604.950 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 619.223 | 619.223 | 619.223 | 619.223–619.223 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 293.014 | 289.598 | 297.552 | 288.744–298.687 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 362.791 | 362.304 | 365.175 | 362.182–365.771 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 371.968 | 371.905 | 374.411 | 371.889–375.022 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 383.794 | 383.591 | 386.902 | 383.541–387.679 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 273.951 | 273.951 | 273.951 | 273.951–273.951 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1418.931 | 1418.931 | 1418.931 | 1418.931–1418.931 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 23404.413 | 23404.413 | 23404.413 | 23404.413–23404.413 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 23460.714 | 23460.714 | 23460.714 | 23460.714–23460.714 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 302.530 | 302.530 | 302.530 | 302.530–302.530 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 423.014 | 423.014 | 423.014 | 423.014–423.014 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 433.882 | 433.882 | 433.882 | 433.882–433.882 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 468.129 | 468.129 | 468.129 | 468.129–468.129 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 250.229 | 249.118 | 270.585 | 248.840–275.675 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 347.962 | 339.322 | 374.574 | 337.162–381.227 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 356.383 | 348.350 | 383.139 | 346.342–389.829 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 368.170 | 359.824 | 394.704 | 357.737–401.338 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 249.938 | 249.938 | 249.938 | 249.938–249.938 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2014.630 | 2014.630 | 2014.630 | 2014.630–2014.630 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 28298.353 | 28298.353 | 28298.353 | 28298.353–28298.353 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 28394.115 | 28394.115 | 28394.115 | 28394.115–28394.115 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 516.539 | 516.539 | 516.539 | 516.539–516.539 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 661.699 | 661.699 | 661.699 | 661.699–661.699 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 680.283 | 680.283 | 680.283 | 680.283–680.283 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 1242.072 | 1242.072 | 1242.072 | 1242.072–1242.072 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 302.180 | 278.298 | 328.503 | 272.328–335.083 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 519.112 | 468.667 | 556.005 | 456.055–565.228 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 530.061 | 479.649 | 569.139 | 467.046–578.908 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 542.806 | 492.294 | 583.265 | 479.666–593.380 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 277.545 | 277.545 | 277.545 | 277.545–277.545 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2216.853 | 2216.853 | 2216.853 | 2216.853–2216.853 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13504.720 | 13504.720 | 13504.720 | 13504.720–13504.720 |
| R9_simpleui_vos | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13542.678 | 13542.678 | 13542.678 | 13542.678–13542.678 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9372.196 | 9372.196 | 9372.196–9372.196 | 10552.510 | 88560.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10708.833 | 10708.833 | 10708.833–10708.833 | 15384.428 | 91392.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9398.306 | 9471.168 | 9157.978–9489.384 | 11280.394 | 84560.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9348.021 | 9481.761 | 9113.685–9515.196 | 15353.021 | 85760.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9430.329 | 9430.329 | 9430.329–9430.329 | 15252.730 | 84416.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9394.872 | 9394.872 | 9394.872–9394.872 | 12724.873 | 100512.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14374.118 | 14374.118 | 14374.118–14374.118 | 14537.067 | 214160.000 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14835.396 | 14835.396 | 14835.396–14835.396 | 17829.942 | 95152.000 |
| R10_simpleui_vos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17829.260 | 17829.260 | 17829.260–17829.260 | 32440.471 | 109968.000 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 14299.588 | 14313.732 | 14291.701–14317.268 | 20372.722 | 89408.000 |
| R10_simpleui_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 17673.667 | 17674.320 | 17656.917–17674.483 | 20880.113 | 110576.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14267.443 | 14267.443 | 14267.443–14267.443 | 19875.616 | 88928.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16793.804 | 16793.804 | 16793.804–16793.804 | 36602.752 | 119424.000 |
| R10_simpleui_vos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 25952.938 | 25952.938 | 25952.938–25952.938 | 28751.635 | 376096.000 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10530.446 | 10530.446 | 10530.446–10530.446 | 15259.163 | 89808.000 |
| R11_project_title_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10650.868 | 10650.868 | 10650.868–10650.868 | 18088.675 | 93824.000 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10494.501 | 10648.132 | 10489.165–10686.540 | 13578.802 | 87200.000 |
| R11_project_title_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10618.790 | 10712.909 | 10592.966–10736.438 | 17945.913 | 89456.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10535.235 | 10535.235 | 10535.235–10535.235 | 12543.886 | 88656.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10654.970 | 10654.970 | 10654.970–10654.970 | 15738.991 | 100944.000 |
| R11_project_title_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14859.561 | 14859.561 | 14859.561–14859.561 | 17473.199 | 234896.000 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10617.500 | 10617.500 | 10617.500–10617.500 | 15675.345 | 89568.000 |
| R13_m1n1mal | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10695.250 | 10695.250 | 10695.250–10695.250 | 15491.641 | 89616.000 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10858.821 | 10891.087 | 10635.114–10899.153 | 14167.801 | 88112.000 |
| R13_m1n1mal | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10721.208 | 10721.455 | 10589.282–10721.517 | 11254.201 | 88112.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10768.981 | 10768.981 | 10768.981–10768.981 | 11434.645 | 87840.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10725.212 | 10725.212 | 10725.212–10725.212 | 16555.434 | 87888.000 |
| R13_m1n1mal | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 17944.063 | 17944.063 | 17944.063–17944.063 | 28145.869 | 293360.000 |
| R14_cyberui | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9209.381 | 9209.381 | 9209.381–9209.381 | 10650.235 | 85344.000 |
| R14_cyberui | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10462.661 | 10462.661 | 10462.661–10462.661 | 13857.422 | 85344.000 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9447.953 | 9538.150 | 9430.340–9560.699 | 15971.214 | 80304.000 |
| R14_cyberui | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10594.960 | 10714.454 | 10549.229–10744.327 | 15632.660 | 81904.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9484.883 | 9484.883 | 9484.883–9484.883 | 16108.765 | 80432.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12351.679 | 12351.679 | 12351.679–12351.679 | 25983.979 | 97008.000 |
| R14_cyberui | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15394.462 | 15394.462 | 15394.462–15394.462 | 25104.431 | 247712.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10158.547 | 10158.547 | 10158.547–10158.547 | 15283.199 | 86080.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11333.918 | 11333.918 | 11333.918–11333.918 | 16047.403 | 87088.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9941.377 | 9965.258 | 9892.986–9971.229 | 11136.870 | 86592.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9871.373 | 9931.101 | 9862.939–9946.033 | 15823.457 | 87632.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9905.709 | 9905.709 | 9905.709–9905.709 | 10341.537 | 86064.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9966.350 | 9966.350 | 9966.350–9966.350 | 13294.549 | 102832.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 20828.864 | 20828.864 | 20828.864–20828.864 | 22303.929 | 352544.000 |
| R2_simpleui | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13656.789 | 13656.789 | 13656.789–13656.789 | 21911.605 | 94304.000 |
| R2_simpleui | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 15844.724 | 15844.724 | 15844.724–15844.724 | 29249.328 | 105680.000 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13325.909 | 13326.650 | 13305.956–13326.835 | 17949.213 | 86592.000 |
| R2_simpleui | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16032.527 | 16046.843 | 15927.227–16050.422 | 19498.865 | 107376.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13340.968 | 13340.968 | 13340.968–13340.968 | 18248.354 | 86512.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 15339.574 | 15339.574 | 15339.574–15339.574 | 31280.499 | 117504.000 |
| R2_simpleui | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 18084.903 | 18084.903 | 18084.903–18084.903 | 24122.526 | 256448.000 |
| R3_zenos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14855.125 | 14855.125 | 14855.125–14855.125 | 23382.837 | 97904.000 |
| R3_zenos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16387.297 | 16387.297 | 16387.297–16387.297 | 26192.088 | 107312.000 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 12635.416 | 12699.041 | 12614.174–12714.947 | 18039.445 | 89552.000 |
| R3_zenos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 13570.314 | 13576.683 | 13499.260–13578.275 | 18275.251 | 91872.000 |
| R3_zenos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 12573.916 | 12573.916 | 12573.916–12573.916 | 17844.577 | 88336.000 |
| R3_zenos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13994.009 | 13994.009 | 13994.009–13994.009 | 19667.178 | 114560.000 |
| R3_zenos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 20981.255 | 20981.255 | 20981.255–20981.255 | 22392.406 | 253648.000 |
| R4_project_title | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9620.231 | 9620.231 | 9620.231–9620.231 | 12903.671 | 86704.000 |
| R4_project_title | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9603.091 | 9603.091 | 9603.091–9603.091 | 15570.839 | 89008.000 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9534.208 | 9575.067 | 9502.813–9585.282 | 15669.712 | 84976.000 |
| R4_project_title | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9456.337 | 9472.665 | 9452.517–9476.747 | 15516.087 | 86880.000 |
| R4_project_title | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9565.009 | 9565.009 | 9565.009–9565.009 | 15739.271 | 83648.000 |
| R4_project_title | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9519.923 | 9519.923 | 9519.923–9519.923 | 15554.144 | 100960.000 |
| R4_project_title | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15026.580 | 15026.580 | 15026.580–15026.580 | 16425.985 | 252384.000 |
| R5_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10416.552 | 10416.552 | 10416.552–10416.552 | 14769.127 | 87008.000 |
| R5_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11923.688 | 11923.688 | 11923.688–11923.688 | 17156.685 | 89616.000 |
| R5_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10437.896 | 10461.442 | 10373.692–10467.329 | 12681.610 | 86304.000 |
| R5_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10414.274 | 10427.306 | 10379.599–10430.563 | 17296.448 | 87584.000 |
| R5_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10467.884 | 10467.884 | 10467.884–10467.884 | 11987.881 | 86128.000 |
| R5_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10483.110 | 10483.110 | 10483.110–10483.110 | 17512.968 | 98672.000 |
| R5_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14991.177 | 14991.177 | 14991.177–14991.177 | 15070.196 | 243984.000 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14350.426 | 14350.426 | 14350.426–14350.426 | 23242.601 | 95840.000 |
| R6_simpleui_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16510.528 | 16510.528 | 16510.528–16510.528 | 30191.099 | 106144.000 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13838.204 | 13855.332 | 13775.560–13859.614 | 19247.388 | 88000.000 |
| R6_simpleui_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 16615.654 | 16627.301 | 16568.783–16630.213 | 19750.021 | 109008.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13730.216 | 13730.216 | 13730.216–13730.216 | 18359.544 | 86928.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 15824.908 | 15824.908 | 15824.908–15824.908 | 31715.523 | 118000.000 |
| R6_simpleui_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 24691.911 | 24691.911 | 24691.911–24691.911 | 27280.871 | 322688.000 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 15609.254 | 15609.254 | 15609.254–15609.254 | 25005.328 | 97216.000 |
| R7_zenos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16995.281 | 16995.281 | 16995.281–16995.281 | 26940.045 | 105216.000 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13076.633 | 13130.552 | 13060.480–13144.031 | 18788.026 | 89072.000 |
| R7_zenos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 14053.043 | 14081.884 | 14042.230–14089.094 | 18741.124 | 93104.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13137.750 | 13137.750 | 13137.750–13137.750 | 18975.600 | 88128.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14426.714 | 14426.714 | 14426.714–14426.714 | 17229.869 | 111536.000 |
| R7_zenos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 27403.618 | 27403.618 | 27403.618–27403.618 | 27448.001 | 317616.000 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 11047.087 | 11047.087 | 11047.087–11047.087 | 16740.604 | 88960.000 |
| R8_vos_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12527.528 | 12527.528 | 12527.528–12527.528 | 18025.332 | 91200.000 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10931.085 | 10945.841 | 10888.620–10949.530 | 14009.635 | 88032.000 |
| R8_vos_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10921.729 | 10933.570 | 10903.675–10936.530 | 17752.073 | 90096.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10889.026 | 10889.026 | 10889.026–10889.026 | 13417.757 | 86304.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10926.339 | 10926.339 | 10926.339–10926.339 | 21203.641 | 101456.000 |
| R8_vos_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21676.743 | 21676.743 | 21676.743–21676.743 | 24063.017 | 343440.000 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 14186.685 | 14186.685 | 14186.685–14186.685 | 21967.828 | 95376.000 |
| R9_simpleui_vos | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17257.717 | 17257.717 | 17257.717–17257.717 | 31651.509 | 107056.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 13869.332 | 13876.226 | 13858.875–13877.949 | 19427.645 | 88624.000 |
| R9_simpleui_vos | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 17178.106 | 17183.763 | 17105.981–17185.177 | 20522.066 | 108000.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 13777.578 | 13777.578 | 13777.578–13777.578 | 18791.374 | 87568.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16325.907 | 16325.907 | 16325.907–16325.907 | 35882.352 | 118480.000 |
| R9_simpleui_vos | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 19955.344 | 19955.344 | 19955.344–19955.344 | 25761.763 | 255168.000 |

## Data-derived comparisons

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 17.283 ms vs 17.293 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 18.577 ms vs 19.314 ms (3.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 17.283 ms vs 28.749 ms (39.9% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.075 ms vs 19.314 ms (16.8% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 15.625 ms vs 17.283 ms (9.6% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.036 ms vs 19.314 ms (17.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 17.283 ms vs 23.440 ms (26.3% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 17.536 ms vs 19.314 ms (9.2% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 17.180 ms vs 17.283 ms (0.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R0_stock` for `library_sequential_paging` (warm, real_2692, 2692 books): 19.215 ms vs 19.314 ms (0.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R6_simpleui_bookshelf` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 27.531 ms vs 28.749 ms (4.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R6_simpleui_bookshelf` has a lower descriptive median than `R2_simpleui` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.948 ms vs 16.075 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R3_zenos` has a lower descriptive median than `R7_zenos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.625 ms vs 15.779 ms (1.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R7_zenos_bookshelf` has a lower descriptive median than `R3_zenos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.007 ms vs 16.036 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R5_vos` has a lower descriptive median than `R8_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 17.180 ms vs 17.380 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R8_vos_bookshelf` has a lower descriptive median than `R5_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 17.483 ms vs 19.215 ms (9.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R2_simpleui` for `library_cached_paging` (warm, real_2692, 2692 books): 27.428 ms vs 28.749 ms (4.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R2_simpleui` has a lower descriptive median than `R9_simpleui_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.075 ms vs 16.099 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R9_simpleui_vos` has a lower descriptive median than `R10_simpleui_vos_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 27.428 ms vs 28.761 ms (4.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R10_simpleui_vos_bookshelf` has a lower descriptive median than `R9_simpleui_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.915 ms vs 16.099 ms (1.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R11_project_title_vos` has a lower descriptive median than `R4_project_title` for `library_cached_paging` (warm, real_2692, 2692 books): 21.986 ms vs 23.440 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R4_project_title` has a lower descriptive median than `R11_project_title_vos` for `library_sequential_paging` (warm, real_2692, 2692 books): 17.536 ms vs 18.062 ms (2.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
