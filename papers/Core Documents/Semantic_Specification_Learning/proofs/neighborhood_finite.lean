import Mathlib

/-- If `gen` is finitely branching and has no infinite forward chains, then the set of
points reachable from a single point `r` is finite. -/
theorem reachable_finite {X : Type*} (gen : X → X → Prop)
    (hbranch : ∀ r : X, {r' | gen r r'}.Finite)
    (hwf : WellFounded (fun a b : X => gen b a)) (r : X) :
    {r' | Relation.ReflTransGen gen r r'}.Finite := by
  induction r using hwf.induction with
  | _ r ih =>
    have hsub : {r' | Relation.ReflTransGen gen r r'} ⊆
        insert r (⋃ c ∈ {c | gen r c}, {r' | Relation.ReflTransGen gen c r'}) := by
      intro x hx
      rcases Relation.ReflTransGen.cases_head hx with h | ⟨c, hc, hcx⟩
      · exact Set.mem_insert_iff.2 (Or.inl h.symm)
      · refine Set.mem_insert_iff.2 (Or.inr ?_)
        simp only [Set.mem_iUnion, Set.mem_setOf_eq]
        exact ⟨c, hc, hcx⟩
    exact Set.Finite.subset
      (((hbranch r).biUnion (fun c hc => ih c hc)).insert r) hsub

theorem neighborhood_finite {X : Type*} (gen : X → X → Prop)
    (hbranch : ∀ r : X, {r' | gen r r'}.Finite)
    (hwf : WellFounded (fun a b : X => gen b a))
    (seed : Finset X) :
    {r : X | ∃ s ∈ seed, Relation.ReflTransGen gen s r}.Finite := by
  have h : {r : X | ∃ s ∈ seed, Relation.ReflTransGen gen s r}
      = ⋃ s ∈ (seed : Set X), {r | Relation.ReflTransGen gen s r} := by
    ext x
    simp
  rw [h]
  exact seed.finite_toSet.biUnion fun s _ => reachable_finite gen hbranch hwf s
