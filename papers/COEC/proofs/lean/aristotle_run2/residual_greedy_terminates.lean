import Mathlib

/-
The original statement is false for k = 1:
when k = 1, k^T = 1 for all T, so r / 1 = r ≠ 0 for r ≥ 1.
Corrected by strengthening `0 < k` to `1 < k`.

Original (false) statement:
theorem greedy_terminates_in_klogn
    (n k : ℕ) (hn : 0 < n) (hk : 0 < k) :
    ∃ T, T ≤ k * (Nat.log 2 n + 1) ∧ ∀ r, r ≤ n → r / k ^ T = 0 := by
  sorry
-/
private lemma pow_log_gt (n : ℕ) (_hn : 0 < n) : n < 2 ^ (Nat.log 2 n + 1) := by
  exact Nat.lt_pow_succ_log_self ( by decide ) _

private lemma k_pow_klogn_gt (n k : ℕ) (hn : 0 < n) (hk : 1 < k) :
    n < k ^ (k * (Nat.log 2 n + 1)) := by
  exact lt_of_lt_of_le ( pow_log_gt n hn ) ( Nat.pow_le_pow_left hk _ ) |> lt_of_lt_of_le <| Nat.pow_le_pow_right ( by linarith ) <| by nlinarith;

theorem greedy_terminates_in_klogn
    (n k : ℕ) (hn : 0 < n) (hk : 1 < k) :
    ∃ T, T ≤ k * (Nat.log 2 n + 1) ∧ ∀ r, r ≤ n → r / k ^ T = 0 := by
  exact ⟨k * (Nat.log 2 n + 1), le_refl _, fun r hr => by
    rw [Nat.div_eq_zero_iff]
    exact Or.inr (lt_of_le_of_lt hr (k_pow_klogn_gt n k hn hk))⟩