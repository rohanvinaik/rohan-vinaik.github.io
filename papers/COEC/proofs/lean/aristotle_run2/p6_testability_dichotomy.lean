import Mathlib

open Real

theorem testability_dichotomy_derived
    (num_mutants : ℕ) (hm : 0 < num_mutants)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (threshold : ℝ) (ht : 0 < threshold)
    (h_regime_a : δ ≥ threshold → Nat.ceil (1 / δ * Real.log ↑num_mutants) ≤
      Nat.ceil (1 / threshold * Real.log ↑num_mutants)) :
    Nat.ceil (1 / δ * Real.log ↑num_mutants) ≤
      Nat.ceil (1 / min δ threshold * Real.log ↑num_mutants) := by
  cases le_total δ threshold <;> simp_all +decide