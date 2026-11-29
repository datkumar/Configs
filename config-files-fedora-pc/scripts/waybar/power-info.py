#!/usr/bin/env python3

import html
import json
import re
import subprocess

# Current integrated-graphics PPT scale; raise later (e.g., 150.0 or 250.0) if you add a discrete GPU
MAX_WATTS = 60.0
BAR_CELLS = 6
FRACTIONS = ["", "▏", "▎", "▍", "▌", "▋", "▊", "▉"]


def get_ppt_watts():
    try:
        output = subprocess.check_output(
            ["sensors"],
            stderr=subprocess.DEVNULL,
            text=True,
        )
    except Exception:
        return None

    for line in output.splitlines():
        if line.startswith("PPT:"):
            match = re.search(r"([0-9]+(?:\.[0-9]+)?)\s*W", line)
            if match:
                return float(match.group(1))
    return None


def build_smooth_bar(watts):
    if watts <= 0.1:
        total_eighths = 0
    else:
        ratio = max(0.0, min(1.0, watts / MAX_WATTS))
        total_eighths = max(1, round(ratio * BAR_CELLS * 8))

    full_cells = total_eighths // 8
    remainder = total_eighths % 8

    filled_str = "█" * full_cells
    partial_str = ""
    if full_cells < BAR_CELLS:
        if remainder > 0:
            partial_str = FRACTIONS[remainder]
            empty_cells = BAR_CELLS - full_cells - 1
        else:
            empty_cells = BAR_CELLS - full_cells
    else:
        empty_cells = 0

    active_part = html.escape(filled_str + partial_str)
    empty_part = ""
    if empty_cells > 0:
        track = "█" * empty_cells
        empty_part = f"<span foreground='#3a3f47'>{track}</span>"

    return f"{active_part}{empty_part}"


def classify(watts):
    # Tuned around ~30-40W typical current draw on integrated graphics
    if watts < 25.0:
        return "low", "Low Draw"
    if watts <= 45.0:
        return "moderate", "Normal Draw"
    return "high", "Higher Draw"


def main():
    watts = get_ppt_watts()
    if watts is None:
        print(
            json.dumps(
                {
                    "text": "N/A",
                    "tooltip": "PPT power sensor not found",
                    "class": "unknown",
                }
            )
        )
        return

    rounded = round(watts, 1)
    bar = build_smooth_bar(rounded)
    css_class, tier = classify(rounded)

    print(
        json.dumps(
            {
                "text": f"{rounded:.1f}W {bar}",
                "tooltip": (
                    f"iGPU PPT: {rounded:.1f}W ({tier})\n"
                    f"Current scale: 0–{MAX_WATTS:.0f}W"
                ),
                "class": css_class,
            }
        )
    )


if __name__ == "__main__":
    main()
