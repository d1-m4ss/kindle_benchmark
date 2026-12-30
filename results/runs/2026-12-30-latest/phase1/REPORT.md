# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase1`

Versions lock SHA-256: `6defcf2b154f3192c3561219713e96d69ee70df6e1c6a6ff39ca4f62f9f0f406`
Reader flash setting: `unset`

Aggregated rows: 1588; PASS=1466; FAILED=0; UNSUPPORTED=122; DEPRECATED=0.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| A_stock | warm | flat | 2000 | 10 | 201.000 | 1/1 | 30/30 | 23.639 | 77.765 | 12.477 | 102.231 | 29.909 | 86.893 | 14.040 | 94.146 |
| A_stock | warm | flat | 50 | 10 | 6.000 | 1/1 | 5/30 | 55.896 | 160.998 | 20.351 | 168.947 | 16.014 | 32.849 | 9.918 | 54.157 |
| A_stock | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| A_stock | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| B_bookshelf | warm | flat | 2000 | 10 | 201.000 | 1/1 | 30/30 | 22.819 | 62.916 | 12.457 | 65.839 | 24.724 | 57.151 | 11.611 | 68.417 |
| B_bookshelf | warm | flat | 50 | 10 | 6.000 | 1/1 | 5/30 | 165.887 | 217.598 | 82.064 | 240.940 | 15.879 | 30.762 | 11.586 | 48.264 |
| B_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| B_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| C_simpleui | warm | flat | 2000 | 9 | 223.000 | 1/1 | 30/30 | 13.029 | 30.923 | 9.628 | 36.074 | 20.926 | 43.843 | 16.390 | 47.283 |
| C_simpleui | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 12.264 | 23.227 | 9.196 | 23.380 | 17.931 | 34.092 | 10.104 | 37.700 |
| C_simpleui | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| C_simpleui | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| D_zenos | warm | flat | 2000 | 5 | 400.000 | 1/1 | 30/30 | 16.069 | 30.942 | 6.817 | 32.450 | 13.139 | 32.452 | 6.715 | 34.317 |
| D_zenos | warm | flat | 50 | 5 | 10.000 | 1/1 | 9/30 | 16.082 | 18.581 | 7.618 | 28.155 | 15.001 | 28.397 | 7.423 | 30.034 |
| D_zenos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| D_zenos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| E_project_title | warm | flat | 2000 | 7 | 286.000 | 1/1 | 30/30 | 15.623 | 25.701 | 12.787 | 28.838 | 20.502 | 27.861 | 11.723 | 34.590 |
| E_project_title | warm | flat | 50 | 7 | 8.000 | 1/1 | 7/30 | 15.335 | 20.387 | 9.709 | 25.054 | 21.337 | 29.251 | 10.819 | 32.397 |
| E_project_title | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| E_project_title | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| F_vos | warm | flat | 2000 | 10 | 200.000 | 1/1 | 30/30 | 19.606 | 37.984 | 11.752 | 42.983 | 17.958 | 32.650 | 12.381 | 35.924 |
| F_vos | warm | flat | 50 | 10 | 5.000 | 1/1 | 4/30 | 86.997 | 132.442 | 23.357 | 150.039 | 16.244 | 49.441 | 12.135 | 53.024 |
| F_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| F_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| G_simpleui_bookshelf | warm | flat | 2000 | 9 | 223.000 | 1/1 | 30/30 | 15.904 | 28.980 | 8.065 | 31.555 | 20.307 | 39.690 | 11.509 | 41.628 |
| G_simpleui_bookshelf | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 10.908 | 23.660 | 7.600 | 24.527 | 20.023 | 35.914 | 9.448 | 40.776 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| G_simpleui_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| H_zenos_bookshelf | warm | flat | 2000 | 5 | 400.000 | 1/1 | 30/30 | 16.053 | 31.350 | 6.402 | 31.872 | 13.601 | 31.772 | 6.369 | 32.062 |
| H_zenos_bookshelf | warm | flat | 50 | 5 | 10.000 | 1/1 | 9/30 | 16.035 | 28.359 | 4.166 | 28.644 | 16.087 | 29.357 | 3.701 | 29.672 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| H_zenos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| I_vos_bookshelf | warm | flat | 2000 | 10 | 200.000 | 1/1 | 30/30 | 20.285 | 47.326 | 13.793 | 49.513 | 19.729 | 49.213 | 12.604 | 54.247 |
| I_vos_bookshelf | warm | flat | 50 | 10 | 5.000 | 1/1 | 4/30 | 56.308 | 128.550 | 18.467 | 150.016 | 16.294 | 49.419 | 12.210 | 66.668 |
| I_vos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| I_vos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| J_simpleui_vos | warm | flat | 2000 | 9 | 222.000 | 1/1 | 30/30 | 16.090 | 46.992 | 8.687 | 66.166 | 21.432 | 47.255 | 14.936 | 55.282 |
| J_simpleui_vos | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 11.504 | 26.850 | 10.869 | 32.928 | 19.163 | 31.107 | 17.060 | 39.431 |
| J_simpleui_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| J_simpleui_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | 9 | 222.000 | 1/1 | 30/30 | 16.114 | 49.408 | 8.961 | 53.637 | 21.773 | 44.975 | 16.243 | 56.621 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 15.258 | 26.446 | 11.445 | 32.585 | 18.601 | 31.485 | 14.406 | 54.886 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| L_project_title_vos | warm | flat | 2000 | 7 | 286.000 | 1/1 | 30/30 | 16.543 | 29.493 | 13.234 | 32.876 | 20.263 | 28.233 | 10.278 | 37.831 |
| L_project_title_vos | warm | flat | 50 | 7 | 8.000 | 1/1 | 7/30 | 15.904 | 19.395 | 10.688 | 24.047 | 19.418 | 30.272 | 7.963 | 30.566 |
| L_project_title_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| L_project_title_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| N_m1n1mal | warm | flat | 2000 | 6 | 334.000 | 1/1 | 30/30 | 16.102 | 16.172 | 5.505 | 16.180 | 16.096 | 16.205 | 13.010 | 19.143 |
| N_m1n1mal | warm | flat | 50 | 6 | 9.000 | 1/1 | 8/30 | 16.109 | 16.153 | 9.754 | 16.174 | 16.082 | 16.195 | 15.884 | 16.670 |
| N_m1n1mal | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| N_m1n1mal | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| O_cyberui | warm | flat | 2000 | 8 | 250.000 | 1/1 | 30/30 | 16.041 | 16.101 | 15.984 | 16.132 | 15.959 | 16.115 | 7.565 | 24.379 |
| O_cyberui | warm | flat | 50 | 8 | 7.000 | 1/1 | 6/30 | 16.100 | 16.394 | 16.066 | 16.681 | 16.116 | 16.146 | 15.984 | 16.624 |
| O_cyberui | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| O_cyberui | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| B_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 182.856 | 219.972 | 160.490 | 233.469 | 148.828 | 150.466 | 140.452 | 159.701 |
| B_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 52.412 | 63.792 | 22.104 | 81.134 | 16.003 | 16.649 | 6.660 | 18.944 |
| B_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 160.260 | 174.123 | 149.523 | 181.794 | 149.132 | 154.701 | 144.556 | 166.084 |
| B_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 39.874 | 52.127 | 19.645 | 52.465 | 15.897 | 21.039 | 13.096 | 32.912 |
| B_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 168.584 | 181.767 | 150.148 | 216.647 | 149.287 | 150.456 | 143.591 | 161.208 |
| B_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 48.386 | 63.103 | 16.933 | 75.396 | 16.040 | 16.766 | 13.966 | 18.252 |
| B_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 161.341 | 166.649 | 152.124 | 169.829 | 148.704 | 157.809 | 138.177 | 186.251 |
| B_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 39.566 | 49.397 | 24.532 | 52.982 | 16.034 | 26.870 | 13.316 | 29.266 |
| G_simpleui_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 162.319 | 183.599 | 144.985 | 209.783 | 149.208 | 149.513 | 144.059 | 157.865 |
| G_simpleui_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 17.445 | 30.216 | 11.652 | 42.886 | 16.060 | 16.497 | 13.877 | 19.395 |
| G_simpleui_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 148.924 | 152.531 | 146.464 | 152.660 | 149.277 | 149.566 | 122.431 | 157.717 |
| G_simpleui_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 16.879 | 21.672 | 9.929 | 22.453 | 16.064 | 16.864 | 8.722 | 17.416 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 166.570 | 180.326 | 149.367 | 233.538 | 149.167 | 150.269 | 143.791 | 154.815 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 17.994 | 33.999 | 13.726 | 43.977 | 16.098 | 16.999 | 8.838 | 21.337 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 150.468 | 166.943 | 140.548 | 181.925 | 149.142 | 149.672 | 126.854 | 156.930 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 15.280 | 26.280 | 12.473 | 29.446 | 15.976 | 16.552 | 6.317 | 17.790 |
| H_zenos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 152.202 | 161.938 | 142.890 | 170.446 | 149.238 | 153.568 | 142.787 | 156.889 |
| H_zenos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.014 | 20.101 | 11.371 | 31.263 | 16.095 | 16.877 | 12.861 | 22.005 |
| H_zenos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 161.637 | 165.892 | 151.965 | 166.089 | 149.142 | 151.773 | 144.355 | 157.611 |
| H_zenos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 28.037 | 31.409 | 9.546 | 32.978 | 16.115 | 16.764 | 10.869 | 17.607 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 152.792 | 162.683 | 141.843 | 174.388 | 149.203 | 151.454 | 145.123 | 152.353 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.016 | 28.811 | 9.642 | 33.138 | 16.099 | 16.811 | 13.211 | 17.536 |
| H_zenos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 159.293 | 168.451 | 148.711 | 169.086 | 149.288 | 149.922 | 147.107 | 151.742 |
| H_zenos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 31.007 | 37.767 | 15.571 | 40.206 | 16.077 | 16.771 | 5.670 | 17.960 |
| I_vos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 173.597 | 195.734 | 148.889 | 225.556 | 150.697 | 167.590 | 145.303 | 184.037 |
| I_vos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 53.599 | 74.468 | 34.876 | 109.920 | 17.518 | 24.246 | 14.082 | 41.692 |
| I_vos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 152.700 | 163.847 | 148.934 | 165.476 | 149.381 | 155.031 | 143.164 | 167.510 |
| I_vos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 18.649 | 30.601 | 15.449 | 40.398 | 16.122 | 16.611 | 9.522 | 18.496 |
| I_vos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 163.131 | 171.752 | 149.018 | 182.220 | 149.222 | 149.747 | 143.940 | 153.915 |
| I_vos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 43.794 | 56.591 | 15.311 | 58.172 | 16.066 | 16.765 | 6.390 | 18.156 |
| I_vos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 155.919 | 163.176 | 145.843 | 163.689 | 149.399 | 152.419 | 145.012 | 161.493 |
| I_vos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 30.928 | 40.836 | 25.334 | 40.868 | 15.566 | 23.266 | 13.673 | 29.232 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 169.486 | 186.972 | 144.495 | 211.857 | 149.116 | 150.345 | 144.335 | 154.069 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 27.944 | 33.519 | 14.069 | 45.101 | 16.102 | 16.585 | 5.155 | 18.117 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 148.656 | 151.777 | 144.965 | 151.789 | 149.233 | 149.986 | 123.491 | 158.252 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 16.058 | 21.254 | 10.378 | 22.159 | 16.046 | 16.870 | 5.840 | 18.220 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 152.314 | 163.454 | 142.538 | 197.759 | 149.346 | 150.124 | 147.572 | 161.100 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.097 | 20.361 | 11.552 | 23.020 | 16.079 | 16.680 | 9.502 | 21.013 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 155.891 | 176.338 | 149.292 | 179.768 | 149.145 | 150.466 | 139.287 | 158.953 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 15.020 | 26.151 | 12.564 | 29.561 | 16.017 | 16.680 | 6.851 | 18.025 |

## Unsupported Configurations

| Stack | Mode | Dataset | Books | Scenario | Status | Reason |
|:--|:--|:--|--:|:--|:--|:--|
| A_stock | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| A_stock | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| A_stock | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| B_bookshelf | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| B_bookshelf | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| B_bookshelf | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| C_simpleui | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| C_simpleui | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| C_simpleui | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| C_simpleui | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| C_simpleui | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| C_simpleui | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| D_zenos | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| D_zenos | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| D_zenos | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| D_zenos | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| D_zenos | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| D_zenos | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| E_project_title | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| E_project_title | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| E_project_title | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| F_vos | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| F_vos | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| F_vos | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| G_simpleui_bookshelf | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| H_zenos_bookshelf | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| H_zenos_bookshelf | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| I_vos_bookshelf | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| I_vos_bookshelf | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| I_vos_bookshelf | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| J_simpleui_vos | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| J_simpleui_vos | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| J_simpleui_vos | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| J_simpleui_vos | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| J_simpleui_vos | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| J_simpleui_vos | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| L_project_title_vos | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| L_project_title_vos | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| L_project_title_vos | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| N_m1n1mal | warm | flat | 2000 | start_to_home | UNSUPPORTED | — |
| N_m1n1mal | warm | flat | 50 | start_to_home | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 2000 | start_to_home | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |
| N_m1n1mal | warm | hierarchical | 50 | start_to_home | UNSUPPORTED | — |
| O_cyberui | warm | flat | 2000 | close_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | flat | 2000 | open_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | flat | 50 | close_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | flat | 50 | open_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 2000 | change_sort_mode | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 2000 | close_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 2000 | library_cached_paging | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 2000 | library_sequential_paging | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 2000 | open_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 2000 | repeated_nav | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 50 | change_sort_mode | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 50 | close_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 50 | library_cached_paging | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 50 | library_sequential_paging | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 50 | open_quick_settings | UNSUPPORTED | — |
| O_cyberui | warm | hierarchical | 50 | repeated_nav | UNSUPPORTED | — |

## Comparative Findings

- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 24.724 ms vs 29.909 ms (17.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 22.819 ms vs 23.639 ms (3.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 15.879 ms vs 16.014 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 55.896 ms vs 165.887 ms (66.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 20.926 ms vs 29.909 ms (30.0% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 13.029 ms vs 23.639 ms (44.9% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 50 books): 16.014 ms vs 17.931 ms (10.7% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 12.264 ms vs 55.896 ms (78.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000).
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 13.139 ms vs 29.909 ms (56.1% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.069 ms vs 23.639 ms (32.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 15.001 ms vs 16.014 ms (6.3% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 16.082 ms vs 55.896 ms (71.2% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000).
- `E_project_title` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 20.502 ms vs 29.909 ms (31.5% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 15.623 ms vs 23.639 ms (33.9% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 16.014 ms vs 21.337 ms (24.9% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 15.335 ms vs 55.896 ms (72.6% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000).
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 17.958 ms vs 29.909 ms (40.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 19.606 ms vs 23.639 ms (17.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `F_vos` for `library_cached_paging` (warm, flat, 50 books): 16.014 ms vs 16.244 ms (1.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 50 books): 55.896 ms vs 86.997 ms (35.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 20.307 ms vs 20.926 ms (3.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 13.029 ms vs 15.904 ms (18.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 17.931 ms vs 20.023 ms (10.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 10.908 ms vs 12.264 ms (11.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 13.139 ms vs 13.601 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 2000 books): 16.053 ms vs 16.069 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 15.001 ms vs 16.087 ms (6.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 50 books): 16.035 ms vs 16.082 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 17.958 ms vs 19.729 ms (9.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 19.606 ms vs 20.285 ms (3.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 16.244 ms vs 16.294 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 50 books): 56.308 ms vs 86.997 ms (35.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 2000 books): 20.926 ms vs 21.432 ms (2.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 13.029 ms vs 16.090 ms (19.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 17.931 ms vs 19.163 ms (6.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 11.504 ms vs 12.264 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 21.432 ms vs 21.773 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 16.090 ms vs 16.114 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 18.601 ms vs 19.163 ms (2.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 11.504 ms vs 15.258 ms (24.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 2000 books): 20.263 ms vs 20.502 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 2000 books): 15.623 ms vs 16.543 ms (5.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 19.418 ms vs 21.337 ms (9.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 50 books): 15.335 ms vs 15.904 ms (3.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 9.872 | 9.278 | 11.874 | 9.130–12.375 |
| A_stock | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 8.321 | 8.013 | 14.585 | 7.936–16.151 |
| A_stock | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 7.677 | 7.111 | 10.933 | 6.969–11.747 |
| A_stock | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 16.116 | 8.700 | 16.152 | 6.846–16.161 |
| A_stock | warm | flat | 2000 | change_sort_mode | PASS | 10 | 114.302 | 97.707 | 160.249 | 95.968–164.047 |
| A_stock | warm | flat | 2000 | close_book | PASS | 10 | 58.581 | 54.552 | 106.938 | 54.059–108.325 |
| A_stock | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.651 | 16.588 | 16.685 | 16.500–16.760 |
| A_stock | warm | flat | 2000 | home_to_library | PASS | 10 | 98.454 | 46.826 | 183.856 | 45.706–187.434 |
| A_stock | warm | flat | 2000 | library_cached_paging | PASS | 30 | 29.909 | 16.872 | 86.893 | 14.040–94.146 |
| A_stock | warm | flat | 2000 | library_first_render | PASS | 10 | 47.834 | 45.249 | 90.503 | 44.019–104.626 |
| A_stock | warm | flat | 2000 | library_folder_back | PASS | 10 | 47.026 | 44.306 | 93.305 | 43.959–97.316 |
| A_stock | warm | flat | 2000 | library_folder_enter | PASS | 10 | 9.598 | 4.849 | 21.141 | 4.296–62.546 |
| A_stock | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 23.639 | 19.547 | 77.765 | 12.477–102.231 |
| A_stock | warm | flat | 2000 | open_book | PASS | 10 | 100.707 | 94.695 | 115.392 | 92.817–119.589 |
| A_stock | warm | flat | 2000 | open_book_minimal | PASS | 10 | 118.306 | 108.042 | 138.792 | 106.872–144.559 |
| A_stock | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.654 | 16.615 | 16.697 | 16.574–16.727 |
| A_stock | warm | flat | 2000 | repeated_nav | PASS | 2 | 435.083 | 434.070 | 436.096 | 433.817–436.349 |
| A_stock | warm | flat | 50 | change_sort_mode | PASS | 10 | 50.174 | 28.196 | 62.178 | 25.898–66.085 |
| A_stock | warm | flat | 50 | close_book | PASS | 10 | 26.323 | 25.079 | 33.626 | 23.668–40.543 |
| A_stock | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.656 | 16.604 | 16.673 | 16.601–16.717 |
| A_stock | warm | flat | 50 | home_to_library | PASS | 10 | 26.010 | 23.885 | 40.080 | 23.038–43.160 |
| A_stock | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.014 | 12.667 | 32.849 | 9.918–54.157 |
| A_stock | warm | flat | 50 | library_first_render | PASS | 10 | 28.850 | 25.118 | 55.316 | 25.064–116.244 |
| A_stock | warm | flat | 50 | library_folder_back | PASS | 10 | 17.144 | 15.749 | 18.491 | 15.621–21.253 |
| A_stock | warm | flat | 50 | library_folder_enter | PASS | 10 | 12.380 | 4.501 | 29.176 | 3.707–29.233 |
| A_stock | warm | flat | 50 | library_sequential_paging | PASS | 5 | 55.896 | 28.660 | 160.998 | 20.351–168.947 |
| A_stock | warm | flat | 50 | open_book | PASS | 10 | 58.178 | 51.722 | 64.666 | 41.567–67.216 |
| A_stock | warm | flat | 50 | open_book_minimal | PASS | 10 | 60.370 | 51.231 | 77.105 | 41.782–81.595 |
| A_stock | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.663 | 16.021 | 18.146 | 10.746–31.014 |
| A_stock | warm | flat | 50 | repeated_nav | PASS | 2 | 242.393 | 206.456 | 278.330 | 197.472–287.314 |
| A_stock | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.114 | 9.933 | 22.216 | 8.476–23.760 |
| A_stock | warm | hierarchical | 2000 | close_book | PASS | 10 | 24.901 | 16.246 | 28.966 | 16.224–33.262 |
| A_stock | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.690 | 16.673 | 16.726 | 16.660–16.768 |
| A_stock | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.091 | 10.140 | 22.219 | 9.899–23.710 |
| A_stock | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.114 | 9.982 | 22.074 | 9.509–22.233 |
| A_stock | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 14.419 | 11.587 | 22.141 | 9.434–23.593 |
| A_stock | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.655 | 12.474 | 28.057 | 11.243–33.081 |
| A_stock | warm | hierarchical | 2000 | open_book | PASS | 10 | 29.053 | 26.728 | 38.459 | 26.539–41.144 |
| A_stock | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 33.472 | 28.673 | 44.720 | 28.227–46.695 |
| A_stock | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.652 | 15.796 | 17.489 | 8.727–24.096 |
| A_stock | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.069 | 9.293 | 22.880 | 9.227–23.007 |
| A_stock | warm | hierarchical | 50 | close_book | PASS | 10 | 20.305 | 18.979 | 34.060 | 18.637–36.401 |
| A_stock | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.659 | 16.621 | 16.686 | 16.619–16.705 |
| A_stock | warm | hierarchical | 50 | home_to_library | PASS | 10 | 15.974 | 11.421 | 22.831 | 9.350–23.330 |
| A_stock | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.006 | 9.530 | 22.964 | 9.525–23.431 |
| A_stock | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 15.322 | 10.098 | 17.314 | 9.584–22.786 |
| A_stock | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.640 | 11.796 | 25.609 | 9.739–27.594 |
| A_stock | warm | hierarchical | 50 | open_book | PASS | 10 | 45.014 | 33.299 | 50.257 | 32.743–50.713 |
| A_stock | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 43.660 | 31.489 | 48.317 | 31.363–48.714 |
| A_stock | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.676 | 16.609 | 24.229 | 16.602–24.773 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 9.742 | 9.623 | 10.634 | 9.593–10.857 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 12.457 | 9.261 | 13.411 | 8.462–13.649 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.218 | 8.196 | 9.669 | 8.190–10.032 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 8.871 | 7.789 | 11.573 | 7.518–12.248 |
| B_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 148.828 | 145.876 | 150.466 | 140.452–159.701 |
| B_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.003 | 14.609 | 16.649 | 6.660–18.944 |
| B_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 34.533 | 31.662 | 74.628 | 31.471–89.581 |
| B_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 182.856 | 173.447 | 219.972 | 160.490–233.469 |
| B_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 52.412 | 43.300 | 63.792 | 22.104–81.134 |
| B_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 108.987 | 89.562 | 155.457 | 85.307–165.009 |
| B_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 54.936 | 52.921 | 190.583 | 52.868–200.364 |
| B_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 9.546 | 7.027 | 12.048 | 6.770–13.363 |
| B_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.678 | 16.565 | 17.399 | 15.871–17.427 |
| B_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 91.718 | 55.276 | 168.463 | 40.670–184.286 |
| B_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 24.724 | 15.573 | 57.151 | 11.611–68.417 |
| B_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 43.657 | 42.017 | 85.242 | 41.066–97.438 |
| B_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 41.951 | 38.768 | 66.087 | 38.386–67.343 |
| B_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.779 | 3.870 | 7.457 | 3.716–8.149 |
| B_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 22.819 | 18.246 | 62.916 | 12.457–65.839 |
| B_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 170.240 | 132.875 | 285.918 | 107.589–390.016 |
| B_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 121.980 | 94.001 | 163.893 | 92.474–164.006 |
| B_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 39.742 | 37.845 | 42.604 | 37.521–42.713 |
| B_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.635 | 16.053 | 16.808 | 15.885–17.577 |
| B_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 331.011 | 312.929 | 349.093 | 308.409–353.613 |
| B_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 149.132 | 147.340 | 154.701 | 144.556–166.084 |
| B_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.897 | 13.995 | 21.039 | 13.096–32.912 |
| B_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 25.992 | 23.822 | 55.961 | 23.500–59.660 |
| B_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 160.260 | 149.764 | 174.123 | 149.523–181.794 |
| B_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 39.874 | 23.000 | 52.127 | 19.645–52.465 |
| B_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 35.268 | 25.180 | 55.089 | 22.827–55.904 |
| B_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 26.742 | 24.357 | 99.232 | 24.132–101.238 |
| B_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 10.092 | 7.324 | 15.693 | 7.265–15.808 |
| B_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.660 | 16.590 | 17.153 | 16.234–17.160 |
| B_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 24.212 | 20.991 | 37.464 | 20.079–40.322 |
| B_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 15.879 | 12.568 | 30.762 | 11.586–48.264 |
| B_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 27.447 | 24.278 | 52.979 | 22.308–53.469 |
| B_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 18.044 | 16.836 | 31.328 | 16.672–31.641 |
| B_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 13.910 | 4.126 | 27.965 | 3.835–29.569 |
| B_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 165.887 | 95.681 | 217.598 | 82.064–240.940 |
| B_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 114.138 | 67.287 | 126.678 | 65.591–129.259 |
| B_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 62.864 | 41.147 | 92.242 | 37.119–103.494 |
| B_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 24.896 | 23.893 | 27.281 | 23.667–28.429 |
| B_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.657 | 16.528 | 16.732 | 15.850–17.202 |
| B_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 239.020 | 220.573 | 257.467 | 215.961–262.079 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.287 | 148.161 | 150.456 | 143.591–161.208 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.040 | 15.382 | 16.766 | 13.966–18.252 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 30.421 | 26.574 | 47.535 | 26.519–55.842 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 168.584 | 153.788 | 181.767 | 150.148–216.647 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 48.386 | 39.526 | 63.103 | 16.933–75.396 |
| B_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.099 | 9.606 | 22.639 | 8.297–23.953 |
| B_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 23.014 | 21.263 | 54.691 | 20.079–67.081 |
| B_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 13.361 | 10.591 | 15.318 | 6.784–15.467 |
| B_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.665 | 16.548 | 16.776 | 15.844–17.262 |
| B_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.105 | 9.751 | 22.535 | 9.504–23.843 |
| B_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.102 | 10.237 | 22.146 | 9.909–22.292 |
| B_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 12.984 | 10.797 | 17.236 | 8.746–22.552 |
| B_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 18.205 | 10.088 | 26.449 | 9.717–26.849 |
| B_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 71.415 | 46.486 | 79.628 | 46.203–80.329 |
| B_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 47.201 | 35.804 | 64.835 | 33.556–68.246 |
| B_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 28.242 | 26.088 | 31.120 | 25.713–32.328 |
| B_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.680 | 15.829 | 16.819 | 15.808–17.381 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 148.704 | 147.132 | 157.809 | 138.177–186.251 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.034 | 14.670 | 26.870 | 13.316–29.266 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 22.534 | 21.664 | 45.493 | 20.412–54.575 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 161.341 | 152.501 | 166.649 | 152.124–169.829 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 39.566 | 26.306 | 49.397 | 24.532–52.982 |
| B_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.079 | 10.422 | 21.736 | 10.164–21.954 |
| B_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 20.800 | 19.318 | 56.897 | 18.989–73.136 |
| B_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 15.351 | 13.204 | 16.398 | 9.664–16.928 |
| B_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.668 | 16.566 | 17.589 | 15.839–17.594 |
| B_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.113 | 9.957 | 22.342 | 9.296–24.143 |
| B_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.084 | 10.266 | 22.109 | 10.135–22.158 |
| B_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.140 | 10.223 | 17.302 | 9.079–22.996 |
| B_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.638 | 13.575 | 25.509 | 12.066–25.638 |
| B_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 64.236 | 56.036 | 76.336 | 47.737–95.654 |
| B_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 43.586 | 33.724 | 47.779 | 31.984–51.162 |
| B_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 22.209 | 21.116 | 23.917 | 20.665–25.315 |
| B_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.661 | 16.538 | 17.424 | 15.568–17.501 |
| C_simpleui | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 17.100 | 16.276 | 20.202 | 16.070–20.977 |
| C_simpleui | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 30.463 | 29.269 | 31.489 | 28.971–31.745 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 23.002 | 21.776 | 24.220 | 21.469–24.524 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.680 | 29.114 | 34.607 | 28.222–35.089 |
| C_simpleui | warm | flat | 2000 | change_sort_mode | PASS | 10 | 40.543 | 37.633 | 63.496 | 37.376–67.898 |
| C_simpleui | warm | flat | 2000 | close_book | PASS | 10 | 22.315 | 21.727 | 23.523 | 20.914–26.390 |
| C_simpleui | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.744 | 16.683 | 16.837 | 16.607–16.847 |
| C_simpleui | warm | flat | 2000 | home_to_library | PASS | 10 | 20.031 | 17.410 | 25.152 | 16.673–37.485 |
| C_simpleui | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.926 | 17.514 | 43.843 | 16.390–47.283 |
| C_simpleui | warm | flat | 2000 | library_first_render | PASS | 10 | 75.046 | 56.941 | 86.556 | 51.192–86.837 |
| C_simpleui | warm | flat | 2000 | library_folder_back | PASS | 10 | 34.921 | 31.734 | 59.641 | 29.958–59.750 |
| C_simpleui | warm | flat | 2000 | library_folder_enter | PASS | 10 | 7.601 | 6.380 | 18.112 | 6.164–32.185 |
| C_simpleui | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 13.029 | 10.561 | 30.923 | 9.628–36.074 |
| C_simpleui | warm | flat | 2000 | open_book | PASS | 10 | 67.564 | 48.420 | 74.531 | 47.182–75.789 |
| C_simpleui | warm | flat | 2000 | open_book_minimal | PASS | 10 | 69.956 | 66.665 | 72.448 | 61.441–75.543 |
| C_simpleui | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.598 | 15.488 | 19.019 | 6.450–39.798 |
| C_simpleui | warm | flat | 2000 | repeated_nav | PASS | 2 | 281.714 | 271.699 | 291.729 | 269.195–294.233 |
| C_simpleui | warm | flat | 2000 | start_to_home | PASS | 10 | 13.008 | 6.877 | 16.517 | 4.501–16.556 |
| C_simpleui | warm | flat | 50 | change_sort_mode | PASS | 10 | 32.007 | 29.722 | 47.811 | 29.390–52.855 |
| C_simpleui | warm | flat | 50 | close_book | PASS | 10 | 34.503 | 21.688 | 47.928 | 21.291–50.118 |
| C_simpleui | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.750 | 16.689 | 16.781 | 16.666–16.816 |
| C_simpleui | warm | flat | 50 | home_to_library | PASS | 10 | 20.044 | 17.725 | 35.093 | 17.084–36.656 |
| C_simpleui | warm | flat | 50 | library_cached_paging | PASS | 30 | 17.931 | 11.106 | 34.092 | 10.104–37.700 |
| C_simpleui | warm | flat | 50 | library_first_render | PASS | 10 | 52.639 | 45.719 | 65.843 | 44.900–68.140 |
| C_simpleui | warm | flat | 50 | library_folder_back | PASS | 10 | 21.041 | 18.886 | 35.111 | 18.853–36.665 |
| C_simpleui | warm | flat | 50 | library_folder_enter | PASS | 10 | 9.994 | 6.792 | 17.015 | 6.123–27.253 |
| C_simpleui | warm | flat | 50 | library_sequential_paging | PASS | 5 | 12.264 | 10.372 | 23.227 | 9.196–23.380 |
| C_simpleui | warm | flat | 50 | open_book | PASS | 10 | 59.917 | 56.779 | 62.884 | 55.064–64.633 |
| C_simpleui | warm | flat | 50 | open_book_minimal | PASS | 10 | 60.943 | 58.498 | 62.952 | 53.773–63.318 |
| C_simpleui | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.552 | 15.370 | 16.617 | 5.866–16.648 |
| C_simpleui | warm | flat | 50 | repeated_nav | PASS | 2 | 265.248 | 259.319 | 271.176 | 257.837–272.658 |
| C_simpleui | warm | flat | 50 | start_to_home | PASS | 10 | 11.912 | 4.568 | 14.924 | 4.487–16.404 |
| C_simpleui | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.895 | 13.792 | 30.468 | 13.411–33.112 |
| C_simpleui | warm | hierarchical | 2000 | close_book | PASS | 10 | 31.188 | 21.600 | 41.110 | 20.912–42.262 |
| C_simpleui | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.747 | 16.687 | 16.789 | 16.686–16.798 |
| C_simpleui | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.677 | 16.621 | 27.398 | 16.594–28.576 |
| C_simpleui | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.794 | 28.934 | 45.073 | 25.017–45.604 |
| C_simpleui | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.163 | 11.988 | 24.532 | 11.734–27.030 |
| C_simpleui | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 12.708 | 11.313 | 29.566 | 7.161–34.545 |
| C_simpleui | warm | hierarchical | 2000 | open_book | PASS | 10 | 34.379 | 33.027 | 44.160 | 32.941–55.783 |
| C_simpleui | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 33.269 | 31.873 | 51.328 | 31.245–52.045 |
| C_simpleui | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.569 | 6.280 | 16.618 | 6.094–16.649 |
| C_simpleui | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.617 | 15.271 | 16.678 | 3.393–16.684 |
| C_simpleui | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 17.319 | 12.550 | 31.134 | 11.560–35.964 |
| C_simpleui | warm | hierarchical | 50 | close_book | PASS | 10 | 25.541 | 22.035 | 49.142 | 21.657–49.899 |
| C_simpleui | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.739 | 16.628 | 16.812 | 16.624–16.844 |
| C_simpleui | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.644 | 16.595 | 27.700 | 16.448–27.967 |
| C_simpleui | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.760 | 28.057 | 47.021 | 27.986–50.913 |
| C_simpleui | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 15.602 | 12.506 | 29.011 | 12.240–29.371 |
| C_simpleui | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 12.877 | 9.862 | 17.879 | 6.799–28.418 |
| C_simpleui | warm | hierarchical | 50 | open_book | PASS | 10 | 60.435 | 56.444 | 62.979 | 55.051–64.188 |
| C_simpleui | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 60.273 | 50.495 | 61.701 | 44.698–61.878 |
| C_simpleui | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.546 | 6.073 | 16.603 | 5.834–16.624 |
| C_simpleui | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.636 | 15.319 | 16.670 | 3.820–16.670 |
| D_zenos | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 18.350 | 17.468 | 18.465 | 17.248–18.494 |
| D_zenos | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 15.238 | 14.632 | 15.322 | 14.481–15.343 |
| D_zenos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 17.824 | 17.525 | 17.864 | 17.450–17.874 |
| D_zenos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 14.009 | 13.499 | 14.505 | 13.372–14.629 |
| D_zenos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 43.430 | 41.541 | 68.416 | 41.087–72.615 |
| D_zenos | warm | flat | 2000 | close_book | PASS | 10 | 24.745 | 19.662 | 53.556 | 18.895–70.605 |
| D_zenos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.986 | 16.930 | 17.124 | 16.915–17.129 |
| D_zenos | warm | flat | 2000 | home_to_library | PASS | 10 | 16.746 | 16.657 | 16.773 | 16.630–16.787 |
| D_zenos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 13.139 | 7.411 | 32.452 | 6.715–34.317 |
| D_zenos | warm | flat | 2000 | library_first_render | PASS | 10 | 19.114 | 18.537 | 21.013 | 18.220–22.344 |
| D_zenos | warm | flat | 2000 | library_folder_back | PASS | 10 | 17.549 | 16.251 | 32.794 | 14.831–36.441 |
| D_zenos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 14.664 | 4.248 | 32.317 | 4.212–34.968 |
| D_zenos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.069 | 7.210 | 30.942 | 6.817–32.450 |
| D_zenos | warm | flat | 2000 | open_book | PASS | 10 | 71.473 | 45.123 | 79.770 | 43.618–80.279 |
| D_zenos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 69.341 | 46.999 | 77.027 | 46.416–80.254 |
| D_zenos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.326 | 16.108 | 16.388 | 15.554–16.411 |
| D_zenos | warm | flat | 2000 | repeated_nav | PASS | 2 | 164.147 | 162.082 | 166.212 | 161.566–166.728 |
| D_zenos | warm | flat | 2000 | start_to_home | PASS | 10 | 16.585 | 14.467 | 16.621 | 12.838–16.632 |
| D_zenos | warm | flat | 50 | change_sort_mode | PASS | 10 | 14.331 | 11.650 | 26.413 | 10.643–28.821 |
| D_zenos | warm | flat | 50 | close_book | PASS | 10 | 21.752 | 18.251 | 43.422 | 16.960–50.932 |
| D_zenos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.894 | 16.850 | 16.947 | 16.779–17.032 |
| D_zenos | warm | flat | 50 | home_to_library | PASS | 10 | 16.712 | 16.687 | 16.770 | 16.684–16.794 |
| D_zenos | warm | flat | 50 | library_cached_paging | PASS | 30 | 15.001 | 7.735 | 28.397 | 7.423–30.034 |
| D_zenos | warm | flat | 50 | library_first_render | PASS | 10 | 17.895 | 15.783 | 20.709 | 15.589–24.085 |
| D_zenos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.602 | 16.082 | 27.396 | 15.664–27.726 |
| D_zenos | warm | flat | 50 | library_folder_enter | PASS | 10 | 15.454 | 5.574 | 28.510 | 4.023–28.676 |
| D_zenos | warm | flat | 50 | library_sequential_paging | PASS | 9 | 16.082 | 8.141 | 18.581 | 7.618–28.155 |
| D_zenos | warm | flat | 50 | open_book | PASS | 10 | 67.178 | 60.659 | 75.931 | 60.352–77.953 |
| D_zenos | warm | flat | 50 | open_book_minimal | PASS | 10 | 58.096 | 40.005 | 68.188 | 39.217–70.327 |
| D_zenos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.379 | 14.865 | 20.864 | 5.296–39.818 |
| D_zenos | warm | flat | 50 | repeated_nav | PASS | 2 | 166.245 | 165.862 | 166.628 | 165.766–166.724 |
| D_zenos | warm | flat | 50 | start_to_home | PASS | 10 | 16.592 | 16.370 | 16.651 | 14.870–16.668 |
| D_zenos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 12.823 | 10.728 | 29.829 | 9.994–30.348 |
| D_zenos | warm | hierarchical | 2000 | close_book | PASS | 10 | 23.212 | 20.491 | 26.371 | 19.966–27.390 |
| D_zenos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.931 | 16.911 | 16.990 | 16.904–17.009 |
| D_zenos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.728 | 16.641 | 16.738 | 16.591–16.753 |
| D_zenos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.111 | 15.990 | 16.193 | 15.807–16.342 |
| D_zenos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 12.540 | 10.877 | 34.220 | 10.296–34.698 |
| D_zenos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 13.187 | 11.454 | 18.054 | 10.498–33.039 |
| D_zenos | warm | hierarchical | 2000 | open_book | PASS | 10 | 62.028 | 41.049 | 71.518 | 40.675–83.451 |
| D_zenos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 35.778 | 31.352 | 43.949 | 31.027–57.382 |
| D_zenos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.326 | 15.310 | 18.455 | 7.340–36.789 |
| D_zenos | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.616 | 16.561 | 17.006 | 16.518–19.967 |
| D_zenos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 12.653 | 11.371 | 28.924 | 11.060–29.888 |
| D_zenos | warm | hierarchical | 50 | close_book | PASS | 10 | 29.060 | 22.321 | 47.830 | 21.912–48.091 |
| D_zenos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.953 | 16.898 | 17.014 | 16.887–17.017 |
| D_zenos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.720 | 16.672 | 16.784 | 16.575–16.818 |
| D_zenos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.088 | 15.986 | 16.284 | 15.955–16.286 |
| D_zenos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.581 | 10.209 | 29.883 | 10.196–30.506 |
| D_zenos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.032 | 8.310 | 28.941 | 4.370–29.494 |
| D_zenos | warm | hierarchical | 50 | open_book | PASS | 10 | 48.959 | 36.876 | 61.367 | 36.097–65.904 |
| D_zenos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 49.146 | 40.312 | 66.232 | 35.214–66.647 |
| D_zenos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.302 | 13.211 | 16.405 | 5.773–16.428 |
| D_zenos | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.572 | 16.520 | 16.622 | 16.504–16.680 |
| E_project_title | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 11.350 | 11.116 | 11.588 | 11.057–11.648 |
| E_project_title | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 10.733 | 10.609 | 11.711 | 10.578–11.956 |
| E_project_title | warm | flat | 2000 | change_sort_mode | PASS | 10 | 85.189 | 69.739 | 104.291 | 67.964–115.619 |
| E_project_title | warm | flat | 2000 | close_book | PASS | 10 | 52.127 | 49.240 | 64.798 | 47.793–66.812 |
| E_project_title | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.663 | 16.635 | 16.670 | 16.624–16.684 |
| E_project_title | warm | flat | 2000 | home_to_library | PASS | 10 | 47.338 | 44.980 | 57.326 | 44.105–58.980 |
| E_project_title | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.502 | 12.731 | 27.861 | 11.723–34.590 |
| E_project_title | warm | flat | 2000 | library_first_render | PASS | 10 | 45.049 | 41.404 | 56.160 | 40.462–56.577 |
| E_project_title | warm | flat | 2000 | library_folder_back | PASS | 10 | 39.153 | 37.502 | 51.022 | 37.501–51.187 |
| E_project_title | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.466 | 3.194 | 11.901 | 2.856–20.537 |
| E_project_title | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 15.623 | 13.954 | 25.701 | 12.787–28.838 |
| E_project_title | warm | flat | 2000 | open_book | PASS | 10 | 55.316 | 53.234 | 55.982 | 52.094–56.553 |
| E_project_title | warm | flat | 2000 | open_book_minimal | PASS | 10 | 52.571 | 49.063 | 54.972 | 47.922–55.944 |
| E_project_title | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.663 | 16.266 | 18.215 | 13.131–31.189 |
| E_project_title | warm | flat | 2000 | repeated_nav | PASS | 2 | 249.308 | 240.886 | 257.730 | 238.780–259.836 |
| E_project_title | warm | flat | 50 | change_sort_mode | PASS | 10 | 30.868 | 22.478 | 42.569 | 21.056–42.774 |
| E_project_title | warm | flat | 50 | close_book | PASS | 10 | 27.151 | 23.410 | 34.545 | 23.138–35.263 |
| E_project_title | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.642 | 16.623 | 16.674 | 16.608–16.724 |
| E_project_title | warm | flat | 50 | home_to_library | PASS | 10 | 19.310 | 17.169 | 25.667 | 16.989–27.854 |
| E_project_title | warm | flat | 50 | library_cached_paging | PASS | 30 | 21.337 | 13.231 | 29.251 | 10.819–32.397 |
| E_project_title | warm | flat | 50 | library_first_render | PASS | 10 | 19.532 | 18.680 | 27.694 | 18.110–29.679 |
| E_project_title | warm | flat | 50 | library_folder_back | PASS | 10 | 16.785 | 16.613 | 18.686 | 16.567–23.992 |
| E_project_title | warm | flat | 50 | library_folder_enter | PASS | 10 | 15.804 | 8.695 | 23.366 | 6.999–25.415 |
| E_project_title | warm | flat | 50 | library_sequential_paging | PASS | 7 | 15.335 | 12.659 | 20.387 | 9.709–25.054 |
| E_project_title | warm | flat | 50 | open_book | PASS | 10 | 40.477 | 37.647 | 43.889 | 37.618–47.646 |
| E_project_title | warm | flat | 50 | open_book_minimal | PASS | 10 | 42.520 | 32.393 | 48.088 | 30.855–53.049 |
| E_project_title | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.662 | 16.628 | 23.839 | 16.624–24.538 |
| E_project_title | warm | flat | 50 | repeated_nav | PASS | 2 | 205.915 | 180.145 | 231.684 | 173.703–238.126 |
| E_project_title | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.264 | 12.730 | 22.465 | 12.701–23.669 |
| E_project_title | warm | hierarchical | 2000 | close_book | PASS | 10 | 19.516 | 18.596 | 23.462 | 18.447–30.095 |
| E_project_title | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.659 | 16.639 | 16.693 | 16.624–16.723 |
| E_project_title | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.147 | 11.074 | 22.035 | 10.925–23.498 |
| E_project_title | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.154 | 11.613 | 21.664 | 10.767–21.826 |
| E_project_title | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.950 | 14.554 | 18.607 | 10.504–22.777 |
| E_project_title | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.439 | 11.658 | 18.614 | 11.195–25.468 |
| E_project_title | warm | hierarchical | 2000 | open_book | PASS | 10 | 42.474 | 34.269 | 46.748 | 31.657–47.961 |
| E_project_title | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 44.443 | 38.032 | 47.062 | 36.579–49.207 |
| E_project_title | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.686 | 16.647 | 24.549 | 16.646–25.983 |
| E_project_title | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 14.971 | 13.219 | 22.194 | 12.892–22.499 |
| E_project_title | warm | hierarchical | 50 | close_book | PASS | 10 | 21.700 | 17.892 | 24.123 | 16.271–27.322 |
| E_project_title | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.608 | 16.694 | 16.591–16.700 |
| E_project_title | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.016 | 12.536 | 21.913 | 12.237–23.455 |
| E_project_title | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.134 | 12.525 | 21.684 | 12.338–21.760 |
| E_project_title | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 19.050 | 15.979 | 24.294 | 13.880–26.104 |
| E_project_title | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 15.875 | 8.912 | 18.714 | 8.088–24.317 |
| E_project_title | warm | hierarchical | 50 | open_book | PASS | 10 | 39.715 | 27.361 | 44.474 | 25.745–44.509 |
| E_project_title | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 40.191 | 35.022 | 44.108 | 28.168–44.965 |
| E_project_title | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.675 | 16.663 | 23.247 | 16.651–23.858 |
| F_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 24.556 | 21.689 | 28.068 | 20.972–28.946 |
| F_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.731 | 32.716 | 32.754 | 32.712–32.760 |
| F_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 121.421 | 96.719 | 142.044 | 91.988–155.336 |
| F_vos | warm | flat | 2000 | close_book | PASS | 10 | 79.813 | 75.804 | 84.024 | 75.280–87.407 |
| F_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.648 | 16.600 | 16.680 | 16.595–16.721 |
| F_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 66.172 | 65.548 | 102.910 | 64.792–111.060 |
| F_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 17.958 | 13.852 | 32.650 | 12.381–35.924 |
| F_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 66.189 | 65.712 | 86.688 | 62.872–94.742 |
| F_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 52.763 | 51.167 | 73.335 | 50.765–74.196 |
| F_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.712 | 3.264 | 12.218 | 3.142–13.897 |
| F_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 19.606 | 18.363 | 37.984 | 11.752–42.983 |
| F_vos | warm | flat | 2000 | open_book | PASS | 10 | 55.609 | 51.010 | 58.438 | 45.974–67.058 |
| F_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 50.627 | 48.878 | 56.031 | 46.894–56.040 |
| F_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.635 | 15.788 | 16.679 | 9.175–16.702 |
| F_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 273.406 | 258.236 | 288.576 | 254.444–292.368 |
| F_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 36.543 | 27.033 | 56.412 | 20.633–57.048 |
| F_vos | warm | flat | 50 | close_book | PASS | 10 | 34.768 | 32.162 | 48.353 | 31.344–63.500 |
| F_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.613 | 16.708 | 16.602–16.743 |
| F_vos | warm | flat | 50 | home_to_library | PASS | 10 | 32.594 | 28.466 | 45.266 | 28.174–48.249 |
| F_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.244 | 13.586 | 49.441 | 12.135–53.024 |
| F_vos | warm | flat | 50 | library_first_render | PASS | 10 | 44.255 | 32.470 | 58.531 | 29.970–81.414 |
| F_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.796 | 15.389 | 29.434 | 13.710–32.973 |
| F_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 11.909 | 4.135 | 17.568 | 3.861–28.509 |
| F_vos | warm | flat | 50 | library_sequential_paging | PASS | 4 | 86.997 | 41.133 | 132.442 | 23.357–150.039 |
| F_vos | warm | flat | 50 | open_book | PASS | 10 | 58.412 | 55.493 | 61.263 | 52.897–62.377 |
| F_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 61.261 | 57.069 | 63.448 | 52.618–65.451 |
| F_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.664 | 15.816 | 16.682 | 8.636–16.702 |
| F_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 198.195 | 194.608 | 201.781 | 193.711–202.678 |
| F_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.085 | 9.768 | 22.612 | 8.062–24.051 |
| F_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 39.927 | 35.332 | 47.605 | 34.177–48.401 |
| F_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.654 | 16.642 | 16.674 | 16.625–16.689 |
| F_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.761 | 32.656 | 32.803 | 32.569–32.851 |
| F_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.773 | 32.708 | 32.842 | 32.637–32.880 |
| F_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 14.171 | 10.475 | 22.874 | 9.424–23.626 |
| F_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 18.386 | 9.962 | 27.413 | 9.480–28.590 |
| F_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 47.436 | 38.516 | 56.524 | 38.492–60.306 |
| F_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 42.238 | 35.278 | 50.381 | 34.995–57.102 |
| F_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.657 | 15.930 | 16.679 | 9.825–16.690 |
| F_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.107 | 9.430 | 22.698 | 9.423–22.739 |
| F_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 29.635 | 27.397 | 30.829 | 27.395–31.199 |
| F_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.669 | 16.626 | 16.697 | 16.610–16.716 |
| F_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.752 | 32.709 | 32.824 | 32.701–32.852 |
| F_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.758 | 32.727 | 32.798 | 32.680–32.805 |
| F_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.610 | 15.835 | 22.734 | 9.512–24.407 |
| F_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.667 | 11.941 | 25.989 | 11.000–26.590 |
| F_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 54.071 | 52.356 | 55.105 | 52.334–55.168 |
| F_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 53.117 | 45.695 | 53.843 | 43.582–54.971 |
| F_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.662 | 16.645 | 17.620 | 16.628–25.936 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 24.080 | 23.856 | 24.469 | 23.800–24.566 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 28.583 | 28.516 | 34.318 | 28.499–35.752 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 149.208 | 147.377 | 149.513 | 144.059–157.865 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.060 | 15.450 | 16.497 | 13.877–19.395 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 36.085 | 31.806 | 95.745 | 30.635–175.147 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 162.319 | 152.941 | 183.599 | 144.985–209.783 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 17.445 | 15.187 | 30.216 | 11.652–42.886 |
| G_simpleui_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 37.145 | 34.815 | 57.787 | 34.711–58.807 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 22.576 | 21.096 | 69.123 | 21.010–69.890 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 23.391 | 21.291 | 24.830 | 20.830–25.658 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.764 | 16.678 | 17.225 | 16.328–17.287 |
| G_simpleui_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 17.826 | 16.561 | 31.372 | 15.617–31.528 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.307 | 16.394 | 39.690 | 11.509–41.628 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 59.707 | 50.915 | 75.057 | 50.270–77.758 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 29.933 | 26.802 | 50.340 | 26.632–51.151 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.471 | 5.614 | 9.216 | 5.109–13.241 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 15.904 | 9.638 | 28.980 | 8.065–31.555 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 121.118 | 56.403 | 134.761 | 53.747–142.779 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 71.293 | 63.986 | 78.207 | 62.443–78.730 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 38.753 | 37.050 | 44.727 | 37.009–45.961 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.565 | 16.500 | 17.060 | 16.190–17.190 |
| G_simpleui_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 260.307 | 254.469 | 266.144 | 253.010–267.603 |
| G_simpleui_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 14.912 | 8.920 | 16.341 | 4.621–16.616 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 149.277 | 147.845 | 149.566 | 122.431–157.717 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.064 | 15.106 | 16.864 | 8.722–17.416 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 19.703 | 18.918 | 40.621 | 17.383–45.938 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 148.924 | 146.639 | 152.531 | 146.464–152.660 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 16.879 | 11.976 | 21.672 | 9.929–22.453 |
| G_simpleui_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 30.108 | 28.183 | 45.677 | 27.400–47.137 |
| G_simpleui_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 23.440 | 22.569 | 29.990 | 22.375–82.910 |
| G_simpleui_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 31.041 | 29.111 | 31.836 | 21.051–31.879 |
| G_simpleui_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.770 | 16.645 | 17.265 | 16.311–17.344 |
| G_simpleui_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 19.840 | 18.133 | 36.665 | 17.566–37.924 |
| G_simpleui_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 20.023 | 10.951 | 35.914 | 9.448–40.776 |
| G_simpleui_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 52.900 | 43.996 | 66.951 | 43.831–69.451 |
| G_simpleui_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 21.096 | 19.129 | 39.459 | 18.550–40.734 |
| G_simpleui_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 9.888 | 6.711 | 14.111 | 6.576–26.573 |
| G_simpleui_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 10.908 | 8.366 | 23.660 | 7.600–24.527 |
| G_simpleui_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 65.794 | 58.473 | 91.972 | 55.810–106.836 |
| G_simpleui_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 67.590 | 57.350 | 77.228 | 48.751–78.037 |
| G_simpleui_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 18.921 | 18.093 | 19.971 | 17.584–20.806 |
| G_simpleui_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.578 | 16.105 | 16.668 | 15.988–17.064 |
| G_simpleui_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 268.422 | 264.137 | 272.707 | 263.066–273.778 |
| G_simpleui_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 10.482 | 3.942 | 13.847 | 3.941–15.890 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.167 | 147.530 | 150.269 | 143.791–154.815 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.098 | 14.746 | 16.999 | 8.838–21.337 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 34.710 | 32.303 | 61.393 | 30.175–62.167 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 166.570 | 152.285 | 180.326 | 149.367–233.538 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 17.994 | 14.047 | 33.999 | 13.726–43.977 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 17.160 | 16.140 | 32.977 | 14.598–35.223 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 21.826 | 20.436 | 24.834 | 20.287–37.373 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 29.939 | 26.263 | 30.876 | 22.009–31.047 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.746 | 16.656 | 17.280 | 16.263–17.344 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.662 | 16.549 | 26.525 | 16.187–29.756 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 34.285 | 26.332 | 50.431 | 26.295–52.939 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.502 | 12.766 | 31.410 | 12.641–31.788 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 15.195 | 12.463 | 29.079 | 12.324–31.896 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 73.198 | 56.718 | 120.367 | 55.549–157.542 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 71.240 | 61.603 | 76.890 | 58.320–77.928 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 30.916 | 28.876 | 33.350 | 28.436–37.671 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.552 | 16.478 | 17.045 | 16.199–17.056 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.628 | 15.226 | 16.668 | 2.761–16.679 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 149.142 | 146.772 | 149.672 | 126.854–156.930 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.976 | 15.326 | 16.552 | 6.317–17.790 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 21.234 | 19.619 | 41.227 | 18.795–46.290 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 150.468 | 143.981 | 166.943 | 140.548–181.925 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 15.280 | 12.940 | 26.280 | 12.473–29.446 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 15.806 | 12.829 | 34.095 | 12.231–35.951 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 22.589 | 21.185 | 33.351 | 21.183–66.227 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 29.553 | 23.488 | 31.437 | 22.457–31.941 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.755 | 16.632 | 17.165 | 16.240–17.304 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.660 | 16.387 | 28.016 | 16.368–28.275 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.793 | 25.570 | 48.838 | 24.604–51.165 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.632 | 11.938 | 28.870 | 11.797–29.258 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 12.325 | 10.309 | 17.857 | 5.886–28.463 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 76.292 | 50.724 | 92.028 | 48.572–101.578 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 54.759 | 46.112 | 62.627 | 35.239–66.106 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 23.328 | 20.759 | 26.457 | 20.138–30.571 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.571 | 16.113 | 16.645 | 16.088–16.926 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.641 | 15.422 | 16.710 | 4.604–16.726 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 14.586 | 14.400 | 17.129 | 14.353–17.765 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 13.968 | 12.754 | 14.282 | 12.451–14.360 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 149.238 | 145.243 | 153.568 | 142.787–156.889 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.095 | 14.506 | 16.877 | 12.861–22.005 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 19.274 | 11.954 | 45.067 | 11.820–50.682 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 152.202 | 145.177 | 161.938 | 142.890–170.446 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.014 | 13.057 | 20.101 | 11.371–31.263 |
| H_zenos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 42.984 | 39.178 | 63.751 | 38.450–69.108 |
| H_zenos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 24.386 | 20.933 | 62.975 | 20.524–71.719 |
| H_zenos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 14.609 | 8.429 | 16.560 | 6.757–16.906 |
| H_zenos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.899 | 15.875 | 17.233 | 14.152–17.799 |
| H_zenos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 16.696 | 16.675 | 16.768 | 16.667–16.795 |
| H_zenos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 13.601 | 7.507 | 31.772 | 6.369–32.062 |
| H_zenos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 18.799 | 17.117 | 20.021 | 16.540–20.300 |
| H_zenos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 19.216 | 16.782 | 33.629 | 16.321–33.747 |
| H_zenos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 11.500 | 4.821 | 32.319 | 4.346–33.259 |
| H_zenos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.053 | 7.171 | 31.350 | 6.402–31.872 |
| H_zenos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 77.614 | 57.704 | 112.096 | 54.492–162.323 |
| H_zenos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 75.277 | 43.340 | 90.207 | 41.233–92.380 |
| H_zenos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 17.554 | 17.174 | 26.524 | 16.845–28.858 |
| H_zenos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.362 | 16.270 | 16.928 | 15.853–17.143 |
| H_zenos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 208.420 | 201.764 | 215.076 | 200.100–216.740 |
| H_zenos_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 16.593 | 14.246 | 16.619 | 10.597–16.638 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 149.142 | 146.741 | 151.773 | 144.355–157.611 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.115 | 15.439 | 16.764 | 10.869–17.607 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 30.521 | 29.147 | 53.718 | 27.642–66.269 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 161.637 | 152.457 | 165.892 | 151.965–166.089 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 28.037 | 17.871 | 31.409 | 9.546–32.978 |
| H_zenos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 16.095 | 7.932 | 30.056 | 5.518–30.261 |
| H_zenos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 51.178 | 29.468 | 71.946 | 27.588–72.670 |
| H_zenos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 12.137 | 9.871 | 16.397 | 9.823–16.565 |
| H_zenos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.980 | 16.849 | 17.388 | 16.496–17.412 |
| H_zenos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 16.704 | 16.653 | 16.741 | 16.652–16.754 |
| H_zenos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.087 | 4.491 | 29.357 | 3.701–29.672 |
| H_zenos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 16.112 | 16.085 | 16.139 | 16.081–16.147 |
| H_zenos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.678 | 6.181 | 29.888 | 5.386–30.050 |
| H_zenos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.631 | 4.524 | 29.608 | 3.296–30.020 |
| H_zenos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 9 | 16.035 | 4.299 | 28.359 | 4.166–28.644 |
| H_zenos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 68.308 | 49.823 | 94.853 | 49.232–103.690 |
| H_zenos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 64.882 | 56.086 | 71.829 | 37.586–72.468 |
| H_zenos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 28.264 | 26.288 | 32.419 | 25.850–34.486 |
| H_zenos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.340 | 15.812 | 16.546 | 15.694–17.050 |
| H_zenos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 225.211 | 205.064 | 245.358 | 200.027–250.395 |
| H_zenos_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 16.583 | 16.347 | 16.660 | 14.998–16.673 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.203 | 146.566 | 151.454 | 145.123–152.353 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.099 | 15.572 | 16.811 | 13.211–17.536 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 17.865 | 11.654 | 36.592 | 9.791–47.577 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 152.792 | 145.319 | 162.683 | 141.843–174.388 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.016 | 11.290 | 28.811 | 9.642–33.138 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 13.160 | 10.061 | 30.909 | 9.532–31.154 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 27.318 | 22.309 | 68.713 | 20.801–70.374 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 16.253 | 12.409 | 18.363 | 11.003–32.892 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.950 | 16.815 | 17.650 | 16.203–17.768 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.709 | 16.672 | 16.728 | 16.529–16.747 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.124 | 16.049 | 16.244 | 15.950–16.537 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.278 | 9.319 | 30.769 | 8.776–32.887 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.056 | 12.187 | 18.440 | 10.195–34.456 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 87.493 | 46.431 | 94.439 | 40.692–95.893 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 67.029 | 41.541 | 71.368 | 37.622–80.832 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 17.151 | 16.649 | 22.435 | 14.192–32.790 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.362 | 16.192 | 16.767 | 15.351–16.977 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.616 | 16.605 | 16.672 | 16.568–16.677 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 149.288 | 148.791 | 149.922 | 147.107–151.742 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.077 | 14.676 | 16.771 | 5.670–17.960 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 34.968 | 30.124 | 51.907 | 29.037–64.911 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 159.293 | 148.944 | 168.451 | 148.711–169.086 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 31.007 | 16.194 | 37.767 | 15.571–40.206 |
| H_zenos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 14.108 | 10.640 | 28.280 | 10.510–28.470 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 28.091 | 27.446 | 29.725 | 27.284–31.310 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 12.696 | 11.632 | 15.175 | 11.255–15.329 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.957 | 16.846 | 17.718 | 16.477–17.764 |
| H_zenos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.712 | 16.609 | 16.766 | 16.493–16.794 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.094 | 16.008 | 16.167 | 15.987–16.214 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.651 | 10.169 | 28.372 | 9.559–28.987 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.663 | 7.580 | 28.861 | 4.600–29.662 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 72.635 | 51.928 | 83.776 | 46.471–85.284 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 65.491 | 55.015 | 69.216 | 36.180–74.611 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 32.266 | 30.430 | 38.079 | 28.905–43.162 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.340 | 15.665 | 16.874 | 15.107–20.522 |
| H_zenos_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.633 | 16.599 | 16.650 | 16.570–16.674 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 21.420 | 18.581 | 27.401 | 17.871–28.896 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.727 | 32.722 | 32.731 | 32.721–32.732 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 150.697 | 147.547 | 167.590 | 145.303–184.037 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 17.518 | 14.985 | 24.246 | 14.082–41.692 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 33.129 | 30.635 | 64.281 | 28.726–79.055 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 173.597 | 156.003 | 195.734 | 148.889–225.556 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 53.599 | 45.297 | 74.468 | 34.876–109.920 |
| I_vos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 126.481 | 94.720 | 149.159 | 87.227–157.413 |
| I_vos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 81.045 | 76.137 | 213.401 | 71.732–217.878 |
| I_vos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 6.148 | 5.779 | 7.905 | 5.010–14.842 |
| I_vos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.660 | 16.539 | 17.367 | 15.947–17.484 |
| I_vos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 66.108 | 64.707 | 95.683 | 64.238–107.583 |
| I_vos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 19.729 | 13.558 | 49.213 | 12.604–54.247 |
| I_vos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 66.100 | 60.907 | 91.967 | 59.274–93.314 |
| I_vos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 50.407 | 47.671 | 70.969 | 47.107–71.257 |
| I_vos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 13.393 | 4.478 | 27.594 | 3.087–32.682 |
| I_vos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 20.285 | 16.702 | 47.326 | 13.793–49.513 |
| I_vos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 156.241 | 110.616 | 313.546 | 99.576–355.106 |
| I_vos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 101.130 | 79.738 | 122.143 | 74.114–130.021 |
| I_vos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 34.641 | 32.885 | 35.663 | 31.967–42.474 |
| I_vos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.660 | 15.880 | 16.749 | 15.862–17.493 |
| I_vos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 331.565 | 331.303 | 331.827 | 331.237–331.893 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 149.381 | 148.195 | 155.031 | 143.164–167.510 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.122 | 15.198 | 16.611 | 9.522–18.496 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 28.380 | 22.701 | 51.062 | 21.756–57.630 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 152.700 | 149.154 | 163.847 | 148.934–165.476 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 18.649 | 15.514 | 30.601 | 15.449–40.398 |
| I_vos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 29.188 | 27.121 | 51.856 | 26.677–53.102 |
| I_vos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 38.434 | 32.235 | 111.331 | 31.166–117.702 |
| I_vos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 14.043 | 11.297 | 15.023 | 7.260–15.606 |
| I_vos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.668 | 15.943 | 16.757 | 15.880–17.393 |
| I_vos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 32.676 | 31.523 | 35.662 | 30.094–47.698 |
| I_vos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.294 | 13.470 | 49.419 | 12.210–66.668 |
| I_vos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 40.386 | 37.948 | 84.493 | 37.252–90.520 |
| I_vos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.631 | 15.653 | 29.820 | 14.251–30.003 |
| I_vos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 13.703 | 4.190 | 29.659 | 3.053–30.672 |
| I_vos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 4 | 56.308 | 23.173 | 128.550 | 18.467–150.016 |
| I_vos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 67.573 | 62.763 | 116.444 | 60.127–118.266 |
| I_vos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 63.105 | 49.984 | 68.284 | 46.877–73.392 |
| I_vos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 22.622 | 21.132 | 27.464 | 20.715–29.706 |
| I_vos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.669 | 16.567 | 17.400 | 15.866–17.442 |
| I_vos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 286.406 | 227.196 | 345.616 | 212.394–360.418 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.222 | 147.009 | 149.747 | 143.940–153.915 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.066 | 15.414 | 16.765 | 6.390–18.156 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 32.511 | 29.634 | 50.470 | 29.292–55.747 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 163.131 | 151.605 | 171.752 | 149.018–182.220 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 43.794 | 38.708 | 56.591 | 15.311–58.172 |
| I_vos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.052 | 8.522 | 24.099 | 7.447–25.380 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 36.583 | 32.910 | 38.070 | 30.515–38.528 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 14.582 | 11.188 | 16.114 | 9.023–16.269 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.666 | 16.570 | 17.411 | 15.931–17.446 |
| I_vos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.775 | 32.755 | 32.786 | 32.750–32.806 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.771 | 32.743 | 32.790 | 32.739–32.799 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 13.935 | 10.991 | 23.541 | 8.593–23.809 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.261 | 9.620 | 28.583 | 8.774–29.069 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 54.075 | 52.277 | 63.633 | 49.633–65.996 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 57.281 | 41.903 | 66.008 | 41.694–71.678 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 27.142 | 24.853 | 31.118 | 24.030–33.506 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.654 | 16.560 | 16.741 | 15.840–17.402 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 149.399 | 147.878 | 152.419 | 145.012–161.493 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.566 | 14.227 | 23.266 | 13.673–29.232 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 24.002 | 20.251 | 39.872 | 19.949–47.995 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 155.919 | 148.767 | 163.176 | 145.843–163.689 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 30.928 | 26.800 | 40.836 | 25.334–40.868 |
| I_vos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.082 | 9.311 | 22.913 | 9.266–22.940 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 32.102 | 26.118 | 62.036 | 26.098–70.784 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 13.707 | 7.946 | 15.514 | 7.554–16.289 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.643 | 16.556 | 17.200 | 15.892–17.435 |
| I_vos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.756 | 32.727 | 32.793 | 32.714–32.795 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.761 | 32.724 | 32.800 | 32.700–32.828 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.639 | 15.553 | 23.503 | 9.895–24.269 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.669 | 12.992 | 26.312 | 8.534–26.680 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 72.677 | 54.371 | 77.165 | 52.542–77.565 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 59.751 | 54.551 | 64.590 | 51.663–67.578 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 21.560 | 20.183 | 22.429 | 19.675–22.793 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.672 | 16.568 | 17.115 | 15.933–17.372 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 22.165 | 21.503 | 23.654 | 21.338–24.026 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 29.765 | 28.730 | 31.363 | 28.471–31.762 |
| J_simpleui_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 95.071 | 87.156 | 134.120 | 82.745–150.809 |
| J_simpleui_vos | warm | flat | 2000 | close_book | PASS | 10 | 22.489 | 21.100 | 24.768 | 20.856–32.396 |
| J_simpleui_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.759 | 16.712 | 16.844 | 16.699–16.854 |
| J_simpleui_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 18.297 | 16.626 | 21.450 | 16.470–32.993 |
| J_simpleui_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 21.432 | 19.304 | 47.255 | 14.936–55.282 |
| J_simpleui_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 67.346 | 64.290 | 83.911 | 63.385–100.743 |
| J_simpleui_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 57.513 | 53.256 | 78.440 | 52.701–85.680 |
| J_simpleui_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 10.037 | 5.585 | 15.450 | 5.475–34.306 |
| J_simpleui_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.090 | 10.043 | 46.992 | 8.687–66.166 |
| J_simpleui_vos | warm | flat | 2000 | open_book | PASS | 10 | 64.608 | 62.037 | 66.296 | 49.607–67.312 |
| J_simpleui_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 62.996 | 62.661 | 64.309 | 62.461–65.584 |
| J_simpleui_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.584 | 16.464 | 16.630 | 16.421–16.676 |
| J_simpleui_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 305.888 | 301.077 | 310.698 | 299.874–311.901 |
| J_simpleui_vos | warm | flat | 2000 | start_to_home | PASS | 10 | 15.375 | 11.712 | 16.485 | 3.333–16.543 |
| J_simpleui_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 47.490 | 44.673 | 60.501 | 40.291–63.305 |
| J_simpleui_vos | warm | flat | 50 | close_book | PASS | 10 | 29.005 | 27.957 | 32.636 | 26.972–36.584 |
| J_simpleui_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.697 | 16.666 | 16.772 | 16.645–16.782 |
| J_simpleui_vos | warm | flat | 50 | home_to_library | PASS | 10 | 19.577 | 18.802 | 32.006 | 17.458–33.705 |
| J_simpleui_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 19.163 | 17.400 | 31.107 | 17.060–39.431 |
| J_simpleui_vos | warm | flat | 50 | library_first_render | PASS | 10 | 35.194 | 32.728 | 47.980 | 32.292–50.319 |
| J_simpleui_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 29.252 | 26.420 | 40.382 | 26.216–41.316 |
| J_simpleui_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 6.489 | 5.883 | 14.754 | 5.444–16.558 |
| J_simpleui_vos | warm | flat | 50 | library_sequential_paging | PASS | 5 | 11.504 | 10.919 | 26.850 | 10.869–32.928 |
| J_simpleui_vos | warm | flat | 50 | open_book | PASS | 10 | 58.416 | 57.809 | 59.856 | 56.832–60.414 |
| J_simpleui_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 58.896 | 57.745 | 62.800 | 57.642–64.253 |
| J_simpleui_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.542 | 15.673 | 16.583 | 8.532–16.590 |
| J_simpleui_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 306.702 | 300.408 | 312.996 | 298.834–314.570 |
| J_simpleui_vos | warm | flat | 50 | start_to_home | PASS | 10 | 13.312 | 4.814 | 15.931 | 3.669–16.552 |
| J_simpleui_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.434 | 9.364 | 27.336 | 8.885–29.887 |
| J_simpleui_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 23.653 | 20.756 | 34.485 | 20.100–52.814 |
| J_simpleui_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.738 | 16.689 | 16.832 | 16.681–16.858 |
| J_simpleui_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.666 | 16.224 | 28.207 | 12.747–33.417 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.823 | 31.554 | 33.866 | 27.431–38.052 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 12.224 | 9.544 | 23.516 | 8.001–32.832 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 9 | 24.970 | 13.952 | 31.695 | 6.170–32.746 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 57.044 | 41.595 | 68.970 | 39.311–83.002 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 59.337 | 46.156 | 72.512 | 44.728–76.196 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.562 | 15.434 | 16.586 | 8.454–16.626 |
| J_simpleui_vos | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.627 | 15.359 | 16.656 | 4.389–16.687 |
| J_simpleui_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 13.002 | 10.243 | 28.683 | 10.014–30.381 |
| J_simpleui_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 30.413 | 25.512 | 33.023 | 24.144–37.518 |
| J_simpleui_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.719 | 16.673 | 16.759 | 16.669–16.800 |
| J_simpleui_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.642 | 16.347 | 28.578 | 15.815–29.321 |
| J_simpleui_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.764 | 31.038 | 34.478 | 30.278–35.201 |
| J_simpleui_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.329 | 10.431 | 28.512 | 10.361–28.679 |
| J_simpleui_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 6 | 16.437 | 6.249 | 26.489 | 5.492–36.353 |
| J_simpleui_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 60.303 | 59.460 | 61.890 | 59.160–64.484 |
| J_simpleui_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 60.207 | 56.398 | 62.412 | 36.744–64.119 |
| J_simpleui_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.565 | 15.660 | 16.575 | 8.006–16.576 |
| J_simpleui_vos | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.633 | 15.313 | 16.682 | 3.732–16.727 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 23.254 | 23.216 | 25.043 | 23.207–25.490 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 25.422 | 21.100 | 25.927 | 20.020–26.053 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 149.116 | 148.031 | 150.345 | 144.335–154.069 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.102 | 15.580 | 16.585 | 5.155–18.117 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 23.600 | 17.757 | 43.973 | 17.379–50.500 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 169.486 | 153.966 | 186.972 | 144.495–211.857 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 27.944 | 16.071 | 33.519 | 14.069–45.101 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 105.778 | 93.301 | 131.704 | 93.179–132.758 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 21.437 | 20.604 | 26.969 | 20.528–64.836 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 24.270 | 21.312 | 26.788 | 20.060–28.087 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.741 | 16.648 | 17.103 | 16.170–17.279 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 17.648 | 16.115 | 31.892 | 15.821–33.280 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 21.773 | 17.772 | 44.975 | 16.243–56.621 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 65.811 | 59.166 | 86.096 | 53.817–89.019 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 67.029 | 52.376 | 89.813 | 50.278–97.726 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.551 | 5.750 | 12.680 | 5.520–15.269 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.114 | 10.524 | 49.408 | 8.961–53.637 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 115.228 | 98.751 | 138.768 | 72.628–140.660 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 69.387 | 57.817 | 91.498 | 55.320–116.478 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 34.492 | 32.010 | 37.028 | 27.263–42.252 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.610 | 16.538 | 17.057 | 16.288–17.074 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 339.610 | 327.635 | 351.584 | 324.642–354.577 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 13.593 | 4.713 | 16.526 | 4.078–16.620 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 149.233 | 146.784 | 149.986 | 123.491–158.252 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.046 | 15.092 | 16.870 | 5.840–18.220 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 19.891 | 16.198 | 41.706 | 15.538–46.014 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 148.656 | 146.355 | 151.777 | 144.965–151.789 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 16.058 | 11.732 | 21.254 | 10.378–22.159 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 45.481 | 38.279 | 61.225 | 35.893–74.186 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 23.168 | 21.521 | 24.327 | 20.995–24.849 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 30.159 | 22.350 | 32.643 | 21.994–33.028 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.706 | 16.202 | 16.816 | 15.520–17.324 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 20.090 | 17.423 | 33.566 | 17.033–36.108 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 18.601 | 17.085 | 31.485 | 14.406–54.886 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 33.221 | 32.499 | 47.411 | 32.330–60.232 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 27.431 | 22.629 | 36.474 | 22.183–41.728 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 11.727 | 5.752 | 14.991 | 5.320–15.134 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 15.258 | 11.659 | 26.446 | 11.445–32.585 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 97.677 | 62.753 | 122.744 | 59.842–140.321 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 66.136 | 55.116 | 77.269 | 43.863–85.239 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 18.144 | 17.018 | 21.203 | 16.919–25.048 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.587 | 15.950 | 16.646 | 15.819–16.980 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 304.986 | 303.768 | 306.203 | 303.464–306.507 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 14.221 | 10.010 | 16.422 | 3.193–16.548 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.346 | 148.531 | 150.124 | 147.572–161.100 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.079 | 14.114 | 16.680 | 9.502–21.013 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 13.899 | 11.837 | 21.055 | 11.697–44.305 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 152.314 | 145.819 | 163.454 | 142.538–197.759 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.097 | 14.081 | 20.361 | 11.552–23.020 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 14.303 | 9.945 | 28.332 | 8.385–29.415 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 21.553 | 20.843 | 22.020 | 20.513–22.552 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 32.946 | 30.185 | 33.142 | 19.261–33.599 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.712 | 16.643 | 17.137 | 16.333–17.174 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.659 | 16.508 | 29.396 | 16.188–30.434 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.758 | 29.245 | 36.261 | 28.697–36.834 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 11.585 | 9.767 | 25.772 | 8.568–30.173 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 9 | 14.833 | 6.008 | 27.415 | 5.559–30.453 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 72.571 | 48.891 | 86.017 | 46.992–97.391 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 70.232 | 42.323 | 75.400 | 40.399–75.465 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 17.028 | 16.866 | 26.170 | 16.825–28.878 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.558 | 16.171 | 17.713 | 16.092–23.461 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.647 | 15.325 | 16.678 | 3.932–16.738 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 149.145 | 148.113 | 150.466 | 139.287–158.953 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.017 | 15.264 | 16.680 | 6.851–18.025 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 26.410 | 22.604 | 49.814 | 21.097–57.822 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 155.891 | 149.584 | 176.338 | 149.292–179.768 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 15.020 | 13.171 | 26.151 | 12.564–29.561 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 14.448 | 11.991 | 30.260 | 9.933–37.552 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 23.151 | 22.605 | 28.055 | 22.383–65.383 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 30.897 | 24.732 | 32.601 | 23.496–32.875 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.771 | 16.637 | 16.843 | 16.300–17.166 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.630 | 16.065 | 29.953 | 13.104–33.905 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.763 | 30.387 | 35.087 | 28.481–36.925 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.632 | 10.192 | 30.393 | 10.142–35.724 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 6 | 14.742 | 6.466 | 27.346 | 5.390–37.978 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 66.149 | 60.527 | 108.273 | 59.866–117.430 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 62.898 | 44.570 | 74.328 | 43.850–78.514 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 27.401 | 25.354 | 29.934 | 24.795–33.747 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.550 | 16.053 | 16.642 | 16.025–16.874 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.581 | 14.993 | 16.656 | 3.858–16.687 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 23.560 | 22.325 | 27.134 | 22.016–28.027 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 28.912 | 25.341 | 31.917 | 24.448–32.668 |
| L_project_title_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 100.090 | 80.626 | 117.776 | 76.454–128.507 |
| L_project_title_vos | warm | flat | 2000 | close_book | PASS | 10 | 85.250 | 71.593 | 94.099 | 67.330–95.111 |
| L_project_title_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.663 | 16.638 | 16.684 | 16.620–16.687 |
| L_project_title_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 67.400 | 65.699 | 84.623 | 64.449–86.745 |
| L_project_title_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.263 | 12.272 | 28.233 | 10.278–37.831 |
| L_project_title_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 69.296 | 64.062 | 85.685 | 62.888–92.045 |
| L_project_title_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 49.531 | 44.687 | 59.809 | 44.606–59.870 |
| L_project_title_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.027 | 3.428 | 8.413 | 3.395–15.796 |
| L_project_title_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.543 | 14.574 | 29.493 | 13.234–32.876 |
| L_project_title_vos | warm | flat | 2000 | open_book | PASS | 10 | 57.791 | 50.206 | 81.811 | 50.156–99.191 |
| L_project_title_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 47.908 | 45.398 | 53.185 | 45.268–53.293 |
| L_project_title_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.627 | 13.732 | 16.663 | 9.984–16.671 |
| L_project_title_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 218.961 | 195.803 | 242.118 | 190.014–247.907 |
| L_project_title_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 27.643 | 22.045 | 39.815 | 21.083–40.933 |
| L_project_title_vos | warm | flat | 50 | close_book | PASS | 10 | 43.207 | 39.993 | 55.659 | 39.034–55.726 |
| L_project_title_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.648 | 16.629 | 16.684 | 16.625–16.710 |
| L_project_title_vos | warm | flat | 50 | home_to_library | PASS | 10 | 34.596 | 32.972 | 40.453 | 32.581–40.575 |
| L_project_title_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 19.418 | 10.328 | 30.272 | 7.963–30.566 |
| L_project_title_vos | warm | flat | 50 | library_first_render | PASS | 10 | 35.917 | 33.270 | 42.990 | 32.798–45.125 |
| L_project_title_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.943 | 16.522 | 24.271 | 15.106–25.041 |
| L_project_title_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.266 | 7.983 | 23.184 | 7.599–23.899 |
| L_project_title_vos | warm | flat | 50 | library_sequential_paging | PASS | 7 | 15.904 | 12.171 | 19.395 | 10.688–24.047 |
| L_project_title_vos | warm | flat | 50 | open_book | PASS | 10 | 48.884 | 44.555 | 51.759 | 43.344–51.821 |
| L_project_title_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 45.157 | 34.951 | 51.858 | 34.360–52.270 |
| L_project_title_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.649 | 15.800 | 16.683 | 8.380–16.705 |
| L_project_title_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 220.783 | 207.745 | 233.821 | 204.485–237.080 |
| L_project_title_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 14.014 | 13.006 | 23.585 | 12.449–26.870 |
| L_project_title_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 40.556 | 38.683 | 44.043 | 38.376–44.111 |
| L_project_title_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.664 | 16.652 | 16.683 | 16.645–16.693 |
| L_project_title_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.742 | 26.263 | 39.240 | 24.677–40.816 |
| L_project_title_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.755 | 27.386 | 39.715 | 26.009–41.907 |
| L_project_title_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.269 | 11.668 | 17.511 | 10.038–25.246 |
| L_project_title_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.809 | 12.586 | 25.381 | 8.999–27.960 |
| L_project_title_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 50.455 | 46.599 | 61.237 | 44.814–61.600 |
| L_project_title_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 48.773 | 45.287 | 58.739 | 40.908–59.959 |
| L_project_title_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.639 | 15.808 | 16.682 | 8.496–16.702 |
| L_project_title_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 19.777 | 16.805 | 27.177 | 15.918–27.524 |
| L_project_title_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 40.502 | 34.068 | 53.382 | 30.123–55.113 |
| L_project_title_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.645 | 16.616 | 16.679 | 16.603–16.687 |
| L_project_title_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.785 | 26.752 | 38.814 | 26.535–38.931 |
| L_project_title_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.736 | 26.133 | 39.445 | 25.048–40.531 |
| L_project_title_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 18.944 | 10.992 | 24.900 | 10.978–24.913 |
| L_project_title_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.247 | 10.300 | 24.495 | 5.493–25.744 |
| L_project_title_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 50.316 | 48.124 | 54.064 | 47.528–55.015 |
| L_project_title_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 52.540 | 47.461 | 54.454 | 45.666–54.900 |
| L_project_title_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.691 | 16.624 | 17.516 | 16.612–24.691 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 17.245 | 17.067 | 17.300 | 17.022–17.314 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 16.109 | 16.019 | 16.112 | 15.996–16.113 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 2.620 | 2.404 | 4.724 | 2.350–5.250 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 12.978 | 10.741 | 15.459 | 10.182–16.079 |
| N_m1n1mal | warm | flat | 2000 | change_sort_mode | PASS | 10 | 16.068 | 15.861 | 16.120 | 15.464–16.143 |
| N_m1n1mal | warm | flat | 2000 | close_book | PASS | 10 | 68.598 | 45.429 | 90.921 | 43.469–93.112 |
| N_m1n1mal | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.642 | 16.615 | 16.770 | 16.597–17.318 |
| N_m1n1mal | warm | flat | 2000 | home_to_library | PASS | 10 | 16.063 | 15.958 | 16.231 | 15.795–16.339 |
| N_m1n1mal | warm | flat | 2000 | library_cached_paging | PASS | 30 | 16.096 | 15.950 | 16.205 | 13.010–19.143 |
| N_m1n1mal | warm | flat | 2000 | library_first_render | PASS | 10 | 16.127 | 16.023 | 16.202 | 15.962–16.668 |
| N_m1n1mal | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.645 | 16.613 | 16.710 | 16.555–16.726 |
| N_m1n1mal | warm | flat | 2000 | library_folder_enter | PASS | 10 | 16.616 | 16.573 | 16.660 | 16.568–16.699 |
| N_m1n1mal | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.102 | 15.885 | 16.172 | 5.505–16.180 |
| N_m1n1mal | warm | flat | 2000 | open_book | PASS | 10 | 41.705 | 40.267 | 66.034 | 40.241–68.631 |
| N_m1n1mal | warm | flat | 2000 | open_book_minimal | PASS | 10 | 41.731 | 40.677 | 50.525 | 40.504–51.456 |
| N_m1n1mal | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.656 | 15.974 | 18.603 | 9.946–35.628 |
| N_m1n1mal | warm | flat | 2000 | repeated_nav | PASS | 2 | 166.023 | 165.995 | 166.051 | 165.988–166.058 |
| N_m1n1mal | warm | flat | 50 | change_sort_mode | PASS | 10 | 15.992 | 15.856 | 16.131 | 15.839–16.145 |
| N_m1n1mal | warm | flat | 50 | close_book | PASS | 10 | 19.017 | 17.962 | 29.749 | 16.880–29.811 |
| N_m1n1mal | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.660 | 16.608 | 16.690 | 16.599–16.710 |
| N_m1n1mal | warm | flat | 50 | home_to_library | PASS | 10 | 16.119 | 15.937 | 16.228 | 15.776–16.292 |
| N_m1n1mal | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.082 | 15.976 | 16.195 | 15.884–16.670 |
| N_m1n1mal | warm | flat | 50 | library_first_render | PASS | 10 | 16.157 | 15.940 | 16.238 | 15.908–16.249 |
| N_m1n1mal | warm | flat | 50 | library_folder_back | PASS | 10 | 16.641 | 16.613 | 16.679 | 16.588–16.707 |
| N_m1n1mal | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.652 | 16.349 | 16.708 | 14.116–16.739 |
| N_m1n1mal | warm | flat | 50 | library_sequential_paging | PASS | 8 | 16.109 | 14.135 | 16.153 | 9.754–16.174 |
| N_m1n1mal | warm | flat | 50 | open_book | PASS | 10 | 47.710 | 44.624 | 48.727 | 30.957–49.188 |
| N_m1n1mal | warm | flat | 50 | open_book_minimal | PASS | 10 | 47.823 | 32.428 | 49.343 | 31.907–54.830 |
| N_m1n1mal | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.669 | 16.636 | 24.132 | 16.636–24.338 |
| N_m1n1mal | warm | flat | 50 | repeated_nav | PASS | 2 | 166.089 | 166.070 | 166.109 | 166.065–166.114 |
| N_m1n1mal | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.109 | 16.032 | 16.535 | 16.032–19.132 |
| N_m1n1mal | warm | hierarchical | 2000 | close_book | PASS | 10 | 26.126 | 17.209 | 42.172 | 16.473–43.085 |
| N_m1n1mal | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.646 | 16.626 | 16.683 | 16.625–16.709 |
| N_m1n1mal | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.169 | 15.949 | 16.293 | 15.927–16.306 |
| N_m1n1mal | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.088 | 15.874 | 16.299 | 15.841–16.483 |
| N_m1n1mal | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.666 | 16.595 | 16.750 | 16.513–16.856 |
| N_m1n1mal | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.657 | 16.626 | 16.708 | 16.611–16.763 |
| N_m1n1mal | warm | hierarchical | 2000 | open_book | PASS | 10 | 43.215 | 35.914 | 57.265 | 33.811–62.888 |
| N_m1n1mal | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 45.071 | 37.033 | 56.784 | 34.766–68.081 |
| N_m1n1mal | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.636 | 7.005 | 16.659 | 5.773–16.687 |
| N_m1n1mal | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.100 | 15.999 | 16.482 | 15.905–18.646 |
| N_m1n1mal | warm | hierarchical | 50 | close_book | PASS | 10 | 19.370 | 18.202 | 21.924 | 17.479–22.285 |
| N_m1n1mal | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.645 | 16.677 | 16.631–16.696 |
| N_m1n1mal | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.087 | 15.866 | 16.360 | 15.594–16.418 |
| N_m1n1mal | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.137 | 15.894 | 16.263 | 15.653–16.268 |
| N_m1n1mal | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.645 | 16.612 | 16.701 | 16.607–16.769 |
| N_m1n1mal | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.655 | 16.628 | 16.696 | 16.595–16.710 |
| N_m1n1mal | warm | hierarchical | 50 | open_book | PASS | 10 | 42.909 | 33.789 | 48.047 | 33.131–48.583 |
| N_m1n1mal | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 37.896 | 33.729 | 52.967 | 32.867–57.959 |
| N_m1n1mal | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.639 | 9.512 | 16.659 | 9.446–16.680 |
| O_cyberui | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 16.665 | 16.623 | 16.672 | 16.613–16.674 |
| O_cyberui | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 16.125 | 16.113 | 16.135 | 16.110–16.137 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.018 | 7.088 | 9.011 | 6.856–9.259 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 6.570 | 4.181 | 13.488 | 3.584–15.218 |
| O_cyberui | warm | flat | 2000 | change_sort_mode | PASS | 10 | 16.101 | 14.455 | 19.018 | 8.941–40.933 |
| O_cyberui | warm | flat | 2000 | close_book | PASS | 10 | 9.933 | 9.609 | 15.292 | 9.117–16.007 |
| O_cyberui | warm | flat | 2000 | home_to_library | PASS | 10 | 16.666 | 16.638 | 16.670 | 16.632–16.699 |
| O_cyberui | warm | flat | 2000 | library_cached_paging | PASS | 30 | 15.959 | 15.839 | 16.115 | 7.565–24.379 |
| O_cyberui | warm | flat | 2000 | library_first_render | PASS | 10 | 15.988 | 15.976 | 16.016 | 15.966–16.045 |
| O_cyberui | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.652 | 16.629 | 16.711 | 16.622–16.932 |
| O_cyberui | warm | flat | 2000 | library_folder_enter | PASS | 10 | 16.669 | 16.641 | 16.721 | 16.630–17.014 |
| O_cyberui | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.041 | 15.995 | 16.101 | 15.984–16.132 |
| O_cyberui | warm | flat | 2000 | open_book | PASS | 10 | 50.449 | 48.009 | 53.302 | 47.260–54.555 |
| O_cyberui | warm | flat | 2000 | open_book_minimal | PASS | 10 | 48.260 | 46.130 | 54.570 | 45.966–55.067 |
| O_cyberui | warm | flat | 2000 | repeated_nav | PASS | 2 | 166.716 | 166.675 | 166.758 | 166.665–166.768 |
| O_cyberui | warm | flat | 2000 | start_to_home | PASS | 10 | 16.641 | 16.620 | 16.655 | 16.594–16.664 |
| O_cyberui | warm | flat | 50 | change_sort_mode | PASS | 10 | 16.120 | 16.017 | 16.200 | 15.804–16.433 |
| O_cyberui | warm | flat | 50 | close_book | PASS | 10 | 6.776 | 6.441 | 8.022 | 6.273–8.258 |
| O_cyberui | warm | flat | 50 | home_to_library | PASS | 10 | 16.675 | 16.644 | 16.693 | 16.643–16.706 |
| O_cyberui | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.116 | 16.069 | 16.146 | 15.984–16.624 |
| O_cyberui | warm | flat | 50 | library_first_render | PASS | 10 | 16.078 | 16.018 | 16.112 | 16.002–16.120 |
| O_cyberui | warm | flat | 50 | library_folder_back | PASS | 10 | 16.657 | 16.613 | 16.719 | 16.588–17.092 |
| O_cyberui | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.675 | 16.664 | 19.148 | 16.663–21.711 |
| O_cyberui | warm | flat | 50 | library_sequential_paging | PASS | 6 | 16.100 | 16.079 | 16.394 | 16.066–16.681 |
| O_cyberui | warm | flat | 50 | open_book | PASS | 10 | 45.333 | 43.293 | 48.366 | 41.069–48.707 |
| O_cyberui | warm | flat | 50 | open_book_minimal | PASS | 10 | 44.805 | 43.395 | 47.305 | 40.728–47.512 |
| O_cyberui | warm | flat | 50 | repeated_nav | PASS | 2 | 166.749 | 166.719 | 166.779 | 166.712–166.786 |
| O_cyberui | warm | flat | 50 | start_to_home | PASS | 10 | 16.636 | 16.593 | 16.661 | 16.574–16.665 |
| O_cyberui | warm | hierarchical | 2000 | close_book | PASS | 10 | 8.422 | 7.323 | 8.905 | 6.441–9.754 |
| O_cyberui | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.657 | 15.670 | 16.697 | 7.257–16.711 |
| O_cyberui | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 15.941 | 15.869 | 16.003 | 15.846–16.007 |
| O_cyberui | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.646 | 15.813 | 16.673 | 8.527–16.718 |
| O_cyberui | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.685 | 16.650 | 16.865 | 16.649–18.226 |
| O_cyberui | warm | hierarchical | 2000 | open_book | PASS | 10 | 60.389 | 59.099 | 62.588 | 58.838–62.617 |
| O_cyberui | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 60.555 | 57.867 | 61.085 | 57.517–61.155 |
| O_cyberui | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.665 | 16.655 | 16.680 | 16.651–16.689 |
| O_cyberui | warm | hierarchical | 50 | close_book | PASS | 10 | 8.982 | 8.327 | 9.688 | 8.188–10.421 |
| O_cyberui | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.665 | 16.648 | 16.684 | 16.637–16.688 |
| O_cyberui | warm | hierarchical | 50 | library_first_render | PASS | 10 | 15.910 | 15.890 | 15.972 | 15.875–16.012 |
| O_cyberui | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.670 | 16.657 | 16.700 | 16.657–16.722 |
| O_cyberui | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.647 | 16.616 | 16.683 | 16.611–16.687 |
| O_cyberui | warm | hierarchical | 50 | open_book | PASS | 10 | 59.630 | 57.341 | 60.618 | 57.045–62.445 |
| O_cyberui | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 58.182 | 57.569 | 60.491 | 57.507–61.504 |
| O_cyberui | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.654 | 16.614 | 16.684 | 16.539–16.705 |
| A_stock | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 10.439 | 10.439 | 10.439 | 10.439–10.439 |
| A_stock | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 15.772 | 15.772 | 15.772 | 15.772–15.772 |
| B_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 10.116 | 10.116 | 10.116 | 10.116–10.116 |
| B_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 10.456 | 10.456 | 10.456 | 10.456–10.456 |
| C_simpleui | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 16.632 | 16.632 | 16.632 | 16.632–16.632 |
| C_simpleui | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.854 | 32.854 | 32.854 | 32.854–32.854 |
| D_zenos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 14.422 | 14.422 | 14.422 | 14.422–14.422 |
| D_zenos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 11.415 | 11.415 | 11.415 | 11.415–11.415 |
| E_project_title | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 11.984 | 11.984 | 11.984 | 11.984–11.984 |
| E_project_title | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 10.581 | 10.581 | 10.581 | 10.581–10.581 |
| F_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 29.289 | 29.289 | 29.289 | 29.289–29.289 |
| F_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.689 | 32.689 | 32.689 | 32.689–32.689 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 19.538 | 19.538 | 19.538 | 19.538–19.538 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 30.418 | 30.418 | 30.418 | 30.418–30.418 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 17.753 | 17.753 | 17.753 | 17.753–17.753 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 13.704 | 13.704 | 13.704 | 13.704–13.704 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 13.811 | 13.811 | 13.811 | 13.811–13.811 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.240 | 32.240 | 32.240 | 32.240–32.240 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 15.667 | 15.667 | 15.667 | 15.667–15.667 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 20.577 | 20.577 | 20.577 | 20.577–20.577 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 15.389 | 15.389 | 15.389 | 15.389–15.389 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 20.957 | 20.957 | 20.957 | 20.957–20.957 |
| L_project_title_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 27.088 | 27.088 | 27.088 | 27.088–27.088 |
| L_project_title_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.689 | 32.689 | 32.689 | 32.689–32.689 |
| N_m1n1mal | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 17.047 | 17.047 | 17.047 | 17.047–17.047 |
| N_m1n1mal | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 16.246 | 16.246 | 16.246 | 16.246–16.246 |
| O_cyberui | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 16.667 | 16.667 | 16.667 | 16.667–16.667 |
| O_cyberui | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 16.092 | 16.092 | 16.092 | 16.092–16.092 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 207.573 | 206.274 | 209.181 | 205.950–209.583 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 231.980 | 229.318 | 239.040 | 228.653–240.805 |
| A_stock | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 235.607 | 233.095 | 243.196 | 232.467–245.093 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 244.369 | 241.799 | 251.783 | 241.156–253.636 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 179.135 | 172.804 | 192.219 | 171.222–195.490 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 211.516 | 194.543 | 220.888 | 190.299–223.231 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 215.443 | 198.430 | 224.918 | 194.177–227.286 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 224.375 | 207.062 | 233.536 | 202.734–235.826 |
| A_stock | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 296.985 | 296.985 | 296.985 | 296.985–296.985 |
| A_stock | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3413.985 | 3413.985 | 3413.985 | 3413.985–3413.985 |
| A_stock | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 18009.679 | 18009.679 | 18009.679 | 18009.679–18009.679 |
| A_stock | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 18259.068 | 18259.068 | 18259.068 | 18259.068–18259.068 |
| A_stock | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.328 | 244.328 | 244.328 | 244.328–244.328 |
| A_stock | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1365.699 | 1365.699 | 1365.699 | 1365.699–1365.699 |
| A_stock | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 9338.364 | 9338.364 | 9338.364 | 9338.364–9338.364 |
| A_stock | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 9360.151 | 9360.151 | 9360.151 | 9360.151–9360.151 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 231.208 | 231.208 | 231.208 | 231.208–231.208 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 837.089 | 837.089 | 837.089 | 837.089–837.089 |
| A_stock | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 4762.247 | 4762.247 | 4762.247 | 4762.247–4762.247 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 4775.165 | 4775.165 | 4775.165 | 4775.165–4775.165 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 318.012 | 318.012 | 318.012 | 318.012–318.012 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 918.569 | 918.569 | 918.569 | 918.569–918.569 |
| A_stock | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5189.234 | 5189.234 | 5189.234 | 5189.234–5189.234 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5202.577 | 5202.577 | 5202.577 | 5202.577–5202.577 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 235.289 | 235.145 | 240.237 | 235.109–241.474 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 264.380 | 264.107 | 264.863 | 264.039–264.984 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 270.078 | 269.832 | 270.840 | 269.770–271.030 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 280.292 | 280.133 | 281.447 | 280.093–281.735 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 195.592 | 195.113 | 213.778 | 194.993–218.325 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 218.642 | 217.815 | 240.184 | 217.609–245.570 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 224.363 | 223.174 | 245.726 | 222.876–251.067 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 234.723 | 233.476 | 256.034 | 233.164–261.362 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 415.849 | 415.849 | 415.849 | 415.849–415.849 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3518.551 | 3518.551 | 3518.551 | 3518.551–3518.551 |
| B_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 35461.683 | 35461.683 | 35461.683 | 35461.683–35461.683 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 35553.023 | 35553.023 | 35553.023 | 35553.023–35553.023 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 231.430 | 231.430 | 231.430 | 231.430–231.430 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1202.589 | 1202.589 | 1202.589 | 1202.589–1202.589 |
| B_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 19055.788 | 19055.788 | 19055.788 | 19055.788–19055.788 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 19079.620 | 19079.620 | 19079.620 | 19079.620–19079.620 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 270.005 | 270.005 | 270.005 | 270.005–270.005 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 871.381 | 871.381 | 871.381 | 871.381–871.381 |
| B_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19882.637 | 19882.637 | 19882.637 | 19882.637–19882.637 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 19906.254 | 19906.254 | 19906.254 | 19906.254–19906.254 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 350.587 | 350.587 | 350.587 | 350.587–350.587 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 954.392 | 954.392 | 954.392 | 954.392–954.392 |
| B_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 14085.677 | 14085.677 | 14085.677 | 14085.677–14085.677 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 14105.150 | 14105.150 | 14105.150 | 14105.150–14105.150 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 310.955 | 310.528 | 331.271 | 310.421–336.350 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 376.303 | 375.798 | 398.869 | 375.671–404.511 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 387.132 | 386.412 | 409.737 | 386.232–415.389 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 560.108 | 535.152 | 588.188 | 528.913–595.208 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 259.713 | 258.163 | 274.943 | 257.775–278.751 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 324.979 | 317.489 | 340.933 | 315.616–344.921 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 333.717 | 326.075 | 351.545 | 324.164–356.002 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 345.031 | 337.232 | 389.923 | 335.283–401.146 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 355.006 | 355.006 | 355.006 | 355.006–355.006 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2060.404 | 2060.404 | 2060.404 | 2060.404–2060.404 |
| C_simpleui | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 10361.497 | 10361.497 | 10361.497 | 10361.497–10361.497 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 10395.592 | 10395.592 | 10395.592 | 10395.592–10395.592 |
| C_simpleui | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 329.404 | 329.404 | 329.404 | 329.404–329.404 |
| C_simpleui | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1785.932 | 1785.932 | 1785.932 | 1785.932–1785.932 |
| C_simpleui | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 8629.318 | 8629.318 | 8629.318 | 8629.318–8629.318 |
| C_simpleui | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 8660.038 | 8660.038 | 8660.038 | 8660.038–8660.038 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 336.257 | 336.257 | 336.257 | 336.257–336.257 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1538.284 | 1538.284 | 1538.284 | 1538.284–1538.284 |
| C_simpleui | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6055.528 | 6055.528 | 6055.528 | 6055.528–6055.528 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6069.880 | 6069.880 | 6069.880 | 6069.880–6069.880 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 326.885 | 326.885 | 326.885 | 326.885–326.885 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1548.281 | 1548.281 | 1548.281 | 1548.281–1548.281 |
| C_simpleui | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6499.538 | 6499.538 | 6499.538 | 6499.538–6499.538 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6513.978 | 6513.978 | 6513.978 | 6513.978–6513.978 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 350.880 | 349.855 | 355.110 | 349.599–356.168 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 405.447 | 404.284 | 407.668 | 403.993–408.223 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 414.931 | 413.409 | 416.739 | 413.028–417.191 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 427.327 | 426.264 | 428.746 | 425.998–429.101 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 275.046 | 274.937 | 292.407 | 274.910–296.747 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 315.783 | 315.708 | 332.725 | 315.690–336.961 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 323.849 | 323.478 | 340.462 | 323.385–344.615 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 335.575 | 334.512 | 351.783 | 334.247–355.835 |
| D_zenos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 324.498 | 324.498 | 324.498 | 324.498–324.498 |
| D_zenos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1455.902 | 1455.902 | 1455.902 | 1455.902–1455.902 |
| D_zenos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 9245.741 | 9245.741 | 9245.741 | 9245.741–9245.741 |
| D_zenos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 9263.603 | 9263.603 | 9263.603 | 9263.603–9263.603 |
| D_zenos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 336.426 | 336.426 | 336.426 | 336.426–336.426 |
| D_zenos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1397.721 | 1397.721 | 1397.721 | 1397.721–1397.721 |
| D_zenos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7762.271 | 7762.271 | 7762.271 | 7762.271–7762.271 |
| D_zenos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7777.632 | 7777.632 | 7777.632 | 7777.632–7777.632 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 372.438 | 372.438 | 372.438 | 372.438–372.438 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1397.821 | 1397.821 | 1397.821 | 1397.821–1397.821 |
| D_zenos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6503.161 | 6503.161 | 6503.161 | 6503.161–6503.161 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6520.668 | 6520.668 | 6520.668 | 6520.668–6520.668 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 335.296 | 335.296 | 335.296 | 335.296–335.296 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1345.863 | 1345.863 | 1345.863 | 1345.863–1345.863 |
| D_zenos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6384.632 | 6384.632 | 6384.632 | 6384.632–6384.632 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6400.672 | 6400.672 | 6400.672 | 6400.672–6400.672 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 181.201 | 180.179 | 183.133 | 179.923–183.617 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 208.335 | 208.068 | 209.857 | 208.001–210.237 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 212.101 | 211.978 | 213.628 | 211.948–214.010 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 220.677 | 220.481 | 222.231 | 220.432–222.619 |
| E_project_title | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 277.125 | 277.125 | 277.125 | 277.125–277.125 |
| E_project_title | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2057.279 | 2057.279 | 2057.279 | 2057.279–2057.279 |
| E_project_title | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 11216.290 | 11216.290 | 11216.290 | 11216.290–11216.290 |
| E_project_title | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 11230.395 | 11230.395 | 11230.395 | 11230.395–11230.395 |
| E_project_title | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 218.214 | 218.214 | 218.214 | 218.214–218.214 |
| E_project_title | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 953.687 | 953.687 | 953.687 | 953.687–953.687 |
| E_project_title | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7036.462 | 7036.462 | 7036.462 | 7036.462–7036.462 |
| E_project_title | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7054.279 | 7054.279 | 7054.279 | 7054.279–7054.279 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 203.097 | 203.097 | 203.097 | 203.097–203.097 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 788.284 | 788.284 | 788.284 | 788.284–788.284 |
| E_project_title | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5018.637 | 5018.637 | 5018.637 | 5018.637–5018.637 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5031.954 | 5031.954 | 5031.954 | 5031.954–5031.954 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 207.028 | 207.028 | 207.028 | 207.028–207.028 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 808.385 | 808.385 | 808.385 | 808.385–808.385 |
| E_project_title | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 4952.564 | 4952.564 | 4952.564 | 4952.564–4952.564 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 4964.490 | 4964.490 | 4964.490 | 4964.490–4964.490 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 204.028 | 191.823 | 208.713 | 188.772–209.885 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 263.042 | 257.499 | 270.542 | 256.113–272.416 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 267.611 | 262.507 | 275.140 | 261.231–277.022 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 277.692 | 272.656 | 284.564 | 271.396–286.282 |
| F_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 309.070 | 309.070 | 309.070 | 309.070–309.070 |
| F_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3031.783 | 3031.783 | 3031.783 | 3031.783–3031.783 |
| F_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 14783.671 | 14783.671 | 14783.671 | 14783.671–14783.671 |
| F_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 14800.537 | 14800.537 | 14800.537 | 14800.537–14800.537 |
| F_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.836 | 232.836 | 232.836 | 232.836–232.836 |
| F_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1606.733 | 1606.733 | 1606.733 | 1606.733–1606.733 |
| F_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 9352.889 | 9352.889 | 9352.889 | 9352.889–9352.889 |
| F_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 9367.062 | 9367.062 | 9367.062 | 9367.062–9367.062 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 246.935 | 246.935 | 246.935 | 246.935–246.935 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1432.018 | 1432.018 | 1432.018 | 1432.018–1432.018 |
| F_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6445.557 | 6445.557 | 6445.557 | 6445.557–6445.557 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6457.357 | 6457.357 | 6457.357 | 6457.357–6457.357 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.979 | 248.979 | 248.979 | 248.979–248.979 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1433.373 | 1433.373 | 1433.373 | 1433.373–1433.373 |
| F_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6313.069 | 6313.069 | 6313.069 | 6313.069–6313.069 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6325.142 | 6325.142 | 6325.142 | 6325.142–6325.142 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 271.330 | 266.570 | 284.307 | 265.380–287.551 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 332.982 | 327.891 | 352.288 | 326.618–357.114 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 342.729 | 337.406 | 364.064 | 336.075–369.398 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 355.054 | 349.981 | 407.508 | 348.712–420.621 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 321.399 | 321.399 | 321.399 | 321.399–321.399 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1885.548 | 1885.548 | 1885.548 | 1885.548–1885.548 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 24255.424 | 24255.424 | 24255.424 | 24255.424–24255.424 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 24460.356 | 24460.356 | 24460.356 | 24460.356–24460.356 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 349.475 | 349.475 | 349.475 | 349.475–349.475 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1806.915 | 1806.915 | 1806.915 | 1806.915–1806.915 |
| G_simpleui_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 18177.311 | 18177.311 | 18177.311 | 18177.311–18177.311 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 18209.944 | 18209.944 | 18209.944 | 18209.944–18209.944 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 343.206 | 343.206 | 343.206 | 343.206–343.206 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1580.665 | 1580.665 | 1580.665 | 1580.665–1580.665 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 20965.555 | 20965.555 | 20965.555 | 20965.555–20965.555 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21230.114 | 21230.114 | 21230.114 | 21230.114–21230.114 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 320.759 | 320.759 | 320.759 | 320.759–320.759 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1543.063 | 1543.063 | 1543.063 | 1543.063–1543.063 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 15307.440 | 15307.440 | 15307.440 | 15307.440–15307.440 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15328.571 | 15328.571 | 15328.571 | 15328.571–15328.571 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 271.901 | 270.748 | 291.955 | 270.459–296.968 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 309.290 | 306.804 | 332.568 | 306.183–338.388 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 316.499 | 314.267 | 340.140 | 313.709–346.050 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 328.171 | 325.949 | 351.815 | 325.393–357.726 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 344.333 | 344.333 | 344.333 | 344.333–344.333 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1472.870 | 1472.870 | 1472.870 | 1472.870–1472.870 |
| H_zenos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 21640.164 | 21640.164 | 21640.164 | 21640.164–21640.164 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21686.821 | 21686.821 | 21686.821 | 21686.821–21686.821 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 320.623 | 320.623 | 320.623 | 320.623–320.623 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1343.182 | 1343.182 | 1343.182 | 1343.182–1343.182 |
| H_zenos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 16746.596 | 16746.596 | 16746.596 | 16746.596–16746.596 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 16784.329 | 16784.329 | 16784.329 | 16784.329–16784.329 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 350.731 | 350.731 | 350.731 | 350.731–350.731 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1363.452 | 1363.452 | 1363.452 | 1363.452–1363.452 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19206.613 | 19206.613 | 19206.613 | 19206.613–19206.613 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 19231.363 | 19231.363 | 19231.363 | 19231.363–19231.363 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 348.865 | 348.865 | 348.865 | 348.865–348.865 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1365.377 | 1365.377 | 1365.377 | 1365.377–1365.377 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 15386.580 | 15386.580 | 15386.580 | 15386.580–15386.580 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15408.730 | 15408.730 | 15408.730 | 15408.730–15408.730 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 201.962 | 194.483 | 220.276 | 192.613–224.855 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 258.429 | 253.758 | 285.148 | 252.590–291.827 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 263.500 | 258.751 | 290.094 | 257.563–296.742 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 273.590 | 268.754 | 300.326 | 267.545–307.010 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 311.920 | 311.920 | 311.920 | 311.920–311.920 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3043.951 | 3043.951 | 3043.951 | 3043.951–3043.951 |
| I_vos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 34992.975 | 34992.975 | 34992.975 | 34992.975–34992.975 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 35039.232 | 35039.232 | 35039.232 | 35039.232–35039.232 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 258.352 | 258.352 | 258.352 | 258.352–258.352 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1701.246 | 1701.246 | 1701.246 | 1701.246–1701.246 |
| I_vos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 19389.640 | 19389.640 | 19389.640 | 19389.640–19389.640 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 19409.111 | 19409.111 | 19409.111 | 19409.111–19409.111 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 243.892 | 243.892 | 243.892 | 243.892–243.892 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1444.156 | 1444.156 | 1444.156 | 1444.156–1444.156 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 20996.073 | 20996.073 | 20996.073 | 20996.073–20996.073 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21016.717 | 21016.717 | 21016.717 | 21016.717–21016.717 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 242.749 | 242.749 | 242.749 | 242.749–242.749 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1427.039 | 1427.039 | 1427.039 | 1427.039–1427.039 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 15116.365 | 15116.365 | 15116.365 | 15116.365–15116.365 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15134.166 | 15134.166 | 15134.166 | 15134.166–15134.166 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 264.437 | 262.845 | 290.141 | 262.447–296.567 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 325.161 | 323.287 | 351.639 | 322.818–358.259 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 333.299 | 333.162 | 359.949 | 333.128–366.612 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 346.921 | 344.437 | 372.056 | 343.816–378.339 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 346.701 | 346.701 | 346.701 | 346.701–346.701 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2062.128 | 2062.128 | 2062.128 | 2062.128–2062.128 |
| J_simpleui_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 12517.118 | 12517.118 | 12517.118 | 12517.118–12517.118 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 12535.161 | 12535.161 | 12535.161 | 12535.161–12535.161 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 317.652 | 317.652 | 317.652 | 317.652–317.652 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1578.009 | 1578.009 | 1578.009 | 1578.009–1578.009 |
| J_simpleui_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 9458.989 | 9458.989 | 9458.989 | 9458.989–9458.989 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 9475.686 | 9475.686 | 9475.686 | 9475.686–9475.686 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 332.819 | 332.819 | 332.819 | 332.819–332.819 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1520.599 | 1520.599 | 1520.599 | 1520.599–1520.599 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 7024.745 | 7024.745 | 7024.745 | 7024.745–7024.745 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 7042.873 | 7042.873 | 7042.873 | 7042.873–7042.873 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 333.883 | 333.883 | 333.883 | 333.883–333.883 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1512.744 | 1512.744 | 1512.744 | 1512.744–1512.744 |
| J_simpleui_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6912.943 | 6912.943 | 6912.943 | 6912.943–6912.943 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6926.343 | 6926.343 | 6926.343 | 6926.343–6926.343 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 267.404 | 264.693 | 285.172 | 264.015–289.614 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 324.910 | 324.676 | 338.465 | 324.618–341.853 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 334.714 | 334.210 | 348.173 | 334.083–351.538 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 347.839 | 346.637 | 361.191 | 346.337–364.529 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 354.506 | 354.506 | 354.506 | 354.506–354.506 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2025.099 | 2025.099 | 2025.099 | 2025.099–2025.099 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 27045.202 | 27045.202 | 27045.202 | 27045.202–27045.202 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 28998.561 | 28998.561 | 28998.561 | 28998.561–28998.561 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 330.637 | 330.637 | 330.637 | 330.637–330.637 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1580.952 | 1580.952 | 1580.952 | 1580.952–1580.952 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 18740.262 | 18740.262 | 18740.262 | 18740.262–18740.262 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 18763.037 | 18763.037 | 18763.037 | 18763.037–18763.037 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 331.271 | 331.271 | 331.271 | 331.271–331.271 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1510.111 | 1510.111 | 1510.111 | 1510.111–1510.111 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19927.066 | 19927.066 | 19927.066 | 19927.066–19927.066 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21782.770 | 21782.770 | 21782.770 | 21782.770–21782.770 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 342.551 | 342.551 | 342.551 | 342.551–342.551 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1527.229 | 1527.229 | 1527.229 | 1527.229–1527.229 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 16189.494 | 16189.494 | 16189.494 | 16189.494–16189.494 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 16209.179 | 16209.179 | 16209.179 | 16209.179–16209.179 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 227.281 | 226.475 | 229.244 | 226.274–229.735 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 284.259 | 280.718 | 293.771 | 279.833–296.149 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 290.743 | 286.512 | 298.733 | 285.454–300.731 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 300.643 | 296.321 | 308.323 | 295.240–310.243 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 306.671 | 306.671 | 306.671 | 306.671–306.671 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3048.099 | 3048.099 | 3048.099 | 3048.099–3048.099 |
| L_project_title_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 14272.833 | 14272.833 | 14272.833 | 14272.833–14272.833 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 14299.604 | 14299.604 | 14299.604 | 14299.604–14299.604 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 233.745 | 233.745 | 233.745 | 233.745–233.745 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1581.918 | 1581.918 | 1581.918 | 1581.918–1581.918 |
| L_project_title_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 8444.831 | 8444.831 | 8444.831 | 8444.831–8444.831 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 8456.751 | 8456.751 | 8456.751 | 8456.751–8456.751 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 222.980 | 222.980 | 222.980 | 222.980–222.980 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1422.608 | 1422.608 | 1422.608 | 1422.608–1422.608 |
| L_project_title_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6686.336 | 6686.336 | 6686.336 | 6686.336–6686.336 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6698.278 | 6698.278 | 6698.278 | 6698.278–6698.278 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.255 | 244.255 | 244.255 | 244.255–244.255 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1432.408 | 1432.408 | 1432.408 | 1432.408–1432.408 |
| L_project_title_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6746.507 | 6746.507 | 6746.507 | 6746.507–6746.507 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6758.635 | 6758.635 | 6758.635 | 6758.635–6758.635 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 239.388 | 226.009 | 239.721 | 222.664–239.804 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 290.648 | 276.909 | 291.141 | 273.474–291.264 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 295.330 | 281.583 | 295.969 | 278.146–296.129 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 304.794 | 290.770 | 305.549 | 287.264–305.737 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 188.251 | 185.869 | 207.970 | 185.274–212.900 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 206.099 | 205.908 | 232.500 | 205.860–239.101 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 209.758 | 209.734 | 236.280 | 209.728–242.911 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 218.831 | 218.467 | 245.285 | 218.376–251.899 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 310.154 | 310.154 | 310.154 | 310.154–310.154 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 908.912 | 908.912 | 908.912 | 908.912–908.912 |
| N_m1n1mal | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 8604.067 | 8604.067 | 8604.067 | 8604.067–8604.067 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 8620.023 | 8620.023 | 8620.023 | 8620.023–8620.023 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 271.219 | 271.219 | 271.219 | 271.219–271.219 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 871.031 | 871.031 | 871.031 | 871.031–871.031 |
| N_m1n1mal | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 6306.883 | 6306.883 | 6306.883 | 6306.883–6306.883 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6319.612 | 6319.612 | 6319.612 | 6319.612–6319.612 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 239.644 | 239.644 | 239.644 | 239.644–239.644 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 840.666 | 840.666 | 840.666 | 840.666–840.666 |
| N_m1n1mal | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5460.780 | 5460.780 | 5460.780 | 5460.780–5460.780 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5474.249 | 5474.249 | 5474.249 | 5474.249–5474.249 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 261.187 | 261.187 | 261.187 | 261.187–261.187 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 862.633 | 862.633 | 862.633 | 862.633–862.633 |
| N_m1n1mal | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5112.623 | 5112.623 | 5112.623 | 5112.623–5112.623 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5126.970 | 5126.970 | 5126.970 | 5126.970–5126.970 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 225.632 | 223.651 | 228.164 | 223.155–228.798 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 272.790 | 272.126 | 273.230 | 271.959–273.340 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 277.577 | 276.747 | 278.186 | 276.540–278.338 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 288.486 | 287.579 | 288.931 | 287.352–289.042 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 170.068 | 169.799 | 189.467 | 169.732–194.317 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 190.954 | 188.084 | 215.069 | 187.366–221.098 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 194.768 | 191.874 | 218.973 | 191.150–225.025 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 203.334 | 200.479 | 228.044 | 199.765–234.221 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 234.199 | 234.199 | 234.199 | 234.199–234.199 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1258.570 | 1258.570 | 1258.570 | 1258.570–1258.570 |
| O_cyberui | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 6400.225 | 6400.225 | 6400.225 | 6400.225–6400.225 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6414.539 | 6414.539 | 6414.539 | 6414.539–6414.539 |
| O_cyberui | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 227.182 | 227.182 | 227.182 | 227.182–227.182 |
| O_cyberui | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1224.493 | 1224.493 | 1224.493 | 1224.493–1224.493 |
| O_cyberui | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 5686.943 | 5686.943 | 5686.943 | 5686.943–5686.943 |
| O_cyberui | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5701.417 | 5701.417 | 5701.417 | 5701.417–5701.417 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 222.449 | 222.449 | 222.449 | 222.449–222.449 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1222.192 | 1222.192 | 1222.192 | 1222.192–1222.192 |
| O_cyberui | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 4917.086 | 4917.086 | 4917.086 | 4917.086–4917.086 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 4928.270 | 4928.270 | 4928.270 | 4928.270–4928.270 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 226.743 | 226.743 | 226.743 | 226.743–226.743 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1226.528 | 1226.528 | 1226.528 | 1226.528–1226.528 |
| O_cyberui | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 4937.188 | 4937.188 | 4937.188 | 4937.188–4937.188 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 4948.260 | 4948.260 | 4948.260 | 4948.260–4948.260 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 211.641 | 211.641 | 211.641 | 211.641–211.641 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 242.700 | 242.700 | 242.700 | 242.700–242.700 |
| A_stock | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 246.739 | 246.739 | 246.739 | 246.739–246.739 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 255.398 | 255.398 | 255.398 | 255.398–255.398 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 238.297 | 238.297 | 238.297 | 238.297–238.297 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 264.945 | 264.945 | 264.945 | 264.945–264.945 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 270.535 | 270.535 | 270.535 | 270.535–270.535 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 281.071 | 281.071 | 281.071 | 281.071–281.071 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 302.144 | 302.144 | 302.144 | 302.144–302.144 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 368.767 | 368.767 | 368.767 | 368.767–368.767 |
| C_simpleui | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 379.514 | 379.514 | 379.514 | 379.514–379.514 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 517.091 | 517.091 | 517.091 | 517.091–517.091 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 354.985 | 354.985 | 354.985 | 354.985–354.985 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 400.910 | 400.910 | 400.910 | 400.910–400.910 |
| D_zenos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 409.348 | 409.348 | 409.348 | 409.348–409.348 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 421.731 | 421.731 | 421.731 | 421.731–421.731 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 203.123 | 203.123 | 203.123 | 203.123–203.123 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 230.661 | 230.661 | 230.661 | 230.661–230.661 |
| E_project_title | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 234.589 | 234.589 | 234.589 | 234.589–234.589 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 243.416 | 243.416 | 243.416 | 243.416–243.416 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 224.383 | 224.383 | 224.383 | 224.383–224.383 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 290.848 | 290.848 | 290.848 | 290.848–290.848 |
| F_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 295.554 | 295.554 | 295.554 | 295.554–295.554 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 304.542 | 304.542 | 304.542 | 304.542–304.542 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 328.731 | 328.731 | 328.731 | 328.731–328.731 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 396.761 | 396.761 | 396.761 | 396.761–396.761 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 407.434 | 407.434 | 407.434 | 407.434–407.434 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 570.548 | 570.548 | 570.548 | 570.548–570.548 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 349.344 | 349.344 | 349.344 | 349.344–349.344 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 400.607 | 400.607 | 400.607 | 400.607–400.607 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 409.428 | 409.428 | 409.428 | 409.428–409.428 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 422.150 | 422.150 | 422.150 | 422.150–422.150 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 242.696 | 242.696 | 242.696 | 242.696–242.696 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 294.104 | 294.104 | 294.104 | 294.104–294.104 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 299.614 | 299.614 | 299.614 | 299.614–299.614 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 309.815 | 309.815 | 309.815 | 309.815–309.815 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 335.578 | 335.578 | 335.578 | 335.578–335.578 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 391.191 | 391.191 | 391.191 | 391.191–391.191 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 401.189 | 401.189 | 401.189 | 401.189–401.189 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 557.240 | 557.240 | 557.240 | 557.240–557.240 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 318.348 | 318.348 | 318.348 | 318.348–318.348 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 372.047 | 372.047 | 372.047 | 372.047–372.047 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 383.615 | 383.615 | 383.615 | 383.615–383.615 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 543.865 | 543.865 | 543.865 | 543.865–543.865 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 253.603 | 253.603 | 253.603 | 253.603–253.603 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 319.103 | 319.103 | 319.103 | 319.103–319.103 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 324.876 | 324.876 | 324.876 | 324.876–324.876 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 334.585 | 334.585 | 334.585 | 334.585–334.585 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 224.161 | 224.161 | 224.161 | 224.161–224.161 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 274.928 | 274.928 | 274.928 | 274.928–274.928 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 279.466 | 279.466 | 279.466 | 279.466–279.466 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 288.527 | 288.527 | 288.527 | 288.527–288.527 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 223.443 | 223.443 | 223.443 | 223.443–223.443 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 272.106 | 272.106 | 272.106 | 272.106–272.106 |
| O_cyberui | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 276.805 | 276.805 | 276.805 | 276.805–276.805 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 288.202 | 288.202 | 288.202 | 288.202–288.202 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8334.521 | 8344.630 | 8290.306–8347.157 | 14818.040 | 81920.000 |
| A_stock | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8460.067 | 8494.446 | 8450.438–8503.040 | 9118.554 | 81968.000 |
| A_stock | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8284.810 | 8331.206 | 8254.017–8342.806 | 12900.798 | 76240.000 |
| A_stock | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8319.524 | 8354.221 | 8277.950–8362.896 | 8938.944 | 76272.000 |
| A_stock | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 10979.286 | 10979.286 | 10979.286–10979.286 | 15309.164 | 85440.000 |
| A_stock | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 27931.626 | 27931.626 | 27931.626–27931.626 | 44068.555 | 183072.000 |
| A_stock | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 24892.633 | 24892.633 | 24892.633–24892.633 | 24916.820 | 195360.000 |
| A_stock | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 8812.653 | 8812.653 | 8812.653–8812.653 | 15647.422 | 83840.000 |
| A_stock | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 26624.228 | 26624.228 | 26624.228–26624.228 | 29777.839 | 127504.000 |
| A_stock | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 16680.465 | 16680.465 | 16680.465–16680.465 | 16703.535 | 169680.000 |
| A_stock | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8395.599 | 8395.599 | 8395.599–8395.599 | 14827.899 | 82896.000 |
| A_stock | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8328.481 | 8328.481 | 8328.481–8328.481 | 8340.013 | 86400.000 |
| A_stock | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12805.278 | 12805.278 | 12805.278–12805.278 | 19482.470 | 117728.000 |
| A_stock | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 8398.563 | 8398.563 | 8398.563–8398.563 | 13694.210 | 80992.000 |
| A_stock | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 8397.739 | 8397.739 | 8397.739–8397.739 | 8408.923 | 84048.000 |
| A_stock | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11713.095 | 11713.095 | 11713.095–11713.095 | 19514.221 | 121920.000 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9337.106 | 9462.794 | 9306.759–9494.216 | 10863.665 | 82432.000 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9446.000 | 9472.859 | 9401.445–9479.574 | 10115.731 | 82432.000 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9074.491 | 9110.960 | 9006.749–9120.077 | 14982.924 | 79664.000 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9083.878 | 9123.678 | 9060.956–9133.628 | 9781.315 | 80144.000 |
| B_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11921.345 | 11921.345 | 11921.345–11921.345 | 20211.842 | 87600.000 |
| B_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 27004.684 | 27004.684 | 27004.684–27004.684 | 37840.742 | 204240.000 |
| B_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 28495.651 | 28495.651 | 28495.651–28495.651 | 32719.295 | 369328.000 |
| B_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9629.610 | 9629.610 | 9629.610–9629.610 | 11646.074 | 81952.000 |
| B_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 27819.492 | 27819.492 | 27819.492–27819.492 | 29036.193 | 128112.000 |
| B_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 25816.925 | 25816.925 | 25816.925–25816.925 | 25840.300 | 297792.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9284.556 | 9284.556 | 9284.556–9284.556 | 10958.189 | 82640.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9245.496 | 9245.496 | 9245.496–9245.496 | 9257.027 | 86032.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 20314.854 | 20314.854 | 20314.854–20314.854 | 43912.659 | 271328.000 |
| B_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9390.919 | 9390.919 | 9390.919–9390.919 | 10470.772 | 83424.000 |
| B_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9247.812 | 9247.812 | 9247.812–9247.812 | 9342.488 | 86400.000 |
| B_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 18402.585 | 18402.585 | 18402.585–18402.585 | 43724.634 | 241264.000 |
| C_simpleui | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13804.757 | 13830.491 | 13727.757–13836.925 | 22216.988 | 91520.000 |
| C_simpleui | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14284.832 | 14287.666 | 14252.207–14288.375 | 17365.210 | 93648.000 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13499.521 | 13513.092 | 13497.165–13516.485 | 18434.103 | 83664.000 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14045.076 | 14099.954 | 13937.389–14113.674 | 17837.558 | 87952.000 |
| C_simpleui | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 13834.073 | 13834.073 | 13834.073–13834.073 | 21875.614 | 92000.000 |
| C_simpleui | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 16933.363 | 16933.363 | 16933.363–16933.363 | 24343.281 | 108192.000 |
| C_simpleui | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 20204.456 | 20204.456 | 20204.456–20204.456 | 24930.528 | 145360.000 |
| C_simpleui | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 13788.683 | 13788.683 | 13788.683–13788.683 | 21160.175 | 90112.000 |
| C_simpleui | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14959.188 | 14959.188 | 14959.188–14959.188 | 16462.896 | 100384.000 |
| C_simpleui | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 16896.522 | 16896.522 | 16896.522–16896.522 | 21272.965 | 142624.000 |
| C_simpleui | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 13806.421 | 13806.421 | 13806.421–13806.421 | 22005.794 | 93008.000 |
| C_simpleui | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14389.109 | 14389.109 | 14389.109–14389.109 | 16367.402 | 103008.000 |
| C_simpleui | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 16410.628 | 16410.628 | 16410.628–16410.628 | 26701.480 | 127120.000 |
| C_simpleui | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13740.362 | 13740.362 | 13740.362–13740.362 | 22374.400 | 91488.000 |
| C_simpleui | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14219.906 | 14219.906 | 14219.906–14219.906 | 17392.215 | 99472.000 |
| C_simpleui | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 15924.308 | 15924.308 | 15924.308–15924.308 | 26440.489 | 131408.000 |
| D_zenos | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14572.992 | 14619.739 | 14517.059–14631.426 | 18265.377 | 92352.000 |
| D_zenos | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14982.176 | 14992.588 | 14948.812–14995.191 | 16174.789 | 96816.000 |
| D_zenos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 12801.609 | 12836.250 | 12774.305–12844.910 | 18874.652 | 87360.000 |
| D_zenos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13156.660 | 13225.757 | 13155.105–13243.031 | 14114.076 | 89696.000 |
| D_zenos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14452.102 | 14452.102 | 14452.102–14452.102 | 21417.723 | 90432.000 |
| D_zenos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 20831.716 | 20831.716 | 20831.716–20831.716 | 53325.780 | 131600.000 |
| D_zenos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 22451.351 | 22451.351 | 22451.351–22451.351 | 22894.897 | 162720.000 |
| D_zenos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 12858.012 | 12858.012 | 12858.012–12858.012 | 21908.604 | 90944.000 |
| D_zenos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14968.173 | 14968.173 | 14968.173–14968.173 | 23159.741 | 107200.000 |
| D_zenos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 18952.718 | 18952.718 | 18952.718–18952.718 | 18975.792 | 150080.000 |
| D_zenos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14566.785 | 14566.785 | 14566.785–14566.785 | 22102.640 | 91152.000 |
| D_zenos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 16407.177 | 16407.177 | 16407.177–16407.177 | 31775.877 | 112624.000 |
| D_zenos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 22328.358 | 22328.358 | 22328.358–22328.358 | 29246.038 | 151696.000 |
| D_zenos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 12905.066 | 12905.066 | 12905.066–12905.066 | 21556.118 | 91968.000 |
| D_zenos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14783.638 | 14783.638 | 14783.638–14783.638 | 30719.495 | 113424.000 |
| D_zenos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 18223.690 | 18223.690 | 18223.690–18223.690 | 29652.427 | 142496.000 |
| E_project_title | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8493.735 | 8509.148 | 8462.899–8513.001 | 14051.802 | 78656.000 |
| E_project_title | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8461.548 | 8556.332 | 8437.380–8580.028 | 9329.583 | 79648.000 |
| E_project_title | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11296.435 | 11296.435 | 11296.435–11296.435 | 17970.188 | 88240.000 |
| E_project_title | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 11246.970 | 11246.970 | 11246.970–11246.970 | 26287.362 | 111328.000 |
| E_project_title | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 15360.381 | 15360.381 | 15360.381–15360.381 | 16766.018 | 135008.000 |
| E_project_title | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 8908.728 | 8908.728 | 8908.728–8908.728 | 14654.997 | 85504.000 |
| E_project_title | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 8893.290 | 8893.290 | 8893.290–8893.290 | 12683.015 | 105904.000 |
| E_project_title | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 11577.131 | 11577.131 | 11577.131–11577.131 | 16452.560 | 136800.000 |
| E_project_title | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8536.970 | 8536.970 | 8536.970–8536.970 | 15076.688 | 82912.000 |
| E_project_title | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8495.587 | 8495.587 | 8495.587–8495.587 | 9001.718 | 90720.000 |
| E_project_title | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12246.964 | 12246.964 | 12246.964–12246.964 | 20043.777 | 120912.000 |
| E_project_title | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 8489.177 | 8489.177 | 8489.177–8489.177 | 14969.324 | 82064.000 |
| E_project_title | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 8507.813 | 8507.813 | 8507.813–8507.813 | 9080.468 | 88304.000 |
| E_project_title | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11720.315 | 11720.315 | 11720.315–11720.315 | 20447.295 | 128288.000 |
| F_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9069.980 | 9072.962 | 8944.762–9073.707 | 15084.206 | 79872.000 |
| F_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9014.750 | 9020.600 | 8990.320–9022.062 | 10011.360 | 79904.000 |
| F_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12206.652 | 12206.652 | 12206.652–12206.652 | 20697.250 | 89120.000 |
| F_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 16682.402 | 16682.402 | 16682.402–16682.402 | 40511.135 | 160464.000 |
| F_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 17191.913 | 17191.913 | 17191.913–17191.913 | 18730.021 | 177152.000 |
| F_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9438.855 | 9438.855 | 9438.855–9438.855 | 10679.556 | 83248.000 |
| F_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 29663.320 | 29663.320 | 29663.320–29663.320 | 38334.605 | 142784.000 |
| F_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 13389.116 | 13389.116 | 13389.116–13389.116 | 13422.921 | 170272.000 |
| F_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8984.664 | 8984.664 | 8984.664–8984.664 | 9868.620 | 84592.000 |
| F_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9008.684 | 9008.684 | 9008.684–9008.684 | 9640.148 | 84656.000 |
| F_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12121.386 | 12121.386 | 12121.386–12121.386 | 23590.794 | 120816.000 |
| F_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9024.477 | 9024.477 | 9024.477–9024.477 | 9879.188 | 84400.000 |
| F_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9029.562 | 9029.562 | 9029.562–9029.562 | 9584.164 | 85632.000 |
| F_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11766.499 | 11766.499 | 11766.499–11766.499 | 22478.059 | 118176.000 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14196.672 | 14238.513 | 14124.297–14248.973 | 19748.499 | 85088.000 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14667.524 | 14674.534 | 14656.333–14676.286 | 18465.353 | 89024.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14710.797 | 14710.797 | 14710.797–14710.797 | 18091.560 | 90512.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 17781.965 | 17781.965 | 17781.965–17781.965 | 20465.745 | 107360.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 28333.454 | 28333.454 | 28333.454–28333.454 | 32172.261 | 321344.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14743.078 | 14743.078 | 14743.078–14743.078 | 17157.271 | 91408.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15827.941 | 15827.941 | 15827.941–15827.941 | 17227.423 | 101568.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 23111.880 | 23111.880 | 23111.880–23111.880 | 28500.152 | 251520.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14938.820 | 14938.820 | 14938.820–14938.820 | 24023.746 | 94112.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15328.516 | 15328.516 | 15328.516–15328.516 | 18388.774 | 101200.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 25121.212 | 25121.212 | 25121.212–25121.212 | 59598.047 | 295664.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14722.844 | 14722.844 | 14722.844–14722.844 | 23680.949 | 92928.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 15108.801 | 15108.801 | 15108.801–15108.801 | 18058.229 | 101664.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 23253.688 | 23253.688 | 23253.688–23253.688 | 52865.922 | 256640.000 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13587.253 | 13613.206 | 13505.690–13619.694 | 20411.590 | 86256.000 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13867.233 | 13870.215 | 13840.370–13870.960 | 14795.718 | 88784.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 15522.786 | 15522.786 | 15522.786–15522.786 | 23431.364 | 96144.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 22104.013 | 22104.013 | 22104.013–22104.013 | 54396.569 | 136000.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 29408.146 | 29408.146 | 29408.146–29408.146 | 30107.393 | 306528.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14048.438 | 14048.438 | 14048.438–14048.438 | 17721.490 | 91696.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 16747.681 | 16747.681 | 16747.681–16747.681 | 20053.346 | 113648.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 23838.650 | 23838.650 | 23838.650–23838.650 | 25033.630 | 275280.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15498.649 | 15498.649 | 15498.649–15498.649 | 23475.641 | 93904.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 17367.212 | 17367.212 | 17367.212–17367.212 | 32920.072 | 115232.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 30181.932 | 30181.932 | 30181.932–30181.932 | 48948.054 | 293872.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13870.501 | 13870.501 | 13870.501–13870.501 | 17996.083 | 95440.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 15706.392 | 15706.392 | 15706.392–15706.392 | 31240.344 | 117344.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 24938.486 | 24938.486 | 24938.486–24938.486 | 46568.675 | 283280.000 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9727.702 | 9743.565 | 9706.765–9747.530 | 16624.183 | 81344.000 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9713.358 | 9725.333 | 9681.749–9728.327 | 10608.469 | 81392.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 13156.688 | 13156.688 | 13156.688–13156.688 | 14508.307 | 89200.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 21806.844 | 21806.844 | 21806.844–21806.844 | 45815.682 | 155120.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 24985.408 | 24985.408 | 24985.408–24985.408 | 28159.604 | 372384.000 |
| I_vos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 10388.364 | 10388.364 | 10388.364–10388.364 | 11868.149 | 85424.000 |
| I_vos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 31267.434 | 31267.434 | 31267.434–31267.434 | 39296.933 | 146752.000 |
| I_vos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 19839.740 | 19839.740 | 19839.740–19839.740 | 19874.150 | 282864.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9995.407 | 9995.407 | 9995.407–9995.407 | 11001.008 | 86400.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9961.867 | 9961.867 | 9961.867–9961.867 | 10501.040 | 87840.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 20555.803 | 20555.803 | 20555.803–20555.803 | 47949.699 | 274896.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 10154.438 | 10154.438 | 10154.438–10154.438 | 12671.619 | 85248.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9886.762 | 9886.762 | 9886.762–9886.762 | 10449.040 | 85680.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 19162.576 | 19162.576 | 19162.576–19162.576 | 45452.523 | 239952.000 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14048.371 | 14063.905 | 13981.703–14067.789 | 19055.655 | 84480.000 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14411.606 | 14440.485 | 14331.747–14447.704 | 17770.372 | 88032.000 |
| J_simpleui_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14319.326 | 14319.326 | 14319.326–14319.326 | 15592.337 | 92096.000 |
| J_simpleui_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 28537.612 | 28537.612 | 28537.612–28537.612 | 39468.228 | 125856.000 |
| J_simpleui_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 21863.443 | 21863.443 | 21863.443–21863.443 | 21894.146 | 155616.000 |
| J_simpleui_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14337.584 | 14337.584 | 14337.584–14337.584 | 15523.892 | 91712.000 |
| J_simpleui_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15052.655 | 15052.655 | 15052.655–15052.655 | 19088.546 | 97456.000 |
| J_simpleui_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 17513.064 | 17513.064 | 17513.064–17513.064 | 17543.104 | 146080.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14262.303 | 14262.303 | 14262.303–14262.303 | 15498.092 | 92080.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14749.382 | 14749.382 | 14749.382–14749.382 | 15956.979 | 97328.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 17747.248 | 17747.248 | 17747.248–17747.248 | 31754.943 | 134528.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14262.303 | 14262.303 | 14262.303–14262.303 | 15363.788 | 92192.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14642.226 | 14642.226 | 14642.226–14642.226 | 15937.813 | 98624.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 16902.994 | 16902.994 | 16902.994–16902.994 | 31145.111 | 131200.000 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14730.015 | 14782.893 | 14668.608–14796.112 | 20732.877 | 86064.000 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 15133.801 | 15148.082 | 15063.414–15151.652 | 18573.428 | 89664.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 15322.206 | 15322.206 | 15322.206–15322.206 | 18919.062 | 92464.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 29414.394 | 29414.394 | 29414.394–29414.394 | 40514.795 | 127552.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 29741.289 | 29741.289 | 29741.289–29741.289 | 29769.332 | 294960.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 15232.831 | 15232.831 | 15232.831–15232.831 | 18226.363 | 92064.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15856.358 | 15856.358 | 15856.358–15856.358 | 20024.897 | 99152.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 23647.062 | 23647.062 | 23647.062–23647.062 | 23675.109 | 252176.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15317.452 | 15317.452 | 15317.452–15317.452 | 18323.222 | 91184.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15591.921 | 15591.921 | 15591.921–15591.921 | 16847.747 | 95744.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 27761.816 | 27761.816 | 27761.816–27761.816 | 56029.478 | 294944.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 15332.253 | 15332.253 | 15332.253–15332.253 | 18229.662 | 91200.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 15506.229 | 15506.229 | 15506.229–15506.229 | 16690.628 | 96576.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 24343.188 | 24343.188 | 24343.188–24343.188 | 57016.221 | 260144.000 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9193.273 | 9231.192 | 9172.086–9240.672 | 15459.861 | 84816.000 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9267.184 | 9290.409 | 9233.820–9296.215 | 10477.706 | 85296.000 |
| L_project_title_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12406.492 | 12406.492 | 12406.492–12406.492 | 21640.228 | 93792.000 |
| L_project_title_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 12731.047 | 12731.047 | 12731.047–12731.047 | 28132.294 | 144704.000 |
| L_project_title_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 17374.610 | 17374.610 | 17374.610–17374.610 | 17397.493 | 206624.000 |
| L_project_title_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9567.598 | 9567.598 | 9567.598–9567.598 | 11100.976 | 88544.000 |
| L_project_title_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9733.375 | 9733.375 | 9733.375–9733.375 | 13941.606 | 99984.000 |
| L_project_title_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12520.114 | 12520.114 | 12520.114–12520.114 | 13340.813 | 129296.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9303.051 | 9303.051 | 9303.051–9303.051 | 9881.155 | 85104.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9334.418 | 9334.418 | 9334.418–9334.418 | 10083.170 | 88784.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12765.060 | 12765.060 | 12765.060–12765.060 | 25042.330 | 127008.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9330.500 | 9330.500 | 9330.500–9330.500 | 10091.110 | 84480.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9371.457 | 9371.457 | 9371.457–9371.457 | 10300.051 | 87152.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11732.243 | 11732.243 | 11732.243–11732.243 | 23897.170 | 128992.000 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9803.156 | 9821.162 | 9763.508–9825.664 | 11606.199 | 83184.000 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9769.555 | 9774.561 | 9759.930–9775.812 | 10064.896 | 83200.000 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9783.606 | 9829.300 | 9751.212–9840.724 | 13766.118 | 79056.000 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9732.974 | 9765.111 | 9726.556–9773.146 | 10040.019 | 79056.000 |
| N_m1n1mal | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12836.641 | 12836.641 | 12836.641–12836.641 | 13433.104 | 92000.000 |
| N_m1n1mal | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 12516.645 | 12516.645 | 12516.645–12516.645 | 23458.669 | 95040.000 |
| N_m1n1mal | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 19433.340 | 19433.340 | 19433.340–19433.340 | 29428.235 | 193776.000 |
| N_m1n1mal | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9945.273 | 9945.273 | 9945.273–9945.273 | 11872.297 | 88304.000 |
| N_m1n1mal | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9861.012 | 9861.012 | 9861.012–9861.012 | 14615.879 | 88336.000 |
| N_m1n1mal | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 11333.254 | 11333.254 | 11333.254–11333.254 | 19032.351 | 181024.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9723.469 | 9723.469 | 9723.469–9723.469 | 10425.072 | 84672.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9861.434 | 9861.434 | 9861.434–9861.434 | 14114.081 | 84736.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12742.086 | 12742.086 | 12742.086–12742.086 | 20413.780 | 174832.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9840.535 | 9840.535 | 9840.535–9840.535 | 11511.179 | 83984.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9861.328 | 9861.328 | 9861.328–9861.328 | 14246.977 | 84016.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11282.961 | 11282.961 | 11282.961–11282.961 | 18974.961 | 170400.000 |
| O_cyberui | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9180.776 | 9218.277 | 9176.375–9227.652 | 10501.137 | 82400.000 |
| O_cyberui | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9379.822 | 9416.650 | 9308.486–9425.857 | 10343.642 | 82400.000 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9401.590 | 9492.712 | 9395.852–9515.492 | 15359.668 | 76528.000 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9613.179 | 9745.194 | 9557.022–9778.198 | 10199.591 | 76656.000 |
| O_cyberui | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 9177.909 | 9177.909 | 9177.909–9177.909 | 10671.596 | 82720.000 |
| O_cyberui | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 10644.447 | 10644.447 | 10644.447–10644.447 | 27505.058 | 95536.000 |
| O_cyberui | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 14845.727 | 14845.727 | 14845.727–14845.727 | 21779.473 | 136816.000 |
| O_cyberui | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9190.157 | 9190.157 | 9190.157–9190.157 | 10443.693 | 82160.000 |
| O_cyberui | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9510.400 | 9510.400 | 9510.400–9510.400 | 18014.180 | 90448.000 |
| O_cyberui | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12192.738 | 12192.738 | 12192.738–12192.738 | 18445.002 | 117648.000 |
| O_cyberui | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9096.792 | 9096.792 | 9096.792–9096.792 | 10387.747 | 82080.000 |
| O_cyberui | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 10331.764 | 10331.764 | 10331.764–10331.764 | 14488.912 | 88528.000 |
| O_cyberui | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 13859.028 | 13859.028 | 13859.028–13859.028 | 16241.943 | 119648.000 |
| O_cyberui | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9157.078 | 9157.078 | 9157.078–9157.078 | 10585.792 | 82080.000 |
| O_cyberui | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9406.627 | 9406.627 | 9406.627–9406.627 | 19450.814 | 86464.000 |
| O_cyberui | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 13031.860 | 13031.860 | 13031.860–13031.860 | 15346.639 | 114944.000 |
| A_stock | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8323.188 | 8323.188 | 8323.188–8323.188 | 14766.347 | 82016.000 |
| A_stock | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8444.239 | 8444.239 | 8444.239–8444.239 | 9106.358 | 82048.000 |
| B_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9378.083 | 9378.083 | 9378.083–9378.083 | 10951.771 | 82336.000 |
| B_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9383.234 | 9383.234 | 9383.234–9383.234 | 10178.911 | 82336.000 |
| C_simpleui | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 13817.229 | 13817.229 | 13817.229–13817.229 | 21280.604 | 90192.000 |
| C_simpleui | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14312.930 | 14312.930 | 14312.930–14312.930 | 17296.797 | 92272.000 |
| D_zenos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14545.078 | 14545.078 | 14545.078–14545.078 | 18280.516 | 96192.000 |
| D_zenos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14959.078 | 14959.078 | 14959.078–14959.078 | 16127.776 | 100800.000 |
| E_project_title | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8560.005 | 8560.005 | 8560.005–8560.005 | 15009.394 | 82688.000 |
| E_project_title | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8476.431 | 8476.431 | 8476.431–8476.431 | 9543.216 | 83584.000 |
| F_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9008.426 | 9008.426 | 9008.426–9008.426 | 9909.576 | 84096.000 |
| F_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9167.395 | 9167.395 | 9167.395–9167.395 | 10006.866 | 84128.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14706.426 | 14706.426 | 14706.426–14706.426 | 17545.821 | 90656.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15241.430 | 15241.430 | 15241.430–15241.430 | 18309.898 | 93216.000 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15482.606 | 15482.606 | 15482.606–15482.606 | 23550.811 | 94032.000 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15861.466 | 15861.466 | 15861.466–15861.466 | 17050.354 | 98624.000 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9962.587 | 9962.587 | 9962.587–9962.587 | 11287.981 | 85120.000 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 10079.270 | 10079.270 | 10079.270–10079.270 | 10912.878 | 85120.000 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14258.025 | 14258.025 | 14258.025–14258.025 | 15620.932 | 91984.000 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15197.440 | 15197.440 | 15197.440–15197.440 | 17395.806 | 94464.000 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15303.503 | 15303.503 | 15303.503–15303.503 | 18148.700 | 91312.000 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 16200.562 | 16200.562 | 16200.562–16200.562 | 18559.147 | 93264.000 |
| L_project_title_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9279.086 | 9279.086 | 9279.086–9279.086 | 9862.359 | 88512.000 |
| L_project_title_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9236.738 | 9236.738 | 9236.738–9236.738 | 10731.541 | 89776.000 |
| N_m1n1mal | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9739.461 | 9739.461 | 9739.461–9739.461 | 11426.308 | 83280.000 |
| N_m1n1mal | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9779.758 | 9779.758 | 9779.758–9779.758 | 10048.812 | 83312.000 |
| O_cyberui | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9148.640 | 9148.640 | 9148.640–9148.640 | 16355.750 | 82704.000 |
| O_cyberui | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9382.439 | 9382.439 | 9382.439–9382.439 | 10306.706 | 82784.000 |

## Data-derived comparisons

- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 24.724 ms vs 29.909 ms (17.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 22.819 ms vs 23.639 ms (3.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 15.879 ms vs 16.014 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 55.896 ms vs 165.887 ms (66.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 20.926 ms vs 29.909 ms (30.0% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 13.029 ms vs 23.639 ms (44.9% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 50 books): 16.014 ms vs 17.931 ms (10.7% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 12.264 ms vs 55.896 ms (78.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000).
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 13.139 ms vs 29.909 ms (56.1% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.069 ms vs 23.639 ms (32.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 15.001 ms vs 16.014 ms (6.3% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 16.082 ms vs 55.896 ms (71.2% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000).
- `E_project_title` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 20.502 ms vs 29.909 ms (31.5% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 15.623 ms vs 23.639 ms (33.9% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 16.014 ms vs 21.337 ms (24.9% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 15.335 ms vs 55.896 ms (72.6% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000).
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 17.958 ms vs 29.909 ms (40.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 19.606 ms vs 23.639 ms (17.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `F_vos` for `library_cached_paging` (warm, flat, 50 books): 16.014 ms vs 16.244 ms (1.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 50 books): 55.896 ms vs 86.997 ms (35.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 20.307 ms vs 20.926 ms (3.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 13.029 ms vs 15.904 ms (18.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 17.931 ms vs 20.023 ms (10.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 10.908 ms vs 12.264 ms (11.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 13.139 ms vs 13.601 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 2000 books): 16.053 ms vs 16.069 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 15.001 ms vs 16.087 ms (6.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 50 books): 16.035 ms vs 16.082 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 17.958 ms vs 19.729 ms (9.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 19.606 ms vs 20.285 ms (3.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 16.244 ms vs 16.294 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 50 books): 56.308 ms vs 86.997 ms (35.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 2000 books): 20.926 ms vs 21.432 ms (2.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 13.029 ms vs 16.090 ms (19.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 17.931 ms vs 19.163 ms (6.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 11.504 ms vs 12.264 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 21.432 ms vs 21.773 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 16.090 ms vs 16.114 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 18.601 ms vs 19.163 ms (2.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 11.504 ms vs 15.258 ms (24.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 2000 books): 20.263 ms vs 20.502 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 2000 books): 15.623 ms vs 16.543 ms (5.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 19.418 ms vs 21.337 ms (9.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 50 books): 15.335 ms vs 15.904 ms (3.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
