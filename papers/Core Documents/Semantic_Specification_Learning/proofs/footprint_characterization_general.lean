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

theorem footprint_characterization_general (Pi Gamma : Set (Set R)) :
    Complete Pi Gamma ↔ ∀ t ∈ Gamma, ∀ b ∈ t, ∀ F : Finset R,
      Disjoint (↑F : Set R) t → ∃ s ∈ Pi, b ∈ s ∧ Disjoint s (↑F : Set R) := by
  constructor
  · -- Completeness gives the footprint condition: test it on `I = insert b F` with output `F`.
    intro hC t ht b hb F hF
    by_contra hcon
    push_neg at hcon
    have hscore : ScoreAt (insert b (↑F : Set R)) F Pi := by
      intro s hs hne
      by_cases hbs : b ∈ s
      · obtain ⟨x, hxs, hxF⟩ := Set.not_disjoint_iff.mp (hcon s hs hbs)
        exact ⟨x, by simpa using hxF, hxs⟩
      · obtain ⟨x, hxs, hxI⟩ := hne
        rcases hxI with rfl | hxF
        · exact absurd hxs hbs
        · exact ⟨x, by simpa using hxF, hxs⟩
    have hG := hC (insert b (↑F : Set R)) F (fun x hx => Set.mem_insert_of_mem _ hx) hscore
    obtain ⟨y, hyF, hyt⟩ := hG t ht ⟨b, hb, Set.mem_insert _ _⟩
    exact (Set.disjoint_left.mp hF (by simpa using hyF)) hyt
  · -- Conversely, the footprint condition implies completeness.
    intro h I O hOI hPi t ht hne
    by_contra hcon
    push_neg at hcon
    have hdisj : Disjoint (↑O : Set R) t := by
      rw [Set.disjoint_left]
      intro x hx hxt
      exact hcon x (by simpa using hx) hxt
    obtain ⟨b, hbt, hbI⟩ := hne
    obtain ⟨s, hs, hbs, hsO⟩ := h t ht b hbt O hdisj
    obtain ⟨y, hyO, hys⟩ := hPi s hs ⟨b, hbs, hbI⟩
    exact (Set.disjoint_left.mp hsO hys) (by simpa using hyO)
