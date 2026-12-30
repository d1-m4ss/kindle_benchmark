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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.937 | 35.299 | 12.459 | 36.647 | 19.393 | 33.352 | 12.120 | 38.391 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.629 | 34.240 | 15.901 | 38.438 | 19.812 | 32.878 | 12.782 | 38.683 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.459 | 14.394–14.524 | 12.874 | 118.192 |
| K_stock_bookends | 1 | 10 | 17.387 | 16.720–20.358 | 5.791 | 127.928 |

The observed median forced-GC heap difference in this control is **+2.928 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 65.085 | 52.100 | 75.483 | 50.614–80.294 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 38.531 | 30.736 | 50.784 | 30.241–57.314 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 33.683 | 32.852 | 60.426 | 32.746–109.315 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 19.393 | 15.115 | 33.352 | 12.120–38.391 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 41.104 | 32.550 | 63.052 | 31.572–66.086 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 43.251 | 40.784 | 61.250 | 38.192–62.325 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.395 | 17.687 | 26.327 | 16.978–26.382 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.937 | 17.171 | 35.299 | 12.459–36.647 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 69.312 | 53.384 | 75.700 | 53.247–78.690 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 118.192 | 61.092 | 134.608 | 60.178–185.903 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 12.874 | 9.066 | 15.308 | 4.346–15.532 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 66.158 | 50.055 | 76.808 | 49.886–83.117 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 36.921 | 28.053 | 70.577 | 25.411–75.356 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 34.145 | 32.101 | 58.296 | 31.739–112.205 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 19.812 | 13.353 | 32.878 | 12.782–38.683 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 41.385 | 32.015 | 56.336 | 31.036–57.552 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 42.712 | 41.020 | 62.914 | 39.079–63.005 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.519 | 20.054 | 27.116 | 16.937–27.950 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.629 | 17.134 | 34.240 | 15.901–38.438 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 67.644 | 63.149 | 76.579 | 55.800–91.111 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 127.928 | 85.139 | 147.998 | 74.757–195.781 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 5.791 | 5.182 | 8.869 | 5.033–11.977 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 466.663 | 466.663 | 466.663 | 466.663–466.663 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2209.924 | 2209.924 | 2209.924 | 2209.924–2209.924 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14151.781 | 14151.781 | 14151.781 | 14151.781–14151.781 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14170.133 | 14170.133 | 14170.133 | 14170.133–14170.133 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 281.697 | 281.697 | 281.697 | 281.697–281.697 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1935.380 | 1935.380 | 1935.380 | 1935.380–1935.380 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14961.359 | 14961.359 | 14961.359 | 14961.359–14961.359 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 15038.812 | 15038.812 | 15038.812 | 15038.812–15038.812 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9129.060 | 9129.060 | 9129.060–9129.060 | 11937.296 | 88848.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14377.864 | 14377.864 | 14377.864–14377.864 | 24200.846 | 133856.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14806.167 | 14848.185 | 14739.052–14872.235 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14883.731 | 14883.731 | 14883.731–14883.731 | 18158.142 | 280016.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10081.376 | 10081.376 | 10081.376–10081.376 | 14238.442 | 86832.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13837.438 | 13837.438 | 13837.438–13837.438 | 20537.582 | 143104.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 17804.013 | 20538.144 | 17121.586–20846.796 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21484.986 | 21484.986 | 21484.986–21484.986 | 25481.477 | 288736.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
