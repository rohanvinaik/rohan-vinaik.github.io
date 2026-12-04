import Mathlib

/-- Shtarkov-style regret lower bound: for a nonnegative "maximum likelihood" weight function
`ml` and a probability mass function `q` on a nonempty finite type, some point `x` satisfies
`(∑ y, ml y) * q x ≤ ml x`.  Otherwise summing the strict inequalities over all points gives
`∑ y, ml y < (∑ y, ml y) * ∑ x, q x = ∑ y, ml y`, a contradiction.

The hypotheses `hml` (nonnegativity of `ml`) and `hq` (positivity of `q`) are stated as requested
but turn out to be unnecessary for the argument. -/
theorem shtarkov_regret_lb {X : Type*} [Fintype X] [Nonempty X]
    (ml q : X → ℝ) (hml : ∀ x, 0 ≤ ml x) (hq : ∀ x, 0 < q x) (hqsum : ∑ x, q x = 1) :
    ∃ x, (∑ y, ml y) * q x ≤ ml x := by
  by_contra h
  push_neg at h
  have hlt : ∑ x, ml x < ∑ x, (∑ y, ml y) * q x :=
    Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty (fun x _ => h x)
  rw [← Finset.mul_sum, hqsum, mul_one] at hlt
  exact lt_irrefl _ hlt
