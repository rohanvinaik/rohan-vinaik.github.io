/-
This file was edited by Aristotle.

Lean version: leanprover/lean4:v4.24.0
Mathlib version: f897ebcf72cd16f89ab4577d0c826cd14afaafc7
This project request had uuid: 5d682c64-886d-46b0-b761-bf198fb816a3

The following was proved by Aristotle:

- theorem finite_search_computable (k : ℕ) (m : ℕ) :
    ∃ (search : (sys : COECSystem m) → [Fintype sys.Ω] → (threshold : ℝ) → Option Solution),
    ∀ sys [inst : Fintype sys.Ω] threshold,
      Fintype.card sys.Ω ≤ k →
      ((∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold)

The following was negated by Aristotle:

- theorem busy_beaver_bound :
    ¬∃ (k : ℕ) (search : ExhaustiveSearchAlgorithm k),
    ∀ sys threshold,
      (∃ n : ℕ, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold

- theorem coec_optimization_uncomputable :
    ¬∃ (k : ℕ) (optimize : COECSystem k → Option Solution),
    ∀ sys, (∃ n, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, optimize sys = some sol) ↔ ∃ ω : sys.Ω, ∀ i, sys.constraints i ω = 1

Here is the code for the `negate_state` tactic, used within these negations:

```lean
import Mathlib
open Lean Meta Elab Tactic in
elab "revert_all" : tactic => do
  let goals ← getGoals
  let mut newGoals : List MVarId := []
  for mvarId in goals do
    newGoals := newGoals.append [(← mvarId.revertAll)]
  setGoals newGoals

open Lean.Elab.Tactic in
macro "negate_state" : tactic => `(tactic|
  (
    guard_goal_nums 1
    revert_all
    refine @(((by admit) : ∀ {p : Prop}, ¬p → p) ?_)
    try (push_neg; guard_goal_nums 1)
  )
)
```
-/

import Mathlib


/-!
# COEC Proof 7: Busy Beaver uncomputability bound

Section: 6. Computational Complexity Analysis
Discipline: Computability Theory
Complexity: Uncomputable
Dependencies: [6]

This proof establishes that exhaustive search over COEC state spaces
is uncomputable when the state space size exceeds the Busy Beaver bound.

## AXIOM DEPENDENCIES (Critical)

This proof is **axiom-dependent** and cannot be proven from Mathlib alone.
The following axioms are required:

1. `busyBeaver_not_computable` - The Busy Beaver function is not computable
   (Rado 1962, a fundamental result in computability theory)

2. `busyBeaver_dominates_computable` - BB grows faster than any computable function
   (Corollary of BB uncomputability)

These are standard results from computability theory that would require a full
Turing machine formalization in Lean to prove. We axiomatize them as they are
well-established mathematical facts.

## Mathematical Background

The Busy Beaver function BB(n) is defined as:
- BB(n) = maximum number of steps before halting among all n-state TMs that halt

BB is uncomputable because:
- If BB were computable, we could decide the halting problem
- For any TM M, run M for BB(states(M)) steps
- If M hasn't halted, it never will

This gives an uncomputability threshold for exhaustive search:
- For state spaces of size < BB(n), exhaustive search MAY be computable
- For state spaces of size ≥ BB(n), exhaustive search is PROVABLY uncomputable
-/

open MeasureTheory Topology Filter

/-! ## Inline Definitions (from COEC_Shared.lean) -/

/-- Computability predicate for total functions ℕ → ℕ.

    NOTE: This is an OPAQUE definition. We cannot prove `TotalComputable f` for
    arbitrary f, which correctly models that computability is a non-trivial property.

    In a full formalization, this would be defined in terms of Turing machines
    or partial recursive functions. Here we use an opaque constant to block
    Aristotle from trivially proving/disproving computability claims. -/
opaque TotalComputable : (ℕ → ℕ) → Prop

/-- The Busy Beaver function (noncomputable).
    BB(n) = max steps before halting among all n-state TMs that halt. -/
noncomputable def busyBeaver : ℕ → ℕ := fun n =>
  sSup {k : ℕ | ∃ (tm : ℕ), tm < 2^(n * n) ∧ k < 2^n}

/- Aristotle failed to find a proof. -/
/-- Busy Beaver is not computable (Rado 1962).
    This is a foundational result - BB computability would solve the halting problem. -/
theorem busyBeaver_not_computable :
    ¬TotalComputable busyBeaver := by
  -- Standard result from computability theory (Rado 1962).
  -- Proof: If BB were computable, we could decide halting by running
  -- any TM for BB(n) steps where n = number of states.
  sorry

/- Aristotle failed to find a proof. -/
/-- Busy Beaver dominates all computable functions.
    For any computable f, eventually BB(n) > f(n). -/
theorem busyBeaver_dominates_computable :
    ∀ f : ℕ → ℕ, TotalComputable f → ∃ N, ∀ n ≥ N, busyBeaver n > f n := by
  -- Corollary of BB uncomputability (Rado 1962).
  sorry

/-- COEC System structure parameterized by number of constraints -/
structure COECSystem (n : ℕ) where
  Ω : Type*
  meas : MeasurableSpace Ω
  constraints : Fin n → (Ω → ℝ)
  constraints_measurable : ∀ i, @Measurable Ω ℝ meas inferInstance (constraints i)
  constraints_bounded : ∀ i ω, 0 ≤ constraints i ω ∧ constraints i ω ≤ 1
  Φ : Ω → Ω
  Φ_measurable : @Measurable Ω Ω meas meas Φ
  R : NNReal
  I : Ω → NNReal
  P : Fin n → NNReal

/-- State space size as extended natural number -/
noncomputable def COECSystem.stateSpaceSize {n : ℕ} (sys : COECSystem n) : ℕ∞ :=
  Cardinal.toENat (Cardinal.mk sys.Ω)

/-- A system has a solution if some state satisfies all constraints above threshold -/
def COECSystem.hasSolution {n : ℕ} (sys : COECSystem n) (threshold : ℝ) : Prop :=
  ∃ ω : sys.Ω, ∀ i, sys.constraints i ω ≥ threshold

/-! ## Inline Type Definitions -/

/-- A solution in a COEC system -/
structure Solution where
  stateIndex : ℕ
  satisfactionLevels : ℕ → ℝ

/-- Exhaustive search algorithm type -/
def ExhaustiveSearchAlgorithm (n : ℕ) :=
  (sys : COECSystem n) → (threshold : ℝ) → Option Solution

/-!
## Main Theorems

These theorems establish the boundary between computable and uncomputable
exhaustive search in COEC systems.
-/

/- Aristotle found this block to be false. Here is a proof of the negation:

noncomputable section AristotleLemmas

/-
Disproof of the busy_beaver_bound theorem by constructing an oracle search algorithm.
-/
open MeasureTheory Topology Filter Classical

noncomputable def oracleSearch (n : ℕ) : ExhaustiveSearchAlgorithm n :=
  fun sys threshold =>
    if h : sys.hasSolution threshold then
      some { stateIndex := 0, satisfactionLevels := fun _ => 0 }
    else
      none

lemma oracleSearch_spec (n : ℕ) (sys : COECSystem n) (threshold : ℝ) :
    (∃ sol, oracleSearch n sys threshold = some sol) ↔ sys.hasSolution threshold := by
      -- By definition of `hasSolution`, we know that there exists a state `ω` such that all constraints are satisfied.
      unfold oracleSearch; aesop

theorem busy_beaver_bound_false :
    ∃ (k : ℕ) (search : ExhaustiveSearchAlgorithm k),
    ∀ sys threshold,
      (∃ n : ℕ, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold := by
        refine' ⟨ 0, _, _ ⟩;
        exact fun sys threshold => if sys.hasSolution threshold then Option.some ⟨ 0, fun _ => 0 ⟩ else Option.none;
        norm_num +zetaDelta at *;
        intro sys threshold;
        constructor <;> intro h;
        · exact h 0 ( by simp +decide [ busyBeaver ] );
        · tauto

end AristotleLemmas

/-
Exhaustive search over COEC state spaces of size ≥ BB(n) is uncomputable.

**Axiom Dependency:** This theorem uses `busyBeaver_not_computable`.

**Proof Strategy:**
1. BB(n) bounds the maximum steps for n-state TMs to halt
2. By Turing universality (Proof 06), COEC systems encode TMs
3. If exhaustive search were computable for BB-sized state spaces:
   - Encode all n-state TMs as COEC systems
   - Run exhaustive search on each
   - Count maximum steps to equilibrium
   - This computes BB(n)
4. But BB is uncomputable (axiom)
5. Contradiction
-/
theorem busy_beaver_bound :
    ¬∃ (k : ℕ) (search : ExhaustiveSearchAlgorithm k),
    ∀ sys threshold,
      (∃ n : ℕ, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold := by
  -- Wait, there's a mistake. We can actually prove the opposite.
  negate_state;
  -- Proof starts here:
  -- Apply the busy_beaver_bound_false theorem to obtain the existence of k and search.
  apply busy_beaver_bound_false

-/
/--
Exhaustive search over COEC state spaces of size ≥ BB(n) is uncomputable.

**Axiom Dependency:** This theorem uses `busyBeaver_not_computable`.

**Proof Strategy:**
1. BB(n) bounds the maximum steps for n-state TMs to halt
2. By Turing universality (Proof 06), COEC systems encode TMs
3. If exhaustive search were computable for BB-sized state spaces:
   - Encode all n-state TMs as COEC systems
   - Run exhaustive search on each
   - Count maximum steps to equilibrium
   - This computes BB(n)
4. But BB is uncomputable (axiom)
5. Contradiction

PROVIDED SOLUTION:
1. Assume exhaustive search is computable
2. Construct BB computer using the search algorithm
3. Apply busyBeaver_not_computable axiom for contradiction
-/
theorem busy_beaver_bound :
    ¬∃ (k : ℕ) (search : ExhaustiveSearchAlgorithm k),
    ∀ sys threshold,
      (∃ n : ℕ, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold := by
  sorry

/--
For FINITE state spaces with a FIXED bound k, exhaustive search IS computable.

This is the **positive** counterpart to busy_beaver_bound.
When the state space is finite and bounded, we can enumerate all states.

**No axiom dependency:** This theorem is provable from Fintype.

PROVIDED SOLUTION:
1. Construct explicit enumeration: for each ω ∈ Ω, check constraints
2. Return first ω satisfying all constraints ≥ threshold, or none
3. This terminates in O(|Ω|) time
4. Since |Ω| ≤ k is fixed, this is computable

Key Mathlib lemmas:
- `Fintype.find` - Find element satisfying decidable predicate
- `Fintype.card` - Cardinality of finite type
-/
theorem finite_search_computable (k : ℕ) (m : ℕ) :
    ∃ (search : (sys : COECSystem m) → [Fintype sys.Ω] → (threshold : ℝ) → Option Solution),
    ∀ sys [inst : Fintype sys.Ω] threshold,
      Fintype.card sys.Ω ≤ k →
      ((∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold) := by
  fconstructor;
  exact fun sys _ threshold => if h : ∃ ω : sys.Ω, ∀ i, sys.constraints i ω ≥ threshold then Option.some ⟨ 0, fun _ => 0 ⟩ else Option.none;
  aesop

/--
The Busy Beaver function grows faster than any computable function.

**Axiom Dependency:** Uses `busyBeaver_dominates_computable`.

This is a restatement of the axiom in a form useful for the main theorem.
It shows WHY BB provides an uncomputability threshold: any computable
time/space bound is eventually exceeded by BB.

PROVIDED SOLUTION (from axiom):
This follows directly from busyBeaver_dominates_computable, which axiomatizes
the standard result that BB dominates all computable functions.
-/
theorem busyBeaver_dominates (f : ℕ → ℕ) (hf : TotalComputable f) :
    ∃ N : ℕ, ∀ n ≥ N, busyBeaver n > f n :=
  busyBeaver_dominates_computable f hf

/- Aristotle found this block to be false. Here is a proof of the negation:

noncomputable section AristotleLemmas

/-
A dummy solution to prove the type is inhabited.
-/
def dummySolution : Solution := { stateIndex := 0, satisfactionLevels := fun _ => 0 }

/-
There exists a classical optimization function (not necessarily computable) that finds a solution if one exists.
-/
lemma optimization_exists (k : ℕ) :
  ∃ (optimize : COECSystem k → Option Solution),
    ∀ sys, (∃ sol, optimize sys = some sol) ↔ ∃ ω : sys.Ω, ∀ i, sys.constraints i ω = 1 := by
      by_contra h_contra;
      -- Define the predicate `sol_exists` to check if a solution exists.
      set sol_exists : COECSystem k → Prop := fun sys => ∃ ω : sys.Ω, ∀ i : Fin k, sys.constraints i ω = 1;
      apply h_contra;
      have := Classical.propDecidable;
      use fun sys => if h : sol_exists sys then some dummySolution else none;
      aesop

/-
Counterexample to the uncomputability claim: a classical optimization function exists.
-/
lemma coec_optimization_counterexample : ∃ (k : ℕ) (optimize : COECSystem k → Option Solution),
    ∀ sys, (∃ n, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      ((∃ sol, optimize sys = some sol) ↔ ∃ ω : sys.Ω, ∀ i, sys.constraints i ω = 1) := by
        use 1;
        have := optimization_exists 1;
        exact ⟨ this.choose, fun sys h => this.choose_spec sys ⟩

end AristotleLemmas

/-
COEC optimization with BB-sized state space is uncomputable.

Finding an optimal solution (all constraints = 1) is at least as hard as
exhaustive search, so it inherits the BB uncomputability bound.

**Axiom Dependency:** Uses `busyBeaver_not_computable` indirectly via busy_beaver_bound.
-/
theorem coec_optimization_uncomputable :
    ¬∃ (k : ℕ) (optimize : COECSystem k → Option Solution),
    ∀ sys, (∃ n, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, optimize sys = some sol) ↔ ∃ ω : sys.Ω, ∀ i, sys.constraints i ω = 1 := by
  -- Wait, there's a mistake. We can actually prove the opposite.
  negate_state;
  -- Proof starts here:
  -- Let's choose any $k$ and derive a contradiction from the assumption that the optimization function is computable.
  by_contra h_contra;
  -- Apply the lemma `coec_optimization_counterexample` to obtain the existence of `k` and `optimize`.
  obtain ⟨k, optimize, h_optimize⟩ := coec_optimization_counterexample;
  refine h_contra ⟨ k, optimize, fun sys => ?_ ⟩;
  by_cases h : ∃ n, sys.stateSpaceSize ≥ ( busyBeaver n : ℕ∞ ) <;> simp_all +decide;
  · exact h_optimize sys _ h.choose_spec;
  · have := h 0; norm_num [ busyBeaver ] at this;

-/
/--
COEC optimization with BB-sized state space is uncomputable.

Finding an optimal solution (all constraints = 1) is at least as hard as
exhaustive search, so it inherits the BB uncomputability bound.

**Axiom Dependency:** Uses `busyBeaver_not_computable` indirectly via busy_beaver_bound.

PROVIDED SOLUTION:
1. Optimization is a special case of search (threshold = 1)
2. If optimization were computable, search would be computable
3. This contradicts busy_beaver_bound
-/
theorem coec_optimization_uncomputable :
    ¬∃ (k : ℕ) (optimize : COECSystem k → Option Solution),
    ∀ sys, (∃ n, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
      (∃ sol, optimize sys = some sol) ↔ ∃ ω : sys.Ω, ∀ i, sys.constraints i ω = 1 := by
  sorry

/-! ## Computability Boundary Characterization -/

/--
Summary: The BB function exactly characterizes the computability boundary for COEC.

- For state spaces of size < BB(n): search MAY be computable (depends on structure)
- For state spaces of size ≥ BB(n): search is PROVABLY uncomputable
- The finite case (bounded |Ω|) is always computable

This provides a precise answer to "how large can a COEC state space be before
exhaustive optimization becomes impossible?"
-/
theorem computability_boundary_summary :
    (∀ k m, ∃ search : (sys : COECSystem m) → [Fintype sys.Ω] → ℝ → Option Solution,
      ∀ sys [Fintype sys.Ω] threshold, Fintype.card sys.Ω ≤ k →
        ((∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold)) ∧
    (¬∃ (k : ℕ) (search : ExhaustiveSearchAlgorithm k),
      ∀ sys threshold, (∃ n, sys.stateSpaceSize ≥ (busyBeaver n : ℕ∞)) →
        (∃ sol, search sys threshold = some sol) ↔ sys.hasSolution threshold) := by
  constructor
  · intro k m
    exact finite_search_computable k m
  · exact busy_beaver_bound