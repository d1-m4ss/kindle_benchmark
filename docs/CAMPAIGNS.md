# Campaigns, previous rounds and notes

Previous round summaries, corrections, detailed tables and publication status. The latest results are in the [README](../README.md) and the [2026-12-30 report](reports/2026-12-30.md).

## Round of 2026-12-27, latest plugin versions

The previous run. All 14 stacks re-measured on one harness with the newest stable release of every plugin: SimpleUI 3.2.0, ZenOS v4.4.2, Bookshelf v7.0.0, Bookends v6.0.1, VOS v1.4.2 and CyberUI v1.6.1. KOReader v2026.07.2 and Project:Title 2026.07-v3.8.3 had no newer stable release; m1n1mal + pagecount is unchanged at local commit `5e4f633`. Real library of 2,692 EPUBs in the SDL emulator.

**In short**, against Stock in the same run:

- **Start:** nothing is clearly faster than Stock. CyberUI (−7 % on restart + library), m1n1mal + pagecount (−5 %), Bookshelf (+3 %) and Project:Title (+9 %) are all within the movement between runs, see below.
- **Library render:** CyberUI, m1n1mal + pagecount and ZenOS draw a library page within about one 16 ms frame against 26 ms for Stock, but their pages also hold fewer entries (8, 6 and 5 against 10). The SimpleUI stacks take 58–72 ms.
- **Closest to Stock overall:** Project:Title, within 10 % on restart, open book and memory (library render 30 against 26 ms).
- **Lightest:** Project:Title, Stock, Project:Title + VOS and VOS (13.9–14.6 MiB), then CyberUI (15.1 MiB, +7 %).
- **Slowest to start:** the SimpleUI stacks (restart + library 409–435 ms, +62 to +73 %; the harness starts them in SimpleUI's Home, its own default is the file manager), then Project:Title + VOS (330 ms, +31 %). ZenOS takes 308 ms (+22 %).
- **Heaviest:** the stacks with Bookshelf (21–27 MiB, +51 to +95 %; the figure includes its shelf, which the stress sequence opens) and ZenOS (20.9 MiB, +49 %), then SimpleUI + VOS (+40 %) and m1n1mal + pagecount (19.0 MiB, +35 %).

**What changed since the round of 2026-11-27**

Most of it is within run-to-run movement. Project:Title and m1n1mal + pagecount did not change version, yet they moved by up to 12 percentage points against Stock on start, render, open book and memory, and by up to 40 on close book. Smaller moves of the other plugins are not read as changes. What stands out:

- **Bookshelf 7.0:** an animated turn between two cached pages takes about one 16 ms frame longer: 148 against 133 ms with the `medium` animation, 100 against 83 ms at the default `fast`. It now makes one more screen refresh per turn (nine instead of eight, six instead of five); a commit released in v6.9.0 says the page number changes once the sweep is done. With animation off the time did not change (16 ms), though a turn now requests two refreshes instead of one.
- **Bookends 6.0:** memory after stress is 8.4 to 10.7 MiB above Stock in four processes (5.6 to 6.8 MiB with v5.31.0).
- **SimpleUI 3.2** keeps its Home open under the library instead of closing it. The harness used to close Home itself first; it now leaves that to the plugin. Restart, close book and memory stayed inside the movement above, or close to it. Library render moved more, +17 to +30 points against Stock on the four SimpleUI stacks, although it fell in milliseconds (81 → 69 for SimpleUI alone, Stock 33 → 26); not attributed, because that harness step changed too.
- **Project:Title + VOS** restarts with the library in 330 ms, +31 % against +51 %. The November value was an unexplained jump, so this is not credited to VOS v1.4.2.

**Caveats**

- Stock itself is about 37 ms faster to restart than in the November round (198 vs 235 ms to the first screen). This time every measured process waited for a quiet machine on mains power and was repeated if other programs used more than 4 of 12 cores on average (2 of 222 were); that check was a local wrapper, not part of this repository. Whether it explains the difference was not isolated. Compare stacks within this run, and across rounds only against each round's Stock. Stock restarted again in the controls, after all 14 real-library stacks, in 200 ms, so its restart shows no drift.
- **SimpleUI + VOS** and **SimpleUI + VOS + Bookshelf** (\*): entering a folder sometimes fails with an exception in KOReader's CoverBrowser (`listmenu.lua:324`, concatenating nil), always in the same iterations. On the real library it is one in ten, as in November; this time also on the synthetic hierarchical libraries (four in ten with 50 books, one in ten with 2,000). SimpleUI alone and VOS alone do not fail. The generated reports list the scenario as PASS from the good samples; it did fail.
- **CyberUI** (†) keeps the book open under its home ("parks" it, its default) and closes it after 30 s of idle or when another book opens, so close book measures home shown over the open book. The harness closes a parked book outside every measured window. Those deferred closes (24, median 8.6 ms) are recorded in the raw results.
- **Close book** is noisy: the ten samples fall into two groups with ZenOS + Bookshelf (about 28 and 62 ms) and with ZenOS (seven at 23–28 ms, three at 44–46). Small differences in that column mean nothing.
- Library render for CyberUI, m1n1mal and ZenOS sits at the harness's 16 ms frame floor: anything faster than one frame is not measurable here. Library page turns are left out of the table: sequential turns are within one frame of Stock on every stack, but cached turns (back to a page already built) are slower on the SimpleUI stacks (24–26 ms against 15 ms, +54 to +67 %), Project:Title (21 ms, +34 %) and Project:Title + VOS (19 ms, +22 %).
- **Bookends** (four processes against Stock): book page turn 11.1–11.3 ms against 4.0–7.3, slower in all four. In November the order was the opposite in three of four, so page-turn time here depends on frame timing and no cost is claimed. Minimal open book +2.6 to +10.4 ms.
- **Bookshelf at its defaults** (`fast` animation, `spines` view): the shelf opens in 40 ms, memory after stress is 22.4 against 14.2 MiB for Stock. As the start page, restart to the first screen is 364 ms against 200 ms for Stock's library, a different screen. Sequential shelf paging in `spines` is still not checked.
- **VOS** runs with the library in list mode, so its cover-grid code is not exercised in any VOS row.
- m1n1mal + pagecount is my own plugin pair and not published yet. Its library window is measured; page counting and the reader corner lines are not timed.
- Emulator on Apple Silicon, not a Kindle: read the numbers as relative. Restart is the median of three processes per stack; library render, open and close book are warm medians of 10 samples in one process; memory after stress is a single forced-GC sample per stack.

Reports: [Phase 1](../results/runs/2026-12-27-latest/phase1/REPORT.md), [Phase 2](../results/runs/2026-12-27-latest/phase2/REPORT.md), [Bookshelf at defaults](../results/runs/2026-12-27-defaults/phase2/REPORT.md), Bookends [1](../results/runs/2026-12-27-defaults/phase2/BOOKENDS_REPORT.md), [2](../results/runs/2026-12-27-rep1/phase2/BOOKENDS_REPORT.md), [3](../results/runs/2026-12-27-rep2/phase2/BOOKENDS_REPORT.md), [4](../results/runs/2026-12-27-rep3/phase2/BOOKENDS_REPORT.md). Rows: Phase 1 1,466 PASS and 122 UNSUPPORTED, Phase 2 544 PASS and 9 UNSUPPORTED, controls 93 + 152 PASS and 4 + 8 UNSUPPORTED (Bookshelf and Bookends reports), no FAILED row (but see the SimpleUI + VOS caveat). `scripts/make_summary_charts.py` regenerates the table from the published CSV.

## Round of 2026-11-27

Superseded by the run above; its reports are under *Quick links*. SimpleUI 3.1.1, ZenOS v4.3.2, Bookshelf v6.6.1, Bookends v5.31.0, VOS v1.4.1, CyberUI v1.5.0. LeanUI, an abandoned local rebuild, was dropped from the comparison. Findings that still hold:

- **SimpleUI 3.1:** memory after stress fell from 66 to 18 MiB and close book from 219 to 23 ms. A SimpleUI commit in that release says it stopped leaking plugin instances and defers the library listing when a book closes. Restart + library against Stock barely moved.
- **Bookshelf 6.6** treats a start that neither stays up for 20 s nor exits cleanly as a failed start: it clears its start-up caches and, after two, switches its compiled code off and shows a notice. The harness used to end each process without KOReader's Exit, so since then it sends Exit to every plugin before quitting, as KOReader itself does.

## Corrections after issue #2 (2026-11-05)

ZenOS's author [reported harness problems](https://github.com/d1-m4ss/kindle_benchmark/issues/2). Checked against the code and raw results:

- **ZenOS was built more often than Stock.** The adapter opened the Books tab and then forced a reinit in `home_to_library`, and did the same again in `library_first_render`. Fixed. Between campaigns, restart + navigation dropped from 461 to 403 ms, and library render from 33 to 17 ms (close to the harness's 16 ms frame floor; its page holds 5 entries). The navigation steps the fix touched account for about 16–31 ms of the drop across ZenOS and ZenOS + Bookshelf (about 23 ms by step medians); the rest is before the first screen, which the fix cannot affect, so it is not credited to the fix. Stock, re-measured as a control, moved from 269 to 271 ms.
- **"Restart" included scripted navigation to the library.** It is now two numbers: restart to the first screen, and restart plus navigation. The first screen is Home on ZenOS, SimpleUI and CyberUI and the library on Stock, and the check confirms the widget is on the stack, not that it has painted, so neither number is a like-for-like comparison of the same screen.
- **Bookshelf's library rows measured the stock browser with Bookshelf idle.** They were first labelled *not active*; as pointed out in the same issue, that was still misleading, so they are removed from the tables and charts. Its shelf has its own scenarios, and on 2026-11-07 it was measured at its own defaults and as the start page (see *Bookshelf at its own defaults*). Heap after stress stays, because the stress sequence opens the shelf, so that figure includes real use (before stress Bookshelf adds about 0.5 MiB, after it 6–8 MiB). The per-campaign reports linked above keep every raw row.
- **The same check on every other stack found more of this.** Unless an item says it was re-measured on 2026-11-07, nothing below was; the wording is corrected to what was actually exercised:
  - **Bookends ran disabled.** It defaults to off and the harness never enabled it, so it drew nothing. The first result was withdrawn; on 2026-11-07 it was re-measured enabled (see *Bookends control*).
  - **m1n1mal + pagecount (mine) ran mostly idle.** No page was counted, reader corner lines were never timed, and library paging frames are identical to Stock's. "As light as Stock" is not a result about the plugin's main jobs.
  - **Bookshelf's shelf ran with settings the harness chose:** `medium` animation (plugin default `fast`) and the `covers` view (default `spines`). Earlier text called it the default animation. Re-measured at the plugin's defaults on 2026-11-07, see below.
  - **VOS rows don't exercise its cover-grid code,** because the library is in list mode. Only its navbar and other non-grid changes are active.
  - **Close book compares different screens:** it returns to Home on SimpleUI, ZenOS and CyberUI and to the library on Stock.
- **The round-over-round comparison is withdrawn.** The earlier chart and per-plugin changes compared a windowed run with a headless one, where Stock itself restarted about twice as fast, so its ratios could move with no change in the plugin. The framebuffer was 1236×1648 in both rounds, so resolution was not the cause. The window versus headless setup is the likely one, though the harness also changed and no controlled run isolates it. Old plugin versions were not re-measured, so this archive no longer claims how any plugin changed between those rounds. (The later rounds, 2026-11-27 and 2026-12-27, and the round before them were all headless; their comparisons are stated against each round's Stock.)
- SimpleUI's first-screen check used to settle for 4 ticks and every other stack for 2. All stacks now use the same rule. Its effect is not separable from run-to-run noise.
- **SimpleUI had the same kind of harness cost.** Its adapter always navigated to the library before the action being measured, on `library_first_render`, sort and quick settings. Fixed in `2026-11-06-simpleui`: library render dropped from 51–67 to 49–53 ms and sort from 144–178 to 132–150 ms across its four stacks, and a render's screen refreshes from 6 to 3. Stock does 1; the remaining 3 were not attributed. Restart + navigation dropped by 11–48 ms; about 6–29 ms of that comes after the first screen, where the fix acts, and the rest is not credited to it.

## Quick links

- Fresh run of 2026-12-30 (latest plugin versions): [Phase 1](../results/runs/2026-12-30-latest/phase1/REPORT.md), [Phase 2](../results/runs/2026-12-30-latest/phase2/REPORT.md), [Bookshelf at defaults 1](../results/runs/2026-12-30-defaults/phase2/REPORT.md), [2](../results/runs/2026-12-30-defaults-2/phase2/REPORT.md), Bookends [1](../results/runs/2026-12-30-defaults/phase2/BOOKENDS_REPORT.md), [2](../results/runs/2026-12-30-rep1/phase2/BOOKENDS_REPORT.md), [3](../results/runs/2026-12-30-rep2/phase2/BOOKENDS_REPORT.md), [4](../results/runs/2026-12-30-rep3/phase2/BOOKENDS_REPORT.md)
- Round of 2026-12-27: [Phase 1](../results/runs/2026-12-27-latest/phase1/REPORT.md), [Phase 2](../results/runs/2026-12-27-latest/phase2/REPORT.md), [Bookshelf at defaults and Bookends](../results/runs/2026-12-27-defaults/phase2/REPORT.md), Bookends repeats [1](../results/runs/2026-12-27-rep1/phase2/BOOKENDS_REPORT.md), [2](../results/runs/2026-12-27-rep2/phase2/BOOKENDS_REPORT.md), [3](../results/runs/2026-12-27-rep3/phase2/BOOKENDS_REPORT.md)
- Round of 2026-11-27: [Phase 1](../results/runs/2026-11-27-latest/phase1/REPORT.md), [Phase 2](../results/runs/2026-11-27-latest/phase2/REPORT.md), [Bookshelf at defaults and Bookends](../results/runs/2026-11-27-defaults/phase2/REPORT.md), Bookends repeats [1](../results/runs/2026-11-27-rep1/phase2/BOOKENDS_REPORT.md), [2](../results/runs/2026-11-27-rep2/phase2/BOOKENDS_REPORT.md), [3](../results/runs/2026-11-27-rep3/phase2/BOOKENDS_REPORT.md)
- Campaigns of 2026-11-07 (Bookends enabled, Bookshelf at its defaults): [Phase 2](../results/runs/2026-11-07-defaults-2/phase2/REPORT.md), [Bookends control](../results/runs/2026-11-07-defaults-2/phase2/BOOKENDS_REPORT.md), repeats [1](../results/runs/2026-11-07-rep1/phase2/BOOKENDS_REPORT.md), [2](../results/runs/2026-11-07-rep2/phase2/BOOKENDS_REPORT.md), [3](../results/runs/2026-11-07-rep3/phase2/BOOKENDS_REPORT.md)
- Campaigns of 2026-10-27 (reports with all scenarios): [all stacks, Phase 1](../results/runs/2026-10-27-m1n1mal-v3/phase1/REPORT.md) and [Phase 2](../results/runs/2026-10-27-m1n1mal-v3/phase2/REPORT.md); [Project:Title with covers](../results/runs/2026-10-27-pt-covers/phase2/REPORT.md); [VOS v1.4.1 stacks](../results/runs/2026-10-27-vos-141/phase2/REPORT.md); [Bookends control, withdrawn: ran disabled](../results/runs/2026-10-27-bookends/phase2/BOOKENDS_REPORT.md). Each row in the tables below comes from the newest campaign that measured it.
- Earlier (older pins): [2026-09-03 Phase 1](../results/runs/2026-09-03-full/phase1/REPORT.md), [Phase 2](../results/runs/2026-09-03-full/phase2/REPORT.md), [100 ms flash-delay study](../results/runs/2026-09-03-flash100/phase1/REPORT.md)
- [Campaign runbook](../RUNBOOK.md) · [Scenario definitions](../SCENARIOS.md) · [Plan: benchmark on a real Kindle](../docs/DEVICE_BENCHMARK_PLAN.md)

## Earlier round (2026-10-27 to 2026-11-07, older plugin versions)

Superseded by later rounds above and kept for the record. Real library of 2,692 EPUBs, KOReader v2026.07.2 in the SDL emulator, each plugin at the version listed for that round under *Pinned software*.

| | Result |
|---|---|
| **Close to Stock** | Project:Title (cover list on), VOS (list mode, so its cover-grid code is not exercised) and my own m1n1mal + pagecount (mostly idle: no pages counted, corner lines not timed): restart + navigation 271–291 ms including Stock, 14–16 MiB live Lua heap. |
| **Heaviest** | SimpleUI: restart to Home 332–340 ms, with navigation 409–413 ms, 66–78 MiB heap, 219–249 ms to close a book (Stock: 34 ms, but SimpleUI returns to its Home and Stock to the library). Home as the start page is set by the harness; SimpleUI's default is the file manager. |
| **In between** | ZenOS: restart to Home 307 ms, with navigation 403 ms, 22 MiB. |
| **Bookends** | Enabled, four separate processes against Stock: slower in book page turns in all four, median 11.7–12.7 ms against 4.1–5.5, but the size and cause are not isolated (some turns are as fast as Stock's, others one 16 ms frame slower). Minimal open book +5 to +9 ms. +8 MiB live heap after stress (14.5–15.9 → 22.6–24.2 MiB). Closing a book is not claimed (frames match Stock's in 8–9 of 10). |
| **Bookshelf's own shelf** | In the `covers` view (harness choice, default `spines`): page turn 133 ms with `medium` animation (harness choice, default `fast`), 38 ms (fastest 22 ms) with it off. Stock's list, a different screen, takes 16.6 ms. Live Lua heap after the stress sequence, which uses the shelf: 20.3 MiB (Stock 14.0), and 6–8 MiB more on top of VOS, ZenOS or SimpleUI. |
| **Bookshelf at its own defaults** | `fast` animation, `spines` view, one process; restart three times. Shelf opens in 28 ms; moving between its first two pages takes 101 ms (38 ms with animation off). Live heap after stress 24.6 MiB (Stock 14.1). As the start page, restart to the first screen is 376 ms versus 193 ms for Stock's library, which is a different screen. Sequential paging through the shelf is not checked in this view (see below). |
| **CyberUI** | Restart + navigation 279 ms, 13.3 MiB heap, close book 32 ms: close to Stock. Its own library actions finish within one frame (action CPU 1.5–2.1 ms vs 20–44 ms for Stock's render/sort, the call only, not the paint that follows), so their wall times sit at the harness's 16 ms frame floor. |
| **Correction** | Project:Title's lead in the earlier report came from running without its cover list. With covers it is about as light as Stock, not clearly faster. |
| **Library paging** | 14.8–17.4 ms per page for every stack, distributions overlap: no ranking. |

**m1n1mal + pagecount** is my own minimal plugin pair (quick panel, corner status lines, background page counts on top of KOReader's own library). I made it for myself and have not published it yet; it is included only as a reference point. Page counting was not running in these campaigns and reader corner lines were not timed, so its numbers do not cover those jobs.

Emulator on Apple Silicon, not a Kindle: read the numbers as relative. Tables for every stack and the synthetic libraries follow below.

## Details: campaigns, tables and notes

This section and its tables describe the 2026-10-27 to 2026-11-07 round; newer rounds are above and the latest run is in the [README](../README.md).

**Test dates: 2026-10-27 to 2026-11-07** (all campaigns below, same host and pinned KOReader).
The numbers in this section come from eleven campaigns, each measuring only the configs
it names. The 2026-10 campaigns share harness behaviour for the scenarios they have in common;
the 2026-11 campaigns differ from them (see below):

- `2026-10-27-m1n1mal-v3`: all 14 stacks at the pins listed under *Pinned
  software* (VOS at v1.4). Its Project:Title and VOS rows are superseded.
- `2026-10-27-pt-covers`: Project:Title alone with the cover list enabled.
  (It also contains a Project:Title + VOS run on VOS v1.4, superseded below.)
- `2026-10-27-vos-141`: every VOS-containing stack on VOS v1.4.1.
- `2026-10-27-bookends`: Stock versus Stock + Bookends, withdrawn because Bookends ran disabled.
- `2026-11-07-defaults-2`: Bookends enabled against Stock (one of four processes), and Bookshelf at its own
  defaults, with and without `start_with = "bookshelf"`, against Stock. `2026-11-07-rep1` to `rep3` repeat the Bookends
  control. Their harness hash covers the working tree at the time, including changes that were committed only later (in `0fa2b41`), so the hash does not match any single commit.
- `2026-10-28-cyberui-b`: CyberUI alone.
- `2026-11-05-issue2`: Stock and every ZenOS stack again after the harness fixes
  above. It supersedes their earlier rows. Its harness also has other
  changes that were committed only later (in `0fa2b41`), so its hash does not match any single commit: it records time spent in screen refresh calls, `library_folder_back` no longer
  rebuilds at the root first, and `close_book`'s reset shows the book's page first. Stock's
  close book moved from 28.5 to 33.9 ms (cause not established), so Stock now sits above
  some stacks that were not re-run: do not rank small close-book differences across campaigns.
- `2026-11-06-simpleui`: every SimpleUI stack on the same harness plus the SimpleUI adapter
  fix. It supersedes their rows from `2026-11-05-issue2`.

The tables take each row from the newest campaign that measured it. The
campaigns have different runner hashes (Project:Title's first-run setup is no
longer pre-marked done, `--configs` scopes the Phase 2 gate, VOS keeps
`hide_empty_folders` off, results carry a `library_probe`), so they are
separate campaigns rather than one.

Every cell below is an emulator measurement; see [Limits](LIMITS.md).

- **Stock and m1n1mal + pagecount** are indistinguishable on the real
  library: steady restart + navigation 271–274 ms, library render 26–29 ms,
  open book 104–111 ms (single-process differences of a few ms are inside the
  run-to-run spread). The forced-GC live Lua heap after the stress sequence is about the same for Stock (14.0 MiB) and
  m1n1mal + pagecount (14.1 MiB). Its page counting was not running and its frames match Stock's while paging, so this says little about the plugin's main jobs.
- **Project:Title with the cover list on** is no longer clearly ahead: restart + navigation
  279 ms, open book 98 ms, but a sort change is slower than Stock and
  m1n1mal (see the cover-list cost table). Earlier versions of these notes
  credited it with a large lead; that was measured without covers.
- **SimpleUI** keeps its larger startup and memory cost: restart + navigation
  409–413 ms, library render about 50 ms, 66–78 MiB live Lua heap, and about 219–249 ms
  to close a book (Stock: 34 ms; SimpleUI returns to its Home, Stock to the library).
- **ZenOS** restarts to Home in 307 ms, 403 ms with navigation, and renders the library
  in 17 ms; its page holds 5 entries, so paging comparisons are UX-level.
- **Bookshelf** is measured in its dedicated shelf, not as the library (at its own defaults it is in *Bookshelf at its own defaults*). There,
  the `medium` animation the harness sets (plugin default `fast`) dominates page-turn latency, in the `covers` view it also sets (default `spines`); animation-off isolates a
  much smaller renderer cost.
- **VOS v1.4.1** is close to v1.4 on the real library (restart + navigation 291 ms, open book
  112 ms). On the synthetic FLAT 2000 library its render time is higher (66 versus
  49 ms for v1.4 in the baseline campaign); that is one process per cell and was not
  investigated further. Its new automatic series folders are on by default. The library runs in list mode, so VOS's cover-grid changes are not exercised in any VOS row.
- **Library paging**: sequential 14.8–17.4 ms per page, cached 12.8–20.7 ms, for
  every stack; distributions overlap, so no paging ranking is claimed.

### Cover list cost, and how Project:Title is measured

A cover-list library (`list_image_meta`) costs more than the plain list. The
harness pre-marked Project:Title's first-run setup as done, so in campaigns up to
`2026-10-27-m1n1mal-v3` it never switched to its cover list, while every
CoverBrowser-based stack ran with covers (probe: `cover_build_ui=False` for
Project:Title). That compared a plain list with other stacks' cover lists.
The runner no longer pre-marks the setup, the `library_probe` field in each raw
result records the active mode, and Project:Title is now measured with covers
on (`cover_build_ui=true`, verified in all its warm results).

Controlled diagnostic (real 2692-book library, warm, median of 4 runs, ms;
not part of a published campaign):

| Stack | Open book (minimal) | Change sort | First render | Close book |
|---|---:|---:|---:|---:|
| Stock + cover list | 100.6 | 60.4 | 47.3 | 27.1 |
| m1n1mal + pagecount | 100.2 | 56.1 | 37.0 | 28.9 |
| Project:Title, covers on | 97.6 | 69.1 | 33.6 | 27.2 |
| Project:Title, no covers (the old measurement) | 94.9 | 39.4 | 26.2 | 24.3 |

Loading CoverBrowser with covers costs about 20 ms on a sort change, 17 ms on the
first render and 6–9 ms on opening a book, for every stack that uses it.

### Synthetic stress case: FLAT 2000

This table is the intentionally hostile case: 2,000 EPUBs in one folder. Values
are warm medians in milliseconds; every shown value has 10 measured samples after
two warmups, from a single process per stack. `Open book` is `open_book_minimal`,
isolated from dirty-region instrumentation. Differences of a few milliseconds are
inside the spread of one process; the SimpleUI open-book values
include effects of its own shell.

| Stack | Library render | Open book |
|---|---:|---:|
| CyberUI | 16.1 | 45.8 |
| ZenOS | 27.0 | 58.6 |
| m1n1mal + pagecount | 38.0 | 59.7 |
| Stock | 42.7 | 58.6 |
| Project:Title | 44.1 | 50.9 |
| SimpleUI | 59.2 | 95.2 |
| Project:Title + VOS | 61.0 | 45.5 |
| VOS | 66.1 | 47.9 |
| SimpleUI + VOS | 68.0 | 87.1 |

### Real library: 2,692 EPUBs

`Real 2692` is the total corpus size. Real paging traverses the library root,
which contains exactly **505 visible entries: 500 EPUBs + 5 folders**. The other
2,192 EPUBs remain inside those folders and still participate in indexing,
metadata/cache growth, folder navigation and the remaining Phase 2 scenarios.

The real corpus is the more practically useful result set. Restart values are the median of three isolated process runs; render/open values are warm medians of 10 samples. Memory is one forced-GC checkpoint per stack after the same stress sequence, so it is an observed state point, not a replicated statistical median.

| Stack | Restart → first screen | Restart + navigation to library | Library render | Open book | Live Lua after stress (forced GC) |
|---|---:|---:|---:|---:|---:|
| Stock | 207 ms | 271 ms | 29.1 ms | 103.9 ms | 14.0 MiB |
| m1n1mal + pagecount | 211 ms | 274 ms | 26.3 ms | 110.8 ms | 14.1 MiB |
| Project:Title | 214 ms | 279 ms | 30.4 ms | 98.1 ms | 13.9 MiB |
| CyberUI | 232 ms | 279 ms | 16.1 ms | 93.5 ms | 13.3 MiB |
| VOS | 216 ms | 291 ms | 34.5 ms | 112.5 ms | 15.6 MiB |
| Project:Title + VOS | 228 ms | 333 ms | 45.9 ms | 104.6 ms | 15.3 MiB |
| ZenOS | 307 ms | 403 ms | 17.3 ms | 126.1 ms | 22.2 MiB |
| SimpleUI + VOS | 340 ms | 409 ms | 49.5 ms | 129.2 ms | 77.9 MiB |
| SimpleUI | 332 ms | 413 ms | 50.0 ms | 119.3 ms | 66.0 MiB |

Stacks with Bookshelf appear only for heap. Their stress sequence also opens the shelf, which other stacks don't have, so this is not the same workload: Bookshelf 20.3 MiB, VOS + Bookshelf 21.7, ZenOS + Bookshelf 29.5, SimpleUI + Bookshelf 74.1, SimpleUI + VOS + Bookshelf 85.9.

`RSS` is recorded too, but it is the whole macOS emulator process. It includes native libraries, mappings, allocator behaviour, and cached allocations, so forced-GC live Lua heap is the cleaner plugin-side signal.

### Real-library paging

Warm medians (and, in brackets, the fastest iteration) of 30 transitions per stack in the Phase 2 library root (505 entries:
500 EPUBs + 5 folders). `Entries/page` is the visible page size; comparisons across
different layouts are UX-level, not equal-render-work claims. The dedicated
three-process paging phases were not repeated in this round.

| Stack | Entries/page | Sequential, ms: median (min) | Cached, ms: median (min) |
|---|---:|---:|---:|
| Project:Title | 7 | 14.8 (12.0) | 20.7 (8.5) |
| Project:Title + VOS | 7 | 15.1 (12.7) | 18.6 (9.0) |
| SimpleUI | 9 | 15.3 (8.0) | 13.5 (11.1) |
| VOS | 10 | 15.4 (13.3) | 14.7 (9.1) |
| ZenOS | 5 | 16.1 (5.6) | 16.1 (6.6) |
| SimpleUI + VOS | 9 | 16.1 (8.3) | 12.8 (9.7) |
| CyberUI | 8 | 16.1 (10.7) | 16.1 (9.2) |
| Stock | 10 | 16.6 (9.8) | 16.8 (9.1) |
| m1n1mal + pagecount | 10 | 17.4 (13.6) | 15.7 (10.6) |

The separate `2026-09-03-flash100` sensitivity study added approximately
97–106 ms to the median library transition. It is an injected SDL delay, not a
physical Kindle model.

### CyberUI

CyberUI v1.0.0 (latest stable when measured) was added at a contributor's request (campaign `2026-10-28-cyberui-b`, 0 FAILED). It is a full-screen home plus its own library that sits above the stock browser, so the harness sets it as the start page and drives its screens directly; it has no quick-settings panel, so those two scenarios are UNSUPPORTED. Its library actions finish in one frame: action CPU 1.5-2.1 ms versus 20-44 ms for Stock's render, sort and folder enter. The wall times are therefore pinned at the harness's 16 ms frame floor (16.1 ms), so differences below one frame are not measurable here; close book (32 ms) and restart + navigation (279 ms) are close to Stock. Its sort scenario uses the two of its four sort orders that show different books on page one for the corpus.

### Bookends control

The `2026-10-27-bookends` campaign compared Stock with Stock + Bookends, but Bookends defaults to off and the harness never enabled it: no top-level `enabled` in its settings, and frames identical to Stock's for reader page turn, open book and close book. Opening a book did make 2 more screen refreshes than Stock, consistent with the overlay widget `Bookends:init()` shows whether enabled or not. Its numbers (page turn 4.7 → 16.7 ms and the verdict built on them) are withdrawn: they describe the plugin switched off.

On 2026-11-07 the harness turned it on (`enabled = true`, everything else at the plugin's defaults, so its default preset applies) and measured Stock against Stock + Bookends in four separate processes (`2026-11-07-defaults-2`, `rep1` to `rep3`; one process per variant each, 10 samples per scenario). The frames now differ from Stock's. Median of the 10 samples in each process, in ms:

| Scenario | Stock | + Bookends | Difference per process |
|---|---|---|---|
| Reader page turn | 5.5, 4.1, 4.1, 4.1 | 12.7, 12.6, 11.7, 12.1 | +7.2, +8.5, +7.6, +8.0 |
| Open book (minimal) | 95.7, 97.8, 95.7, 100.5 | 101.1, 103.4, 104.3, 107.7 | +5.4, +5.7, +8.6, +7.2 |
| Close book | 27.5, 28.1, 27.7, 21.8 | 33.3, 29.7, 34.1, 23.5 | +5.8, +1.6, +6.4, +1.7 |
| Open book (with instrumentation) | 42.5, 52.6, 51.6, 63.2 | 69.8, 69.0, 64.5, 61.0 | +27.3, +16.4, +12.9, −2.2 |
| Live Lua heap after stress, MiB | 15.2, 14.6, 14.5, 15.9 | 23.0, 23.5, 22.6, 24.2 | about +8 (stress checkpoint; the generated Bookends reports show reader-cycle heap, +2.4 to +4.3 MiB, a different measure) |

Page turns, minimal open book and heap are higher with Bookends in all four processes; the size of the page-turn difference is not isolated. Per process, 0 to 2 of Stock's 10 turns take 10 ms or more, against 5 to 8 of Bookends' 10 (in `rep3` its first five are under 10 ms, then the last five are 14.9–16.3 ms), so the median mixes "same as Stock" with "one 16 ms frame later", and CPU time in the action is about the same. Stock always ran about 12 s before Bookends (no alternating order), and the withdrawn run showed +12 ms for the disabled plugin with identical frames, so loading the plugin cannot be separated from drawing with it. Close book, where frames match Stock's in 8–9 of 10, and the instrumented open book vary too much to claim a size. These are emulator timings, one process per variant in each campaign, with Bookends at its default preset only.

### Bookshelf at its own defaults

Earlier shelf numbers ran with harness-chosen settings. On 2026-11-07 Bookshelf was measured with its animation (`fast`) and Home view (`spines`) left at the plugin's defaults, on the real library, once as an added plugin and once as the start page (`start_with = "bookshelf"`), against Stock in the same campaign (`2026-11-07-defaults-2`). One warm process each; restart is three processes.

| | Stock | Bookshelf at defaults |
|---|---:|---:|
| Library paging, sequential (stock browser) | 15.3 ms | 15.2 ms |
| Open book (minimal) / close book | 92.3 / 27.8 ms | 101.0 / 31.9 ms |
| Restart to first screen / with navigation | 193 / 249 ms | 198 / 255 ms |
| Live Lua heap after stress | 14.1 MiB | 24.6 MiB |
| Open shelf / first render / close shelf | | 28.0 / 20.6 / 6.8 ms |
| Shelf, page 1↔2 turn (animation `fast`) / animation off | | 100.9 / 38.0 ms |
| As start page: restart to first screen / with navigation | 193 / 249 ms | 376 / 432 ms |

Compare within this campaign only: its Stock differs from the Stock row in the real-library table above, because that comes from another campaign. The start-page row compares different screens: Bookshelf's shelf against Stock's library, and the first-screen check only confirms the widget is on the stack, not that it has painted. Opening a book (minimal) is 8.7 ms slower with Bookshelf loaded; the instrumented open book differs more (49.8 versus 77.5 ms) and the cause was not investigated. Sequential paging through the shelf is not checked in this view: in the first attempt a next-page turn from page 3 stayed on page 3 (each page showed 84 books, 33 pages), so the strict one-page-forward check failed once. Pages in this view hold a variable number of books, which may be the cause, but a Bookshelf bug or harness timing is not excluded and was not investigated. The scenario is recorded as unsupported with that reason in the raw result (not published; the generated report shows "—"). The shelf's cached paging only alternates pages 1 and 2, so this view is not exercised beyond page 2. The harness writes no animation setting at the start (the plugin's own `fast` applies), but it saves `fast` explicitly just before the animation-on measurement; the value read before that is not in the raw results.

## Published campaign status

Campaigns [`2026-09-03-full`](../results/runs/2026-09-03-full/campaign.json),
[`2026-09-03-bookends10-fixed`](../results/runs/2026-09-03-bookends10-fixed/campaign.json)
and [`2026-09-03-flash100`](../results/runs/2026-09-03-flash100/campaign.json) were
generated by the code and dependency revisions recorded in their metadata. These
are aggregated report rows, not a count of individual warm iterations:

| Scope | PASS | FAILED | UNSUPPORTED |
|---|---:|---:|---:|
| Baseline Phase 1 | 1,520 | 0 | 136 |
| Baseline Phase 2 | 611 | 0 | 6 |
| Bookends control | 38 | 0 | 2 |
| Flash100 paging study | 276 | 0 | 0 |

Campaigns `2026-10-27-m1n1mal-v3` and `2026-10-27-pt-covers` (14 stacks and the
Project:Title re-run) report 1,440 + 180 PASS in Phase 1 and 545 + 72 PASS in
Phase 2 with 0 FAILED; their UNSUPPORTED rows (156 + 20 and 8 + 2) are the same
kind of stack-specific gaps. `2026-10-27-vos-141` adds 498 + 196 PASS (Phase 1 and
2, 0 FAILED), and `2026-10-27-bookends` 38 PASS. The `2026-10-27-m1n1mal-v3`
Project:Title and VOS rows are superseded by `2026-10-27-pt-covers` and
`2026-10-27-vos-141`. `2026-11-05-issue2` reports 738 PASS in Phase 1 and 279 PASS in Phase 2 with
0 FAILED (70 and 1 UNSUPPORTED), and `2026-11-06-simpleui` 424 and 162 PASS with 0 FAILED (40 and 0 UNSUPPORTED).
`2026-11-07-defaults-2` ran 16 jobs with 0 FAILED; one earlier attempt (`2026-11-07-defaults`) failed on Bookshelf sequential paging in its default view and is not used.
`2026-11-27-latest` reports 1,466 PASS in Phase 1 and 544 PASS in Phase 2 (122 and 9 UNSUPPORTED), and its controls (`2026-11-27-defaults`, `rep1` to `rep3`) 93 PASS and 4 UNSUPPORTED in the Bookshelf report and 152 PASS and 8 UNSUPPORTED in the Bookends reports. No row is FAILED, but two Phase 2 jobs each had one failed iteration: SimpleUI + VOS and SimpleUI + VOS + Bookshelf each failed one of ten folder-enter iterations (the same exception as in the [latest report](reports/2026-12-30.md)), and the row is computed from the nine that passed. A first attempt of `2026-11-27-latest` was stopped during Phase 1 to fix the harness and its results were deleted.
`2026-12-27-latest` and its controls (`2026-12-27-defaults`, `rep1` to `rep3`) have the same row counts, again with no FAILED row. Six jobs had failed folder-enter iterations, all on SimpleUI + VOS with and without Bookshelf: one of ten on the real library and on HIERARCHICAL 2000, four of ten on HIERARCHICAL 50. Those rows are computed from the iterations that passed. Attempts on 2026-12-26 were measured partly on battery and under other load; they were discarded and their results deleted.

`2026-12-30-latest` reports 1,466 PASS in Phase 1 and 544 PASS in Phase 2 (122 and 9 UNSUPPORTED), and its controls (`defaults`, `defaults-2`, `rep1` to `rep3`) 93 + 93 PASS and 4 + 4 UNSUPPORTED in the two Bookshelf reports and 152 PASS and 8 UNSUPPORTED in the four Bookends reports. No CSV row is FAILED. Six jobs had failed folder-enter iterations: J and K on HIERARCHICAL 50 (4 of 10) and HIERARCHICAL 2000 (1 of 10), and R9 and R10 on the real library (1 of 10); those rows use the samples that passed. The runner stopped at J and R9, so J/K and R9/R10 have no valid block checkpoint; the remaining jobs were measured individually and the reports aggregate the 14 configured stacks. A second Bookshelf-at-defaults control was run because the first differed from 2026-12-27; both agreed.

`UNSUPPORTED` entries describe actions that do not exist for the relevant stack or corpus shape, such as next-page navigation in a single-page library. They are reported explicitly rather than treated as success or as `0 ms`.
