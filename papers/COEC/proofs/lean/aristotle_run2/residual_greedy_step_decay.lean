import Mathlib

/- The original statement is false: r=1, k=2 gives r/k=0 (Nat division),
   so r - r/k = 1 > r - 1 = 0, and r/k = 0 < 1. Neither disjunct holds.
theorem greedy_step_decay
    (r k : ℕ) (hk : 0 < k) (hr : 0 < r) :
    r - r / k ≤ r - 1 ∨ r / k ≥ 1 := by
  sorry
-/

/-- Corrected version: added hypothesis `k ≤ r`, which ensures `r / k ≥ 1`
    via `Nat.div_pos`. -/
theorem greedy_step_decay
    (r k : ℕ) (hk : 0 < k) (hr : 0 < r) (hkr : k ≤ r) :
    r - r / k ≤ r - 1 ∨ r / k ≥ 1 := by
  right
  exact Nat.div_pos hkr hk
