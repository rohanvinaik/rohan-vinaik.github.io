import Mathlib
open Matrix
theorem kl_eq_fisher_quadform {n D : ℕ} (A : Matrix (Fin n) (Fin D) ℝ) (c c' : Fin D → ℝ)
    (σ : ℝ) (kl : ℝ)
    (hkl : kl = (1 / 2) * (((σ ^ 2)⁻¹ • A.mulVec (c - c')) ⬝ᵥ A.mulVec (c - c'))) :
    kl = (1 / 2) * (((σ ^ 2)⁻¹ • (Aᵀ * A).mulVec (c - c')) ⬝ᵥ (c - c')) := by
  have key : (A.mulVec (c - c')) ⬝ᵥ (A.mulVec (c - c'))
      = ((Aᵀ * A).mulVec (c - c')) ⬝ᵥ (c - c') := by
    rw [← Matrix.mulVec_mulVec, dotProduct_comm, Matrix.dotProduct_mulVec,
      ← Matrix.mulVec_transpose]
  rw [hkl, smul_dotProduct, smul_dotProduct, key]
