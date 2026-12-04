#!/usr/bin/env python3
"""
COEC Proof Generator - Aristotle CLI Integration

Generates Lean files with sorry placeholders and uses the Aristotle CLI
to fill in formal proofs for all 25 theorems in the COEC mathematical foundations.

Aristotle CLI usage:
- Generates .lean files with sorry blocks
- Runs `aristotle` CLI to fill proofs
- Uses "PROVIDED SOLUTION" hints in docstrings
- Outputs to lean/, markdown/, latex/ directories

Usage:
    python coec_proof_generator.py --stage all
    python coec_proof_generator.py --stage 0
    python coec_proof_generator.py --proof 6
    python coec_proof_generator.py --dry-run
    python coec_proof_generator.py --generate-only  # Just create Lean files, don't run Aristotle
"""

import asyncio
import json
import os
import re
import subprocess
import sys
import logging
from dataclasses import dataclass, field, asdict
from datetime import datetime
from enum import Enum
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

# Load API key from .env file
ENV_PATH = Path("/Users/rohanvinaik/semantic_probing/.env")
if ENV_PATH.exists():
    with open(ENV_PATH) as f:
        for line in f:
            if line.strip() and not line.startswith('#') and '=' in line:
                key, value = line.strip().split('=', 1)
                if key and not os.environ.get(key):
                    os.environ[key] = value

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s | %(levelname)s | %(message)s',
    datefmt='%H:%M:%S'
)
logger = logging.getLogger(__name__)

# Output directories
SCRIPT_DIR = Path(__file__).parent
LEAN_DIR = SCRIPT_DIR / "lean"
MARKDOWN_DIR = SCRIPT_DIR / "markdown"
LATEX_DIR = SCRIPT_DIR / "latex"
REPORTS_DIR = SCRIPT_DIR / "reports"
COMBINED_DIR = SCRIPT_DIR / "combined"


# =============================================================================
# Data Structures
# =============================================================================

class ProofStatus(Enum):
    """Status of a proof attempt."""
    PENDING = "pending"
    IN_PROGRESS = "in_progress"
    PROVEN = "proven"
    FALSIFIED = "falsified"
    TIMEOUT = "timeout"
    PARTIAL = "partial"  # Some sorries filled
    ERROR = "error"
    SKIPPED = "skipped"


@dataclass
class ProofDefinition:
    """Definition of a COEC theorem to prove."""
    id: int
    name: str
    lean_statement: str  # Actual Lean theorem statement
    natural_language: str  # English description
    proof_sketch: str  # PROVIDED SOLUTION hint for Aristotle
    discipline: str
    complexity_class: str
    exists_in_literature: str
    dependencies: List[int]
    stage: int
    imports: List[str] = field(default_factory=list)
    section: str = ""
    notes: str = ""


@dataclass
class ProofResult:
    """Result of a proof attempt."""
    proof_id: int
    status: ProofStatus
    lean_code: Optional[str] = None
    filled_proof: Optional[str] = None
    counterexample: Optional[str] = None
    aristotle_output: str = ""
    error_message: Optional[str] = None
    timestamp: str = field(default_factory=lambda: datetime.now().isoformat())
    sorries_before: int = 0
    sorries_after: int = 0

    def to_dict(self) -> dict:
        d = asdict(self)
        d['status'] = self.status.value
        return d


# =============================================================================
# All 25 COEC Proof Definitions with Lean Statements
# =============================================================================

PROOF_DEFINITIONS: List[ProofDefinition] = [
    # =========================================================================
    # STAGE 0: Core Definitions
    # =========================================================================
    ProofDefinition(
        id=1,
        name="Well-formedness of 7-tuple ontology",
        lean_statement="""
/--
The COEC 7-tuple (S, C, E, Φ, R, I, P) forms a well-defined mathematical structure.
S is a measure space, C is a set of measurable constraint functions, Φ is measurable.

PROVIDED SOLUTION
This follows from standard measure theory. The key steps are:
1. Define the structure with appropriate type constraints
2. Show that measurable functions form a well-defined set
3. Composition of measurable functions is measurable
4. The tuple is well-formed when all components satisfy their type requirements
-/
structure COECSystem where
  /-- State space carrier type -/
  Ω : Type*
  /-- Measurable space structure on Ω -/
  meas : MeasurableSpace Ω
  /-- Constraint functions mapping states to satisfaction levels in [0,1] -/
  constraints : Set (Ω → ℝ)
  /-- All constraints are measurable -/
  constraints_measurable : ∀ c ∈ constraints, Measurable c
  /-- Constraints are bounded in [0,1] -/
  constraints_bounded : ∀ c ∈ constraints, ∀ ω, 0 ≤ c ω ∧ c ω ≤ 1
  /-- Evolution operator -/
  Φ : Ω → Ω
  /-- Evolution is measurable -/
  Φ_measurable : Measurable Φ
  /-- Resource budget -/
  R : ℝ≥0
  /-- Information measure -/
  I : Ω → ℝ≥0
  /-- Precision weights -/
  P : (Ω → ℝ) → ℝ≥0

theorem coec_wellformed (sys : COECSystem) : True := by
  sorry
""",
        natural_language="""
The COEC 7-tuple (S, C, E, Φ, R, I, P) forms a well-defined mathematical structure where:
- S is a measure space (Ω_S, F, μ) of system states
- C is a set of measurable constraint functions c_i: Ω_S → [0,1]
- Φ is a measurable state evolution operator
- R is a resource budget, I is an information measure, P is precision weights
""",
        proof_sketch="""
This is a definitional proof showing the structure is well-formed.
Define the COECSystem structure with type-constrained fields.
The theorem follows trivially from the structure's type constraints.
""",
        discipline="Measure Theory",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[],
        stage=0,
        imports=["Mathlib.MeasureTheory.Measure.MeasureSpace", "Mathlib.Topology.MetricSpace.Basic"],
        section="1. Measure-Theoretic Foundations"
    ),

    # =========================================================================
    # STAGE 1: Foundational Properties
    # =========================================================================
    ProofDefinition(
        id=2,
        name="Fixed-point guarantee for constraint operators",
        lean_statement="""
/--
For a non-expansive operator on a closed convex subset of a Hilbert space,
there exists a fixed point. This guarantees constraint-satisfying states exist.

PROVIDED SOLUTION
Apply the Browder-Göhde-Kirk fixed-point theorem. The key steps are:
1. Non-expansive operators on closed bounded convex sets have fixed points
2. Use the iterative construction: x_{n+1} = (1-λ)x_n + λC(x_n)
3. Show the sequence converges to a fixed point
4. Alternatively, use Brouwer's theorem for compact convex sets
-/
theorem fixed_point_exists
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {K : Set E} (hK_nonempty : K.Nonempty) (hK_closed : IsClosed K)
    (hK_convex : Convex ℝ K) (hK_bounded : Bornology.IsBounded K)
    {C : E → E} (hC_maps : ∀ x ∈ K, C x ∈ K)
    (hC_nonexp : ∀ x y, x ∈ K → y ∈ K → ‖C x - C y‖ ≤ ‖x - y‖) :
    ∃ x ∈ K, C x = x := by
  sorry
""",
        natural_language="""
For a non-empty, closed, convex, bounded subset K of a Hilbert space H and a
non-expansive operator C: K → K, there exists at least one fixed point x* ∈ K
such that C(x*) = x*. This guarantees constraint-satisfying states exist.
""",
        proof_sketch="""
Apply the Browder-Göhde-Kirk fixed-point theorem for non-expansive mappings.
Key insight: bounded closed convex sets in Hilbert spaces have the fixed-point property.
Use Mathlib's existing fixed-point theorems or construct via Krasnoselskii iteration.
""",
        discipline="Nonlinear Analysis",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1],
        stage=1,
        imports=["Mathlib.Analysis.InnerProductSpace.Basic", "Mathlib.Topology.MetricSpace.Lipschitz",
                "Mathlib.Analysis.Normed.Group.Basic", "Mathlib.Topology.MetricSpace.Contracting"],
        section="2. Functional Analysis of Constraint Operators"
    ),

    ProofDefinition(
        id=4,
        name="Information gain non-negativity under constraints",
        lean_statement="""
/--
When constraints restrict a probability distribution, information gain is non-negative:
H(S) - H(S|C) ≥ 0, where H is Shannon entropy.

PROVIDED SOLUTION
Apply Jensen's inequality to the convex function f(x) = -x log(x).
Steps:
1. Define entropy H(p) = -∫ p(x) log p(x) dx
2. Conditional entropy H(S|C) ≤ H(S) by data processing inequality
3. The gap ΔI = H(S) - H(S|C) represents information gained
4. Equality holds iff the constraint is trivial (doesn't reduce state space)
-/
theorem info_gain_nonneg
    {Ω : Type*} [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    (p : Ω → ℝ≥0∞) (hp : ∫⁻ ω, p ω ∂μ = 1)
    (C : Set Ω) (hC : MeasurableSet C) (hC_pos : μ C > 0) :
    0 ≤ MeasureTheory.entropy μ - MeasureTheory.entropy (μ.restrict C) := by
  sorry
""",
        natural_language="""
For a probability distribution over state space Ω, when constraints C restrict
the state space, the information gain ΔI = H(S) - H(S|C) is non-negative.
Equality holds iff the constraints are trivial (don't reduce the state space).
""",
        proof_sketch="""
Apply Jensen's inequality to -log, which is convex.
Conditional entropy is always ≤ unconditional entropy.
Reference Cover & Thomas (2006) Chapter 2 for the standard proof.
""",
        discipline="Information Theory",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1],
        stage=1,
        imports=["Mathlib.Analysis.SpecialFunctions.Log.Basic", "Mathlib.MeasureTheory.Integral.Bochner",
                "Mathlib.Probability.Notation"],
        section="5. Information-Theoretic Formalisms"
    ),

    # =========================================================================
    # STAGE 2: Dynamical Properties
    # =========================================================================
    ProofDefinition(
        id=3,
        name="Lyapunov convergence for COEC systems",
        lean_statement="""
/--
For constraint set C with Lyapunov function V_C(ω) = Σᵢ pᵢ · max(0, θᵢ - cᵢ(ω))²,
if dV_C/dt < 0 outside the constraint-satisfying set, the system converges to that set.

PROVIDED SOLUTION
Standard Lyapunov stability argument:
1. V_C is positive definite outside Ω_{S|C}
2. V_C = 0 on Ω_{S|C} (all constraints satisfied)
3. dV_C/dt < 0 implies V_C decreases along trajectories
4. By LaSalle's invariance principle, trajectories converge to largest invariant set in {V_C = 0}
5. This invariant set is exactly Ω_{S|C}
-/
theorem lyapunov_convergence
    {Ω : Type*} [TopologicalSpace Ω] [MetricSpace Ω]
    (constraints : Fin n → (Ω → ℝ))
    (thresholds : Fin n → ℝ)
    (weights : Fin n → ℝ≥0)
    (flow : ℝ → Ω → Ω) -- continuous flow
    (V : Ω → ℝ := fun ω => ∑ i, weights i * (max 0 (thresholds i - constraints i ω))^2)
    (Ω_sat : Set Ω := {ω | ∀ i, constraints i ω ≥ thresholds i})
    (hV_deriv : ∀ ω ∉ Ω_sat, ∀ t > 0, V (flow t ω) < V ω) :
    ∀ ω₀, ∃ T, ∀ t ≥ T, flow t ω₀ ∈ Ω_sat := by
  sorry
""",
        natural_language="""
For constraint set C with Lyapunov function V_C(ω) = Σᵢ pᵢ · max(0, θᵢ - cᵢ(ω))²,
if dV_C(ω)/dt < 0 for all ω not in the constraint-satisfying set Ω_{S|C},
then the system converges to Ω_{S|C}.
""",
        proof_sketch="""
Apply Lyapunov stability theory from Khalil (2002).
V is a valid Lyapunov function candidate.
Use LaSalle's invariance principle for asymptotic stability.
The key is showing V → 0 implies all constraints satisfied.
""",
        discipline="Control Theory",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1, 2],
        stage=2,
        imports=["Mathlib.Analysis.Calculus.Deriv.Basic", "Mathlib.Topology.MetricSpace.Basic",
                "Mathlib.Algebra.BigOperators.Finprod"],
        section="4. Lyapunov Theory for Constraint Satisfaction"
    ),

    ProofDefinition(
        id=5,
        name="Free energy equivalence to Active Inference",
        lean_statement="""
/--
The COEC energy functional F(s) = E_physical(s) + Σᵢ wᵢ · cᵢ(s) is equivalent to
variational free energy F = D_KL[q || p] - E_q[log p(o|s)] under appropriate mapping.

PROVIDED SOLUTION
Show the equivalence by:
1. Express constraints as negative log-likelihood terms
2. Precision weights correspond to inverse variance in generative model
3. Physical energy maps to prior preferences
4. Minimizing COEC functional = minimizing variational free energy
5. Use the identity: D_KL[q||p] = ∫ q log(q/p)
-/
theorem free_energy_equivalence
    {S : Type*} [MeasurableSpace S]
    (E_phys : S → ℝ)
    (constraints : Fin n → (S → ℝ))
    (weights : Fin n → ℝ≥0)
    (F_COEC : S → ℝ := fun s => E_phys s + ∑ i, weights i * constraints i s)
    -- Variational free energy components
    (q p : S → ℝ≥0) -- distributions
    (likelihood : S → ℝ) -- log p(o|s)
    (D_KL : ℝ := ∫ s, q s * Real.log (q s / p s)) -- KL divergence
    (E_like : ℝ := ∫ s, q s * likelihood s) -- expected log-likelihood
    (F_VI : ℝ := D_KL - E_like) :
    ∃ (mapping : (S → ℝ≥0) → S), ∀ s, F_COEC s = F_VI := by
  sorry
""",
        natural_language="""
The COEC energy functional is equivalent to variational free energy from Active Inference:
F_COEC(s) = E_physical(s) + Σᵢ wᵢ · cᵢ(s) ≃ D_KL[q || p] - E_q[log p(o|s)]
""",
        proof_sketch="""
Reference Friston (2010) free energy principle.
Map constraint satisfaction to minimizing prediction error.
Show the mathematical equivalence via calculus of variations.
Key: constraints encode generative model structure.
""",
        discipline="Variational Calculus",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1, 4],
        stage=2,
        imports=["Mathlib.Analysis.Calculus.Deriv.Basic", "Mathlib.MeasureTheory.Integral.Bochner",
                "Mathlib.Analysis.SpecialFunctions.Log.Basic"],
        section="5. Information-Theoretic Formalisms"
    ),

    # =========================================================================
    # STAGE 3: Computability Foundation
    # =========================================================================
    ProofDefinition(
        id=6,
        name="Turing universality of COEC",
        lean_statement="""
/--
COEC systems are Turing-complete: any TM computation can be encoded as COEC.

PROVIDED SOLUTION
Proof by explicit construction:
1. Encode TM tape as state space Ω = ℤ → {0,1} × ℕ (tape + head position)
2. Encode each TM transition (q, a) → (q', a', d) as constraint:
   c_{q,a}(ω) = 1 iff state is q, current symbol is a, next state matches q', etc.
3. Evolution Φ updates according to transition constraints
4. Fixed points correspond to halting configurations
5. Since UTM exists as TM, UTM can be encoded as COEC, proving universality
-/
theorem coec_turing_universal :
    ∃ (encode : TuringMachine → COECSystem),
    ∀ tm input, tm.halts input ↔ (encode tm).reaches_equilibrium (encode_input input) := by
  sorry

-- Halting problem undecidability follows
theorem coec_halting_undecidable :
    ¬∃ (decide : COECSystem → Bool), ∀ sys, decide sys = true ↔ sys.halts := by
  sorry
""",
        natural_language="""
COEC systems are Turing-complete. Any computation performable by a Universal
Turing Machine can be performed by a COEC system. The halting problem remains
undecidable for COEC.
""",
        proof_sketch="""
Construct explicit encoding of TM configurations.
S = tape contents × head position × state.
Constraints encode valid transitions.
Fixed points = halting states.
Universality follows from UTM encodability.
""",
        discipline="Computability Theory",
        complexity_class="RE / undecidable",
        exists_in_literature="Yes",
        dependencies=[1, 2],
        stage=3,
        imports=["Mathlib.Computability.TuringMachine", "Mathlib.Computability.Halting"],
        section="6. Computational Complexity Analysis"
    ),

    ProofDefinition(
        id=7,
        name="Busy Beaver uncomputability bound",
        lean_statement="""
/--
Exhaustive search over COEC state spaces of size ≥ BB(n) is uncomputable.

PROVIDED SOLUTION
Direct reduction from BB uncomputability:
1. BB(n) = max steps before halting for n-state TMs
2. Rado (1962) proved BB is not computable
3. If exhaustive COEC search were computable, we could compute BB
4. Contradiction proves COEC exhaustive search is uncomputable
-/
theorem busy_beaver_bound :
    ¬∃ (search : COECSystem → Option Solution),
    ∀ sys, sys.state_space_size ≥ busyBeaver sys.n_constraints →
    (∃ sol, search sys = some sol) ↔ sys.has_solution := by
  sorry

-- BB is not computable
axiom busyBeaver_not_computable : ¬Computable busyBeaver
""",
        natural_language="""
Any algorithm exhaustively exploring a COEC state space whose size depends on
BB(n) (Busy Beaver function) encounters an uncomputability barrier. Since BB(n)
is not computable (Rado 1962), exhaustive search is impossible in general.
""",
        proof_sketch="""
Direct application of Busy Beaver uncomputability.
Reduce to halting problem.
Reference Rado (1962) for BB(n) definition and uncomputability proof.
""",
        discipline="Computability Theory",
        complexity_class="Uncomputable",
        exists_in_literature="Yes",
        dependencies=[6],
        stage=3,
        imports=["Mathlib.Computability.Halting"],
        section="6. Computational Complexity Analysis"
    ),

    ProofDefinition(
        id=8,
        name="Catalytic space compression theorem",
        lean_statement="""
/--
CSPACE(s(n)) ⊆ SPACE(s(n)²): catalytic space can be simulated with quadratic overhead.

PROVIDED SOLUTION
Two-phase reversible simulation (Buhrman et al. 2014):
1. Forward phase: Compute while storing all intermediate configurations
2. Backward phase: Uncompute to restore catalytic memory
3. Total space = s(n) for clean work + s(n) for checkpoints = O(s²)
4. Key insight: reversible computation preserves catalytic memory exactly
-/
theorem catalytic_space_compression (s : ℕ → ℕ) :
    CSPACE s ⊆ SPACE (fun n => (s n)^2) := by
  sorry
""",
        natural_language="""
CSPACE(s(n)) ⊆ SPACE(s(n)²): A machine with s(n) clean space and arbitrary
catalytic space can be simulated by a machine with s(n)² total space.
""",
        proof_sketch="""
Reference Buhrman et al. (2014).
Two-phase simulation: forward computes, backward restores.
Reversible computation preserves catalytic memory.
Space for checkpoints gives quadratic overhead.
""",
        discipline="Space Complexity",
        complexity_class="PSPACE-complete",
        exists_in_literature="Yes",
        dependencies=[6],
        stage=3,
        imports=["Mathlib.Computability.TuringMachine"],
        section="6. Computational Complexity Analysis"
    ),

    # =========================================================================
    # STAGE 4: Structural Extensions
    # =========================================================================
    ProofDefinition(
        id=9,
        name="Sheaf cohomology gluing for global consistency",
        lean_statement="""
/--
For distributed constraints as a sheaf F, global consistency holds when H¹(U,F) = 0.

PROVIDED SOLUTION
Standard sheaf cohomology argument:
1. Construct sheaf F where F(U) = local constraint solutions on U
2. Local solutions are sections of F over open sets
3. Čech cohomology H¹ measures obstruction to gluing
4. H¹ = 0 means every cocycle is a coboundary
5. This implies local solutions extend to global solutions
Reference Mac Lane & Moerdijk (1992) for sheaf theory.
-/
theorem sheaf_gluing_consistency
    {X : Type*} [TopologicalSpace X]
    (F : TopCat.Sheaf (Type*) X)
    (U : TopologicalSpace.Opens X)
    (H1_vanishes : CechCohomology 1 F U = 0) :
    ∀ (local_sols : ∀ i, F.val.obj (U i)),
    (∀ i j, compatible (local_sols i) (local_sols j)) →
    ∃ (global_sol : F.val.obj U), ∀ i, restrict global_sol (U i) = local_sols i := by
  sorry
""",
        natural_language="""
For a distributed constraint system represented as a sheaf F over state space,
global consistency (existence of global solutions) is guaranteed when the first
Čech cohomology vanishes: H¹(U, F) = 0.
""",
        proof_sketch="""
Standard sheaf cohomology from Mac Lane & Moerdijk.
H¹ = 0 means cocycle = coboundary.
Apply descent for sheaves to glue local solutions.
""",
        discipline="Algebraic Topology",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1, 2],
        stage=4,
        imports=["Mathlib.Topology.Sheaves.Sheaf", "Mathlib.CategoryTheory.Sites.Sheaf"],
        section="10. Category Theory and Sheaf Cohomology"
    ),

    ProofDefinition(
        id=10,
        name="Persistent homology stability",
        lean_statement="""
/--
Bottleneck distance between persistence diagrams is bounded by sup-norm of functions.

PROVIDED SOLUTION
Cohen-Steiner et al. (2007) stability theorem:
1. For filtrations induced by f and g, persistence diagrams PD_f and PD_g exist
2. Optimal matching between diagrams bounds bottleneck distance
3. W_∞(PD_f, PD_g) ≤ ||f - g||_∞
4. Key insight: small perturbations cause small changes in persistence
5. This ensures topological features are robust to noise
-/
theorem persistence_stability
    {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    bottleneckDistance (persistenceDiagram f) (persistenceDiagram g) ≤ ‖f - g‖_∞ := by
  sorry
""",
        natural_language="""
For continuous functions f, g: X → ℝ, the bottleneck distance between their
persistence diagrams is bounded: W_∞(PD_f, PD_g) ≤ ||f - g||_∞.
""",
        proof_sketch="""
Reference Cohen-Steiner et al. (2007) stability theorem.
Construct matching between persistence diagrams.
Bijection preserves birth-death intervals up to perturbation.
""",
        discipline="Computational Topology",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1],
        stage=4,
        imports=["Mathlib.Topology.Basic", "Mathlib.Analysis.Normed.Group.Basic"],
        section="7. Topological Data Analysis Integration"
    ),

    ProofDefinition(
        id=11,
        name="Johnson-Lindenstrauss hypervector bounds",
        lean_statement="""
/--
Random projections preserve pairwise distances with high probability (JL lemma).

PROVIDED SOLUTION
Johnson-Lindenstrauss lemma + Chernoff concentration:
1. For n points in ℝ^d, project to ℝ^D where D = O(log n / ε²)
2. Each projection preserves distances up to factor (1±ε)
3. Union bound over all n² pairs gives probability ≥ 1 - δ
4. Chernoff bound handles the tail probability
5. This justifies hyperdimensional computing for similarity-preserving embeddings
-/
theorem jl_projection
    (n d : ℕ) (ε δ : ℝ) (hε : 0 < ε) (hε' : ε < 1) (hδ : 0 < δ)
    (D : ℕ := Nat.ceil (8 * Real.log n / ε^2))
    (points : Fin n → EuclideanSpace ℝ (Fin d)) :
    ∃ (R : EuclideanSpace ℝ (Fin d) →ₗ[ℝ] EuclideanSpace ℝ (Fin D)),
    ∀ i j, (1 - ε) * ‖points i - points j‖^2 ≤ ‖R (points i) - R (points j)‖^2
         ∧ ‖R (points i) - R (points j)‖^2 ≤ (1 + ε) * ‖points i - points j‖^2 := by
  sorry
""",
        natural_language="""
For n points in ℝ^d and random projection to ℝ^D where D = O(log n / ε²),
with high probability: (1-ε)||xᵢ-xⱼ||² ≤ ||Rxᵢ-Rxⱼ||² ≤ (1+ε)||xᵢ-xⱼ||².
""",
        proof_sketch="""
Johnson-Lindenstrauss lemma.
Chernoff bound for concentration.
Reference Kanerva (2009) for HDC application.
""",
        discipline="Random Projections",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1],
        stage=4,
        imports=["Mathlib.Analysis.InnerProductSpace.EuclideanDist", "Mathlib.Probability.ProbabilityMassFunction.Basic"],
        section="9. Hyperdimensional Computing Integration"
    ),

    ProofDefinition(
        id=14,
        name="Polyak-Łojasiewicz convergence rate",
        lean_statement="""
/--
Under PL condition ||∇f||² ≥ μ(f - f*), gradient descent converges exponentially.

PROVIDED SOLUTION
Standard optimization proof:
1. PL condition: ||∇f(x)||² ≥ μ(f(x) - f*)
2. Gradient descent: x_{t+1} = x_t - η∇f(x_t)
3. By descent lemma: f(x_{t+1}) - f* ≤ (1 - ηL)(f(x_t) - f*) when η ≤ 1/L
4. Under PL, this gives: f(x_t) - f* ≤ (1 - μη)^t (f(x_0) - f*)
5. Exponential convergence rate O((1-μη)^t)
-/
theorem pl_convergence
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (f : E → ℝ) (f_star : ℝ) (μ L : ℝ) (hμ : 0 < μ) (hL : 0 < L)
    (hPL : ∀ x, ‖gradient f x‖^2 ≥ μ * (f x - f_star))
    (hSmooth : ∀ x y, f y ≤ f x + inner (gradient f x) (y - x) + L/2 * ‖y - x‖^2)
    (η : ℝ) (hη : 0 < η) (hη' : η ≤ 1/L)
    (x : ℕ → E) (hGD : ∀ t, x (t+1) = x t - η • gradient f (x t)) :
    ∀ t, f (x t) - f_star ≤ (1 - μ * η)^t * (f (x 0) - f_star) := by
  sorry
""",
        natural_language="""
If ||∇f(x)||² ≥ μ(f(x) - f*) (Polyak-Łojasiewicz condition), then gradient
descent converges exponentially: f(x_t) - f* ≤ (1-μη)^t (f(x₀) - f*).
""",
        proof_sketch="""
Standard optimization result.
PL condition is weaker than strong convexity.
Apply descent lemma with smoothness bound.
""",
        discipline="Optimization Theory",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[3],
        stage=4,
        imports=["Mathlib.Analysis.Calculus.Gradient", "Mathlib.Analysis.InnerProductSpace.Basic"],
        section="12. Algorithmic Implementations"
    ),

    ProofDefinition(
        id=15,
        name="Categorical product preserves complexity",
        lean_statement="""
/--
Products in C_COEC have complexity = max of component complexities.

PROVIDED SOLUTION
Standard categorical argument:
1. Product in category is componentwise: (sys₁ × sys₂).eval = (sys₁.eval, sys₂.eval)
2. Complexity class forms a lattice with max as join
3. Product computation time = max(time₁, time₂) when parallel
4. Sequential gives sum, but complexity class determined by max
5. Limits/colimits preserve complexity bounds
-/
theorem product_complexity
    {n : ℕ} (systems : Fin n → COECSystem)
    (complexities : Fin n → ComplexityClass)
    (h : ∀ i, hasComplexity (systems i) (complexities i)) :
    hasComplexity (∏ i, systems i) (⨆ i, complexities i) := by
  sorry
""",
        natural_language="""
Products in the category C_COEC are computed componentwise. If each factor has
complexity class Cᵢ, the product has class max_i{Cᵢ}.
""",
        proof_sketch="""
Standard categorical product construction.
Complexity classes form a lattice.
Apply universal property of products.
""",
        discipline="Category Theory",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[6],
        stage=4,
        imports=["Mathlib.CategoryTheory.Limits.Shapes.Products"],
        section="10. Category Theory and Sheaf Cohomology"
    ),

    # =========================================================================
    # STAGE 5: Security & Monitoring
    # =========================================================================
    ProofDefinition(
        id=12,
        name="Proof-of-Constraint ledger security",
        lean_statement="""
/--
Merkle-tree based Proof-of-Constraint has O(log n) proof size and collision-resistance security.

PROVIDED SOLUTION
Standard cryptographic proof:
1. Merkle tree with n leaves has depth O(log n)
2. Proof = path from leaf to root = O(log n) hashes
3. Forgery requires finding collision in hash function
4. Under collision-resistance assumption, forgery probability negligible
5. Second-preimage resistance ensures integrity
-/
theorem merkle_security
    (H : HashFunction) [CollisionResistant H]
    (n : ℕ) (leaves : Fin n → ByteArray)
    (tree : MerkleTree H leaves) :
    tree.proof_size = O(Nat.log2 n) ∧
    ∀ fake_leaves, fake_leaves ≠ leaves →
      MerkleTree H fake_leaves ≠ tree := by
  sorry
""",
        natural_language="""
A Proof-of-Constraint blockchain using Merkle trees has O(log n) proof size
and security reducing to hash function collision resistance.
""",
        proof_sketch="""
Standard Merkle tree security.
Reduce forgery to hash collision.
Reference cryptography literature.
""",
        discipline="Cryptography",
        complexity_class="Assumed hard",
        exists_in_literature="Yes",
        dependencies=[1, 6],
        stage=5,
        imports=[],
        section="6. Computational Complexity Analysis"
    ),

    ProofDefinition(
        id=13,
        name="Runtime drift audit via concentration",
        lean_statement="""
/--
Hoeffding's inequality bounds probability of constraint satisfaction deviation.

PROVIDED SOLUTION
Direct Hoeffding application:
1. Let Xᵢ ∈ [0,1] be constraint satisfaction samples
2. Sample mean X̄ = (1/n)∑Xᵢ estimates E[X]
3. P[|X̄ - E[X]| ≥ ε] ≤ 2exp(-2nε²)
4. With n samples, deviation > ε occurs with exponentially small probability
5. This enables statistical monitoring of drift
-/
theorem hoeffding_drift_audit
    (n : ℕ) (samples : Fin n → ℝ)
    (h_bounded : ∀ i, 0 ≤ samples i ∧ samples i ≤ 1)
    (μ : ℝ) (h_mean : μ = ∑ i, samples i / n)
    (ε : ℝ) (hε : 0 < ε) :
    -- P[|sample_mean - true_mean| ≥ ε] ≤ 2 * exp(-2 * n * ε²)
    drift_probability n ε ≤ 2 * Real.exp (-2 * n * ε^2) := by
  sorry
""",
        natural_language="""
By Hoeffding's inequality, given n samples from constraint satisfaction,
P[|observed - expected| ≥ ε] ≤ 2e^(-2nε²).
""",
        proof_sketch="""
Direct Hoeffding's inequality application.
Bounded random variables in [0,1].
Union bound for multiple constraints.
""",
        discipline="Statistical Learning",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[1, 4],
        stage=5,
        imports=["Mathlib.Probability.Variance", "Mathlib.Analysis.SpecialFunctions.Exp"],
        section="6. Computational Complexity Analysis"
    ),

    # =========================================================================
    # STAGE 6: Complexity Connections
    # =========================================================================
    ProofDefinition(
        id=16,
        name="COEC to SAT polynomial reduction",
        lean_statement="""
/--
Any finite COEC constraint satisfaction reduces to SAT in polynomial time.

PROVIDED SOLUTION
Explicit polynomial reduction:
1. Discretize continuous state space to finite grid of size poly(1/ε)
2. For each grid point ω, create Boolean variable x_ω
3. For constraint cᵢ(ω) ≥ θᵢ, create clause: ∨{x_ω : cᵢ(ω) ≥ θᵢ}
4. Formula size = O(|grid| × |constraints|) = poly(input size)
5. SAT assignment ↔ constraint-satisfying state
-/
theorem coec_to_sat_reduction
    (sys : FiniteCOECSystem) :
    ∃ (φ : SATFormula) (encode : sys.Ω → SATAssignment) (decode : SATAssignment → sys.Ω),
    (size φ ≤ poly (size sys)) ∧
    (∀ ω, sys.satisfies ω ↔ φ.satisfiedBy (encode ω)) := by
  sorry
""",
        natural_language="""
Any finite COEC constraint satisfaction problem reduces to SAT in polynomial
time: COEC ≤_p SAT.
""",
        proof_sketch="""
Discretize continuous state space.
Encode threshold constraints as clauses.
Show polynomial blowup in encoding.
This is COEC-specific proof.
""",
        discipline="Computational Complexity",
        complexity_class="NP-complete",
        exists_in_literature="No (COEC-specific)",
        dependencies=[1, 6],
        stage=6,
        imports=[],
        section="6. Computational Complexity Analysis"
    ),

    ProofDefinition(
        id=17,
        name="Convex COEC tractability",
        lean_statement="""
/--
If energy and all constraints are convex, COEC is solvable in polynomial time.

PROVIDED SOLUTION
Standard convex optimization:
1. Convex E and convex cᵢ → convex feasible region
2. KKT conditions: ∇E + ∑λᵢ∇cᵢ = 0, λᵢ(cᵢ - θᵢ) = 0
3. Interior point methods find KKT point in poly time
4. Barrier method: minimize E(x) - μ∑log(cᵢ(x) - θᵢ)
5. As μ → 0, converges to constrained optimum
-/
theorem convex_coec_tractable
    (sys : COECSystem)
    (h_E_convex : ConvexOn ℝ sys.Ω sys.E)
    (h_c_convex : ∀ c ∈ sys.constraints, ConvexOn ℝ sys.Ω c) :
    ∃ (algo : COECSystem → Option sys.Ω),
    (time_complexity algo = poly (size sys)) ∧
    (∀ sol, algo sys = some sol → sys.is_optimal sol) := by
  sorry
""",
        natural_language="""
If all constraints and energy are convex, COEC reduces to convex optimization,
solvable in polynomial time via interior point methods.
""",
        proof_sketch="""
Standard convex optimization.
KKT conditions for constrained optima.
Interior point method complexity.
""",
        discipline="Convex Optimization",
        complexity_class="P",
        exists_in_literature="Partial (KKT)",
        dependencies=[2, 3],
        stage=6,
        imports=["Mathlib.Analysis.Convex.Function"],
        section="6. Computational Complexity Analysis"
    ),

    # =========================================================================
    # STAGE 7: Physical Foundations
    # =========================================================================
    ProofDefinition(
        id=18,
        name="Quantum COEC Grover speedup",
        lean_statement="""
/--
Quantum COEC finds constraint-satisfying states in O(√N) vs O(N) classically.

PROVIDED SOLUTION
Apply Grover's algorithm (1996):
1. Encode state space as N quantum basis states
2. Constraint satisfaction as oracle O|x⟩ = (-1)^{f(x)}|x⟩ where f(x)=1 if x satisfies
3. Grover iteration: (2|ψ⟩⟨ψ| - I)O amplifies marked states
4. After O(√N) iterations, measurement finds solution w.h.p.
5. Lower bound: Ω(√N) queries needed (BBBV theorem)
-/
theorem grover_speedup
    (N : ℕ) (f : Fin N → Bool) (h_exists : ∃ x, f x = true) :
    ∃ (quantum_algo : QuantumCircuit),
    quantum_algo.query_complexity = O(Nat.sqrt N) ∧
    quantum_algo.success_probability ≥ 1 - 1/N := by
  sorry
""",
        natural_language="""
Quantum-COEC finds constraint-satisfying states in O(√N) operations vs O(N)
classically, via Grover's algorithm.
""",
        proof_sketch="""
Apply Grover's search algorithm.
Encode constraints as oracle.
Amplitude amplification gives √N speedup.
""",
        discipline="Quantum Computing",
        complexity_class="BQP",
        exists_in_literature="Yes",
        dependencies=[6],
        stage=7,
        imports=[],
        section="8. Quantum COEC Formalisms"
    ),

    ProofDefinition(
        id=19,
        name="Landauer bound for COEC transitions",
        lean_statement="""
/--
COEC transitions erasing ΔI bits of information require work ≥ k_B T ΔI ln 2.

PROVIDED SOLUTION
Landauer's principle (1961):
1. Erasing 1 bit requires dissipating ≥ k_B T ln 2 energy
2. COEC constraint satisfaction reduces entropy (gains information)
3. This information processing has thermodynamic cost
4. Work required: W ≥ k_B T ΔI ln 2 where ΔI is information gained
5. This is a fundamental physical limit, not a technological one
-/
theorem landauer_bound
    (T : ℝ) (hT : 0 < T) -- temperature
    (ΔI : ℝ) (hΔI : 0 ≤ ΔI) -- information change in bits
    (W : ℝ) -- work required
    (h_transition : is_valid_transition W ΔI) :
    W ≥ k_B * T * ΔI * Real.log 2 := by
  sorry

def k_B : ℝ := 1.380649e-23 -- Boltzmann constant
""",
        natural_language="""
COEC transitions changing information by ΔI bits require work W ≥ k_B T ΔI ln 2
(Landauer's principle).
""",
        proof_sketch="""
Landauer's principle (1961).
Information erasure = dissipation.
Constraint satisfaction = information processing.
""",
        discipline="Thermodynamics",
        complexity_class="P",
        exists_in_literature="Yes",
        dependencies=[4, 6],
        stage=7,
        imports=["Mathlib.Analysis.SpecialFunctions.Log.Basic"],
        section="5. Information-Theoretic Formalisms"
    ),

    # =========================================================================
    # STAGE 8: Advanced Topology
    # =========================================================================
    ProofDefinition(
        id=21,
        name="Homotopy lifting for constraint robustness",
        lean_statement="""
/--
If constraint fibres have π₁ = 0, solution space is path-connected.

PROVIDED SOLUTION
Homotopy lifting property:
1. View constraint manifold as base B of fibre bundle
2. Solution set = fibre over satisfied constraints
3. If π₁(fibre) = 0, homotopy lifts uniquely
4. Path in constraint space lifts to path in solution space
5. This ensures solutions are continuously deformable
-/
theorem homotopy_lifting_robustness
    {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
    (p : E → B) [IsFibreBundle p]
    (h_simply_connected : ∀ b : B, π₁ (p ⁻¹' {b}) = 1) :
    ∀ (γ : Path B) (e₀ : E) (h : p e₀ = γ.start),
    ∃! (γ_lift : Path E), p ∘ γ_lift = γ ∧ γ_lift.start = e₀ := by
  sorry
""",
        natural_language="""
If fibres over the constraint manifold have trivial π₁, constraint satisfaction
is path-connected - solutions can be continuously deformed into each other.
""",
        proof_sketch="""
Fibre bundle homotopy lifting.
π₁ = 0 implies unique path lifts.
Path-connectedness of solution space follows.
""",
        discipline="Algebraic Topology",
        complexity_class="P",
        exists_in_literature="No (COEC context)",
        dependencies=[9, 10],
        stage=8,
        imports=["Mathlib.Topology.Homotopy.Basic", "Mathlib.Topology.FiberBundle.Basic"],
        section="7. Topological Data Analysis Integration"
    ),

    ProofDefinition(
        id=22,
        name="Hypervector error-correcting capacity",
        lean_statement="""
/--
Hypervector codes have minimum distance bounds analogous to LDPC codes.

PROVIDED SOLUTION
Coding theory analysis:
1. Random hypervectors have expected pairwise distance d/2 (for d dimensions)
2. Minimum distance d_min determines error-correction radius
3. Can correct up to ⌊(d_min-1)/2⌋ errors
4. For random codes, d_min ≈ d(1/2 - O(1/√d)) w.h.p.
5. This gives O(d) error-correction capacity
-/
theorem hypervector_error_correction
    (d : ℕ) (code : HypervectorCode d) :
    code.decoding_radius ≤ (code.minimum_distance - 1) / 2 := by
  sorry
""",
        natural_language="""
Hypervector representations have error-correcting capacity: decoding radius
r ≤ ⌊(d_min-1)/2⌋ where d_min is minimum distance.
""",
        proof_sketch="""
Adapt LDPC code theory.
Compute minimum distance for random codes.
Syndrome decoding analysis.
""",
        discipline="Coding Theory",
        complexity_class="P",
        exists_in_literature="Partial (LDPC)",
        dependencies=[11],
        stage=8,
        imports=[],
        section="9. Hyperdimensional Computing Integration"
    ),

    ProofDefinition(
        id=23,
        name="Distributed COEC fixed-point consensus",
        lean_statement="""
/--
Asynchronous distributed COEC achieves global equilibrium under compatibility.

PROVIDED SOLUTION
Distributed algorithms argument:
1. Compatible local constraints: no contradictions between agents
2. Message passing preserves constraint satisfaction information
3. Dijkstra-Scholten termination: detect when all agents stable
4. Chandy-Lamport snapshots: capture consistent global state
5. Eventual consistency: system converges to global fixed point
-/
theorem distributed_consensus
    (agents : Finset Agent)
    (local_constraints : Agent → Set Constraint)
    (h_compatible : ∀ a b, compatible (local_constraints a) (local_constraints b)) :
    ∃ (fixed_point : Agent → State),
    (∀ a, satisfies (local_constraints a) (fixed_point a)) ∧
    (∀ a b, consistent (fixed_point a) (fixed_point b)) := by
  sorry
""",
        natural_language="""
For asynchronous distributed COEC with compatible local constraints, global
constraint equilibrium is achievable.
""",
        proof_sketch="""
Dijkstra-Scholten termination detection.
Chandy-Lamport snapshots for consistency.
Eventual consistency argument.
""",
        discipline="Distributed Algorithms",
        complexity_class="P (poly-msg)",
        exists_in_literature="Partial",
        dependencies=[2, 9],
        stage=8,
        imports=[],
        section="12. Algorithmic Implementations"
    ),

    # =========================================================================
    # STAGE 9: Novel Contributions
    # =========================================================================
    ProofDefinition(
        id=20,
        name="Sheafified Active Inference equivalence",
        lean_statement="""
/--
Bayesian networks ≃ co-sheaves on constraint poset; belief propagation ≃ sheaf restriction.

PROVIDED SOLUTION
Novel categorical construction:
1. Constraint poset P: partial order by constraint implication
2. Co-sheaf F: P → Type assigns belief states to constraint combinations
3. Restriction maps = marginalization in Bayesian network
4. Belief propagation = computing compatible local sections
5. Posterior = global section of co-sheaf
This unifies Bayesian inference and constraint satisfaction categorically.
-/
theorem sheafified_active_inference
    (bn : BayesianNetwork) (P : ConstraintPoset) :
    ∃ (F : CoSheaf P),
    (bn.belief_propagation ≃ F.restriction_maps) ∧
    (bn.posterior ≃ F.global_section) := by
  sorry
""",
        natural_language="""
Bayesian networks are equivalent to co-sheaves on the constraint poset.
Belief propagation corresponds to sheaf restriction maps.
""",
        proof_sketch="""
Novel synthesis: develop categorical semantics for active inference.
Beliefs correspond to sections.
Message passing = restriction maps.
Requires original mathematical work.
""",
        discipline="Category Theory + PGMs",
        complexity_class="P",
        exists_in_literature="No",
        dependencies=[5, 9],
        stage=9,
        imports=["Mathlib.CategoryTheory.Sites.Sheaf"],
        section="10. Category Theory and Sheaf Cohomology"
    ),

    ProofDefinition(
        id=24,
        name="Probabilistic completeness of COEC search",
        lean_statement="""
/--
If solution measure ≥ ε, random sampling finds solution in O(1/ε) samples w.h.p.

PROVIDED SOLUTION
Probabilistic argument:
1. Solution set has measure μ(S) ≥ ε in state space
2. Each random sample hits solution with probability ≥ ε
3. After n = O(log(1/δ)/ε) samples, failure probability ≤ (1-ε)^n ≤ δ
4. This gives PAC-style guarantee
5. Relates to measure concentration and PAC learning
-/
theorem probabilistic_completeness
    (sys : COECSystem) (ε δ : ℝ) (hε : 0 < ε) (hδ : 0 < δ)
    (h_measure : μ sys.solution_set ≥ ε) :
    let n := Nat.ceil (Real.log (1/δ) / ε)
    random_sampler_success_prob sys n ≥ 1 - δ := by
  sorry
""",
        natural_language="""
If solution set has measure ≥ ε, random sampling finds a solution with
probability ≥ 1-δ after O(log(1/δ)/ε) samples.
""",
        proof_sketch="""
Measure concentration argument.
Coupon collector style analysis.
PAC-learning connection.
Requires original work.
""",
        discipline="Probabilistic Algorithms",
        complexity_class="BPP",
        exists_in_literature="No",
        dependencies=[2, 4, 6],
        stage=9,
        imports=["Mathlib.Probability.ProbabilityMassFunction.Basic"],
        section="6. Computational Complexity Analysis"
    ),

    ProofDefinition(
        id=25,
        name="Index theorem for COEC manifolds",
        lean_statement="""
/--
Hypothetical: Euler characteristic of COEC manifold relates to computational resources.

PROVIDED SOLUTION
Speculative Atiyah-Singer generalization:
1. Define COEC constraint manifold M_C as smooth submanifold
2. Define elliptic operator D on M_C encoding constraint structure
3. Index theorem: ind(D) = χ(M_C) = ∑(-1)^i dim H^i(M_C)
4. Conjecture: ind(D) bounds computational resource requirements
5. This would link topology to complexity - highly speculative
-/
theorem coec_index_theorem
    (M : COECManifold) (D : EllipticOperator M) :
    index D = eulerCharacteristic M := by
  sorry

-- Speculative connection to complexity
axiom index_complexity_conjecture :
    ∀ M : COECManifold, complexity_bound M ≤ |eulerCharacteristic M|
""",
        natural_language="""
Hypothetical generalization of Atiyah-Singer: the Euler characteristic of
COEC manifold relates topological invariants to computational resources.
""",
        proof_sketch="""
Generalize Atiyah-Singer index theorem.
Define COEC-specific elliptic operator.
Heat kernel method for index computation.
Highly speculative - may not exist as stated.
""",
        discipline="Differential Geometry",
        complexity_class="P",
        exists_in_literature="No",
        dependencies=[3, 9, 10],
        stage=9,
        imports=["Mathlib.Geometry.Manifold.Instances.Real"],
        section="7. Topological Data Analysis Integration"
    ),
]


# =============================================================================
# Lean File Generation
# =============================================================================

def generate_lean_file(proof: ProofDefinition, dependencies_lean: Dict[int, str] = None) -> str:
    """Generate a Lean file for Aristotle to fill."""
    lines = []

    # Imports MUST come first (Aristotle adds header comments, so keep imports at top)
    lines.append("import Mathlib")
    for imp in proof.imports:
        if imp and not imp.startswith("Mathlib"):
            lines.append(f"import {imp}")
    lines.append("")

    # Header (after imports)
    lines.append(f"/-!")
    lines.append(f"# COEC Proof {proof.id}: {proof.name}")
    lines.append(f"")
    lines.append(f"Section: {proof.section}")
    lines.append(f"Discipline: {proof.discipline}")
    lines.append(f"Complexity: {proof.complexity_class}")
    lines.append(f"Dependencies: {proof.dependencies if proof.dependencies else 'None'}")
    lines.append(f"-/")
    lines.append("")

    # Open namespaces
    lines.append("open MeasureTheory Topology Filter")
    lines.append("")

    # Include dependency artifacts if available
    if dependencies_lean:
        for dep_id in proof.dependencies:
            if dep_id in dependencies_lean and dependencies_lean[dep_id]:
                lines.append(f"-- From Proof {dep_id}")
                lines.append(f"-- (dependency context)")
                lines.append("")

    # The theorem with sorry to fill
    lines.append(proof.lean_statement.strip())
    lines.append("")

    return "\n".join(lines)


def generate_markdown(proof: ProofDefinition, result: ProofResult) -> str:
    """Generate Markdown documentation for a proof."""
    status_emoji = {
        ProofStatus.PROVEN: "✅",
        ProofStatus.FALSIFIED: "❌",
        ProofStatus.TIMEOUT: "⏱️",
        ProofStatus.PARTIAL: "🔶",
        ProofStatus.ERROR: "⚠️",
        ProofStatus.SKIPPED: "⊘",
    }

    lines = [
        f"# Proof {proof.id}: {proof.name}",
        "",
        f"**Status:** {status_emoji.get(result.status, '?')} {result.status.value.upper()}",
        f"**Section:** {proof.section}",
        f"**Discipline:** {proof.discipline}",
        f"**Complexity:** {proof.complexity_class}",
        f"**Dependencies:** {proof.dependencies if proof.dependencies else 'None'}",
        "",
        "---",
        "",
        "## Statement (Natural Language)",
        "",
        proof.natural_language.strip(),
        "",
        "## Lean Statement",
        "",
        "```lean4",
        proof.lean_statement.strip(),
        "```",
        "",
    ]

    if result.filled_proof:
        lines.extend([
            "## Proof (Filled by Aristotle)",
            "",
            "```lean4",
            result.filled_proof,
            "```",
            "",
        ])

    if result.counterexample:
        lines.extend([
            "## Counterexample Found",
            "",
            f"> {result.counterexample}",
            "",
        ])

    if result.aristotle_output:
        lines.extend([
            "## Aristotle Output",
            "",
            "```",
            result.aristotle_output[:2000],  # Truncate if very long
            "```",
            "",
        ])

    lines.extend([
        "---",
        "",
        f"*Generated: {result.timestamp}*",
        f"*Sorries: {result.sorries_before} → {result.sorries_after}*",
    ])

    return "\n".join(lines)


def generate_latex(proof: ProofDefinition, result: ProofResult) -> str:
    """Generate LaTeX for a proof."""
    def escape(text):
        for old, new in [('\\', r'\textbackslash{}'), ('&', r'\&'), ('%', r'\%'),
                        ('$', r'\$'), ('#', r'\#'), ('_', r'\_'), ('{', r'\{'), ('}', r'\}')]:
            text = text.replace(old, new)
        return text

    status_color = {
        ProofStatus.PROVEN: "green!60!black",
        ProofStatus.FALSIFIED: "red",
        ProofStatus.PARTIAL: "orange",
    }.get(result.status, "gray")

    lines = [
        r"\documentclass[11pt]{article}",
        r"\usepackage[utf8]{inputenc}",
        r"\usepackage{amsmath,amssymb,amsthm}",
        r"\usepackage{xcolor}",
        r"\usepackage{listings}",
        r"\usepackage[margin=1in]{geometry}",
        r"\lstset{basicstyle=\ttfamily\small,breaklines=true,frame=single}",
        r"\begin{document}",
        "",
        f"\\section*{{Proof {proof.id}: {escape(proof.name)}}}",
        "",
        f"\\textbf{{Status:}} \\textcolor{{{status_color}}}{{{result.status.value.upper()}}}\\\\",
        f"\\textbf{{Discipline:}} {escape(proof.discipline)}",
        "",
        r"\subsection*{Statement}",
        escape(proof.natural_language.strip()),
        "",
        r"\subsection*{Lean Code}",
        r"\begin{lstlisting}",
        proof.lean_statement.strip(),
        r"\end{lstlisting}",
        "",
    ]

    if result.filled_proof:
        lines.extend([
            r"\subsection*{Proof}",
            r"\begin{lstlisting}",
            result.filled_proof,
            r"\end{lstlisting}",
        ])

    lines.append(r"\end{document}")
    return "\n".join(lines)


# =============================================================================
# Aristotle CLI Integration
# =============================================================================

def count_sorries(lean_code: str) -> int:
    """Count sorry occurrences in Lean code."""
    return len(re.findall(r'\bsorry\b', lean_code))


def run_aristotle(lean_file: Path, timeout: Optional[int] = None) -> Tuple[bool, str, str]:
    """
    Run Aristotle CLI on a Lean file.

    Returns: (success, output, filled_content)
    """
    try:
        # Read original content
        original = lean_file.read_text()
        original_sorries = count_sorries(original)

        # Output file is automatically named <input>_aristotle.lean
        output_file = lean_file.with_stem(lean_file.stem + "_aristotle")

        # Run Aristotle with prove-from-file subcommand
        logger.info(f"  Running Aristotle on {lean_file.name}...")
        result = subprocess.run(
            [
                "aristotle",
                "prove-from-file",
                str(lean_file),
                "--no-validate-lean-project",
                "--no-auto-add-imports",
                "--output-file", str(output_file)
            ],
            capture_output=True,
            text=True,
            timeout=timeout,
            env={**os.environ, "ARISTOTLE_API_KEY": os.environ.get("ARISTOTLE_API_KEY", "")}
        )

        output = result.stdout + result.stderr

        # Read from output file if it exists, otherwise original file
        if output_file.exists():
            filled = output_file.read_text()
        else:
            filled = lean_file.read_text()
        filled_sorries = count_sorries(filled)

        success = filled_sorries < original_sorries
        return success, output, filled

    except subprocess.TimeoutExpired:
        return False, "Timeout", lean_file.read_text()
    except FileNotFoundError:
        return False, "Aristotle CLI not found. Install with: pip install aristotlelib", ""
    except Exception as e:
        return False, str(e), ""


# =============================================================================
# Proof Executor
# =============================================================================

class COECProofExecutor:
    """Execute COEC proofs using Aristotle CLI."""

    def __init__(self, generate_only: bool = False, timeout: Optional[int] = None):
        self.generate_only = generate_only
        self.timeout = timeout  # None means no timeout
        self.results: Dict[int, ProofResult] = {}
        self.lean_code: Dict[int, str] = {}

        # Create directories
        for d in [LEAN_DIR, MARKDOWN_DIR, LATEX_DIR, REPORTS_DIR, COMBINED_DIR]:
            d.mkdir(parents=True, exist_ok=True)

    def get_execution_order(self) -> List[List[int]]:
        """Get proofs grouped by stage."""
        stages = {}
        for p in PROOF_DEFINITIONS:
            if p.stage not in stages:
                stages[p.stage] = []
            stages[p.stage].append(p.id)
        return [stages[i] for i in sorted(stages.keys())]

    def get_proof(self, proof_id: int) -> ProofDefinition:
        for p in PROOF_DEFINITIONS:
            if p.id == proof_id:
                return p
        raise ValueError(f"Proof {proof_id} not found")

    def execute_proof(self, proof_id: int) -> ProofResult:
        """Execute a single proof."""
        proof = self.get_proof(proof_id)
        logger.info(f"[{proof_id}] {proof.name}")

        # Check dependencies
        for dep_id in proof.dependencies:
            if dep_id not in self.results:
                return ProofResult(
                    proof_id=proof_id,
                    status=ProofStatus.SKIPPED,
                    error_message=f"Dependency {dep_id} not executed"
                )

        # Generate Lean file
        lean_content = generate_lean_file(proof, self.lean_code)
        lean_file = LEAN_DIR / f"proof_{proof_id:02d}.lean"
        lean_file.write_text(lean_content)
        sorries_before = count_sorries(lean_content)

        if self.generate_only:
            result = ProofResult(
                proof_id=proof_id,
                status=ProofStatus.PENDING,
                lean_code=lean_content,
                sorries_before=sorries_before,
                sorries_after=sorries_before
            )
        else:
            # Run Aristotle
            success, output, filled = run_aristotle(lean_file, self.timeout)
            sorries_after = count_sorries(filled)

            if success and sorries_after == 0:
                status = ProofStatus.PROVEN
            elif success:
                status = ProofStatus.PARTIAL
            elif "counterexample" in output.lower() or "false" in output.lower():
                status = ProofStatus.FALSIFIED
            elif "timeout" in output.lower():
                status = ProofStatus.TIMEOUT
            else:
                status = ProofStatus.ERROR

            result = ProofResult(
                proof_id=proof_id,
                status=status,
                lean_code=filled,
                filled_proof=filled if filled != lean_content else None,
                aristotle_output=output,
                sorries_before=sorries_before,
                sorries_after=sorries_after
            )

            if filled:
                self.lean_code[proof_id] = filled

        self.results[proof_id] = result

        # Generate outputs
        self._save_outputs(proof, result)

        status_sym = {"proven": "✓", "partial": "◐", "falsified": "✗",
                     "timeout": "⏱", "error": "!", "pending": "○", "skipped": "⊘"}
        logger.info(f"  {status_sym.get(result.status.value, '?')} {result.status.value} "
                   f"(sorries: {result.sorries_before}→{result.sorries_after})")

        return result

    def _save_outputs(self, proof: ProofDefinition, result: ProofResult):
        """Save proof in all formats."""
        base = f"proof_{proof.id:02d}_{proof.name.lower().replace(' ', '_')[:25]}"

        # Lean is already saved by run_aristotle

        # Markdown
        md = generate_markdown(proof, result)
        (MARKDOWN_DIR / f"{base}.md").write_text(md)

        # LaTeX
        tex = generate_latex(proof, result)
        (LATEX_DIR / f"{base}.tex").write_text(tex)

        # JSON
        (REPORTS_DIR / f"{base}.json").write_text(json.dumps(result.to_dict(), indent=2))

    def execute_stage(self, stage: int) -> List[ProofResult]:
        """Execute all proofs in a stage."""
        stage_proofs = [p for p in PROOF_DEFINITIONS if p.stage == stage]
        logger.info(f"Stage {stage}: {len(stage_proofs)} proofs")
        return [self.execute_proof(p.id) for p in stage_proofs]

    def execute_all(self) -> Dict[int, ProofResult]:
        """Execute all proofs in order."""
        stages = self.get_execution_order()
        logger.info(f"Executing {len(PROOF_DEFINITIONS)} proofs in {len(stages)} stages")

        for stage_idx, proof_ids in enumerate(stages):
            logger.info(f"\n{'='*60}")
            logger.info(f"STAGE {stage_idx}: Proofs {proof_ids}")
            logger.info(f"{'='*60}")
            self.execute_stage(stage_idx)

        self._generate_report()
        return self.results

    def _generate_report(self):
        """Generate summary reports."""
        counts = {}
        for r in self.results.values():
            counts[r.status.value] = counts.get(r.status.value, 0) + 1

        # JSON
        report = {
            "generated": datetime.now().isoformat(),
            "total": len(PROOF_DEFINITIONS),
            "executed": len(self.results),
            "status_counts": counts,
            "proofs": {str(k): v.to_dict() for k, v in self.results.items()}
        }
        (REPORTS_DIR / "summary.json").write_text(json.dumps(report, indent=2))

        # Markdown
        md = [
            "# COEC Proof Generation Report",
            "",
            f"**Generated:** {datetime.now().isoformat()}",
            "",
            "## Summary",
            "",
            f"| Status | Count |",
            f"|--------|-------|",
        ]
        for status, count in sorted(counts.items()):
            emoji = {"proven": "✅", "partial": "🔶", "falsified": "❌",
                    "timeout": "⏱️", "error": "⚠️", "pending": "⏳", "skipped": "⊘"}.get(status, "?")
            md.append(f"| {emoji} {status} | {count} |")

        md.extend(["", "## By Stage", ""])

        for stage in range(10):
            stage_proofs = [p for p in PROOF_DEFINITIONS if p.stage == stage]
            if stage_proofs:
                md.append(f"### Stage {stage}")
                md.append("")
                md.append("| # | Name | Status | Sorries |")
                md.append("|---|------|--------|---------|")
                for p in stage_proofs:
                    r = self.results.get(p.id)
                    if r:
                        emoji = {"proven": "✅", "partial": "🔶", "falsified": "❌"}.get(r.status.value, "?")
                        md.append(f"| {p.id} | {p.name[:35]} | {emoji} | {r.sorries_before}→{r.sorries_after} |")
                    else:
                        md.append(f"| {p.id} | {p.name[:35]} | ⏳ | - |")
                md.append("")

        (REPORTS_DIR / "summary.md").write_text("\n".join(md))

        # Combined Lean
        combined = [
            "/-!",
            "# COEC Mathematical Foundations - Complete Proof Collection",
            f"Generated: {datetime.now().isoformat()}",
            "-/",
            "",
            "import Mathlib",
            "",
        ]
        for pid in sorted(self.lean_code.keys()):
            proof = self.get_proof(pid)
            combined.append(f"-- ══════════════════════════════════════════════════════")
            combined.append(f"-- Proof {pid}: {proof.name}")
            combined.append(f"-- ══════════════════════════════════════════════════════")
            combined.append("")
            combined.append(self.lean_code[pid])
            combined.append("")

        (COMBINED_DIR / "COEC_Foundations.lean").write_text("\n".join(combined))

        logger.info(f"Reports saved to {REPORTS_DIR}")


# =============================================================================
# CLI
# =============================================================================

def main():
    import argparse

    parser = argparse.ArgumentParser(description="COEC Proof Generator")
    parser.add_argument("--stage", type=str, default="all")
    parser.add_argument("--proof", type=int)
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--generate-only", action="store_true", help="Generate Lean files without running Aristotle")
    parser.add_argument("--timeout", type=int, default=300)

    args = parser.parse_args()

    if args.dry_run:
        print("COEC Proof Execution Plan")
        print("=" * 60)
        executor = COECProofExecutor()
        for stage_idx, proof_ids in enumerate(executor.get_execution_order()):
            print(f"\nStage {stage_idx}:")
            for pid in proof_ids:
                p = executor.get_proof(pid)
                deps = f" ← {p.dependencies}" if p.dependencies else ""
                print(f"  [{pid:2d}] {p.name[:45]}{deps}")
        return

    executor = COECProofExecutor(generate_only=args.generate_only, timeout=args.timeout)

    if args.proof:
        executor.execute_proof(args.proof)
    elif args.stage == "all":
        executor.execute_all()
    else:
        executor.execute_stage(int(args.stage))


if __name__ == "__main__":
    main()
