import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_mono {m n : ℕ} (h : m ≤ n) :
    harmonicNumber m ≤ harmonicNumber n := by
  sorry
