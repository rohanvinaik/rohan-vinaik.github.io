import Mathlib

/-- Enumerating the states reachable from `r0` by single steps along a symmetric generating
set `S` of `G` yields exactly the `G`-orbit of `r0`. -/
theorem enumeration_sound_complete {G R : Type*} [Group G] [MulAction G R]
    (S : Set G) (hsym : ∀ g ∈ S, g⁻¹ ∈ S) (hgen : Subgroup.closure S = ⊤) (r0 : R) :
    {r | Relation.ReflTransGen (fun a b => ∃ s ∈ S, b = s • a) r0 r} = MulAction.orbit G r0 := by
  set step : R → R → Prop := fun a b => ∃ s ∈ S, b = s • a with hstepdef
  have hstepsymm : Symmetric step := by
    rintro a b ⟨s, hs, rfl⟩
    exact ⟨s⁻¹, hsym s hs, by simp⟩
  have hsymm : Symmetric (Relation.ReflTransGen step) :=
    Relation.ReflTransGen.symmetric hstepsymm
  -- the subgroup of elements that move every point within its reachability class
  let T : Subgroup G :=
    { carrier := {g : G | ∀ r : R, Relation.ReflTransGen step r (g • r)}
      one_mem' := by intro r; simpa using Relation.ReflTransGen.refl
      mul_mem' := by
        intro a b ha hb r
        refine (hb r).trans ?_
        simpa [mul_smul] using ha (b • r)
      inv_mem' := by
        intro a ha r
        have h := ha (a⁻¹ • r)
        rw [smul_inv_smul] at h
        exact hsymm h }
  have hS : S ⊆ (T : Set G) := fun s hs r =>
    Relation.ReflTransGen.single ⟨s, hs, rfl⟩
  have hT : T = ⊤ := by
    refine top_le_iff.mp ?_
    rw [← hgen]
    exact (Subgroup.closure_le T).2 hS
  ext r
  constructor
  · intro hr
    induction hr with
    | refl => exact ⟨1, by simp⟩
    | tail _ hbc ih =>
        obtain ⟨g, hg⟩ := ih
        obtain ⟨s, _, rfl⟩ := hbc
        exact ⟨s * g, by simp only [mul_smul]; rw [show g • r0 = _ from hg]⟩
  · rintro ⟨g, rfl⟩
    have hgT : g ∈ T := hT ▸ Subgroup.mem_top g
    exact hgT r0

#print axioms enumeration_sound_complete
