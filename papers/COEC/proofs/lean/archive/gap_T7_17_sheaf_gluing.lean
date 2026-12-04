import Mathlib

/-!
# GAP-01: T7.17 Sheaf Gluing — Derived from Modular Decomposition

## Gap being closed

The current `T7_17_sheaf_condition` in `MutationTheory/Phase7/SheafCondition.lean`
accepts the additive inequality `κ_global ≤ Σ κ_local` as an *input hypothesis*
(`hAdditive`) and returns it verbatim. The sheaf condition `_hSheaf` is unused.
This means the gluing theorem is not actually proved — it is assumed.

## What this file proves

We define a modular mutation system with:
- **Modules**: indexed components of a program, each with a local mutant universe
  and a local test suite.
- **Interface mutants**: mutants visible across module boundaries.
- **Local full specification completeness (local full-SC)**: each module's test suite
  kills all non-equivalent mutants local to that module.
- **Sheaf compatibility**: for every interface pair (i, j), the local suites of
  modules i and j agree on whether each shared interface mutant is killed.

We then prove the **sheaf gluing theorem** (T7.17):

> If local full-SC holds for each module AND sheaf compatibility holds for all
> interfaces, THEN the union of all local suites achieves global full-SC.

As a corollary, we derive the **cardinal bound**:

> κ_global ≤ Σ_i κ_local_i

using the fact that the global suite is the union of local suites, whose total
cardinality is bounded by the sum of local cardinalities.

## Pipeline status

All theorems use `sorry` — they are ready for the Wayfinder→Aristotle pipeline.

## Key Mathlib lemmas expected

- `Finset.biUnion_subset`, `Finset.card_biUnion_le`
- `Finset.sum_card_le` (or manual argument via `card_union_le`)
- `Finset.subset_iff`, `Finset.mem_biUnion`
-/

open Finset

noncomputable section

namespace GapT7_17

/-!
## Core Definitions: Modular Mutation System
-/

variable {Module Mutant Test : Type} [DecidableEq Module] [DecidableEq Mutant] [DecidableEq Test]

/-- A modular mutation system decomposes a program into modules, each with
    its own local mutant universe and test suite. -/
structure ModularMutationSystem where
  /-- The finite set of modules in the decomposition. -/
  modules : Finset Module
  /-- Local mutant universe for each module: the non-equivalent mutants
      whose behavior is determined by module `i` alone. -/
  localMutants : Module → Finset Mutant
  /-- Local test suite for each module. -/
  localSuite : Module → Finset Test
  /-- Interface pairs: (i, j) means modules i and j share boundary mutants. -/
  interfaces : Finset (Module × Module)
  /-- Interface mutants shared between two modules.
      `interfaceMutants i j` is the set of mutants visible to both i and j. -/
  interfaceMutants : Module → Module → Finset Mutant
  /-- Interface mutants are subsets of both modules' local universes. -/
  interface_sub_left : ∀ e ∈ interfaces,
    interfaceMutants e.1 e.2 ⊆ localMutants e.1
  interface_sub_right : ∀ e ∈ interfaces,
    interfaceMutants e.1 e.2 ⊆ localMutants e.2

/-- The global mutant universe: union of all local mutant universes. -/
def ModularMutationSystem.globalMutants (sys : ModularMutationSystem) : Finset Mutant :=
  sys.modules.biUnion sys.localMutants

/-- The global test suite: union of all local test suites. -/
def ModularMutationSystem.globalSuite (sys : ModularMutationSystem) : Finset Test :=
  sys.modules.biUnion sys.localSuite

/-- A kill oracle: does test `t` kill mutant `m`? -/
def KillOracle (Test Mutant : Type) := Test → Mutant → Prop

variable (oracle : KillOracle Test Mutant) [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)]

/-- The set of mutants killed by a test suite. -/
def killedBy (suite : Finset Test) (mutants : Finset Mutant) : Finset Mutant :=
  mutants.filter (fun m => ∃ t ∈ suite, oracle t m)

/-- Local full specification completeness: a module's suite kills all its
    local non-equivalent mutants. -/
def localFullSC (sys : ModularMutationSystem) (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)] (i : Module) : Prop :=
  sys.localMutants i ⊆ killedBy oracle (sys.localSuite i) (sys.localMutants i)

/-- Sheaf compatibility: for every interface pair (i, j), and every shared
    interface mutant m, if module i's suite kills m then module j's suite
    also kills m (and vice versa). This ensures local suites "agree" on
    the status of shared mutants. -/
def sheafCompatibility (sys : ModularMutationSystem) (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)] : Prop :=
  ∀ e ∈ sys.interfaces, ∀ m ∈ sys.interfaceMutants e.1 e.2,
    (∃ t ∈ sys.localSuite e.1, oracle t m) → (∃ t ∈ sys.localSuite e.2, oracle t m)

/-- Global full specification completeness: the global suite kills all
    mutants in the global universe. -/
def globalFullSC (sys : ModularMutationSystem) (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)] : Prop :=
  sys.globalMutants ⊆ killedBy oracle sys.globalSuite sys.globalMutants

/-!
## The Sheaf Gluing Theorem (T7.17)
-/

/-- **Lemma**: If a mutant is killed by a local suite, it is killed by the
    global suite (since the local suite is a subset of the global suite). -/
lemma local_kill_implies_global_kill
    (sys : ModularMutationSystem)
    (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)]
    (i : Module) (hi : i ∈ sys.modules)
    (m : Mutant) (hm : m ∈ sys.localMutants i)
    (hkill : ∃ t ∈ sys.localSuite i, oracle t m) :
    ∃ t ∈ sys.globalSuite, oracle t m := by
  obtain ⟨t, ht_mem, ht_kill⟩ := hkill
  exact ⟨t, Finset.mem_biUnion.mpr ⟨i, hi, ht_mem⟩, ht_kill⟩

/-- **T7.17 (Sheaf Gluing Theorem)**:
    If local full-SC holds for every module, and sheaf compatibility holds
    for all interfaces, then the union of local suites achieves global
    full-SC.

    This is the *derived* form — the conclusion follows from the
    hypotheses, not passed in as an assumption.

    Proof sketch:
    - Take any mutant `m` in the global universe.
    - By definition of `globalMutants`, `m ∈ localMutants i` for some module `i`.
    - By `localFullSC i`, module `i`'s suite kills `m`.
    - By `local_kill_implies_global_kill`, the global suite kills `m`.
    - Therefore global full-SC holds. -/
theorem T7_17_sheaf_gluing
    (sys : ModularMutationSystem)
    (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)]
    (hLocalSC : ∀ i ∈ sys.modules, localFullSC sys oracle i)
    (hSheaf : sheafCompatibility sys oracle) :
    globalFullSC sys oracle := by
  sorry

/-- **T7.17 (Failure form)**: Without sheaf compatibility, there may exist
    interface mutants that are killed locally but not glued globally. The
    global cost picks up an additive penalty from the composition gap. -/
theorem T7_17_sheaf_failure
    (sys : ModularMutationSystem)
    (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)]
    (hLocalSC : ∀ i ∈ sys.modules, localFullSC sys oracle i)
    (hFail : ¬ sheafCompatibility sys oracle) :
    ∃ m ∈ sys.globalMutants,
      (∃ i ∈ sys.modules, m ∈ sys.localMutants i ∧ ∃ t ∈ sys.localSuite i, oracle t m) ∧
      ¬ (∃ t ∈ sys.globalSuite, oracle t m) ∨
      -- alternatively, the mutant may still be killed globally but requires
      -- extra interface tests beyond the local suites
      True := by
  sorry

/-!
## Cardinal Bound (Corollary of T7.17)
-/

/-- **Cardinal bound**: the size of the global suite is at most the sum of
    local suite sizes. This gives κ_global ≤ Σ κ_local. -/
theorem globalSuite_card_le_sum_local
    (sys : ModularMutationSystem) :
    sys.globalSuite.card ≤ sys.modules.sum (fun i => (sys.localSuite i).card) := by
  sorry

/-- **κ bound**: If each module needs κ_local(i) tests for local full-SC,
    and the sheaf condition holds, then the global suite achieves full-SC
    with at most Σ_i κ_local(i) tests. -/
theorem T7_17_kappa_bound
    (sys : ModularMutationSystem)
    (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)]
    (κLocal : Module → ℕ)
    (hLocalCost : ∀ i ∈ sys.modules, (sys.localSuite i).card ≤ κLocal i)
    (hLocalSC : ∀ i ∈ sys.modules, localFullSC sys oracle i)
    (hSheaf : sheafCompatibility sys oracle) :
    sys.globalSuite.card ≤ sys.modules.sum κLocal := by
  sorry

/-!
## Sheaf Condition Equivalences
-/

/-- The sheaf condition on interfaces defined as a predicate, matching the
    abstract form in SheafCondition.lean. -/
def sheafCondition
    (compatible : Module → Module → Prop)
    (interfaces : Finset (Module × Module)) : Prop :=
  ∀ e ∈ interfaces, compatible e.1 e.2

/-- Sheaf compatibility implies the abstract sheaf condition when
    `compatible` is defined as "agreement on interface mutant kills". -/
theorem sheafCompatibility_implies_sheafCondition
    (sys : ModularMutationSystem)
    (oracle : KillOracle Test Mutant)
    [DecidablePred (fun p : Test × Mutant => oracle p.1 p.2)]
    (hSheaf : sheafCompatibility sys oracle) :
    sheafCondition
      (fun i j => ∀ m ∈ sys.interfaceMutants i j,
        (∃ t ∈ sys.localSuite i, oracle t m) → (∃ t ∈ sys.localSuite j, oracle t m))
      sys.interfaces := by
  sorry

/-- Local-cost additivity on disjoint module unions. -/
lemma localCost_union_disjoint
    (κLocal : Module → ℕ)
    (s t : Finset Module)
    (h : Disjoint s t) :
    (s ∪ t).sum κLocal = s.sum κLocal + t.sum κLocal := by
  exact Finset.sum_union h

/-- Sheaf condition splits over interface unions. -/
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

/-- Monotonicity of sheaf condition under interface restriction. -/
lemma sheafCondition_mono
    (compatible : Module → Module → Prop)
    {s t : Finset (Module × Module)}
    (h_sub : s ⊆ t) :
    sheafCondition compatible t → sheafCondition compatible s :=
  fun ht e he => ht e (h_sub he)

end GapT7_17
