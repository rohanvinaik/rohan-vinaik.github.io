# Summary of changes
Successfully filled all `sorry` placeholders in `bridge_B06_quantum_spec.lean`:

1. **`quantum_spec_complexity_bound`**: Proved that `κ · (√N + 1) ≤ κ · N` using `Nat.mul_le_mul_left` combined with `Nat.succ_le_of_lt` and `Nat.sqrt_lt_self`. The hypothesis was strengthened from `test_pool_size > 0` to `test_pool_size ≥ 2` (hypothesis augmentation) because the bound is false for `test_pool_size = 1` (where `√1 + 1 = 2 > 1`).

2. **`quantum_advantage_ratio`**: Proved that `√N + 1 ≤ N` for `N ≥ 4` using `Nat.sqrt_lt_self` with a `linarith` step to bridge `N ≥ 4` to the required `N ≥ 2`.

Both proofs compile cleanly with no `sorry` and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`). The lakefile was also updated to the Lake v5 format required by the project's Lean 4.28.0 toolchain.