import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_one : harmonicNumber 1 = 1 := by
  simp [harmonicNumber, Finset.sum_range_one]
