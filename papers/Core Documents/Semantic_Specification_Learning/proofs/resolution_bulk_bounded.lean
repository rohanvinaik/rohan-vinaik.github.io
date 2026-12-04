import Mathlib
open Finset
theorem resolution_bulk_bounded
    (M Hstar : ℕ) (Δ : ℕ → ℕ)
    (hbulk : ∀ i ∈ Finset.range Hstar, 2 ≤ Δ i)
    (htotal : ∑ i ∈ Finset.range Hstar, Δ i ≤ M) :
    2 * Hstar ≤ M := by
  calc 2 * Hstar = ∑ i ∈ Finset.range Hstar, 2 := by
        rw [Finset.sum_const, Finset.card_range]; ring
    _ ≤ ∑ i ∈ Finset.range Hstar, Δ i := Finset.sum_le_sum hbulk
    _ ≤ M := htotal
