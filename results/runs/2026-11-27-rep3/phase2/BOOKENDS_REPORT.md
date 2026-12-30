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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.969 | 34.757 | 13.405 | 38.177 | 20.572 | 35.582 | 12.180 | 104.849 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.346 | 34.071 | 10.132 | 35.988 | 18.341 | 33.010 | 12.741 | 35.512 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 15.709 | 15.067–16.083 | 3.896 | 112.608 |
| K_stock_bookends | 1 | 10 | 17.387 | 16.697–20.832 | 8.319 | 121.072 |

The observed median forced-GC heap difference in this control is **+1.678 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 79.267 | 64.972 | 100.179 | 56.958–109.227 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 25.498 | 24.442 | 30.420 | 23.945–33.624 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 51.277 | 35.276 | 96.936 | 33.696–116.750 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 20.572 | 13.045 | 35.582 | 12.180–104.849 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 37.750 | 34.180 | 51.704 | 32.740–66.583 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 51.727 | 48.253 | 86.602 | 47.527–89.768 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 29.546 | 21.184 | 48.232 | 18.645–49.473 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.969 | 16.439 | 34.757 | 13.405–38.177 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 61.343 | 54.886 | 77.412 | 51.695–88.331 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 112.608 | 74.177 | 129.596 | 65.043–182.834 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 3.896 | 3.483 | 5.969 | 3.393–11.955 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 64.302 | 47.343 | 81.779 | 43.836–85.076 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 34.018 | 26.873 | 70.327 | 25.363–71.103 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 32.003 | 31.121 | 35.511 | 30.626–54.626 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.341 | 13.546 | 33.010 | 12.741–35.512 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 42.767 | 31.682 | 67.379 | 30.777–79.028 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 43.389 | 39.676 | 60.305 | 39.211–61.730 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.770 | 17.948 | 27.036 | 17.512–44.670 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.346 | 15.696 | 34.071 | 10.132–35.988 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 63.946 | 56.629 | 82.874 | 53.512–87.009 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 121.072 | 66.757 | 135.388 | 64.410–189.097 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 8.319 | 5.054 | 9.717 | 4.968–10.664 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 567.601 | 567.601 | 567.601 | 567.601–567.601 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2549.418 | 2549.418 | 2549.418 | 2549.418–2549.418 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14751.660 | 14751.660 | 14751.660 | 14751.660–14751.660 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14768.212 | 14768.212 | 14768.212 | 14768.212–14768.212 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 262.341 | 262.341 | 262.341 | 262.341–262.341 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1896.044 | 1896.044 | 1896.044 | 1896.044–1896.044 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14426.789 | 14426.789 | 14426.789 | 14426.789–14426.789 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14498.504 | 14498.504 | 14498.504 | 14498.504–14498.504 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9135.540 | 9135.540 | 9135.540–9135.540 | 12136.132 | 86768.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13697.747 | 13697.747 | 13697.747–13697.747 | 17458.946 | 130352.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 16085.620 | 16395.512 | 15428.989–16468.630 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 15813.685 | 15813.685 | 15813.685–15813.685 | 18519.338 | 261024.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10027.470 | 10027.470 | 10027.470–10027.470 | 13488.881 | 87360.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13810.993 | 13810.993 | 13810.993–13810.993 | 20518.226 | 143616.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 17804.187 | 20552.431 | 17097.629–21331.492 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21534.186 | 21534.186 | 21534.186–21534.186 | 25602.403 | 264720.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
