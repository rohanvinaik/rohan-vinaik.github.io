---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Informational Zero, Negative Learning]
---

# ARC-AGI Solver: Core Theory

**Version**: 6.0
**Last Updated**: December 29, 2025
**Status**: Theoretical Foundation + Implementation Insights

---

## 1. The Fundamental Insight: Holographic Constraint Collapse

### The Core Reframing

Most solvers treat training pairs as separate puzzles to be solved sequentially. This is wrong.

**The Insight**: Training pairs are not separate. They are different 2D projections of the same high-dimensional Rule. The solver's job is not to "search for a program"—it is to **align the lenses until the interference pattern spikes into a clear signal**.

### The Mechanism

| Component | Role |
|-----------|------|
| **HDC as the Blur** | Hyperdimensional Computing "stacks" training pairs on top of each other |
| **Variance as Noise** | Features that change between pairs blur out when stacked |
| **RED ALERT as Signal** | Features that align perfectly amplify through constructive interference |
| **The Solver** | Aligns lenses until interference spikes—then reads the answer |

This is **Holographic Constraint Collapse**: each training pair constrains the solution space, and where all constraints intersect, the solution crystallizes.

```
Training Pair A  ──┐
Training Pair B  ──┼──► HDC Stack ──► Constructive Interference ──► Solution
Training Pair C  ──┘                  (RED ALERT)
```

### The Implication: Deduce, Don't Search

The synthesizer should **deduce** more and **search** less. Each constraint narrows the space. Enough constraints collapse it to a single point. The goal is to extract maximum information from cross-pair agreement before resorting to enumeration.

---

## 2. The Three Pillars

### Pillar 1: Hyperdimensional Computing (HDC)

High-dimensional sparse vectors enable:
- **Primitive encoding**: Each transformation has a unique 8192-dim vector
- **Delta encoding**: Input→Output change encoded as vector difference
- **Similarity as compass**: cosine(delta, primitive) guides search
- **Stacking**: Bundle operation superimposes training pairs, amplifying consistent features

```python
# The scoring insight
delta = encode(input, output)
for prim in primitives:
    score = cosine_similarity(delta, prim.vector)  # Higher = more likely
```

**Key insight**: Similarity is a compass, not an oracle. Converging similarity trajectories (0.89 → 0.94 → 0.96) indicate correct structure.

### Pillar 2: The Lexicon (Crystallized Experience)

Task signatures enable transfer learning:
- Each solved task produces an HDC signature
- Similar signatures suggest similar solutions
- RE-ARC provides 400+ crystallized decompositions

**Matching hierarchy**:
1. Exact match → Execute directly
2. High similarity → Adapt parameters
3. Moderate similarity → Use as starting point
4. Low similarity → Fall back to search

### Pillar 3: Multi-Scale Lens System

Transformations operate at different scales and through different perceptual lenses:

| Scale | Description |
|-------|-------------|
| PIXEL | Individual cell values |
| LOCAL | Small patterns (2×2, lines) |
| REGIONAL | Coherent shapes/objects |
| GLOBAL | Grid-level structure, symmetries |

| Lens | Description |
|------|-------------|
| COLOR | Palette, mapping, distribution |
| SHAPE | Geometry, boundaries |
| TOPOLOGY | Connectivity, containment |
| GESTALT | Figure-ground, symmetry, closure |

**Partition assignment**: Each primitive belongs to a (Scale, Lens) partition. Routing scores favor primitives in high-discrimination partitions.

---

## 3. The Solution Pipeline

```
INPUT TASK
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│ 1. RED ALERT CHECK                                      │
│    - Geometry preservation (same transform all pairs)   │
│    - Topology preservation (graph isomorphism)          │
│    - PIR structural patterns                            │
│    YES → EARLY EXIT with locked primitive set           │
└─────────────────────────────────────────────────────────┘
    │ NO
    ▼
┌─────────────────────────────────────────────────────────┐
│ 2. ENCODE                                               │
│    - Delta encoding at multiple scales                  │
│    - Lens-specific delta channels                       │
│    - Compute variance weights for suppression           │
│    - Infer physics constraints from PIR                 │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│ 3. SCORE PRIMITIVES                                     │
│    - Partition weight × HDC similarity                  │
│    - Variance-based suppression (Golden Delta)          │
│    - Cross-pair boost (RED ALERT signals)               │
│    - PIR-conditional adjustments                        │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│ 4. GRADIENT-GUIDED SEARCH                               │
│    - Delta factorization for multi-step discovery       │
│    - Error magnitude as distance metric                 │
│    - Prune branches where error increases               │
│    - Constraint narrowing after each step               │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│ 5. VALIDATE                                             │
│    Program MUST work on ALL training pairs              │
│    Cross-pair outlier detection for edge cases          │
│    Feed failures to Censor Network                      │
└─────────────────────────────────────────────────────────┘
    │
    ▼
OUTPUT: Discovered Program
```

---

## 4. Core Knowledge Priors

Grounded in developmental psychology (Spelke & Kinzler, 2007), these priors bias the system toward physically-plausible transformations:

| Prior | Age (months) | Weight | Description |
|-------|--------------|--------|-------------|
| COHESION | 0-2 | 0.25 | Objects stay whole |
| CONTINUITY | 0-2 | 0.20 | No teleportation |
| SOLIDITY | 3-4 | 0.18 | No passing through |
| GRAVITY | 5-6 | 0.12 | Unsupported falls |
| PERSISTENCE | 3.5 | 0.20 | Objects don't vanish |
| CONTACT | 5 | 0.12 | Interaction requires touch |
| CONTAINMENT | 4 | 0.15 | Inside stays inside |
| OCCLUSION | 5.5 | 0.10 | Can hide but not destroy |

---

## 5. Learning Networks

### SequenceNetwork
- Learns P(next_primitive | current)
- Two-tiered decay: fast adaptation (3% to 0.8 floor), slow crystallization (0.1% to 0.4 floor)
- Never fully forgets—crystallized knowledge preserved

### ComplexityModel
- Predicts solution depth from grid profile
- Uses: grid size, object count, color complexity, symmetry
- Outputs: predicted length, search range, confidence

### K-Lines
- Store successful pattern fragments, context-tagged (Scale × Lens)
- Contextual retrieval boosts patterns that worked in similar contexts

### CensorNetwork
- Learns suppressions from failures
- When gradient-guided search prunes a branch, log the (prev_prim, failed_prim) pair
- Frequent failures → global suppression of that sequence

#### Tiered Learning Networks

**Tier A: Reactive (O(1) Response)**

| File | Purpose | Data File |
|------|---------|-----------|
| `src/learning/censor_network.py` | Negative learning - what NOT to do | `data/censor_network.json` |
| `src/learning/dreaming.py` | Error→Fix antibodies | `data/fix_registry.json` |

**Tier B: Sequential (Within-Decomposition)**

| File | Purpose | Data File |
|------|---------|-----------|
| `src/patterns/scale_aware_sequence.py` | Transition probabilities | `data/sequence_network.json` |
| `src/learning/cross_scale_sequence.py` | Scale×Lens traversal patterns | `data/cross_scale_sequence.json` |
| `src/patterns/color_transition_network.py` | Color swap Hebbian weights | `data/color_network.json` |

**Tier C: Structural (Cross-Decomposition Memory)**

| File | Purpose | Data File |
|------|---------|-----------|
| `src/patterns/klines.py` | Co-occurrence patterns | `data/klines.json` |
| `src/lexicon/hub_spoke_lexicon.py` | Hub-Spoke storage with automatic promotion | N/A |
| `src/learning/primitive_stats.py` | Scale×Lens primitive stats | `data/primitive_stats.json` |

**Tier D: Orchestration (Meta-Coordination)**

| File | Purpose | Data File |
|------|---------|-----------|
| `src/learning/story_network.py` | Narrative intelligence | `data/story_network.json` |
| `src/learning/agencies.py` | Society of Mind agency architecture | `data/agency_weights.json` |
| `src/patterns/compass.py` | Trajectory-based routing | N/A |


---

## 6. Key Algorithmic Insights

### 6.1 Cross-Pair Validation is Paramount
```python
# WRONG: Validate on single pair
if works_on(program, pair[0]):
    return program  # Could be coincidence!

# RIGHT: Validate on ALL pairs
if all(works_on(program, pair) for pair in training_pairs):
    return program  # Cross-pair consistency = signal
```

### 6.2 Shape Mismatch is Signal, Not Error
When input/output shapes differ, that's the task definition. Boost: scale, crop, tile, pad.

### 6.3 Variance-Weighted Features
Features constant across pairs are more important than varying features:
```python
weight = 1.0 / (1.0 + 5.0 * std_across_pairs)
```

### 6.4 Semantic Color Roles
Colors should be mapped by role, not literal value:
```python
roles = {
    "background": most_common_color,
    "primary_fg": second_most_common,
    "output_new": new_colors_in_output
}
```

---

## 7. Advanced Constraint Extraction

### 7.1 The Golden Delta (Variance-Based Suppression)

Variance weights should be used for **active suppression**, not just boosting. If a feature varies wildly across pairs, any primitive relying on that feature is mathematically guaranteed to be wrong.

```python
def compute_primitive_scores_with_suppression(delta, variance_weights):
    suppression_map = {}
    
    # High color variance → suppress color-specific operations
    if variance_weights.get('color_delta', 1.0) < 0.3:
        for p in ["replace", "switch", "recolor"]:
            suppression_map[p] = 0.1  # Heavy penalty
    
    # High object count variance → suppress fixed-count operations  
    if variance_weights.get('object_count', 1.0) < 0.3:
        for p in ["split", "grid_extract"]:
            suppression_map[p] = 0.1
    
    # High position variance → suppress position-dependent operations
    if variance_weights.get('position_delta', 1.0) < 0.3:
        for p in ["move_to_corner", "align_to_edge"]:
            suppression_map[p] = 0.1
    
    for prim_name, base_score in scores.items():
        if prim_name in suppression_map:
            scores[prim_name] *= suppression_map[prim_name]
    
    return scores
```

**Insight**: The holographic stack naturally blurs high-variance features. Suppression makes this explicit in scoring.

### 7.2 Topology Preservation RED ALERT

If the input adjacency graph is isomorphic to the output adjacency graph across ALL pairs, the task is strictly a rigid-body or property-mapping task. Lock search to 4-5 primitives and banish all creation/destruction operations.

```python
def check_topology_preservation(training_pairs):
    """RED ALERT: Check if object adjacency graph is invariant."""
    
    for inp, out in training_pairs:
        pir_in, pir_out = build_pir(inp), build_pir(out)
        
        # Different object counts → topology not preserved
        if len(pir_in.objects) != len(pir_out.objects):
            return None, {}
        
        # Build adjacency graphs (nodes=objects, edges=touching)
        G_in = build_adjacency_graph(pir_in)
        G_out = build_adjacency_graph(pir_out)
        
        # Check isomorphism (ignoring color/position attributes)
        if not nx.is_isomorphic(G_in, G_out):
            return None, {}
    
    # All pairs preserve topology!
    logger.info("RED ALERT: Topology Preserved (Graph Isomorphism)")
    
    boosts = {"recolor": 0.9, "move": 0.9, "rotate": 0.8, "shift": 0.8, "map_color": 0.9}
    suppressions = {"create": 0.1, "delete": 0.1, "split": 0.1, "merge": 0.1}
    
    return "topology_invariant", {"boosts": boosts, "suppressions": suppressions}
```

**Impact**: When topology is preserved, you've eliminated 80% of the primitive space with a single O(N) check.

### 7.3 Gradient-Guided Search (Residual Descent)

Use the magnitude of the delta vector as a "distance to solution" metric. If error increases after applying a primitive, prune that branch immediately.

```python
def search_with_gradient(current_grid, target_grid, program_so_far, 
                         prev_error=None):
    """Gradient-guided search with pruning."""
    
    delta = encode_transformation(current_grid, target_grid)
    current_error = np.linalg.norm(delta.unified_delta)
    
    # GRADIENT CHECK: Did we get closer?
    if prev_error is not None:
        # Allow slight increases (1.1x) for non-monotonic paths
        if current_error > prev_error * 1.1:
            # Log to Censor Network for future suppression
            if len(program_so_far) >= 2:
                log_bad_transition(program_so_far[-2], program_so_far[-1])
            return None  # PRUNE: Moving away from target
    
    # Perfect match?
    if current_error < 0.01:
        return program_so_far
    
    # Continue search with updated error
    for next_prim in ranked_candidates:
        result_grid = apply(current_grid, next_prim)
        solution = search_with_gradient(
            result_grid, target_grid, 
            program_so_far + [next_prim],
            prev_error=current_error
        )
        if solution:
            return solution
    
    return None
```

**Why this works**: The delta magnitude is a continuous measure of "how far from the solution." Monotonically decreasing error indicates we're on the right path. Increasing error means we took a wrong turn—prune immediately.

---

## 8. Advanced HDC Techniques

### 8.1 Delta Factorization

When a delta doesn't match any single primitive, **factor it** into components.

**Insight**: If `delta ≈ prim_A.vector + prim_B.vector`, the task is likely `A then B`.

```python
def factorize_delta(delta, primitives, max_depth=3):
    # Try single primitives
    best = max(primitives, key=lambda p: cosine(delta, p.vector))
    if cosine(delta, best.vector) > 0.9:
        return [best]
    
    # Try pairs: delta ≈ A + B
    residual = delta - best.vector
    second = max(primitives, key=lambda p: cosine(residual, p.vector))
    
    if cosine(delta, best.vector + second.vector) > 0.85:
        return [best, second]
    
    # Continue for depth > 2...
    return None
```

### 8.2 Lens-Specific Delta Channels

Compute separate delta channels for each lens. Route to the lens with highest signal.

```python
def route_by_lens_discrimination(input_grid, output_grid):
    channels = {
        'color': encode_color_only(input_grid, output_grid),
        'shape': encode_shape_only(input_grid, output_grid),
        'topology': encode_topology_only(input_grid, output_grid),
        'gestalt': encode_gestalt_only(input_grid, output_grid)
    }
    
    lens_scores = {k: np.linalg.norm(v) for k, v in channels.items()}
    primary = max(lens_scores, key=lens_scores.get)
    
    return primary, lens_scores[primary] / sum(lens_scores.values())
```

**Insight**: A pure color swap has high `delta_color` but zero `delta_shape`. This instantly tells you which primitive family to search.

### 8.3 Inverse Primitive Matching

Match deltas against both forward and inverse primitive vectors. If `delta ≈ inverse(UPSCALE_2X)`, the task is `DOWNSCALE_2X`.

### 8.4 Parameter Inference via Unbinding

Use HDC unbinding to infer parameters in O(1) instead of O(n²) search.

```python
def infer_color_replacement(delta):
    old_color = nearest(unbind(delta, ROLE_OLD), color_basis)
    new_color = nearest(unbind(delta, ROLE_NEW), color_basis)
    return {'old_color': old_color, 'new_color': new_color}
```

### 8.5 Hierarchical Delta Decomposition

Compute deltas at each scale. If all regional deltas are similar, the task is "apply same transform to each object."

```python
def detect_foreach_pattern(training_pairs):
    for inp, out in training_pairs:
        regional_deltas = [encode(obj_in, obj_out) 
                          for obj_in, obj_out in object_pairs(inp, out)]
        
        consensus = bundle(regional_deltas)
        variance = np.var([cosine(d, consensus) for d in regional_deltas])
        
        if variance < 0.05:
            return {'pattern': 'foreach_object', 'transform': consensus}
    
    return None
```

---

## 9. Cross-Pair Analysis

### 9.1 Consensus with Outlier Detection

```python
def analyze_consistency(training_pairs):
    deltas = [encode(inp, out) for inp, out in training_pairs]
    consensus = bundle(deltas)
    scores = [cosine(d, consensus) for d in deltas]
    
    if min(scores) < 0.7 and np.mean(scores) > 0.85:
        # One outlier—solve majority, then adapt
        return 'solve_majority_then_adapt', np.argmin(scores)
    
    if np.mean(scores) > 0.95:
        # Very high consistency—strong RED ALERT
        return 'high_confidence', None
    
    return 'normal', None
```

### 9.2 Symmetry-Aware Encoding

Detect if task creates or destroys symmetry. Symmetry creation → route to symmetry-completion primitives.

---

## 10. Perceptual Conditioning

### 10.1 PIR-Conditional Scoring

```python
def score_with_pir(prim, delta, pir):
    base = cosine(delta, prim.vector)
    
    if pir.has_containment and prim.name in FILL_PRIMITIVES:
        base *= 1.5
    if pir.object_count > 1 and prim.name in FOREACH_PRIMITIVES:
        base *= 1.3
    if pir.noise_ratio > 0.1 and prim.name in DENOISE_PRIMITIVES:
        base *= 1.5
    
    return base
```

### 10.2 Negative Space Encoding

Encode both figure and ground. Many tasks operate on background—filling holes, connecting regions.

---

## 11. Program Templates

Common structural patterns that transcend specific primitives:

| Template | Structure | Trigger |
|----------|-----------|---------|
| foreach_apply | segment → transform_each → reconstruct | Multiple similar objects |
| symmetry_complete | detect_axis → find_missing → mirror | Partial symmetry detected |
| filter_transform | filter_by_X → transform → merge | Heterogeneous objects |
| propagate_pattern | detect_seed → infer_rule → apply | Periodicity detected |

Match delta against template signatures, then instantiate with specific primitives.

---

## 12. Resource Allocation

### Confidence-Based Timeout

| Confidence | Timeout | Strategy |
|------------|---------|----------|
| > 0.85 | 0.3x base | Depth-first, 10 candidates |
| 0.6 - 0.85 | 1.0x base | Balanced, 50 candidates |
| 0.4 - 0.6 | 1.5x base | Breadth-first, 200 candidates |
| < 0.4 | 2.0x base | Exhaustive, 500 candidates |

### Progressive Deepening

Start at depth 1 with 5s timeout. Double both for each depth level. Exit early on high-confidence partial matches.

---

## 13. The Compound Learning Effect

```
Solved Task
    │
    ├──► SequenceNetwork (transitions)
    ├──► K-Lines (fragments)
    ├──► ComplexityModel (depth)
    ├──► Lexicon (signatures)
    ├──► CensorNetwork (suppressions from gradient failures)
    └──► StoryNetwork (templates)
           │
           ▼
       Better Priors → Faster Search → More Solved Tasks
                              │
                              └──────────► (feedback loop)
```

### Key Integration Point: Censor Network Feeding

When gradient-guided search prunes a branch (error increased), log the transition:
```python
if current_error > prev_error * 1.1:
    censor_network.log_bad_transition(prev_prim, current_prim, context)
```

Frequent bad transitions → global suppression of that sequence.

---

## 14. Theoretical Foundations

### Why Holographic Constraint Collapse Works
- Training pairs are projections of the same rule
- HDC bundling superimposes projections
- Consistent features amplify (constructive interference)
- Variable features blur (destructive interference)
- RED ALERT = interference spike = solution

### Why Variance-Based Suppression is Sound
- High variance means the feature is task-independent
- Primitives relying on that feature cannot be the answer
- Suppression makes implicit HDC blur explicit in scoring

### Why Gradient-Guided Search Converges
- Delta magnitude = distance to solution
- Correct primitives reduce distance
- Wrong primitives increase distance
- Pruning wrong branches early saves exponential work

### Why Topology Preservation is Powerful
- Isomorphic graphs mean no creation/destruction
- Immediately eliminates 80% of primitives
- Locks search to rigid-body + property-mapping operations

---

## 15. Priority Implementation Order

| Priority | Technique | Impact | Effort |
|----------|-----------|--------|--------|
| 1 | Gradient-Guided Pruning | Very High - prunes bad branches | Low |
| 2 | Variance-Based Suppression | High - eliminates wrong primitives | Low |
| 3 | Topology Preservation RED ALERT | High - locks primitive set | Medium |
| 4 | Delta Factorization | High - enables multi-step | Medium |
| 5 | Lens-Specific Channels | High - routing precision | Low |
| 6 | Parameter Unbinding | Medium - faster search | Low |
| 7 | Hierarchical Deltas | High - foreach patterns | Medium |
| 8 | Censor Network Integration | Medium - learns from failures | Low |
| 9 | Outlier Detection | Medium - edge cases | Low |
| 10 | Program Templates | Medium - structural hints | Medium |

---

## 16. Summary: The Deduction Principle

The core insight is **deduction over search**:

1. **Stack** training pairs via HDC bundling
2. **Extract** constraints from variance, topology, symmetry
3. **Suppress** primitives that violate extracted constraints
4. **Route** to the lens with highest discrimination
5. **Factor** the delta to deduce multi-step programs
6. **Validate** with gradient-guided pruning
7. **Learn** from failures via Censor Network

Each step reduces the search space. By the time you actually enumerate candidates, the space has collapsed to a handful of possibilities. That's why the system achieves "Candidates tried: 1" on many tasks.

**The synthesizer isn't searching for a program. It's aligning lenses until the interference pattern crystallizes into the answer.**

---

---

## 17. Implementation Insights: What We Learned Building the System (NEW v6.0)

The following sections document insights from actually implementing and running the system on ARC-2 tasks. These are empirical findings that refine and sometimes challenge the theoretical framework.

### 17.1 The Generalization Gap: Theory vs. Reality

**The Brutal Finding**: 44% solve rate on tuning set, **8% on new tasks**.

This reveals a critical insight: **most primitives don't generalize**. Only 2 primitive types consistently solve new tasks:

| Primitive Type | Tasks Solved | Why It Generalizes |
|----------------|--------------|-------------------|
| Basic transforms (hmirror, transpose, UPSCALE) | 3/89 | Pure geometric operations |
| `mark_intersections` | 4/89 | Fundamental compositional pattern |

**Everything else is task-specific.** Specialized primitives like `pyramid_propagate`, `mark_object_centers`, etc. failed to trigger on new tasks.

**The Implication**: The primitive vocabulary must be **grown iteratively from failures**, not designed top-down.

### 17.2 The Iterative Learning Loop

The system learns through a disciplined cycle:

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        ITERATIVE LEARNING LOOP                          │
├─────────────────────────────────────────────────────────────────────────┤
│   ┌─────────────┐    ┌──────────────┐    ┌─────────────────────────┐   │
│   │ 50 New Tasks│───►│ Run Discovery│───►│ Analyze Failures        │   │
│   │ (Exclusion) │    │ (Naive Mode) │    │ → Compound Primitives   │   │
│   └─────────────┘    └──────────────┘    └───────────┬─────────────┘   │
│         ▲                                            │                 │
│         │            ┌──────────────────────────────┘                 │
│   ┌─────┴──────┐    ▼                                                 │
│   │ Update     │◄───┤ Implement & Register New Primitives             │
│   │ Exclusions │    └─────────────────────────────────────────────────┘
│   └────────────┘                                                        │
└─────────────────────────────────────────────────────────────────────────┘
```

**Key Insight**: Each cycle processes 50 NEW tasks (excluding previously seen). Failures are not bugs—they are the curriculum.

### 17.3 The Four Failure Categories

Comprehensive analysis of 89 tasks revealed distinct failure modes, each requiring different interventions:

| Category | Count | Signal | Root Cause | Fix |
|----------|-------|--------|------------|-----|
| **Validation Failures** | 11 | "Generated primitive failed validation" | Generator code bugs | Fix generator (see §17.4) |
| **Pattern Detected, No Solution** | 32 | RED ALERT + timeout | Primitive exists but wrong/broken | Implement correct primitive |
| **Silent Failures** | 46 | No RED ALERT | Pattern detector missing | Add detector to PIR |
| **False Positives** | - | RED ALERT fires incorrectly | Detection too loose | Tighten threshold |

**The Key Insight**: 51.7% of failures are **silent**—no pattern detected at all. This means the bottleneck is detection, not synthesis.

### 17.4 Generator Bug Patterns

The automatic primitive generator produces code that often fails validation. Three critical bug patterns:

**Bug 1: Multi-Marker Collision**
```python
# BROKEN: Uses original grid for collision detection
if grid[next_r][next_c] == boundary_color:
    break  # Doesn't see other markers that already moved!

# FIXED: Use result grid for collision
if result[next_r][next_c] != background:
    break  # Sees previously-placed markers
```

**Bug 2: Offset Not Validated Across Pairs**
```python
# BROKEN: Extracts offset from first pair only
offset = int(changed_cols[0] % period)  # What if other pairs differ?

# FIXED: Verify all pairs have same offset
for inp, out in training_pairs[1:]:
    test_offset = int(test_cols[0] % period)
    if test_offset != offset:
        consistent = False
```

**Bug 3: Tuple/NumPy Type Mismatch**
```python
# BROKEN: Validation passes tuple, but code expects numpy
result = grid.copy()  # Tuples don't have .copy()!

# FIXED: Convert to numpy before validation
arr_inp = np.array(inp)
result = func(arr_inp)
```

### 17.5 Compound Primitives: The Vocabulary Growth Mechanism

**The Big Insight**: Failures become compound primitives. Each failure pattern encodes a spatial reasoning concept the system didn't have.

**Current Compound Primitives (17 total)**:

| Category | Primitives | Tasks Benefited |
|----------|------------|-----------------|
| PROPAGATION | `cellular_automaton_step`, `propagate_to_neighbors`, `inverse_pyramid_propagate`, `flood_fill` | 9+ |
| COLOR | `conditional_recolor`, `color_swap` | 13+ |
| TOPOLOGY | `remove_noise`, `fill_interior` | 2+ |
| MOVEMENT | `gravity_drop`, `slide_to_edge` | 8+ |
| SHAPE | `expand_object`, `contract_object` | 2+ |
| CONTAINMENT | `wrap_object` | 2+ |
| VOTING | `majority_color_per_row`, `majority_color_per_column` | 2+ |

**Extraction Pattern**:
```
Failure Analysis → Pattern Type → Compound Primitive → RED ALERT Handler
```

### 17.6 RED ALERT Pattern Types (Empirical)

From actual runs, these RED ALERT types consistently fire:

| Pattern Type | Detection Signal | Primitives Tried | Success Rate |
|--------------|------------------|------------------|--------------|
| COMPOSITE | Intersection detection | `mark_intersections` | High |
| RIGID Topology | Object count preserved | 14 rigid-body primitives | Medium |
| PROPAGATION cellular | Neighbor-dependent changes | `cellular_automaton_step` | Low (needs impl) |
| COLOR MAPPING | Consistent color swaps | `conditional_recolor`, `color_swap` | Medium |
| SLIDE TO BOUNDARY | Object→boundary movement | `slide_to_boundary` | Low (validation bugs) |
| NOISE REMOVAL | Small isolated pixels | `remove_noise` | Medium |
| FILL INTERIOR | Enclosed region creation | `fill_interior` | Medium |

**The Confidence Issue**: Pre-validation adjusts confidence (0.70 → 0.90 → 0.95), but if the generated primitive fails validation, the confidence is wasted.

### 17.7 The Regional Problem

**72% of silent failures are regional/* tasks.**

| Routing | Count | % of Failures |
|---------|-------|---------------|
| regional/color | 18 | 39% |
| regional/relational | 15 | 33% |
| pixel/color | 8 | 17% |
| Others | 5 | 11% |

**Why This Matters**: The encoding system handles pixel-level and global-level well, but struggles with object-level (regional) reasoning. This is exactly where ARC is hard.

**The Gap**: Current encoding lacks:
- Object segmentation layer
- Spatial relationship beyond adjacency
- Pattern completion / inference

### 17.8 What Actually Generalizes

From 89 tasks on ARC-2:

**Generalizes Well**:
- Pure geometric transforms (hmirror, vmirror, rotate, transpose)
- Scale operations (UPSCALE, DOWNSCALE)
- `mark_intersections` (composite pattern detection)

**Does Not Generalize**:
- Task-specific recolor patterns
- Specialized propagation rules
- Position-dependent operations

**The Lesson**: Build a small core of truly general primitives, then **grow vocabulary iteratively from failures** rather than pre-designing specialized primitives.

### 17.9 The Merkle Navigation Architecture

For efficient pattern storage and retrieval, we use a 4-level hierarchy:

```
L0: Archetypes  → Broad pattern families (recolor, geometric, composition)
    │
    ├── L1: Strategies  → Approaches within archetype
    │       │
    │       ├── L2: Hubs  → Reusable decomposition patterns
    │       │       │
    │       │       └── L3: Spokes  → Task-specific variations
```

**Lookup Complexity**:
| Operation | Complexity |
|-----------|------------|
| Exact hash match | O(1) |
| Hub navigation | O(log N) |
| Archetype scan | O(N_archetypes) |

**Integration with Synthesis**:
```python
# Before implementing new primitive, check for similar decompositions
hints = solver.get_hints_from_similar_decompositions(task_signature)
if hints:
    # Adapt existing pattern rather than create new
```

### 17.10 The UDLA Framework

**Unified Dimensional Learning Architecture** consolidates learning into 4 orthogonal dimensions:

```
┌─────────────────────────────────────────────────────────────┐
│                 TEMPORAL DIMENSION                          │
│  Sequences, iteration patterns, step rules                  │
│  Key: Recurrence detection, learned automata                │
├─────────────────────────────────────────────────────────────┤
│                 SPATIAL DIMENSION                           │
│  Object relationships, adjacency, containment, topology     │
│  Key: Neighborhood hashing (O(1) subgraph lookup)           │
├─────────────────────────────────────────────────────────────┤
│                 FIDELITY DIMENSION                          │
│  Scale hierarchy: pixel → motif → shape → grid              │
│  Key: 20 partitions (4 scales × 5 lenses incl. RELATIONAL)  │
├─────────────────────────────────────────────────────────────┤
│                CROSS-DIMENSIONAL                            │
│  How dimensions interact: temporal×spatial×fidelity         │
│  Key: Failure patterns trigger predicate synthesis          │
└─────────────────────────────────────────────────────────────┘
```

**The Fifth Lens**: RELATIONAL (spectral signature from Laplacian eigenvalues) enables graph-aware encoding.

### 17.11 The Retry Mechanism

When a primitive is generated but fails on the task, it should trigger a retry:

```
Detection → Generation → Validation → [SUCCESS] → Try on task
                            │                          │
                            │                          ▼
                            │                    [FAIL] → Record for retry
                            │                              │
                            ▼                              ▼
                     [FAIL] → Fix generator      Next iteration tries
                                                 newly-registered primitive
```

**Current Issue**: Primitives fail validation before being recorded for retry, breaking the loop.

### 17.12 Empirical Metrics

**Current System Performance** (December 2025):

| Metric | Value | Notes |
|--------|-------|-------|
| Tuning set solve rate | 44% | 22/50 tasks |
| New task solve rate | 8% | 7/89 tasks |
| Compound primitives | 17 | Derived from failures |
| Tasks examined | 89 | Cumulative |
| Generator validation failures | 11 | Need bug fixes |
| Silent failures | 46 | Need detectors |

**Target**: 10%+ on new tasks → 25%+ with compound primitive growth

---

## 18. The Vocabulary Growth Hypothesis (NEW v6.0)

### 18.1 The Central Claim

**ARC cannot be solved by a fixed vocabulary.** The space of transformations is too large. Instead:

1. Start with a small core of truly general primitives
2. Run on new tasks, collect failures
3. Extract compound primitives from failure patterns
4. Register new primitives, grow vocabulary
5. Repeat

**The solver improves by failing.** Each failure teaches a new spatial reasoning concept.

### 18.2 Evidence

| Observation | Implication |
|-------------|-------------|
| 44% tuning vs 8% new | Vocabulary doesn't transfer |
| Only 2 primitive types generalize | Core must be minimal |
| 32 tasks with pattern detected but no solution | Missing primitives |
| 46 silent failures | Missing detectors |
| Compound primitives from failures | Growth mechanism works |

### 18.3 The Growth Protocol

```python
def vocabulary_growth_cycle():
    while not converged:
        # 1. Run on NEW tasks (exclude previously seen)
        failures = run_discovery(tasks=50, exclude=used_tasks)

        # 2. Classify failures
        validation_bugs = [f for f in failures if f.type == 'validation']
        missing_prims = [f for f in failures if f.type == 'pattern_no_solution']
        missing_detectors = [f for f in failures if f.type == 'silent']

        # 3. Fix in priority order
        fix_generator_bugs(validation_bugs)
        implement_compound_primitives(missing_prims)
        add_pattern_detectors(missing_detectors)

        # 4. Update exclusions
        used_tasks.extend([f.task_id for f in failures])

        # 5. Verify regression
        assert regression_test() == 100%
```

### 18.4 Theoretical Grounding

This connects to:
- **Program synthesis literature**: Vocabulary expansion as search space refinement
- **Developmental psychology**: Concept acquisition through exemplars
- **Machine learning**: Online learning with curriculum

The key insight is that ARC tasks ARE the curriculum. Failures define what concepts are missing.

---

## 19. Detector-Before-Generator (NEW v6.0)

### 19.1 The Ordering Insight

**Detection must precede generation.** If you can't detect a pattern, you can't generate a primitive for it.

```
Wrong order:
  Generate primitive → Hope it matches some task

Right order:
  Detect pattern across pairs → Extract parameters → Generate primitive
```

### 19.2 The Detection Hierarchy

```
L1: PIR (Perceptual Inference Registers)
    - Object count change
    - Color mapping
    - Noise removal signal
    - Containment creation

L2: Cross-Pair Agreement
    - Same transform all pairs?
    - Consistent parameters?
    - Same topology change?

L3: RED ALERT Triggers
    - Pattern type classification
    - Confidence scoring
    - Primitive set locking
```

### 19.3 Why Silent Failures Dominate

51.7% of failures are silent because:

1. PIR doesn't extract the relevant signal
2. Cross-pair analysis misses the pattern
3. RED ALERT doesn't trigger

**Fix**: Every new primitive needs a corresponding detector added to PIR.

---

## 20. The Conditional Reasoning Gap (NEW v6.0)

### 20.1 The Pattern

Many ARC tasks require conditional reasoning:

```
IF row 1 has color A but not B
THEN fill position (2, center) with B
```

This is NOT a simple recolor. It requires:
- Detecting what's missing
- Computing the fill based on absence

### 20.2 Detector-Modulator Architecture

Split conditional reasoning into:

**Detectors** (return metadata, not grids):
- `detect_missing_color(grid, row, candidates)` → Integer
- `detect_minority_color(grid)` → Integer
- `detect_unique_color(grid)` → Integer

**Consumers** (modify grids based on parameters):
- `fill_at_position(grid, row, col, color)` → Grid
- `fill_row_center(grid, row, color)` → Grid

**Composites** (detector + consumer combined):
- `balance_color_set(grid, source_row, target_row, col, color_a, color_b)` → Grid

### 20.3 Example: Task b5bb5719

```
Input (3×5):       Output (3×5):
0 5 0 0 0          0 5 0 0 0
2 0 2 0 2    →     2 5 2 0 2     # Center filled with 5 (missing from row 1)
0 0 0 0 0          0 0 0 0 0
```

**Solution**: `balance_color_set(grid, source_row=1, target_row=2, target_col=1, color_a=2, color_b=5)`

This pattern—detecting absence and filling the complement—appears frequently but requires the detector-modulator architecture.

---

## 21. Cellular Automaton Patterns (NEW v6.0)

### 21.1 The Pattern Type

9 tasks detected PROPAGATION cellular signals but failed because `cellular_automaton_step` wasn't implemented.

**The Pattern**:
- Each cell's next state depends on neighbor states
- Rules: "majority", "any neighbor", "threshold_N"
- May require multiple iterations to convergence

### 21.2 Implementation

```python
def cellular_automaton_step(
    grid: Grid,
    active_color: Integer,
    inactive_color: Integer,
    neighborhood: str = "von_neumann",  # or "moore"
    rule: str = "majority",  # or "any", "threshold_2", "threshold_3"
    iterations: Integer = 1
) -> Grid:
    """Apply cellular automaton rules for pattern propagation."""
```

### 21.3 RED ALERT Handler

```python
if pattern_type == 'cellular':
    # Try with different rules and iteration counts
    for rule in ['any', 'majority', 'threshold_2']:
        for iters in [1, 2, 3]:
            args_to_try.append({
                'active_color': detected_active,
                'inactive_color': detected_inactive,
                'rule': rule,
                'iterations': iters
            })
```

---

## 22. Summary: The Implementation Lessons (NEW v6.0)

### What Theory Got Right
- Holographic Constraint Collapse works (cross-pair agreement is signal)
- RED ALERT early-exit dramatically speeds up search
- Variance-based suppression is sound
- Tiered learning networks crystallize useful patterns

### What Theory Underestimated
- The generalization gap (8% on new tasks!)
- The dominance of silent failures (52%)
- The difficulty of regional/object-level encoding
- The importance of generator bug-free-ness

### What We Learned
1. **Failures are the curriculum** — vocabulary grows from failures
2. **Detection before generation** — can't generate what you can't detect
3. **Compound primitives** — complex patterns need specialized ops
4. **Iterative cycles** — 50 new tasks per iteration, grow vocabulary
5. **Regression discipline** — 100% pass required before proceeding

### The Path Forward
1. Fix generator validation bugs (unblocks 11 tasks)
2. Add regional encoding layer (addresses 72% of silent failures)
3. Implement missing compound primitives (addresses 32 pattern-detected failures)
4. Run more iteration cycles (grow vocabulary)
5. Target: 25%+ on new tasks

---

*Version 6.0 adds: §17-22 covering implementation insights, the generalization gap, failure categories, compound primitives, Merkle navigation, UDLA framework, vocabulary growth hypothesis, detector-before-generator principle, conditional reasoning architecture, and cellular automaton patterns. Based on empirical analysis of 89 ARC-2 tasks.*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- Holographic constraint collapse via OTP
- [[Informational Zero]] -- Silence as signal in bank elimination
- [[Negative Learning]] -- Anti-Hebbian learning and censor networks
