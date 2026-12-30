# KOReader UI Benchmark Report

> LOCAL EMULATOR FACTS ONLY. No physical-Kindle latency multiplier is applied.

Scope: `phase1`

Versions lock SHA-256: `968e960ad97765727b269df551a38c8fd06bcf9cb9c033effba3627227e6be82`
Reader flash setting: `unset`

Aggregated rows: 1588; PASS=1466; FAILED=0; UNSUPPORTED=122; DEPRECATED=0.

## Default UI paging

| Stack | Mode | Dataset | Books | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| A_stock | warm | flat | 2000 | 10 | 201.000 | 1/1 | 30/30 | 23.007 | 57.922 | 12.210 | 61.649 | 26.229 | 64.233 | 11.618 | 68.414 |
| A_stock | warm | flat | 50 | 10 | 6.000 | 1/1 | 5/30 | 215.754 | 226.331 | 82.449 | 233.378 | 20.094 | 39.730 | 10.484 | 61.038 |
| A_stock | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| A_stock | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| B_bookshelf | warm | flat | 2000 | 10 | 201.000 | 1/1 | 30/30 | 23.427 | 62.281 | 16.342 | 74.809 | 24.407 | 70.594 | 13.108 | 80.299 |
| B_bookshelf | warm | flat | 50 | 10 | 6.000 | 1/1 | 5/30 | 30.491 | 99.688 | 11.403 | 104.112 | 23.133 | 36.402 | 13.368 | 47.710 |
| B_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| B_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| C_simpleui | warm | flat | 2000 | 9 | 223.000 | 1/1 | 30/30 | 16.043 | 30.723 | 5.648 | 34.464 | 12.787 | 32.327 | 7.347 | 33.142 |
| C_simpleui | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 12.326 | 24.520 | 9.163 | 27.057 | 17.264 | 31.373 | 13.912 | 32.748 |
| C_simpleui | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| C_simpleui | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| D_zenos | warm | flat | 2000 | 5 | 400.000 | 1/1 | 30/30 | 16.108 | 28.369 | 7.350 | 29.471 | 15.242 | 29.130 | 6.616 | 29.834 |
| D_zenos | warm | flat | 50 | 5 | 10.000 | 1/1 | 9/30 | 15.120 | 18.716 | 8.005 | 29.138 | 14.477 | 29.605 | 6.675 | 30.295 |
| D_zenos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| D_zenos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| E_project_title | warm | flat | 2000 | 7 | 286.000 | 1/1 | 30/30 | 16.335 | 27.610 | 13.105 | 29.078 | 22.140 | 27.744 | 9.848 | 35.593 |
| E_project_title | warm | flat | 50 | 7 | 8.000 | 1/1 | 7/30 | 16.232 | 23.015 | 11.228 | 24.217 | 21.340 | 29.521 | 10.012 | 32.870 |
| E_project_title | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| E_project_title | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| F_vos | warm | flat | 2000 | 10 | 200.000 | 1/1 | 30/30 | 20.129 | 41.208 | 11.125 | 44.793 | 19.972 | 39.226 | 10.392 | 45.905 |
| F_vos | warm | flat | 50 | 10 | 5.000 | 1/1 | 4/30 | 55.256 | 129.752 | 20.111 | 150.098 | 16.213 | 33.372 | 13.049 | 49.370 |
| F_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| F_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| G_simpleui_bookshelf | warm | flat | 2000 | 9 | 223.000 | 1/1 | 30/30 | 15.050 | 30.189 | 8.550 | 35.482 | 17.471 | 32.856 | 14.037 | 35.902 |
| G_simpleui_bookshelf | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 13.874 | 25.376 | 10.476 | 28.140 | 17.407 | 30.952 | 13.431 | 33.752 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| G_simpleui_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| H_zenos_bookshelf | warm | flat | 2000 | 5 | 400.000 | 1/1 | 30/30 | 16.061 | 30.419 | 4.663 | 31.828 | 13.979 | 30.788 | 6.230 | 32.137 |
| H_zenos_bookshelf | warm | flat | 50 | 5 | 10.000 | 1/1 | 9/30 | 13.423 | 18.525 | 6.799 | 28.119 | 15.777 | 28.387 | 7.241 | 29.665 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| H_zenos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| I_vos_bookshelf | warm | flat | 2000 | 10 | 200.000 | 1/1 | 30/30 | 20.847 | 39.744 | 12.954 | 41.629 | 20.441 | 40.287 | 13.204 | 48.963 |
| I_vos_bookshelf | warm | flat | 50 | 10 | 5.000 | 1/1 | 4/30 | 57.445 | 133.509 | 15.853 | 157.269 | 16.075 | 27.577 | 10.115 | 31.422 |
| I_vos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| I_vos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| J_simpleui_vos | warm | flat | 2000 | 9 | 222.000 | 1/1 | 30/30 | 16.101 | 49.369 | 4.793 | 66.099 | 15.174 | 44.688 | 7.384 | 46.576 |
| J_simpleui_vos | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 14.062 | 26.700 | 11.006 | 32.214 | 16.991 | 31.753 | 14.599 | 35.654 |
| J_simpleui_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| J_simpleui_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | 9 | 222.000 | 1/1 | 30/30 | 16.015 | 38.812 | 8.536 | 49.456 | 20.600 | 42.020 | 14.800 | 51.824 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | 9 | 6.000 | 1/1 | 5/30 | 11.941 | 27.420 | 10.388 | 30.962 | 16.294 | 29.703 | 13.035 | 31.342 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| L_project_title_vos | warm | flat | 2000 | 7 | 286.000 | 1/1 | 30/30 | 18.433 | 31.433 | 14.211 | 36.239 | 22.501 | 30.535 | 10.509 | 37.890 |
| L_project_title_vos | warm | flat | 50 | 7 | 8.000 | 1/1 | 7/30 | 15.392 | 20.169 | 10.659 | 25.579 | 21.086 | 30.370 | 9.568 | 34.362 |
| L_project_title_vos | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| L_project_title_vos | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| N_m1n1mal | warm | flat | 2000 | 6 | 334.000 | 1/1 | 30/30 | 16.090 | 16.164 | 5.764 | 16.315 | 16.115 | 16.175 | 13.286 | 18.898 |
| N_m1n1mal | warm | flat | 50 | 6 | 9.000 | 1/1 | 8/30 | 16.062 | 16.178 | 7.553 | 16.231 | 16.108 | 16.159 | 16.012 | 16.670 |
| N_m1n1mal | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| N_m1n1mal | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| O_cyberui | warm | flat | 2000 | 8 | 250.000 | 1/1 | 30/30 | 16.102 | 16.148 | 15.998 | 16.640 | 16.096 | 16.235 | 8.783 | 23.473 |
| O_cyberui | warm | flat | 50 | 8 | 7.000 | 1/1 | 6/30 | 16.116 | 16.416 | 16.071 | 16.692 | 16.101 | 16.140 | 16.012 | 16.655 |
| O_cyberui | warm | hierarchical | 2000 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |
| O_cyberui | warm | hierarchical | 50 | — | — | 1/1 | 0/0 | — | — | — | — | — | — | — | — |

## Bookshelf paging

| Stack | Mode | Dataset | Books | Animation | Books/page (median, min–max) | Total pages | Runs (seq/cac) | Samples (seq/cac) | Sequential median ms | p90 ms | Min ms | Max ms | Cached median ms | p90 ms | Min ms | Max ms |
|:--|:--|:--|--:|:--|:--|--:|:--:|:--:|--:|--:|--:|--:|--:|--:|--:|--:|
| B_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 133.377 | 152.115 | 128.423 | 167.492 | 132.638 | 132.799 | 130.545 | 133.767 |
| B_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 26.841 | 55.433 | 21.333 | 82.738 | 18.681 | 27.706 | 12.299 | 39.521 |
| B_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 142.397 | 157.494 | 129.664 | 166.354 | 132.675 | 137.253 | 127.743 | 192.686 |
| B_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 38.017 | 43.570 | 23.336 | 45.924 | 16.424 | 27.906 | 13.697 | 34.500 |
| B_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 132.804 | 150.257 | 131.118 | 161.427 | 132.583 | 133.393 | 128.802 | 137.027 |
| B_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 46.718 | 55.505 | 22.954 | 56.444 | 16.085 | 16.339 | 13.187 | 19.557 |
| B_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.784 | 178.512 | 132.499 | 223.357 | 132.683 | 137.513 | 128.328 | 145.475 |
| B_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 38.255 | 57.597 | 29.593 | 60.861 | 16.505 | 27.343 | 11.384 | 30.250 |
| G_simpleui_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 132.762 | 136.072 | 124.069 | 312.990 | 132.666 | 133.504 | 127.580 | 136.378 |
| G_simpleui_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.113 | 18.802 | 9.737 | 23.489 | 16.040 | 16.867 | 13.042 | 20.703 |
| G_simpleui_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.737 | 134.938 | 132.173 | 136.813 | 132.677 | 139.096 | 112.715 | 167.526 |
| G_simpleui_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 15.819 | 22.081 | 9.042 | 24.160 | 16.049 | 16.320 | 7.058 | 18.008 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 132.785 | 152.068 | 131.439 | 171.542 | 132.597 | 132.961 | 127.768 | 139.708 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 25.735 | 36.369 | 15.974 | 50.715 | 16.099 | 16.894 | 6.997 | 21.616 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.541 | 132.743 | 131.752 | 132.776 | 132.656 | 134.098 | 107.965 | 174.099 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 16.022 | 16.386 | 11.291 | 16.633 | 16.055 | 16.508 | 9.006 | 22.770 |
| H_zenos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 133.986 | 151.382 | 130.882 | 172.780 | 132.214 | 138.250 | 122.254 | 148.154 |
| H_zenos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 26.547 | 35.318 | 21.664 | 42.877 | 15.930 | 16.228 | 14.479 | 18.195 |
| H_zenos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.648 | 136.286 | 127.139 | 138.363 | 132.510 | 134.614 | 126.129 | 138.905 |
| H_zenos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 17.703 | 21.726 | 16.394 | 24.199 | 16.094 | 16.342 | 13.900 | 18.236 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 133.456 | 141.488 | 129.537 | 147.278 | 132.448 | 137.064 | 118.173 | 151.018 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 16.197 | 20.610 | 9.370 | 34.034 | 15.888 | 16.190 | 13.519 | 18.450 |
| H_zenos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.262 | 140.698 | 118.419 | 141.958 | 132.192 | 135.278 | 124.018 | 138.311 |
| H_zenos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 18.717 | 31.045 | 6.500 | 31.722 | 15.908 | 16.275 | 13.998 | 17.926 |
| I_vos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 154.931 | 169.374 | 132.118 | 199.899 | 133.240 | 147.794 | 129.275 | 161.835 |
| I_vos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 47.596 | 67.119 | 36.773 | 116.905 | 17.823 | 20.203 | 15.346 | 30.046 |
| I_vos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.646 | 143.094 | 131.572 | 147.346 | 132.103 | 134.006 | 127.858 | 137.268 |
| I_vos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 33.080 | 58.381 | 21.491 | 64.110 | 15.567 | 18.565 | 10.548 | 35.763 |
| I_vos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 132.796 | 151.370 | 125.488 | 169.911 | 132.581 | 133.531 | 129.368 | 134.609 |
| I_vos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 31.005 | 46.885 | 12.519 | 58.529 | 16.108 | 16.268 | 7.644 | 18.645 |
| I_vos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.738 | 137.673 | 132.257 | 142.551 | 132.659 | 135.781 | 128.188 | 145.583 |
| I_vos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 34.919 | 45.148 | 24.749 | 50.659 | 16.154 | 25.782 | 13.593 | 30.704 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 132.637 | 148.041 | 128.364 | 182.649 | 132.522 | 134.141 | 125.656 | 138.641 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 24.418 | 30.165 | 9.699 | 41.742 | 16.040 | 16.230 | 5.922 | 18.378 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 132.618 | 141.257 | 123.918 | 145.508 | 132.560 | 134.243 | 118.455 | 179.186 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 16.156 | 22.636 | 13.506 | 24.899 | 16.086 | 17.225 | 5.228 | 17.911 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | on | 8 | 250.000 | 1/1 | 30/30 | 132.627 | 150.208 | 124.894 | 189.509 | 132.529 | 134.043 | 129.497 | 142.389 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | off | 8 | 250.000 | 1/1 | 30/30 | 20.771 | 30.634 | 12.633 | 34.302 | 15.921 | 16.672 | 12.670 | 22.121 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | on | 8 | 7.000 | 1/1 | 6/30 | 148.486 | 149.550 | 132.831 | 149.580 | 132.606 | 134.213 | 121.034 | 141.796 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | off | 8 | 7.000 | 1/1 | 6/30 | 24.015 | 36.296 | 13.001 | 46.782 | 16.060 | 16.653 | 12.450 | 21.501 |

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

- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 24.407 ms vs 26.229 ms (6.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 23.007 ms vs 23.427 ms (1.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 20.094 ms vs 23.133 ms (13.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 30.491 ms vs 215.754 ms (85.9% lower).
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 12.787 ms vs 26.229 ms (51.2% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.043 ms vs 23.007 ms (30.3% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 17.264 ms vs 20.094 ms (14.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 12.326 ms vs 215.754 ms (94.3% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000).
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 15.242 ms vs 26.229 ms (41.9% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.108 ms vs 23.007 ms (30.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 14.477 ms vs 20.094 ms (28.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 15.120 ms vs 215.754 ms (93.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000).
- `E_project_title` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 22.140 ms vs 26.229 ms (15.6% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.335 ms vs 23.007 ms (29.0% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 20.094 ms vs 21.340 ms (5.8% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 16.232 ms vs 215.754 ms (92.5% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000).
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 19.972 ms vs 26.229 ms (23.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 20.129 ms vs 23.007 ms (12.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.213 ms vs 20.094 ms (19.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 55.256 ms vs 215.754 ms (74.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 12.787 ms vs 17.471 ms (26.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 2000 books): 15.050 ms vs 16.043 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 17.264 ms vs 17.407 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 12.326 ms vs 13.874 ms (11.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_cached_paging` (warm, flat, 2000 books): 13.979 ms vs 15.242 ms (8.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 2000 books): 16.061 ms vs 16.108 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 14.477 ms vs 15.777 ms (8.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 50 books): 13.423 ms vs 15.120 ms (11.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 19.972 ms vs 20.441 ms (2.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 20.129 ms vs 20.847 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_cached_paging` (warm, flat, 50 books): 16.075 ms vs 16.213 ms (0.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 55.256 ms vs 57.445 ms (3.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 2000 books): 12.787 ms vs 15.174 ms (15.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.043 ms vs 16.101 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 50 books): 16.991 ms vs 17.264 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 50 books): 12.326 ms vs 14.062 ms (12.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 15.174 ms vs 20.600 ms (26.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.015 ms vs 16.101 ms (0.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 16.294 ms vs 16.991 ms (4.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 50 books): 11.941 ms vs 14.062 ms (15.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_cached_paging` (warm, flat, 2000 books): 22.140 ms vs 22.501 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.335 ms vs 18.433 ms (11.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 21.086 ms vs 21.340 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_sequential_paging` (warm, flat, 50 books): 15.392 ms vs 16.232 ms (5.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## All Scenario Results

| Stack | Mode | Dataset | Books | Scenario | Status | n | Median ms | p10 ms | p90 ms | Min–max ms |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|
| A_stock | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 9.726 | 9.301 | 10.128 | 9.195–10.229 |
| A_stock | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 9.202 | 8.124 | 14.575 | 7.854–15.918 |
| A_stock | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.357 | 7.199 | 9.206 | 6.910–9.418 |
| A_stock | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 11.644 | 10.202 | 15.159 | 9.842–16.038 |
| A_stock | warm | flat | 2000 | change_sort_mode | PASS | 10 | 98.224 | 86.091 | 138.718 | 79.066–148.991 |
| A_stock | warm | flat | 2000 | close_book | PASS | 10 | 57.404 | 54.316 | 58.641 | 51.934–58.897 |
| A_stock | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.643 | 16.633 | 16.663 | 16.620–16.707 |
| A_stock | warm | flat | 2000 | home_to_library | PASS | 10 | 91.255 | 57.486 | 186.720 | 51.812–216.749 |
| A_stock | warm | flat | 2000 | library_cached_paging | PASS | 30 | 26.229 | 15.206 | 64.233 | 11.618–68.414 |
| A_stock | warm | flat | 2000 | library_first_render | PASS | 10 | 46.175 | 43.831 | 85.361 | 43.612–99.435 |
| A_stock | warm | flat | 2000 | library_folder_back | PASS | 10 | 42.930 | 41.550 | 73.334 | 40.701–77.064 |
| A_stock | warm | flat | 2000 | library_folder_enter | PASS | 10 | 5.449 | 4.478 | 14.635 | 4.411–32.275 |
| A_stock | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 23.007 | 17.751 | 57.922 | 12.210–61.649 |
| A_stock | warm | flat | 2000 | open_book | PASS | 10 | 62.111 | 60.540 | 88.527 | 57.716–102.104 |
| A_stock | warm | flat | 2000 | open_book_minimal | PASS | 10 | 90.952 | 63.896 | 95.280 | 63.632–99.054 |
| A_stock | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.656 | 15.780 | 16.679 | 8.512–16.681 |
| A_stock | warm | flat | 2000 | repeated_nav | PASS | 2 | 307.055 | 306.621 | 307.490 | 306.512–307.599 |
| A_stock | warm | flat | 50 | change_sort_mode | PASS | 10 | 37.586 | 28.329 | 70.062 | 27.010–71.037 |
| A_stock | warm | flat | 50 | close_book | PASS | 10 | 26.292 | 22.210 | 28.925 | 21.683–40.684 |
| A_stock | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.654 | 16.628 | 16.682 | 16.620–16.685 |
| A_stock | warm | flat | 50 | home_to_library | PASS | 10 | 23.983 | 21.901 | 36.225 | 21.409–38.602 |
| A_stock | warm | flat | 50 | library_cached_paging | PASS | 30 | 20.094 | 14.503 | 39.730 | 10.484–61.038 |
| A_stock | warm | flat | 50 | library_first_render | PASS | 10 | 24.608 | 22.786 | 43.897 | 22.063–52.100 |
| A_stock | warm | flat | 50 | library_folder_back | PASS | 10 | 17.498 | 15.970 | 21.482 | 14.900–36.898 |
| A_stock | warm | flat | 50 | library_folder_enter | PASS | 10 | 5.614 | 4.467 | 15.517 | 4.444–15.725 |
| A_stock | warm | flat | 50 | library_sequential_paging | PASS | 5 | 215.754 | 102.462 | 226.331 | 82.449–233.378 |
| A_stock | warm | flat | 50 | open_book | PASS | 10 | 61.681 | 57.059 | 66.876 | 55.195–67.098 |
| A_stock | warm | flat | 50 | open_book_minimal | PASS | 10 | 62.650 | 42.367 | 72.388 | 38.844–76.051 |
| A_stock | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.657 | 16.038 | 18.280 | 10.706–32.566 |
| A_stock | warm | flat | 50 | repeated_nav | PASS | 2 | 220.146 | 210.128 | 230.164 | 207.623–232.669 |
| A_stock | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.111 | 9.176 | 23.002 | 8.815–23.352 |
| A_stock | warm | hierarchical | 2000 | close_book | PASS | 10 | 24.709 | 22.463 | 33.058 | 21.405–33.507 |
| A_stock | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.662 | 16.622 | 16.695 | 16.609–16.723 |
| A_stock | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.021 | 9.755 | 23.686 | 9.725–24.153 |
| A_stock | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.066 | 9.889 | 22.554 | 9.787–22.716 |
| A_stock | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 13.363 | 11.608 | 17.219 | 8.512–22.138 |
| A_stock | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.919 | 11.302 | 25.855 | 9.318–25.973 |
| A_stock | warm | hierarchical | 2000 | open_book | PASS | 10 | 40.500 | 34.937 | 47.569 | 34.162–48.164 |
| A_stock | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 38.519 | 37.009 | 46.579 | 34.593–51.967 |
| A_stock | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.657 | 6.859 | 16.685 | 6.422–16.689 |
| A_stock | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.088 | 9.319 | 22.898 | 8.934–23.371 |
| A_stock | warm | hierarchical | 50 | close_book | PASS | 10 | 19.171 | 18.939 | 23.719 | 18.199–36.117 |
| A_stock | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.652 | 16.635 | 16.683 | 16.631–16.700 |
| A_stock | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.047 | 9.493 | 22.979 | 8.430–23.888 |
| A_stock | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.084 | 10.092 | 22.163 | 9.868–22.283 |
| A_stock | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 15.031 | 9.526 | 17.281 | 9.014–23.032 |
| A_stock | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.527 | 12.852 | 25.180 | 12.682–25.562 |
| A_stock | warm | hierarchical | 50 | open_book | PASS | 10 | 42.716 | 35.270 | 51.190 | 32.863–52.422 |
| A_stock | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 46.171 | 38.648 | 48.239 | 30.832–49.234 |
| A_stock | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.649 | 8.711 | 16.671 | 8.709–16.676 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 9.904 | 9.439 | 10.872 | 9.323–11.114 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 9.855 | 8.693 | 11.525 | 8.402–11.943 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 8.750 | 8.609 | 10.568 | 8.574–11.023 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 8.827 | 8.179 | 14.615 | 8.017–16.062 |
| B_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 132.638 | 132.423 | 132.799 | 130.545–133.767 |
| B_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 18.681 | 16.436 | 27.706 | 12.299–39.521 |
| B_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 34.057 | 30.636 | 80.592 | 28.731–134.620 |
| B_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 133.377 | 132.386 | 152.115 | 128.423–167.492 |
| B_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 26.841 | 23.289 | 55.433 | 21.333–82.738 |
| B_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 93.707 | 89.269 | 148.501 | 87.533–149.099 |
| B_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 56.416 | 55.626 | 60.450 | 55.298–60.522 |
| B_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 8.343 | 7.683 | 15.029 | 6.909–15.276 |
| B_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.648 | 16.618 | 16.669 | 16.604–16.687 |
| B_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 74.707 | 46.639 | 171.826 | 45.916–266.728 |
| B_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 24.407 | 13.927 | 70.594 | 13.108–80.299 |
| B_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 49.599 | 44.233 | 143.508 | 43.945–144.339 |
| B_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 43.984 | 43.111 | 77.086 | 41.011–78.054 |
| B_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 7.329 | 5.524 | 37.777 | 4.369–38.741 |
| B_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 23.427 | 19.169 | 62.281 | 16.342–74.809 |
| B_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 180.585 | 133.495 | 363.124 | 128.813–410.048 |
| B_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 142.795 | 118.168 | 168.773 | 113.637–185.736 |
| B_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 32.838 | 31.294 | 34.780 | 30.670–37.730 |
| B_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.662 | 16.625 | 16.682 | 16.571–16.682 |
| B_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 446.870 | 431.626 | 462.114 | 427.815–465.925 |
| B_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 132.675 | 130.154 | 137.253 | 127.743–192.686 |
| B_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.424 | 14.788 | 27.906 | 13.697–34.500 |
| B_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 32.487 | 27.776 | 58.119 | 27.493–59.390 |
| B_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 142.397 | 131.918 | 157.494 | 129.664–166.354 |
| B_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 38.017 | 25.433 | 43.570 | 23.336–45.924 |
| B_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 39.734 | 26.303 | 54.460 | 24.704–56.252 |
| B_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 27.775 | 26.514 | 28.661 | 26.348–30.265 |
| B_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 8.910 | 7.387 | 12.165 | 6.863–13.242 |
| B_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.645 | 16.624 | 16.692 | 16.602–16.694 |
| B_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 26.583 | 22.701 | 49.345 | 22.580–53.998 |
| B_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 23.133 | 16.748 | 36.402 | 13.368–47.710 |
| B_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 62.022 | 27.414 | 185.879 | 25.978–215.489 |
| B_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 17.699 | 16.637 | 29.863 | 15.974–30.344 |
| B_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 11.811 | 4.496 | 16.820 | 4.308–30.154 |
| B_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 30.491 | 17.807 | 99.688 | 11.403–104.112 |
| B_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 64.228 | 54.702 | 82.783 | 52.484–85.246 |
| B_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 67.629 | 58.148 | 73.722 | 51.956–75.064 |
| B_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 28.913 | 26.603 | 29.522 | 24.647–30.983 |
| B_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.630 | 16.610 | 16.690 | 16.561–16.741 |
| B_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 272.874 | 237.627 | 308.121 | 228.815–316.933 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 132.583 | 131.164 | 133.393 | 128.802–137.027 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.085 | 15.902 | 16.339 | 13.187–19.557 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 33.606 | 29.296 | 57.168 | 29.256–79.820 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 132.804 | 132.055 | 150.257 | 131.118–161.427 |
| B_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 46.718 | 40.584 | 55.505 | 22.954–56.444 |
| B_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.069 | 8.628 | 23.509 | 7.966–24.461 |
| B_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 24.903 | 22.599 | 26.215 | 22.466–26.217 |
| B_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 13.930 | 11.066 | 16.252 | 9.684–16.273 |
| B_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.664 | 16.637 | 16.693 | 16.631–16.706 |
| B_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.072 | 9.226 | 23.294 | 9.092–24.298 |
| B_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.082 | 9.627 | 23.113 | 9.398–23.458 |
| B_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 14.872 | 10.770 | 17.339 | 8.464–23.658 |
| B_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.726 | 9.460 | 27.803 | 7.610–28.291 |
| B_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 65.261 | 54.440 | 87.158 | 54.019–94.725 |
| B_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 61.330 | 51.899 | 67.484 | 45.923–67.856 |
| B_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 30.865 | 28.632 | 33.561 | 27.419–35.232 |
| B_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.662 | 16.620 | 16.678 | 16.582–16.683 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 132.683 | 132.241 | 137.513 | 128.328–145.475 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.505 | 14.366 | 27.343 | 11.384–30.250 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 21.696 | 20.683 | 40.047 | 20.075–44.990 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 132.784 | 132.505 | 178.512 | 132.499–223.357 |
| B_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 38.255 | 30.157 | 57.597 | 29.593–60.861 |
| B_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.085 | 8.952 | 23.541 | 8.604–23.603 |
| B_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 20.614 | 19.990 | 29.110 | 18.815–61.300 |
| B_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 13.168 | 8.505 | 15.890 | 7.475–15.926 |
| B_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.671 | 16.636 | 16.687 | 16.631–16.693 |
| B_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.024 | 8.977 | 23.585 | 8.437–24.733 |
| B_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.048 | 9.048 | 23.084 | 8.828–23.547 |
| B_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 15.079 | 9.278 | 17.380 | 7.861–23.841 |
| B_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.173 | 12.619 | 26.401 | 12.189–26.537 |
| B_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 76.155 | 66.384 | 83.956 | 55.260–86.559 |
| B_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 45.991 | 38.785 | 52.915 | 35.444–55.778 |
| B_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 21.455 | 19.247 | 23.538 | 18.181–25.786 |
| B_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.663 | 16.630 | 16.686 | 16.629–16.691 |
| C_simpleui | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 15.117 | 14.195 | 16.390 | 13.964–16.708 |
| C_simpleui | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 40.710 | 38.283 | 42.836 | 37.676–43.367 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 29.356 | 29.148 | 32.984 | 29.096–33.891 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 35.813 | 35.048 | 36.734 | 34.857–36.964 |
| C_simpleui | warm | flat | 2000 | change_sort_mode | PASS | 10 | 70.097 | 66.268 | 97.982 | 62.806–102.675 |
| C_simpleui | warm | flat | 2000 | close_book | PASS | 10 | 21.936 | 20.518 | 23.308 | 20.277–23.348 |
| C_simpleui | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.663 | 16.611 | 16.710 | 16.529–16.711 |
| C_simpleui | warm | flat | 2000 | home_to_library | PASS | 10 | 16.669 | 15.946 | 34.501 | 11.180–34.720 |
| C_simpleui | warm | flat | 2000 | library_cached_paging | PASS | 30 | 12.787 | 8.232 | 32.327 | 7.347–33.142 |
| C_simpleui | warm | flat | 2000 | library_first_render | PASS | 10 | 68.541 | 61.254 | 91.174 | 61.121–92.251 |
| C_simpleui | warm | flat | 2000 | library_folder_back | PASS | 10 | 43.701 | 39.273 | 60.987 | 38.583–61.064 |
| C_simpleui | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.965 | 5.475 | 12.813 | 4.513–15.144 |
| C_simpleui | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.043 | 7.099 | 30.723 | 5.648–34.464 |
| C_simpleui | warm | flat | 2000 | open_book | PASS | 10 | 62.412 | 60.106 | 72.270 | 58.328–73.895 |
| C_simpleui | warm | flat | 2000 | open_book_minimal | PASS | 10 | 62.974 | 61.011 | 66.576 | 59.464–72.221 |
| C_simpleui | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.661 | 15.381 | 19.380 | 4.572–42.904 |
| C_simpleui | warm | flat | 2000 | repeated_nav | PASS | 2 | 219.487 | 205.538 | 233.436 | 202.051–236.923 |
| C_simpleui | warm | flat | 2000 | start_to_home | PASS | 10 | 16.668 | 10.272 | 16.683 | 6.025–16.687 |
| C_simpleui | warm | flat | 50 | change_sort_mode | PASS | 10 | 22.660 | 16.887 | 35.547 | 15.515–37.078 |
| C_simpleui | warm | flat | 50 | close_book | PASS | 10 | 36.335 | 18.711 | 48.307 | 18.615–49.879 |
| C_simpleui | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.660 | 16.563 | 16.722 | 16.557–16.917 |
| C_simpleui | warm | flat | 50 | home_to_library | PASS | 10 | 18.240 | 16.602 | 31.906 | 16.595–33.730 |
| C_simpleui | warm | flat | 50 | library_cached_paging | PASS | 30 | 17.264 | 16.111 | 31.373 | 13.912–32.748 |
| C_simpleui | warm | flat | 50 | library_first_render | PASS | 10 | 46.608 | 43.404 | 56.778 | 42.103–62.200 |
| C_simpleui | warm | flat | 50 | library_folder_back | PASS | 10 | 16.700 | 12.586 | 30.502 | 12.532–31.021 |
| C_simpleui | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.648 | 6.220 | 20.134 | 5.254–29.761 |
| C_simpleui | warm | flat | 50 | library_sequential_paging | PASS | 5 | 12.326 | 10.033 | 24.520 | 9.163–27.057 |
| C_simpleui | warm | flat | 50 | open_book | PASS | 10 | 61.068 | 56.889 | 64.130 | 55.201–68.951 |
| C_simpleui | warm | flat | 50 | open_book_minimal | PASS | 10 | 58.102 | 43.890 | 63.321 | 41.267–65.063 |
| C_simpleui | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.651 | 12.718 | 18.184 | 11.712–31.331 |
| C_simpleui | warm | flat | 50 | repeated_nav | PASS | 2 | 167.392 | 166.910 | 167.874 | 166.789–167.995 |
| C_simpleui | warm | flat | 50 | start_to_home | PASS | 10 | 14.514 | 8.162 | 16.240 | 7.173–16.411 |
| C_simpleui | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 26.589 | 22.780 | 40.385 | 22.297–46.648 |
| C_simpleui | warm | hierarchical | 2000 | close_book | PASS | 10 | 46.675 | 21.821 | 48.841 | 21.491–48.934 |
| C_simpleui | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.653 | 16.616 | 16.687 | 16.590–16.696 |
| C_simpleui | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.670 | 15.520 | 31.246 | 14.622–31.559 |
| C_simpleui | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 38.151 | 34.124 | 49.951 | 32.971–52.268 |
| C_simpleui | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.422 | 14.980 | 28.845 | 13.519–29.781 |
| C_simpleui | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.431 | 12.857 | 22.826 | 12.158–30.607 |
| C_simpleui | warm | hierarchical | 2000 | open_book | PASS | 10 | 60.157 | 58.845 | 61.183 | 58.724–61.557 |
| C_simpleui | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 60.061 | 47.077 | 61.273 | 42.504–62.112 |
| C_simpleui | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.627 | 14.882 | 16.667 | 6.156–16.703 |
| C_simpleui | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.352 | 8.368 | 16.652 | 7.811–16.666 |
| C_simpleui | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 25.880 | 20.539 | 40.632 | 20.372–46.989 |
| C_simpleui | warm | hierarchical | 50 | close_book | PASS | 10 | 24.270 | 21.417 | 49.064 | 20.793–49.229 |
| C_simpleui | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.681 | 16.625 | 16.707 | 16.614–16.712 |
| C_simpleui | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.693 | 16.204 | 31.241 | 13.540–32.091 |
| C_simpleui | warm | hierarchical | 50 | library_first_render | PASS | 10 | 40.603 | 35.668 | 54.169 | 33.111–54.801 |
| C_simpleui | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 15.929 | 13.554 | 30.276 | 13.111–30.556 |
| C_simpleui | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 11.267 | 7.398 | 19.067 | 5.797–28.079 |
| C_simpleui | warm | hierarchical | 50 | open_book | PASS | 10 | 44.967 | 36.076 | 54.480 | 35.185–55.470 |
| C_simpleui | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 45.829 | 36.340 | 48.365 | 34.444–49.045 |
| C_simpleui | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.666 | 12.620 | 18.096 | 11.687–30.598 |
| C_simpleui | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.562 | 8.361 | 16.668 | 7.945–16.689 |
| D_zenos | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 16.535 | 14.944 | 17.424 | 14.546–17.646 |
| D_zenos | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 13.157 | 12.852 | 15.047 | 12.776–15.520 |
| D_zenos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 17.300 | 14.894 | 17.627 | 14.292–17.709 |
| D_zenos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 11.896 | 11.319 | 13.752 | 11.175–14.216 |
| D_zenos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 41.304 | 39.826 | 57.218 | 39.234–62.773 |
| D_zenos | warm | flat | 2000 | close_book | PASS | 10 | 22.569 | 19.866 | 25.804 | 19.771–26.742 |
| D_zenos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.897 | 16.830 | 17.059 | 16.824–17.180 |
| D_zenos | warm | flat | 2000 | home_to_library | PASS | 10 | 16.715 | 16.689 | 16.806 | 16.627–16.956 |
| D_zenos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 15.242 | 8.716 | 29.130 | 6.616–29.834 |
| D_zenos | warm | flat | 2000 | library_first_render | PASS | 10 | 18.698 | 17.259 | 21.433 | 16.114–25.784 |
| D_zenos | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.888 | 14.541 | 30.038 | 14.005–30.812 |
| D_zenos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 15.841 | 4.840 | 30.440 | 4.449–30.605 |
| D_zenos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.108 | 7.697 | 28.369 | 7.350–29.471 |
| D_zenos | warm | flat | 2000 | open_book | PASS | 10 | 69.760 | 59.396 | 75.256 | 38.064–75.808 |
| D_zenos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 68.679 | 43.185 | 70.613 | 40.948–72.263 |
| D_zenos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.285 | 12.750 | 16.362 | 2.842–16.436 |
| D_zenos | warm | flat | 2000 | repeated_nav | PASS | 2 | 190.476 | 180.588 | 200.363 | 178.116–202.835 |
| D_zenos | warm | flat | 2000 | start_to_home | PASS | 10 | 16.589 | 16.339 | 16.640 | 14.694–16.649 |
| D_zenos | warm | flat | 50 | change_sort_mode | PASS | 10 | 14.428 | 12.800 | 28.701 | 11.766–28.946 |
| D_zenos | warm | flat | 50 | close_book | PASS | 10 | 38.453 | 19.021 | 44.095 | 18.171–47.284 |
| D_zenos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.904 | 16.856 | 16.973 | 16.829–17.033 |
| D_zenos | warm | flat | 50 | home_to_library | PASS | 10 | 16.724 | 16.701 | 16.755 | 16.653–16.765 |
| D_zenos | warm | flat | 50 | library_cached_paging | PASS | 30 | 14.477 | 8.083 | 29.605 | 6.675–30.295 |
| D_zenos | warm | flat | 50 | library_first_render | PASS | 10 | 17.593 | 16.640 | 21.962 | 15.117–22.839 |
| D_zenos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.867 | 15.012 | 30.064 | 13.541–30.278 |
| D_zenos | warm | flat | 50 | library_folder_enter | PASS | 10 | 13.598 | 5.478 | 29.378 | 3.817–30.169 |
| D_zenos | warm | flat | 50 | library_sequential_paging | PASS | 9 | 15.120 | 8.371 | 18.716 | 8.005–29.138 |
| D_zenos | warm | flat | 50 | open_book | PASS | 10 | 67.406 | 43.002 | 78.574 | 38.645–78.854 |
| D_zenos | warm | flat | 50 | open_book_minimal | PASS | 10 | 60.683 | 35.292 | 67.510 | 34.488–73.169 |
| D_zenos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.370 | 12.886 | 18.226 | 4.513–33.917 |
| D_zenos | warm | flat | 50 | repeated_nav | PASS | 2 | 186.480 | 178.315 | 194.644 | 176.274–196.685 |
| D_zenos | warm | flat | 50 | start_to_home | PASS | 10 | 16.578 | 16.334 | 16.598 | 14.821–16.601 |
| D_zenos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 14.864 | 10.293 | 27.941 | 9.622–28.126 |
| D_zenos | warm | hierarchical | 2000 | close_book | PASS | 10 | 40.985 | 37.504 | 48.541 | 26.383–48.949 |
| D_zenos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.913 | 16.824 | 17.130 | 16.736–17.206 |
| D_zenos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.703 | 16.643 | 16.737 | 16.585–16.747 |
| D_zenos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.163 | 16.101 | 16.211 | 15.949–16.260 |
| D_zenos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.496 | 9.706 | 27.775 | 8.711–28.191 |
| D_zenos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.950 | 11.041 | 18.230 | 9.437–28.583 |
| D_zenos | warm | hierarchical | 2000 | open_book | PASS | 10 | 60.746 | 56.224 | 65.190 | 55.405–69.291 |
| D_zenos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 58.347 | 51.396 | 63.839 | 49.399–66.266 |
| D_zenos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.422 | 8.870 | 16.511 | 3.667–16.597 |
| D_zenos | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.627 | 16.612 | 16.655 | 16.608–16.662 |
| D_zenos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.104 | 10.858 | 26.104 | 10.342–26.506 |
| D_zenos | warm | hierarchical | 50 | close_book | PASS | 10 | 37.742 | 18.737 | 41.960 | 17.182–45.743 |
| D_zenos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.977 | 16.815 | 17.078 | 16.400–17.133 |
| D_zenos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.697 | 16.650 | 16.734 | 16.626–16.820 |
| D_zenos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.118 | 15.757 | 16.209 | 15.593–16.213 |
| D_zenos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.661 | 9.926 | 26.088 | 8.717–26.237 |
| D_zenos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.642 | 9.940 | 26.488 | 6.998–27.553 |
| D_zenos | warm | hierarchical | 50 | open_book | PASS | 10 | 37.171 | 32.010 | 58.399 | 30.338–59.210 |
| D_zenos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 33.139 | 31.891 | 44.401 | 31.000–51.550 |
| D_zenos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.383 | 10.733 | 16.434 | 3.250–16.509 |
| D_zenos | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.625 | 16.601 | 16.644 | 16.595–16.676 |
| E_project_title | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 12.808 | 12.800 | 13.233 | 12.798–13.339 |
| E_project_title | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 11.869 | 11.514 | 12.638 | 11.425–12.830 |
| E_project_title | warm | flat | 2000 | change_sort_mode | PASS | 10 | 85.911 | 68.641 | 105.308 | 67.354–108.641 |
| E_project_title | warm | flat | 2000 | close_book | PASS | 10 | 53.054 | 51.890 | 56.741 | 51.594–57.318 |
| E_project_title | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.657 | 16.614 | 16.669 | 16.613–16.685 |
| E_project_title | warm | flat | 2000 | home_to_library | PASS | 10 | 44.166 | 41.784 | 56.634 | 40.652–56.723 |
| E_project_title | warm | flat | 2000 | library_cached_paging | PASS | 30 | 22.140 | 11.268 | 27.744 | 9.848–35.593 |
| E_project_title | warm | flat | 2000 | library_first_render | PASS | 10 | 46.627 | 42.039 | 54.938 | 40.141–55.878 |
| E_project_title | warm | flat | 2000 | library_folder_back | PASS | 10 | 40.385 | 38.128 | 51.389 | 37.345–51.925 |
| E_project_title | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.941 | 3.103 | 10.057 | 3.017–17.343 |
| E_project_title | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.335 | 14.305 | 27.610 | 13.105–29.078 |
| E_project_title | warm | flat | 2000 | open_book | PASS | 10 | 52.955 | 44.058 | 54.588 | 39.686–57.229 |
| E_project_title | warm | flat | 2000 | open_book_minimal | PASS | 10 | 51.721 | 45.686 | 54.893 | 36.169–55.541 |
| E_project_title | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.647 | 16.217 | 18.179 | 12.785–31.706 |
| E_project_title | warm | flat | 2000 | repeated_nav | PASS | 2 | 253.863 | 245.639 | 262.088 | 243.583–264.144 |
| E_project_title | warm | flat | 50 | change_sort_mode | PASS | 10 | 35.329 | 23.271 | 42.208 | 22.444–48.633 |
| E_project_title | warm | flat | 50 | close_book | PASS | 10 | 27.645 | 18.788 | 33.269 | 17.401–36.534 |
| E_project_title | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.670 | 16.595 | 16.732 | 16.582–16.925 |
| E_project_title | warm | flat | 50 | home_to_library | PASS | 10 | 19.252 | 17.136 | 22.178 | 16.018–23.841 |
| E_project_title | warm | flat | 50 | library_cached_paging | PASS | 30 | 21.340 | 12.009 | 29.521 | 10.012–32.870 |
| E_project_title | warm | flat | 50 | library_first_render | PASS | 10 | 19.033 | 17.837 | 23.492 | 17.186–25.923 |
| E_project_title | warm | flat | 50 | library_folder_back | PASS | 10 | 16.947 | 16.582 | 27.217 | 15.903–42.323 |
| E_project_title | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.223 | 9.644 | 22.414 | 9.127–22.629 |
| E_project_title | warm | flat | 50 | library_sequential_paging | PASS | 7 | 16.232 | 12.594 | 23.015 | 11.228–24.217 |
| E_project_title | warm | flat | 50 | open_book | PASS | 10 | 41.769 | 39.959 | 43.736 | 38.199–44.478 |
| E_project_title | warm | flat | 50 | open_book_minimal | PASS | 10 | 41.179 | 35.543 | 44.422 | 35.132–45.522 |
| E_project_title | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.663 | 15.673 | 17.699 | 7.326–26.397 |
| E_project_title | warm | flat | 50 | repeated_nav | PASS | 2 | 180.634 | 176.938 | 184.330 | 176.014–185.254 |
| E_project_title | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 14.523 | 13.387 | 21.968 | 12.856–23.202 |
| E_project_title | warm | hierarchical | 2000 | close_book | PASS | 10 | 20.752 | 19.313 | 22.470 | 18.687–23.139 |
| E_project_title | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.651 | 16.607 | 16.666 | 16.600–16.693 |
| E_project_title | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.110 | 11.675 | 22.249 | 11.635–23.345 |
| E_project_title | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.136 | 11.866 | 21.989 | 11.504–24.767 |
| E_project_title | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 17.033 | 14.582 | 19.596 | 10.252–25.042 |
| E_project_title | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 13.599 | 11.744 | 19.089 | 11.327–25.617 |
| E_project_title | warm | hierarchical | 2000 | open_book | PASS | 10 | 43.896 | 41.106 | 44.894 | 38.484–46.393 |
| E_project_title | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 43.605 | 41.273 | 45.743 | 40.135–46.158 |
| E_project_title | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.665 | 8.694 | 16.686 | 7.809–16.702 |
| E_project_title | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 15.053 | 13.869 | 21.427 | 12.910–22.292 |
| E_project_title | warm | hierarchical | 50 | close_book | PASS | 10 | 22.322 | 17.866 | 26.235 | 16.599–26.291 |
| E_project_title | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.655 | 16.638 | 16.675 | 16.614–16.705 |
| E_project_title | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.019 | 12.079 | 22.105 | 11.406–23.325 |
| E_project_title | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.120 | 13.331 | 22.014 | 12.309–22.058 |
| E_project_title | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 17.130 | 12.456 | 19.623 | 11.022–24.020 |
| E_project_title | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.152 | 9.973 | 23.379 | 7.418–24.659 |
| E_project_title | warm | hierarchical | 50 | open_book | PASS | 10 | 43.374 | 33.292 | 44.822 | 31.684–48.367 |
| E_project_title | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 42.651 | 32.091 | 45.169 | 31.803–45.705 |
| E_project_title | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.645 | 9.545 | 16.663 | 9.420–16.664 |
| F_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 20.621 | 20.367 | 24.583 | 20.304–25.574 |
| F_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.768 | 32.746 | 32.772 | 32.740–32.773 |
| F_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 117.189 | 91.182 | 138.381 | 87.019–146.360 |
| F_vos | warm | flat | 2000 | close_book | PASS | 10 | 79.055 | 67.735 | 82.383 | 67.394–85.639 |
| F_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.660 | 16.638 | 16.673 | 16.622–16.674 |
| F_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 66.131 | 66.014 | 84.102 | 65.225–87.418 |
| F_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 19.972 | 13.315 | 39.226 | 10.392–45.905 |
| F_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 66.152 | 65.470 | 83.503 | 64.942–83.966 |
| F_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 49.017 | 47.417 | 65.568 | 46.630–67.899 |
| F_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.118 | 3.182 | 12.435 | 3.031–15.882 |
| F_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 20.129 | 17.323 | 41.208 | 11.125–44.793 |
| F_vos | warm | flat | 2000 | open_book | PASS | 10 | 48.204 | 45.955 | 52.035 | 45.357–53.885 |
| F_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 48.139 | 46.810 | 52.674 | 46.410–54.124 |
| F_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.659 | 15.882 | 18.930 | 9.221–39.121 |
| F_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 265.631 | 253.232 | 278.030 | 250.132–281.130 |
| F_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 35.337 | 31.755 | 48.393 | 31.147–55.517 |
| F_vos | warm | flat | 50 | close_book | PASS | 10 | 41.991 | 32.109 | 49.813 | 31.780–51.216 |
| F_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.666 | 16.643 | 16.685 | 16.616–16.694 |
| F_vos | warm | flat | 50 | home_to_library | PASS | 10 | 32.850 | 31.856 | 52.813 | 30.735–56.993 |
| F_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.213 | 14.137 | 33.372 | 13.049–49.370 |
| F_vos | warm | flat | 50 | library_first_render | PASS | 10 | 40.373 | 33.792 | 67.281 | 33.354–101.555 |
| F_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 19.223 | 18.157 | 29.793 | 16.838–30.877 |
| F_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 12.750 | 3.358 | 27.866 | 3.290–30.721 |
| F_vos | warm | flat | 50 | library_sequential_paging | PASS | 4 | 55.256 | 22.548 | 129.752 | 20.111–150.098 |
| F_vos | warm | flat | 50 | open_book | PASS | 10 | 60.509 | 56.671 | 65.327 | 51.653–65.866 |
| F_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 59.730 | 42.190 | 63.864 | 40.339–66.764 |
| F_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.650 | 15.904 | 16.676 | 9.697–16.702 |
| F_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 187.556 | 183.214 | 191.898 | 182.129–192.983 |
| F_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.122 | 9.390 | 22.797 | 8.440–23.679 |
| F_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 35.002 | 32.903 | 36.985 | 32.745–43.841 |
| F_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.652 | 16.638 | 16.672 | 16.614–16.677 |
| F_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.697 | 32.604 | 32.761 | 32.483–32.768 |
| F_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.660 | 32.635 | 32.728 | 32.633–32.738 |
| F_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 15.966 | 10.947 | 21.658 | 9.525–23.364 |
| F_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 17.533 | 11.766 | 27.806 | 11.394–28.503 |
| F_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 40.847 | 38.675 | 45.948 | 36.447–47.893 |
| F_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 38.119 | 34.090 | 79.102 | 31.914–100.008 |
| F_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.657 | 16.623 | 17.503 | 16.621–24.818 |
| F_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.082 | 9.976 | 21.988 | 9.747–22.296 |
| F_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 23.684 | 22.052 | 27.129 | 20.386–28.784 |
| F_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.675 | 16.659 | 16.709 | 16.637–16.717 |
| F_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.657 | 32.591 | 32.683 | 32.573–32.724 |
| F_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.677 | 32.622 | 32.712 | 32.615–32.722 |
| F_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.653 | 15.801 | 22.785 | 10.489–23.143 |
| F_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.633 | 12.283 | 25.571 | 8.471–25.700 |
| F_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 44.489 | 42.154 | 46.250 | 30.062–46.456 |
| F_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 45.744 | 32.113 | 46.748 | 30.395–47.302 |
| F_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.643 | 9.331 | 16.663 | 8.437–16.666 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 32.725 | 25.930 | 34.415 | 24.231–34.837 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 35.765 | 35.368 | 36.605 | 35.269–36.815 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 132.666 | 132.090 | 133.504 | 127.580–136.378 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.040 | 15.151 | 16.867 | 13.042–20.703 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 16.078 | 13.756 | 20.179 | 9.075–44.154 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 132.762 | 131.061 | 136.072 | 124.069–312.990 |
| G_simpleui_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.113 | 13.346 | 18.802 | 9.737–23.489 |
| G_simpleui_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 75.754 | 67.391 | 108.750 | 67.098–114.341 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 18.895 | 17.176 | 26.009 | 16.549–32.570 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 32.955 | 29.663 | 33.027 | 24.518–33.061 |
| G_simpleui_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.672 | 16.639 | 16.698 | 16.634–16.698 |
| G_simpleui_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 17.632 | 16.482 | 33.351 | 16.431–35.137 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 17.471 | 15.436 | 32.856 | 14.037–35.902 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 70.962 | 68.665 | 93.409 | 64.911–93.502 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 43.016 | 39.968 | 62.754 | 39.297–63.178 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 6.562 | 5.602 | 9.233 | 5.465–10.710 |
| G_simpleui_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 15.050 | 10.007 | 30.189 | 8.550–35.482 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 70.606 | 57.859 | 112.729 | 53.855–116.410 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 70.137 | 49.186 | 84.563 | 48.337–90.673 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 18.631 | 17.088 | 24.616 | 16.932–31.673 |
| G_simpleui_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.668 | 16.584 | 16.709 | 16.579–16.876 |
| G_simpleui_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 229.418 | 212.892 | 245.945 | 208.761–250.076 |
| G_simpleui_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 14.191 | 7.733 | 16.303 | 7.344–16.534 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 132.677 | 129.055 | 139.096 | 112.715–167.526 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.049 | 15.363 | 16.320 | 7.058–18.008 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 18.111 | 16.432 | 38.409 | 15.838–41.217 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 132.737 | 132.202 | 134.938 | 132.173–136.813 |
| G_simpleui_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 15.819 | 11.829 | 22.081 | 9.042–24.160 |
| G_simpleui_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 22.285 | 16.547 | 32.615 | 16.539–37.902 |
| G_simpleui_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 22.776 | 22.406 | 24.306 | 22.327–28.313 |
| G_simpleui_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 31.300 | 27.606 | 32.212 | 21.586–33.025 |
| G_simpleui_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.662 | 16.623 | 16.674 | 16.615–16.694 |
| G_simpleui_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 17.709 | 16.279 | 30.452 | 15.737–32.184 |
| G_simpleui_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 17.407 | 15.188 | 30.952 | 13.431–33.752 |
| G_simpleui_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 44.767 | 40.999 | 59.719 | 40.790–60.104 |
| G_simpleui_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.329 | 12.655 | 30.078 | 12.454–32.315 |
| G_simpleui_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.365 | 5.835 | 20.523 | 5.709–32.513 |
| G_simpleui_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 13.874 | 11.351 | 25.376 | 10.476–28.140 |
| G_simpleui_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 74.302 | 54.862 | 97.772 | 54.519–136.544 |
| G_simpleui_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 63.651 | 51.834 | 74.682 | 45.142–81.356 |
| G_simpleui_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 18.188 | 17.246 | 19.319 | 16.630–19.978 |
| G_simpleui_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.654 | 16.621 | 16.704 | 16.620–16.710 |
| G_simpleui_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 255.490 | 252.742 | 258.238 | 252.055–258.925 |
| G_simpleui_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 14.352 | 7.912 | 16.259 | 7.314–16.517 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 132.597 | 131.041 | 132.961 | 127.768–139.708 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.099 | 14.771 | 16.894 | 6.997–21.616 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 31.372 | 28.806 | 49.547 | 27.786–58.087 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 132.785 | 132.133 | 152.068 | 131.439–171.542 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 25.735 | 22.166 | 36.369 | 15.974–50.715 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 29.151 | 23.338 | 38.474 | 21.328–38.630 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 23.271 | 21.667 | 70.666 | 21.181–71.084 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 30.593 | 26.903 | 32.857 | 20.817–32.865 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.639 | 16.621 | 16.673 | 16.578–16.697 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.807 | 14.821 | 30.861 | 13.852–34.065 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 38.430 | 35.312 | 50.673 | 34.428–51.099 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 17.783 | 13.429 | 27.766 | 12.530–29.129 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 14.890 | 13.969 | 23.437 | 13.539–27.149 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 56.141 | 51.064 | 93.913 | 48.483–96.243 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 63.020 | 58.026 | 74.627 | 57.531–76.487 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 29.561 | 27.280 | 30.411 | 25.323–30.884 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.652 | 16.619 | 16.677 | 16.616–16.699 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.567 | 11.963 | 16.673 | 7.419–16.704 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 132.656 | 129.586 | 134.098 | 107.965–174.099 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.055 | 15.370 | 16.508 | 9.006–22.770 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 14.905 | 12.822 | 24.269 | 12.450–36.252 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 132.541 | 132.137 | 132.743 | 131.752–132.776 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 16.022 | 12.405 | 16.386 | 11.291–16.633 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 29.523 | 22.543 | 39.521 | 22.280–41.898 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 20.273 | 17.120 | 70.405 | 16.711–75.907 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 32.919 | 30.821 | 33.028 | 26.404–33.067 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.642 | 16.687 | 16.613–16.705 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.720 | 16.018 | 31.337 | 14.979–31.827 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 39.474 | 37.039 | 52.359 | 35.027–52.687 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.604 | 14.167 | 28.608 | 13.977–28.957 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 12.566 | 7.553 | 16.763 | 6.328–17.581 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 80.693 | 51.613 | 95.193 | 43.969–131.173 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 61.270 | 46.978 | 73.612 | 42.333–77.697 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 17.067 | 16.902 | 19.453 | 16.888–19.672 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.663 | 16.613 | 16.682 | 16.491–16.693 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.328 | 11.183 | 16.686 | 8.218–16.693 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 14.808 | 12.816 | 15.355 | 12.318–15.492 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 12.091 | 10.547 | 14.325 | 10.161–14.884 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 132.214 | 128.240 | 138.250 | 122.254–148.154 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.930 | 15.606 | 16.228 | 14.479–18.195 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 23.030 | 19.727 | 39.765 | 18.906–46.583 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 133.986 | 131.554 | 151.382 | 130.882–172.780 |
| H_zenos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 26.547 | 22.570 | 35.318 | 21.664–42.877 |
| H_zenos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 43.533 | 41.077 | 65.573 | 40.096–66.744 |
| H_zenos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 30.172 | 28.740 | 36.967 | 27.639–68.949 |
| H_zenos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 15.763 | 13.753 | 16.328 | 13.747–18.558 |
| H_zenos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.930 | 16.833 | 17.046 | 16.830–17.092 |
| H_zenos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 16.716 | 16.663 | 16.751 | 16.631–16.767 |
| H_zenos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 13.979 | 7.874 | 30.788 | 6.230–32.137 |
| H_zenos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 18.877 | 16.867 | 19.875 | 16.648–20.797 |
| H_zenos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 17.898 | 16.195 | 31.431 | 13.568–31.874 |
| H_zenos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 9.186 | 3.929 | 29.913 | 3.847–31.301 |
| H_zenos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.061 | 7.778 | 30.419 | 4.663–31.828 |
| H_zenos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 71.727 | 54.499 | 89.040 | 52.223–90.879 |
| H_zenos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 58.347 | 43.269 | 81.019 | 40.763–85.720 |
| H_zenos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 29.256 | 25.266 | 39.857 | 25.080–50.659 |
| H_zenos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.428 | 16.217 | 16.498 | 16.174–16.499 |
| H_zenos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 203.779 | 198.475 | 209.083 | 197.149–210.409 |
| H_zenos_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 16.611 | 16.283 | 16.623 | 14.283–16.626 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 132.510 | 130.080 | 134.614 | 126.129–138.905 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.094 | 15.930 | 16.342 | 13.900–18.236 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 16.097 | 13.494 | 20.350 | 10.125–38.649 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 132.648 | 129.679 | 136.286 | 127.139–138.363 |
| H_zenos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 17.703 | 16.544 | 21.726 | 16.394–24.199 |
| H_zenos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 13.900 | 10.965 | 29.275 | 10.721–29.797 |
| H_zenos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 58.987 | 24.025 | 73.825 | 20.203–74.413 |
| H_zenos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 16.273 | 15.945 | 16.342 | 13.461–16.350 |
| H_zenos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.966 | 16.855 | 16.993 | 16.855–17.046 |
| H_zenos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 16.675 | 16.648 | 16.718 | 16.634–16.749 |
| H_zenos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 15.777 | 8.477 | 28.387 | 7.241–29.665 |
| H_zenos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 17.713 | 16.107 | 19.701 | 15.991–23.013 |
| H_zenos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.375 | 14.836 | 28.091 | 13.957–28.661 |
| H_zenos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 15.271 | 4.752 | 17.778 | 4.505–28.022 |
| H_zenos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 9 | 13.423 | 6.993 | 18.525 | 6.799–28.119 |
| H_zenos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 75.811 | 55.616 | 85.615 | 42.386–90.170 |
| H_zenos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 65.788 | 40.235 | 71.240 | 36.383–72.145 |
| H_zenos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 17.044 | 16.890 | 22.548 | 16.854–35.855 |
| H_zenos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.259 | 16.198 | 16.667 | 16.136–19.287 |
| H_zenos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 189.471 | 179.173 | 199.769 | 176.598–202.344 |
| H_zenos_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 16.596 | 16.325 | 16.677 | 14.418–16.681 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 132.448 | 129.691 | 137.064 | 118.173–151.018 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.888 | 15.585 | 16.190 | 13.519–18.450 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 13.816 | 10.948 | 25.578 | 10.330–37.211 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 133.456 | 131.354 | 141.488 | 129.537–147.278 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 16.197 | 11.387 | 20.610 | 9.370–34.034 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.018 | 7.826 | 29.159 | 4.466–30.297 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 25.030 | 18.385 | 70.982 | 17.671–73.130 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 16.332 | 7.238 | 16.798 | 6.239–19.465 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.921 | 16.878 | 16.965 | 16.843–17.013 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.688 | 16.642 | 16.752 | 16.624–16.772 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 15.968 | 15.901 | 15.988 | 15.867–16.025 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.559 | 4.223 | 30.337 | 4.028–31.522 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.669 | 11.501 | 30.307 | 7.366–31.732 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 72.739 | 49.812 | 92.925 | 48.991–101.264 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 64.768 | 56.435 | 81.309 | 54.845–87.758 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 16.955 | 16.616 | 17.386 | 14.580–19.213 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.380 | 16.252 | 16.426 | 16.190–16.491 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.614 | 16.557 | 16.654 | 16.539–16.713 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 132.192 | 128.462 | 135.278 | 124.018–138.311 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.908 | 15.618 | 16.275 | 13.998–17.926 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 15.874 | 12.244 | 20.670 | 12.065–40.099 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 132.262 | 125.230 | 140.698 | 118.419–141.958 |
| H_zenos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 18.717 | 11.210 | 31.045 | 6.500–31.722 |
| H_zenos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.108 | 9.432 | 26.466 | 9.128–26.601 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 55.614 | 19.458 | 67.092 | 17.065–69.165 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 16.297 | 14.025 | 16.453 | 8.649–16.475 |
| H_zenos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.923 | 16.875 | 16.988 | 16.867–16.999 |
| H_zenos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.697 | 16.675 | 16.750 | 16.659–16.845 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.160 | 16.104 | 16.203 | 15.998–16.212 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.663 | 10.284 | 26.412 | 8.346–27.108 |
| H_zenos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.648 | 9.370 | 27.036 | 6.363–29.413 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 72.785 | 65.172 | 80.932 | 41.022–93.280 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 46.328 | 36.912 | 59.363 | 32.965–62.774 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 17.224 | 16.712 | 21.489 | 14.815–32.483 |
| H_zenos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.323 | 15.801 | 16.452 | 12.471–16.476 |
| H_zenos_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.631 | 16.587 | 16.652 | 16.573–16.665 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 25.311 | 25.266 | 26.412 | 25.255–26.687 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.667 | 32.648 | 32.691 | 32.643–32.697 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 133.240 | 130.975 | 147.794 | 129.275–161.835 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 17.823 | 16.321 | 20.203 | 15.346–30.046 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 28.078 | 27.074 | 62.928 | 26.621–63.368 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 154.931 | 132.472 | 169.374 | 132.118–199.899 |
| I_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 47.596 | 43.074 | 67.119 | 36.773–116.905 |
| I_vos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 126.510 | 97.332 | 143.567 | 91.155–150.615 |
| I_vos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 85.020 | 72.179 | 213.842 | 69.003–218.027 |
| I_vos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 7.816 | 6.788 | 11.862 | 6.735–12.468 |
| I_vos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.663 | 16.649 | 16.689 | 16.642–16.706 |
| I_vos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 66.014 | 61.817 | 89.637 | 60.859–104.372 |
| I_vos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.441 | 15.181 | 40.287 | 13.204–48.963 |
| I_vos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 66.129 | 65.732 | 83.139 | 64.216–84.699 |
| I_vos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 55.396 | 49.416 | 78.488 | 49.396–79.627 |
| I_vos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 5.256 | 3.635 | 16.867 | 3.585–30.834 |
| I_vos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 20.847 | 17.983 | 39.744 | 12.954–41.629 |
| I_vos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 144.304 | 110.219 | 211.444 | 106.763–320.336 |
| I_vos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 96.413 | 75.220 | 118.125 | 56.037–131.078 |
| I_vos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 26.583 | 24.705 | 29.345 | 23.876–30.327 |
| I_vos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.666 | 16.628 | 16.693 | 16.606–16.721 |
| I_vos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 332.814 | 328.929 | 336.699 | 327.958–337.670 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 132.103 | 129.612 | 134.006 | 127.858–137.268 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.567 | 14.409 | 18.565 | 10.548–35.763 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 24.187 | 22.711 | 47.997 | 22.440–49.741 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 132.646 | 131.927 | 143.094 | 131.572–147.346 |
| I_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 33.080 | 24.140 | 58.381 | 21.491–64.110 |
| I_vos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 33.885 | 30.561 | 49.513 | 29.936–50.236 |
| I_vos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 35.294 | 30.507 | 84.774 | 27.970–100.953 |
| I_vos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 13.660 | 7.771 | 15.470 | 5.939–15.838 |
| I_vos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.663 | 16.621 | 16.675 | 16.612–16.684 |
| I_vos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 32.643 | 31.702 | 49.817 | 31.248–55.944 |
| I_vos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.075 | 12.661 | 27.577 | 10.115–31.422 |
| I_vos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 35.505 | 33.595 | 67.205 | 33.273–72.618 |
| I_vos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 16.946 | 16.526 | 27.428 | 15.229–27.947 |
| I_vos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 15.453 | 5.750 | 26.595 | 5.355–27.184 |
| I_vos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 4 | 57.445 | 22.144 | 133.509 | 15.853–157.269 |
| I_vos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 58.986 | 52.213 | 62.210 | 49.431–70.363 |
| I_vos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 62.690 | 47.860 | 66.825 | 44.831–68.884 |
| I_vos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 23.145 | 22.320 | 24.009 | 22.259–24.517 |
| I_vos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.669 | 16.651 | 16.688 | 16.637–16.708 |
| I_vos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 244.060 | 216.406 | 271.714 | 209.493–278.627 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 132.581 | 130.916 | 133.531 | 129.368–134.609 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.108 | 15.175 | 16.268 | 7.644–18.645 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 16.047 | 14.627 | 23.595 | 9.825–39.116 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 132.796 | 131.327 | 151.370 | 125.488–169.911 |
| I_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 31.005 | 26.098 | 46.885 | 12.519–58.529 |
| I_vos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.099 | 8.841 | 23.327 | 8.103–24.200 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 34.305 | 29.169 | 36.821 | 27.597–40.833 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 16.261 | 13.753 | 16.394 | 10.026–16.405 |
| I_vos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.660 | 16.631 | 16.684 | 16.617–16.705 |
| I_vos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.736 | 32.696 | 32.768 | 32.689–32.770 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.764 | 32.740 | 32.792 | 32.692–32.801 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 13.716 | 11.659 | 23.943 | 11.354–25.326 |
| I_vos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 18.634 | 9.438 | 29.199 | 8.947–33.170 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 71.392 | 55.734 | 96.348 | 51.995–118.529 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 56.739 | 49.631 | 72.874 | 43.078–74.369 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 17.032 | 16.869 | 18.392 | 16.849–19.355 |
| I_vos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.655 | 16.628 | 16.690 | 16.614–16.700 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 132.659 | 130.994 | 135.781 | 128.188–145.583 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.154 | 14.974 | 25.782 | 13.593–30.704 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 21.892 | 21.191 | 39.186 | 20.147–39.797 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 132.738 | 132.288 | 137.673 | 132.257–142.551 |
| I_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 34.919 | 27.869 | 45.148 | 24.749–50.659 |
| I_vos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.101 | 9.078 | 23.161 | 8.197–24.015 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 32.974 | 27.156 | 63.166 | 26.107–69.789 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 14.413 | 8.239 | 16.149 | 7.851–16.192 |
| I_vos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.651 | 16.617 | 16.686 | 16.616–16.719 |
| I_vos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.755 | 32.728 | 32.794 | 32.710–32.798 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.758 | 32.718 | 32.802 | 32.707–32.830 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.660 | 15.867 | 23.099 | 9.602–24.086 |
| I_vos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.651 | 11.148 | 25.361 | 7.745–26.536 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 70.846 | 57.156 | 81.512 | 49.874–93.639 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 61.055 | 51.469 | 67.321 | 45.553–67.398 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 21.117 | 19.829 | 23.442 | 19.398–24.854 |
| I_vos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.645 | 16.606 | 16.669 | 16.602–16.676 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 32.808 | 29.587 | 33.763 | 28.782–34.002 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 29.135 | 23.853 | 34.640 | 22.533–36.016 |
| J_simpleui_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 121.456 | 101.442 | 138.918 | 98.054–140.084 |
| J_simpleui_vos | warm | flat | 2000 | close_book | PASS | 10 | 28.970 | 21.580 | 43.636 | 17.584–46.905 |
| J_simpleui_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.665 | 16.070 | 16.690 | 10.992–16.702 |
| J_simpleui_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 16.651 | 10.943 | 34.273 | 10.108–34.998 |
| J_simpleui_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 15.174 | 8.596 | 44.688 | 7.384–46.576 |
| J_simpleui_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 66.272 | 62.371 | 81.654 | 55.861–95.784 |
| J_simpleui_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 60.835 | 50.664 | 87.163 | 50.632–93.570 |
| J_simpleui_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 12.927 | 4.451 | 15.964 | 4.056–16.669 |
| J_simpleui_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.101 | 5.801 | 49.369 | 4.793–66.099 |
| J_simpleui_vos | warm | flat | 2000 | open_book | PASS | 10 | 70.566 | 53.092 | 73.507 | 52.989–75.417 |
| J_simpleui_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 70.938 | 47.094 | 72.879 | 45.588–73.772 |
| J_simpleui_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.619 | 16.576 | 16.693 | 16.519–16.695 |
| J_simpleui_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 230.607 | 211.371 | 249.842 | 206.562–254.651 |
| J_simpleui_vos | warm | flat | 2000 | start_to_home | PASS | 10 | 16.617 | 13.012 | 16.660 | 6.037–16.718 |
| J_simpleui_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 47.980 | 41.003 | 57.236 | 40.379–60.794 |
| J_simpleui_vos | warm | flat | 50 | close_book | PASS | 10 | 24.523 | 22.722 | 27.243 | 21.350–33.015 |
| J_simpleui_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.607 | 16.587 | 16.669 | 16.560–16.683 |
| J_simpleui_vos | warm | flat | 50 | home_to_library | PASS | 10 | 17.599 | 16.475 | 31.156 | 15.268–32.285 |
| J_simpleui_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.991 | 15.351 | 31.753 | 14.599–35.654 |
| J_simpleui_vos | warm | flat | 50 | library_first_render | PASS | 10 | 32.855 | 32.661 | 44.097 | 32.567–46.634 |
| J_simpleui_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 27.242 | 24.311 | 42.912 | 23.355–46.339 |
| J_simpleui_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 11.665 | 6.040 | 24.672 | 5.414–29.776 |
| J_simpleui_vos | warm | flat | 50 | library_sequential_paging | PASS | 5 | 14.062 | 11.397 | 26.700 | 11.006–32.214 |
| J_simpleui_vos | warm | flat | 50 | open_book | PASS | 10 | 62.270 | 50.804 | 65.238 | 47.938–66.822 |
| J_simpleui_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 62.292 | 46.692 | 87.807 | 45.979–102.744 |
| J_simpleui_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.646 | 15.785 | 16.717 | 8.649–16.748 |
| J_simpleui_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 290.450 | 288.538 | 292.362 | 288.060–292.840 |
| J_simpleui_vos | warm | flat | 50 | start_to_home | PASS | 10 | 15.056 | 8.732 | 16.256 | 7.489–16.572 |
| J_simpleui_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 29.557 | 22.361 | 45.331 | 21.759–49.076 |
| J_simpleui_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 23.895 | 22.540 | 27.176 | 22.361–33.850 |
| J_simpleui_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.653 | 16.604 | 16.703 | 16.575–16.723 |
| J_simpleui_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 17.200 | 16.327 | 31.431 | 14.178–31.580 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.710 | 32.650 | 43.497 | 32.630–45.246 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.991 | 13.737 | 30.021 | 13.670–32.300 |
| J_simpleui_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.445 | 9.790 | 34.963 | 7.676–39.657 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 57.026 | 48.084 | 67.295 | 47.708–68.003 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 62.154 | 46.701 | 67.697 | 44.364–70.786 |
| J_simpleui_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.655 | 15.700 | 16.713 | 9.792–16.748 |
| J_simpleui_vos | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 15.418 | 9.842 | 16.671 | 8.204–16.763 |
| J_simpleui_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 30.430 | 22.967 | 45.533 | 20.885–46.968 |
| J_simpleui_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 32.608 | 28.225 | 39.182 | 25.577–39.380 |
| J_simpleui_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.633 | 16.602 | 16.724 | 16.541–16.763 |
| J_simpleui_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.650 | 14.254 | 31.767 | 12.998–33.127 |
| J_simpleui_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.725 | 26.050 | 39.453 | 25.155–40.434 |
| J_simpleui_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 17.050 | 14.976 | 31.603 | 13.293–33.485 |
| J_simpleui_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 14.961 | 11.062 | 30.763 | 5.944–30.831 |
| J_simpleui_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 63.389 | 45.867 | 67.118 | 44.233–68.134 |
| J_simpleui_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 63.368 | 61.888 | 64.775 | 61.610–66.054 |
| J_simpleui_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.627 | 16.174 | 18.121 | 12.805–31.136 |
| J_simpleui_vos | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.413 | 11.431 | 16.689 | 7.959–16.744 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 30.492 | 29.806 | 32.301 | 29.634–32.753 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 25.258 | 24.792 | 29.152 | 24.676–30.125 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging | PASS | 30 | 132.522 | 130.464 | 134.141 | 125.656–138.641 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.040 | 15.191 | 16.230 | 5.922–18.378 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_first_render | PASS | 10 | 23.297 | 19.856 | 45.233 | 18.044–52.518 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging | PASS | 30 | 132.637 | 132.064 | 148.041 | 128.364–182.649 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 24.418 | 20.460 | 30.165 | 9.699–41.742 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | change_sort_mode | PASS | 10 | 155.526 | 135.160 | 170.342 | 131.159–175.015 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_book | PASS | 10 | 22.437 | 21.659 | 27.231 | 21.637–29.120 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_bookshelf | PASS | 10 | 30.021 | 24.554 | 31.748 | 19.610–35.812 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.651 | 16.625 | 16.692 | 16.588–16.709 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | home_to_library | PASS | 10 | 17.419 | 16.573 | 38.085 | 16.358–38.489 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_cached_paging | PASS | 30 | 20.600 | 16.540 | 42.020 | 14.800–51.824 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_first_render | PASS | 10 | 82.554 | 76.916 | 111.335 | 71.449–117.792 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_folder_back | PASS | 10 | 76.270 | 73.139 | 113.839 | 73.028–121.635 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_folder_enter | PASS | 10 | 7.191 | 6.375 | 14.488 | 6.272–15.579 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.015 | 10.360 | 38.812 | 8.536–49.456 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_book | PASS | 10 | 130.982 | 73.008 | 138.284 | 61.495–144.587 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_book_minimal | PASS | 10 | 56.267 | 52.410 | 86.896 | 52.197–94.729 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_bookshelf | PASS | 10 | 27.855 | 25.544 | 36.241 | 25.294–38.261 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.624 | 16.609 | 16.663 | 16.609–16.678 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | repeated_nav | PASS | 2 | 272.758 | 265.289 | 280.227 | 263.422–282.094 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | start_to_home | PASS | 10 | 14.764 | 8.288 | 16.199 | 7.696–16.710 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging | PASS | 30 | 132.560 | 130.337 | 134.243 | 118.455–179.186 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.086 | 14.571 | 17.225 | 5.228–17.911 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_first_render | PASS | 10 | 20.874 | 18.992 | 41.292 | 18.504–47.497 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging | PASS | 6 | 132.618 | 127.715 | 141.257 | 123.918–145.508 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 16.156 | 14.760 | 22.636 | 13.506–24.899 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | change_sort_mode | PASS | 10 | 44.388 | 36.989 | 59.555 | 35.766–63.632 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_book | PASS | 10 | 24.145 | 22.653 | 26.190 | 22.605–35.015 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_bookshelf | PASS | 10 | 31.271 | 27.301 | 32.874 | 18.886–33.102 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.652 | 16.537 | 16.686 | 16.294–16.689 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | home_to_library | PASS | 10 | 17.485 | 16.645 | 31.285 | 16.476–31.549 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.294 | 13.889 | 29.703 | 13.035–31.342 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_first_render | PASS | 10 | 32.781 | 32.595 | 44.666 | 31.557–50.601 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_folder_back | PASS | 10 | 26.526 | 21.718 | 38.978 | 21.507–39.431 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_folder_enter | PASS | 10 | 12.536 | 6.266 | 28.619 | 6.057–31.872 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | library_sequential_paging | PASS | 5 | 11.941 | 10.891 | 27.420 | 10.388–30.962 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_book | PASS | 10 | 97.197 | 63.604 | 134.054 | 60.767–134.792 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_book_minimal | PASS | 10 | 65.502 | 54.839 | 87.483 | 48.531–88.138 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_bookshelf | PASS | 10 | 18.288 | 17.201 | 19.004 | 16.932–19.417 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.645 | 16.619 | 16.669 | 16.616–16.683 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | repeated_nav | PASS | 2 | 329.007 | 324.757 | 333.257 | 323.694–334.319 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | start_to_home | PASS | 10 | 16.213 | 8.775 | 16.649 | 7.347–16.694 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging | PASS | 30 | 132.529 | 130.736 | 134.043 | 129.497–142.389 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_cached_paging_anim_off | PASS | 30 | 15.921 | 14.810 | 16.672 | 12.670–22.121 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_first_render | PASS | 10 | 22.071 | 19.826 | 43.823 | 17.477–46.376 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging | PASS | 30 | 132.627 | 131.252 | 150.208 | 124.894–189.509 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | bookshelf_sequential_paging_anim_off | PASS | 30 | 20.771 | 14.338 | 30.634 | 12.633–34.302 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 13.116 | 11.035 | 30.565 | 10.402–30.651 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_book | PASS | 10 | 21.488 | 19.664 | 65.930 | 19.019–67.665 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_bookshelf | PASS | 10 | 32.460 | 29.761 | 32.792 | 21.190–32.911 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.660 | 16.629 | 16.696 | 16.550–16.698 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.654 | 13.440 | 30.466 | 12.485–30.810 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.824 | 32.101 | 33.448 | 29.127–36.395 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 14.057 | 8.683 | 28.216 | 7.564–29.459 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.641 | 9.476 | 31.384 | 6.584–32.426 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_book | PASS | 10 | 70.222 | 61.886 | 99.758 | 46.959–120.095 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 68.252 | 44.007 | 72.687 | 34.789–73.987 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_bookshelf | PASS | 10 | 21.511 | 20.162 | 22.110 | 19.192–25.402 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.653 | 16.615 | 16.666 | 16.609–16.716 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.672 | 15.463 | 16.686 | 4.716–16.717 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging | PASS | 30 | 132.606 | 128.708 | 134.213 | 121.034–141.796 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_cached_paging_anim_off | PASS | 30 | 16.060 | 15.006 | 16.653 | 12.450–21.501 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_first_render | PASS | 10 | 33.999 | 32.016 | 56.158 | 31.824–60.963 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging | PASS | 6 | 148.486 | 134.133 | 149.550 | 132.831–149.580 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | bookshelf_sequential_paging_anim_off | PASS | 6 | 24.015 | 17.101 | 36.296 | 13.001–46.782 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 25.779 | 21.785 | 41.655 | 20.637–45.711 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_book | PASS | 10 | 22.741 | 21.766 | 27.356 | 20.847–65.470 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_bookshelf | PASS | 10 | 29.544 | 21.254 | 31.057 | 20.819–31.347 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.662 | 16.640 | 16.690 | 16.636–16.723 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.641 | 14.228 | 30.197 | 13.719–30.820 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.751 | 28.137 | 37.350 | 28.069–37.426 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.575 | 13.893 | 28.727 | 13.891–28.817 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.444 | 6.848 | 29.010 | 6.582–29.016 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_book | PASS | 10 | 63.346 | 45.524 | 87.983 | 44.906–92.127 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 65.356 | 46.532 | 71.357 | 43.683–71.825 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_bookshelf | PASS | 10 | 31.416 | 29.916 | 33.647 | 29.694–35.360 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.669 | 16.654 | 16.701 | 16.627–16.820 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.633 | 12.497 | 16.678 | 8.064–16.686 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 23.128 | 22.396 | 24.681 | 22.213–25.069 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 32.667 | 29.320 | 32.733 | 28.483–32.750 |
| L_project_title_vos | warm | flat | 2000 | change_sort_mode | PASS | 10 | 106.133 | 82.387 | 124.971 | 77.478–127.037 |
| L_project_title_vos | warm | flat | 2000 | close_book | PASS | 10 | 83.107 | 73.468 | 90.779 | 70.586–91.956 |
| L_project_title_vos | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.656 | 16.610 | 16.663 | 16.600–16.667 |
| L_project_title_vos | warm | flat | 2000 | home_to_library | PASS | 10 | 65.309 | 62.852 | 83.887 | 62.146–84.886 |
| L_project_title_vos | warm | flat | 2000 | library_cached_paging | PASS | 30 | 22.501 | 13.079 | 30.535 | 10.509–37.890 |
| L_project_title_vos | warm | flat | 2000 | library_first_render | PASS | 10 | 63.712 | 61.953 | 82.353 | 60.165–86.370 |
| L_project_title_vos | warm | flat | 2000 | library_folder_back | PASS | 10 | 48.701 | 47.063 | 62.148 | 44.602–65.317 |
| L_project_title_vos | warm | flat | 2000 | library_folder_enter | PASS | 10 | 4.103 | 3.227 | 14.786 | 3.051–15.246 |
| L_project_title_vos | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 18.433 | 16.531 | 31.433 | 14.211–36.239 |
| L_project_title_vos | warm | flat | 2000 | open_book | PASS | 10 | 51.093 | 49.187 | 52.575 | 49.085–55.435 |
| L_project_title_vos | warm | flat | 2000 | open_book_minimal | PASS | 10 | 50.647 | 48.882 | 52.631 | 48.864–54.714 |
| L_project_title_vos | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.656 | 15.814 | 16.665 | 8.594–16.670 |
| L_project_title_vos | warm | flat | 2000 | repeated_nav | PASS | 2 | 243.959 | 201.062 | 286.858 | 190.337–297.582 |
| L_project_title_vos | warm | flat | 50 | change_sort_mode | PASS | 10 | 31.375 | 28.139 | 39.162 | 23.474–40.059 |
| L_project_title_vos | warm | flat | 50 | close_book | PASS | 10 | 44.772 | 41.027 | 54.234 | 40.860–65.938 |
| L_project_title_vos | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.652 | 16.634 | 16.691 | 16.599–16.713 |
| L_project_title_vos | warm | flat | 50 | home_to_library | PASS | 10 | 35.375 | 32.778 | 40.821 | 32.553–42.535 |
| L_project_title_vos | warm | flat | 50 | library_cached_paging | PASS | 30 | 21.086 | 11.649 | 30.370 | 9.568–34.362 |
| L_project_title_vos | warm | flat | 50 | library_first_render | PASS | 10 | 35.178 | 32.594 | 42.728 | 32.163–42.913 |
| L_project_title_vos | warm | flat | 50 | library_folder_back | PASS | 10 | 16.667 | 15.367 | 23.473 | 15.321–23.494 |
| L_project_title_vos | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.512 | 9.654 | 23.056 | 9.125–23.774 |
| L_project_title_vos | warm | flat | 50 | library_sequential_paging | PASS | 7 | 15.392 | 11.915 | 20.169 | 10.659–25.579 |
| L_project_title_vos | warm | flat | 50 | open_book | PASS | 10 | 45.020 | 40.485 | 50.728 | 31.573–52.703 |
| L_project_title_vos | warm | flat | 50 | open_book_minimal | PASS | 10 | 45.894 | 41.208 | 51.203 | 40.440–51.393 |
| L_project_title_vos | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.657 | 16.602 | 17.631 | 16.310–25.818 |
| L_project_title_vos | warm | flat | 50 | repeated_nav | PASS | 2 | 214.156 | 211.466 | 216.845 | 210.794–217.517 |
| L_project_title_vos | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 15.304 | 13.434 | 22.673 | 13.375–23.257 |
| L_project_title_vos | warm | hierarchical | 2000 | close_book | PASS | 10 | 44.868 | 37.889 | 52.240 | 37.867–55.206 |
| L_project_title_vos | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.672 | 16.659 | 16.722 | 16.642–16.730 |
| L_project_title_vos | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 32.769 | 26.290 | 39.216 | 26.203–39.293 |
| L_project_title_vos | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 32.727 | 26.190 | 39.355 | 26.185–39.367 |
| L_project_title_vos | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.724 | 10.919 | 18.737 | 10.284–23.571 |
| L_project_title_vos | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 15.369 | 12.543 | 19.134 | 9.803–20.257 |
| L_project_title_vos | warm | hierarchical | 2000 | open_book | PASS | 10 | 50.444 | 47.110 | 54.071 | 46.301–54.624 |
| L_project_title_vos | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 46.748 | 43.515 | 51.042 | 38.280–51.964 |
| L_project_title_vos | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.644 | 15.691 | 16.679 | 7.656–16.684 |
| L_project_title_vos | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 14.776 | 13.644 | 21.772 | 13.589–23.870 |
| L_project_title_vos | warm | hierarchical | 50 | close_book | PASS | 10 | 37.007 | 32.889 | 53.052 | 29.021–59.458 |
| L_project_title_vos | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.664 | 16.632 | 16.689 | 16.627–16.697 |
| L_project_title_vos | warm | hierarchical | 50 | home_to_library | PASS | 10 | 32.803 | 26.701 | 38.898 | 26.606–38.970 |
| L_project_title_vos | warm | hierarchical | 50 | library_first_render | PASS | 10 | 32.808 | 26.545 | 38.992 | 26.523–39.045 |
| L_project_title_vos | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 19.151 | 12.894 | 24.799 | 12.787–27.417 |
| L_project_title_vos | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 15.277 | 10.415 | 18.759 | 9.204–23.785 |
| L_project_title_vos | warm | hierarchical | 50 | open_book | PASS | 10 | 43.636 | 36.169 | 49.699 | 33.461–51.020 |
| L_project_title_vos | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 45.291 | 36.553 | 48.160 | 35.991–51.557 |
| L_project_title_vos | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.642 | 15.823 | 16.679 | 8.673–16.707 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 17.261 | 17.108 | 17.274 | 17.070–17.277 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 15.919 | 15.901 | 16.043 | 15.896–16.074 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 3.635 | 3.284 | 10.177 | 3.196–11.812 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 15.716 | 14.577 | 16.085 | 14.292–16.177 |
| N_m1n1mal | warm | flat | 2000 | change_sort_mode | PASS | 10 | 16.090 | 12.595 | 16.141 | 2.178–16.153 |
| N_m1n1mal | warm | flat | 2000 | close_book | PASS | 10 | 68.519 | 63.897 | 74.106 | 61.255–74.148 |
| N_m1n1mal | warm | flat | 2000 | close_quick_settings | PASS | 10 | 16.665 | 16.657 | 16.681 | 16.642–16.688 |
| N_m1n1mal | warm | flat | 2000 | home_to_library | PASS | 10 | 16.120 | 15.965 | 16.380 | 15.827–16.454 |
| N_m1n1mal | warm | flat | 2000 | library_cached_paging | PASS | 30 | 16.115 | 16.038 | 16.175 | 13.286–18.898 |
| N_m1n1mal | warm | flat | 2000 | library_first_render | PASS | 10 | 16.130 | 15.919 | 16.271 | 15.906–16.472 |
| N_m1n1mal | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.654 | 16.636 | 16.699 | 16.619–16.703 |
| N_m1n1mal | warm | flat | 2000 | library_folder_enter | PASS | 10 | 16.641 | 16.622 | 16.662 | 16.583–16.702 |
| N_m1n1mal | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.090 | 16.021 | 16.164 | 5.764–16.315 |
| N_m1n1mal | warm | flat | 2000 | open_book | PASS | 10 | 48.347 | 46.521 | 50.089 | 45.538–50.959 |
| N_m1n1mal | warm | flat | 2000 | open_book_minimal | PASS | 10 | 48.355 | 46.917 | 49.310 | 46.708–49.418 |
| N_m1n1mal | warm | flat | 2000 | open_quick_settings | PASS | 10 | 16.654 | 15.479 | 16.699 | 5.053–16.708 |
| N_m1n1mal | warm | flat | 2000 | repeated_nav | PASS | 2 | 165.986 | 165.963 | 166.008 | 165.957–166.014 |
| N_m1n1mal | warm | flat | 50 | change_sort_mode | PASS | 10 | 16.111 | 16.063 | 16.138 | 16.059–16.153 |
| N_m1n1mal | warm | flat | 50 | close_book | PASS | 10 | 23.922 | 16.727 | 31.799 | 16.587–39.629 |
| N_m1n1mal | warm | flat | 50 | close_quick_settings | PASS | 10 | 16.639 | 16.599 | 16.764 | 16.537–17.253 |
| N_m1n1mal | warm | flat | 50 | home_to_library | PASS | 10 | 16.053 | 15.901 | 16.304 | 15.874–16.356 |
| N_m1n1mal | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.108 | 16.045 | 16.159 | 16.012–16.670 |
| N_m1n1mal | warm | flat | 50 | library_first_render | PASS | 10 | 16.128 | 16.034 | 16.248 | 15.794–16.388 |
| N_m1n1mal | warm | flat | 50 | library_folder_back | PASS | 10 | 16.651 | 16.623 | 16.680 | 16.612–16.701 |
| N_m1n1mal | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.632 | 16.398 | 16.659 | 14.394–16.680 |
| N_m1n1mal | warm | flat | 50 | library_sequential_paging | PASS | 8 | 16.062 | 13.461 | 16.178 | 7.553–16.231 |
| N_m1n1mal | warm | flat | 50 | open_book | PASS | 10 | 39.212 | 34.613 | 50.741 | 33.789–51.305 |
| N_m1n1mal | warm | flat | 50 | open_book_minimal | PASS | 10 | 36.912 | 35.339 | 48.973 | 34.317–49.731 |
| N_m1n1mal | warm | flat | 50 | open_quick_settings | PASS | 10 | 16.648 | 15.724 | 17.507 | 7.850–24.691 |
| N_m1n1mal | warm | flat | 50 | repeated_nav | PASS | 2 | 166.053 | 166.039 | 166.067 | 166.035–166.071 |
| N_m1n1mal | warm | hierarchical | 2000 | change_sort_mode | PASS | 10 | 16.096 | 16.040 | 16.440 | 15.966–19.157 |
| N_m1n1mal | warm | hierarchical | 2000 | close_book | PASS | 10 | 33.734 | 24.426 | 42.566 | 21.082–44.881 |
| N_m1n1mal | warm | hierarchical | 2000 | close_quick_settings | PASS | 10 | 16.664 | 16.620 | 16.687 | 16.613–16.717 |
| N_m1n1mal | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.133 | 16.003 | 16.228 | 15.927–16.271 |
| N_m1n1mal | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.088 | 15.970 | 16.137 | 15.939–16.203 |
| N_m1n1mal | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.646 | 16.582 | 16.665 | 16.551–16.683 |
| N_m1n1mal | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.665 | 16.628 | 16.705 | 16.603–16.709 |
| N_m1n1mal | warm | hierarchical | 2000 | open_book | PASS | 10 | 34.527 | 31.864 | 51.007 | 31.695–53.371 |
| N_m1n1mal | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 35.428 | 34.078 | 40.266 | 33.338–43.310 |
| N_m1n1mal | warm | hierarchical | 2000 | open_quick_settings | PASS | 10 | 16.669 | 15.706 | 16.681 | 7.279–16.686 |
| N_m1n1mal | warm | hierarchical | 50 | change_sort_mode | PASS | 10 | 16.099 | 16.043 | 16.379 | 16.032–18.521 |
| N_m1n1mal | warm | hierarchical | 50 | close_book | PASS | 10 | 23.305 | 18.268 | 31.738 | 17.546–36.455 |
| N_m1n1mal | warm | hierarchical | 50 | close_quick_settings | PASS | 10 | 16.682 | 16.662 | 16.694 | 16.657–16.700 |
| N_m1n1mal | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.085 | 15.949 | 16.227 | 15.943–16.272 |
| N_m1n1mal | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.088 | 15.545 | 16.604 | 15.380–16.825 |
| N_m1n1mal | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.647 | 16.627 | 16.678 | 16.616–16.706 |
| N_m1n1mal | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.656 | 16.619 | 16.694 | 16.506–16.726 |
| N_m1n1mal | warm | hierarchical | 50 | open_book | PASS | 10 | 46.191 | 44.531 | 48.700 | 36.683–48.871 |
| N_m1n1mal | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 41.132 | 33.391 | 48.979 | 32.532–52.728 |
| N_m1n1mal | warm | hierarchical | 50 | open_quick_settings | PASS | 10 | 16.624 | 8.684 | 16.669 | 8.413–16.683 |
| O_cyberui | first_run_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 16.661 | 15.353 | 16.673 | 15.026–16.676 |
| O_cyberui | first_run_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 16.051 | 16.041 | 16.089 | 16.038–16.099 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | home_to_library | PASS | 3 | 9.313 | 8.131 | 9.555 | 7.836–9.615 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | library_first_render | PASS | 3 | 4.653 | 4.505 | 12.746 | 4.468–14.769 |
| O_cyberui | warm | flat | 2000 | change_sort_mode | PASS | 10 | 16.091 | 14.144 | 19.130 | 8.812–41.450 |
| O_cyberui | warm | flat | 2000 | close_book | PASS | 10 | 14.112 | 11.509 | 15.386 | 10.852–15.678 |
| O_cyberui | warm | flat | 2000 | home_to_library | PASS | 10 | 16.657 | 16.440 | 16.699 | 14.799–16.701 |
| O_cyberui | warm | flat | 2000 | library_cached_paging | PASS | 30 | 16.096 | 16.019 | 16.235 | 8.783–23.473 |
| O_cyberui | warm | flat | 2000 | library_first_render | PASS | 10 | 16.089 | 16.014 | 16.127 | 15.957–16.131 |
| O_cyberui | warm | flat | 2000 | library_folder_back | PASS | 10 | 16.648 | 16.584 | 16.691 | 16.360–16.692 |
| O_cyberui | warm | flat | 2000 | library_folder_enter | PASS | 10 | 16.650 | 16.596 | 16.672 | 16.358–16.674 |
| O_cyberui | warm | flat | 2000 | library_sequential_paging | PASS | 30 | 16.102 | 16.047 | 16.148 | 15.998–16.640 |
| O_cyberui | warm | flat | 2000 | open_book | PASS | 10 | 51.014 | 50.340 | 52.781 | 48.856–53.239 |
| O_cyberui | warm | flat | 2000 | open_book_minimal | PASS | 10 | 52.639 | 49.216 | 54.289 | 45.873–54.323 |
| O_cyberui | warm | flat | 2000 | repeated_nav | PASS | 2 | 166.695 | 166.667 | 166.723 | 166.660–166.730 |
| O_cyberui | warm | flat | 2000 | start_to_home | PASS | 10 | 16.647 | 16.622 | 16.657 | 16.612–16.664 |
| O_cyberui | warm | flat | 50 | change_sort_mode | PASS | 10 | 16.095 | 16.026 | 16.183 | 15.765–16.421 |
| O_cyberui | warm | flat | 50 | close_book | PASS | 10 | 7.047 | 6.200 | 10.723 | 6.114–15.884 |
| O_cyberui | warm | flat | 50 | home_to_library | PASS | 10 | 16.662 | 16.654 | 16.678 | 16.643–16.691 |
| O_cyberui | warm | flat | 50 | library_cached_paging | PASS | 30 | 16.101 | 16.055 | 16.140 | 16.012–16.655 |
| O_cyberui | warm | flat | 50 | library_first_render | PASS | 10 | 16.098 | 16.042 | 16.111 | 16.036–16.130 |
| O_cyberui | warm | flat | 50 | library_folder_back | PASS | 10 | 16.666 | 16.640 | 16.755 | 16.619–17.031 |
| O_cyberui | warm | flat | 50 | library_folder_enter | PASS | 10 | 16.671 | 16.636 | 18.505 | 16.636–20.252 |
| O_cyberui | warm | flat | 50 | library_sequential_paging | PASS | 6 | 16.116 | 16.084 | 16.416 | 16.071–16.692 |
| O_cyberui | warm | flat | 50 | open_book | PASS | 10 | 45.288 | 42.952 | 47.641 | 42.560–49.301 |
| O_cyberui | warm | flat | 50 | open_book_minimal | PASS | 10 | 44.659 | 41.767 | 48.043 | 39.837–49.950 |
| O_cyberui | warm | flat | 50 | repeated_nav | PASS | 2 | 166.712 | 166.692 | 166.732 | 166.687–166.737 |
| O_cyberui | warm | flat | 50 | start_to_home | PASS | 10 | 16.631 | 16.615 | 16.657 | 16.590–16.662 |
| O_cyberui | warm | hierarchical | 2000 | close_book | PASS | 10 | 5.939 | 5.577 | 7.262 | 5.041–8.527 |
| O_cyberui | warm | hierarchical | 2000 | home_to_library | PASS | 10 | 16.664 | 15.863 | 16.717 | 9.600–16.726 |
| O_cyberui | warm | hierarchical | 2000 | library_first_render | PASS | 10 | 16.079 | 16.044 | 16.133 | 16.033–16.154 |
| O_cyberui | warm | hierarchical | 2000 | library_folder_back | PASS | 10 | 16.633 | 16.192 | 16.658 | 13.109–16.671 |
| O_cyberui | warm | hierarchical | 2000 | library_folder_enter | PASS | 10 | 16.669 | 16.656 | 16.699 | 16.636–16.754 |
| O_cyberui | warm | hierarchical | 2000 | open_book | PASS | 10 | 65.407 | 63.102 | 68.249 | 62.990–69.887 |
| O_cyberui | warm | hierarchical | 2000 | open_book_minimal | PASS | 10 | 67.016 | 64.469 | 71.412 | 63.001–72.842 |
| O_cyberui | warm | hierarchical | 2000 | start_to_home | PASS | 10 | 16.665 | 16.621 | 16.705 | 16.619–16.716 |
| O_cyberui | warm | hierarchical | 50 | close_book | PASS | 10 | 8.633 | 7.420 | 9.572 | 7.400–9.763 |
| O_cyberui | warm | hierarchical | 50 | home_to_library | PASS | 10 | 16.671 | 16.493 | 16.687 | 15.319–16.699 |
| O_cyberui | warm | hierarchical | 50 | library_first_render | PASS | 10 | 16.088 | 16.041 | 16.133 | 16.038–16.153 |
| O_cyberui | warm | hierarchical | 50 | library_folder_back | PASS | 10 | 16.642 | 16.620 | 16.654 | 16.561–16.660 |
| O_cyberui | warm | hierarchical | 50 | library_folder_enter | PASS | 10 | 16.669 | 16.623 | 17.019 | 16.468–18.730 |
| O_cyberui | warm | hierarchical | 50 | open_book | PASS | 10 | 61.362 | 60.782 | 62.101 | 58.904–62.627 |
| O_cyberui | warm | hierarchical | 50 | open_book_minimal | PASS | 10 | 61.668 | 61.065 | 62.908 | 60.377–63.953 |
| O_cyberui | warm | hierarchical | 50 | start_to_home | PASS | 10 | 16.653 | 16.583 | 16.671 | 16.541–16.671 |
| A_stock | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 10.086 | 10.086 | 10.086 | 10.086–10.086 |
| A_stock | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 15.843 | 15.843 | 15.843 | 15.843–15.843 |
| B_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 10.905 | 10.905 | 10.905 | 10.905–10.905 |
| B_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 15.914 | 15.914 | 15.914 | 15.914–15.914 |
| C_simpleui | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 18.174 | 18.174 | 18.174 | 18.174–18.174 |
| C_simpleui | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 41.420 | 41.420 | 41.420 | 41.420–41.420 |
| D_zenos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 17.718 | 17.718 | 17.718 | 17.718–17.718 |
| D_zenos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 14.542 | 14.542 | 14.542 | 14.542–14.542 |
| E_project_title | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 12.916 | 12.916 | 12.916 | 12.916–12.916 |
| E_project_title | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 12.321 | 12.321 | 12.321 | 12.321–12.321 |
| F_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 20.962 | 20.962 | 20.962 | 20.962–20.962 |
| F_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.748 | 32.748 | 32.748 | 32.748–32.748 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 19.084 | 19.084 | 19.084 | 19.084–19.084 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 38.296 | 38.296 | 38.296 | 38.296–38.296 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 15.806 | 15.806 | 15.806 | 15.806–15.806 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 15.310 | 15.310 | 15.310 | 15.310–15.310 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 23.465 | 23.465 | 23.465 | 23.465–23.465 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.699 | 32.699 | 32.699 | 32.699–32.699 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 18.344 | 18.344 | 18.344 | 18.344–18.344 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 32.664 | 32.664 | 32.664 | 32.664–32.664 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 14.153 | 14.153 | 14.153 | 14.153–14.153 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 31.919 | 31.919 | 31.919 | 31.919–31.919 |
| L_project_title_vos | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 22.399 | 22.399 | 22.399 | 22.399–22.399 |
| L_project_title_vos | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 28.035 | 28.035 | 28.035 | 28.035–28.035 |
| N_m1n1mal | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 17.164 | 17.164 | 17.164 | 17.164–17.164 |
| N_m1n1mal | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 16.002 | 16.002 | 16.002 | 16.002–16.002 |
| O_cyberui | steady_init | hierarchical | 2000 | home_to_library | PASS | 1 | 13.776 | 13.776 | 13.776 | 13.776–13.776 |
| O_cyberui | steady_init | hierarchical | 2000 | library_first_render | PASS | 1 | 15.938 | 15.938 | 15.938 | 15.938–15.938 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 235.446 | 231.318 | 236.874 | 230.286–237.231 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 259.621 | 255.801 | 266.184 | 254.846–267.824 |
| A_stock | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 264.439 | 260.405 | 271.492 | 259.397–273.255 |
| A_stock | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 274.089 | 270.624 | 281.649 | 269.758–283.539 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 193.393 | 192.306 | 212.865 | 192.035–217.733 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 217.262 | 216.278 | 242.770 | 216.032–249.146 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 221.940 | 220.240 | 247.870 | 219.814–254.353 |
| A_stock | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 231.759 | 229.627 | 257.735 | 229.094–264.229 |
| A_stock | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 287.042 | 287.042 | 287.042 | 287.042–287.042 |
| A_stock | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3355.523 | 3355.523 | 3355.523 | 3355.523–3355.523 |
| A_stock | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 15611.509 | 15611.509 | 15611.509 | 15611.509–15611.509 |
| A_stock | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 15718.595 | 15718.595 | 15718.595 | 15718.595–15718.595 |
| A_stock | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 214.276 | 214.276 | 214.276 | 214.276–214.276 |
| A_stock | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1162.924 | 1162.924 | 1162.924 | 1162.924–1162.924 |
| A_stock | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 9215.741 | 9215.741 | 9215.741 | 9215.741–9215.741 |
| A_stock | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 9232.968 | 9232.968 | 9232.968 | 9232.968–9232.968 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 232.450 | 232.450 | 232.450 | 232.450–232.450 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 825.067 | 825.067 | 825.067 | 825.067–825.067 |
| A_stock | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5283.029 | 5283.029 | 5283.029 | 5283.029–5283.029 |
| A_stock | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5295.523 | 5295.523 | 5295.523 | 5295.523–5295.523 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 236.078 | 236.078 | 236.078 | 236.078–236.078 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 842.278 | 842.278 | 842.278 | 842.278–842.278 |
| A_stock | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5117.036 | 5117.036 | 5117.036 | 5117.036–5117.036 |
| A_stock | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5130.698 | 5130.698 | 5130.698 | 5130.698–5130.698 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 248.518 | 246.922 | 257.135 | 246.523–259.289 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 273.150 | 272.451 | 285.502 | 272.276–288.590 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 278.771 | 278.228 | 290.782 | 278.092–293.784 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 290.163 | 289.284 | 301.789 | 289.064–304.695 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 200.557 | 197.868 | 221.216 | 197.196–226.381 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 233.767 | 222.648 | 246.857 | 219.868–250.130 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 239.046 | 227.777 | 252.624 | 224.960–256.019 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 249.781 | 238.019 | 263.056 | 235.078–266.374 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 347.612 | 347.612 | 347.612 | 347.612–347.612 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3541.987 | 3541.987 | 3541.987 | 3541.987–3541.987 |
| B_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 34299.013 | 34299.013 | 34299.013 | 34299.013–34299.013 |
| B_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 34379.195 | 34379.195 | 34379.195 | 34379.195–34379.195 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 308.345 | 308.345 | 308.345 | 308.345–308.345 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 2012.617 | 2012.617 | 2012.617 | 2012.617–2012.617 |
| B_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 18925.746 | 18925.746 | 18925.746 | 18925.746–18925.746 |
| B_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 18948.556 | 18948.556 | 18948.556 | 18948.556–18948.556 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 311.037 | 311.037 | 311.037 | 311.037–311.037 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 916.991 | 916.991 | 916.991 | 916.991–916.991 |
| B_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 18995.941 | 18995.941 | 18995.941 | 18995.941–18995.941 |
| B_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 19019.188 | 19019.188 | 19019.188 | 19019.188–19019.188 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 360.715 | 360.715 | 360.715 | 360.715–360.715 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 966.509 | 966.509 | 966.509 | 966.509–966.509 |
| B_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 13999.121 | 13999.121 | 13999.121 | 13999.121–13999.121 |
| B_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 14020.741 | 14020.741 | 14020.741 | 14020.741–14020.741 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 330.851 | 330.675 | 336.835 | 330.631–338.331 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 418.933 | 409.541 | 419.136 | 407.193–419.186 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 429.231 | 420.000 | 431.137 | 417.692–431.613 |
| C_simpleui | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 441.566 | 432.526 | 444.386 | 430.266–445.091 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 285.340 | 276.297 | 294.624 | 274.036–296.945 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 357.962 | 351.761 | 372.065 | 350.211–375.590 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 368.226 | 362.130 | 382.425 | 360.606–385.974 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 380.372 | 374.810 | 394.356 | 373.420–397.851 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 341.657 | 341.657 | 341.657 | 341.657–341.657 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2068.320 | 2068.320 | 2068.320 | 2068.320–2068.320 |
| C_simpleui | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 10169.870 | 10169.870 | 10169.870 | 10169.870–10169.870 |
| C_simpleui | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 10196.771 | 10196.771 | 10196.771 | 10196.771–10196.771 |
| C_simpleui | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 329.247 | 329.247 | 329.247 | 329.247–329.247 |
| C_simpleui | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1737.906 | 1737.906 | 1737.906 | 1737.906–1737.906 |
| C_simpleui | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7923.483 | 7923.483 | 7923.483 | 7923.483–7923.483 |
| C_simpleui | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7956.757 | 7956.757 | 7956.757 | 7956.757–7956.757 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 329.241 | 329.241 | 329.241 | 329.241–329.241 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1635.233 | 1635.233 | 1635.233 | 1635.233–1635.233 |
| C_simpleui | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6797.913 | 6797.913 | 6797.913 | 6797.913–6797.913 |
| C_simpleui | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6813.357 | 6813.357 | 6813.357 | 6813.357–6813.357 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 322.571 | 322.571 | 322.571 | 322.571–322.571 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1650.483 | 1650.483 | 1650.483 | 1650.483–1650.483 |
| C_simpleui | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6690.568 | 6690.568 | 6690.568 | 6690.568–6690.568 |
| C_simpleui | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6705.477 | 6705.477 | 6705.477 | 6705.477–6705.477 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 327.531 | 326.153 | 329.821 | 325.808–330.393 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 372.951 | 372.911 | 378.936 | 372.901–380.433 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 381.046 | 380.495 | 386.735 | 380.357–388.157 |
| D_zenos | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 392.246 | 392.225 | 398.394 | 392.219–399.931 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 257.720 | 255.253 | 280.648 | 254.637–286.380 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 294.175 | 293.937 | 315.066 | 293.877–320.288 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 300.281 | 299.885 | 321.115 | 299.786–326.324 |
| D_zenos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 310.427 | 310.162 | 331.803 | 310.096–337.147 |
| D_zenos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 333.729 | 333.729 | 333.729 | 333.729–333.729 |
| D_zenos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1454.154 | 1454.154 | 1454.154 | 1454.154–1454.154 |
| D_zenos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 8804.512 | 8804.512 | 8804.512 | 8804.512–8804.512 |
| D_zenos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 8823.885 | 8823.885 | 8823.885 | 8823.885–8823.885 |
| D_zenos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 345.673 | 345.673 | 345.673 | 345.673–345.673 |
| D_zenos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1399.369 | 1399.369 | 1399.369 | 1399.369–1399.369 |
| D_zenos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 7711.542 | 7711.542 | 7711.542 | 7711.542–7711.542 |
| D_zenos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7727.119 | 7727.119 | 7727.119 | 7727.119–7727.119 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 331.193 | 331.193 | 331.193 | 331.193–331.193 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1345.211 | 1345.211 | 1345.211 | 1345.211–1345.211 |
| D_zenos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6253.025 | 6253.025 | 6253.025 | 6253.025–6253.025 |
| D_zenos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6270.592 | 6270.592 | 6270.592 | 6270.592–6270.592 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 309.780 | 309.780 | 309.780 | 309.780–309.780 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1328.125 | 1328.125 | 1328.125 | 1328.125–1328.125 |
| D_zenos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5966.523 | 5966.523 | 5966.523 | 5966.523–5966.523 |
| D_zenos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5982.687 | 5982.687 | 5982.687 | 5982.687–5982.687 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 203.516 | 202.741 | 208.813 | 202.547–210.137 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 234.451 | 234.076 | 238.842 | 233.982–239.940 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 239.853 | 239.238 | 243.788 | 239.085–244.772 |
| E_project_title | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 249.527 | 248.882 | 253.610 | 248.721–254.631 |
| E_project_title | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 263.000 | 263.000 | 263.000 | 263.000–263.000 |
| E_project_title | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1962.453 | 1962.453 | 1962.453 | 1962.453–1962.453 |
| E_project_title | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 11261.797 | 11261.797 | 11261.797 | 11261.797–11261.797 |
| E_project_title | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 11276.830 | 11276.830 | 11276.830 | 11276.830–11276.830 |
| E_project_title | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 226.459 | 226.459 | 226.459 | 226.459–226.459 |
| E_project_title | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 943.130 | 943.130 | 943.130 | 943.130–943.130 |
| E_project_title | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 6903.374 | 6903.374 | 6903.374 | 6903.374–6903.374 |
| E_project_title | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6927.246 | 6927.246 | 6927.246 | 6927.246–6927.246 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 211.003 | 211.003 | 211.003 | 211.003–211.003 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 813.058 | 813.058 | 813.058 | 813.058–813.058 |
| E_project_title | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5072.221 | 5072.221 | 5072.221 | 5072.221–5072.221 |
| E_project_title | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5085.054 | 5085.054 | 5085.054 | 5085.054–5085.054 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 220.845 | 220.845 | 220.845 | 220.845–220.845 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 819.191 | 819.191 | 819.191 | 819.191–819.191 |
| E_project_title | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5111.641 | 5111.641 | 5111.641 | 5111.641–5111.641 |
| E_project_title | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5123.451 | 5123.451 | 5123.451 | 5123.451–5123.451 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 200.070 | 197.493 | 213.980 | 196.849–217.458 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 261.041 | 258.944 | 272.495 | 258.420–275.359 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 265.801 | 263.896 | 277.163 | 263.420–280.003 |
| F_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 275.986 | 273.913 | 287.284 | 273.394–290.109 |
| F_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 299.865 | 299.865 | 299.865 | 299.865–299.865 |
| F_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2945.053 | 2945.053 | 2945.053 | 2945.053–2945.053 |
| F_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 14392.413 | 14392.413 | 14392.413 | 14392.413–14392.413 |
| F_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 14409.117 | 14409.117 | 14409.117 | 14409.117–14409.117 |
| F_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 309.696 | 309.696 | 309.696 | 309.696–309.696 |
| F_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1757.954 | 1757.954 | 1757.954 | 1757.954–1757.954 |
| F_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 9358.585 | 9358.585 | 9358.585 | 9358.585–9358.585 |
| F_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 9372.721 | 9372.721 | 9372.721 | 9372.721–9372.721 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 234.705 | 234.705 | 234.705 | 234.705–234.705 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1428.861 | 1428.861 | 1428.861 | 1428.861–1428.861 |
| F_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6496.944 | 6496.944 | 6496.944 | 6496.944–6496.944 |
| F_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6511.217 | 6511.217 | 6511.217 | 6511.217–6511.217 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 238.675 | 238.675 | 238.675 | 238.675–238.675 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1429.577 | 1429.577 | 1429.577 | 1429.577–1429.577 |
| F_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5743.044 | 5743.044 | 5743.044 | 5743.044–5743.044 |
| F_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5755.333 | 5755.333 | 5755.333 | 5755.333–5755.333 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 270.706 | 267.778 | 289.084 | 267.045–293.679 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 347.920 | 347.330 | 360.010 | 347.182–363.033 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 357.268 | 356.753 | 369.705 | 356.625–372.815 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 369.386 | 369.050 | 382.009 | 368.966–385.165 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 473.263 | 473.263 | 473.263 | 473.263–473.263 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2241.236 | 2241.236 | 2241.236 | 2241.236–2241.236 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 23019.260 | 23019.260 | 23019.260 | 23019.260–23019.260 |
| G_simpleui_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 23074.296 | 23074.296 | 23074.296 | 23074.296–23074.296 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 363.182 | 363.182 | 363.182 | 363.182–363.182 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1758.462 | 1758.462 | 1758.462 | 1758.462–1758.462 |
| G_simpleui_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 16766.755 | 16766.755 | 16766.755 | 16766.755–16766.755 |
| G_simpleui_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 16805.218 | 16805.218 | 16805.218 | 16805.218–16805.218 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 460.349 | 460.349 | 460.349 | 460.349–460.349 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1776.089 | 1776.089 | 1776.089 | 1776.089–1776.089 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19651.881 | 19651.881 | 19651.881 | 19651.881–19651.881 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21751.642 | 21751.642 | 21751.642 | 21751.642–21751.642 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 462.297 | 462.297 | 462.297 | 462.297–462.297 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1789.258 | 1789.258 | 1789.258 | 1789.258–1789.258 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 15054.610 | 15054.610 | 15054.610 | 15054.610–15054.610 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15078.505 | 15078.505 | 15078.505 | 15078.505–15078.505 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 255.401 | 255.110 | 276.581 | 255.037–281.876 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 293.567 | 286.925 | 311.681 | 285.265–316.210 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 299.544 | 292.819 | 317.651 | 291.138–322.178 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 310.501 | 303.519 | 328.383 | 301.773–332.854 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 362.634 | 362.634 | 362.634 | 362.634–362.634 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1495.450 | 1495.450 | 1495.450 | 1495.450–1495.450 |
| H_zenos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 21324.393 | 21324.393 | 21324.393 | 21324.393–21324.393 |
| H_zenos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21371.534 | 21371.534 | 21371.534 | 21371.534–21371.534 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 343.737 | 343.737 | 343.737 | 343.737–343.737 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1406.642 | 1406.642 | 1406.642 | 1406.642–1406.642 |
| H_zenos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 15262.186 | 15262.186 | 15262.186 | 15262.186–15262.186 |
| H_zenos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15284.299 | 15284.299 | 15284.299 | 15284.299–15284.299 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 342.737 | 342.737 | 342.737 | 342.737–342.737 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1362.148 | 1362.148 | 1362.148 | 1362.148–1362.148 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 17715.857 | 17715.857 | 17715.857 | 17715.857–17715.857 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 17742.257 | 17742.257 | 17742.257 | 17742.257–17742.257 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 424.241 | 424.241 | 424.241 | 424.241–424.241 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1436.665 | 1436.665 | 1436.665 | 1436.665–1436.665 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 13864.617 | 13864.617 | 13864.617 | 13864.617–13864.617 |
| H_zenos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 13887.021 | 13887.021 | 13887.021 | 13887.021–13887.021 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 218.307 | 217.813 | 231.778 | 217.689–235.146 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 281.957 | 281.922 | 295.874 | 281.913–299.353 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 287.928 | 287.374 | 301.185 | 287.235–304.499 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 299.043 | 298.053 | 311.874 | 297.805–315.082 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 335.001 | 335.001 | 335.001 | 335.001–335.001 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 3065.172 | 3065.172 | 3065.172 | 3065.172–3065.172 |
| I_vos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 33142.282 | 33142.282 | 33142.282 | 33142.282–33142.282 |
| I_vos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 33191.801 | 33191.801 | 33191.801 | 33191.801–33191.801 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 257.733 | 257.733 | 257.733 | 257.733–257.733 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1637.878 | 1637.878 | 1637.878 | 1637.878–1637.878 |
| I_vos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 17884.987 | 17884.987 | 17884.987 | 17884.987–17884.987 |
| I_vos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 17904.577 | 17904.577 | 17904.577 | 17904.577–17904.577 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 376.598 | 376.598 | 376.598 | 376.598–376.598 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1574.015 | 1574.015 | 1574.015 | 1574.015–1574.015 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19521.441 | 19521.441 | 19521.441 | 19521.441–19521.441 |
| I_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 19543.984 | 19543.984 | 19543.984 | 19543.984–19543.984 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 374.739 | 374.739 | 374.739 | 374.739–374.739 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1574.295 | 1574.295 | 1574.295 | 1574.295–1574.295 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 14697.112 | 14697.112 | 14697.112 | 14697.112–14697.112 |
| I_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 14716.094 | 14716.094 | 14716.094 | 14716.094–14716.094 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 272.918 | 271.051 | 288.911 | 270.584–292.910 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 348.156 | 335.949 | 361.597 | 332.897–364.957 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 357.460 | 345.263 | 370.781 | 342.214–374.111 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 368.870 | 357.085 | 382.116 | 354.139–385.428 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 344.628 | 344.628 | 344.628 | 344.628–344.628 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2018.968 | 2018.968 | 2018.968 | 2018.968–2018.968 |
| J_simpleui_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 12166.687 | 12166.687 | 12166.687 | 12166.687–12166.687 |
| J_simpleui_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 12184.425 | 12184.425 | 12184.425 | 12184.425–12184.425 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 327.683 | 327.683 | 327.683 | 327.683–327.683 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1574.975 | 1574.975 | 1574.975 | 1574.975–1574.975 |
| J_simpleui_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 9434.354 | 9434.354 | 9434.354 | 9434.354–9434.354 |
| J_simpleui_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 9460.853 | 9460.853 | 9460.853 | 9460.853–9460.853 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 358.948 | 358.948 | 358.948 | 358.948–358.948 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1604.088 | 1604.088 | 1604.088 | 1604.088–1604.088 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 7553.052 | 7553.052 | 7553.052 | 7553.052–7553.052 |
| J_simpleui_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 7568.233 | 7568.233 | 7568.233 | 7568.233–7568.233 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 358.218 | 358.218 | 358.218 | 358.218–358.218 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1561.191 | 1561.191 | 1561.191 | 1561.191–1561.191 |
| J_simpleui_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 7386.181 | 7386.181 | 7386.181 | 7386.181–7386.181 |
| J_simpleui_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 7400.953 | 7400.953 | 7400.953 | 7400.953–7400.953 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 277.276 | 269.857 | 291.065 | 268.002–294.512 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 346.443 | 334.463 | 357.556 | 331.469–360.335 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 355.398 | 343.400 | 366.718 | 340.400–369.548 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 367.510 | 355.545 | 379.421 | 352.554–382.399 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 519.158 | 519.158 | 519.158 | 519.158–519.158 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2430.204 | 2430.204 | 2430.204 | 2430.204–2430.204 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 27018.098 | 27018.098 | 27018.098 | 27018.098–27018.098 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 27067.911 | 27067.911 | 27067.911 | 27067.911–27067.911 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 341.745 | 341.745 | 341.745 | 341.745–341.745 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1584.410 | 1584.410 | 1584.410 | 1584.410–1584.410 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 18264.082 | 18264.082 | 18264.082 | 18264.082–18264.082 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 18289.845 | 18289.845 | 18289.845 | 18289.845–18289.845 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 341.756 | 341.756 | 341.756 | 341.756–341.756 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1533.559 | 1533.559 | 1533.559 | 1533.559–1533.559 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 19228.920 | 19228.920 | 19228.920 | 19228.920–19228.920 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 21572.496 | 21572.496 | 21572.496 | 21572.496–21572.496 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 462.117 | 462.117 | 462.117 | 462.117–462.117 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1656.036 | 1656.036 | 1656.036 | 1656.036–1656.036 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 15834.592 | 15834.592 | 15834.592 | 15834.592–15834.592 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 15855.197 | 15855.197 | 15855.197 | 15855.197–15855.197 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 218.382 | 216.544 | 225.309 | 216.084–227.041 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 280.056 | 279.766 | 282.916 | 279.693–283.631 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 285.876 | 285.875 | 288.349 | 285.875–288.967 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 295.809 | 295.762 | 298.549 | 295.751–299.235 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 315.767 | 315.767 | 315.767 | 315.767–315.767 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 2973.997 | 2973.997 | 2973.997 | 2973.997–2973.997 |
| L_project_title_vos | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 14334.043 | 14334.043 | 14334.043 | 14334.043–14334.043 |
| L_project_title_vos | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 14355.278 | 14355.278 | 14355.278 | 14355.278–14355.278 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.302 | 248.302 | 248.302 | 248.302–248.302 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1599.030 | 1599.030 | 1599.030 | 1599.030–1599.030 |
| L_project_title_vos | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 8645.693 | 8645.693 | 8645.693 | 8645.693–8645.693 |
| L_project_title_vos | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 8660.001 | 8660.001 | 8660.001 | 8660.001–8660.001 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 244.009 | 244.009 | 244.009 | 244.009–244.009 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1443.678 | 1443.678 | 1443.678 | 1443.678–1443.678 |
| L_project_title_vos | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 6690.936 | 6690.936 | 6690.936 | 6690.936–6690.936 |
| L_project_title_vos | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6705.126 | 6705.126 | 6705.126 | 6705.126–6705.126 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 237.037 | 237.037 | 237.037 | 237.037–237.037 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1427.162 | 1427.162 | 1427.162 | 1427.162–1427.162 |
| L_project_title_vos | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 6427.073 | 6427.073 | 6427.073 | 6427.073–6427.073 |
| L_project_title_vos | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6440.452 | 6440.452 | 6440.452 | 6440.452–6440.452 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 249.262 | 248.128 | 262.271 | 247.844–265.523 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 300.148 | 299.099 | 313.381 | 298.837–316.689 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 305.148 | 304.093 | 318.674 | 303.829–322.056 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 315.384 | 314.155 | 328.800 | 313.848–332.154 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 207.727 | 206.895 | 227.000 | 206.687–231.819 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 232.284 | 231.658 | 258.645 | 231.502–265.235 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 236.978 | 236.617 | 263.411 | 236.526–270.019 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 246.642 | 246.596 | 273.409 | 246.585–280.100 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 323.585 | 323.585 | 323.585 | 323.585–323.585 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 922.574 | 922.574 | 922.574 | 922.574–922.574 |
| N_m1n1mal | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 8769.744 | 8769.744 | 8769.744 | 8769.744–8769.744 |
| N_m1n1mal | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 8787.692 | 8787.692 | 8787.692 | 8787.692–8787.692 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 272.469 | 272.469 | 272.469 | 272.469–272.469 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 871.380 | 871.380 | 871.380 | 871.380–871.380 |
| N_m1n1mal | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 6421.958 | 6421.958 | 6421.958 | 6421.958–6421.958 |
| N_m1n1mal | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 6436.232 | 6436.232 | 6436.232 | 6436.232–6436.232 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 269.944 | 269.944 | 269.944 | 269.944–269.944 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 871.041 | 871.041 | 871.041 | 871.041–871.041 |
| N_m1n1mal | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5286.799 | 5286.799 | 5286.799 | 5286.799–5286.799 |
| N_m1n1mal | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5301.369 | 5301.369 | 5301.369 | 5301.369–5301.369 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 250.614 | 250.614 | 250.614 | 250.614–250.614 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 851.689 | 851.689 | 851.689 | 851.689–851.689 |
| N_m1n1mal | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 5081.294 | 5081.294 | 5081.294 | 5081.294–5081.294 |
| N_m1n1mal | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5095.609 | 5095.609 | 5095.609 | 5095.609–5095.609 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 254.153 | 252.724 | 259.834 | 252.367–261.255 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 302.334 | 300.723 | 303.996 | 300.320–304.412 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 308.418 | 306.350 | 310.102 | 305.834–310.523 |
| O_cyberui | first_run_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 322.342 | 319.222 | 323.482 | 318.442–323.767 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 3 | 200.910 | 198.258 | 217.127 | 197.596–221.181 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 3 | 223.434 | 219.468 | 244.757 | 218.476–250.087 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:complete_marker_ms | PASS | 3 | 228.843 | 224.972 | 250.489 | 224.004–255.901 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 3 | 239.333 | 235.171 | 261.225 | 234.131–266.698 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 261.127 | 261.127 | 261.127 | 261.127–261.127 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1299.745 | 1299.745 | 1299.745 | 1299.745–1299.745 |
| O_cyberui | warm | flat | 2000 | process:complete_marker_ms | PASS | 1 | 6791.639 | 6791.639 | 6791.639 | 6791.639–6791.639 |
| O_cyberui | warm | flat | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 6806.834 | 6806.834 | 6806.834 | 6806.834–6806.834 |
| O_cyberui | warm | flat | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 247.142 | 247.142 | 247.142 | 247.142–247.142 |
| O_cyberui | warm | flat | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1248.037 | 1248.037 | 1248.037 | 1248.037–1248.037 |
| O_cyberui | warm | flat | 50 | process:complete_marker_ms | PASS | 1 | 5701.513 | 5701.513 | 5701.513 | 5701.513–5701.513 |
| O_cyberui | warm | flat | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 5714.490 | 5714.490 | 5714.490 | 5714.490–5714.490 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 252.010 | 252.010 | 252.010 | 252.010–252.010 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 1283.388 | 1283.388 | 1283.388 | 1283.388–1283.388 |
| O_cyberui | warm | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 5213.475 | 5213.475 | 5213.475 | 5213.475–5213.475 |
| O_cyberui | warm | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 5229.391 | 5229.391 | 5229.391 | 5229.391–5229.391 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_ui_ready_ms | PASS | 1 | 255.801 | 255.801 | 255.801 | 255.801–255.801 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_library_ready_ms | PASS | 1 | 1252.304 | 1252.304 | 1252.304 | 1252.304–1252.304 |
| O_cyberui | warm | hierarchical | 50 | process:complete_marker_ms | PASS | 1 | 4946.678 | 4946.678 | 4946.678 | 4946.678–4946.678 |
| O_cyberui | warm | hierarchical | 50 | process:spawn_to_process_exit_ms | PASS | 1 | 4959.114 | 4959.114 | 4959.114 | 4959.114–4959.114 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 234.366 | 234.366 | 234.366 | 234.366–234.366 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 266.564 | 266.564 | 266.564 | 266.564–266.564 |
| A_stock | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 271.786 | 271.786 | 271.786 | 271.786–271.786 |
| A_stock | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 281.343 | 281.343 | 281.343 | 281.343–281.343 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 253.039 | 253.039 | 253.039 | 253.039–253.039 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 285.930 | 285.930 | 285.930 | 285.930–285.930 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 291.328 | 291.328 | 291.328 | 291.328–291.328 |
| B_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 302.512 | 302.512 | 302.512 | 302.512–302.512 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 362.834 | 362.834 | 362.834 | 362.834–362.834 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 446.706 | 446.706 | 446.706 | 446.706–446.706 |
| C_simpleui | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 457.352 | 457.352 | 457.352 | 457.352–457.352 |
| C_simpleui | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 470.148 | 470.148 | 470.148 | 470.148–470.148 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 331.302 | 331.302 | 331.302 | 331.302–331.302 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 380.307 | 380.307 | 380.307 | 380.307–380.307 |
| D_zenos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 387.691 | 387.691 | 387.691 | 387.691–387.691 |
| D_zenos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 398.755 | 398.755 | 398.755 | 398.755–398.755 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 229.954 | 229.954 | 229.954 | 229.954–229.954 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 261.285 | 261.285 | 261.285 | 261.285–261.285 |
| E_project_title | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 266.603 | 266.603 | 266.603 | 266.603–266.603 |
| E_project_title | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 276.316 | 276.316 | 276.316 | 276.316–276.316 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 234.732 | 234.732 | 234.732 | 234.732–234.732 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 293.524 | 293.524 | 293.524 | 293.524–293.524 |
| F_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 298.308 | 298.308 | 298.308 | 298.308–298.308 |
| F_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 308.000 | 308.000 | 308.000 | 308.000–308.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 461.804 | 461.804 | 461.804 | 461.804–461.804 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 544.969 | 544.969 | 544.969 | 544.969–544.969 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 554.773 | 554.773 | 554.773 | 554.773–554.773 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 567.818 | 567.818 | 567.818 | 567.818–567.818 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 433.254 | 433.254 | 433.254 | 433.254–433.254 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 483.543 | 483.543 | 483.543 | 483.543–483.543 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 490.941 | 490.941 | 490.941 | 490.941–490.941 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 503.309 | 503.309 | 503.309 | 503.309–503.309 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 378.603 | 378.603 | 378.603 | 378.603–378.603 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 440.375 | 440.375 | 440.375 | 440.375–440.375 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 445.777 | 445.777 | 445.777 | 445.777–445.777 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 456.977 | 456.977 | 456.977 | 456.977–456.977 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 329.913 | 329.913 | 329.913 | 329.913–329.913 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 402.264 | 402.264 | 402.264 | 402.264–402.264 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 411.795 | 411.795 | 411.795 | 411.795–411.795 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 423.794 | 423.794 | 423.794 | 423.794–423.794 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 470.753 | 470.753 | 470.753 | 470.753–470.753 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 538.464 | 538.464 | 538.464 | 538.464–538.464 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 547.779 | 547.779 | 547.779 | 547.779–547.779 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 562.421 | 562.421 | 562.421 | 562.421–562.421 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 240.963 | 240.963 | 240.963 | 240.963–240.963 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 296.128 | 296.128 | 296.128 | 296.128–296.128 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 301.531 | 301.531 | 301.531 | 301.531–301.531 |
| L_project_title_vos | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 311.762 | 311.762 | 311.762 | 311.762–311.762 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 248.850 | 248.850 | 248.850 | 248.850–248.850 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 299.875 | 299.875 | 299.875 | 299.875–299.875 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 304.796 | 304.796 | 304.796 | 304.796–304.796 |
| N_m1n1mal | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 315.276 | 315.276 | 315.276 | 315.276–315.276 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_ui_ready_ms | PASS | 1 | 261.679 | 261.679 | 261.679 | 261.679–261.679 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_library_ready_ms | PASS | 1 | 303.240 | 303.240 | 303.240 | 303.240–303.240 |
| O_cyberui | steady_init | hierarchical | 2000 | process:complete_marker_ms | PASS | 1 | 308.961 | 308.961 | 308.961 | 308.961–308.961 |
| O_cyberui | steady_init | hierarchical | 2000 | process:spawn_to_process_exit_ms | PASS | 1 | 322.027 | 322.027 | 322.027 | 322.027–322.027 |

## Memory Checkpoints

| Stack | Mode | Dataset | Books | Checkpoint | Status | Processes | n | Forced-GC Live Heap Median KiB | p90 KiB | Min–max KiB | Natural Heap Median KiB | RSS Median KiB |
|:--|:--|:--|--:|:--|:--|--:|--:|--:|--:|:--|--:|--:|
| A_stock | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8428.724 | 8441.655 | 8419.161–8444.888 | 14821.298 | 85536.000 |
| A_stock | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8538.087 | 8542.756 | 8516.028–8543.923 | 9223.655 | 85568.000 |
| A_stock | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8376.396 | 8389.336 | 8336.239–8392.571 | 13686.876 | 80272.000 |
| A_stock | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8371.478 | 8383.453 | 8343.778–8386.446 | 9068.517 | 80304.000 |
| A_stock | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11009.872 | 11009.872 | 11009.872–11009.872 | 17038.065 | 89392.000 |
| A_stock | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 26019.892 | 26019.892 | 26019.892–26019.892 | 41844.342 | 199184.000 |
| A_stock | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 23046.844 | 23046.844 | 23046.844–23046.844 | 25945.419 | 215136.000 |
| A_stock | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 8786.974 | 8786.974 | 8786.974–8786.974 | 14468.826 | 84608.000 |
| A_stock | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 26571.310 | 26571.310 | 26571.310–26571.310 | 26585.771 | 131280.000 |
| A_stock | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 19490.406 | 19490.406 | 19490.406–19490.406 | 19513.477 | 179712.000 |
| A_stock | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8458.989 | 8458.989 | 8458.989–8458.989 | 12529.757 | 83536.000 |
| A_stock | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8454.802 | 8454.802 | 8454.802–8454.802 | 8466.333 | 87888.000 |
| A_stock | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12110.876 | 12110.876 | 12110.876–12110.876 | 20236.114 | 121280.000 |
| A_stock | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 8482.712 | 8482.712 | 8482.712–8482.712 | 14849.742 | 85632.000 |
| A_stock | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 8379.040 | 8379.040 | 8379.040–8379.040 | 8475.185 | 88848.000 |
| A_stock | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11830.356 | 11830.356 | 11830.356–11830.356 | 20168.785 | 123824.000 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9280.781 | 9309.809 | 9222.375–9317.066 | 16975.994 | 87792.000 |
| B_bookshelf | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9282.902 | 9359.630 | 9241.348–9378.812 | 10052.655 | 87792.000 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8911.096 | 8918.493 | 8846.299–8920.342 | 14283.034 | 82048.000 |
| B_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8866.916 | 8870.675 | 8818.975–8871.615 | 9623.651 | 82528.000 |
| B_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11734.301 | 11734.301 | 11734.301–11734.301 | 20149.985 | 90880.000 |
| B_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 26885.170 | 26885.170 | 26885.170–26885.170 | 32557.577 | 172736.000 |
| B_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 31334.637 | 31334.637 | 31334.637–31334.637 | 32680.535 | 373024.000 |
| B_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9500.551 | 9500.551 | 9500.551–9500.551 | 11394.918 | 86784.000 |
| B_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 24904.777 | 24904.777 | 24904.777–24904.777 | 36292.759 | 150000.000 |
| B_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 20903.691 | 20903.691 | 20903.691–20903.691 | 22354.316 | 286224.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9094.672 | 9094.672 | 9094.672–9094.672 | 10762.969 | 85456.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9010.141 | 9010.141 | 9010.141–9010.141 | 9021.672 | 88448.000 |
| B_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 18311.270 | 18311.270 | 18311.270–18311.270 | 41120.008 | 271952.000 |
| B_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9165.773 | 9165.773 | 9165.773–9165.773 | 10752.619 | 85472.000 |
| B_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9026.836 | 9026.836 | 9026.836–9026.836 | 9038.367 | 88912.000 |
| B_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 16513.617 | 16513.617 | 16513.617–16513.617 | 38230.615 | 246496.000 |
| C_simpleui | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13680.898 | 13695.636 | 13601.668–13699.320 | 21883.366 | 94384.000 |
| C_simpleui | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14124.790 | 14126.009 | 14042.673–14126.313 | 19351.688 | 97216.000 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13282.116 | 13305.663 | 13266.851–13311.550 | 17942.434 | 86912.000 |
| C_simpleui | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13789.426 | 13898.951 | 13770.754–13926.332 | 18754.349 | 92720.000 |
| C_simpleui | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 13916.449 | 13916.449 | 13916.449–13916.449 | 22423.709 | 94768.000 |
| C_simpleui | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 16982.021 | 16982.021 | 16982.021–16982.021 | 26373.319 | 115952.000 |
| C_simpleui | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 20206.814 | 20206.814 | 20206.814–20206.814 | 20236.893 | 147632.000 |
| C_simpleui | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 13695.840 | 13695.840 | 13695.840–13695.840 | 21853.764 | 94800.000 |
| C_simpleui | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14445.298 | 14445.298 | 14445.298–14445.298 | 15670.753 | 105520.000 |
| C_simpleui | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 17676.803 | 17676.803 | 17676.803–17676.803 | 20566.038 | 139824.000 |
| C_simpleui | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 13611.773 | 13611.773 | 13611.773–13611.773 | 21791.666 | 94160.000 |
| C_simpleui | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 13972.368 | 13972.368 | 13972.368–13972.368 | 20403.841 | 109056.000 |
| C_simpleui | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 16155.611 | 16155.611 | 16155.611–16155.611 | 29254.421 | 140352.000 |
| C_simpleui | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13631.047 | 13631.047 | 13631.047–13631.047 | 20062.443 | 92384.000 |
| C_simpleui | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 13947.188 | 13947.188 | 13947.188–13947.188 | 13993.309 | 106752.000 |
| C_simpleui | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 15855.131 | 15855.131 | 15855.131–15855.131 | 29039.816 | 139664.000 |
| D_zenos | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14380.406 | 14383.372 | 14332.414–14384.113 | 21128.767 | 93648.000 |
| D_zenos | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14776.613 | 14778.460 | 14691.492–14778.922 | 15978.385 | 98080.000 |
| D_zenos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 12657.920 | 12658.414 | 12655.814–12658.537 | 18303.456 | 87312.000 |
| D_zenos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13011.959 | 13036.031 | 12932.600–13042.049 | 13911.710 | 89856.000 |
| D_zenos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14335.988 | 14335.988 | 14335.988–14335.988 | 20479.529 | 93568.000 |
| D_zenos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 19521.360 | 19521.360 | 19521.360–19521.360 | 24984.251 | 133216.000 |
| D_zenos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 24511.637 | 24511.637 | 24511.637–24511.637 | 24540.418 | 169920.000 |
| D_zenos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 12709.648 | 12709.648 | 12709.648–12709.648 | 14542.859 | 94480.000 |
| D_zenos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14813.028 | 14813.028 | 14813.028–14813.028 | 23397.308 | 110560.000 |
| D_zenos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 17997.441 | 17997.441 | 17997.441–17997.441 | 18020.453 | 155872.000 |
| D_zenos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14372.344 | 14372.344 | 14372.344–14372.344 | 21276.085 | 93712.000 |
| D_zenos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 16176.966 | 16176.966 | 16176.966–16176.966 | 31725.388 | 115888.000 |
| D_zenos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 21691.793 | 21691.793 | 21691.793–21691.793 | 31730.335 | 157312.000 |
| D_zenos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 12747.672 | 12747.672 | 12747.672–12747.672 | 20972.184 | 94448.000 |
| D_zenos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14606.384 | 14606.384 | 14606.384–14606.384 | 30257.003 | 115824.000 |
| D_zenos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 19298.438 | 19298.438 | 19298.438–19298.438 | 28776.321 | 145776.000 |
| E_project_title | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 8569.302 | 8575.764 | 8509.856–8577.380 | 11651.649 | 81792.000 |
| E_project_title | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 8508.767 | 8510.176 | 8507.063–8510.528 | 9424.826 | 82720.000 |
| E_project_title | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 11440.845 | 11440.845 | 11440.845–11440.845 | 18135.871 | 91456.000 |
| E_project_title | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 11344.884 | 11344.884 | 11344.884–11344.884 | 18416.947 | 109792.000 |
| E_project_title | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 15633.326 | 15633.326 | 15633.326–15633.326 | 17186.049 | 141280.000 |
| E_project_title | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 8878.669 | 8878.669 | 8878.669–8878.669 | 16136.481 | 89136.000 |
| E_project_title | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 8885.981 | 8885.981 | 8885.981–8885.981 | 11932.005 | 107408.000 |
| E_project_title | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 13827.795 | 13827.795 | 13827.795–13827.795 | 15559.532 | 145024.000 |
| E_project_title | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8586.024 | 8586.024 | 8586.024–8586.024 | 15126.910 | 86208.000 |
| E_project_title | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8607.970 | 8607.970 | 8607.970–8607.970 | 9033.878 | 94144.000 |
| E_project_title | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12211.339 | 12211.339 | 12211.339–12211.339 | 20553.215 | 128064.000 |
| E_project_title | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 8618.927 | 8618.927 | 8618.927–8618.927 | 15072.345 | 85344.000 |
| E_project_title | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 8561.231 | 8561.231 | 8561.231–8561.231 | 9076.566 | 95264.000 |
| E_project_title | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11827.683 | 11827.683 | 11827.683–11827.683 | 20377.066 | 124800.000 |
| F_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9044.642 | 9047.660 | 9025.974–9048.415 | 14901.044 | 82976.000 |
| F_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9057.243 | 9067.431 | 9027.048–9069.978 | 9915.288 | 82992.000 |
| F_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12247.845 | 12247.845 | 12247.845–12247.845 | 20386.090 | 91840.000 |
| F_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 20981.731 | 20981.731 | 20981.731–20981.731 | 45068.984 | 145168.000 |
| F_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 17274.742 | 17274.742 | 17274.742–17274.742 | 18781.965 | 168336.000 |
| F_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9521.060 | 9521.060 | 9521.060–9521.060 | 10502.735 | 87056.000 |
| F_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 24156.739 | 24156.739 | 24156.739–24156.739 | 37210.788 | 151424.000 |
| F_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12761.906 | 12761.906 | 12761.906–12761.906 | 12795.773 | 164768.000 |
| F_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9096.755 | 9096.755 | 9096.755–9096.755 | 10006.316 | 87504.000 |
| F_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9064.333 | 9064.333 | 9064.333–9064.333 | 9618.288 | 87760.000 |
| F_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12162.406 | 12162.406 | 12162.406–12162.406 | 23355.836 | 129472.000 |
| F_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9043.903 | 9043.903 | 9043.903–9043.903 | 10200.293 | 87088.000 |
| F_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9111.368 | 9111.368 | 9111.368–9111.368 | 9570.021 | 87776.000 |
| F_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 13005.789 | 13005.789 | 13005.789–13005.789 | 19309.157 | 119072.000 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13760.188 | 13805.204 | 13734.384–13816.458 | 19083.590 | 87520.000 |
| G_simpleui_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14290.229 | 14450.832 | 14250.924–14490.982 | 19262.243 | 91392.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14303.336 | 14303.336 | 14303.336–14303.336 | 17453.948 | 94208.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 17044.442 | 17044.442 | 17044.442–17044.442 | 26523.338 | 117760.000 |
| G_simpleui_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 27813.549 | 27813.549 | 27813.549–27813.549 | 27842.592 | 272832.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14202.758 | 14202.758 | 14202.758–14202.758 | 16911.640 | 93440.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15028.403 | 15028.403 | 15028.403–15028.403 | 15185.319 | 105568.000 |
| G_simpleui_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 21287.162 | 21287.162 | 21287.162–21287.162 | 24715.416 | 248976.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14302.328 | 14302.328 | 14302.328–14302.328 | 22999.269 | 95632.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14438.056 | 14438.056 | 14438.056–14438.056 | 14549.255 | 107808.000 |
| G_simpleui_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 23307.615 | 23307.615 | 23307.615–23307.615 | 28415.076 | 286560.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14314.012 | 14314.012 | 14314.012–14314.012 | 23163.146 | 95648.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14521.931 | 14521.931 | 14521.931–14521.931 | 14665.735 | 108096.000 |
| G_simpleui_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 22546.506 | 22546.506 | 22546.506–22546.506 | 46737.136 | 274208.000 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13061.109 | 13150.306 | 13055.555–13172.605 | 19115.432 | 88240.000 |
| H_zenos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 13472.984 | 13483.513 | 13460.879–13486.145 | 14383.575 | 90752.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14977.672 | 14977.672 | 14977.672–14977.672 | 22467.407 | 94752.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 21066.599 | 21066.599 | 21066.599–21066.599 | 53827.802 | 135024.000 |
| H_zenos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 29973.883 | 29973.883 | 29973.883–29973.883 | 30957.998 | 290560.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 13361.594 | 13361.594 | 13361.594–13361.594 | 17040.325 | 93408.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15311.356 | 15311.356 | 15311.356–15311.356 | 23176.396 | 111824.000 |
| H_zenos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 22598.012 | 22598.012 | 22598.012–22598.012 | 22620.852 | 264304.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15129.309 | 15129.309 | 15129.309–15129.309 | 23160.419 | 95344.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 18299.056 | 18299.056 | 18299.056–18299.056 | 28481.074 | 113328.000 |
| H_zenos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 28091.809 | 28091.809 | 28091.809–28091.809 | 43090.283 | 296176.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 13382.680 | 13382.680 | 13382.680–13382.680 | 17218.361 | 93072.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 15200.931 | 15200.931 | 15200.931–15200.931 | 30748.893 | 114560.000 |
| H_zenos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 23802.305 | 23802.305 | 23802.305–23802.305 | 38850.942 | 262016.000 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9502.937 | 9532.268 | 9473.351–9539.601 | 15614.487 | 84544.000 |
| I_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9518.511 | 9543.536 | 9465.187–9549.792 | 10414.770 | 84560.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12884.677 | 12884.677 | 12884.677–12884.677 | 21935.519 | 93488.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 17245.310 | 17245.310 | 17245.310–17245.310 | 41105.541 | 156816.000 |
| I_vos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 23745.285 | 23745.285 | 23745.285–23745.285 | 26809.066 | 361424.000 |
| I_vos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 10104.544 | 10104.544 | 10104.544–10104.544 | 12537.687 | 86688.000 |
| I_vos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 22204.126 | 22204.126 | 22204.126–22204.126 | 30984.032 | 152368.000 |
| I_vos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 19035.914 | 19035.914 | 19035.914–19035.914 | 19070.270 | 278640.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9939.638 | 9939.638 | 9939.638–9939.638 | 12814.990 | 88640.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9682.970 | 9682.970 | 9682.970–9682.970 | 10239.079 | 89040.000 |
| I_vos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 21354.966 | 21354.966 | 21354.966–21354.966 | 41575.485 | 263904.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9955.192 | 9955.192 | 9955.192–9955.192 | 12779.183 | 88432.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9688.966 | 9688.966 | 9688.966–9688.966 | 10132.229 | 88432.000 |
| I_vos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 16892.766 | 16892.766 | 16892.766–16892.766 | 42815.979 | 239936.000 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 13821.133 | 13836.114 | 13781.176–13839.859 | 19149.221 | 87744.000 |
| J_simpleui_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14256.431 | 14279.315 | 14247.720–14285.036 | 17922.264 | 90528.000 |
| J_simpleui_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14522.540 | 14522.540 | 14522.540–14522.540 | 15388.925 | 95920.000 |
| J_simpleui_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 28854.834 | 28854.834 | 28854.834–28854.834 | 55910.134 | 137760.000 |
| J_simpleui_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 23126.415 | 23126.415 | 23126.415–23126.415 | 23155.524 | 165296.000 |
| J_simpleui_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14193.149 | 14193.149 | 14193.149–14193.149 | 21492.419 | 94992.000 |
| J_simpleui_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 14646.760 | 14646.760 | 14646.760–14646.760 | 18473.654 | 104848.000 |
| J_simpleui_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 17310.911 | 17310.911 | 17310.911–17310.911 | 25917.436 | 148624.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14136.485 | 14136.485 | 14136.485–14136.485 | 21931.345 | 95280.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14404.170 | 14404.170 | 14404.170–14404.170 | 17694.704 | 105664.000 |
| J_simpleui_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 17145.259 | 17145.259 | 17145.259–17145.259 | 34238.661 | 139040.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14129.923 | 14129.923 | 14129.923–14129.923 | 17787.294 | 95920.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14325.732 | 14325.732 | 14325.732–14325.732 | 16006.916 | 106592.000 |
| J_simpleui_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 16748.688 | 16748.688 | 16748.688–16748.688 | 33493.652 | 136112.000 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 14308.689 | 14325.605 | 14235.885–14329.834 | 19780.257 | 88096.000 |
| K_simpleui_vos_bookshelf | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 14723.917 | 14743.298 | 14706.991–14748.144 | 18408.241 | 91072.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 14826.317 | 14826.317 | 14826.317–14826.317 | 18151.148 | 94272.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 24326.303 | 24326.303 | 24326.303–24326.303 | 53187.461 | 134512.000 |
| K_simpleui_vos_bookshelf | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 28246.993 | 28246.993 | 28246.993–28246.993 | 35509.289 | 288656.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 14880.782 | 14880.782 | 14880.782–14880.782 | 23794.071 | 96256.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 15229.799 | 15229.799 | 15229.799–15229.799 | 19070.011 | 103568.000 |
| K_simpleui_vos_bookshelf | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 21930.208 | 21930.208 | 21930.208–21930.208 | 21960.938 | 258512.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15174.595 | 15174.595 | 15174.595–15174.595 | 23706.687 | 96240.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15130.643 | 15130.643 | 15130.643–15130.643 | 16890.207 | 105392.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 24303.618 | 24303.618 | 24303.618–24303.618 | 59107.547 | 283296.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 14821.888 | 14821.888 | 14821.888–14821.888 | 17687.625 | 93888.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 14849.139 | 14849.139 | 14849.139–14849.139 | 16649.424 | 106896.000 |
| K_simpleui_vos_bookshelf | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 21544.653 | 21544.653 | 21544.653–21544.653 | 29250.808 | 277360.000 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9267.028 | 9278.413 | 9235.103–9281.259 | 15856.797 | 85040.000 |
| L_project_title_vos | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9266.013 | 9272.188 | 9251.091–9273.731 | 10545.916 | 85216.000 |
| L_project_title_vos | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12403.388 | 12403.388 | 12403.388–12403.388 | 21268.722 | 96704.000 |
| L_project_title_vos | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 12713.981 | 12713.981 | 12713.981–12713.981 | 28320.142 | 138800.000 |
| L_project_title_vos | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 17388.350 | 17388.350 | 17388.350–17388.350 | 17411.225 | 207536.000 |
| L_project_title_vos | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9624.989 | 9624.989 | 9624.989–9624.989 | 11388.489 | 91776.000 |
| L_project_title_vos | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9844.782 | 9844.782 | 9844.782–9844.782 | 13243.847 | 104704.000 |
| L_project_title_vos | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12641.920 | 12641.920 | 12641.920–12641.920 | 14219.637 | 136032.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9266.396 | 9266.396 | 9266.396–9266.396 | 9984.456 | 88128.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9444.044 | 9444.044 | 9444.044–9444.044 | 10306.759 | 91968.000 |
| L_project_title_vos | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 14068.979 | 14068.979 | 14068.979–14068.979 | 21053.306 | 129888.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9302.274 | 9302.274 | 9302.274–9302.274 | 10100.873 | 87312.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9360.181 | 9360.181 | 9360.181–9360.181 | 10468.440 | 88576.000 |
| L_project_title_vos | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 12327.006 | 12327.006 | 12327.006–12327.006 | 25179.601 | 134016.000 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9869.777 | 9979.587 | 9851.488–10007.039 | 11738.004 | 87472.000 |
| N_m1n1mal | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9830.129 | 9897.620 | 9791.742–9914.492 | 10158.633 | 87488.000 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9835.946 | 9861.109 | 9829.188–9867.399 | 16879.215 | 83664.000 |
| N_m1n1mal | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9801.321 | 9813.799 | 9777.899–9816.919 | 10071.909 | 83696.000 |
| N_m1n1mal | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 12935.070 | 12935.070 | 12935.070–12935.070 | 21216.280 | 95680.000 |
| N_m1n1mal | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 12652.250 | 12652.250 | 12652.250–12652.250 | 23641.580 | 98736.000 |
| N_m1n1mal | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 19493.594 | 19493.594 | 19493.594–19493.594 | 30857.447 | 204912.000 |
| N_m1n1mal | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9882.344 | 9882.344 | 9882.344–9882.344 | 11866.876 | 93744.000 |
| N_m1n1mal | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9966.582 | 9966.582 | 9966.582–9966.582 | 14439.322 | 93776.000 |
| N_m1n1mal | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 11406.617 | 11406.617 | 11406.617–11406.617 | 19321.041 | 187296.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9788.852 | 9788.852 | 9788.852–9788.852 | 11435.896 | 88672.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9849.633 | 9849.633 | 9849.633–9849.633 | 14307.940 | 88720.000 |
| N_m1n1mal | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 12933.430 | 12933.430 | 12933.430–12933.430 | 20675.825 | 189440.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9883.176 | 9883.176 | 9883.176–9883.176 | 11686.771 | 86368.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9907.098 | 9907.098 | 9907.098–9907.098 | 14397.115 | 86416.000 |
| N_m1n1mal | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 12268.113 | 12268.113 | 12268.113–12268.113 | 17219.281 | 177824.000 |
| O_cyberui | first_run_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9204.248 | 9220.075 | 9150.928–9224.031 | 10633.763 | 85552.000 |
| O_cyberui | first_run_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9452.544 | 9478.416 | 9429.106–9484.884 | 10391.293 | 85552.000 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | post_init_idle | PASS | 3 | 3 | 9474.695 | 9548.008 | 9458.734–9566.336 | 15373.107 | 80288.000 |
| O_cyberui | steady_state_cold | hierarchical | 2000 | post_library_render_idle | PASS | 3 | 3 | 9645.819 | 9759.176 | 9607.046–9787.515 | 10293.214 | 80288.000 |
| O_cyberui | warm | flat | 2000 | post_init_idle | PASS | 1 | 1 | 9243.069 | 9243.069 | 9243.069–9243.069 | 11163.634 | 86096.000 |
| O_cyberui | warm | flat | 2000 | post_library_render_idle | PASS | 1 | 1 | 11707.997 | 11707.997 | 11707.997–11707.997 | 28542.885 | 104704.000 |
| O_cyberui | warm | flat | 2000 | post_stress_idle | PASS | 1 | 1 | 14502.694 | 14502.694 | 14502.694–14502.694 | 21631.881 | 136192.000 |
| O_cyberui | warm | flat | 50 | post_init_idle | PASS | 1 | 1 | 9169.256 | 9169.256 | 9169.256–9169.256 | 16417.316 | 86064.000 |
| O_cyberui | warm | flat | 50 | post_library_render_idle | PASS | 1 | 1 | 9611.396 | 9611.396 | 9611.396–9611.396 | 15004.328 | 92576.000 |
| O_cyberui | warm | flat | 50 | post_stress_idle | PASS | 1 | 1 | 12919.202 | 12919.202 | 12919.202–12919.202 | 17669.556 | 124864.000 |
| O_cyberui | warm | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9173.811 | 9173.811 | 9173.811–9173.811 | 10445.524 | 85456.000 |
| O_cyberui | warm | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 11390.169 | 11390.169 | 11390.169–11390.169 | 18497.602 | 91936.000 |
| O_cyberui | warm | hierarchical | 2000 | post_stress_idle | PASS | 1 | 1 | 14888.797 | 14888.797 | 14888.797–14888.797 | 17241.414 | 131968.000 |
| O_cyberui | warm | hierarchical | 50 | post_init_idle | PASS | 1 | 1 | 9214.897 | 9214.897 | 9214.897–9214.897 | 16533.845 | 86256.000 |
| O_cyberui | warm | hierarchical | 50 | post_library_render_idle | PASS | 1 | 1 | 9542.325 | 9542.325 | 9542.325–9542.325 | 19085.308 | 89568.000 |
| O_cyberui | warm | hierarchical | 50 | post_stress_idle | PASS | 1 | 1 | 11816.145 | 11816.145 | 11816.145–11816.145 | 15192.236 | 129984.000 |
| A_stock | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8748.865 | 8748.865 | 8748.865–8748.865 | 15008.820 | 85760.000 |
| A_stock | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8809.931 | 8809.931 | 8809.931–8809.931 | 9593.822 | 85824.000 |
| B_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9163.746 | 9163.746 | 9163.746–9163.746 | 10821.792 | 85584.000 |
| B_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9171.301 | 9171.301 | 9171.301–9171.301 | 9928.849 | 85584.000 |
| C_simpleui | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 13624.684 | 13624.684 | 13624.684–13624.684 | 20438.430 | 92864.000 |
| C_simpleui | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14040.196 | 14040.196 | 14040.196–14040.196 | 19303.280 | 95808.000 |
| D_zenos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14407.211 | 14407.211 | 14407.211–14407.211 | 20805.247 | 93920.000 |
| D_zenos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14783.488 | 14783.488 | 14783.488–14783.488 | 16049.271 | 98352.000 |
| E_project_title | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 8540.017 | 8540.017 | 8540.017–8540.017 | 15075.401 | 88640.000 |
| E_project_title | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 8564.243 | 8564.243 | 8564.243–8564.243 | 9608.974 | 88752.000 |
| F_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9113.981 | 9113.981 | 9113.981–9113.981 | 9922.498 | 87680.000 |
| F_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9199.544 | 9199.544 | 9199.544–9199.544 | 10124.556 | 87680.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14287.395 | 14287.395 | 14287.395–14287.395 | 17049.614 | 93408.000 |
| G_simpleui_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14652.392 | 14652.392 | 14652.392–14652.392 | 20030.108 | 96256.000 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 15076.250 | 15076.250 | 15076.250–15076.250 | 22849.747 | 95104.000 |
| H_zenos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15358.219 | 15358.219 | 15358.219–15358.219 | 16666.344 | 99616.000 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9724.099 | 9724.099 | 9724.099–9724.099 | 11070.188 | 89920.000 |
| I_vos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9839.474 | 9839.474 | 9839.474–9839.474 | 10751.205 | 89920.000 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14097.380 | 14097.380 | 14097.380–14097.380 | 21845.093 | 95264.000 |
| J_simpleui_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 14502.709 | 14502.709 | 14502.709–14502.709 | 18361.355 | 97392.000 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 14917.056 | 14917.056 | 14917.056–14917.056 | 17679.293 | 94192.000 |
| K_simpleui_vos_bookshelf | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 15126.307 | 15126.307 | 15126.307–15126.307 | 18971.229 | 96496.000 |
| L_project_title_vos | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9297.204 | 9297.204 | 9297.204–9297.204 | 9886.242 | 88176.000 |
| L_project_title_vos | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9343.368 | 9343.368 | 9343.368–9343.368 | 10577.714 | 88432.000 |
| N_m1n1mal | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 10162.434 | 10162.434 | 10162.434–10162.434 | 11708.230 | 86736.000 |
| N_m1n1mal | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9832.504 | 9832.504 | 9832.504–9832.504 | 10449.024 | 86768.000 |
| O_cyberui | steady_init | hierarchical | 2000 | post_init_idle | PASS | 1 | 1 | 9221.904 | 9221.904 | 9221.904–9221.904 | 10236.979 | 85936.000 |
| O_cyberui | steady_init | hierarchical | 2000 | post_library_render_idle | PASS | 1 | 1 | 9503.528 | 9503.528 | 9503.528–9503.528 | 10431.374 | 86656.000 |

## Data-derived comparisons

- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 24.407 ms vs 26.229 ms (6.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 23.007 ms vs 23.427 ms (1.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `B_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 20.094 ms vs 23.133 ms (13.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `B_bookshelf` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 30.491 ms vs 215.754 ms (85.9% lower).
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 12.787 ms vs 26.229 ms (51.2% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.043 ms vs 23.007 ms (30.3% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 17.264 ms vs 20.094 ms (14.1% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 12.326 ms vs 215.754 ms (94.3% lower) (UX-level comparison: books/page differs, 9.000 vs 10.000).
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 15.242 ms vs 26.229 ms (41.9% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.108 ms vs 23.007 ms (30.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 14.477 ms vs 20.094 ms (28.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 15.120 ms vs 215.754 ms (93.0% lower) (UX-level comparison: books/page differs, 5.000 vs 10.000).
- `E_project_title` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 22.140 ms vs 26.229 ms (15.6% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 16.335 ms vs 23.007 ms (29.0% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `A_stock` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 20.094 ms vs 21.340 ms (5.8% lower) (UX-level comparison: books/page differs, 10.000 vs 7.000). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 16.232 ms vs 215.754 ms (92.5% lower) (UX-level comparison: books/page differs, 7.000 vs 10.000).
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 2000 books): 19.972 ms vs 26.229 ms (23.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 2000 books): 20.129 ms vs 23.007 ms (12.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_cached_paging` (warm, flat, 50 books): 16.213 ms vs 20.094 ms (19.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `A_stock` for `library_sequential_paging` (warm, flat, 50 books): 55.256 ms vs 215.754 ms (74.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 12.787 ms vs 17.471 ms (26.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `G_simpleui_bookshelf` has a lower descriptive median than `C_simpleui` for `library_sequential_paging` (warm, flat, 2000 books): 15.050 ms vs 16.043 ms (6.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 17.264 ms vs 17.407 ms (0.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `G_simpleui_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 12.326 ms vs 13.874 ms (11.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_cached_paging` (warm, flat, 2000 books): 13.979 ms vs 15.242 ms (8.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 2000 books): 16.061 ms vs 16.108 ms (0.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `D_zenos` has a lower descriptive median than `H_zenos_bookshelf` for `library_cached_paging` (warm, flat, 50 books): 14.477 ms vs 15.777 ms (8.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `H_zenos_bookshelf` has a lower descriptive median than `D_zenos` for `library_sequential_paging` (warm, flat, 50 books): 13.423 ms vs 15.120 ms (11.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 19.972 ms vs 20.441 ms (2.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_sequential_paging` (warm, flat, 2000 books): 20.129 ms vs 20.847 ms (3.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `I_vos_bookshelf` has a lower descriptive median than `F_vos` for `library_cached_paging` (warm, flat, 50 books): 16.075 ms vs 16.213 ms (0.9% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `F_vos` has a lower descriptive median than `I_vos_bookshelf` for `library_sequential_paging` (warm, flat, 50 books): 55.256 ms vs 57.445 ms (3.8% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 2000 books): 12.787 ms vs 15.174 ms (15.7% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.043 ms vs 16.101 ms (0.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `C_simpleui` for `library_cached_paging` (warm, flat, 50 books): 16.991 ms vs 17.264 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `C_simpleui` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 50 books): 12.326 ms vs 14.062 ms (12.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `J_simpleui_vos` has a lower descriptive median than `K_simpleui_vos_bookshelf` for `library_cached_paging` (warm, flat, 2000 books): 15.174 ms vs 20.600 ms (26.3% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.015 ms vs 16.101 ms (0.5% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_cached_paging` (warm, flat, 50 books): 16.294 ms vs 16.991 ms (4.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `K_simpleui_vos_bookshelf` has a lower descriptive median than `J_simpleui_vos` for `library_sequential_paging` (warm, flat, 50 books): 11.941 ms vs 14.062 ms (15.1% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_cached_paging` (warm, flat, 2000 books): 22.140 ms vs 22.501 ms (1.6% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `E_project_title` has a lower descriptive median than `L_project_title_vos` for `library_sequential_paging` (warm, flat, 2000 books): 16.335 ms vs 18.433 ms (11.4% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_cached_paging` (warm, flat, 50 books): 21.086 ms vs 21.340 ms (1.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.
- `L_project_title_vos` has a lower descriptive median than `E_project_title` for `library_sequential_paging` (warm, flat, 50 books): 15.392 ms vs 16.232 ms (5.2% lower). Distributions overlap within [p10, p90]; differences are not statistically definitive under this workload.

## Interpretation limits

These are descriptive local-emulator medians, not significance claims or physical-Kindle latency estimates. Differences where distributions substantially overlap are reported as descriptive run medians rather than definitive superiority. No universal winner is selected.
