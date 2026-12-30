# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `bookends_control`

Versions lock SHA-256: `968e960ad97765727b269df551a38c8fd06bcf9cb9c033effba3627227e6be82`
Reader flash setting: `unset`

Aggregated rows: 40; PASS=38; FAILED=0; UNSUPPORTED=2; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 19.668 | 34.164 | 12.801 | 38.462 | 18.668 | 35.442 | 13.046 | 39.526 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.596 | 32.956 | 12.845 | 46.675 | 18.192 | 33.433 | 11.085 | 35.682 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 13.851 | 13.700–13.963 | 14.870 | 122.404 |
| K_stock_bookends | 1 | 10 | 17.491 | 16.857–20.810 | 8.492 | 119.559 |

The observed median forced-GC heap difference in this control is **+3.639 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 64.641 | 51.592 | 78.739 | 50.895–81.376 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 35.245 | 30.889 | 47.768 | 30.301–54.227 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 43.287 | 34.023 | 78.195 | 32.350–95.394 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.668 | 13.732 | 35.442 | 13.046–39.526 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 35.672 | 32.513 | 53.548 | 30.760–82.666 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 42.364 | 39.997 | 60.562 | 39.708–62.863 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.956 | 19.290 | 27.806 | 18.473–27.876 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 19.668 | 17.050 | 34.164 | 12.801–38.462 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 66.739 | 57.559 | 75.254 | 44.178–80.310 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 122.404 | 75.207 | 137.135 | 64.754–195.676 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 14.870 | 11.025 | 16.144 | 10.841–16.300 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 64.483 | 47.633 | 78.561 | 47.629–87.619 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 35.785 | 28.833 | 60.223 | 26.835–69.712 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 32.453 | 31.126 | 50.930 | 30.425–56.497 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.192 | 12.305 | 33.433 | 11.085–35.682 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 41.078 | 32.650 | 82.743 | 32.010–82.767 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 41.439 | 40.323 | 59.484 | 39.467–60.056 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.597 | 17.954 | 41.961 | 17.896–46.342 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.596 | 16.159 | 32.956 | 12.845–46.675 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 65.293 | 56.297 | 78.340 | 53.530–85.774 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 119.559 | 78.824 | 146.617 | 63.739–185.592 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 8.492 | 4.896 | 10.539 | 4.754–13.845 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 469.121 | 469.121 | 469.121 | 469.121–469.121 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2290.440 | 2290.440 | 2290.440 | 2290.440–2290.440 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14279.071 | 14279.071 | 14279.071 | 14279.071–14279.071 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14296.272 | 14296.272 | 14296.272 | 14296.272–14296.272 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 268.394 | 268.394 | 268.394 | 268.394–268.394 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1869.579 | 1869.579 | 1869.579 | 1869.579–1869.579 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14613.595 | 14613.595 | 14613.595 | 14613.595–14613.595 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14695.445 | 14695.445 | 14695.445 | 14695.445–14695.445 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9399.560 | 9399.560 | 9399.560–9399.560 | 12515.030 | 88336.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13213.767 | 13213.767 | 13213.767–13213.767 | 19961.730 | 131568.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14183.521 | 14284.370 | 14028.521–14298.345 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14259.403 | 14259.403 | 14259.403–14259.403 | 17630.914 | 281296.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10091.536 | 10091.536 | 10091.536–10091.536 | 14307.445 | 86576.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13877.724 | 13877.724 | 13877.724–13877.724 | 21519.594 | 136016.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 17910.287 | 20690.068 | 17261.090–21309.730 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21192.798 | 21192.798 | 21192.798–21192.798 | 25056.915 | 288464.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
