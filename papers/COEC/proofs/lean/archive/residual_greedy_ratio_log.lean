import Mathlib

open Real

theorem greedy_ratio_log
    (n : ℕ) (hn : 1 ≤ n)
    (k_opt : ℕ) (hk : 0 < k_opt)
    (k_greedy : ℕ)
    (hTerminates : k_greedy ≤ k_opt * (Nat.log 2 n + 1)) :
    ∃ c : ℝ, 0 < c ∧ (k_greedy : ℝ) ≤ c * ↑k_opt * Real.log ↑n := by
  sorry
