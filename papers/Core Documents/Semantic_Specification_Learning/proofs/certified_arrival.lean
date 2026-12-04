import Mathlib

/-- If `g` vanishes at `θ` and is strictly positive everywhere else, then the
zero set of `g` is exactly `{θ}`. -/
theorem certified_arrival {X : Type*} (g : X → ℝ) (θ : X)
    (hz : g θ = 0) (hpos : ∀ x, x ≠ θ → 0 < g x) :
    ∀ x, g x = 0 ↔ x = θ := by
  intro x
  constructor
  · intro hx
    by_contra hne
    exact (hpos x hne).ne' hx
  · rintro rfl
    exact hz
