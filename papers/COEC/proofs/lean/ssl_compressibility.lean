import Mathlib

open Finset

/-- Resolved degrees of freedom at resolution floor `t`: eigendirections whose Fisher eigenvalue meets it. -/
noncomputable def resolvedDOF {D : ℕ} (lam : Fin D → ℝ) (t : ℝ) : ℕ :=
  (Finset.univ.filter (fun i => t ≤ lam i)).card

/-- **Compressibility monotonicity (SSL §3.7 dual).** A special-case probe is a rank-1 PSD Fisher update,
so every eigenvalue is non-decreasing (`lam i ≤ lam' i`); hence the resolved degrees of freedom — and the
structural-majority fraction `C = resolvedDOF / D` — cannot decrease: evidence only compresses the problem
further. The dual of `survivingDOF_antitone`. -/
theorem resolvedDOF_mono {D : ℕ} (lam lam' : Fin D → ℝ) (t : ℝ)
    (h : ∀ i, lam i ≤ lam' i) :
    resolvedDOF lam t ≤ resolvedDOF lam' t := by
  apply Finset.card_le_card
  intro i hi
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
  exact le_trans hi (h i)
