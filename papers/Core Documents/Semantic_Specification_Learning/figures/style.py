"""
style.py -- the shared editorial chassis for the SSL (Semantic Specification Learning) figures.

The one place the figure suite's voice lives (per SEMIOTICS_OF_COMMUNICATION.md §10). Every figure
imports apply(), the palette, the tactic-type color map, and the header/footer helpers, so the suite
reads as a single editorial process rather than N independent scripts. Ported from the Ephemeris
chassis and re-tuned for the proof-dynamics domain.

Register choices (dual-mode: survives both a light preprint page and the dark terminal site #0a0a0a):
  * transparent background + mid-luminance text (L≈0.20–0.27) -> readable on light AND dark;
  * three spines removed (open frame = editorial, not the four-sided science-journal box);
  * left-aligned bold titles; no tick marks; monospace metadata footer;
  * muted palette; ONE earned accent (emerald φ, a terminal-green nod, dual-safe) reserved for the
    load-bearing finding (search cost per accepted step); every callout color is a finding the prose
    pays off. Tactic-type colors carry the domain semantics: close = cool (the easy 1:1 discharge),
    rewrite = warm (the hard residual it exposes), split = a distinct muted violet (branching).
"""
from dataclasses import dataclass
import matplotlib as mpl
from matplotlib.lines import Line2D


@dataclass(frozen=True)
class Palette:
    ink:  str = "#7A8290"   # primary text   — L≈0.20, reads on light + dark
    mute: str = "#8F97A4"   # axis labels    — L≈0.27
    rule: str = "#B0B6C0"   # divider rules / annotation lines
    grid: str = "#A4AAB4"   # gridlines (alpha applied in rcParams)
    accent:  str = "#2FA36B"   # the finding — emerald (terminal-green nod, dual-safe): search cost
    close:   str = "#5E7CB0"   # closing tactics — cool blue (the easy 1:1 discharge, PAC-tail-like)
    rewrite: str = "#C56B3A"   # rewriting tactics — warm (the hard residual; "watch out")
    split:   str = "#B58BB0"   # splitting tactics — muted violet (branching, a different class)
    other:   str = "#BFC4CC"   # everything else — light neutral


P = Palette()

# Tactic-type colors — muted, STABLE across every figure so the reader cross-indexes without a legend.
TACTIC_COLORS = {
    "close":   P.close,
    "rewrite": P.rewrite,
    "split":   P.split,
    "other":   P.other,
}
TACTIC_LABEL = {
    "close":   "Close  (simp, norm_num, exact, ring …)",
    "rewrite": "Rewrite  (rw, simp_rw, conv, apply …)",
    "split":   "Split  (constructor, intro, rcases …)",
    "other":   "Other",
}

# Callout colors — keyed by FINDING, not category. Each is earned (referenced in the prose).
CALLOUT = {
    "cost":     P.accent,    # the search-cost rise (the knee / diminishing marginal descent)
    "discharge": P.close,    # early cheap closes dominate
    "residual": P.rewrite,   # the hard coupled residual (rewriting rises late)
}

# Distribution-channel backgrounds for dual-mode verification (preview_dualbg.py).
LIGHT_BG = (247, 247, 248)   # near-white preprint / light page
DARK_BG  = (10,  10,  10)    # rohan-vinaik.github.io terminal dark (#0a0a0a)


def apply():
    """Install the editorial rcParams. Call once at the top of every figure script."""
    mpl.rcParams.update({
        "figure.facecolor":   "none",
        "axes.facecolor":     "none",
        "savefig.facecolor":  "none",
        "savefig.transparent": True,
        "savefig.bbox":       "tight",
        "savefig.dpi":        200,

        "font.family":        "sans-serif",
        "font.sans-serif":    ["JetBrains Mono", "Avenir Next", "Helvetica Neue", "DejaVu Sans"],
        "font.size":          10,

        "axes.spines.top":    False,
        "axes.spines.right":  False,
        "axes.spines.left":   False,     # only the bottom spine remains
        "axes.edgecolor":     P.mute,
        "axes.titleweight":   "bold",
        "axes.titlelocation": "left",    # editorial, not centered-science
        "axes.titlepad":      12,
        "axes.titlecolor":    P.ink,
        "axes.labelcolor":    P.mute,
        "axes.labelsize":     10,

        "xtick.color":        P.mute,
        "ytick.color":        P.mute,
        "xtick.labelcolor":   P.ink,
        "ytick.labelcolor":   P.ink,
        "xtick.major.size":   0,         # no tick marks — labels align directly
        "ytick.major.size":   0,
        "xtick.labelsize":    8.5,
        "ytick.labelsize":    8.5,

        "grid.color":         P.grid,
        "grid.linewidth":     0.5,
        "grid.alpha":         0.45,
        "axes.grid":          True,
        "axes.axisbelow":     True,      # grid behind data, always

        "legend.frameon":     False,
        "legend.fontsize":    8.5,
        "lines.linewidth":    2.0,
    })


def editorial_header(fig, title, subtitle=None, x=0.02, y=0.98):
    """Bold left-aligned title + muted subtitle + a thin rule — the register enforcer."""
    fig.text(x, y, title, ha="left", va="top", color=P.ink, fontweight="bold", fontsize=13)
    if subtitle:
        fig.text(x, y - 0.052, subtitle, ha="left", va="top", color=P.mute, fontsize=9.5)
    line = Line2D([x, 0.98], [y - 0.082, y - 0.082], color=P.rule,
                  lw=0.8, transform=fig.transFigure)
    fig.add_artist(line)


def editorial_footer(fig, source, x=0.02, y=0.015):
    """Small monospace metadata strip at the figure bottom — the textbook 'produced' tell."""
    fig.text(x, y, source, ha="left", va="bottom", color=P.mute, fontsize=7,
             family="monospace")


def prettify(name):
    """Normalize raw identifiers to display form (the single most recognizable script tell)."""
    table = {
        "close": "Close", "rewrite": "Rewrite", "split": "Split", "other": "Other",
    }
    return table.get(name, name)
