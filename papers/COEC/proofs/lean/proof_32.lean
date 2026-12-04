import Mathlib

open MeasureTheory Function

/-- **Claim (c) — the core.** The valley field family — `D θ` non-negative with its unique zero-minimum
at `θ` (`D θ θ = 0`, `D θ x > 0` for `x ≠ θ`) — is INJECTIVE in its target: distinct targets have
distinct fields. So real-valued access to the grounded field carries the identity that the binary
membership channel provably loses (`membership_cannot_localize`, Claim (b)). This is the exact dual of
(b): a real answer channel identifies the valley bottom where a one-signed binary channel cannot.

The finite-step *descent* that reaches `θ` from the field's value + gradient (under a
Łojasiewicz / local-strong-convexity assumption) is the analysis layer on top of this identity core;
it is realized empirically by Phase 3 (gradient descent on the mass-weighted CC-defect converging to the
Moulton central configuration). -/
theorem field_identifies {Θ : Type*} (D : Θ → Θ → ℝ)
    (hz : ∀ θ, D θ θ = 0) (hpos : ∀ θ x, x ≠ θ → 0 < D θ x) :
    Injective D := by
  sorry
