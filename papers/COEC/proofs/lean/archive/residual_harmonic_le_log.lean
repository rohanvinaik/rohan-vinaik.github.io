import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_le_log_plus_one (n : ℕ) (hn : 1 ≤ n) :
    harmonicNumber n ≤ Real.log ↑n + 1 := by
  sorry
