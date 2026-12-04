import Mathlib

/-- The single-step relation: change one coordinate to a value with the same class. -/
private def gseStep {ι σ κ : Type*} (cls : σ → κ) : (ι → σ) → (ι → σ) → Prop :=
  fun a b => ∃ i, cls (a i) = cls (b i) ∧ ∀ j, j ≠ i → a j = b j

/-
Forward direction: any reachable state has the same class at every coordinate.
-/
private theorem gse_reachable_preserves_class
    {ι σ κ : Type*} (cls : σ → κ) (r0 r : ι → σ)
    (h : Relation.ReflTransGen (gseStep cls) r0 r) :
    ∀ i, cls (r i) = cls (r0 i) := by
  intro i;
  induction h;
  · rfl;
  · rename_i h₁ h₂ h₃;
    obtain ⟨ j, hj₁, hj₂ ⟩ := h₂;
    by_cases hi : i = j <;> aesop

/-
Backward direction: any state with the same class at every coordinate is reachable.
-/
private theorem gse_same_class_reachable
    {ι σ κ : Type*} [Fintype ι] [DecidableEq ι] [DecidableEq σ] (cls : σ → κ)
    (a b : ι → σ) (h : ∀ i, cls (a i) = cls (b i)) :
    Relation.ReflTransGen (gseStep cls) a b := by
  -- We'll use induction on the size of the set of coordinates where $a$ and $b$ differ.
  have h_ind : ∀ S : Finset ι, (∀ i ∈ S, a i ≠ b i) → (Relation.ReflTransGen (gseStep cls) a (fun i => if i ∈ S then b i else a i)) := by
    intro S;
    induction' S using Finset.induction with i S hiS ih;
    · aesop;
    · grind +locals;
  convert h_ind ( Finset.univ.filter fun i => a i ≠ b i ) fun i hi => Finset.mem_filter.mp hi |>.2 using 1 ; aesop;

theorem gse_enumeration_complete
    {ι σ κ : Type*} [Fintype ι] [DecidableEq ι] [DecidableEq σ]
    (cls : σ → κ) (r0 : ι → σ) :
    {r | Relation.ReflTransGen
          (fun a b => ∃ i, cls (a i) = cls (b i) ∧ ∀ j, j ≠ i → a j = b j) r0 r}
      = {r | ∀ i, cls (r i) = cls (r0 i)} := by
  ext r
  simp only [Set.mem_setOf_eq]
  constructor
  · intro h
    exact gse_reachable_preserves_class cls r0 r h
  · intro h
    exact (gse_same_class_reachable cls r0 r (fun i => (h i).symm)).mono (fun _ _ hh => hh)