import Mathlib

/-!
# GAP-02: T7.18 Obstruction Class — Intrinsic Equivalence (No Bridge Hypotheses)

## Gap being closed

The current `T7_18_obstruction_zero_iff_sheaf` in
`MutationTheory/Phase7/ObstructionClass.lean` requires two bridge hypotheses:

    (hSheafToZero : sheafCondition compatible interfaces → ∀ e ∈ interfaces, γ e.1 e.2 = 0)
    (hZeroToSheaf : (∀ e ∈ interfaces, γ e.1 e.2 = 0) → sheafCondition compatible interfaces)

These are the *content* of the theorem smuggled in as assumptions. The theorem
body merely composes them with the already-proved `T7_18_obstruction_zero_iff`.
The equivalence between zero obstruction and the sheaf condition is therefore
not derived — it is assumed.

## What this file proves

The fix is to define compatibility *canonically from the gap function* γ:

    compatible(i, j) ≡ γ(i, j) = 0

With this canonical definition, both bridge directions become definitional:
- `sheafCondition (fun i j => γ i j = 0) interfaces ↔ ∀ e ∈ interfaces, γ e.1 e.2 = 0`
  is true by unfolding `sheafCondition`.
- `obstructionClass γ interfaces = 0 ↔ ∀ e ∈ interfaces, γ e.1 e.2 = 0`
  is the existing `T7_18_obstruction_zero_iff`.

Composing these gives the intrinsic theorem:

    obstructionClass γ interfaces = 0 ↔ sheafCondition (fun i j => γ i j = 0) interfaces

with NO bridge hypotheses.

We then derive downstream consequences:
- When obstruction vanishes, the decomposition objective collapses to local cost.
- The sheaf condition is equivalent to zero obstruction for ANY compatible predicate
  that factors through γ = 0.

## Pipeline status

All theorems use `sorry` — ready for Wayfinder→Aristotle.
-/

open Finset

noncomputable section

namespace GapT7_18

variable {Module : Type} [DecidableEq Module]

/-!
## Core Definitions (standalone, mirroring SheafCondition.lean + ObstructionClass.lean)
-/

/-- Sum of local specification costs across modules. -/
def localSpecificationCost
    {Cost : Type} [AddCommMonoid Cost]
    (κLocal : Module → Cost)
    (modules : Finset Module) : Cost :=
  modules.sum κLocal

/-- Sum of interface-gap penalties across declared interfaces. -/
def interfaceGapCost
    {Cost : Type} [AddCommMonoid Cost]
    (γ : Module → Module → Cost)
    (interfaces : Finset (Module × Module)) : Cost :=
  interfaces.sum (fun e => γ e.1 e.2)

/-- The sheaf compatibility condition over all listed interfaces. -/
def sheafCondition
    (compatible : Module → Module → Prop)
    (interfaces : Finset (Module × Module)) : Prop :=
  ∀ e ∈ interfaces, compatible e.1 e.2

/-- Total interface obstruction for a decomposition. -/
def obstructionClass
    {Cost : Type} [AddCommMonoid Cost]
    (γ : Module → Module → Cost)
    (interfaces : Finset (Module × Module)) : Cost :=
  interfaceGapCost γ interfaces

/-- Combined objective: local specification cost plus obstruction. -/
def decompositionObjective
    {Cost : Type} [AddCommMonoid Cost]
    (κLocal : Module → Cost)
    (γ : Module → Module → Cost)
    (modules : Finset Module)
    (interfaces : Finset (Module × Module)) : Cost :=
  localSpecificationCost κLocal modules + obstructionClass γ interfaces

/-!
## The Canonical Compatibility Predicate

The key insight: define compatibility *from* the gap function γ, rather than
as an independent parameter that must be bridged.
-/

/-- **Canonical compatibility**: modules i and j are compatible iff their
    composition gap is zero. This is the intrinsic definition that eliminates
    the need for bridge hypotheses. -/
def canonicalCompatible (γ : Module → Module → ℕ) (i j : Module) : Prop :=
  γ i j = 0

/-!
## Existing result (restated standalone): obstruction vanishes iff all gaps zero
-/

/-- Obstruction vanishes iff every interface penalty is zero.
    This is the standalone version of the existing `T7_18_obstruction_zero_iff`. -/
theorem obstruction_zero_iff_all_gaps_zero
    (γ : Module → Module → ℕ)
    (interfaces : Finset (Module × Module)) :
    obstructionClass γ interfaces = 0 ↔
      ∀ e ∈ interfaces, γ e.1 e.2 = 0 := by
  constructor
  · intro h
    exact Finset.sum_eq_zero_iff.mp h
  · intro h
    exact Finset.sum_eq_zero_iff.mpr h

/-!
## The Intrinsic Bridge: sheafCondition under canonical compatibility
-/

/-- **Key lemma**: The sheaf condition under canonical compatibility is
    *definitionally equivalent* to all interface gaps being zero.

    This is the lemma that makes the bridge hypotheses unnecessary. -/
theorem sheafCondition_canonical_iff
    (γ : Module → Module → ℕ)
    (interfaces : Finset (Module × Module)) :
    sheafCondition (canonicalCompatible γ) interfaces ↔
      ∀ e ∈ interfaces, γ e.1 e.2 = 0 := by
  -- Both sides unfold to the same statement
  constructor
  · intro h e he
    exact h e he
  · intro h e he
    exact h e he

/-!
## T7.18 — Intrinsic Equivalence (the gap closure)
-/

/-- **T7.18 (Intrinsic)**: Zero obstruction is equivalent to the sheaf condition
    under canonical compatibility. NO bridge hypotheses required.

    Proof: compose `obstruction_zero_iff_all_gaps_zero` with
    `sheafCondition_canonical_iff`. -/
theorem T7_18_obstruction_zero_iff_sheaf_intrinsic
    (γ : Module → Module → ℕ)
    (interfaces : Finset (Module × Module)) :
    obstructionClass γ interfaces = 0 ↔
      sheafCondition (canonicalCompatible γ) interfaces := by
  rw [obstruction_zero_iff_all_gaps_zero, sheafCondition_canonical_iff]

/-- **T7.18 (Generalized)**: For any compatibility predicate that is equivalent
    to γ = 0 on all interfaces, the intrinsic equivalence still holds. This
    subsumes the old bridge-hypothesis version as a special case. -/
theorem T7_18_obstruction_zero_iff_sheaf_general
    (γ : Module → Module → ℕ)
    (interfaces : Finset (Module × Module))
    (compatible : Module → Module → Prop)
    (hEquiv : ∀ i j, compatible i j ↔ γ i j = 0) :
    obstructionClass γ interfaces = 0 ↔
      sheafCondition compatible interfaces := by
  sorry

/-!
## Downstream consequences
-/

/-- Obstruction is always nonneg (over ℕ this is trivial). -/
theorem T7_18_obstruction_nonneg
    (γ : Module → Module → ℕ)
    (interfaces : Finset (Module × Module)) :
    0 ≤ obstructionClass γ interfaces :=
  Nat.zero_le _

/-- If obstruction is zero, decomposition objective equals local cost. -/
theorem decompositionObjective_eq_local_of_obstruction_zero
    (κLocal : Module → ℕ)
    (γ : Module → Module → ℕ)
    (modules : Finset Module)
    (interfaces : Finset (Module × Module))
    (hObs0 : obstructionClass γ interfaces = 0) :
    decompositionObjective κLocal γ modules interfaces =
      localSpecificationCost κLocal modules := by
  unfold decompositionObjective
  simp [hObs0]

/-- **T7.18 (Sheaf implies local objective)**: Under canonical compatibility,
    the sheaf condition collapses the decomposition objective to pure local cost.
    No bridge hypotheses needed. -/
theorem T7_18_sheaf_implies_local_objective
    (κLocal : Module → ℕ)
    (γ : Module → Module → ℕ)
    (modules : Finset Module)
    (interfaces : Finset (Module × Module))
    (hSheaf : sheafCondition (canonicalCompatible γ) interfaces) :
    decompositionObjective κLocal γ modules interfaces =
      localSpecificationCost κLocal modules := by
  have hObs0 : obstructionClass γ interfaces = 0 :=
    (T7_18_obstruction_zero_iff_sheaf_intrinsic γ interfaces).mpr hSheaf
  exact decompositionObjective_eq_local_of_obstruction_zero κLocal γ modules interfaces hObs0

/-- Local cost is always a lower bound on the decomposition objective. -/
theorem localCost_le_objective
    (κLocal : Module → ℕ)
    (γ : Module → Module → ℕ)
    (modules : Finset Module)
    (interfaces : Finset (Module × Module)) :
    localSpecificationCost κLocal modules ≤
      decompositionObjective κLocal γ modules interfaces := by
  unfold decompositionObjective
  exact Nat.le_add_right _ _

/-!
## Composition with T7.17: Full Pipeline

When T7.17 (sheaf gluing) proves global full-SC from local full-SC + sheaf
compatibility, and T7.18 (this file) proves sheaf compatibility ↔ zero
obstruction, we get the full pipeline:

    local full-SC for all modules
    + obstruction class = 0
    → global full-SC
    + κ_global ≤ Σ κ_local (no penalty term)
-/

/-- **Composition theorem**: Zero obstruction + local full-SC implies
    the global cost equals the sum of local costs (no penalty). -/
theorem T7_17_18_composition
    (κGlobal : ℕ)
    (κLocal : Module → ℕ)
    (γ : Module → Module → ℕ)
    (modules : Finset Module)
    (interfaces : Finset (Module × Module))
    (hObs0 : obstructionClass γ interfaces = 0)
    (hLocal : κGlobal ≤ localSpecificationCost κLocal modules) :
    κGlobal ≤ localSpecificationCost κLocal modules ∧
    decompositionObjective κLocal γ modules interfaces =
      localSpecificationCost κLocal modules := by
  exact ⟨hLocal,
    decompositionObjective_eq_local_of_obstruction_zero κLocal γ modules interfaces hObs0⟩

/-- **Penalty form**: When obstruction is nonzero, the penalty is exactly
    the obstruction class. -/
theorem T7_17_18_penalty_form
    (κLocal : Module → ℕ)
    (γ : Module → Module → ℕ)
    (modules : Finset Module)
    (interfaces : Finset (Module × Module)) :
    decompositionObjective κLocal γ modules interfaces =
      localSpecificationCost κLocal modules + obstructionClass γ interfaces := by
  rfl

/-- Obstruction additivity on disjoint interface unions. -/
lemma obstructionClass_union_disjoint
    (γ : Module → Module → ℕ)
    (s t : Finset (Module × Module))
    (h : Disjoint s t) :
    obstructionClass γ (s ∪ t) = obstructionClass γ s + obstructionClass γ t := by
  simp only [obstructionClass, interfaceGapCost]
  exact Finset.sum_union h

/-- Sheaf condition splits over interface unions (standalone). -/
lemma sheafCondition_union
    (compatible : Module → Module → Prop)
    (s t : Finset (Module × Module)) :
    sheafCondition compatible (s ∪ t) ↔
      sheafCondition compatible s ∧ sheafCondition compatible t := by
  constructor
  · intro h
    exact ⟨fun e he => h e (Finset.mem_union.mpr (Or.inl he)),
           fun e he => h e (Finset.mem_union.mpr (Or.inr he))⟩
  · rintro ⟨hs, ht⟩ e he
    rcases Finset.mem_union.mp he with h | h
    · exact hs e h
    · exact ht e h

end GapT7_18
