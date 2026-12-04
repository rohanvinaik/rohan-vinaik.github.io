# Full Wayfinder → Aristotle Pipeline Runbook — all 9 theorems, uniform v4.28

*Spec pass (not yet executed). Purpose: re-drive all 9 SSL / Ansatz / Socratic theorems through ONE
identical pipeline on ONE Mathlib version (v4.28.0), so the whole set carries homogeneous provenance
instead of the current mix (some Aristotle-proved, some hand-structured; some verified at v4.27, some at
v4.28). Companion to `Wayfinder/WAYFINDER_MCP_NOTES.md` (the gotchas) and `SESSION_HANDOFF_2026-07-09.md`
(the state). Decision locked: **unify verification at v4.28**; **spec only** until greenlit.*

## The 9-theorem manifest

| # | Lean name | canonical file | block | prior route (heterogeneous — being unified) |
|---|---|---|---|---|
| 1 | `survivingDOF_antitone` | `fisher_bridge.lean` | Fisher/SSL — Lemma B | checked @v4.28 |
| 2 | `resolve_iff_surprise` | `fisher_bridge.lean` | Fisher/SSL — Thm 2 core | checked @v4.28 |
| 3 | `kl_eq_fisher_quadform` | `fisher_bridge_part2.lean` | Fisher/SSL — Lemma A | Aristotle @v4.28, re-typechecked @v4.27 |
| 4 | `noiseless_identified_iff_full_rank` | `fisher_bridge_part2.lean` | Fisher/SSL — Thm 1 | Aristotle @v4.28, re-typechecked @v4.27 |
| 5 | `resolvedDOF_mono` | `ssl_compressibility.lean` | SSL §3.7 compressibility | local |
| 6 | `depletion_time` | `ansatz_depletion.lean` | Ansatz/Pesin core | local |
| 7 | `target_is_null` | `socratic_separation_ac.lean` | Socratic Claim (a) | local, structured |
| 8 | `membership_cannot_localize` | `socratic_separation_b.lean` | Socratic Claim (b) — crown jewel | Wayfinder-triaged → structured witness, no Aristotle |
| 9 | `field_identifies` | `socratic_separation_ac.lean` | Socratic Claim (c)-core | local, structured |

Success criterion for the full run: **9/9** with `LEAN_EXIT=0` and `#print axioms` =
`[propext, Classical.choice, Quot.sound]` (no `sorryAx`), **all verified in the same v4.28.0 project**.

## Prerequisite — unify the verification project at v4.28 (the one design fix)

Today the verify project (`Wayfinder/data/lean_project/`) is v4.27; the Aristotle target is v4.28 → minor-
version caveat. To remove it, stand up / repair a single v4.28.0 verification project and use it for BOTH
the free local path and the Stage-4 gate.

```bash
# Reusable project already at v4.28 toolchain but inconsistent oleans (per WAYFINDER_MCP_NOTES env facts):
cd /Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/lean
# lean-toolchain must read: leanprover/lean4:v4.28.0 ; lakefile requires mathlib rev v4.28.0
lake update mathlib          # align manifest to v4.28
lake exe cache get           # pull prebuilt Mathlib oleans (avoids multi-hour local Mathlib build)
lake build                   # confirm the project itself builds clean before using it as the gate
```
Gate the prerequisite: a trivial `#print axioms` smoke file must typecheck here before any theorem is run
through it. If `cache get` misses (version skew), that is the blocker to resolve first — do NOT fall back
to the v4.27 project, or the unification is defeated.

## Per-theorem loop (Stages 0–5)

Run each of the 9 through this. Stages 1–2 are free; Stage 3 is metered (author-confirm each).

### Stage 0 — Isolate the unit
One standalone `.lean` per theorem: required definitions + statement with body `:= by sorry`. Nine goals.
Definitions-locked-FIRST is load-bearing (it caught the false threshold-vs-valley statement on #8 before
the prover ran). Do not paraphrase a locked statement.

### Stage 1 — Wayfinder triage  (free)
`mcp__Wayfinder__triage(<abs path to the isolated .lean>)`
→ proof-class (PROOF-class / shallow / hammer-won't-close), strategy, top-K premises.
**Gotcha 1 (silent killer):** the premise DB path must be ABSOLUTE —
`/Users/rohanvinaik/Projects/Wayfinder/data/proof_network_v3.db` — or retrieval drops to `--no-retrieval`
and you get profile-only triage that looks fine but has the entire premise mass off. Confirm retrieval = ON
in the tool result.

### Stage 2 — Free path first  (free; this IS the pipeline, not a fallback)
`mcp__Wayfinder__dr_ducky_solve(...)`, or plain `lake env lean` with the triaged premises, inside the
v4.28 project. Theorem #8 proves this path can close a real goal with no Aristotle. If it closes here →
skip Stage 3, go to Stage 4.

### Stage 3 — Aristotle escalation  (hosted, METERED — author-confirm per submission)
```bash
# env: ARISTOTLE_API_KEY from /Users/rohanvinaik/semantic_probing/.env ; CLI in miniconda (aristotlelib==2.1.0, v3 API)
aristotle submit "<INSTRUCTIONS + injected Wayfinder strategy + top premises>" \
  --project-dir <minimal v4.28.0 dir> --wait --destination <out.tar.gz>
```
- **Gotcha 3:** `submit` does NOT ingest the Wayfinder context `.md`. You MUST inject the triage strategy +
  top premises into the prompt (or as comments in the `.lean`), else Aristotle proves the bare statement
  unaided (weaker).
- `<minimal v4.28.0 dir>` = `lean-toolchain` (leanprover/lean4:v4.28.0) + lakefile requiring mathlib
  v4.28.0 + the one `.lean`, **NO `.lake`**.
- `--destination` writes a **gzip tarball** → untar to recover the solved `.lean`.
- Aristotle's TUI clobbers the captured log; its "not able to fully complete" message is UNRELIABLE — never
  trust it, always go to Stage 4.

### Stage 4 — Independent verification gate  (authoritative — trust over Aristotle's own claim)
Copy the solved `.lean` into the **v4.28** verification project, append `#print axioms <thm>`, run with
ABSOLUTE paths (relative-path-after-`cd` bug bit twice):
```bash
cd /Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/lean
lake env lean /ABS/PATH/TO/<solved>.lean ; echo "LEAN_EXIT=$?"
```
**PASS iff** `LEAN_EXIT=0` AND axioms print exactly `[propext, Classical.choice, Quot.sound]` (no `sorryAx`).

### Stage 5 — Persist + record
Solved `.lean` → `papers/COEC/proofs/lean/`. Update status tables in `03_FISHER_BRIDGE_PROOFS.md` and
`04_SOCRATIC_SEPARATION.md`: exit code, axiom set, and now-uniform Mathlib version v4.28.0. Drop the
v4.27/v4.28 caveat language once 9/9 verify at v4.28.

## Order of execution (recommended)
1. Prerequisite: unify + smoke-test the v4.28 verify project. **Blocker gate — nothing runs until this is green.**
2. Theorems 1–2 (`fisher_bridge.lean`) — already v4.28-checked; cheapest re-verify, confirms the gate works end-to-end.
3. Theorems 5, 6, 7, 9 — local/structured; try Stage 2 free path, expect no Aristotle.
4. Theorems 3, 4 — the two genuine Aristotle jobs (Fisher KL + rank–nullity); metered, author-confirm.
5. Theorem 8 — the crown jewel; re-run through triage, keep the structured-witness proof, verify at v4.28.

## Open decisions deferred to execution time
- Whether to re-submit 3 & 4 to Aristotle at all, or just re-verify the existing solved files at v4.28
  (cheaper, still homogeneous). Recommendation: re-verify first; only re-submit if the v4.28 typecheck fails.
- API key hygiene: rotate the Aristotle key if it was ever pasted into a transcript (flagged in the handoff).
