# Reading the measurements

How to interpret the timings, memory checkpoints and redraw metrics, and why some rows are marked. Latest results: [README](../README.md); detailed history: [Campaigns](CAMPAIGNS.md).

## Timing

Internal UI timings use KOReader's monotonic clock with microsecond representation:

```lua
time.to_us(time.monotonic() - t0) / 1000.0
```

External process timing uses Python's monotonic high-resolution clock. Warm scenarios use two warmups and 10 measured iterations. Startup/restart measurements use independent emulator processes; the published real-library steady restart median has three runs, and first-run initialization is descriptive rather than extensively replicated.

Memory checkpoints record natural Lua heap, forced-GC live Lua heap, RSS, KO_HOME/cache/database size, and related dirty-region metrics. `RSS` is supporting evidence rather than a clean measure of plugin memory on macOS.

Dirty-region output records refresh calls, full/partial refresh counts, cumulative dirty screen-equivalents, geometric union of dirty area, and largest dirty region. It measures redraw requests in the emulator, not physical Kindle waveform timing or ghosting.

## Why Bookshelf's library rows are marked ‡

Bookshelf is a separate widget, not a replacement for KOReader's file browser. The
`library_*` scenarios (first render, next page, sort, folder navigation) therefore
measure the stock browser with Bookshelf loaded and idle; the screens for `A_stock` and
`B_bookshelf` are identical. The overview chart keeps the Bookshelf row for startup and heap,
marked ‡: its library and book cells go through the stock browser (or the other plugin in
a combined stack), not Bookshelf's own UI, so they are not evidence that Bookshelf makes
the library faster. Those raw rows still exist locally, but they say nothing about using
the plugin. Only the `bookshelf_*` scenarios exercise the shelf itself, and
`start_with = "bookshelf"` was measured on 2026-11-07 (see
[Bookshelf at its own defaults](CAMPAIGNS.md#bookshelf-at-its-own-defaults)). Stacks that
do replace the browser (SimpleUI, ZenOS, Project:Title) are measured on their own library
views. The Bookshelf shelf scenarios walk explicit page transitions and fail on a no-op
turn, an empty shelf or an unchanged visible signature (the `noops` / `empty_shelves`
audit counters).

## One-sided timing noise

Contention, scheduling and thermal effects can only make an iteration slower, so a
timing distribution is the true cost plus non-negative noise: its minimum (or a low
percentile) is a steadier estimator than the median or mean, and the medians in the tables can
drift between runs by more than the within-run spread. The reports therefore publish the
minimum, p10 and p90 next to each median, and the tables in the reports are descriptive. Where
distributions overlap (library paging in particular) no ranking is claimed. Ranking claims would
need several independent runs per cell and the same iteration count for everything compared.

## Linux and other hosts

The runner finds the emulator under `koreader_src/koreader-emulator-*-debug` or from
`$KOREADER_EMULATOR_DIR`. The published numbers were measured on macOS arm64 only.
