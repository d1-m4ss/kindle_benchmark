# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `bookends_control`

Versions lock SHA-256: `2a1f0fb799d371b7a2c525012ecdec93621770e82f056c42d9da409a7e3575e3`
Reader flash setting: `unset`

Aggregated rows: 40; PASS=38; FAILED=0; UNSUPPORTED=2; DEPRECATED=0.

`Real 2692` names the complete corpus. Paging traverses its root with **505 visible entries (500 books + 5 folders)**; the remaining EPUBs are inside those folders. `Books/page` always reports the visible page size, not `2692 / page size`.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 17.103 | 29.849 | 10.965 | 33.140 | 17.890 | 30.949 | 11.514 | 32.737 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.595 | 30.316 | 12.488 | 31.821 | 16.291 | 29.319 | 9.980 | 32.070 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.476 | 14.390–14.537 | 3.998 | 102.597 |
| K_stock_bookends | 1 | 10 | 18.779 | 18.071–21.408 | 11.270 | 105.438 |

The observed median forced-GC heap difference in this control is **+4.302 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 56.927 | 44.962 | 83.705 | 43.349–90.892 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 29.998 | 27.544 | 41.733 | 27.366–44.949 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.683 | 28.353 | 33.544 | 27.305–46.624 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.890 | 13.269 | 30.949 | 11.514–32.737 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 55.400 | 31.001 | 81.844 | 29.931–102.706 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.514 | 33.970 | 53.704 | 33.932–55.606 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.925 | 18.134 | 42.395 | 17.941–45.922 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 17.103 | 15.608 | 29.849 | 10.965–33.140 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 58.382 | 46.502 | 67.453 | 44.601–82.618 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 102.597 | 56.236 | 121.422 | 54.243–174.269 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 3.998 | 3.697 | 5.552 | 3.606–14.619 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 56.549 | 50.087 | 76.767 | 40.200–98.776 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 36.131 | 25.105 | 67.915 | 24.442–75.709 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 28.895 | 28.189 | 34.533 | 28.058–50.006 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 16.291 | 11.587 | 29.319 | 9.980–32.070 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 48.130 | 34.464 | 80.614 | 32.434–82.725 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 36.800 | 32.894 | 53.446 | 32.426–53.850 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.521 | 18.261 | 38.178 | 16.464–44.172 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.595 | 13.974 | 30.316 | 12.488–31.821 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 65.533 | 51.229 | 79.774 | 47.438–79.905 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 105.438 | 61.683 | 129.753 | 60.002–176.908 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 11.270 | 4.650 | 15.140 | 4.535–16.202 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.744 | 232.744 | 232.744 | 232.744–232.744 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1757.510 | 1757.510 | 1757.510 | 1757.510–1757.510 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12618.659 | 12618.659 | 12618.659 | 12618.659–12618.659 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12632.898 | 12632.898 | 12632.898 | 12632.898–12632.898 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.705 | 244.705 | 244.705 | 244.705–244.705 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1709.540 | 1709.540 | 1709.540 | 1709.540–1709.540 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13419.115 | 13419.115 | 13419.115 | 13419.115–13419.115 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13488.799 | 13488.799 | 13488.799 | 13488.799–13488.799 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9130.715 | 9130.715 | 9130.715–9130.715 | 12193.352 | 83744.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14360.309 | 14360.309 | 14360.309–14360.309 | 31712.013 | 125120.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14823.678 | 14873.732 | 14735.012–14886.152 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14877.102 | 14877.102 | 14877.102–14877.102 | 18171.872 | 259936.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10252.845 | 10252.845 | 10252.845–10252.845 | 14798.490 | 83488.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14792.075 | 14792.075 | 14792.075–14792.075 | 23111.148 | 127680.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 19229.354 | 21538.955 | 18504.972–21921.913 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 23514.920 | 23514.920 | 23514.920–23514.920 | 27450.913 | 266384.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
