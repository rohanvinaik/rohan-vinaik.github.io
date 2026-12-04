import Mathlib

/-- The mutual-information sum equals the `pD`-weighted sum of conditional surprises.
The marginal hypotheses `hpM` and `hpD` are kept as stated by the user, but turn out to be
unnecessary: the identity holds termwise from `pD d ≠ 0` alone. -/
theorem surprise_triple_identity {M D : Type*} [Fintype M] [Fintype D]
    (p : M → D → ℝ) (pM : M → ℝ) (pD : D → ℝ)
    (hposD : ∀ d, 0 < pD d)
    (hpM : ∀ m, pM m = ∑ d, p m d) (hpD : ∀ d, pD d = ∑ m, p m d) :
    (∑ m, ∑ d, p m d * Real.log (p m d / (pM m * pD d)))
      = ∑ d, pD d * (∑ m, (p m d / pD d) * Real.log ((p m d / pD d) / pM m)) := by
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun m _ => ?_
  have h : pD d ≠ 0 := (hposD d).ne'
  have harg : p m d / pD d / pM m = p m d / (pM m * pD d) := by
    rw [div_div, mul_comm]
  rw [harg]
  field_simp
