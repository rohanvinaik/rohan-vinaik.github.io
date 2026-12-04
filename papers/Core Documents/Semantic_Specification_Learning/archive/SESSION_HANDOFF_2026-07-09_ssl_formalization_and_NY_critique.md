# Session Handoff — 2026-07-09 — SSL/Ansatz formalization + the Nemirovski–Yudin critique pivot

*Written to the spec of `compaction_drift_overconfidence_notes.md` (same dir): structured constraint
blocks (not prose), the next action as ONE imperative (never an open question — those are attractors),
a `why` on each constraint, and loud pointers back at the instruments. The first failure that note
describes — "rebuilt the working pipeline by hand from raw substrate" — is **literally how this session
opened** (I reconstructed the prover pipeline wrong from stale notes; it cost ~an hour). Do not repeat it.*

---

## RECOVERY ANCHOR — the two things that drift (read first)

**1. The prover pipeline is BUILT. Do NOT rebuild it by hand.** The instruments (source of truth:
`~/Projects/Wayfinder/wayfinder_mcp.py` — reconnect the MCP after ANY edit to it):
- **3 MCP tools.** `prove(theorem_id)` runs the REAL neural prover (Wayfinder: `run_benchmark.py` →
  `search`, Pantograph on `data/lean_project` @ **v4.27**, Dr. Ducky lane ON). It decomposes and hands the
  residual off. `send_to_aristotle(theorem_id)` fires the residual at Aristotle (backgrounded, returns a
  `project_id`, routes the eventual save). `aristotle_result(project_id)` collects + saves.
- **The v4.28 verify gate** = `data/lean_project_v428` (built Mathlib v4.28.0). ALWAYS re-verify a saved
  proof yourself: from INSIDE that dir, `lake env lean <file>` + `#print axioms <thm>`. **PASS** = exit 0
  AND no `sorryAx` (axioms `[propext, Classical.choice, Quot.sound]` or fewer). `aristotle_result` trusts
  Aristotle's sorry-count; you do not — the v4.28 re-typecheck is the discipline that held all session.
- **To add a theorem:** write `proof_NN.lean` (`import Mathlib` + statement `:= by sorry`) into BOTH
  `data/lean_project` and `data/lean_project_v428`; scaffold-check it compiles at v4.28 (expect only the
  sorry warning); append a manifest row to `data/rerun_v427_manifest.jsonl` (fields: theorem_id,
  goal_state, full_declaration, file_path, module, imports, opens); `prove` → if residual `send_to_aristotle`
  → poll (background python, `Project.from_id().refresh()` until status != RUNNING) → `aristotle_result`
  → re-verify at v4.28.
- **Routing:** `ANSATZ_THEOREMS` (a set in the MCP) → `Ansatz/proofs/`; everything else → `SSL/proofs/`.
  Currently `{depletion_time, pesin_band_rate_lower_bound}`. Adding an Ansatz theorem = edit that set +
  reconnect.
- **Aristotle:** key from `$ARISTOTLE_API_KEY` or `/Users/rohanvinaik/semantic_probing/.env`. `aristotlelib
  2.1.0` (the "v3 API") on the MCP host python (`miniconda3`). API is async; `Project.create_from_directory`,
  `.refresh()`, `.get_files(dest)` (writes a **tar.gz** to a FILE path — extract it). `.venv` has torch for
  the search; the host has `mcp` + `aristotlelib`.
- *Why this block exists:* every one of these was hard-won this session and each is a place I already went
  wrong once. Trust it; do not re-derive it.

**2. THE NEXT ACTION (one imperative, not a question):** *Collect the in-flight proof, then write the
Nemirovski–Yudin steelman, then build the two reply-theorems below.* The direction of the reply is
**decided** (see "REPLY DIRECTION"). Do NOT re-open "does the framework survive NY?" as the top question —
the job is to make the known reply rigorous, not to re-litigate whether one exists.

---

## IN-FLIGHT — none (all landed)
- **`enumeration_sound_complete`** — DONE, saved to `SSL/proofs/`, re-verified axiom-clean @ v4.28.
  Enumerability is now **fully cored** (finiteness `neighborhood_finite` + invariance
  `sigma_sem_paraphrase_invariant` + sound+complete `enumeration_sound_complete`). **Honest caveat (do not
  oversell):** it proves a CONDITIONAL — *if* `N(T)` is the closure of a seed under the semantic group's
  symmetric generators, *then* `N(T)` = the orbit. It does **not** prove GSE's actual operators *are* those
  generators. That empirical GSE-fidelity is the real open thing and no Lean core touches it (this is the
  substance of critique #4). Total: **16 theorems** (14 SSL, 2 Ansatz).

---

## WHAT'S PROVED — 15 theorems, all re-verified axiom-clean @ v4.28
Each was Wayfinder-decomposed → Aristotle-closed → re-typechecked. Persisted:
`SSL/proofs/` (13) and `Ansatz/proofs/` (2).

**Spine + Fisher bridge (the ported/tractable priors — 8, plus located σ-spine):** survivingDOF_antitone,
resolve_iff_surprise, kl_eq_fisher_quadform, noiseless_identified_iff_full_rank, resolvedDOF_mono,
membership_cannot_localize, target_is_null, field_identifies. The σ-spine itself (T5.17/T6.8/T7.8/T6.15/H3/
B08-B11/Blum) is proved in the author's corpus — Mutation_Theory_proofs (v4.24, ~478 thms, 0 proof-body
sorries) + COEC/proofs (v4.28) — located by the 2026-07-09 triage, NOT re-homed (that's the σ-consolidation
chore).

**This session's 7 fresh cores:** `socratic_separation` (capstone/third pole), `self_confirming_cannot_certify`
(controller guard), `pesin_band_rate_lower_bound` (Ansatz — band-rate ≥ λ), `socratic_descent_converges`
((c) convergence), `neighborhood_finite` (enumerability finiteness — König), `sigma_sem_paraphrase_invariant`
(meaning-invariance), `depletion_time` (Ansatz — Pesin horizon). Plus `enumeration_sound_complete` in flight.

---

## THE CRITIQUE (VALID — the user agrees; this is the pivot)
A referee-quality critique landed and the user confirmed it engages the actual work (rare). Ranked by how
much it hurts. **Own these; do not defend.**
- **#6 — the crux, existential.** Missing tradition: **information-based complexity** (Traub–Wasilkowski–
  Woźniakowski) and **oracle complexity of optimization** (**Nemirovski–Yudin 1983**). "What you recover
  from value / gradient / membership / comparison queries" is their *native object*. "Can't localize a
  minimizer from zero-set membership but can from value+gradient" is a sentence NY could have written. A
  referee says "IBC + a semantics skin" in paragraph one. **The whole third-pole novelty lives or dies on
  the delta vs a first-order oracle over the same domain.**
- **#3 — direct hit on this session's celebrated proofs.** `membership_cannot_localize` is
  `∀ Q:Finset Θ, ∃ θ θ', θ≠θ' ∧ ∀ x∈Q,(x=θ↔x=θ')` — **pure pigeonhole**; no valley/`D`/order appears. The
  Lean stamp certifies the *trivial* half; the real insight (order-membership CAN bisect, zero-set membership
  CAN'T, a field recovers order-and-then-some) is **prose only**. Same for `field_identifies` (injectivity
  from positivity) and `socratic_descent_converges` (geometric-series squeeze). The capstone conjoins trivial
  cores; conjunction of trivial things is trivial.
- **#5 — "no teacher" is subtle.** `𝒢` needs the true force law (physics) / the hand-built valence lexicon
  (Genesis). Honest reframe: *"learning where the teacher's knowledge is pre-compiled into a differentiable
  field the learner descends."* Smaller and truer than "no teacher."
- **#4 / #1 — cleanness ≠ evidence.** understanding = σ_sem is asserted (noun-translation not re-proved) and
  rests on GSE enumeration fidelity — empirical, unbuilt even after the Lean cores. The `§9.4` falsifiable
  prediction (real meta-narratives keep σ_sem>0, degenerate ones → 0) is the ONE thing that could come out
  wrong = the real test. Smoothness is the warning sign, not the evidence.
- **CREDIT (earned):** the proved-vs-asserted discipline is genuinely above norm — that is the *license* to
  be pressured, not a result.

---

## THE REPLY DIRECTION (decided — build it, don't re-litigate)
The user is confident (and I agree, calibrated) the framework survives, and located the axis: **bottom-up,
structure not a homunculus.** Made precise so a referee can't dissolve it — the delta vs NY/IBC lives in
THREE objects IBC *has no way to state*:
1. **Target-independence.** `𝒢` is ONE target-independent functional whose *fixed points ARE the lawful
   targets* — vs NY's one-oracle-per-given-target. The target is **defined** (a fixed point), not **given**.
2. **Truth-free self-certification — THE SPINE (NY literally cannot pose it).** `SC=1` = the learner certifies
   *arrival without the answer key*. IBC counts queries to a *given* target; it has no "the learner knows it's
   done, truth-free" object. This is the user's own `project_self-certifying-prediction` thesis and the third
   pole — the *same* claim.
3. **Bottom-up.** `𝒢` is computable from the learner's OWN representation (structure, not a black box holding
   θ*). The pre-compilation (#5) is compiled into *structure that makes descent well-defined*, not an oracle
   that knows the answer.

**Where NY WINS — defend the right flank:** query complexity of *descending a field* IS first-order oracle
complexity; the reply does NOT live there and cannot be argued there.

**One-line reply:** *NY/IBC answers "how many queries to localize a GIVEN target's minimizer." SSL answers
"the target is the fixed point of a target-INDEPENDENT grounded functional, and the learner certifies
reaching it TRUTH-FREE." IBC cannot even pose the self-certification half.*

---

## NEXT — imperative order (this IS the pivot; not "another clean core")
1. **Collect + verify** `enumeration_sound_complete`.
2. **Write the NY steelman** — the strongest "this is just oracle complexity of optimization" objection, in
   NY's own terms, unkind, no strawman. Then test it against the self-certification point. *Predicted:* it
   can't touch it (IBC has no self-cert object) — but WRITE it trying, don't assume.
3. **Build the two reply-theorems** (the real work):
   a. **Certified-arrival vs arrival.** An NY first-order method reaches θ* but cannot *certify* without an
      oracle-for-the-target; a substrate-grounded descent reaches θ* AND emits a certificate (`SC=1`)
      computable from `𝒢` alone. **The certificate, not the localization, is the object outside IBC.**
   b. **Target-independence.** One `𝒢` whose fixed-point set = the family of lawful targets (vs one-oracle-
      per-target).
4. **Illustrations only after the claim:** the **threshold-CAN-localize** theorem (formalize the valley/order
   contrast — currently only the pigeonhole can't-half is Lean; prove threshold bisection CAN localize in
   `log(1/ε)` to make the distinction formal); and the **§9.4 measurement** (Genesis/GSE corpus: real frames
   σ_sem>0, degenerate→0 — the thing that could come out wrong).
5. **Prose fixes:** reframe "no teacher" (#5); ensure the third-pole claim doesn't lean on the axiom-clean
   stamp of the pigeonhole lemma.

---

## DON'T — constraints with mass (each has its why)
- **DON'T rebuild the prover pipeline by hand.** It exists (RECOVERY ANCHOR §1); reconnect the MCP after edits.
  *Why:* doing so this session produced a wrong pipeline and cost ~an hour — it is the exact failure of the
  companion compaction note.
- **DON'T treat the axiom-clean proofs as evidence for the INTERPRETIVE claims.** They certify structure-under-
  assumptions and near-trivial cores. *Why:* the critique's central valid point (#3), and this session's
  momentum did exactly this.
- **DON'T fire "another clean core" as the next move.** *Why:* the user explicitly pivoted to the NY analysis;
  more cores add clicks where the ground is soft (#4/#1).
- **DON'T frame "does it survive NY?" as an open question at the top.** The direction is decided (self-
  certification is the delta IBC can't state). *Why:* the compaction note — an "open question" up top is an
  attractor that eats the whole session.
- **DON'T re-attempt the SympNet flow-map speed hope.** REFUTED with mechanism (E7/E8, this session): the
  chaotic flow's positive-Lyapunov amplification means map-learning has no speed edge and is per-step orders
  less accurate than field+integrator. *Why:* recorded in `Ephemeris/RESULTS.md` "Frontier follow-up" +
  `project_ephemeris-future-work` memory; re-attempting wastes a day on a closed question.

---

## SOURCES — point back, loudly (the summary is not the truth; these are)
- **SSL docs (cleaned this session to 3):** `Semantic_Specification_Learning/` = `00_CONCEPTUAL_FRAMING`,
  `01_PAPER_SKELETON`, `04_SOCRATIC_SEPARATION` + `proofs/` (13 `.lean`) + `archive/` (02, 03, README —
  reversibly moved; recover with `mv` if needed). `04` has the LIVE formalization-roadmap appendix (status
  current 2026-07-09) — read it for the exact open/closed state.
- **Ansatz:** `VISION.md`, `experiments/PESIN_BAND_RATE.md`, `proofs/` (2 `.lean`).
- **Pipeline:** `~/Projects/Wayfinder/wayfinder_mcp.py`, `data/lean_project` (v4.27 search),
  `data/lean_project_v428` (v4.28 verify), `data/rerun_v427_manifest.jsonl` (15 rows).
- **Memory:** `project_self-certifying-prediction` (truth-free self-cert = the NY delta), `project_ansatz`,
  `feedback_idea-evaluation-framing` (engage the learning-theory frame, not formal-math grading),
  `feedback_no-lowercase-aesthetic`, `project_ephemeris-future-work` (SympNet refuted).
- **E7/E8 refutation:** `Ephemeris/RESULTS.md` "Frontier follow-up", `src/e_frontier_{hybrid,dtsweep}.py`,
  weights `checkpoints/e_frontier_*`.

## RECONSTRUCTION TEST (per the note — I ran it): from this alone can a fresh agent recover the pipeline
commands, the theorem tally, the critique's ranked hits, the decided reply direction, and pick the SAME next
action (collect → NY steelman → the two reply-theorems)? Yes — that was the write target, not fluency.
