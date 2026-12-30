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
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.007 | 23.468 | 12.216 | 25.464 | 15.171 | 24.742 | 9.785 | 27.791 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.337 | 25.678 | 14.141 | 27.556 | 16.068 | 25.077 | 7.844 | 28.311 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R1_bookshelf | warm | real_2692 | 2692 | on | 84 | 337.000 | 1/1 | 0/30 | — | — | — | — | 99.528 | 106.419 | 90.654 | 136.569 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 84 | 337.000 | 1/1 | 0/30 | — | — | — | — | 16.108 | 17.428 | 5.361 | 24.775 |

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| R0_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## Comparative Findings

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.171 ms vs 16.068 ms (5.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.007 ms vs 16.337 ms (2.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 29.416 | 29.416 | 29.416 | 29.416–29.416 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 35.119 | 35.119 | 35.119 | 35.119–35.119 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 27.139 | 26.199 | 27.780 | 25.964–27.940 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 27.091 | 26.370 | 27.696 | 26.190–27.847 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 54.120 | 42.819 | 70.449 | 41.710–101.009 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 27.974 | 26.892 | 35.920 | 22.929–43.872 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.657 | 16.616 | 16.713 | 16.602–16.813 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.712 | 25.465 | 36.209 | 25.390–38.301 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.171 | 11.929 | 24.742 | 9.785–27.791 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 27.385 | 25.697 | 37.796 | 23.379–38.456 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 35.577 | 33.866 | 44.949 | 33.082–45.040 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.907 | 17.314 | 33.853 | 16.611–34.883 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.007 | 13.839 | 23.468 | 12.216–25.464 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 51.388 | 45.741 | 64.591 | 45.619–79.410 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 96.413 | 53.110 | 115.570 | 51.548–168.155 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.666 | 15.562 | 16.698 | 5.818–16.705 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 584.487 | 584.487 | 584.487 | 584.487–584.487 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 34.293 | 34.293 | 34.293 | 34.293–34.293 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 36.992 | 36.992 | 36.992 | 36.992–36.992 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 28.293 | 27.214 | 28.765 | 26.944–28.883 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 26.867 | 26.277 | 27.149 | 26.129–27.220 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 99.528 | 95.962 | 106.419 | 90.654–136.569 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.108 | 12.101 | 17.428 | 5.361–24.775 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 52.294 | 33.464 | 85.164 | 32.701–99.751 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.720 | 43.800 | 69.597 | 43.071–101.861 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.690 | 24.605 | 97.588 | 22.297–103.202 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 11.734 | 7.460 | 14.819 | 7.427–15.578 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.665 | 16.158 | 17.455 | 15.677–17.728 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 27.385 | 26.661 | 38.370 | 26.476–39.444 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.068 | 12.737 | 25.077 | 7.844–28.311 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 27.369 | 25.788 | 36.010 | 25.684–36.259 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.905 | 32.512 | 46.366 | 32.323–46.684 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.998 | 15.855 | 37.229 | 14.598–41.789 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.337 | 14.704 | 25.678 | 14.141–27.556 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 66.856 | 62.462 | 77.289 | 60.168–92.864 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 107.458 | 63.236 | 132.088 | 59.828–177.563 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 37.594 | 35.636 | 54.665 | 33.001–66.327 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.649 | 16.566 | 16.756 | 15.976–17.544 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 812.262 | 812.262 | 812.262 | 812.262–812.262 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 38.285 | 38.285 | 38.285 | 38.285–38.285 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 25.750 | 25.750 | 25.750 | 25.750–25.750 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 25.329 | 24.900 | 30.979 | 24.793–32.392 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 23.937 | 23.240 | 26.379 | 23.066–26.990 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.311 | 232.311 | 232.311 | 232.311–232.311 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 304.092 | 304.092 | 304.092 | 304.092–304.092 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 311.883 | 311.883 | 311.883 | 311.883–311.883 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 388.517 | 388.517 | 388.517 | 388.517–388.517 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 197.664 | 196.251 | 216.593 | 195.898–221.325 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 257.957 | 257.093 | 274.910 | 256.877–279.148 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 263.996 | 263.035 | 280.621 | 262.794–284.778 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 272.683 | 271.927 | 289.284 | 271.738–293.434 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 197.611 | 197.611 | 197.611 | 197.611–197.611 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1267.106 | 1267.106 | 1267.106 | 1267.106–1267.106 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 9885.808 | 9885.808 | 9885.808 | 9885.808–9885.808 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 9910.412 | 9910.412 | 9910.412 | 9910.412–9910.412 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 250.721 | 250.721 | 250.721 | 250.721–250.721 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 331.220 | 331.220 | 331.220 | 331.220–331.220 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 340.714 | 340.714 | 340.714 | 340.714–340.714 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 399.723 | 399.723 | 399.723 | 399.723–399.723 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 208.445 | 205.192 | 231.024 | 204.379–236.669 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 268.452 | 265.890 | 290.269 | 265.250–295.724 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 274.817 | 272.109 | 296.625 | 271.433–302.077 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 284.419 | 282.110 | 306.835 | 281.533–312.439 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 206.675 | 206.675 | 206.675 | 206.675–206.675 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1297.349 | 1297.349 | 1297.349 | 1297.349–1297.349 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 17828.975 | 17828.975 | 17828.975 | 17828.975–17828.975 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 17868.962 | 17868.962 | 17868.962 | 17868.962–17868.962 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 464.502 | 464.502 | 464.502 | 464.502–464.502 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 546.023 | 546.023 | 546.023 | 546.023–546.023 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 556.705 | 556.705 | 556.705 | 556.705–556.705 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 570.147 | 570.147 | 570.147 | 570.147–570.147 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 397.398 | 389.866 | 413.505 | 387.983–417.532 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 462.330 | 454.080 | 483.493 | 452.018–488.784 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 471.783 | 463.911 | 495.294 | 461.943–501.172 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 484.955 | 476.798 | 1755.864 | 474.759–2073.591 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9090.274 | 9090.274 | 9090.274–9090.274 | 12001.710 | 83696.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10323.438 | 10323.438 | 10323.438–10323.438 | 14939.103 | 84080.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9274.478 | 9345.221 | 9186.294–9362.907 | 14916.055 | 79808.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9278.978 | 9328.812 | 9104.048–9341.271 | 15319.430 | 81008.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9242.181 | 9242.181 | 9242.181–9242.181 | 9937.526 | 80784.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9357.130 | 9357.130 | 9357.130–9357.130 | 9369.036 | 93120.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14352.642 | 14352.642 | 14352.642–14352.642 | 17380.429 | 233168.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10310.235 | 10310.235 | 10310.235–10310.235 | 15378.662 | 83248.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11611.801 | 11611.801 | 11611.801–11611.801 | 16510.011 | 86432.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 10075.812 | 10332.058 | 10019.397–10396.120 | 11587.440 | 81712.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 10116.886 | 10132.158 | 10089.163–10135.976 | 16029.904 | 82912.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10137.136 | 10137.136 | 10137.136–10137.136 | 12285.216 | 81152.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10093.202 | 10093.202 | 10093.202–10093.202 | 10105.015 | 96640.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 25092.874 | 25092.874 | 25092.874–25092.874 | 26875.066 | 403984.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 21943.668 | 21943.668 | 21943.668–21943.668 | 29387.673 | 118000.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 22915.465 | 22915.465 | 22915.465–22915.465 | 27177.213 | 120576.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 21818.036 | 21888.514 | 21738.880–21906.134 | 36306.878 | 121424.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 21690.997 | 21715.488 | 21625.638–21721.610 | 26794.724 | 122368.000 |

## Data-derived comparisons

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.171 ms vs 16.068 ms (5.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.007 ms vs 16.337 ms (2.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
