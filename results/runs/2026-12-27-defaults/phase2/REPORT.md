# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase2`

Versions lock SHA-256: `2a1f0fb799d371b7a2c525012ecdec93621770e82f056c42d9da409a7e3575e3`
Reader flash setting: `unset`

Aggregated rows: 97; PASS=93; FAILED=0; UNSUPPORTED=4; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.414 | 23.926 | 10.781 | 27.244 | 15.402 | 23.560 | 10.261 | 26.171 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.431 | 24.828 | 11.645 | 26.706 | 15.688 | 23.993 | 10.221 | 25.463 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R1_bookshelf | warm | real_2692 | 2692 | on | 84 | 337.000 | 1/1 | 0/30 | — | — | — | — | 99.586 | 105.013 | 94.202 | 125.067 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 84 | 337.000 | 1/1 | 0/30 | — | — | — | — | 16.080 | 18.224 | 5.815 | 27.737 |

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| R0_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## Comparative Findings

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.402 ms vs 15.688 ms (1.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.414 ms vs 15.431 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 30.999 | 30.999 | 30.999 | 30.999–30.999 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 33.101 | 33.101 | 33.101 | 33.101–33.101 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 26.856 | 26.802 | 28.130 | 26.788–28.448 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 27.783 | 26.924 | 28.301 | 26.709–28.431 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 52.775 | 43.223 | 64.671 | 41.190–79.736 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 28.734 | 25.586 | 35.467 | 22.265–45.503 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.656 | 16.630 | 16.687 | 16.603–16.689 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.059 | 25.352 | 34.220 | 25.284–34.502 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.402 | 12.230 | 23.560 | 10.261–26.171 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 26.218 | 24.667 | 36.013 | 24.399–36.334 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.444 | 32.539 | 44.900 | 31.861–45.443 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.168 | 17.614 | 27.241 | 16.265–36.258 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.414 | 13.670 | 23.926 | 10.781–27.244 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 50.082 | 46.361 | 58.999 | 44.142–77.261 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 94.035 | 50.351 | 113.836 | 49.391–168.655 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.659 | 16.445 | 16.699 | 14.924–16.703 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 572.273 | 572.273 | 572.273 | 572.273–572.273 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 35.336 | 35.336 | 35.336 | 35.336–35.336 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 36.042 | 36.042 | 36.042 | 36.042–36.042 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 27.541 | 26.427 | 27.749 | 26.148–27.801 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 27.119 | 26.694 | 29.607 | 26.588–30.229 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 99.586 | 95.682 | 105.013 | 94.202–125.067 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.080 | 13.361 | 18.224 | 5.815–27.737 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 36.364 | 33.082 | 57.627 | 32.154–67.247 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.743 | 51.589 | 77.254 | 43.269–79.579 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.246 | 24.742 | 77.703 | 24.549–99.844 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 8.457 | 7.273 | 13.672 | 7.110–13.854 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.659 | 16.557 | 16.689 | 15.996–16.743 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 27.235 | 25.620 | 35.971 | 24.657–37.114 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.688 | 11.811 | 23.993 | 10.221–25.463 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 27.111 | 25.192 | 34.678 | 25.135–36.881 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.664 | 32.873 | 45.636 | 32.840–47.577 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.370 | 15.675 | 35.713 | 15.105–36.061 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.431 | 13.049 | 24.828 | 11.645–26.706 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 73.447 | 61.713 | 88.837 | 61.548–91.776 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 105.125 | 61.922 | 130.726 | 60.037–172.955 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 39.523 | 35.077 | 51.467 | 31.915–74.334 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.665 | 16.646 | 16.684 | 16.644–16.706 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 770.168 | 770.168 | 770.168 | 770.168–770.168 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 36.176 | 36.176 | 36.176 | 36.176–36.176 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 21.607 | 21.607 | 21.607 | 21.607–21.607 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 23.355 | 23.280 | 30.549 | 23.261–32.347 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 23.515 | 22.798 | 24.112 | 22.619–24.261 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 360.416 | 360.416 | 360.416 | 360.416–360.416 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 430.855 | 430.855 | 430.855 | 430.855–430.855 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 438.495 | 438.495 | 438.495 | 438.495–438.495 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 506.660 | 506.660 | 506.660 | 506.660–506.660 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 199.962 | 195.675 | 216.230 | 194.603–220.297 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 257.532 | 256.147 | 276.459 | 255.801–281.190 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 263.449 | 262.111 | 282.356 | 261.777–287.083 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 272.138 | 270.711 | 290.951 | 270.354–295.654 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 198.328 | 198.328 | 198.328 | 198.328–198.328 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1228.548 | 1228.548 | 1228.548 | 1228.548–1228.548 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9774.357 | 9774.357 | 9774.357 | 9774.357–9774.357 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9807.109 | 9807.109 | 9807.109 | 9807.109–9807.109 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.096 | 248.096 | 248.096 | 248.096–248.096 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 327.694 | 327.694 | 327.694 | 327.694–327.694 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 336.379 | 336.379 | 336.379 | 336.379–336.379 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 392.877 | 392.877 | 392.877 | 392.877–392.877 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 200.899 | 199.678 | 215.809 | 199.373–219.536 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 263.563 | 259.891 | 274.952 | 258.973–277.800 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 270.357 | 266.099 | 281.221 | 265.034–283.937 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 282.524 | 276.062 | 291.231 | 274.446–293.408 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 203.408 | 203.408 | 203.408 | 203.408–203.408 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1251.727 | 1251.727 | 1251.727 | 1251.727–1251.727 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 17505.284 | 17505.284 | 17505.284 | 17505.284–17505.284 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 17546.520 | 17546.520 | 17546.520 | 17546.520–17546.520 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 482.954 | 482.954 | 482.954 | 482.954–482.954 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 559.426 | 559.426 | 559.426 | 559.426–559.426 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 570.378 | 570.378 | 570.378 | 570.378–570.378 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 583.684 | 583.684 | 583.684 | 583.684–583.684 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 364.432 | 356.082 | 366.945 | 353.995–367.574 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 423.384 | 414.093 | 436.182 | 411.770–439.381 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 432.645 | 423.195 | 447.361 | 420.832–451.040 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 444.821 | 435.424 | 1672.689 | 433.075–1979.656 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9148.418 | 9148.418 | 9148.418–9148.418 | 12155.690 | 83760.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10316.910 | 10316.910 | 10316.910–10316.910 | 15035.479 | 84176.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9387.805 | 9466.536 | 9359.527–9486.219 | 11492.775 | 82224.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9398.809 | 9411.618 | 9376.676–9414.820 | 15362.393 | 83920.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9325.172 | 9325.172 | 9325.172–9325.172 | 13266.269 | 81984.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9364.090 | 9364.090 | 9364.090–9364.090 | 9471.418 | 95280.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14501.148 | 14501.148 | 14501.148–14501.148 | 17183.222 | 236000.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10192.572 | 10192.572 | 10192.572–10192.572 | 15338.891 | 83056.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11377.489 | 11377.489 | 11377.489–11377.489 | 16332.186 | 86064.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9983.082 | 10214.888 | 9920.941–10272.840 | 11365.767 | 81616.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9986.172 | 10150.500 | 9958.348–10191.582 | 15979.481 | 82880.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10046.117 | 10046.117 | 10046.117–10046.117 | 11585.544 | 81360.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10069.465 | 10069.465 | 10069.465–10069.465 | 10081.371 | 96288.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 22955.055 | 22955.055 | 22955.055–22955.055 | 23669.040 | 400624.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 19522.513 | 19522.513 | 19522.513–19522.513 | 28774.428 | 115360.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 20517.876 | 20517.876 | 20517.876–20517.876 | 24773.764 | 118112.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 19401.236 | 19446.118 | 19359.229–19457.338 | 27564.252 | 111488.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 19290.291 | 19290.579 | 19254.541–19290.650 | 24393.421 | 113072.000 |

## Data-derived comparisons

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.402 ms vs 15.688 ms (1.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.414 ms vs 15.431 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
