"""
extract_proof_dynamics.py -- persist the deep-solved proof-dynamics raw data.

Source: the full-pipeline (learned_second_order_som_v1) mathlib runs' details.jsonl (minif2f excluded
per the corpus constraint). We keep the deep-solved proofs (accepted-skeleton >= 4 steps) and emit
one row per accepted step, plus an aggregates file. This is the scientific object the figure consumes;
keeping per-step rows lets any formal figure rebin at any resolution.

HONEST CAVEAT persisted alongside: the raw `open_goals_before/after` field is a cumulative counter
in these OLD runs (inconsistent across configs; one dir is literally `_stale_trace_semantics`), so it
is NOT used as a live goal-stack. The reliable observables kept here are: the tactic sequence
(classified split/close/rewrite/other), `closed_goals_count` (cumulative, monotone), and the
attempts-gap between accepted steps (search cost). The clean live-stack descent comes from the curated
re-run (ssl_deep_solved_84, current clean-semantics prover) — a separate data file when it lands.
"""
import json, os, glob, re

RUNS = "/Users/rohanvinaik/Projects/Wayfinder/runs"
HERE = os.path.dirname(os.path.abspath(__file__))
OUT_ROWS = os.path.join(HERE, "data", "proof_dynamics_84.jsonl")
OUT_AGG  = os.path.join(HERE, "data", "proof_dynamics_aggregates.json")

SPLIT = {"constructor","refine","intro","intros","rintro","obtain","rcases","cases",
         "induction","use","exists","and_intros","split","by_cases","refine'","fconstructor"}
CLOSE = {"simp","norm_num","exact","rfl","linarith","nlinarith","ring","ring_nf","omega",
         "assumption","tauto","decide","trivial","positivity","aesop","exact?","simpa",
         "norm_cast","field_simp","gcongr","bound"}
REWRITE = {"rw","rewrite","conv","subst","unfold","dsimp","simp_rw","change","show","apply"}

def classify(tac):
    if not tac: return "other"
    t = tac.strip()
    head = re.split(r"[\s\[\(;,]", t, 1)[0].strip()
    if head in ("refine","refine'") and "?" in t: return "split"
    if head in SPLIT: return "split"
    if head in CLOSE: return "close"
    if head in REWRITE: return "rewrite"
    return "other"

def is_success(r):
    return (r.get("success") is True or r.get("honest_success") is True
            or r.get("residual_bucket") == "proved")

# collect best (deepest) accepted skeleton per theorem across runs
best = {}   # tid -> (accepted_steps, source_run, attempts, raw_steps)
for path in sorted(glob.glob(os.path.join(RUNS, "**/details.jsonl"), recursive=True)):
    if "minif2f" in path: continue
    run = os.path.relpath(path, RUNS).replace("/details.jsonl", "")
    for line in open(path):
        line = line.strip()
        if not line: continue
        try: r = json.loads(line)
        except: continue
        if not is_success(r): continue
        acc = [s for s in (r.get("step_trace") or []) if s.get("progress_accepted")]
        if len(acc) < 4: continue
        tid = r.get("theorem_id")
        if tid not in best or len(acc) > len(best[tid][0]):
            best[tid] = (acc, run, r.get("attempts") or 0, len(r.get("step_trace") or []))

rows = []
for tid, (acc, run, attempts, raw_steps) in best.items():
    L = len(acc); prev_att = 0; prev_closed = 0
    for i, s in enumerate(acc):
        att = s.get("step") or 0
        cc = s.get("closed_goals_count") or 0
        rows.append({
            "theorem_id": tid,
            "source_run": run,
            "acc_step_index": i,
            "acc_step_count": L,
            "position": (i + 0.5) / L,          # normalized [0,1] center-of-step
            "tactic": str(s.get("tactic"))[:80],
            "tactic_type": classify(s.get("tactic")),
            "lane": s.get("lane") or "",
            "closed_cum": cc,
            "closed_delta": max(0, cc - prev_closed),
            "search_gap": max(0, att - prev_att),   # attempts since previous accepted step
            "attempt_index": att,
            "total_attempts": attempts,
            "raw_step_trace_len": raw_steps,
        })
        prev_att = att; prev_closed = cc

os.makedirs(os.path.dirname(OUT_ROWS), exist_ok=True)
with open(OUT_ROWS, "w") as f:
    for row in rows:
        f.write(json.dumps(row) + "\n")

# aggregates at deciles (finer than the report quintiles) for the figure
NB = 10
def binidx(pos): return min(NB - 1, int(pos * NB))
agg = {b: {"close":0,"rewrite":0,"split":0,"other":0,"gap":[],"n":0} for b in range(NB)}
for row in rows:
    b = binidx(row["position"])
    agg[b][row["tactic_type"]] += 1
    agg[b]["gap"].append(row["search_gap"])
    agg[b]["n"] += 1
def mean(xs): return sum(xs)/len(xs) if xs else 0.0
deciles = []
for b in range(NB):
    a = agg[b]; tot = a["n"] or 1
    deciles.append({
        "bin": b, "pos_lo": b/NB, "pos_hi": (b+1)/NB, "n": a["n"],
        "close_frac": a["close"]/tot, "rewrite_frac": a["rewrite"]/tot,
        "split_frac": a["split"]/tot, "other_frac": a["other"]/tot,
        "mean_search_gap": mean(a["gap"]),
    })

aggregates = {
    "provenance": {
        "source": "full-pipeline (learned_second_order_som_v1) mathlib details.jsonl runs",
        "runs": sorted({r[1] for r in best.values()}),
        "minif2f_excluded": True,
        "selection": "solved (success/honest_success/proved) AND accepted-skeleton >= 4 steps",
        "n_proofs": len(best),
        "n_accepted_steps": len(rows),
    },
    "caveat": ("open_goals_before/after is a cumulative counter in these OLD runs and is NOT used as a "
               "live goal-stack; reliable observables are tactic-type, closed_goals_count, and search "
               "gap. Clean live-stack descent = curated re-run ssl_deep_solved_84 (pending)."),
    "deciles": deciles,
}
with open(OUT_AGG, "w") as f:
    json.dump(aggregates, f, indent=2)

print("wrote %d accepted-step rows across %d proofs -> %s" % (len(rows), len(best), OUT_ROWS))
print("wrote deciles + provenance -> %s" % OUT_AGG)
