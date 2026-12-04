import Mathlib

theorem greedy_step_decay
    (r k : ℕ) (hk : 0 < k) (hr : 0 < r) :
    r - r / k ≤ r - 1 ∨ r / k ≥ 1 := by
  sorry
