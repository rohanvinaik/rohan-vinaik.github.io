# Structural Orchestration — automated contextual understanding

**Purpose.** A grounded reference to the architecture that lets a structure-first system walk into an **unseen structured problem**, figure out *what it is and how it works*, and act — distilled 2026-09-16 from a firsthand survey of **`ARC_AGI_3`** (the working instance: it enters a game it has never seen, recognizes it, infers its rules, and wins a level with no game-specific instructions). The transferable asset is the *method*, not any one implementation.

*(Working title. Alternatives if a better fit: "Automated Contextual Understanding", "The Recognition→Rule-Firing→Elimination→Act Loop", "Structure-First Understanding".)*

**Reading discipline.** Code is ground truth; docs are leads. Labels: **IMPLEMENTED & WIRED** / **PARTIAL** (works, not in the live loop) / **DOCUMENTED-ONLY** (design proposal, not a code switch). "Superseded/frozen" tracks *what the live loop uses today*, **not** whether a technique worked — frozen code here was real, sophisticated, and shipped; it was replaced for a specific architectural reason (below), and its component mechanisms remain individually reusable.

---

## 0. The provenance finding that reorganizes everything: TWO disjoint stacks

`ARC_AGI_3` contains **two complete, non-intersecting agent stacks** that never run in the same episode. This matters because a reader reconstructing the architecture from file names will land on the *superseded* one.

| | **LIVE story pipeline** (working system) | **FROZEN ControlLoop stack** (superseded) |
|---|---|---|
| Entry | `scripts/play.py::play` (`play.py:54`) | `episode_runner.py` → `ARC3Agent.play_episode` → `ControlLoop.step` (`control_loop.py:319`) |
| Packages | `kernel · segment · render · recognize · probe · story · decide · story/crystallize` | `control · compass · encoding(HDC) · recognition · cassette · semantics · planning · mechanics · constraints` |
| Who decides | **Regenesis rule engine** (`understand`/`prescribe`) derives roles + move; thin `route_goal` acts | 7-family **confidence committee** + 3 gates; a 1360-line `step` phase-machine + BFS |
| Last touched | **2026-08-18**, active front (GAP 0/2/10) | **2026-08-03**, one commit `b0c9665`, never re-touched |

**Evidence (firsthand):** imports don't cross (`play.py:18-36` imports none of `control/cassette/compass/encoding/semantics/recognition/planning`; `arc3_agent.py:11-17` imports no `src.story`); the frozen files all carry the same 2026-08-03 commit; the last 15 commits are all live-stack work; `ARC_AGI_3`'s own `docs/THEORY_OF_THE_CASE.md` Part VI ("second death") names the frozen pattern — *a hand-coded phase machine with roles decided by confidence-coupling* — as the pathology the live story pipeline was built to cure.

**Why the frozen stack was superseded (the precise reason — not "it failed"):** it decides *meaning* (which entity is the avatar/goal) by a **weighted-confidence vote behind a threshold**. That is confidence-coupling: the decision rides on comparing confidence magnitudes. It worked, but it couldn't *abstain* honestly and it grew a per-game phase machine. The live stack replaces the *decision method*, not the mechanisms — several frozen components are still worth salvaging (§6).

---

## The live method — the transferable core

### 1. Recognition — fingerprint → resemblance-recall of "genres" as composed priors — IMPLEMENTED & WIRED
Grid → typed FIGURE/GROUND/UI entities (`segment/segmenter.py`, `segment/tracker.py`). A **class-level bucketed census** fingerprint (`recognize/fingerprint.py::step_zero_fingerprint`) recalls resembling *genres* by **graded Jaccard**; `GenreLibrary.import_set` composes their authored `.rules` universes with an always-present chassis universe as **defeasible priors** (`play.py:76-85`). "We have seen problems like this" — narrows, never decides. Roles are assigned **by function, not appearance** (appearance only recalls priors). *Note: the theory doc calls recognition "the one HDC-native step," but the **live code is symbolic Jaccard, not HDC** — the HDC recognition (`FrameEncoder`, D=8192 SparseVectors) exists only in the frozen stack. Data point: recognition does not require HDC.*

### 2. Rule / mechanic inference — probe-then-commit by exact identification, surprise-driven — IMPLEMENTED & WIRED
`probe/controller.py::ProbeController` runs **Angluin exact identification**: each action carries a hypothesis lattice over `EffectClass ∈ {PROPELS, TRANSFORMS, INERT}`; a probe is a query; observed events **kill inconsistent hypotheses** (one MOVES permanently kills INERT; NO_EFFECT×3 → INERT, `:204`). Selection is greedy-max-surviving over *independent per-action lattices*; termination is the **bulk→tail** stall switch (`:237`); the σ efficiency ratio is measured (`:141`). **Falsifiability guard / escalate-on-resistance:** if the lattice resolves but *no avatar emerged* (a reading nothing can surprise), it **widens rather than concludes** (`:264`). **Learning new rules online:** at each level boundary `divergence_stories → crystallize` mines the episode's surprises into κ/admissibility-gated rules, then `recompose(universe)` reloads them so a mechanic learned on level N fires cold on N+1 (`play.py:162-181`).

### 3. Goal / terminal — universal warrant + generic resolution; genre = which universe fires — IMPLEMENTED (per-type test DOCUMENTED-ONLY)
The sole exogenous win warrant is the **universal level counter** (`obs.signal.levels_completed`); everything else is defeasible. Resolution is sensed **generically**: `route.py:71 is_flash` — a change substantial beyond the avatar's own footprint AND remote from it — resolves active site-frames; the flash threshold is measured against **the problem's own baseline** of prior autonomous peaks (`baseline_threshold`, `play.py:132`), not a fixed magnitude. The GOAL entity is a *derived role* (`read.py:499`). **DOCUMENTED-ONLY:** the per-genre "win-gap TYPE" catalog (template-match / reach-cell / count==0 / graph-property / trajectory-order) is a design proposal — there is **no code switch on win-gap type**; genre enters *only* through which `.rules` universe composes. (A design signal: per-type terminal tests may be optional if a universal warrant + generic resolution + genre-in-rules suffices — decide deliberately per domain.)

### 4. Roles + goal + move by RULE FIRING (not a confidence vote) — the load-bearing mechanism
- **Roles/goal:** `story/read.py::StoryReader.read()` accumulates a typed **event spine** and re-reads at a **surprise-triggered cadence** (`should_read`, `:467`: episode start, cadence kinds `{NO_EFFECT, DIVERGES, LEVEL_ADVANCES, WIN, GAME_OVER, RESET, COLLECTS}`, or an avatar-ID edge that *quenches* to avoid per-tick reads). It fires the **real Regenesis engine** `understand(sentences, universe, kind="text")` (`:491`); `_role_assignments` maps the engine's **provenance-carrying facts** (`presumption_provenance`, `significance`) into ranked `RoleAssignment`s, each naming its `via`-rule + premises, **derived-above-presumed** (`:125-135`). **The commit analogue is honest abstention:** an unbreakable top-two significance tie becomes a `ProbeQuestion`, not a fabricated winner (`_top_is_tied`, `:306,508`); a missing role → an open question; `role_cell → centroid or None`. This IS precision-over-coverage in code.
- **Move:** `decide/route.py::route_goal` — deliberately lifted OUT of the orchestrator (thin-cap law). One genre-uniform schema: **flash-resolve** satisfied sites → **eliminate** censored/illegal actions → **prescribe** (fire Regenesis `prescribe(...)` over derived facts + the genre's *prescriptive twin universe* to abduce the gap-closing move, `:81`) → **choose** the action reducing the gap to goal/transform-target. Returns `(action, "goal", entity, via-rule)`; else an open-question walk; else `None` → the loop **breaks** (stopping is the honest move). **Zero per-genre branches** — genre lives only in the composed universe. **Censors are Minsky-hard** (`decide/core.py` makes `(context, action)` pairs *unrepresentable*, not penalized); context is a typed-symbolic exact key with graded-Jaccard resemblance — "no vectors decide."

### 5. Progress as a story on surprise — IMPLEMENTED & WIRED
Every step rendered to typed event sentences (`render/renderer.py`) + a **surprise channel**: `seam_events`/`read_seam` (`story/frames.py`) detect the problem's *autonomous* multi-frame mechanics ("flipbook"); a flash `≥ K × the problem's own median prior peak` becomes a `DIVERGES` event; `NO_EFFECT` (an action that violated its expectation) is the other channel. Surprises (a) trip the re-read cadence and (b) feed the divergence corpus that crystallizes new rules. Phase is read off typed milestones, never a step counter.

### 6. Role-elimination "Sudoku" lattice (GAP 10) — PARTIAL / validated but UNWIRED
`refine_reading`/`resolve_roles` (`read.py:351`) do per-entity constraint-propagation elimination (an entity the probe never moved cannot be AVATAR), consuming `ProbeReport.moved_eids`, abstaining honestly. Commit `0fd0c2e`: "validated, UNWIRED (integration deferred)"; `play.py:153` calls `reader.read()` but never `refine_reading`. This is the active build front meant to *fully* replace the frozen confidence commit — the endpoint of the whole migration.

---

## The uniformity claim, verified
> "TASK-TYPE shapes only the terminal win-gap test; probe→commit, reduce-the-delta, retrodiction, escalate-on-resistance are uniform across types."

- **LIVE: TRUE — and the code is *more* uniform than the claim.** `route_goal` has zero per-genre branches; probe→commit, escalate-on-resistance (lattice widening), retrodiction-analogue (flash re-resolution + elimination), reduce-the-delta (`choose`) are all genre-independent. The one place the doc says genre is load-bearing — the terminal win-gap TYPE — is in live code not even a switch (universal counter + generic flash).
- **FROZEN: FALSE** (LS20-shaped phase machine + hardcoded rotate-to-match terminal test).

---

## The frozen stack — superseded PATTERN, salvageable MECHANISMS

Reachable only from `episode_runner.py`; IMPLEMENTED, internally sophisticated, frozen 2026-08-03. Do **not** transfer its *decision pattern*; **do** salvage its components.

- **The condemned pattern (don't emulate):** `cassette/role_confluence.py::RoleConfluenceEngine.infer_roles (:40)` — 7 signal families vote on 6 roles; commit iff `top_confidence ≥ 0.62 ∧ margin ≥ 0.18 ∧ ≥3 agreeing families` → ASSIGNED, else PROVISIONAL/UNKNOWN. This is "decide a role by confidence-coupling." The GAP-10 elimination lattice (live §6) is its intended replacement.
- **Salvageable mechanisms (real, worked, individually reusable):**
  - **Temporal constraint ledger + promotion** — `constraints/temporal_ledger.py::TemporalConstraintLedger (:40)`: typed **Class A** (monotone vetoes / cross-episode censors) vs **Class B** (revisable state); `is_action_allowed (:70)` is the primary action gate; `check_promotions (:244)` does real Class B→A promotion (null-effect invariant ≥3 obs → veto) while *guarding* core actions from permanent veto. A clean commit-as-fact-along-time mechanism, independent of the confidence commit.
  - **Two-sign soft/hard gates** — `semantics/gestalt/role_gates.py::SoftGate/RoleBoost (:54,81)`: overridable-negative-evidence gates. (Possibly stale even within the frozen stack — schema mismatch at `:34` vs `:350`.)
  - **Temporal smoothing** — `semantics/temporal_tracker.py::TemporalRoleTracker (:42)`: EMA over role probabilities + identity persistence + stability bonus. A *smoother*, not a ledger — right for a stable role, wrong for sharp irreversible transitions (which the ledger, not the smoother, must own).
  - **Probe-authority-overrides-vote** — a behavioural/definitional signal outranking any similarity vote (`role_confluence.py:148-160`). The right precedence even if the surrounding vote is replaced.

---

## Honest maturity / robustness

**Works end-to-end (live, judge-verified):** the full L0→L6 loop at fleet scale — **one level completed** (tn36 L1, 23–24 actions, identical on repeat, judge-verified CLEAN, across a 25-game / 50-episode fleet run with **zero warrant violations**). Wired + real: the Regenesis bridge (`understand`/`prescribe`, installed engine), typed event rendering, per-problem surprise baseline, the Angluin probe engine, typed-symbolic censor/eliminate/choose, the crystallization learning loop. Two load-bearing properties: **the thin-cap law is mechanically enforced** (a semgrep design-law scanner forbids problem logic in the play loop; `harness/judge_trace.py` audits that every action traces to a derivation), and the project **refuses to tune toward a win** (the induction gate declines to promote from real deaths — the design working, not a bug).

**Scaffolded / partial (named by the project itself):** zero full-game (multi-level) wins; the role-elimination lattice is validated but UNWIRED; prescriptive move-universes cover only some genres (others → honest abstain); per-genre terminal tests are documented, not implemented.

**Read:** the right *epistemology*, at a thin *completion* surface — a proven mechanism, not a finished solver. Port the method with that understanding.

---

## The transferable method (the one-paragraph asset)

**Decide by rule-firing + elimination with carried provenance; abstain on ties (emit an open question, never fabricate a low-margin winner); keep genre/domain-knowledge in composed rule-universes, not per-type code branches (so the act layer is uniform); drive re-reading off surprise (a flash against the system's own baseline; an action that violated its expectation), and crystallize surprises into new rules that recompose the universe.** Recognition is resemblance-recall of priors (Jaccard suffices; HDC optional). The move is `eliminate → prescribe(abduce) → choose(reduce-the-gap)`, and *stopping* is a legal, honest output. Salvage from the superseded stack: the **Class-A/B temporal ledger + promotion** and the **two-sign gates** as components — but replace any confidence-vote-behind-a-threshold role commit with **elimination + rule-firing + abstention**. Any earlier transfer that named `role_confluence` / `temporal_ledger` / `role_gates` / `temporal_tracker` as "the architecture to emulate" should be re-grounded here: those are the *superseded* lineage; the live method above is the recovery.
