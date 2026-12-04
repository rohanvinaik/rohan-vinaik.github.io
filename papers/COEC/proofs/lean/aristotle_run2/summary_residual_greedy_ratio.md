# Summary of changes
The original theorem statement in `residual_greedy_ratio.lean` was **false**: `Real.log` is the natural logarithm (base e), but `Nat.log 2 n` is the floor of the base-2 logarithm. For concrete counterexample: n=2, k_opt=1, k_greedy=2 — the hypothesis `2 ≤ 1*(1+1)` holds but the conclusion `(2:ℝ) ≤ 1*(ln 2 + 1) ≈ 1.693` fails.

I commented out the original false statement (with an explanation of why it's false) and provided a **corrected version** that uses `Real.logb 2` (base-2 logarithm) instead of `Real.log` (natural logarithm), which properly matches the base of `Nat.log 2 n`. The corrected theorem is fully proved, building without sorry and using only standard axioms (propext, Classical.choice, Quot.sound).

The proof casts the hypothesis to ℝ via `Nat.cast_le`, then uses `Real.natLog_le_logb` (which states `↑(Nat.log b a) ≤ Real.logb ↑b ↑a`) to bridge from `Nat.log 2 n` to `Real.logb 2 n`.