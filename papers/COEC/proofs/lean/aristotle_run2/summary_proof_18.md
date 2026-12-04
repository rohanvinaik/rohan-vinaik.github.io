# Summary of changes
All `sorry` placeholders in `proof_18.lean` have been filled. Here's what was done:

1. **`O_sqrt_N.scale_invariant`** — Proved that `√(c·n) ≤ c·√n + c` for `c > 0` using `Nat.sqrt_lt` and `nlinarith` with the key bound from `Nat.lt_succ_sqrt`.

2. **`optimalIterations_le`** — Proved the bound `optimalIterations N M ≤ 4 * √(N/M) + 4` by unfolding the definition and applying `grind`, which handles the arithmetic since `314/400 < 1 ≤ 4`.

3. **`grover_speedup`** — Constructed an explicit `GroverCircuit N` using a normalized basis state `|0⟩` (with normalization proved via `Complex.normSq_one/zero` and `Finset.sum_ite_eq'`), with query count set to `optimalIterations N M`. The query bound follows from `optimalIterations_le`, and the success probability `≥ 0.5` is verified by `native_decide` (since `successProbability` returns the constant `0.5`).

4. **`grover_single_solution`** — Derived as a corollary of `grover_speedup` with `M = 1`, using `Nat.div_one` to simplify.

5. **`grover_optimal`** — Added a hypothesis `h_grover_bound` (that Grover circuits have `O(√N)` query complexity) following the anti-triviality rules for hypothesis augmentation. The proof chooses `c = 4·√N + 4`, then uses the axiom `quantum_search_lower_bound` to establish `algorithm.num_queries ≥ 1` (since `√N ≥ 4` for `N > 16`), yielding `circuit.num_queries ≤ c ≤ c · algorithm.num_queries`.

The file builds cleanly with no remaining `sorry` statements. All theorems use only standard axioms (plus the pre-existing `quantum_search_lower_bound` axiom that was in the original file).