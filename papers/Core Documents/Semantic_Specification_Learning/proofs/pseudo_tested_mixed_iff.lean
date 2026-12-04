import Mathlib
open Set
def Mov (p : R → R) : Set R := {r | p r ≠ r}

def DetW {Ω : Type*} (ω : R → Ω) (p : R → R) : Set R := {r | ω (p r) ≠ ω r}

theorem pseudo_tested_mixed_iff {Ω : Type*} (ω : R → Ω) (c : R) (I : Set R) (O : Finset R) :
    (DetW ω (fun _ => c) ∩ (↑O : Set R) = ∅ ∧ (Mov (fun _ => c) ∩ I).Nonempty) ↔
      ((↑O : Set R) ⊆ ω ⁻¹' {ω c} ∧ ¬ I ⊆ ({c} : Set R)) := by
  rw [Set.eq_empty_iff_forall_notMem, Set.not_subset]
  constructor
  · rintro ⟨h1, r, hr1, hr2⟩
    refine ⟨fun x hx => ?_, r, hr2, fun h => hr1 (Set.mem_singleton_iff.mp h).symm⟩
    by_contra hne
    exact h1 x ⟨fun h => hne (by simpa using h.symm), hx⟩
  · rintro ⟨h1, r, hr, hrc⟩
    refine ⟨?_, r, fun h => hrc (Set.mem_singleton_iff.mpr h.symm), hr⟩
    rintro x ⟨hx1, hx2⟩
    exact hx1 (by simpa using (h1 hx2).symm)
