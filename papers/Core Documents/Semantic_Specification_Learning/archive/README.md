# Semantic Specification Learning — proposal folder

A learning-theory proposal drafted 2026-07-04 (multi-agent workflow + real-literature
research). Working title candidates inside; the spine is locked, the formal build-out is
a research agenda, not a results paper.

**Thesis (locked).** Understanding is the resolution of conceptual degrees of freedom under
constraint. A conceptual space admits multiple coherent symmetry-breakings, so a text has a
*set* of valid zero-entropy resolutions, each pinned down by a different constraint frame (a
meta-narrative); **surprise** — the divergence between the naïve resolution and the
context-constrained one — is the information signal of a resolved or newly-opened degree of
freedom; and the persisted *shape* of surprise across sub-readings is **learning**. This is
Specification Complexity in conceptual space, realized not by new machinery but by pointing
classical AI — long starved of grounding — at GSE/Genesis, and at meaning itself.

**The load-bearing bridge:** σ = the teaching dimension (author's T5.17, T6.8) — already a
learning-theoretic quantity. The theory ports the noun set: program identity → a text's
meaning; surviving mutant → a candidate reading; a test → a meta-narrative constraint;
surviving-mutant-is-the-signal → surprise-is-the-signal.

**The novel core (why this is a learning theory, not only a unification).** Most of the theory
*assembles* known traditions (SLT gives the size, exact-learning the unit σ_sem, active-learning the
acquisition rule, MDL the code-length, free-energy the dynamics, classical AI the algebra). The one
genuinely new object is **Socratic learning** — a query answered not by a teacher or a sample but by a
deterministic read of the substrate's grounded field ("neither teacher nor example"). The claim now
being validated is that Socratic learning is a *third irreducible mode*, separated from PAC and exact
learning by the **information content of the answer channel**. See `04_SOCRATIC_SEPARATION.md`.
**Status: partial results exist** — six theorems machine-checked (`03_`), and two independent empirical
witnesses of the Socratic mode (Genesis narrative IV-H; the Ansatz Phase 3 physics exhibit, a quintic-root
central configuration found with no answer key). The **separation lemma** — the theorem that seats the
third mode — is stated and open.

## Files

- **`00_CONCEPTUAL_FRAMING.md`** (~5,800w) — the "don't lose the ideas" recapitulation, full
  prose: thesis, the Stalingrad hinge (plural symmetry-breakings), the homology + translation
  table, surprise/negative-learning, the two directions (K-line controller + surprise-shape
  induction), the controller falsifiability guard (H4), the fuel-line positioning, the running
  Genesis mechanisms, the self-similarity third-instance argument, COEC grounding.
- **`01_PAPER_SKELETON.md`** (~4,800w) — modeled as a complete paper (Empowerment Promise +
  10 numbered sections + appendices): σ_sem definitions, surprise formal, the meta-narrative
  controller, plural coherence, σ/COEC grounding, the Genesis×GSE instrument, related work as a
  cross-tradition map, boundaries.
- **`02_FORMALIZATION_BUILDOUT.md`** (~5,300w) — the research agenda: six-tradition
  reinterpretation table (with citations), a rigorous **Socratic-learning** definition (an
  Angluin-style semantic query model), the equation entry points, the exact-learning vs PAC vs
  active-inference positioning, and what the ~127 σ theorems give for free vs what is new.
- **`03_FISHER_BRIDGE_PROOFS.md`** — the six machine-checked theorems (σ★ = spectral teaching
  dimension + identifiability, version-space monotonicity, Fisher = KL-Hessian, the
  two-layers-one-Fisher weld, compressibility, depletion-time), `sorry`-free and axiom-clean.
  The formal spine of the structure-level object and the **cost ledger** for Socratic learning.
- **`04_SOCRATIC_SEPARATION.md`** — **the novelty spine.** Plain-language articulation of the
  theory as a *third learning mode* (Socratic / substrate-grounded), then the **separation theorem**
  as claims-to-prove: a target that neither PAC (measure-zero, ε-tolerant) nor a binary-oracle
  exact learner (finite-information) can reach, but a substrate-grounded learner can — the
  separating resource being the *information content of the answer channel* (one bit vs a
  real-valued differentiable field). Includes the non-triviality guard, the witness class, and the
  honest validation status (two empirical witnesses + the proved cost ledger; the separation lemma
  itself is the open theorem). Physics exhibit: `Ansatz/experiments/PHASE3_UNKNOWN_STRUCTURE.md`.

## Verification (coherence pass, adversarial)

- **Consistent** across all three docs and with the locked thesis.
- **Citations: all ~40 external references independently verified real and correctly
  attributed** (Valiant 1984, Angluin queries, Goldman-Kearns teaching dimension, Itti-Baldi
  Bayesian surprise, Friston free-energy, Rissanen MDL, Blum, Winston/Minsky/Schank, etc.); all
  internal theorem refs (T5.17/T6.8/T7.8/T6.15, the bridges, Genesis IV-F/G/H) verified present
  in the corpus with exact characterization. Nothing fabricated.
- Three issues found and **fixed**: a frontmatter file-number, an H6 gloss corrected to the
  authored wording ("masking is diagnostic…"), and the "three equivalent forms" of surprise
  softened to "closely-related measures coinciding under stateable conditions."

## Open questions to resolve when formalizing (the real gaps, from the drafts themselves)

1. **GSE enumerability.** Does GSE reliably enumerate the candidate-reading neighborhood N(T)
   as the genuine set of lawful symmetry-breakings — neither too coarse to miss a minority
   read nor a combinatorial fog? The whole σ_sem measurement rests on this; not yet validated
   at scale.
2. **The homology transfer.** σ = teaching dimension is proved for the mutation-induced concept
   class over programs; σ_sem assumes the noun-substitution preserves the theorem — asserted,
   not re-proved. May need its own formalization.
3. **Measured vs stipulated surprise.** How the naïve (isolated) read is operationally held
   distinct from the context-constrained one inside GSE/Genesis, so surprise is a measured
   quantity.
4. **Controller falsifiability as a runtime check.** The design law σ_sem(text | meta-narrative)
   > 0 (the controller may not suppress plural resolutions) needs a concrete check in the
   Genesis controller.
5. **Not yet a results paper.** No end-to-end demonstration that understanding-as-σ-trajectory
   runs on a real text through GSE→Genesis is included. That is the next build (and it maps onto
   the session's seams: multi-chained frames = the controller; Dr. House retraction = the
   surprise meter). *(Partial results now exist off the narrative axis: `03_` proofs + the Ansatz
   Phase 3 physics witness — but the on-text Genesis demonstration remains unbuilt.)*
6. **The separation lemma (the theorem that makes it a theory of its own).** `04_SOCRATIC_SEPARATION.md`
   states it as three claims on a **valley** witness class (target = the zero-*minimum* of a non-negative
   grounded field) — PAC-can't (measure-zero), binary-membership-can't-localize (the one-signed channel
   gives no direction into the valley; it can *confirm* the minimum but not *find* it), substrate-can
   (real-valued gradient descends) — with a **non-triviality guard** (the grounding functional must be
   computable-from-representation, not an external oracle, or the separation is circular). Proving Claim (b)
   is the crown-jewel target for the Wayfinder → Aristotle → Lean pipeline. *(Modeling caveat found while
   formalizing: it must be a valley, not a threshold — a threshold's membership query is a comparison that
   bisects, so it separates only from PAC. See `04`.)* Until proved, Socratic-as-a-third-pole is *evidenced,
   not argued.*

*Grounding priors (do not re-derive): `../../` σ paper + `thesis_vision.md`, `Genesis_vision.md`
(IV-F/G/H), `New_Work/NARRATIVE_MEANING.md` (H-series). Author will review the full σ paper +
~127 proofs separately.*
