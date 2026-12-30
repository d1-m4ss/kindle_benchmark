# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase1`

Versions lock SHA-256: `2a1f0fb799d371b7a2c525012ecdec93621770e82f056c42d9da409a7e3575e3`
Reader flash setting: `unset`

Aggregated rows: 1588; PASS=1466; FAILED=0; UNSUPPORTED=122; DEPRECATED=0.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| A_stock | warm | flat | 2000 | 10 | 201.000 | 1/1 | 30/30 | 18.463 | 47.609 | 11.257 | 54.035 | 19.286 | 50.764 | 12.311 | 57.254 |
| A_stock | warm | flat | 50 | 10 | 6.000 | 1/1 | 5/30 | 115.915 | 197.443 | 19.554 | 249.299 | 21.295 | 58.535 | 13.479 | 100.118 |
| A_stock | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| A_stock | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| B_bookshelf | warm | flat | 2000 | 10 | 201.000 | 1/1 | 30/30 | 19.385 | 47.656 | 11.181 | 54.775 | 19.992 | 48.386 | 11.032 | 55.585 |
| B_bookshelf | warm | flat | 50 | 10 | 6.000 | 1/1 | 5/30 | 103.198 | 221.992 | 45.593 | 266.668 | 16.331 | 32.838 | 11.787 | 41.213 |
| B_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| B_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| C_simpleui | warm | flat | 2000 | 9 | 223.000 | 1/1 | 30/30 | 16.115 | 29.045 | 8.225 | 32.570 | 19.687 | 34.968 | 16.503 | 38.403 |
| C_simpleui | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 16.140 | 24.210 | 11.464 | 29.546 | 15.514 | 27.370 | 8.329 | 30.018 |
| C_simpleui | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| C_simpleui | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| D_zenos | warm | flat | 2000 | 5 | 400.000 | 1/1 | 30/30 | 16.104 | 29.362 | 6.629 | 31.925 | 15.646 | 28.676 | 6.007 | 30.512 |
| D_zenos | warm | flat | 50 | 5 | 10.000 | 1/1 | 9/30 | 15.987 | 22.885 | 7.044 | 25.627 | 16.115 | 25.790 | 6.981 | 26.805 |
| D_zenos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| D_zenos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| E_project_title | warm | flat | 2000 | 7 | 286.000 | 1/1 | 30/30 | 15.585 | 26.199 | 12.207 | 28.404 | 20.459 | 26.050 | 11.916 | 34.438 |
| E_project_title | warm | flat | 50 | 7 | 8.000 | 1/1 | 7/30 | 14.168 | 18.468 | 12.500 | 22.906 | 19.177 | 22.909 | 9.380 | 28.593 |
| E_project_title | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| E_project_title | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| F_vos | warm | flat | 2000 | 10 | 200.000 | 1/1 | 30/30 | 18.570 | 35.382 | 12.319 | 36.543 | 17.934 | 31.533 | 13.387 | 36.444 |
| F_vos | warm | flat | 50 | 10 | 5.000 | 1/1 | 4/30 | 86.675 | 134.779 | 24.194 | 150.053 | 16.813 | 32.809 | 12.085 | 44.640 |
| F_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| F_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| G_simpleui_bookshelf | warm | flat | 2000 | 9 | 223.000 | 1/1 | 30/30 | 16.094 | 29.874 | 7.892 | 32.606 | 18.683 | 36.558 | 14.580 | 38.560 |
| G_simpleui_bookshelf | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 15.036 | 22.822 | 9.307 | 27.258 | 16.380 | 27.007 | 8.147 | 28.510 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| G_simpleui_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| H_zenos_bookshelf | warm | flat | 2000 | 5 | 400.000 | 1/1 | 30/30 | 16.123 | 30.153 | 6.497 | 30.357 | 14.885 | 29.989 | 5.374 | 30.740 |
| H_zenos_bookshelf | warm | flat | 50 | 5 | 10.000 | 1/1 | 9/30 | 15.922 | 19.834 | 7.401 | 26.338 | 16.142 | 27.218 | 6.374 | 28.615 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| H_zenos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| I_vos_bookshelf | warm | flat | 2000 | 10 | 200.000 | 1/1 | 30/30 | 18.338 | 36.335 | 9.865 | 39.098 | 18.492 | 36.588 | 11.504 | 42.391 |
| I_vos_bookshelf | warm | flat | 50 | 10 | 5.000 | 1/1 | 4/30 | 84.460 | 125.460 | 28.708 | 142.288 | 16.152 | 44.246 | 11.971 | 50.021 |
| I_vos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| I_vos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| J_simpleui_vos | warm | flat | 2000 | 9 | 222.000 | 1/1 | 30/30 | 16.162 | 34.751 | 8.100 | 49.448 | 18.114 | 35.862 | 12.796 | 47.451 |
| J_simpleui_vos | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 16.048 | 25.181 | 10.762 | 31.240 | 16.957 | 27.676 | 13.266 | 28.830 |
| J_simpleui_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| J_simpleui_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | 9 | 222.000 | 1/1 | 30/30 | 16.095 | 33.195 | 7.914 | 66.072 | 20.190 | 36.761 | 14.849 | 58.774 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 15.987 | 26.702 | 9.790 | 32.374 | 16.754 | 29.115 | 13.605 | 30.383 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| L_project_title_vos | warm | flat | 2000 | 7 | 286.000 | 1/1 | 30/30 | 15.439 | 30.074 | 12.592 | 31.667 | 20.029 | 28.394 | 11.641 | 35.494 |
| L_project_title_vos | warm | flat | 50 | 7 | 8.000 | 1/1 | 7/30 | 14.877 | 22.054 | 9.111 | 23.889 | 16.555 | 25.331 | 8.839 | 28.201 |
| L_project_title_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| L_project_title_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| N_m1n1mal | warm | flat | 2000 | 6 | 334.000 | 1/1 | 30/30 | 15.851 | 15.918 | 5.066 | 16.085 | 15.384 | 15.767 | 9.197 | 21.324 |
| N_m1n1mal | warm | flat | 50 | 6 | 9.000 | 1/1 | 8/30 | 15.920 | 16.093 | 7.565 | 16.194 | 15.431 | 15.802 | 14.665 | 16.624 |
| N_m1n1mal | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| N_m1n1mal | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| O_cyberui | warm | flat | 2000 | 8 | 250.000 | 1/1 | 30/30 | 16.043 | 16.092 | 15.985 | 16.543 | 16.005 | 16.181 | 8.458 | 20.278 |
| O_cyberui | warm | flat | 50 | 8 | 7.000 | 1/1 | 6/30 | 16.061 | 16.385 | 16.036 | 16.670 | 15.956 | 16.022 | 15.884 | 16.679 |
| O_cyberui | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| O_cyberui | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| B_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 171.800 | 183.089 | 152.297 | 223.531 | 148.092 | 152.168 | 139.052 | 159.237 |
| B_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 23.441 | 33.582 | 18.076 | 36.058 | 15.974 | 16.162 | 15.787 | 17.051 |
| B_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 145.677 | 154.157 | 140.463 | 155.539 | 149.261 | 154.657 | 144.059 | 165.142 |
| B_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 31.095 | 40.921 | 17.730 | 47.281 | 16.352 | 24.390 | 9.358 | 25.879 |
| B_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 172.450 | 186.908 | 151.508 | 193.235 | 148.546 | 149.809 | 138.920 | 162.535 |
| B_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 42.623 | 52.695 | 19.383 | 54.823 | 15.986 | 16.448 | 7.891 | 17.828 |
| B_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 170.129 | 205.247 | 143.234 | 234.826 | 148.951 | 156.204 | 136.072 | 179.021 |
| B_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 37.698 | 52.513 | 23.402 | 59.087 | 16.185 | 22.896 | 12.754 | 25.319 |
| G_simpleui_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 171.491 | 177.970 | 144.405 | 230.804 | 148.542 | 152.831 | 139.315 | 162.071 |
| G_simpleui_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 23.330 | 34.962 | 11.462 | 42.620 | 16.140 | 16.327 | 4.339 | 18.488 |
| G_simpleui_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 151.676 | 157.247 | 143.776 | 159.038 | 148.827 | 151.119 | 129.588 | 158.446 |
| G_simpleui_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 15.921 | 20.837 | 10.060 | 23.025 | 15.962 | 16.245 | 8.393 | 17.787 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 171.133 | 186.035 | 149.643 | 220.740 | 149.135 | 150.558 | 141.681 | 163.048 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 22.667 | 32.522 | 14.060 | 36.199 | 16.002 | 16.399 | 11.207 | 22.310 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 156.096 | 186.319 | 140.555 | 197.963 | 148.735 | 151.540 | 128.945 | 169.544 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 16.368 | 22.072 | 10.282 | 24.887 | 16.082 | 16.231 | 4.421 | 17.651 |
| H_zenos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 157.093 | 164.496 | 145.041 | 172.440 | 148.506 | 155.899 | 134.681 | 161.166 |
| H_zenos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.171 | 18.033 | 9.967 | 26.314 | 16.008 | 16.659 | 13.451 | 20.271 |
| H_zenos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 152.475 | 157.923 | 142.991 | 162.135 | 148.537 | 159.449 | 136.129 | 163.726 |
| H_zenos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 15.979 | 25.569 | 14.177 | 27.105 | 15.892 | 16.142 | 14.012 | 18.443 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 155.531 | 163.733 | 141.253 | 176.765 | 148.680 | 153.301 | 140.227 | 163.976 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.099 | 21.074 | 9.918 | 44.915 | 15.851 | 16.299 | 14.104 | 17.694 |
| H_zenos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 156.338 | 165.483 | 142.638 | 165.928 | 148.471 | 153.401 | 140.304 | 159.398 |
| H_zenos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 15.655 | 29.176 | 10.282 | 40.974 | 15.945 | 16.282 | 14.473 | 17.074 |
| I_vos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 173.098 | 209.225 | 149.483 | 232.522 | 149.300 | 153.427 | 145.371 | 166.110 |
| I_vos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 49.977 | 64.302 | 33.039 | 74.091 | 17.341 | 25.955 | 13.683 | 32.296 |
| I_vos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 159.656 | 162.738 | 153.630 | 162.814 | 148.995 | 154.920 | 136.638 | 165.645 |
| I_vos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 28.968 | 38.956 | 17.730 | 44.182 | 15.784 | 18.369 | 8.925 | 32.402 |
| I_vos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 172.061 | 177.044 | 143.110 | 195.955 | 148.545 | 152.328 | 137.686 | 156.736 |
| I_vos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 40.319 | 48.785 | 21.406 | 55.304 | 16.021 | 16.211 | 12.420 | 18.391 |
| I_vos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 161.107 | 169.202 | 143.852 | 169.537 | 148.723 | 155.296 | 135.032 | 162.704 |
| I_vos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 30.684 | 40.428 | 22.382 | 41.961 | 15.190 | 22.790 | 13.205 | 26.662 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 172.133 | 184.694 | 149.545 | 244.788 | 148.450 | 151.274 | 134.712 | 163.476 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 23.362 | 29.529 | 12.012 | 41.900 | 16.122 | 16.339 | 13.557 | 19.046 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 152.005 | 157.339 | 146.803 | 160.246 | 148.990 | 150.863 | 128.832 | 174.047 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 16.063 | 20.454 | 8.644 | 21.756 | 15.970 | 16.797 | 12.181 | 18.300 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 155.721 | 167.274 | 142.835 | 219.150 | 149.261 | 151.069 | 143.946 | 155.915 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.121 | 19.667 | 10.635 | 28.417 | 15.951 | 16.242 | 13.928 | 18.502 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 154.102 | 186.507 | 148.427 | 194.643 | 148.936 | 150.565 | 136.585 | 175.986 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 18.959 | 26.428 | 8.451 | 26.625 | 15.982 | 16.335 | 4.557 | 18.009 |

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

- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 19.286 ms vs 19.992 ms (3.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 18.463 ms vs 19.385 ms (4.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.331 ms vs 21.295 ms (23.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 103.198 ms vs 115.915 ms (11.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 19.286 ms vs 19.687 ms (2.0% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.115 ms vs 18.463 ms (12.7% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 15.514 ms vs 21.295 ms (27.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 16.140 ms vs 115.915 ms (86.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000).
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 15.646 ms vs 19.286 ms (18.9% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.104 ms vs 18.463 ms (12.8% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.115 ms vs 21.295 ms (24.3% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 15.987 ms vs 115.915 ms (86.2% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000).
- `A_stock` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 2000 books): 19.286 ms vs 20.459 ms (5.7% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 15.585 ms vs 18.463 ms (15.6% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 19.177 ms vs 21.295 ms (9.9% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 14.168 ms vs 115.915 ms (87.8% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000).
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 17.934 ms vs 19.286 ms (7.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 2000 books): 18.463 ms vs 18.570 ms (0.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.813 ms vs 21.295 ms (21.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 86.675 ms vs 115.915 ms (25.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 18.683 ms vs 19.687 ms (5.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 2000 books): 16.094 ms vs 16.115 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 15.514 ms vs 16.380 ms (5.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 15.036 ms vs 16.140 ms (6.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_cached_paging` (warm, flat, 2000 books): 14.885 ms vs 15.646 ms (4.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 16.104 ms vs 16.123 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 16.115 ms vs 16.142 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 50 books): 15.922 ms vs 15.987 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 17.934 ms vs 18.492 ms (3.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 2000 books): 18.338 ms vs 18.570 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_cached_paging` (warm, flat, 50 books): 16.152 ms vs 16.813 ms (3.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 50 books): 84.460 ms vs 86.675 ms (2.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 18.114 ms vs 19.687 ms (8.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.115 ms vs 16.162 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 15.514 ms vs 16.957 ms (8.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 16.048 ms vs 16.140 ms (0.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 18.114 ms vs 20.190 ms (10.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.095 ms vs 16.162 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 16.754 ms vs 16.957 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 50 books): 15.987 ms vs 16.048 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 2000 books): 20.029 ms vs 20.459 ms (2.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_sequential_paging` (warm, flat, 2000 books): 15.439 ms vs 15.585 ms (0.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 16.555 ms vs 19.177 ms (13.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 50 books): 14.168 ms vs 14.877 ms (4.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.809 | 7.681 | 11.759 | 7.399–12.497 |
| A_stock | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 11.584 | 9.019 | 15.222 | 8.378–16.131 |
| A_stock | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 7.747 | 6.947 | 8.780 | 6.747–9.038 |
| A_stock | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 7.758 | 7.694 | 14.487 | 7.678–16.169 |
| A_stock | warm | flat | 2000 | change_sort_mode | PASS | 10 | 99.888 | 80.989 | 128.744 | 79.609–132.147 |
| A_stock | warm | flat | 2000 | close_book | PASS | 10 | 53.615 | 51.854 | 55.884 | 51.559–56.301 |
| A_stock | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.669 | 16.631 | 16.691 | 16.626–16.706 |
| A_stock | warm | flat | 2000 | home_to_library | PASS | 10 | 91.356 | 52.576 | 185.124 | 51.572–200.465 |
| A_stock | warm | flat | 2000 | library_cached_paging | PASS | 30 | 19.286 | 13.364 | 50.764 | 12.311–57.254 |
| A_stock | warm | flat | 2000 | library_first_render | PASS | 10 | 40.386 | 38.843 | 69.518 | 37.431–88.747 |
| A_stock | warm | flat | 2000 | library_folder_back | PASS | 10 | 40.076 | 37.301 | 60.856 | 37.270–61.760 |
| A_stock | warm | flat | 2000 | library_folder_enter | PASS | 10 | 7.669 | 4.167 | 12.341 | 3.781–14.083 |
| A_stock | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 18.463 | 16.604 | 47.609 | 11.257–54.035 |
| A_stock | warm | flat | 2000 | open_book | PASS | 10 | 49.463 | 44.515 | 53.710 | 43.821–70.972 |
| A_stock | warm | flat | 2000 | open_book_minimal | PASS | 10 | 55.711 | 53.422 | 56.511 | 52.201–56.820 |
| A_stock | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.685 | 15.652 | 16.692 | 6.899–16.701 |
| A_stock | warm | flat | 2000 | repeated_nav | PASS | 2 | 268.778 | 264.833 | 272.722 | 263.847–273.708 |
| A_stock | warm | flat | 50 | change_sort_mode | PASS | 10 | 28.203 | 19.212 | 52.925 | 19.207–54.216 |
| A_stock | warm | flat | 50 | close_book | PASS | 10 | 23.956 | 21.603 | 33.108 | 19.353–33.651 |
| A_stock | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.652 | 16.628 | 16.665 | 16.615–16.673 |
| A_stock | warm | flat | 50 | home_to_library | PASS | 10 | 23.232 | 21.355 | 36.478 | 20.892–39.676 |
| A_stock | warm | flat | 50 | library_cached_paging | PASS | 30 | 21.295 | 13.761 | 58.535 | 13.479–100.118 |
| A_stock | warm | flat | 50 | library_first_render | PASS | 10 | 24.041 | 22.133 | 46.902 | 22.098–47.762 |
| A_stock | warm | flat | 50 | library_folder_back | PASS | 10 | 16.865 | 15.906 | 27.247 | 14.966–27.737 |
| A_stock | warm | flat | 50 | library_folder_enter | PASS | 10 | 13.488 | 4.402 | 16.394 | 4.267–16.628 |
| A_stock | warm | flat | 50 | library_sequential_paging | PASS | 5 | 115.915 | 51.472 | 197.443 | 19.554–249.299 |
| A_stock | warm | flat | 50 | open_book | PASS | 10 | 44.940 | 30.237 | 51.037 | 29.161–52.347 |
| A_stock | warm | flat | 50 | open_book_minimal | PASS | 10 | 36.940 | 31.117 | 48.453 | 30.914–51.246 |
| A_stock | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.672 | 14.968 | 17.921 | 13.926–28.995 |
| A_stock | warm | flat | 50 | repeated_nav | PASS | 2 | 181.192 | 177.898 | 184.486 | 177.074–185.309 |
| A_stock | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.111 | 10.193 | 21.999 | 9.449–22.922 |
| A_stock | warm | hierarchical | 2000 | close_book | PASS | 10 | 20.761 | 19.413 | 21.828 | 19.126–22.011 |
| A_stock | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.661 | 16.615 | 16.691 | 16.615–16.695 |
| A_stock | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.125 | 10.558 | 21.641 | 8.857–23.424 |
| A_stock | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.102 | 10.546 | 21.472 | 10.524–21.548 |
| A_stock | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.259 | 10.759 | 17.120 | 9.560–21.501 |
| A_stock | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.832 | 11.597 | 25.733 | 10.177–25.746 |
| A_stock | warm | hierarchical | 2000 | open_book | PASS | 10 | 41.953 | 38.976 | 45.268 | 38.704–48.747 |
| A_stock | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 43.850 | 39.374 | 45.451 | 37.198–46.133 |
| A_stock | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.672 | 16.645 | 23.361 | 16.641–23.909 |
| A_stock | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.088 | 10.596 | 21.544 | 10.545–21.594 |
| A_stock | warm | hierarchical | 50 | close_book | PASS | 10 | 21.291 | 16.271 | 25.546 | 16.148–31.409 |
| A_stock | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.640 | 16.610 | 16.670 | 16.604–16.675 |
| A_stock | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.054 | 10.670 | 21.959 | 8.740–23.506 |
| A_stock | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.123 | 10.895 | 21.311 | 10.787–21.641 |
| A_stock | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.624 | 10.437 | 17.287 | 9.548–22.583 |
| A_stock | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.637 | 14.803 | 24.749 | 12.903–25.035 |
| A_stock | warm | hierarchical | 50 | open_book | PASS | 10 | 30.559 | 27.942 | 42.817 | 26.712–44.697 |
| A_stock | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 32.831 | 27.176 | 38.937 | 26.850–42.933 |
| A_stock | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.668 | 15.943 | 17.351 | 9.684–23.340 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.655 | 8.283 | 8.985 | 8.190–9.067 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 9.284 | 7.980 | 9.919 | 7.654–10.078 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 9.124 | 7.385 | 11.098 | 6.950–11.591 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 16.113 | 14.959 | 16.123 | 14.671–16.125 |
| B_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 148.092 | 145.743 | 152.168 | 139.052–159.237 |
| B_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.974 | 15.814 | 16.162 | 15.787–17.051 |
| B_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 35.132 | 29.637 | 73.561 | 28.039–87.911 |
| B_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 171.800 | 154.226 | 183.089 | 152.297–223.531 |
| B_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 23.441 | 22.027 | 33.582 | 18.076–36.058 |
| B_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 102.889 | 84.544 | 136.023 | 80.664–137.161 |
| B_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 55.752 | 52.795 | 192.139 | 52.478–192.147 |
| B_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 8.845 | 6.314 | 14.887 | 5.706–15.054 |
| B_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.654 | 16.633 | 16.685 | 16.614–16.717 |
| B_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 112.167 | 56.522 | 155.697 | 55.963–206.352 |
| B_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 19.992 | 13.302 | 48.386 | 11.032–55.585 |
| B_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 42.302 | 40.451 | 74.515 | 39.200–86.692 |
| B_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 39.773 | 38.896 | 63.189 | 38.846–63.342 |
| B_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 5.793 | 4.270 | 10.876 | 3.857–11.263 |
| B_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 19.385 | 16.896 | 47.656 | 11.181–54.775 |
| B_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 159.548 | 110.198 | 213.887 | 100.814–224.679 |
| B_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 107.934 | 61.796 | 134.746 | 58.602–150.996 |
| B_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 37.142 | 35.491 | 40.663 | 33.006–43.159 |
| B_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.680 | 16.554 | 16.690 | 16.406–16.702 |
| B_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 343.655 | 341.978 | 345.332 | 341.559–345.751 |
| B_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 149.261 | 147.466 | 154.657 | 144.059–165.142 |
| B_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.352 | 12.751 | 24.390 | 9.358–25.879 |
| B_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 16.163 | 10.879 | 21.275 | 8.395–43.121 |
| B_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 145.677 | 140.721 | 154.157 | 140.463–155.539 |
| B_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 31.095 | 22.541 | 40.921 | 17.730–47.281 |
| B_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 32.910 | 25.629 | 63.757 | 25.545–65.991 |
| B_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 20.337 | 14.952 | 68.822 | 14.865–70.360 |
| B_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 16.343 | 15.024 | 16.395 | 11.431–16.397 |
| B_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.623 | 16.687 | 16.618–16.688 |
| B_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 24.089 | 21.886 | 36.722 | 20.889–40.706 |
| B_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.331 | 12.667 | 32.838 | 11.787–41.213 |
| B_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 29.004 | 23.141 | 44.368 | 19.033–57.461 |
| B_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 17.574 | 16.599 | 35.076 | 14.966–36.548 |
| B_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 10.255 | 4.800 | 16.205 | 4.137–16.395 |
| B_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 103.198 | 57.985 | 221.992 | 45.593–266.668 |
| B_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 75.695 | 56.431 | 105.243 | 47.700–129.200 |
| B_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 69.250 | 43.134 | 75.565 | 41.430–77.683 |
| B_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 16.914 | 16.585 | 17.292 | 13.962–19.913 |
| B_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.660 | 16.625 | 16.678 | 16.596–16.700 |
| B_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 252.978 | 229.821 | 276.135 | 224.032–281.924 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 148.546 | 144.844 | 149.809 | 138.920–162.535 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.986 | 15.568 | 16.448 | 7.891–17.828 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 32.417 | 29.042 | 46.790 | 28.862–50.281 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 172.450 | 160.857 | 186.908 | 151.508–193.235 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 42.623 | 30.797 | 52.695 | 19.383–54.823 |
| B_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.139 | 9.692 | 22.562 | 8.500–23.739 |
| B_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 24.036 | 20.635 | 60.720 | 19.218–81.517 |
| B_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 14.559 | 10.469 | 15.880 | 6.821–16.092 |
| B_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.658 | 16.635 | 16.706 | 16.603–16.720 |
| B_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.090 | 9.998 | 22.225 | 8.977–23.386 |
| B_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.120 | 10.220 | 22.087 | 10.018–22.175 |
| B_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.017 | 10.693 | 17.196 | 8.772–21.775 |
| B_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.839 | 11.585 | 26.030 | 10.654–26.705 |
| B_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 69.648 | 44.448 | 76.928 | 42.609–78.354 |
| B_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 39.604 | 35.613 | 48.556 | 33.168–50.785 |
| B_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 27.183 | 23.655 | 28.094 | 23.628–28.395 |
| B_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.663 | 16.641 | 16.681 | 16.640–16.695 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 148.951 | 146.435 | 156.204 | 136.072–179.021 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.185 | 13.852 | 22.896 | 12.754–25.319 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 23.286 | 19.877 | 36.736 | 19.297–40.118 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 170.129 | 152.439 | 205.247 | 143.234–234.826 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 37.698 | 25.716 | 52.513 | 23.402–59.087 |
| B_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.075 | 10.602 | 21.574 | 10.075–22.060 |
| B_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 18.078 | 16.390 | 29.196 | 15.116–78.422 |
| B_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 14.586 | 12.959 | 16.433 | 10.790–16.479 |
| B_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.651 | 16.624 | 16.687 | 16.618–16.689 |
| B_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.089 | 10.168 | 22.122 | 9.205–23.547 |
| B_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.109 | 10.385 | 21.775 | 10.319–21.868 |
| B_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.017 | 10.265 | 17.333 | 8.801–23.039 |
| B_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.684 | 14.416 | 25.710 | 13.698–25.731 |
| B_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 61.061 | 46.542 | 97.208 | 41.975–99.531 |
| B_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 43.296 | 33.964 | 50.259 | 28.185–51.555 |
| B_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 19.481 | 17.708 | 21.998 | 16.977–22.349 |
| B_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.673 | 16.663 | 16.701 | 16.663–16.707 |
| C_simpleui | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 16.366 | 14.259 | 16.956 | 13.732–17.103 |
| C_simpleui | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 22.940 | 22.586 | 24.994 | 22.497–25.508 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 21.406 | 21.256 | 22.594 | 21.219–22.891 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 31.174 | 26.970 | 33.806 | 25.919–34.464 |
| C_simpleui | warm | flat | 2000 | change_sort_mode | PASS | 10 | 66.546 | 63.426 | 95.205 | 63.239–97.331 |
| C_simpleui | warm | flat | 2000 | close_book | PASS | 10 | 29.239 | 17.888 | 39.807 | 17.742–45.320 |
| C_simpleui | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.728 | 16.681 | 16.802 | 16.628–16.815 |
| C_simpleui | warm | flat | 2000 | home_to_library | PASS | 10 | 18.060 | 17.033 | 30.438 | 15.856–35.526 |
| C_simpleui | warm | flat | 2000 | library_cached_paging | PASS | 30 | 19.687 | 17.517 | 34.968 | 16.503–38.403 |
| C_simpleui | warm | flat | 2000 | library_first_render | PASS | 10 | 74.977 | 64.085 | 81.542 | 60.391–87.801 |
| C_simpleui | warm | flat | 2000 | library_folder_back | PASS | 10 | 49.193 | 44.749 | 70.075 | 42.110–70.102 |
| C_simpleui | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.021 | 5.683 | 13.555 | 5.633–13.560 |
| C_simpleui | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.115 | 9.181 | 29.045 | 8.225–32.570 |
| C_simpleui | warm | flat | 2000 | open_book | PASS | 10 | 33.541 | 31.450 | 58.057 | 31.120–60.858 |
| C_simpleui | warm | flat | 2000 | open_book_minimal | PASS | 10 | 34.598 | 31.190 | 48.046 | 30.655–58.748 |
| C_simpleui | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.603 | 15.220 | 16.635 | 3.668–16.645 |
| C_simpleui | warm | flat | 2000 | repeated_nav | PASS | 2 | 163.231 | 147.089 | 179.372 | 143.053–183.408 |
| C_simpleui | warm | flat | 2000 | start_to_home | PASS | 10 | 14.031 | 11.796 | 15.927 | 3.510–16.545 |
| C_simpleui | warm | flat | 50 | change_sort_mode | PASS | 10 | 28.464 | 26.042 | 40.290 | 24.262–40.432 |
| C_simpleui | warm | flat | 50 | close_book | PASS | 10 | 29.719 | 22.843 | 43.894 | 21.663–44.135 |
| C_simpleui | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.742 | 16.685 | 16.785 | 16.684–16.808 |
| C_simpleui | warm | flat | 50 | home_to_library | PASS | 10 | 17.507 | 16.762 | 28.602 | 16.700–29.869 |
| C_simpleui | warm | flat | 50 | library_cached_paging | PASS | 30 | 15.514 | 9.154 | 27.370 | 8.329–30.018 |
| C_simpleui | warm | flat | 50 | library_first_render | PASS | 10 | 45.776 | 40.414 | 54.806 | 38.397–65.912 |
| C_simpleui | warm | flat | 50 | library_folder_back | PASS | 10 | 20.332 | 18.092 | 22.510 | 16.871–29.934 |
| C_simpleui | warm | flat | 50 | library_folder_enter | PASS | 10 | 7.791 | 5.479 | 15.775 | 4.936–27.095 |
| C_simpleui | warm | flat | 50 | library_sequential_paging | PASS | 5 | 16.140 | 13.157 | 24.210 | 11.464–29.546 |
| C_simpleui | warm | flat | 50 | open_book | PASS | 10 | 31.696 | 30.568 | 52.057 | 30.021–52.510 |
| C_simpleui | warm | flat | 50 | open_book_minimal | PASS | 10 | 40.784 | 31.180 | 54.351 | 30.203–60.026 |
| C_simpleui | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.567 | 15.555 | 16.617 | 6.821–16.638 |
| C_simpleui | warm | flat | 50 | repeated_nav | PASS | 2 | 215.299 | 213.116 | 217.483 | 212.570–218.029 |
| C_simpleui | warm | flat | 50 | start_to_home | PASS | 10 | 14.098 | 11.927 | 15.346 | 2.584–15.678 |
| C_simpleui | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.128 | 13.297 | 29.745 | 12.809–30.552 |
| C_simpleui | warm | hierarchical | 2000 | close_book | PASS | 10 | 35.388 | 25.842 | 43.518 | 21.821–46.693 |
| C_simpleui | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.712 | 16.665 | 16.758 | 16.644–16.816 |
| C_simpleui | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.679 | 16.635 | 27.483 | 16.419–29.121 |
| C_simpleui | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.825 | 29.842 | 44.841 | 23.260–44.855 |
| C_simpleui | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.245 | 11.719 | 25.512 | 10.792–26.062 |
| C_simpleui | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 13.739 | 11.789 | 28.440 | 11.671–32.937 |
| C_simpleui | warm | hierarchical | 2000 | open_book | PASS | 10 | 30.616 | 29.905 | 51.788 | 29.632–52.256 |
| C_simpleui | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 31.055 | 29.913 | 50.321 | 29.545–50.714 |
| C_simpleui | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.608 | 6.533 | 16.638 | 5.807–16.642 |
| C_simpleui | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.627 | 15.354 | 16.685 | 4.631–16.723 |
| C_simpleui | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 15.858 | 12.313 | 25.403 | 11.954–26.688 |
| C_simpleui | warm | hierarchical | 50 | close_book | PASS | 10 | 32.877 | 24.065 | 43.838 | 23.770–44.401 |
| C_simpleui | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.717 | 16.660 | 16.780 | 16.634–16.821 |
| C_simpleui | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.669 | 16.622 | 27.323 | 16.397–29.906 |
| C_simpleui | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.771 | 25.114 | 45.291 | 23.767–48.329 |
| C_simpleui | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.643 | 10.762 | 26.083 | 8.622–26.169 |
| C_simpleui | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.650 | 9.162 | 26.098 | 7.907–26.490 |
| C_simpleui | warm | hierarchical | 50 | open_book | PASS | 10 | 31.869 | 30.156 | 51.187 | 29.988–55.613 |
| C_simpleui | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 30.761 | 30.169 | 49.359 | 29.791–49.694 |
| C_simpleui | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.582 | 5.700 | 16.635 | 5.321–16.661 |
| C_simpleui | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.655 | 15.043 | 16.676 | 4.739–16.681 |
| D_zenos | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 15.688 | 15.256 | 16.224 | 15.148–16.358 |
| D_zenos | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 13.618 | 12.966 | 15.438 | 12.803–15.893 |
| D_zenos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 15.041 | 14.283 | 16.125 | 14.093–16.396 |
| D_zenos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 12.914 | 12.575 | 14.639 | 12.490–15.070 |
| D_zenos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 37.741 | 35.572 | 56.158 | 35.442–60.163 |
| D_zenos | warm | flat | 2000 | close_book | PASS | 10 | 20.790 | 17.402 | 37.388 | 16.622–45.875 |
| D_zenos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.999 | 16.891 | 17.119 | 16.890–17.155 |
| D_zenos | warm | flat | 2000 | home_to_library | PASS | 10 | 16.715 | 16.654 | 16.745 | 16.653–16.762 |
| D_zenos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 15.646 | 7.272 | 28.676 | 6.007–30.512 |
| D_zenos | warm | flat | 2000 | library_first_render | PASS | 10 | 16.816 | 15.147 | 19.161 | 14.801–21.268 |
| D_zenos | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.642 | 13.683 | 29.283 | 12.960–29.505 |
| D_zenos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 15.678 | 4.715 | 29.531 | 4.061–29.903 |
| D_zenos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.104 | 7.252 | 29.362 | 6.629–31.925 |
| D_zenos | warm | flat | 2000 | open_book | PASS | 10 | 38.075 | 36.786 | 43.880 | 36.601–57.957 |
| D_zenos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 38.645 | 36.093 | 49.148 | 33.176–59.835 |
| D_zenos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.411 | 7.417 | 16.526 | 4.064–16.965 |
| D_zenos | warm | flat | 2000 | repeated_nav | PASS | 2 | 166.735 | 166.723 | 166.747 | 166.720–166.750 |
| D_zenos | warm | flat | 2000 | start_to_home | PASS | 10 | 16.606 | 15.082 | 16.639 | 12.873–16.652 |
| D_zenos | warm | flat | 50 | change_sort_mode | PASS | 10 | 15.454 | 10.740 | 26.596 | 9.828–26.675 |
| D_zenos | warm | flat | 50 | close_book | PASS | 10 | 30.304 | 18.507 | 39.574 | 18.061–42.188 |
| D_zenos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.928 | 16.841 | 17.035 | 16.811–17.118 |
| D_zenos | warm | flat | 50 | home_to_library | PASS | 10 | 16.680 | 16.660 | 16.691 | 16.652–16.741 |
| D_zenos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.115 | 10.364 | 25.790 | 6.981–26.805 |
| D_zenos | warm | flat | 50 | library_first_render | PASS | 10 | 15.546 | 14.312 | 16.907 | 14.038–18.803 |
| D_zenos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.673 | 13.463 | 26.820 | 11.812–27.257 |
| D_zenos | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.441 | 6.939 | 26.493 | 6.619–26.880 |
| D_zenos | warm | flat | 50 | library_sequential_paging | PASS | 9 | 15.987 | 7.047 | 22.885 | 7.044–25.627 |
| D_zenos | warm | flat | 50 | open_book | PASS | 10 | 36.863 | 30.409 | 62.255 | 29.806–64.615 |
| D_zenos | warm | flat | 50 | open_book_minimal | PASS | 10 | 48.630 | 30.692 | 57.162 | 29.428–57.774 |
| D_zenos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.329 | 11.185 | 16.736 | 3.176–19.275 |
| D_zenos | warm | flat | 50 | repeated_nav | PASS | 2 | 167.051 | 166.779 | 167.323 | 166.711–167.391 |
| D_zenos | warm | flat | 50 | start_to_home | PASS | 10 | 16.627 | 16.396 | 16.663 | 14.929–16.666 |
| D_zenos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.214 | 10.583 | 27.662 | 10.244–27.693 |
| D_zenos | warm | hierarchical | 2000 | close_book | PASS | 10 | 38.230 | 17.539 | 45.495 | 16.177–60.017 |
| D_zenos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.927 | 16.708 | 17.002 | 16.468–17.112 |
| D_zenos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.692 | 16.637 | 16.718 | 16.615–16.723 |
| D_zenos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.161 | 16.093 | 16.178 | 15.991–16.196 |
| D_zenos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.446 | 10.539 | 27.959 | 8.768–28.017 |
| D_zenos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.624 | 10.560 | 18.154 | 8.277–28.126 |
| D_zenos | warm | hierarchical | 2000 | open_book | PASS | 10 | 33.841 | 32.056 | 47.310 | 31.837–47.837 |
| D_zenos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 34.812 | 33.855 | 39.631 | 33.153–44.239 |
| D_zenos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.343 | 5.502 | 16.449 | 3.004–16.504 |
| D_zenos | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.616 | 16.583 | 16.654 | 16.579–16.680 |
| D_zenos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.137 | 10.316 | 25.498 | 9.242–25.520 |
| D_zenos | warm | hierarchical | 50 | close_book | PASS | 10 | 29.021 | 17.293 | 39.064 | 16.326–40.822 |
| D_zenos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.990 | 16.910 | 17.045 | 16.836–17.067 |
| D_zenos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.716 | 16.666 | 16.765 | 16.638–16.805 |
| D_zenos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.130 | 16.008 | 16.199 | 15.850–16.345 |
| D_zenos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.652 | 9.117 | 26.061 | 8.785–26.687 |
| D_zenos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.651 | 8.028 | 26.978 | 6.786–27.567 |
| D_zenos | warm | hierarchical | 50 | open_book | PASS | 10 | 32.233 | 29.456 | 64.484 | 29.163–64.726 |
| D_zenos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 40.395 | 28.323 | 56.219 | 27.924–62.023 |
| D_zenos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.382 | 10.872 | 33.590 | 7.429–34.452 |
| D_zenos | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.652 | 16.608 | 16.690 | 16.545–16.691 |
| E_project_title | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 11.739 | 11.208 | 12.149 | 11.075–12.251 |
| E_project_title | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 11.508 | 10.887 | 12.317 | 10.732–12.519 |
| E_project_title | warm | flat | 2000 | change_sort_mode | PASS | 10 | 78.655 | 69.877 | 106.885 | 63.108–110.892 |
| E_project_title | warm | flat | 2000 | close_book | PASS | 10 | 64.197 | 48.459 | 67.891 | 48.247–68.077 |
| E_project_title | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.654 | 16.628 | 16.688 | 16.603–16.688 |
| E_project_title | warm | flat | 2000 | home_to_library | PASS | 10 | 42.803 | 40.900 | 49.592 | 40.105–51.083 |
| E_project_title | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.459 | 13.119 | 26.050 | 11.916–34.438 |
| E_project_title | warm | flat | 2000 | library_first_render | PASS | 10 | 42.234 | 40.735 | 50.840 | 39.956–52.069 |
| E_project_title | warm | flat | 2000 | library_folder_back | PASS | 10 | 38.285 | 37.265 | 48.296 | 36.386–48.571 |
| E_project_title | warm | flat | 2000 | library_folder_enter | PASS | 10 | 8.522 | 2.943 | 11.818 | 2.659–20.985 |
| E_project_title | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 15.585 | 13.484 | 26.199 | 12.207–28.404 |
| E_project_title | warm | flat | 2000 | open_book | PASS | 10 | 52.334 | 49.976 | 55.614 | 47.939–57.222 |
| E_project_title | warm | flat | 2000 | open_book_minimal | PASS | 10 | 50.296 | 48.711 | 53.559 | 45.957–55.254 |
| E_project_title | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.666 | 16.565 | 17.843 | 16.363–28.229 |
| E_project_title | warm | flat | 2000 | repeated_nav | PASS | 2 | 229.605 | 209.434 | 249.775 | 204.391–254.818 |
| E_project_title | warm | flat | 50 | change_sort_mode | PASS | 10 | 31.373 | 22.245 | 35.254 | 19.880–39.809 |
| E_project_title | warm | flat | 50 | close_book | PASS | 10 | 27.231 | 23.788 | 31.876 | 21.930–31.882 |
| E_project_title | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.661 | 16.633 | 16.681 | 16.596–16.703 |
| E_project_title | warm | flat | 50 | home_to_library | PASS | 10 | 17.167 | 15.631 | 21.074 | 15.435–22.888 |
| E_project_title | warm | flat | 50 | library_cached_paging | PASS | 30 | 19.177 | 12.038 | 22.909 | 9.380–28.593 |
| E_project_title | warm | flat | 50 | library_first_render | PASS | 10 | 16.742 | 15.776 | 22.665 | 15.721–22.953 |
| E_project_title | warm | flat | 50 | library_folder_back | PASS | 10 | 16.690 | 15.137 | 17.621 | 14.852–21.971 |
| E_project_title | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.241 | 10.410 | 17.166 | 9.724–21.706 |
| E_project_title | warm | flat | 50 | library_sequential_paging | PASS | 7 | 14.168 | 13.446 | 18.468 | 12.500–22.906 |
| E_project_title | warm | flat | 50 | open_book | PASS | 10 | 38.666 | 36.618 | 44.105 | 36.169–44.795 |
| E_project_title | warm | flat | 50 | open_book_minimal | PASS | 10 | 40.621 | 35.975 | 44.976 | 32.581–45.517 |
| E_project_title | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.669 | 16.585 | 24.098 | 16.283–25.938 |
| E_project_title | warm | flat | 50 | repeated_nav | PASS | 2 | 197.500 | 176.444 | 218.557 | 171.180–223.821 |
| E_project_title | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.806 | 12.513 | 22.117 | 11.664–23.468 |
| E_project_title | warm | hierarchical | 2000 | close_book | PASS | 10 | 24.660 | 18.545 | 27.574 | 17.331–28.498 |
| E_project_title | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.648 | 16.618 | 16.710 | 16.523–16.746 |
| E_project_title | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.118 | 11.169 | 21.854 | 11.092–23.087 |
| E_project_title | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.159 | 11.305 | 21.543 | 11.268–21.565 |
| E_project_title | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.166 | 13.276 | 16.621 | 12.487–16.691 |
| E_project_title | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 15.631 | 12.551 | 25.260 | 12.418–25.681 |
| E_project_title | warm | hierarchical | 2000 | open_book | PASS | 10 | 33.730 | 24.062 | 38.478 | 23.444–40.858 |
| E_project_title | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 37.791 | 30.823 | 39.202 | 29.029–40.218 |
| E_project_title | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.652 | 15.846 | 17.440 | 8.974–23.676 |
| E_project_title | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 15.471 | 13.225 | 21.906 | 13.039–22.276 |
| E_project_title | warm | hierarchical | 50 | close_book | PASS | 10 | 20.281 | 17.949 | 27.795 | 14.954–28.789 |
| E_project_title | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.627 | 16.685 | 16.627–16.689 |
| E_project_title | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.120 | 11.539 | 21.893 | 10.681–23.148 |
| E_project_title | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.148 | 11.557 | 21.589 | 11.010–21.722 |
| E_project_title | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 17.046 | 14.906 | 19.560 | 10.186–23.764 |
| E_project_title | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.409 | 11.266 | 18.096 | 10.357–18.217 |
| E_project_title | warm | hierarchical | 50 | open_book | PASS | 10 | 38.912 | 36.435 | 43.925 | 34.042–44.268 |
| E_project_title | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 39.257 | 32.541 | 44.934 | 31.963–45.204 |
| E_project_title | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.681 | 16.634 | 23.409 | 16.628–23.773 |
| F_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 19.266 | 17.498 | 26.439 | 17.056–28.232 |
| F_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.749 | 32.747 | 32.797 | 32.747–32.809 |
| F_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 116.054 | 86.374 | 136.493 | 85.804–138.488 |
| F_vos | warm | flat | 2000 | close_book | PASS | 10 | 77.047 | 74.385 | 80.409 | 64.129–82.274 |
| F_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.651 | 16.613 | 16.672 | 16.607–16.686 |
| F_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 60.501 | 53.117 | 77.625 | 51.817–84.964 |
| F_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 17.934 | 14.485 | 31.533 | 13.387–36.444 |
| F_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 60.120 | 53.654 | 72.898 | 52.799–73.717 |
| F_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 46.674 | 44.868 | 60.569 | 43.608–60.879 |
| F_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 3.976 | 3.284 | 6.220 | 3.011–6.651 |
| F_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 18.570 | 16.896 | 35.382 | 12.319–36.543 |
| F_vos | warm | flat | 2000 | open_book | PASS | 10 | 50.985 | 48.227 | 53.119 | 47.977–53.228 |
| F_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 50.222 | 46.466 | 51.119 | 45.089–51.913 |
| F_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.665 | 15.593 | 16.704 | 8.193–16.776 |
| F_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 248.695 | 238.905 | 258.485 | 236.457–260.933 |
| F_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 34.724 | 26.174 | 48.662 | 18.772–53.189 |
| F_vos | warm | flat | 50 | close_book | PASS | 10 | 33.928 | 29.927 | 42.323 | 29.874–42.598 |
| F_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.654 | 16.620 | 16.676 | 16.594–16.685 |
| F_vos | warm | flat | 50 | home_to_library | PASS | 10 | 32.922 | 29.688 | 48.531 | 29.036–54.124 |
| F_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.813 | 12.740 | 32.809 | 12.085–44.640 |
| F_vos | warm | flat | 50 | library_first_render | PASS | 10 | 50.328 | 32.628 | 62.254 | 32.133–79.877 |
| F_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.939 | 15.841 | 25.967 | 14.729–26.450 |
| F_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 15.357 | 7.115 | 25.689 | 5.736–25.838 |
| F_vos | warm | flat | 50 | library_sequential_paging | PASS | 4 | 86.675 | 39.199 | 134.779 | 24.194–150.053 |
| F_vos | warm | flat | 50 | open_book | PASS | 10 | 49.910 | 44.046 | 52.824 | 42.474–54.519 |
| F_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 43.347 | 32.489 | 52.978 | 30.719–53.606 |
| F_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.668 | 15.657 | 16.680 | 6.890–16.687 |
| F_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 170.688 | 166.317 | 175.058 | 165.225–176.150 |
| F_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.141 | 9.676 | 22.547 | 8.465–23.803 |
| F_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 33.582 | 32.660 | 34.380 | 32.025–34.408 |
| F_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.663 | 16.640 | 16.680 | 16.628–16.681 |
| F_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.676 | 32.633 | 32.705 | 32.628–32.718 |
| F_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.684 | 32.636 | 32.695 | 32.596–32.702 |
| F_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.532 | 10.234 | 21.999 | 9.532–23.481 |
| F_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.538 | 11.381 | 26.685 | 8.235–27.913 |
| F_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 50.832 | 46.788 | 52.888 | 43.707–52.993 |
| F_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 37.459 | 30.248 | 48.757 | 29.320–49.008 |
| F_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.654 | 16.626 | 17.396 | 16.626–23.780 |
| F_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.064 | 10.306 | 21.788 | 9.831–22.291 |
| F_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 22.685 | 20.656 | 24.338 | 19.919–25.761 |
| F_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.655 | 16.645 | 16.677 | 16.643–16.681 |
| F_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.683 | 32.587 | 32.746 | 32.581–32.750 |
| F_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.669 | 32.645 | 32.694 | 32.642–32.717 |
| F_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.663 | 15.934 | 22.972 | 10.091–23.139 |
| F_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.886 | 11.744 | 25.455 | 9.209–25.766 |
| F_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 42.620 | 34.008 | 46.185 | 30.078–49.995 |
| F_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 42.385 | 32.768 | 47.385 | 32.652–48.674 |
| F_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.661 | 9.963 | 16.692 | 9.454–16.702 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 21.369 | 19.925 | 22.166 | 19.564–22.365 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.604 | 32.159 | 33.182 | 32.048–33.327 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 148.542 | 145.695 | 152.831 | 139.315–162.071 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.140 | 15.601 | 16.327 | 4.339–18.488 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 33.097 | 31.022 | 69.883 | 29.791–172.428 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 171.491 | 153.832 | 177.970 | 144.405–230.804 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 23.330 | 14.473 | 34.962 | 11.462–42.620 |
| G_simpleui_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 70.100 | 64.513 | 99.517 | 64.095–102.039 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 41.433 | 19.258 | 69.994 | 18.404–70.122 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 25.877 | 23.252 | 29.994 | 23.203–30.155 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.712 | 16.684 | 16.743 | 16.666–16.745 |
| G_simpleui_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 17.200 | 16.795 | 30.800 | 16.649–34.174 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 18.683 | 16.000 | 36.558 | 14.580–38.560 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 75.867 | 63.829 | 85.472 | 63.514–90.396 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 49.130 | 45.092 | 69.512 | 45.078–70.077 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.438 | 6.247 | 11.249 | 6.149–16.204 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.094 | 9.490 | 29.874 | 7.892–32.606 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 70.424 | 53.997 | 100.228 | 51.784–118.855 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 63.936 | 50.712 | 69.631 | 47.468–79.067 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 36.576 | 33.515 | 39.908 | 32.774–45.916 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.581 | 16.550 | 16.621 | 16.528–16.638 |
| G_simpleui_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 252.447 | 251.217 | 253.676 | 250.910–253.983 |
| G_simpleui_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 15.838 | 9.311 | 16.362 | 3.664–16.370 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 148.827 | 140.044 | 151.119 | 129.588–158.446 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.962 | 15.632 | 16.245 | 8.393–17.787 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 18.251 | 16.346 | 36.707 | 14.748–40.655 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 151.676 | 145.894 | 157.247 | 143.776–159.038 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 15.921 | 12.276 | 20.837 | 10.060–23.025 |
| G_simpleui_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 29.342 | 27.038 | 41.024 | 24.730–44.432 |
| G_simpleui_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 46.179 | 20.414 | 70.726 | 20.371–72.142 |
| G_simpleui_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 32.400 | 29.606 | 33.104 | 23.600–33.144 |
| G_simpleui_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.759 | 16.711 | 16.783 | 16.693–16.791 |
| G_simpleui_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 17.962 | 16.771 | 29.521 | 16.555–30.771 |
| G_simpleui_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.380 | 9.069 | 27.007 | 8.147–28.510 |
| G_simpleui_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 45.170 | 40.328 | 57.959 | 38.989–61.561 |
| G_simpleui_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 19.831 | 18.319 | 29.130 | 18.096–30.997 |
| G_simpleui_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 9.085 | 5.841 | 26.831 | 5.787–30.065 |
| G_simpleui_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 15.036 | 9.334 | 22.822 | 9.307–27.258 |
| G_simpleui_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 77.936 | 63.490 | 81.342 | 47.326–83.866 |
| G_simpleui_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 44.599 | 34.924 | 64.229 | 33.316–65.083 |
| G_simpleui_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 17.122 | 16.732 | 17.711 | 15.458–19.624 |
| G_simpleui_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.549 | 16.523 | 16.603 | 16.522–16.624 |
| G_simpleui_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 244.726 | 243.150 | 246.301 | 242.756–246.695 |
| G_simpleui_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 15.018 | 8.105 | 16.324 | 3.394–16.409 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.135 | 147.322 | 150.558 | 141.681–163.048 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.002 | 15.215 | 16.399 | 11.207–22.310 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 31.880 | 27.526 | 52.775 | 27.191–59.537 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 171.133 | 154.667 | 186.035 | 149.643–220.740 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 22.667 | 15.725 | 32.522 | 14.060–36.199 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.649 | 13.759 | 31.698 | 13.740–31.920 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 31.218 | 19.410 | 70.697 | 19.184–74.904 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 29.326 | 26.202 | 30.628 | 21.369–31.091 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.748 | 16.715 | 16.788 | 16.712–16.790 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.674 | 16.403 | 28.354 | 16.386–28.730 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.814 | 29.384 | 45.042 | 24.371–45.293 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 14.976 | 11.861 | 24.486 | 11.258–26.462 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.114 | 11.463 | 28.703 | 11.282–32.244 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 75.367 | 61.346 | 82.203 | 48.215–86.071 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 36.483 | 33.081 | 57.468 | 32.699–63.144 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 28.602 | 27.081 | 31.241 | 25.105–33.853 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.553 | 16.530 | 16.589 | 16.508–16.590 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.645 | 15.363 | 16.697 | 4.043–16.702 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 148.735 | 137.028 | 151.540 | 128.945–169.544 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.082 | 15.381 | 16.231 | 4.421–17.651 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 21.967 | 19.234 | 38.630 | 18.034–50.686 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 156.096 | 144.724 | 186.319 | 140.555–197.963 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 16.368 | 12.509 | 22.072 | 10.282–24.887 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.181 | 10.732 | 25.576 | 9.944–32.248 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 45.883 | 19.913 | 72.779 | 18.793–74.350 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 30.640 | 28.172 | 31.756 | 21.392–32.525 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.727 | 16.678 | 16.768 | 16.671–16.808 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.645 | 16.272 | 27.500 | 16.272–28.466 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.714 | 23.479 | 43.425 | 23.006–46.473 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.637 | 10.841 | 25.872 | 10.418–27.065 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.671 | 8.252 | 26.788 | 6.953–27.144 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 65.270 | 45.500 | 89.102 | 41.645–91.022 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 35.282 | 33.286 | 53.200 | 32.018–56.534 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 24.414 | 22.432 | 28.927 | 22.043–33.735 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.588 | 16.553 | 19.994 | 16.552–50.004 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.637 | 15.290 | 16.680 | 3.517–16.693 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 13.839 | 10.880 | 15.981 | 10.140–16.516 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 12.133 | 11.204 | 14.792 | 10.972–15.457 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 148.506 | 142.267 | 155.899 | 134.681–161.166 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.008 | 14.801 | 16.659 | 13.451–20.271 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 20.562 | 12.418 | 40.473 | 11.542–43.275 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 157.093 | 150.925 | 164.496 | 145.041–172.440 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.171 | 12.998 | 18.033 | 9.967–26.314 |
| H_zenos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 38.157 | 37.170 | 55.888 | 35.637–59.925 |
| H_zenos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 41.750 | 17.754 | 66.781 | 17.739–68.145 |
| H_zenos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 16.067 | 9.314 | 16.493 | 5.366–16.525 |
| H_zenos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.976 | 16.869 | 17.440 | 16.777–21.083 |
| H_zenos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 16.703 | 16.658 | 16.750 | 16.631–16.768 |
| H_zenos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 14.885 | 7.104 | 29.989 | 5.374–30.740 |
| H_zenos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 17.820 | 16.631 | 19.190 | 16.324–19.307 |
| H_zenos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.613 | 13.851 | 31.544 | 12.556–31.990 |
| H_zenos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 14.858 | 4.154 | 31.167 | 4.120–31.359 |
| H_zenos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.123 | 7.511 | 30.153 | 6.497–30.357 |
| H_zenos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 75.823 | 51.848 | 84.407 | 49.554–87.795 |
| H_zenos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 69.010 | 43.099 | 74.677 | 39.510–75.033 |
| H_zenos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 19.291 | 17.352 | 23.539 | 17.341–32.499 |
| H_zenos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.438 | 16.377 | 16.488 | 16.375–16.509 |
| H_zenos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 192.272 | 180.664 | 203.879 | 177.762–206.781 |
| H_zenos_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 16.615 | 14.439 | 16.654 | 12.281–16.667 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 148.537 | 139.994 | 159.449 | 136.129–163.726 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.892 | 15.509 | 16.142 | 14.012–18.443 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 17.087 | 12.497 | 36.846 | 10.029–50.113 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 152.475 | 144.156 | 157.923 | 142.991–162.135 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 15.979 | 14.444 | 25.569 | 14.177–27.105 |
| H_zenos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 14.684 | 11.798 | 28.148 | 10.163–28.994 |
| H_zenos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 22.309 | 19.588 | 52.630 | 18.588–56.748 |
| H_zenos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 16.264 | 12.901 | 16.405 | 7.166–16.429 |
| H_zenos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.938 | 16.799 | 17.050 | 16.772–17.071 |
| H_zenos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 16.684 | 16.654 | 16.745 | 16.650–16.760 |
| H_zenos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.142 | 9.274 | 27.218 | 6.374–28.615 |
| H_zenos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 16.436 | 15.040 | 17.413 | 14.756–19.902 |
| H_zenos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.648 | 13.854 | 27.080 | 13.444–27.737 |
| H_zenos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.408 | 6.616 | 26.869 | 6.188–27.331 |
| H_zenos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 9 | 15.922 | 8.239 | 19.834 | 7.401–26.338 |
| H_zenos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 68.731 | 62.331 | 74.208 | 58.100–76.367 |
| H_zenos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 43.580 | 31.168 | 54.478 | 29.533–59.981 |
| H_zenos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 16.883 | 16.399 | 17.125 | 12.903–17.169 |
| H_zenos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.434 | 16.401 | 16.502 | 16.357–16.507 |
| H_zenos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 195.329 | 186.313 | 204.344 | 184.059–206.598 |
| H_zenos_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 16.649 | 16.402 | 16.661 | 14.888–16.671 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 148.680 | 145.914 | 153.301 | 140.227–163.976 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.851 | 15.676 | 16.299 | 14.104–17.694 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 16.095 | 9.489 | 24.419 | 8.211–39.397 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 155.531 | 145.864 | 163.733 | 141.253–176.765 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.099 | 13.606 | 21.074 | 9.918–44.915 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 14.409 | 10.730 | 27.580 | 10.283–27.854 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 22.922 | 18.691 | 50.933 | 16.802–54.218 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 16.337 | 11.117 | 16.436 | 7.091–16.462 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.953 | 16.894 | 17.152 | 16.885–17.167 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.693 | 16.620 | 16.716 | 16.521–16.755 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.133 | 16.049 | 16.191 | 16.036–16.201 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.529 | 9.760 | 28.569 | 9.468–29.249 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.532 | 10.387 | 29.055 | 9.110–29.198 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 72.004 | 62.159 | 80.172 | 60.688–81.430 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 58.946 | 55.454 | 70.378 | 55.343–79.340 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 17.111 | 16.768 | 26.010 | 15.654–32.829 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.361 | 16.267 | 16.411 | 16.245–16.459 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.636 | 16.586 | 16.667 | 16.566–16.673 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 148.471 | 144.387 | 153.401 | 140.304–159.398 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.945 | 15.641 | 16.282 | 14.473–17.074 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 16.018 | 12.679 | 25.038 | 10.868–52.369 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 156.338 | 147.966 | 165.483 | 142.638–165.928 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 15.655 | 12.357 | 29.176 | 10.282–40.974 |
| H_zenos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.164 | 10.420 | 25.985 | 10.245–26.657 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 23.337 | 18.725 | 52.103 | 18.639–58.027 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 16.398 | 14.542 | 16.448 | 13.463–16.457 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.913 | 16.837 | 16.963 | 16.832–16.990 |
| H_zenos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.684 | 16.627 | 16.721 | 16.527–16.725 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.160 | 16.069 | 16.227 | 15.966–16.252 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.626 | 9.884 | 26.320 | 7.939–26.406 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.651 | 8.451 | 26.861 | 6.474–27.058 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 68.856 | 57.061 | 80.063 | 41.406–80.192 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 44.638 | 30.686 | 63.641 | 30.321–64.864 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 17.130 | 16.819 | 28.018 | 16.029–31.136 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.313 | 15.909 | 16.457 | 13.033–16.499 |
| H_zenos_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.639 | 16.573 | 16.644 | 16.483–16.653 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 26.240 | 16.454 | 27.346 | 14.007–27.623 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.736 | 32.732 | 32.759 | 32.731–32.765 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 149.300 | 146.432 | 153.427 | 145.371–166.110 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 17.341 | 15.678 | 25.955 | 13.683–32.296 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 37.172 | 24.620 | 63.257 | 24.573–77.621 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 173.098 | 158.942 | 209.225 | 149.483–232.522 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 49.977 | 44.428 | 64.302 | 33.039–74.091 |
| I_vos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 119.077 | 90.060 | 145.132 | 84.503–146.541 |
| I_vos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 141.489 | 70.592 | 219.357 | 69.016–223.846 |
| I_vos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 11.100 | 6.440 | 12.113 | 5.522–13.860 |
| I_vos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.663 | 16.639 | 16.675 | 16.623–16.688 |
| I_vos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 59.770 | 56.264 | 83.405 | 56.183–91.483 |
| I_vos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 18.492 | 13.195 | 36.588 | 11.504–42.391 |
| I_vos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 61.511 | 54.659 | 74.563 | 53.465–76.795 |
| I_vos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 48.353 | 46.720 | 62.349 | 46.665–63.872 |
| I_vos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.380 | 2.956 | 15.067 | 2.927–15.267 |
| I_vos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 18.338 | 15.956 | 36.335 | 9.865–39.098 |
| I_vos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 136.558 | 89.787 | 188.084 | 83.419–200.430 |
| I_vos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 101.157 | 86.042 | 117.991 | 79.434–120.995 |
| I_vos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 30.018 | 27.950 | 33.235 | 27.910–35.399 |
| I_vos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.663 | 16.650 | 16.691 | 16.620–16.702 |
| I_vos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 313.501 | 313.422 | 313.581 | 313.402–313.601 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 148.995 | 144.288 | 154.920 | 136.638–165.645 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.784 | 13.408 | 18.369 | 8.925–32.402 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 21.776 | 20.726 | 43.682 | 20.598–57.988 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 159.656 | 154.013 | 162.738 | 153.630–162.814 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 28.968 | 21.795 | 38.956 | 17.730–44.182 |
| I_vos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 27.566 | 19.894 | 44.527 | 19.189–45.846 |
| I_vos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 33.005 | 27.337 | 47.957 | 26.923–104.585 |
| I_vos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 14.887 | 8.389 | 16.114 | 6.660–16.346 |
| I_vos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.659 | 16.638 | 16.684 | 16.589–16.716 |
| I_vos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 32.759 | 28.838 | 43.801 | 28.507–49.065 |
| I_vos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.152 | 12.682 | 44.246 | 11.971–50.021 |
| I_vos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 47.181 | 30.205 | 62.328 | 28.304–87.351 |
| I_vos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.692 | 14.427 | 26.218 | 14.426–26.310 |
| I_vos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.456 | 6.366 | 24.064 | 5.241–26.192 |
| I_vos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 4 | 84.460 | 44.913 | 125.460 | 28.708–142.288 |
| I_vos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 54.477 | 42.796 | 88.342 | 42.394–92.148 |
| I_vos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 65.175 | 62.288 | 68.224 | 55.201–71.585 |
| I_vos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 20.021 | 19.471 | 20.883 | 18.794–21.888 |
| I_vos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.648 | 16.620 | 16.688 | 16.594–16.699 |
| I_vos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 191.178 | 182.893 | 199.465 | 180.821–201.536 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 148.545 | 144.450 | 152.328 | 137.686–156.736 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.021 | 15.741 | 16.211 | 12.420–18.391 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 27.146 | 25.498 | 46.487 | 24.478–54.829 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 172.061 | 160.482 | 177.044 | 143.110–195.955 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 40.319 | 33.723 | 48.785 | 21.406–55.304 |
| I_vos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.117 | 8.642 | 23.514 | 7.281–25.016 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 32.758 | 29.332 | 70.165 | 29.229–70.862 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 15.012 | 9.692 | 16.118 | 7.795–16.178 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.662 | 16.621 | 16.675 | 16.572–16.681 |
| I_vos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.689 | 32.608 | 32.727 | 32.567–32.741 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.685 | 32.648 | 32.723 | 32.634–32.724 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 14.812 | 9.738 | 24.005 | 9.087–24.296 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.843 | 11.282 | 27.584 | 7.140–28.052 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 68.904 | 55.989 | 77.386 | 47.388–79.760 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 45.349 | 40.047 | 66.202 | 39.795–68.044 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 25.032 | 23.346 | 25.399 | 23.235–25.482 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.662 | 16.628 | 16.685 | 16.609–16.717 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 148.723 | 144.979 | 155.296 | 135.032–162.704 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.190 | 13.952 | 22.790 | 13.205–26.662 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 21.767 | 20.248 | 35.510 | 20.071–48.918 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 161.107 | 147.424 | 169.202 | 143.852–169.537 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 30.684 | 24.443 | 40.428 | 22.382–41.961 |
| I_vos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.054 | 9.741 | 22.350 | 9.611–22.499 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 32.534 | 21.865 | 59.195 | 21.635–63.766 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 14.968 | 9.284 | 16.168 | 7.998–16.198 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.665 | 16.652 | 16.681 | 16.639–16.687 |
| I_vos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.657 | 32.578 | 32.673 | 32.186–32.681 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.683 | 32.636 | 32.714 | 32.563–32.721 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.664 | 14.947 | 23.726 | 10.251–23.888 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.664 | 11.360 | 25.590 | 8.517–25.792 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 69.340 | 65.775 | 76.909 | 64.943–89.712 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 43.430 | 32.222 | 58.540 | 31.810–63.470 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 19.876 | 18.578 | 22.433 | 17.187–23.885 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.655 | 16.635 | 16.670 | 16.592–16.710 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 20.449 | 18.687 | 21.487 | 18.247–21.747 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 19.010 | 18.634 | 29.765 | 18.540–32.454 |
| J_simpleui_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 145.327 | 126.924 | 166.261 | 125.201–173.271 |
| J_simpleui_vos | warm | flat | 2000 | close_book | PASS | 10 | 22.341 | 17.359 | 23.418 | 16.883–24.367 |
| J_simpleui_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.723 | 16.681 | 16.802 | 16.650–16.896 |
| J_simpleui_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 17.216 | 16.593 | 30.885 | 16.154–32.194 |
| J_simpleui_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 18.114 | 15.770 | 35.862 | 12.796–47.451 |
| J_simpleui_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 74.405 | 67.299 | 88.338 | 64.753–96.578 |
| J_simpleui_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 72.231 | 68.746 | 101.353 | 66.094–102.407 |
| J_simpleui_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 7.347 | 5.550 | 13.558 | 5.545–16.552 |
| J_simpleui_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.162 | 8.851 | 34.751 | 8.100–49.448 |
| J_simpleui_vos | warm | flat | 2000 | open_book | PASS | 10 | 61.136 | 60.606 | 63.255 | 58.919–64.036 |
| J_simpleui_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 63.511 | 62.199 | 69.441 | 61.956–70.823 |
| J_simpleui_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.601 | 16.543 | 16.641 | 16.504–16.725 |
| J_simpleui_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 188.387 | 184.337 | 192.437 | 183.324–193.450 |
| J_simpleui_vos | warm | flat | 2000 | start_to_home | PASS | 10 | 15.887 | 9.267 | 16.515 | 2.535–16.607 |
| J_simpleui_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 42.838 | 40.624 | 52.817 | 37.716–58.283 |
| J_simpleui_vos | warm | flat | 50 | close_book | PASS | 10 | 19.396 | 18.882 | 21.982 | 18.811–24.217 |
| J_simpleui_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.772 | 16.696 | 16.787 | 16.675–16.789 |
| J_simpleui_vos | warm | flat | 50 | home_to_library | PASS | 10 | 18.226 | 17.015 | 29.158 | 16.838–29.582 |
| J_simpleui_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.957 | 14.223 | 27.676 | 13.266–28.830 |
| J_simpleui_vos | warm | flat | 50 | library_first_render | PASS | 10 | 33.347 | 32.615 | 45.088 | 32.423–47.867 |
| J_simpleui_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 27.611 | 22.380 | 41.330 | 21.264–42.626 |
| J_simpleui_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 10.770 | 5.295 | 16.121 | 5.207–25.165 |
| J_simpleui_vos | warm | flat | 50 | library_sequential_paging | PASS | 5 | 16.048 | 11.421 | 25.181 | 10.762–31.240 |
| J_simpleui_vos | warm | flat | 50 | open_book | PASS | 10 | 56.883 | 56.036 | 59.038 | 55.908–64.030 |
| J_simpleui_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 56.425 | 55.737 | 57.955 | 55.454–58.424 |
| J_simpleui_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.578 | 15.556 | 16.643 | 7.046–16.658 |
| J_simpleui_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 257.832 | 256.449 | 259.214 | 256.103–259.560 |
| J_simpleui_vos | warm | flat | 50 | start_to_home | PASS | 10 | 13.523 | 10.080 | 16.419 | 3.109–16.459 |
| J_simpleui_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.132 | 8.633 | 26.226 | 7.737–27.420 |
| J_simpleui_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 18.234 | 14.858 | 20.729 | 14.018–24.844 |
| J_simpleui_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.680 | 16.605 | 16.751 | 16.548–16.759 |
| J_simpleui_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.670 | 16.421 | 28.265 | 16.166–28.669 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.810 | 32.377 | 33.248 | 31.112–34.469 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 13.570 | 8.849 | 22.411 | 8.366–27.854 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 9 | 17.552 | 7.498 | 27.567 | 6.987–29.957 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 56.091 | 55.398 | 57.375 | 54.475–58.372 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 56.165 | 54.770 | 56.987 | 49.905–57.320 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.586 | 8.630 | 16.620 | 5.396–16.642 |
| J_simpleui_vos | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.622 | 15.288 | 16.660 | 3.651–16.686 |
| J_simpleui_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.122 | 10.265 | 26.678 | 8.217–26.899 |
| J_simpleui_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 18.778 | 18.391 | 19.851 | 18.129–24.347 |
| J_simpleui_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.738 | 16.716 | 16.811 | 16.712–16.837 |
| J_simpleui_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.654 | 16.235 | 28.008 | 16.063–28.154 |
| J_simpleui_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.803 | 32.467 | 33.161 | 32.359–33.189 |
| J_simpleui_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.705 | 15.916 | 26.228 | 9.762–26.565 |
| J_simpleui_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 6 | 14.543 | 7.135 | 31.283 | 5.461–34.982 |
| J_simpleui_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 56.449 | 55.118 | 57.437 | 55.028–58.277 |
| J_simpleui_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 54.870 | 54.015 | 55.549 | 49.376–56.422 |
| J_simpleui_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.555 | 8.994 | 16.607 | 8.187–16.622 |
| J_simpleui_vos | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.647 | 15.403 | 16.681 | 4.671–16.681 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 21.670 | 21.593 | 21.697 | 21.574–21.704 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 25.350 | 23.602 | 27.009 | 23.165–27.424 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 148.450 | 144.752 | 151.274 | 134.712–163.476 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.122 | 15.796 | 16.339 | 13.557–19.046 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 23.210 | 16.908 | 43.676 | 16.592–54.907 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 172.133 | 153.762 | 184.694 | 149.545–244.788 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 23.362 | 15.507 | 29.529 | 12.012–41.900 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 148.897 | 127.868 | 171.396 | 123.539–175.166 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 20.398 | 19.500 | 21.760 | 19.301–23.121 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 24.715 | 19.917 | 27.417 | 17.079–28.562 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.760 | 16.717 | 16.787 | 16.701–16.790 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 17.724 | 16.520 | 31.689 | 15.512–32.194 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.190 | 16.154 | 36.761 | 14.849–58.774 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 78.476 | 69.143 | 87.836 | 68.651–98.568 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 76.187 | 71.344 | 102.650 | 67.636–105.421 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.385 | 5.604 | 10.707 | 5.313–12.370 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.095 | 8.668 | 33.195 | 7.914–66.072 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 68.380 | 52.432 | 111.177 | 49.958–111.716 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 70.408 | 50.462 | 78.044 | 49.927–81.835 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 31.855 | 29.391 | 37.101 | 28.952–39.834 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.571 | 16.547 | 16.579 | 16.518–16.588 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 291.076 | 259.702 | 322.450 | 251.859–330.293 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 14.408 | 10.503 | 16.608 | 3.346–16.625 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 148.990 | 146.055 | 150.863 | 128.832–174.047 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.970 | 15.325 | 16.797 | 12.181–18.300 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 16.927 | 14.688 | 20.500 | 14.454–41.054 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 152.005 | 148.303 | 157.339 | 146.803–160.246 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 16.063 | 11.710 | 20.454 | 8.644–21.756 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 41.654 | 36.653 | 54.137 | 36.242–57.109 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 20.291 | 19.759 | 21.747 | 19.043–30.449 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 31.761 | 27.251 | 32.460 | 21.347–32.638 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.721 | 16.687 | 16.754 | 16.669–16.765 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 17.264 | 16.848 | 29.389 | 16.847–33.077 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.754 | 14.228 | 29.115 | 13.605–30.383 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 32.839 | 32.767 | 43.295 | 32.746–44.848 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 24.083 | 21.250 | 36.432 | 20.594–41.675 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 8.502 | 5.302 | 13.581 | 5.222–14.320 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 15.987 | 10.450 | 26.702 | 9.790–32.374 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 65.466 | 46.992 | 86.761 | 46.232–94.190 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 63.927 | 60.152 | 70.442 | 45.494–72.185 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 17.269 | 16.813 | 18.044 | 16.657–18.562 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.565 | 16.511 | 16.605 | 16.453–16.606 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 279.754 | 275.492 | 284.016 | 274.426–285.082 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 15.239 | 12.944 | 16.589 | 3.039–16.617 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 149.261 | 147.002 | 151.069 | 143.946–155.915 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.951 | 15.697 | 16.242 | 13.928–18.502 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 15.628 | 11.048 | 20.406 | 9.699–44.352 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 155.721 | 149.179 | 167.274 | 142.835–219.150 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.121 | 13.102 | 19.667 | 10.635–28.417 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.126 | 9.067 | 27.530 | 8.321–27.812 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 17.714 | 16.183 | 22.067 | 15.236–29.257 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 32.790 | 30.821 | 33.025 | 28.049–33.077 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.738 | 16.654 | 16.786 | 16.601–16.809 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.655 | 16.543 | 29.090 | 15.939–29.223 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.769 | 32.717 | 32.878 | 32.536–33.107 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 12.675 | 9.504 | 23.986 | 9.014–28.789 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 9 | 16.767 | 7.814 | 30.505 | 7.219–31.885 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 78.953 | 46.121 | 90.098 | 45.721–91.209 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 64.438 | 50.722 | 69.247 | 45.958–70.614 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 17.029 | 16.936 | 21.802 | 16.910–23.143 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.582 | 16.493 | 16.612 | 16.487–16.660 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.642 | 15.272 | 16.669 | 3.366–16.701 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 148.936 | 145.844 | 150.565 | 136.585–175.986 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.982 | 15.639 | 16.335 | 4.557–18.009 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 23.463 | 21.312 | 46.196 | 21.017–57.470 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 154.102 | 150.549 | 186.507 | 148.427–194.643 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 18.959 | 12.707 | 26.428 | 8.451–26.625 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.141 | 10.607 | 26.455 | 8.811–26.700 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 20.520 | 20.062 | 22.081 | 19.844–31.808 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 31.134 | 26.375 | 32.431 | 25.252–32.499 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.724 | 16.699 | 16.750 | 16.672–16.759 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.671 | 16.548 | 28.712 | 16.390–28.764 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.785 | 32.765 | 34.505 | 32.764–49.410 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.729 | 15.656 | 27.009 | 8.758–27.015 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 6 | 16.553 | 7.655 | 26.230 | 5.144–35.761 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 61.277 | 46.271 | 85.202 | 45.002–89.850 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 65.014 | 58.443 | 68.231 | 50.600–70.751 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 28.134 | 25.705 | 30.601 | 24.885–35.733 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.556 | 16.518 | 16.581 | 16.495–16.583 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.648 | 15.341 | 16.695 | 4.014–16.718 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 21.103 | 19.112 | 22.415 | 18.614–22.743 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.780 | 32.752 | 32.800 | 32.745–32.805 |
| L_project_title_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 90.011 | 77.501 | 119.422 | 75.134–123.114 |
| L_project_title_vos | warm | flat | 2000 | close_book | PASS | 10 | 79.923 | 67.408 | 82.781 | 65.076–82.884 |
| L_project_title_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.660 | 16.623 | 16.680 | 16.619–16.708 |
| L_project_title_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 59.999 | 59.290 | 75.620 | 58.655–75.629 |
| L_project_title_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.029 | 13.164 | 28.394 | 11.641–35.494 |
| L_project_title_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 60.288 | 57.862 | 73.681 | 57.736–74.975 |
| L_project_title_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 45.497 | 43.922 | 56.722 | 43.283–58.720 |
| L_project_title_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.668 | 2.934 | 12.011 | 2.885–12.642 |
| L_project_title_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 15.439 | 13.763 | 30.074 | 12.592–31.667 |
| L_project_title_vos | warm | flat | 2000 | open_book | PASS | 10 | 46.123 | 43.910 | 49.084 | 43.868–51.130 |
| L_project_title_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 47.904 | 45.208 | 49.597 | 44.270–50.026 |
| L_project_title_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.648 | 15.608 | 16.675 | 6.541–16.681 |
| L_project_title_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 251.312 | 244.690 | 257.934 | 243.034–259.590 |
| L_project_title_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 28.892 | 20.967 | 32.989 | 19.971–34.992 |
| L_project_title_vos | warm | flat | 50 | close_book | PASS | 10 | 41.940 | 39.177 | 50.358 | 35.858–52.581 |
| L_project_title_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.654 | 16.641 | 16.664 | 16.635–16.665 |
| L_project_title_vos | warm | flat | 50 | home_to_library | PASS | 10 | 31.289 | 26.537 | 37.752 | 26.425–39.251 |
| L_project_title_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.555 | 10.004 | 25.331 | 8.839–28.201 |
| L_project_title_vos | warm | flat | 50 | library_first_render | PASS | 10 | 32.736 | 29.006 | 39.967 | 26.914–41.335 |
| L_project_title_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.870 | 16.688 | 22.882 | 16.648–23.463 |
| L_project_title_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 15.736 | 9.998 | 17.255 | 9.860–22.573 |
| L_project_title_vos | warm | flat | 50 | library_sequential_paging | PASS | 7 | 14.877 | 11.691 | 22.054 | 9.111–23.889 |
| L_project_title_vos | warm | flat | 50 | open_book | PASS | 10 | 35.028 | 32.363 | 40.102 | 30.846–45.136 |
| L_project_title_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 40.264 | 34.988 | 47.307 | 33.474–47.414 |
| L_project_title_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.652 | 15.917 | 16.671 | 9.558–16.675 |
| L_project_title_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 201.510 | 190.389 | 212.630 | 187.609–215.410 |
| L_project_title_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 13.902 | 12.827 | 22.579 | 12.760–23.698 |
| L_project_title_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 39.456 | 37.370 | 48.144 | 36.789–49.026 |
| L_project_title_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.657 | 16.633 | 16.685 | 16.618–16.745 |
| L_project_title_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.785 | 26.766 | 38.789 | 26.661–38.847 |
| L_project_title_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.768 | 26.860 | 38.779 | 26.661–38.944 |
| L_project_title_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.983 | 13.718 | 24.398 | 9.640–25.428 |
| L_project_title_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 15.504 | 13.027 | 24.893 | 12.826–26.317 |
| L_project_title_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 38.187 | 36.619 | 42.473 | 36.266–42.767 |
| L_project_title_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 37.389 | 35.266 | 41.856 | 35.108–42.307 |
| L_project_title_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.660 | 15.777 | 16.684 | 8.157–16.714 |
| L_project_title_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 14.809 | 13.496 | 22.532 | 13.227–22.657 |
| L_project_title_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 26.386 | 21.314 | 33.811 | 20.235–39.772 |
| L_project_title_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.679 | 16.648 | 16.701 | 16.626–16.756 |
| L_project_title_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.800 | 26.583 | 38.945 | 26.554–38.997 |
| L_project_title_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.816 | 26.513 | 39.020 | 26.040–39.506 |
| L_project_title_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 17.114 | 11.290 | 24.359 | 10.459–24.449 |
| L_project_title_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 17.287 | 9.740 | 23.897 | 8.455–24.704 |
| L_project_title_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 32.411 | 27.454 | 39.770 | 26.291–45.444 |
| L_project_title_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 35.081 | 29.088 | 45.603 | 25.907–47.472 |
| L_project_title_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.653 | 16.639 | 17.422 | 16.607–24.061 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 17.059 | 17.003 | 17.152 | 16.989–17.175 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 15.978 | 15.968 | 16.059 | 15.966–16.079 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 3.149 | 2.456 | 3.271 | 2.283–3.302 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 14.275 | 12.103 | 14.532 | 11.560–14.596 |
| N_m1n1mal | warm | flat | 2000 | change_sort_mode | PASS | 10 | 15.997 | 15.748 | 16.137 | 15.600–16.160 |
| N_m1n1mal | warm | flat | 2000 | close_book | PASS | 10 | 61.692 | 42.541 | 64.531 | 40.964–67.438 |
| N_m1n1mal | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.666 | 16.632 | 16.800 | 16.611–17.538 |
| N_m1n1mal | warm | flat | 2000 | home_to_library | PASS | 10 | 15.890 | 15.667 | 16.102 | 15.624–16.295 |
| N_m1n1mal | warm | flat | 2000 | library_cached_paging | PASS | 30 | 15.384 | 15.220 | 15.767 | 9.197–21.324 |
| N_m1n1mal | warm | flat | 2000 | library_first_render | PASS | 10 | 15.869 | 15.635 | 16.121 | 15.470–16.371 |
| N_m1n1mal | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.654 | 16.579 | 16.690 | 16.547–16.727 |
| N_m1n1mal | warm | flat | 2000 | library_folder_enter | PASS | 10 | 16.654 | 16.595 | 16.709 | 16.595–16.710 |
| N_m1n1mal | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 15.851 | 15.764 | 15.918 | 5.066–16.085 |
| N_m1n1mal | warm | flat | 2000 | open_book | PASS | 10 | 42.162 | 38.849 | 64.721 | 38.757–65.877 |
| N_m1n1mal | warm | flat | 2000 | open_book_minimal | PASS | 10 | 41.210 | 38.654 | 63.795 | 38.075–66.156 |
| N_m1n1mal | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.665 | 16.111 | 18.546 | 11.479–34.894 |
| N_m1n1mal | warm | flat | 2000 | repeated_nav | PASS | 2 | 165.213 | 165.208 | 165.218 | 165.207–165.219 |
| N_m1n1mal | warm | flat | 50 | change_sort_mode | PASS | 10 | 15.742 | 15.621 | 15.794 | 15.483–15.804 |
| N_m1n1mal | warm | flat | 50 | close_book | PASS | 10 | 16.427 | 12.817 | 19.918 | 12.669–19.942 |
| N_m1n1mal | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.653 | 16.639 | 16.668 | 16.632–16.699 |
| N_m1n1mal | warm | flat | 50 | home_to_library | PASS | 10 | 15.918 | 15.550 | 16.094 | 15.479–16.136 |
| N_m1n1mal | warm | flat | 50 | library_cached_paging | PASS | 30 | 15.431 | 15.184 | 15.802 | 14.665–16.624 |
| N_m1n1mal | warm | flat | 50 | library_first_render | PASS | 10 | 15.825 | 15.664 | 15.948 | 15.434–16.136 |
| N_m1n1mal | warm | flat | 50 | library_folder_back | PASS | 10 | 16.657 | 16.615 | 16.692 | 16.614–16.723 |
| N_m1n1mal | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.652 | 16.195 | 16.676 | 12.777–16.676 |
| N_m1n1mal | warm | flat | 50 | library_sequential_paging | PASS | 8 | 15.920 | 13.172 | 16.093 | 7.565–16.194 |
| N_m1n1mal | warm | flat | 50 | open_book | PASS | 10 | 46.862 | 46.049 | 47.325 | 45.546–48.122 |
| N_m1n1mal | warm | flat | 50 | open_book_minimal | PASS | 10 | 46.994 | 46.274 | 48.925 | 41.841–50.895 |
| N_m1n1mal | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.662 | 16.639 | 23.725 | 16.621–23.899 |
| N_m1n1mal | warm | flat | 50 | repeated_nav | PASS | 2 | 165.483 | 165.384 | 165.582 | 165.359–165.607 |
| N_m1n1mal | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.768 | 15.677 | 16.241 | 15.662–19.763 |
| N_m1n1mal | warm | hierarchical | 2000 | close_book | PASS | 10 | 19.809 | 19.428 | 21.751 | 19.088–24.124 |
| N_m1n1mal | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.660 | 16.631 | 16.675 | 16.603–16.686 |
| N_m1n1mal | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 15.870 | 15.732 | 16.044 | 15.572–16.200 |
| N_m1n1mal | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.003 | 15.820 | 16.226 | 15.767–16.284 |
| N_m1n1mal | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.672 | 16.646 | 16.699 | 16.602–16.705 |
| N_m1n1mal | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.662 | 16.629 | 16.672 | 16.606–16.689 |
| N_m1n1mal | warm | hierarchical | 2000 | open_book | PASS | 10 | 46.370 | 44.673 | 47.678 | 43.454–47.899 |
| N_m1n1mal | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 35.075 | 29.163 | 49.519 | 27.897–49.703 |
| N_m1n1mal | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.662 | 8.664 | 16.670 | 7.664–16.680 |
| N_m1n1mal | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 15.745 | 15.659 | 16.248 | 15.633–20.135 |
| N_m1n1mal | warm | hierarchical | 50 | close_book | PASS | 10 | 20.721 | 17.929 | 22.428 | 12.810–28.325 |
| N_m1n1mal | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.658 | 16.622 | 16.677 | 16.602–16.719 |
| N_m1n1mal | warm | hierarchical | 50 | home_to_library | PASS | 10 | 15.845 | 15.650 | 16.155 | 15.624–16.156 |
| N_m1n1mal | warm | hierarchical | 50 | library_first_render | PASS | 10 | 15.915 | 15.699 | 16.112 | 15.670–16.218 |
| N_m1n1mal | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.651 | 16.620 | 16.675 | 16.596–16.680 |
| N_m1n1mal | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.642 | 16.604 | 16.681 | 16.586–16.692 |
| N_m1n1mal | warm | hierarchical | 50 | open_book | PASS | 10 | 45.647 | 32.095 | 46.738 | 31.427–50.953 |
| N_m1n1mal | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 46.204 | 44.295 | 46.684 | 33.050–47.992 |
| N_m1n1mal | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.640 | 9.991 | 16.667 | 9.777–16.677 |
| O_cyberui | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 12.617 | 11.476 | 14.915 | 11.191–15.489 |
| O_cyberui | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 16.042 | 14.162 | 16.110 | 13.692–16.127 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.318 | 6.992 | 10.673 | 6.661–11.262 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 6.900 | 6.730 | 14.237 | 6.688–16.071 |
| O_cyberui | warm | flat | 2000 | change_sort_mode | PASS | 10 | 16.030 | 7.707 | 18.492 | 7.444–39.733 |
| O_cyberui | warm | flat | 2000 | close_book | PASS | 10 | 13.994 | 12.519 | 14.381 | 12.210–15.172 |
| O_cyberui | warm | flat | 2000 | home_to_library | PASS | 10 | 16.666 | 16.047 | 16.749 | 10.796–17.308 |
| O_cyberui | warm | flat | 2000 | library_cached_paging | PASS | 30 | 16.005 | 15.926 | 16.181 | 8.458–20.278 |
| O_cyberui | warm | flat | 2000 | library_first_render | PASS | 10 | 16.003 | 15.955 | 16.069 | 15.936–16.073 |
| O_cyberui | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.627 | 16.581 | 16.680 | 16.539–16.991 |
| O_cyberui | warm | flat | 2000 | library_folder_enter | PASS | 10 | 16.691 | 16.637 | 16.752 | 16.630–17.043 |
| O_cyberui | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.043 | 16.000 | 16.092 | 15.985–16.543 |
| O_cyberui | warm | flat | 2000 | open_book | PASS | 10 | 52.365 | 51.271 | 53.512 | 51.252–55.152 |
| O_cyberui | warm | flat | 2000 | open_book_minimal | PASS | 10 | 52.188 | 50.904 | 53.329 | 50.719–54.598 |
| O_cyberui | warm | flat | 2000 | repeated_nav | PASS | 2 | 166.707 | 166.706 | 166.708 | 166.706–166.708 |
| O_cyberui | warm | flat | 2000 | start_to_home | PASS | 10 | 16.657 | 16.631 | 16.663 | 16.616–16.674 |
| O_cyberui | warm | flat | 50 | change_sort_mode | PASS | 10 | 16.025 | 15.962 | 16.126 | 15.661–16.292 |
| O_cyberui | warm | flat | 50 | close_book | PASS | 10 | 8.072 | 7.394 | 8.678 | 6.727–8.698 |
| O_cyberui | warm | flat | 50 | home_to_library | PASS | 10 | 16.672 | 16.657 | 16.703 | 16.644–16.731 |
| O_cyberui | warm | flat | 50 | library_cached_paging | PASS | 30 | 15.956 | 15.915 | 16.022 | 15.884–16.679 |
| O_cyberui | warm | flat | 50 | library_first_render | PASS | 10 | 15.990 | 15.948 | 16.052 | 15.898–16.066 |
| O_cyberui | warm | flat | 50 | library_folder_back | PASS | 10 | 16.654 | 16.640 | 16.710 | 16.640–16.920 |
| O_cyberui | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.684 | 16.638 | 18.808 | 16.637–21.904 |
| O_cyberui | warm | flat | 50 | library_sequential_paging | PASS | 6 | 16.061 | 16.041 | 16.385 | 16.036–16.670 |
| O_cyberui | warm | flat | 50 | open_book | PASS | 10 | 41.840 | 40.733 | 45.973 | 40.438–45.979 |
| O_cyberui | warm | flat | 50 | open_book_minimal | PASS | 10 | 41.651 | 40.366 | 45.508 | 39.920–45.738 |
| O_cyberui | warm | flat | 50 | repeated_nav | PASS | 2 | 166.721 | 166.711 | 166.731 | 166.708–166.733 |
| O_cyberui | warm | flat | 50 | start_to_home | PASS | 10 | 16.664 | 16.628 | 16.681 | 16.628–16.684 |
| O_cyberui | warm | hierarchical | 2000 | close_book | PASS | 10 | 7.554 | 6.332 | 8.467 | 5.940–8.731 |
| O_cyberui | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.679 | 15.778 | 18.109 | 7.779–30.860 |
| O_cyberui | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.145 | 16.121 | 16.198 | 16.089–16.212 |
| O_cyberui | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.654 | 16.611 | 16.670 | 16.599–16.671 |
| O_cyberui | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.660 | 16.643 | 16.720 | 16.639–17.204 |
| O_cyberui | warm | hierarchical | 2000 | open_book | PASS | 10 | 60.180 | 59.434 | 63.731 | 59.299–64.533 |
| O_cyberui | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 60.069 | 59.511 | 61.669 | 59.379–61.760 |
| O_cyberui | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.661 | 16.624 | 16.680 | 16.616–16.690 |
| O_cyberui | warm | hierarchical | 50 | close_book | PASS | 10 | 9.462 | 8.175 | 10.280 | 5.944–10.844 |
| O_cyberui | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.664 | 16.480 | 16.851 | 15.245–18.195 |
| O_cyberui | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.110 | 16.084 | 16.145 | 16.047–16.146 |
| O_cyberui | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.657 | 16.621 | 16.677 | 16.598–16.696 |
| O_cyberui | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.666 | 16.641 | 17.217 | 16.585–21.797 |
| O_cyberui | warm | hierarchical | 50 | open_book | PASS | 10 | 60.452 | 59.363 | 61.612 | 58.966–62.736 |
| O_cyberui | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 58.535 | 57.278 | 60.378 | 57.013–60.941 |
| O_cyberui | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.655 | 16.628 | 16.691 | 16.597–16.753 |
| A_stock | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 8.601 | 8.601 | 8.601 | 8.601–8.601 |
| A_stock | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 8.762 | 8.762 | 8.762 | 8.762–8.762 |
| B_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 8.144 | 8.144 | 8.144 | 8.144–8.144 |
| B_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 7.362 | 7.362 | 7.362 | 7.362–7.362 |
| C_simpleui | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 16.492 | 16.492 | 16.492 | 16.492–16.492 |
| C_simpleui | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 23.942 | 23.942 | 23.942 | 23.942–23.942 |
| D_zenos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 17.259 | 17.259 | 17.259 | 17.259–17.259 |
| D_zenos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 12.056 | 12.056 | 12.056 | 12.056–12.056 |
| E_project_title | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 12.520 | 12.520 | 12.520 | 12.520–12.520 |
| E_project_title | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 11.747 | 11.747 | 11.747 | 11.747–11.747 |
| F_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 18.980 | 18.980 | 18.980 | 18.980–18.980 |
| F_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.800 | 32.800 | 32.800 | 32.800–32.800 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 15.297 | 15.297 | 15.297 | 15.297–15.297 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 21.123 | 21.123 | 21.123 | 21.123–21.123 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 14.865 | 14.865 | 14.865 | 14.865–14.865 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 11.308 | 11.308 | 11.308 | 11.308–11.308 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 16.657 | 16.657 | 16.657 | 16.657–16.657 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.653 | 32.653 | 32.653 | 32.653–32.653 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 14.992 | 14.992 | 14.992 | 14.992–14.992 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 29.697 | 29.697 | 29.697 | 29.697–29.697 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 16.734 | 16.734 | 16.734 | 16.734–16.734 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 23.666 | 23.666 | 23.666 | 23.666–23.666 |
| L_project_title_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 19.171 | 19.171 | 19.171 | 19.171–19.171 |
| L_project_title_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 30.208 | 30.208 | 30.208 | 30.208–30.208 |
| N_m1n1mal | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 16.947 | 16.947 | 16.947 | 16.947–16.947 |
| N_m1n1mal | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 16.322 | 16.322 | 16.322 | 16.322–16.322 |
| O_cyberui | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 14.044 | 14.044 | 14.044 | 14.044–14.044 |
| O_cyberui | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 16.144 | 16.144 | 16.144 | 16.144–16.144 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 200.455 | 198.412 | 204.616 | 197.902–205.656 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 222.266 | 221.549 | 235.701 | 221.369–239.059 |
| A_stock | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 226.055 | 225.248 | 239.426 | 225.046–242.769 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 234.430 | 233.665 | 247.801 | 233.474–251.143 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 171.426 | 171.055 | 188.016 | 170.962–192.163 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 191.058 | 190.551 | 215.616 | 190.424–221.755 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 194.613 | 193.830 | 219.006 | 193.634–225.104 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 203.183 | 202.312 | 227.081 | 202.094–233.056 |
| A_stock | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 250.307 | 250.307 | 250.307 | 250.307–250.307 |
| A_stock | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3100.963 | 3100.963 | 3100.963 | 3100.963–3100.963 |
| A_stock | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 13964.801 | 13964.801 | 13964.801 | 13964.801–13964.801 |
| A_stock | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 13984.054 | 13984.054 | 13984.054 | 13984.054–13984.054 |
| A_stock | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.408 | 232.408 | 232.408 | 232.408–232.408 |
| A_stock | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1154.288 | 1154.288 | 1154.288 | 1154.288–1154.288 |
| A_stock | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 8289.158 | 8289.158 | 8289.158 | 8289.158–8289.158 |
| A_stock | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 8312.102 | 8312.102 | 8312.102 | 8312.102–8312.102 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 202.694 | 202.694 | 202.694 | 202.694–202.694 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 793.513 | 793.513 | 793.513 | 793.513–793.513 |
| A_stock | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 4951.953 | 4951.953 | 4951.953 | 4951.953–4951.953 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 4964.191 | 4964.191 | 4964.191 | 4964.191–4964.191 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 217.893 | 217.893 | 217.893 | 217.893–217.893 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 810.642 | 810.642 | 810.642 | 810.642–810.642 |
| A_stock | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 4718.411 | 4718.411 | 4718.411 | 4718.411–4718.411 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 4730.815 | 4730.815 | 4730.815 | 4730.815–4730.815 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 216.433 | 214.841 | 218.800 | 214.442–219.391 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 237.894 | 237.838 | 239.683 | 237.824–240.130 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 242.544 | 241.790 | 243.644 | 241.601–243.918 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 252.402 | 251.352 | 253.467 | 251.090–253.733 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 175.443 | 173.329 | 189.854 | 172.801–193.457 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 205.308 | 205.038 | 216.898 | 204.971–219.796 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 208.853 | 208.662 | 220.659 | 208.615–223.610 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 217.770 | 217.514 | 229.584 | 217.450–232.538 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 268.139 | 268.139 | 268.139 | 268.139–268.139 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3171.437 | 3171.437 | 3171.437 | 3171.437–3171.437 |
| B_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 32263.105 | 32263.105 | 32263.105 | 32263.105–32263.105 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 32324.042 | 32324.042 | 32324.042 | 32324.042–32324.042 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 228.709 | 228.709 | 228.709 | 228.709–228.709 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1190.790 | 1190.790 | 1190.790 | 1190.790–1190.790 |
| B_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 17709.603 | 17709.603 | 17709.603 | 17709.603–17709.603 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 17730.316 | 17730.316 | 17730.316 | 17730.316–17730.316 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 223.592 | 223.592 | 223.592 | 223.592–223.592 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 827.617 | 827.617 | 827.617 | 827.617–827.617 |
| B_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19435.422 | 19435.422 | 19435.422 | 19435.422–19435.422 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 19455.970 | 19455.970 | 19455.970 | 19455.970–19455.970 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.586 | 232.586 | 232.586 | 232.586–232.586 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 831.296 | 831.296 | 831.296 | 831.296–831.296 |
| B_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 13877.178 | 13877.178 | 13877.178 | 13877.178–13877.178 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 13894.219 | 13894.219 | 13894.219 | 13894.219–13894.219 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 284.114 | 281.860 | 285.659 | 281.297–286.045 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 338.677 | 337.612 | 340.710 | 337.345–341.218 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 349.078 | 347.993 | 350.958 | 347.721–351.428 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 481.897 | 481.216 | 488.163 | 481.046–489.729 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 238.409 | 237.864 | 252.977 | 237.728–256.619 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 303.029 | 294.537 | 313.693 | 292.415–316.359 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 311.161 | 302.214 | 323.947 | 299.977–327.143 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 321.583 | 312.459 | 358.832 | 310.177–368.144 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 288.544 | 288.544 | 288.544 | 288.544–288.544 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2005.129 | 2005.129 | 2005.129 | 2005.129–2005.129 |
| C_simpleui | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 9831.218 | 9831.218 | 9831.218 | 9831.218–9831.218 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 9858.362 | 9858.362 | 9858.362 | 9858.362–9858.362 |
| C_simpleui | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 292.571 | 292.571 | 292.571 | 292.571–292.571 |
| C_simpleui | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1691.100 | 1691.100 | 1691.100 | 1691.100–1691.100 |
| C_simpleui | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7762.648 | 7762.648 | 7762.648 | 7762.648–7762.648 |
| C_simpleui | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7775.986 | 7775.986 | 7775.986 | 7775.986–7775.986 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 284.977 | 284.977 | 284.977 | 284.977–284.977 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1487.356 | 1487.356 | 1487.356 | 1487.356–1487.356 |
| C_simpleui | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5989.062 | 5989.062 | 5989.062 | 5989.062–5989.062 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6004.670 | 6004.670 | 6004.670 | 6004.670–6004.670 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 290.753 | 290.753 | 290.753 | 290.753–290.753 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1478.921 | 1478.921 | 1478.921 | 1478.921–1478.921 |
| C_simpleui | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5960.892 | 5960.892 | 5960.892 | 5960.892–5960.892 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5973.075 | 5973.075 | 5973.075 | 5973.075–5973.075 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 304.829 | 301.315 | 308.378 | 300.437–309.265 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 353.192 | 347.045 | 356.320 | 345.509–357.102 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 360.305 | 354.413 | 364.004 | 352.940–364.928 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 370.596 | 364.742 | 374.413 | 363.279–375.368 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 240.342 | 239.528 | 261.499 | 239.324–266.789 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 275.803 | 274.650 | 298.334 | 274.362–303.967 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 281.264 | 280.599 | 304.188 | 280.432–309.920 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 290.670 | 289.923 | 313.766 | 289.737–319.540 |
| D_zenos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 311.582 | 311.582 | 311.582 | 311.582–311.582 |
| D_zenos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1407.374 | 1407.374 | 1407.374 | 1407.374–1407.374 |
| D_zenos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 8155.409 | 8155.409 | 8155.409 | 8155.409–8155.409 |
| D_zenos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 8171.963 | 8171.963 | 8171.963 | 8171.963–8171.963 |
| D_zenos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 291.180 | 291.180 | 291.180 | 291.180–291.180 |
| D_zenos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1328.048 | 1328.048 | 1328.048 | 1328.048–1328.048 |
| D_zenos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7064.515 | 7064.515 | 7064.515 | 7064.515–7064.515 |
| D_zenos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7079.990 | 7079.990 | 7079.990 | 7079.990–7079.990 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 309.916 | 309.916 | 309.916 | 309.916–309.916 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1322.596 | 1322.596 | 1322.596 | 1322.596–1322.596 |
| D_zenos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6013.046 | 6013.046 | 6013.046 | 6013.046–6013.046 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6030.312 | 6030.312 | 6030.312 | 6030.312–6030.312 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 303.023 | 303.023 | 303.023 | 303.023–303.023 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1310.387 | 1310.387 | 1310.387 | 1310.387–1310.387 |
| D_zenos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5783.654 | 5783.654 | 5783.654 | 5783.654–5783.654 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5799.841 | 5799.841 | 5799.841 | 5799.841–5799.841 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 177.029 | 176.938 | 177.386 | 176.915–177.475 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 205.132 | 204.967 | 205.409 | 204.925–205.479 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 208.969 | 208.874 | 209.200 | 208.851–209.258 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 217.149 | 217.074 | 217.380 | 217.055–217.437 |
| E_project_title | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 245.343 | 245.343 | 245.343 | 245.343–245.343 |
| E_project_title | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1837.055 | 1837.055 | 1837.055 | 1837.055–1837.055 |
| E_project_title | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 10749.501 | 10749.501 | 10749.501 | 10749.501–10749.501 |
| E_project_title | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 10763.171 | 10763.171 | 10763.171 | 10763.171–10763.171 |
| E_project_title | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 205.343 | 205.343 | 205.343 | 205.343–205.343 |
| E_project_title | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 875.325 | 875.325 | 875.325 | 875.325–875.325 |
| E_project_title | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 6737.330 | 6737.330 | 6737.330 | 6737.330–6737.330 |
| E_project_title | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6753.890 | 6753.890 | 6753.890 | 6753.890–6753.890 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 196.105 | 196.105 | 196.105 | 196.105–196.105 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 786.486 | 786.486 | 786.486 | 786.486–786.486 |
| E_project_title | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 4616.474 | 4616.474 | 4616.474 | 4616.474–4616.474 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 4629.532 | 4629.532 | 4629.532 | 4629.532–4629.532 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 198.328 | 198.328 | 198.328 | 198.328–198.328 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 789.769 | 789.769 | 789.769 | 789.769–789.769 |
| E_project_title | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 4817.427 | 4817.427 | 4817.427 | 4817.427–4817.427 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 4829.629 | 4829.629 | 4829.629 | 4829.629–4829.629 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 182.937 | 181.540 | 201.996 | 181.190–206.761 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 238.091 | 237.745 | 264.564 | 237.658–271.182 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 242.579 | 241.971 | 268.929 | 241.819–275.517 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 251.436 | 250.923 | 278.196 | 250.795–284.885 |
| F_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 277.985 | 277.985 | 277.985 | 277.985–277.985 |
| F_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2640.499 | 2640.499 | 2640.499 | 2640.499–2640.499 |
| F_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 13542.194 | 13542.194 | 13542.194 | 13542.194–13542.194 |
| F_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 13556.811 | 13556.811 | 13556.811 | 13556.811–13556.811 |
| F_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 237.984 | 237.984 | 237.984 | 237.984–237.984 |
| F_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1636.425 | 1636.425 | 1636.425 | 1636.425–1636.425 |
| F_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 8696.803 | 8696.803 | 8696.803 | 8696.803–8696.803 |
| F_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 8714.864 | 8714.864 | 8714.864 | 8714.864–8714.864 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 213.845 | 213.845 | 213.845 | 213.845–213.845 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1406.202 | 1406.202 | 1406.202 | 1406.202–1406.202 |
| F_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6203.321 | 6203.321 | 6203.321 | 6203.321–6203.321 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6214.824 | 6214.824 | 6214.824 | 6214.824–6214.824 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 228.050 | 228.050 | 228.050 | 228.050–228.050 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1417.369 | 1417.369 | 1417.369 | 1417.369–1417.369 |
| F_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5764.463 | 5764.463 | 5764.463 | 5764.463–5764.463 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5775.678 | 5775.678 | 5775.678 | 5775.678–5775.678 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 245.038 | 243.731 | 258.173 | 243.404–261.457 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 304.867 | 304.405 | 320.890 | 304.289–324.896 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 312.704 | 312.342 | 331.449 | 312.252–336.135 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 323.727 | 323.550 | 367.292 | 323.506–378.183 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 308.397 | 308.397 | 308.397 | 308.397–308.397 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2038.126 | 2038.126 | 2038.126 | 2038.126–2038.126 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 24897.338 | 24897.338 | 24897.338 | 24897.338–24897.338 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 25455.142 | 25455.142 | 25455.142 | 25455.142–25455.142 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 307.411 | 307.411 | 307.411 | 307.411–307.411 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1679.962 | 1679.962 | 1679.962 | 1679.962–1679.962 |
| G_simpleui_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 16703.468 | 16703.468 | 16703.468 | 16703.468–16703.468 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 16733.881 | 16733.881 | 16733.881 | 16733.881–16733.881 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 303.545 | 303.545 | 303.545 | 303.545–303.545 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1504.625 | 1504.625 | 1504.625 | 1504.625–1504.625 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 20119.779 | 20119.779 | 20119.779 | 20119.779–20119.779 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 20687.004 | 20687.004 | 20687.004 | 20687.004–20687.004 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 308.159 | 308.159 | 308.159 | 308.159–308.159 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1491.533 | 1491.533 | 1491.533 | 1491.533–1491.533 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 14982.256 | 14982.256 | 14982.256 | 14982.256–14982.256 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15000.890 | 15000.890 | 15000.890 | 15000.890–15000.890 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 247.435 | 244.456 | 263.590 | 243.711–267.629 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 278.779 | 277.571 | 298.958 | 277.269–304.003 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 284.496 | 283.307 | 304.815 | 283.010–309.895 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 294.469 | 293.489 | 314.869 | 293.244–319.969 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 339.975 | 339.975 | 339.975 | 339.975–339.975 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1462.875 | 1462.875 | 1462.875 | 1462.875–1462.875 |
| H_zenos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 21015.298 | 21015.298 | 21015.298 | 21015.298–21015.298 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21039.094 | 21039.094 | 21039.094 | 21039.094–21039.094 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 310.321 | 310.321 | 310.321 | 310.321–310.321 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1347.087 | 1347.087 | 1347.087 | 1347.087–1347.087 |
| H_zenos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 15266.626 | 15266.626 | 15266.626 | 15266.626–15266.626 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15297.297 | 15297.297 | 15297.297 | 15297.297–15297.297 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 328.969 | 328.969 | 328.969 | 328.969–328.969 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1338.410 | 1338.410 | 1338.410 | 1338.410–1338.410 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 18613.534 | 18613.534 | 18613.534 | 18613.534–18613.534 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 18637.598 | 18637.598 | 18637.598 | 18637.598–18637.598 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 311.345 | 311.345 | 311.345 | 311.345–311.345 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1321.805 | 1321.805 | 1321.805 | 1321.805–1321.805 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 14066.663 | 14066.663 | 14066.663 | 14066.663–14066.663 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 14086.865 | 14086.865 | 14086.865 | 14086.865–14086.865 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 188.969 | 186.215 | 203.378 | 185.526–206.980 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 254.442 | 240.902 | 267.048 | 237.518–270.200 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 259.276 | 245.916 | 271.592 | 242.576–274.671 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 268.963 | 255.788 | 281.385 | 252.495–284.490 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 290.581 | 290.581 | 290.581 | 290.581–290.581 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2706.088 | 2706.088 | 2706.088 | 2706.088–2706.088 |
| I_vos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 32895.212 | 32895.212 | 32895.212 | 32895.212–32895.212 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 32937.916 | 32937.916 | 32937.916 | 32937.916–32937.916 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.287 | 244.287 | 244.287 | 244.287–244.287 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1636.985 | 1636.985 | 1636.985 | 1636.985–1636.985 |
| I_vos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 18226.658 | 18226.658 | 18226.658 | 18226.658–18226.658 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 18244.069 | 18244.069 | 18244.069 | 18244.069–18244.069 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 233.155 | 233.155 | 233.155 | 233.155–233.155 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1421.310 | 1421.310 | 1421.310 | 1421.310–1421.310 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 20518.704 | 20518.704 | 20518.704 | 20518.704–20518.704 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 20538.012 | 20538.012 | 20538.012 | 20538.012–20538.012 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 377.918 | 377.918 | 377.918 | 377.918–377.918 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1568.144 | 1568.144 | 1568.144 | 1568.144–1568.144 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 14838.852 | 14838.852 | 14838.852 | 14838.852–14838.852 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 14855.537 | 14855.537 | 14855.537 | 14855.537–14855.537 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 242.698 | 239.894 | 256.838 | 239.194–260.373 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 304.444 | 289.834 | 304.613 | 286.181–304.655 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 311.999 | 297.600 | 312.159 | 294.000–312.199 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 322.202 | 307.822 | 322.538 | 304.228–322.622 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 297.514 | 297.514 | 297.514 | 297.514–297.514 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2059.047 | 2059.047 | 2059.047 | 2059.047–2059.047 |
| J_simpleui_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 12532.740 | 12532.740 | 12532.740 | 12532.740–12532.740 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 12548.290 | 12548.290 | 12548.290 | 12548.290–12548.290 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 288.008 | 288.008 | 288.008 | 288.008–288.008 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1521.575 | 1521.575 | 1521.575 | 1521.575–1521.575 |
| J_simpleui_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 8477.541 | 8477.541 | 8477.541 | 8477.541–8477.541 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 8490.620 | 8490.620 | 8490.620 | 8490.620–8490.620 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 291.933 | 291.933 | 291.933 | 291.933–291.933 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1471.909 | 1471.909 | 1471.909 | 1471.909–1471.909 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6373.991 | 6373.991 | 6373.991 | 6373.991–6373.991 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6387.732 | 6387.732 | 6387.732 | 6387.732–6387.732 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 303.713 | 303.713 | 303.713 | 303.713–303.713 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1480.743 | 1480.743 | 1480.743 | 1480.743–1480.743 |
| J_simpleui_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6313.803 | 6313.803 | 6313.803 | 6313.803–6313.803 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6326.265 | 6326.265 | 6326.265 | 6326.265–6326.265 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 249.766 | 247.838 | 264.502 | 247.356–268.186 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 304.777 | 304.619 | 317.530 | 304.580–320.718 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 312.935 | 312.467 | 326.173 | 312.350–329.483 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 324.291 | 323.575 | 338.970 | 323.396–342.640 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 314.387 | 314.387 | 314.387 | 314.387–314.387 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2104.729 | 2104.729 | 2104.729 | 2104.729–2104.729 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 27311.893 | 27311.893 | 27311.893 | 27311.893–27311.893 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 28846.300 | 28846.300 | 28846.300 | 28846.300–28846.300 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 308.069 | 308.069 | 308.069 | 308.069–308.069 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1537.408 | 1537.408 | 1537.408 | 1537.408–1537.408 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 17645.169 | 17645.169 | 17645.169 | 17645.169–17645.169 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 17677.170 | 17677.170 | 17677.170 | 17677.170–17677.170 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 308.715 | 308.715 | 308.715 | 308.715–308.715 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1487.464 | 1487.464 | 1487.464 | 1487.464–1487.464 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19864.672 | 19864.672 | 19864.672 | 19864.672–19864.672 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 20299.857 | 20299.857 | 20299.857 | 20299.857–20299.857 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 464.015 | 464.015 | 464.015 | 464.015–464.015 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1663.710 | 1663.710 | 1663.710 | 1663.710–1663.710 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 15872.512 | 15872.512 | 15872.512 | 15872.512–15872.512 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15893.182 | 15893.182 | 15893.182 | 15893.182–15893.182 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 195.904 | 195.519 | 197.714 | 195.423–198.166 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 254.639 | 254.319 | 256.057 | 254.239–256.411 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 259.445 | 259.043 | 260.782 | 258.942–261.116 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 268.048 | 267.400 | 269.243 | 267.237–269.542 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 282.791 | 282.791 | 282.791 | 282.791–282.791 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2687.204 | 2687.204 | 2687.204 | 2687.204–2687.204 |
| L_project_title_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 13225.464 | 13225.464 | 13225.464 | 13225.464–13225.464 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 13244.113 | 13244.113 | 13244.113 | 13244.113–13244.113 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 226.943 | 226.943 | 226.943 | 226.943–226.943 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1424.549 | 1424.549 | 1424.549 | 1424.549–1424.549 |
| L_project_title_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7887.036 | 7887.036 | 7887.036 | 7887.036–7887.036 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7899.075 | 7899.075 | 7899.075 | 7899.075–7899.075 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 217.879 | 217.879 | 217.879 | 217.879–217.879 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1403.773 | 1403.773 | 1403.773 | 1403.773–1403.773 |
| L_project_title_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6301.127 | 6301.127 | 6301.127 | 6301.127–6301.127 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6312.254 | 6312.254 | 6312.254 | 6312.254–6312.254 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 221.338 | 221.338 | 221.338 | 221.338–221.338 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1421.777 | 1421.777 | 1421.777 | 1421.777–1421.777 |
| L_project_title_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5903.421 | 5903.421 | 5903.421 | 5903.421–5903.421 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5915.278 | 5915.278 | 5915.278 | 5915.278–5915.278 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 221.537 | 220.902 | 222.316 | 220.743–222.511 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 272.671 | 271.974 | 273.304 | 271.800–273.462 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 276.974 | 276.592 | 278.175 | 276.497–278.475 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 286.412 | 286.138 | 287.669 | 286.069–287.983 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 188.563 | 183.943 | 199.430 | 182.787–202.147 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 211.390 | 205.780 | 219.410 | 204.377–221.416 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 215.248 | 209.553 | 222.989 | 208.129–224.925 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 223.770 | 218.270 | 231.568 | 216.894–233.518 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 274.314 | 274.314 | 274.314 | 274.314–274.314 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 873.990 | 873.990 | 873.990 | 873.990–873.990 |
| N_m1n1mal | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 8378.585 | 8378.585 | 8378.585 | 8378.585–8378.585 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 8394.748 | 8394.748 | 8394.748 | 8394.748–8394.748 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 254.073 | 254.073 | 254.073 | 254.073–254.073 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 853.386 | 853.386 | 853.386 | 853.386–853.386 |
| N_m1n1mal | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 6272.417 | 6272.417 | 6272.417 | 6272.417–6272.417 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6287.226 | 6287.226 | 6287.226 | 6287.226–6287.226 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 220.848 | 220.848 | 220.848 | 220.848–220.848 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 822.379 | 822.379 | 822.379 | 822.379–822.379 |
| N_m1n1mal | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5056.977 | 5056.977 | 5056.977 | 5056.977–5056.977 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5071.275 | 5071.275 | 5071.275 | 5071.275–5071.275 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 236.793 | 236.793 | 236.793 | 236.793–236.793 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 838.521 | 838.521 | 838.521 | 838.521–838.521 |
| N_m1n1mal | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5038.514 | 5038.514 | 5038.514 | 5038.514–5038.514 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5052.742 | 5052.742 | 5052.742 | 5052.742–5052.742 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 217.000 | 213.488 | 218.926 | 212.610–219.407 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 255.070 | 254.066 | 256.471 | 253.815–256.821 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 259.479 | 258.661 | 260.935 | 258.456–261.299 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 270.686 | 269.580 | 271.826 | 269.304–272.111 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 168.086 | 166.441 | 184.402 | 166.029–188.482 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 187.097 | 186.896 | 213.987 | 186.846–220.709 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 190.548 | 190.288 | 217.616 | 190.222–224.383 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 198.988 | 198.747 | 226.970 | 198.687–233.966 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 219.329 | 219.329 | 219.329 | 219.329–219.329 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1238.325 | 1238.325 | 1238.325 | 1238.325–1238.325 |
| O_cyberui | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 6667.032 | 6667.032 | 6667.032 | 6667.032–6667.032 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6680.530 | 6680.530 | 6680.530 | 6680.530–6680.530 |
| O_cyberui | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 221.917 | 221.917 | 221.917 | 221.917–221.917 |
| O_cyberui | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1223.131 | 1223.131 | 1223.131 | 1223.131–1223.131 |
| O_cyberui | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 5666.636 | 5666.636 | 5666.636 | 5666.636–5666.636 |
| O_cyberui | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5680.505 | 5680.505 | 5680.505 | 5680.505–5680.505 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 213.624 | 213.624 | 213.624 | 213.624–213.624 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1221.202 | 1221.202 | 1221.202 | 1221.202–1221.202 |
| O_cyberui | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 4916.850 | 4916.850 | 4916.850 | 4916.850–4916.850 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 4928.984 | 4928.984 | 4928.984 | 4928.984–4928.984 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 221.754 | 221.754 | 221.754 | 221.754–221.754 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1194.060 | 1194.060 | 1194.060 | 1194.060–1194.060 |
| O_cyberui | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 4889.078 | 4889.078 | 4889.078 | 4889.078–4889.078 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 4901.592 | 4901.592 | 4901.592 | 4901.592–4901.592 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 201.697 | 201.697 | 201.697 | 201.697–201.697 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 223.439 | 223.439 | 223.439 | 223.439–223.439 |
| A_stock | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 227.123 | 227.123 | 227.123 | 227.123–227.123 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 235.644 | 235.644 | 235.644 | 235.644–235.644 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 219.279 | 219.279 | 219.279 | 219.279–219.279 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 239.265 | 239.265 | 239.265 | 239.265–239.265 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 243.390 | 243.390 | 243.390 | 243.390–243.390 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 253.239 | 253.239 | 253.239 | 253.239–253.239 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 283.943 | 283.943 | 283.943 | 283.943–283.943 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 340.480 | 340.480 | 340.480 | 340.480–340.480 |
| C_simpleui | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 350.787 | 350.787 | 350.787 | 350.787–350.787 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 483.135 | 483.135 | 483.135 | 483.135–483.135 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 303.317 | 303.317 | 303.317 | 303.317–303.317 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 349.147 | 349.147 | 349.147 | 349.147–349.147 |
| D_zenos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 356.076 | 356.076 | 356.076 | 356.076–356.076 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 366.365 | 366.365 | 366.365 | 366.365–366.365 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 200.537 | 200.537 | 200.537 | 200.537–200.537 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 230.235 | 230.235 | 230.235 | 230.235–230.235 |
| E_project_title | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 234.206 | 234.206 | 234.206 | 234.206–234.206 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 242.765 | 242.765 | 242.765 | 242.765–242.765 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 215.587 | 215.587 | 215.587 | 215.587–215.587 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 271.526 | 271.526 | 271.526 | 271.526–271.526 |
| F_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 276.074 | 276.074 | 276.074 | 276.074–276.074 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 285.248 | 285.248 | 285.248 | 285.248–285.248 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 303.126 | 303.126 | 303.126 | 303.126–303.126 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 355.541 | 355.541 | 355.541 | 355.541–355.541 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 367.022 | 367.022 | 367.022 | 367.022–367.022 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 508.640 | 508.640 | 508.640 | 508.640–508.640 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 334.148 | 334.148 | 334.148 | 334.148–334.148 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 377.340 | 377.340 | 377.340 | 377.340–377.340 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 384.547 | 384.547 | 384.547 | 384.547–384.547 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 396.615 | 396.615 | 396.615 | 396.615–396.615 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.584 | 232.584 | 232.584 | 232.584–232.584 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 287.199 | 287.199 | 287.199 | 287.199–287.199 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 291.994 | 291.994 | 291.994 | 291.994–291.994 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 302.590 | 302.590 | 302.590 | 302.590–302.590 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 296.723 | 296.723 | 296.723 | 296.723–296.723 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 357.810 | 357.810 | 357.810 | 357.810–357.810 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 368.143 | 368.143 | 368.143 | 368.143–368.143 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 502.946 | 502.946 | 502.946 | 502.946–502.946 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 319.141 | 319.141 | 319.141 | 319.141–319.141 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 377.408 | 377.408 | 377.408 | 377.408–377.408 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 388.753 | 388.753 | 388.753 | 388.753–388.753 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 540.439 | 540.439 | 540.439 | 540.439–540.439 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 219.348 | 219.348 | 219.348 | 219.348–219.348 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 272.699 | 272.699 | 272.699 | 272.699–272.699 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 277.676 | 277.676 | 277.676 | 277.676–277.676 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 286.361 | 286.361 | 286.361 | 286.361–286.361 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 221.278 | 221.278 | 221.278 | 221.278–221.278 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 272.446 | 272.446 | 272.446 | 272.446–272.446 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 277.056 | 277.056 | 277.056 | 277.056–277.056 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 286.387 | 286.387 | 286.387 | 286.387–286.387 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 212.441 | 212.441 | 212.441 | 212.441–212.441 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 253.884 | 253.884 | 253.884 | 253.884–253.884 |
| O_cyberui | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 258.739 | 258.739 | 258.739 | 258.739–258.739 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 269.650 | 269.650 | 269.650 | 269.650–269.650 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8433.000 | 8452.188 | 8402.281–8456.984 | 14716.921 | 81888.000 |
| A_stock | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8542.652 | 8578.799 | 8524.543–8587.836 | 9226.755 | 81904.000 |
| A_stock | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8362.898 | 8405.267 | 8349.148–8415.859 | 13357.390 | 76592.000 |
| A_stock | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8377.535 | 8395.385 | 8377.508–8399.848 | 9097.873 | 76608.000 |
| A_stock | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 10992.805 | 10992.805 | 10992.805–10992.805 | 17301.876 | 85088.000 |
| A_stock | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 26176.895 | 26176.895 | 26176.895–26176.895 | 42014.694 | 199808.000 |
| A_stock | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 23005.046 | 23005.046 | 23005.046–23005.046 | 25289.383 | 222800.000 |
| A_stock | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 8727.934 | 8727.934 | 8727.934–8727.934 | 14645.457 | 81472.000 |
| A_stock | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 27126.246 | 27126.246 | 27126.246–27126.246 | 27138.152 | 129232.000 |
| A_stock | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 17845.948 | 17845.948 | 17845.948–17845.948 | 20615.872 | 183424.000 |
| A_stock | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8443.707 | 8443.707 | 8443.707–8443.707 | 14995.716 | 82560.000 |
| A_stock | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8405.668 | 8405.668 | 8405.668–8405.668 | 8417.199 | 86432.000 |
| A_stock | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12098.504 | 12098.504 | 12098.504–12098.504 | 19736.081 | 112080.000 |
| A_stock | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 8420.551 | 8420.551 | 8420.551–8420.551 | 14794.875 | 81872.000 |
| A_stock | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 8406.520 | 8406.520 | 8406.520–8406.520 | 8418.051 | 85104.000 |
| A_stock | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11862.926 | 11862.926 | 11862.926–11862.926 | 20058.259 | 114064.000 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9189.275 | 9199.785 | 9140.744–9202.412 | 9777.030 | 84096.000 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9250.903 | 9266.603 | 9235.669–9270.528 | 10022.157 | 84096.000 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8909.676 | 8963.223 | 8889.273–8976.609 | 14625.744 | 77760.000 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8954.367 | 9006.645 | 8904.250–9019.715 | 9677.838 | 77792.000 |
| B_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11798.936 | 11798.936 | 11798.936–11798.936 | 20294.211 | 87664.000 |
| B_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 24811.122 | 24811.122 | 24811.122–24811.122 | 35692.624 | 197568.000 |
| B_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 28158.557 | 28158.557 | 28158.557–28158.557 | 32351.126 | 378672.000 |
| B_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9494.260 | 9494.260 | 9494.260–9494.260 | 10058.945 | 83968.000 |
| B_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 28028.872 | 28028.872 | 28028.872–28028.872 | 30188.587 | 134432.000 |
| B_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 29054.303 | 29054.303 | 29054.303–29054.303 | 29077.791 | 279280.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9216.717 | 9216.717 | 9216.717–9216.717 | 10903.272 | 82512.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9075.114 | 9075.114 | 9075.114–9075.114 | 9086.646 | 84912.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 19481.991 | 19481.991 | 19481.991–19481.991 | 41275.573 | 272016.000 |
| B_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9162.486 | 9162.486 | 9162.486–9162.486 | 10929.101 | 82368.000 |
| B_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9128.044 | 9128.044 | 9128.044–9128.044 | 9139.575 | 85568.000 |
| B_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 16985.787 | 16985.787 | 16985.787–16985.787 | 38343.144 | 233616.000 |
| C_simpleui | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13707.285 | 13732.738 | 13640.289–13739.102 | 22180.472 | 91200.000 |
| C_simpleui | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14238.524 | 14265.509 | 14165.591–14272.255 | 17264.254 | 93312.000 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13398.830 | 13418.102 | 13382.830–13422.920 | 17840.854 | 82976.000 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13897.522 | 13990.144 | 13853.569–14013.300 | 17598.157 | 87072.000 |
| C_simpleui | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 13645.430 | 13645.430 | 13645.430–13645.430 | 20961.945 | 91312.000 |
| C_simpleui | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 16822.767 | 16822.767 | 16822.767–16822.767 | 26413.797 | 112656.000 |
| C_simpleui | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 21504.607 | 21504.607 | 21504.607–21504.607 | 24694.471 | 138352.000 |
| C_simpleui | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 13665.223 | 13665.223 | 13665.223–13665.223 | 22114.768 | 91184.000 |
| C_simpleui | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14828.392 | 14828.392 | 14828.392–14828.392 | 15129.014 | 99248.000 |
| C_simpleui | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 16724.654 | 16724.654 | 16724.654–16724.654 | 17930.839 | 144016.000 |
| C_simpleui | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 13875.785 | 13875.785 | 13875.785–13875.785 | 22291.091 | 91280.000 |
| C_simpleui | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14346.009 | 14346.009 | 14346.009–14346.009 | 16417.758 | 100368.000 |
| C_simpleui | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 16219.100 | 16219.100 | 16219.100–16219.100 | 26329.019 | 124544.000 |
| C_simpleui | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13699.973 | 13699.973 | 13699.973–13699.973 | 20421.569 | 89376.000 |
| C_simpleui | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14169.321 | 14169.321 | 14169.321–14169.321 | 16200.046 | 98544.000 |
| C_simpleui | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 15784.010 | 15784.010 | 15784.010–15784.010 | 25845.364 | 121248.000 |
| D_zenos | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14621.487 | 14644.519 | 14601.765–14650.276 | 22048.077 | 91040.000 |
| D_zenos | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 15066.175 | 15090.656 | 14981.812–15096.776 | 16207.144 | 95632.000 |
| D_zenos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 12901.745 | 12937.551 | 12877.804–12946.503 | 18795.019 | 84672.000 |
| D_zenos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13214.147 | 13257.994 | 13182.999–13268.956 | 14209.600 | 87152.000 |
| D_zenos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14620.944 | 14620.944 | 14620.944–14620.944 | 21461.828 | 90448.000 |
| D_zenos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 19871.148 | 19871.148 | 19871.148–19871.148 | 48396.096 | 131152.000 |
| D_zenos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 21967.061 | 21967.061 | 21967.061–21967.061 | 21989.971 | 166400.000 |
| D_zenos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 12941.636 | 12941.636 | 12941.636–12941.636 | 15276.786 | 90112.000 |
| D_zenos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15025.348 | 15025.348 | 15025.348–15025.348 | 23270.690 | 107296.000 |
| D_zenos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 18148.920 | 18148.920 | 18148.920–18148.920 | 18172.088 | 153104.000 |
| D_zenos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14624.784 | 14624.784 | 14624.784–14624.784 | 17592.506 | 94208.000 |
| D_zenos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 16543.496 | 16543.496 | 16543.496–16543.496 | 32003.493 | 114320.000 |
| D_zenos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 22369.248 | 22369.248 | 22369.248–22369.248 | 31913.831 | 154464.000 |
| D_zenos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13050.948 | 13050.948 | 13050.948–13050.948 | 15145.720 | 91936.000 |
| D_zenos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14898.570 | 14898.570 | 14898.570–14898.570 | 30333.482 | 112144.000 |
| D_zenos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 19664.002 | 19664.002 | 19664.002–19664.002 | 27501.412 | 140400.000 |
| E_project_title | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8530.684 | 8811.752 | 8520.570–8882.020 | 14022.994 | 78656.000 |
| E_project_title | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8576.547 | 8797.031 | 8536.418–8852.152 | 9532.586 | 79584.000 |
| E_project_title | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11198.277 | 11198.277 | 11198.277–11198.277 | 18110.645 | 88096.000 |
| E_project_title | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 11167.926 | 11167.926 | 11167.926–11167.926 | 26170.592 | 105312.000 |
| E_project_title | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 15341.372 | 15341.372 | 15341.372–15341.372 | 15362.864 | 136992.000 |
| E_project_title | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 8898.531 | 8898.531 | 8898.531–8898.531 | 16019.713 | 85600.000 |
| E_project_title | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 8857.414 | 8857.414 | 8857.414–8857.414 | 10820.794 | 104352.000 |
| E_project_title | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 11668.224 | 11668.224 | 11668.224–11668.224 | 15735.135 | 137312.000 |
| E_project_title | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8552.609 | 8552.609 | 8552.609–8552.609 | 14881.343 | 82640.000 |
| E_project_title | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8598.340 | 8598.340 | 8598.340–8598.340 | 9021.386 | 90720.000 |
| E_project_title | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 13610.670 | 13610.670 | 13610.670–13610.670 | 18105.418 | 113440.000 |
| E_project_title | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 8586.562 | 8586.562 | 8586.562–8586.562 | 15113.564 | 82112.000 |
| E_project_title | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 8618.828 | 8618.828 | 8618.828–8618.828 | 9056.233 | 87808.000 |
| E_project_title | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11891.869 | 11891.869 | 11891.869–11891.869 | 19894.855 | 130960.000 |
| F_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9030.292 | 9081.820 | 8994.897–9094.702 | 15244.592 | 80080.000 |
| F_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9055.972 | 9247.487 | 9011.304–9295.366 | 9889.936 | 80080.000 |
| F_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12246.550 | 12246.550 | 12246.550–12246.550 | 20799.482 | 89024.000 |
| F_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 18844.565 | 18844.565 | 18844.565–18844.565 | 36869.938 | 146384.000 |
| F_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 17224.471 | 17224.471 | 17224.471–17224.471 | 17998.945 | 169888.000 |
| F_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9560.800 | 9560.800 | 9560.800–9560.800 | 11041.791 | 83200.000 |
| F_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 28076.769 | 28076.769 | 28076.769–28076.769 | 39171.240 | 143600.000 |
| F_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 13392.143 | 13392.143 | 13392.143–13392.143 | 16821.619 | 166624.000 |
| F_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9150.440 | 9150.440 | 9150.440–9150.440 | 10131.708 | 84144.000 |
| F_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9090.749 | 9090.749 | 9090.749–9090.749 | 9652.370 | 84192.000 |
| F_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12286.182 | 12286.182 | 12286.182–12286.182 | 23269.061 | 119840.000 |
| F_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9125.472 | 9125.472 | 9125.472–9125.472 | 9905.557 | 84384.000 |
| F_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9094.776 | 9094.776 | 9094.776–9094.776 | 9697.616 | 84400.000 |
| F_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11696.713 | 11696.713 | 11696.713–11696.713 | 22576.201 | 111088.000 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13925.706 | 13942.459 | 13902.257–13946.647 | 19124.636 | 84528.000 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14421.191 | 14448.563 | 14382.758–14455.406 | 18235.789 | 88560.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14414.073 | 14414.073 | 14414.073–14414.073 | 17630.552 | 90400.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 17433.550 | 17433.550 | 17433.550–17433.550 | 27173.592 | 113776.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 27407.840 | 27407.840 | 27407.840–27407.840 | 30306.521 | 298480.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14380.976 | 14380.976 | 14380.976–14380.976 | 17372.832 | 90320.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15515.987 | 15515.987 | 15515.987–15515.987 | 15701.373 | 99632.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 21840.836 | 21840.836 | 21840.836–21840.836 | 25376.111 | 248688.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14395.390 | 14395.390 | 14395.390–14395.390 | 17270.986 | 90480.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14915.745 | 14915.745 | 14915.745–14915.745 | 16948.709 | 98736.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 23854.656 | 23854.656 | 23854.656–23854.656 | 55577.744 | 300448.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14430.444 | 14430.444 | 14430.444–14430.444 | 17533.541 | 89776.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14754.003 | 14754.003 | 14754.003–14754.003 | 16399.642 | 98432.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 21339.367 | 21339.367 | 21339.367–21339.367 | 50178.930 | 254048.000 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13420.840 | 13604.399 | 13416.148–13650.289 | 20017.910 | 86032.000 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13834.273 | 13942.333 | 13794.855–13969.348 | 14790.995 | 88432.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 15363.139 | 15363.139 | 15363.139–15363.139 | 23249.273 | 93760.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 22058.436 | 22058.436 | 22058.436–22058.436 | 54947.340 | 134640.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 28652.024 | 28652.024 | 28652.024–28652.024 | 28675.099 | 304656.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 13754.201 | 13754.201 | 13754.201–13754.201 | 18270.424 | 91552.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15778.322 | 15778.322 | 15778.322–15778.322 | 23846.053 | 111072.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 22960.856 | 22960.856 | 22960.856–22960.856 | 22983.755 | 256448.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15350.787 | 15350.787 | 15350.787–15350.787 | 22954.573 | 92992.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 17133.580 | 17133.580 | 17133.580–17133.580 | 32522.527 | 113504.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 29140.938 | 29140.938 | 29140.938–29140.938 | 45083.926 | 275024.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13761.959 | 13761.959 | 13761.959–13761.959 | 17361.343 | 90832.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 15581.311 | 15581.311 | 15581.311–15581.311 | 30798.178 | 111504.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 24631.505 | 24631.505 | 24631.505–24631.505 | 40431.158 | 252576.000 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9571.316 | 9612.666 | 9555.852–9623.004 | 15957.157 | 81072.000 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9584.941 | 9592.266 | 9554.816–9594.098 | 10503.337 | 81072.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 13049.686 | 13049.686 | 13049.686–13049.686 | 22184.929 | 90848.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 19427.880 | 19427.880 | 19427.880–19427.880 | 43430.553 | 150992.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 24295.075 | 24295.075 | 24295.075–24295.075 | 26790.855 | 364560.000 |
| I_vos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 10195.865 | 10195.865 | 10195.865–10195.865 | 12715.671 | 83824.000 |
| I_vos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 30396.353 | 30396.353 | 30396.353–30396.353 | 40093.308 | 144960.000 |
| I_vos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 18412.513 | 18412.513 | 18412.513–18412.513 | 18446.575 | 280528.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9834.439 | 9834.439 | 9834.439–9834.439 | 11927.924 | 84128.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9762.005 | 9762.005 | 9762.005–9762.005 | 10247.811 | 84128.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 20165.830 | 20165.830 | 20165.830–20165.830 | 45854.922 | 281520.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9854.252 | 9854.252 | 9854.252–9854.252 | 11479.459 | 84752.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9711.173 | 9711.173 | 9711.173–9711.173 | 10237.697 | 84752.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 17418.411 | 17418.411 | 17418.411–17418.411 | 43311.487 | 229056.000 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13905.868 | 13966.903 | 13905.767–13982.161 | 19213.774 | 84192.000 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14289.525 | 14326.329 | 14249.451–14335.529 | 17657.347 | 87808.000 |
| J_simpleui_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14150.062 | 14150.062 | 14150.062–14150.062 | 15562.820 | 91536.000 |
| J_simpleui_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 24139.750 | 24139.750 | 24139.750–24139.750 | 46304.297 | 130592.000 |
| J_simpleui_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 22699.378 | 22699.378 | 22699.378–22699.378 | 24779.445 | 160944.000 |
| J_simpleui_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14165.769 | 14165.769 | 14165.769–14165.769 | 19842.526 | 91968.000 |
| J_simpleui_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14878.234 | 14878.234 | 14878.234–14878.234 | 19240.914 | 97824.000 |
| J_simpleui_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 17411.753 | 17411.753 | 17411.753–17411.753 | 24123.315 | 140752.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14290.495 | 14290.495 | 14290.495–14290.495 | 22819.937 | 91696.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14669.867 | 14669.867 | 14669.867–14669.867 | 15800.776 | 96032.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 19577.347 | 19577.347 | 19577.347–19577.347 | 27306.317 | 120288.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14203.585 | 14203.585 | 14203.585–14203.585 | 15137.020 | 91408.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14498.238 | 14498.238 | 14498.238–14498.238 | 15669.349 | 95936.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 16654.862 | 16654.862 | 16654.862–16654.862 | 29988.256 | 130208.000 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14505.248 | 14556.217 | 14492.350–14568.959 | 20618.073 | 85840.000 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14855.964 | 14893.779 | 14846.003–14903.233 | 18318.953 | 89232.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 15028.959 | 15028.959 | 15028.959–15028.959 | 16092.650 | 94144.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 24697.365 | 24697.365 | 24697.365–24697.365 | 47169.552 | 133344.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 29189.802 | 29189.802 | 29189.802–29189.802 | 39111.394 | 294096.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14946.346 | 14946.346 | 14946.346–14946.346 | 17894.039 | 90880.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15512.021 | 15512.021 | 15512.021–15512.021 | 20122.853 | 98224.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 22408.649 | 22408.649 | 22408.649–22408.649 | 31485.759 | 246800.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15014.756 | 15014.756 | 15014.756–15014.756 | 18026.351 | 91280.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15277.248 | 15277.248 | 15277.248–15277.248 | 16378.589 | 95776.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 26785.489 | 26785.489 | 26785.489–26785.489 | 49702.250 | 288176.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14910.260 | 14910.260 | 14910.260–14910.260 | 17953.698 | 91008.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 15195.975 | 15195.975 | 15195.975–15195.975 | 16460.530 | 95792.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 22161.188 | 22161.188 | 22161.188–22161.188 | 54259.632 | 258528.000 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9254.089 | 9274.533 | 9246.995–9279.644 | 15503.761 | 81360.000 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9308.808 | 9338.886 | 9272.003–9346.405 | 10535.952 | 81488.000 |
| L_project_title_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12463.159 | 12463.159 | 12463.159–12463.159 | 21758.866 | 94128.000 |
| L_project_title_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 12809.288 | 12809.288 | 12809.288–12809.288 | 22450.328 | 129056.000 |
| L_project_title_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 17483.703 | 17483.703 | 17483.703–17483.703 | 19216.060 | 190160.000 |
| L_project_title_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9976.952 | 9976.952 | 9976.952–9976.952 | 11559.587 | 88368.000 |
| L_project_title_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 10050.968 | 10050.968 | 10050.968–10050.968 | 12411.328 | 100400.000 |
| L_project_title_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12479.016 | 12479.016 | 12479.016–12479.016 | 13551.620 | 129856.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9289.382 | 9289.382 | 9289.382–9289.382 | 9978.866 | 85168.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9341.515 | 9341.515 | 9341.515–9341.515 | 10276.809 | 88000.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12809.820 | 12809.820 | 12809.820–12809.820 | 24903.554 | 128464.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9254.237 | 9254.237 | 9254.237–9254.237 | 9897.998 | 84032.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9422.233 | 9422.233 | 9422.233–9422.233 | 10278.682 | 85312.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 13840.492 | 13840.492 | 13840.492–13840.492 | 20844.277 | 132736.000 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9844.761 | 10016.029 | 9844.710–10058.847 | 11699.177 | 83056.000 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9832.476 | 9857.716 | 9816.112–9864.026 | 10110.524 | 83072.000 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9816.969 | 9870.147 | 9800.922–9883.441 | 16942.861 | 79376.000 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9814.020 | 9829.220 | 9789.188–9833.020 | 10078.088 | 79376.000 |
| N_m1n1mal | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12985.585 | 12985.585 | 12985.585–12985.585 | 13474.563 | 92208.000 |
| N_m1n1mal | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 12652.565 | 12652.565 | 12652.565–12652.565 | 23697.509 | 95248.000 |
| N_m1n1mal | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 19482.944 | 19482.944 | 19482.944–19482.944 | 31309.806 | 204656.000 |
| N_m1n1mal | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9973.663 | 9973.663 | 9973.663–9973.663 | 11948.343 | 88480.000 |
| N_m1n1mal | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9979.261 | 9979.261 | 9979.261–9979.261 | 14607.310 | 88608.000 |
| N_m1n1mal | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 11498.792 | 11498.792 | 11498.792–11498.792 | 19209.422 | 154512.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9867.003 | 9867.003 | 9867.003–9867.003 | 11604.766 | 83136.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9902.667 | 9902.667 | 9902.667–9902.667 | 14154.502 | 83232.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12850.257 | 12850.257 | 12850.257–12850.257 | 20605.716 | 148528.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9806.433 | 9806.433 | 9806.433–9806.433 | 11608.253 | 83152.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9882.815 | 9882.815 | 9882.815–9882.815 | 14332.893 | 83184.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11323.464 | 11323.464 | 11323.464–11323.464 | 19117.689 | 144544.000 |
| O_cyberui | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9216.685 | 9220.648 | 9160.813–9221.639 | 10630.168 | 82128.000 |
| O_cyberui | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9389.570 | 9403.961 | 9344.016–9407.559 | 10373.503 | 82128.000 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9497.814 | 9574.518 | 9484.064–9593.693 | 15690.881 | 77152.000 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9770.985 | 9783.379 | 9596.985–9786.478 | 10350.877 | 77200.000 |
| O_cyberui | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 9161.173 | 9161.173 | 9161.173–9161.173 | 10916.535 | 82272.000 |
| O_cyberui | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 11638.395 | 11638.395 | 11638.395–11638.395 | 28441.434 | 100592.000 |
| O_cyberui | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 14105.701 | 14105.701 | 14105.701–14105.701 | 23835.797 | 125376.000 |
| O_cyberui | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9221.388 | 9221.388 | 9221.388–9221.388 | 10582.782 | 82048.000 |
| O_cyberui | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9590.605 | 9590.605 | 9590.605–9590.605 | 13173.839 | 89360.000 |
| O_cyberui | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12279.307 | 12279.307 | 12279.307–12279.307 | 18350.582 | 125280.000 |
| O_cyberui | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9163.403 | 9163.403 | 9163.403–9163.403 | 10646.149 | 81952.000 |
| O_cyberui | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 11371.203 | 11371.203 | 11371.203–11371.203 | 18376.795 | 88512.000 |
| O_cyberui | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 14865.538 | 14865.538 | 14865.538–14865.538 | 17166.300 | 129872.000 |
| O_cyberui | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9178.950 | 9178.950 | 9178.950–9178.950 | 10508.895 | 82064.000 |
| O_cyberui | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9476.637 | 9476.637 | 9476.637–9476.637 | 19693.843 | 86704.000 |
| O_cyberui | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11968.761 | 11968.761 | 11968.761–11968.761 | 15846.547 | 118192.000 |
| A_stock | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8450.609 | 8450.609 | 8450.609–8450.609 | 15018.010 | 82320.000 |
| A_stock | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8555.586 | 8555.586 | 8555.586–8555.586 | 9240.015 | 82320.000 |
| B_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9323.881 | 9323.881 | 9323.881–9323.881 | 10860.695 | 82416.000 |
| B_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9271.243 | 9271.243 | 9271.243–9271.243 | 10212.740 | 82416.000 |
| C_simpleui | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 13719.816 | 13719.816 | 13719.816–13719.816 | 22286.931 | 91264.000 |
| C_simpleui | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14262.638 | 14262.638 | 14262.638–14262.638 | 17261.289 | 93392.000 |
| D_zenos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14771.526 | 14771.526 | 14771.526–14771.526 | 21983.714 | 90896.000 |
| D_zenos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15042.745 | 15042.745 | 15042.745–15042.745 | 16300.817 | 95456.000 |
| E_project_title | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8570.660 | 8570.660 | 8570.660–8570.660 | 15120.570 | 82832.000 |
| E_project_title | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8602.008 | 8602.008 | 8602.008–8602.008 | 9529.631 | 83760.000 |
| F_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9167.991 | 9167.991 | 9167.991–9167.991 | 10138.688 | 84192.000 |
| F_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9277.542 | 9277.542 | 9277.542–9277.542 | 10198.278 | 84192.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14423.085 | 14423.085 | 14423.085–14423.085 | 17261.999 | 90176.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14907.460 | 14907.460 | 14907.460–14907.460 | 17849.361 | 92400.000 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15364.955 | 15364.955 | 15364.955–15364.955 | 23633.135 | 93984.000 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15731.834 | 15731.834 | 15731.834–15731.834 | 16979.529 | 98576.000 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9912.869 | 9912.869 | 9912.869–9912.869 | 13086.589 | 84176.000 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9898.849 | 9898.849 | 9898.849–9898.849 | 10891.867 | 84176.000 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14157.245 | 14157.245 | 14157.245–14157.245 | 15398.495 | 91360.000 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15138.203 | 15138.203 | 15138.203–15138.203 | 17386.470 | 93344.000 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14998.471 | 14998.471 | 14998.471–14998.471 | 18048.212 | 90880.000 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15795.131 | 15795.131 | 15795.131–15795.131 | 18261.318 | 92880.000 |
| L_project_title_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9308.804 | 9308.804 | 9308.804–9308.804 | 9814.789 | 85072.000 |
| L_project_title_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9355.690 | 9355.690 | 9355.690–9355.690 | 10687.060 | 85344.000 |
| N_m1n1mal | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9893.726 | 9893.726 | 9893.726–9893.726 | 11667.147 | 83056.000 |
| N_m1n1mal | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9849.815 | 9849.815 | 9849.815–9849.815 | 10140.589 | 83072.000 |
| O_cyberui | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9188.103 | 9188.103 | 9188.103–9188.103 | 16472.379 | 82832.000 |
| O_cyberui | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9461.941 | 9461.941 | 9461.941–9461.941 | 10299.196 | 82976.000 |

## Data-derived comparisons

- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 19.286 ms vs 19.992 ms (3.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 18.463 ms vs 19.385 ms (4.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.331 ms vs 21.295 ms (23.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 103.198 ms vs 115.915 ms (11.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 19.286 ms vs 19.687 ms (2.0% lower) (UX-level comparison: books/page differs, 10.000 vs 9.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.115 ms vs 18.463 ms (12.7% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 15.514 ms vs 21.295 ms (27.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 16.140 ms vs 115.915 ms (86.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000).
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 15.646 ms vs 19.286 ms (18.9% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.104 ms vs 18.463 ms (12.8% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.115 ms vs 21.295 ms (24.3% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 15.987 ms vs 115.915 ms (86.2% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000).
- `A_stock` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 2000 books): 19.286 ms vs 20.459 ms (5.7% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 15.585 ms vs 18.463 ms (15.6% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 19.177 ms vs 21.295 ms (9.9% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 14.168 ms vs 115.915 ms (87.8% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000).
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 17.934 ms vs 19.286 ms (7.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 2000 books): 18.463 ms vs 18.570 ms (0.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.813 ms vs 21.295 ms (21.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 86.675 ms vs 115.915 ms (25.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 18.683 ms vs 19.687 ms (5.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 2000 books): 16.094 ms vs 16.115 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 15.514 ms vs 16.380 ms (5.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 15.036 ms vs 16.140 ms (6.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_cached_paging` (warm, flat, 2000 books): 14.885 ms vs 15.646 ms (4.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 16.104 ms vs 16.123 ms (0.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 16.115 ms vs 16.142 ms (0.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 50 books): 15.922 ms vs 15.987 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 17.934 ms vs 18.492 ms (3.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 2000 books): 18.338 ms vs 18.570 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_cached_paging` (warm, flat, 50 books): 16.152 ms vs 16.813 ms (3.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_sequential_paging` (warm, flat, 50 books): 84.460 ms vs 86.675 ms (2.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 2000 books): 18.114 ms vs 19.687 ms (8.0% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.115 ms vs 16.162 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 15.514 ms vs 16.957 ms (8.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 50 books): 16.048 ms vs 16.140 ms (0.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 18.114 ms vs 20.190 ms (10.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.095 ms vs 16.162 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 16.754 ms vs 16.957 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 50 books): 15.987 ms vs 16.048 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 2000 books): 20.029 ms vs 20.459 ms (2.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_sequential_paging` (warm, flat, 2000 books): 15.439 ms vs 15.585 ms (0.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 16.555 ms vs 19.177 ms (13.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 50 books): 14.168 ms vs 14.877 ms (4.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
