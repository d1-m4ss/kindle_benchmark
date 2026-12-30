# KOReader UI Plugin Performance Benchmark

This repository measures the performance and retained runtime cost of KOReader UI plugins and plugin stacks in a pinned macOS SDL emulator. It asks which UI changes stay close to Stock KOReader and which trade startup time, library work or retained Lua state for a richer shell.

> This is a controlled emulator comparison, not a benchmark of physical Kindle latency.

## Latest run: 2026-12-30

All 14 stacks were re-measured on one harness with the latest stable releases: SimpleUI 3.2.1, ZenOS v4.4.2, Bookshelf v7.0.2, Bookends v6.1.0, VOS v1.4.2, Project:Title 2026.07-v3.8.3 and CyberUI v1.6.2. KOReader v2026.07.2, 2,692-book real library, headless SDL emulator on an Apple Silicon macOS host. ZenOS v4.5 was still a prerelease and is not pinned.

![Every stack against Stock](docs/charts/scorecard.svg)

Single-plugin stacks against Stock in the same run; the chart covers all 14 stacks including combinations.

| Stack | Restart → library | Heap after stress | Close book § | Verdict |
|---|---:|---:|---:|---|
| Stock | 267 ms | 14.0 MiB | 28.5 ms | baseline |
| Project:Title | 284 ms (+7%) | 13.9 MiB | 27.6 ms | light, close to Stock |
| Bookshelf ‡ | 275 ms (+3%) | 21.5 MiB | 31.9 ms | close on time; +7.5 MiB heap |
| VOS | 293 ms (+10%) | 14.7 MiB | 45.1 ms | light memory, slower close |
| ZenOS | 336 ms (+26%) | 20.8 MiB | 26.4 ms | start and heap cost; closes to Home |
| SimpleUI | 432 ms (+62%) | 18.0 MiB | 20.1 ms | slowest start; closes to Home |
| CyberUI † | 227 ms (−15%) | 15.0 MiB | 12.9 ms | fastest start; closes to Home; parked-book caveat |
| m1n1mal + pagecount | 250 ms (−6%) | 17.6 MiB | 26.0 ms | my local, unpublished reference plugin |

‡ Bookshelf installed: its library and book rows go through Stock's browser; its shelf has separate scenarios. † CyberUI keeps the book open under its home and closes it later. § `close_book` returns to Home on SimpleUI, ZenOS and CyberUI and on stacks containing one of those shells; it returns to the library on Stock and the remaining stacks. Close-book times are therefore not like-for-like.

- **Start and memory:** Project:Title stays within 11% of Stock on every headline timing and holds 13.9 MiB. CyberUI is fastest to start; SimpleUI is slowest but holds 18.0 MiB. Bookshelf stacks are the heaviest because the stress sequence also opens the shelf.
- **What changed since 2026-12-27:** Bookshelf 7.0.2 at its defaults was slower as a start page and heavier after stress in both control runs (391–397 ms to first screen and 24.0–24.5 MiB, against 364 ms and 22.4 MiB before). Bookends 6.1.0 adds about 6–7 ms per page turn and 8–10 MiB heap in four controls. SimpleUI 3.2.1 and CyberUI 1.6.2 were within run-to-run movement.
- **Caveats:** emulator only. The known folder-enter failure in CoverBrowser remains for SimpleUI + VOS and SimpleUI + VOS + Bookshelf (`listmenu.lua:324`). The main campaign is one pass on AC power; small differences are noise. Full caveats, controls and numbers are in the report.

Full report: [2026-12-30](docs/reports/2026-12-30.md) · [Reddit post](docs/reddit/2026-12-30.html) · [PNG scorecard](docs/charts/scorecard-reddit.png) · [Phase 1](results/runs/2026-12-30-latest/phase1/REPORT.md) · [Phase 2](results/runs/2026-12-30-latest/phase2/REPORT.md) · [Previous rounds](docs/CAMPAIGNS.md)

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

Copyright (C) 2026 Dmytro Stadnik. The original code in this repository is licensed under the GNU Affero General Public License, version 3 or later ([AGPL-3.0-or-later](LICENSE)). KOReader and third-party plugins retain their own licences and copyrights.
