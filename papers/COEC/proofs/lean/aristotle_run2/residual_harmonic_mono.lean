import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_mono {m n : ℕ} (h : m ≤ n) :
    harmonicNumber m ≤ harmonicNumber n := by
  unfold harmonicNumber; exact Finset.sum_le_sum_of_subset_of_nonneg ( Finset.range_mono h ) fun _ _ _ => by positivity;