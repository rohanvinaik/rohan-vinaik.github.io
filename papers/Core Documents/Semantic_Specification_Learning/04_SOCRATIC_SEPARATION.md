# 04 — The Semantic Completeness Equation: what a substrate knows, and what it can learn to know

*Status: the spine of the theory's novelty — and its headline result. This is a **communication document**:
narrative, for a reader who is not a learning-theorist. The formal statements, machine-checked proofs, and
experimental data live in the paper (`01`) and `proofs/`; here we tell the story and point at the rigor. Two
claims, in order. **(1) The separation** — substrate-grounded resolution is a distinct learning mode (a third
pole beside PAC and exact/query learning), and it resolves a measurable fraction of a domain's meaning *for
free, with no teacher* (the machine-checked separation theorem; `certified_arrival`, `target_independence`,
`socratic_separation`, v4.28). **(2) The dynamics** — when the substrate is then *taught*, external facts
propagate through its structure to resolve unknowns never directly stated, and the entropy of the whole domain
falls under a single law. That law — the **Semantic Completeness Equation** — is the headline: it says, for any
semantic domain (Law, NLP, medicine), exactly how much there is to know, how much the structure gives for free,
and how much you must still be told to fully understand it. Depends on: the $\sigma_{\mathrm{sem}}$ homology (`00`, `01` §2), the
Specification Complexity result (LintGate / `Mutation_Theory_proofs/`), the $\sigma_{\mathrm{sem}}$ benchmark (`05`).*

---

## Part 0 — The whole thing in one breath

Understanding a domain means driving its **conceptual entropy to zero** — resolving every reading to certainty
(`00`, `01` §2). A domain **D** carries a total semantic entropy $H_0(D)$: the sum, over all its texts, of the
log-size of each candidate-reading neighborhood $N(T)$ — everything there is to resolve.

Two forces drive $H$ down. First, **structure**: a grounded substrate resolves some readings *on its own*,
before it is told anything — the IS-A genealogy already fixes that *this* "bank" is the financial one because
the other clause-mates are financial. That is the **static prior** (Part 1), and it is a *distinct learning
mode* — the machine-checked separation from PAC and exact learning. Second, **teaching**: inject external facts,
and each one propagates through the structure to resolve *other* readings never directly stated — the **learning
dynamics** (Part 2). The whole thing obeys one equation, and that equation is a **map of the domain**: how much
there is to know, how much the structure gives free, and how much you must still be told to know all of it
(Part 3).

So the prior experiments proved **what structure resolves**; this document's headline proves **what it can be
taught to resolve** — and hands you the number for "have you actually solved this problem space?"

---

## Part 0.5 — The field and the artifact (why "complete" is not a cop-out)

The equation specifies a domain's completeness *relative to its substrate* — the closed basis of structure it is
defined over. The obvious worry: isn't that circular? Define the space by the structure, then declare it
"complete"? No — and the reason is the most important thing in this document. **Most consequential domains
contain a well-defined *artifact* inside a messy, open *field*, and the artifact is exactly what is specifiable.**

- **Mathematics** is infinite and unknowable — but **proof-solving** (is this statement derivable from these
  axioms under these rules?) is closed.
- **Programming** is unbounded — but **the specification** of a given function (which behaviors must it kill?)
  is closed.
- **Language** is finite *by definition* — a bounded lexicon and a fixed, formal grammar; were it not closed,
  we could not understand one another at all. What is *contested* is never *that* it is finite, only *how* to
  articulate its basis: NSM is one such claim (a set of semantic primes), and this work does not stop there —
  resolving meaning completely draws on **multi-scale** information, not primes alone.
- **Biology** is endlessly, messily unknowable — but **medicine**, the codified body of what to do, is defined.
- **The law** evolves and is socially contested — but **THE law**, the corpus as written, is defined.

The field is the unbounded thing we can never finish knowing; the artifact is the closed thing a community has
*defined* in order to act. The theory does not claim the field — it claims the artifact, and the artifact is
where practitioners actually work. Our three instantiated substrates *are* these pairs: **Wayfinder**
(proof-solving), **LintGate** (the specification), **GSE** (communicative meaning) — one equation, three
artifacts carved from three fields.

What keeps this honest — what stops the field's unbounded mass from silently leaking in — is **abstention**. A
closed substrate that *refuses to hallucinate past its own edge* converts the field's unknown-unknowns into an
explicit, self-reporting boundary: novel slang resolves to *figure of speech*, not a faked literal meaning; a
chemical neologism is flagged as a *constructed name*, not folk-resolved; anything with no lawful reading returns
*not entailed*. And the theory does not merely *guard* the boundary — it formally **defines all three information
regimes** inside the artifact: the **known-knowns** (structure resolves them for free), the **known-unknowns**
(the irreducible facts you must still be told — `I_solve`, the tail), and the **unknown-knowns** (a violated
expectation is itself information — the surprise signal; `resolve_iff_surprise`, `surprise_triple_identity`).
All three are *computed*, not gestured at. At the edge, the substrate announces its own limit; the uncomputed
mass is not silently uncomputed but pushed to a boundary that *names itself*.

What remains outside is not a hole in the theory — it is the floor under *every* theory. Humans break the rules,
carelessly or deliberately, and the universe adds stochastic noise; "shit happens" is the limit of any framework
of understanding, and physics is not falsified by black holes. The theory specifies the artifact **completely**
and locates that irreducible residual as exactly that — residual — instead of pretending it away. (The remaining
engineering question — how faithfully the substrate abstains at its own edge — is the empirical fidelity item,
`01` §9.2.)

So the discipline is the whole method: **accept the limitation, name the artifact you are specifying, and then
you can specify it — completely.** That "completely" is not hubris; it is a bounded, computable, kernel-checked
statement about a real, closed thing. That most consequential domains *have* such a closed artifact — that the
specifiable core is the part practitioners live in — is why this is not a toy.

---

## Part 1 — The static prior: what structure resolves on its own (the separation)

Fix a concept class $C$ over $X$ and a target `c*`. Three learning modes differ in *what a query's answer
carries* — and only the third resolves meaning from structure with no teacher at query time:

- **PAC** (Valiant): labeled samples from a distribution, ε-tolerant. One bit of membership per instance;
  *measure-zero-blind* — it cannot exactly resolve a null-set target (`target_is_null`, v4.28).
- **Exact / query learning** (Angluin): a binary membership oracle answered by an **external teacher**.
- **Substrate-grounded** (the third pole): the answer `a(q) = 𝒢(x)` is a **fixed, learner-computable,
  real-valued grounding functional** over the representation the learner *already holds* — in GSE, the discrete
  IS-A coherence over the closed 72-prime basis. **No teacher answers at query time**; the grounding is
  pre-compiled into the substrate the learner reads. The honest qualifier (`00` Part 0): teacher-*free at query
  time*, not grounding-from-nowhere.

**Why this is a genuine third mode, proved.** On a *valley* witness class — a non-negative grounded field whose
target is its measure-zero minimum — the classical modes provably cannot localize the target: PAC because it is
ε-tolerant and the target is null (`target_is_null`); the binary oracle because a one-signed membership channel
gives no direction, leaving uncountably many targets consistent (`membership_cannot_localize`). The
substrate-grounded field *can*, because its real value and gradient carry the descent direction a bit cannot
(`field_identifies`; `socratic_descent_converges` — linear-rate contraction reaches the minimum). Assembled:
`socratic_separation` over one witness. And the reply to the adjacent tradition that owns the central quantity
— information-based complexity / Nemirovski–Yudin — is given in full in `01` §8.3: the query-complexity flank
(descending a field) is conceded outright; what does *not* reduce to IBC is **uniform exact identification by a
constituted operator** (admitting the grounding functional $\mathcal{G}$ as information trivialises IBC's own
lower bounds) and **certified non-membership** (the typed *not-entailed* — a primitive IBC's total operators
lack). The scaffolding is machine-checked (`target_independence`, `certified_arrival`, `membership_cannot_localize`,
v4.28, in `proofs/`); the *force* is the argument, not any one theorem's reading — and it is defensive, not
load-bearing. *(The `01` Appendix carries the full ledger — 22 theorems.)*

**The measurable payoff of the prior.** This mode does not just *exist* — it resolves a *quantifiable fraction*
of a domain with no teacher: the **static structural leverage $L_0$**. On held-out SemCor WSD, GSE's discrete
IS-A structure resolves **43%** of polysemous readings before a single fact is injected (`05` Part 6.1), at a
provable zero over-certification floor. $L_0$ is the `t = 0` slice of the equation below — how much of the domain
the substrate already knows.

**Socratic learning is the *mechanism*, not the headline.** "Self-answer against the substrate, then write the
resolved point back as a rule over its similarity class" (`01` §2.2) is *how* the dynamics run — but the result
that matters is the dynamics themselves, and their equation.

---

## Part 2 — The learning dynamics: what it can be taught to resolve (the headline)

Now teach the substrate. Each **epoch** injects **N** external facts (readings revealed directly). But a fact
does not resolve only itself: committed to the substrate as fixed structure, it becomes context that resolves
*other* readings through the IS-A genealogy — readings the learner was **never directly told**. So an epoch's
*effective* entropy reduction is **N + $C(H)$**: $N$ direct, $C(H)$ **amplified** through structure.

**The Semantic Completeness Equation.** Let $H(t)$ be the domain's remaining semantic entropy at epoch `t`.
The amplification is not a lumped constant — it is a **sum over the taught facts of each one's structural
reach**, and isolating that reach as a domain-agnostic variable completes the dynamics:

$$\frac{dH}{dt} = -\!\!\sum_{v \in \text{taught}(t)}\!\!\big(1 + \kappa(v \mid S_t)\big), \qquad H(0) = H_0,$$

where $\kappa(v \mid S) = \lvert\mathrm{cover}(v) \setminus \mathrm{cover}(S)\rvert$ is the taught fact's **marginal coverage** — how many *still-unresolved*
readings `v`'s IS-A lineage discriminates. $\kappa$ is the **hub-score**, and it is *domain-agnostic*: it is the
node's centrality in the neighborhood graph, realized in GSE as the genealogy **PageRank** of `v`'s lineage
(`genealogy_store`, `ORDER BY pagerank`), and in any structure-based framework as the analogous graph centrality.
Writing $C(H) = \sum_v \kappa(v \mid S)$ recovers the lumped form; the summed form is what lets the *curriculum* enter the
law. Because the resolved-set function $f(S) = \lvert\bigcup_{v\in S}\mathrm{cover}(v)\rvert$ is monotone **submodular**, $\kappa$ is **antitone**
in $S$ (diminishing returns) — which *is* the bulk→tail transition below — and greedy **max-$\kappa$** teaching (hubs
first) is **(1 − 1/e)-optimal** (Nemhauser–Wolsey–Fisher). The theory predicts the aggregate $C(H)$'s shape
from the Specification-Complexity spine (LintGate Theorem 3.2, the proved **bulk/tail phase transition**,
ported to meaning unchanged, `00` line 118):

- **Bulk regime** (correlated readings — one fact collapses a cluster): $C(H) = \lambda \cdot H$. Then
  $H(t) = (H_0 + N/\lambda)\cdot e^{-\lambda t} - N/\lambda$ — **exponential**, structure-amplified: each fact buys far more than one
  bit, so understanding accrues super-linearly.
- **Tail regime** (independent readings — no structure to propagate through): $C(H) \to 0$, so $\tfrac{dH}{dt} = -N$ —
  **linear**, PAC-limited: you must be told each remaining bit.
- **The phase transition $H^*$** is where readings become independent — and it is precisely the boundary between
  the *third pole* (structure does the work) and the *statistical pole* (you must learn everything). The static
  separation of Part 1, made **dynamic**.

The answer to "is [?] exponential, log, a differential equation, PAC-bounded?" is therefore: **all of them, in
sequence** — an entropy-*bounded* convergence (you cannot resolve more than $H_0$) that is exponential in the
bulk and linear in the tail, with the transition as the observable seam.

---

## Part 3 — The completeness map of a domain (the number that matters)

Integrate the equation and a domain becomes a small tuple of numbers that answers, literally, *"do you
understand this? have you solved it?"*

- **$H_0(D)$** — total semantic entropy: how much there is to know.
- **Completeness(t) = 1 − H(t)/$H_0$** — how far along you are; the domain is **SOLVED at `H = 0`**.
- **Structural leverage $L(D) = (\int C\,dt)/H_0$** — the fraction of the domain the substrate resolves *for free*,
  never told. `L → 1`: structure solves the domain. `L → 0`: you must learn everything.
- **Facts-to-solve $I_{\mathrm{solve}}(D) = H_0 - \int C\,dt$** — the irreducible external information you must still be given to
  reach full understanding, *after* structure has done all it can. This is the headline number.
- **The phase transition $H^*$** — where structural leverage runs out and the cost per remaining bit jumps.

This is a map of a problem space in the strongest sense: **for Law, NLP, medicine — or any semantic domain — the
tuple $(H_0,\ L,\ H^*,\ I_{\mathrm{solve}},\ \text{Completeness}(t))$ is an explicit, measurable specification of what it takes to
completely understand it** and to answer any arbitrary question one might pose within it. A claim of
"understanding a domain" becomes checkable: state your `Completeness(t)`, and state the `I_solve` still between
you and `H = 0`. There is no hand-waving left — either the entropy is resolved or it is not, and the equation
says how much of the residual is structure's to give and how much must be taught.

---

## Part 4 — Validation status

- **The separation (Part 1) — proved, machine-checked.** All three claims + the assembled `socratic_separation`
  + the `(c)` convergence lemma + the NY/IBC delta cores (`certified_arrival`, `target_independence`) +
  `threshold_can_localize`, axiom-clean v4.28 (`proofs/`; the full 22-theorem ledger in `01` Appendix). A second,
  independent empirical witness — celestial mechanics — realizes the separation physically (Ansatz Phase 3: a
  certified surrogate proposes and confirms the Moulton central configuration from the symmetry scaffold alone).
- **The static prior $L_0$ — measured.** GSE's $\sigma_{\mathrm{sem}}$ benchmark (`05`): 43% of NLP-WSD resolved by discrete IS-A
  structure with no teacher, at a zero destruction floor; validated meaning-invariant (D1, 94.4%), exact as a
  teaching dimension (D3 oracle, 100%). This is `Completeness(0)`.
- **The learning dynamics (Part 2) — the equation is MEASURED, averaged, and the law holds.** The experiment
  (`scripts/sigma_sem_learning.py`) injects `N = 15` gold facts/epoch as taught IS-A context over 1,857 held-out
  NLP-WSD tokens ($H_0 = 3793$ bits) and watches them propagate, averaged over 8 reveal-orders. The predicted
  shape is confirmed and *robust*: **bulk amplification `C = 2.44 ± 0.99` resolved-per-told-fact early
  (super-linear, `N + C ≫ N`) collapsing to `C = 0.03 ± 0.01` late (PAC-linear tail) — a clear bulk→tail phase
  transition $H^*$, present in every one of the 8 orders.** GSE's completeness numbers for NLP:
  **`L(NLP) = 0.528 ± 0.106`** (≈53% resolved for free, never told) and **$I_{\mathrm{solve}}(\text{NLP}) = 876 \pm 197$ facts**
  (teach ≈47%, structure resolves the rest). So GSE has *structurally "solved" roughly half of this WSD domain*.
  **A finding, not noise:** the ±20% spread on $L$ is **curriculum dependence** — teaching high-connectivity
  "hub" facts first amplifies more, so $C$ depends on the genealogy graph's *connectivity*, not just remaining
  entropy $H$ (the refinement of the mean-field $C(H) = \lambda H$). What is a property of the structure (order-robust)
  is the *qualitative law* — the phase transition; what the curriculum sets is *how far* the leverage reaches.
  Discrete IS-A only, no cosine. Honest bounds: this *simulates* the cross-document accrual GSE does not do
  natively (the persistent writeback = the re-tooling phase); the tail `I_solve` is the IS-A-inseparable hard
  core (§15-adjacent).

**The prize, stated conservatively.** With the separation proved and the static prior measured, this stops being
"a unification of PAC, exact learning, MDL, and classical AI" and becomes **a learning theory with a third,
irreducible mode of its own, whose learning dynamics obey a single completeness equation** — one that turns
"do you understand this domain?" from a rhetorical question into a measured number. That is a defensible,
non-inflated claim, and the completeness equation is its headline.

---

## Appendix — Formalization roadmap (status current 2026-07-10)

**Proved and machine-checked (v4.28, axiom-clean; `proofs/`).** The $\sigma_{\mathrm{sem}}$ spine ($\sigma$ = teaching dimension, the
Five-Field Identification, the Fisher bridge, entropy→0); the full Socratic separation (`target_is_null`,
`membership_cannot_localize`, `field_identifies`, `socratic_descent_converges`, `socratic_separation`); the
NY/IBC delta (`certified_arrival`, `target_independence`) + `threshold_can_localize`; the continuous layer
(`surprise_triple_identity`, `falsifiability_pivot`, `shtarkov_regret_lb`); the neighborhood cores
(`neighborhood_finite`, `enumeration_sound_complete`, `sigma_sem_paraphrase_invariant`); the physics bridge
(`depletion_time`, `pesin_band_rate_lower_bound`). **22 theorems.**

**Measured (held-out, `05`).** The static prior $L_0$ (43% structural), the certified-abstention floor (0
destruction), and the validation trilogy (D1 invariance 94.4%, D2 difficulty-correlation, D3 oracle exact 100%).

**The formal object — now machine-checked.** The **Semantic Completeness Equation** itself —
$\tfrac{dH}{dt} = -(N + C(H))$ with the bulk/tail $C(H)$. Its foundation is proved (Wayfinder → Aristotle, axiom-clean at
v4.28, `proofs/`): `coverage_submodular` (the coverage function is monotone submodular) → `marginal_antitone`
($\kappa$ is antitone = the bulk→tail transition, derived) → `greedy_coverage_bound` (greedy hubs-first is (1−1/e)-optimal,
Nemhauser–Wolsey–Fisher). The **transition law** is no longer inherited-by-homology but a **native** semantic
theorem: `resolution_greedy_decay` (bulk-exponential decay, the SSL port of LintGate Thm 3.2) and
`resolution_bulk_bounded` (the $H^*$ phase-transition bound $2 \cdot H^* \le M$ — the bulk is at most half the reachable
readings, the SSL port of LintGate's `transition_step_properties`). Its empirical fit is the learning-benchmark
experiment (Part 4), where the knee is **measured** (`sigma_sem_knee.py`): $H^*$ at ~3% of the greedy curriculum,
≈91% of $H_0$ resolved there, a ≈28× bulk→tail drop, scale-stable across a 4× pool range — and driven by **submodular
saturation of near-uniform (Gini 0.11) coverage, not a scale-free hub hierarchy** (so $H^* \le M/2$ is the structural
cause, needing no heavy-tail premise). *(The **operator=generators** question — whether GSE's operators ARE the neighborhood's
generators — is now closed formally (`gse_enumeration_complete`, `gse_paraphrase_complete`, axiom-clean v4.28):
they generate exactly the paraphrase orbit, lexical and structural. What remains on the substrate side
is only empirical enumeration-fidelity *at scale* — `01` §9.2 — a measurement, not an open theorem.)*
