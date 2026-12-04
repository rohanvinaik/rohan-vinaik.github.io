---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Society of Mind, Orthogonal Ternary Projection]
---

# ARC System Architecture

## The Seven Parallel Systems for Constraint-Navigating Intelligence

**Version**: 1.0
**Date**: January 2026

---

## Overview

The ARC solver operates as seven parallel systems that simultaneously contribute to task solving. This is not a sequential pipeline where one system hands off to the next—it is a **concurrent architecture** where all systems process the same input and their outputs are fused to produce solutions.

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                        THE SEVEN PARALLEL SYSTEMS                            │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│                              INPUT TASK                                      │
│                                  │                                           │
│        ┌─────────────────────────┼─────────────────────────┐                │
│        │           │             │             │           │                │
│        ▼           ▼             ▼             ▼           ▼                │
│   ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐              │
│   │  VIBES  │ │  DELTA  │ │PRIMITIVE│ │ LEXICON │ │ GRAMMAR │              │
│   │ System  │ │ System  │ │ System  │ │ System  │ │ System  │              │
│   └────┬────┘ └────┬────┘ └────┬────┘ └────┬────┘ └────┬────┘              │
│        │           │             │             │           │                │
│        └───────────┴──────┬──────┴─────────────┴───────────┘                │
│                           │                                                  │
│                           ▼                                                  │
│              ┌─────────────────────────┐                                    │
│              │   SOCIETY OF MIND       │◀──┐                                │
│              │   (Orchestration)       │   │                                │
│              └───────────┬─────────────┘   │                                │
│                          │                 │                                │
│                          ▼                 │                                │
│              ┌─────────────────────────┐   │                                │
│              │  PRIMITIVE SUGGESTION   │───┘                                │
│              │  (New primitive birth)  │                                    │
│              └───────────┬─────────────┘                                    │
│                          │                                                  │
│                          ▼                                                  │
│                      OUTPUT SOLUTION                                        │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**The key insight**: Each system answers a different question about the task. The Vibes System asks "What kind of task is this?" The Delta System asks "What transformation is needed?" The Primitive System asks "What operations are available?" Together, their answers constrain the solution space until only viable candidates remain.

---

## System 1: The "Vibes" System (Perceptual Decomposition)

### 1.1 Purpose

The Vibes System performs **multi-scale perceptual analysis** of input/output grids to characterize the *kind* of task before attempting to solve it. It answers: "What are the salient features at each scale?"

### 1.2 The Four Scales

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                          FOUR PERCEPTUAL SCALES                              │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   PIXEL (1×1)          LOCAL (3×3)         REGIONAL           GLOBAL        │
│   ┌───┐                ┌───────┐           (objects)          (whole)       │
│   │ ● │                │ ● ● ● │           ┌───────┐         ┌───────────┐  │
│   └───┘                │ ● ○ ● │           │ ████  │         │ ░░░░░░░░░ │  │
│                        │ ● ● ● │           │  ██   │         │ ░░░░░░░░░ │  │
│   Individual           └───────┘           │   █   │         │ ░░░░░░░░░ │  │
│   cell color           Neighborhood        └───────┘         └───────────┘  │
│   and position         patterns            Connected          Symmetry,     │
│                        (edges, etc.)       components         periodicity   │
│                                                                              │
│   Examples:            Examples:           Examples:          Examples:      │
│   • Set cell color     • Edge detection    • Move object      • Reflect grid │
│   • Flip single bit    • Local smoothing   • Fill interior    • Tile pattern │
│   • Count occurrences  • Pattern matching  • Object gravity   • Global swap  │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 1.3 Scale Discrimination

For each input-output pair, the system computes **scale discrimination scores**—how much did each scale change?

```python
@dataclass
class ScaleDiscrimination:
    pixel_delta: float    # e.g., 0.15 (few pixels changed)
    local_delta: float    # e.g., 0.08 (neighborhoods similar)
    regional_delta: float # e.g., 0.72 (objects moved/changed)
    global_delta: float   # e.g., 0.23 (some symmetry change)

# Interpretation: This task primarily operates at REGIONAL scale
# → Route to object-manipulation primitives
```

### 1.4 Routing to Holographic Solution Space

The scale with highest discrimination determines the **primary routing**:

```
High PIXEL delta    → Route to pixel-level primitives (set_color, flip)
High LOCAL delta    → Route to neighborhood primitives (edge_detect, smooth)
High REGIONAL delta → Route to object primitives (move, fill, gravity)
High GLOBAL delta   → Route to whole-grid primitives (reflect, tile, symmetry)
```

This routing narrows the primitive search space by 60-80% before synthesis begins.

### 1.5 Implementation Location

- **Primary**: `src/encoding/scale_context.py` - ScaleContext dataclass
- **Encoding**: `src/encoding/delta_encoder.py` - Multi-scale delta computation
- **Routing**: `src/routing/semantic_router.py` - Scale-based decisions

---

## System 2: The Input-Output Delta System

### 2.1 Purpose

The Delta System computes **transformation signatures** that capture what changed between input and output, abstracting away the specific content.

### 2.2 The Transformation Eigenvector Concept

For each training example, we compute:

```
Δᵢ = Encode(Outputᵢ) - Encode(Inputᵢ)
```

A valid ARC solution requires that all examples share the **same transformation**:

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                    TRANSFORMATION EIGENVECTOR                                │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   Example 1:  Input₁ ──┐                  ┌── Output₁                        │
│                        │                  │                                  │
│   Example 2:  Input₂ ──┼── Δ (common) ───┼── Output₂                        │
│                        │                  │                                  │
│   Example 3:  Input₃ ──┘                  └── Output₃                        │
│                                                                              │
│   The Δ that makes all examples consistent is the "eigenvector"             │
│   of the transformation—the direction through HDC space that                │
│   characterizes this specific change.                                        │
│                                                                              │
│   Consistency check:                                                         │
│   cosine(Δ₁, Δ₂) > 0.8  AND  cosine(Δ₂, Δ₃) > 0.8  → Valid task            │
│   Otherwise → Task may require example-specific handling                     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 2.3 Atomic Corrections

The delta can be decomposed into atomic corrections:

```
Full Δ = Δ_color + Δ_position + Δ_shape + Δ_topology

Each component represents a specific type of change:
• Δ_color: Pixels changed color but not position
• Δ_position: Elements moved but kept properties
• Δ_shape: Boundaries changed
• Δ_topology: Connectivity changed
```

Primitives that reduce specific delta components are prioritized:

```
If Δ_position is dominant:
    Prioritize: translate, shift, gravity, slide
    Deprioritize: recolor, reshape

If Δ_color is dominant:
    Prioritize: recolor, swap_colors, palette_shift
    Deprioritize: translate, rotate
```

### 2.4 Delta Reduction as Progress Metric

During synthesis, we measure progress by delta reduction:

```
Initial: ||Δ|| = 1.0 (full difference)
After primitive 1: ||Δ'|| = 0.7 (30% reduction)
After primitive 2: ||Δ''|| = 0.3 (57% additional reduction)
After primitive 3: ||Δ'''|| = 0.0 (solved!)

If ||Δ| increases after a primitive → Wrong direction, backtrack
```

### 2.5 Implementation Location

- **Primary**: `src/encoding/delta_encoder.py` - DeltaEncoder class
- **Dataclass**: `src/encoding/delta_encoder.py` - DeltaEncoding
- **Usage**: `src/synthesis/multi_stage_synthesizer.py` - Delta-guided synthesis

---

## System 3: The Primitive System

### 3.1 Purpose

The Primitive System provides the **vocabulary of reality**—the atomic operations that can be composed to form any ARC transformation.

### 3.2 The 8 Semantic Banks

Primitives are organized into 8 semantic families (banks):

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                        8 SEMANTIC BANKS                                      │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   Bank 0: MOVEMENT        Bank 1: ROTATION       Bank 2: SCALING            │
│   ├── translate           ├── rot90              ├── upscale_2x             │
│   ├── shift_row           ├── rot180             ├── downscale_2x           │
│   ├── slide_to_edge       ├── flip_h             ├── crop                   │
│   └── gravity             ├── flip_v             └── pad                    │
│                           └── transpose                                      │
│                                                                              │
│   Bank 3: CREATION        Bank 4: COLOR          Bank 5: STRUCTURE          │
│   ├── draw_line           ├── recolor            ├── segment_objects        │
│   ├── fill_region         ├── swap_colors        ├── merge_adjacent         │
│   ├── stamp_pattern       ├── palette_shift      ├── connect_points         │
│   └── extend_line         └── invert_colors      └── split_object           │
│                                                                              │
│   Bank 6: CONDITIONAL     Bank 7: COMPOSITION                               │
│   ├── if_color_then       ├── overlay                                       │
│   ├── if_size_then        ├── sequence                                      │
│   ├── pattern_match       ├── tile                                          │
│   └── select_by_property  └── repeat                                        │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 3.3 Primitive Metadata

Each primitive carries metadata for routing and learning:

```python
@dataclass
class PrimitiveMetadata:
    name: str
    primary_scale: Scale      # PIXEL, LOCAL, REGIONAL, GLOBAL
    primary_lens: Lens        # COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL
    secondary_scales: Set[Scale]
    secondary_lenses: Set[Lens]

    # Learning statistics
    usage_count: int          # How often tried
    success_count: int        # How often succeeded
    confidence: float         # success_count / usage_count

    # Lifecycle tracking
    born_at_epoch: int        # When created
    last_used_epoch: int      # When last successful
    is_core: bool             # Core primitives can't die
```

### 3.4 RPN Stack-Based Execution

Primitives execute on a **Reverse Polish Notation stack**:

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                        RPN STACK EXECUTION                                   │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   Decomposition: [find_objects, select_largest, fill_interior]              │
│                                                                              │
│   Step 1: find_objects                                                       │
│   ┌─────────────────┐                                                       │
│   │ Stack:          │  Input grid → [List of objects]                       │
│   │ [objects]       │                                                       │
│   └─────────────────┘                                                       │
│                                                                              │
│   Step 2: select_largest                                                     │
│   ┌─────────────────┐                                                       │
│   │ Stack:          │  Pop objects → Push largest object                    │
│   │ [largest_obj]   │                                                       │
│   └─────────────────┘                                                       │
│                                                                              │
│   Step 3: fill_interior                                                      │
│   ┌─────────────────┐                                                       │
│   │ Stack:          │  Pop object → Fill its interior → Push grid           │
│   │ [result_grid]   │                                                       │
│   └─────────────────┘                                                       │
│                                                                              │
│   Final: Stack top is the output grid                                        │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 3.5 Birth and Death Dynamics

Primitives have lifecycles:

```
BIRTH: When a pattern is detected frequently and promoted from spoke
       Requirements: 10+ successes, 0.85+ confidence, 3+ distinct hubs

DEATH: When a primitive goes unused and loses confidence
       Triggers: 50+ epochs since last use, <0.1 confidence
       Exception: Core primitives (is_core=True) never die
```

### 3.6 Implementation Location

- **Registry**: `src/primitives/primitive_registry.py`
- **Executor**: `src/transformation/primitive_executor.py`
- **Types**: `src/transformation/primitive_types.py`

---

## System 4: Primitive Suggestion/Creation

### 4.1 Purpose

When existing primitives cannot solve a task, the system attempts to **propose new primitives** that would complete the solution.

### 4.2 Near-Miss Analysis for Proposals

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                    PRIMITIVE SUGGESTION FLOW                                 │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   Near-miss solution achieves 85% accuracy                                   │
│                           │                                                  │
│                           ▼                                                  │
│   ┌─────────────────────────────────────────┐                               │
│   │        ANALYZE ERROR PATTERN            │                               │
│   │  • 12 pixels wrong in bottom-right      │                               │
│   │  • Pattern: unfilled interior region    │                               │
│   │  • No existing primitive handles this   │                               │
│   └─────────────────────────────────────────┘                               │
│                           │                                                  │
│                           ▼                                                  │
│   ┌─────────────────────────────────────────┐                               │
│   │        PROPOSE NEW PRIMITIVE            │                               │
│   │  Name: gen_fill_corner_region           │                               │
│   │  Operation: Fill connected region in    │                               │
│   │             specified corner            │                               │
│   │  Args: {corner: 'bottom_right',         │                               │
│   │         color: infer}                   │                               │
│   └─────────────────────────────────────────┘                               │
│                           │                                                  │
│                           ▼                                                  │
│   ┌─────────────────────────────────────────┐                               │
│   │        VALIDATE TASK-AGNOSTICALLY       │                               │
│   │  • Does it generalize beyond this task? │                               │
│   │  • Test on other tasks with similar     │                               │
│   │    error patterns                       │                               │
│   │  • If valid: Register permanently       │                               │
│   │  • If not: Use as gen_* temporary       │                               │
│   └─────────────────────────────────────────┘                               │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 4.3 Generated Primitive Normalization

Temporary `gen_*` primitives are normalized before storage:

```python
GEN_TRANSLATIONS = {
    'gen_fill_contained': 'fill_interior',
    'gen_attract_left': 'gravity',
    'gen_slide_to_edge': 'slide_to_boundary',
    'gen_corner_fill': 'fill_quadrant',
}

# If no translation exists, attempt permanent registration
# if passes task-agnostic validation
```

### 4.4 Primitive Birth Requirements

For a generated primitive to become permanent:

| Requirement | Threshold | Rationale |
|-------------|-----------|-----------|
| Success count | ≥ 10 | Proven useful |
| Confidence | ≥ 0.85 | Reliable |
| Hub diversity | ≥ 3 | Not task-specific |
| Task-agnostic test | Pass | Generalizes |

### 4.5 Implementation Location

- **Near-miss**: `src/learning/near_miss_analyzer.py`
- **Normalization**: `src/orchestration/discovery.py` → `_normalize_generated_primitives`
- **Birth logic**: `src/primitives/primitive_registry.py` → birth/death dynamics

---

## System 5: The Encoded Lexicon

### 5.1 Purpose

The Encoded Lexicon stores **solved task decompositions** in a structure that enables efficient retrieval and reuse—a "cassette system" for solution templates.

### 5.2 Hub-and-Spoke Architecture

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                      HUB-AND-SPOKE LEXICON                                   │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   HUBS: Canonical, crystallized solutions                                    │
│   SPOKES: Learned variations/fixes attached to hubs                          │
│                                                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                                                                     │   │
│   │       ○───────── Hub_1: [rotate_90, fill_interior]                 │   │
│   │      /│\                                                            │   │
│   │     / │ \       Spoke_1a: [rotate_90, fill_interior, recolor]      │   │
│   │    ●  ●  ●      Spoke_1b: [rotate_90, fill_interior, crop]         │   │
│   │                                                                     │   │
│   │       ○───────── Hub_2: [segment, gravity, merge]                  │   │
│   │       │                                                             │   │
│   │       ●         Spoke_2a: [segment, gravity, merge, clean_edges]   │   │
│   │                                                                     │   │
│   │       ○───────── Hub_3: [find_pattern, tile]                       │   │
│   │      /│\                                                            │   │
│   │     / │ \       Spoke_3a: [find_pattern, tile, pad]                │   │
│   │    ●  ●  ●      Spoke_3b: [find_pattern, tile, crop]               │   │
│   │                 Spoke_3c: [find_pattern, tile, recolor]            │   │
│   │                                                                     │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                              │
│   PROMOTION: Spoke patterns that succeed across 3+ hubs become              │
│              new registered primitives                                       │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 5.3 Merkle-Tree Ordered Operations

Decompositions form a Merkle-tree structure where shared prefixes indicate shared structure:

```
Hub_1: [A, B, C] → Hash: abc123
Hub_2: [A, B, D] → Hash: abd456
Hub_3: [A, E, F] → Hash: aef789

Shared prefix [A] clusters Hub_1, Hub_2, Hub_3
Shared prefix [A, B] clusters Hub_1, Hub_2

This enables O(log N) lookup for similar solutions
```

### 5.4 Cassette-Style Solution Reuse

When encountering a new task:

```
1. Encode new task as HDC vector
2. Find most similar hubs via cosine similarity
3. Retrieve their decompositions as "cassettes"
4. Apply cassettes directly or use as starting points
5. If cassette achieves 100%: Done
6. If cassette achieves >75%: Try spoke variations
7. If cassette fails: Fall back to synthesis
```

### 5.5 HDC Matching Process

```python
# Query the lexicon
def find_similar_solutions(task_delta: SparseVector) -> List[Hub]:
    similarities = []
    for hub in all_hubs:
        sim = cosine_similarity(task_delta, hub.vector)
        similarities.append((hub, sim))

    # Return top-5 most similar
    return sorted(similarities, key=lambda x: -x[1])[:5]
```

### 5.6 Implementation Location

- **Hub-Spoke**: `src/lexicon/hub_spoke_lexicon.py`
- **Task signatures**: `src/lexicon/task_lexicon.py`
- **Tier organization**: `src/lexicon/tier_lexicon.py`
- **Storage**: `data/task_lexicon.json`

---

## System 6: The Grammar System

### 6.1 Purpose

The Grammar System provides **set-theoretic operations** for composing primitives—analogous to how grammar rules compose words into sentences in NLP.

### 6.2 Primitives as Words, Grammar as Syntax

```
NLP Analogy:
  Words:    [cat, the, sat, mat, on]
  Grammar:  Det + N + V + Prep + Det + N
  Sentence: "The cat sat on the mat"

ARC Analogy:
  Primitives: [find_objects, select_largest, fill_interior, translate]
  Grammar:    Detection → Selection → Modification → Movement
  Solution:   [find_objects, select_largest, fill_interior, translate]
```

### 6.3 Constraint Types

```python
class ConstraintType(Enum):
    SHAPE = "shape"           # Grid dimensions must match
    COLOR = "color"           # Color palette constraints
    SYMMETRY = "symmetry"     # Preserves symmetry properties
    LOCALITY = "locality"     # Only affects local region
    INVERTIBLE = "invertible" # Primitive has an inverse

# Primitives annotated with constraints they satisfy/require
# Enables pruning impossible compositions
```

### 6.4 Set Operations on Primitives

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                    SET OPERATIONS ON PRIMITIVES                              │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   Given constraint requirements for a task:                                  │
│                                                                              │
│   Required:  {preserves_shape, affects_color}                               │
│   Forbidden: {changes_dimensions}                                            │
│                                                                              │
│   Available primitives with constraints:                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │  recolor:        {preserves_shape, affects_color}         ✓ Valid   │   │
│   │  swap_colors:    {preserves_shape, affects_color}         ✓ Valid   │   │
│   │  upscale_2x:     {changes_dimensions, preserves_color}    ✗ Invalid │   │
│   │  translate:      {preserves_shape, preserves_color}       ✗ Invalid │   │
│   │  fill_interior:  {preserves_shape, affects_color}         ✓ Valid   │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                              │
│   Result: {recolor, swap_colors, fill_interior} are valid candidates        │
│                                                                              │
│   Set operations:                                                            │
│   UNION:        Primitives satisfying constraint A OR B                      │
│   INTERSECTION: Primitives satisfying constraint A AND B                     │
│   DIFFERENCE:   Primitives satisfying A but NOT B                            │
│   COMPLEMENT:   All primitives NOT satisfying constraint A                   │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 6.5 Ordering Constraints

Grammar rules specify valid orderings:

```
Rule: Detection primitives must precede selection primitives
      find_objects → select_* (valid)
      select_* → find_objects (invalid)

Rule: Movement primitives typically follow modification
      fill_interior → translate (valid)
      translate → fill_interior (less common, deprioritized)

Rule: Composition primitives typically come last
      [any sequence] → tile/repeat (valid)
      tile → [other primitives] (unusual)
```

### 6.6 Implementation Location

- **Set operations**: `src/grammar/set_operations.py`
- **Constraint definitions**: `src/grammar/constraint_types.py`
- **Integration**: `src/synthesis/decomposition_planner.py`

---

## System 7: Society of Mind Cross-Scale Orchestration

### 7.1 Purpose

The Society of Mind coordinates all other systems through **multi-agent collaboration**—multiple specialized networks that process input independently and negotiate consensus.

### 7.2 The 8 Mutual-Teaching Networks

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                      SOCIETY OF MIND                                         │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   ┌───────────────┐     ┌───────────────┐     ┌───────────────┐             │
│   │   TEMPORAL    │◀───▶│   SEQUENCE    │◀───▶│    K-LINES    │             │
│   │  "When in     │     │  "What comes  │     │  "Seen this   │             │
│   │   sequence?"  │     │   next?"      │     │   before?"    │             │
│   └───────┬───────┘     └───────┬───────┘     └───────┬───────┘             │
│           │                     │                     │                      │
│           ▼                     ▼                     ▼                      │
│   ┌───────────────┐     ┌───────────────┐     ┌───────────────┐             │
│   │    SPATIAL    │◀───▶│     CROSS     │◀───▶│    STORY      │             │
│   │  "Where does  │     │  "How do all  │     │  "What's the  │             │
│   │   it apply?"  │     │   relate?"    │     │   narrative?" │             │
│   └───────┬───────┘     └───────┬───────┘     └───────┬───────┘             │
│           │                     │                     │                      │
│           ▼                     ▼                     ▼                      │
│   ┌───────────────┐     ┌───────────────┐     ┌───────────────┐             │
│   │   FIDELITY    │◀───▶│    CENSOR     │◀───▶│    COLOR      │             │
│   │  "How sure    │     │  "What NOT    │     │  "What color  │             │
│   │   are we?"    │     │   to try?"    │     │   changes?"   │             │
│   └───────────────┘     └───────────────┘     └───────────────┘             │
│                                                                              │
│   Bidirectional arrows = Mutual teaching connections                         │
│   Networks that agree strengthen their connection                            │
│   Networks that disagree productively = creative insight                     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 7.3 Network Responsibilities

| Network | Question | Input | Output |
|---------|----------|-------|--------|
| **Temporal** | "When in the sequence?" | Current decomposition | Position predictions |
| **Sequence** | "What comes next?" | Last primitive | Next primitive probabilities |
| **K-Lines** | "Seen this before?" | Current pattern | Pattern completions |
| **Spatial** | "Where does it apply?" | Grid regions | Region-primitive associations |
| **Cross** | "How do insights relate?" | All network outputs | Unified predictions |
| **Story** | "What's the narrative?" | Task archetype | Story template matches |
| **Fidelity** | "How confident?" | All predictions | Confidence scores |
| **Censor** | "What to avoid?" | Context | Suppression weights |
| **Color** | "What color changes?" | Color patterns | Color primitive suggestions |

### 7.4 Collision Dynamics

Networks produce proposals that "collide" in a fusion zone:

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                      COLLISION DYNAMICS                                      │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   Network proposals (each predicts next primitive):                          │
│   ┌────────────────────────────────────────────────────────────────────┐    │
│   │  Temporal:  [translate: 0.7, rotate: 0.2, fill: 0.1]               │    │
│   │  Sequence:  [translate: 0.5, fill: 0.3, rotate: 0.2]               │    │
│   │  K-Lines:   [translate: 0.8, gravity: 0.2]                         │    │
│   │  Story:     [translate: 0.6, slide: 0.4]                           │    │
│   └────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│   Alignment calculation:                                                     │
│   alignment = mean(cosine(proposal_i, proposal_j) for all pairs)            │
│   alignment = 0.65 → INTERFERENCE ZONE                                      │
│                                                                              │
│   ┌────────────────────────────────────────────────────────────────────┐    │
│   │  alignment < 0.3:  DESTRUCTIVE  →  Noise, backtrack                │    │
│   │  0.3 < alignment < 0.7:  INTERFERENCE  →  Creative exploration     │    │
│   │  alignment > 0.7:  CONSTRUCTIVE  →  Consensus, proceed             │    │
│   └────────────────────────────────────────────────────────────────────┘    │
│                                                                              │
│   Result: translate wins with high confidence, but explore fill as backup   │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 7.5 The Interference Zone

The **interference zone** (0.3 < alignment < 0.7) is where creativity happens:

- Networks disagree enough to be interesting (surprise > 0)
- Networks agree enough to be coherent (sensibility > 0)
- Combined effect generates novel insights

The system actively seeks the interference zone rather than forcing premature consensus.

### 7.6 Cross-Dimensional Coordinator

The coordinator aggregates all network outputs:

```python
class DimensionalCoordinator:
    def predict(self, context: DimensionalContext) -> List[Tuple[str, float, str]]:
        temporal_preds = self.temporal.predict(context)
        spatial_preds = self.spatial.predict(context)
        fidelity_preds = self.fidelity.predict(context)
        sequence_preds = self.sequence.predict(context)
        kline_preds = self.klines.predict(context)

        # Fuse via cross-dimensional network
        unified = self.cross.fuse(
            temporal=temporal_preds,
            spatial=spatial_preds,
            fidelity=fidelity_preds,
            sequence=sequence_preds,
            klines=kline_preds
        )

        # Apply censor suppression
        censored = self.censor.apply(unified, context)

        return censored  # List of (primitive, score, source_network)
```

### 7.7 Reference: relational-ai Implementation

The Society of Mind design draws from the `relational-ai` system at `/Users/rohanvinaik/relational-ai`, which implements a similar multi-agent architecture for NLP:

- 8 specialized networks with mutual teaching
- Collision dynamics for creative fusion
- K-line memory for pattern retrieval
- Cross-dimensional coordination

The key insight transferred: **intelligence emerges from specialist interaction, not monolithic processing.**

### 7.8 Implementation Location

- **Coordinator**: `src/learning/dimensions/coordinator.py`
- **Society**: `src/patterns/society_of_mind.py`
- **K-Lines**: `src/patterns/klines.py`
- **Sequence**: `src/patterns/sequence_network.py`
- **Censor**: `src/learning/censor_network.py`
- **Story**: `src/learning/story_network.py`

---

## 8. Integration: How Systems Interoperate

### 8.1 Full Pipeline Flow

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                        FULL INTEGRATED PIPELINE                              │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   INPUT TASK (I/O pairs)                                                     │
│        │                                                                     │
│        ▼                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ [VIBES] Multi-scale perceptual analysis                             │   │
│   │         → ScaleContext: primary_scale=REGIONAL, primary_lens=SHAPE  │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│        │                                                                     │
│        ▼                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ [DELTA] Transformation signature computation                         │   │
│   │         → DeltaEncoding: bank_profile=[0.1, 0.8, 0.0, 0.3, ...]    │   │
│   │         → Detected primitives: {rotate: 0.7, translate: 0.4}       │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│        │                                                                     │
│        ▼                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ [GRAMMAR] Constraint analysis and ordering rules                     │   │
│   │           → Required: {preserves_shape}                              │   │
│   │           → Ordering: Detection → Selection → Modification           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│        │                                                                     │
│        ▼                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ [PRIMITIVES] Candidate selection based on routing + grammar          │   │
│   │              → Allowed: {find_objects, select_by_color, rotate_90}  │   │
│   │              → Banned: {upscale, crop} (violates preserves_shape)   │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│        │                                                                     │
│        ▼                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ [LEXICON] Solution lookup and template matching                      │   │
│   │           → Similar hub found: [find_objects, rotate_90]            │   │
│   │           → Similarity: 0.82                                         │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│        │                                                                     │
│        ├────────────────────────────────────────────────────────────────┐   │
│        ▼                                                                │   │
│   ┌─────────────────────────────────────────────────────────────────┐  │   │
│   │ [SoM] Society of Mind consensus                                 │  │   │
│   │       → Temporal: position 2 likely                             │  │   │
│   │       → Sequence: rotate_90 → fill likely                       │  │   │
│   │       → K-Lines: pattern match confirms                         │  │   │
│   │       → Censor: no suppressions apply                           │  │   │
│   │       → Consensus: [find_objects, rotate_90, fill_interior]     │  │   │
│   └─────────────────────────────────────────────────────────────────┘  │   │
│        │                                                                │   │
│        ▼                                                                │   │
│   ┌─────────────────────────────────────────────────────────────────┐  │   │
│   │ EXECUTE & EVALUATE                                               │  │   │
│   │ → Accuracy: 92% (near-miss)                                      │  │   │
│   └─────────────────────────────────────────────────────────────────┘  │   │
│        │                                                                │   │
│        ▼                                                                │   │
│   ┌─────────────────────────────────────────────────────────────────┐  │   │
│   │ [SUGGESTION] Analyze near-miss, propose fix                      │◀─┘   │
│   │              → Error: 8 pixels unfilled in corner                │       │
│   │              → Proposed: add fill_quadrant primitive             │       │
│   │              → Retry with augmented decomposition                │       │
│   └─────────────────────────────────────────────────────────────────┘       │
│        │                                                                     │
│        ▼                                                                     │
│   OUTPUT: [find_objects, rotate_90, fill_interior, fill_quadrant]           │
│           Accuracy: 100% → Crystallize to lexicon                            │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 8.2 System Coupling Points

| From System | To System | Data Passed |
|-------------|-----------|-------------|
| **Vibes** → **Delta** | ScaleContext | Which scales to emphasize in delta |
| **Vibes** → **Primitives** | RoutingDecision | Which primitives are valid |
| **Delta** → **Lexicon** | Transformation vector | For similarity matching |
| **Delta** → **SoM** | Bank profile | For network predictions |
| **Grammar** → **Primitives** | Constraint set | Which primitives are valid |
| **Grammar** → **SoM** | Ordering rules | For sequence predictions |
| **Lexicon** → **Primitives** | Candidate decompositions | Starting points |
| **Primitives** → **SoM** | Candidate list | For consensus voting |
| **SoM** → **Suggestion** | Near-miss analysis | Error patterns |
| **Suggestion** → **Primitives** | New primitives | Expanded vocabulary |
| **All** → **Lexicon** | Discoveries | For storage and learning |

### 8.3 Critical Dependencies

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                    CRITICAL DEPENDENCIES                                     │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   MUST happen before synthesis:                                              │
│   • Delta encoding (transformation signature required)                       │
│   • Vibes analysis (scale context required)                                  │
│   • Grammar constraint check (validity filter required)                      │
│                                                                              │
│   CAN happen in parallel:                                                    │
│   • Lexicon lookup                                                           │
│   • SoM network predictions                                                  │
│   • Censor queries                                                           │
│                                                                              │
│   MUST happen after evaluation:                                              │
│   • Primitive suggestion (needs error pattern)                               │
│   • Learning updates (needs outcome)                                         │
│   • Lexicon crystallization (needs verified solution)                        │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 9. Design Rationale

### 9.1 Why Parallel Over Sequential?

A sequential pipeline would be:
```
Vibes → Delta → Grammar → Primitives → Lexicon → SoM → Output
```

Problems with sequential:
- Early errors propagate without correction
- No feedback between stages
- Missed opportunities for cross-system insight

Parallel allows:
- Mutual correction (SoM can override bad routing)
- Multiple perspectives on same input
- Productive disagreement (interference zone)

### 9.2 Why Elimination Over Selection?

Direct selection requires knowing the answer. Elimination requires only knowing what's **not** the answer.

Given 500 primitives:
- Selection: P(correct | features) ≈ 0.002 initially
- Elimination: P(incorrect | features) ≈ 0.6 (confident elimination)

After eliminating 60%: 200 remaining, P(correct) ≈ 0.005
After eliminating another 60%: 80 remaining, P(correct) ≈ 0.0125
...and so on

Elimination compounds; selection doesn't.

### 9.3 Why Teaching Over Training?

Training (in the ML sense) implies:
- Large datasets
- Gradient optimization
- Implicit learning
- Black-box behavior

Teaching implies:
- Curriculum design
- Few examples
- Explicit feedback
- Interpretable learning

This system is taught, not trained. Each discovery explicitly updates learning networks with interpretable rules.

### 9.4 Why This Isn't an LLM?

Language models:
- Predict next token
- Learn statistical patterns
- Require massive data
- Opaque reasoning

This system:
- Constructs programs
- Learns compositional rules
- Requires hundreds of examples
- Transparent decompositions

The mechanisms are fundamentally different. This is a **symbolic-connectionist hybrid** using HDC for representation and explicit rules for reasoning.

---

## Quick Reference

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                     SEVEN SYSTEMS QUICK REFERENCE                            │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  1. VIBES      │ Multi-scale perception    │ "What kind of task?"           │
│  2. DELTA      │ Transformation encoding   │ "What changed?"                │
│  3. PRIMITIVES │ Operation vocabulary      │ "What can we do?"              │
│  4. SUGGESTION │ New primitive birth       │ "What's missing?"              │
│  5. LEXICON    │ Solution storage          │ "Have we solved similar?"      │
│  6. GRAMMAR    │ Composition rules         │ "What orderings are valid?"    │
│  7. SoM        │ Multi-agent coordination  │ "What's the consensus?"        │
│                                                                              │
│  KEY FILES:                                                                  │
│  ──────────                                                                  │
│  Vibes:      src/encoding/scale_context.py                                  │
│  Delta:      src/encoding/delta_encoder.py                                  │
│  Primitives: src/primitives/primitive_registry.py                           │
│  Suggestion: src/learning/near_miss_analyzer.py                             │
│  Lexicon:    src/lexicon/hub_spoke_lexicon.py                               │
│  Grammar:    src/grammar/set_operations.py                                  │
│  SoM:        src/patterns/society_of_mind.py                                │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

*For theoretical foundations, see THEORY.md. For practical usage, see WALKTHROUGH.md.*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Society of Mind]] -- Seven parallel systems as concurrent agents
- [[Orthogonal Ternary Projection]] -- Constraint-guided elimination
