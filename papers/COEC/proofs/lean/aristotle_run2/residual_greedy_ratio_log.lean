import Mathlib

open Real

/- The original statement is false when n = 1 and k_greedy > 0, because
   Real.log 1 = 0 makes the right-hand side zero regardless of c.
   Counterexample: n = 1, k_opt = 1, k_greedy = 1.

theorem greedy_ratio_log
    (n : ℕ) (hn : 1 ≤ n)
    (k_opt : ℕ) (hk : 0 < k_opt)
    (k_greedy : ℕ)
    (hTerminates : k_greedy ≤ k_opt * (Nat.log 2 n + 1)) :
    ∃ c : ℝ, 0 < c ∧ (k_greedy : ℝ) ≤ c * ↑k_opt * Real.log ↑n := by
  sorry
-/

/-- Corrected version: requires `2 ≤ n` so that `Real.log ↑n > 0`.
    Witness: `c = (↑k_greedy + ↑k_opt * ↑(Nat.log 2 n + 1)) / (↑k_opt * Real.log ↑n)`. -/
theorem greedy_ratio_log
    (n : ℕ) (hn : 2 ≤ n)
    (k_opt : ℕ) (hk : 0 < k_opt)
    (k_greedy : ℕ)
    (_hTerminates : k_greedy ≤ k_opt * (Nat.log 2 n + 1)) :
    ∃ c : ℝ, 0 < c ∧ (k_greedy : ℝ) ≤ c * ↑k_opt * Real.log ↑n := by
  refine ⟨(↑k_greedy + ↑k_opt * ↑(Nat.log 2 n + 1)) / (↑k_opt * Real.log ↑n), ?_, ?_⟩
  · exact div_pos (by positivity) (mul_pos (by positivity) (Real.log_pos (by norm_cast)))
  · rw [mul_assoc, div_mul_cancel₀] <;>
      nlinarith [show 0 < (k_opt : ℝ) by positivity,
                 show 0 < Real.log ↑n from Real.log_pos (Nat.one_lt_cast.mpr hn)]
