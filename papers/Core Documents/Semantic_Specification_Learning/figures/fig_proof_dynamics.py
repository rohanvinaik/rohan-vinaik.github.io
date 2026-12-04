"""
fig_proof_dynamics.py -- SSL proof-domain figure: the bulk->tail knee in proof search.

Two orthogonal compression channels (SEMIOTICS §8) over normalized proof position, across 84
deep-solved mathlib proofs (accepted-skeleton >= 4 steps, full-pipeline runs):
  LEFT  — tactic-type composition: closing tactics dominate early and decline; rewriting rises late.
          The qualitative regime shift (cheap 1:1 discharge -> restructuring the hard residual).
  RIGHT — search cost per accepted step (attempts): ~2.5x rise start->end. The load-bearing finding;
          the diminishing marginal descent the completeness equation's tail predicts, measured in the
          proof domain via a DIFFERENT greedy policy (ease-first) than teaching/code (yield-first).

Reads the persisted raw data (data/proof_dynamics_*.{jsonl,json}); regenerate that via
extract_proof_dynamics.py. Transparent PNG, dual-mode (light preprint + dark terminal site).
"""
import json, os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import style as S

HERE = os.path.dirname(os.path.abspath(__file__))
AGG = os.path.join(HERE, "data", "proof_dynamics_aggregates.json")
ROWS = os.path.join(HERE, "data", "proof_dynamics_84.jsonl")
OUT = os.path.join(HERE, "fig_proof_dynamics.png")

agg = json.load(open(AGG))
dec = agg["deciles"]
prov = agg["provenance"]
xs = [(d["pos_lo"] + d["pos_hi"]) / 2 for d in dec]

# per-proof search-gap points for the faint spread on the right panel
pts = {}
for line in open(ROWS):
    r = json.loads(line)
    pts.setdefault(round(r["position"], 3), []).append(r["search_gap"])

S.apply()
fig, (axL, axR) = plt.subplots(1, 2, figsize=(11.0, 4.5))
fig.subplots_adjust(left=0.06, right=0.985, top=0.74, bottom=0.16, wspace=0.22)

# ---------------- LEFT: tactic-type composition ----------------
for key in ("close", "rewrite", "split"):
    ys = [100 * d["%s_frac" % key] for d in dec]
    axL.plot(xs, ys, color=S.TACTIC_COLORS[key], marker="o", ms=3.4, lw=2.0,
             label=S.TACTIC_LABEL[key], zorder=3)
axL.set_title("Tactic composition shifts across the proof", loc="left")
axL.set_xlabel("Normalized proof position  (0 = first accepted step,  1 = last)")
axL.set_ylabel("Share of accepted steps  (%)")
axL.set_xlim(0, 1); axL.set_ylim(0, 82)
axL.legend(loc="upper right", ncol=1, handlelength=1.6, borderaxespad=0.4)
# earned callouts (findings the prose pays off)
axL.annotate("Closes dominate early\n(cheap 1:1 discharge)", xy=(0.02, 77),
             color=S.P.close, fontsize=7.6, va="top", fontweight="bold")
axL.annotate("Rewriting rises late\n(restructuring the hard residual)", xy=(0.44, 15),
             color=S.P.rewrite, fontsize=7.6, va="center", fontweight="bold")

# ---------------- RIGHT: search cost per accepted step ----------------
# faint per-proof spread
for pos, gaps in pts.items():
    for g in gaps:
        axR.plot(pos, g, ".", color=S.P.mute, alpha=0.10, ms=4, zorder=1)
ys = [d["mean_search_gap"] for d in dec]
axR.plot(xs, ys, color=S.P.accent, marker="o", ms=4.2, lw=2.4, zorder=4,
         label="Mean attempts / accepted step")
axR.set_title("Search cost climbs toward the tail", loc="left")
axR.set_xlabel("Normalized proof position  (0 = first accepted step,  1 = last)")
axR.set_ylabel("Search cost  (attempts per accepted step)")
axR.set_xlim(0, 1)
ymax = max(ys) * 1.9
axR.set_ylim(0, ymax)
axR.legend(loc="upper left", handlelength=1.6)
# ratio callout
r0, r1 = ys[0], ys[-1]
axR.annotate("%.1f× costlier\nat the tail" % (r1 / r0), xy=(xs[-1], r1),
             xytext=(0.60, r1 * 1.28), color=S.P.accent, fontsize=8.4, fontweight="bold",
             va="center",
             arrowprops=dict(arrowstyle="-", color=S.CALLOUT["cost"], lw=1.0,
                             connectionstyle="arc3,rad=-0.2"))

S.editorial_header(
    fig,
    title="The bulk-to-tail knee, measured in proof search",
    subtitle=("%d deep-solved mathlib proofs · marginal descent diminishes toward the tail "
              "— same shape as the teaching/code domain, opposite greedy ordering"
              % prov["n_proofs"]),
)
S.editorial_footer(
    fig,
    source=("SOURCE  Wayfinder full-pipeline runs (learned_second_order_som_v1), %d accepted steps  ·  "
            "observables: tactic-type + search gap (open_goals counter unreliable in these runs)  ·  "
            "curated clean-semantics re-run pending" % prov["n_accepted_steps"]),
)

fig.savefig(OUT)
print("wrote", OUT)
print("decile close%%:", ["%.0f" % (100*d["close_frac"]) for d in dec])
print("decile rewrite%%:", ["%.0f" % (100*d["rewrite_frac"]) for d in dec])
print("decile search-gap:", ["%.1f" % d["mean_search_gap"] for d in dec])
print("tail/head cost ratio: %.2f" % (ys[-1]/ys[0]))
