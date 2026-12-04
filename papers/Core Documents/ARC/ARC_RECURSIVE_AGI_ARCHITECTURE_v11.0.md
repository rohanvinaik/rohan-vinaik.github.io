---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Society of Mind, Negative Learning, Multi-Scale Lens Architecture]
---

# ARC Recursive AGI Architecture

**Version 12.0** | January 2026

A complete articulation of a domain-general intelligence system that learns through recursive self-improvement, without gradient descent or pre-training.

> **v11.5 Update**: COMPREHENSIVE AUDIT FIX - Synthesized external and independent audit findings for 98-100% detection target:
>
> **Detection Layer Enhancements (Phase 7)** - Expected +12-21% detection improvement:
> - **Gravity Detector**: `_detect_gravity_pattern()` - objects falling/moving with obstacle detection (+5-8%)
> - **Periodicity Implementation**: `detect_periodicity()` - full tile repetition detection (was a stub) (+3-5%)
> - **Topology Detection**: `detect_holes()` - enclosed background region detection (+2-4%)
> - **Ground Symbol Boost**: Increased from 0.15 to 0.40 for stronger signal (+2-4%)
>
> **Learning Architecture Enhancements (Phase 8)** - Active Hebbian/Anti-Hebbian learning:
> - **Session Carryover**: `DimensionalCoordinator._session_context` preserves prev_primitives, failed_sequences
> - **Exponential Learning**: Anti-Hebbian factors upgraded from 0.9x to 0.6x (failure), Hebbian from 1.1x to 1.3x (success)
> - **Near-Miss Learning**: `_handle_near_miss()` captures 80-99% accuracy attempts with proportional confidence
>
> **Tier Execution Pipeline (Phases 2-3)** - Full tier-aware composition:
> - **Tier Decomposition Execution**: `execute_tier_decomposition()` with selector/role/force/combinator support
> - **UDLA Integration**: Enhanced 30% boost with canonicalization (was 20%)
> - **Censor Network**: Two-tier filtering - soft penalty at 0.7, hard filter at 0.8 suppression
>
> **Expected Outcomes**: 93.6% → 98-100% detection, 6.1% → 70-90% synthesis

> **v11.3 Update**: CRITICAL SYNTHESIS FIX - Bridged the gap between 93.6% detection and 6.1% synthesis:
> - **Name Canonicalization**: Detection layer names now translate to DSL registry names via `canonicalize()` (75+ mappings)
> - **Stack Semantics**: Fixed RE-ARC execution to return `stack[-1]` (result) not `stack[0]` (original input)
> - **PIR→Synthesis**: Connected PerceptualInterpretationRecord to argument inference for object-aware execution
> - See [ARC Conceptual Architecture Part VIII](./ARC_CONCEPTUAL_ARCHITECTURE.md#part-viii-critical-fixes-v14) for implementation details

> **v11.2 Update**: Added Phase D enhancements: Bank-specific HDC similarity for near-miss identification, conditional primitive execution, extent modifiers, iteration control, and PIR→operators connection.

> **v11.1 Update**: Added Tier Validation Architecture section documenting TierValidator, RoleInferrer, CombinatorExpander, MaterializationPlan, and DirectionResolver components.

> **Related Documents:**
> - [ARC Conceptual Architecture](./ARC_CONCEPTUAL_ARCHITECTURE.md) - How theory becomes engineering (ASCII visualizations, component interactions)
> - [ARC System Walkthrough v5.0](./ARC_SYSTEM_WALKTHROUGH_v5.0.md) - Practical operations guide (commands, files, troubleshooting)

---

## Table of Contents

**Part I: The Intelligence Thesis**
1. The Central Claim
2. What Intelligence Actually Means
3. Learning vs Training
4. The Domain-Generality Hypothesis

**Part II: The Four Pillars**
5. HDC: The Semantic Compass
6. The Lexicon: Crystallized Experience
7. Scale×Lens: The Perceptual Grid
8. OTP Routing: Elimination as Signal

**Part III: Perception & Encoding**
9. Delta Encoding: Capturing Change
10. Ground Symbols: Layer 0 Primitives
11. PIR: The Perceptual Interpretation Record
12. Scale Context & Routing Confidence

**Part IV: The Synthesis Engine**
13. RED ALERT: Pattern Recognition Before Search
14. Constraint Narrowing: Deduction Over Enumeration
15. Physics Constraints: Soft Rules from PIR
16. The Primitive Taxonomy

**Part V: Learning Architecture**
17. UDLA: Unified Dimensional Learning
18. The Censor Network: Learning from Failure
19. The Complexity Model: Active Learning for Depth
20. The Society of Mind: Agency Coordination
21. Two-Tiered Decay: Memory with Floors
22. The Dreaming System: Offline Consolidation

**Part VI: The Teaching Loop**
23. Epoch Structure
24. Crystallization: From Solution to Knowledge
25. Regression as Epistemology
26. Ontology Expansion: Vocabulary Growth

**Part VII: Results & Implications**
27. Current Performance: Honest Assessment
28. The Generalization Gap
29. Silent Failures: The Hard Frontier
30. Scaling Implications

**Part VIII: Philosophical Grounding**
31. The Minsky-Winston Tradition
32. Why Not Neural Networks?
33. The Grounded AGI Thesis

---

# Part I: The Intelligence Thesis

## 1. The Central Claim

This document describes a working system that achieves recursive self-improvement on abstract reasoning tasks—without gradient descent, without pre-training on millions of examples, and without human-labeled supervision beyond the task itself.

The central claim is straightforward: **domain-general intelligence is not a mystery requiring magical architectures; it is an engineering problem with known solutions.** The solutions come from cognitive science, not from scaling laws. They involve structured knowledge representation, hierarchical pattern matching, and disciplined learning from both success and failure.

What we've built is a "mini AGI"—a system that starts from nothing (tabula rasa), discovers solutions to novel problems, expands its own vocabulary based on what works, and maintains coherence through regression testing. It is not superintelligent. It solves about 10% of completely new tasks it hasn't seen before. But it learns. And crucially, it learns the *right way*: by understanding structure, not by memorizing patterns.

The ARC (Abstraction and Reasoning Corpus) benchmark provides the perfect test bed. Each task is unique—no two tasks share the same transformation rule. There are no shortcuts through memorization. Either the system understands the underlying abstraction, or it fails. This is why ARC has proven so difficult for deep learning: you can't interpolate to novelty.

Our system doesn't interpolate. It deduces.

## 2. What Intelligence Actually Means

Before describing the architecture, we need precision about what "intelligence" means operationally. We define it through eight measurable components:

**1. Perception** — Extracting relevant structure from raw input. Not just seeing pixels, but recognizing objects, boundaries, symmetries, and relationships.

**2. Constraint Recognition** — Identifying what *must* be true about any valid solution. If the input has 5 objects and the output has 5 objects, that's a constraint. If colors are preserved except for one mapping, that's a constraint.

**3. Hierarchical Matching** — Finding stored solutions that resemble the current problem at multiple levels of abstraction. Not just "this looks similar" but "this shares the same *structure* of transformations."

**4. Activation Learning** — Strengthening pathways that lead to success. When a primitive sequence solves a problem, that sequence becomes more likely to be tried on similar problems.

**5. Suppression Learning** — Weakening pathways that lead to failure. This is equally important as activation. The system must learn what *not* to try.

**6. Narrative Coherence** — Maintaining consistency across the solution process. If you've decided the task involves "objects moving toward a boundary," all subsequent steps should respect that interpretation.

**7. Structure Building** — Constructing new abstractions when existing ones fail. If no primitive in the vocabulary solves the problem, but a sequence of three primitives does, that sequence becomes a candidate for promotion to a single new primitive.

**8. Verification** — Confirming that solutions actually work, and that new knowledge doesn't contradict old knowledge. This is regression testing as epistemology.

A system that excels at all eight is intelligent. A system that excels at some but not others is specialized. Most deep learning systems are excellent at (1) perception and (4) activation learning, mediocre at (2-3, 6), and completely absent on (5, 7, 8). Our system attempts all eight.

## 3. Learning vs Training

We deliberately use the word "teaching" rather than "training" to describe how this system acquires knowledge. The distinction matters.

**Training** implies optimization toward a fixed objective through gradient descent over massive datasets. The model doesn't understand what it's learning; it adjusts weights to minimize loss. Knowledge is distributed, opaque, and not subject to introspection.

**Teaching** implies structured knowledge acquisition through deliberate practice and feedback. A teacher presents examples, the student attempts solutions, the teacher provides correction, and the student updates explicit representations of what works and what doesn't.

Our system is taught, not trained:

- **Explicit Knowledge**: Every piece of learned knowledge is stored in human-readable form. We can inspect which primitives are suppressed, which sequences are favored, which patterns are recognized.

- **Targeted Updates**: When the system fails, it doesn't adjust millions of weights. It updates specific entries in specific networks—"don't try `recolor` after `crop` on regional tasks" is a single, localized update.

- **Reversible Learning**: If a learned rule turns out to be wrong, we can remove it. Knowledge is modular.

- **Verification**: Every new piece of knowledge is verified against all previously solved tasks. If teaching new knowledge causes regression on old tasks, the new knowledge is rejected.

This is how humans learn complex skills. We don't gradient-descend our way to chess mastery; we learn principles, practice applications, and refine our understanding through feedback. The system works the same way.

## 4. The Domain-Generality Hypothesis

A common objection to symbolic AI is that it only works on narrow, hand-crafted domains. We address this directly: **the architecture described here has been proven to transfer across domains without modification.**

The original version of this system was built for natural language processing, specifically for compositional semantic analysis using Geometric Semantic Encoding. It learned to manipulate meaning representations in high-dimensional vector spaces.

When we pivoted to visual reasoning (ARC), the transfer took approximately **two hours**. We replaced the primitive vocabulary—swapping linguistic operations like "compose" and "restrict" for spatial operations like "rotate" and "recolor"—and kept everything else identical.

The Four Pillars (HDC encoding, Lexicon, Scale×Lens partitioning, OTP routing) didn't change. The learning networks (temporal, spatial, fidelity, censor) didn't change. The synthesis algorithm didn't change. Only the atoms changed.

This is the domain-generality hypothesis in action: **intelligence is the architecture, not the content.** A genuinely intelligent system should be able to swap its vocabulary and immediately begin learning in a new domain. Our system passes this test.

The implications are significant. If the architecture is domain-general, then improvements we make on ARC should transfer to other domains. Better encoding schemes, better routing algorithms, better learning networks—all of these should help on language, on mathematics, on any domain with compositional structure.

---

# Part II: The Four Pillars

The system rests on four foundational components that work together to enable efficient, generalizable reasoning.

## 5. HDC: The Semantic Compass

Hyperdimensional Computing (HDC) provides the mathematical foundation for similarity-based reasoning in high-dimensional spaces.

**The Core Idea**: Represent every meaningful entity—grids, transformations, primitive sequences, task signatures—as a vector in 8192-dimensional space. Similarity between entities is measured by cosine distance. Related things point in similar directions; unrelated things are nearly orthogonal.

Why 8192 dimensions? High dimensionality has a remarkable property: randomly chosen vectors are almost always nearly orthogonal. This means we can pack enormous amounts of information into a single space without interference. 10,000 random vectors in 8192-D space will all have near-zero cosine similarity with each other.

**Operations**: HDC supports three fundamental operations:

1. **Bundling** (superposition): Adding vectors to represent "or" relationships. The bundled vector is similar to all its components.

2. **Binding** (multiplication): Element-wise multiplication to represent "and" relationships. The bound vector is orthogonal to its components but can be unbound with the inverse.

3. **Permutation** (rotation): Shifting dimensions to represent sequence or position. This allows encoding ordered information.

**How We Use It**: Every grid is encoded as an HDC vector capturing its perceptual properties. Every transformation is encoded as the *difference* between output and input vectors (delta encoding). When we need to find similar transformations, we compute cosine similarity. When we need to combine multiple constraints, we bundle. When we need to represent sequences, we permute and bind.

**The 4-Layer HDC Encoding Hierarchy**:

| Layer | Name | Purpose | Properties |
|-------|------|---------|------------|
| 0 | GROUND SYMBOLS | Pure primitive encodings | task_independent=True, universal across all tasks |
| 1 | DIRECT ENCODING | Task-specific primitive weights | Incorporates PIR context, strategy selection |
| 2 | DELTA ENCODING | Difference from hub prototype | delta = task_encoding - hub_prototype |
| 3 | LEXICON/FAMILY | Refined decomposition encoding | Incorporates learning network outputs |

This hierarchy enables progressive refinement: Layer 0 provides universal grounding, Layer 1 adds task context, Layer 2 captures hub-relative variations, and Layer 3 produces execution-ready representations.

The HDC layer acts as a "semantic compass"—always providing a rough direction toward relevant solutions, even when exact matches don't exist. The holographic property means that valid solutions emerge from vector intersection: the answer space is not enumerated but *projected* from the constraint encoding.

## 6. The Lexicon: Crystallized Experience

The Lexicon stores the system's accumulated knowledge as a structured hierarchy of solved tasks.

**Hub-Spoke Model**: Solutions are organized into hubs (general strategies) and spokes (specific applications). A hub might be "rotation-based transformations"; its spokes are specific tasks solved by rotation variants (rot90, rot180, rot270, flip, etc.).

When a new task arrives, we first match it against hubs at a coarse level. If a hub matches, we search its spokes for the specific solution. This reduces search from O(N) over all solutions to O(log N) hierarchical lookup.

**Perceptual Indexing**: Each entry in the lexicon is indexed by its perceptual signature—the HDC encoding of what the task "looks like" perceptually. This allows similarity-based retrieval: "find tasks that look like this one."

**Transformation Indexing**: Each entry is also indexed by its transformation signature—the delta vector representing what the solution *does*. This allows matching by behavior: "find tasks whose solutions do something similar."

**Crystallization**: When a new solution is discovered, it's "crystallized" into the lexicon. This involves computing its perceptual and transformation signatures, finding the appropriate hub (or creating a new one), and adding the spoke with full solution details.

The lexicon grows over time. After epoch 0, it might have 16 entries. After epoch 10, perhaps 100. After epoch 50, potentially thousands. Each entry represents a solved task that can guide future problem-solving.

## 7. Scale×Lens: The Perceptual Grid

Not all tasks operate at the same level of abstraction. Some involve pixel-level operations (change the color of individual cells). Others involve global operations (rotate the entire grid). The Scale×Lens framework partitions the perceptual space into 20 cells to capture this structure.

**Four Scales**:
- **PIXEL**: Individual cells, fine-grained operations
- **LOCAL**: Small neighborhoods (3×3 regions), local patterns
- **REGIONAL**: Objects, connected components, multi-cell structures
- **GLOBAL**: The entire grid as a unit, holistic transformations

**Five Lenses**:
- **COLOR**: Palette operations, recoloring, color mapping
- **SHAPE**: Geometry, bounding boxes, outlines
- **TOPOLOGY**: Connectivity, adjacency, containment
- **GESTALT**: Perceptual grouping, symmetry, figure-ground
- **RELATIONAL**: Spatial relationships between objects

Each of the 20 cells (4 scales × 5 lenses) represents a different way of "seeing" the task. A rotation task activates GLOBAL/GESTALT strongly. A recoloring task activates REGIONAL/COLOR. A task involving moving objects toward each other activates REGIONAL/RELATIONAL.

**Why It Matters**: Knowing *which partition* a task belongs to dramatically reduces search space. If we know a task is GLOBAL/GESTALT, we don't waste time trying pixel-level primitives. If we know it's REGIONAL/COLOR, we focus on object-level color operations.

## 8. OTP Routing: Elimination as Signal

Orthogonal Ternary Projection (OTP) is our mechanism for aggressive search space pruning based on what the task *isn't*.

**The Key Insight**: In a sparse encoding scheme, zeros carry information. If a task has zero activation in the "rotation" bank, that's not just absence of evidence—it's evidence of absence. We can eliminate all rotation-related primitives from consideration.

**Eight Semantic Banks** (1024 dimensions each, 8192 total):

| Bank | ID | Transformation Family | Example Primitives |
|------|-----|----------------------|-------------------|
| MOVEMENT | 0 | Translation, gravity, sliding | translate, shift, gravity_drop |
| ROTATION | 1 | 90°, 180°, 270° rotations | rot90, rot180, rot270, transpose |
| SCALING | 2 | Resize, zoom, shrink | upscale, downscale, crop |
| CREATION | 3 | Fill, draw, stamp | fill, draw_border, stamp |
| COLOR | 4 | Recolor, palette swap | recolor, replace_color, swap_colors |
| STRUCTURE | 5 | Connectivity, topology | segment, merge, partition |
| CONDITIONAL | 6 | If-then, pattern matching | apply_if_symmetric, apply_if_contained |
| COMPOSITION | 7 | Sequence, repeat, foreach | compose, chain, overlay |

**The Monty Hall Effect**: When a bank reads zero, we eliminate that entire family. Each elimination *concentrates probability* on remaining families. If 5 of 8 banks are zero, the remaining 3 banks share all the probability mass—we've reduced search space by 62.5% before trying a single primitive.

**Minority Channel Boost**: Banks with fewer primitives have higher signal-to-noise ratio. If only 3 primitives activate a bank and one of them is correct, that bank's signal is very informative. We boost weak signals from sparse banks.

**Empirical Result**: OTP achieves an average of 5.1 family eliminations per task, providing 58.5% search space reduction before enumeration begins.

---

# Part III: Perception & Encoding

## 9. Delta Encoding: Capturing Change

The single most important technical insight in this system is **delta encoding**: representing transformations by what *changed* rather than what *exists*.

**The Problem We Solved**: In early versions, we encoded inputs and outputs separately, then tried to find the transformation connecting them. This failed catastrophically. Why? Because different tasks with identical outputs have 98%+ cosine similarity—but zero transfer between their solutions.

Consider: Task A transforms a red square into a blue square (recolor). Task B transforms scattered pixels into a blue square (gravity drop). Both have the same output. But their solutions are completely different.

**The Solution**: Encode `Δ = Encode(Output) - Encode(Input)`. This captures the *transformation*, not the endpoint. Two tasks with different transformations have different deltas, even if their outputs are identical.

After switching to delta encoding, transfer between similar transformations jumped from ~0% to meaningful levels. This single change was worth more than months of other optimization.

**Encoding Weights**: Not all information is equally important. We weight:
- 70% delta (what changed)
- 30% appearance (what the output looks like)

This mix balances transformation similarity with perceptual similarity.

## 10. Ground Symbols: Layer 0 Primitives

At the bottom of the encoding hierarchy are Ground Symbols—25 canonical reference vectors that provide absolute grounding for relational reasoning.

**Numeric Symbols (N_1 through N_10)**: Represent exact counts. When the system detects "3 objects," it binds with N_3. This enables exact matching on cardinality.

**Shape Symbols**: S_point, S_line_h, S_line_v, S_line_d, S_square, S_rectangle, S_L, S_cross. These represent canonical shapes that appear frequently in ARC tasks.

**Reference Symbols**: R_empty (background), R_full (solid fill), R_noise (random pixels). These anchor interpretations of grid regions.

**Axis Symbols**: A_horizontal, A_vertical, A_diagonal_1, A_diagonal_2. These represent orientation for directional operations.

Ground symbols solve the "layer 0" problem in neural networks: how do you ground abstract representations in concrete reality? Our answer is explicit: we define the ground symbols and detect them directly from perception.

## 11. PIR: The Perceptual Interpretation Record

Before attempting any synthesis, the system constructs a Perceptual Interpretation Record (PIR) that captures everything perceivable about the input-output relationship.

**What PIR Contains**:
- Object count in input and output
- Color palette changes
- Size relationships
- Symmetry detection
- Containment relationships
- Movement patterns
- Boundary conditions
- Topological changes

**Why PIR First**: PIR construction is fast (linear in grid size). It provides constraints that eliminate huge swaths of the search space. If PIR detects "object count preserved," we eliminate all primitives that add or remove objects. If PIR detects "colors only change," we eliminate all geometric primitives.

**Cross-Pair Consistency**: For tasks with multiple teaching pairs, PIR analyzes consistency. If all pairs show the same color mapping, that's a strong constraint. If all pairs preserve topology, that rules out shape-changing operations.

PIR is the perceptual grounding that enables the system to "see" what's happening before trying to reproduce it symbolically.

### PIR-Driven Operator Selection

PIR outputs directly guide composition operator selection during synthesis. Rather than blindly applying all operators, the system uses PIR analysis to select contextually appropriate ones:

**PIR Feature → Operator Mapping**:
- `symmetry_type != NONE` → `ApplyIfSymmetric` (conditional on symmetry detection)
- `layer_count > 1` → `ApplyAtLayer` (layer-by-layer transformation)
- `containment_depth > 0` → `ApplyToContained` (operate on contained objects)
- `noise_level > 0.1` → `FilterNoise` (pre-process to remove noise)
- `has_periodicity = true` → `ApplyPeriodic` (tile/repeat operations)

This connection ensures perception primitives serve as a translation layer between visual analysis and transformation execution—perception doesn't just observe, it *guides*.

## 12. Scale Context & Routing Confidence

The Scale Context captures the system's best guess about which Scale×Lens partition the task belongs to, along with confidence in that guess.

**Routing Confidence**: A number from 0 to 1 indicating how certain the system is about the task's partition. High confidence (>0.9) means the task clearly fits one partition. Low confidence (<0.5) means the task is ambiguous or might require multiple partitions.

**Active Scale**: The single scale (PIXEL, LOCAL, REGIONAL, GLOBAL) that best describes the task. This is determined by analyzing where changes occur—scattered pixels suggest PIXEL; connected regions suggest REGIONAL; uniform transformations suggest GLOBAL.

**Active Lens**: The single lens that best describes the transformation type. Color palette changes suggest COLOR; geometric changes suggest SHAPE or GESTALT; connectivity changes suggest TOPOLOGY.

**How It Affects Search**: High routing confidence enables aggressive pruning—focus only on primitives in the predicted partition. Low confidence triggers broader search across multiple partitions.

---

# Part IV: The Synthesis Engine

## 13. RED ALERT: Pattern Recognition Before Search

RED ALERT is the system's early-exit pattern recognition mechanism. Before beginning expensive search, RED ALERT checks if the task matches any of 12+ known patterns with direct solutions.

**How It Works**:
1. Analyze all teaching pairs for cross-pair consistency
2. Check each known pattern type
3. If a pattern matches with >70% confidence, try its solution directly
4. If the solution works on all teaching pairs, return immediately

**Pattern Types Detected**:
- **Color Mapping**: Consistent recoloring across pairs (e.g., all red→blue)
- **Geometric Transform**: Rotation, reflection, transposition
- **Periodicity**: Repeating structures with consistent offsets
- **Reference Movement**: Objects moving relative to fixed references
- **Horizontal/Vertical Fill**: Lines extending between markers
- **Containment Fill**: Filling interiors of closed boundaries
- **Gravity/Slide**: Objects moving until hitting boundaries
- **Border Drawing**: Outlines around regions
- **Composite Transforms**: Chained operations (mirror + concat)

**Why It Matters**: RED ALERT solves tasks in milliseconds that would take 30+ seconds via search. For tasks that match patterns, we skip enumeration entirely.

**Diagnostic Value**: Even when RED ALERT doesn't solve a task, it provides diagnostic information. If RED ALERT fires but the solution fails validation, we know the pattern detection is correct but the primitive implementation has a bug.

## 14. Constraint Narrowing: Deduction Over Enumeration

The core synthesis algorithm uses constraint narrowing rather than exhaustive enumeration.

**The Principle**: After each primitive application, recompute the delta between current state and goal. Use the new delta to eliminate primitives that can't possibly help. Continue until delta is zero (success) or no progress is made (failure).

**Algorithm Sketch**:
```
while current_state != goal_state:
    delta = encode(goal_state) - encode(current_state)
    candidates = filter_by_constraints(primitives, delta, PIR)
    candidates = rank_by_similarity(candidates, delta)
    for primitive in top_k(candidates):
        new_state = apply(primitive, current_state)
        if validate(new_state):
            current_state = new_state
            break
    else:
        return failure
return success
```

**Why It Works**: Each step narrows the constraint space. If we need to change colors and we've changed colors, the color constraint is satisfied—color primitives drop in priority. If we need to move objects and haven't moved them, movement primitives rise in priority.

This is fundamentally different from enumeration, where we try all primitives regardless of relevance. Constraint narrowing focuses search on what remains unsatisfied.

## 15. Physics Constraints: Soft Rules from PIR

PIR analysis generates "physics constraints"—soft rules about what primitives are compatible with observed transformation patterns.

**Examples**:
- If PIR detects no position change, penalize all movement primitives
- If PIR detects size preservation, penalize scaling primitives
- If PIR detects color palette expansion, boost color addition primitives
- If PIR detects symmetric output, boost symmetry-creating primitives

**Soft, Not Hard**: Constraints are weighted, not absolute. A primitive that violates a soft constraint isn't eliminated—it's just ranked lower. This handles cases where early PIR analysis is incomplete.

**Inference Process**: Physics constraints are inferred by comparing primitive behaviors against observed deltas. If a primitive's typical behavior contradicts the observed delta, its constraint weight is negative. If it matches, the weight is positive.

## 16. The Primitive Taxonomy

The system operates with 300+ primitives organized into a comprehensive tier hierarchy that captures the full spectrum of transformation decomposition.

### The Extended Tier System

**Tier -1: Modifiers (Direction, StopCondition, ExtentModifiers)**
Meta-parameters that modify how other primitives execute. Directions like UP, DOWN, LEFT, RIGHT, and stop conditions like UNTIL_EDGE, UNTIL_COLLISION.

Examples: `Direction.UP`, `StopCondition.UNTIL_EDGE`, `Axis.HORIZONTAL`

**Extent Modifiers**: New modifiers control the spatial reach of forces:
- `ByDistance(n)`: Force affects only cells within Manhattan distance n from source
- `ByLayer(n)`: Force propagates through n BFS layers from initial cells

These extent modifiers enable precise spatial constraints. For example, `GRAVITY` with `ByDistance(3)` only affects objects within 3 cells of the boundary, while `SPREAD` with `ByLayer(2)` propagates color through exactly 2 adjacency layers.

**Tier 0: Perception (Queries)**
Direct operations on grid perception: detecting objects, finding boundaries, extracting structure. These don't transform the grid; they extract information.

Examples: `DETECT_OBJECTS`, `DETECT_BOUNDARIES`, `DETECT_SYMMETRY`, `DETECT_CONTAINMENT`

**Conditional Primitive Execution**: Perception primitives can gate transformation execution. The system categorizes primitives by type:
- `TRANSFORM`: Standard grid transformation (rot90, fill, etc.)
- `CONDITIONAL`: Perception-gated execution (apply_if_symmetric, apply_if_contained)
- `COMPOSITION`: Multi-primitive orchestration (foreach, repeat)
- `PERCEPTION`: Information extraction only (detect_objects)

When executing a CONDITIONAL primitive, the system first evaluates the perception condition (e.g., "is this grid symmetric?"). If true, it executes the then-branch; otherwise the else-branch. This enables perception primitives to serve as a translation layer between visual analysis and transformation selection.

**Tier 0.5: Selectors**
Operations that select subsets of the grid based on properties like color, shape, or region.

Examples: `OFCOLOR`, `OBJECTS`, `REGION`, `LARGEST`, `SMALLEST`

**Tier 0.75: Roles**
Semantic role assignments that classify objects by their function in the transformation narrative.

Examples: `ATTRACTOR`, `MOBILE`, `ANCHOR`, `REFERENCE`, `TARGET`

**Tier 1: Atomic Transforms**
Single-step transformations that don't require iteration. These are the core building blocks.

Examples: `rot90`, `hmirror`, `vmirror`, `recolor`, `shift`, `crop`, `fill`, `upscale`

**Tier 1.5: Forces**
Dynamics that govern movement and interaction patterns between objects.

Examples: `GRAVITY`, `ATTRACT`, `REPEL`, `PROPAGATE`, `GRAVITATE`

**Tier 2: Combinators**
Operations that compose other primitives into sequences or apply them conditionally.

Examples: `COMPOSE`, `CHAIN`, `REPEAT`, `FOREACH`, `SEQUENCE`

**IterationMode Enforcement**: Combinators now respect explicit iteration modes that control termination:
- `UNTIL_STABLE`: Repeat until grid unchanged (fixed-point iteration)
- `UNTIL_BLOCKED`: Repeat until force can't move any object
- `FIXED_COUNT`: Repeat exactly N times
- `UNTIL_CONDITION`: Repeat until perception condition met

The `IterationController` enforces these modes during combinator expansion, preventing runaway iteration and enabling precise control over transformation loops.

**Tier 3: Narrative Primitives**
High-level operations guided by story-level understanding. These encode interpretations like "objects move toward each other" without specifying how.

Examples: `attract_to_reference`, `propagate_color`, `complete_pattern`

### TierDecomposition: The Unified Representation

The system uses a structured `TierDecomposition` dataclass to represent any transformation:

```python
@dataclass
class TierDecomposition:
    atomic_primitive: str           # The core Tier 1 operation
    selectors: Dict[str, Any]       # Tier 0.5 selection criteria
    roles: Dict[str, str]           # Tier 0.75 object roles
    forces: List[str]               # Tier 1.5 dynamics
    combinators: List[str]          # Tier 2 composition operators
    modifiers: Dict[str, Any]       # Tier -1 meta-parameters
    confidence: float               # Decomposition confidence
    source_pattern: Optional[str]   # RE-ARC or learned origin
```

This representation enables:
- **Compositional synthesis**: Build complex transformations from simple components
- **Transfer learning**: Similar decompositions share similar HDC signatures
- **Baseline population**: 400 RE-ARC task decompositions provide teaching data

### RE-ARC Baseline Integration

The system includes a translation layer (`src/lexicon/rearc_baseline.py`) that converts RE-ARC RPN decompositions into the tier system. This provides 400 baseline decompositions covering 180 unique primitives:

- **Geometric patterns**: ~35% of tasks (mirror, rotate, scale)
- **Color operations**: ~25% (recolor, replace, fill)
- **Composition patterns**: ~20% (concat, overlay, partition)
- **Complex/multi-step**: ~20% (chains, conditional operations)

As the system learns, successful Tier 1 sequences are promoted to Tier 2. Successful Tier 2 compositions may eventually become Tier 3. The vocabulary grows from practice.

### Tier Validation Architecture

The tier system includes a validation layer that ensures decompositions are semantically well-formed before execution. This addresses a critical gap—previously, decompositions were never validated, leading to runtime failures.

**Force Role Requirements**: Each force type declares which roles it requires:

| Force Type | Required Roles | Optional Roles | Requires Direction |
|------------|----------------|----------------|-------------------|
| GRAVITY | MOBILE | OBSTACLE | Yes |
| ATTRACT | MOBILE, ATTRACTOR | OBSTACLE | No (computed) |
| REPEL | MOBILE, ATTRACTOR | OBSTACLE | No (computed) |
| SPREAD | SOURCE | OBSTACLE, MOBILE | No |
| FOLLOW | MOBILE, GUIDE | OBSTACLE | No |
| COLLECT | MOBILE, ANCHOR | - | No |

**TierValidator**: Validates TierDecomposition objects against these requirements before synthesis attempts. Invalid decompositions are logged but may still be tried (defensive approach).

**RoleInferrer**: Uses semantic heuristics to assign roles automatically:
- Static vs Moving detection → ANCHOR vs MOBILE
- Size asymmetry → ATTRACTOR (larger objects)
- Color frequency → MARKER (minority colors)
- Edge behavior → OBSTACLE

**CombinatorExpander**: Converts combinator specifications into executable transform chains. Previously, the `combinators` field was never used in synthesis—now it's wired into the pipeline.

**MaterializationPlan**: Resolves selector dependencies in topological order. Selectors like `color(background())` require background to be resolved first. The plan detects circular dependencies and ensures correct resolution order.

**DirectionResolver**: Context-aware direction resolution that considers:
- Force semantics (GRAVITY defaults to DOWN)
- Role relationships (MOBILE moves toward ATTRACTOR)
- Input/output pattern analysis (detect movement from pair comparison)

Together, these components ensure the tier system is not just a representational framework but a validated, executable pipeline.

---

# Part V: Learning Architecture

## 17. UDLA: Unified Dimensional Learning

The Unified Dimensional Learning Architecture (UDLA) coordinates learning across four independent but interconnected dimensions. Each dimension captures a different aspect of what works and what doesn't.

**Dimension 1: Temporal**
Captures sequential patterns—what primitives tend to follow other primitives. If `rotate` is often followed by `recolor`, the temporal dimension learns this co-occurrence. It predicts: "given what you just did, what should you do next?"

The temporal network maintains a weighted graph where edges represent observed sequences. Edge weights decay over time unless reinforced, preventing stale patterns from dominating.

**Dimension 2: Spatial**
Captures structural patterns—what primitives work well on what grid structures. If `gravity_drop` succeeds on grids with scattered objects, the spatial dimension associates that structure with that primitive. It predicts: "given what the grid looks like, what operations are likely to help?"

Spatial learning uses perceptual signatures (HDC vectors) to index into primitive preferences. Similar-looking grids retrieve similar primitive recommendations.

**Dimension 3: Fidelity**
Captures task-specific refinements—what adjustments improved solutions. Some tasks require unusual parameters. Fidelity learning remembers these specific adjustments so they can be recalled for similar tasks.

When a solution requires non-default parameters, fidelity learning stores the mapping: perceptual signature → parameter override. This enables fine-tuning without exhaustive search.

**Dimension 4: Cross**
Integrates the other three dimensions into unified predictions. Cross-dimensional learning identifies when temporal predictions should dominate (high sequence regularity), when spatial predictions matter more (strong structural patterns), or when fidelity refinements are critical.

The four dimensions vote, and cross-dimensional learning weights those votes based on historical accuracy.

**DimensionalCoordinator**:
A single coordinator class (`DimensionalCoordinator`) manages all four networks. It provides:
- Unified prediction interface (queries all dimensions, aggregates)
- Coordinated learning (updates propagate appropriately)
- Persistence (each dimension saves to its own JSON file)

This design is explicitly modular. If one dimension fails or corrupts, the others continue functioning.

## 18. The Censor Network: Learning from Failure

Most learning systems focus on positive examples—what worked. The Censor Network focuses on negative examples—what *didn't* work and should never be tried again.

**The Key Insight**: Knowing what to avoid is as valuable as knowing what to try. If `recolor|recolor` (applying recolor twice in succession) has never solved a task and has failed 270 times, that's information. The censor network suppresses that sequence so it's never proposed.

**What Gets Censored**:
- **Sequential patterns**: Primitive pairs that reliably fail (e.g., `fill|fill`)
- **Perceptual patterns**: Primitives that fail on certain grid structures
- **Contextual patterns**: Primitives that fail after certain partial decompositions

**Evidence-Based Suppression**:
Censoring isn't binary; it's weighted by evidence. Each censored pattern has:
- `strength`: How strongly to suppress (0-1, higher = more suppression)
- `evidence`: How many failures support this censoring
- `last_updated`: When this entry was last reinforced

Patterns with high evidence become near-absolute suppressions. Patterns with low evidence remain weak suggestions.

**Two-Way Learning**:
The censor network interacts with positive learning. When a sequence succeeds that was previously censored, the censor entry is weakened. When a sequence fails that was previously thought safe, a new censor entry is created. The networks teach each other.

### Bank-Specific HDC Similarity for Near-Miss Learning

The most powerful signal for near-miss learning comes from bank-specific HDC similarity analysis. The key insight:

> **High similarity in specific banks of HDC space with low pixel accuracy gives us a highly-specific signature for appropriate primitive selection in task resolution.**

This pattern—high bank similarity + low pixel accuracy—indicates: **Right transformation family, wrong parameters.** This is precisely the signal we need for targeted learning.

**The 8 HDC Banks** (1024 dimensions each, 8192 total):

| Bank | Dims | Transformation Family |
|------|------|----------------------|
| MOVEMENT | 0-1023 | Translation, gravity, sliding |
| ROTATION | 1024-2047 | 90°, 180°, 270° rotations |
| SCALING | 2048-3071 | Resize, zoom, shrink |
| CREATION | 3072-4095 | Fill, draw, stamp |
| COLOR | 4096-5119 | Recolor, palette swap |
| STRUCTURE | 5120-6143 | Connectivity, topology |
| CONDITIONAL | 6144-7167 | If-then, pattern matching |
| COMPOSITION | 7168-8191 | Sequence, repeat, foreach |

**BankSimilarityResult**: The near-miss analyzer computes per-bank cosine similarity between the task delta and candidate deltas. When a specific bank shows high similarity (>0.85) but overall pixel accuracy is low (<0.95), the system identifies a "family match"—the candidate found the right *kind* of transformation but wrong parameters.

**Integration with Primitive Selection**: When a family match is detected, the system suggests primitives from that family:
- High MOVEMENT similarity → try `gravity_up`, `slide_left`, `translate_by_vector`
- High ROTATION similarity → try `rot90`, `rot180`, `rot270`
- High COLOR similarity → try `recolor`, `replace_color`, `swap_colors`

This targeted approach dramatically reduces search space for near-miss refinement.

## 19. The Complexity Model: Active Learning for Depth

Search depth matters. Shallow searches miss multi-step solutions. Deep searches waste computation on simple tasks. The Complexity Model predicts appropriate search depth for each task.

**Features Used**:
- Grid size (larger grids often need deeper search)
- Object count (more objects → more potential interactions)
- Color diversity (more colors → more transformation options)
- Symmetry presence (symmetric tasks often have systematic solutions)
- OTP routing confidence (low confidence → explore more)

**Prediction Target**:
The model predicts the minimum depth needed to solve tasks with similar features. This prediction sets the initial search budget.

**Adaptive Adjustment**:
If initial search fails, the complexity model can recommend deeper exploration. If tasks keep solving at shallow depths, the model learns to reduce initial budgets for similar tasks.

**Why Active Learning**:
This is active learning in the classical sense—the system adjusts its sampling strategy (search depth) based on what it's learned. Easy regions get shallow probes; hard regions get deep exploration.

## 20. The Society of Mind: Agency Coordination

Inspired by Minsky's "Society of Mind," this architecture treats different specialized networks as agents that cooperate and compete.

**The 8 Learning Networks**:

| Network | Role | Specialization |
|---------|------|----------------|
| **UDLA** | Unified Dimensional Learning Architecture | Coordinates 4 dimensions: Temporal, Spatial, Fidelity, Cross |
| **Censor Network** | Failure learning | Anti-patterns, suppression, confidence decay on failures |
| **Story Network** | Narrative patterns | Multi-step sequences, task family similarities |
| **K-Lines Network** | Minsky associative memory | Activation spreading, context retrieval |
| **Sequence Network** | Transition probabilities | Primitive co-occurrence, common subsequences |
| **Society of Mind** | Agent collaboration | Conflict resolution, consensus mechanisms |
| **Color Transition** | Palette transformations | Semantic color relationships, palette signatures |
| **Temporal Network** | Time-based evolution | Teaching epoch tracking, long-term consolidation |

**Consensus Protocol**:
When proposing the next primitive, all agents vote. Each agent proposes candidates with confidence scores. The `propose_next_primitive()` method aggregates these votes:

```
For each candidate:
    score = Σ (agent_weight × agent_confidence)
Return candidates sorted by score
```

**Specialization vs Generalization**:
Some agents are generalists (TemporalNetwork sees everything). Others are specialists (ColorTransitionNetwork only activates on color tasks). The Society coordinates which agents should have more influence in each context.

**Mutual Teaching**:
When one agent succeeds and another fails, knowledge transfers. If SequenceNetwork predicted correctly but ColorNetwork didn't, the correct prediction can bootstrap ColorNetwork's learning. This is mutual teaching—agents help each other learn.

## 21. Two-Tiered Decay: Memory with Floors

Learned knowledge decays over time to prevent stale patterns from dominating. But some knowledge should be permanent. Two-tiered decay balances freshness with stability.

**Phase 1: Exponential Decay**
New patterns start with exponential decay:
```
confidence(t) = confidence(t-1) × 0.97^failures
```
This rapid decay continues until confidence reaches **0.8** (the exponential floor).

**Phase 2: Linear Decay**
Once below 0.8, decay switches to linear:
```
confidence(t) = confidence(t-1) - 0.001 × failures
```
This slower decay continues until the **hard floor of 0.4**.

**Node Birth and Death**:
- **Birth**: Confidence > 0.5, at least 3 successes
- **Death**: Confidence < 0.4, OR 10+ consecutive failures

**Why Two Tiers**:
The exponential phase quickly eliminates weak patterns. The linear phase gives established patterns time to recover. The hard floor at 0.4 prevents complete erasure of patterns that might be useful in rare contexts.

**Promotion Criteria**:
Patterns promote from experimental to crystallized when:
- Evidence exceeds threshold (e.g., 50+ observations)
- Success rate exceeds threshold (e.g., >70% positive outcomes)
- Pattern appears across multiple tasks (not task-specific)

Crystallized patterns have elevated floors and slower decay rates.

## 22. The Dreaming System: Offline Consolidation

The Dreaming System enables recursive self-improvement through synthetic pair generation—the system teaches itself by creating new teaching examples from known solutions.

**How Dreaming Works**:
1. **Select** a solved task with known TierDecomposition
2. **Remove** one primitive from the solution
3. **Create** a synthetic teaching pair (reduced solution → original output)
4. **Attempt** to re-solve with the reduced solution
5. **If successful**: reinforces that the removed primitive was redundant
6. **If failed**: identifies that primitive as critical

**Antibody Registry**:
Failed approaches are stored as "antibodies"—patterns that should not be tried again:

```python
@dataclass
class Antibody:
    failed_pattern: TierDecomposition
    task_family: str
    failure_count: int
    last_failure: datetime
    decay_rate: float
```

New synthesis attempts are checked against the antibody registry. If a proposed decomposition matches an antibody, it's deprioritized (not blocked—allowing re-exploration after decay).

**Novel Primitive Generation**:
When the system persistently fails on a task family (RED ALERT condition):
1. Analyze failure patterns across the family
2. Identify common missing capabilities
3. Propose new primitive combinations
4. Validate against existing tasks before promotion

This is how the vocabulary grows organically—primitives are born from observed need, not predefined.

---

# Part VI: The Teaching Loop

## 23. Epoch Structure

Learning happens in epochs—complete cycles through the teaching loop. Each epoch follows the sequence: **DISCOVER → DEBUG → DIAGNOSE → IMPLEMENT → VERIFY**.

**DISCOVER Phase**:
Run the solver on a fresh set of N tasks (typically 50). Record:
- Which tasks solved
- Which tasks nearly solved (near-misses with >75% accuracy)
- Which patterns fired (RED ALERT detections)
- Which errors occurred

Discovery is exploratory. We're probing the current frontier of capability.

**DEBUG Phase**:
Analyze the near-misses. These are the most valuable data points—tasks where the system almost succeeded. For each near-miss:
- What primitive was attempted?
- What went wrong? (off-by-one, color confusion, boundary handling)
- Is this a systematic pattern or an isolated failure?

**DIAGNOSE Phase**:
Extract failure patterns. If multiple near-misses share the same failure mode, that's a systematic gap. Diagnosis identifies:
- Missing primitives (capability gaps)
- Buggy primitives (implementation errors)
- Missing pattern detectors (recognition gaps)

**IMPLEMENT Phase** (conditional):
If diagnosis reveals actionable gaps, implement fixes:
- Add new primitives to `dsl.py`
- Fix bugs in existing primitives
- Add pattern detectors to `naive_synthesizer.py`

Not every epoch has implementation. Sometimes diagnosis reveals no actionable patterns.

**VERIFY Phase**:
Run regression tests on all previously solved tasks. **This must pass 100% before proceeding.** If any regression occurs, fix it before the next DISCOVER.

Verification is non-negotiable. We never accept new capabilities at the cost of old ones.

## 24. Crystallization: From Solution to Knowledge

When a task is solved, the solution must be integrated into the system's knowledge structures. This is crystallization—converting episodic success into reusable patterns.

**What Gets Crystallized**:
1. **Lexicon Entry**: The perceptual signature, transformation signature, and solution program are stored
2. **Sequence Patterns**: The primitive sequence is recorded in temporal networks
3. **Structural Patterns**: The grid structure → primitive mapping is recorded in spatial networks
4. **Hub Assignment**: The solution is assigned to an existing hub or creates a new one

**Hub Assignment Algorithm**:
1. Compute the transformation signature of the new solution
2. Compare against existing hub signatures
3. If similarity > threshold, assign to that hub as a new spoke
4. If no match, create new hub centered on this solution

**Spoke Promotion Criteria**:
Spokes can promote to become new hubs when they prove sufficiently reliable:
- **10 consecutive successes** (must solve 10 different tasks without failure)
- **Confidence threshold ≥ 0.85** (accumulated confidence score)
- **Minimum 3 existing hubs in family** (ensures family maturity)
- **Validation against existing hubs** (no conflicts with established solutions)

**Why Hubs Matter**:
Hubs enable hierarchical retrieval. When a new task arrives, we first match against hubs (fast, coarse). Only then do we search within matching hubs for specific spokes (slow, precise). This is O(log N) vs O(N).

**Merkle Tree Integration for O(1) Compatibility**:
The lexicon is organized as a Merkle tree where each node carries bank bitmasks:

```
@dataclass
class BankMetadata:
    active_banks: int      # Bitmask of required banks (8 bits)
    silent_banks: int      # Bitmask of eliminated banks
    bank_signatures: Dict[int, bytes]
```

**O(1) Compatibility Check**:
```python
contradiction = query_active_banks & node.silent_banks
if contradiction != 0:
    skip_entire_subtree()  # Instant elimination
else:
    explore_children()     # Potentially valid
```

This bitwise operation enables instant pruning of incompatible subtrees without traversing them—if the query requires Bank 2 (SCALING) but a subtree's solutions all eliminate Bank 2, skip the entire subtree in O(1) time.

**Crystallization Validation**:
Before crystallizing, we verify:
- The solution works on all teaching pairs
- The solution generalizes to the test pair (if available during teaching)
- The solution doesn't duplicate an existing lexicon entry

## 25. Regression as Epistemology

Verification isn't just quality control—it's epistemological discipline. The regression test defines truth for our system.

**The Core Principle**: A solution is only valid if it's reproducible. If we can solve task X today but not tomorrow, we don't actually understand task X.

**What Regression Tests**:
The regression suite consists of all crystallized solutions. Each entry is:
- A task (input-output pairs)
- A solution program (primitive sequence)
- Expected output (the correct answer)

On each VERIFY, we re-execute every solution and compare outputs.

**100% Requirement**:
We demand 100% regression pass rate. Even one failure indicates:
- Either the solution was wrong originally (shouldn't have been crystallized)
- Or something changed that broke a previously correct solution

Both are serious. The first indicates false crystallization. The second indicates unsafe modification.

**Regression-Driven Development**:
This is test-driven development for AI. We never "ship" a change without regression verification. The regression suite is the ground truth that keeps the system honest.

## 26. Ontology Expansion: Vocabulary Growth

The system's vocabulary—the primitives it can use—is not fixed. Ontology expansion adds new primitives based on observed needs.

**Candidate Sources**:
1. **Near-Miss Analysis**: If near-misses cluster around a capability gap, that gap defines a candidate primitive
2. **Sequence Compression**: If a 3-primitive sequence appears frequently, it's a candidate for compression into a single primitive
3. **Human Injection**: Developers can manually add primitives based on domain knowledge

**Promotion Pipeline**:
New primitives start as "experimental" in `experimental_primitives.json`. They're tested during DISCOVER but not fully trusted. If an experimental primitive contributes to solved tasks, it's promoted to `dsl.py` as a full primitive.

**Demotion Pipeline**:
If a primitive never contributes to solutions after N epochs, it's demoted. Unused primitives waste search space. Demotion removes them from active consideration.

**Ontology vs Weights**:
Most learning systems only learn weights (continuous parameters). Ontology expansion learns structure (discrete symbols). This is closer to human learning—we don't just tune existing concepts, we create new ones.

---

# Part VII: Results & Implications

## 27. Current Performance: Honest Assessment

Let's be precise about what this system achieves.

**On Known Tasks (Lexicon)**:
After sufficient teaching, the system achieves ~44% solve rate on tasks whose solutions have been crystallized. This represents retrieval + re-execution capability.

**On Novel Tasks**:
On completely new tasks—tasks whose transformation has never been seen—the system achieves approximately 10% solve rate. This is the true measure of generalization.

**Near-Miss Rate**:
An additional ~15-20% of tasks become near-misses (>75% accuracy). These are tasks the system almost solves but fails on edge cases.

**Comparison Points**:
- Random guessing on ARC: <0.01%
- Simple heuristics: ~1-2%
- Large language models (zero-shot): ~5-10%
- Our system (novel tasks): ~10%
- Human performance: ~85%

We're not claiming superhuman performance. We're claiming principled architecture that learns the right way.

## 28. The Generalization Gap

The gap between lexicon performance (44%) and novel task performance (10%) is the defining problem.

**Why the Gap Exists**:
- **Primitive Coverage**: Our 300+ primitives don't cover all possible transformations
- **Composition Depth**: Some tasks require 5+ primitive sequences; our search rarely goes that deep
- **Pattern Detection**: RED ALERT detects 12 patterns; there are hundreds more
- **Abstraction Level**: Some ARC tasks require reasoning at abstraction levels we don't represent

**What the Gap Reveals**:
The gap is not mysterious. Each percentage point lost to the gap has a specific cause:
- ~15% lost to missing primitives
- ~10% lost to insufficient search depth
- ~5% lost to incorrect constraint inference
- ~4% lost to implementation bugs

**Closing the Gap**:
The teaching loop systematically closes the gap by:
1. Identifying near-misses (reveals what's almost working)
2. Diagnosing failure modes (reveals specific causes)
3. Implementing fixes (adds missing capabilities)
4. Verifying regression (ensures fixes don't break things)

Each epoch closes a small portion of the gap. The architecture is designed for incremental improvement.

## 29. Silent Failures: The Hard Frontier

Some tasks fail silently—no near-miss, no pattern detection, just complete failure. These define the hard frontier.

**Categories of Silent Failure**:

**1. Regional Reasoning**:
Tasks requiring reasoning about relationships between multiple objects simultaneously. Our system reasons about single objects well but struggles with "object A relates to object B which affects object C" chains.

**2. Counting and Arithmetic**:
Tasks requiring precise counting or arithmetic operations. If the solution depends on "there are 7 objects, therefore output has 7 rows," we often miss it.

**3. Abstract Analogy**:
Tasks requiring recognition of abstract patterns like "input:output :: A:B" analogies. These require meta-level reasoning we don't implement.

**4. Procedural Generation**:
Tasks requiring iteration to a fixed point. "Keep expanding until nothing changes" requires loop semantics we handle poorly.

**Why Silent**:
These failures don't produce near-misses because they fail early—constraint inference produces nothing useful. There's no partial progress to analyze.

**The Hard Research Questions**:
- How do you represent relationships between arbitrary numbers of objects?
- How do you integrate counting into perceptual encoding?
- How do you detect when a task requires meta-level reasoning?

These are open problems.

## 30. Scaling Implications

What would it take to scale from "mini AGI" to fuller capability?

**Primitive Scaling**:
We have 300+ primitives. Human-level ARC solving might require 3,000+. The architecture supports this—primitives are modular and independently testable. The challenge is primitive discovery, not primitive execution.

**Depth Scaling**:
Current search rarely exceeds depth 4. Human solutions sometimes require depth 8+. Deeper search is computationally expensive. Solutions include:
- Better constraint narrowing (prune more aggressively)
- Learned depth prediction (invest depth where it matters)
- Hierarchical primitives (compress frequent sequences)

**Abstraction Scaling**:
Our 4-scale system (PIXEL, LOCAL, REGIONAL, GLOBAL) may need more levels. Some tasks operate at "META" scales—reasoning about the task structure itself. Adding scales is straightforward; detecting when to use them is hard.

**Data Scaling**:
Unlike deep learning, we don't need millions of examples. But we do need coverage—at least one example of each transformation pattern we want to learn. ARC has ~1000 tasks. Scaling to broader domains might require ~10,000 diverse examples.

**Compute Scaling**:
Synthesis is already parallelizable. Each primitive can be tested independently. Multi-core and GPU acceleration would enable deeper search within fixed time budgets.

---

# Part VIII: Philosophical Grounding

## 31. The Minsky-Winston Tradition

This work stands in a tradition of symbolic AI that prioritizes structured knowledge over statistical patterns.

**Marvin Minsky's Influence**:
The Society of Mind architecture directly implements Minsky's vision of intelligence as coordinated specialists. No single agent is "intelligent"; intelligence emerges from interaction. Our TemporalNetwork, SequenceNetwork, and other agents are Minskian specialists.

Minsky's emphasis on "negative knowledge"—knowing what doesn't work—appears in our Censor Network. This is underappreciated in modern AI, where positive examples dominate.

**Patrick Winston's Influence**:
Winston's work on learning from examples and the importance of "near-misses" directly informs our teaching loop. The DEBUG phase explicitly looks for near-misses because, as Winston showed, they reveal crucial boundary conditions.

Winston's emphasis on story understanding—treating problem-solving as narrative comprehension—appears in our Scale×Lens partitioning. Understanding "what kind of story this is" (the lens) before diving into details (the scale) is Winstonian pedagogy.

**Why This Tradition Matters**:
The symbolic tradition fell out of fashion because it struggled with perception. Deep learning solved perception. But deep learning struggles with reasoning. The opportunity now is synthesis: use neural perception to feed symbolic reasoning. That's what our architecture does.

## 32. Why Not Neural Networks?

A reasonable question: why not solve ARC with neural networks?

**What Neural Networks Can Do**:
Neural networks excel at:
- Pattern recognition in high-dimensional data
- Learning from massive datasets
- Interpolation between training examples
- Continuous function approximation

**What ARC Requires**:
ARC requires:
- Extrapolation to novel combinations
- Reasoning with discrete symbolic structures
- Learning from 3-5 examples per task
- Explicit compositional understanding

These requirements directly conflict with neural network strengths. Transformers can memorize patterns but struggle with true novelty. They can process symbols but don't compose them systematically.

**The Hybrid Position**:
We're not anti-neural. Our HDC encoding could be implemented with learned embeddings. Our PIR extraction could use vision transformers. The perception layer is neural-compatible.

But the reasoning layer—synthesis, constraint narrowing, primitive composition—is fundamentally symbolic. You can't gradient-descend your way to compositional understanding. You have to build it.

**Empirical Evidence**:
The best ARC results come from hybrid systems: neural perception feeding symbolic reasoning. Pure neural approaches plateau around 10-15%. Pure symbolic approaches struggle with perception. Integration is necessary.

## 33. The Grounded AGI Thesis

This document presents a thesis: **domain-general intelligence is achievable through recursive self-improvement of grounded symbolic systems.**

**Unpacking the Thesis**:

*Domain-general*: The same architecture works across domains (we've proven NLP→Vision transfer). Intelligence is in the architecture, not the domain-specific content.

*Recursive self-improvement*: The system improves itself through the teaching loop. Each epoch adds capabilities. The improvement process is explicit and auditable.

*Grounded*: The system's symbols are grounded in perception (PIR, Ground Symbols) and action (primitives that produce observable effects). This isn't "symbol manipulation in a void"; it's symbol manipulation connected to reality.

*Symbolic systems*: The core reasoning is symbolic—discrete primitives, explicit programs, structured knowledge. This enables interpretability, modularity, and compositional generalization.

**What This Proves**:
At 10% novel task performance, we haven't proven AGI. But we've proven something important: the architecture works. It learns. It generalizes. It doesn't memorize.

If we can go from 0% to 10% with principled architecture, we can go from 10% to 50% with the same principles applied more thoroughly. The path is visible even if the destination is distant.

**The Research Program**:
This isn't just a system description—it's a research program. The teaching loop generates data that reveals capability gaps. Each gap suggests a research direction:
- Better primitives for regional reasoning
- Better encoding for counting and arithmetic
- Better abstraction for meta-level tasks

The architecture tells you what to work on next. That's the recursive self-improvement in action.

---

## Conclusion

This document has described a working system for domain-general intelligence on abstract reasoning tasks. The system is not superintelligent, but it is genuinely intelligent in a principled way.

**Key Claims**:
1. Intelligence can be decomposed into measurable components (Section 2)
2. Learning is different from training; teaching is the right metaphor (Section 3)
3. The architecture transfers across domains without modification (Section 4)
4. Four foundational pillars enable efficient reasoning (Part II)
5. Delta encoding captures transformation, not appearance (Section 9)
6. Learning happens across multiple dimensions simultaneously (Part V)
7. Regression testing is epistemological discipline (Section 24)
8. Current performance is honest and gaps are understood (Part VII)
9. The symbolic tradition, properly updated, is still relevant (Part VIII)

**What Comes Next**:
The immediate roadmap is clear:
- Add primitives for regional reasoning
- Improve counting integration
- Deepen search with better constraint narrowing
- Expand the regression suite

Each improvement follows the same teaching loop. Each epoch brings the system closer to human-level abstraction and reasoning.

*"The world's least impressive AGI. Also, the world's only AGI."*

---

## Related Documentation

This document is part of a 5-document suite covering the ARC Solution System:

| Document | Purpose |
|----------|---------|
| **This Document** | Complete theoretical framework and "mini AGI" articulation |
| [ARC_CONCEPTUAL_ARCHITECTURE](./ARC_CONCEPTUAL_ARCHITECTURE.md) | Visual understanding with ASCII diagrams |
| [HDC_Holographic_Answer_Space](./HDC_Holographic_Answer_Space.md) | Deep dive into HDC theory and holographic search |
| [ARC_SOLUTION_ARCHITECTURE](./ARC_SOLUTION_ARCHITECTURE.md) | Comprehensive system architecture reference |
| [ARC_SYSTEM_WALKTHROUGH](./ARC_SYSTEM_WALKTHROUGH_v5.0.md) | Practical operations guide |

---

*Version 12.0 | January 2026*

**v12.0 Update**: Comprehensive rewrite incorporating holographic HDC architecture:
- Added 4-layer HDC encoding hierarchy (Ground→Direct→Delta→Lexicon)
- Updated 8 semantic banks with correct names (MOVEMENT, ROTATION, SCALING, CREATION, COLOR, STRUCTURE, CONDITIONAL, COMPOSITION)
- Added Merkle tree O(1) compatibility with bitwise bank elimination
- Added Hub-and-Spoke promotion criteria (10 successes, 0.85 confidence)
- Documented all 8 learning networks
- Added two-tiered decay formulas (exponential 0.97→0.8, linear→0.4)
- Added Dreaming System section with antibody registry
- Added node birth/death mechanics
*Rohan Vinaik*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- Ternary encoding and bank elimination
- [[Society of Mind]] -- Multi-agent orchestration architecture
- [[Multi-Scale Lens Architecture]] -- Hierarchical perceptual encoding
