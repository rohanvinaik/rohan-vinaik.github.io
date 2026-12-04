import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_nonneg (n : ℕ) : 0 ≤ harmonicNumber n := by
  sorry
