import Mathlib
open MeasureTheory Function
theorem field_identifies {Θ : Type*} (D : Θ → Θ → ℝ)
    (hz : ∀ θ, D θ θ = 0) (hpos : ∀ θ x, x ≠ θ → 0 < D θ x) :
    Injective D := by
  intro a b hab
  by_contra hne
  have h1 : D a b = D b b := congrFun hab b
  have h2 : 0 < D a b := hpos a b (fun h => hne h.symm)
  rw [h1, hz b] at h2
  exact lt_irrefl 0 h2
