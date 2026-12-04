---
title: "Exact Specification Learning"
subtitle: "A benchmark that is also a training curriculum, because its ground truth is a theorem — the code-domain sibling of Semantic Specification Learning, realized on Wesker × Detective × a fleet of small local learners"
author: "Rohan Vinaik"
date: "2026-07-17"
status: "paper skeleton (complete-paper scaffold; forward pass demonstrated on a running prototype, backward pass designed). Sibling of 00–05: SSL is σ over MEANING; ESL is σ over PROGRAMS, turned into a learner."
target: "arXiv (cs.LG + cs.AI, cross-list cs.SE); ~26–32 pages"
one_sentence_thesis: >
  Exact learning — identifying a function precisely, not approximately — is the frame György et al. (2025) argue
  is essential for general intelligence; specification complexity σ(P, μ) is the already-proved formal measure of
  the gap between statistical and exact learning; and because σ is COMPUTABLE by a theorem-checked engine
  (Wesker's degree-of-freedom mutation universe, LintGate's proved greedy convergence), the same σ-gap that RANKS
  a learner against the provable optimum also TRAINS it — one apparatus, run forward as a benchmark whose ground
  truth cannot be arbitrary, run backward as a curriculum whose reward is a Blum-axiomatic complexity quantity.
priors_do_not_rederive:
  - "Specification Complexity σ(P, μ); the Blum-measure result (T5.7b/T5.8); the exponential separation (T5.11); the Five-Field Identification (teaching dimension T5.17/T6.8; exact-learning query complexity / Angluin T6.6/T6.7; identity testing T6.17; local testability; SpecP T6.22); regime = symmetry (T6.15); the dynamics (proportional progress, exponential decay T3.2, the bulk/tail phase transition, specification free energy = variational inference, the composition gap T3.15/T3.16)"
  - "Wesker: the degree-of-freedom (DOF) mutation universe — 1.00 mutants per behavioral dimension, singleton cover sets so greedy is EXACTLY optimal (not merely (1−1/e)); SC(f)=1 ⟺ H(f | tests)=0; the eight semantic categories; coverage_submodular, marginal_antitone, greedy_coverage_bound machine-checked in Lean"
  - "Semantic Specification Learning (00–05): the σ = teaching-dimension homology carried into meaning; σ_sem; the Semantic Completeness Equation dH/dt = −(N + C(H)); the three information regimes; the ΣSEM port of analyze_convergence to a semantic kill-matrix"
  - "György et al. (2025): exact learning as the appropriate framework for general intelligence, and the statistical/exact gap as where the hard problems live"
voice: "measured; the ground truth does the bragging, not the prose. 'I did not invent the reward — I found the one already proved to be a theorem, and pointed a learner at it.' Humble is stronger; the crown jewel is a boring-sounding sentence about ground truth."
---

# Exact Specification Learning
### σ over programs, turned into a learner — a paper skeleton

**One-sentence abstract.** We observe that the specification complexity σ(P, μ) — proved (Vinaik, *Specification Complexity*) to be a Blum-axiomatic measure equal to the teaching dimension, the query complexity of exact (Angluin) identification, and three further quantities — is a *computable* number: Wesker enumerates the behavioral degree-of-freedom universe of a program and LintGate's Lean-proved greedy engine returns σ with a bulk/tail phase transition. From this single fact two artifacts fall out of one apparatus. **Forward**, fixing a learner and reading its distance from the provable optimum yields an *exact-learning benchmark whose ground truth is a theorem, not a hand-authored key* — dissolving the arbitrariness objection that sinks every accuracy-based intelligence benchmark. **Backward**, treating that same distance as a loss yields an *exact-learning training curriculum* whose reward is dense, typed, fundamental, and infinite — a principled sharpening of RL-from-verifiable-reward in which the tests are the *target* rather than the *check*, and whose learning dynamics are *already written* (the Specification Complexity dynamics section is the curriculum; the SSL Completeness Equation is the teaching schedule). We instantiate the forward pass on cheap local CPU with Wesker × Detective driving a fleet of small models, report the running prototype, and design the backward pass. This is the code-domain sibling of Semantic Specification Learning: SSL is σ carried into *meaning*; ESL is σ in its *native* domain, turned from a ruler into a learner.

---

## The Empowerment Promise (½ page — opens the paper)

*Model: the "$\sigma$ makes SICP computable" and the "$\sigma_{\mathrm{sem}}$ makes understanding a number" moves from the sibling papers.*

- **What you can do after reading this that you could not before.** You can say, of any agent — a frontier LLM, a 4B local model, a human, a symbolic solver — *how good an exact learner it is*, as a number measured against a **provably computed optimum**, on a domain whose ground truth is not a benchmark someone wrote but a **theorem an engine checks**. "How close is this agent to exact identification?" becomes as well-posed as "how long does this program take to run?"
- **The promise is that the ruler and the reward are the same object.** The distance from the optimum is a measurement when you read it and a training signal when you descend it. A labeled benchmark can only ever measure — its labels are a finite, exhausting resource. This one can also *teach*, because its label is generated by a theorem-checked engine: unbounded, dense, and honest.
- **The humility that makes it strong.** We invent no new complexity measure, no new learning theory, and no new engine. Specification complexity was already proved a Blum measure equal to five studied quantities; Wesker already computes its degree-of-freedom universe with Lean-checked optimality; LintGate already runs the proved greedy convergence; György et al. already argued exact learning is the frame for intelligence. *"I did not invent the reward — I found the one already proved to be a theorem, and pointed a learner at it."* The contribution is the **interpretation** (the σ-gap is exact-learning competence), the **duality** (one apparatus, benchmark forward and curriculum backward), and the **instrument** (a cheap, local, injection-proof measurement harness).

---

## 1. Introduction (5–6 pages)

**What this section argues:** intelligence has a candidate formal frame (exact learning), that frame has a candidate formal measure (σ, already proved), and because that measure is *computable*, the measure is simultaneously a benchmark and a curriculum.

### 1.1 The thesis, stated once and exactly
- **The locked thesis (verbatim).** *"Exact learning — identifying a function precisely, not approximately — is the frame within which general intelligence is the hard part (György et al., 2025). Specification complexity σ(P, μ) is the already-proved formal measure of the gap between statistical and exact learning. Because σ is computable by a theorem-checked engine, the distance between an agent's achieved specification and the provable optimum is at once a benchmark score (read it) and a training reward (descend it). Exact Specification Learning is that one apparatus, and it is Specification Complexity in its native domain, turned from a ruler into a learner."*
- Three primitives named up front: **the DOF universe** (Wesker's computable set of independent behavioral degrees of freedom — the ground truth), **the exact-learning optimum** (σ, the minimum evidence to pin identity — the provably near-optimal reference learner), and **the gap** (an agent's distance from that optimum — competence forward, loss backward).

### 1.2 Why "the ground truth is a theorem" is the whole game
- Every intelligence/AGI benchmark dies on one hill: *the ground truth is arbitrary, hand-authored, or gameable.* It is the objection under ARC-likes, MMLU-likes, and every accuracy leaderboard — the key was written by people, so the score measures fit-to-key, not the faculty.
- ESL answers it structurally, not rhetorically. The target is σ, and σ is (a) **computed** by a deterministic engine (Wesker's DOF enumeration + LintGate's `analyze_convergence`), (b) **provably minimal** — in Wesker's DOF mode the cover sets are singletons, so greedy is *exactly* optimal, not merely (1−1/e), and this is machine-checked (`coverage_submodular`, `marginal_antitone`, `greedy_coverage_bound`), and (c) **independently equal to five studied quantities** (the Five-Field Identification). A number that a theorem computes and that five fields already study is the opposite of a bespoke key.
- This is the ΣSEM discipline (`05`) inherited in the domain where it is *strongest*: for programs, the DOF universe is most provably computable, because Wesker's operators and their optimality are Lean-checked against a real repository at 1.00 mutants/dimension.

### 1.3 Why exact learning, and why now (György et al., 2025)
- Statistical learning identifies a function *approximately* (ε > 0, in-distribution); exact learning identifies it *precisely*. György et al. (2025) argue the exact regime is the appropriate frame for general intelligence and that the statistical/exact gap is where the hard problems live. The Specification Complexity paper shows σ *is a formal measure of exactly that gap* (§4.3): σ(P, μ) = 1 means one example identifies P exactly (statistical and exact coincide); σ(P, μ) = k means approximate identification may be easy but exact identification needs k constraints.
- ESL's claim is the operational consequence: **make the gap computable and you can both measure and train the faculty György names.** The measurement is defensible (theorem-grounded); the training is principled (the dynamics are proved).

### 1.4 The load-bearing homology, in one paragraph
- The sibling paper (SSL) translated σ's nouns from *program identity* to *a text's meaning*. ESL does not translate — it stays home. The nouns are already the target: *program identity = the learner's target; a surviving mutant = an unpinned behavioral degree of freedom; a test that kills a mutant = a constraint the learner supplies; σ = min constraints to SC=1 = the exact-learning optimum.* An agent that generates inputs to kill surviving mutants **is performing exact identification** (identity testing, T6.17; Angluin-style exact learning, T6.6/T6.7). Its competence is its trajectory's distance from the proved greedy optimum. That distance is the benchmark score and the training loss.

### 1.4b The headline: one apparatus, two directions
- **Forward (benchmark).** Fix an agent. Let it drive specification of held-out functions over Wesker's DOF universe. Read `gap = (σ-optimal coverage/efficiency) − (agent-achieved)`. This is a leaderboard of exact-learning competence on provable ground truth.
- **Backward (curriculum).** Take the *same* gap as a reward. Every killed mutant is a verified bit of specification pinned (`SC = 1 − survival_rate`); every residual survivor is a dense, typed error signal (by category: ARITHMETIC / BOUNDARY / EXCEPTION / LOGICAL / STATE / VALUE / SWAP / TYPE / STMT). Descend it with SFT or RL. The reward is infinite (generate more functions), fundamental (σ, five-field), and dense (per-mutant, per-category).
- **The duality is not a hedge — it is the structural consequence of a computable ground truth.** A human-labeled benchmark's labels are exhaustible, so it can only measure. ESL's labels are engine-generated, so measurement and training are the same signal read in two directions.

### 1.5 Paper organization
- §2 the DOF universe (the computable ground truth); §3 σ as the exact-learning optimum and gap (the Five-Field pedigree, the György connection); §4 the forward pass — the benchmark, its harness, the source-visibility knob, and the running prototype; §5 the backward pass — the curriculum, why it sharpens RLVR, and the already-written training dynamics; §6 grounding in the corpus (Wesker/LintGate/SSL/measuring_agi); §7 related work as a cross-tradition map; §8 boundaries + the honest proved/asserted/measured/designed ledger; §9 conclusion.

---

## 2. The DOF Universe: a Computable, Provable Ground Truth (4–5 pages)

**What this section argues:** the target set is not a chosen box — it is the computable, provably-minimal universe of independent behavioral degrees of freedom, and that is what makes the benchmark's ground truth a theorem.

### 2.1 Behavioral degrees of freedom, counted once
- **The object (Wesker DOF mode).** For a function f, Wesker enumerates behavioral dimensions — the *questions* a test suite can pin — and produces one mutant per dimension. Measured at **1.00 mutants/dimension on a real repository** (2,795 questions, 2,795 mutants), against mutmut's 3.10 (the same fact counted three times over) — the redundancy is in the operator's enumeration, not in the code, and DOF removes it.
- **Why this is the right ground truth.** A surviving mutant is *precisely* a behavioral degree of freedom the current constraints leave unpinned (`Specification Complexity` §1). The DOF universe is therefore the exact target an exact learner must resolve — no more (no redundant phrasings of one fact) and no less (STMT and EXCEPTION operators close the gaps operator-*replacement* structurally misses).

### 2.2 Singleton covers make greedy *exactly* optimal
- The selection of which mutants to test is a maximum-coverage problem over behavioral dimensions; greedy attains (1−1/e) in general (Feige's ceiling, NP-hard). **But in DOF mode the cover sets are singletons**, so greedy is not (1−1/e)-optimal — it is *exactly* optimal. The reference learner's optimality is therefore not a bound but an equality, and `coverage_submodular` / `marginal_antitone` / `greedy_coverage_bound` are machine-checked in Lean against Mathlib, axiom-clean.
- **Consequence for the benchmark.** The optimum an agent is scored against is not estimated — it is computed and proved. There is no "our reference solver might be suboptimal" confound: on the DOF universe, the engine is the exact minimum.

### 2.3 SC = 1 ⟺ zero conditional entropy
- Specification completeness is `SC(f) = 1 − survival_rate`, and `SC(f) = 1 ⟺ log₂|{f} ∪ survivors| = H(f | tests) = 0`. Full specification is the collapse of the mutant-neighborhood to the function itself — exact identification, in the information-theoretic reading. The agent's job is to drive `H(f | tests)` to zero; its competence is how efficiently it does so relative to σ.

### 2.4 The eight categories = a typed error signal (foreshadows §5)
- Wesker classifies every surviving mutant by behavioral dimension (VALUE, BOUNDARY, ARITHMETIC, LOGICAL, SWAP, STATE, TYPE, STMT, EXCEPTION). A survivor is not "you failed" — it is *which* dimension you left unpinned, with a specific prescription. This typed structure is what makes the backward-pass reward dense rather than a scalar pass/fail (§5.2).

### 2.5 The honest dependence on μ (the framework's own central open problem)
- σ(P, μ) depends on the mutation policy μ, and the Specification Complexity paper is explicit that *no robustness theorem across policies exists* — it names this "the central open problem." ESL inherits the caveat and states it plainly: the ground truth is canonical **given** Wesker's DOF policy, which is the strongest available choice (the policy under which the count is provably non-redundant and greedy is exactly optimal), **not** canonical in an absolute sense. Claiming more would be the one dishonest move available here, and we decline it.

---

## 3. σ as the Exact-Learning Optimum, and the Gap as Competence (5–6 pages)

**What this section argues:** the quantity the benchmark measures against is not a heuristic score but a five-field-identified complexity measure, and an agent's distance from it is a principled measure of exact-learning ability.

### 3.1 σ is a Blum measure with a five-field pedigree
- σ(P, μ) = min tests to achieve SC = 1 is a **Blum complexity measure** (T5.8; the substantive infinite-domain case via the obstruction package T5.8b), so hierarchy and gap theorems apply. It admits an **exponential separation** between easy- and hard-to-specify classes (T5.11, Shannon counting) — *independent of Kolmogorov complexity* (T2.4): programs simple to describe but hard to specify, and vice versa.
- The **Five-Field Identification**: σ equals the teaching dimension (T5.17/T6.8), the query complexity of exact (Angluin) identification (T6.6/T6.7), the query complexity of identity testing (T6.17), the local testability parameter, and the SpecP membership parameter — mediated by the mutation symmetry group G_μ, whose order determines the regime (T6.15: large symmetry → polynomial σ; small → exponential). This is the pedigree the benchmark score inherits by *being* σ.

### 3.2 The agent as an exact learner
- An agent that, shown the surviving mutants (or only an I/O oracle — see §4.4), synthesizes inputs that kill them **is running Angluin-style exact learning** (T6.3/§4.3): a membership query is one input; an equivalence query is the suite-against-a-mutant check. The greedy specification trajectory *is* the exact-learning trajectory. The Specification Complexity dynamics — proportional progress (T3.1), exponential decay (T3.2), the bulk→tail phase transition where the problem shifts from statistical (correlated mutants die in clusters) to exact (each survivor needs its own targeted query) — are the theory of how that learning unfolds.

### 3.3 The gap, defined two ways
- **Coverage gap** — the fraction of the DOF universe the agent failed to pin (`1 − SC_achieved`): distance from *complete* identification.
- **Efficiency gap** — evidence used versus σ (`|tests_agent| / σ`, or the excess over the exact minimum): distance from *optimal* identification. Because DOF-mode greedy is exactly optimal (§2.2), σ here is the true minimum, so the efficiency gap is exact, not bounded.
- Both are measured against a **computed, proved** optimum, and both are the same signal the curriculum descends. An agent with a large coverage gap cannot identify; one with a small coverage gap but a large efficiency gap identifies wastefully — the two axes separate *can it* from *how economically*.

### 3.4 Why this is a partial proxy for intelligence, stated carefully
- Not "this measures intelligence." Rather: *if* György et al. are right that exact learning is the frame for general intelligence and the statistical/exact gap is the hard part, *then* σ is a formal measure of that gap (a claim the Specification Complexity paper makes and marks as a promising conjecture, not an established reduction), *and* ESL makes that measure computable and trainable. The chain is explicit and each link is labeled; we do not collapse "exact-learning competence on a computable domain" into "intelligence," and we mark exactly where the conjecture enters.

---

## 4. The Forward Pass: the Benchmark (6–7 pages)

**What this section argues:** the benchmark is buildable, cheap, local, and injection-proof; a running prototype demonstrates the gap signal; and one design knob (source visibility) cleanly separates two distinct faculties.

### 4.1 The harness (the running prototype, 2026-07-17)
- **Engine.** Detective (CLI orchestration) over Wesker (in-process AST mutation, the DOF universe). Detective's `converge` writes a minimal pytest suite driving SC → 1; its `--json` state machine exposes `killed`, `total_mutants`, `missing_lines`, `functionally_complete`, `at_ceiling`. Wesker's `--verbose` footer exposes the compute trace (mutants/s, the greedy productive-vs-redundant split).
- **The learner as a pure function.** A deterministic Python loop drives; the model is called at exactly one branch — *input synthesis* — and never sees a shell. (A pilot proved that handing a small model a shell and a loop fails: it reads the source instead of running the tool. Agency is the bug; the model is a pure function from residual to candidate inputs.)
- **The reference optimum.** The engine's own greedy DOF procedure is the exactly-optimal exact learner (§2.2). `detective_only_killed` (first converge, engine unaided) is the reference floor; `synth_killed` (final − detective_only) is what the *agent* adds on the residual the engine handed off. The pair is the measured gap.

### 4.2 Constrained synthesis is the measurement discipline
- The learner's outputs must be *measured*, not *trusted*. We use the typed-skeleton constrained-synthesis contract (SSL/`STRUCTURED_WEB_KNOWLEDGE_EXTRACTION` §3a/§6a): the model fills a per-target JSON schema — one arity-locked call object per parameter, each scalar slot an `enum` mined from the function's own boundary literals ∪ typed edges, with a bounded typed wildcard; deterministic code assembles the positional tuple. The model **selects from a fixed representational space**; it cannot emit wrong arity or malformed calls, and an adversarial value becomes a harmless literal (injection-proof by construction).
- **Why this matters for a benchmark.** Schema adherence is then a *measured property of the learner*, not a confound of the harness. In the running prototype, arity adherence is N/N across a fleet spanning 1.9–21 GB — so a low score is genuine exact-learning weakness, never a parsing artifact. (This corrects a prior loose harness in which an unconstrained schema let a 1.9 GB model echo the residual's *line numbers* back as arguments — a measurement bug the typed skeleton eliminates structurally.)

### 4.3 The gradient: effort × learner
- Detective's internal budgets (`--trace-session-budget`, `--max-iterations`, `--fast`/`--full`) form an **engine-effort axis E**: how hard the *reference* learner tries before handing off. Sweeping E × learner produces a matrix whose reading is the **crossover** — the effort at which the agent's marginal contribution (`synth_killed`) collapses to zero because the engine has absorbed the work. The crossover is the agent's competence curve against the provable optimum, made visible: where a strong agent still contributes at high engine effort and a weak one contributes only where the engine is deliberately starved.
- **Preliminary observations (running prototype — final matrix forthcoming; reported as in-progress, not as results).** Across four local models (qwen3:4b, gemma3:4b, SmolLM3-3B, a 36B reference), on functions of cyclomatic complexity ~7–35: (i) schema adherence N/N universally; (ii) a real crossover on a threshold-logic function where two learners add measurable kills over the engine at mid-effort while two add none — competence separating on the residual; (iii) on a dict-input function the learners construct valid nested structured inputs from mined keys yet do not (yet) raise the kill count, an honest open cell the matrix is meant to fill rather than a defect to hide. The engine's own `converge` hits a wall on the highest-complexity function (a 215-mutant lexer) independent of the learner — a property of the *domain's* σ, correctly attributed to the engine, not the agent.

### 4.4 The source-visibility knob (two faculties, named, not conflated)
- **Source-visible mode** gives the learner the function's source and the surviving mutants: it measures *identity testing on a known target* (T6.17) — "can you construct the minimum distinguishing evidence for a function you can read?" A verification / specification faculty.
- **Source-hidden mode** gives only the I/O oracle: it measures *exact identification of an unknown target from queries* — the pure György exact-learning faculty. The agent must reconstruct identity, and its query count vs σ is the score.
- Both are legitimate and *different*; a referee will find the knob, so we set it explicitly rather than let source-visibility smuggle in extra information. The running prototype is source-visible (the closer-to-hand build); source-hidden is the sharper intelligence instrument and a named build item.

### 4.5 Cheap, local, reproducible
- The apparatus runs on laptop/desktop CPU with a small-model fleet via a local Ollama; no GPU, no API, deterministic engine, content-addressed caches per isolated workspace. **Strict per-workspace isolation is load-bearing** — a shared cache across mutation-testing cells corrupts measurement (an earlier run produced a fabricated ranking that way), and serial execution is also what clean per-operation compute timing requires. The benchmark is therefore auditable end-to-end at near-zero cost — the opposite of a frontier-API leaderboard.

---

## 5. The Backward Pass: the Curriculum (5–6 pages)

**What this section argues:** the same σ-gap trains, it sharpens RL-from-verifiable-reward on four axes, and its learning dynamics are *already proved* — the curriculum is not ad hoc.

### 5.1 The loop
- Fix the engine (the exactly-optimal reference); let the agent drive specification; take the gap as a signal. **SFT form:** every successful `(residual → killing input)` is a verified positive example — the model learns to produce distinguishing evidence. **RL form:** kill/no-kill (or Δ-coverage toward SC = 1) is a per-input reward, verified by Wesker (not a learned reward model). The fine-tuning substrate is ShortcutForge (distill / train / eval / promotion gates); the data is generated, not labeled, so it is unbounded.

### 5.2 Why this is not "just RLVR on code"
- **The tests are the *target*, not the *check*.** RLVR rewards passing a fixed human suite; ESL rewards *constructing the minimum distinguishing set* (the teaching dimension). The model is trained to *be* an exact learner, directly.
- **The reward is dense and typed** — per-mutant, per-category (which behavioral dimension went unpinned), not one binary pass/fail.
- **The reward is a fundamental quantity** — σ, five-field-identified; the model is rewarded for driving `H(f | tests)` to zero, provably, not for "looking right."
- **The difficulty is measurable**, so the curriculum is *principled* (§5.3), not sampled.

### 5.3 The curriculum is already written
- **The learning dynamics = the Specification Complexity dynamics (§3 of the parent paper).** Proportional progress (T3.1) and exponential decay (T3.2) give the convergence law; the **bulk→tail phase transition** is the moment the task shifts from statistical (cluster kills) to exact (per-survivor queries) — the natural difficulty gradient. Greedy specification *is* variational inference (the specification free-energy bound), so the descent has a thermodynamic reading.
- **The teaching schedule = the SSL Completeness Equation** `dH/dt = −(N + C(H))`, greedy hub-first, (1−1/e)-optimal (Nemhauser–Wolsey–Fisher; and machine-checked in the SSL ports). Teach low-σ functions first; when C(H) → 0 (the tail), each fact resolves one dimension — the PAC-limited regime.
- **The composition gap sets the decomposition prescription** (T3.15/T3.16): a high-σ, entangled function (surviving mutants spanning many categories) should be *decomposed*, not drilled with more tests — `σ(A∘B) ≤ σ(A) + σ(B) + γ`, and γ ≤ |interface mutants| is computable. This is the same routing LintGate already exhibits on real libraries (the cachetools exercise: entangled methods routed to `NEEDS_DECOMPOSITION`; a strip-and-recover descent 47.7% → 68.8% mutation-kill over three generate→validate iterations, `05`). The curriculum inherits a proved, observed decomposition signal.

### 5.4 The honest boundary (stated here, not hidden)
- **The forward pass is demonstrated on a running prototype; the backward pass is designed, not run.** No fine-tuned ESL learner exists yet. §5 specifies the loop, the reward, the curriculum, and the substrate (ShortcutForge), and grounds each in a proved or already-observed result — but the paper must never let a reader mistake the curriculum for a completed experiment. The first backward-pass milestone is a single low-σ curriculum slice with a measured before/after gap on held-out functions; that is the experiment this section motivates and does not yet report.

---

## 6. Grounding in the Corpus (3–4 pages)

**What this section argues:** every load-bearing claim is an already-proved or already-built result of the author's systems; ESL is the assembly, not new machinery.

### 6.1 The homology table (the paper's spine)

| Specification Complexity / Wesker (proved & built) | Exact Specification Learning (this paper) |
|---|---|
| program identity | the learner's target |
| surviving mutant (behavioral DOF) | an unpinned degree of freedom the learner must resolve |
| a test that kills a mutant | a constraint the learner supplies |
| σ = min tests to SC = 1 (Blum, T5.8) | the exact-learning **optimum** the agent is scored against |
| DOF mode: singleton covers ⇒ greedy exactly optimal | the reference learner is the exact minimum, not a heuristic |
| σ = teaching dimension / Angluin query complexity (T5.17, T6.6) | the agent is an exact learner; its gap = its competence |
| bulk/tail phase transition (T3.2, phase transition) | the difficulty gradient = the training curriculum |
| composition gap γ (T3.15/T3.16) | the decomposition prescription in the curriculum |
| eight typed categories | the dense, typed backward-pass reward |

### 6.2 The relationship to the sibling papers (00–05)
- **SSL is σ over meaning; ESL is σ over programs.** SSL had to *port* σ into conceptual space and argue the noun-translation preserves the theorems; ESL stays in the native domain where σ was proved, so the homology is *identity*, not translation — the strongest possible footing. ESL is the code-domain sibling: `SSL : meaning :: ESL : programs`.
- **ΣSEM (`05`) is the precedent for the move.** It reused LintGate's proved `analyze_convergence` on a *semantic* kill-matrix to make σ_sem a measured number. ESL reuses the *same* engine on its *native* kill-matrix (programs), where the ground truth is most provably computable — the ΣSEM discipline, at home.
- **measuring_agi is a third σ-instance, not the same benchmark.** There, σ(model) = minimum probes to characterize a metacognitive *profile* — σ over a model's behavior-space. ESL, ΣSEM, and measuring_agi are three applications of one proved engine (code, meaning, metacognition); the unification is the *shared Blum-measure instrument*, and we claim exactly that and no more — not "one benchmark," but one measure with three domains.

### 6.3 The systems, named (PascalCase, as built)
- **Wesker** — the DOF mutation universe and its Lean-checked optimality. **Detective** — the CLI orchestration that drives σ-measurement and writes minimal suites. **LintGate** — the proved `analyze_convergence` / greedy engine and the decomposition routing. **ShortcutForge** — the fine-tuning / distillation substrate for the backward pass. **Wayfinder → Aristotle** — the theorem-proving pipeline behind the machine-checked cores. The paper builds nothing new; it wires these into the forward/backward apparatus.

---

## 7. Related Work: A Cross-Tradition Map (3–4 pages)

**What this section argues:** each tradition supplies one piece; ESL's job is the assembly + the computable-ground-truth move.

| Tradition | What it lends | Where it stops (the boundary this paper crosses) |
|---|---|---|
| **Exact learning / teaching dimension** (Angluin; Goldman–Kearns; Zilles et al.) | The *unit*: σ = min evidence to exact identity; the agent-as-exact-learner reading | Defined over abstract concept classes; needs a substrate that *computes* the DOF universe — Wesker |
| **RL from verifiable rewards** (test-passing code/math RL) | The *loop shape*: verified reward, no reward model | Reward is binary pass/fail on a *fixed human* suite; ESL rewards constructing the *minimal distinguishing set*, dense and typed, with the tests as target not check |
| **Mutation testing** (DeMillo–Lipton–Sayward; Delamaro–Offutt SDL) | The *operators* and the survivor-as-gap reading | Scores a suite; ESL scores a *learner* against σ and inverts the score into a curriculum |
| **Program synthesis / spec inference** | Generating code/tests from intent | Approximate, heuristic-scored; ESL's target is a proved complexity optimum, not a satisfied heuristic |
| **AGI benchmarking** (ARC-likes; the DeepMind cognitive framework) | The *question*: measure a faculty, not memorized accuracy | Hand-authored keys → the arbitrariness objection; ESL's ground truth is a theorem the engine computes |
| **Statistical learning theory** (VC; PAC) | The *size* of the DOF space; the statistical pole of the gap | Approximate (ε > 0); no exact-identity target — exactly the pole György et al. say intelligence lives past |

**The one-line reading.** Exact learning lends the unit; RLVR the loop; mutation testing the operators; AGI-benchmarking the question; SLT the statistical pole. ESL supplies the missing piece none of them has: a **computed, proved** exact-learning optimum that is simultaneously a benchmark target and a training reward.

---

## 8. Boundaries and the Honest Ledger (3–4 pages)

**What this section argues:** the live limits, stated plainly, because naming them is what makes the rest credible. *(Model: the "honest boundaries" discipline of `01` §9 and `05` Part 5.)*

### 8.1 Proved vs asserted vs measured vs designed
- **Proved (priors, cited):** σ is a Blum measure = teaching dimension = Angluin query complexity = identity-testing complexity (T5.8, T5.17, T6.6, T6.17); the exponential separation (T5.11); regime = symmetry (T6.15); the dynamics (T3.1, T3.2, phase transition, free energy, composition gap T3.15/T3.16); Wesker's DOF singleton-cover exact optimality (`coverage_submodular`, `marginal_antitone`, `greedy_coverage_bound`); the SSL Completeness-Equation ports.
- **Asserted (this paper's move):** that an agent driving DOF-universe specification *is* an exact learner and its σ-gap *is* its exact-learning competence; that the same gap trains. The homology to exact learning is *argued* from the proved identities, not separately re-proved for the agent setting.
- **Measured (running prototype, 2026-07-17):** the forward-pass gap signal on a small-model fleet — universal schema adherence, a crossover on threshold logic, structured-input engagement, engine-side σ-walls on the hardest function. **In-progress; the full effort × learner matrix is forthcoming and is not reported here as a result.**
- **Designed, not run:** the backward pass — no fine-tuned ESL learner exists yet; §5 specifies the loop, reward, curriculum, and substrate and grounds each in a proved/observed result, and the first milestone experiment (one low-σ curriculum slice, before/after gap on held-out functions) is motivated but unrun.

### 8.2 The three live tensions (named, so a referee's push bounces)
- **The source-visibility knob (§4.4).** Source-visible measures identity testing on a known target; source-hidden measures pure exact identification. Distinct faculties; we set the knob explicitly and mark the prototype as source-visible, with source-hidden as the sharper instrument.
- **μ-canonicity (§2.5).** σ depends on μ and no cross-policy robustness theorem exists (the parent paper's central open problem). The ground truth is canonical *given* Wesker's DOF policy — the strongest available — not absolutely. We claim exactly that.
- **Three instances, not one benchmark (§6.2).** Code-σ (ESL), σ_sem (ΣSEM), σ(model) (measuring_agi) are three applications of one proved engine. "Not in tension" is true; "the same measurement" is not. The unification is the shared instrument, and we overclaim nothing beyond it.

### 8.3 The intelligence claim, bounded
- ESL measures *exact-learning competence on a computable domain*, not "intelligence." The bridge to intelligence is György et al.'s frame (exact learning as the frame for general intelligence) plus the parent paper's conjecture (σ measures the statistical/exact gap) — both cited, both marked as promising-not-established. We do not collapse the chain, and we mark exactly where the conjecture enters.

---

## 9. Conclusion (1–2 pages)

**What this section argues:** the whole, restated as a fixed point.

- **The claim, compressed.** Exact learning is the frame for the hard part of intelligence (György et al.); σ is the proved formal measure of the exact/statistical gap; Wesker/LintGate make σ *computable*; therefore the distance from the provable optimum is a benchmark forward and a curriculum backward — one apparatus, because the ground truth is a theorem rather than a key.
- **The homology is the argument.** Nothing here is invented from scratch: it is Specification Complexity in its native domain, turned from a ruler into a learner, wired onto systems already built and proved.
- **The fixed point.** Specification measures a program's identity; *learning to specify* is exact identification; and *training an exact learner* is descending the very measure that scores it. The ruler and the reward are one object. That is not circularity — it is a computable ground truth doing the two jobs no labeled benchmark can do at once.
- **The closing register (measured).** *"I did not invent the reward. I found the one already proved to be a theorem, computed it on cheap local hardware, and pointed a learner at the gap. The crown jewel is a boring sentence: the ground truth is not arbitrary."*

---

## Appendix A — Equation entry points (to be developed into Definitions/Theorems)
- DOF universe: `Mut^≠_DOF(f)` = one mutant per behavioral dimension; `SC(f) = 1 − survival_rate`; `SC(f)=1 ⟺ H(f | tests)=0`. *(Wesker; singleton covers ⇒ greedy exactly optimal.)*
- σ(P, μ) := min |T| s.t. T achieves SC = 1. *(Blum measure T5.8; = teaching dimension T5.17 = Angluin query complexity T6.6 = identity-testing complexity T6.17.)*
- Coverage gap: `g_cov(agent) = 1 − SC_achieved(agent)`. Efficiency gap: `g_eff(agent) = |T_agent| / σ` (exact, DOF mode).
- Reward (backward pass): per-input `r = Δkilled` (verified by Wesker), typed by category; curriculum order = greedy hub-first on σ; decompose when surviving categories ≥ 2 (composition gap, T3.15/T3.16).
- Learning dynamics: exponential decay `|S_i| ≤ |S_0|(1 − 1/σ)^i` (T3.2); teaching schedule `dH/dt = −(N + C(H))` (SSL Completeness Equation); bulk→tail = statistical→exact transition.

## Appendix B — Citation ledger (priors to cite, not re-derive)
- Author's corpus: `Specification_Complexity_Paper` (σ; Blum T5.8; separation T5.11; Five-Field T5.17/T6.6/T6.17; regime T6.15; dynamics T3.1/T3.2/phase-transition/free-energy; composition gap T3.15/T3.16); `Wesker/README` (DOF 1.00/dim; singleton-cover exact optimality; `coverage_submodular`/`marginal_antitone`/`greedy_coverage_bound`; SC = 1 ⟺ H = 0; eight categories); `Semantic_Specification_Learning` 00–05 (σ = TD homology; Completeness Equation; ΣSEM port; three regimes); `measuring_agi` (σ over metacognitive profile); systems: Wesker, Detective, LintGate, ShortcutForge, Wayfinder→Aristotle.
- External priors: György et al. 2025 (exact learning for general intelligence); Angluin 1988; Goldman–Kearns 1995; Zilles et al. 2011; DeMillo–Lipton–Sayward 1978; Delamaro–Offutt (SDL); Feige 1998 (max-coverage hardness / (1−1/e)); Nemhauser–Wolsey–Fisher 1978; Blum 1967; Shannon 1949; Valiant 1984; Vapnik–Chervonenkis 1971; DeepMind *Measuring Progress Toward AGI: A Cognitive Framework*.
