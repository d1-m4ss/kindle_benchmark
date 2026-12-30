#!/usr/bin/env python3
"""Build the README charts from the published campaign CSVs.

Every value comes from CAMPAIGN (and its control campaigns), measured on one
harness with the plugin versions in versions.lock.json. Output is plain,
self-contained SVG in docs/charts/:

- overview.svg: every stack against Stock on the like-for-like headline tests;
- one bar chart per test (restart, open book, memory, library render, close
  book, cached library paging, Bookshelf's shelf, Bookends control).

Only like-for-like tests are coloured as faster/slower. Tests where the stacks
do different work (fewer books per page, a different first screen or screen
after closing a book) use neutral colours with the difference named on the chart.
"""
from __future__ import annotations

import csv
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUNS = ROOT / "results" / "runs"
OUT = ROOT / "docs" / "charts"
CAMPAIGN = "2026-12-30-latest"
# Bookends controls, in the order the report numbers them (control 1..4).
BOOKENDS_RUNS = ["2026-12-30-defaults", "2026-12-30-rep1", "2026-12-30-rep2", "2026-12-30-rep3"]
NAMES = {
    "R0_stock": "Stock", "R1_bookshelf": "Bookshelf", "R2_simpleui": "SimpleUI", "R3_zenos": "ZenOS",
    "R4_project_title": "Project:Title", "R5_vos": "VOS", "R6_simpleui_bookshelf": "SimpleUI + Bookshelf",
    "R7_zenos_bookshelf": "ZenOS + Bookshelf", "R8_vos_bookshelf": "VOS + Bookshelf",
    "R9_simpleui_vos": "SimpleUI + VOS", "R10_simpleui_vos_bookshelf": "SimpleUI + VOS + Bookshelf",
    "R11_project_title_vos": "Project:Title + VOS", "R13_m1n1mal": "m1n1mal + pagecount (mine)", "R14_cyberui": "CyberUI",
}
BOOKSHELF_STACKS = ["R1_bookshelf", "R8_vos_bookshelf", "R7_zenos_bookshelf",
                    "R6_simpleui_bookshelf", "R10_simpleui_vos_bookshelf"]
# close_book ends on the plugin's Home on these stacks (restored widget in the raw results),
# on the library everywhere else.
CLOSE_TO_HOME = {"R2_simpleui", "R3_zenos", "R6_simpleui_bookshelf", "R7_zenos_bookshelf",
                 "R9_simpleui_vos", "R10_simpleui_vos_bookshelf", "R14_cyberui"}

INK, MUTED, GRID = "#1f2328", "#57606a", "#d0d7de"
STOCK_FILL, NEUTRAL_FILL = "#6e7781", "#a39d92"
HOME_FILL, LIBRARY_FILL = "#bf8700", "#a39d92"
BOOKENDS_FILL = "#bf8700"
# Diverging blue <-> red around Stock; gray inside +-15 %, treated as equal (unchanged stacks moved
# up to 13 points against Stock between runs on these tests).
# (exclusive upper bound on the whole percentage vs Stock, fill, ink on the fill)
BINS = [
    (-32, "#2a78d6", "#ffffff"), (-19, "#8fb8ea", INK), (-14, "#d4e4f7", INK),
    (15, "#dcd9d2", INK),
    (25, "#f6d2d1", INK), (50, "#ee9a99", INK), (float("inf"), "#e34948", "#ffffff"),
]
BIN_LABELS = ["≤ −33%", "−32…−20%", "−19…−15%", "under ±15%: same", "+15…+24%", "+25…+49%", "≥ +50%"]
FONT = 'font-family="Helvetica, Arial, sans-serif" font-size="13"'

_cache: dict[Path, list[dict]] = {}


def rows(path: Path) -> list[dict]:
    if path not in _cache:
        with open(path, newline="") as f:
            _cache[path] = list(csv.DictReader(f))
    return _cache[path]


def value(stack: str, scenario: str, mode: str = "warm", column: str = "wall_time_ms_median",
          path: Path | None = None) -> float:
    path = path or RUNS / CAMPAIGN / "phase2" / "RESULTS.csv"
    for row in rows(path):
        if (row["Stack"], row["Scenario"], row["Mode"], row["Status"]) == (stack, scenario, mode, "PASS") \
                and row.get(column):
            return float(row[column])
    raise KeyError((path.name, stack, scenario, mode, column))


def heap_mib(stack: str, path: Path | None = None) -> float:
    return value(stack, "memory:post_stress_idle", "warm", "forced_gc_live_heap_kb_median", path) / 1024


def per_page(stack: str) -> int:
    return round(value(stack, "library_cached_paging", column="visible_count_before_median"))


def fill_for(ratio: float) -> tuple[str, str]:
    # Colour by the whole percentage as printed, so two cells showing "+15%" never differ in colour.
    p = round((ratio - 1) * 100)
    for bound, fill, ink in BINS:
        if p < bound:
            return fill, ink
    raise AssertionError(ratio)


def pct(ratio: float) -> str:
    return f"{(ratio - 1) * 100:+.0f}%".replace("-", "−")


def svg(width: int, height: int, body: list[str]) -> str:
    return "\n".join([f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" '
                      f'viewBox="0 0 {width} {height}" {FONT}>',
                      f'<rect width="{width}" height="{height}" fill="#ffffff"/>', *body, "</svg>"]) + "\n"


def text(x: float, y: float, s: str, *, anchor: str = "start", fill: str = INK, size: int | None = None,
         bold: bool = False) -> str:
    extra = (f' font-size="{size}"' if size else "") + (' font-weight="bold"' if bold else "")
    return f'<text x="{x:.1f}" y="{y:.1f}" text-anchor="{anchor}" fill="{fill}"{extra}>{escape(s)}</text>'


def legend_bins(x: float, y: float) -> list[str]:
    out, lx = [], x
    for (_, fill, _), label in zip(BINS, BIN_LABELS):
        out.append(f'<rect x="{lx}" y="{y}" width="14" height="14" rx="3" fill="{fill}" stroke="{GRID}"/>')
        out.append(text(lx + 19, y + 12, label, fill=MUTED, size=12))
        lx += 19 + 6.8 * len(label) + 16
    return out


def bar_chart(path: Path, title: str, subtitle: str, items: list[tuple[str, float, str, str]],
              unit: str, dec: int, notes: list[str], stock: float | None = None,
              legend: list[str] | None = None) -> None:
    """Horizontal bars, one per item: (label, value, right-hand note, fill)."""
    left, bar_w, row_h, top = 210, 470, 26, 74 if legend is None else 100
    width = left + bar_w + 190
    vmax = max(v for _, v, _, _ in items) * 1.02
    height = top + row_h * len(items) + 18 + 18 * len(notes) + 10
    body = [text(12, 26, title, size=16, bold=True), text(12, 47, subtitle, fill=MUTED)]
    if legend:
        body += legend
    labels = []
    for i, (label, v, note, fill) in enumerate(items):
        y = top + i * row_h
        w = max(bar_w * v / vmax, 1)
        is_stock = label == "Stock"
        body.append(text(left - 8, y + 16, label, anchor="end", bold=is_stock))
        body.append(f'<rect x="{left}" y="{y + 4}" width="{w:.1f}" height="{row_h - 8}" rx="2" fill="{fill}"/>')
        tail = f'<tspan dx="6" fill="{MUTED}">{escape(note)}</tspan>' if note else ""
        chars = len(f"{v:.{dec}f} {unit}") + (len(note) + 2 if note else 0)
        labels.append(f'<rect x="{left + w + 3:.1f}" y="{y + 3}" width="{7.3 * chars + 8:.1f}" height="{row_h - 6}" '
                      f'fill="#ffffff"/>')
        labels.append(f'<text x="{left + w + 6:.1f}" y="{y + 16}" fill="{INK}"><tspan font-weight="bold">'
                      f'{v:.{dec}f} {unit}</tspan>{tail}</text>')
    if stock is not None:
        sx = left + bar_w * stock / vmax
        body.append(f'<line x1="{sx:.1f}" y1="{top - 4}" x2="{sx:.1f}" y2="{top + row_h * len(items)}" '
                    f'stroke="{INK}" stroke-width="1" stroke-dasharray="4 3"/>')
        body.append(text(sx, top - 8, "Stock", anchor="middle", fill=MUTED, size=11))
    body += labels
    ny = top + row_h * len(items) + 22
    for k, note in enumerate(notes):
        body.append(text(12, ny + 18 * k, note, fill=MUTED, size=12))
    path.write_text(svg(width, height, body))


def stack_chart(path: Path, title: str, subtitle: str, scenario: str, mode: str, notes: list[str],
                column: str = "wall_time_ms_median", div: float = 1, unit: str = "ms", dec: int = 0) -> None:
    """Like-for-like test: bars coloured against Stock."""
    vals = {k: value(k, scenario, mode, column) / div for k in NAMES}
    stock = vals["R0_stock"]
    items = []
    for k in sorted(NAMES, key=lambda k: vals[k]):
        ratio = vals[k] / stock
        fill = STOCK_FILL if k == "R0_stock" else fill_for(ratio)[0]
        items.append((NAMES[k], vals[k], "" if k == "R0_stock" else pct(ratio), fill))
    bar_chart(path, title, subtitle, items, unit, dec, notes, stock, legend_bins(12, 62))


def overview(path: Path) -> None:
    """Every stack against Stock on the like-for-like headline tests."""
    cols = [
        ("Restart", "+ open library", "process:spawn_to_library_ready_ms", "real_steady_cold", None),
        ("Open", "a book", "open_book_minimal", "warm", None),
        ("Memory", "after stress", "memory:post_stress_idle", "warm", "heap"),
    ]

    def get(k: str, c: tuple) -> float:
        return heap_mib(k) if c[4] == "heap" else value(k, c[2], c[3])

    stock = [get("R0_stock", c) for c in cols]
    order = sorted(NAMES, key=lambda k: (k != "R0_stock", get(k, cols[0])))
    left, cw, ch, top = 250, 170, 40, 92
    width = left + cw * len(cols) + 16
    ly = top + ch * len(order) + 18
    height = ly + 92
    body = [text(12, 26, "KOReader UI plugins against Stock: the overall picture", size=16, bold=True),
            text(12, 47, "Real library of 2,692 EPUBs, emulator. Each cell: result and difference from Stock. "
                 "Lower is better.", fill=MUTED)]
    for j, (head, sub, *_) in enumerate(cols):
        x = left + j * cw + cw / 2
        body += [text(x, top - 24, head, anchor="middle", bold=True), text(x, top - 8, sub, anchor="middle", fill=MUTED)]
    for i, k in enumerate(order):
        y = top + i * ch
        name = NAMES[k] + (" ‡" if k in BOOKSHELF_STACKS else "")
        body.append(text(left - 10, y + ch / 2 + 5, name, anchor="end", bold=k == "R0_stock"))
        for j, c in enumerate(cols):
            v = get(k, c)
            ratio = v / stock[j]
            fill, ink = (STOCK_FILL, "#ffffff") if k == "R0_stock" else fill_for(ratio)
            shown = f"{v:.1f} MiB" if c[4] == "heap" else f"{v:.0f} ms"
            x = left + j * cw
            body.append(f'<rect x="{x + 1}" y="{y + 1}" width="{cw - 2}" height="{ch - 2}" rx="3" fill="{fill}"/>')
            body.append(text(x + cw / 2, y + 17, shown, anchor="middle", fill=ink, bold=True))
            body.append(text(x + cw / 2, y + 32, "Stock" if k == "R0_stock" else pct(ratio), anchor="middle",
                             fill=ink, size=11))
    body += legend_bins(12, ly)
    body.append(text(12, ly + 36, "Stock = KOReader without UI plugins. Blue: faster or lighter than Stock; red: slower "
                     "or heavier; gray: under 15%, treat as the same.", fill=MUTED, size=12))
    body.append(text(12, ly + 54, "‡ With Bookshelf installed: the shelf is a separate screen with its own chart. "
                     "Memory on these stacks includes opening the shelf.", fill=MUTED, size=12))
    body.append(text(12, ly + 72, "Restart + open library ends on each stack's library, which shows 5–10 books per "
                     "page. Other tests have their own charts below.", fill=MUTED, size=12))
    path.write_text(svg(width, height, body))


def library_render(path: Path) -> None:
    vals = {k: value(k, "library_first_render") for k in NAMES}
    items = [(NAMES[k], vals[k], f"· {per_page(k)} books/page", STOCK_FILL if k == "R0_stock" else NEUTRAL_FILL)
             for k in sorted(NAMES, key=lambda k: vals[k])]
    bar_chart(path, "Library: first render of a page", "Median of 10 tries in one session. Not like-for-like: each "
              "UI shows a different number of books per page.", items, "ms", 1,
              ["Fewer books per page means less to draw, so the short bars are not simply faster code.",
               "Many results cluster around 16 ms, about one emulator frame; differences there say little."],
              vals["R0_stock"])


def first_screen(path: Path) -> None:
    vals = {k: value(k, "process:spawn_to_ui_ready_ms", "real_steady_cold") for k in NAMES}
    items = []
    for k in sorted(NAMES, key=lambda k: vals[k]):
        home = k in CLOSE_TO_HOME
        note = "→ its Home" if home else "→ its library" if k == "R13_m1n1mal" else "→ library"
        items.append((NAMES[k], vals[k], note, STOCK_FILL if k == "R0_stock" else HOME_FILL if home else LIBRARY_FILL))
    legend = [f'<rect x="12" y="62" width="14" height="14" rx="3" fill="{HOME_FILL}"/>',
              text(31, 74, "first screen is the plugin's Home", fill=MUTED, size=12),
              f'<rect x="250" y="62" width="14" height="14" rx="3" fill="{LIBRARY_FILL}"/>',
              text(269, 74, "first screen is a library", fill=MUTED, size=12)]
    bar_chart(path, "Restart to the first screen", "Median of 3 fresh starts. Not like-for-like: stacks start on "
              "different screens.", items, "ms", 0,
              ["Compare bars of the same colour only. The next chart (restart and open the library) ends on the",
               "same screen for every stack."], vals["R0_stock"], legend)


def close_book(path: Path) -> None:
    vals = {k: value(k, "close_book") for k in NAMES}
    items = []
    for k in sorted(NAMES, key=lambda k: vals[k]):
        home = k in CLOSE_TO_HOME
        note = "→ Home" + (", book stays open underneath" if k == "R14_cyberui" else "") if home else "→ library"
        items.append((NAMES[k], vals[k], note, STOCK_FILL if k == "R0_stock" else HOME_FILL if home else LIBRARY_FILL))
    legend = [f'<rect x="12" y="62" width="14" height="14" rx="3" fill="{HOME_FILL}"/>',
              text(31, 74, "ends on the plugin's Home", fill=MUTED, size=12),
              f'<rect x="210" y="62" width="14" height="14" rx="3" fill="{LIBRARY_FILL}"/>',
              text(229, 74, "ends on the library", fill=MUTED, size=12)]
    bar_chart(path, "Close a book", "Median of 10 tries in one session. Not like-for-like: stacks end on different "
              "screens.", items, "ms", 1,
              ["Compare bars of the same colour only. This test is also noisy: unchanged stacks moved up to 25",
               "points against Stock between runs. CyberUI closes the book later, outside the timed window (its default).",
               "On the SimpleUI and ZenOS stacks the paint of their Home at the end was not confirmed; those bars may be short."],
              vals["R0_stock"], legend)


def library_paging(path: Path) -> None:
    vals = {k: value(k, "library_cached_paging") for k in NAMES}
    items = [(NAMES[k], vals[k], f"· {per_page(k)} books/page", STOCK_FILL if k == "R0_stock" else NEUTRAL_FILL)
             for k in sorted(NAMES, key=lambda k: vals[k])]
    bar_chart(path, "Library: turning back to a page already shown", "Median of 30 page turns in one session. "
              "Books per page differ between UIs.", items, "ms", 1,
              ["Turning to a new page (not shown) is 14–16 ms on every stack, so it does not separate them.",
               "Many results cluster around 16 ms, about one emulator frame."],
              vals["R0_stock"])


def bookshelf_shelf(path: Path) -> None:
    metrics = [("open the shelf", "open_bookshelf", "#d6d1c7"), ("first render", "bookshelf_first_render", "#a39d92"),
               ("new page, animation off", "bookshelf_sequential_paging_anim_off", "#5f5a52"),
               ("close the shelf", "close_bookshelf", "#c9a24a")]
    left, bar_w, group_h, top = 230, 450, 88, 100
    vmax = max(value(k, s) for k in BOOKSHELF_STACKS for _, s, _ in metrics) * 1.05
    notes = ["Stock has no shelf, so there is no baseline here. Animated page turns are not drawn: their time is set",
             "by the animation. Back to a page already shown: 149 ms at medium in every stack (9 screen updates of",
             "~16.5 ms), 16 ms with animation off; a new page at medium: 155–172 ms. (Default fast speed, separate run: 100 ms.)"]
    height = top + group_h * len(BOOKSHELF_STACKS) + 10 + 18 * len(notes) + 10
    body = [text(12, 26, "Bookshelf: its own shelf, in each stack that has it", size=16, bold=True),
            text(12, 47, "Median of 10 tries per test in one session (30 for page turns). The test sets the "
                 "covers view and medium animation speed.",
                 fill=MUTED)]
    for k, (label, _, fill) in enumerate(metrics):
        lx = 12 + [0, 140, 260, 450][k]
        body.append(f'<rect x="{lx}" y="62" width="14" height="14" rx="3" fill="{fill}"/>')
        body.append(text(lx + 19, 74, label, fill=MUTED, size=12))
    for i, st in enumerate(BOOKSHELF_STACKS):
        y = top + i * group_h
        body.append(text(left - 8, y + 36, NAMES[st], anchor="end"))
        for j, (_, scen, fill) in enumerate(metrics):
            v = value(st, scen)
            w = bar_w * v / vmax
            by = y + 6 + j * 19
            body.append(f'<rect x="{left}" y="{by}" width="{w:.1f}" height="15" rx="2" fill="{fill}"/>')
            body.append(text(left + w + 6, by + 12, f"{v:.1f} ms", size=12))
    ny = top + group_h * len(BOOKSHELF_STACKS) + 16
    for k, note in enumerate(notes):
        body.append(text(12, ny + 18 * k, note, fill=MUTED, size=12))
    path.write_text(svg(left + bar_w + 120, height, body))


def bookends(path: Path) -> None:
    panels = [("Page turn in a book", "ms", 1, lambda st, p: value(st, "reader_page_turn", path=p)),
              ("Memory after stress", "MiB", 1, lambda st, p: heap_mib(st, p))]
    left, bar_w, top, row_h = 120, 230, 100, 22
    panel_w = left + bar_w + 90
    files = [RUNS / r / "phase2" / "BOOKENDS_RESULTS.csv" for r in BOOKENDS_RUNS]
    notes = ["Each control runs Stock and Stock + Bookends 6.1.0 (enabled, default preset) as two separate processes.",
             "Page turn is not slower every time: with Bookends 7–8 of 10 turns take 10–16 ms, on Stock 1–2 of 10.",
             "The page-turn action itself costs the same CPU (~0.4 ms); the extra time comes after it and is not isolated."]
    height = top + len(files) * (2 * row_h + 10) + 10 + 18 * len(notes) + 10
    body = [text(12, 26, "Bookends 6.1.0: Stock with and without it", size=16, bold=True),
            text(12, 47, "Four controls; page turn is the median of 10 turns, memory one reading after a stress "
                 "sequence.", fill=MUTED),
            f'<rect x="12" y="62" width="14" height="14" rx="3" fill="{STOCK_FILL}"/>',
            text(31, 74, "Stock", fill=MUTED, size=12),
            f'<rect x="92" y="62" width="14" height="14" rx="3" fill="{BOOKENDS_FILL}"/>',
            text(111, 74, "Stock + Bookends", fill=MUTED, size=12)]
    for p, (title, unit, dec, get) in enumerate(panels):
        ox = p * panel_w
        vals = [(get("A_stock", f), get("K_stock_bookends", f)) for f in files]
        vmax = max(max(a, b) for a, b in vals) * 1.05
        body.append(text(ox + left, top - 6, title, bold=True))
        for i, (a, b) in enumerate(vals):
            y = top + i * (2 * row_h + 10)
            body.append(text(ox + left - 8, y + row_h + 4, f"control {i + 1}", anchor="end", fill=MUTED))
            for j, (v, fill) in enumerate([(a, STOCK_FILL), (b, BOOKENDS_FILL)]):
                w = bar_w * v / vmax
                by = y + j * row_h + 2
                body.append(f'<rect x="{ox + left}" y="{by}" width="{w:.1f}" height="{row_h - 5}" rx="2" fill="{fill}"/>')
                body.append(text(ox + left + w + 5, by + 13, f"{v:.{dec}f} {unit}", size=12))
    ny = top + len(files) * (2 * row_h + 10) + 16
    for k, note in enumerate(notes):
        body.append(text(12, ny + 18 * k, note, fill=MUTED, size=12))
    path.write_text(svg(2 * panel_w + 20, height, body))


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    for stale in ("scorecard.svg", "scorecard-reddit.svg", "scorecard-reddit.png"):
        (OUT / stale).unlink(missing_ok=True)
    overview(OUT / "overview.svg")
    first_screen(OUT / "restart_first_screen.svg")
    stack_chart(OUT / "restart_library.svg", "Restart and open the library",
                "Median of 3 fresh starts: start KOReader, then go to the library.",
                "process:spawn_to_library_ready_ms", "real_steady_cold",
                ["Every stack ends on its library, so this is the fairest start-up comparison.",
                 "Gray: under 15% from Stock, treat as the same."])
    stack_chart(OUT / "open_book.svg", "Open a book", "Median of 10 tries in one session.",
                "open_book_minimal", "warm",
                ["Unchanged stacks moved up to 13 percentage points against Stock on this test between runs,",
                 "so gray (under 15%) means no real difference and +15% is borderline."])
    stack_chart(OUT / "memory.svg", "Memory after a stress sequence",
                "Lua memory in use after garbage collection, one reading per stack.",
                "memory:post_stress_idle", "warm",
                ["The stress sequence browses the library and opens books; on every Bookshelf stack it also opens",
                 "the shelf. Unchanged stacks moved up to 10 points against Stock between runs."],
                column="forced_gc_live_heap_kb_median", div=1024, unit="MiB", dec=1)
    library_render(OUT / "library_render.svg")
    close_book(OUT / "close_book.svg")
    library_paging(OUT / "library_paging.svg")
    bookshelf_shelf(OUT / "bookshelf_shelf.svg")
    bookends(OUT / "bookends.svg")


if __name__ == "__main__":
    main()
