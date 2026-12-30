# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase2`

Versions lock SHA-256: `6defcf2b154f3192c3561219713e96d69ee70df6e1c6a6ff39ca4f62f9f0f406`
Reader flash setting: `unset`

Aggregated rows: 97; PASS=93; FAILED=0; UNSUPPORTED=4; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.259 | 22.015 | 10.846 | 25.597 | 17.032 | 27.897 | 9.551 | 30.634 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.793 | 24.923 | 11.002 | 27.501 | 15.017 | 25.195 | 10.188 | 27.113 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R1_bookshelf | warm | real_2692 | 2692 | on | 84 | 337.000 | 1/1 | 0/30 | — | — | — | — | 99.405 | 108.644 | 93.771 | 123.703 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 84 | 337.000 | 1/1 | 0/30 | — | — | — | — | 16.093 | 18.651 | 8.535 | 23.521 |

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| R0_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## Comparative Findings

- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 15.017 ms vs 17.032 ms (11.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.259 ms vs 15.793 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 34.441 | 34.441 | 34.441 | 34.441–34.441 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 34.594 | 34.594 | 34.594 | 34.594–34.594 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 27.204 | 26.662 | 28.590 | 26.527–28.936 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 27.130 | 26.620 | 27.410 | 26.492–27.480 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 56.038 | 49.356 | 79.446 | 42.152–109.709 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 27.589 | 22.139 | 41.412 | 20.842–45.855 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.654 | 16.643 | 16.687 | 16.640–16.765 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.519 | 24.246 | 35.549 | 23.829–35.789 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.032 | 12.762 | 27.897 | 9.551–30.634 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 26.213 | 24.184 | 33.539 | 23.825–35.641 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.947 | 33.065 | 46.801 | 30.747–49.683 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.857 | 15.381 | 38.507 | 15.212–42.368 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.259 | 12.940 | 22.015 | 10.846–25.597 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 50.752 | 44.565 | 56.211 | 44.179–78.357 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 94.531 | 49.768 | 114.234 | 49.122–167.404 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.665 | 16.630 | 16.704 | 16.427–16.720 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 568.138 | 568.138 | 568.138 | 568.138–568.138 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 34.750 | 34.750 | 34.750 | 34.750–34.750 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 35.512 | 35.512 | 35.512 | 35.512–35.512 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 26.837 | 26.756 | 27.291 | 26.736–27.405 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 27.419 | 27.313 | 27.527 | 27.286–27.554 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 99.405 | 96.530 | 108.644 | 93.771–123.703 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.093 | 12.016 | 18.651 | 8.535–23.521 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 33.746 | 29.011 | 61.129 | 28.940–70.509 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 52.545 | 44.178 | 66.501 | 43.996–81.087 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 32.530 | 22.619 | 95.751 | 22.403–99.962 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 9.729 | 6.953 | 14.506 | 6.803–14.963 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.645 | 15.899 | 16.992 | 15.786–17.529 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 25.894 | 25.344 | 37.582 | 24.611–37.727 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.017 | 12.173 | 25.195 | 10.188–27.113 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 26.848 | 25.451 | 35.512 | 25.054–35.697 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.114 | 31.994 | 46.307 | 31.641–46.453 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.026 | 18.870 | 34.245 | 14.511–35.708 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.793 | 14.842 | 24.923 | 11.002–27.501 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 65.157 | 61.294 | 76.460 | 57.531–81.835 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 106.098 | 64.533 | 131.350 | 60.433–174.538 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 33.414 | 29.773 | 42.643 | 29.755–59.658 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.655 | 16.552 | 17.377 | 15.903–17.511 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 768.735 | 768.735 | 768.735 | 768.735–768.735 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 35.694 | 35.694 | 35.694 | 35.694–35.694 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 22.726 | 22.726 | 22.726 | 22.726–22.726 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 25.480 | 24.718 | 30.209 | 24.527–31.391 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 22.587 | 22.469 | 25.798 | 22.440–26.601 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 231.525 | 231.525 | 231.525 | 231.525–231.525 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 307.217 | 307.217 | 307.217 | 307.217–307.217 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 315.079 | 315.079 | 315.079 | 315.079–315.079 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 371.075 | 371.075 | 371.075 | 371.075–371.075 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 193.208 | 192.133 | 208.460 | 191.864–212.273 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 252.827 | 250.474 | 266.456 | 249.886–269.864 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 258.811 | 256.309 | 272.235 | 255.683–275.591 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 267.329 | 264.977 | 280.773 | 264.389–284.134 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 188.520 | 188.520 | 188.520 | 188.520–188.520 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1206.758 | 1206.758 | 1206.758 | 1206.758–1206.758 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9916.936 | 9916.936 | 9916.936 | 9916.936–9916.936 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9944.596 | 9944.596 | 9944.596 | 9944.596–9944.596 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 246.637 | 246.637 | 246.637 | 246.637–246.637 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 324.284 | 324.284 | 324.284 | 324.284–324.284 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 333.298 | 333.298 | 333.298 | 333.298–333.298 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 390.950 | 390.950 | 390.950 | 390.950–390.950 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 204.621 | 203.342 | 219.257 | 203.022–222.916 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 264.464 | 262.618 | 279.497 | 262.157–283.255 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 270.835 | 269.858 | 285.705 | 269.614–289.422 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 281.422 | 280.557 | 295.965 | 280.341–299.601 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 207.225 | 207.225 | 207.225 | 207.225–207.225 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1238.443 | 1238.443 | 1238.443 | 1238.443–1238.443 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 17389.061 | 17389.061 | 17389.061 | 17389.061–17389.061 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 17433.153 | 17433.153 | 17433.153 | 17433.153–17433.153 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 473.222 | 473.222 | 473.222 | 473.222–473.222 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 544.413 | 544.413 | 544.413 | 544.413–544.413 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 554.875 | 554.875 | 554.875 | 554.875–554.875 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 568.203 | 568.203 | 568.203 | 568.203–568.203 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 391.420 | 387.081 | 410.783 | 385.997–415.623 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 453.787 | 450.653 | 479.260 | 449.870–485.629 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 463.193 | 460.235 | 490.767 | 459.495–497.660 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 476.022 | 472.917 | 1747.006 | 472.140–2064.752 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9025.247 | 9025.247 | 9025.247–9025.247 | 11755.273 | 83888.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10379.310 | 10379.310 | 10379.310–10379.310 | 14955.862 | 86768.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9361.989 | 9364.196 | 9091.579–9364.747 | 9777.588 | 82032.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9277.583 | 9340.702 | 9095.513–9356.481 | 15278.854 | 83648.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9399.630 | 9399.630 | 9399.630–9399.630 | 15049.304 | 79168.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9393.524 | 9393.524 | 9393.524–9393.524 | 9405.083 | 93632.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14336.981 | 14336.981 | 14336.981–14336.981 | 16945.175 | 235904.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10315.146 | 10315.146 | 10315.146–10315.146 | 13817.417 | 84960.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11601.793 | 11601.793 | 11601.793–11601.793 | 16391.390 | 88000.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10090.358 | 10094.471 | 10022.679–10095.499 | 11685.086 | 81616.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10062.690 | 10108.612 | 10058.108–10120.093 | 15987.016 | 82816.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10006.710 | 10006.710 | 10006.710–10006.710 | 11478.921 | 81504.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10082.343 | 10082.343 | 10082.343–10082.343 | 10094.249 | 102608.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 24543.687 | 24543.687 | 24543.687–24543.687 | 25186.933 | 404464.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 21869.574 | 21869.574 | 21869.574–21869.574 | 24793.982 | 124160.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 22877.680 | 22877.680 | 22877.680–22877.680 | 27145.591 | 126976.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 21830.411 | 21870.580 | 21678.739–21880.622 | 36118.798 | 120688.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 21716.856 | 21770.594 | 21626.962–21784.028 | 26814.319 | 122192.000 |

## Data-derived comparisons

- `R1_bookshelf` has a lower descriptive median than `R0_stock` for `library_cached_paging` (warm, real_2692, 2692 books): 15.017 ms vs 17.032 ms (11.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 15.259 ms vs 15.793 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
