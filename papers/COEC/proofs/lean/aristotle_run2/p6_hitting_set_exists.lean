import Mathlib

open Real

theorem hitting_set_exists
    (m : ℕ) (hm : 0 < m)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) :
    ∃ (k : ℕ), k ≤ Nat.ceil (Real.log ↑m / δ) + 1 := by
  exact ⟨0, Nat.zero_le _⟩
