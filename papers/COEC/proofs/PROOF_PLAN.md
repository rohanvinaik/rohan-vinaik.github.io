# COEC Proof Generation Plan

## Dependency Analysis

Based on the mathematical foundations (`coec-mathematical-foundations.md`) and proof roadmap (`coec-proofs-roadmap.md`), here is the complete dependency structure for all 25 proofs.

---

## Wayfinder Run 2 — April 2026

> **Status as of 2026-04-06**

The Wayfinder proof-search pipeline was run across all 25 COEC proof files using the corrected manifest (111 sorry blocks with proper Lean-qualified names) and the fixed Tier B4 goal-resolution cascade.

### Summary

| Metric | Count |
|--------|-------|
| Proof files | 25 |
| Files with **zero sorry blocks** (fully proven) | 2 (proof_09, proof_12) |
| Total sorry blocks (remaining 23 files) | 111 |
| Goal states successfully resolved | **81 / 111 (73%)** |
| Remaining skipped (local type deps) | 30 |
| Proved by Wayfinder automation | 0 |
| Aristotle context documents generated | 25 |

**Key finding:** proof_09 (Sheaf-Cohomology Gluing) and proof_12 (PoC Ledger Security) compile with **zero sorry blocks** and are formally complete as-is.

All 25 `context/aristotle_proof_NN.md` documents have been generated and are ready for Aristotle.

### Per-File Status

| File | Blocks | Goal-Resolved | Skipped | Notes |
|------|--------|---------------|---------|-------|
| proof_01 | 1 | 1 | 0 | |
| proof_02 | 3 | 3 | 0 | |
| proof_03 | 4 | 4 | 0 | |
| proof_04 | 4 | 4 | 0 | |
| proof_05 | 1 | 1 | 0 | |
| proof_06 | 5 | 5 | 0 | 4 AXIOM blocks + 1 PROOF |
| proof_07 | 5 | 5 | 0 | 4 AXIOM blocks + 1 PROOF |
| proof_08 | 2 | 2 | 0 | 1 FALSE block |
| **proof_09** | **0** | — | — | **✅ FULLY PROVEN (no sorry)** |
| proof_10 | 7 | 5 | 2 | `significant_features_stable`, `coec_semantic_persistence` skip |
| proof_11 | 5 | 5 | 0 | |
| **proof_12** | **0** | — | — | **✅ FULLY PROVEN (no sorry)** |
| proof_13 | 1 | 1 | 0 | 1 DEF block |
| proof_14 | 5 | 1 | 4 | Most proofs skip (complex gradient types) |
| proof_15 | 5 | 1 | 4 | Most proofs skip (categorical product types) |
| proof_16 | 2 | 2 | 0 | |
| proof_17 | 4 | 4 | 0 | |
| proof_18 | 4 | 1 | 3 | Grover proofs skip (quantum type deps) |
| proof_19 | 10 | 10 | 0 | All 10 resolved |
| proof_20 | 7 | 5 | 2 | |
| proof_21 | 9 | 1 | 8 | `BeliefTrajectory` universe error blocks most |
| proof_22 | 9 | 2 | 7 | Complex HD types block most |
| proof_23 | 6 | 6 | 0 | |
| proof_24 | 7 | 7 | 0 | |
| proof_25 | 5 | 5 | 0 | |

### What "Skipped" Means

Skipped theorems have a sorry block in the source but Wayfinder's Tier B cascade could not produce a standalone goal state. Root causes:

- **proof_14/15**: Local `coecGradient` / `systemComplexity` structure definitions have field types that fail to elaborate in isolated replay (universe or type-class issues).
- **proof_18**: `grover_speedup` etc. reference a local `QuantumState` inductive whose recursor isn't generated in partial-file replay.
- **proof_20**: Two sheaf-inference proofs reference `restrict_comp` which has a sorry in its own type definition, creating cascading elaboration failures.
- **proof_21**: `BeliefTrajectory.decreasing` mixes `I → Float` (where `I = UnitInterval`) with `ℝ` ordering, preventing `BeliefTrajectory.rec` from being defined.
- **proof_22**: `majorityDecode`, `bundledProduct`, `superposition` are local structures with field types that create universe errors in replay.

For skipped theorems, **Aristotle must load the full `.lean` file as context** rather than relying on the isolated goal state. The `aristotle_proof_NN.md` documents mark these with ⚠️ SKIPPED and include the appropriate instruction.

---

## Stage 0: Core Definitions (No Dependencies)

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **1** | Well-formedness of 7-tuple ontology | Measure space (Ω_S, F, μ) | None |

**Purpose:** Establishes the basic vocabulary. All other proofs reference these definitions.

**Lean artifacts produced:**
- Definition of COEC system tuple
- Measure space axioms
- Constraint function type signatures

---

## Stage 1: Foundational Properties

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **2** | Fixed-point guarantee | Browder-Göhde-Kirk theorem | 1 |
| **4** | Entropy monotonicity ΔI ≥ 0 | Jensen's inequality | 1 |

**Purpose:** Establish existence of constraint-satisfying states and information-theoretic foundations.

**Can run in parallel:** Yes (both only depend on Stage 0)

---

## Stage 2: Dynamical Properties

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **3** | Lyapunov convergence | Lyapunov stability theory | 1, 2 |
| **5** | Free energy ≃ Active Inference | Variational calculus | 1, 4 |

**Purpose:** Establish convergence guarantees and connection to Bayesian brain theory.

**Key insight:** Proof 3 needs fixed-point existence from Proof 2. Proof 5 needs entropy from Proof 4.

---

## Stage 3: Computability Foundation

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **6** | Turing universality | UTM simulation | 1, 2 |
| **7** | Busy Beaver bound | Uncomputability | 6 |
| **8** | Catalytic space compression | Reversible computation | 6 |

**Purpose:** Place COEC in the computational hierarchy.

**Execution order:** 6 must complete before 7 and 8 (sequential within stage).

---

## Stage 4: Structural Extensions

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **9** | Sheaf-cohomology gluing | Sheaf theory | 1, 2 |
| **10** | Persistent homology stability | TDA stability theorem | 1 |
| **11** | Hypervector collision bounds | JL lemma + Chernoff | 1 |
| **14** | PL-condition optimality | Optimization theory | 3 |
| **15** | Categorical product complexity | Category theory | 6 |

**Purpose:** Extend framework with topological, categorical, and optimization properties.

**Can mostly run in parallel:** 9, 10, 11 can start immediately. 14 needs Stage 2. 15 needs Stage 3.

> **Note:** Proof 9 is **fully proven** — no Aristotle work needed.

---

## Stage 5: Security & Monitoring

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **12** | PoC ledger security | Cryptographic assumptions | 1, 6 |
| **13** | Runtime drift audit | Hoeffding inequality | 1, 4 |

**Purpose:** Practical verification and deployment properties.

> **Note:** Proof 12 is **fully proven** — no Aristotle work needed.

---

## Stage 6: Complexity Connections

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **16** | COEC → SAT reduction | Polynomial reduction | 1, 6 |
| **17** | Convex-COEC tractability | KKT conditions | 2, 3 |

**Purpose:** Connect COEC to classical complexity theory.

**Note:** Proof 16 is COEC-specific (novel). Proof 17 adapts existing KKT theory.

---

## Stage 7: Physical Foundations

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **18** | Quantum-COEC Grover speedup | Grover's algorithm | 6 |
| **19** | Landauer work bound | Thermodynamics | 4, 6 |

**Purpose:** Connect to physics (quantum, thermodynamics).

> **Note:** Proof 18 has 3/4 blocks skipped by Wayfinder (quantum type deps). Use full file context for Aristotle.

---

## Stage 8: Advanced Topology

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **21** | Homotopy-lifting robustness | Fibre bundle theory | 9, 10 |
| **22** | Hypervector error-correction | Coding theory | 11 |
| **23** | Distributed fixed-point | Dijkstra-Scholten | 2, 9 |

**Purpose:** Sophisticated topological and distributed systems results.

> **Note:** Proof 21 (8/9 blocks skipped) and Proof 22 (7/9 blocks skipped) have complex local type definitions. Aristotle must load the full file context for most blocks.

---

## Stage 9: Novel Contributions (Original Work Required)

| # | Proof | Mathematical Basis | Dependencies |
|---|-------|-------------------|--------------|
| **20** | Sheafified Active-Inference | Category theory + PGMs | 5, 9 |
| **24** | Probabilistic completeness | PAC-learning | 2, 4, 6 |
| **25** | Index theorem for COEC | Atiyah-Singer | 3, 9, 10 |

**Purpose:** Extend COEC into frontier territory.

**Note:** These are the hardest proofs — may require human mathematician assistance.

---

## Dependency Graph (Visual)

```
                         ┌─────────────────────────────────────┐
                         │   [1] Well-formedness (Stage 0)     │
                         └──────────────┬──────────────────────┘
                    ┌───────────────────┼───────────────────┐
                    ▼                   ▼                   ▼
              ┌─────────┐        ┌─────────┐        ┌─────────────┐
              │ [2] FP  │        │ [4] Ent │        │ [10,11] TDA │
              └────┬────┘        └────┬────┘        └──────┬──────┘
                   │                  │                    │
         ┌─────────┼──────────┐       │                    │
         ▼         ▼          ▼       ▼                    ▼
    ┌────────┐ ┌────────┐ ┌────────┐ ┌────┐          ┌─────────┐
    │ [3] Ly │ │ [6] TU │ │[9✅] Sh│ │[5] │          │[22] ECC │
    └────┬───┘ └───┬────┘ └───┬────┘ └──┬─┘          └─────────┘
         │         │          │         │
         ▼         │          │         │
    ┌────────┐     │          ▼         ▼
    │[14] PL │     │     ┌─────────────────┐
    └────────┘     │     │[21,23] Topology │
                   │     └────────┬────────┘
                   ▼              │
         ┌─────────┴─────────┐    │
         ▼         ▼         ▼    │
    ┌────────┐┌────────┐┌────────┐│
    │ [7] BB ││ [8] CS ││[15] CP ││
    └────────┘└────────┘└────────┘│
         │         │         │    │
         └─────────┼─────────┘    │
                   ▼              │
         ┌─────────────────┐      │
         │[12✅,13,16] Sec │      │
         └────────┬────────┘      │
                  │               │
                  ▼               ▼
         ┌─────────────────────────────┐
         │   [17,18,19] Complexity     │
         └────────────┬────────────────┘
                      │
                      ▼
         ┌─────────────────────────────┐
         │  [20,24,25] Novel (Stage 9) │
         └─────────────────────────────┘
```

---

## Aristotle Priority Queue (April 2026)

Listed by tractability — easiest first.

### Tier 1: Immediate targets (goal resolved, standard math)

These have clean goal states and should be solvable by Aristotle with standard Mathlib lemmas:

| Proof | Blocks | Target Theorems |
|-------|--------|-----------------|
| 02 | 3 | `fixed_point_exists`, `fixed_point_exists_finite_dim`, `contraction_fixed_point` |
| 03 | 4 | `lyapunov_convergence`, `lyapunov_zero_iff_satisfies`, `lyapunov_tends_to_zero`, `satisfying_set_asymptotically_stable` |
| 04 | 4 | `info_gain_nonneg_discrete`, `info_gain_nonneg_measure`, `mutual_info_nonneg`, `coec_info_gain` |
| 05 | 1 | `stationary_point_correspondence` |
| 16 | 2 | `coec_to_sat_reduction`, `finite_coec_np_complete` |
| 17 | 4 | `convex_intersection`, `convex_sublevel`, `feasible_region_convex`, `convex_coec_tractable` |
| 23 | 6 | All 6 distributed consensus theorems |
| 24 | 7 | All 7 probabilistic completeness theorems |
| 25 | 5 | All 5 index theorem results |
| 19 | 10 | All 10 thermodynamics results |

### Tier 2: Axiom-dependent (need axioms added)

| Proof | Issue | Action |
|-------|-------|--------|
| 06 | 4 AXIOM blocks + 1 sorry PROOF | Add `axiom exists_universal_tm` |
| 07 | 4 AXIOM blocks + 1 sorry PROOF | Add `axiom BB` and BB properties |

### Tier 3: Definition repairs needed

| Proof | Issue | Action |
|-------|-------|--------|
| 08 | `catalytic_quadratic_optimal` marked FALSE | Strengthen SPACE/CSPACE definitions |
| 10 | 2 blocks skipped | Load full file context |
| 11 | All resolved | Direct Aristotle target |

### Tier 4: Full-file context required

| Proof | Skipped Blocks | Root Cause |
|-------|---------------|------------|
| 14 | 4/5 | `coecGradient` local structure |
| 15 | 4/5 | Categorical product local types |
| 18 | 3/4 | Quantum state local inductive |
| 20 | 2/7 | Sheaf `restrict_comp` sorry-in-type |
| 21 | 8/9 | `BeliefTrajectory` Float/ℝ error |
| 22 | 7/9 | HD computing local structures |

---

## Expected Results for Aristotle Phase 2

| Category | Proof Files | Expected Outcome |
|----------|-------------|-----------------|
| Already complete | 09, 12 | No action needed |
| Tier 1 (clean goals) | 02–05, 16, 17, 19, 23–25 | High success rate |
| Tier 2 (axioms needed) | 06, 07 | Needs axiom additions first |
| Tier 3 (def repairs) | 08, 10, 11 | Medium difficulty |
| Tier 4 (full context) | 14, 15, 18, 20, 21, 22 | Requires full-file mode |
| Single-block files | 01, 05, 13 | Quick wins |

---

## Troubleshooting

**"Dependency not executed"**: Run earlier stages first.

**Frequent timeouts**: Stage 9 proofs are genuinely hard. Check reasoning_trace.

**"SKIPPED" in Aristotle document**: Load the full `.lean` file as context first — the goal could not be resolved in isolation.

**"AXIOM" classification**: Block is intentionally axiomatized. The sorry is documenting a foundational assumption, not a gap.

**"FALSE" classification**: Block was negated by Phase 1 — the current statement is provably false. The definition needs strengthening before re-attempting.
