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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 16.535 | 28.105 | 15.126 | 29.737 | 17.655 | 28.516 | 10.312 | 32.825 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 13.608 | 32.027 | 9.184 | 33.369 | 14.141 | 29.686 | 6.833 | 33.430 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 13.749 | 13.690–13.822 | 4.114 | 104.016 |
| K_stock_bookends | 1 | 10 | 20.305 | 19.330–22.985 | 11.213 | 106.576 |

The observed median forced-GC heap difference in this control is **+6.556 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 55.623 | 47.267 | 82.283 | 43.986–106.981 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 30.204 | 28.033 | 41.499 | 26.889–48.873 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 29.617 | 27.879 | 32.232 | 27.156–46.046 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 17.655 | 12.787 | 28.516 | 10.312–32.825 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 48.011 | 29.132 | 82.751 | 28.962–83.088 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 38.313 | 36.262 | 51.951 | 36.157–52.010 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 22.864 | 17.685 | 39.927 | 15.751–44.226 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 16.535 | 15.660 | 28.105 | 15.126–29.737 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 57.847 | 50.606 | 68.723 | 45.863–80.736 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 104.016 | 53.856 | 119.520 | 53.253–173.783 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 4.114 | 3.746 | 13.531 | 3.594–16.462 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 60.032 | 51.553 | 72.500 | 50.429–72.545 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 32.438 | 23.234 | 67.231 | 22.447–78.735 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 26.739 | 23.042 | 29.519 | 22.572–45.552 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 14.141 | 9.036 | 29.686 | 6.833–33.430 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 31.563 | 26.971 | 89.743 | 22.219–116.055 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 34.722 | 31.279 | 52.204 | 29.859–52.264 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 20.184 | 13.208 | 40.709 | 12.421–44.335 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 13.608 | 11.585 | 32.027 | 9.184–33.369 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 61.447 | 53.230 | 79.988 | 52.421–81.009 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 106.576 | 61.663 | 131.190 | 60.438–178.803 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 11.213 | 5.319 | 12.265 | 4.399–13.292 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 234.357 | 234.357 | 234.357 | 234.357–234.357 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1706.055 | 1706.055 | 1706.055 | 1706.055–1706.055 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 12485.475 | 12485.475 | 12485.475 | 12485.475–12485.475 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 12499.469 | 12499.469 | 12499.469 | 12499.469–12499.469 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.170 | 244.170 | 244.170 | 244.170–244.170 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1638.748 | 1638.748 | 1638.748 | 1638.748–1638.748 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 13207.761 | 13207.761 | 13207.761 | 13207.761–13207.761 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 13280.320 | 13280.320 | 13280.320 | 13280.320–13280.320 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9169.316 | 9169.316 | 9169.316–9169.316 | 11946.920 | 83904.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13579.426 | 13579.426 | 13579.426–13579.426 | 22209.609 | 128544.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14079.275 | 14151.555 | 14018.512–14153.637 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14163.871 | 14163.871 | 14163.871–14163.871 | 17381.941 | 261072.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10446.415 | 10446.415 | 10446.415–10446.415 | 12820.535 | 85792.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 17229.946 | 17229.946 | 17229.946–17229.946 | 33216.922 | 130080.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 20792.715 | 23090.611 | 19794.100–23536.917 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 25082.346 | 25082.346 | 25082.346–25082.346 | 28838.799 | 268192.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
