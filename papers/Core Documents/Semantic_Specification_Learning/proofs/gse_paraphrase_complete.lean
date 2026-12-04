import Mathlib
theorem gse_paraphrase_complete
    {T M : Type*} (D : T → M) (rel : T → T → Prop) (nf : T → T)
    (hsound : ∀ a b, rel a b → D a = D b)
    (hreach : ∀ t, Relation.ReflTransGen rel t (nf t))
    (hconf : ∀ a b, D a = D b → nf a = nf b)
    (r0 : T) :
    {t | Relation.ReflTransGen (fun a b => rel a b ∨ rel b a) r0 t}
      = {t | D t = D r0} := by
  have hsym : Symmetric (fun a b => rel a b ∨ rel b a) := by
    intro a b h; exact h.symm
  have hDpres : ∀ a b, Relation.ReflTransGen (fun a b => rel a b ∨ rel b a) a b → D a = D b := by
    intro a b h
    induction h with
    | refl => rfl
    | tail _ hstep ih =>
      rcases hstep with hh | hh
      · rw [ih]; exact hsound _ _ hh
      · rw [ih]; exact (hsound _ _ hh).symm
  ext t
  simp only [Set.mem_setOf_eq]
  constructor
  · intro h; exact (hDpres r0 t h).symm
  · intro h
    have hnf : nf t = nf r0 := hconf t r0 h
    have h1 : Relation.ReflTransGen (fun a b => rel a b ∨ rel b a) r0 (nf r0) :=
      (hreach r0).mono (fun x y hh => Or.inl hh)
    have h2 : Relation.ReflTransGen (fun a b => rel a b ∨ rel b a) t (nf t) :=
      (hreach t).mono (fun x y hh => Or.inl hh)
    have h2' : Relation.ReflTransGen (fun a b => rel a b ∨ rel b a) (nf t) t :=
      (Relation.ReflTransGen.symmetric hsym) h2
    rw [hnf] at h2'
    exact h1.trans h2'
