# KOReader UI Plugin Performance Benchmark

This repository measures the performance and retained runtime cost of KOReader UI plugins and plugin stacks in a pinned macOS SDL emulator. It asks which UI changes stay close to Stock KOReader and which trade startup time, library work or retained Lua state for a richer shell.

> This is a controlled emulator comparison, not a benchmark of physical Kindle latency.

## Latest run: 2026-12-30

All 14 stacks were re-measured on one harness with the latest stable releases: SimpleUI 3.2.1, ZenOS v4.4.2, Bookshelf v7.0.2, Bookends v6.1.0, VOS v1.4.2, Project:Title 2026.07-v3.8.3 and CyberUI v1.6.2. KOReader v2026.07.2, 2,692-book real library, headless SDL emulator on an Apple Silicon macOS host. ZenOS v4.5 was still a prerelease and is not pinned.

![Every stack against Stock: the overall picture](docs/charts/overview.svg)

- **Closest to Stock:** Project:Title, within 11% of Stock on every headline timing and 13.9 MiB heap against Stock's 14.0. Bookshelf alone is +3% on restart + library but holds 7.5 MiB more heap.
- **Fastest start:** CyberUI, −15% to the library (−7% in the 2026-12-27 run, where Stock was 15 ms faster). **Slowest:** the SimpleUI stacks, +58% to +71% to the library; ZenOS, Project:Title + VOS and ZenOS + Bookshelf follow at +26% to +29%.
- **Heaviest:** the Bookshelf stacks (21.5–29.7 MiB) and ZenOS (20.8 MiB).
- **Since 2026-12-27:** Bookshelf 7.0.2 at its own defaults was slower as a start page and heavier after stress in both control runs (391–397 ms to the first screen and 24.0–24.5 MiB, against 364 ms and 22.4 MiB before); the cause was not isolated. With Bookends 6.1.0 the median page turn is 10.3–11.0 ms against 3.9–4.3 ms on Stock in four controls (7–8 of 10 turns take 10 ms or more, against 1–2 of 10), and heap is 8.2–9.9 MiB higher. SimpleUI 3.2.1 and CyberUI 1.6.2 stayed within run-to-run movement.
- **Caveats:** emulator only. The main campaign is one pass; unchanged stacks moved up to 13 percentage points against Stock on open book, 10 on heap and 25 on close book between runs, so differences under 15% are treated as noise. SimpleUI + VOS and SimpleUI + VOS + Bookshelf failed one of ten folder-enter iterations in CoverBrowser (`listmenu.lua:324`); that test is not in the charts.

### Per test

The headline tests are coloured against Stock (gray: under 15%, treated as the same); restart + library ends on each stack's own library, and memory on Bookshelf stacks includes opening the shelf. Restart to the first screen, library render, library paging and close book use neutral colours, because the stacks do different work there (the first screen, books per page, the screen a closed book returns to).

![Restart to the first screen](docs/charts/restart_first_screen.svg)
![Restart and open the library](docs/charts/restart_library.svg)
![Open a book](docs/charts/open_book.svg)
![Memory after stress](docs/charts/memory.svg)
![Library first render](docs/charts/library_render.svg)
![Library cached paging](docs/charts/library_paging.svg)
![Close a book](docs/charts/close_book.svg)
![Bookshelf's own shelf](docs/charts/bookshelf_shelf.svg)
![Bookends control](docs/charts/bookends.svg)

Full report: [2026-12-30](docs/reports/2026-12-30.md) · [Phase 1](results/runs/2026-12-30-latest/phase1/REPORT.md) · [Phase 2](results/runs/2026-12-30-latest/phase2/REPORT.md) · [Previous rounds](docs/CAMPAIGNS.md)

## Documentation

- [Campaigns, previous rounds and notes](docs/CAMPAIGNS.md)
- [Test environment and pinned software](docs/TEST_ENVIRONMENT.md)
- [Test design and corpus](docs/CORPUS_AND_DESIGN.md)
- [Reading the measurements](docs/READING_THE_MEASUREMENTS.md)
- [Result layout](docs/RESULT_LAYOUT.md)
- [Limits](docs/LIMITS.md)
- [Campaign runbook](RUNBOOK.md) — how to run and publish a campaign
- [Scenario definitions](SCENARIOS.md)
- [Plan: benchmark on a real Kindle](docs/DEVICE_BENCHMARK_PLAN.md)

## License

Copyright (C) 2026 d1-m4ss. The original code in this repository is licensed under the GNU Affero General Public License, version 3 or later ([AGPL-3.0-or-later](LICENSE)). KOReader and third-party plugins retain their own licences and copyrights.
