# Benchmark validation

Generated only from schema-v2 raw results.

## `precision_zenos_page` / `library_cached_paging`

Timer: `{'raw_resolution': 'microsecond representation (time.to_us / 1000)', 'integer_rounding': False, 'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_unit': 'milliseconds'}`

Raw samples (30):

```json
[16.54,16.092,16.158,27.78,7.815,12.754,16.091,16.107,16.163,16.101,25.676,6.588,16.201,16.173,16.062,26.311,7.504,14.58,16.147,16.164,26.177,7.433,14.703,16.138,16.09,25.963,6.445,15.972,16.179,16.127]
```

## `precision_simpleui_page` / `library_cached_paging`

Timer: `{'integer_rounding': False, 'raw_unit': 'milliseconds', 'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_resolution': 'microsecond representation (time.to_us / 1000)'}`

Raw samples (30):

```json
[15.13,16.841,27.788,15.147,8.757,13.287,14.415,16.439,15.868,17.655,14.637,28.751,8.723,14.303,12.806,16.151,26.648,16.171,8.527,15.048,14.463,28.592,11.781,15.206,9.138,16.488,28.586,16.182,11.509,17.291]
```

## `precision_stock_page` / `library_cached_paging`

Timer: `{'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_unit': 'milliseconds', 'integer_rounding': False, 'raw_resolution': 'microsecond representation (time.to_us / 1000)'}`

Raw samples (30):

```json
[18.566,18.713,20.698,26.797,26.832,29.325,71.416,21.16,20.93,21.945,32.397,25.966,20.401,27.729,20.265,23.556,33.899,19.254,21.512,22.118,21.724,25.848,38.27,23.746,22.262,20.264,34.886,21.278,23.054,23.567]
```

## Instrumentation overhead

- `library_sequential_paging`: n=30, minimal median=17.860 ms, full median=18.320 ms, delta=0.460 ms, relative=2.576%
