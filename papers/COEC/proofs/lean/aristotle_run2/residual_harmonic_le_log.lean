import Mathlib

open Finset Real

noncomputable def harmonicNumber (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (1 : ℝ) / (↑i + 1)

theorem harmonicNumber_le_log_plus_one (n : ℕ) (hn : 1 ≤ n) :
    harmonicNumber n ≤ Real.log ↑n + 1 := by
  induction' hn with k hk;
  · norm_num [ harmonicNumber ];
  · -- We'll use the fact that $\frac{1}{k+1} \leq \int_{k}^{k+1} \frac{1}{x} \, dx$.
    have h_integral : 1 / (k + 1 : ℝ) ≤ Real.log (k + 1) - Real.log k := by
      have := exists_deriv_eq_slope Real.log ( show ( k : ℝ ) < k + 1 by norm_num );
      exact this ( continuousOn_of_forall_continuousAt fun x hx => Real.continuousAt_log <| ne_of_gt <| lt_of_lt_of_le ( Nat.cast_pos.mpr hk ) hx.1 ) ( fun x hx => DifferentiableAt.differentiableWithinAt <| Real.differentiableAt_log <| ne_of_gt <| lt_of_lt_of_le ( Nat.cast_pos.mpr hk ) hx.1.le ) |> fun ⟨ x, hx₁, hx₂ ⟩ => by rw [ eq_div_iff ] at hx₂ <;> norm_num at * ; nlinarith [ inv_pos.mpr ( show 0 < x by linarith ), inv_pos.mpr ( show 0 < ( k:ℝ ) + 1 by linarith ), mul_inv_cancel₀ ( ne_of_gt ( show 0 < x by linarith ) ), mul_inv_cancel₀ ( ne_of_gt ( show 0 < ( k:ℝ ) + 1 by linarith ) ), hx₁.1, hx₁.2 ] ;
    unfold harmonicNumber at * ; norm_num [ Finset.sum_range_succ ] at * ; linarith