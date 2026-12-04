import Mathlib

/-!
# Socratic Separation — Claim (b), the valley/one-signed membership bound

Formal core of Claim (b) in `Semantic_Specification_Learning/04_SOCRATIC_SEPARATION.md`.

The witness is a *valley*: the target `θ*` is the unique zero-minimum of a non-negative grounded
field, and the concept is the measure-zero minimum itself, the singleton `{θ*}`. A binary MEMBERSHIP
query answers `(x = θ*)` — one-signed: "no" for every `x ≠ θ*`. So a finite set `Q` of membership
queries yields the all-negative transcript for the whole complement of `Q`, and any two distinct
targets outside `Q` are indistinguishable. The binary channel can *confirm* a proposed minimum but
cannot *localize* it — only a real-valued field's gradient can (Claim (c)).

This is exactly why the witness must be a valley, not a threshold: on a threshold the membership
answer is `(x ≤ θ)`, which VARIES with `x` (a comparison), so the transcripts below would NOT
coincide and the theorem would be false — bisection would localize. The one-signed structure of the
valley is what the proof uses.
-/

/-- **Claim (b).** For a valley witness over an infinite parameter space, no finite set of binary
membership queries identifies the target: there are two distinct targets `θ ≠ θ'` on which every
query in `Q` gives the same (false) membership answer, so the transcript cannot tell them apart. -/
theorem membership_cannot_localize {Θ : Type*} [Infinite Θ] (Q : Finset Θ) :
    ∃ θ θ' : Θ, θ ≠ θ' ∧ ∀ x ∈ Q, ((x = θ) ↔ (x = θ')) := by
  have hinf : (↑Q : Set Θ)ᶜ.Infinite := Q.finite_toSet.infinite_compl
  obtain ⟨θ, hθ, θ', hθ', hne⟩ := hinf.nontrivial
  refine ⟨θ, θ', hne, fun x hx => iff_of_false ?_ ?_⟩
  · rintro rfl; exact hθ (Finset.mem_coe.mpr hx)
  · rintro rfl; exact hθ' (Finset.mem_coe.mpr hx)

/-- The dual "confirm" half: a membership query DOES certify a correct proposal (`θ = θ` holds).
Together with `membership_cannot_localize`: the binary channel **confirms but cannot find** the
valley bottom — the precise sense of "can confirm, cannot localize." -/
theorem membership_can_confirm {Θ : Type*} (θ : Θ) : (θ = θ) := rfl

#print axioms membership_cannot_localize
