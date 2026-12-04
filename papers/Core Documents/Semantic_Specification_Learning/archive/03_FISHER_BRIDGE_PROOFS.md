---
title: "The Fisher Bridge — Statements and Proofs"
subtitle: "The spectral teaching dimension over a linear-Gaussian concept class, and the two-layers-one-Fisher unification"
author: Rohan Vinaik
date: 2026-07-08
status: proof draft (paper-level; Lean formalization plan appended)
part: 03
series: Semantic Specification Learning
supports: 02_FORMALIZATION_BUILDOUT.md §5.5
---

# The Fisher Bridge — Statements and Proofs

*The claim of §5.5 is that the discrete teaching-dimension layer and the continuous free-energy/surprise
layer are two readings of one Fisher-information matrix. This file makes that precise and proves it in the
tractable regime — a **linear-Gaussian concept class** — where the info-geometry collapses to linear
algebra and the "Fisher = KL-Hessian" statement becomes an exact identity rather than a second-order
approximation. This is the regime the physical port already inhabits, and it is the one whose Lean
formalization is mathlib-shaped.*

## Setup — the linear-Gaussian concept class

Fix a dictionary of D basis functions `b_1, …, b_D : X → ℝ` (over configurations/observation points X). A
**candidate** is a coefficient vector `c ∈ ℝ^D` defining the field `f_c(x) = Σ_j c_j b_j(x)`. Evidence is a
finite set of measurement locations `{x_1, …, x_n} ⊂ X` with observations

```
    y_i = f_c(x_i) + ε_i,     ε_i ~ N(0, σ²) i.i.d.
```

Write `A ∈ ℝ^{n×D}` for the design matrix `A_{ij} = b_j(x_i)`, so `y = Ac + ε`, `ε ~ N(0, σ² I_n)`. Each
candidate induces the observation law `p_c := N(Ac, σ² I_n)` on ℝ^n. The concept class is
`P = { p_c : c ∈ ℝ^D }`.

**Fisher information (of the coefficients).** For `p_c`,
`log p_c(y) = −‖y − Ac‖² / (2σ²) + const`, so `∇_c log p_c = Aᵀ(y − Ac)/σ²` and

```
    I := I(c) = E[ (∇_c log p_c)(∇_c log p_c)ᵀ ] = AᵀA / σ².          (Fisher)
```

`I` is constant in `c` (the family is Gaussian-mean-linear), symmetric PSD, with eigenpairs `(λ_i, u_i)`,
`λ_i = s_i²/σ²` where `s_i` are the singular values of `A`.

**Definition 1 (τ-resolution and surviving semantic freedom H).** Under a flat prior the posterior
covariance of `c` is `I⁻¹`; a unit direction `u` has coefficient-combination `uᵀc` with posterior variance
`uᵀ I⁻¹ u`. Call `u` **τ-resolved** if its posterior standard deviation is ≤ τ, i.e. `uᵀ I⁻¹ u ≤ τ²`. For
an eigendirection `u_i` this is `1/λ_i ≤ τ²`, i.e. `λ_i ≥ 1/τ²`. The **surviving semantic freedom** at
precision τ is

```
    H_τ(A) := #{ i : λ_i(I) < 1/τ² } = #{ i : s_i(A)² < σ²/τ² }.
```

**Definition 2 (spectral teaching dimension σ★).** Let `P_adm ⊆ X` be the admissible probe locations
(the reachable configurations). Given operational evidence with design `A_op`,

```
    σ★_τ(A_op ; P_adm) := min { |S| : S ⊆ P_adm,  H_τ([A_op ; A_S]) = 0 },   (∞ if no such S)
```

where `A_S` stacks the rows for the probes in `S`. The **intrinsic floor** is
`H★_τ := H_τ([A_op ; A_{P_adm}])` — the freedom no admissible evidence can resolve.

---

## Lemma A — Fisher = KL-Hessian (exact, in the linear-Gaussian regime)

**Statement.** For all `c, c' ∈ ℝ^D`,
```
    D_KL(p_c ‖ p_{c'}) = ½ (c − c')ᵀ I (c − c'),        I = AᵀA/σ².
```
In particular the surprise divergence is *exactly* (not merely to second order) the Fisher quadratic form.

**Proof.** `p_c, p_{c'}` are Gaussians with common covariance `Σ = σ² I_n` and means `Ac, Ac'`. The
KL between equal-covariance Gaussians is `D_KL = ½ (μ−μ')ᵀ Σ⁻¹ (μ−μ')` (the trace and log-det terms cancel
when covariances are equal). Here `μ − μ' = A(c−c')` and `Σ⁻¹ = I_n/σ²`, so
`D_KL = ½ (c−c')ᵀ AᵀA (c−c') / σ² = ½ (c−c')ᵀ I (c−c')`. ∎

*Remark.* The exponential-family reason the higher-order terms vanish: `p_c` is an exponential family with
natural parameter linear in `c` and constant Fisher metric, so the KL is globally the Bregman divergence of
a quadratic potential — a pure quadratic form. This is why the linear-Gaussian regime gives an identity
where general info-geometry gives an approximation.

---

## Lemma B — a probe is a rank-1 Fisher update; H is monotone (Weyl)

**Statement.** Adding a measurement at `x` with row `a = (b_1(x), …, b_D(x))` replaces `I` by
`I' = I + a aᵀ/σ²`. Then for every threshold `1/τ²`, `H_τ` is non-increasing:
`H_τ(after) ≤ H_τ(before)`; and each eigenvalue is non-decreasing: `λ_i(I') ≥ λ_i(I)` for all `i`.

**Proof.** `[A ; a]ᵀ[A ; a] = AᵀA + a aᵀ`, so `I' = I + a aᵀ/σ²`; `a aᵀ/σ²` is rank-1 PSD. By Weyl's
inequality, for a symmetric perturbation `E`, `λ_i(I) + λ_min(E) ≤ λ_i(I') ≤ λ_i(I) + λ_max(E)`. With
`E = a aᵀ/σ² ⪰ 0`, `λ_min(E) = 0`, hence `λ_i(I') ≥ λ_i(I)` (eigenvalues in increasing order, Courant–
Fischer). Monotone eigenvalues ⟹ the count below any fixed threshold cannot increase: `H_τ(I') ≤ H_τ(I)`. ∎

*Consequence.* The version space only shrinks under evidence (no probe re-opens a resolved direction), so
`σ★` is a well-defined minimum and the greedy add-the-max-eigenvalue-gain probe is the D-optimal /
`argmax EIG` step of Formalization §3.5 — the Golovin–Krause adaptive-submodular guarantee applies.

---

## Theorem 1 — noiseless limit: σ★ reduces to the combinatorial teaching dimension

**Statement.** Fix τ > 0 and let `σ → 0` (measurement noise vanishing). Then `H_τ(A) → D − rank(A)`, and
```
    lim_{σ→0} σ★_τ(A_op ; P_adm) = min { |S| : S ⊆ P_adm,  rank([A_op ; A_S]) = D },
```
which equals the **Goldman–Kearns teaching dimension** of the linear concept class conditioned on the
operational evidence: the minimum additional evaluation points that make the target `c` the unique
candidate consistent with all evidence.

**Proof.** `λ_i = s_i²/σ²`, so `λ_i ≥ 1/τ² ⟺ s_i² ≥ σ²/τ²`. As `σ → 0` the right side → 0, so a direction
is τ-resolved iff `s_i > 0`. Hence `H_τ(A) → #{ i : s_i = 0 } = D − rank(A)`. Thus `H_τ([A_op ; A_S]) = 0`
iff `rank([A_op ; A_S]) = D`, giving the displayed minimum.

Identification with teaching dimension: for the linear class, a teaching set `S` for target `c` is a set of
evaluations no *other* candidate `c'` reproduces, i.e. `A_S c = A_S c' ⟹ c = c'` on the joint evidence,
i.e. `[A_op ; A_S]` has trivial kernel, i.e. full column rank D. So the minimum teaching set (given
operational evidence) is the minimum `S` making the joint design rank D — precisely the limit above. Hence
`σ★` in the noiseless limit *is* the combinatorial teaching dimension; `σ★` for `σ>0` is its
noise-robust (SNR-thresholded) generalization. ∎

*This is the load-bearing statement*: it certifies `σ★` as a genuine generalization of the already-proved
`σ = teaching dimension` homology (T5.17/T6.8), not a competing quantity — the proved result is the `σ→0`
face of the spectral one.

---

## Theorem 2 — two layers, one Fisher (the unification)

**Statement.** For the linear-Gaussian class, the continuous surprise layer and the discrete
teaching-dimension layer are both functionals of the single matrix `I`:
```
    (continuous)  S(c, c') := D_KL(p_c ‖ p_{c'}) = ½ (c−c')ᵀ I (c−c')            (quadratic form of I)
    (discrete)    H_τ = #{ i : λ_i(I) < 1/τ² },   σ★ determined by the spectrum {λ_i(I)}   (thresholded spectrum of I)
```
Consequently the two layers cannot diverge: writing `Δ = c − c'` along an eigendirection `u_i`,
`S = ½ λ_i ‖Δ‖²`, so a direction is τ-resolved (`λ_i ≥ 1/τ²`) **iff** unit-separated hypotheses along it
carry surprise `S ≥ ‖Δ‖²/(2τ²)` — resolution and separability are the same eigenvalue, read two ways.

**Proof.** The continuous identity is Lemma A. The discrete quantities are Definitions 1–2, functions of the
eigenvalues `λ_i(I)`. For the equivalence: along eigendirection `u_i`, `S(c, c+Δu_i) = ½ Δ² λ_i` (Lemma A),
and τ-resolution is `λ_i ≥ 1/τ²`; substituting gives `S ≥ Δ²/(2τ²)`. Both statements are `λ_i ≥ 1/τ²`. ∎

*Reading.* The coherence-meter calibration Formalization §5.2 asks for is supplied structurally: once the
noise model fixes `I` (its units), `D_KL` is the Fisher form against the floor `1/τ²`, so it is no longer a
number without units, and the discrete `σ★` and the continuous `S` are one object seen through two
apertures — spectrum vs. quadratic form.

---

## Verification status (2026-07-09) — ALL FOUR machine-checked

Every result is formally proved in Lean 4 / Mathlib, `sorry`-free, each depending only on the standard
axioms `[propext, Classical.choice, Quot.sound]` (no `sorryAx`). Produced through the **Wayfinder →
Aristotle** pipeline — Wayfinder navigates and decomposes each goal, and the residual it hands off is closed
by Aristotle — then independently re-typechecked against a freshly built **Mathlib v4.28.0** to confirm no
hidden `sorry`. The proofs are persisted one-file-per-theorem under `proofs/`.

| result | Lean name | file | closing tactics |
|---|---|---|---|
| Lemma B (monotone collapse) | `survivingDOF_antitone` | `proofs/survivingDOF_antitone.lean` | `Finset.card_le_card` + `lt_of_le_of_lt` |
| Thm 2 core (two-readings-one-eigenvalue) | `resolve_iff_surprise` | `proofs/resolve_iff_surprise.lean` | ring-normalize + `nlinarith` |
| Lemma A (Fisher = KL-Hessian) | `kl_eq_fisher_quadform` | `proofs/kl_eq_fisher_quadform.lean` | `simp_all` with `Matrix.dotProduct_mulVec` / `dotProduct_comm` |
| Thm 1 (noiseless → teaching dimension) | `noiseless_identified_iff_full_rank` | `proofs/noiseless_identified_iff_full_rank.lean` | `Matrix.mulVec_injective_iff` + `linearIndependent_iff_card_eq_finrank_span` |

All four were re-verified at Mathlib **v4.28.0** (unified — the earlier v4.27/v4.28 re-typecheck split is
retired), axiom-clean and `sorry`-free. The Fisher bridge — the claim that the discrete teaching-dimension
layer and the continuous surprise layer are two readings of one Fisher matrix, and that σ★ reduces to the
combinatorial teaching dimension in the noiseless limit — now *compiles*.

## Lean formalization plan (the pipeline routing)

The linear-Gaussian framing keeps every object inside mathlib's reach (matrices, `AᵀA`, eigenvalues,
rank, multivariate Gaussians). Proposed division of labor, matching the spec-complexity workflow:

**Wayfinder (local, cheap — the mathlib-adjacent lemmas):**
- `Fisher_eq_AtA_div_sq`: `I = AᵀA/σ²` from the Gaussian log-likelihood Hessian. (Linear algebra + calculus.)
- Lemma B, the Weyl step: rank-1 PSD update ⟹ eigenvalues non-decreasing ⟹ `H_τ` non-increasing.
  (`Matrix.IsHermitian` spectrum + Courant–Fischer / min-max in mathlib.)
- The noiseless rank identity: `H_τ(A) → D − rank A` as `σ → 0` (a limit of a finite eigenvalue count).

**Aristotle (hosted — the assembled theorems + any autoformalization):**
- Lemma A: Gaussian KL with equal covariance `= ½(μ−μ')ᵀΣ⁻¹(μ−μ')`, specialized. (Needs multivariate-
  Gaussian KL; if absent from mathlib, `aristotle formalize` the statement first, then `submit`.)
- Theorem 1: the reduction to combinatorial TD (limit + the rank = identifiability equivalence).
- Theorem 2: the unification (mostly a corollary of A + the definitions).

**Gate:** `aristotle submit` is a hosted, metered call (needs `ARISTOTLE_API_KEY`). Author-confirm before
any submission; Wayfinder/local Lean first for everything that can be discharged for free.
