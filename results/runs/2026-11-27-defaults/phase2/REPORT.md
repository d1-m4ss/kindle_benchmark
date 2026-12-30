# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase2`

Versions lock SHA-256: `968e960ad97765727b269df551a38c8fd06bcf9cb9c033effba3627227e6be82`
Reader flash setting: `unset`

Aggregated rows: 97; PASS=93; FAILED=0; UNSUPPORTED=4; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R0_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.305 | 25.472 | 12.044 | 26.104 | 15.736 | 26.206 | 9.097 | 27.522 |
| R1_bookshelf | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 17.160 | 25.534 | 13.776 | 28.544 | 15.855 | 26.468 | 11.163 | 27.749 |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| R1_bookshelf | warm | real_2692 | 2692 | on | 84 | 33.000 | 1/1 | 0/30 | — | — | — | — | 82.642 | 86.434 | 79.514 | 108.028 |
| R1_bookshelf | warm | real_2692 | 2692 | off | 84 | 33.000 | 1/1 | 0/30 | — | — | — | — | 16.118 | 16.567 | 6.615 | 19.755 |

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| R0_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_sequential_paging_anim_off | UNSUPPORTED | — |
| R1_bookshelf | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## Comparative Findings

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.736 ms vs 15.855 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.305 ms vs 17.160 ms (5.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| R0_stock | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 34.409 | 34.409 | 34.409 | 34.409–34.409 |
| R0_stock | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 37.331 | 37.331 | 37.331 | 37.331–37.331 |
| R0_stock | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 30.723 | 30.462 | 31.821 | 30.397–32.096 |
| R0_stock | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 30.437 | 27.496 | 31.731 | 26.761–32.054 |
| R0_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 60.200 | 55.102 | 81.680 | 54.152–87.919 |
| R0_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.187 | 29.723 | 39.198 | 27.227–46.966 |
| R0_stock | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.663 | 16.638 | 16.674 | 16.616–16.682 |
| R0_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 30.816 | 27.930 | 43.102 | 27.597–47.184 |
| R0_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.736 | 11.368 | 26.206 | 9.097–27.522 |
| R0_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 31.431 | 29.405 | 38.187 | 28.222–42.908 |
| R0_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 35.404 | 32.934 | 39.964 | 32.769–50.806 |
| R0_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.052 | 18.708 | 38.233 | 13.185–40.837 |
| R0_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.305 | 13.455 | 25.472 | 12.044–26.104 |
| R0_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.724 | 47.539 | 70.951 | 46.308–86.923 |
| R0_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 109.691 | 59.624 | 125.889 | 55.478–182.839 |
| R0_stock | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.669 | 16.641 | 16.699 | 16.560–16.708 |
| R0_stock | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 606.290 | 606.290 | 606.290 | 606.290–606.290 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 33.588 | 33.588 | 33.588 | 33.588–33.588 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 36.735 | 36.735 | 36.735 | 36.735–36.735 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 28.661 | 28.594 | 29.637 | 28.577–29.881 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 30.900 | 29.796 | 32.402 | 29.520–32.777 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging | PASS | 30 | 82.642 | 81.469 | 86.434 | 79.514–108.028 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.118 | 15.162 | 16.567 | 6.615–19.755 |
| R1_bookshelf | warm | real_2692 | 2692 | bookshelf_first_render | PASS | 10 | 35.123 | 31.902 | 65.505 | 31.695–103.382 |
| R1_bookshelf | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 59.194 | 50.561 | 79.327 | 47.443–110.431 |
| R1_bookshelf | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.751 | 26.515 | 47.152 | 24.721–95.986 |
| R1_bookshelf | warm | real_2692 | 2692 | close_bookshelf | PASS | 10 | 8.814 | 7.901 | 14.146 | 6.798–15.191 |
| R1_bookshelf | warm | real_2692 | 2692 | close_quick_settings | PASS | 10 | 16.657 | 16.639 | 16.692 | 16.597–16.708 |
| R1_bookshelf | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 30.386 | 29.392 | 39.460 | 28.510–41.129 |
| R1_bookshelf | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.855 | 13.283 | 26.468 | 11.163–27.749 |
| R1_bookshelf | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 30.047 | 28.832 | 40.856 | 28.773–44.078 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.965 | 37.097 | 52.297 | 34.698–52.574 |
| R1_bookshelf | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.641 | 16.326 | 38.049 | 16.035–42.041 |
| R1_bookshelf | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 17.160 | 15.348 | 25.534 | 13.776–28.544 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book | PASS | 10 | 117.606 | 76.467 | 123.591 | 75.758–125.056 |
| R1_bookshelf | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 114.332 | 76.552 | 143.787 | 68.593–195.816 |
| R1_bookshelf | warm | real_2692 | 2692 | open_bookshelf | PASS | 10 | 36.902 | 32.309 | 41.864 | 30.544–51.450 |
| R1_bookshelf | warm | real_2692 | 2692 | open_quick_settings | PASS | 10 | 16.656 | 16.636 | 16.762 | 16.606–17.593 |
| R1_bookshelf | warm | real_2692 | 2692 | repeated_nav | PASS | 1 | 868.754 | 868.754 | 868.754 | 868.754–868.754 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | home_to_library | PASS | 1 | 35.695 | 35.695 | 35.695 | 35.695–35.695 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | library_first_render | PASS | 1 | 36.157 | 36.157 | 36.157 | 36.157–36.157 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | home_to_library | PASS | 3 | 27.089 | 26.695 | 33.599 | 26.596–35.226 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | library_first_render | PASS | 3 | 26.330 | 25.827 | 26.342 | 25.701–26.345 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 393.627 | 393.627 | 393.627 | 393.627–393.627 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 473.591 | 473.591 | 473.591 | 473.591–473.591 |
| R0_stock | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 494.369 | 494.369 | 494.369 | 494.369–494.369 |
| R0_stock | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 607.100 | 607.100 | 607.100 | 607.100–607.100 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 225.258 | 220.956 | 261.844 | 219.881–270.991 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 289.268 | 287.983 | 330.405 | 287.662–340.690 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 296.181 | 294.984 | 337.409 | 294.684–347.715 |
| R0_stock | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 306.496 | 305.238 | 348.053 | 304.923–358.442 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 227.351 | 227.351 | 227.351 | 227.351–227.351 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1404.131 | 1404.131 | 1404.131 | 1404.131–1404.131 |
| R0_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 10656.796 | 10656.796 | 10656.796 | 10656.796–10656.796 |
| R0_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 10687.923 | 10687.923 | 10687.923 | 10687.923–10687.923 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 282.321 | 282.321 | 282.321 | 282.321–282.321 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 361.684 | 361.684 | 361.684 | 361.684–361.684 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 370.225 | 370.225 | 370.225 | 370.225–370.225 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 443.947 | 443.947 | 443.947 | 443.947–443.947 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 231.958 | 231.804 | 253.369 | 231.765–258.722 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 299.122 | 296.144 | 320.646 | 295.399–326.026 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 306.563 | 303.305 | 327.867 | 302.490–333.193 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 317.374 | 313.993 | 338.628 | 313.148–343.941 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 227.875 | 227.875 | 227.875 | 227.875–227.875 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1416.716 | 1416.716 | 1416.716 | 1416.716–1416.716 |
| R1_bookshelf | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 18055.267 | 18055.267 | 18055.267 | 18055.267–18055.267 |
| R1_bookshelf | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 18102.891 | 18102.891 | 18102.891 | 18102.891–18102.891 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 657.653 | 657.653 | 657.653 | 657.653–657.653 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 745.770 | 745.770 | 745.770 | 745.770–745.770 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 761.620 | 761.620 | 761.620 | 761.620–761.620 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 788.821 | 788.821 | 788.821 | 788.821–788.821 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 3 | 409.369 | 400.793 | 416.307 | 398.649–418.042 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 3 | 484.278 | 468.698 | 486.240 | 464.803–486.731 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:complete_marker_ms | PASS | 3 | 498.004 | 479.961 | 502.524 | 475.450–503.653 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 3 | 520.451 | 496.132 | 2026.263 | 490.052–2402.716 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| R0_stock | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9159.669 | 9159.669 | 9159.669–9159.669 | 11884.664 | 87344.000 |
| R0_stock | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 10351.794 | 10351.794 | 10351.794–10351.794 | 15066.324 | 87664.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9301.384 | 9388.146 | 9171.642–9409.837 | 14962.378 | 84176.000 |
| R0_stock | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9347.532 | 9393.726 | 9126.946–9405.274 | 15261.915 | 85456.000 |
| R0_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9513.052 | 9513.052 | 9513.052–9513.052 | 12899.906 | 85408.000 |
| R0_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9455.091 | 9455.091 | 9455.091–9455.091 | 12795.451 | 107920.000 |
| R0_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14413.017 | 14413.017 | 14413.017–14413.017 | 18589.486 | 239664.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10154.715 | 10154.715 | 10154.715–10154.715 | 15314.420 | 87488.000 |
| R1_bookshelf | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 11280.328 | 11280.328 | 11280.328–11280.328 | 15999.297 | 88160.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 9879.346 | 9962.683 | 9872.127–9983.518 | 11066.212 | 86752.000 |
| R1_bookshelf | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 9921.811 | 9980.795 | 9906.365–9995.541 | 15852.850 | 87616.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9826.342 | 9826.342 | 9826.342–9826.342 | 15743.374 | 86192.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 9885.674 | 9885.674 | 9885.674–9885.674 | 13240.892 | 102432.000 |
| R1_bookshelf | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 22345.396 | 22345.396 | 22345.396–22345.396 | 23891.973 | 351776.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 18997.845 | 18997.845 | 18997.845–18997.845 | 26824.924 | 118848.000 |
| R1_bookshelf_start | real_first_run | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 19932.060 | 19932.060 | 19932.060–19932.060 | 24149.963 | 121520.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_init_idle | PASS | 3 | 3 | 18893.061 | 18910.182 | 18880.580–18914.463 | 26416.542 | 113648.000 |
| R1_bookshelf_start | real_steady_cold | real_2692 | 2692 | post_library_render_idle | PASS | 3 | 3 | 18788.006 | 18790.362 | 18733.475–18790.951 | 23852.861 | 115712.000 |

## Data-derived comparisons

- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_cached_paging` (warm, real_2692, 2692 books): 15.736 ms vs 15.855 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `R0_stock` has a lower descriptive median than `R1_bookshelf` for `library_sequential_paging` (warm, real_2692, 2692 books): 16.305 ms vs 17.160 ms (5.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
