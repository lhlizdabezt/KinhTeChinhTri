"""Reproduce slide 27 with English chart labels."""

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt


# Vietnam National Statistics Office, January 2026 economic release, note 9.
years = range(2019, 2026)
growth = (9.59, 4.99, 5.37, 8.99, 3.54, 9.59, 9.97)
fig, ax = plt.subplots(figsize=(8, 3.5), layout="constrained")
bars = ax.bar([str(year) for year in years], growth, width=0.68, color="#276284")
ax.bar_label(bars, fmt="%.2f", padding=3, fontsize=9)
ax.set_title("Vietnam's annual manufacturing value-added growth", loc="left", pad=10)
ax.set_ylabel("Change from prior year (%)")
ax.set_yticks(range(0, 13, 3))
ax.set_ylim(0, 12)
ax.set_axisbelow(True)
ax.grid(axis="y", color="#dce4e9")
ax.spines[["top", "right", "left"]].set_visible(False)
ax.tick_params(axis="y", length=0)
fig.savefig(Path(__file__).resolve().parents[1] / "assets/vietnam-manufacturing-growth.png", dpi=160)
