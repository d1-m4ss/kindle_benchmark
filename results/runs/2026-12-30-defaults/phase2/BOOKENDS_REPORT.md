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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.818 | 29.205 | 14.440 | 31.360 | 17.820 | 27.335 | 13.059 | 31.202 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.300 | 31.221 | 15.417 | 33.732 | 17.589 | 31.558 | 12.053 | 36.963 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 13.706 | 13.637–13.735 | 4.301 | 101.272 |
| K_stock_bookends | 1 | 10 | 18.822 | 17.991–21.262 | 10.324 | 108.886 |

The observed median forced-GC heap difference in this control is **+5.115 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 56.258 | 42.966 | 77.285 | 42.965–97.961 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 29.858 | 27.439 | 40.353 | 21.949–48.160 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.849 | 29.512 | 39.870 | 29.147–54.775 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.820 | 14.252 | 27.335 | 13.059–31.202 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 41.116 | 29.020 | 82.925 | 28.998–85.077 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.910 | 37.840 | 51.668 | 37.599–53.257 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.023 | 17.048 | 39.262 | 14.697–43.929 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.818 | 15.528 | 29.205 | 14.440–31.360 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 58.036 | 48.405 | 65.806 | 46.542–80.306 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 101.272 | 56.670 | 125.916 | 54.916–172.097 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 4.301 | 3.858 | 6.628 | 3.754–16.254 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 51.471 | 42.880 | 77.377 | 42.628–119.316 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 37.782 | 27.728 | 65.977 | 24.536–75.585 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.690 | 28.419 | 32.605 | 27.275–47.763 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.589 | 13.403 | 31.558 | 12.053–36.963 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 39.897 | 33.252 | 66.023 | 29.885–66.058 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.746 | 36.044 | 53.734 | 35.698–56.304 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 24.108 | 17.166 | 40.699 | 15.707–45.580 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.300 | 15.697 | 31.221 | 15.417–33.732 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 70.910 | 53.951 | 76.582 | 53.836–77.823 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 108.886 | 66.107 | 128.159 | 59.195–175.967 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 10.324 | 6.317 | 12.592 | 4.652–13.436 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 235.524 | 235.524 | 235.524 | 235.524–235.524 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1787.963 | 1787.963 | 1787.963 | 1787.963–1787.963 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12599.515 | 12599.515 | 12599.515 | 12599.515–12599.515 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12615.143 | 12615.143 | 12615.143 | 12615.143–12615.143 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.839 | 248.839 | 248.839 | 248.839–248.839 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1759.473 | 1759.473 | 1759.473 | 1759.473–1759.473 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13536.277 | 13536.277 | 13536.277 | 13536.277–13536.277 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13607.214 | 13607.214 | 13607.214 | 13607.214–13607.214 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9019.989 | 9019.989 | 9019.989–9019.989 | 11634.648 | 83904.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12851.317 | 12851.317 | 12851.317–12851.317 | 20353.396 | 132480.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14035.294 | 14063.016 | 13963.817–14064.907 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14119.841 | 14119.841 | 14119.841–14119.841 | 17379.052 | 268832.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10062.671 | 10062.671 | 10062.671–10062.671 | 14448.549 | 83280.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14542.003 | 14542.003 | 14542.003–14542.003 | 23156.075 | 129376.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 19273.311 | 21418.681 | 18423.255–21772.435 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 24230.403 | 24230.403 | 24230.403–24230.403 | 27167.963 | 253664.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
