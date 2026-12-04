import Mathlib
open Set

universe u
def Mov (p : R → R) : Set R := {r | p r ≠ r}

def ScoreAt (I : Set R) (O : Finset R) (F : Set (Set R)) : Prop :=
  ∀ S ∈ F, (S ∩ I).Nonempty → ∃ b ∈ O, b ∈ S

def Complete (Pi Gamma : Set (Set R)) : Prop :=
  ∀ (I : Set R) (O : Finset R), (↑O : Set R) ⊆ I → ScoreAt I O Pi → ScoreAt I O Gamma

def ProgScore (Pi : Set (R → R)) {D : Type*} (f : D → R) (T : Finset D) : Prop :=
  ∀ p ∈ Pi, (Mov p ∩ Set.range f).Nonempty → ∃ x ∈ T, p (f x) ≠ f x

def ProgComplete (Pi Gamma : Set (R → R)) : Prop :=
  ∀ (D : Type u) (f : D → R) (T : Finset D), ProgScore Pi f T → ProgScore Gamma f T

def DetW {Ω : Type*} (ω : R → Ω) (p : R → R) : Set R := {r | ω (p r) ≠ ω r}

theorem pseudo_tested_iff {Ω : Type*} (ω : R → Ω) (c : R) (I : Set R) (O : Finset R) :
    (DetW ω (fun _ => c) ∩ (↑O : Set R) = ∅ ∧ (DetW ω (fun _ => c) ∩ I).Nonempty) ↔
      ((↑O : Set R) ⊆ ω ⁻¹' {ω c} ∧ ¬ I ⊆ ω ⁻¹' {ω c}) := by
  simp only [DetW, Set.eq_empty_iff_forall_notMem, Set.mem_inter_iff, Set.mem_setOf_eq,
    Set.nonempty_def, Set.subset_def, Set.mem_preimage, Set.mem_singleton_iff, not_forall]
  constructor
  · rintro ⟨h1, x, hx, hxI⟩
    refine ⟨fun r hr => ?_, x, hxI, fun h => hx h.symm⟩
    by_contra h
    exact h1 r ⟨fun h' => h h'.symm, hr⟩
  · rintro ⟨h1, x, hxI, hx⟩
    exact ⟨fun r ⟨hne, hr⟩ => hne (h1 r hr).symm, x, fun h => hx h.symm, hxI⟩
