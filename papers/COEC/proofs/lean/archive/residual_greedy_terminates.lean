import Mathlib

theorem greedy_terminates_in_klogn
    (n k : ℕ) (hn : 0 < n) (hk : 0 < k) :
    ∃ T, T ≤ k * (Nat.log 2 n + 1) ∧ ∀ r, r ≤ n → r / k ^ T = 0 := by
  sorry
