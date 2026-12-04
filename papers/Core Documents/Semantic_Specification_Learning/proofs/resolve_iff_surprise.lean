import Mathlib
open Finset
noncomputable def survivingDOF {D : ℕ} (lam : Fin D → ℝ) (t : ℝ) : ℕ :=
  (Finset.univ.filter (fun i => lam i < t)).card

/-- Resolving the `i`-th mode at threshold `τ` is equivalent to the "surprise" form of the
same condition, obtained by halving both sides.

Note: the hypothesis `hτ : 0 < τ` is part of the requested statement but turns out to be
unnecessary, since the equivalence is just a scaling by `1/2`. -/
theorem resolve_iff_surprise {D : ℕ} (lam : Fin D → ℝ) (i : Fin D) (τ : ℝ) (hτ : 0 < τ) :
    (1 / τ ^ 2 ≤ lam i) ↔ (1 / (2 * τ ^ 2) ≤ (1 / 2) * lam i) := by
  have h : 1 / (2 * τ ^ 2) = (1 / 2) * (1 / τ ^ 2) := by ring
  rw [h]
  constructor <;> intro hh <;> linarith
