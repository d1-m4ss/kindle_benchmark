# Benchmark validation

Generated only from schema-v2 raw results.

## `precision_zenos_page` / `library_cached_paging`

Timer: `{'integer_rounding': False, 'raw_unit': 'milliseconds', 'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_resolution': 'microsecond representation (time.to_us / 1000)'}`

Raw samples (30):

```json
[16.652,16.101,16.155,31.607,7.452,9.266,16.152,16.088,15.991,16.146,25.917,8.525,17.512,12.407,16.153,26.746,8.714,12.814,16.151,16.087,27.519,8.427,12.461,16.129,16.061,28.464,6.78,13.056,16.102,16.142]
```

## `precision_simpleui_page` / `library_cached_paging`

Timer: `{'raw_resolution': 'microsecond representation (time.to_us / 1000)', 'integer_rounding': False, 'raw_unit': 'milliseconds', 'source': 'clock_gettime(CLOCK_MONOTONIC)'}`

Raw samples (30):

```json
[12.479,35.882,11.588,16.897,10.807,18.976,10.515,17.275,11.154,35.432,11.301,17.474,12.449,19.565,25.581,19.269,11.689,16.378,9.594,31.11,11.176,19.21,14.162,33.153,11.862,19.587,9.418,20.826,11.258,33.164]
```

## `precision_stock_page` / `library_cached_paging`

Timer: `{'source': 'clock_gettime(CLOCK_MONOTONIC)', 'integer_rounding': False, 'raw_unit': 'milliseconds', 'raw_resolution': 'microsecond representation (time.to_us / 1000)'}`

Raw samples (30):

```json
[17.685,28.317,19.075,20.383,22.787,20.426,20.768,18.873,33.18,22.55,23.28,21.789,35.099,20.991,20.357,24.097,21.037,35.717,22.884,22.579,24.836,21.337,35.413,22.758,22.768,22.6,35.386,22.331,24.535,25.773]
```

## Instrumentation overhead

- `library_sequential_paging`: n=30, minimal median=17.761 ms, full median=18.256 ms, delta=0.495 ms, relative=2.787%
