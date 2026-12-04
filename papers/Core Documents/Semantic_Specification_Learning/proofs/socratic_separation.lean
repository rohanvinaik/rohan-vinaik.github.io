import Mathlib
open MeasureTheory Function

theorem target_is_null {Θ : Type*} [MeasurableSpace Θ] (μ : Measure Θ) [NoAtoms μ] (θ : Θ) :
    μ {θ} = 0 := by
  exact measure_singleton θ

theorem membership_cannot_localize {Θ : Type*} [Infinite Θ] (Q : Finset Θ) :
    ∃ θ θ' : Θ, θ ≠ θ' ∧ ∀ x ∈ Q, ((x = θ) ↔ (x = θ')) := by
  have hinf : ((↑Q : Set Θ)ᶜ).Infinite := Q.finite_toSet.infinite_compl
  obtain ⟨θ, hθ, θ', hθ', hne⟩ := hinf.nontrivial
  simp only [Set.mem_compl_iff, Finset.mem_coe] at hθ hθ'
  refine ⟨θ, θ', hne, ?_⟩
  intro x hx
  constructor
  · rintro rfl; exact absurd hx hθ
  · rintro rfl; exact absurd hx hθ'

theorem field_identifies {Θ : Type*} (D : Θ → Θ → ℝ)
    (hz : ∀ θ, D θ θ = 0) (hpos : ∀ θ x, x ≠ θ → 0 < D θ x) :
    Injective D := by
  intro θ₁ θ₂ h
  by_contra hne
  have h1 : D θ₁ θ₂ = D θ₂ θ₂ := congrFun h θ₂
  rw [hz θ₂] at h1
  have h2 : 0 < D θ₁ θ₂ := hpos θ₁ θ₂ (fun heq => hne heq.symm)
  rw [h1] at h2
  exact lt_irrefl 0 h2

/-- A valley witness (the `MNF` class): an atomless measure on an infinite target space, plus a
    non-negative grounded field family with a unique zero at each target's own minimum. -/
structure ValleyWitness (Θ : Type*) [Infinite Θ] [MeasurableSpace Θ] where
  μ : Measure Θ
  [atomless : NoAtoms μ]
  D : Θ → Θ → ℝ
  zero_at_target : ∀ θ, D θ θ = 0
  pos_off_target : ∀ θ x, x ≠ θ → 0 < D θ x

/-- **Socratic separation (assembled core).** On any valley witness the three separation cores hold
    *simultaneously*: (a) every target is measure-zero — PAC's ε-tolerant finite sample cannot pin it
    exactly; (b) finitely many binary membership queries leave two distinct targets indistinguishable —
    the one-signed channel cannot localize the valley bottom; (c) the real-valued grounded field is
    injective in its target — the analog channel carries the identity the binary channel loses. -/
theorem socratic_separation {Θ : Type*} [Infinite Θ] [MeasurableSpace Θ] (W : ValleyWitness Θ) :
    (∀ θ, W.μ {θ} = 0)
    ∧ (∀ Q : Finset Θ, ∃ θ θ' : Θ, θ ≠ θ' ∧ ∀ x ∈ Q, (x = θ ↔ x = θ'))
    ∧ Function.Injective W.D := by
  haveI := W.atomless
  exact ⟨fun θ => target_is_null W.μ θ,
    fun Q => membership_cannot_localize Q,
    field_identifies W.D W.zero_at_target W.pos_off_target⟩
