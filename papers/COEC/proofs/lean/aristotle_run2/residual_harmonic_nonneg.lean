import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_nonneg (n : ℕ) : 0 ≤ harmonicNumber n := by
  unfold harmonicNumber
  apply Finset.sum_nonneg
  intro i _
  exact div_nonneg one_pos.le (by positivity)
