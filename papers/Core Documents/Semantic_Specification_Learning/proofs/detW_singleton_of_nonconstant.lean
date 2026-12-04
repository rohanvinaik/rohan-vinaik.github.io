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

theorem detW_singleton_of_nonconstant {Ω : Type*} (ω : R → Ω)
    (hω : ∃ r₁ r₂ : R, ω r₁ ≠ ω r₂) (b : R) : ∃ p : R → R, DetW ω p = {b} := by
  classical
  obtain ⟨r₁, r₂, h⟩ := hω
  have hc : ∃ c : R, ω c ≠ ω b := by
    by_contra hcon
    push_neg at hcon
    exact h ((hcon r₁).trans (hcon r₂).symm)
  obtain ⟨c, hcb⟩ := hc
  refine ⟨fun r => if r = b then c else r, ?_⟩
  ext r
  by_cases hr : r = b <;> simp [DetW, hr, hcb]
