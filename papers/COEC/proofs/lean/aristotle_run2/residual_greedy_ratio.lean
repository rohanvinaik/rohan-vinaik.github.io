import Mathlib

open Real

/-
The original statement below is false: `Real.log` is the natural logarithm (base e),
but `Nat.log 2 n` is the floor of the base-2 logarithm.
For n=2, k_opt=1, k_greedy=2: the hypothesis 2 ≤ 1*(1+1) holds
but the conclusion (2:ℝ) ≤ 1*(ln 2 + 1) ≈ 1.693 fails.
The corrected version below uses `Real.logb 2` instead of `Real.log`.

theorem greedy_approximation_ratio_original
    (n : ℕ) (hn : 1 ≤ n)
    (k_opt : ℕ) (hk : 0 < k_opt)
    (k_greedy : ℕ)
    (hTerminates : k_greedy ≤ k_opt * (Nat.log 2 n + 1)) :
    (k_greedy : ℝ) ≤ ↑k_opt * (Real.log ↑n + 1) := by
  sorry

Corrected version: uses `Real.logb 2` (base-2 logarithm) instead of `Real.log`
    (natural logarithm), which matches the base of `Nat.log 2 n`.
-/
theorem greedy_approximation_ratio
    (n : ℕ) (hn : 1 ≤ n)
    (k_opt : ℕ) (hk : 0 < k_opt)
    (k_greedy : ℕ)
    (hTerminates : k_greedy ≤ k_opt * (Nat.log 2 n + 1)) :
    (k_greedy : ℝ) ≤ ↑k_opt * (Real.logb 2 ↑n + 1) := by
  refine' le_trans ( Nat.cast_le.mpr hTerminates ) _;
  norm_num [ mul_add ];
  exact mul_le_mul_of_nonneg_left ( by rw [ Real.le_logb_iff_rpow_le ] <;> norm_cast ; linarith [ Nat.pow_log_le_self 2 <| show n ≠ 0 by linarith ] ) <| Nat.cast_nonneg _