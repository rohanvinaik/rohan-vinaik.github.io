import Mathlib
open Real

/-- Geometric contraction bound: if `gap` contracts by the factor
`1 - 1/((d+1)k)` at each step and `gap 0 ≤ opt`, then after `k` steps
`opt - gap k ≥ (1 - exp (-1/(d+1))) * opt`.
The hypothesis `hgap_nonneg` is part of the requested statement but is not
needed for the proof. -/
theorem bridge_curvature_bound
    (d k : ℕ) (hk : 0 < k) (opt : ℝ) (hopt : 0 ≤ opt)
    (gap : ℕ → ℝ)
    (hgap0 : gap 0 ≤ opt)
    (hgap_nonneg : ∀ i, 0 ≤ gap i)
    (hcontract : ∀ i, gap (i + 1) ≤ (1 - 1 / (((d : ℝ) + 1) * (k : ℝ))) * gap i) :
    opt - gap k ≥ (1 - Real.exp (-(1 / ((d : ℝ) + 1)))) * opt := by
  have hk' : (0:ℝ) < (k:ℝ) := by exact_mod_cast hk
  have hd : (0:ℝ) < (d:ℝ) + 1 := by positivity
  have hk1 : (1:ℝ) ≤ (k:ℝ) := by exact_mod_cast hk
  have hd1 : (1:ℝ) ≤ (d:ℝ) + 1 := by simp
  have hdk : (1:ℝ) ≤ ((d:ℝ) + 1) * (k:ℝ) := by nlinarith
  set c : ℝ := 1 - 1 / (((d:ℝ) + 1) * (k:ℝ)) with hc
  -- The contraction factor is nonnegative.
  have hc0 : 0 ≤ c := by
    have h : 1 / (((d:ℝ) + 1) * (k:ℝ)) ≤ 1 := by
      rw [div_le_one (by positivity)]; exact hdk
    rw [hc]; linarith
  -- Iterating the contraction inequality.
  have key : ∀ i, gap i ≤ c ^ i * gap 0 := by
    intro i
    induction i with
    | zero => simp
    | succ n ih =>
      calc gap (n + 1) ≤ c * gap n := hcontract n
        _ ≤ c * (c ^ n * gap 0) := mul_le_mul_of_nonneg_left ih hc0
        _ = c ^ (n + 1) * gap 0 := by ring
  have h1 : gap k ≤ c ^ k * opt := by
    have hkey := key k
    nlinarith [pow_nonneg hc0 k]
  -- `1 - x ≤ exp (-x)` raised to the `k`-th power.
  have h2 : c ^ k ≤ Real.exp (-(1 / ((d:ℝ) + 1))) := by
    have hstep : c ≤ Real.exp (-(1 / (((d:ℝ) + 1) * (k:ℝ)))) := by
      have := Real.add_one_le_exp (-(1 / (((d:ℝ) + 1) * (k:ℝ))))
      rw [hc]; linarith
    calc c ^ k ≤ (Real.exp (-(1 / (((d:ℝ) + 1) * (k:ℝ))))) ^ k :=
          pow_le_pow_left₀ hc0 hstep k
      _ = Real.exp (-(1 / ((d:ℝ) + 1))) := by
          rw [← Real.exp_nat_mul]
          congr 1
          field_simp
  nlinarith [pow_nonneg hc0 k]
