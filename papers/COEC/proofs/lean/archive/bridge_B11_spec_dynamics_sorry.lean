import Mathlib

/-!
# Bridge Theorem B11: Specification Dynamics as COEC Flow

The iterative test-synthesis loop is a COEC flow semigroup:
1. V(n) = target - killed(n) is a Lyapunov function (non-negative, non-increasing)
2. V(0) = target (start from empty suite)
3. V converges to 0 within target steps (at worst, each step kills >= 1 mutant)

This identifies Mutation Theory Phase 2's synthesis convergence
(testsMonotoneChain + survivorsAntitoneChain + terminationBound)
as a special case of COEC proof_03's Lyapunov convergence.

## Contents
- SpecTrajectory: sequence of test suite states
- SpecTrajectory.lyapunov: Lyapunov function V(n) = target - killed(n)
- spec_dynamics_lyapunov_nonneg: V(n) >= 0
- spec_dynamics_lyapunov_antitone: V(n+1) <= V(n)
- spec_dynamics_initial: V(0) = target
- spec_dynamics_convergence: V(target) = 0 under greedy progress
-/

open MeasureTheory Topology Filter Real

/-- A specification trajectory: sequence of test suite states -/
structure SpecTrajectory where
  /-- Test count at each step -/
  tests_at_step : ℕ → ℕ
  /-- Killed count at each step -/
  killed_at_step : ℕ → ℕ
  /-- Total non-equivalent mutants -/
  target : ℕ
  /-- Tests grow monotonically -/
  tests_monotone : ∀ n, tests_at_step n ≤ tests_at_step (n + 1)
  /-- Killed count grows monotonically -/
  killed_monotone : ∀ n, killed_at_step n ≤ killed_at_step (n + 1)
  /-- Killed is bounded by target -/
  killed_bounded : ∀ n, killed_at_step n ≤ target
  /-- Starting from empty suite -/
  initial : tests_at_step 0 = 0 ∧ killed_at_step 0 = 0

/-- The Lyapunov function for a specification trajectory -/
def SpecTrajectory.lyapunov (traj : SpecTrajectory) (n : ℕ) : ℤ :=
  traj.target - traj.killed_at_step n

/-
**B11: Specification dynamics — Lyapunov non-negativity.**

V(n) = target - killed(n) >= 0 since killed(n) <= target.
-/
theorem spec_dynamics_lyapunov_nonneg (traj : SpecTrajectory) (n : ℕ) :
    0 ≤ traj.lyapunov n := by
  exact sub_nonneg_of_le ( by exact_mod_cast traj.killed_bounded n )

/-
**B11: Specification dynamics — Lyapunov antitone.**

V(n+1) <= V(n) since killed is monotonically non-decreasing.
-/
theorem spec_dynamics_lyapunov_antitone (traj : SpecTrajectory) (n : ℕ) :
    traj.lyapunov (n + 1) ≤ traj.lyapunov n := by
  exact sub_le_sub_left ( mod_cast traj.killed_monotone n ) _

/-
**B11: Specification dynamics — initial condition.**

V(0) = target since killed(0) = 0 (empty suite).
-/
theorem spec_dynamics_initial (traj : SpecTrajectory) :
    traj.lyapunov 0 = traj.target := by
  exact sub_eq_self.mpr ( mod_cast traj.initial.2 )

/-
**B11: Specification dynamics — convergence.**

If each step kills at least one new mutant (the greedy guarantee),
the Lyapunov function reaches 0 within `target` steps.
-/
theorem spec_dynamics_convergence (traj : SpecTrajectory)
    (h_progress : ∀ n, traj.killed_at_step n < traj.target →
      traj.killed_at_step (n + 1) ≥ traj.killed_at_step n + 1) :
    traj.lyapunov traj.target = 0 := by
  -- By definition of `SpecTrajectory`, we know that `killed_at_step` is monotonically non-decreasing.
  have h_killed_monotone : ∀ n, traj.killed_at_step n ≤ traj.killed_at_step (n + 1) := by
    exact traj.killed_monotone;
  -- By definition of `SpecTrajectory`, we know that `killed_at_step` is bounded above by `target`.
  have h_killed_bounded : ∀ n, traj.killed_at_step n ≤ traj.target := by
    exact traj.killed_bounded;
  -- By definition of `SpecTrajectory`, we know that `killed_at_step` is bounded below by `n`.
  have h_killed_ge_n : ∀ n, n ≤ traj.target → n ≤ traj.killed_at_step n := by
    intro n hn;
    induction' n with n ih;
    · exact Nat.zero_le _;
    · grind;
  grind +locals