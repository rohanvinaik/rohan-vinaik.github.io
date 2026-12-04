---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# ARC Pipeline Fix Context Document

Purpose: Cold-start onboarding for new LLM sessions. Covers system theory, pipeline wiring, how to run it, and where fixes live.

**After reading this document**, see **07_DOCUMENTATION_ROADMAP.md** to route specific problems to the right documentation.

Current State (high level):
- The full pipeline exists and runs end-to-end with **all core constraint enforcement implemented**.
- The **Constraint Ledger** is now the central enforcement mechanism for OTP elimination, Scale×Lens routing, and Tier-1 locked arguments.
- **Synthesis optimizations** (backwards stacker, object dispatcher, DAG cache, D4 augmented retrieval) are integrated.
- **Transductive fallback** exists as a last-resort hedge (non-crystallizable).
- **Phase 5 Iterative Architecture** is implemented: fragment-based compositional retrieval, program signature encoding, convergence tracking.
- This document serves as a stable orientation guide.

---

## 1. What This System Is

The ARC solver is a constraint-navigating intelligence system that solves ARC tasks using a structured, symbolic transformation space. It does not rely on trained neural models or brute-force enumeration. It uses high-dimensional encodings and eliminative reasoning to cut the search space down, then applies guided synthesis and repair.

Core idea: It is easier to confidently eliminate wrong families than to directly guess solutions. Silence in a bank is strong information.

---

## 2. Key Theory Concepts (Short Form)

1) Holographic Answer Space
- A task's input/output delta encodes a direction in transformation space.
- Multiple training pairs combine into a hologram that filters valid transformations.
- **Critical**: The hologram is formed by INTERSECTION of constraints, not averaging.

2) OTP Elimination (Informational Zero)
- The HDC vector is partitioned into semantic banks.
- Zero activity in a bank means primitives from that bank are **categorically eliminated**.
- This is a **hard constraint**, not a soft score. Candidates from zero banks are not generated, not deprioritized.
- The Monty Hall effect only works if elimination is categorical.

3) Compositional Imperative
- Solutions must be composed of existing primitives.
- Do not create opaque black-box macros for task-specific solutions.
- Near-miss repair should decompose, not treat generated solutions as atomic.

4) Scale x Lens Routing
- Each task has a dominant scale and lens (pixel/local/regional/global x color/shape/topology/gestalt/etc).
- Routing must **gate** which synthesis paths are attempted, not just hint at preferences.
- Focus window is mandatory preprocessing when transformation is localized.

5) Argument Inference as Tier -1
- Perception should compute arguments directly: motion vectors, color mappings, scale factors.
- These computed values are **locked**—synthesis must honor them, not search around them.
- This prevents failures where the right primitive exists but argument search misses.

---

## 3. Pipeline Overview (Canonical)

File: `src/solver/canonical_pipeline.py`

Stage order (updated with Phase 5 components):
```
DETECT → INFER → OTP_FILTER → [RETRIEVE] → LEXICON → ROUTE → TIER/HOLO → REPAIR → VERIFY → [CRYSTALLIZE] → LEARN → PERSIST
           ↑            ↑          ↑            ↑
    Tier1Inference   Ledger   Compositional  BackwardsStacker/
                    Enforcement  Retriever   ObjectDispatcher
```

**DETECT**: Delta encoding, holographic context, initial pattern detection
**INFER**: Tier-1 argument inference populates ConstraintLedger.locked_args
**OTP_FILTER**: EliminationTracker builds prohibited_banks set (HARD GATE)
**RETRIEVE (Phase 5)**: CompositionalRetriever attempts fragment-based solving via library
**LEXICON**: Template lookup with D4-augmented retrieval (if retrieval didn't solve)
**ROUTE**: BackwardsStacker for shrinking, ObjectDispatcher for multi-object
**TIER/HOLO**: Tier synthesis and holographic gradient descent
**REPAIR**: Near-miss repair with residual synthesis
**VERIFY**: Cross-pair validation on all training pairs
**CRYSTALLIZE (Phase 5)**: FragmentExtractor decomposes solution into library fragments
**LEARN**: Discovery handler, learning network updates (incl. SuperPrimitiveCensor)
**PERSIST**: Disk persistence, crystallization

Each stage takes a shared context dict. Important context keys:
- `training_pairs`, `task_id`
- `constraint_ledger` (NEW — central constraint state)
- `delta_encoding` (contains unified_delta and scale_context)
- `detection_context` and detected patterns
- `candidates` and `final_solution`

Invariants:
- A solution is valid only if it matches all training pairs exactly.
- The canonical program format is: `[(primitive_name, {args}), ...]`.
- No RPN. No tuple stacks. No implicit partial application.
- **NEW**: No candidate generation may violate ConstraintLedger constraints.

---

## 4. Where the Logic Lives

High-level components:

**Constraint Enforcement (NEW)**:
- `src/constraints/constraint_ledger.py` — Central constraint state (OTP elimination, routing, locked args)
- `src/constraints/tier1_inference.py` — Pre-synthesis argument inference

**Detection & Encoding**:
- `src/detection/red_alert.py` — Pattern detection
- `src/encoding/delta_encoder.py`, `src/encoding/scale_context.py`, `src/encoding/primitive_context.py`

**Lexicon**:
- `src/lexicon/task_lexicon.py`, `src/lexicon/hub_spoke_lexicon.py`

**Synthesis (Multi-Strategy)**:
- `src/synthesis/tier_synthesizer.py` — Tier-based decomposition
- `src/synthesis/holographic_search.py` — OTP-guided gradient descent
- `src/synthesis/naive_synthesizer.py` — Enumeration fallback
- `src/synthesis/backwards_stacker.py` — Extraction-first for shrinking tasks
- `src/synthesis/object_dispatcher.py` — Per-object synthesis for multi-object tasks
- `src/synthesis/dag_cache.py` — Memoization cache
- `src/synthesis/augmented_retrieval.py` — D4 symmetry-augmented lexicon queries
- `src/synthesis/transductive_fallback.py` — Last-resort non-crystallizable output
- `src/synthesis/compositional_retriever.py` — **Phase 5**: Fragment-based solution composition
- `src/synthesis/fragment_adapter.py` — **Phase 5**: Adapts fragments to task contexts

**Phase 5: Iterative Architecture**:
- `src/encoding/program_signature.py` — Encode programs as HDC vectors
- `src/encoding/delta_decomposer.py` — Decompose deltas by OTP bank
- `src/learning/fragment_extractor.py` — Extract fragments from solutions
- `src/lexicon/fragment_library.py` — Store/retrieve fragments by signature
- `src/learning/super_primitive_censor.py` — Program-level negative learning
- `src/metrics/convergence_tracker.py` — Track retrieval vs search ratio

**Repair**:
- `src/synthesis/repair_orchestrator.py`, `src/learning/near_miss_analyzer.py`

**Execution**:
- `src/transformation/primitive_executor.py`, `src/transformation/primitives.py`

**Orchestration**:
- `src/solver/pipeline.py`, `src/solver/canonical_pipeline.py`

---

## 5. Program and Argument Conventions

Program representation:
- List of steps: `[(prim_name, args_dict), ...]`.
- Primitive names are canonicalized to lowercase in most execution paths.

Argument naming:
- Use consistent arg names. If a new arg alias is introduced (e.g., mobile_color vs color), register it in `PrimitiveExecutor` alias handling.
- Args should be serializable and stable across persistence.

Background handling:
- Background is not always 0. Use detected background where possible.

---

## 6. Lexicon and Hub/Spoke

Task lexicon (pattern match):
- File: `src/lexicon/task_lexicon.py`
- Stores structural signatures and discovered programs.
- Query expects a flattened vector (typically 8192-dim).

Hub/spoke (reuse and adaptation):
- File: `src/lexicon/hub_spoke_lexicon.py`
- Hubs are canonical solutions; spokes are adaptations and repairs.
- Must persist to disk and be loaded on startup.

Common integration issues to watch:
- Incorrect signature type passed into lexicon query.
- Hub/spoke data not saved/loaded or instantiated only in some paths.
- Spokes not attached after repair success.

---

## 7. Detection and Context Flow

Detection should do two things:
- Emit high-confidence primitives and patterns.
- Provide structured context for argument generation and routing (focus bbox, background, marker color, color mappings).

Downstream rules:
- Detected primitives should not be eliminated by OTP gating.
- If a detector emits a solved program, it should short-circuit.

---

## 8. Synthesis and Repair

Tier synthesis:
- Uses TierDecomposition objects derived from detection and direct analysis.
- Should validate across all pairs.

Holographic search:
- Gradient descent in HDC space.
- Uses OTP elimination and family scoring.
- Should avoid stalling by using fallback exploration when no progress is made.

Repair:
- Takes near-miss information and tries argument variation, residual synthesis, or prerequisite injection.
- Must return a full program in canonical format to be verified.

---

## 9. Learning and Persistence

Learning networks:
- Sequence network, K-lines, temporal network, story network, censor network.
- Most are updated on success, not during search.

Persistence:
- Primary data lives under `data/` and `data/learning/`.
- When adding new primitives or metadata, update `data/primitive_registry.json` and re-run any loader logic if needed.

---

## 10. Running the System

Common commands:
- Single task debugging:
  - `python scripts/debug_single_task.py <task_id> --dataset_dir data`
- Small evaluation:
  - `python scripts/run_depth_eval.py --dataset training --limit 20 --timeout 30`
- Epoch run:
  - `python run_epoch.py`

Logs and reports:
- Logs: `logs/`
- Evaluation reports: `evaluation_reports/`

---

## 11. Typical Failure Patterns to Investigate

These are structural categories, not specific fixes:
- Orchestration gaps: detection signals not gating synthesis or repair.
- Argument overfitting: correct primitive, wrong args across pairs.
- Shape mismatch handling: extraction should be prioritized before content transform.
- Lexicon drift: solutions stored under wrong task IDs, or not retrievable.
- Hub/spoke silence: hubs not registered or spokes not attached after repairs.
- OTP over-pruning: correct families filtered out because routing inputs are wrong.
- Background mismatch: non-zero backgrounds not honored in inference.

---

## 12. When You Add or Change Primitives

Minimum update list:
- Add function in `src/transformation/primitives.py`.
- Ensure it is discoverable in `src/primitives/__init__.py` (family mapping or automatic discovery).
- Register in `data/primitive_registry.json` if needed for routing.
- Add argument generation in `src/synthesis/arg_generation.py`.
- If argument names vary, add aliases in `src/transformation/primitive_executor.py`.

---

## 13. Guardrails

- No RPN (no postfix stack programs).
- Always validate on all training pairs.
- Avoid introducing new opaque macros that break compositionality.
- Keep changes ASCII unless the file already uses Unicode.

---

## 14. Where to Start as a New Agent

1) Read canonical pipeline: `src/solver/canonical_pipeline.py`.
2) Follow the data flow in `src/solver/pipeline.py`.
3) Inspect detector outputs in `src/detection/red_alert.py`.
4) Check synthesis and repair paths: `src/synthesis/tier_synthesizer.py`, `src/synthesis/holographic_search.py`, `src/synthesis/repair_orchestrator.py`.
5) Run a small evaluation with logging and verify stage transitions.

---

## 15. Theory-Implementation Alignment Status

The following alignment gaps have been addressed with the Phase 0-4 implementations:

### 15.1 OTP Zeros as Hard Gates — IMPLEMENTED ✓
- **Theory**: Zero-activity banks enable categorical elimination (Monty Hall effect)
- **Implementation**: `ConstraintLedger.prohibited_banks` gates all candidate generation
- **File**: `src/constraints/constraint_ledger.py` — `allows_primitive()` method

### 15.2 Constraint Intersection — IMPLEMENTED ✓
- **Theory**: Cross-pair constraints should be intersected—if any pair eliminates a family, it's gone
- **Implementation**: Ledger computes per-pair constraints, intersects them
- **File**: `src/constraints/constraint_ledger.py` — `intersect_constraints()` method

### 15.3 Scale×Lens Hard Routing — IMPLEMENTED ✓
- **Theory**: Scale×Lens discrimination should hard-route synthesis paths
- **Implementation**: `BackwardsStacker` triggers on REGIONAL scale + shrinking; `ObjectDispatcher` on multi-object detection
- **Files**: `src/synthesis/backwards_stacker.py`, `src/synthesis/object_dispatcher.py`

### 15.4 Tier -1 Argument Inference — IMPLEMENTED ✓
- **Theory**: Vector-derived parameters (motion, color maps, scale) modulate primitives directly
- **Implementation**: `Tier1Inference` populates `locked_args` before synthesis
- **File**: `src/constraints/tier1_inference.py`

### 15.5 Residual Repair — PARTIAL
- **Theory**: Near-misses require decomposition and residual synthesis
- **Status**: Basic repair exists; residual delta synthesis could be stronger
- **File**: `src/synthesis/repair_orchestrator.py`

---

## 16. Constraint Ledger Architecture (IMPLEMENTED)

The constraint ledger is now fully implemented in `src/constraints/constraint_ledger.py`:

```python
@dataclass
class ConstraintLedger:
    # === OTP Elimination State (HARD CONSTRAINTS) ===
    prohibited_banks: Set[int] = field(default_factory=set)
    active_banks: Set[int] = field(default_factory=lambda: set(range(8)))
    eliminated_primitives: Set[str] = field(default_factory=set)
    elimination_reasons: Dict[str, str] = field(default_factory=dict)

    # === Scale/Lens Routing (HARD ROUTING) ===
    scale_route: Optional[Scale] = None  # PIXEL/LOCAL/REGIONAL/GLOBAL
    lens_route: Optional[Lens] = None    # COLOR/SHAPE/TOPOLOGY/GESTALT/RELATIONAL
    partition_id: int = 0

    # === Tier -1 Locked Arguments (MUST HONOR) ===
    locked_args: Dict[str, Any] = field(default_factory=dict)
    # Keys: 'motion_vector', 'color_mapping', 'scale_factor', 'symmetry_axis', 'background'

    # === Focus Window (MANDATORY for shrinking tasks) ===
    focus_bbox: Optional[Tuple[int, int, int, int]] = None  # (r1, c1, r2, c2)
    is_shrinking_task: bool = False

    # === Vetoed Primitives (from censor network) ===
    vetoed_primitives: Set[str] = field(default_factory=set)
```

**Key Methods**:
- `allows_primitive(name)` — Check if primitive passes all constraints
- `allows_bank(bank_id)` — Check if bank is not prohibited
- `get_allowed_primitives(all_primitives)` — Filter to allowed primitives only
- `lock_argument(key, value, source)` — Lock an inferred argument

**Flow**: DETECT builds ledger → Tier1Inference populates locked_args → every subsequent stage calls `ledger.allows_primitive()` before generating candidates.

---

## 17. Alignment Metrics to Track

| Metric | Target | Failure Mode |
|--------|--------|--------------|
| Elimination efficacy | >40% families pruned | <20% = OTP is soft scoring |
| Constraint consistency | >80% survive intersection | Many failures = noisy encoding |
| Arg inference coverage | >30% of tasks | <10% = perception not extracting |
| Residual repair rate | >30% of near-misses | <10% = re-searching not targeting |
| Replay verification | 100% | Any failure = crystallization breach |
| Early stage contribution | DETECT+LEXICON >40% | Most from TIER/HOLO = constraints not narrowing |

---

## 18. Implemented Synthesis Strategies

### 18.1 BackwardsStacker (Shrinking Tasks)
**File**: `src/synthesis/backwards_stacker.py`

Triggers when:
- Scale route = REGIONAL
- Output smaller than input (shrinking task)

Approach: Search BACKWARDS from output to find where in input it came from, then synthesize extraction program first.

### 18.2 ObjectDispatcher (Multi-Object Tasks)
**File**: `src/synthesis/object_dispatcher.py`

Triggers when:
- Multiple objects detected in input
- Object count preserved in output (1:1 correspondence)

Approach: Find per-object transformation, wrap with `foreach` combinator. Provides O(N × P^K) vs O(P^(N×K)) complexity reduction.

### 18.3 DAGCache (Memoization)
**File**: `src/synthesis/dag_cache.py`

Caches primitive execution results by canonical grid hash. Per-task cache with LRU eviction. Uses tuple-of-tuples hashes, NOT HDC signatures.

### 18.4 AugmentedRetrieval (D4 Symmetry)
**File**: `src/synthesis/augmented_retrieval.py`

Queries lexicon with 8 D4 variants (identity + 3 rotations + 4 reflections). UN-TRANSFORMS candidate programs before returning.

### 18.5 TransductiveFallback (Last Resort)
**File**: `src/synthesis/transductive_fallback.py`

**CRITICAL CONSTRAINTS**:
- Only activates when synthesis accuracy < 50%
- Results are NOT crystallizable (never enter lexicon)
- Results do NOT update learning networks
- Marked with `source='transduction'`

---

## 19. Open-Ended Improvement Areas (Non-Exhaustive)

**Addressed by Phase 0-4**:
- ✓ Object-centric extraction → `ObjectDispatcher`
- ✓ Shrinking task handling → `BackwardsStacker`
- ✓ Detection→synthesis coupling → `ConstraintLedger`

**Addressed by Phase 5**:
- ✓ Fragment-based compositional retrieval → `CompositionalRetriever`, `FragmentLibrary`
- ✓ Program-level negative learning → `SuperPrimitiveCensorNetwork`
- ✓ Convergence tracking toward mature phase → `ConvergenceTracker`
- ✓ Solutions as basis vectors → `ProgramSignatureEncoder`, `FragmentExtractor`

**Remaining Areas**:
- Cross-pair argument abstraction to generalize primitives.
- Pre-repair preprocessing (denoise, grid-line removal) when primitives fail structurally.
- Hub/spoke consolidation and signature-based retrieval for solution reuse.
- Plateau pivots when a primitive family gets stuck at high but sub-100 percent accuracy.

---

## 20. Next Steps: Documentation Routing

Now that you have context, use **07_DOCUMENTATION_ROADMAP.md** to find the right documentation for your specific task:

| If You Need To... | Go To |
|-------------------|-------|
| Debug a failing task | 02b_REFERENCE_WORKFLOWS.md Section 2 |
| Add a new primitive | 02b_REFERENCE_WORKFLOWS.md Section 1 |
| Understand file structure | 02a_REFERENCE_FILES.md |
| Understand learning system | 04_EPOCH_SYSTEM.md |
| Understand theory | 05_CONCEPTUAL_BASIS.md |
| See system diagrams | 06_MASTER_ARCHITECTURE.md |

---

*Document 00 of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Phase 5 (Iterative Architecture) implemented*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver pipeline
- [[Orthogonal Ternary Projection]] -- OTP elimination and constraint ledger
- [[Geometric Semantic Encoding]] -- Compositional primitive encoding
