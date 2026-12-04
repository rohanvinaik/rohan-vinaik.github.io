# Summary of changes
I filled in the sorry in `residual_greedy_terminates.lean`, but first had to correct the statement: the original hypothesis `hk : 0 < k` is too weak — when k = 1, `k^T = 1` for all T, so `r / 1 = r ≠ 0` for any `r ≥ 1`, making the theorem false. I strengthened it to `hk : 1 < k`.

The corrected and fully proven theorem uses the witness `T = k * (Nat.log 2 n + 1)` as you requested, and shows `r / k^T = 0` via `Nat.div_eq_zero_iff` by proving `k^T > n`:

1. **`pow_log_gt`**: `n < 2^(Nat.log 2 n + 1)` — from `Nat.lt_pow_succ_log_self`.
2. **`k_pow_klogn_gt`**: `n < k^(k * (Nat.log 2 n + 1))` — chains the above with `k ≥ 2` to get `2^(log₂n+1) ≤ k^(log₂n+1) ≤ k^(k·(log₂n+1))`.
3. **`greedy_terminates_in_klogn`**: The main theorem uses `Nat.div_eq_zero_iff` and the bound above.

The original (false) statement is preserved in a block comment with an explanation. The file builds cleanly with no warnings and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`).