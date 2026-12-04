import Mathlib
open Matrix

/-- A real `n × D` matrix has full column rank `D` if and only if the linear map
`v ↦ A *ᵥ v` is injective (noiseless identifiability). -/
theorem noiseless_identified_iff_full_rank {n D : ℕ} (A : Matrix (Fin n) (Fin D) ℝ) :
    A.rank = D ↔ Function.Injective A.mulVec := by
  have hfun : (A.mulVecLin : (Fin D → ℝ) → (Fin n → ℝ)) = A.mulVec := rfl
  have hkey := LinearMap.finrank_range_add_finrank_ker (K := ℝ) A.mulVecLin
  rw [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hkey
  have hrank : A.rank = Module.finrank ℝ (LinearMap.range A.mulVecLin) := rfl
  rw [hrank, ← hfun, ← LinearMap.ker_eq_bot, ← Submodule.finrank_eq_zero]
  omega
