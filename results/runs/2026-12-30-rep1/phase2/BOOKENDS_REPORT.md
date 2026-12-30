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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.838 | 27.395 | 14.203 | 29.890 | 15.959 | 29.951 | 11.646 | 31.086 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 17.436 | 30.282 | 15.178 | 33.409 | 17.237 | 30.194 | 10.641 | 32.235 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.362 | 14.321–14.413 | 4.263 | 100.113 |
| K_stock_bookends | 1 | 10 | 18.454 | 17.560–21.280 | 11.023 | 107.714 |

The observed median forced-GC heap difference in this control is **+4.093 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 53.220 | 43.476 | 74.038 | 43.303–95.808 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 31.469 | 28.784 | 41.908 | 28.164–43.923 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.159 | 28.097 | 42.728 | 27.873–43.265 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 15.959 | 12.255 | 29.951 | 11.646–31.086 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 41.078 | 29.300 | 80.928 | 29.101–82.694 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.742 | 35.530 | 52.724 | 34.046–53.912 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.534 | 17.335 | 40.435 | 15.989–44.592 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.838 | 15.527 | 27.395 | 14.203–29.890 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 57.937 | 49.034 | 67.454 | 47.343–81.864 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 100.113 | 54.736 | 119.337 | 53.777–171.189 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 4.263 | 3.879 | 14.455 | 3.812–15.991 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.310 | 48.002 | 86.969 | 44.749–92.038 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 35.105 | 25.829 | 56.769 | 25.579–76.571 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.684 | 28.241 | 32.849 | 27.653–48.361 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.237 | 13.891 | 30.194 | 10.641–32.235 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 46.395 | 35.644 | 83.672 | 29.594–92.347 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 37.541 | 34.964 | 53.976 | 32.949–54.110 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 23.843 | 16.904 | 37.866 | 15.684–44.706 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 17.436 | 15.868 | 30.282 | 15.178–33.409 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 62.435 | 55.421 | 78.289 | 55.329–80.106 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 107.714 | 63.658 | 129.224 | 62.531–177.370 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 11.023 | 4.774 | 13.652 | 4.714–13.854 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 236.831 | 236.831 | 236.831 | 236.831–236.831 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1619.811 | 1619.811 | 1619.811 | 1619.811–1619.811 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12342.642 | 12342.642 | 12342.642 | 12342.642–12342.642 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12357.232 | 12357.232 | 12357.232 | 12357.232–12357.232 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 245.333 | 245.333 | 245.333 | 245.333–245.333 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1773.227 | 1773.227 | 1773.227 | 1773.227–1773.227 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13622.371 | 13622.371 | 13622.371 | 13622.371–13622.371 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13693.058 | 13693.058 | 13693.058 | 13693.058–13693.058 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9011.411 | 9011.411 | 9011.411–9011.411 | 12024.520 | 83472.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 12833.556 | 12833.556 | 12833.556–12833.556 | 28605.856 | 126352.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14706.212 | 14750.903 | 14664.981–14758.665 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14855.532 | 14855.532 | 14855.532–14855.532 | 18034.317 | 246368.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10147.593 | 10147.593 | 10147.593–10147.593 | 14410.788 | 83808.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13957.644 | 13957.644 | 13957.644–13957.644 | 23465.425 | 127408.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 18897.230 | 21435.491 | 17981.582–21790.626 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 23258.887 | 23258.887 | 23258.887–23258.887 | 27281.015 | 268480.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
