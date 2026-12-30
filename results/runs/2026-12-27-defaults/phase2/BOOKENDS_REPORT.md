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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.930 | 28.803 | 14.608 | 30.436 | 18.576 | 28.802 | 10.949 | 30.328 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.760 | 28.384 | 11.291 | 30.344 | 17.455 | 31.131 | 11.780 | 33.675 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.737 | 13.771–15.282 | 7.348 | 95.742 |
| K_stock_bookends | 1 | 10 | 18.772 | 18.210–21.545 | 11.064 | 106.093 |

The observed median forced-GC heap difference in this control is **+4.036 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 53.995 | 45.769 | 75.792 | 44.607–101.905 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 22.630 | 20.056 | 28.839 | 17.876–35.188 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.932 | 27.542 | 33.963 | 27.521–47.084 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.576 | 12.867 | 28.802 | 10.949–30.328 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 49.386 | 31.664 | 82.734 | 29.423–82.769 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.588 | 34.830 | 51.798 | 34.094–54.832 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.327 | 17.187 | 40.697 | 16.164–46.345 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.930 | 15.842 | 28.803 | 14.608–30.436 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 46.023 | 40.834 | 64.313 | 31.911–77.878 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 95.742 | 52.862 | 121.177 | 51.364–170.442 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 7.348 | 5.017 | 7.825 | 3.237–7.977 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 56.316 | 44.325 | 86.439 | 42.863–100.397 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 35.703 | 25.674 | 66.031 | 23.548–74.017 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 28.854 | 27.854 | 32.162 | 27.075–46.308 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.455 | 13.851 | 31.131 | 11.780–33.675 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 46.038 | 33.220 | 90.386 | 28.332–99.336 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.042 | 35.681 | 52.788 | 32.923–53.343 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.512 | 16.918 | 41.493 | 16.241–44.394 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.760 | 15.132 | 28.384 | 11.291–30.344 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.261 | 57.154 | 78.783 | 56.745–78.806 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 106.093 | 62.355 | 132.314 | 57.194–176.176 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 11.064 | 4.859 | 13.594 | 4.483–15.446 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 249.027 | 249.027 | 249.027 | 249.027–249.027 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1756.906 | 1756.906 | 1756.906 | 1756.906–1756.906 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12106.264 | 12106.264 | 12106.264 | 12106.264–12106.264 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12119.980 | 12119.980 | 12119.980 | 12119.980–12119.980 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 241.536 | 241.536 | 241.536 | 241.536–241.536 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1725.058 | 1725.058 | 1725.058 | 1725.058–1725.058 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13514.118 | 13514.118 | 13514.118 | 13514.118–13514.118 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13564.402 | 13564.402 | 13564.402 | 13564.402–13564.402 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9433.289 | 9433.289 | 9433.289–9433.289 | 12606.130 | 83392.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12491.301 | 12491.301 | 12491.301–12491.301 | 24870.586 | 130240.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 15090.201 | 15531.472 | 14101.676–15648.570 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15006.816 | 15006.816 | 15006.816–15006.816 | 15020.484 | 263856.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10311.056 | 10311.056 | 10311.056–10311.056 | 14862.479 | 83232.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14763.646 | 14763.646 | 14763.646–14763.646 | 31212.581 | 126032.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 19222.694 | 21645.834 | 18647.358–22061.948 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 23910.280 | 23910.280 | 23910.280–23910.280 | 27379.823 | 266832.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
