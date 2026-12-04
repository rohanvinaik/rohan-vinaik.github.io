import Mathlib
open Finset
theorem marginal_antitone {ι α : Type*} [DecidableEq ι] [DecidableEq α] (cover : ι → Finset α)
    (S T : Finset ι) (v : ι) (hST : S ⊆ T) :
    (cover v \ (T.biUnion cover)).card ≤ (cover v \ (S.biUnion cover)).card := by
  apply Finset.card_le_card
  apply Finset.sdiff_subset_sdiff (Finset.Subset.refl _)
  exact Finset.biUnion_subset_biUnion_of_subset_left cover hST
