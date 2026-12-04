---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Negative Learning, Geometric Semantic Encoding]
---

# ARC Epoch System

## How the System Learns Over Time

**Version**: 2.0
**Date**: January 2026
**Purpose**: Detailed explanation of the teaching loop, learning mechanics, memory management, and how the system improves through experience.

---

## 1. The Teaching Loop

### 1.1 Teaching vs Training

This system acquires knowledge through **teaching**, not training:

| Aspect | Training (Traditional AI) | Teaching (ARC) |
|--------|---------------------------|----------------|
| Process | Gradient descent over weights | Structured knowledge acquisition |
| Artifact | Opaque weight matrices | Executable code + symbolic rules |
| Speed | Hours/days | Milliseconds per update |
| Reversibility | Difficult to undo | Clean removal of rules |
| Verification | Statistical validation | Logical regression testing |

Teaching produces **explicit, inspectable knowledge** that can be debugged, modified, and verified.

### 1.2 The Teaching Pipeline

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                          TEACHING PIPELINE                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌─────────┐     ┌────────────┐     ┌─────────┐     ┌──────────────┐      │
│   │  TASK   │────▶│   DELTA    │────▶│  ROUTE  │────▶│  SYNTHESIZE  │      │
│   │ (I/O)   │     │  ENCODE    │     │         │     │              │      │
│   └─────────┘     └────────────┘     └─────────┘     └──────────────┘      │
│                                                              │              │
│                                                              ▼              │
│   ┌─────────────────────────────────────────────────────────────────────┐  │
│   │                         EVALUATE                                    │  │
│   │                      (predicted vs expected)                        │  │
│   └─────────────────────────────────────────────────────────────────────┘  │
│                              │                                              │
│              ┌───────────────┼───────────────┐                             │
│              ▼               ▼               ▼                             │
│        ┌──────────┐   ┌──────────────┐  ┌──────────────┐                   │
│        │ SUCCESS  │   │  NEAR-MISS   │  │   FAILURE    │                   │
│        │  100%    │   │   >75%       │  │    <75%      │                   │
│        └────┬─────┘   └──────┬───────┘  └──────┬───────┘                   │
│             │                │                  │                           │
│             ▼                ▼                  ▼                           │
│     ┌─────────────┐  ┌────────────────┐  ┌─────────────┐                   │
│     │ CRYSTALLIZE │  │ ANALYZE ERROR  │  │ UPDATE      │                   │
│     │ to Lexicon  │  │ attempt repair │  │ CENSORS     │                   │
│     └─────────────┘  └────────────────┘  └─────────────┘                   │
│             │                                   │                           │
│             └───────────────┬───────────────────┘                           │
│                             ▼                                               │
│     ┌─────────────────────────────────────────────────────────────────┐    │
│     │                  UPDATE LEARNING NETWORKS                        │    │
│     │           (Sequence, K-Lines, Story, Censor, etc.)              │    │
│     └─────────────────────────────────────────────────────────────────┘    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

**Implementation**: `src/orchestration/discovery.py`, `scripts/progressive_teacher.py`

---

### 1.3 Cross-Pair Jitter Reliability Check

To prevent "pair-0 overfitting" (solutions that only work on a single training pair), the analysis layer applies **pair-order jitter**:

- Randomly permute training pair order and re-score candidate programs.
- Track consensus metrics across pairs: `min_accuracy`, `avg_accuracy`, and `variance`.
- If a candidate only succeeds on its anchor pair and fails under jitter, it is flagged as a decoy and deprioritized for repair.

This jitter check is a lightweight reliability gate that ensures candidates generalize across all training pairs before crystallization.

**Implementation**: `src/synthesis/naive_synthesizer.py`, `src/synthesis/holographic_search.py`

### 1.3a Constraint Ledger Flow (IMPLEMENTED)

The **Constraint Ledger** (`src/constraints/constraint_ledger.py`) is a critical data structure that accumulates hard constraints during DETECT and flows through every subsequent stage:

```python
@dataclass
class ConstraintLedger:
    # === OTP Elimination State (HARD CONSTRAINTS) ===
    prohibited_banks: Set[int] = field(default_factory=set)
    active_banks: Set[int] = field(default_factory=lambda: set(range(8)))
    eliminated_primitives: Set[str] = field(default_factory=set)

    # === Scale/Lens Routing (HARD ROUTING) ===
    scale_route: Optional[Scale] = None
    lens_route: Optional[Lens] = None

    # === Tier -1 Locked Arguments (MUST HONOR) ===
    locked_args: Dict[str, Any] = field(default_factory=dict)

    # === Focus Window (MANDATORY for shrinking tasks) ===
    focus_bbox: Optional[Tuple[int, int, int, int]] = None
    is_shrinking_task: bool = False

    # === Vetoed Primitives ===
    vetoed_primitives: Set[str] = field(default_factory=set)
```

**Implementation Files**:
- `src/constraints/constraint_ledger.py` — Main ledger class with enforcement methods
- `src/constraints/tier1_inference.py` — Populates `locked_args` from perception

**Constraint Flow Through Pipeline**:
```
DETECT → Build initial ledger from delta encoding and perception
    ↓
INFER → Tier1Inference populates locked_args (motion, color, scale, focus)
    ↓
OTP_FILTER → Add prohibited banks to ledger
    ↓
LEXICON → D4-augmented retrieval, only signatures consistent with ledger
    ↓
ROUTE → BackwardsStacker (if shrinking) or ObjectDispatcher (if multi-object)
    ↓
TIER → Only propose decompositions consistent with ledger
    ↓
HOLO → Only explore primitives not in prohibited families (with DAGCache)
    ↓
REPAIR → Apply ledger constraints to repair synthesis
    ↓
VERIFY → Confirm solution doesn't violate any ledger constraint
    ↓
[If all fail and accuracy < 50%] TRANSDUCTIVE → Last resort, non-crystallizable
```

**Phase 0-4 Synthesis Strategies**:
- `BackwardsStacker`: Triggers on shrinking tasks (Scale=REGIONAL, output < input)
- `ObjectDispatcher`: Triggers on multi-object tasks with 1:1 correspondence
- `DAGCache`: Memoizes primitive executions during HOLO search
- `AugmentedRetrieval`: Queries lexicon with D4 symmetry variants
- `TransductiveFallback`: Last resort, results NEVER crystallize

**Phase 5 Iterative Architecture** (NEW):
- `CompositionalRetriever`: Query fragment library for compositions matching delta
- `FragmentLibrary`: Store and retrieve program fragments as basis vectors
- `FragmentAdapter`: Adapt retrieved fragments to task contexts
- `SuperPrimitiveCensorNetwork`: Program-level negative learning
- `ConvergenceTracker`: Track progress toward mature fragment-based solving

**Critical Requirement**: No stage may generate candidates that violate the ledger. This is not a "preference"—it is a hard gate. Candidates that would use prohibited primitives are not generated in the first place, not scored lower.

---

### 1.4 Task Feeding System (./teach Pipeline)

The `./teach` pipeline uses a staged curriculum over the 400 RE-ARC tasks:

1. The 400 tasks are ordered by rough difficulty.
2. Split into 20 chunks of 20 tasks each (chunk 1 easiest → chunk 20 hardest).
3. Epoch 0 uses chunk 1 (randomized order); epoch 2 uses chunk 2 (randomized order).
4. Solved tasks are removed from future epochs and tracked separately.
5. From epoch 3 onward, chunks are grouped into 4 fixed groups of 5 chunks (100 tasks each), based purely on chunk number:
   - Group 1 = Chunks 1–5
   - Group 2 = Chunks 6–10
   - Group 3 = Chunks 11–15
   - Group 4 = Chunks 16–20
6. Each epoch draws a random set of 20 tasks from the current group, including unsolved tasks from prior chunks.
7. The number of epochs per group is dynamic, based on coverage metrics:
   - Remaining unsolved tasks in the pool
   - Sampling rate from number of epochs run
8. Target coverage is ~2–3 expected passes per unsolved task.
9. If solve rate is ~0 for ~3 consecutive epochs and coverage is reached, advance to the next group.
10. After all 4 groups complete, pool all unsolved tasks and repeat with the same coverage logic.
11. Persist unsolved task records plus partial decompositions for later analysis and system upgrades.

**Implementation**: `teach`, `scripts/progressive_teacher.py`, `scripts/autonomous_teacher.py`

---

## 2. Three Outcome Pathways

### 2.1 Success (100% Accuracy)

When a solution perfectly matches all training pairs:

1. **Crystallize to Lexicon + Super-Primitive Hub**: Store the solution signature, full program, and structural profile; register as a spoke in the SuperPrimitiveLexicon (create a new hub if the delta signature is novel)
2. **Update Positive Networks**:
   - Sequence Network: Strengthen primitive transition edges
   - K-Lines: Record co-occurring primitive clusters
   - Story Network: Note successful narrative template
3. **Update Metrics**: Increment solve count, record timing

```python
# What gets stored on success
{
    "task_id": "abc12345",
    "signature": [...],  # 8192-D HDC vector
    "decomposition": [["primitive1", {}], ["primitive2", {"arg": 1}]],
    "program": [["primitive1", {}], ["primitive2", {"arg": 1}]],
    "mechanism_fingerprint": "fill_region+color_map",
    "super_primitive_hub": "hub_12",
    "accuracy": 1.0,
    "epoch_solved": 5,
    "solve_time_ms": 234
}
```

### 2.2 Near-Miss (>75% Accuracy)

The transformation is *almost* correct—a valuable learning signal. Near-misses represent **gradient information** in the holographic answer space: we are close, and the residual tells us which direction to move.

#### The Residual Delta Approach

The theoretical foundation: if a program achieves 90% accuracy, it has performed 90% of the transformation correctly. The remaining 10% is the **residual delta**—a smaller transformation that can often be solved with a single primitive.

```
Residual Delta Computation:
1. Execute candidate program: candidate_output = execute(program, input)
2. Compute residual: residual = expected_output - candidate_output
3. Encode residual as mini-delta
4. Single-primitive synthesis on residual
5. If repair found: final_program = program + [repair_primitive]
```

This is fundamentally different from "trying more candidates." We preserve the work that succeeded and surgically add what's missing.

#### Near-Miss Repair Pipeline

1. **Analyze the Gap**: Compare predicted vs expected output
2. **Categorize Error Type**:
   - Wrong parameter (e.g., color off by 1)
   - Wrong variant (e.g., rot90 instead of rot180)
   - Missing step (e.g., needs final recolor)
   - Wrong selector (e.g., smallest instead of largest)
3. **OTP Hard Gating First**: Eliminate repair candidates whose primitive family shows zero in OTP banks. This is not optional—the holographic theory requires it.
4. **Attempt Repair** (priority order):
   - **Residual synthesis**: Build repair pairs (`candidate_output → expected_output`) and attempt single-step or 2-step repair synthesis
   - **Macro expansion tuning**: For generated primitives, expand into internal steps and tune step-level args
   - **Param/semantic sweep**: Classic adjustments (direction, background, color swaps)
5. **Store Near-Miss**: Even if repair fails, record with residual signature for future analysis

```
Near-miss analysis for task xyz789:
  Accuracy: 87%
  Error type: WRONG_PARAMETER
  Candidate program: [recolor, {old_color: 5, new_color: 2}]
  Residual delta: 13% of pixels need color=3 instead of color=2
  OTP banks for residual: [4] active (COLOR family)
  Repair candidates: [recolor] (only COLOR primitives pass OTP gating)
  Residual synthesis: recolor(old_color=2, new_color=3)
  Result: SUCCESS (accuracy → 100%)
  Final program: [recolor(5→2), recolor(2→3)]  # Can be simplified
```

#### Critical: OTP Gating is Mandatory for Repair

The theory requires that OTP bank zeros are **hard constraints**, not soft scores. This applies equally to repair:

- If the residual delta shows zero activity in the MOVEMENT bank, do not try movement repairs
- If the residual shows zero in SCALING, do not try scale repairs
- Repair synthesis should only explore families consistent with the residual's OTP profile

Failure mode to avoid: Treating OTP as a "preference" and exploring all families anyway. This defeats the multiplicative narrowing that makes repair tractable.

**Implementation**: `src/learning/near_miss_analyzer.py` (~3,700 lines)

### 2.3 Failure (<75% Accuracy)

The approach didn't work:

1. **Update Censor Network**: Record context-primitive pair to suppress
2. **Categorize Failure**:
   - Wrong family (e.g., tried COLOR when MOVEMENT needed)
   - Structural mismatch (e.g., grid size incompatible)
   - Timeout (search exhausted without solution)
3. **Log for Analysis**: Store failure pattern for future pattern detection

---

## 3. The Learning Networks

### 3.1 Network Tiers

Learning networks are organized into tiers by response time and abstraction level:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                      LEARNING NETWORK TIERS                                 │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Tier A: REACTIVE          O(1) response time                              │
│          └── Censor Network (what NOT to try)                              │
│                                                                             │
│  Tier B: SEQUENTIAL        Within-decomposition patterns                   │
│          └── Sequence Network (primitive transitions)                      │
│                                                                             │
│  Tier C: STRUCTURAL        Cross-task patterns                             │
│          ├── K-Lines (primitive co-occurrence clusters)                    │
│          ├── Task Lexicon (structural signatures + programs)               │
│          └── Super-Primitive Lexicon (hub/spoke solved tasks)              │
│                                                                             │
│  Tier D: ORCHESTRATION     Meta-level coordination                         │
│          ├── Story Network (narrative templates)                           │
│          └── Society of Mind (agent voting)                                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 3.2 Censor Network (Tier A)

**Purpose**: Learn what NOT to try in specific contexts.

**Data Structure**:
```python
CensorEntry:
    key: (context_hash, primitive_name)
    strength: float  # 0.0 to 1.0
    evidence_count: int
    last_updated: timestamp
```

**Learning Rule**:
- 3 failures in same context → censor activates (strength 0.5)
- 5 failures → generalization triggers (abstract censor created)
- Decay: 0.99 per epoch (censors fade without reinforcement)

**Query**: O(1) dictionary lookup returns suppression weights for candidates.

**Implementation**: `src/learning/censor_network.py`

### 3.3 Sequence Network (Tier B)

**Purpose**: Learn likely primitive transitions within decompositions.

**Data Structure**: Weighted directed graph where:
- Nodes = primitives
- Edges = transition probabilities
- Edge weight = frequency × success_rate

**Example**:
```
objects → argmax(size): weight 0.85
gravity → flood_fill: weight 0.12
recolor → recolor: weight 0.02 (self-loop rare)
```

**Implementation**: `src/patterns/sequence_network.py`

### 3.4 K-Lines (Tier C)

**Purpose**: Remember clusters of primitives that frequently co-occur.

Named after Marvin Minsky's concept: a "K-line" is a memory trace that, when activated, brings back a whole constellation of related concepts.

**Example K-Lines**:
```
K-Line "gravity_pattern":
    primitives: [objects, gravity, flood_fill]
    trigger: scale=REGIONAL, movement_detected=true
    success_rate: 0.78

K-Line "symmetry_completion":
    primitives: [detect_symmetry, symmetric_fill, recolor]
    trigger: partial_symmetry_detected=true
    success_rate: 0.82
```

**Implementation**: `src/learning/kline_store.py`

### 3.5 Story Network (Tier D)

**Purpose**: Maintain narrative templates that map perception to transformation.

**Structure**:
```python
StoryTemplate:
    name: str
    phases: [PERCEIVE, IDENTIFY, TRANSFORM, VERIFY]
    trigger_features: dict  # perceptual conditions
    plot: list[StoryStep]   # abstract actions
    variations: list        # concrete implementations
    anti_patterns: list     # for Censor Network
    success_count: int
    failure_count: int
```

**Built-in Stories**:
1. **Containment Fill**: Fill interior of contained regions
2. **Symmetry Completion**: Complete partial symmetry
3. **Gravity Drop**: Objects fall to boundary
4. **Color Mapping**: Systematic color replacement
5. **Pattern Tiling**: Replicate detected pattern

**Implementation**: `src/learning/story_network.py`

### 3.6 Society of Mind (Tier D)

**Purpose**: Multi-agent voting for solution consensus.

**Agents**:
- SegmentationAgent: Object detection
- ContainmentAgent: Nested region detection
- SymmetryAgent: Symmetry detection
- NoiseAgent: Noise/artifact detection
- RelationalAgent: Spatial relationships

**Consensus**: Kuramoto-style synchronization where agents vote on candidate solutions.

**Implementation**: `src/learning/agencies.py`

### 3.7 Insight-to-Generation Bridge (2026-01)

**Purpose**: Convert rich analysis outputs into executable programs efficiently.

This bridge accelerates synthesis by deriving constraints, patterns, and arguments directly from perceptual analysis—reducing brute-force search.

#### Fast-Path Synthesis Modules

| Module | Purpose | Implementation |
|--------|---------|----------------|
| **Effect Signatures** | Rank primitives by delta reduction potential | `src/synthesis/effect_signatures.py` |
| **Invariant Constraints** | Derive and enforce invariants for early pruning | `src/synthesis/invariant_constraint.py` |
| **Role Binding** | Map objects to MOBILE/ANCHOR/OBSTACLE roles | `src/primitives/roles.py` (RoleBinder) |
| **Delta Factorization** | Split complex deltas into independent components | `src/synthesis/delta_factorizer.py` |
| **Lexicon Retargeting** | Transfer programs via color/role mapping | `src/synthesis/lexicon_retargeter.py` |
| **Inverse Primitives** | Bidirectional search with inverse operations | `src/synthesis/inverse_primitives.py` |
| **Combinator Scaffolding** | Detect repetition/symmetry for combinator templates | `src/synthesis/combinator_scaffolder.py` |
| **Analogy Transfer** | Transfer programs between analogous tasks | `src/synthesis/analogy_transfer.py` |

#### New Primitives (2026-01)

17 new atomic primitives added to expand synthesis capabilities:

| Category | Primitives |
|----------|------------|
| **Perception** | `match_objects`, `order_objects`, `nearest_object`, `object_centroid`, `infer_color_map`, `offset_between`, `object_adjacency`, `extract_symmetry_axis` |
| **Metric-Space** | `distance_transform`, `voronoi_fill`, `shortest_path` |
| **Morphology** | `fill_holes`, `dilate`, `erode`, `convex_hull`, `skeletonize` |
| **Alignment** | `align` (translation search for max overlap) |

**Implementation**: `src/transformation/primitives.py`, `src/synthesis/arg_generation.py`

#### Synthesis Priority Order

```
1. Lexicon Reference (structural template lookup + super-primitive hubs)
2. Lexicon Retargeting (program transfer with color/role mapping)
3. Combinator Scaffolding (pattern-based templates)
4. HDC Execution Bridge (delta-guided primitive selection)
5. Tier Decomposition Search (systematic exploration)
6. Bidirectional Search (meet-in-the-middle for reversible tasks)
```

**Integration**: `src/synthesis/tier_synthesizer.py` (lines 2130-2190)

### 3.8 Super-Primitive Lexicon & Lexicon Reference System (2026-01)

**Purpose**: Promote solved tasks to reusable multi-step "super primitives" and use lexicon lookup as the first line of attack for compound tasks.

**Hub/Spoke Structure**:
- **Hub** = canonical delta signature + bank activation profile (represents a transformation family)
- **Spoke** = task_id + full program + delta signature (specific solved variant)
- New solves attach to an existing hub if cosine similarity ≥ 0.7; otherwise a new hub is created.

**Reference Path (Lexicon-First)**:
1. Encode query structure (`encode_query_structure`) to capture transformation type.
2. Retrieve top-k decomposition templates (`get_decomposition_templates`) from the Task Lexicon.
3. Execute/retarget templates directly; treat each template as a super-primitive macro.
4. Successful matches register as new spokes and are cached for future tasks.

**Why this matters for compound tasks**:
- Complex tasks can be decomposed into sequences of previously solved programs.
- Super-primitive macros reduce search depth and allow tier/holographic synthesis to compose higher-level plans.

**Persistence**: `data/super_primitive_lexicon.json` (loaded at startup, saved each epoch).

**Implementation**: `src/lexicon/task_lexicon.py` (SuperPrimitiveLexicon + structural profiles), `run_discovery.py` / `src/orchestration/smart_router.py` (registration + routing), `src/solver/canonical_pipeline.py` (LEXICON stage).

---

## 4. Two-Tiered Decay System

### 4.1 Why Decay Matters

Without decay, the system would:
- Accumulate stale knowledge indefinitely
- Give equal weight to ancient patterns and recent discoveries
- Never forget failed approaches that might work later

### 4.2 The Two Tiers

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                      TWO-TIERED DECAY SYSTEM                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Strength                                                                   │
│     1.0 ─┐                                                                  │
│          │ ╲                                                                │
│     0.8 ─┤   ╲ Tier 1: Exponential (0.97^n)                                │
│          │     ╲                                                            │
│     0.6 ─┤       ╲                                                          │
│          │         ╲                                                        │
│     0.4 ─┤───────────╲─────────────────────────── Hard Floor                │
│          │             ╲                                                    │
│     0.2 ─┤               ╲ Tier 2: Linear (-0.001×n)                       │
│          │                 ╲                                                │
│     0.0 ─┴──────────────────────────────────────────────────────           │
│          0    10    20    30    40    50    60    70    80   Epochs        │
│                                                                             │
│  Tier 1: Exponential decay (multiplier 0.97) until floor 0.8               │
│  Tier 2: Linear decay (-0.001 per 10 epochs) with hard floor 0.4           │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.3 The Hard Floor at 0.4

The hard floor ensures that **rare-but-valid patterns are never completely forgotten**:

- A pattern that worked once maintains minimum weight indefinitely
- Available for retrieval if similar situations arise
- Prevents catastrophic forgetting of edge cases

---

## 5. The Dreaming System

### 5.1 Purpose

"Dreaming" is offline consolidation that happens between active teaching:

1. **Perturbation**: Generate variations of solved tasks
2. **Synthesis Rehearsal**: Practice on generated variations
3. **Skill Consolidation**: Strengthen robust patterns, weaken fragile ones
4. **Gap Detection**: Identify missing vocabulary

### 5.2 Dreaming Schedule

```
After every 10 epochs:
  1. Select 20 recently solved tasks
  2. Generate 3-5 perturbations each
  3. Attempt to solve perturbations
  4. Update networks based on results
```

### 5.3 Perturbation Types

| Type | Description |
|------|-------------|
| Color permutation | Swap colors while preserving structure |
| Scale variation | Resize grids while preserving transformation |
| Noise injection | Add random pixels to test robustness |
| Rotation/reflection | Apply orientation changes |

**Implementation**: `src/learning/dreaming.py`

---

## 6. Epoch Boundaries and Triggers

### 6.1 What Constitutes an Epoch

An epoch is a complete pass through the task curriculum:

```python
Epoch:
    tasks_attempted: int
    tasks_solved: int
    near_misses: int
    failures: int
    new_primitives_generated: int
    duration_seconds: float
```

### 6.2 Epoch Transitions

```
Epoch N completes when:
  - All tasks in current phase attempted, OR
  - Time limit reached (configurable), OR
  - Manual interrupt

Between epochs:
  1. Save all network states to disk
  2. Run decay on all weights
  3. Optionally trigger dreaming
  4. Update curriculum (which tasks to try next)
```

### 6.3 Curriculum Progression

The system uses **curriculum learning**—starting with easier tasks and progressing to harder ones:

| Phase | Tasks | Focus |
|-------|-------|-------|
| 1 | Bootstrap 16 | Simple single-primitive solutions |
| 2 | 50-100 | Two-primitive compositions |
| 3 | 100-200 | Multi-step with conditionals |
| 4 | 200-400 | Full complexity |

---

## 7. Regression Testing

### 7.1 The Verification Gauntlet

Every new piece of knowledge must pass the gauntlet:

```bash
./teach verify --mode=gauntlet --scope=all
```

This runs all previously solved tasks against the current system state. If any task that was previously solvable becomes unsolvable, the change is rejected.

### 7.2 Knowledge Monotonicity

The strict requirement ensures that system capability is **monotonically increasing**:

- New knowledge can only be accepted if it doesn't break existing solutions
- Prefer rejecting a potentially useful idea over corrupting the knowledge base
- Enables confident reasoning about system capabilities

---

## 8. System Maturity States

### 8.1 Ground Zero (Epoch 0)

- Lexicon size: < 16 tasks
- UDLA networks: Zero weights
- Censor network: Empty
- Capability: Essentially brute-force search

### 8.2 Bootstrap Complete (Epochs 1-2)

- Lexicon size: 16-30 tasks
- First K-lines forming
- Super-primitive hubs and lexicon templates starting to cluster
- Near-miss analysis begins to provide value

### 8.3 Adolescent System (Epochs 3-4)

- Lexicon size: 30-100 tasks
- Censor network actively pruning search
- Story templates providing useful guidance
- Sequence network biasing toward successful patterns

### 8.4 Mature System (Epoch 5+)

- Lexicon size: 100+ tasks
- Deep pruning (>90% invalid paths eliminated)
- Stable UDLA weights
- Compositional speed: Solutions found by retrieval and adaptation, not search

### 8.5 Phase 5 Convergence Phases (NEW)

The Phase 5 Iterative Architecture tracks a separate convergence trajectory based on fragment-based solving:

| Phase | Retrieval Solve Rate | Characteristics |
|-------|---------------------|-----------------|
| **Early** | < 30% | Building library, mostly primitive search |
| **Middle** | 30-60% | Library has coverage, mixed approaches |
| **Mature** | > 60% | Most tasks solved via retrieval |

**Convergence Metrics**:
```
Fragment Library Status:
  Total fragments:              450
  Unique source tasks:          75
  Banks covered:                8/8 (100%)

Retrieval Performance:
  Single-fragment solves:       45%
  Multi-fragment compositions:  15%
  Primitive fallback rate:      40%

Trend Analysis:
  Retrieval rate:              ↑ increasing (+5% over 10 epochs)
  Library growth:              ↓ slowing (approaching coverage)
  Censor triggers:             ↓ decreasing (fewer false matches)
```

**Implementation**: `src/metrics/convergence_tracker.py`

---

## 9. Alignment Metrics for Theory Validation

### 9.1 Why Metrics Matter

The gap between theory and implementation is where systems fail. These metrics provide evidence that the holographic theory is actually being enforced, not just described in documentation:

### 9.2 Key Metrics

| Metric | Target | What It Measures | Failure Mode |
|--------|--------|------------------|--------------|
| **Elimination Efficacy** | >40% families pruned | OTP zeros removing primitive families | <20% = OTP used as soft scoring |
| **Constraint Consistency** | >80% survive intersection | Cross-pair constraint agreement | Many failures = noisy encoding |
| **Arg Inference Coverage** | >30% of tasks | Motion/color/scale detection | <10% = perception not extracting features |
| **Residual Repair Rate** | >30% of near-misses | Single-step residual synthesis success | <10% = repair re-searching not targeting |
| **Replay Verification** | 100% | Stored solutions work with fresh executor | Any failure = crystallization breach |
| **Stage Contribution** | Early stages high | DETECT/LEXICON solutions vs TIER/HOLO | Most from late stages = constraints not narrowing |

### 9.3 Per-Epoch Health Dashboard

Each epoch should report:
```
Epoch 5 Health Report:
  Tasks attempted:           40
  Solutions found:           12 (30%)

  Constraint Enforcement:
    OTP elimination efficacy: 47% (families pruned on average)
    Cross-pair intersection:  89% constraints consistent
    Arg inference coverage:   35% (14/40 tasks had inferred args)

  Stage Contributions:
    DETECT (RED ALERT):       3 solutions (25%)
    LEXICON:                  4 solutions (33%)
    TIER:                     3 solutions (25%)
    HOLO:                     1 solution  (8%)
    REPAIR:                   1 solution  (8%)

  Near-Miss Analysis:
    Near-misses captured:     8
    Residual repairs:         3 (37.5%)
    OTP gating applied:       8/8 (100%)

  Crystallization Integrity:
    Solutions stored:         12
    Replay verified:          12 (100%)
    Normalization passed:     12 (100%)
```

This dashboard format makes it immediately visible whether the theory is being enforced.

---

## 10. Implementation Files

| Component | File | Purpose |
|-----------|------|---------|
| Discovery | `src/orchestration/discovery.py` | Solution crystallization |
| Teaching | `scripts/progressive_teacher.py` | Main teaching loop |
| Censor | `src/learning/censor_network.py` | Negative learning |
| Story | `src/learning/story_network.py` | Narrative templates |
| K-Lines | `src/learning/kline_store.py` | Pattern memory |
| Task Lexicon | `src/lexicon/task_lexicon.py` | Structural signatures + template retrieval |
| Super-Primitive Lexicon | `src/lexicon/task_lexicon.py` | Hub/spoke storage of solved tasks as super primitives |
| Sequence | `src/patterns/sequence_network.py` | Transition learning |
| Near-Miss | `src/learning/near_miss_analyzer.py` | Failure analysis |
| Dreaming | `src/learning/dreaming.py` | Offline consolidation |
| Agencies | `src/learning/agencies.py` | Society of Mind |
| **Program Signature** | `src/encoding/program_signature.py` | **Phase 5**: Program HDC encoding |
| **Fragment Extractor** | `src/learning/fragment_extractor.py` | **Phase 5**: Fragment decomposition |
| **Fragment Library** | `src/lexicon/fragment_library.py` | **Phase 5**: Fragment storage/retrieval |
| **Delta Decomposer** | `src/encoding/delta_decomposer.py` | **Phase 5**: Bank-based delta decomposition |
| **Compositional Retriever** | `src/synthesis/compositional_retriever.py` | **Phase 5**: Fragment composition |
| **Fragment Adapter** | `src/synthesis/fragment_adapter.py` | **Phase 5**: Fragment adaptation |
| **Super-Primitive Censor** | `src/learning/super_primitive_censor.py` | **Phase 5**: Composition-level censoring |
| **Convergence Tracker** | `src/metrics/convergence_tracker.py` | **Phase 5**: Maturity tracking |

---

*Document 04 of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Phase 5 (Iterative Architecture) convergence tracking added*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver teaching loop
- [[Negative Learning]] -- Anti-Hebbian censor networks and learning
- [[Geometric Semantic Encoding]] -- Lexicon crystallization and learning
