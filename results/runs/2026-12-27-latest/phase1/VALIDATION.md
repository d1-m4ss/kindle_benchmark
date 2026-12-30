# Benchmark validation

Generated only from schema-v2 raw results.

## `precision_zenos_page` / `library_cached_paging`

Timer: `{'integer_rounding': False, 'raw_resolution': 'microsecond representation (time.to_us / 1000)', 'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_unit': 'milliseconds'}`

Raw samples (30):

```json
[16.64,16.111,16.103,28.066,7.276,12.969,16.159,16.09,16.162,16.06,26.365,5.982,15.924,19.458,12.748,26.001,8.522,13.899,16.153,16.108,26.593,7.939,13.865,16.048,16.026,28.897,6.085,13.358,16.12,16.085]
```

## `precision_simpleui_page` / `library_cached_paging`

Timer: `{'integer_rounding': False, 'raw_resolution': 'microsecond representation (time.to_us / 1000)', 'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_unit': 'milliseconds'}`

Raw samples (30):

```json
[13.801,17.355,27.57,14.267,7.632,17.666,12.391,17.55,14.879,17.355,26.35,18.514,8.338,16.321,10.093,27.773,9.422,19.388,9.401,29.448,8.868,21.052,10.662,19.819,8.791,38.894,10.879,18.619,9.795,25.634]
```

## `precision_stock_page` / `library_cached_paging`

Timer: `{'raw_resolution': 'microsecond representation (time.to_us / 1000)', 'integer_rounding': False, 'source': 'clock_gettime(CLOCK_MONOTONIC)', 'raw_unit': 'milliseconds'}`

Raw samples (30):

```json
[14.726,17.376,25.138,18.258,19.259,22.049,18.275,16.588,17.493,31.213,23.378,19.014,19.211,26.348,19.911,22.751,20.81,24.523,18.473,21.451,19.356,21.496,18.423,31.037,18.079,18.329,18.972,20.765,31.322,22.179]
```

## Instrumentation overhead

- `library_sequential_paging`: n=30, minimal median=16.691 ms, full median=16.377 ms, delta=-0.315 ms, relative=-1.884%
