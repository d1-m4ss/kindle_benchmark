# Test environment

Reference for the host, emulator target, pinned releases and campaign identity. Latest headline results are in the [README](../README.md); previous rounds are in [Campaigns](CAMPAIGNS.md).

## Host and emulator target

- Apple Silicon host, arm64
- macOS / Darwin 27
- Python 3.14.11 (3.14.10 for `2026-11-27-*`, 3.14.7 for the earlier round)
- KOReader SDL emulator hard-gated to 1236 × 1648, 300 DPI, grayscale
- Kindle Paperwhite 11th-generation / PW5-style framebuffer

SDL logical window size and actual render-output size can differ on Retina macOS. The runner aborts unless the actual framebuffer is 1236 × 1648.

## Pinned software

Only tagged stable releases are pinned. Pre-release tags are deliberately excluded (for example the ZenOS `v4.5.0-alphaN` and beta tags), and Project:Title is pinned to the `2026.07-v3.8.3` tag rather than a commit after it. KOReader is on its latest stable release. VOS v1.4.1 changed the default of `hide_empty_folders` to on, which makes VOS leave any empty folder it is asked to open. The flat synthetic libraries have no real subfolder (the folder-enter target is a book's empty `.sdr` sidecar directory), so the harness turns that single VOS option off; every other VOS setting stays at its default.

The table uses the current `versions.lock.json` for the latest run; earlier rounds used the pins in the subsequent columns.

| Component | Latest run (2026-12-30) | Commit | 2026-12-27 | 2026-11-27 | Earlier round (2026-10-27 to 2026-11-07) |
|---|---|---|---|---|---|
| KOReader | [`v2026.07.2`](https://github.com/koreader/koreader/releases/tag/v2026.07.2) | `9192014d8bd82a91dc1012473be0f238dedfdb54` | same | same | same |
| KOReader base | v2013.03-3987-g6e4bc81 | `6e4bc81af4e04f78d81677a323a780a71b29702a` | same | same | same |
| SimpleUI | [`3.2.1`](https://github.com/doctorhetfield-cmd/simpleui.koplugin/releases/tag/3.2.1) | `81d14e04634085dd14d1fb20b6ab8e4c9a903a26` | `3.2.0` (`3f8daf8c`) | `3.1.1` (`758aedde`) | `3.0.1` (`e5cd6dcb`) |
| ZenOS | [`v4.4.2`](https://github.com/xZenLabs/zen-os/releases/tag/v4.4.2) | `d06a8a46a6e6916d97f67e8be62ca9106308a451` | same | `v4.3.2` (`0e54fca3`) | `v4.2.0` (`a2d72301`) |
| Bookshelf | [`v7.0.2`](https://github.com/AndyHazz/bookshelf.koplugin/releases/tag/v7.0.2) | `069deca099a66d46a5cba98d13eb5f7b9556d973` | `v7.0.0` (`ac359d5a`) | `v6.6.1` (`b7be1dd0`) | `v6.0.3` (`c37580a1`) |
| Bookends | [`v6.1.0`](https://github.com/AndyHazz/bookends.koplugin/releases/tag/v6.1.0) | `c953d78f17e06fae8e4ebf7ead21f85ea0d2658f` | `v6.0.1` (`080b3b5a`) | `v5.31.0` (`8f6e1c6b`) | `v5.31.0` (`8f6e1c6b`) |
| Project:Title | [`2026.07-v3.8.3`](https://github.com/joshuacant/ProjectTitle/releases/tag/2026.07-v3.8.3) | `f29b5328f408362a95282ed8786a5b691536260c` | same | same | same |
| VOS | [`v1.4.2`](https://github.com/SeriousHornet/vos.koplugin/releases/tag/v1.4.2) | `ebd93795f8d20cbb2211d22fb11feb685ee2b07e` | same | `v1.4.1` (`a5c91d88`) | `v1.4.1` (`a5c91d88`) |
| CyberUI | [`v1.6.2`](https://github.com/EmirErtorer/CyberUI.koplugin/releases/tag/v1.6.2) | `6462afb38f9719f3208c51c52452e373b07531f0` | `v1.6.1` (`813f049e`) | `v1.5.0` (`f06602aa`) | `v1.0.0` (`b7e61e0f`) |
| m1n1mal (my own plugin, not published yet) | `local-2026-11-06` (local) | `5e4f6338744a6880ee079599b573b34be513eed7` | same | same | `local-2026-10-27` (`44ea3f53`) |
| pagecount (part of m1n1mal, not published yet) | `local-2026-11-06` (local) | `5e4f6338744a6880ee079599b573b34be513eed7` | same | same | `local-2026-10-27` (`44ea3f53`) |
| LeanUI (abandoned local rebuild) | not compared | | not compared | not compared | `rebuild-local-2026-10-27` (`5c5b2d5b`) |

`versions.lock.json` is the single source of truth. `setup.sh` and `scripts/run_benchmarks.py` both read it, so bumping a dependency is a one-file edit:

1. Change `tag`, `commit`, `date`, `release_url` and `tree_url` for that entry.
2. Run `./setup.sh`. It checks out the pinned revisions and fails if any checkout drifts from the lock file.
3. Run `./build.sh` if KOReader itself changed.
4. Start a **new campaign**. The lock file's SHA-256 is part of the campaign identity, so a running campaign refuses to mix revisions and results from different locks are not comparable.

### Baseline change

For `2026-12-30-*` SimpleUI 3.2.0 → 3.2.1, Bookshelf 7.0.0 → 7.0.2, Bookends 6.0.1 → 6.1.0 and CyberUI 1.6.1 → 1.6.2; the others had no newer stable release. The harness and runner are unchanged from 2026-12-27. A second Bookshelf-at-defaults control was added because the first differed from 2026-12-27; both showed the same direction.

For `2026-12-27-*` SimpleUI 3.1.1 → 3.2.0, ZenOS v4.3.2 → v4.4.2, Bookshelf v6.6.1 → v7.0.0, Bookends v5.31.0 → v6.0.1, VOS v1.4.1 → v1.4.2 and CyberUI v1.5.0 → v1.6.1; the others had no newer stable release. The harness follows SimpleUI 3.2, which keeps its Home open under the library, so these campaigns are not comparable with earlier ones except against their own Stock.

For `2026-11-27-*` SimpleUI 3.0.1 → 3.1.1, ZenOS v4.2.0 → v4.3.2, Bookshelf v6.0.3 → v6.6.1, CyberUI v1.0.0 → v1.5.0 and m1n1mal/pagecount `44ea3f53` → `5e4f6338`; the others had no newer stable release. LeanUI was dropped. The harness also changed (KOReader's Exit at the end of each process, CyberUI's parked reader closed outside timing), so these campaigns are not comparable with earlier ones except against their own Stock.

For `2026-10-27-*` the plugins were moved to their latest stable releases: SimpleUI 2.7.1 → 3.0.1, ZenOS v3.3.1 → v4.2.0, Bookshelf v5.2.1 → v6.0.3, Bookends v5.26.0 → v5.31.0, VOS v1.3.4 → v1.4.1. SimpleUI 3.0 starts in the file manager by default, so the harness now sets `start_with = homescreen_simpleui` to keep measuring it from its Home Screen. m1n1mal and pagecount (a small quick panel, corner lines and background page counts on top of KOReader's own library) were added as stack `N`. Earlier campaigns used older pins and are not comparable.


The pinned revisions above changed after the `2026-08-31-fixed` campaign was published: KOReader `1e2fa5f1` → `9192014d`, KOReader base `6232b260` → `6e4bc81a`, Bookshelf `643bc21f` (v4.4.0) → `c20ffdec` (v4.4.1), Project:Title `4dc97e62` → `f29b5328`. The published `2026-08-31-fixed` campaign predates this bump and also predates the paging-instrumentation and hierarchical-dataset fixes below — its paging/cached-paging numbers are not comparable to a campaign run against the current pinned revisions. See the deprecation banner in that campaign's phase1/phase2 reports.
