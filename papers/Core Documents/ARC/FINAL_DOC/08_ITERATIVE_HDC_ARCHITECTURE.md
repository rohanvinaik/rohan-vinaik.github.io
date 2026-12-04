---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding, Multi-Scale Lens Architecture]
---

# The Iterative HDC Architecture: Theory and Implementation Gap

**Document Purpose**: Ground LLM agents on the core theoretical vision for multi-step task solving and identify what must be implemented to realize this vision.

**Status**: Goal Document (North Star for Implementation)
**Date**: January 2026 (Revised)

---

## Executive Summary

The ARC system possesses the "hardware" for a powerful iterative problem-solving architecture. As of January 2026, the foundational "brain" components have been implemented, with advanced features in progress. This document articulates:

1. **The theoretical vision**: How multi-step tasks should be solved through HDC-guided iterative decomposition
2. **The three-layer architecture**: Orchestration (intuition), HDC (discriminative geometry), and Symbolic Execution (workhorse)
3. **The current gap**: What exists vs. what's missing
4. **The path forward**: What must be wired together to realize the vision

**Implementation Status** (January 2026):
- ✓ Core iterative decomposition loop implemented
- ✓ Per-step OTP re-profiling from residual delta
- ✓ Phase transition detection (bank set changes)
- ✓ PIR/scale_context wiring to agencies
- ✗ Discriminative triangulation (pending)
- ✗ Cross-pair coherence checking (pending)
- ✗ Composite candidate generation (pending)

**The Core Insight**: Each solved task is not just an answer—it's a *lens* (a basis vector) that can be used to decompose future tasks. As the lexicon grows, solving transforms from exponential search into geometric recognition. The lexicon is not a lookup table—it is a **discriminative basis** for triangulating solutions through similarity geometry.

---

## Part I: The Theoretical Vision

### 1.1 The Problem with Current Implementation

The current system uses HDC as a **passive filter** on traditional DSL search:

```
Current Flow:
  Task → HDC scores primitives → Try likely primitives first → Verify
```

This is just "smart ordering" of brute-force search. It helps with 1-5 step solutions but provides no compounding benefit. Each task is solved mostly from scratch.

### 1.2 The Intended Architecture

The system should use HDC for **active decomposition**:

```
Intended Flow:
  Task A → Find similar solved task 'a' → Apply 'a' → Compute residual
  Residual ? → Find similar solved task 'b' → Apply 'b' → Compute residual
  ... continue until residual is trivial ...
  Compose: solution = a ∘ b ∘ ... ∘ final_primitive
```

### 1.3 Why This Matters

**Exponential vs. Recognition**:
- Brute force: O(primitives^depth) — intractable for deep solutions
- Iterative decomposition: O(lexicon_queries × residual_search)

**Compounding Returns**:
- Early (sparse lexicon): Most tasks need full search
- Middle (growing lexicon): Many tasks partially decompose
- Mature (dense lexicon): Most tasks fully decompose into known fragments + trivial residual

**The Crossover Point**: When lexicon coverage reaches critical mass, the cost of HDC operations (cheap matrix math) dominates, and primitive search becomes rare.

### 1.4 The Scaling Prediction

The difficulty curve as lexicon grows:

```
Difficulty
    │
    │        ╱╲
    │       ╱  ╲
    │      ╱    ╲
    │     ╱      ╲
    │    ╱        ╲_____
    │   ╱               ╲____
    │__╱                      ╲___
    └────────────────────────────────→ Lexicon Size
       sparse    critical    dense
                  mass
```

- **Sparse lexicon**: Few lenses available, most tasks require full search → difficulty rises with task complexity
- **Critical mass**: Enough coverage that most tasks partially decompose → difficulty peaks
- **Dense lexicon**: Most tasks fully decompose into known fragments + trivial residual → HDC ops dominate, difficulty drops

**The bet**: If HDC similarity geometry is faithful and orchestration learns good policies, this crossover should emerge naturally.

---

## Part II: The Three-Layer Architecture

### 2.1 Layer 1: Symbolic Execution (The Workhorse)

**Purpose**: Apply programs to grids, verify against expected outputs

**Role in Architecture**: This is the "actual solution process"—the layer that handles tasks and executes explicit operations with encoded, symbolic rules.

**Characteristics**:
- Slow but precise
- Operates on actual grid data
- The "ground truth" layer—if it doesn't work here, it doesn't work

**Key Components** (exist in codebase):
- `src/transformation/primitives.py` — 235+ atomic operations
- `src/transformation/primitive_executor.py` — stack-based execution
- Verification logic in `canonical_pipeline.py`

### 2.2 Layer 2: HDC Intuition (The Discriminative Geometry)

**Purpose**: Cheap, fuzzy operations that guide execution without performing it

**Role in Architecture**: This is the "fuzzy bias step"—providing fast geometric operations that filter, triangulate, and project before expensive symbolic execution occurs.

**Characteristics**:
- Fast (matrix operations)
- Approximate but informative
- Provides "common sense" validity signals

#### 2.2.1 Basic Operations

| Operation | Meaning | Cost |
|-----------|---------|------|
| `sim(a, A)` | How similar is solved task 'a' to unknown task A? | O(d) dot product |
| `residual = A - a` | What's left after accounting for 'a'? | O(d) subtraction |
| `magnitude(residual)` | Is the residual trivial or substantial? | O(d) norm |
| `bank_profile(x)` | Which transformation families are active? | O(1) lookup |

#### 2.2.2 The Lexicon as Discriminative Basis

The lexicon is not just a lookup table—it is a **basis for triangulation**.

When solving unknown Task A, we don't just find the single most similar solved task. We compute:

```
sim(A, [solved_1, solved_2, ..., solved_n]) → discrimination matrix
```

This enables **constraint propagation via similarity geometry**:

**Example**: If Task A is similar to `[rot90, scale, recolor]` AND `[rot90, X, recolor]` but NOT similar to `[rot90, scale, X]`, we can triangulate:

| Position | Inference |
|----------|-----------|
| 1 | Definitely `rot90` (appears in all similar solutions) |
| 2 | Uncertain (could be `scale`, could be something else) |
| 3 | Definitely `recolor` (appears in all similar solutions) |

This is like a classic logic puzzle—multiple similarity comparisons constrain the solution space far more than any single comparison.

#### 2.2.3 Residual as Dimensionality Reduction

The key insight for multi-step solving:

```
Task A → Apply 'a' → Task_a × Task_?
```

In HDC space, this is **literal projection**. When we compute `residual = A - a`, we're projecting out the component of A that 'a' explains, leaving a lower-dimensional problem.

The transformation:
- **Before**: Task A (complex, high-dimensional)
- **After**: Task_? (simpler, the "unexplained" portion)

This is precisely the kind of basic matrix math that HDC is **perfect** for.

#### 2.2.4 The Sweep: Coherence-Guided Filtering

When evaluating candidate decompositions, we perform a "sweep" of permutations:

1. Try different primitives and super-primitives
2. Apply each to the input grid
3. Monitor delta coherence across ALL example pairs
4. A correct transformation should impact example pairs in a **coherent way**—very similar deltas across all pairs

If deltas diverge wildly across example pairs, the candidate is wrong. This is a cheap geometric check that filters before expensive full verification.

**Key Principle**: Cheap operations guide expensive ones.

| Operation Type | Cost | Purpose |
|----------------|------|---------|
| Signature subtraction | O(d) | Filter implausible candidates |
| Coherence check across pairs | O(pairs × d) | Validate solution direction |
| Actual primitive execution | O(expensive) | Only for candidates that pass cheap checks |

**Key Components** (exist in codebase):
- `src/encoding/delta_encoder.py` — task delta computation
- `src/vectors.py`, `src/basis.py` — HDC operations
- `src/otp/` — bank decomposition and profiling
- `src/encoding/program_signature.py` — solution signatures

**What's Missing**: These operations exist but aren't used for iterative decomposition. They're used for one-shot filtering, not recursive residual computation or discriminative triangulation.

### 2.3 Layer 3: Orchestration (The Learning Brain)

**Purpose**: Consume HDC signals, route execution decisions, learn from outcomes

**Role in Architecture**: This is the "intuition" layer—the classical AI learning network that orchestrates the proclivities of the task execution pipeline.

**Characteristics**:
- Learns which HDC patterns → successful strategies
- Detects instability (divergent deltas, uncertainty spikes)
- Triggers backoff and alternative strategies

#### 2.3.1 What Orchestration Should Do

When HDC signals indicate problems, orchestration provides the "intuition" to respond:

> "If we start to notice that signatures start to behave erratically and cause violent uncertainty in the solution space, and also start causing serious divergence in the delta measure between the example pairs, then we can get a clear intuition that our solution architecture is going wrong and we can back off."

Orchestration decisions include:
- **Continue**: Signals are stable, proceed with current candidate
- **Backoff**: Signals diverging, try a different 'a'
- **Combine**: No single match strong, try composite transformations (`a+b`, `a-b`, `2a-3b+f`)
- **Abandon**: Path is fundamentally broken, try completely different approach

#### 2.3.2 The Signal → Decision Flow

```
HDC Layer (signals)          Orchestration Layer (decisions)
─────────────────────        ───────────────────────────────
Similarity scores        →   Which candidate to try first
Delta magnitude trend    →   Is this making progress?
Bank profile shift       →   Have we entered a new phase?
Cross-pair divergence    →   Is this path coherent?
Uncertainty spike        →   Should we backoff?
```

**Key Components** (exist in codebase):
- `src/learning/agencies.py` — agent-based decision making
- `src/patterns/society_of_mind.py` — Kuramoto oscillator consensus
- `src/learning/story_network.py` — narrative template matching
- `src/learning/censor_network.py` — negative learning

**What's Missing**: These components exist but aren't consuming HDC signals to drive decisions. The Society of Mind isn't orchestrating the iterative decomposition loop.

---

## Part III: The Iterative Decomposition Algorithm

### 3.1 The Core Loop (Pseudocode)

```python
def solve_iteratively(task_A):
    """
    Solve task A by iterative decomposition using lexicon.
    """
    remaining_delta = encode_delta(task_A)
    solution_sequence = []
    current_grid = task_A.input

    while magnitude(remaining_delta) > TRIVIAL_THRESHOLD:
        # LAYER 2: HDC Discriminative Geometry
        # Query lexicon and triangulate using similarity patterns
        candidates = query_lexicon_discriminative(remaining_delta, top_k=10)
        
        # Use cross-similarity to constrain the solution space
        # (the "logic puzzle" triangulation)
        constrained_candidates = triangulate_from_similarities(
            remaining_delta,
            candidates,
            solution_sequence  # what we've already committed to
        )

        # LAYER 3: Orchestration decides which to try
        selected = orchestrator.select(
            constrained_candidates,
            context=remaining_delta,
            history=solution_sequence
        )

        if selected is None:
            # No good match—fall back to primitive search on residual
            primitive_solution = primitive_search(remaining_delta)
            solution_sequence.append(primitive_solution)
            break

        # LAYER 1: Symbolic Execution (the workhorse)
        intermediate = execute(selected.program, current_grid)

        # Compute new residual (HDC projection)
        new_delta = encode_delta(intermediate, task_A.expected_output)

        # LAYER 2: Coherence check across all example pairs
        coherence = check_cross_pair_coherence(selected.program, task_A.all_pairs)
        
        # LAYER 3: Validate—is this making progress?
        if orchestrator.is_diverging(remaining_delta, new_delta, coherence):
            # Backoff—try different candidate or combination
            orchestrator.record_failure(selected, context=remaining_delta)
            # Maybe try combinations: a+b, a-b, etc.
            continue

        # Accept this step
        solution_sequence.append(selected)
        current_grid = intermediate
        remaining_delta = new_delta
        orchestrator.record_success(selected, context=remaining_delta)

    return compose(solution_sequence)
```

### 3.2 Key Decision Points for Orchestration

| Decision | HDC Signals Used | Outcome |
|----------|------------------|---------|
| Which candidate to try first? | Similarity scores, bank overlap, triangulation constraints | Ordered candidate list |
| Is this step making progress? | Delta magnitude decreasing, delta profile stable | Continue or backoff |
| Should we try combinations? | No single match strong, but a+b covers banks | Try composite: a ∘ b |
| When to fall back to primitives? | Residual small, no good lexicon matches | Switch to primitive search |
| When to abandon a path? | Divergence across example pairs, uncertainty spike | Full backoff, try alternatives |

### 3.3 Divergence Detection

A critical role of orchestration is detecting when a solution path is going wrong:

**Coherence Check**: When applying a candidate to ALL example pairs:
- If the deltas remain similar across pairs → coherent, continue
- If the deltas diverge wildly → incoherent, backoff

**Magnitude Check**:
- If `magnitude(new_residual) < magnitude(old_residual)` → progress
- If magnitude increases → wrong direction, backoff

**Bank Profile Check**:
- If residual bank profile is subset of original → on track
- If new banks activate → candidate introduced unintended transformations

### 3.4 Composite Candidate Generation

When no single lexicon entry is a strong match, orchestration can try combinations:

| Combination | Meaning | When to Try |
|-------------|---------|-------------|
| `a + b` | Sequential composition | Banks of a and b together cover target |
| `a - b` | Differential | Target is "like a but without the b part" |
| `2a - 3b + f` | Linear combination | Complex relationship between known solutions |

This is where orchestration becomes genuinely intelligent—learning which combination strategies work in which contexts.

---

## Part IV: The Current Implementation Gap

### 4.1 What Exists (The Hardware)

| Component | Location | Status |
|-----------|----------|--------|
| Delta encoding | `delta_encoder.py` | ✓ Exists, functional |
| Similarity computation | `vectors.py` | ✓ Exists, functional |
| Bank profiling | `otp/` | ✓ Exists, functional |
| Program signatures | `program_signature.py` | ✓ Exists, functional |
| Lexicon storage | `task_lexicon.py` | ✓ Exists, functional |
| Fragment library | `fragment_library.py` | ✓ Exists, functional |
| Primitive execution | `primitive_executor.py` | ✓ Exists, functional |
| Society of Mind | `agencies.py`, `society_of_mind.py` | ✓ Exists, partially functional |
| Censor network | `censor_network.py` | ✓ Exists, functional |
| Vector subtraction | `delta_encoder.py:_vector_subtract` | ✓ Exists, **NEVER CALLED** |

### 4.2 What's Missing (The Brain)

| Component | Description | Status (Updated Jan 2026) |
|-----------|-------------|---------------------------|
| Iterative decomposition loop | The core algorithm from 3.1 | ✓ **Implemented** (iterative_decomposer.py) |
| Residual computation | `remaining = A - applied_solution` | ◐ **Partial** (pixel fallback, not full HDC) |
| OTP re-profiling per step | Recompute OTP from residual | ✓ **Implemented** (_compute_step_context) |
| Phase transition detection | Detect bank set changes | ✓ **Implemented** (_detect_phase_transition) |
| Step-specific routing | Per-step constraint ledgers | ✓ **Implemented** (route_for_step) |
| PIR/Scale context wiring | Pass PIR to agencies | ✓ **Implemented** (smart_router.py) |
| Discriminative triangulation | Cross-similarity constraint propagation | ✗ Not implemented |
| Coherence checking | Cross-pair delta consistency | ✗ Not implemented |
| Divergence detection | Coherence, magnitude, bank checks | ◐ **Partial** (magnitude only) |
| Composite candidate generation | Try a+b, a-b, 2a-3b+f | ✗ Not implemented |
| Story network re-query | Re-query story per step | ✗ Not implemented |
| Orchestrator learning | Update preferences based on outcomes | ✗ Not connected |

### 4.3 The Core Disconnection

```
Previous Reality (pre-January 2026):
  HDC Layer ──(weak signal)──→ Candidate Ordering ──→ Primitive Search
                                    ↓
                              (no feedback)

Current Reality (January 2026 - Partial Implementation):
  HDC Layer ←─(OTP per step)─→ Step-Specific Routing ──→ Primitive Execution
       ↑                              ↓
       │         Phase Transition     │
       └──────── Detection ←──────────┘
       (residual recomputed, banks re-analyzed)

Intended Architecture (Full Vision):
  HDC Layer ←──────────────→ Orchestration Layer
       ↑                           ↓
       └─── Feedback + ←── Symbolic Execution
            Learning
```

**Progress**: The per-step feedback loop now exists (residual OTP re-profiling, phase detection). What's still missing: coherence checking, discriminative triangulation, and learning from outcomes.

---

## Part V: Implementation Roadmap

### 5.1 Phase 1: Wire the Residual Computation

**Goal**: Enable `residual = task_delta - solution_signature`

**Tasks**:
1. Implement `compute_residual(task_delta, solution_signature)` in HDC space
2. Implement `apply_and_measure(solution_program, input_grid, expected_output)`
3. Connect these to produce both HDC residual and actual grid result

### 5.2 Phase 2: Implement Discriminative Triangulation

**Goal**: Use cross-similarity patterns to constrain solution space

**Tasks**:
1. Implement `query_lexicon_discriminative()` returning multiple similarity vectors
2. Implement `triangulate_from_similarities()` to infer position-wise constraints
3. Wire triangulation results into candidate filtering

### 5.3 Phase 3: Build the Iterative Loop

**Goal**: Implement the core algorithm from Section 3.1

**Tasks**:
1. Create `IterativeDecomposer` class with the main loop
2. Integrate with lexicon querying and triangulation
3. Implement trivial residual detection (when to stop)
4. Implement fallback to primitive search

### 5.4 Phase 4: Implement Coherence Checking

**Goal**: Validate candidates across all example pairs

**Tasks**:
1. Implement `check_cross_pair_coherence(program, all_pairs)`
2. Define coherence threshold (when is divergence too high?)
3. Wire coherence signals into orchestration decisions

### 5.5 Phase 5: Wire Orchestration

**Goal**: Society of Mind consumes HDC signals and makes decisions

**Tasks**:
1. Define the decision interface (select, validate, backoff)
2. Feed HDC signals (similarities, residuals, bank profiles, coherence) to agencies
3. Implement divergence detection
4. Implement composite candidate generation (a+b, etc.)

### 5.6 Phase 6: Close the Learning Loop

**Goal**: Orchestration learns from execution outcomes

**Tasks**:
1. Record (context, decision, outcome) tuples
2. Update agency preferences based on success/failure
3. Update censor network with failed paths
4. Update sequence network with successful compositions

### 5.7 Phase 7: Optimize and Scale

**Goal**: Make it fast enough for practical use

**Tasks**:
1. Cache frequently-used residual computations
2. Batch HDC operations where possible
3. Tune thresholds (trivial residual, divergence detection, coherence)
4. Profile and optimize hot paths

---

## Part VI: Success Criteria

### 6.1 Functional Criteria

The implementation is correct when:

1. **Decomposition works**: A 5-step task that matches two 2-step solved tasks is solved as 2+2+1, not searched as 5
2. **Residuals shrink**: Each decomposition step reduces the residual magnitude
3. **Triangulation constrains**: Multiple similarity comparisons narrow the search space more than single comparisons
4. **Coherence is maintained**: Applied solutions produce consistent deltas across all example pairs
5. **Backoff works**: Divergent paths are detected and abandoned
6. **Composites work**: When no single solution matches, combinations are tried

### 6.2 Performance Criteria

The implementation is efficient when:

1. **HDC dominates**: Most computation time is in matrix operations, not primitive search
2. **Search is rare**: For tasks within lexicon coverage, primitive search is a fallback, not the norm
3. **Compounding observed**: Solve time decreases as lexicon grows (for covered task families)
4. **Cheap guides expensive**: Number of primitive executions << number of HDC similarity checks

### 6.3 Learning Criteria

The implementation learns when:

1. **Preferences emerge**: Orchestration develops non-uniform preferences based on experience
2. **Failures are avoided**: Previously failed paths are suppressed in similar contexts
3. **Successes generalize**: Successful decomposition patterns transfer to similar tasks
4. **Combination strategies improve**: Orchestration learns when to try a+b vs. a-b vs. pure a

---

## Part VII: Key Insights for LLM Agents

### 7.1 What You're Building

You are not building a "smarter search"—you are building a **compositional recognition system**. The goal is to transform solving from:

> "Search through primitives until something works"

To:

> "Recognize which combination of known solutions covers this task"

### 7.2 The HDC Operations Are Cheap

Don't be afraid to do many HDC operations. They're O(d) where d=8192. A single primitive execution is far more expensive than dozens of similarity checks. The architecture should exploit this asymmetry aggressively.

### 7.3 The Lexicon Is a Discriminative Basis

Every solved task adds value not just as a lookup entry, but as a **basis vector for triangulation**. The richer the lexicon, the more constrained the solution space becomes through cross-similarity patterns.

Protect lexicon integrity, encourage lexicon growth.

### 7.4 Orchestration Is the Intelligence

The primitive library is fixed. The HDC encoding is fixed. The intelligence emerges from orchestration: which patterns to try, when to backoff, how to combine, what the signals mean. This is where learning happens.

### 7.5 The Three Layers Must Talk

The failure mode is layers operating independently:
- HDC computing scores that nobody uses
- Orchestration making decisions without HDC signals
- Execution happening without orchestration guidance

The success mode is tight integration: HDC informs orchestration, orchestration guides execution, execution results flow back to HDC for residual computation and to orchestration for learning.

### 7.6 Coherence Is the Validity Signal

The single most important check: **Does this candidate produce coherent deltas across all example pairs?**

If yes → likely on the right track
If no → something is wrong, backoff

This is the "common sense" check that catches mistakes before expensive verification.

---

## Appendix A: Glossary

| Term | Definition |
|------|------------|
| **Delta** | HDC encoding of the transformation: encode(output) - encode(input) |
| **Residual** | What's left of a task delta after accounting for a known solution |
| **Lens** | A solved program viewed as a tool for decomposing other tasks |
| **Basis vector** | A solution signature in HDC space that "spans" a region of transformation space |
| **Discriminative basis** | The lexicon viewed as a set of vectors for triangulating solutions |
| **Triangulation** | Using multiple similarity comparisons to constrain solution space |
| **Decomposition** | Expressing Task A as Task a + Task b + ... + trivial residual |
| **Projection** | Computing residual by subtracting known solution from task delta |
| **Coherence** | Consistency of transformation effect across all example pairs |
| **Orchestration** | The decision-making layer that consumes signals and routes execution |
| **Divergence** | When applied solutions cause inconsistent results across example pairs |
| **Trivial residual** | A residual small enough to solve with 1-2 primitives or match exactly |
| **Sweep** | Testing multiple candidate transformations while monitoring coherence |

---

## Appendix B: File Locations (Quick Reference)

**Layer 1 (Symbolic Workhorse)**:
- Primitives: `src/transformation/primitives.py`
- Executor: `src/transformation/primitive_executor.py`

**Layer 2 (HDC Discriminative Geometry)**:
- Delta encoding: `src/encoding/delta_encoder.py`
- Vectors: `src/vectors.py`, `src/basis.py`
- Program signatures: `src/encoding/program_signature.py`
- Bank profiling: `src/otp/`

**Layer 3 (Orchestration Brain)**:
- Agencies: `src/learning/agencies.py`
- Society of Mind: `src/patterns/society_of_mind.py`
- Story network: `src/learning/story_network.py`
- Censor network: `src/learning/censor_network.py`

**Lexicon**:
- Task lexicon: `src/lexicon/task_lexicon.py`
- Fragment library: `src/lexicon/fragment_library.py`

**Pipeline**:
- Canonical pipeline: `src/solver/canonical_pipeline.py`
- Synthesis: `src/synthesis/`

---

## Part VIII: Audit Findings (January 2026)

This section documents the systematic audit of all three layers, identifying exactly where the disconnections occur.

### 8.1 Layer 3 (Orchestration) Audit Summary

**Status**: Structure exists but has NO SIGNAL FLOW

The orchestration layer has "hardware" but no "sensors":

| Component | Exists | Connected | Issue |
|-----------|--------|-----------|-------|
| PerceptualAgency | ✓ | ✗ | `pir=None` hardcoded in SmartRouter line 483 |
| TransformationAgency | ✓ | ✗ | `scale_context=None` hardcoded in line 484 |
| MetaAgency | ✓ | ✗ | `censor_network=None` usually (line 456) |
| RelationalAgency | ✓ | ✗ | `temporal_network` and `sequence_network` not passed |
| StoryNetwork | ✓ | ✗ | `trigger_vector=None` never set (line 426-430) |
| Kuramoto/SocietyOfMind | ✓ | ✗ | `_gather_network_signals()` uses hardcoded rules, not HDC |

**Critical Finding**: The AgencyOrchestrator.vote() method exists and works, but it's called with:
```python
votes = self._agency_orchestrator.vote(
    delta=delta_signature,
    candidates=candidates,
    pir=None,              # ← ALWAYS NONE
    scale_context=None,    # ← ALWAYS NONE
    prev_primitives=[]
)
```

Agencies cannot make informed decisions because they receive no perceptual input.

**Missing Wiring**:
1. PIR not computed from training pairs
2. Bank activations not decomposed from delta
3. Story guidance computed but discarded (logged, never used)
4. Scale context never extracted from delta_encoding
5. Censor network not initialized in SmartRouter

---

### 8.2 Layer 2 (HDC Intuition) Audit Summary

**Status**: FULLY OPERATIONAL but UNDERUTILIZED

All HDC operations exist and work correctly:

| Operation | Location | Status | Current Use |
|-----------|----------|--------|-------------|
| `bind()` | vectors.py:450-473 | ✓ Working | Argument binding |
| `bundle()` | vectors.py:476-493 | ✓ Working | Delta aggregation |
| `permute()` | vectors.py:496-507 | ✓ Working | Position encoding |
| `cosine()` | vectors.py:273-279 | ✓ Working | Similarity scoring |
| `_vector_subtract()` | delta_encoder.py:1197-1207 | ✓ Working | **NEVER CALLED** |
| Program signatures | program_signature.py:272-318 | ✓ Working | **NEVER COMPARED TO DELTAS** |
| Bank profiling | otp/profile.py:157-265 | ✓ Working | One-shot at DETECT |
| `decode_arguments()` | basis.py:515-529 | ✓ Working | Called once, not iteratively |

**Critical Finding**: Residual computation EXISTS:
```python
def _vector_subtract(self, a: SparseVector, b: SparseVector) -> SparseVector:
    """Element-wise subtraction in HDC space."""
    neg_b = SparseVector(
        positive_indices=b.negative_indices,  # Swap +/-
        negative_indices=b.positive_indices,
        ...
    )
    return bundle([a, neg_b])
```

This method is NEVER called anywhere in the codebase for iterative refinement.

**Missing Integration**:
1. No `task_delta - solution_signature` computation
2. No feedback from residual to next-step routing
3. Program signatures created but never compared to task deltas
4. OTP bank profile computed once, never re-computed per step
5. No cross-similarity triangulation implemented
6. No coherence checking across example pairs

---

### 8.3 Pipeline Data Flow Audit Summary

**Status**: LINEAR FLOW, NO ITERATION

The pipeline computes HDC signals but doesn't feed them back:

```
DETECT Stage (canonical_pipeline.py:889-950):
├─ Compute delta_encoding (unified across pairs)
├─ Compute Scale×Lens routing
├─ Query story network ONCE
├─ Extract zeroed_banks from OTP profile
└─ FREEZE constraint_ledger  ← CRITICAL: No downstream updates allowed

OTP_FILTER Stage:
└─ Filter candidates by zeroed_banks (from DETECT)

HOLO Stage (holographic_search.py:612-662):
└─ FOR step in range(max_steps):
    ├─ Compute unified_delta (current → target)  ← RECOMPUTED
    ├─ Score candidates by delta magnitude       ← BUT SAME FAMILY ROUTING
    ├─ Apply best primitive
    └─ Check convergence (magnitude only)
```

**The Five Critical Disconnections**:

| # | Disconnection | Location | Impact |
|---|---------------|----------|--------|
| 1 | **No residual re-routing** | holographic_search.py:623-625 | Delta recomputed but OTP profile NOT re-analyzed; same family routing persists |
| 2 | **Constraint ledger frozen** | canonical_pipeline.py:950 | `constraint_ledger.freeze(stage="DETECT")` prevents downstream learning |
| 3 | **Story network one-shot** | canonical_pipeline.py:915-940 | Story matched at DETECT, never re-queried for phase transitions |
| 4 | **No bank-based phase tracking** | holographic_search.py | No mechanism to detect "SCALE phase done, entering COLOR phase" |
| 5 | **No cross-pair coherence check** | holographic_search.py | Candidates evaluated on delta magnitude only, not coherence |

**Concrete Example of Failure**:

Task requires: SCALE → COLOR transformation

```
Ideal behavior:
  Step 0: Delta=[SCALE:0.8, COLOR:0.2] → Route to SCALE family → Apply UPSCALE
  Step 1: Residual=[SCALE:0.0, COLOR:0.2] → SCALE bank now ZERO → Route to COLOR → Apply RECOLOR
  Coherence check: Both example pairs show same delta pattern ✓

Actual behavior:
  Step 0: Delta=[SCALE:0.8, COLOR:0.2] → Route to SCALE family (frozen) → Apply UPSCALE
  Step 1: Delta=[SCALE:0.1, COLOR:0.2] → Route STILL FROZEN to initial profile → Try more SCALE primitives
  No coherence check → System doesn't know COLOR phase has begun
```

---

### 8.4 The Core Architectural Gap (Visualized)

```
WHAT SHOULD HAPPEN (Iterative Refinement with Triangulation):

  ┌──────────────────────────────────────────────────────────────┐
  │                    ITERATIVE LOOP                            │
  │  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐      │
  │  │   DETECT    │───→│   ROUTE     │───→│   EXECUTE   │      │
  │  │  (delta)    │    │ (by bank +  │    │ (primitive) │      │
  │  │             │    │ triangulate)│    │             │      │
  │  └─────────────┘    └─────────────┘    └──────┬──────┘      │
  │        ↑                                       │             │
  │        │            RESIDUAL +                 │             │
  │        │            COHERENCE CHECK            │             │
  │        └───────────────────────────────────────┘             │
  │                  (recompute, re-route)                       │
  └──────────────────────────────────────────────────────────────┘

WHAT ACTUALLY HAPPENS (One-Shot + Greedy):

  ┌─────────────┐    ┌─────────────┐    ┌─────────────────────────┐
  │   DETECT    │───→│   FREEZE    │───→│   GREEDY LOOP           │
  │  (delta)    │    │  (routing)  │    │   (magnitude only)      │
  └─────────────┘    └─────────────┘    │   - no re-routing       │
                                        │   - no triangulation    │
                                        │   - no coherence check  │
                                        │   - no phase detection  │
                                        └─────────────────────────┘
```

---

### 8.5 Specific Code Locations for Fixes

**Priority 1: Compute and Pass PIR to Agencies** ✓ DONE
- File: `src/orchestration/smart_router.py`
- Lines: 480-486
- Fix: Add PIR computation before vote() call
- **Status**: Implemented in `_tier4_society_of_mind()` — builds PIR and scale_context

**Priority 2: Re-compute OTP Profile Per Step** ✓ DONE
- File: `src/synthesis/holographic_search.py`
- Lines: ~612 (start of step loop)
- Fix: Call `compute_otp_profile(residual_delta)` and update family routing
- **Status**: Implemented via `_compute_step_context()` and `route_for_step()`

**Priority 3: Implement Cross-Pair Coherence Check** ✗ PENDING
- File: `src/synthesis/holographic_search.py`
- New method: `_check_coherence(candidate, all_pairs)`
- Wire as validation before accepting candidate
- **Status**: Not yet implemented

**Priority 4: Unfreeze Constraint Ledger for Learning** ✓ DONE (differently)
- File: `src/constraints/constraint_ledger.py`
- Fix: `route_for_step()` creates NEW step-specific ledgers from residual OTP
- **Status**: Implemented — each step gets fresh ledger with residual-based constraints

**Priority 5: Wire Story Network Re-query** ✗ PENDING
- File: `src/synthesis/holographic_search.py`
- Lines: 589-598
- Fix: Call `_update_story_boosts(residual_delta, program_so_far)` per step
- **Status**: Not yet implemented

**Priority 6: Connect Residual to Bank Analysis** ✓ DONE
- File: `src/synthesis/holographic_search.py`
- New method: `_detect_phase_transition()` using Jaccard distance on bank sets
- **Status**: Implemented — detects when active banks change significantly between steps

**Priority 7: Implement Discriminative Triangulation** ✗ PENDING
- File: New file or `src/lexicon/triangulation.py`
- New method: `triangulate_from_similarities(delta, lexicon_matches)`
- Wire into candidate generation
- **Status**: Not yet implemented

**Priority 8: Create Orchestration Context Builder** ◐ PARTIAL
- File: `src/synthesis/iterative_decomposer.py`
- Created: `StepContext` dataclass bundling residual_delta, otp_profile, active_banks, pir, scale_context, phase
- **Status**: Partial — context exists but not all fields populated in all paths

---

### 8.6 Estimated Effort (Updated January 2026)

**Implementation Progress**: ~580 lines completed, ~400-500 lines remaining

| Component | Lines | Complexity | Status |
|-----------|-------|------------|--------|
| Residual re-routing loop | ~50 | Medium | ✓ Done |
| OTP re-profiling per step | ~30 | Low | ✓ Done |
| PIR computation and passing | ~20 | Low | ✓ Done |
| Bank-based phase tracking | ~60 | Medium | ✓ Done |
| Orchestration context builder | ~80 | Medium | ✓ Done (StepContext) |
| Metrics and dashboard | ~100 | Low | ✓ Done |
| Cross-pair coherence checking | ~60 | Medium | ✗ Pending |
| Discriminative triangulation | ~80 | Medium-High | ✗ Pending |
| Story re-query mechanism | ~40 | Medium | ✗ Pending |
| Divergence detection (full) | ~50 | Medium | ✗ Pending (magnitude only) |
| Composite candidate generation | ~70 | High | ✗ Pending |
| Learning feedback wiring | ~100 | High | ✗ Pending |

**Completed**: ~580 lines (IterativeDecomposer, route_for_step, PIR wiring, phase detection, metrics)
**Remaining**: ~400-500 lines for full vision (coherence, triangulation, composites, learning)

---

## Part IX: Implementation Status (January 2026)

This section documents what has been implemented toward the iterative HDC architecture vision.

### 9.1 Implemented Components

#### 9.1.1 IterativeDecomposer Core Class

**File**: `src/synthesis/iterative_decomposer.py` (~300 lines)

**Status**: ✓ Created

The core decomposition loop from Section 3.1 has been implemented with the following components:

| Component | Status | Description |
|-----------|--------|-------------|
| `DecompositionPhase` enum | ✓ | INITIAL, REFINEMENT, PHASE_TRANSITION, TERMINAL |
| `StepContext` dataclass | ✓ | Per-step state: residual_delta, otp_profile, active_banks, phase info |
| `DecompositionResult` dataclass | ✓ | Program, metrics, convergence path, phase patterns |
| `decompose()` | ✓ | Main entry point implementing the iterative loop |
| `_compute_step_context()` | ✓ | Builds context with OTP profile from RESIDUAL delta |
| `_detect_phase_transition()` | ✓ | Jaccard distance on bank sets (threshold=0.5) |
| `_route_for_step()` | ✓ | Gets step-specific ledger with residual-based constraints |
| `_select_and_apply_primitive()` | ✓ | Candidate selection and application |

**Key Insight Preserved**: The implementation correctly computes OTP profile from the RESIDUAL delta at each step, not the frozen initial delta. This enables phase transitions (e.g., SCALE→COLOR) during decomposition.

#### 9.1.2 ConstraintLedger Extension

**File**: `src/constraints/constraint_ledger.py` (~50 lines added)

**Status**: ✓ Extended

Added `route_for_step()` method that creates step-specific ledgers:

```python
def route_for_step(
    self,
    step_idx: int,
    residual_delta: np.ndarray,
    current_profile: OTPEncodingProfile,
    phase: DecompositionPhase,
) -> ConstraintLedger:
    """
    Create step-specific ledger with constraints from CURRENT residual OTP profile.

    Key: prohibited_banks comes from CURRENT residual, not frozen initial delta.
    """
```

This addresses **Priority 4** (unfreeze ledger) by creating new ledgers per step while preserving base constraints (vetoes, locked_args).

#### 9.1.3 PIR/Scale Context Wiring

**File**: `src/orchestration/smart_router.py` (~30 lines modified)

**Status**: ✓ Fixed

The `_tier4_society_of_mind()` method now computes and passes PIR and scale_context to `AgencyOrchestrator.vote()`:

```python
# Build PIR for orchestration (Phase 5.8 fix)
pir = None
try:
    from src.encoding.pir import build_pir
    pir = build_pir(task.training_pairs[0][0], output=task.training_pairs[0][1])
except Exception as e:
    logger.debug(f"[ROUTER] PIR build failed: {e}")

# Build scale_context from delta encoding
scale_context = None
if self.delta_encoder and delta_signature is not None:
    # ... extract from delta encoding
```

This addresses **Priority 1** from Section 8.5.

#### 9.1.4 Per-Step Routing in HolographicSearcher

**File**: `src/synthesis/holographic_search.py` (~100 lines added/modified)

**Status**: ✓ Integrated

The search loop now includes:

1. **Step context computation**:
   ```python
   step_context = self._compute_step_context(step_idx, current_grids, target_grids, routing_delta)
   ```

2. **Phase transition detection**:
   ```python
   if step_idx > 0 and step_context and self._previous_step_context:
       is_transition, transition = self._detect_phase_transition(
           step_context.active_banks, self._previous_step_context.active_banks
       )
       if is_transition:
           step_context.phase = DecompositionPhase.PHASE_TRANSITION
           self._phase_transitions += 1
   ```

3. **Step-specific ledger routing**:
   ```python
   step_ledger = self.constraint_ledger.route_for_step(
       step_idx=step_idx, residual_delta=routing_delta,
       current_profile=step_context.otp_profile, phase=step_context.phase
   )
   ```

4. **Filtering uses step_ledger** instead of frozen base ledger for OTP elimination, bank-gated enumeration, and final filtering.

This addresses **Priority 2** (OTP re-profiling per step) and partially addresses **Priority 6** (bank-based phase tracking).

#### 9.1.5 Metrics and Dashboard

**Files**: `src/metrics/convergence_tracker.py` (~60 lines), `scripts/progressive_teacher.py` (~40 lines)

**Status**: ✓ Extended

New metrics tracked:
- `residual_depth_avg`, `residual_depth_max`
- `phase_transitions_total`, `phase_transition_rate`
- `decomposition_attempts`, `decomposition_successes`
- `decomposition_by_depth`, `phase_transition_patterns`

Dashboard now shows:
```
ITERATIVE DECOMPOSITION:
  Attempts: 45  Success: 38 (84.4%)
  Avg Depth: 2.3  Phase Transitions: 12
  Top Patterns: SCALE->COLOR(8), EXTRACTION->MOTION(4)
```

---

### 9.2 Remaining Gaps

The following components from the theoretical vision are NOT yet implemented:

#### 9.2.1 Discriminative Triangulation (Section 2.2.2)

**Status**: ✗ Not implemented

**What's Missing**:
- `query_lexicon_discriminative()` returning multiple similarity vectors
- `triangulate_from_similarities()` to infer position-wise constraints
- Cross-similarity constraint propagation

**Impact**: The system cannot use the "logic puzzle" triangulation to narrow the search space using multiple similarity comparisons. Each query is still single-best-match, not discriminative.

#### 9.2.2 Cross-Pair Coherence Checking (Section 3.3)

**Status**: ✗ Not implemented

**What's Missing**:
- `check_cross_pair_coherence(program, all_pairs)` method
- Validation that deltas are consistent across all example pairs
- Divergence detection based on coherence

**Impact**: The system has no "common sense" check to catch mistakes before expensive verification. A candidate that works on one pair but fails on others isn't detected early.

**Estimated**: ~60 lines in `holographic_search.py`

#### 9.2.3 Composite Candidate Generation (Section 3.4)

**Status**: ✗ Not implemented

**What's Missing**:
- Sequential composition: `a + b` when banks together cover target
- Differential: `a - b` when target is "like a but without b"
- Linear combinations: `2a - 3b + f`

**Impact**: When no single lexicon entry is a strong match, the system cannot try intelligent combinations. Falls back to primitive search too early.

**Estimated**: ~70 lines, new method or file

#### 9.2.4 Learning Feedback Wiring (Section 5.6)

**Status**: ✗ Not implemented

**What's Missing**:
- Record (context, decision, outcome) tuples
- Update agency preferences based on success/failure
- Wire successful decomposition patterns to sequence network

**Impact**: Orchestration doesn't learn from experience. Same mistakes are repeated.

**Estimated**: ~100 lines across agencies.py and orchestrator

#### 9.2.5 Story Network Re-Query (Section 8.5 Priority 5)

**Status**: ✗ Not implemented

**What's Missing**:
- `_update_story_boosts(residual_delta, program_so_far)` per step
- Detection of story phase transitions (e.g., "moved from extraction story to coloring story")

**Impact**: Story guidance computed once at DETECT, never re-queried for phase transitions.

**Estimated**: ~40 lines in `holographic_search.py`

#### 9.2.6 Full HDC Residual Subtraction

**Status**: ✗ Partial (uses fallback)

**Current State**: `_compute_residual_delta()` in IterativeDecomposer uses pixel difference fallback when delta_encoder fails, not `_vector_subtract()`.

**What's Needed**: Wire `delta_encoder._vector_subtract(task_delta, solution_signature)` for proper HDC residual computation.

**Estimated**: ~20 lines

---

### 9.3 Updated Implementation Roadmap

| Phase | Description | Status | Lines |
|-------|-------------|--------|-------|
| 5.1 | Residual computation | ✓ Partial | Done (fallback mode) |
| 5.2 | Discriminative triangulation | ✗ Not started | ~80 |
| 5.3 | Iterative loop | ✓ Complete | Done |
| 5.4 | Coherence checking | ✗ Not started | ~60 |
| 5.5 | Wire orchestration | ✓ Partial (PIR/scale_context) | ~30 done, ~80 remaining |
| 5.6 | Learning feedback | ✗ Not started | ~100 |
| 5.7 | Optimize and scale | Not started | TBD |

**Completed**: ~580 lines
**Remaining**: ~400-500 lines for full vision

---

### 9.4 Verification Commands

```bash
# Run 3 epochs with new architecture
./teach 3

# Check status includes new metrics
./teach status

# Verify metrics persisted
cat data/convergence_metrics.json | jq '.epochs[-1]'

# Check epoch snapshot for iterative decomposition
cat data/epoch_snapshots/epoch_*.json | jq '.iterative_decomposition'

# Test module imports
python3 -c "from src.synthesis.iterative_decomposer import IterativeDecomposer, DecompositionPhase"
python3 -c "from src.constraints.constraint_ledger import ConstraintLedger; l=ConstraintLedger(); print(hasattr(l, 'route_for_step'))"
```

---

### 9.5 Architecture Diagram (Current State)

```
WHAT'S NOW IMPLEMENTED (Partial Iterative Refinement):

  ┌──────────────────────────────────────────────────────────────┐
  │                    ITERATIVE LOOP (per step)                 │
  │  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐      │
  │  │   DETECT    │───→│   ROUTE     │───→│   EXECUTE   │      │
  │  │  (residual  │    │ (step-      │    │ (primitive) │      │
  │  │   delta)    │    │  specific   │    │             │      │
  │  │             │    │  ledger)    │    │             │      │
  │  └─────────────┘    └─────────────┘    └──────┬──────┘      │
  │        ↑                                       │             │
  │        │         OTP RE-PROFILE +              │             │
  │        │         PHASE TRANSITION              │             │
  │        └───────────────────────────────────────┘             │
  │              (recompute OTP, detect phase change)            │
  └──────────────────────────────────────────────────────────────┘

  MISSING COMPONENTS (dotted lines):
  ┌ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ┐
  │                                                              │
  │  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐      │
  │  │ TRIANGULATE │    │ COHERENCE   │    │ COMPOSITE   │      │
  │  │ (cross-sim) │    │ CHECK       │    │ CANDIDATES  │      │
  │  └─────────────┘    └─────────────┘    └─────────────┘      │
  │                                                              │
  │  ┌─────────────┐    ┌─────────────┐                         │
  │  │ LEARNING    │    │ STORY       │                         │
  │  │ FEEDBACK    │    │ RE-QUERY    │                         │
  │  └─────────────┘    └─────────────┘                         │
  │                                                              │
  └ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ┘
```

---

### 9.6 Priority Order for Remaining Work

Based on impact and dependency analysis:

1. **Cross-pair coherence checking** (High impact, low dependency)
   - Catches bad candidates early
   - ~60 lines, can be done standalone

2. **Full HDC residual subtraction** (Medium impact, enables #3)
   - Replace pixel fallback with proper `_vector_subtract()`
   - ~20 lines

3. **Discriminative triangulation** (High impact, depends on #2)
   - Multi-similarity constraint propagation
   - ~80 lines

4. **Composite candidate generation** (Medium impact)
   - Try a+b when no single match
   - ~70 lines

5. **Story network re-query** (Medium impact)
   - Re-query story per step
   - ~40 lines

6. **Learning feedback wiring** (High impact, long-term)
   - Record and learn from outcomes
   - ~100 lines

---

*Document 08 of 8 | ARC Documentation Suite | January 2026*
*Created: January 25, 2026 — Crystallized from collaborative theory session*
*Revised: January 25, 2026 — Integrated discriminative triangulation, coherence checking, and scaling prediction insights*
*Implementation Update: January 25, 2026 -- Documented Phase 1-6 implementation status and remaining gaps*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver iterative architecture
- [[Orthogonal Ternary Projection]] -- Per-step OTP re-profiling
- [[Geometric Semantic Encoding]] -- Discriminative triangulation via lexicon
- [[Multi-Scale Lens Architecture]] -- Three-layer HDC architecture
