# Significance-weighting — surprise=information turned inward, and why it makes long-chain reasoning tractable

This document records the theory of the **significance-weighting layer** (`regenesis/significance.py`) —
the Type-2 feature that lets Regenesis tell a *profound* multi-hop reading from an *elaborate coincidence*,
and, in doing so, become able to **reason in long chains and record the good ones as self-written rules**
without combinatorial explosion.

It is the synthesis of three prior results, applied to Genesis's own read:

- the **significance layer** itself (this repo) — *surprise = information* (Rohan's Semantic-Spec-Learning)
  turned INWARD on Genesis's derivations, not just on the input;
- **SSL §2.5, the Semantic Completeness Equation** (`…/Semantic_Specification_Learning/01_PAPER_SKELETON.md`)
  — the *math* of why the descent does not explode;
- **the HDC Holographic Answer Space** (`…/ARC/HDC_Holographic_Answer_Space.md` §8) — the *mechanism*
  (elimination via the informational zero) that turns O(nᵏ) enumeration into O(k·log n) guided descent.

The worked target is the MentalAtlas **cities** move (`…/MentalAtlas/MentalAtlas_Proof_Packet.md`, 2026-07-06):
`gain-structure ∧ navigable ⇒ computable` — a composed, multi-hop rule, learned from ≥2 corpus instances,
firing cold on an unseen domain (urban planning). That is the shape of reasoning this layer is built to
make tractable, propose, and record.

**The document has two layers.** §§1–9 are the **per-read** theory: κ over one story's rule graph, the
depth paradox, the spine floor — built and measured. §§10–16 are the **per-corpus** extension (designed with
Rohan 2026-07-15): what happens when the loop closes over N stories and the engine teaches *itself*. The
extension is a **completion of SSL's learning theory, not an application of it** — SSL §1.4c names three
information regimes but §2.5's equation prices only two; §11 supplies the missing term, and §13 is the
honest crux: **the guarantee everyone assumes transfers does not, and the place it breaks is exactly where
the interesting reasoning lives.** §15 states the Lean targets; §16 is the build order, because the way to
settle §13 is to measure it, not to argue it.

---

## 1. What significance is

Genesis/Regenesis scores its derivations **flat**: a clean 3-hop doom and a deep composed villain-read
count the same. The significance weight fixes that by asking, of each derived fact, **how improbable its
N-hop reconstruction chain is by idle coincidence** — because *improbable-AND-coherent is the interesting
story*. This is `surprise = −log P` (information), turned inward on the engine's OWN read.

Crucially, significance is **not depth**. It is **depth weighted by the branching freedom the universe
afforded**. Information content depends on the alphabet: a long string from a low-entropy source carries
little information; the same length from a high-entropy source carries a lot. So the quantity is the
improbability of *this* coherent chain *given how much the reconstruction graph could have branched instead*.

## 2. The number is a bracket, and the base is measured, not picked

The prior-free maximum improbability of an N-hop chain (free branching, all paths distinct) is
`∏_{i=1..N}(i·C) = Cᴺ·N! ≈ (N·C)ᴺ` (by Stirling) — the **ceiling**, `C` = the MAX out-degree per hop
(Cond 1: max, hop by hop, never an average, or the ceiling leaks). The constant-branching **floor** is
`bᴺ`, `b` = the mean out-degree. The true improbability lives in `[bᴺ, Cᴺ·N!]`, and **which** it is is
READ OFF the universe's real rule graph — never asserted (the compute-not-impose law). Correlation in the
graph can only shrink the effective independent choices, walking the ceiling DOWN toward the floor as
depth grows.

Emitted in **log space** (significance = `−log P`, the natural unit; `Cᴺ·N!` overflows fast otherwise),
with an **error bar = the bracket width, which grows with N** — the finite-sample asterisk: the estimate
is worst exactly where it is load-bearing, and the honest output carries that, never a point value.

## 3. The closed-set finding: `b < 1`, and why it is the correct starting condition

Measured on all five Proof-Packet pulls, Regenesis's current library gives **`b ≈ 0.46–0.56`** (mean
out-degree over derivable node types) against **`C = 9–12`** (max), with re-convergence ≈ 1.6 and cycles
present. `b < 1` means most derivable states are **terminal** (`→dead`, `→doomed`, `→fallen` — states that
do not chain further); only a few nodes branch onward.

The consequence, in a **closed** rule set, is honest and initially counter-intuitive: `bᴺ` SHRINKS with
depth, so a deeper chain is scored LESS significant. This is correct — **in a low-branching, high-
re-convergence universe a deep chain was nearly *forced*, so it is not surprising.** It is not a bug; it
is the instrument reporting that the current library is **shallow-branching** — that there are no deeply
significant multi-hop readings here *because the library cannot yet produce them*. The weight is a JOINT
diagnostic of the read AND the library's compositional richness, and it correctly abstains from
manufacturing significance a shallow library does not have.

## 4. The inversion: open the set, and significance becomes a proposal prior

The `b < 1` reading holds **only** while the rule/frame set is closed. Regenesis induces rules while it
reads (path-2 causation, `regenesis/induction.py`), so the set is **open** — and opening it flips the
layer from a passive ranking lens into an **active selection pressure toward long chains**. The mechanism
of the inversion is the very structure that produced `b < 1`.

**Re-convergence *is* submodularity.** The dense, overlapping, cyclic re-entry measured in Unit 2
(`reconv ≈ 1.6`, finite vocabulary, paths re-entering the same nodes) is, in SSL's language (§2.5), the
**submodular saturation of dense, overlapping coverage**. SSL's own correction to its mechanism confirms
the identification: the sharpness of its knee is *"submodular saturation of dense overlapping coverage,
NOT a scale-free hub hierarchy"* (hub scores near-uniform, Gini 0.11). Regenesis's near-uniform
re-convergence is that same regime, measured on its own rule graph.

That structure is **why long chains do not explode**. The naive ceiling `Cᴺ·N!` is exactly SSL's O(nᵏ)
and HDC's `485⁵ ≈ 2.8×10¹³`. What collapses it is that the reachable readings **overlap**, so:

- marginal coverage `κ` is **antitone** (SSL `marginal_antitone`, machine-checked);
- greedy hub-first descent is **(1 − 1/e)-optimal** (`greedy_coverage_bound`);
- the bulk is bounded `2·H* ≤ M` (`resolution_bulk_bounded`);
- measured consequence: a **knee at ~3 % of the curriculum** (≈91 % of H₀ resolved there), a **≈28×
  bulk→tail drop**, scale-stable across a 4× pool.

So deep chains live in an **amplified, saturating BULK** that converges fast (one fact resolves a cluster);
only the independent **TAIL** is PAC-limited and must be taught. And the HDC layer supplies the
*traversal*: **elimination via the informational zero** — "the empty banks ARE the signal," 99 %-confidence
family cuts — turns O(nᵏ) enumeration into **O(k·log n)** guided descent on a potential field. You never
enumerate the `Cᴺ` chains; you gradient-descend, pruning whole families by what the zero rules out.

## 5. The resolution: weight by `κ`, not by raw `bᴺ`

Because the true discount is submodular marginal coverage, the significance weight's "measured discount"
should be **`κ` — marginal coverage = hub-score = genealogy PageRank over the rule/frame IS-A graph** — the
SSL quantity, already proved and measured in GSE (`L(NLP) = 0.528`, ≈53 % resolved for free). This single
change resolves the depth paradox correctly:

- a deep chain that collapses a whole cluster of readings (**high κ, bulk**) → **high** significance →
  *propose it as a rule*;
- a deep chain of independent hops (**low κ, tail**) → **low** significance → abstain / `I_solve`.

The per-fact **fan-in** discount is the crude first approximation of `κ` (fan-in ≈ over-determination ≈
inverse marginal coverage); `κ` is the principled quantity. In MDL/Levin terms (SSL §3.2) the rule worth
learning is the one that most **compresses** the improbable-by-chance coherent chain: `surprise = ΔL =
log₂[p_H / p_naive]`. A high-κ deep chain *is* a rule-shaped compression — which is exactly the cities
move: a multi-hop chain collapsed into one learned edge that resolves a cluster.

## 6. The two-sided payoff

- **Long side — genuine inferential leaps become tractable and *obvious to record*.** A high-significance
  (high-κ, bulk) long chain is, by construction, a compression: the rule that turns it into a single edge
  maximally reduces description length. So the layer makes the good leap *legible as a rule to write*, and
  SSL guarantees the space it proposes into is **bounded** (submodular → knee), not explosive. This is the
  on-ramp to complex, cross-story reasoning beyond the current 2–3-hop ceiling.
- **Short side — the S/N resolution is SPINE-INHERENT, not statistical.** *(Corrected after real-output audit
  2026-07-14 — the earlier claim that one `κ` cleans the short side was wrong.)* Two kinds of cruft, two
  layers: **terminal dead-ends** (`→objectifie`, low downstream reach) the significance term does score ~0;
  but the loud noise — reflexive parse junk (`woman —anger→ woman`, subject IS object) and generic
  ungrounded subjects (`woman` that never corefed to Lady Macbeth) — is **structurally identical to signal at
  the chain level**, so NO chain/κ composition separates it. The fundamental meaning-vs-noise signal is
  **intrinsic to the spine**: the reflexivity / low-content floor (`_spine_noise`, the reading-side twin of
  `induction.below_learning_floor` — Winston's own S/N floor) demotes the reflexive junk; the generic-subject
  residual is an *upstream coref/grounding gap* (the spine/cassette layer), not this one. **This is the
  load-bearing principle for the work to be a learning theory and not a corpus tool: the S/N of meaning
  generation must be inherent to the spine.** Corpus statistics (`−log P_corpus(F)`, CareerForge) are a
  useful but *external, outside-in* read — never the fundamental resolution. So the delivered ranking is:
  the spine floor sinks the structural noise, and `chain_significance` orders the survivors.

**⚠ DOMAIN CAVEAT on "the generic-subject residual is an upstream grounding gap" (measured 2026-07-27).** The
prescription above is right for NARRATIVE and inverts outside it. Its example — a generic `woman` that never
corefed to Lady Macbeth — works because narrative entities ARE encyclopedic, so groundedness separates the real
agent from the generic one. On a SOFTWARE corpus the polarity flips. Measured against the live SparseWiki store
(835 MB, `relational-ai/data/sparse_wiki.db`), the real agents ground to NOTHING while the junk grounds cleanly:

    real agents   detective 3 · anthropic 1 · wesker 0 · wayfinder 0 · regenesis 0 · openai 0
    junk subjects five 3 · two 3 · most 3 · behavior 3 · score 3 · parameter 3 · slice 3 · command 3

Groundedness is *anti-correlated* with agenthood here — a substring store matches common English nouns and
misses project proper-nouns — so routing the generic-subject residual to the grounding boundary would drop the
agents and keep the fragments. `ground`'s own docstring already warns the match is deliberately LOOSE and
COMPLEMENTS rather than replaces the native floor; this is that warning with a number on it. The residual is
therefore a SPINE-DEPTH problem for such domains (cassette-gap census item 3), and a consumer's own filter is
the honest place for what the spine cannot attribute — see CareerForge's `_STRUCTURAL_FILLERS`.

### 6.1 The leaked-function-word floor + the input pre-pass (built 2026-07-18)

Toying on a genuinely noisy real pull (**Battle of Stalingrad**) made §6's "upstream grounding gap" concrete
and measurable: **21 of 46 "signal" facts (~46%) had parse-fragment subjects**, and `consolidate` forgot
**0** — because `_spine_noise` caught only reflexivity, so the σ-reverse pruning had nothing to bite. The gap
splits cleanly into two populations, and the fix is a **two-tier** one — a native structural floor + an
external grounding pre-pass — matching exactly which population is a *structural* question and which is an
*open-class* one:

- **Closed-class leaks — the NATIVE floor (built).** GSE lift occasionally prepends a conjunction / conjunctive
  adverb to the real subject head (`also city → active`, `instead breakout → dominant`, bare `also`). Such a
  "subject" **cannot denote a referent** — it is a structural defect, decidable with no world knowledge. So
  `_spine_noise` gained a **closed-class function-word head check** (`_LEAKED_FUNCTION_WORDS`, `_subject_head`):
  a fact whose subject-head token is a coordinating/subordinating conjunction or a conjunctive adverb is spine
  noise. On Stalingrad this floors exactly the 7 connective-leak facts and **`consolidate` now forgets them**
  (noise 0.15 → 0.0), while every real subject — including `soviet union`, `german army`, and crucially the
  numerals/quantifiers/months `ten`/`much`/`february` — is untouched. It is deliberately **conservative**: a
  numeral or quantifier *can* head a real subject, so it is never floored on a guess. The floor also gates
  induction (`propose_rules_endpointed`), so the engine won't write a rule like `also city ⇒ …`. Dependency-free
  — the pure-native S/N resolution stays intrinsic to the spine (§6's load-bearing principle preserved).
- **Open-class groundedness — the input PRE-PASS (built, at the boundary).** An ungrounded *open-class* subject
  (`ten`, a garbled name, a misspelling) is **not** a structural question — deciding whether it corefers to a
  real entity needs world knowledge the reasoning core is right not to carry. That work is done **before input**
  by `regenesis/grounding.py` — a boundary module the reasoning core imports nothing from — composing two
  deterministic, abstaining cleaners under the SymbolicSpellCheck law (failure confined to non-recovery, never
  destruction): **SymbolicSpellCheck** (`spell_clean`: fix genuine typos, never touch a valid word) and
  **SparseWiki** (`ground`: collapse a mention to its world referent or abstain). Exposed as tier-0 MCP entries
  `ground`/`clean` (degrade to a clean no-op when the backends are absent) and orchestrated at the agent level
  by the `regenesis-clean-input` skill. Grounding is deliberately loose (substring: `also` grounds to *The Sun
  Also Rises*), which is *why* it does **not** replace the native floor — the two are complementary signals, not
  substitutes.

The principle: **structural noise is floored natively and intrinsically; open-class groundedness is an external
pre-pass.** The reasoning core never depends on the world; the boundary is allowed to.

## 7. Where it lands as an induction controller

This is the point of contact with UNIT 3b/3c (induction). The significance weight becomes the induction
proposal prior and its stopping rule:

- **Propose** the multi-hop rule that maximizes κ-compression of a surprising chain (the cities meta-move,
  learned from real recurrence — never hand-authored).
- **Stop** when κ → 0 (the SSL **tail** = `I_solve` = the readings structure cannot resolve and must be
  taught). The bulk/tail knee is the natural, principled halting condition, not an arbitrary depth cap.

So the modeling fork ("floor vs ceiling vs discounted point") resolves to a single quantity — **`κ`** —
that simultaneously (a) fixes the depth paradox, (b) is the induction objective, and (c) carries SSL's
proved no-explosion guarantee. Significance-weighting is not a detour before induction; it *is* the
induction prior.

## 7b. The dynamic: κ re-flows as rules are learned — the Socratic loop

κ is not a static universe constant; it is a function of the rule **graph**, so **every induced rule adds an
edge and re-computes κ.** This is structural, not an extra mechanism: `coverage(rules)` / `measure_graph(rules)`
take the rule-set as input, and the pipeline's rule-set is `load_library(…) + learn_rules(facts)`
(`regenesis/reason.py::_rules_and_facts`) — so κ is *already* measured on the learned-inclusive set. The moment
a story teaches itself a rule, that rule's edge is in the graph κ is read from.

That makes the significance layer a **closed loop with induction — the Socratic loop** (Genesis IV-H; SSL "learning
= the persisted shape of surprise across sub-readings"):

1. a high-significance surprising chain → **propose a rule** that compresses it (max-κ compression);
2. add the rule → **κ re-flows** — the new edge raises the source region's coverage (a bridge between two
   previously-separate clusters is the largest κ jump), the live realization of SSL's `C(H)` amplification term;
3. the new κ **re-weights the next read** → surfaces the *next* surprising chain to compress.

A Socratic question resolving a DOF and writing a rule that then fires cold on a new character is one turn of
this cycle; the significance weight is what makes the newly-written rule immediately *consequential* — its
coverage re-flows through the whole graph, so downstream facts inherit the new bridge's significance at once.
This is the concrete mechanism of "the layer arms itself as the library grows."

> ⚠ **Read §13 with this section.** "κ re-flows" and "a bridge is the largest κ jump" are stated here as
> unqualified wins. They are wins — and they are also, exactly, why the borrowed submodular guarantee does
> **not** survive the corpus loop: a graph that re-flows is not a static ground structure, and a bridge is a
> *complementarity*, which is the definition of a diminishing-returns violation. §13 makes this precise.

## 8. The build (`regenesis/significance.py`)

Ranking-only throughout — `forward_chain` is never touched; significance is a post-pass LENS on the
finished closure, never a firing gate (nothing suppressed silently; the audit stays clean).

- **Unit 1 — derivation-depth pass** (`8c89795`): the N-hop depth of each derived fact, reconstructed by
  one backward pass over the finished closure (AND-OR shortest depth). Validated real: Macbeth/Hamlet
  `fallen` = one tragedy-genus hop below `doomed`.
- **Unit 2 — per-universe graph measurement** (`0a0ebc3`): `measure_graph → GraphMeasure(b, C,
  reconvergence, has_cycle, …)` — the floor/ceiling bases and the re-convergence that the κ upgrade turns
  into marginal coverage.
- **Unit 3 — the emitted weight** (`2494bdb`): log-space significance, the `[floor, ceiling]` bracket, the
  growing-in-N error bar (`significance_weight`, the universe-level prior).
- **The κ + path-local + spine-floor upgrade (this theory)**:
  - `coverage` / `_reachable` — κ = `|cover(v)|`, a node's downstream reach (SSL's marginal-coverage base);
  - `chain_significance` / `_shortest_ancestors` / `_fact_out_degree` — the per-fact PATH-LOCAL weight,
    `Σ log(out-degree)` over the branching a fact's chain actually navigated (localises the universe `b`,
    so `b<1` globally does not flatten a real chain rooted at a high-branching hub);
  - `_spine_noise` — the reading-side SPINE FLOOR (reflexivity + low-content), the intrinsic S/N resolution;
  - `weigh_entailments` — the delivered ranking: the spine floor sinks structural noise, `chain_significance`
    orders the survivors, nothing dropped (each fact carries a `spine_noise` flag).
- **Next (Unit 3b)**: consume this as the induction prior — max-κ compression to propose a rule, the SSL
  bulk/tail knee as the stopping rule.

Certified via the **Detective project** (kill-quality authority); the probabilistic + spine-floor units are
committed with the pytest suite green (Detective converge run alongside — single-core, ~7 min/fn — so full
convergence of the κ/path units follows the commit).

## 9. The per-read theory, in one homology

*(Part I's homology — one story's chain. The corpus layer's three-region map is §12; note that the middle column's
submodular guarantee is claimed here over a STATIC graph, which is exactly what §13 shows does not survive
promotion.)*

| Significance layer (this repo) | SSL §2.5 (the math) | HDC §8 (the mechanism) |
|---|---|---|
| improbability of an N-hop chain | conceptual entropy `H` over candidate readings | O(nᵏ) answer space |
| ceiling `Cᴺ·N!` (free branching) | naive un-amplified descent | exhaustive `485⁵` enumeration |
| measured re-convergence discount | `C(H)` structural amplification; `κ` = marginal coverage | elimination via the informational zero |
| `b < 1` = shallow closed library | flat **tail** (independent readings, PAC-limited) | silent banks = confident non-membership |
| high-κ bulk chain = worth proposing | **bulk** (correlated, exponential, one fact → a cluster) | boosted primitives on the potential field |
| self-written rule = compression | learning = persisted shape of surprise; MDL `ΔL` | guided O(k·log n) descent |
| stop when κ → 0 | the bulk/tail knee (~3 %, 28× drop) | gradient descent reaches a fixed point |

The `b < 1` diagnostic is the **starting** state — a shallow library, everything in the flat tail.
Induction, driven by this weight, moves it up the high-κ hub directions: each learned multi-hop rule raises
effective branching exactly where structure amplifies, and the layer arms itself as designed.

---

# Part II — The corpus layer: when the engine teaches itself

*Designed with Rohan, 2026-07-15. §§1–9 are built and measured; everything below is DESIGN + CONJECTURE,
marked as such. The reason to write it down precisely is that it is Lean-provable and buildable, in that
order of rigour and the reverse order of time: build first, measure §13, then prove what survived.*

## 10. What changes at N > 1

§§1–9 weigh one read. The rule set is open *within* a story (path-2 induction, `induction.learn_rules`),
but each read starts cold: `Understanding.learned` is RETURNED, never appended to the loaded library
(`project_run-context-and-fluid-rules`, the safety proof). So a story cannot teach the next one. Everything
induced dies with the read that induced it.

The corpus layer closes that: an induced law that is **confirmed** gets **promoted** to first-class (hot,
identical to an authored rule, carrying a birthday and its grounding), which changes what the *next* read —
and, via a filtered re-read, what the *previous* reads — can derive. The design (tiers, promotion/demotion,
specialize-on-oscillation, the filtered re-read to a corpus fixpoint) lives in
`project_run-context-and-fluid-rules`. **This document supplies the part that memory lacks: why the loop
terminates, how fast, what to promote first, and what quantity it is computing.**

The signals are already in the code — this is wiring, not invention (Serena-verified 2026-07-15):

| need | what exists | where |
|---|---|---|
| confirmation | `ANTICIPATED` — a DERIVED fact a STATED fact independently asserts | `understand._belief_events` |
| disconfirmation | `CONTRADICTED` — a held fact and its stated negation in one closure | same |
| precise undo | real derivation-DAG retraction (out-corrects Winston's rematch) | `retraction.recompute_retraction` |
| the version-space merge | N same-shape rules → the general rule, groundings UNIONED | `induction.strengthen_grounded` |
| cross-story recurrence | a candidate rule counted in ≥ `recur_min` DISTINCT reads = "the LEARNING signal" | `corpus_learning.analyze_corpus` |
| the second pass | reverb the derivations → re-fire → the tier-2 arc | `frame_of_frames.derive_architecture` |
| κ's base | `|cover(v)|` = forward-reachable set size | `significance.coverage` |

`analyze_corpus` is cross-story induction **v0** and already has the skeleton's shape. Its selection rule is
a raw count (`recur_min`); §11–§12 say what that count should be replaced by, and why.

## 11. The self-teaching completeness equation (the headline of the extension)

**SSL §2.5's teaching term is exogenous.** Its equation

$$\frac{dH}{dt} = -(N + C(H))$$

prices **N** external facts injected per epoch by a teacher, plus **C(H)**, the *intra-text* structural
amplification those facts propagate through the IS-A neighborhood. It is a **theory of being taught**.

**The corpus loop makes the teaching term endogenous.** A promoted law was told to the engine by no one; the
corpus wrote it. So the descent gains a third term:

$$\frac{dH}{dt} = -\big(N_{\text{ext}} + \underbrace{N_{\text{ind}}(H)}_{\text{the corpus teaches itself}} + C(H)\big)$$

where $N_{\text{ind}}(H)$ is the rate of **admissible promotions** (§14) at entropy $H$. This is not a
cosmetic addition. $N_{\text{ind}}$ and $C$ are coupled: a promoted rule is itself an *edge*, so it raises
coverage, so it feeds $C$ — which is §7b's "κ re-flows" stated as a dynamical law rather than a mechanism.
$C(H)$ is amplification *within* a text; $N_{\text{ind}}(H)$ is amplification *across* the population.

**This term is the regime SSL names but does not price.** SSL §1.4c defines three information regimes inside
the artifact — *known-knowns* (structure resolves them free), *known-unknowns* ($I_{\text{solve}}$, must be
taught), and *unknown-knowns* ("a violated expectation is itself information — the surprise signal"). But
§2.5's equation has terms for only the first two: $C(H)$ for known-knowns, $N$ for known-unknowns. The
unknown-knowns regime is priced only in the *continuous* layer (`surprise_triple_identity`) and never enters
the discrete descent. $N_{\text{ind}}(H)$ **is that missing discrete term**: a law latent in the corpus that
no single read states is precisely something the system knows without knowing it knows, and cross-story
recurrence is the mechanism that surfaces it.

*(Honest note on the identification: SSL names the third regime and grounds it in the surprise primitive;
reading "unknown-knowns" as cross-story latent structure is THIS document's move, not SSL's claim. It is
defensible — the surfacing mechanism is surprise/recurrence either way — but it is an interpretation, and
§15 lists it under ASSERTED.)*

## 12. The induction split: $I_{\text{solve}} = I_{\text{ind}} + I_{\text{ext}}$

SSL's completeness map has two regions: structure resolves $L(D)$ for free; teach the residual
$I_{\text{solve}} = H_0 - \int C\,dt$. **The extension's claim is that $I_{\text{solve}}$ is not
homogeneous.** Part of it is recoverable by the corpus reading itself as a *population* rather than as N
independent texts; only what survives that is irreducibly external:

$$I_{\text{solve}}(D) = \underbrace{I_{\text{ind}}(D)}_{\text{the corpus can teach itself}} + \underbrace{I_{\text{ext}}(D)}_{\text{must be told}}$$

with the new measurable

$$L_{\text{ind}}(D) = \frac{I_{\text{ind}}}{I_{\text{solve}}} \quad\text{— the \textbf{self-teaching fraction}.}$$

**Where the information comes from (it is not created).** $I_{\text{ind}}$ is latent in the corpus and
unreachable *per read*: story A alone does not support the law; A…N together do. It is the information
carried by **co-occurrence across the population** — real, and invisible to any single read. Winston's
`common_frame` could RECOGNIZE that Crimea and Macbeth are both tragedy-shaped; $I_{\text{ind}}$ is the
information content of the law that MAKES them so, and the corpus fixpoint is the operator that extracts it.

**The completeness map becomes three-region, and that is the completion:**

| region | quantity | who resolves it | SSL |
|---|---|---|---|
| known-knowns | $L(D)$ | structure, for free (intra-text) | §2.5, measured `L(NLP)=0.528` |
| **unknown-knowns** | $L_{\text{ind}}(D)$ | **the corpus, by induction (inter-text)** | **named §1.4c, unpriced — this doc** |
| known-unknowns | $I_{\text{ext}}(D)$ | a teacher, irreducibly | §2.5's $I_{\text{solve}}$, now the residual |

The tuple $(H_0,\ L,\ L_{\text{ind}},\ H^*,\ I_{\text{ext}})$ is the extended completeness specification.
SSL turned "have you solved this problem space?" into a number; this splits that number into *what structure
gives you*, *what the corpus can teach itself*, and *what you must actually go and find out* — which is the
difference between a theory of teaching and a theory of **learning**.

## 13. ★ THE CRUX: submodularity FAILS at bridges — and bridges are where the reasoning is

**This is the load-bearing finding of Part II, and it is negative.** It would have been comfortable to write
"coverage is submodular, therefore greedy is $(1-\tfrac1e)$-optimal, therefore the fixpoint is tractable —
QED." That argument is wrong, and the way it is wrong is the interesting part.

**The easy argument.** SSL's machine-checked results — `coverage_submodular`, `marginal_antitone`,
`greedy_coverage_bound`, `resolution_bulk_bounded` — rest on coverage over a **fixed** ground structure:
$f(S) = |\bigcup_{v\in S}\mathrm{cover}(v)|$ with $\mathrm{cover}(\cdot)$ **static**. Submodularity is then
structural (classic set-cover), not an empirical fact about GSE's graph, so one is tempted to transfer it for
free.

**Why it does not transfer.** In the corpus loop $\mathrm{cover}(\cdot)$ is **not static**: promoting a rule
*adds an edge to the graph κ is read from* (§7b — the whole point of "κ re-flows"). So the ground structure
is a function of the chosen set, and classic submodularity does not apply. Worse, it is *violated*, and
constructively:

> **The bridge counterexample.** Let cluster $A$ reach node $x$ via rule $r'$, and let cluster $B$ be
> disconnected from $A$. Let $r$ be a **bridge**: $x \to B$.
> - With $S = \varnothing$: adding $r'$ covers $x$ plus $A$'s small downstream. Marginal gain: **small**.
> - With $T = \{r\} \supseteq S$: adding $r'$ now reaches $x \to B$ — all of $B$. Marginal gain: **large**.
>
> So $f(T\cup\{r'\}) - f(T) > f(S\cup\{r'\}) - f(S)$ for $S \subseteq T$: **diminishing returns fails.**
> The gain is *super*-additive — $r$ and $r'$ are **complementary**, not redundant.

§7b already noticed the phenomenon and celebrated it — *"a bridge between two previously-separate clusters is
the largest κ jump"* — without noticing that it is exactly the property that **breaks** the guarantee the
tractability story rests on. Both things are true: bridges are the biggest wins AND the reason the easy proof
fails.

**And this is not an edge case — it is the target.** The cities move (`gain-structure ∧ navigable ⇒
computable`, firing cold on urban planning) IS a bridge: it connects two previously-separate clusters. Every
deep inference worth having is one. **The interesting cases are precisely the ones that violate
submodularity.** A theory that assumed submodularity would be a theory of the boring cases.

**Why SSL did not hit this, and why that explains the constants.** SSL measured a **dense, already-connected**
IS-A/genealogy graph over NLP-WSD — hub scores near-uniform (Gini 0.11, tightening to 0.08 at scale),
saturating overlap, nothing left to bridge because everything is already reachable. Its knee is *submodular
saturation*, and its own §2.5 correction says so. Regenesis's rule graph is the opposite regime: **sparse**,
`b ≈ 0.46–0.56 < 1`, most states terminal, clusters genuinely disconnected — so bridges exist and *dominate*.
**Two different regimes.** This is the structural reason the earlier caution holds: the *structure*
(coverage, monotonicity) transfers; the *constants* (`L=0.528`, the ~3 % knee, the 28× drop) were measured on
a dense graph and say nothing about a sparse one. They must be measured on the rule graph or not cited.

**What survives, and the shape of the real theorem.** Two properties do hold:
- **Monotonicity survives.** `_reachable` is a forward closure; adding an edge can only grow reachability,
  never shrink it. So $f$ is monotone non-decreasing under promotion. *(Nearly free in Lean.)*
- **Submodularity holds away from bridges.** *Within* a connected component, promotion adds no new
  reachability across clusters and the classic argument goes through. The violation is **localized to bridge
  events**.

So the correct object is not submodularity but **bounded curvature / bounded supermodular degree** (Feige–Izsak):
a function that is submodular except for a controlled amount of complementarity retains a degraded greedy
guarantee, with the degradation a function of the supermodular degree $d$ — here, essentially *how many
bridges*. The conjecture is therefore quantitative, not binary:

> **Conjecture (bounded-bridge greedy).** Rule-graph coverage under promotion is monotone with supermodular
> degree $d$ bounded by the number of promotions that connect previously-disjoint components. Greedy max-κ
> promotion retains an approximation guarantee degrading in $d$; when $d = 0$ (no bridges) it recovers
> $(1-\tfrac1e)$.

Golovin–Krause's **adaptive submodularity** is the other candidate frame and is *already in SSL's citation
ledger* (§8.1, active-learning row) — the loop is genuinely adaptive (promote, observe the re-read, promote
again). Whether the rule graph is adaptively submodular is an open question with the same answer-shape:
bridges are where it would fail. **Neither frame is free. This is the theory's real work, and §16 measures
$d$ before anyone proves anything about it.**

## 14. The guard is a well-definedness condition, not just safety

`project_run-context-and-fluid-rules` calls the self-confirmation guard "non-negotiable" and argues it as
hygiene: confirmation must come from the STATED spine, else the corpus "agrees with itself more confidently
each generation — a self-licking loop wearing the costume of learning."

**In this theory the guard is load-bearing on the MATH, not only on the ethics.** $N_{\text{ind}}$ and
$I_{\text{ind}}$ are only well-defined if a promotion carries real information. A rule confirmed by the
engine's own derivations reduces $H$ *by construction* while carrying **zero** information — the descent
would look fast and mean nothing, and $L_{\text{ind}} \to 1$ vacuously. **Without the guard, the extension's
central quantity is not merely unsafe; it is undefined.**

Two things then follow, and both are free:

- **The guard is already structural in the code, not a discipline to maintain.** `_belief_events` computes
  ANTICIPATED as a DERIVED fact (`closure[n:]`) whose corroboration key lies in `stated_keys` — built from
  `closure[:n]`, **the stated spine, by construction**. The engine *cannot* confirm from its own output; the
  shape forbids it. (Keep it that way: this is now a theorem-dependency, not a preference.)
- **The admissibility test is SSL §4.3's design law, already machine-checked.** The memory's guard and SSL's
  falsifiability constraint are the **same object**. SSL proves `self_confirming_cannot_certify` (a degenerate
  controller reveals nothing and cannot certify identification) and `falsifiability_pivot` (MI > 0 ⇔ the
  answer channel is non-degenerate), axiom-clean v4.28. So promotion inherits a *computable* admissibility
  test rather than a hand-held rule:

> **Admissibility.** Promote $r$ only if (i) its confirmation is **spine-sourced** (ANTICIPATED, by the
> construction above), and (ii) $\sigma_{\mathrm{sem}}(D \mid P \cup \{r\}) > 0$ — the corpus still admits
> plural lawful readings after promotion. If promotion drives $\sigma_{\mathrm{sem}} \to 0$, the loop has
> become self-confirming and the guard fires. SSL §4.4's retained-plurality budget ($\hat{R}$ must not be
> driven to 0) is the matching lower bound.

This is also what makes the loop **anti-brittle without being mushy**, which is the property this whole design
is reaching for: plurality is *lawful symmetry-breaking* (SSL §5 — countable, each zero-entropy within its
frame; RTD legalizes contradictory-but-both-correct reads), and §5.5 notes SLT has no native notion of two
correct targets at all. The fluidity is **regime multiplicity under a retained-plurality floor**, not
soft matching. Deterministic, auditable, and plural — the three at once.

## 15. Status: proved / asserted / measured, and the Lean targets

Following SSL §9.1's discipline, because the smoothness of a document is not evidence of its truth.

- **PROVED (inherited, machine-checked, axiom-clean v4.28 — cite, do not re-derive):** `coverage_submodular`,
  `marginal_antitone`, `greedy_coverage_bound`, `resolution_bulk_bounded`, `resolution_greedy_decay` — *all
  over a STATIC ground structure*; `self_confirming_cannot_certify`, `falsifiability_pivot`.
- **MEASURED (this repo, real pulls):** `b ≈ 0.46–0.56`, `C = 9–12`, `reconv ≈ 1.6`, cycles present, over the
  five Proof-Packet pulls (Unit 2, `0a0ebc3`). **Plus, 2026-07-15 (§16.1a, six real pulls):** knee at
  **0.10–0.38**, bulk banking **47–71 %** of coverage, bulk:tail **3.5–8.0×**, **15–26 components** ⇒
  **`d ≤ 14–25`**. So: there IS a bulk (the loop is not starved), and the graph is **fragmented** (the
  borrowed greedy bound is far from holding).
- **MEASURED ELSEWHERE, DO NOT TRANSFER — now CONFIRMED as a different regime, not merely suspected:**
  `L(NLP) = 0.528`, the ~3 % knee, the 28× drop are **a dense IS-A graph**. Measured against them under the
  *same* bulk criterion, this sparse rule graph knees **3–12× later** with a **3.5–8× softer** drop (§16.1a).
  Citing SSL's constants here would have been wrong by an order of magnitude in every field.
- **ASSERTED (this document's moves — the Lean targets):**
  1. `coverage_monotone_under_promotion` — adding a rule edge only grows forward-reachability. *(Structural;
     easiest; do first.)*
  2. `promotion_not_submodular` — the §13 bridge counterexample, constructively. **A negative result, and the
     honest core of Part II.** *(Constructive ⇒ very Lean-able. **The witness is now MEASURED** — §16.1a: on
     Macbeth, a real bridge raises 16 real nodes' κ, `κ(give|∅): 2 → 3`. Lean formalizes a violation the
     engine demonstrably exhibits, not a hypothetical.)*
  3. `bridge_curvature_bound` — greedy max-κ retains a guarantee degrading in the supermodular degree $d$;
     $d = 0 \Rightarrow (1-\tfrac1e)$. *(The real theorem. Feige–Izsak, or Golovin–Krause adaptive.)*
  4. `corpus_fixpoint_terminates` — under monotone coverage + finite rule space + admissibility, the
     promotion loop reaches $\kappa \to 0$. *(Supplies the argument `project_run-context-and-fluid-rules`
     lacks: its finite-guard-lattice argument covers one rule's specialization chain, not the corpus loop.)*
  5. `ind_split_welldefined` — $I_{\text{solve}} = I_{\text{ind}} + I_{\text{ext}}$, $I_{\text{ind}} \ge 0$,
     **given** spine-sourced confirmation.
  6. `self_confirm_inflates_Lind` — without the guard, $L_{\text{ind}} \to 1$ vacuously. *(Ties §14's
     well-definedness claim to `self_confirming_cannot_certify`.)*
  7. The §11 identification (unknown-knowns ≡ cross-story latent structure) — an **interpretation**, argued,
     not proved. It is how the term is read, not what the term does; the equation stands without it.
- **THE HONEST RISK — PARTLY RETIRED 2026-07-15, and worth recording as a case of the discipline working.**
  The risk was: `b < 1` says the library is shallow-branching *now* (§3: "there are no deeply significant
  multi-hop readings here *because the library cannot yet produce them*"), §4's inversion is a **bootstrap**,
  and §6 already located the loud noise **upstream** ("an upstream coref/grounding gap (the spine/cassette
  layer), not this one") — the project's oldest lesson being *the spine is the bottleneck, not the reasoning
  layer*. So this whole layer might be correct and **not yet binding**.
  **§16.1a settled the graph half of that empirically: there IS a bulk (47–71 % of coverage), so the corpus
  loop is not starved at the graph level.** What the measurement did NOT retire: whether the *spine* feeds
  that graph enough real chains to matter. `b < 1` still holds; the bulk exists but is shallow. So the risk
  narrows from "is there anything here at all?" to "does the spine reach it?" — which is measured by running
  the loop, not by measuring the graph again.

## 16. The build — learn the theory by building it

Ordered so that **the cheapest step is the one that can falsify the most**. Compute-not-impose throughout:
every constant is read off the real graph, never asserted.

1. **§16.1 — MARGINAL κ + the measurement — ✅ BUILT AND MEASURED 2026-07-15 (`significance.py`:
   `marginal_coverage` / `_components` / `is_bridge` / `coverage_delta` / `greedy_coverage` /
   `measure_coverage` → `CoverageMeasure`; 20 tests, `tests/test_significance_marginal_native.py`).** See
   §16.1a for the result. The gate says **GO, with §13 promoted from conjecture to measured fact.**
2. **§16.2 — the promotion ledger (κ-selection) — ✅ BUILT AND TESTED 2026-07-17 (`promotion_ledger.py`:
   `promotion_delta` / `marginal_kappa` / `rank_candidates`; `LedgerEntry` / `accumulate` / `rank_ledger` /
   `build_ledger`; `tests/test_promotion_ledger_native.py`).** Promotion still OFF. Selection by
   **max-marginal-κ**, replacing `corpus_learning.analyze_corpus`'s raw `recur_min` count — the single point of
   contact between the memory's design and this theory. `promotion_delta` is the multi-edge generalization of
   §16.1's `coverage_delta` (a candidate adds one edge per antecedent, exactly as `_build_graph` reads a rule);
   `build_ledger` runs a real corpus (the Macbeth+Hamlet pulls) to a κ-ranked ledger; the version-space merge
   (`strengthen_grounded`) carries per-read grounding through its opaque payload, so cross-read recurrence
   survives the merge.
3. **§16.3 — admissibility (§14) — ✅ BUILT AND TESTED 2026-07-17 (`promotion_ledger.py`: `is_spine_confirmed` /
   `retains_plurality` / `admissible`; `significance.propose_rules_endpointed`).** (i) spine-sourced confirmation
   keys `understand._corroboration_key` on the chunk's ENDPOINT derived fact — exposed by
   `propose_rules_endpointed`, a behaviour-preserving base that `propose_rules_grounded` now views — so a
   candidate can only be confirmed by the STATED spine, never the engine's own derivations, the §14 guard made
   structural. (ii) $\sigma_{\mathrm{sem}} > 0$ reuses `matcher.is_falsifiable` (retained plurality = §4.4's
   budget). The gate is COMPUTED and consulted by nothing — promotion stays OFF.
4. **§16.4 — the filtered re-read (the SOUND filter) — ✅ BUILT AND TESTED 2026-07-17 (`promotion_ledger.py`:
   `can_change` / `reads_to_reread`); the fixpoint LOOP itself is deferred (it needs promotion ON).** ⚠ **Filter
   on each story's cached OLD CLOSURE, never its stated features.** The stated-features filter
   (`collect_features(contracts)`) is *unsound*: a promoted rule whose antecedent is satisfied by a DERIVED fact
   (`x fallen ⇒ mourned` on a story that only states `kill`) would be skipped, and the "fixpoint" would not be
   one — losing exactly the order-independence it exists to restore. Old-closure filtering **is** sound: if $r$'s
   antecedent keys do not intersect the old closure, $r$ cannot fire, so the closure is provably unchanged — and
   the soundness witness is now pinned as a test (old-closure retains the derived-`fallen` read; stated-features
   drops it). A per-story feature set used only for **scheduling** is not tier-3 state leaking into tier-1.
5. **§16.5 — $L_{\text{ind}}$ — ✅ BUILT AND TESTED 2026-07-17 (`promotion_ledger.py`: `self_teaching_fraction`),
   ⚠ COVERAGE ANALOG, not the entropy quantity.** SSL's completeness machinery ($H_0$, $L(D)$, $I_{\text{solve}}$
   in bits) is not wired in this repo, and §12's $I_{\text{ind}}/I_{\text{solve}}$ is CONJECTURE — so this
   computes $L_{\text{ind}}$'s coverage analog: $\Sigma\kappa$ over spine-confirmed (admissible) entries over
   $\Sigma\kappa$ over all induced candidates — the fraction of the coverage the corpus's induced laws would add
   that it can *legitimately self-teach* (the rest is $I_{\text{ext}}$). The entropy-bit $L_{\text{ind}}$ remains
   a later target, gated on wiring the SSL H-series here.
6. **§16.6 — oscillation DETECTION *and* the SPECIALIZE-not-ban RESPONSE — ✅ BUILT AND TESTED 2026-07-17
   (`promotion_ledger.py`: `is_spine_contradicted` / `is_oscillating` / `oscillating_candidates` +
   `impute_guard` / `specialize_oscillations`, wired into `corpus_fixpoint` and the `promote` op).** A candidate
   spine-confirmed in some reads and spine-CONTRADICTED (`matcher.retractions`, the §7.2 belief-revision surprise)
   in others OSCILLATES — the over-generalization signature. The RESPONSE is computed, not a tombstone: group the
   corpus's candidate families by strengthen's own `_canon` key (keyed to the varying slot's filler), and for each
   oscillating family `impute_guard` the Platonic type separating the CONFIRMING fillers from the CONTRADICTING
   ones (`induction._shared_type`) — if it discriminates (no contradicting filler shares it), SPECIALIZE the rule
   to that guard (`_variabilise_slot`, the same rewrite strengthen uses); if not, the oscillation IS the finding,
   logged with the exact fillers. Demonstrated: `?killer kill ?victim ⇒ fallen`, confirmed on royals and
   contradicted on a lawful-killing soldier, narrows to `?victim:royalty`. Termination is free (each guard is
   strictly more specific, descending the finite `type_thread` lattice). Cross-story `frame_of_frames` RECOGNITION
   is now WIRED (`cross_story_frame` → `corpus_fixpoint` + the `promote` op, and `derive_architecture` itself is
   now NATIVE — no `genesis_access`/JVM): pool the corpus's derivations, reverb into one meta-narrative, understand
   it — the shape the population shares ("Crimea and Macbeth are both tragedy-shaped"). It RECOGNIZES, and promotes
   NOTHING. Cross-story laws ARE now promotable, but as a TUNABLE self-confirmation risk rather than a prohibition
   (`promote_derived` knob): a law induced from the meta-read's DERIVED spine is promoted FLAGGED
   `confirmation="derived"` (vs `"spine"`), and made freely DEMOTABLE by the same network that guards everything
   else — `_demotion_keys` pulls any promoted rule whose consequent is CONTRADICTED (`matcher.retractions`) or
   CENSORED (a `cannot` clause), spine or derived alike (`n_demoted` counts the pulls). So self-confirmation is a
   knob with a safety net (promote-but-let-the-world/censor-veto), not a self-licking loop. On clean data the
   derived path is also empty (the meta-spine co-asserts little — the same bottleneck one level up); the mechanics
   (demotion signal, flag, knob) are pinned by test, a positive firing awaits the C1-knob authored corpus.

**Build status (2026-07-17).** §16.2–§16.6 are implemented and vibe-tested (`tests/test_promotion_ledger_native.py`,
25 tests, every function measured **promotion-OFF**): the whole selection layer is a ranking-and-gating LENS over
a candidate ledger. **§16.7 then switches promotion ON** (`corpus_fixpoint`, the `promote` op), gated by the computed
§16.3 admissibility — order-independent, terminating, safe, and conservative-empty on clean data by construction.
What remains: Detective mutation-certification of `promotion_ledger.py` (a new file, so a one-time baseline trace);
§16.6's cross-story promotable-law INDUCTION (its `frame_of_frames` RECOGNITION is now wired native, and the
guard-imputation SPECIALIZATION is built); the C1-knob authored demonstration of a positive promotion; and the
§15 Lean targets. Then prove §15's targets in Lean, in the order
1 → 2 → 4 → 3, against a graph whose behaviour is already known. **Build, measure, then prove what survived** —
the same order that produced every honest result in §§1–9.

## 16.1a — THE MEASUREMENT (2026-07-15): §13 is not a conjecture, it is the regime

`measure_coverage` over the SELECTED library of each of the six real captured pulls
(`tests/fixtures/gse_pull_*.jsonl` — real pulls, never hand-authored). Every number read off the graph.

| story | knee_at | bulk_cov | bulk:tail | components | **d ≤** | largest comp |
|---|---|---|---|---|---|---|
| dreyfus | 0.100 | 0.47 | 8.0× | 16 | 15 | 35/79 |
| crimean_war | 0.267 | 0.60 | 4.1× | 21 | 20 | 53/117 |
| esther | 0.286 | 0.65 | 4.6× | 25 | 24 | 82/153 |
| macbeth | 0.286 | 0.71 | 6.0× | 15 | 14 | 63/112 |
| hamlet | 0.333 | 0.68 | 4.2× | 19 | 18 | 59/109 |
| stalingrad | 0.378 | 0.68 | 3.5× | 26 | 25 | 54/151 |
| **SSL's dense IS-A graph** | **~0.03** | **~0.91** | **~28×** | **(connected)** | **0** | — |

**Three findings, all consistent across six independent pulls:**

1. **✅ There IS a bulk — the loop is not starved.** The bulk banks **47–71 %** of all reachable coverage. So
   `b < 1` does NOT mean "everything is terminal and there is nothing to amplify" — the fear named in §15's
   honest-risk block. There is real structure for the corpus loop to work on. **The gate opens.**
2. **✅ §13's constants-do-not-transfer claim is CONFIRMED, quantitatively.** The knee lands at
   **0.10–0.38** of the curriculum against SSL's **~0.03** (3–12× later), and the bulk→tail drop is
   **3.5–8.0×** against SSL's **~28×** (3.5–8× softer). Same criterion (SSL's own ≥2 bulk bar), two graphs,
   *different regimes*. Had this document cited SSL's 3 % / 28 % / `L=0.528` as predictions for the rule
   graph — the comfortable move — every one would have been wrong by an order of magnitude.
3. **★ THE FINDING: the rule graph is FRAGMENTED, so the borrowed guarantee is far from holding.**
   **15–26 weakly-connected components**, with the largest holding only **~45–55 %** of nodes. Hence
   **`d ≤ 14–25`** — a *weak* bound. The borrowed $(1-\tfrac1e)$ needs `d = 0` (one component). It is not
   close. **§13's bounded-curvature theorem is the load-bearing work, not a formality**, and
   `promotion_not_submodular` (§15 target 2) is a statement about this engine's actual graph.

**The witness fires on real data.** On Macbeth, promoting the bridge `aid → become:ascendant` (joining the two
largest real components) **raises 16 other nodes' coverage** — e.g. `κ(give | ∅)` goes **2 → 3**. Submodularity
requires marginal value to be *antitone*; a promotion that RAISES another node's marginal is the violation,
constructively, on a real captured pull rather than a toy. That is the §13 counterexample instantiated, and it
is what `promotion_not_submodular` must formalize.

**What this changes.** The corpus loop is worth building (finding 1), but it **cannot** be built on the
borrowed proof (findings 2–3). Selection by max-marginal-κ is still the right operator — greedy is the natural
descent and it is what `analyze_corpus`'s `recur_min` count should be replaced by — but its guarantee here is
whatever the bounded-curvature theorem gives at `d ≈ 15–25`, not $(1-\tfrac1e)$. **Do not ship the promotion
ledger citing the greedy bound.** Measure `d` again after the library grows: `max_bridges` is now a one-call
read, and if induction connects the graph, `d` falls and the guarantee strengthens on its own — which is
itself a testable prediction of §11's coupling between $N_{\text{ind}}$ and $C$.

## 16.7 Promotion ON — the corpus fixpoint, and why it stays conservative

*Built 2026-07-17 (`promotion_ledger.corpus_fixpoint`; exposed as the `promote` compute-layer op).* §§16.2–16.6
are the ledger with promotion OFF — it ranks and gates, mutating nothing. §16.7 flips it ON: the admissible
candidates are actually PROMOTED, and the corpus is re-read under the expanded ruleset to a fixpoint. This is the
culmination the whole promotion-OFF discipline was built to make trustworthy, and it is deliberately hard to make
fire.

**The loop.** Read the corpus → rank candidates by κ → promote every ADMISSIBLE one → re-read the corpus with the
promoted rules injected → repeat until no new admissible candidate appears (the κ→0 corpus fixpoint). Three
guarantees, structural and tested:
- **Order-independence** — at the fixpoint every source has been read under the FINAL promoted ruleset, so the
  promoted set does not depend on read order (order-variance was only ever the price of stopping early).
- **Termination** — rules are only ever ADDED (monotone), each promoted at most once (form-key dedup), the
  chunkable rule space is finite → the loop empties in bounded rounds. §15's target 4 (`corpus_fixpoint_terminates`)
  is now real code carrying exactly this monotone argument.
- **Safety** — promoted rules enter each read as a PARAMETER to `forward_chain`, never mutating `load_library`'s
  output (the functional safety proof); the admissibility gate is the ONLY world→invariant path; confirmation is
  spine-sourced by construction.

**The gate is computed, not thresholded (§16.3 applied).** A candidate is promoted iff, all MEASURED: (i)
spine-CONFIRMED (`is_spine_confirmed`), (ii) RETAINS PLURALITY (`retains_plurality`, $\sigma_{\mathrm{sem}}>0$),
and (iii) $\kappa > 0$ — it adds real coverage. (iii) is the §7 PRINCIPLED STOP: $\kappa\to0$ is the SSL tail
($I_{\text{solve}}$, what must be TAUGHT), so a rule that recurs but re-derives only already-reachable facts is
provably not self-promotable. No number is picked — confirmed comes off the spine, plurality from `is_falsifiable`,
$\kappa$ from coverage.

**And it stays conservative — the honest result, in running code.** On the clean captured pulls the fixpoint
terminates at generation 0 with an EMPTY promotion, for two computable reasons, both the design working:
1. **Confirmation is rare** — clean narrative co-asserts nothing, so the stated spine never corroborates a derived
   endpoint. This is §15's honest-risk block enacted: the SPINE, not the reasoning layer, is the bottleneck.
2. **A chunked candidate is $\kappa=0$ against a graph that already contains its chain** — a compression re-derives
   already-reachable facts, so $\kappa>0$ requires the candidate to BRIDGE clusters disconnected in the target
   graph: the genuine cross-story case (a rule strengthened from story A firing in story B, which lacks that
   specific chain).

So the loop PROVABLY refuses to promote anything that is not a confirmed, coverage-adding, plurality-preserving
recurrence — the conservatism *is* the safety property. A positive promotion requires a corpus authored to satisfy
both conditions (a recurring chain whose endpoint is independently stated, structured so the strengthened rule
bridges) — the C1-knob demonstration, still to run. That the loop is correct-and-empty on clean data, rather than
eager, is the whole point.

---

# Part III — Consolidation: significance run in reverse (the legibility side)

*Designed with Rohan 2026-07-17. Parts I–II GENERATE meaning — they add derivations and, in the corpus loop,
promote rules: **σ-accumulation**. Part III is the same invariant run backwards — given the accumulated
structure, PRUNE it to raise the signal-to-noise of what remains, so meaning becomes more **legible**. This is
not a second problem; it is the other side of the one problem. Two of its theorems are already machine-checked
(inherited from the Specification-Complexity paper and transported); the thermodynamic version is CONJECTURE,
marked as such.*

## 17. Safe forgetting = σ-preserving reduction

The engine accumulates drift as it reads: reflexive parse junk (`woman —anger→ woman`), ungrounded generic
subjects, terminal dead-ends, and — across the corpus loop — over-general or oscillating induced rules (§16.6).
§§1–16 weigh, rank, and promote; none of them FORGET. The question Part III answers is when forgetting is SAFE —
when a piece of accumulated structure can be dropped with a *proof* that no meaning was lost.

The Specification-Complexity paper supplies the answer, and it is not a metaphor. σ is invariant under any
transformation that preserves the mutation structure (**representation independence**, SC Thm 2.3,
machine-checked): the whole space of structures with the same kill-profile is one you may move within freely, so
reducing to the *simplest member* of that space loses nothing. And a constraint is REDUNDANT iff it contributes
zero information gain — it distinguishes no alternative the rest already distinguish (**redundancy
characterization**, SC Thm 3.12, machine-checked). Transport the nouns exactly as SSL does (program → a text's
meaning; mutant → a candidate reading; killing test → the derivation that fixes a reading): **a spine edit is
SAFE to forget iff it preserves the significance-weighted closure** — iff re-deriving after the prune leaves the
σ_sem-witness (the high-κ, spine-clean survivors) unchanged. What banks zero significance-weighted coverage is,
by Thm 3.12 transported, exactly what can be forgotten *with proof*.

This is not a new capability — it is one the substrate already performs on CODE. Detective's `decompose --apply`
throws away a tangled implementation and keeps whatever preserves the mutant-kill witness, applying the refactor
only when the preservation is PROVEN behaviour-identical. Consolidation is that same operator run OFFLINE over
accumulated MEANING, and its parts already exist: `retraction.recompute_retraction` is the precise
derivation-DAG undo (one prune, exact re-derivation); the significance layer (`κ` / `chain_significance` /
`_spine_noise`) is the invariant; §14 admissibility is the well-definedness guard on what may be touched. §6's
finding that the S/N resolution is SPINE-INHERENT — structural, not corpus statistics — is what makes this
legible-by-construction: one may PROVABLY forget what the spine floor already marks as noise, because it banks no
significance-weighted coverage.

## 17.1 Wake and sleep are the two directions of the σ-dynamics

SC §3 is the FORWARD trajectory: greedy accumulation of constraints, with the bulk→tail phase transition
(statistical → exact learning, SC Thm 3.4). Read in reverse, it is the shape of consolidation:

- **Waking** (active reading) is the forward greedy trajectory — add derivations, accumulate the BULK:
  correlated, redundant, drift-laden coverage.
- **Sleep** is redundancy-elimination back to the σ-minimal witness — strip the bulk that Thm 3.12 certifies as
  zero-information, keep the independent TAIL, where the meaning-bearing degrees of freedom live.

The neuroscience prior this makes rigorous is Crick & Mitchison's **reverse-learning** theory of dreams (1983):
dreams prune spurious/parasitic attractors. The transported theorems turn their conjecture into a definition — a
spurious memory *is* a zero-κ derivation, and reverse-learning *is* greedy σ-reduction under a preserved witness.
It is also the cleanest bridge to the György et al. (2025) thesis Part I invokes: forgetting the statistical bulk
to keep the exact tail is precisely the statistical→exact transition (SC Thm 3.4) enacted offline — consolidation
is where an approximate, drift-heavy read is compressed to its exactly-identifying core.

## 17.2 Status: proved / transported / conjectured, and the Lean targets

- **PROVED (inherited, machine-checked — cite, do not re-derive):** representation independence (SC Thm 2.3);
  redundancy = zero information gain (SC Thm 3.12); greedy redundancy ratio zero.
- **ASSERTED (this part's transport — the Lean targets, provable on the Wayfinder/Aristotle pipeline):**
  1. `safe_forget_preserves_sigma_sem` — a spine edit that changes no significance-weighted survivor preserves
     the read's σ_sem-witness (the transport of 2.3/3.12 to the meaning closure; the honest core of Part III).
  2. `consolidation_terminates` — repeated safe-forgetting descends a finite, monotone structure (the closure
     only shrinks, only zero-κ elements are removed), so it reaches a fixpoint: the σ-minimal legible read.
- **CONJECTURE (needs the SSL H-series wired here — the same gap as §16.5's `L_ind`):** that consolidation
  MINIMIZES a specification FREE ENERGY (SC Thm 3.11 — greedy specification is variational inference), i.e.
  "sleep as inference." Promising, at the tier of §11–§13, not built.

**In one line.** Parts I–II make meaning; Part III makes it LEGIBLE — the same σ, run in reverse, forgetting
exactly what a machine-checked theorem certifies carries none.

---

## Provenance

**Part I (§§1–9)** — design locked with Rohan across 2026-07-14, on the closed-set/open-set inversion he
identified: the `b < 1` reading is closed-set-only, and induction turns significance into the pressure toward
long, self-written chains. Sources: the SSL paper skeleton §2.5 / §3.2 (the completeness equation, `κ`, the
machine-checked submodular/antitone/greedy/knee results, `L(NLP)=0.528`), the HDC Holographic Answer Space §8
(elimination via the informational zero, O(nᵏ)→O(k·log n)), and the MentalAtlas cities move (the target shape
of a learned, composed, multi-hop rule).

**Part II (§§10–16)** — designed with Rohan 2026-07-15, as the corpus-level completion: Rohan's read was that
the fluid-rules loop chains the SSL paper and the significance work into one theory. It does, and writing it
out produced three things that were not in either source:
(a) **§11/§12 — the completion.** SSL §1.4c names three information regimes but §2.5's equation prices two;
the self-teaching term $N_{\text{ind}}(H)$ and the split $I_{\text{solve}} = I_{\text{ind}} + I_{\text{ext}}$
supply the third, turning a theory of *being taught* into a theory of *learning*.
(b) **§13 — the crux, and it is negative.** The submodular guarantee everyone (including §7b) assumes does
**not** transfer: promotion mutates the graph κ is read from, and bridge rules are *complementary*, breaking
diminishing returns — constructively. The interesting inferences are exactly the violations, so the real
theorem is a bounded-curvature one. This also explains why SSL's constants (dense IS-A graph) must not be
cited for this sparse rule graph.
(c) **§14 — the guard is mathematical, not only ethical.** Without spine-sourced confirmation
$I_{\text{ind}}$ is *undefined*, not merely unsafe; and the guard turns out to be already structural in
`_belief_events` and already machine-checked as SSL §4.3's design law.
Part II also carries the corpus-fixpoint termination argument that
`project_run-context-and-fluid-rules` lacks (§15 target 4), and the **old-closure re-read filter** correction
(§16.4) — its stated-features filter is unsound and would silently cost the order-independence the fixpoint
exists to provide. Wiring in §10 Serena-verified against the code on 2026-07-15.

**Status honesty.** Part I is built and measured. Part II is DESIGN + CONJECTURE: nothing in §§11–14 is proved,
§15 is the Lean ledger, and §16.1 is the one unit that can falsify the rest cheaply. The named risk stands:
this layer may be correct and not yet binding, because the spine — not the reasoning layer — has been the
bottleneck every previous time.

Full reconstruction-complete spec + open items: the `project_significance-weighting` memory; the corpus loop's
tiers/ledger/specialization design: `project_run-context-and-fluid-rules`. Companion: `docs/ARCHITECTURE.md`
(the running engine), `REGENESIS.md` (the port story).
