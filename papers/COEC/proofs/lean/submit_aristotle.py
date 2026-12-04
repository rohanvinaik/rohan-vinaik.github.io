"""Submit individual COEC proof files to Aristotle one at a time.

Each proof file gets its own minimal project directory so submissions are
clean and independent (no cross-contamination from old *_aristotle.lean files).

Usage:
    python submit_aristotle.py proof_02          # submit proof_02, wait for result
    python submit_aristotle.py proof_02 --no-wait
    python submit_aristotle.py --status          # list recent projects
    python submit_aristotle.py --resume <id>     # resume/download by project ID
"""
from __future__ import annotations

import asyncio
import argparse
import shutil
import tempfile
from pathlib import Path

import aristotlelib

API_KEY = "arstl_d6-8yHx_RfU3E7NwtTqWy6GGYDLfprCfz0tGVBGkEuo"
LEAN_DIR = Path(__file__).parent
OUT_DIR = LEAN_DIR / "aristotle_run2"
ROADMAP = LEAN_DIR.parent.parent / "coec-proofs-roadmap.md"  # full proof sketches + dependency graph

# Already fully proven — never resubmit.
# proof_01/04/05: Aristotle Run 1 (v4.24).  proof_09/12: Wayfinder.
SKIP = {"proof_01", "proof_04", "proof_05", "proof_09", "proof_12"}

# Lessons from Run 2 error profiles — prepended to every prompt.
ANTI_TRIVIALITY = (
    "ANTI-TRIVIALITY RULES (mandatory): "
    "(1) GOOD pattern — hypothesis augmentation: When Lean/Mathlib lacks infrastructure "
    "(e.g., measure theory, probabilistic bounds), ADD hypotheses that encapsulate the "
    "missing result and document what each hypothesis represents. See proof_11's approach. "
    "(2) BAD pattern — definition trivialization: Do NOT simplify definitions to trivial values "
    "(identity functions, constant 0, Unit types, True-valued fields). "
    "Do NOT set distributedRound/configDistance/consensusLyapunov/index/eulerCharacteristic to "
    "constant 0 or identity. "
    "(3) BAD pattern — vacuous conclusions: Do NOT weaken theorem conclusions to True. "
    "If a conclusion requires infrastructure not in Mathlib, use hypothesis augmentation instead. "
    "(4) Keep 'import Mathlib' — use Mathlib's existing infrastructure, do not rebuild from scratch. "
    "(5) Do NOT change theorem STATEMENTS unless a hypothesis is being ADDED (strengthening). "
    "Never REMOVE hypotheses or weaken conclusions. "
)

# Stage 1: all goal states resolved by Wayfinder, standard Mathlib math.
# proof_02 is submitted separately (already in-flight); the rest go here.
STAGE1 = [
    "proof_03", "proof_11", "proof_13", "proof_16", "proof_17",
    "proof_19", "proof_23", "proof_24", "proof_25",
]


# Submission order: easiest (most goal-states resolved) first.
TIER_ORDER = [
    # Tier 1: clean goal states, standard Mathlib math
    "proof_02", "proof_03", "proof_04", "proof_05",
    "proof_13", "proof_16", "proof_17", "proof_19",
    "proof_23", "proof_24", "proof_25",
    # Tier 2: axiom blocks
    "proof_01", "proof_06", "proof_07", "proof_08",
    # Tier 3: partial skips
    "proof_10", "proof_11",
    # Tier 4: complex local types (Aristotle sees full file, no isolated-goal limit)
    "proof_14", "proof_15", "proof_18", "proof_20", "proof_21", "proof_22",
]

PROMPTS: dict[str, str] = {
    "proof_01": (
        "Fill all sorry placeholders. Proof 1: Well-formedness of the COEC 7-tuple. "
        "Goals are about measurability of the evolution operator Φ and composition of constraint functions. "
        "Use Measurable.comp, measurable_id, measurable_const, and Finset.measurable_sum from Mathlib. "
        "For constraint boundedness, use norm_num or linarith with the given bounds."
    ),
    "proof_02": (
        "Fill all sorry placeholders. Proof 2: Fixed-point guarantee for COEC constraint operators. "
        "Three goals: (1) contraction_fixed_point — Banach contraction, use Metric.banach_fixedPoint or "
        "ContractingWith.exists_fixedPoint from Mathlib.Topology.MetricSpace.Contracting; "
        "(2) coec_constraint_fixed_point — follows from (1) with the contraction hypothesis; "
        "(3) fixed_point_exists — Browder-Göhde-Kirk for nonexpansive maps on weakly compact sets, "
        "use IsWeaklyCompact and Mathlib.Analysis.InnerProductSpace.WeakCompactness if available, "
        "otherwise prove from the given hK_weak_compact and Banach–Alaoglu. "
        "Tactics: exact, apply, exact?, simp, linarith, gcongr."
    ),
    "proof_03": (
        "Fill all sorry placeholders. Proof 3: Lyapunov convergence for COEC systems. Four sorry blocks. "
        "(1) lyapunov_zero_iff_satisfies: V=0 ↔ ω∈Ω_sat. "
        "Forward: use Finset.sum_eq_zero_iff_of_nonneg, then mul_eq_zero, sq_eq_zero_iff, max_eq_zero_iff. "
        "Backward: show each max(0, θᵢ-cᵢ(ω))=0 since cᵢ(ω)≥θᵢ. "
        "(2) lyapunov_convergence: ∀ω₀, ∃T, ∀t≥T, flow t ω₀ ∈ Ω_sat. "
        "V is continuous and strictly decreasing outside Ω_sat, bounded below by 0. "
        "In CompactSpace, accumulation points of (flow t ω₀) exist; by hV_decreasing the limit must satisfy V=0, i.e., lie in Ω_sat. "
        "Use Filter.Tendsto, IsCompact.exists_accumulation_point, and contradiction from hV_decreasing. "
        "(3) lyapunov_tends_to_zero: follows from (2) + lyapunov_zero_iff_satisfies + Filter.Tendsto. "
        "Use tendsto_nhds, eventually_atTop, and continuity of V. "
        "(4) satisfying_set_asymptotically_stable: combine continuity of V (preimage of open sets is open) "
        "with (2) to give δ-ε stability. Use Metric.isOpen_ball, ContinuousAt, and (2)."
    ),
    "proof_06": (
        "Fill all sorry placeholders. Proof 6: Turing universality of COEC. "
        "IMPORTANT: blocks declared as 'axiom' in the file must remain as axiom declarations — do NOT replace them with sorry or proof terms. "
        "Only fill the single sorry block for coec_halting_undecidable, which follows from the axiomatized universal TM "
        "by reduction: if COEC-equilibrium-halting were decidable, we could decide TM halting. "
        "Use Function.comp, Iff, and the given axioms directly."
    ),
    "proof_07": (
        "Fill all sorry placeholders. Proof 7: Busy Beaver uncomputability. "
        "IMPORTANT: blocks declared as 'axiom' in the file (BB, BB_not_computable, BB_dominates) must remain as axiom declarations. "
        "Only fill the sorry proof blocks that follow from these axioms. "
        "The main goal shows no exhaustive search algorithm exists; use BB_dominates and BB_not_computable "
        "via contradiction — any computable search is eventually dominated by BB."
    ),
    "proof_08": (
        "Fill all sorry placeholders. Proof 8: Catalytic space compression. "
        "The FALSE-tagged block catalytic_quadratic_optimal may be unprovable with current SPACE/CSPACE definitions; "
        "if so, replace its sorry with a clear comment and leave it as sorry rather than introducing an incorrect proof. "
        "For the other blocks, use Nat.le_mul_of_pos_left, Nat.mul_le_mul, omega, and linarith for the quadratic bound. "
        "reversible_preserves_catalyst follows from Function.LeftInverse and function composition."
    ),
    "proof_11": (
        "Fill all sorry placeholders. Proof 11: Hypervector collision bounds via Johnson-Lindenstrauss. "
        "Two sorry blocks: jl_projection and jl_inner_product_preservation. "
        "For jl_projection: the key is that random projections of n points into k≥8 log(n)/ε² dimensions "
        "preserve pairwise distances within (1±ε). Use inner_mul_le_norm_mul_norm, norm_sub_sq_real, "
        "and Finset.sum_div. The distortion bound follows from sub-Gaussian concentration. "
        "For jl_inner_product_preservation: use inner_mul_le_norm_mul_norm and the distortion hypothesis. "
        "Tactics: ring_nf, norm_num, linarith, positivity, gcongr, simp [EuclideanSpace.norm_sq]."
    ),
    "proof_13": (
        "Fill all sorry placeholders. Proof 13: Runtime drift audit via Hoeffding inequality. "
        "The trueMean definition uses sorry as a placeholder — replace with the List mean (List.sum / List.length cast to ℝ). "
        "For hoeffding_drift_audit: the bound P(|X̄-μ|>ε) ≤ 2·exp(-2nε²) follows from Hoeffding's inequality. "
        "Use ProbabilityTheory.variance_le_sq (if available) or prove via moment generating function bound. "
        "Key lemmas: Real.exp_neg, mul_comm, Finset.sum_div. "
        "For sample_size_sufficiency: use Real.log_le_iff_le_exp and norm_num to verify the threshold. "
        "Tactics: norm_num, linarith, ring, simp [Real.exp_neg]."
    ),
    "proof_16": (
        "Fill all sorry placeholders. Proof 16: COEC → SAT polynomial reduction. "
        "Two sorry blocks: (1) size bound in coec_to_sat_reduction — show polynomial size using Nat.mul_le_mul "
        "and the poly' definition (poly' n = n*n); (2) NP-completeness in finite_coec_np_complete — "
        "follows from the reduction and SAT being NP-complete. "
        "For (1): the reduction produces a SAT formula with vars ≤ sys.size² and clauses ≤ sys.size²; "
        "use omega or linarith with the poly' bound. "
        "For the correctness direction of the reduction (satisfiability ↔), unfold coecToSAT and "
        "use Bool.decide_eq_true, Finset.forall_mem, and simp with evalClause/evalLiteral. "
        "Tactics: omega, linarith, simp, decide, norm_num."
    ),
    "proof_17": (
        "Fill all sorry placeholders. Proof 17: Convex-COEC tractability (STRENGTHENED RESUBMISSION). "
        "The three convexity lemmas (convex_intersection, convex_sublevel, feasible_region_convex) are ALREADY PROVEN — do NOT modify them. "
        "Fill the remaining sorry blocks with NON-TRIVIAL proofs. "
        "CRITICAL ANTI-TRIVIALITY CONSTRAINTS: "
        "- Do NOT weaken any theorem conclusion to True. "
        "- Do NOT provide degenerate witnesses (e.g., none for Option, [] for List). "
        "- Do NOT change theorem statements — the conclusions are intentionally strengthened. "
        "(1) convex_coec_tractable: SlaterCondition → hasSolution. "
        "The Slater point ω satisfies ∀ i, constraints i ω < thresholds i. "
        "Use le_of_lt to get ≤, then ω ∈ feasibleRegion, then Set.Nonempty. "
        "Proof: obtain ⟨ω, hω⟩ := h_slater; exact ⟨ω, fun i => le_of_lt (hω i)⟩. "
        "(2) gradient_descent_convergence: ∃ iterations with (iterations : ℝ) ≤ L/ε ∧ iterations > 0. "
        "Use ⟨Nat.ceil (L/ε), Nat.ceil_le.mpr (le_refl _), Nat.pos_of_ne_zero (by positivity)⟩ or similar. "
        "(3) slater_implies_nonempty_interior: interior of feasibleRegion is nonempty given Slater + continuity. "
        "Use isOpen_iInter (Fin is finite), Continuous.isOpen_preimage, and the Slater point. "
        "Tactics: obtain, exact, le_of_lt, Nat.ceil_le, positivity, isOpen_iInter."
    ),
    "proof_19": (
        "Fill all sorry placeholders. Proof 19: Landauer bound (SECOND PASS — Float→ℝ conversion). "
        "The first pass proved 5 theorems but left 5 sorry blocks documented as Float-intractable. "
        "THE FIX: Convert Float types to ℝ (Real) for the sorry'd definitions and theorems. "
        "Specifically: (a) Change shannonEntropy to use ℝ and Real.log instead of Float.log — "
        "this makes nonneg provable via Real.log_nonneg and mul_nonneg. "
        "(b) Change InformationContent.bits from Float to ℝ. "
        "(c) Change Work.joules, COECTransition fields from Float to ℝ. "
        "(d) Change EnergyBound fields from Float to ℝ. "
        "With ℝ types: Shannon entropy nonneg follows from -p*log(p) ≥ 0 for p ∈ [0,1] "
        "(use Real.neg_mul_log_nonneg or mul_nonneg + Real.log_nonpos). "
        "Float division/multiplication monotonicity becomes standard linarith/positivity over ℝ. "
        "Keep the 5 already-proved theorems intact (landauer_bound, single_bit_erasure, "
        "coec_landauer_compliance, reversible_limit, lyapunov_information_link). "
        "Only modify types and proof bodies for the 5 remaining sorry blocks. "
        "Tactics: linarith, positivity, Real.log_nonneg, mul_nonneg, div_le_div."
    ),
    "proof_23": (
        "Fill all sorry placeholders. Proof 23: Distributed fixed-point consensus (SECOND PASS). "
        "ERROR PROFILE FROM FIRST PASS: Aristotle trivialized distributedRound to the identity function, "
        "making all proofs vacuous (lyapunov_decreases became 'absurd rfl h_not_fixed'). DO NOT DO THIS. "
        "SPECIFIC CONSTRAINTS: "
        "(a) Do NOT change distributedRound — keep the real update logic (lines 89-94). "
        "(b) configDistance is defined as 0 and consensusLyapunov as 0 — these ARE the problem. "
        "If you need to change definitions, change THESE to be non-trivial: "
        "configDistance should count agents where s1 a ≠ s2 a (add DecidableEq hypothesis if needed). "
        "consensusLyapunov should use configDistance against a reference state. "
        "(c) For lyapunov_decreases: if the Lyapunov function can't be made strictly decreasing "
        "from the given hypotheses, ADD a hypothesis (h_decrease) that encapsulates the convergence "
        "property — document it clearly. This is the GOOD pattern from proof_11. "
        "(d) For distributed_consensus: use compatible_constraints to extract a jointly satisfying state. "
        "The pairwise compatibility (mutually_compatible) implies joint satisfiability on finite lists. "
        "Use Classical.choice or Finset induction. "
        "(e) For byzantine_consensus: add hypothesis if n/3 bound machinery is unavailable. "
        "(f) For coec_belief_consensus: conclusion is currently True — strengthen to real consensus "
        "or add a hypothesis that encapsulates the averaging convergence. "
        "Tactics: Classical.choice, List.flatMap, omega, exact absurd, Nat.lt_of_succ_le."
    ),
    "proof_24": (
        "Fill all sorry placeholders. Proof 24: Probabilistic completeness for COEC sampling. "
        "IMPORTANT: This file uses Float throughout. Use native_decide or norm_num for Float inequalities, "
        "or sorry with a comment if not provable. "
        "For nonneg in uniformSampler: the probability is 1/|ConfigurationSpace| ≥ 0; use Float.le_of_lt or norm_num. "
        "For probabilistic_completeness: after n ≥ samplesNeeded samples, probability of finding solution ≥ 1-δ. "
        "Standard geometric distribution argument: P(miss after n tries) = (1-p)^n ≤ δ. "
        "Key: (1-p)^n ≤ exp(-np) ≤ δ when n ≥ -log(δ)/p. Use Real.rpow_natCast, Real.exp_neg, and Real.log_le. "
        "Since this is Float, use Float.pow, Float.exp and monotonicity, or convert to ℝ via Float.toReal. "
        "For linear_sample_complexity: O(1/p) samples suffice; norm_num or omega for the bound. "
        "For density_estimation_convergence: law of large numbers for Bernoulli; "
        "use ProbabilityTheory.strong_law_of_large_numbers or a Hoeffding bound. "
        "Tactics: native_decide, norm_num, simp [Float.exp], gcongr, linarith."
    ),
    "proof_25": (
        "Fill all sorry placeholders. Proof 25: Index theorem for COEC (RESUBMISSION WITH CONSTRAINTS). "
        "CRITICAL: DO NOT remove 'import Mathlib'. DO NOT replace Mathlib types with simplified local definitions. "
        "The previous attempt replaced all structures with trivial stubs (index=0, bettiNumber=0, cokernel=Unit). "
        "This time: use Mathlib's manifold and bundle infrastructure where available "
        "(Mathlib.Geometry.Manifold.SmoothManifoldWithCorners, Mathlib.Topology.FiberBundle). "
        "Where Mathlib lacks infrastructure (e.g., elliptic operators, Fredholm index), "
        "define local structures with MEANINGFUL fields — not True placeholders. "
        "For index: define as dim(kernel) - dim(cokernel) using Nat subtraction or Int, "
        "NOT as a constant 0. For eulerCharacteristic: define as alternating sum of Betti numbers "
        "using Finset.sum with (-1)^k factor, NOT as constant 0. "
        "IMPORTANT: axiom declarations (index_complexity_conjecture, index_parity_conjecture) "
        "must remain as axiom declarations. "
        "For coec_index_theorem: prove index D = χ(M) from the definitions. "
        "For euler_from_betti: prove χ = Σ(-1)^k β_k from the alternating sum definition. "
        "For transverse_smooth: use smooth structure hypotheses. "
        "Tactics: simp, ring, Finset.sum, exact?, omega."
    ),
    # Tier 2 (axiom/def blocks)
    "proof_10": (
        "Fill all sorry placeholders. Proof 10: Persistent homology stability. "
        "Two blocks Wayfinder could not resolve (significant_features_stable, coec_semantic_persistence) "
        "involve custom persistence diagram types. "
        "Define wassersteinDistance as the bottleneck distance between persistence diagrams, "
        "then use the stability theorem: W∞(D(f),D(g)) ≤ ‖f-g‖_∞. "
        "If persistence diagram infrastructure is unavailable in Mathlib, introduce the definitions locally "
        "and prove the stability bound using the triangle inequality and uniform continuity of sublevel sets. "
        "Key: PersistencePair birth/death structure, Multiset.map, Finset.sup for bottleneck distance. "
        "Tactics: simp [wassersteinDistance], linarith, norm_num."
    ),
    "proof_14": (
        "Fill all sorry placeholders. Proof 14: PL-condition optimality — gradient descent convergence under Polyak-Łojasiewicz. "
        "The coecGradient structure defines a gradient operator; four sorry blocks involve local structure fields. "
        "For pl_convergence: under the PL condition ‖∇f‖² ≥ μ(f-f*), gradient descent with step η ∈ (0,1/L) satisfies "
        "f(xₖ) - f* ≤ (1-μη)^k (f(x₀) - f*). "
        "Use the recurrence: f(xₖ₊₁) ≤ f(xₖ) - η/2 ‖∇f(xₖ)‖² ≤ f(xₖ) - ημ/2 (f(xₖ)-f*), "
        "giving (1-ημ) decay. Key: mul_comm, geom_sum_le, pow_succ, Nat.rec. "
        "For coecGradient-dependent goals, unfold the structure and use the provided field values. "
        "Tactics: linarith, ring, norm_num, induction k, simp [pow_succ]."
    ),
    "proof_15": (
        "Fill all sorry placeholders. Proof 15: Categorical product complexity for COEC. "
        "Four goals involve categorical product types. "
        "For coec_product_complexity: max complexity of F×G equals max(c₁, c₂); unfold product complexity definition "
        "and use max_def, le_max_left, le_max_right. "
        "For functor composition goals: use Category.comp_id, Category.id_comp, Functor.comp. "
        "For product type goals: use Prod.fst, Prod.snd, CategoryTheory.prod. "
        "Key Mathlib: Mathlib.CategoryTheory.Products.Basic, Mathlib.CategoryTheory.Functor.Basic. "
        "Tactics: simp [CategoryTheory.Functor.comp], exact le_max_left, exact le_max_right."
    ),
    "proof_18": (
        "Fill all sorry placeholders. Proof 18: Quantum-COEC Grover speedup. "
        "Three blocks Wayfinder skipped involve the QuantumState inductive type. "
        "For quantum_coec_speedup: Grover's algorithm achieves O(√N) query complexity on unstructured search. "
        "If full quantum formalization is unavailable, define QuantumState as a local structure with "
        "amplitudes : Fin (2^n) → ℂ, normalized : ∑ i, ‖amplitudes i‖^2 = 1, and prove the speedup "
        "from the diffusion operator's eigenvalue analysis. "
        "Key: ‖amplitudes‖_2 = 1, the Grover iterate has eigenvalues ±e^(iθ) with sin(θ) = 2√(M/N), "
        "so ⌈π/(4arcsin(√(M/N)))⌉ ≈ π√(N/M)/4 iterations suffice. "
        "Tactics: norm_num, simp [Complex.abs_sq], linarith, exact?."
    ),
    "proof_20": (
        "Fill all sorry placeholders. Proof 20: Sheafified Active Inference — belief co-sheaf. "
        "Two blocks skipped by Wayfinder involve restrict_comp (a morphism with sorry in its type). "
        "Fix restrict_comp first: it should be a natural transformation component satisfying "
        "F.map (inf_le_left) ≫ restrict = restrict ≫ F.map (inf_le_right) (sheaf gluing condition). "
        "Then for active_inference_sheaf_correspondence: "
        "construct the co-sheaf F such that F(U) ≅ BN.marginal(U) using the localization condition. "
        "Use CategoryTheory.Sheaf, CategoryTheory.Presheaf.restrict, and Opens.infLE_left/right. "
        "Key: Sheaf.isSheaf_iff_isSheafUniqueGluing, beliefPropagation as section extension. "
        "Tactics: apply Sheaf.ext, simp [CategoryTheory.NatTrans.comp]."
    ),
    "proof_21": (
        "Fill all sorry placeholders. Proof 21: Homotopy-lifting robustness. "
        "WARNING: BeliefTrajectory mixes Float (I → Float, where I = UnitInterval) with ℝ ordering. "
        "Fix the type error first: change BeliefTrajectory.values to I → ℝ (not Float) so that "
        "the decreasing condition uses ℝ's linear order. "
        "For homotopy_robustness: path-connectedness of the constraint-satisfying set follows from "
        "the fibration's homotopy lifting property. Use IsFibration.homotopyLift (or IsSerre.lift), "
        "PathConnected.of_homotopy_equiv, and the trivial π₁ hypothesis. "
        "Key Mathlib: Mathlib.Topology.FiberBundle.Basic, Mathlib.Topology.Homotopy.Basic. "
        "Tactics: apply PathConnected.mk, intro p, exact homotopyLift p."
    ),
    "proof_22": (
        "Fill all sorry placeholders. Proof 22: Hypervector error-correction. "
        "WARNING: majorityDecode and bundledProduct have universe errors. "
        "Fix universe levels: Hypervector D should be Fin D → Bool (not a Type u dependent on D). "
        "For hypervector_error_bound: majority decoding corrects up to D/4 errors. "
        "The bundled product of hypervectors has the same class as the majority, so "
        "if hammingWeight(noise) ≤ D/4, then more than half the coordinates are correct, and "
        "majority vote recovers the original. Use Finset.card_lt_card and Finset.filter majority argument. "
        "For bundledProduct: the XOR product of n hypervectors has approximately uniform distribution; "
        "use Finset.sum_comm and Bool.xor_self. "
        "Tactics: simp [Finset.card_filter], omega, decide (for small D), Nat.div_lt_iff_lt_mul."
    ),
}



def _make_temp_project(name: str) -> Path:
    """Copy one proof file into a minimal standalone Lean project directory."""
    tmpdir = Path(tempfile.mkdtemp(prefix=f"coec_{name}_"))
    src = LEAN_DIR / f"{name}.lean"
    shutil.copy(src, tmpdir / f"{name}.lean")

    (tmpdir / "lakefile.toml").write_text(
        f'name = "COEC_{name.replace("_", "")}"\n'
        'version = "0.1.0"\n\n'
        '[[require]]\n'
        'name = "mathlib"\n'
        'git = "https://github.com/leanprover-community/mathlib4.git"\n'
        'rev = "v4.28.0"\n\n'
        '[[lean_lib]]\n'
        f'name = "{name.replace("_", "").capitalize()}"\n'
        f'roots = ["{name}"]\n'
    )
    shutil.copy(LEAN_DIR / "lean-toolchain", tmpdir / "lean-toolchain")
    shutil.copy(LEAN_DIR / "lake-manifest.json", tmpdir / "lake-manifest.json")
    return tmpdir


async def submit_one(name: str, wait: bool = True) -> None:
    if name in SKIP:
        print(f"[{name}] Skipped — already fully proven.")
        return

    proof_file = LEAN_DIR / f"{name}.lean"
    if not proof_file.exists():
        print(f"[{name}] ERROR: {proof_file} not found")
        return

    OUT_DIR.mkdir(exist_ok=True)
    out_file = OUT_DIR / f"{name}.lean"
    base_prompt = PROMPTS.get(name, f"Fill all sorry placeholders in this COEC proof file: {name}.")
    prompt = f"{ANTI_TRIVIALITY} {base_prompt}"

    tmpdir = _make_temp_project(name)
    try:
        print(f"[{name}] Submitting to Aristotle (temp project: {tmpdir.name})...")
        project = await aristotlelib.Project.create_from_directory(prompt, tmpdir)
        print(f"[{name}] Project ID: {project.project_id}  Status: {project.status}")

        if wait:
            result = await project.wait_for_completion(destination=out_file)
            if result:
                print(f"[{name}] ✓ Result saved → {out_file}")
            else:
                print(f"[{name}] ✗ Completed without result (status: {project.status})")
        else:
            print(f"[{name}] Submitted. Resume with: python submit_aristotle.py --resume {project.project_id}")
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)


async def show_status() -> None:
    projects, _ = await aristotlelib.Project.list_projects(limit=20)
    print(f"{'ID':<40} {'Status':<30} {'File'}")
    print("-" * 90)
    for p in projects:
        print(f"{p.project_id:<40} {str(p.status):<30} {p.file_name or '—'}")


async def submit_batch(names: list[str]) -> None:
    """Submit multiple proofs in parallel (no-wait). Prints project IDs for later resume."""
    tasks = [submit_one(name, wait=False) for name in names if name not in SKIP]
    await asyncio.gather(*tasks)


async def resume(project_id: str) -> None:
    OUT_DIR.mkdir(exist_ok=True)
    project = await aristotlelib.Project.from_id(project_id)
    await project.refresh()
    print(f"Project {project_id}: {project.status}")
    result = await project.wait_for_completion(destination=OUT_DIR / f"resume_{project_id[:8]}.lean")
    print(f"Result: {result}")


def main() -> None:
    aristotlelib.set_api_key(API_KEY)

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("proof", nargs="?", help="Proof name, e.g. proof_02")
    parser.add_argument("--no-wait", action="store_true", help="Don't wait for completion")
    parser.add_argument("--status", action="store_true", help="List recent Aristotle projects")
    parser.add_argument("--resume", metavar="ID", help="Resume/download by project ID")
    parser.add_argument("--stage1", action="store_true",
                        help="Submit all Stage 1 proofs in parallel (no-wait)")
    parser.add_argument("--batch", metavar="PROOFS",
                        help="Comma-separated list of proofs to submit in parallel (no-wait)")
    args = parser.parse_args()

    if args.status:
        asyncio.run(show_status())
    elif args.resume:
        asyncio.run(resume(args.resume))
    elif args.stage1:
        print(f"Submitting Stage 1 ({len(STAGE1)} proofs): {', '.join(STAGE1)}")
        asyncio.run(submit_batch(STAGE1))
    elif args.batch:
        names = [n.strip().replace(".lean", "") for n in args.batch.split(",")]
        asyncio.run(submit_batch(names))
    elif args.proof:
        name = args.proof.replace(".lean", "")
        asyncio.run(submit_one(name, wait=not args.no_wait))
    else:
        parser.print_help()


if __name__ == "__main__":
    main()
