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
| A_stock | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 19.710 | 35.055 | 16.230 | 36.957 | 18.816 | 36.627 | 12.305 | 37.467 |
| K_stock_bookends | warm | real_2692 | 2692 | 10 | 51.000 | 1/1 | 30/30 | 18.441 | 35.103 | 12.448 | 36.686 | 18.913 | 35.396 | 11.991 | 38.059 |

## Bookends reader control

Each GC sample follows one complete `open → 10 page turns → close → forced GC → heap` cycle. There is one process per variant, so these are 10 within-process cycle samples, not 10 process replicates.

| Stack | Processes | GC samples | Forced-GC heap median MiB | Min–max MiB | Reader turn median ms | Open-book minimal median ms |
|:--|--:|--:|--:|:--|--:|--:|
| A_stock | 1 | 10 | 14.453 | 14.415–14.559 | 13.937 | 113.401 |
| K_stock_bookends | 1 | 10 | 18.112 | 17.469–20.388 | 5.948 | 123.177 |

The observed median forced-GC heap difference in this control is **+3.659 MiB**. This is a descriptive within-process comparison, not a causal or cross-device estimate.

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |
| K_stock_bookends | warm | real_2692 | 2692 | start_to_home | UNSUPPORTED | — |

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 65.456 | 54.581 | 87.261 | 48.421–89.350 |
| A_stock | warm | real_2692 | 2692 | close_book | PASS | 10 | 39.322 | 30.379 | 53.280 | 24.710–53.284 |
| A_stock | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 40.034 | 33.747 | 83.570 | 32.781–86.133 |
| A_stock | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.816 | 13.690 | 36.627 | 12.305–37.467 |
| A_stock | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 52.685 | 32.717 | 67.734 | 31.261–82.742 |
| A_stock | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 43.395 | 41.908 | 61.098 | 40.374–62.111 |
| A_stock | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.127 | 18.491 | 26.721 | 17.595–27.195 |
| A_stock | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 19.710 | 18.002 | 35.055 | 16.230–36.957 |
| A_stock | warm | real_2692 | 2692 | open_book | PASS | 10 | 69.171 | 54.273 | 71.205 | 51.936–73.868 |
| A_stock | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 113.401 | 62.195 | 129.688 | 61.246–185.075 |
| A_stock | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 13.937 | 4.757 | 14.947 | 4.594–15.957 |
| K_stock_bookends | warm | real_2692 | 2692 | change_sort_mode | PASS | 10 | 65.492 | 49.984 | 80.272 | 47.954–84.577 |
| K_stock_bookends | warm | real_2692 | 2692 | close_book | PASS | 10 | 55.960 | 27.414 | 73.603 | 25.795–80.328 |
| K_stock_bookends | warm | real_2692 | 2692 | home_to_library | PASS | 10 | 33.026 | 31.600 | 60.826 | 31.487–108.711 |
| K_stock_bookends | warm | real_2692 | 2692 | library_cached_paging | PASS | 30 | 18.913 | 12.441 | 35.396 | 11.991–38.059 |
| K_stock_bookends | warm | real_2692 | 2692 | library_first_render | PASS | 10 | 39.328 | 32.585 | 61.177 | 31.072–64.423 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_back | PASS | 10 | 42.893 | 39.700 | 60.343 | 38.094–62.040 |
| K_stock_bookends | warm | real_2692 | 2692 | library_folder_enter | PASS | 10 | 25.414 | 22.281 | 28.408 | 21.250–28.671 |
| K_stock_bookends | warm | real_2692 | 2692 | library_sequential_paging | PASS | 30 | 18.441 | 16.895 | 35.103 | 12.448–36.686 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book | PASS | 10 | 66.424 | 62.264 | 91.909 | 54.751–98.653 |
| K_stock_bookends | warm | real_2692 | 2692 | open_book_minimal | PASS | 10 | 123.177 | 83.043 | 140.994 | 68.914–191.303 |
| K_stock_bookends | warm | real_2692 | 2692 | reader_page_turn | PASS | 10 | 5.948 | 5.042 | 9.539 | 4.923–11.971 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 383.199 | 383.199 | 383.199 | 383.199–383.199 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 2274.314 | 2274.314 | 2274.314 | 2274.314–2274.314 |
| A_stock | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14265.934 | 14265.934 | 14265.934 | 14265.934–14265.934 |
| A_stock | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14296.280 | 14296.280 | 14296.280 | 14296.280–14296.280 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_ui_ready_ms | PASS | 1 | 273.459 | 273.459 | 273.459 | 273.459–273.459 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_library_ready_ms | PASS | 1 | 1923.172 | 1923.172 | 1923.172 | 1923.172–1923.172 |
| K_stock_bookends | warm | real_2692 | 2692 | process:complete_marker_ms | PASS | 1 | 14908.933 | 14908.933 | 14908.933 | 14908.933–14908.933 |
| K_stock_bookends | warm | real_2692 | 2692 | process:spawn_to_process_exit_ms | PASS | 1 | 14963.412 | 14963.412 | 14963.412 | 14963.412–14963.412 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 9354.060 | 9354.060 | 9354.060–9354.060 | 12434.779 | 87024.000 |
| A_stock | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 14706.204 | 14706.204 | 14706.204–14706.204 | 25542.158 | 134432.000 |
| A_stock | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 14799.479 | 14877.761 | 14760.927–14908.122 | — | — |
| A_stock | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 14858.470 | 14858.470 | 14858.470–14858.470 | 18281.803 | 282448.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_init_idle | PASS | 1 | 1 | 10026.337 | 10026.337 | 10026.337–10026.337 | 14244.580 | 86496.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_library_render_idle | PASS | 1 | 1 | 13743.931 | 13743.931 | 13743.931–13743.931 | 20539.467 | 136304.000 |
| K_stock_bookends | warm | real_2692 | 2692 | post_reader_cycles_forced_gc | PASS | 1 | 10 | 18546.519 | 20457.029 | 17888.324–20877.319 | — | — |
| K_stock_bookends | warm | real_2692 | 2692 | post_stress_idle | PASS | 1 | 1 | 21803.044 | 21803.044 | 21803.044–21803.044 | 21815.618 | 263808.000 |

## Data-derived comparisons

No complete paired comparisons are available yet.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
