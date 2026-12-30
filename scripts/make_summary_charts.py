#!/usr/bin/env python3
"""Build the README scorecard and the static Reddit scorecard from the published campaign CSV.

Every value comes from one campaign (CAMPAIGN), measured on one harness with
the plugin versions in versions.lock.json. The charts are written as plain,
self-contained SVG to docs/charts/scorecard.svg (README, with hover tooltips)
and docs/charts/scorecard-reddit.svg (static caption). Pass --png to also
export docs/charts/scorecard-reddit.png at 1900 px with rsvg-convert.
"""
from __future__ import annotations

import argparse
import csv
import shutil
import subprocess
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUNS = ROOT / "results" / "runs"
OUT = ROOT / "docs" / "charts"
CAMPAIGN = "2026-12-30-latest"
NAMES = {
    "R0_stock": "Stock", "R1_bookshelf": "Bookshelf", "R2_simpleui": "SimpleUI", "R3_zenos": "ZenOS",
    "R4_project_title": "Project:Title", "R5_vos": "VOS", "R6_simpleui_bookshelf": "SimpleUI + Bookshelf",
    "R7_zenos_bookshelf": "ZenOS + Bookshelf", "R8_vos_bookshelf": "VOS + Bookshelf",
    "R9_simpleui_vos": "SimpleUI + VOS", "R10_simpleui_vos_bookshelf": "SimpleUI + VOS + Bookshelf",
    "R11_project_title_vos": "Project:Title + VOS", "R13_m1n1mal": "m1n1mal + pagecount", "R14_cyberui": "CyberUI",
}
# Stacks with Bookshelf: it is a shelf of its own beside the library, so in the main grid
# their library and book rows go through the other plugin (or Stock's browser) with
# Bookshelf installed; the shelf itself is in the second grid.
BOOKSHELF_STACKS = ["R1_bookshelf", "R8_vos_bookshelf", "R7_zenos_bookshelf",
                    "R6_simpleui_bookshelf", "R10_simpleui_vos_bookshelf"]
# Bookshelf's own shelf (harness sets the animation: `medium`, then off).
SHELF_COLUMNS = [
    ("Open", "the shelf", "open_bookshelf", 0),
    ("Shelf", "first render", "bookshelf_first_render", 0),
    ("Page turn", "animation medium", "bookshelf_cached_paging", 0),
    ("Page turn", "animation off", "bookshelf_cached_paging_anim_off", 0),
    ("Close", "the shelf", "close_bookshelf", 0),
]
# Stacks with a scenario that failed in some iterations (named in the README).
FLAGGED = {"R9_simpleui_vos", "R10_simpleui_vos_bookshelf"}
# Cells whose work is not the same as Stock's (explained under the chart).
CELL_MARKS = {("R14_cyberui", "close_book"): " \u2020"}
# These stacks return Home on close_book; the others return to the library.
HOME_CLOSE_STACKS = {
    "R2_simpleui", "R3_zenos", "R6_simpleui_bookshelf", "R7_zenos_bookshelf",
    "R9_simpleui_vos", "R10_simpleui_vos_bookshelf", "R14_cyberui",
}
REDDIT_PNG_WIDTH = 1900
_rows: list[dict] | None = None


def metric(stack: str, scenario: str, mode: str, column: str = "wall_time_ms_median") -> float:
    global _rows
    if _rows is None:
        _rows = list(csv.DictReader(open(RUNS / CAMPAIGN / "phase2" / "RESULTS.csv")))
    for row in _rows:
        if (row["Stack"], row["Scenario"], row["Mode"], row["Status"]) == (stack, scenario, mode, "PASS") and row.get(column):
            return float(row[column])
    raise KeyError((stack, scenario, mode))


# Scorecard columns: (header, sub-header, scenario, mode, csv column, divisor, unit, decimals, latency)
SCORE_COLUMNS = [
    ("Restart", "to first screen", "process:spawn_to_ui_ready_ms", "real_steady_cold", "wall_time_ms_median", 1, "ms", 0, True),
    ("Restart", "+ open library", "process:spawn_to_library_ready_ms", "real_steady_cold", "wall_time_ms_median", 1, "ms", 0, True),
    ("Library", "first render", "library_first_render", "warm", "wall_time_ms_median", 1, "ms", 1, True),
    ("Open", "a book", "open_book_minimal", "warm", "wall_time_ms_median", 1, "ms", 0, True),
    ("Close", "a book", "close_book", "warm", "wall_time_ms_median", 1, "ms", 1, True),
    ("Memory", "after stress", "memory:post_stress_idle", "warm", "forced_gc_live_heap_kb_median", 1024, "MiB", 1, False),
]
# Diverging blue <-> red around Stock, neutral gray inside the noise band (+-10 %).
# (upper ratio bound, fill, ink)
SCORE_BINS = [
    (0.67, "#2a78d6", "#ffffff"), (0.80, "#8fb8ea", "#1f2328"), (0.90, "#d4e4f7", "#1f2328"),
    (1.10, "#f0efec", "#1f2328"),
    (1.25, "#f6d2d1", "#1f2328"), (1.50, "#ee9a99", "#1f2328"), (float("inf"), "#e34948", "#ffffff"),
]


def score_cell(ratio: float) -> tuple[str, str]:
    for bound, fill, ink in SCORE_BINS:
        if ratio <= bound:
            return fill, ink
    raise AssertionError(ratio)


def cell_mark(key: str, scenario: str) -> str:
    marks = CELL_MARKS.get((key, scenario), "")
    if scenario == "close_book" and key in HOME_CLOSE_STACKS:
        marks += " \u00a7"
    return marks


def scorecard(path: Path, *, static: bool = False) -> None:
    """One grid: every stack against Stock on every headline metric."""
    stock = {c[2]: metric("R0_stock", c[2], c[3], c[4]) for c in SCORE_COLUMNS}
    order = sorted(NAMES, key=lambda k: (k != "R0_stock", metric(k, SCORE_COLUMNS[1][2], SCORE_COLUMNS[1][3])))
    left, cw, ch, top, legend_h = 230, 118, 40, 86, 118
    shelf_top = top + ch * len(order) + legend_h + 70
    width = left + cw * len(SCORE_COLUMNS) + 12
    height = shelf_top + ch * len(BOOKSHELF_STACKS) + 40
    subtitle = f"Campaign {CAMPAIGN}. Each cell: the median, and the difference from Stock."
    if static:
        subtitle += " \u00a7 marks close book returning Home, not the library."
    else:
        subtitle += " Hover a cell for the exact value."
    out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" font-family="Helvetica, Arial, sans-serif" font-size="13">',
           f'<rect width="{width}" height="{height}" fill="#ffffff"/>',
           '<text x="12" y="26" font-size="15" font-weight="bold" fill="#1f2328">Every stack against Stock, real library of 2,692 EPUBs (lower is better in every column)</text>',
           f'<text x="12" y="46" fill="#57606a">{escape(subtitle)}</text>']
    for j, (head, sub, *_) in enumerate(SCORE_COLUMNS):
        x = left + j * cw + cw / 2
        out.append(f'<text x="{x}" y="{top - 22}" text-anchor="middle" font-weight="bold" fill="#1f2328">{head}</text>')
        out.append(f'<text x="{x}" y="{top - 7}" text-anchor="middle" fill="#57606a">{sub}</text>')
    for i, key in enumerate(order):
        y = top + i * ch
        name = NAMES[key] + (" *" if key in FLAGGED else "") + (" \u2021" if key in BOOKSHELF_STACKS else "")
        weight = ' font-weight="bold"' if key == "R0_stock" else ""
        out.append(f'<text x="{left - 10}" y="{y + ch / 2 + 5}" text-anchor="end" fill="#1f2328"{weight}>{escape(name)}</text>')
        for j, (head, sub, scenario, mode, column, div, unit, dec, latency) in enumerate(SCORE_COLUMNS):
            x = left + j * cw
            box = f'x="{x + 1}" y="{y + 1}" width="{cw - 2}" height="{ch - 2}" rx="3"'
            value = metric(key, scenario, mode, column)
            ratio = value / stock[scenario]
            fill, ink = score_cell(ratio)
            delta = "Stock" if key == "R0_stock" else f"{(ratio - 1) * 100:+.0f}%".replace("-", "−")
            tip = f"{NAMES[key]}, {head.lower()} {sub}: {value / div:.{dec}f} {unit} ({delta} vs Stock {stock[scenario] / div:.{dec}f} {unit})"
            out.append(f'<g><title>{escape(tip)}</title><rect {box} fill="{fill}"/>')
            out.append(f'<text x="{x + cw / 2}" y="{y + 17}" text-anchor="middle" fill="{ink}" font-weight="bold">{value / div:.{dec}f} {unit}{cell_mark(key, scenario)}</text>')
            out.append(f'<text x="{x + cw / 2}" y="{y + 32}" text-anchor="middle" fill="{ink}" font-size="11">{delta}</text></g>')
    ly = top + ch * len(order) + 18
    labels = ["≤ −33%", "−33…−20%", "−20…−10%", "±10% (noise)", "+10…+25%", "+25…+50%", "> +50%"]
    out.append(f'<text x="12" y="{ly + 13}" fill="#57606a">Against Stock:</text>')
    for k, ((_, fill, _), label) in enumerate(zip(SCORE_BINS, labels)):
        x = 112 + k * 100
        out.append(f'<rect x="{x}" y="{ly}" width="16" height="16" rx="3" fill="{fill}" stroke="#d0d7de"/>')
        out.append(f'<text x="{x + 22}" y="{ly + 13}" fill="#57606a">{label}</text>')
    out.append(f'<text x="12" y="{ly + 38}" fill="#57606a">Blue: faster or lighter than Stock; red: slower or heavier. * one folder-enter iteration in ten failed (see caveats).</text>')
    out.append(f'<text x="12" y="{ly + 56}" fill="#57606a">\u2021 Bookshelf installed: it is a separate shelf, so library and book columns go through the other plugin or Stock\'s browser; its shelf is below.</text>')
    out.append(f'<text x="12" y="{ly + 74}" fill="#57606a">\u2020 CyberUI shows home over the still-open book and closes the book later (its default); the later close is not in this cell.</text>')
    out.append(f'<text x="12" y="{ly + 92}" fill="#57606a">\u00a7 Close book returns to Home on SimpleUI, ZenOS (and stacks with either) and CyberUI; other stacks return to the library.</text>')
    out.append(f'<text x="12" y="{shelf_top - 44}" font-size="15" font-weight="bold" fill="#1f2328">Bookshelf\'s own shelf, in each stack that has it (Stock has no shelf to compare with)</text>')
    for j, (head, sub, _, _) in enumerate(SHELF_COLUMNS):
        x = left + j * cw + cw / 2
        out.append(f'<text x="{x}" y="{shelf_top - 22}" text-anchor="middle" font-weight="bold" fill="#1f2328">{head}</text>')
        out.append(f'<text x="{x}" y="{shelf_top - 7}" text-anchor="middle" fill="#57606a">{sub}</text>')
    for i, key in enumerate(BOOKSHELF_STACKS):
        y = shelf_top + i * ch
        out.append(f'<text x="{left - 10}" y="{y + ch / 2 + 5}" text-anchor="end" fill="#1f2328">{escape(NAMES[key])}</text>')
        for j, (head, sub, scenario, dec) in enumerate(SHELF_COLUMNS):
            x = left + j * cw
            value = metric(key, scenario, "warm")
            tip = f"{NAMES[key]}, {head.lower()} {sub}: {value:.1f} ms"
            out.append(f'<g><title>{escape(tip)}</title><rect x="{x + 1}" y="{y + 1}" width="{cw - 2}" height="{ch - 2}" rx="3" fill="#f6f8fa" stroke="#d0d7de"/>')
            out.append(f'<text x="{x + cw / 2}" y="{y + ch / 2 + 5}" text-anchor="middle" fill="#1f2328" font-weight="bold">{value:.{dec}f} ms</text></g>')
    out.append(f'<text x="12" y="{shelf_top + ch * len(BOOKSHELF_STACKS) + 24}" fill="#57606a">Animation set by the harness here; at the plugin\'s own default (fast) a page turn took 100 ms in the separate defaults run.</text>')
    out.append("</svg>")
    path.write_text("\n".join(out) + "\n")


def render_reddit_png(svg: Path, png: Path) -> None:
    converter = shutil.which("rsvg-convert")
    if not converter:
        raise SystemExit("rsvg-convert is required for --png")
    subprocess.run([converter, "-w", str(REDDIT_PNG_WIDTH), "-o", str(png), str(svg)], check=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--png", action="store_true",
        help="also render docs/charts/scorecard-reddit.png at 1900 px (needs rsvg-convert)",
    )
    args = parser.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    scorecard(OUT / "scorecard.svg")
    scorecard(OUT / "scorecard-reddit.svg", static=True)
    if args.png:
        render_reddit_png(OUT / "scorecard-reddit.svg", OUT / "scorecard-reddit.png")


if __name__ == "__main__":
    main()
