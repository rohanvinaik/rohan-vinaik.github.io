import Mathlib

/-- If `0 ≤ D n` for all `n` and `D (n+1) ≤ rho * D n` with `0 ≤ rho < 1`, then
`D n ≤ rho ^ n * D 0`. -/
theorem socratic_descent_le_pow (rho : ℝ) (hrho0 : 0 ≤ rho)
    (D : ℕ → ℝ) (hstep : ∀ n, D (n + 1) ≤ rho * D n) (n : ℕ) :
    D n ≤ rho ^ n * D 0 := by
  induction n with
  | zero => simp
  | succ k ih =>
      calc D (k + 1) ≤ rho * D k := hstep k
        _ ≤ rho * (rho ^ k * D 0) := by
            exact mul_le_mul_of_nonneg_left ih hrho0
        _ = rho ^ (k + 1) * D 0 := by ring

theorem socratic_descent_converges (rho : ℝ) (hrho0 : 0 ≤ rho) (hrho1 : rho < 1)
    (D : ℕ → ℝ) (hDnn : ∀ n, 0 ≤ D n)
    (hstep : ∀ n, D (n + 1) ≤ rho * D n) :
    Filter.Tendsto D Filter.atTop (nhds 0) := by
  have hpow : Filter.Tendsto (fun n : ℕ => rho ^ n * D 0) Filter.atTop (nhds 0) := by
    have := tendsto_pow_atTop_nhds_zero_of_lt_one hrho0 hrho1
    simpa using this.mul_const (D 0)
  exact squeeze_zero hDnn (socratic_descent_le_pow rho hrho0 D hstep) hpow
