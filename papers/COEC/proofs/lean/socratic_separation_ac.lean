import Mathlib

open MeasureTheory Function

/-!
# Socratic Separation — Claims (a) and (c)

Companions to `socratic_separation_b.lean` (Claim (b), proved). Together the three are the separation
theorem of `Semantic_Specification_Learning/04_SOCRATIC_SEPARATION.md`.
-/

/-- **Claim (a) — the measure-theoretic half.** Under an ATOMLESS sampling distribution the exact target
`{θ}` is a null set. So a finite i.i.d. sample avoids it almost surely, and the labeled sample is
a.s. all-negative — whereupon `membership_cannot_localize` (finitely many misses leave two distinct
targets consistent) says no PAC sample identifies `θ` exactly. PAC is ε-tolerant and measure-zero-blind:
it can approach `θ` in distribution but cannot pin the null-set target. -/
theorem target_is_null {Θ : Type*} [MeasurableSpace Θ] (μ : Measure Θ) [NoAtoms μ] (θ : Θ) :
    μ {θ} = 0 := measure_singleton θ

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
  intro a b hab
  by_contra hne
  have h1 : D a b = 0 := (congrFun hab b).trans (hz b)
  have h2 : 0 < D a b := hpos a b (fun h => hne h.symm)
  exact absurd h1 h2.ne'

#print axioms target_is_null
#print axioms field_identifies
