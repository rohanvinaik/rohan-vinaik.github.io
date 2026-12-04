---
title: "Formalization Build-Out: Toward a Formal Theory of Semantic Specification Learning"
subtitle: "The research agenda that turns the understanding-as-DOF-resolution thesis into equations and proofs"
author: Rohan Vinaik
date: 2026-07-03
status: research-agenda
part: 02
series: Semantic Specification Learning
depends_on:
  - 00_CONCEPTUAL_FRAMING.md
  - 01_PAPER_SKELETON.md
grounding_priors:
  - thesis_vision.md (Specification Complexity σ/σ, Five-Field Identification, COEC)
  - PAPER_SKELETON.md (σ = teaching dimension; T5.17, T6.8, T7.8, T6.15)
  - Genesis_vision.md (IV-F belief revision, IV-G induction/m2, IV-H Socratic learning)
  - NARRATIVE_MEANING.md (H2 generate/resolve, H3 orthogonal-wrongs, H4 recover-vs-import)
voice: measured; credit classical AI; no grandiose self-claims
---

# Formalization Build-Out


> *Understanding is the resolution of conceptual degrees of freedom under constraint;
> a text has a set of valid zero-entropy resolutions, each pinned by a constraint frame;
> surprise is the divergence between the naive and the context-constrained resolution;
> and the persisted shape of surprise across sub-readings is learning* —

into a theory with named quantities, borrowed theorems, and proved boundaries. Nothing
here is invented from scratch. The contribution is an **interpretation** (point classical
symbolic AI at meaning), a **substrate** (GSE enumerates the neighborhood, Genesis resolves
it deterministically), and a **homology already half-proved in the author's own corpus**
(Specification Complexity σ/σ equals the teaching dimension of a concept class). This
build-out enumerates exactly what remains to be written so that the equals sign carries
weight rather than rhetoric.

The document has five parts, matching the five things a reviewer will ask for:

1. **Prior work to reinterpret** — a table of each tradition, the specific result to port,
   and how the port reads it.
2. **A proper definition of "Socratic learning"** — the one term that is currently a Genesis
   feature name rather than a formal object.
3. **Equation entry points** — the concrete quantities to define and the equations that
   define them.
4. **Positioning** — a crisp placement against exact learning, PAC, active inference, and MDL.
5. **Open problems** — the load-bearing gaps, and an honest accounting of what the ~127 σ
   theorems already give for free versus what is genuinely new.

A methodological note on voice, kept throughout: the classical-symbolic tradition (Winston,
Minsky, Mitchell, Schank) produced an essentially **complete** theory of concept learning as
constrained search. It was not falsified; it was *starved* of a substrate that could turn
arbitrary meaning into typed relational descriptions. We are not proposing a new learning
theory. We are giving a proven one a fuel line and a target.

---

## 1. Prior Work to Reinterpret

The homology the whole theory rests on is a single equals sign, already stated in the
author's files (T5.17, T6.8; PAPER_SKELETON §3.4):

> **σ / σ(P) = the teaching dimension of the mutation-induced concept class.**

Read left to right it is a claim about *program identity*; the build-out is the claim that
you can translate the nouns to *a text's meaning* and nothing in the machinery breaks:

| program identity | → | a text's meaning |
| surviving mutant (unconstrained behavioral DOF) | → | a candidate reading the naive read leaves open |
| a test (constraint that kills a mutant) | → | the meta-narrative context that fixes a reading |
| σ = min constraints to zero entropy | → | semantic teaching dimension σ_sem |
| the surviving mutant = signal of the unconstrained | → | surprise (naive ≠ contextual) = signal of a resolved DOF |

The job of §1 is to show that this translation is not a lone analogy but the intersection
point of **six** independent traditions, each of which contributes a specific, citable
result. The table below is the spine of the paper's cross-tradition mapping (modeled on the
Five-Field Identification's method: show that one quantity is independently named in many
literatures).

### 1.1 The reinterpretation table

| Tradition | Specific result to port | How it reinterprets (the port) | Primary citations |
|---|---|---|---|
| **Statistical / computational learning (PAC, VC, Rademacher)** | Sample-complexity `m ≈ (1/ε)(d log(1/ε) + log(1/δ))`; VC dimension `d` as shatter capacity; the **approximation/estimation error split**; agnostic realizability gap `g(H) = inf_{h∈H} err(h)`; No-Free-Lunch | The **statistical pole** is the *bottom-up* direction: how a rule induced from residual surprise generalizes; `m` = how many surprising sub-reads before an induced meta-narrative rule earns confidence. The **error split** *is* the theory's two kinds of surprise: approximation error = a DOF the *frame* cannot resolve (change the symmetry-breaking, H4 recover-vs-import); estimation error = a DOF resolvable *within* the frame with more sub-reads. NFL = the theorem that a meta-narrative (inductive bias) is **necessary, not optional**. Rademacher complexity = the *retained-plurality budget* a controller must not drive to zero. | Valiant 1984; Vapnik-Chervonenkis 1971; Blumer et al. 1989; Haussler 1992; Kearns-Schapire-Sellie 1994; Bartlett-Mendelson 2002; Wolpert 1996; Shalev-Shwartz & Ben-David 2014 |
| **Exact learning / query complexity / teaching dimension** | `TD(c,C)` = min teaching set uniquely identifying `c`; `TD(C)=max_c TD(c)`; **Recursive Teaching Dimension** (RTD); Angluin membership/equivalence queries; L*; approximate-fingerprint query lower bounds | This is the **load-bearing** tradition — the *top-down* resolution of a single text. A version space = surviving candidate readings; a teaching example = a context-constraint; `TD` = "min constraints to a unique identity = zero entropy" = **σ_sem** with no metaphor, because σ *is* a teaching dimension (T5.17/T6.8). **RTD's non-clashing recursive ordering is the formal form of H3**: contradictory-but-valid readings (Stalingrad) each get a zero-entropy teaching set within their own residual class. TD⊄VC incomparability = the formal warning behind the controller falsifiability guard. | Goldman-Kearns 1995; Angluin 1987, 1988; Zilles-Lange-Holte-Zinkevich 2011; Doliwa-Fan-Simon-Zilles 2014; Chen-Cheng-Tang 2016; Hu-Wu-Li-Wang 2017 |
| **Active learning / optimal experiment design / EIG** | Lindley EIG and the **outcome-specific** realized information `I(π,y)=H(π)−H(π|y)`; BALD mutual-information decomposition; Query-by-Committee; Howard's Value-of-Information; **active-learning label complexity bounded by extended teaching dimension** (Hanneke) | Each meta-narrative *context* is an experiment. "Which context most resolves a meaning" = `argmax_c EIG(c)`. **Surprise is Lindley's outcome-specific realized information** — an identity, not a metaphor. BALD's residual term localizes negative learning (frames each confident, collectively disagreeing). **Howard's VoI is the falsifiability guard**: a self-confirming controller frame has value ZERO and EIG ZERO *by construction* — the design law is theorem, not stipulation. Hanneke bounds σ_sem's query complexity by the *same* teaching-dimension the homology equates to σ. | Lindley 1956; Chaloner-Verdinelli 1995; MacKay 1992; Houlsby et al. 2011; Seung-Opper-Sompolinsky 1992; Howard 1966; Hanneke 2007; Golovin-Krause 2011 |
| **MDL / two-part codes / Kolmogorov / AIT** | Two-part code `L(H)+L(D|H)`; Levin coding theorem `−log m(x)=K(x)+O(1)`; **Kolmogorov structure function** `h_x(α)` and the algorithmic minimal sufficient statistic α*; NML/Shtarkov parametric complexity `COMP(M)`; **Blum axioms** (σ is a Blum measure, K is NOT) | The two-part code *is* the DOF machine: `L(H)` = meta-narrative frame, `L(D|H)` = residual = unexplained surprise. **Surprise = code-length delta** `ΔL = L_naive(x) − L_H(x|H) = log₂[p_H(x)/p_naive(x)]` — pointwise mutual information between reading and frame. α* (structure function) is the *external* homolog of σ. The **Blum-vs-AIT boundary is load-bearing**: σ is a computable, resource-counting measure over *tests*; K is a non-computable property of an *output* — which is exactly *why* a computable σ_sem is well-posed where ideal MDL only approximates. Degenerate controller = MDL overfit (`L(D|H)→0` by inflating `L(H)`); the bulk-vs-tail phase transition is the recover-vs-import boundary. | Rissanen 1978; Solomonoff 1964; Kolmogorov 1965; Grünwald 2007; Blum 1967; Vitányi-Li 2000; Wallace-Boulton 1968; Vereshchagin-Vitányi 2004 |
| **Bayesian surprise / free energy / predictive coding / active inference / compression progress** | Itti-Baldi `S = D_KL(posterior‖prior)`; Friston surprisal `−log p(o|m)` and variational free energy `F = complexity − accuracy`; predictive-coding residual error units; expected free energy **epistemic value**; Schmidhuber **compression progress** (first derivative of predictor performance) | The **continuous instantiation** of the surprise channel, with directions pinned: `S_sem = D_KL(P_context ‖ P_naive) = D_KL(posterior ‖ prior)` over the GSE-enumerated neighborhood. COEC's energy functional over conceptual entropy **is** variational free energy; the σ-trajectory is F-descent; SC=1 is the `F = surprisal` fixed point. Predictive-coding residual = "the mutant you didn't know was alive." Epistemic value scores which frame maximally resolves a DOF and yields **zero for a degenerate confirming controller**. **Schmidhuber closes the learning loop**: learning is the *derivative* of the surprise stream (the persisted shape), not surprise itself. HONEST BOUNDARY: this layer is continuous and does NOT natively enumerate a countable set of lawful symmetry-breakings — that discrete content is exactly what GSE + σ contribute. | Itti-Baldi 2009; Friston 2010; Rao-Ballard 1999; Friston et al. 2015; Schmidhuber 2010 |
| **Classical symbolic AI (Winston/Mitchell/EBL/ILP/Minsky/Schank)** | Version-space candidate-elimination (S/G boundaries → singleton); Winston **near-miss** (minimal informative negative); Minsky **K-lines/frames** (priors) and **censors** (defeasible exception without retraction); Schank **script/expectation-violation**; ILP inverse entailment (first-order/relational readings); Winston **Genesis** / Strong Story Hypothesis | This is the algebra the theory *ports*, with one noun-swap. A version space = the candidate-reading neighborhood; candidate elimination = context killing a reading; collapse to a singleton = zero conceptual entropy = SC=1. **Near-miss = negative learning at the residual** (the minimal negative kills a hypothesis you didn't know was alive). **K-lines/frames = the top-down controller** (sets each sub-frame's priors); **censor = the falsifiability-preserving move** (categorical→defeasible without suppressing plurality). Script/expectation-violation = the surprise primitive avant la lettre; MOP reorganization = the persisted shape = learning. ILP supplies the first-order expressiveness meaning-forms require. "Complete but starved." | Winston 1970, 2011; Mitchell 1982; Mitchell-Keller-Kedar-Cabelli 1986; Muggleton 1991, 1995; Minsky 1974, 1980, 1986; Schank-Abelson 1977; Schank 1982 |

### 1.2 The author's own corpus (cited as priors, not re-derived)

The seventh row is the author's proved corpus, which supplies the anchors the other six ports
attach to. These are **not** to be re-derived in the paper; they are cited by file and section:

- **σ** — a Blum complexity measure; `σ_μ(P) = min |T|` s.t. `SC=1` under mutation policy
  μ (PAPER_SKELETON §2.2). The **Five-Field Identification** (thesis_vision): σ independently
  equals teaching dimension / query complexity of identity testing / local testability /
  certificate size / SpecP membership.
- **Zero-entropy primitive** — `H_i = log₂|survivors|`, monotone to 0; SC=1 = zero entropy =
  full certainty of identity (T7.8, PAPER_SKELETON §3.4).
- **Regime = symmetry-breaking** — the invariance group `G_μ` of the mutation operator
  determines the computational regime (T6.15, §4.6). This is the formal license for plural
  lawful resolutions: **plurality is regime-multiplicity, not subjectivity.**
- **Decomposition theorems** — entangled dims multiply `Θ(∏ nᵢ)`, independent dims add
  `Θ(∑ nᵢ)`; the additive case is exactly H3's orthogonal-wrongs-that-sum.
- **COEC** — the 7-tuple `(Ω, C, E, Φ, R, I, P)` substrate; understanding modeled as a COEC
  system whose energy functional is conceptual entropy.
- **Genesis IV-F/G/H** — the *running* realization: belief-revision on surprise, induction by
  confidence accrual (m2), Socratic learning.
- **NARRATIVE_MEANING H2/H3/H4** — generate-wide/resolve-narrow; orthogonal-wrongs sum;
  abstention + recover-vs-import guard.

---

## 2. A Proper Definition of "Socratic Learning"

Everything else in the theory has a formal ancestor already named in a literature. "Socratic
learning" is the one term that is currently a *Genesis feature* (IV-H) rather than a formal
object, and it is the term most likely to draw the objection "that's just a metaphor." §2 is
the definition that removes the objection. It is the piece the build-out must supply *net-new*.

### 2.1 What Genesis already does (the phenomenon to formalize)

Genesis IV-H: the engine "learns from a question put to it," answered **from the grounded
valence of the word** (GSE gives every lexeme a signed GOOD–BAD), written back as a reusable
rule that "then fires cold on a character it was never run against." It is, in Winston's
framing, *the only learning mechanism that needs neither a teacher nor an example.* That last
clause is what a rigorous definition has to explain: how can a single **question** — no labels,
no worked example — write a rule that generalizes?

### 2.2 The query model: a question as a constraint that resolves a DOF

**Definition (semantic query).** Let the candidate-reading neighborhood of a text `T` be a
finite set `N(T) = {r₁, …, r_k}` of lawful readings enumerated by GSE (via propositions and
meaning-forms; §3.1). A **semantic query** `q` is a partition-inducing predicate over `N(T)`:
asking `q` and receiving its answer `a(q)` restricts `N(T)` to the consistent subset
`N(T) | (q=a) = { r ∈ N(T) : r ⊨ (q=a) }`.

This is deliberately the *exact-learning* query model (Angluin 1988), not the PAC sampling
model. Two classical query types transfer directly, and a third is the genuinely new one:

- **Membership query** ("is *this* reading consistent with the text?") — the Genesis
  belief-revision case (IV-F): a contradiction is a *no* answer that kills a categorical rule.
- **Equivalence query** ("does the current best reading survive all the text's constraints?")
  — the induction case (IV-G): a counterexample is a surviving mutant the frame missed;
  confidence accrues via the m2 mechanism, sub-threshold candidates meeting a *does-not* are
  withdrawn.
- **Valence query** (the new type) — a question whose answer is *not* supplied by more text or
  a teacher but is **read off grounded valence**: GSE's signed GOOD–BAD on the lexemes in the
  reading. This is the Socratic case. The answer is *computed from the substrate*, which is
  precisely why it needs neither teacher nor example.

**Definition (Socratic learning).** Socratic learning is the sub-process in which a semantic
query `q` is **answered by valence grounding** — `a(q) = sign( V(r) )` where `V` is the GSE
valence functional over the reading's proposition set — and the resolved constraint
`(q = a(q))` is **written back as a reusable rule** `ρ_q` that fires on a fresh text `T'`
without re-asking. Formally, Socratic learning is the map

```
    (q, T) ─valence→ (q = a(q)) ─writeback→ ρ_q : N(T') ↦ N(T') | ρ_q     for all future T'
```

Three properties make this a definition rather than a description:

1. **The valence-grounding step is what closes the loop with no teacher.** In classical exact
   learning the *oracle* answers the query. Here the oracle is replaced by a **deterministic
   read of the substrate's valence field** — the answer is `sign(V(r))`, a computable function
   of the grounded meaning, not an external label. This is the single formal move that
   distinguishes Socratic learning from ordinary query learning: **the query is self-answering
   against a grounded valence field.**
2. **Writeback is quantifier introduction.** A resolved constraint on *this* text becomes a
   rule quantified over *all* texts (`∀T'`). This is exactly ILP's generalization step (θ-
   subsumption / inverse entailment): the rule is lifted from a ground instance to a
   first-order schema over entities. "Fires cold on a new character" = the universally
   quantified rule instantiating on a novel binding.
3. **Its cost is a teaching-dimension increment.** Each Socratic writeback is one element of a
   semantic teaching set (§3.3): it is one of the `σ_sem` constraints that drive conceptual
   entropy toward zero. So Socratic learning is not *outside* the σ/σ framework — it is the
   mechanism by which one row of the teaching set gets *manufactured from valence* rather than
   *supplied by a teacher.*

### 2.3 Relation to membership/equivalence queries and teaching dimension

The clean statement of the relationship: **membership and equivalence queries are answered by
the text; valence queries are answered by the substrate.** All three prune `N(T)`; all three
contribute to `σ_sem`. The teaching dimension `TD(c,C)` counts the minimum queries a *helpful
teacher* must supply to reach a unique identity. Socratic learning is the case where the
"teacher" is the grounded valence field, so its contribution to the teaching set is
**self-generated** — which is why the author's note "needs neither teacher nor example" is
precisely dual to "the query is answered by `sign(V(r))`."

**Open subtlety (flagged for §5):** valence is signed and scalar (GOOD–BAD), so a valence query
resolves a *one-dimensional* DOF cleanly. A reading whose valence is genuinely ambivalent
(near-zero `V`, or two propositions of opposite sign) is the case where the valence oracle
*abstains* — and abstention is itself the signal (NARRATIVE_MEANING H6, "masking is diagnostic:
a distorted/absent expected signal is itself a signal" — the residual read as informative). The definition must therefore be three-valued: `a(q) ∈ {+, −, ⊥}`, with `⊥`
(abstention) triggering a fallback to a membership/equivalence query against the text. This
keeps Socratic learning from over-committing on ambivalent meaning — the semantic analog of
Genesis's structural abstention (H4).

**Where this goes — the separation (`04_SOCRATIC_SEPARATION.md`).** §2.3's line — *membership/equivalence
answered by the text, valence answered by the substrate* — is not just a taxonomy of query types; it is the
seed of a **separation theorem** that would lift Socratic learning from a third query *type inside* exact
learning to a third *pole* beside PAC and exact learning. The move: recognize that the three query models
differ only in the **information content of their answer channel** — a PAC label and a membership answer are
one bit; a valence/substrate answer is a *real-valued, differentiable grounded field*. `04` states the
separation as three claims — (a) PAC cannot reach a measure-zero exact target (ε-tolerance); (b) a binary
oracle cannot localize an irrational target in finitely many queries (finite information); (c) the
substrate's differentiable field can (descent + writeback) — with the **non-triviality guard** that the
grounding functional is computable-from-representation, not an external oracle (else the separation is
circular). Claim (b) is the finite-information adversary bound, the primary Lean/Aristotle target. The cost
side is already the proved ledger (`03`): each Socratic resolution is one σ★ teaching-dimension increment.
Physics witness (Claim (c) realized): `Ansatz/experiments/PHASE3_UNKNOWN_STRUCTURE.md`.

---

## 3. The Equation Entry Points

This is the concrete list of quantities to define, with the equation that defines each and the
tradition it is grounded on. Completing this list *is* the formalization.

### 3.1 Conceptual degrees of freedom — `N(T)` and `H(N)`

The candidate-reading neighborhood is the object GSE must **enumerate** (this is the
enumerability claim, §5.1):

```
    N(T) := { r : r is a lawful reading of T, produced by GSE propositions / meaning-forms }
    H(N) := log₂ |N(T)|            (conceptual specification entropy; port of T7.8)
```

`H(N)` is any monotone of the surviving-reading count; understanding is the descent
`H₀ > H₁ > … > 0`. A single lawful resolution (`|N|=1`) is zero conceptual entropy = SC=1.
The degrees of freedom are exactly the *surviving* readings — the DOF the current constraint
set has not yet killed.

### 3.2 The constraint set — the meta-narrative as a candidate-elimination operator

A meta-narrative context `c` acts as Mitchell's candidate-elimination map:

```
    c : N ↦ { r ∈ N : r consistent with c }
```

The constraint set of a meta-narrative `M` is `C(M) = {c₁, …, c_m}`, applied as a composition.
Top-down orchestration (the controller) is the choice of *which* `c` to apply and with what
prior; the correct global meaning is lost if sub-stories are read with `C = ∅` (in isolation).

### 3.3 The semantic teaching dimension `σ_sem`

The central quantity, defined by direct import of Goldman-Kearns `TD` under the proved
`σ = TD` homology:

```
    σ_sem(m)   := min over semantic teaching sets S of |S|
                  such that  { r ∈ N(T) : r ⊨ S } = { m }        (zero entropy about m)

    σ_sem(T)   := max_{m ∈ N(T)} σ_sem(m)                        (Goldman-Kearns TD(C)=max_c TD(c))

    σ_sem^rec  := min over recursive orderings of readings of the max semantic-teaching-set size
                                                                 (RTD refinement → formalizes H3 plurality)
```

`σ_sem^rec` is the piece that makes plural lawful readings coexist without a coding trick: the
recursive ordering lets Stalingrad's two symmetry-breakings each own a zero-entropy teaching
set relative to their own residual class. **Use σ_sem (teaching-side), not a VC-style capacity**
— because `TD` and `VC` are incomparable, the quantity that counts *evidence-to-identity* is the
right understanding metric, not the quantity that counts shatterable configurations.

### 3.4 Surprise — divergence, and its discrete classical-AI form

Surprise has two equivalent faces, continuous and discrete, and the theory needs both:

**Continuous (Bayesian-surprise / free-energy form):**

```
    S_sem(c, r) = D_KL( P_context(M | r) ‖ P_naive(M) )        (Itti-Baldi, directions pinned)
                = H(π_naive(M)) − H(π_context(M | r))          (Lindley outcome-specific realized info)
```

Directions matter and are correct: surprise is the belief-mass the meta-narrative *moves* — a
resolved or newly-opened DOF. Its BALD decomposition localizes negative learning in the
residual term `E_M[H(p(r|M,c))]`.

**Discrete (classical-AI / version-space form):**

```
    Surprise(sub-read) = 1  iff  the naive reading survives a context-constraint the contextual
                                  reading kills  (= a still-consistent wrong not yet eliminated)

    info(c) = number of candidate readings c splits    (Angluin query-complexity progress measure)
```

The discrete form is the one GSE/Genesis actually compute on a single deterministic instance;
the continuous form is the metric layer beneath it. Their relationship is the theory's
"continuous lower layer, discrete upper layer" claim (§4): Bayesian surprise answers *how much
did beliefs move*; the version-space count answers *how many lawful resolutions were there and
which minimal set kills each*.

**MDL cross-check (an identity, not a third form):**
`Surprise(x) = ΔL = L_naive(x) − L_H(x|H) = log₂[p_H(x)/p_naive(x)]` — surprise as code-length
saving, tying the primitive to Levin's `−log m(x) = K(x)+O(1)`.

### 3.5 The σ-trajectory of understanding

Understanding is not a state but a **path** — the ordered sequence of context-constraints
driving conceptual entropy to zero:

```
    understanding(T | M) := (H₀ > H₁ > … > 0),  H_{i} = log₂|N_i|,
                            N_{i+1} = c_{i+1}(N_i),  c_{i+1} chosen by argmax_c EIG(c)
```

By Golovin-Krause adaptive submodularity, the myopic argmax-EIG (greedy) policy is
near-optimal (competitive with the optimal adaptive policy) whenever the entropy-reduction
objective is adaptive-submodular — this is the guarantee that "understanding = the σ-trajectory
driving conceptual entropy to zero" is not merely descriptive but *efficiently realizable*.
This is also where the author's greedy bulk-vs-tail phase transition (Specification Complexity)
attaches: the trajectory has a bulk phase (cheap constraints kill many readings) and a tail
phase (expensive constraints kill the last stubborn ones).

### 3.6 Plural minima / regime structure

The multiplicity of lawful resolutions is regime structure, ported from T6.15:

```
    admissible zero-entropy resolutions of T  =  lawful symmetry-breakings of N(T),
                                                 indexed by the constraint frame's invariance group G_M
```

Two frames with different `G_M` select different minima; each minimum is zero-entropy *within
its own frame*. The Stalingrad hinge is the statement that `N(T)` admits ≥ 2 lawful
symmetry-breakings — the plain read and the "temporal-superposition-of-pre-loss" read — each
`SC=1` under its own `G_M`. The MDL structure-function statement is dual: at a fixed model
budget there can be several distinct algorithmic minimal sufficient statistics.

**Controller falsifiability lower bound (the one live design risk, formalized):**

```
    require  σ_sem(T | M) > 0     (equivalently: > 1 rival reading survives the controller's priors)
```

A degenerate controller that forces every sub-read to confirm the global story collapses `N`
to a singleton *by the priors alone*, reports `σ_sem = 0` (no work, no surprise) — the Quixote
self-fulfilling frame. In active-learning terms it queries only confirmatory points, whose EIG
is zero by construction (Howard VoI). In MDL terms it drives `L(D|H)→0` by inflating `L(H)` —
non-minimal, overfit. **The three traditions independently forbid the degenerate case**, which
is the strongest possible form of the H4 recover-vs-import guard: the surprise channel must be
able to *break* the global story.

### 3.7 Compressibility — the "structural majority" as a spectral quantity

The operation presumes a text (or problem) splits into a *structural majority* that falls to cheap
resolution and a *hard tail* that does not (the bimodal-compile premise). §3.3 gives the discrete count;
the *degree* of compressibility is the spectral reading of the same evidence. On the continuous/parametric
side (the Fisher regime, §5.5), with Fisher information `I` and a noise floor `τ`:

```
    resolvable(I, τ) := #{ i : λ_i(I) ≥ 1/τ² }        (directions the evidence pins within τ)
    C(I, τ)          := resolvable(I, τ) / D           (compressibility: the structural-majority fraction)
    H_floor          := D − max over admissible evidence of resolvable(I, τ)   (the intrinsic hard tail)
```

`C ∈ [0, 1]` measures how much of the problem is structurally determined; `1 − C` is the residual the
learned/searched part must carry. Two facts, both **corollaries of the proved core, not new theorems**:
`C` is *monotone non-decreasing under evidence* (dual of `survivingDOF_antitone` — a rank-1 Fisher update
raises eigenvalues, so the count above any floor cannot drop), and `resolvable = D ⟺ full identification`
(`noiseless_identified_iff_full_rank`). So the compile criterion is already an equation once the four
theorems are in hand; only the monotonicity dual is a (small, tractable) fresh statement.

### 3.8 The information-functional descent to a certified fixed point

Understanding / discovery is the monotone descent of the entropy functional to zero (§3.5, T7.8), and the
*step* is now proved: each constraint (a teaching example; a special-case probe) does not increase the
surviving degrees of freedom (`survivingDOF_antitone`). The trajectory `H_0 ≥ H_1 ≥ … ≥ 0` is the iterate
of that step, and the **certified fixed point** is `H = 0 ⟺ the target is the unique consistent hypothesis`
(`noiseless_identified_iff_full_rank`; SC = 1). The continuous companion — the Fisher quadratic form is the
surprise, and the two layers are one matrix — is `resolve_iff_surprise` / `kl_eq_fisher_quadform`. So the
"descend an entropy functional to a fixed point" clause is, in the general/parametric case, **closed by the
four proved theorems plus the trajectory-iterate corollary**; what remains open is not learning-theoretic
but *physical*: the descent *rate* in the DE domain (the Pesin band-rate `= λ = h_KS`), which is an Ansatz
port (see `Ansatz/VISION.md` → "The Ports to Physics"), not an SSL entry.

*Accounting.* Entries 3.7–3.8 are almost entirely definitions + corollaries of the proved core — the
general equation space is nearly closed by the four Fisher-bridge theorems. The one genuinely-fresh
tractable statement is the compressibility-monotonicity dual (§3.7); the one genuinely-open derivation is
physical and lives in Ansatz (the Pesin band-rate). As of 2026-07-09 the four Fisher-bridge theorems and the
compressibility-monotonicity dual (`resolvedDOF_mono`) are all machine-checked through the Wayfinder →
Aristotle pipeline, re-verified axiom-clean at Mathlib v4.28.0 and persisted one-file-per-theorem under
`proofs/` (see `03`); the Pesin band-rate remains the sole open physical derivation.

---

## 4. Positioning

The crisp placement, in the humble-is-stronger voice. The theory sits at a specific
intersection and **borrows the exact-learning spine, the active-inference metric, and the MDL
identity, while rejecting the PAC frame.**

**Extends — exact learning / teaching dimension / query complexity.**
This is the theory's home tradition. σ = teaching dimension (proved) makes σ_sem a named,
studied quantity, not a coinage. The version-space → singleton collapse is the zero-entropy
target verbatim. RTD is what makes plural readings lawful. We add: (a) the *substrate* (GSE
enumerates the concept class for arbitrary meaning, which exact learning always assumed given);
(b) the valence-answered query (Socratic learning, §2), which exact learning does not have; and
(c) the regime/symmetry account of *which* minimum a frame selects — a question the tradition is
deliberately agnostic about.

**Borrows the metric layer — active inference / Bayesian surprise / free energy.**
This is the theory's *continuous lower layer*, not a competitor. It supplies the exact form of
the surprise channel (`D_KL(posterior‖prior)`), the free-energy reading of COEC's energy
functional, and Schmidhuber's derivative-of-surprise = learning. But it does **not** enumerate a
countable set of lawful symmetry-breakings or deliver a combinatorial zero-entropy teaching
dimension. It answers "how much did beliefs move," never "how many lawful resolutions, and which
minimal constraint set kills each." That discrete content is exactly what the exact-learning
spine + GSE contribute. So: active inference is the meter; exact learning is the ruler.

**Borrows an identity — MDL / AIT.**
Surprise = code-length delta is an *identity* (via Levin), and the Kolmogorov structure
function's α* is the external homolog of σ. But the load-bearing distinction is that **σ is a
Blum measure over *tests* and K is a non-computable property of an *output*** — which is the
formal reason a *computable* σ_sem exists where ideal MDL only approximates. We borrow MDL's
overfit-penalty as the controller-degeneracy guard, and reject the idea that understanding is
literal Kolmogorov compression (it is resource-counted specification, not output length).

**Rejects — the PAC / distributional frame as the primary lens.**
PAC is intrinsically statistical (i.i.d. sampling from a fixed unknown `D`, expected 0-1 loss)
and targets *approximate* generalization (tolerates `ε>0`), whereas GSE/Genesis resolve a
**single deterministic instance** to `SC=1` (zero entropy). Most fundamentally, standard SLT
assumes a **single** ground-truth labeling (realizable) or a single best-in-class (agnostic); it
has **no native notion of two contradictory-but-both-correct targets.** The Stalingrad plurality
and Winston's H3 ("orthogonal wrongs sum to truth") have no home in a framework that would treat
the two frames as two distributions and pick one. We therefore use PAC's *combinatorial exact*
sub-tradition (version space, teaching dimension) — which transfers cleanly — and route the
statistical pole only to the *bottom-up* question of how an induced meta-narrative rule
generalizes (where sample complexity `m` is the right meter for induction rate). PAC gives the
*size* of the DOF space; it is deliberately silent on *which* symmetry-breaking a frame selects,
which is the theory's actual object.

One-line placement: **exact learning gives the ruler, active inference gives the meter, MDL gives
the identity, PAC gives the induction-rate — and none of them, alone, has both a countable set of
lawful plural resolutions and a self-answering valence query. That intersection is the theory.**

---

## 5. Open Problems

The honest boundary section. The central open *theorem* (5.0) plus four genuine open problems, then an
accounting of what is already proved versus what is net-new.

### 5.0 The separation lemma — the theorem that makes this a learning theory of its own

Stated in full in `04_SOCRATIC_SEPARATION.md`. On the **valley** witness class — the target `θ*` is the unique
zero-*minimum* of a non-negative grounded field `D_{θ*} ≥ 0` (a valley, *not* a threshold/cliff): **(a)** no
PAC learner identifies it exactly (ε-tolerance + measure-zero); **(b)** no binary *membership* oracle
localizes it in finitely many queries — the query `[D_{θ*}(x)=0]` is one-signed ("no" for every `x ≠ θ*`),
so after any finite query set `Q` the consistent targets are all of `(0,1)\Q` (uncountable), and an
adversarial equivalence oracle returns the learner's own wrong guess; the binary channel can *confirm* a
minimum but not *find* it; **(c)** a substrate-grounded (Socratic) learner does, because its answer channel
is the real-valued differentiable field whose *magnitude/gradient* carries the descent direction, and
writeback (§2.2) quantifies the result. The **separating quantity is the information content of the answer
channel** — one bit vs a real-valued field. *(Modeling note: it must be a valley, not a threshold — on a
threshold membership is a comparison and bisection localizes it, so a threshold separates only from PAC.
Found while formalizing; recorded in `04`.)*
The **non-triviality guard**: the grounding functional must be computable-from-representation (not an
external oracle), or (c) is circular; getting this into the model is where the proof is won or lost. Claim
(b) is the crown-jewel Lean/Aristotle target; the cost side is already the proved σ★ ledger (`03`); Claim
(c) is realized empirically by the Ansatz Phase 3 physics exhibit (a quintic-root central configuration
found with no answer key, structure-free baseline refuted by the substrate). Proving 5.0 elevates Socratic
learning from a third query *type* (within exact learning) to a third *pole* beside PAC and exact learning.

### 5.1 Enumerability of the conceptual neighborhood (GSE supplies it — but does it?)

The entire discrete apparatus (`N(T)`, `H(N)`, σ_sem) presupposes that the candidate-reading
neighborhood is **finite and enumerable.** The hinge answer to "meaning is too subjective to
have countable DOF" is *GSE enumerates the neighborhood via propositions/meaning-forms.* This is
an **empirical-and-formal claim, not yet a theorem.** Open sub-questions:

- **Finiteness.** Is `N(T)` finite for a bounded text, or only finitely-generated (finite
  proposition set closing under a bounded set of meaning-form operations)? A generation grammar
  with a termination proof is needed. Conjecture: bounded because GSE's NSM decomposition
  bottoms out at a finite primitive vocabulary.
- **Completeness / soundness of enumeration.** Does GSE enumerate *all* lawful readings (no
  missed symmetry-breaking) and *only* lawful ones (no spurious readings that inflate σ_sem)?
  The Stalingrad case needs *both* the plain and the temporal-superposition read to be produced,
  and needs junk reads suppressed. This is the semantic analog of a *sound and complete mutation
  operator* — and the author's mutation-policy invariance-group machinery (T6.15) is the natural
  tool: the admissible readings should be the orbit of a semantic invariance group.
- **Neighborhood stability.** Does `N(T)` change under paraphrase? If two GSE-equivalent texts
  yield different neighborhoods, σ_sem is ill-defined. Needs an invariance result: σ_sem is a
  function of meaning, not surface form.

### 5.2 Calibrating the coherence meter as a probability

The continuous surprise layer requires the naive and context-constrained resolutions to be
**probability distributions** `P_naive(M)`, `P_context(M)` over `N(T)`. Genesis emits a
*coherence score*, not a calibrated posterior. Open problem: **is the coherence meter a
probability, and if not, what monotone transform calibrates it?** Without calibration,
`D_KL(P_context‖P_naive)` is a number without units and the free-energy identification is
decorative. Sub-questions: (a) does coherence satisfy the axioms of a belief measure (or only a
ranking)? (b) can the NML/Shtarkov parametric complexity `COMP(FrameClass)` normalize it into a
proper distribution over readings? (c) is there a Levin-coding-theorem bridge that ties coherence
to `2^{−σ_sem}` so the meter *is* an algorithmic prior?

### 5.3 The controller circularity guard

The top-down controller sets sub-frame priors; the bottom-up surprise channel is supposed to be
able to *break* the controller's global story. But a controller that both sets priors *and*
scores its own surprise can, in principle, launder a self-fulfilling frame past the guard. The
formal risk: **is `σ_sem(T | M) > 0` verifiable independently of the controller that produced
M?** The design law (§3.6) states the lower bound; the open problem is an *audit procedure* that
certifies it without trusting the controller. Candidate: require the surprise channel to be
computed by a *frame-independent* differential (Query-by-Committee across sub-specialists that do
not share the controller's prior), so disagreement is structural, not licensed by the controller.
This is the H4 recover-vs-import guard as a *checkable* property rather than a design intention.
Related: prove that the greedy σ-trajectory (§3.5) cannot converge to a false zero-entropy point
under a degenerate controller — i.e., that adaptive-submodularity's near-optimality still holds
when the acquisition function is honest.

### 5.4 What the ~127 σ theorems give for free vs. what is genuinely new

The honest accounting a reviewer will demand. **For free** (already proved in the author's Lean 4
corpus; cite, do not re-derive):

- **σ_sem = teaching dimension.** The homology's spine (T5.17 `TD ≤ σ`, T6.8 the TD-σ sandwich)
  is *the* theorem; the semantic version is a noun-substitution, so σ_sem inherits every property
  of σ that survives translation.
- **Zero-entropy resolution.** `H_i = log₂|survivors| → 0` (T7.8) is the understanding primitive
  verbatim.
- **Regime / symmetry structure.** "Symmetry determines regime" (T6.15) gives the plural-minima
  account for free — plurality is regime-multiplicity, proved, not conjectured.
- **Decomposition.** Entangled multiply, independent add (`Θ(∏)` vs `Θ(∑)`) — the additive case
  *is* H3's orthogonal-wrongs-sum, so the compositional structure of meta-narratives is inherited.
- **COEC substrate + Lyapunov descent.** Understanding as a COEC 7-tuple with conceptual entropy
  as the energy functional; the σ-convergence and Lyapunov-descent results transfer to
  meaning-resolution unchanged (Bridge B08/B11).
- **The Blum-measure status.** σ being a Blum measure (and K being not) is what makes σ_sem
  computable — proved, and load-bearing for §4's positioning.

**Genuinely new** (must be proved fresh; the actual research budget):

1. **Enumerability of `N(T)`** (§5.1) — no analog in the σ corpus, which *assumes* the mutant
   set given. This is the hardest new theorem and the whole discrete layer rests on it.
2. **The valence-answered query** (§2.2, Socratic learning) — exact learning has no self-answering
   oracle; the `a(q) = sign(V(r))` step and its three-valued `⊥`-abstention are net-new formal
   objects.
3. **Calibration of the coherence meter** (§5.2) — the continuous layer's probability
   foundation; not addressed by σ, which is combinatorial.
4. **Directions on the surprise divergence** — pinning `D_KL(posterior‖prior)` (not the reverse)
   and proving the version-space count is its discrete shadow; a new bridge between the discrete
   and continuous layers.
5. **The controller audit** (§5.3) — the σ corpus has regime analysis but no *adversarial
   controller* that could game its own metric; the checkable falsifiability guard is new.
6. **Neighborhood-stability / meaning-invariance of σ_sem** (§5.1) — σ is defined relative to a
   fixed mutation policy; σ_sem must be shown invariant under paraphrase, which requires a
   semantic invariance group with no direct σ-corpus precedent.
7. **The Fisher bridge** (§5.5) — a spectral / Fisher-information teaching dimension over a
   *continuous* concept class, and the identity that unifies the discrete-σ layer and the
   continuous-surprise layer as two readings of one Fisher-information matrix. Demonstrated in a
   physical port (force-law discovery); the semantic transfer needs the parametric metric of §5.5.
   No direct σ-corpus precedent — the corpus is combinatorial and assumes the concept class given.

The one-sentence honest summary for the abstract: **the learning-theoretic skeleton
(σ = teaching dimension, regime = symmetry, the decomposition and Lyapunov results) is already
proved and merely translated; the new theory's real work is (i) proving GSE's enumeration of the
conceptual neighborhood is sound, complete, and paraphrase-invariant, (ii) formalizing the
valence-answered Socratic query, and (iii) calibrating the coherence meter so the continuous
surprise divergence has units.**

### 5.5 The Fisher bridge — a parametric information metric that closes the continuous/discrete seam

*(Added 2026-07-08. This direction arrived by cross-synthesis, not by working the semantic problem
directly: the same σ = teaching-dimension homology, ported to a **physical** concept class — force-law
discovery under a symmetry scaffold — made the discrete/continuous seam collapse cleanly onto one object,
and that object transfers back to meaning. The collapse-by-wiring-two-ports-together is itself an instance
of the constraint-resolution the theory names, which is the reason to keep it.)*

The seam between the discrete layer (version-space count, σ_sem) and the continuous layer (free energy,
`D_KL` surprise) — flagged in §4, §5.2, and skeleton §9.3 as complementary-but-not-unified, and the reason
§5.2 warns the free-energy identification is "decorative" without calibration — has a candidate resolution
in a **single object: the Fisher-information matrix `I(θ)` of the reading distribution over `N(T)`.** Two
standard facts make it the bridge:

- **Continuous ⇒ Fisher.** For a parametric family of readings `p(·|θ)`, the surprise divergence expands as
  `D_KL(p_θ ‖ p_{θ+Δ}) ≈ ½ Δᵀ I(θ) Δ` (information geometry). So `S_sem` (§3.4) *is* the Fisher quadratic
  form to leading order — the continuous surprise layer is the Fisher metric on the reading manifold.
- **Discrete ⇒ Fisher spectrum.** The resolved degrees of freedom are the Fisher eigenvalues above a noise
  floor; the surviving-reading count `H(N)` (§3.1) is the number below it. So σ_sem is the
  eigenvalue-count-against-a-floor of the *same* `I(θ)`.

One matrix, both layers: the continuous surprise is its quadratic form, the discrete teaching dimension is
its spectrum against a noise floor. This also *supplies* the calibration §5.2 demands — the noise model
puts the eigenvalues in SNR units, so `D_KL` acquires units (it is the Fisher form against a floor) rather
than being a number without them. **The parametric instance is already worked:** in the physical port,
Gaussian measurement noise gives `I = AᵀA / σ_n²` directly, the discrete σ (probes to resolve the law) and
the continuous surprise (`D_KL` between candidate laws) are demonstrably two readings of it, and a
reach-vs-precision calibration falls out (resolvability is precision-limited, not reach-limited, when the
discriminating structure lives where the signal is faint). A probe is a rank-1 Fisher update; the D-optimal
(max-eigenvalue-lifting) probe is exactly the `argmax EIG` acquisition of §3.5, so the greedy σ-trajectory
and its Golovin–Krause near-optimality carry over unchanged.

**The open transfer, stated honestly.** The physical case gets `I(θ)` for free because it has a
probabilistic noise model; the **semantic** case needs a parametric/statistical structure over readings
before it can inherit the bridge — which is exactly the coherence-meter calibration §5.2 asks for, now with
a concrete *target shape*: a Fisher metric over `N(T)`. The claim of this subsection is that the ingredients
for that metric already exist in the author's stack, as a **multi-scale information account of language** —
the same multi-scale character GSE is built on:

- **Single-word floor — SymbolicSpellCheck.** The information-theoretic limit of the single-word scope:
  how much a word's identity is pinned at the lexical/orthographic scale — the base rate of resolvable
  information per word. *(Exact form to be pulled from the SymbolicSpellCheck system, not assumed here.)*
- **Sentence / multi-scale — GSE.** A multi-scale semantic-resolution system whose core operation **links
  grammar to set-theoretic operations — semantic → math, literally**: it turns meaning into typed
  relational structure with a countable operation set. That is precisely what makes `N(T)` enumerable
  (§5.1) *and* gives the reading distribution a parametric coordinate system — GSE is the scale where the
  Fisher coordinates live. *(Grounded against the actual GSE operation set when formalized.)*
- **Discourse / transfer — information-theoretic linguistics.** The external literature on information
  transfer in language: bits/word, entropy rate, alphabet and morphological/conjugational complexity — the
  statistical envelope on how much information a stretch of language carries. *(Cite the specific results
  at formalization.)*

Assembled, these three scales are the raw material for a **semantic Fisher metric** — the parametric
structure that would let σ_sem's discrete layer and the surprise metric's continuous layer be *one* object
over meaning, as they already are over the physical concept class. This is net-new (item 7 of §5.4): the σ
corpus is combinatorial and assumes the concept class given; a Fisher / spectral teaching dimension over a
*continuous* concept class, and the identity unifying it with the free-energy surprise layer, has no direct
corpus precedent. The proof budget is small and pipeline-shaped — the Fisher = KL-Hessian identity and
eigenvalue-monotonicity under rank-1 updates (Weyl) are near-mathlib lemmas (Wayfinder-solvable); the
net-new theorems are the noiseless-limit reduction (`σ_spectral → Goldman–Kearns TD` as noise → 0, so it is
a genuine *generalization* of the proved homology, not a rival) and the two-layers-one-Fisher unification
statement (one Aristotle pass). Grounding the semantic metric from the three-scale stack above is the
empirical half.

---

## Coda: the theory as an instance of itself

A structural note, not a flourish. This build-out is the third instance of the same pattern —
meaning constructed by chaining constraint-resolution across scales: sparse-wiki → GSE → Genesis
(facts → meaning → understanding); biology → psychology → cognition → belief (one mind); and
naive-read → context-constrained-read → meta-narrative-induction (this theory). The document you
are reading resolves its own conceptual DOF the way it says understanding does: it enumerated a
neighborhood of prior traditions, applied the σ = teaching-dimension constraint frame to each,
and drove the conceptual entropy of "what is understanding" toward a small set of lawful
resolutions. That the pattern applies to the paper about the pattern is weak evidence the pattern
is real — and a reminder to keep the voice measured. We are pointing a complete, starved theory at
meaning and handing it a substrate. The equations above are the fuel line.
