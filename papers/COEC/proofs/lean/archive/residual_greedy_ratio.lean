import Mathlib

open Real

theorem greedy_approximation_ratio
    (n : ℕ) (hn : 1 ≤ n)
    (k_opt : ℕ) (hk : 0 < k_opt)
    (k_greedy : ℕ)
    (hTerminates : k_greedy ≤ k_opt * (Nat.log 2 n + 1)) :
    (k_greedy : ℝ) ≤ ↑k_opt * (Real.log ↑n + 1) := by
  sorry
