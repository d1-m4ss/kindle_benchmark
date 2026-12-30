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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.455 | 28.498 | 14.628 | 32.388 | 16.791 | 29.440 | 12.369 | 34.189 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.584 | 28.715 | 13.931 | 31.720 | 16.688 | 28.699 | 10.097 | 30.914 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.454 | 14.423–14.486 | 4.134 | 97.646 |
| K_stock_bookends | 1 | 10 | 18.593 | 18.008–21.286 | 11.044 | 107.017 |

The observed median forced-GC heap difference in this control is **+4.139 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.314 | 46.104 | 84.558 | 43.730–97.919 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 30.399 | 27.744 | 41.373 | 26.189–47.325 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.343 | 28.117 | 33.967 | 28.035–47.667 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.791 | 12.757 | 29.440 | 12.369–34.189 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 42.397 | 32.475 | 83.502 | 29.584–90.671 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.608 | 36.573 | 51.517 | 35.878–52.974 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.913 | 18.840 | 41.475 | 16.183–44.646 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.455 | 15.125 | 28.498 | 14.628–32.388 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 57.258 | 50.407 | 67.070 | 46.576–81.109 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 97.646 | 54.788 | 118.951 | 51.958–171.250 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 4.134 | 3.994 | 5.981 | 3.634–14.319 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 66.554 | 55.631 | 78.002 | 52.882–96.777 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 34.510 | 26.430 | 51.934 | 25.698–65.749 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.687 | 29.032 | 32.231 | 28.912–46.064 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.688 | 12.309 | 28.699 | 10.097–30.914 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 44.872 | 32.352 | 85.261 | 29.555–89.014 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.894 | 35.207 | 53.708 | 31.232–54.571 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.940 | 15.922 | 38.550 | 15.720–45.425 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.584 | 14.362 | 28.715 | 13.931–31.720 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 64.311 | 56.090 | 80.285 | 54.150–80.811 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 107.017 | 60.154 | 128.997 | 59.537–177.356 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 11.044 | 5.204 | 12.976 | 5.158–16.068 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 250.874 | 250.874 | 250.874 | 250.874–250.874 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1726.326 | 1726.326 | 1726.326 | 1726.326–1726.326 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12451.127 | 12451.127 | 12451.127 | 12451.127–12451.127 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12465.629 | 12465.629 | 12465.629 | 12465.629–12465.629 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 245.555 | 245.555 | 245.555 | 245.555–245.555 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1724.366 | 1724.366 | 1724.366 | 1724.366–1724.366 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13516.700 | 13516.700 | 13516.700 | 13516.700–13516.700 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13566.957 | 13566.957 | 13566.957 | 13566.957–13566.957 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9367.876 | 9367.876 | 9367.876–9367.876 | 10303.616 | 85312.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13921.646 | 13921.646 | 13921.646–13921.646 | 21544.812 | 127152.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14801.247 | 14822.621 | 14769.470–14833.474 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14886.032 | 14886.032 | 14886.032–14886.032 | 18090.119 | 268080.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10151.401 | 10151.401 | 10151.401–10151.401 | 14332.600 | 83472.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14619.187 | 14619.187 | 14619.187–14619.187 | 23129.471 | 127552.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 19039.649 | 21415.921 | 18439.782–21796.763 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 23618.423 | 23618.423 | 23618.423–23618.423 | 27164.027 | 268544.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
