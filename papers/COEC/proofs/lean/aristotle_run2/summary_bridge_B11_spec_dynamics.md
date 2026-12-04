# Summary of changes
All four sorry placeholders in `bridge_B11_spec_dynamics.lean` have been filled with verified proofs:

1. **`spec_dynamics_lyapunov_nonneg`**: V(n) ≥ 0, proved using `sub_nonneg_of_le` with `killed_bounded`.
2. **`spec_dynamics_lyapunov_antitone`**: V(n+1) ≤ V(n), proved using `sub_le_sub_left` with `killed_monotone`.
3. **`spec_dynamics_initial`**: V(0) = target, proved using `sub_eq_self` with `initial.2` (killed(0) = 0).
4. **`spec_dynamics_convergence`**: V(target) = 0 under greedy progress, proved by strong induction showing killed(n) ≥ n for all n ≤ target, using `h_progress` and `killed_monotone`.

The project builds successfully with no sorries and no warnings. The lakefile was also updated to be compatible with Lake v5.0.0 format (required by Lean 4.28.0).