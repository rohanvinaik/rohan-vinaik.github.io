import Mathlib

open Finset

theorem coverage_submodular {ι α : Type*} [DecidableEq ι] [DecidableEq α] (cover : ι → Finset α)
    (S T : Finset ι) (v : ι) (hST : S ⊆ T) :
    ((insert v T).biUnion cover).card + (S.biUnion cover).card ≤
      ((insert v S).biUnion cover).card + (T.biUnion cover).card := by
  have h_card_union : (Finset.biUnion (insert v T) cover).card + (Finset.biUnion S cover).card = (Finset.biUnion T cover).card + (Finset.biUnion S cover).card + (cover v \ Finset.biUnion T cover).card := by
    rw [ show ( insert v T ).biUnion cover = ( T.biUnion cover ) ∪ ( cover v ) from ?_, Finset.card_union ]; all_goals grind;
  have h_card_union_S : (Finset.biUnion (insert v S) cover).card ≥ (Finset.biUnion S cover).card + (cover v \ Finset.biUnion S cover).card := by
    rw [ ← Finset.card_union_of_disjoint ];
    · exact Finset.card_le_card fun x hx => by aesop;
    · exact Finset.disjoint_sdiff;
  linarith [ show # ( cover v \ Finset.biUnion T cover ) ≤ # ( cover v \ Finset.biUnion S cover ) by exact Finset.card_le_card fun x hx => by aesop ]