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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 17.273 | 29.684 | 14.332 | 33.140 | 17.174 | 30.799 | 11.188 | 32.419 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.877 | 29.360 | 14.387 | 31.326 | 17.326 | 30.809 | 11.237 | 32.319 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 15.172 | 15.110–15.243 | 4.014 | 100.347 |
| K_stock_bookends | 1 | 10 | 18.906 | 18.046–21.374 | 11.162 | 105.424 |

The observed median forced-GC heap difference in this control is **+3.734 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 57.846 | 44.016 | 74.910 | 42.904–89.458 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.059 | 27.773 | 42.183 | 27.567–48.861 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 32.319 | 28.360 | 40.718 | 27.929–48.546 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.174 | 13.412 | 30.799 | 11.188–32.419 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 57.702 | 30.381 | 93.019 | 27.131–102.728 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.264 | 37.282 | 54.302 | 35.893–54.931 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.688 | 16.526 | 43.442 | 14.735–44.056 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 17.273 | 14.919 | 29.684 | 14.332–33.140 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 59.910 | 49.096 | 68.680 | 44.620–83.150 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 100.347 | 59.762 | 119.491 | 58.741–170.304 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 4.014 | 3.676 | 14.162 | 3.656–15.490 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 67.209 | 57.352 | 81.202 | 56.699–94.151 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 32.245 | 22.902 | 51.192 | 19.863–62.023 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.201 | 28.034 | 33.997 | 27.764–49.445 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.326 | 12.615 | 30.809 | 11.237–32.319 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 46.946 | 36.134 | 82.808 | 33.024–83.536 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.952 | 34.489 | 52.067 | 32.159–52.821 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.267 | 19.123 | 39.908 | 15.447–43.170 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.877 | 14.971 | 29.360 | 14.387–31.326 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 64.459 | 56.679 | 84.623 | 46.155–87.724 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 105.424 | 61.083 | 129.271 | 60.414–180.174 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 11.162 | 4.044 | 15.389 | 3.733–15.638 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 233.094 | 233.094 | 233.094 | 233.094–233.094 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1814.846 | 1814.846 | 1814.846 | 1814.846–1814.846 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12689.089 | 12689.089 | 12689.089 | 12689.089–12689.089 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12703.485 | 12703.485 | 12703.485 | 12703.485–12703.485 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 243.249 | 243.249 | 243.249 | 243.249–243.249 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1755.210 | 1755.210 | 1755.210 | 1755.210–1755.210 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13475.991 | 13475.991 | 13475.991 | 13475.991–13475.991 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13549.738 | 13549.738 | 13549.738 | 13549.738–13549.738 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9215.887 | 9215.887 | 9215.887–9215.887 | 12241.111 | 83808.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 16615.059 | 16615.059 | 16615.059–16615.059 | 29974.239 | 133776.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 15536.387 | 15563.491 | 15472.961–15608.730 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15610.801 | 15610.801 | 15610.801–15610.801 | 18885.984 | 265344.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10150.931 | 10150.931 | 10150.931–10150.931 | 14410.058 | 83872.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13960.185 | 13960.185 | 13960.185–13960.185 | 26331.902 | 126128.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 19360.008 | 21558.573 | 18479.167–21887.042 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 25052.348 | 25052.348 | 25052.348–25052.348 | 28506.232 | 266720.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
