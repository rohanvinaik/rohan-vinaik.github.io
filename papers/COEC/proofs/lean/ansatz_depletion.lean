import Mathlib

open Real

/-
**Depletion-time lemma (the tractable Pesin core).** With error growing exponentially at the Lyapunov
rate `lam` from initial scale `σ`, the predictability horizon — the time the error reaches system size `L`
(the bounded attractor's finite entropy, where the predictive-information budget is spent) — is exactly
`(1/lam)·log(L/σ)`. This is the equation behind "the certificate spends predictive bits at rate lam." The
identity `lam = h_KS` (Pesin) is cited classically; `band-rate ≥ lam` is characterized empirically
(Ephemeris E-info). See Ansatz/VISION.md → "The Ports to Physics".
-/
theorem depletion_time {σ L lam t : ℝ} (hσ : 0 < σ) (hL : 0 < L) (hlam : lam ≠ 0) :
    σ * Real.exp (lam * t) = L ↔ t = (1 / lam) * Real.log (L / σ) := by
  constructor <;> intro h <;> rw [ one_div ] at *;
  · rw [ ← h, mul_div_cancel_left₀ _ hσ.ne', Real.log_exp, inv_mul_eq_div, mul_div_cancel_left₀ _ hlam ];
  · rw [ h, inv_mul_eq_div, mul_div_cancel₀ _ hlam, Real.exp_log ( div_pos hL hσ ), mul_div_cancel₀ _ hσ.ne' ]