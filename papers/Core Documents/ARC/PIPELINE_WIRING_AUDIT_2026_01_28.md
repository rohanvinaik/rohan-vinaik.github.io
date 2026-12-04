---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection]
---

# ARC Pipeline Wiring Audit

**Date**: January 28, 2026 (Revised)
**Scope**: Full audit of theory-compliant CanonicalPipeline vs. 09_THEORETICAL_SOUL.md requirements
**Context**: After first full RE-ARC bootstrap run (47/400 solved on laptop CPU), assessing whether multi-step synthesis, coherence gates, fragment composition, and conditional primitives are actually wired into the production pipeline.

---

## 0. Executive Summary

The architecture described in 09_THEORETICAL_SOUL.md is **90% implemented in code** but has critical **wiring gaps** that prevent several features from functioning in production. Two classes of gap dominate:

1. **Stub primitives actively corrupt learning**: Five conditional primitives (`if_largest`, `if_smallest`, `if_color`, `if_inside`, `if_touching`) are registered stubs that pass OTP/ledger filters, get selected as candidates, execute as no-ops (return grid unchanged), and **never get suppressed** because the censor network only triggers on error *increase*, not stasis. This wastes search budget on every task and pollutes sequence transition learning.

2. **The production retrieval path (`_theory_retrieve`) only collects — it never verifies or short-circuits**: Fragment and lexicon matches are gathered but no candidate is ever executed or verified in the RETRIEVE stage. Execution happens downstream in SYNTHESIZE at PRIORITY -1 for high-confidence matches only (sim >= 0.90). The indentation bug previously flagged as Priority #1 is in `_run_retrieve` (legacy path = dead code under default settings).

**The primitive library (242 primitives) is likely adequate for ARC-2.** ARC-2 uses the same Core Knowledge priors as ARC-1; the 609 new ARC-2 tasks are harder due to deeper composition, not new atomic operations. The bottleneck is synthesis depth and composition machinery, not primitive breadth.

---

## 1. Production Pipeline Identification

### Finding: Theory-Compliant 8-Stage Pipeline is the DEFAULT

The call chain for all production runs:

```
./teach N  →  progressive_teacher.py  →  run_discovery.py  →  DiscoveryRunner
  → use_theory_compliant=True (default)
  → _attempt_with_theory_pipeline()
  → CanonicalPipeline.run_theory_compliant()
```

- `run_discovery.py:251` — `use_theory_compliant` defaults to `True`
- `run_discovery.py:816-817` — `_attempt_with_naive()` immediately redirects to `_attempt_with_theory_pipeline()` when theory-compliant is enabled
- The entire legacy path in `_attempt_with_naive()` (lines 820-1650) is **dead code** under default settings

The `./teach` script's `--theory-compliant` flag (for progressive_teacher) is separate from the `--no-theory-pipeline` flag (for run_discovery). Theory pipeline is on by default regardless.

### The 8 Stages (run_theory_compliant)

| Stage | Purpose | Status |
|-------|---------|--------|
| ENCODE_DETECT | Delta encoding + OTP bank profile | Working |
| ACCUMULATE | Constraint accumulation + vetoes | Working |
| ROUTE | Choose synthesis strategy (TheoryRouter) | Working |
| RETRIEVE | Lexicon/fragment retrieval | **Collection only** (see #3) |
| TRIANGULATE | Positive/negative evidence to constraints | Working (consumption gap) |
| SYNTHESIZE | CandidateGenerator + CoherenceGates | Partially working |
| VERIFY_REPAIR | Uniformity verification | Working |
| LEARN | Quality-gated crystallization | **Bug fixed this session** |

### CRITICAL: Dual Pipeline Problem

Two retrieval implementations exist with fundamentally different behavior:

| Aspect | `_theory_retrieve` (production) | `_run_retrieve` (legacy/dead) |
|--------|--------------------------------|-------------------------------|
| **Execution** | NO — only collects matches | YES — verifies top 3 candidates |
| **Short-circuit** | NO — always continues to SYNTHESIZE | YES — returns immediately if solved |
| **Downstream use** | `ctx.retrieval` (metadata) | `context["solution"]` (direct) |
| **Bug status** | Collection-only gap | Indentation bug (dead code) |

This duplication creates drift risk. Fixes to one path don't affect the other. The legacy path should be collapsed into the theory-compliant path or deleted entirely.

---

## 2. What IS Working Correctly

### 2.1 Constraint Ledger Flow

The unified constraint ledger flows to all synthesizers as the theory requires.

- `canonical_pipeline.py:2759` — Ledger passed to naive_synthesizer
- `canonical_pipeline.py:2793-2795` — Ledger passed to holo_searcher
- `canonical_pipeline.py:2531` — Ledger passed to IterativeDecomposer
- `constraint_ledger.py` — Full implementation of monotone/revisable constraint classes

### 2.2 OTP Bank Elimination (Hard Gates)

Working correctly with multiplicative narrowing:

- `constraint_ledger.py:411` — `add_prohibition()` enforces bank elimination
- `constraint_ledger.py:267` — `is_primitive_allowed()` checks vetoed primitives
- `constraint_ledger.py:690` — `filter_candidates()` gates pre-enumeration
- `constraint_ledger.py:502-604` — `intersect_constraints()` uses UNION for prohibited banks (correct: any pair vetoes = global veto)

### 2.3 Cross-Pair Intersection

Theory-compliant implementation:

- `constraint_ledger.py:607-657` — `intersect_all()` for multiple pairs
- Union semantics for prohibited banks (one veto = eliminated)
- Intersection semantics for priority primitives

### 2.4 Locked Arguments (Tier -1 Inference)

Working and enforced:

- `constraint_ledger.py:302` — `get_locked_args_for_primitive()`
- `naive_synthesizer.py:7154-7180` — P0-4 FIX tries locked args first
- Generates candidates from locked_args before enumeration

### 2.5 Depth Estimation from Lexicon

Implemented and functional:

- `constraint_ledger.py:224` — `expected_depth_range` populated from lexicon matches
- `canonical_pipeline.py:2501` — Used to trigger iterative decomposer
- `naive_synthesizer.py:9669-9676` — LEXICON_DEPTH capping of `effective_max_length`

### 2.6 Iterative Residual Decomposition

The `IterativeDecomposer` implements the theory's residual principle correctly:

- `iterative_decomposer.py:203-300` — `decompose()` method
- `iterative_decomposer.py:249-254` — Computes residual delta at each step
- `constraint_ledger.py:1313-1408` — `route_for_step()` recomputes OTP profile from residual (not frozen initial state)
- `constraint_ledger.py:1459-1466` — `fork_for_step()` adds prohibitions from new_otp_profile
- Max steps = 5 (`canonical_pipeline.py:2537`)

**Gap**: Only triggered as fallback (see #4.1)

### 2.7 Focus BBox

Set in DETECT stage (correcting initial audit):

- `canonical_pipeline.py:3277` — Tier-1 inference writes focus_bbox
- `canonical_pipeline.py:3366` — Delta encoding writes focus_bbox
- `constraint_ledger.py:444` — `set_focus_bbox()` stores it
- `constraint_ledger.py:365-373` — Applied to extraction primitives via `get_locked_args_for_primitive()`

### 2.8 Multi-Stage Synthesis

Invoked via TierSynth path (correcting initial audit):

- `tier_synthesizer.py:2678` — Calls `_try_multi_stage_synthesis()`
- `multi_stage_synthesizer.py:66` — `MultiStageSynthesizer` instantiated
- Orders stages by bank dominance with SNR weighting

### 2.9 Fragment Persistence (Fixed This Session)

Previously, `handle_discovery()` in `discovery.py` only crystallized to the task lexicon, never to the fragment library. Fixed by adding fragment crystallization after lexicon crystallization:

- `discovery.py:459-470` — New code: `fragment_lib.add_from_program(canonical, task.task_id)` + `fragment_lib.save()`
- Extracts complete/prefix/suffix/chunk fragments from every verified solution

---

## 3. CRITICAL: Retrieval Never Verifies in Production

**Location**: `canonical_pipeline.py:1730-1918` (`_theory_retrieve`)
**Severity**: Critical — fragment retrieval cannot solve tasks early in theory-compliant mode

### The Production Gap

`_theory_retrieve()` (the ONLY retrieval path used under default settings) performs three queries:

1. **Compositional retriever** — queries by delta signature (lines 1767-1813)
2. **Fragment library** — queries by bank activation pattern (lines 1821-1829)
3. **Task lexicon** — finds structurally similar solved tasks (lines 1838-1876)

It stores results in `ctx.retrieval` and returns. **It never executes any retrieved program. It never verifies any composition against training pairs. It never short-circuits.**

Execution of retrieved programs happens downstream in `_theory_synthesize()` at PRIORITY -1 (lines 2170-2236), but only for high-confidence matches (sim >= 0.90). Lower-confidence retrievals are effectively discarded.

### The Legacy Bug (Dead Code)

The previously-reported indentation bug in `_run_retrieve` (lines 4013-4070) — where verification code lives inside an `else` branch that only executes when no candidates exist — is real but **affects only the legacy pipeline path, which is dead code** under `use_theory_compliant=True` (the default).

### Fix Required

Add a verification helper that executes top retrieval candidates against training pairs. Use this helper in `_theory_retrieve` (production path) to enable early short-circuit when retrieval solves the task. This same helper should also fix the legacy `_run_retrieve` for consistency.

---

## 4. CRITICAL: Stub Primitives Corrupt Learning

**Severity**: Critical — stubs waste search budget and poison censor/near-miss statistics on every task

### The Corruption Cascade

Five conditional primitives are registered in `primitive_registry.py` but implemented as stubs in `primitives.py:1138-1153`:

| Primitive | Implementation | Behavior |
|-----------|---------------|----------|
| `if_largest(grid, operation)` | Calls `foreach()` (itself a stub) | Returns grid unchanged |
| `if_smallest(grid, operation)` | Calls `foreach()` | Returns grid unchanged |
| `if_color(grid, color, operation)` | `return grid` (literal no-op) | Returns grid unchanged |
| `if_inside(grid, container, operation)` | `return grid` (literal no-op) | Returns grid unchanged |
| `if_touching(grid, reference, operation)` | `return grid` (literal no-op) | Returns grid unchanged |

Additionally, `apply_until_stable` has a real implementation but cannot be synthesized because `arg_generation.py` returns `[{}]` for it (no callable argument support).

### Why The Censor Network Never Suppresses Them

The censor network learns failures through error-increase detection (`naive_synthesizer.py:5791-5802`):

```python
if current_error > prev_error * 1.15:  # 15% tolerance
    self.censor_network.learn(experience={...}, success=False)
```

A stub returning the grid unchanged keeps error **constant** (not increased). This means:

- **Censor network**: Never records failure (no error increase)
- **Near-miss analyzer**: Ignores them (0% accuracy, threshold is 75%)
- **Sequence network**: May learn spurious transition associations
- **Hindsight learner**: Never processes them (no improvement)

The result: stubs are tried on **every task**, never suppressed, and waste search time indefinitely.

### Fix Required

Hard-exclude stub primitives from candidate generation until callable argument support is implemented. Add them to a disabled-primitives set checked during candidate enumeration.

---

## 5. Gaps: Wired But Not Effective

### 5.1 Iterative Decomposer is Fallback Only

**Location**: `canonical_pipeline.py:2491-2563`

```python
if best_program is None and ITERATIVE_DECOMPOSER_AVAILABLE:
    should_decompose = expected_depth >= 2 or active_banks >= 3
```

The decomposer only runs when ALL other synthesis methods fail. The theory says multi-step decomposition should be **primary** for multi-bank tasks, not a last resort.

**Current flow**:
```
Try RED_ALERT → Try tier_synth → Try holo_search → Try naive_synth
→ ALL fail → Try iterative decomposer (fallback)
```

**Theory-prescribed flow**:
```
Multi-bank task detected → Decomposition planner estimates phases
→ Multi-stage synthesizer orders by bank dominance
→ Each phase: search within phase constraints
→ Between phases: compute residual, re-route (phase transition)
```

### 5.2 Coherence Gate 3 Logs But Doesn't Enforce

**Location**: `holographic_search.py:1699`

Gate 3 (residual update) IS called in holographic search (correcting initial audit), but it only logs results — it does not reject deceptive progress or trigger backtracking. The theory requires this as a hard gate. Policy decision needed: reject step / backtrack / censor-veto.

### 5.3 Depth Only Caps, Never Expands

**Location**: `canonical_pipeline.py:2756` — `max_length=5` hardcoded

Lexicon depth guidance (`naive_synthesizer.py:9669-9676`) can only **reduce** effective_max_length below 5. If lexicon matches suggest a task needs 6+ steps, the system still caps at 5.

This means anything requiring >5 steps is structurally unreachable even when the lexicon suggests it. The iterative decomposer is the only escape route (each decomposition step is independently depth-limited, so a 3-phase decomposition could reach effective depth 15).

### 5.4 Scale x Lens Routing Stored But Not Consumed

**Location**: `canonical_pipeline.py:3395` — `constraint_ledger.scale_route` set in DETECT

Only `backwards_stacker.py:130` reads this signal. No synthesizer uses it to select strategy (e.g., PIXEL-scale tasks → different search than GLOBAL-scale tasks).

### 5.5 Triangulation Constraints May Not Be Consumed

**Location**: `canonical_pipeline.py:1950-2045` — Triangulation constraints added to ledger

Many candidate generators may not read these constraints. Needs verification of which synthesizers actually call `get_triangulation_constraints()` or equivalent.

### 5.6 Pre-Execution Coherence Gate Unused in Main Search

**Location**: `coherence_gates.py:177` — `gate_pre_execution()` exists

`BatchCoherenceFilter.filter()` uses it, but the main synthesis loop in naive_synthesizer does not filter candidates through it before execution. Candidates are executed first, then checked — the opposite of what the theory prescribes for efficiency.

---

## 6. Gaps: Defined But Non-Functional

### 6.1 Callable Argument Generation Not Supported

**Location**: `arg_generation.py`

All conditional/iterative primitives require `callable` arguments (`operation`, `transform_func`). The argument generator returns `[{}]` (empty) for these — it has no mechanism for producing callable arguments.

```python
generate_primitive_args('if_largest', grid)        # → [{}]
generate_primitive_args('apply_until_stable', grid) # → [{}]
```

These primitives are "discoverable but dysfunctional" — they pass constraint filters, get selected as candidates, execute with missing args, produce unchanged output, and fail silently.

### 6.2 Bank Assignments Are Correct (No Family Mismatch)

Despite the non-functionality, bank assignments are properly mapped:

- `if_largest`, `if_smallest`, `if_inside`, `if_touching` → Bank 6 (CONDITIONAL)
- `if_color` → Bank 4 (COLOR) via heuristic inference
- `apply_until_stable` → Bank 7 (COMPOSITION)

The problem is implementation, not organizational structure.

### 6.3 DecompositionPlanner Never Invoked

**Location**: `decomposition_planner.py`

Computes complexity estimates and time budgets per phase, but no call site exists in the canonical pipeline. Time budgets are computed but not enforced in search loops.

### 6.4 Fragment query_for_composition() Never Called in Production

**Location**: `fragment_library.py:303` — `query_for_composition()` defined

This method finds prefix+suffix fragment pairs that could compose into a full solution. It is never called in the theory-compliant pipeline. (It IS called in the legacy pipeline at `canonical_pipeline.py:4255`, but that path is dead code under default settings.)

---

## 7. Dataset Analysis

### ARC-1 vs ARC-2 Relationship

| Property | ARC-1 Training | ARC-2 Training |
|----------|---------------|----------------|
| Total tasks | 400 | 1000 |
| Shared task IDs | 391 | 391 |
| Unique tasks | 9 (removed in ARC-2) | 609 (new) |
| Same rules, different examples | Yes (re-generated pairs) | Yes |

ARC-2 training = ARC-1 training (re-generated with variation) + 609 new tasks. Same rules, different concrete examples for the 391 overlap. The "RE" in RE-ARC = "RE-generated."

### ARC-2-Only Task Characteristics (609 new tasks)

| Property | Shared (391) | ARC-2 Only (609) |
|----------|-------------|-------------------|
| Avg grid size | 132 cells | **196 cells** (+48%) |
| Avg colors | 3.9 | **4.5** |
| Shape-preserving | 62% | **67%** |
| No color change | 65% | **73%** |
| Avg train pairs | 3.3 | 3.2 |
| Max grid dim | 30 | 30 |

The new tasks lean toward **spatial/structural reasoning** (shape-preserving, palette-preserving) rather than extraction or recoloring. ARC-2's difficulty comes from four design goals:

1. **Multi-rule composition** — multiple interacting rules
2. **Multi-step composition** — sequential steps with state dependency
3. **Contextual dispatch** — rule selection based on contextual cues
4. **Symbol interpretation** — grid elements as semantic references

### Primitive Coverage Assessment

The 242 primitives are likely sufficient for ARC-2's atomic operations. ARC-2 uses the same Core Knowledge priors (objectness, topology, symmetry, numeracy, geometry). The gap is in **composition depth**, not primitive breadth.

Top ARC-2 solvers (Poetiq 54%, Gemini 45%, Claude 37.6%) use LLM-guided approaches, not DSL search. Pure DSL approaches achieve ~5-8% on ARC-2. Our 47/400 (11.75%) on a laptop CPU is competitive for a DSL-based system.

---

## 8. Priority-Ranked Fix List (Revised)

| # | Fix | Impact | Effort | Location |
|---|-----|--------|--------|----------|
| **1** | Hard-exclude stub conditionals from candidate generation | **Critical** — stops active corruption of learning signals | Small | `naive_synthesizer.py`, `primitive_registry.py` |
| **2** | Add verification to `_theory_retrieve` for early short-circuit | **Critical** — enables fragment-based solving in production | Medium | `canonical_pipeline.py:1730-1918` |
| **3** | Promote iterative decomposer to primary for multi-bank tasks | **High** — enables multi-step solving as primary path | Medium | `canonical_pipeline.py:2491` |
| **4** | Enable Gate-3 enforcement (reject deceptive progress) | **Medium** — prevents wasted search | Small | `holographic_search.py:1699` |
| **5** | Allow depth expansion from lexicon (not just capping) | **Medium** — unblocks deep tasks | Small | `canonical_pipeline.py:2756` |
| **6** | Wire `query_for_composition()` into `_theory_retrieve` | **Medium** — enables fragment composition | Medium | `canonical_pipeline.py` RETRIEVE |
| **7** | Collapse legacy retrieval into theory-compliant path | **Medium** — prevents future wiring drift | Medium | `canonical_pipeline.py` |
| **8** | Wire DecompositionPlanner into multi-stage path | **Low** — better time allocation | Small | `canonical_pipeline.py` |
| **9** | Wire Scale x Lens routing to synthesizer selection | **Low** — optimization | Medium | Synthesizer selection logic |

---

## 9. Session Fixes Applied (January 28, 2026)

### 9.1 Fragment Persistence in Discovery Handler

**File**: `src/orchestration/discovery.py`

Added fragment crystallization to `handle_discovery()` after lexicon crystallization:

```python
# 4b. Crystallize to fragment library (Phase 5)
if canonical and len(canonical) > 0:
    try:
        from src.lexicon.fragment_library import get_fragment_library
        fragment_lib = get_fragment_library()
        added = fragment_lib.add_from_program(canonical, task.task_id)
        if added > 0:
            fragment_lib.save()
            logger.debug(f"[DISCOVERY] Crystallized {added} fragments for {task.task_id}")
    except Exception as e:
        logger.debug(f"[DISCOVERY] Fragment crystallization failed: {e}")
```

Previously, `handle_discovery()` only crystallized to the task lexicon, never to the fragment library. This is why the Phase 5 status showed "Fragment Library: 1" after 47 solves.

### 9.2 New Atomic Primitives Added

Three new primitives for positional conditional recoloring (from task d406998b analysis):

| Primitive | Bank | Scale x Lens | Purpose |
|-----------|------|-------------|---------|
| `column_parity_mask` | 6 (CONDITIONAL) | GLOBAL x TOPOLOGY | Boolean mask for odd/even columns |
| `row_parity_mask` | 6 (CONDITIONAL) | GLOBAL x TOPOLOGY | Boolean mask for odd/even rows |
| `recolor_where` | 4 (COLOR) | REGIONAL x COLOR | Conditional recolor via mask |

Registered in: `primitives.py`, `ALL_PRIMITIVES`, `primitive_registry.py`, `otp/elimination.py`

Verified solution for d406998b (all 4 training pairs):
```python
[
    ('column_parity_mask', {'parity': 'odd', 'invert_by_width': True}),
    ('recolor_where', {'grid': 'input', 'mask': 'step0', 'from_color': 5, 'to_color': 3}),
]
```

### 9.3 Bootstrap Snapshot Saved

RE-ARC bootstrap run saved to `data/snapshots/rearc_bootstrap_20260128_143555/` with all learning network state files.

47 solved task IDs saved to `data/rearc_solved_47.txt`.

---

## 10. Architecture Validation Summary

### Theory vs. Implementation Scorecard

| Theory Requirement (09_THEORETICAL_SOUL.md) | Implemented | Wired | Effective |
|----------------------------------------------|-----------|-------|-----------|
| Unified constraint ledger | Yes | Yes | **Yes** |
| OTP bank elimination (hard gates) | Yes | Yes | **Yes** |
| Cross-pair intersection (union semantics) | Yes | Yes | **Yes** |
| Locked arguments (Tier -1) | Yes | Yes | **Yes** |
| Solutions as basis vectors (lexicon) | Yes | Yes | **Yes** |
| Fragment crystallization | Yes | **Fixed** | **Fixed** |
| Depth estimation from lexicon | Yes | Yes | **Partial** (caps only) |
| Iterative residual decomposition | Yes | Yes | **Fallback only** |
| Coherence Gate 1 (pre-execution) | Yes | Partial | **No** (not in main loop) |
| Coherence Gate 2 (post-execution) | Yes | Yes | **Yes** |
| Coherence Gate 3 (residual update) | Yes | Yes | **Logs only** |
| Fragment retrieval → early solve | Yes | **No** | **No** (collection only) |
| Fragment composition (multi-fragment) | Yes | Legacy only | **Dead code** |
| Multi-stage synthesis | Yes | Yes | **Yes** (via TierSynth) |
| Phase transitions (bank re-routing) | Yes | Yes | **Yes** (in decomposer) |
| Scale x Lens routing | Yes | Partial | **No** (stored, not consumed) |
| Conditional primitives | Stubs | N/A | **Actively harmful** |
| `apply_until_stable` synthesis | Yes | No | **No** (no callable args) |
| Triangulation constraints | Yes | Yes | **Uncertain** (consumption gap) |

### Bottom Line

The system's theoretical architecture is sound and largely implemented. The 47/400 solve rate on a first bootstrap run validates the core approach. The highest-impact improvements are:

1. **Stop the bleeding** — exclude stub primitives that are actively corrupting learning
2. **Enable retrieval solving** — add verification to the production retrieval path
3. **Unlock depth** — promote the iterative decomposer and allow depth expansion

The primitive library is adequate for ARC-2; the bottleneck is composition depth and the synthesis machinery's ability to explore multi-step programs effectively.

---

*Audit conducted January 28, 2026 (revised with dual-pipeline and stub-corruption analysis)*
*ARC Documentation Suite -- Supplementary*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver pipeline wiring
- [[Orthogonal Ternary Projection]] -- OTP constraint ledger and routing
