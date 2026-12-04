import Mathlib

theorem resolution_greedy_decay
    (σ : ℝ) (hσ : 1 ≤ σ) (U : ℕ → ℝ) (hU : ∀ t, 0 ≤ U t)
    (hprog : ∀ t, U (t + 1) ≤ (1 - 1 / σ) * U t) :
    ∀ t, U t ≤ (1 - 1 / σ) ^ t * U 0 := by
  exact fun t => Nat.recOn t ( by norm_num ) fun t ih => by rw [ pow_succ', mul_assoc ] ; exact le_trans ( hprog t ) ( mul_le_mul_of_nonneg_left ih ( sub_nonneg.2 <| div_le_self zero_le_one hσ ) )