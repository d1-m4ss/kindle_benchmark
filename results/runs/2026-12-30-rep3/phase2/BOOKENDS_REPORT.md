# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `bookends_control`

Versions lock SHA-256: `6defcf2b154f3192c3561219713e96d69ee70df6e1c6a6ff39ca4f62f9f0f406`
Reader flash setting: `unset`

Aggregated rows: 40; PASS=38; FAILED=0; UNSUPPORTED=2; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 15.945 | 28.026 | 13.168 | 29.834 | 16.366 | 29.334 | 10.066 | 30.772 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.582 | 28.181 | 11.107 | 32.346 | 17.048 | 30.919 | 12.275 | 31.415 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.438 | 14.302–14.531 | 3.880 | 97.340 |
| K_stock_bookends | 1 | 10 | 18.525 | 18.066–21.374 | 10.909 | 109.675 |

The observed median forced-GC heap difference in this control is **+4.086 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 57.727 | 43.196 | 77.239 | 39.168–87.607 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.007 | 27.730 | 41.829 | 27.109–49.310 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 30.250 | 28.438 | 33.819 | 27.141–46.576 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.366 | 11.784 | 29.334 | 10.066–30.772 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 46.388 | 35.090 | 87.198 | 31.947–95.090 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.502 | 32.731 | 51.599 | 32.669–52.341 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.157 | 16.916 | 38.619 | 15.374–43.146 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 15.945 | 14.176 | 28.026 | 13.168–29.834 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 61.386 | 50.065 | 66.223 | 48.072–80.727 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 97.340 | 52.930 | 118.555 | 51.707–168.321 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 3.880 | 3.781 | 5.405 | 3.646–14.007 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 60.035 | 47.697 | 78.103 | 44.701–88.593 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 34.322 | 25.495 | 55.432 | 24.669–65.804 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.777 | 29.211 | 32.582 | 28.675–47.077 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.048 | 14.249 | 30.919 | 12.275–31.415 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 47.681 | 34.903 | 83.963 | 32.429–87.791 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.638 | 36.899 | 53.639 | 35.881–56.706 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.058 | 17.505 | 41.505 | 15.717–44.411 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.582 | 14.789 | 28.181 | 11.107–32.346 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 72.651 | 53.766 | 76.444 | 45.373–79.470 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 109.675 | 63.109 | 128.908 | 59.719–180.028 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 10.909 | 4.958 | 13.188 | 4.777–14.523 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 253.118 | 253.118 | 253.118 | 253.118–253.118 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1774.368 | 1774.368 | 1774.368 | 1774.368–1774.368 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12435.800 | 12435.800 | 12435.800 | 12435.800–12435.800 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12450.552 | 12450.552 | 12450.552 | 12450.552–12450.552 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.671 | 248.671 | 248.671 | 248.671–248.671 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1763.235 | 1763.235 | 1763.235 | 1763.235–1763.235 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13591.280 | 13591.280 | 13591.280 | 13591.280–13591.280 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13661.228 | 13661.228 | 13661.228 | 13661.228–13661.228 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9274.466 | 9274.466 | 9274.466–9274.466 | 10127.793 | 85312.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13069.415 | 13069.415 | 13069.415–13069.415 | 25592.440 | 130368.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14784.944 | 14820.625 | 14645.161–14879.259 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14786.771 | 14786.771 | 14786.771–14786.771 | 18172.762 | 268352.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10081.815 | 10081.815 | 10081.815–10081.815 | 12426.998 | 85920.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13967.823 | 13967.823 | 13967.823–13967.823 | 26458.706 | 126064.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 18969.414 | 21498.260 | 18499.423–21887.110 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 23817.095 | 23817.095 | 23817.095–23817.095 | 27640.047 | 267056.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
