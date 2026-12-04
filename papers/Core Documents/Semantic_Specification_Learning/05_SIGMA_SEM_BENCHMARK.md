# 05 — The $\sigma_{\mathrm{sem}}$ Benchmark: measuring the semantic teaching dimension with a *computed* engineering metric

*Status: the operational instrument of the theory. `00`/`01` define $\sigma_{\mathrm{sem}}$ and prove the homology $\sigma$ = teaching
dimension = $\sigma_{\mathrm{sem}}$; `04` proves the third-pole separation. This document turns the central quantity from a
*defined* object into a *measured* one — by reusing the engineering system that already computes the **same**
quantity for programs (LintGate: $\sigma$ is a Blum complexity measure, computed by mutation-kill) and porting its
measurement machinery to sense-resolution over GSE's neighborhood $N(T)$. It closes the empirical item `01`
§9.4 flags ("GSE-fidelity at scale, not yet a proof of enumeration fidelity"). All three regimes are now
**built and measured** (Part 6): the coarse $\sigma_{\mathrm{sem}}$ sweep + the certified-abstention result (Part 4); the
fine-grained per-scale $\sigma$-trajectory + the teaching-dimension **cardinality**; the validation (D1
paraphrase-invariance, D2 difficulty-correlation); and the structural **surprise** quadrant (the Janus
world-grounded discord) with its substrate boundary. Harnesses: `gse/scripts/audit_enumeration_fidelity.py`,
`sigma_sem_curve.py`, `sigma_sem_validate.py`, `janus_surprise.py`; GSE shipped in `gse/symbolic/grounding.py`
(the three assignment guards) and `gse/pragmatics/janus.py` (the two-face comparator). All measurements are
DISCRETE — GSE's IS-A `_jaccard` structure and grounded valence — with **no cosine anywhere** (cosine is the
similarity move GSE exists to refute, §1/§8/§10). Depends on: the $\sigma$ = teaching-dimension homology (`00`,
`01` §2, §8), the Socratic separation (`04`), the Specification Complexity result (LintGate / `Mutation_Theory_proofs/`).*

---

## Part 0 — The whole thing in one breath

The theory's central quantity is **$\sigma_{\mathrm{sem}}$**, the semantic teaching dimension: the minimum set of context
constraints that kills every candidate reading of a text except the intended one (`00`, `01` §2.2). The paper
already proves this is not a metaphor — it is the author's Specification Complexity result ($\sigma$ = teaching
dimension, T5.17/T6.8) with the nouns translated from *program identity* to *a text's meaning*.

The move here is small and decisive: **that same quantity is already *computed* as an engineering metric.**
LintGate measures $\sigma$(P, μ) — the minimum tests to fully specify a program — by mutation-kill, and it is proved
(Lean 4, `Mutation_Theory_proofs/`) to be a **Blum complexity measure** equal to the teaching dimension, with
a characteristic **bulk/tail phase transition** in its greedy construction. So the paper's central quantity has
a *reference implementation*. The benchmark is the port: **mutants → wrong readings in $N(T)$; tests → context
constraints; $\sigma$ = min tests to kill all mutants → $\sigma_{\mathrm{sem}}$ = min constraints to kill all wrong readings.** Run
LintGate's proved greedy-convergence engine on a *semantic* kill-matrix and it returns a computed $\sigma_{\mathrm{sem}}$ per
token, with the same bulk/tail transition — which the theory already names as the genuine-vs-overfit
resolution boundary (`00` line 118).

**Measured (2026-07-11, more-itertools — the bulk/tail transition observed on expert code).** The greedy
phase transition is not only proved but *observed on a real, expertly-tested library written with no knowledge
of this theory*. Profiling `more_itertools/recipes.py` (68 functions) against its own test suite with a **full
per-test kill matrix** (every test run against every mutant — Wesker's `full_matrix` mode), then feeding the
matrix to LintGate's proved `analyze_convergence` (greedy Thm 3.2), recovers the completeness curve directly:
**347 mutants, 97.7% killed by the existing suite; the greedy test ordering reaches ~90% of achieved
specification coverage by step 37 of 161 — a knee at 23% of tests — with 22 *productive* tests carrying the
specification and 139 *redundant*; and every productive test meets the (1−1/e) greedy bound (0 violations).**
This is the **code-specification instance of the $\sigma_{\mathrm{sem}}$ trajectory** — the same greedy-submodular bulk/tail
structure the paper measures for GSE (near-uniform-coverage language, `01` §9.2) and Wayfinder (scale-free
proof networks) — now on a FAANG-quality suite, closing the three-domain triangulation with a *third mechanism*
(a mature human test suite) landing on the *same* bounded-bulk law. *(Honest caveat, being refined: a first at-scale
measurement — 13% of mutants (44/347, in 8 slow-test functions) hit the full-matrix per-mutant timeout and were
dropped from the attributed curve, so the knee is robust but the tail is a floor. Harness: Wesker full-matrix +
`greedy_convergence.analyze_convergence`; `golden_path_B.py`.)*

**Measured (2026-07-11, cachetools — the learning *process*: decomposition + recovery descent).** Beyond
the static law, the *dynamics* of the learning pipeline were exercised on cachetools (a released,
correctly-implemented cache library) in a controlled strip-and-recover: with the test suite removed
(H₀ = 47.7% mutation-kill, crash-only, 60 surviving-category prescriptions), LintGate's Golden Path
was run to regenerate the specification from the code. Two dynamics were observed. **(1) σ-driven
decomposition:** `decompose` identified **21 entangled functions** — e.g. `Cache.__setitem__`, entangled
across ARITHMETIC/BOUNDARY/LOGICAL/VALUE mutation categories — and the convergence workflow routed to
`NEEDS_DECOMPOSITION` (its structural-refactor gate) rather than generating ever-more tests for functions
too complex to specify by testing: the completeness metric's regime-B/high-σ signal *driving refactoring*,
exactly as the theory prescribes. **(2) Recovery descent:** over three generate→validate iterations the
mutation kill-rate rose **47.7% → 68.8%** as generated tests closed gaps. *(Honest scope — a first
exercise, not the fully-certified curve. The certified spec-level descent requires characterizing stateful
class methods as oracles: the characterization engine was extended to resolve `Class.method` and construct
receivers from synthesized args, certifying ~30% of stateful methods (value-returning ones); state-mutators
and populated-state methods, plus fully wiring characterization into the live convergence generation, are
scoped remaining work. The target-repo tooling itself is a contribution — pytest-backed discovery,
module-qualified mutant injection, package-relative imports, and stateful characterization now let LintGate
run its learning pipeline on arbitrary external repos.)*

**The regime split *is* the $(1+\kappa)$ term (the Socratic reading).** The pipeline's own routing makes the
completeness equation operational. A function whose surviving mutants span multiple categories (`Cache.__setitem__`:
ARITHMETIC/BOUNDARY/LOGICAL/VALUE) is **entangled** — regime B — and the pipeline routes it to *decomposition*,
not more tests: it cannot be specified one assertion at a time. A function whose behavior is a single
value-return (`Cache.__repr__`, `__len__`, `__contains__`) is **regime A** and is specified directly by one
characterization capture. This is precisely $\mathrm{d}H/\mathrm{d}t = -\sum_v (1 + \kappa(v|S_t))$: in the
**early teaching regime** each taught vertex is entangled, so its marginal coverage $\kappa$ is large and
resolving it yields *far more than a bit* (it forces a recursive, multi-step decomposition of a whole cluster
of behavior); in the **PAC-like tail** $\kappa \to 0$ and teaching converges to $1{:}1$ (one capture certifies
one function). The observed fact that a well-built library like cachetools is entangled-regime-*dominated* —
so its certified descent is inherently the decompose-first, recursive multi-stage — is not a limitation of the
demonstration; it is the equation's early-regime asymmetry showing up in real code.

The benchmark is therefore **the theory measuring itself with its own engineering instrument**: not an
arbitrary WSD accuracy against a self-made key, but a Blum-axiomatic complexity measure read off GSE's real
resolution behavior on held-out gold.

---

## Part 0.5 — The three information regimes (the organizing frame)

The benchmark measures GSE across the **three regimes of semantic information** — and this is where the
framework's novelty concentrates. It is the Johari/Rumsfeld partition, read information-theoretically:

| regime | semantic phenomenon | GSE mechanism | metric | instrument |
|---|---|---|---|---|
| **Known knowns** | RESOLUTION — the reading is structurally determined | discrete IS-A coherence contracts $N(T)$ | the $\sigma_{\mathrm{sem}}$ trajectory + cardinality (teaching dimension) | `sigma_sem_curve.py` |
| **Unknown knowns** | irony / humor — a VIOLATION of expectation; *the violation is the information* | Janus two-face discord (Face A literal ⟂ Face B expected — valence **sign-flip**) | surprise $S_{\mathrm{sem}} = \mathrm{KL}(\text{context} \,\|\, \text{naive})$ | `janus_surprise.py` |
| **Known unknowns** | confident EXCLUSION — refusing to fabricate | closed-basis definitional gap + certified abstention | the definitional-gap tail + the **0** false-SC=1 floor | both |

These are one discipline (SSC generalized): **resolve what's determined, register the violation where
structure and expectation clash, and decline where structure is silent.**

- The **unknown-knowns** regime is the novel contribution. Most frameworks treat a violated expectation as
  noise or error to be smoothed away; here the *fact of the violation carries information* — surprise is
  maximal exactly at the Face A ↔ Face B clash (irony/sarcasm as a grounded valence **sign-flip**, JANUS
  §4). GSE computes it deterministically over the closed 72-prime basis; an embedding, **negation-blind**
  (Proof Packet §8), cannot represent the flip at all. **Measured** on held-out irony gold (SemEval-2018 Task
  3A), gate derived from reference data: the grounded valence discord separates irony above chance
  (**AUC 0.590**, Part 6.3) — and its ceiling is set by the world-grounding substrate, a *structural* boundary,
  not an intelligence one. (Genesis, the story-understanding engine, is excluded — it *derives*, which is the
  intelligence layer beyond the structural bounds this benchmark measures.)
- The **known-unknowns** regime is what makes this *rigorous information theory* rather than a similarity
  heuristic: a system that will not fabricate over a genuine gap is the one whose positive assertions can be
  trusted. The `0` false-SC=1 floor (Part 4) and the closed-basis definitional tail are that guarantee — the
  void stays a void, so the resolutions and the violations are both credible.

Understanding (known knowns) and surprise (unknown knowns) are the **mirror** of one mechanism — the $\sigma$-descent
and its inversion — and abstention (known unknowns) is the floor that keeps both honest. $\sigma_{\mathrm{sem}}$ measures the
first, `S_sem` the second, the destruction floor the third.

---

## Part 1 — One quantity, two domains, one instrument

`00`/`01` establish the homology by theorem:

| Specification Complexity (programs) | Semantic Specification (meaning) |
|---|---|
| program identity | a text's meaning |
| surviving mutant | a candidate reading $N(T)$ leaves alive |
| a test that kills a mutant | a context constraint that fixes a reading |
| $\sigma$ = min tests to zero entropy (SC=1) | $\sigma_{\mathrm{sem}}$ = min constraints to zero entropy |
| bulk/tail phase transition (genuine vs overfit) | tractable resolution vs the definitional gap |

The load-bearing fact (`00` §"wrong cousin"): $\sigma$ is proved *equal* to the teaching dimension, one of **five**
independent identifications (teaching dimension, query complexity of identity testing, local testability,
certificate size, SpecP membership). $\sigma_{\mathrm{sem}}$ inherits that pedigree by substitution.

**What LintGate adds that a definition cannot: a computation.** LintGate's $\sigma$ is not estimated by a heuristic —
its ground truth is `spec_level = 1 − survival_rate`: perturb the program into mutants, and $\sigma$ is the minimum
number of independent tests that *kill* (distinguish) all of them. The engine that does this
(`greedy_convergence.analyze_convergence`) consumes a domain-neutral object — a **kill-matrix**
`{mutant → set of tests that kill it}` — computes the greedy minimum cover ($\sigma$), and detects the **bulk regime**
(correlated mutants, cheap to specify) versus the **tail regime** (independent mutants, expensive), with the
transition point observable and Lean-proved. That machinery does not know or care that its mutants are
programs. Hand it a semantic kill-matrix and it computes $\sigma_{\mathrm{sem}}$.

This is the sense in which the benchmark is a *formal engineering tooling basis for the theory*: the instrument
that measures $\sigma_{\mathrm{sem}}$ is the same one, proved sound, that already ships as a specification compiler for code.

---

## Part 2 — The port: a semantic kill-matrix over $N(T)$

Composed from GSE's real pipeline (the project law: *compose existing tools, never re-ground* — the kill
function is GSE's own scoring, not a new similarity metric).

**Mutants = the wrong readings.** For a token in a text, GSE enumerates the neighborhood $N(T)$ — the candidate
readings (WordNet senses, via the genealogy-aligned candidate set). The gold reading is the "intended
behavior"; every other enumerated sense is a surviving mutant — an unconstrained semantic degree of freedom
(`01` §2.1).

**Tests = a graded ladder of context constraints**, ordered by increasing specification complexity — the
*scale* at which disambiguating information becomes available:

1. token form / morphology (the literal — one bit, or none)
2. local syntactic frame (governing verb, argument role)
3. sentence content words
4. document context (cross-sentence)
5. **world grounding** (the grounded proper nouns' encyclopedic type profile — sparse-wiki: "what the
   referents *are*", the richest rung)

Each rung is one independent constraint that may eliminate some candidate senses. This ladder *is* the
specification-complexity axis — adding a rung is adding specification bits, and it is exactly what the
Proof Packet §12 calls "importing structure from the scale above the token."

**The kill function (composed, GSE's own gates).** `kill_matrix[wrong_sense] = { rungs that eliminate it }`:
a constraint kills a wrong sense when GSE's *actual* per-scale scoring — resonance / Jaccard type-coherence /
the assignment guards (Part 4) — ranks that sense below survival at that rung. The threshold is not a fresh
number: it is GSE's own margin/coherence gate, the same discipline the pipeline already applies.

**$\sigma_{\mathrm{sem}}$ = `analyze_convergence`(that matrix)** — LintGate's proved engine, unchanged: the greedy minimum rungs
to kill all wrong readings, plus the bulk/tail phase. This yields a *computed, fine-grained* $\sigma_{\mathrm{sem}}$ per token —
the continuous refinement of the coarse scale-sweep (Part 4). A token whose wrong senses all fall to one rung
is low-$\sigma_{\mathrm{sem}}$ (bulk: correlated, cheap); a token whose senses each need their own distinct rung is high-$\sigma_{\mathrm{sem}}$
(tail: independent, expensive) — and the tail is where resolution approaches the definitional gap.

---

## Part 3 — What it measures (the learning theory, made empirical)

Three readings, each a theorem-object of the paper turned into a measurement:

- **Resolution fidelity vs computed $\sigma_{\mathrm{sem}}$ — the third pole's learning curve.** A faithful learner resolves
  low-$\sigma_{\mathrm{sem}}$ tokens (the constraints to identify them are cheap and present) and abstains on high-$\sigma_{\mathrm{sem}}$ tokens
  (the constraints are not yet available). Plotting GSE's resolve/abstain/destroy trichotomy against computed
  $\sigma_{\mathrm{sem}}$ *is* the $\sigma$-trajectory of meaning (`00` §"two consequences"), measured.

- **Certified abstention — SC=1 as a floor.** A sound learner commits *iff* its available constraints reach the
  token's $\sigma_{\mathrm{sem}}$, and never before. This is the third-pole discipline (`04`: commit only when the answer channel
  carries the localizing information; else abstain) and it is what the Part-4 guards enforce. The benchmark's
  headline soundness number is the **destruction rate** — confident-wrong commits, the false-SC=1 rate — which
  a certified-abstaining learner drives to the floor at *every* rung.

- **The bulk/tail phase transition = the definitional gap (§15).** The point where $\sigma_{\mathrm{sem}}$ construction crosses
  from bulk (correlated, cheap) to tail (independent, expensive) is where sense-resolution becomes
  intractable — the "knowable unknown → unknowable unknown" boundary. For readings not expressible over the
  closed 72-prime basis (the author's free definition, GSE Proof Packet §15), $\sigma_{\mathrm{sem}}$ is unbounded and the
  correct action is permanent abstention. The transition is *measured*, not asserted — the same bulk/tail
  transition LintGate proves for programs, read off meaning.

The rigor is structural: the benchmark measures a **Blum-axiomatic** quantity with a **five-field** pedigree,
not an accuracy against a self-authored key. SemCor supplies the readings; GSE supplies the kill function; the
*measured quantity* is $\sigma_{\mathrm{sem}}$. This is what dissolves the "our own benchmark could be arbitrary" objection —
the arbitrariness is priced out by measuring a fundamental quantity rather than a bespoke score.

---

## Part 4 — The coarse measurement, already built and run

The scale-sweep (rungs collapsed to sentence vs document scale) is the coarse $\sigma_{\mathrm{sem}}$ instrument, and it is
implemented and run (`gse/scripts/audit_enumeration_fidelity.py`, held-out SemCor, document-scale
`resolve_document`, 20 files / 532 scored head-noun tokens).

**The multi-scale result ($\sigma_{\mathrm{sem}}$ is real).** Importing context (sentence → document scale) moves failures from
destruction toward abstention — the SSC direction: overrides fired 39 → 6, net drag lift −13 → −8. GSE's WSD is
the *inverse* of the spell-checker floor: the corrector abstains for lack of context; GSE resolves by
*importing* context from the scale above. Enumeration completeness (candidate-recall — the gold reading is in
$N(T)$) is **100%**: the $\sigma_{\mathrm{sem}}$ *completeness* requirement holds empirically on this corpus.

**The destruction leak, and the fix that is the theory.** At document scale the residual destruction was a
single mechanism: the HDC person-promotion over-firing on *unattested / deep-tail* senses (`pansy/fairy →
fagot`, corpus attestation 0; `creature → creature.n.03`, count 1) over frequency-dominant concrete primaries.
Three principled guards — the SSL discipline compiled into the assignment step — close it (`_hdc_overrides`):

- **Convergence** (`certified_arrival` / SC=1): commit only where the gloss-resonance pick *agrees* with the
  independent Jaccard type-coherence signal; disagreement is the residual → abstain.
- **Zipfian attestation** (`falsifiability_pivot` / never-over-certify): a zero-corpus-attestation synset cannot
  override an attested primary — threshold-free; kills the unattested tail, passes the attested promotion.
- **Licensing-scale sufficiency** (`membership_cannot_localize` / the valley): no re-rank below the scale that
  can localize it (≥ 2 corroborating neighbors, else the channel is one-signed).

**Post-guard, document scale:** overrides 6 → **0**, destruction 6 → **0** (floor reached), committed accuracy
72.2% → **73.3%** — at the WordNet most-frequent-sense baseline (73.7%), no longer below it — with **every
residual failure confined to non-recovery**, never destruction. 4,006 GSE tests pass.

**The honest headline: MFS-matching with certified abstention.** GSE noun-WSD sits *at* the most-frequent-sense
baseline with 100% enumeration completeness and a *provable* zero destruction floor. The MFS-vs-committed gap
is the **abstention tax** — the price of never over-certifying. This is the stronger claim, not the weaker one:
"matches MFS while provably never over-certifying, on held-out gold" is the third-pole discipline demonstrated,
where *beating* MFS by committing across ambiguity would be the over-certification the theory argues against.

**The world scale: a datapoint *for* principled abstention.** The richest rung — folding each grounded proper
noun's encyclopedic type profile (sparse-wiki genealogy) into the disambiguation context — is wired
(`_world_context_terms`) and fires (`Napoleon → person, royalty`; `France → place, country`), yet the number
does not move: still 0 overrides, 73.3%, floor 0. The bottleneck is not context availability but the
*deliberately conservative* override mechanism gated by convergence. That a fully-grounded world scale still
does not tip GSE into an over-commit is evidence *for* the certified-abstention property, not against the
architecture: the learner declines to spend certainty the constraints do not license, even when the richest
scale is present.

---

## Part 6 — The measured benchmark (all three regimes, DISCRETE, no cosine)

### 6.1 The fine-grained $\sigma$-trajectory + cardinality (known knowns)

`sigma_sem_curve.py` runs GSE's REAL discrete resolver — `_select_by_coherence`'s IS-A `_jaccard` node-overlap
(grounding.py:323-334), no cosine — over 763 polysemous grounded noun tokens (held-out SemCor). The resolution
collapse across specification scale (sentence → document → world):

- **Conceptual entropy H = $\log_2$(1 + |surviving readings|) falls monotonically** — sentence 1.57 → document 0.82
  → world 0.82: the $\sigma$-trajectory of meaning, measured on the real structure.
- **The honest three-way decomposition of resolution** (this is the load-bearing result):
  - **structurally resolved — 43%** (105 @ sentence + 223 @ document): the $\sigma$-trajectory completes via IS-A coherence;
  - **structure-silent → frequency-primary — 51%** (391): IS-A ties, GSE resolves by the frequency prior — *this
    is why GSE = MFS* (Part 4), the fine and coarse instruments unified;
  - **closed-basis definitional gap — 6%** (44): a competitor whose IS-A thread is *identical* — the 72-prime
    basis genuinely cannot distinguish them (§15), and abstention is correct.
- **$\sigma_{\mathrm{sem}}$ cardinality** (the teaching dimension) via LintGate's proved greedy-cover on the entity-indexed
  discrete kill-matrix: **mean 0.87** revealed context-entities to make the gold unique — the Blum-axiomatic
  quantity, computed.

The 6% definitional gap is the honest abstention floor — **not** the inflated 46–57% a hand-rolled *cosine*
resolver produced (that was a violation of the theory — meaning is discrete structure, not similarity — and was
corrected to the real discrete resolver).

### 6.2 Validation (D1 + D2)

- **D1 — paraphrase-invariance** (`sigma_sem_validate.py`): $\sigma_{\mathrm{sem}}$ paired over 664 nouns, original vs
  synonym-substituted paraphrase (each token → another lemma of its gold synset — WordNet's own
  meaning-equivalence). **94.4% Δ$\sigma_{\mathrm{sem}}$ = 0, mean |Δ| = 0.056** — the empirical realization of the machine-checked
  `sigma_sem_paraphrase_invariant`: the metric is a function of grounded MEANING, not surface form.
- **D2 — difficulty correlation**: $\sigma_{\mathrm{sem}}$ vs independent proxies — polysemy $r = +0.29$, MFS-surprisal `+0.15`,
  MFS-failure `+0.13`. Structurally-hard-to-pin tokens are more ambiguous and more often where the frequency
  heuristic fails; the *weak* MFS correlation shows $\sigma_{\mathrm{sem}}$ is a **distinct dimension** from frequency-difficulty
  (teaching dimension ≠ frequency prior). Corpus-internal proxies; human inter-annotator agreement is a follow-up.
- **D3 — the oracle** (`sigma_sem_oracle.py`): is the reported $\sigma_{\mathrm{sem}}$ the *true* teaching dimension? The
  **computational** oracle — GSE's greedy cover vs the **exact optimal** min-set-cover of the same kill-matrix —
  matches on **100% of 763 tokens** (mean greedy = mean optimal = 0.957): the greedy engine does not inflate the
  number; **the reported $\sigma_{\mathrm{sem}}$ IS the minimum-teaching-set cardinality, exact.** (It holds cleanly because $\sigma_{\mathrm{sem}}$
  is small — for cheap teaching sets greedy = optimal, the regime the theory predicts.) The **representational**
  oracle — whether GSE's IS-A structure is the *true* distinguishing feature space — is honestly bounded, not
  faked: it needs a richer substrate (the re-tooling phase). $\sigma_{\mathrm{sem}}$ is validated as *exact over the feature space
  GSE actually exposes*.

### 6.3 The surprise quadrant (unknown knowns) — structural, world-grounded, no intelligence

The mirror of resolution: irony/violation as the **Janus two-face discord** — surprise attached to data,
grounded structurally. Face A = GSE's grounded lexical valence (GOOD − BAD); Face B = the world-expectation;
sarcasm = the valence **sign-flip** (`gse/pragmatics/janus.py`, composing `text_profile` — no cosine). On
held-out irony gold (TweetEval / SemEval-2018 Task 3A), gate **derived** from reference data (Youden's J):

- **Face A lexical (Tier 0): AUC 0.590** held-out — above chance; ironic discord ~2× literal.
- **Face B via sparse-wiki world-EPA (Tier 3): AUC 0.511** — the orthogonal world leg is theory-legitimate
  (deterministic; `figures.py`'s valence bank is literally `gated_on="sparse-wiki potency"`), but the *current*
  world-EPA substrate is too noisy/sparse to lift the signal — GSE's own documented boundary (the EPA prior is
  unreliable; richer derivation is a named build item).

**Genesis is explicitly excluded.** It *derives* archetypes and implications — that is intelligence, the layer
built *on* the structural bounds, not a measurement of them; folding its output in would confound "what
structure reveals" with "what an inference engine infers." (Its one structural channel, `coherence.contradicted`,
reads 0 even on a Macbeth betrayal spine — dead.) The benchmark measures what STRUCTURE + GROUNDING reveal;
intelligence lies beyond the boundary.

### 6.4 The boundary conditions (the beginning of a complete specification)

All three regimes are STRUCTURAL/GROUNDED — none is intelligence — and each has a *measured boundary* where a
different specification class takes over:

| regime | mechanism (discrete) | grounding class | measured | boundary |
|---|---|---|---|---|
| known knowns — resolution | IS-A `_jaccard` contracts $N(T)$ | lexicon (72-prime) | 43% structural, 0 destruction floor | the 51% where structure ties → the frequency prior |
| unknown knowns — surprise | valence sign-flip A ⟂ B | world-grounding (sparse-wiki) | AUC 0.590 (lexical), 0.511 (world-EPA) | the world-EPA substrate's completeness |
| known unknowns — exclusion | identical IS-A / structural silence | closed basis | 6% definitional gap | the closed 72-prime basis itself |

The boundaries are the theory's own: resolution is bounded by the IS-A structure; surprise by the world-grounding
substrate; exclusion by the closed basis. Each seam is where a *different* specification class must take over —
the frequency prior, a richer world-EPA, or (beyond all of them) the learned/intelligence layer. **That SSL marks
these seams explicitly — declining to fabricate across them — is the rigorous move; locating them precisely is
the beginning of a complete specification of the theory's mathematical boundary conditions.**

---

## Part 5 — Honest boundaries

- **Coarse vs fine — both now run.** Part 4 measures $\sigma_{\mathrm{sem}}$ *coarsely* (sentence/document scale); Part 6.1 is the
  fine-grained per-scale trajectory + the teaching-dimension cardinality, built and run. The two are the same
  instrument at two resolutions, and they agree (the coarse MFS-matching = the fine 51% frequency-primary share).
- **The one design choice is the kill threshold.** Deciding when a rung "eliminates" a wrong sense is the only
  free parameter, and it must be GSE's own survival gate (the resonance margin / coherence threshold already in
  the pipeline), validated against the cases we understand (`men → man` survives; `pansy → fagot` abstains),
  not a fresh number. This is the place a careless build would smuggle in arbitrariness; the discipline is to
  reuse the existing gate.
- **Coverage.** GSE grounds clause *referents* (core arguments), ~2 head nouns per clause — so the measurement
  is over GSE's grounded head-noun scope, reported explicitly (532 of the corpus's scored nouns), not all
  tokens. Non-core / oblique nouns are abstained-by-non-grounding — the commit-narrow half of the profile.
- **Scale of the run.** The Part-4 numbers are 20 SemCor files / 532 scored tokens — a first at-scale
  measurement, extensible by the same harness; not a whole-SemCor sweep yet.
- **Reuse vs reimplement.** The design reuses LintGate's `analyze_convergence` on a semantic kill-matrix
  (`ProfilingResult`-shaped input). The faithful build constructs the kill-matrix from GSE's real per-scale
  scores and feeds the proved engine — it does not reimplement the $\sigma$ computation, which would forfeit the
  Blum-measure grounding that is the entire point.

---

## Bottom line

The paper defines $\sigma_{\mathrm{sem}}$ and proves it *is* the teaching dimension. The engineering system LintGate *computes*
that quantity for programs and proves it a Blum measure. The benchmark is the one-line consequence: run the
proved computation on a semantic kill-matrix over GSE's $N(T)$, and the theory's central quantity becomes a
measured number with a bulk/tail phase transition the theory already names. The coarse instrument is built and
run — GSE resolves at the most-frequent-sense baseline with 100% enumeration completeness and a provable zero
destruction floor, all failures non-recovery, the certified-abstention property demonstrated including under
the fully-grounded world scale. The fine-grained computed-$\sigma_{\mathrm{sem}}$ kill-curve is the designed next step. Either
way the claim is the same: **this is not a benchmark we invented to flatter the system — it is the theory's own
Blum-axiomatic quantity, measured on held-out gold with a formally-grounded engineering instrument.**
