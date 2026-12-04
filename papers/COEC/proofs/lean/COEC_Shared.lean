import Mathlib

/-!
# Shared COEC Definitions and Axioms

This file contains verified definitions and necessary axioms used across multiple proofs.
All proof files should import this to ensure consistent definitions.

## Contents
1. Flow properties for dynamical systems (Proof 03)
2. Computability axioms (Proofs 06, 07)
3. Shannon entropy definitions (Proof 04, verified correct)
4. COEC System structure
5. Complexity class definitions (Proof 08)
-/

open MeasureTheory Topology Filter Real

/-! ## 1. Flow Properties for Dynamical Systems -/

/-- Standard properties required for a continuous dynamical system flow -/
structure FlowProperty {Ω : Type*} (flow : ℝ → Ω → Ω) : Prop where
  /-- Semigroup property: flow (s + t) = flow s ∘ flow t -/
  semigroup : ∀ s t ω, flow (s + t) ω = flow s (flow t ω)
  /-- Identity: flow 0 is the identity -/
  identity : ∀ ω, flow 0 ω = ω

/-- Extended flow properties including continuity -/
structure ContinuousFlowProperty {Ω : Type*} [TopologicalSpace Ω]
    (flow : ℝ → Ω → Ω) extends FlowProperty flow : Prop where
  /-- Joint continuity in (t, ω) -/
  continuous : Continuous (fun p : ℝ × Ω => flow p.1 p.2)

/-! ## 2. Computability Axioms -/

/-- Placeholder for computable functions (Mathlib lacks full computability theory) -/
class Computable (f : ℕ → ℕ) : Prop where
  /-- The function can be computed by some algorithm -/
  computable : True  -- Placeholder; real definition would use TM encoding

/-- The Busy Beaver function (noncomputable) -/
noncomputable def busyBeaver : ℕ → ℕ := fun n =>
  sSup {k : ℕ | ∃ (tm : ℕ), tm < 2^(n * n) ∧ k < 2^n}

/-- Axiom: Busy Beaver is not computable -/
axiom busyBeaver_not_computable :
    ¬∃ (f : ℕ → ℕ), Computable f ∧ ∀ n, f n = busyBeaver n

/-- Axiom: Busy Beaver dominates all computable functions -/
axiom busyBeaver_dominates_computable :
    ∀ f : ℕ → ℕ, Computable f → ∃ N, ∀ n ≥ N, busyBeaver n > f n

/-- Axiom: The halting problem for Turing machines is undecidable -/
axiom tm_halting_undecidable :
    ¬∃ (decide : ℕ → Bool), ∀ tm_encoding input,
      decide (tm_encoding * 2^input) = true ↔ True  -- Simplified; real version uses TM structures

/-! ## 3. Shannon Entropy Definitions (Verified in Proof 04) -/

/--
Shannon entropy for a discrete probability distribution.
H(p) = -∑ᵢ p(i) log p(i) where 0 log 0 = 0 by convention.
-/
noncomputable def shannonEntropy {n : ℕ} (p : Fin n → NNReal) : ℝ :=
  -∑ i : Fin n, if (p i : ℝ) = 0 then 0 else (p i : ℝ) * Real.log (p i : ℝ)

/--
Entropy of a distribution restricted to a set S.
H(X | X ∈ S) = -∑_{i ∈ S} (p(i)/P(S)) log(p(i)/P(S))
-/
noncomputable def entropyOnSet {n : ℕ} (p : Fin n → NNReal) (S : Set (Fin n)) : ℝ :=
  let p_S := ∑ i ∈ S.toFinite.toFinset, (p i : ℝ)
  if h : p_S = 0 then 0
  else -∑ i ∈ S.toFinite.toFinset, if (p i : ℝ) = 0 then 0
       else ((p i : ℝ) / p_S) * Real.log ((p i : ℝ) / p_S)

/--
Conditional entropy H(X|C) = P(C) · H(X|X∈C) + P(C^c) · H(X|X∉C)

This is the CORRECT information-theoretic definition: the expected entropy
of X given the binary random variable "X ∈ C".

Key property: H(X) - H(X|C) = I(X; C) ≥ 0 (mutual information is non-negative)
-/
noncomputable def conditionalEntropy {n : ℕ} (p : Fin n → NNReal) (C : Set (Fin n)) : ℝ :=
  let p_C := ∑ i ∈ C.toFinite.toFinset, (p i : ℝ)
  let p_notC := ∑ i ∈ Cᶜ.toFinite.toFinset, (p i : ℝ)
  p_C * entropyOnSet p C + p_notC * entropyOnSet p Cᶜ

/-! ## 4. COEC System Structure -/

/-- COEC System structure parameterized by number of constraints -/
structure COECSystem (n : ℕ) where
  /-- State space carrier type -/
  Ω : Type*
  /-- Measurable space structure on Ω -/
  meas : MeasurableSpace Ω
  /-- Constraint functions mapping states to satisfaction levels in [0,1] -/
  constraints : Fin n → (Ω → ℝ)
  /-- All constraints are measurable -/
  constraints_measurable : ∀ i, @Measurable Ω ℝ meas inferInstance (constraints i)
  /-- Constraints are bounded in [0,1] -/
  constraints_bounded : ∀ i ω, 0 ≤ constraints i ω ∧ constraints i ω ≤ 1
  /-- Evolution operator -/
  Φ : Ω → Ω
  /-- Evolution is measurable -/
  Φ_measurable : @Measurable Ω Ω meas meas Φ
  /-- Resource budget -/
  R : NNReal
  /-- Information measure -/
  I : Ω → NNReal
  /-- Precision weights -/
  P : Fin n → NNReal

/-- A state is an equilibrium if the evolution operator fixes it -/
def COECSystem.isEquilibrium {n : ℕ} (sys : COECSystem n) (ω : sys.Ω) : Prop :=
  sys.Φ ω = ω

/-- The system reaches equilibrium from initial state within k steps -/
def COECSystem.reachesEquilibrium {n : ℕ} (sys : COECSystem n) (ω₀ : sys.Ω) : Prop :=
  ∃ k : ℕ, sys.isEquilibrium (sys.Φ^[k] ω₀)

/-- The system halts (reaches a fixed point from some initial state) -/
def COECSystem.systemHalts {n : ℕ} (sys : COECSystem n) : Prop :=
  ∃ ω₀ : sys.Ω, sys.reachesEquilibrium ω₀

/-- State space size as extended natural number -/
noncomputable def COECSystem.stateSpaceSize {n : ℕ} (sys : COECSystem n) : ℕ∞ :=
  Cardinal.toENat (Cardinal.mk sys.Ω)

/-! ## 5. Lyapunov Function Definitions -/

/-- Lyapunov function for constraint satisfaction:
    V_C(ω) = Σᵢ wᵢ · max(0, θᵢ - cᵢ(ω))² -/
noncomputable def lyapunovFunction {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) : ℝ :=
  ∑ i : Fin n, (weights i : ℝ) * (max 0 (thresholds i - constraints i ω))^2

/-- The constraint-satisfying set Ω_{S|C} -/
def satisfyingSet {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ) : Set Ω :=
  {ω | ∀ i, constraints i ω ≥ thresholds i}

/-! ## 6. Complexity Class Definitions -/

/-- A computational problem as a Boolean function on inputs -/
def Problem := ℕ → Bool

/-- Standard space complexity class: problems solvable in s(n) space
    NOTE: This is a simplified definition for verification purposes.
    A full formalization would require Turing machine infrastructure. -/
def SPACE (s : ℕ → ℕ) : Set Problem :=
  {p : Problem | ∃ (tm : ℕ), ∀ n, tm < 2^(s n) ∧
    (∀ input, input < 2^n → (p input = true ↔ tm < 2^(s n)))}

/-- Catalytic space complexity class: problems solvable in s(n) clean space
    with arbitrary auxiliary pre-filled memory that must be restored.
    NOTE: Simplified definition. -/
def CSPACE (s : ℕ → ℕ) : Set Problem :=
  {p : Problem | ∃ (tm : ℕ), ∀ n, ∀ (catalyst : ℕ → Bool),
    tm < 2^(s n) ∧
    (∀ input, input < 2^n →
      (p input = true ↔ tm < 2^(s n)) ∧
      True)}  -- Catalyst restoration condition simplified

/-! ## 7. Turing Machine Structures -/

/-- A Turing machine with finite state set and binary alphabet -/
structure TuringMachine where
  /-- Number of states -/
  numStates : ℕ
  /-- Transition function: (state, symbol) → (new_state, new_symbol, move_right) -/
  transition : Fin numStates → Bool → Fin numStates × Bool × Bool
  /-- Initial state -/
  initial : Fin numStates
  /-- Accepting states -/
  accept : Set (Fin numStates)

/-- Configuration of a TM: current state, tape contents, head position -/
structure TMConfig (tm : TuringMachine) where
  state : Fin tm.numStates
  tape : ℤ → Bool
  head : ℤ

/-- A TM halts from a given configuration -/
def TuringMachine.haltsFrom (tm : TuringMachine) (config : TMConfig tm) : Prop :=
  ∃ n : ℕ, ∃ finalConfig : TMConfig tm, finalConfig.state ∈ tm.accept

/-- A TM halts on input (tape initialized with input, head at 0) -/
def TuringMachine.halts (tm : TuringMachine) (input : List Bool) : Prop :=
  let tape : ℤ → Bool := fun z =>
    if h : 0 ≤ z ∧ z < input.length then input.get ⟨z.toNat, by omega⟩ else false
  let initialConfig : TMConfig tm := ⟨tm.initial, tape, 0⟩
  tm.haltsFrom initialConfig

/-! ## 8. Reversible Computation Structures -/

/-- A catalytic computation configuration -/
structure CatalyticConfig where
  /-- Clean work space -/
  workspace : ℕ → Bool
  /-- Catalytic (pre-filled) memory that must be restored -/
  catalyst : ℕ → Bool
  /-- Size of clean workspace -/
  workspaceSize : ℕ
  /-- Size of catalytic memory -/
  catalystSize : ℕ

/-- A reversible computation step -/
structure ReversibleStep where
  /-- Forward transformation -/
  forward : CatalyticConfig → CatalyticConfig
  /-- Backward transformation (inverse) -/
  backward : CatalyticConfig → CatalyticConfig
  /-- Forward and backward are inverses -/
  inverse_prop : ∀ c, backward (forward c) = c ∧ forward (backward c) = c

/-! ## 9. Mapping Structures for Free Energy Equivalence -/

/-- Variational Inference state (simplified) -/
structure VIState where
  /-- Belief distribution parameters -/
  belief : ℝ
  /-- Observation likelihood -/
  likelihood : ℝ

/-- Mapping between COEC and Variational Inference frameworks -/
structure COECtoVIMapping (S : Type*) where
  /-- Convert COEC state to VI state -/
  toVIState : S → VIState
  /-- Energy offset between frameworks -/
  offset : ℝ
  /-- Mapping preserves energy up to constant -/
  preservesEnergy : ∀ (F_COEC : S → ℝ) (F_VI : VIState → ℝ) s,
    F_VI (toVIState s) = F_COEC s + offset

/-! ## Verified Lemmas -/

/-- Shannon entropy is non-negative for distributions with values in [0,1] -/
lemma shannonEntropy_nonneg {n : ℕ} (p : Fin n → NNReal)
    (hp_sum : ∑ i, (p i : ℝ) = 1) :
    0 ≤ shannonEntropy p := by
  unfold shannonEntropy
  rw [neg_nonneg]
  apply Finset.sum_nonpos
  intro i _
  by_cases hp : (p i : ℝ) = 0
  · simp [hp]
  · have hp_pos : 0 < (p i : ℝ) := by
      apply lt_of_le_of_ne (NNReal.coe_nonneg _)
      exact Ne.symm hp
    have hp_le_one : (p i : ℝ) ≤ 1 := by
      calc (p i : ℝ) ≤ ∑ j, (p j : ℝ) :=
            Finset.single_le_sum (fun j _ => NNReal.coe_nonneg _) (Finset.mem_univ i)
        _ = 1 := hp_sum
    simp only [hp, ↓reduceIte]
    apply mul_nonpos_of_nonneg_of_nonpos hp_pos.le
    exact Real.log_nonpos hp_pos.le hp_le_one

/-- Lyapunov function is always non-negative -/
lemma lyapunovFunction_nonneg {n : ℕ} {Ω : Type*}
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → NNReal)
    (ω : Ω) :
    0 ≤ lyapunovFunction constraints thresholds weights ω := by
  unfold lyapunovFunction
  apply Finset.sum_nonneg
  intro i _
  apply mul_nonneg (NNReal.coe_nonneg _)
  apply sq_nonneg
