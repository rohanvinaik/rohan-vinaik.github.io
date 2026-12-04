import Mathlib

open Matrix

/-!
# Fisher Bridge — Part 2 (Lemma A + Theorem 1)
Support for Semantic_Specification_Learning/03_FISHER_BRIDGE_PROOFS.md. Linear-Gaussian concept class,
Fisher `I = AᵀA/σ²`. The two remaining results, stated as their linear-algebra hearts.
-/

/-
**Lemma A (Fisher = KL-Hessian, exact).** For equal-covariance Gaussians `D_KL = ½ (μ-μ')ᵀ Σ⁻¹ (μ-μ')`;
with `μ-μ' = A(c-c')` and `Σ = σ²·I` this equals the Fisher quadratic form `½ (c-c')ᵀ (AᵀA/σ²) (c-c')`.
Given the standard equal-covariance Gaussian-KL value (hypothesis `hkl`), the conclusion is the Fisher
quadratic form — the continuous surprise layer is the quadratic form of the same matrix the discrete layer
reads its spectrum from.
-/
theorem kl_eq_fisher_quadform {n D : ℕ} (A : Matrix (Fin n) (Fin D) ℝ) (c c' : Fin D → ℝ)
    (σ : ℝ) (kl : ℝ)
    (hkl : kl = (1 / 2) * (((σ ^ 2)⁻¹ • A.mulVec (c - c')) ⬝ᵥ A.mulVec (c - c'))) :
    kl = (1 / 2) * (((σ ^ 2)⁻¹ • (Aᵀ * A).mulVec (c - c')) ⬝ᵥ (c - c')) := by
  sorry
/-
**Theorem 1 (noiseless limit → combinatorial teaching dimension).** In the noiseless limit a direction
is resolved iff its singular value is positive, so full identification (zero surviving semantic freedom)
holds iff `rank A = D` iff the evidence map `c ↦ A·c` is injective — the evidence uniquely determines the
target, which is exactly the Goldman–Kearns teaching-dimension condition.
-/
theorem noiseless_identified_iff_full_rank {n D : ℕ} (A : Matrix (Fin n) (Fin D) ℝ) :
    A.rank = D ↔ Function.Injective A.mulVec := by
  sorry
