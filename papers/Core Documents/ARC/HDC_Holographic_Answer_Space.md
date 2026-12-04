---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Informational Zero, Multi-Scale Lens Architecture]
---

# Hyper-Dimensional Computing and the Holographic Answer Space

## A Theoretical Framework for Constrained Solution Synthesis in ARC Tasks

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [HDC Foundations](#2-hdc-foundations)
3. [Orthogonal Ternary Projection (OTP) Theory](#3-orthogonal-ternary-projection-otp-theory)
4. [The 8 Semantic Banks Architecture](#4-the-8-semantic-banks-architecture)
5. [The 4-Layer HDC Hierarchy](#5-the-4-layer-hdc-hierarchy)
6. [Multi-Scale Encoding Architecture](#6-multi-scale-encoding-architecture)
7. [Multi-Lens Encoding System](#7-multi-lens-encoding-system)
8. [The Holographic Answer Space Concept](#8-the-holographic-answer-space-concept)
9. [Primitive Scoring Hierarchy](#9-primitive-scoring-hierarchy)
10. [The Synthesis Pipeline Flow](#10-the-synthesis-pipeline-flow)
11. [Learning Networks Integration](#11-learning-networks-integration)
12. [Key Theoretical Insights](#12-key-theoretical-insights)

---

## 1. Introduction

The Abstraction and Reasoning Corpus (ARC) presents a fundamental challenge to artificial intelligence: solving visual reasoning tasks that require genuine abstraction rather than pattern matching. Traditional approaches face an exponential search space problem--with hundreds of possible transformation primitives and tasks requiring up to 130 sequential transformations, exhaustive search is computationally intractable.

This document describes a novel approach using **Hyper-Dimensional Computing (HDC)** combined with **Orthogonal Ternary Projection (OTP)** theory to create what we call the **Holographic Answer Space**--a mechanism for transforming exhaustive O(n^k) search into guided O(k log n) descent through principled elimination rather than selection.

The core insight is this: **it is easier to confidently eliminate impossibilities than to directly identify solutions**. By encoding transformations in high-dimensional space and exploiting the properties of sparse ternary vectors, we can eliminate entire families of primitives based on the "informational zeros" in our encodings--dimensions where silence itself becomes a powerful signal.

---

## 2. HDC Foundations

### 2.1 High-Dimensional Representation

Hyper-Dimensional Computing operates on vectors of typically 8,192 dimensions (D=8192). At these scales, several counterintuitive mathematical properties emerge:

**Mathematical Orthogonality via Hadamard Encoding**: Rather than relying on statistical near-orthogonality of random vectors (which would give cosine ≈ 0.02), this system uses **sparse Hadamard encoding** to achieve **exact mathematical orthogonality** (cosine = 0.0). Hadamard matrices H have the property H·H^T = n·I, meaning every row is exactly orthogonal to every other row.

**Why Hadamard, Not Random?**: For OTP theory to work optimally, "informational zeros" must be **clean signals**, not noisy approximations. With random vectors, a "zero" bank might have cosine ≈ 0.02 leakage. With Hadamard, zero means exactly zero—enabling the full power of the Monty Hall elimination effect.

**Noise Tolerance**: Information is distributed across all dimensions, so local corruption affects similarity computations minimally. This graceful degradation is essential for robust pattern matching.

**Capacity**: A single vector can store multiple items through bundling (superposition), with retrieval accuracy degrading gracefully as more items are added.

### 2.2 Core Operations

HDC uses three fundamental operations:

```
BINDING (XOR / Hadamard product):
  C = A ⊗ B
  Creates new vector dissimilar to both inputs
  Used for: Role-filler binding, creating associations

BUNDLING (Majority Vote / Addition):
  C = [A + B + C + ...]
  Creates vector similar to all inputs
  Used for: Set membership, superposition

PERMUTATION (Rotation / Shift):
  C = ρ(A)
  Creates dissimilar vector preserving structure
  Used for: Sequence encoding, position marking
```

### 2.3 Sparse Ternary Representation

Rather than using dense binary or continuous vectors, we employ **sparse ternary vectors** with values in {-1, 0, +1}:

```
Dense Binary:    [1, 0, 1, 1, 0, 0, 1, 0, ...]  (all positions active)
Sparse Ternary:  [0, 0, +1, 0, -1, 0, 0, +1, ...] (most positions zero)
```

Advantages of sparse ternary:

| Property | Dense Binary | Sparse Ternary |
|----------|--------------|----------------|
| Orthogonality | Implicit | Explicit (zeros = transparent) |
| Storage | O(D) bits | O(nnz) values |
| Similarity | Hamming distance | Ternary cosine |
| Semantics | Ambiguous zeros | Typed zeros |

The critical insight: **zeros in ternary representation are not absence of data, but explicit assertions of non-relevance**.

---

## 3. Orthogonal Ternary Projection (OTP) Theory

### 3.1 The Informational Zero

Traditional encoding systems treat zero as absence, negation, or null. OTP redefines zero as an **informational zero**--a deliberate marker of transparency and orthogonality that conveys structural meaning.

```
Binary Logic:     0 = "not 1" (ambiguous)
Ternary Logic:    0 = "unknown/indeterminate"
OTP:              0 = "this dimension is not relevant to this symbol"
```

This distinction is profound: when a transformation encoding has zero in a particular bank, it's not saying "I don't know about color transformations"--it's asserting "this is definitively not a color transformation."

### 3.2 The Monty Hall Analogy

OTP's elimination mechanism is analogous to the Monty Hall problem:

```
Initial State: 100 doors, prize behind 1
  - Random guess success: 1%

Host opens 98 empty doors:
  - Remaining 2 doors
  - Switch success: 99%

OTP Elimination:
  - Initial: 485 primitives
  - Zero in Bank 4 (COLOR): Eliminate ~60 color primitives
  - Zero in Bank 0 (MOVEMENT): Eliminate ~50 movement primitives
  - Remaining: ~375 primitives (23% eliminated)
  - Each elimination INCREASES confidence in remaining options
```

**Progressive revelation through elimination is more powerful than direct selection.**

### 3.3 Minority Channel SNR Advantage

A key property of OTP: **signal-to-noise ratio is higher in sparse channels**.

If a family of transformations typically has 5% activity in a particular bank:
- A single signal in that bank stands out dramatically
- The effective SNR scales as 1/sqrt(sparsity)
- Sparse channels are MORE discriminative, not less

This is the theoretical basis for the "holographic" property--quiet channels amplify signals.

### 3.4 Ternary Quantization Benefits

The system uses universal ternary quantization:

```python
def quantize_ternary(v: np.ndarray, threshold: float = 0.1) -> np.ndarray:
    """
    Continuous → Ternary: |v| < threshold → 0
                          v > threshold → +1
                          v < -threshold → -1
    """
    result = np.zeros_like(v, dtype=np.int8)
    result[v > threshold] = 1
    result[v < -threshold] = -1
    return result
```

Benefits:
- **Clean routing**: Bank activity is a bitmask, not floats
- **Fast similarity**: Integer operations, not floating point
- **Unambiguous signals**: No thresholding ambiguity at query time
- **Magnitude recovery**: Agreement counting at decode recovers strength

---

## 4. The 8 Semantic Banks Architecture

### 4.1 Bank Definitions

The 8192-dimensional vector space is partitioned into 8 semantic banks of 1024 dimensions each:

```
┌─────────────────────────────────────────────────────────────────────┐
│                    8 SEMANTIC BANKS (8192-D total)                  │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  Bank 0: MOVEMENT [dims 0-1023]                                     │
│    translate, slide, shift, move, displace                          │
│    "Things that change position without changing form"              │
│                                                                     │
│  Bank 1: ROTATION [dims 1024-2047]                                  │
│    rot90, rot180, rot270, transpose, hmirror, vmirror, dmirror      │
│    "Things that change orientation"                                 │
│                                                                     │
│  Bank 2: SCALING [dims 2048-3071]                                   │
│    upscale, downscale, crop, pad, resize, trim                      │
│    "Things that change size"                                        │
│                                                                     │
│  Bank 3: CREATION [dims 3072-4095]                                  │
│    draw, fill, stamp, paint, create_object, add_border              │
│    "Things that add new content"                                    │
│                                                                     │
│  Bank 4: COLOR [dims 4096-5119]                                     │
│    recolor, swap_colors, palette_shift, gradient, invert            │
│    "Things that change colors without changing structure"           │
│                                                                     │
│  Bank 5: STRUCTURE [dims 5120-6143]                                 │
│    segment, merge, connect, split, extract_objects                  │
│    "Things that change how objects relate to each other"            │
│                                                                     │
│  Bank 6: CONDITIONAL [dims 6144-7167]                               │
│    if_color, if_size, if_position, pattern_match, filter            │
│    "Things that apply transformations selectively"                  │
│                                                                     │
│  Bank 7: COMPOSITION [dims 7168-8191]                               │
│    overlay, sequence, repeat, tile, compose                         │
│    "Things that combine multiple operations"                        │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 4.2 Bank-to-Family Mapping

Each primitive belongs to one or more families, and each family has a primary bank:

```
FAMILY_BANK_MAP = {
    "MOVEMENT":    0,  # translate, slide, shift
    "ROTATION":    1,  # rot90, hmirror, transpose
    "SCALING":     2,  # upscale, downscale, crop
    "CREATION":    3,  # draw, fill, stamp
    "COLOR":       4,  # recolor, swap_colors
    "STRUCTURE":   5,  # segment, merge, connect
    "CONDITIONAL": 6,  # if_color, if_size
    "COMPOSITION": 7,  # overlay, sequence
}
```

### 4.3 Bank-Guided Elimination

The elimination mechanism:

```
Delta Encoding Analysis:
  Bank 0 (MOVEMENT):    0.72 (active)
  Bank 1 (ROTATION):    0.00 (ZERO!)     ← Informational zero
  Bank 2 (SCALING):     0.45 (active)
  Bank 3 (CREATION):    0.00 (ZERO!)     ← Informational zero
  Bank 4 (COLOR):       0.00 (ZERO!)     ← Informational zero
  Bank 5 (STRUCTURE):   0.31 (active)
  Bank 6 (CONDITIONAL): 0.15 (weak)
  Bank 7 (COMPOSITION): 0.00 (ZERO!)     ← Informational zero

Elimination Result:
  - Bank 1 ZERO → Eliminate ROTATION family (35 primitives)
  - Bank 3 ZERO → Eliminate CREATION family (45 primitives)
  - Bank 4 ZERO → Eliminate COLOR family (60 primitives)
  - Bank 7 ZERO → Eliminate COMPOSITION family (30 primitives)

  Total eliminated: 170 primitives (35% of 485)
  Remaining search space: 315 primitives
```

**The key insight: zeros are confident eliminations, not missing data.**

---

## 5. The 4-Layer HDC Hierarchy

### 5.1 Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                HDC ENCODING HIERARCHY (OTP-Enhanced)                │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   LAYER 0: GROUND SYMBOLS ("Basement Level")                        │
│   ──────────────────────────────────────────                        │
│   NOT transformations--proper nouns/reference points                │
│   • Iteration counts: 1, 2, 3, N                                    │
│   • Simple shapes: square, line, L-shape, cross                     │
│   • Background/noise signature (task-specific "black")              │
│   • Empty grid, full grid, random noise reference                   │
│                                                                     │
│   Purpose: Grounding layer for relational primitives                │
│   OTP Role: The "null space" against which signals are measured     │
│                                                                     │
│   LAYER 1: DIRECT ENCODING (Appearance)                             │
│   ─────────────────────────────────────                             │
│   • Pixel-level features (color at position)                        │
│   • Motif-level features (local 3x3 patterns)                       │
│   • Shape-level features (connected components, bounding boxes)     │
│   • Grid-level features (dimensions, symmetry, density)             │
│                                                                     │
│   Banks: COLOR | SHAPE | TOPOLOGY | GESTALT (per scale)             │
│   OTP Role: Each bank is a measurement channel with transparency    │
│                                                                     │
│   LAYER 2: DELTA ENCODING (Transformation)                          │
│   ─────────────────────────────────────────                         │
│   • Δ = Encode(Output) - Encode(Input)                              │
│   • Captures WHAT CHANGED, not what exists                          │
│   • Bank-specific deltas reveal transformation type                 │
│                                                                     │
│   KEY INSIGHT: Zero delta in a bank = transformation ORTHOGONAL     │
│   to that bank's concerns. This is an INFORMATIONAL ZERO.           │
│                                                                     │
│   LAYER 3: LEXICON ENCODING (Solutions)                             │
│   ──────────────────────────────────────                            │
│   • Bundle(Delta, Direct, PrimitiveStack)                           │
│   • Each TaskSignature is a complete "reference hologram"           │
│   • Query new task against lexicon via similarity                   │
│                                                                     │
│   LAYER 4: FAMILY ENCODING (Theoretical Reference)                  │
│   ─────────────────────────────────────────────────                 │
│   • Bundle ALL tasks of a family into single hologram               │
│   • The "smear" reveals family-level structure                      │
│   • EMPTY BANKS become routing signals                              │
│   • SPARSE BANKS have amplified discriminative power                │
│                                                                     │
│   OTP Role: Family encoding is the primary application of           │
│   informational zeros. A family quiet in COLOR = "not color task"   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 5.2 Layer 0: Ground Symbols

Ground symbols provide the coordinate system for all other encodings:

```
┌─────────────────────────────────────────────────────────────────────┐
│                     LAYER 0: GROUND SYMBOLS                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   NUMERIC GROUND (for iteration/counting)                           │
│   ─────────────────────────────────────                             │
│   N_1, N_2, N_3, N_4, N_5, ..., N_max                               │
│   Orthogonal basis vectors for "how many times"                     │
│                                                                     │
│   SHAPE GROUND (for object creation/recognition)                    │
│   ──────────────────────────────────────────────                    │
│   S_point, S_line_h, S_line_v, S_line_d1, S_line_d2                 │
│   S_square, S_rectangle, S_L, S_T, S_cross, S_corner                │
│   Orthogonal basis vectors for "what shape"                         │
│                                                                     │
│   REFERENCE GROUND (for spatial/relational reasoning)               │
│   ─────────────────────────────────────────────────                 │
│   R_empty (the null grid--all zeros)                                │
│   R_full (the saturated grid--all ones)                             │
│   R_noise (random baseline--expected noise floor)                   │
│   R_background (task-specific "black"--ignored color)               │
│                                                                     │
│   AXIS GROUND (for transformation directions)                       │
│   ──────────────────────────────────────────                        │
│   A_horizontal, A_vertical, A_diagonal_1, A_diagonal_2              │
│   A_center, A_corner_TL, A_corner_TR, A_corner_BL, A_corner_BR      │
│                                                                     │
│   OTP Properties (Hadamard Encoding):                               │
│   • All ground symbols are EXACTLY ORTHOGONAL (cosine = 0.0)        │
│   • Uses scipy.linalg.hadamard() for mathematical orthogonality    │
│   • They form the COORDINATE SYSTEM for higher encodings            │
│   • Projecting any encoding onto ground gives "ground truth"        │
│   • The noise reference R_noise enables SNR computation             │
│   • Zero cosine (not ≈0.02) enables clean OTP bank elimination      │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 5.3 Layer 1: Direct Encoding

Direct encoding captures **what the grid looks like** at multiple scales:

```python
def encode_direct(grid: np.ndarray) -> SparseVector:
    """
    Layer 1: Encode grid appearance across scales and lenses.
    """
    encodings = []

    # Scale hierarchy
    for scale in [PIXEL, LOCAL, REGIONAL, GLOBAL]:
        features = extract_features(grid, scale)

        # Lens hierarchy
        for lens in [COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL]:
            lens_features = lens.extract(features)
            lens_encoding = encode_features(lens_features, scale, lens)
            encodings.append(lens_encoding)

    # Bundle all 20 partitions (5 lenses x 4 scales)
    return bundle(encodings)
```

### 5.4 Layer 2: Delta Encoding

Delta encoding captures **what changed** between input and output:

```python
def encode_delta(input_grid: np.ndarray, output_grid: np.ndarray) -> DeltaContext:
    """
    Layer 2: Encode transformation via difference.

    KEY INSIGHT: This encodes what CHANGED, not what things LOOK LIKE.
    """
    input_enc = encode_direct(input_grid)
    output_enc = encode_direct(output_grid)

    # Pure delta: for magnitude/convergence checking
    unified_delta = output_enc - input_enc  # ZERO for identical grids!

    # Transform signal: for routing/family detection (separate concern)
    transform_signal = detect_transformations(input_grid, output_grid)

    return DeltaContext(
        unified_delta=unified_delta,      # For gradient descent
        transform_signal=transform_signal, # For OTP routing
        bank_activity=compute_bank_activity(unified_delta)
    )
```

### 5.5 Layers 3-4: Lexicon and Family Encoding

```python
def encode_task_solution(task: Task, primitives: List[str]) -> SparseVector:
    """
    Layer 3: Full solution encoding = Bundle(delta, direct, primitives)
    """
    delta = encode_delta(task.input, task.output)
    direct = encode_direct(task.input)
    primitive_enc = encode_primitive_stack(primitives)

    return bundle([delta.unified_delta, direct, primitive_enc])

def encode_family(family_name: str, tasks: List[Task]) -> SparseVector:
    """
    Layer 4: Family encoding = Bundle(all task solutions in family)

    The "smear" reveals family structure:
    - Active banks: What this family does
    - Silent banks: What this family DOESN'T do (elimination signal!)
    """
    task_encodings = [encode_task_solution(t, t.primitives) for t in tasks]
    return bundle(task_encodings)
```

---

## 6. Multi-Scale Encoding Architecture

### 6.1 The Four Scales

```
┌─────────────────────────────────────────────────────────────────────┐
│                    MULTI-SCALE HIERARCHY                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   PIXEL SCALE (1x1)                                                 │
│   ─────────────────                                                 │
│   • Individual pixel colors                                         │
│   • Position within grid                                            │
│   • "What color is at coordinate (i,j)?"                            │
│                                                                     │
│   LOCAL SCALE (3x3)                                                 │
│   ────────────────                                                  │
│   • 3x3 neighborhood patterns                                       │
│   • Edge detection, corners, local texture                          │
│   • "What does the local neighborhood look like?"                   │
│                                                                     │
│   REGIONAL SCALE (subgrid)                                          │
│   ────────────────────────                                          │
│   • Connected components                                            │
│   • Object boundaries and shapes                                    │
│   • "What objects exist and what are their properties?"             │
│                                                                     │
│   GLOBAL SCALE (whole grid)                                         │
│   ─────────────────────────                                         │
│   • Overall grid dimensions                                         │
│   • Global symmetry, periodicity                                    │
│   • Color distribution, fill percentage                             │
│   • "What is the overall 'vibe' of the grid?"                       │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 6.2 Scale-Specific Features

```
PIXEL Features:
  - Color value (0-9)
  - Position (row, col)
  - Distance from edges
  - Distance from center

LOCAL Features:
  - Pattern hash (512 possible 3x3 patterns for binary)
  - Edge orientation (horizontal, vertical, diagonal)
  - Corner type (convex, concave, none)
  - Local color variance

REGIONAL Features:
  - Object bounding box
  - Object area, perimeter
  - Shape compactness
  - Object color(s)
  - Holes (topology)

GLOBAL Features:
  - Grid dimensions (H, W)
  - Color histogram
  - Symmetry scores (H, V, D1, D2)
  - Fill percentage
  - Object count
```

### 6.3 Scale Discrimination Weights

Not all scales are equally informative for all transformations:

```python
SCALE_DISCRIMINATION = {
    "rot90":     {"PIXEL": 0.2, "LOCAL": 0.3, "REGIONAL": 0.5, "GLOBAL": 0.8},
    "recolor":   {"PIXEL": 0.9, "LOCAL": 0.5, "REGIONAL": 0.3, "GLOBAL": 0.4},
    "upscale":   {"PIXEL": 0.1, "LOCAL": 0.2, "REGIONAL": 0.4, "GLOBAL": 0.9},
    "translate": {"PIXEL": 0.3, "LOCAL": 0.4, "REGIONAL": 0.7, "GLOBAL": 0.6},
}
```

---

## 7. Multi-Lens Encoding System

### 7.1 The Five Lenses

Each lens provides a different "view" of the same grid:

```
┌─────────────────────────────────────────────────────────────────────┐
│                    MULTI-LENS SYSTEM                                │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   COLOR LENS                                                        │
│   ──────────                                                        │
│   • Palette (which colors appear)                                   │
│   • Frequencies (how often each color appears)                      │
│   • Transitions (which colors are adjacent)                         │
│   • Dominant/minority colors                                        │
│                                                                     │
│   SHAPE LENS                                                        │
│   ──────────                                                        │
│   • Object boundaries                                               │
│   • Geometric properties (rectangular, L-shaped, etc.)              │
│   • Size ratios between objects                                     │
│   • Aspect ratios                                                   │
│                                                                     │
│   TOPOLOGY LENS                                                     │
│   ─────────────                                                     │
│   • Connectivity (4-connected, 8-connected)                         │
│   • Number of components                                            │
│   • Holes and enclosed regions                                      │
│   • Euler characteristic                                            │
│                                                                     │
│   GESTALT LENS                                                      │
│   ────────────                                                      │
│   • Symmetry (horizontal, vertical, rotational)                     │
│   • Periodicity and repetition                                      │
│   • Grouping by proximity/similarity                                │
│   • Figure-ground separation                                        │
│                                                                     │
│   RELATIONAL LENS                                                   │
│   ───────────────                                                   │
│   • Object-to-object relationships                                  │
│   • Containment (A inside B)                                        │
│   • Adjacency (A touching B)                                        │
│   • Alignment (A above/below/left/right of B)                       │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 7.2 The 20-Partition System

5 lenses × 4 scales = 20 encoding partitions:

```
                    PIXEL    LOCAL    REGIONAL    GLOBAL
                   ────────────────────────────────────────
COLOR          │    P-C      L-C       R-C        G-C
SHAPE          │    P-S      L-S       R-S        G-S
TOPOLOGY       │    P-T      L-T       R-T        G-T
GESTALT        │    P-G      L-G       R-G        G-G
RELATIONAL     │    P-R      L-R       R-R        G-R
```

Each partition captures distinct aspects:
- **G-G (Global-Gestalt)**: Overall grid symmetry, the "vibe"
- **R-S (Regional-Shape)**: Object shapes and sizes
- **L-T (Local-Topology)**: Edge connectivity patterns
- **P-C (Pixel-Color)**: Individual pixel colors

### 7.3 Lens Discrimination

Different transformations activate different lenses:

```python
LENS_DISCRIMINATION = {
    "recolor":   {"COLOR": 0.95, "SHAPE": 0.1, "TOPOLOGY": 0.05, "GESTALT": 0.2, "RELATIONAL": 0.1},
    "hmirror":   {"COLOR": 0.1, "SHAPE": 0.3, "TOPOLOGY": 0.2, "GESTALT": 0.9, "RELATIONAL": 0.4},
    "segment":   {"COLOR": 0.3, "SHAPE": 0.7, "TOPOLOGY": 0.9, "GESTALT": 0.5, "RELATIONAL": 0.8},
    "translate": {"COLOR": 0.1, "SHAPE": 0.2, "TOPOLOGY": 0.3, "GESTALT": 0.4, "RELATIONAL": 0.9},
}
```

---

## 8. The Holographic Answer Space Concept

### 8.1 Core Insight

**Transform exhaustive O(n^k) search into O(k log n) guided descent.**

```
TRADITIONAL SEARCH:
  485 primitives
  × k steps (avg 5)
  = 485^5 ≈ 2.8 × 10^13 combinations

  Exhaustive search: IMPOSSIBLE

HOLOGRAPHIC SEARCH:
  1. Encode delta → identify active banks
  2. Zero banks → eliminate families (58% reduction avg)
  3. Transform detection → boost specific primitives
  4. Similarity ranking → prioritize top candidates
  5. Gradient descent on delta magnitude

  Guided search: O(k × log(remaining))
```

### 8.2 The Holographic Property

When we bundle multiple task encodings from a family:

```python
# Rotation family tasks
rot_tasks = [task_1, task_2, task_3, ...]  # All rotation-like tasks
rot_hologram = bundle([encode(t) for t in rot_tasks])

# The resulting hologram:
# - Bank 1 (ROTATION): HIGH activity (smeared across rotation types)
# - Bank 0 (MOVEMENT): ZERO (rotations don't move)
# - Bank 4 (COLOR): ZERO (rotations don't change color)
# - Bank 2 (SCALING): ZERO (rotations don't change size)
```

**The empty banks ARE the signal.** A family's silence in certain banks confidently tells us what it *doesn't* do.

### 8.3 Elimination vs Selection

```
WRONG APPROACH (Selection):
  "This delta looks like it might be rotation"
  Confidence: 60%
  Problem: 40% chance of wrong path

RIGHT APPROACH (Elimination):
  "This delta has ZERO activity in COLOR bank"
  Confidence: 99%+ that it's not a color transformation

  "This delta has ZERO in CREATION bank"
  Confidence: 99%+ that it doesn't create new content

  Combined: Eliminated 50% of search space with high confidence
```

### 8.4 The Vector Field Metaphor

With universal ternary quantization:

```
The codebook defines the TOPOLOGY of the space
  - Which dimensions belong to which positions
  - The Hadamard sign patterns create orthogonal neighborhoods
  - This is the "map" that doesn't change

The ternary signals are UNIT ARROWS on this map
  - Direction only, no magnitude
  - +1 = "this way", -1 = "opposite way", 0 = "not relevant here"
  - The arrows point toward compatible solutions

The learning networks provide FLOW STRENGTH
  - Bank weights = how much to trust each region of the map
  - Transition weights = preferred paths through the space
  - Censor weights = forbidden directions

Navigation is GRADIENT DESCENT on a potential field
  - Low potential = high compatibility (many arrows agree)
  - High potential = incompatibility (arrows disagree or silent)
  - The path follows the direction of maximum agreement
```

### 8.5 Merkle Tree Integration

```python
class MerkleNode:
    """
    With ternary encoding, node metadata is clean.
    """
    content_hash: bytes

    # Bank metadata is now a bitmask, not floats
    active_banks: int   # 16-bit mask: which banks have any signal
    silent_banks: int   # 16-bit mask: which banks are all zeros

    # Aggregate direction (ternary, not continuous)
    centroid: np.ndarray  # dtype=int8, values in {-1, 0, +1}

    def is_compatible(self, query_active_banks: int) -> bool:
        """
        Fast bitwise check: query active in a bank we're silent in?
        """
        contradiction = query_active_banks & self.silent_banks
        return contradiction == 0
```

Routing becomes **bitwise operations** on bank masks: O(1) per node.

---

## 9. Primitive Scoring Hierarchy

### 9.1 The Four Scoring Levels

```
┌─────────────────────────────────────────────────────────────────────┐
│                 PRIMITIVE SCORING HIERARCHY                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   LEVEL 1: DETECTION SCORE (weight: 2.0)                            │
│   ──────────────────────────────────────                            │
│   Gestalt analysis directly detected this transformation type       │
│   Example: "Detected horizontal symmetry" → boost HMIRROR           │
│   Confidence: VERY HIGH (direct observation)                        │
│                                                                     │
│   LEVEL 2: FAMILY MEMBERSHIP (weight: 1.0)                          │
│   ─────────────────────────────────────────                         │
│   Primitive belongs to a family with active bank                    │
│   Example: Bank 1 active → boost all ROTATION family                │
│   Confidence: HIGH (structural alignment)                           │
│                                                                     │
│   LEVEL 3: FAMILY PROBABILITY (weight: 0.5)                         │
│   ──────────────────────────────────────────                        │
│   Statistical co-occurrence from teaching                           │
│   Example: "translate often appears with segment"                   │
│   Confidence: MEDIUM (learned correlation)                          │
│                                                                     │
│   LEVEL 4: TERNARY SIMILARITY (weight: 0.1)                         │
│   ──────────────────────────────────────────                        │
│   Vector-space similarity to delta encoding                         │
│   Example: cosine_sim(delta, primitive_encoding)                    │
│   Confidence: LOW (general compatibility)                           │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 9.2 Scoring Algorithm

```python
def score_primitive(primitive: str, context: DeltaContext) -> float:
    """
    Hierarchical scoring: detection > family > probability > similarity
    """
    score = 0.0

    # Level 1: Detection (strongest signal)
    if primitive in context.detected_transforms:
        score += 2.0 * context.detection_confidence[primitive]

    # Level 2: Family membership
    family = get_family(primitive)
    if context.bank_activity[FAMILY_BANK_MAP[family]] > THRESHOLD:
        score += 1.0

    # Level 3: Co-occurrence probability
    if context.recent_primitives:
        score += 0.5 * sequence_network.predict(context.recent_primitives, primitive)

    # Level 4: Ternary similarity
    prim_encoding = primitive_encodings[primitive]
    score += 0.1 * ternary_cosine(context.delta_ternary, prim_encoding)

    return score
```

### 9.3 The Gestalt Detection System

19 transformation types are directly detectable:

```python
GESTALT_DETECTORS = {
    # Geometric
    "symmetric_h":   detect_horizontal_symmetry,
    "symmetric_v":   detect_vertical_symmetry,
    "symmetric_d":   detect_diagonal_symmetry,
    "rot90":         detect_90_rotation,
    "rot180":        detect_180_rotation,
    "rot270":        detect_270_rotation,
    "transpose":     detect_transpose,

    # Scaling
    "upscale_2x":    detect_2x_upscale,
    "downscale_2x":  detect_2x_downscale,

    # Movement
    "translate_h":   detect_horizontal_shift,
    "translate_v":   detect_vertical_shift,

    # Structure
    "tile":          detect_tiling_pattern,
    "periodic_h":    detect_horizontal_periodicity,
    "periodic_v":    detect_vertical_periodicity,

    # Color
    "recolor":       detect_color_swap,
    "invert":        detect_color_inversion,

    # Topology
    "fill":          detect_fill_operation,
    "border":        detect_border_addition,
    "segment":       detect_segmentation,
}
```

---

## 10. The Synthesis Pipeline Flow

### 10.1 Complete Pipeline

```
┌─────────────────────────────────────────────────────────────────────┐
│                    SYNTHESIS PIPELINE FLOW                          │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   STEP 1: ENCODE INPUT                                              │
│   ────────────────────                                              │
│   input_enc = multi_scale_encode(input_grid)                        │
│     → 4 scales × 5 lenses = 20 feature partitions                   │
│     → Result: 8192-D sparse ternary vector                          │
│                                                                     │
│   STEP 2: ENCODE TARGET                                             │
│   ─────────────────────                                             │
│   target_enc = multi_scale_encode(target_grid)                      │
│     → Same process as input                                         │
│                                                                     │
│   STEP 3: COMPUTE DELTA                                             │
│   ─────────────────────                                             │
│   delta = target_enc - input_enc                                    │
│   transform_signal = detect_transformations(input, target)          │
│     → Delta captures WHAT CHANGED                                   │
│     → Transform signal identifies HOW it changed                    │
│                                                                     │
│   STEP 4: ANALYZE BANK ACTIVITY                                     │
│   ────────────────────────────                                      │
│   bank_profile = compute_otp_profile(delta)                         │
│     → Active banks: transformation involves these families          │
│     → Zero banks: CONFIDENTLY NOT these families                    │
│                                                                     │
│   STEP 5: ELIMINATE FAMILIES                                        │
│   ─────────────────────────                                         │
│   for bank in bank_profile.zero_banks:                              │
│       eliminated_families.add(BANK_TO_FAMILY[bank])                 │
│     → Average: 5.1 families eliminated                              │
│     → Average: 58% search space reduction                           │
│                                                                     │
│   STEP 6: SCORE REMAINING PRIMITIVES                                │
│   ────────────────────────────────────                              │
│   for prim in non_eliminated_primitives:                            │
│       score = hierarchical_score(prim, context)                     │
│     → Detection (2.0) > Family (1.0) > Prob (0.5) > Sim (0.1)       │
│                                                                     │
│   STEP 7: EXECUTE TOP PRIMITIVES                                    │
│   ──────────────────────────────                                    │
│   current = input_grid                                              │
│   for prim in sorted_by_score[:k]:                                  │
│       result = execute_primitive(prim, current)                     │
│       new_delta = compute_delta(result, target)                     │
│       if |new_delta| < |delta|:                                     │
│           current = result  # Progress!                             │
│           delta = new_delta                                         │
│                                                                     │
│   STEP 8: CHECK CONVERGENCE                                         │
│   ─────────────────────────                                         │
│   if |delta| ≈ 0:                                                   │
│       return SUCCESS (current == target)                            │
│   else:                                                             │
│       goto STEP 4 (iterate with new delta)                          │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 10.2 Convergence Criterion

```python
def check_convergence(delta: SparseVector, threshold: float = 0.01) -> bool:
    """
    Convergence: delta magnitude approaches zero.

    IMPORTANT: unified_delta (not transform_signal) is used here.
    unified_delta is ZERO for identical grids.
    """
    return delta.magnitude() < threshold

def is_solved(current: np.ndarray, target: np.ndarray) -> bool:
    """
    Ultimate success: pixel-perfect match.
    """
    return np.array_equal(current, target)
```

### 10.3 Gradient Descent on Delta

```python
def synthesis_step(current: np.ndarray, target: np.ndarray, context: Context) -> Tuple[np.ndarray, List[str]]:
    """
    One step of gradient descent in transformation space.
    """
    # Current delta
    delta = compute_delta(current, target)

    # Score all candidates
    candidates = score_primitives(context.non_eliminated, delta, context)

    # Try top candidates
    for prim, score in sorted(candidates, reverse=True)[:TOP_K]:
        result = execute_primitive(prim, current)
        if result is None:
            continue

        new_delta = compute_delta(result, target)

        # Gradient descent: accept if delta magnitude decreases
        if new_delta.magnitude() < delta.magnitude():
            return result, [prim]

    # No progress: backtrack or try combinations
    return None, []
```

---

## 11. Learning Networks Integration

### 11.1 The Eight Learning Networks

```
┌─────────────────────────────────────────────────────────────────────┐
│                    EIGHT LEARNING NETWORKS                          │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   1. UDLA (Unified Dimensional Learning Architecture)               │
│   ───────────────────────────────────────────────────               │
│   Coordinates 4 dimensions: Temporal, Spatial, Fidelity, Cross      │
│   Enables: Multi-dimensional pattern learning                       │
│   Analogy: Conductor orchestrating orchestra sections               │
│                                                                     │
│   2. CENSOR NETWORK (Failure Learning)                              │
│   ───────────────────────────────────                               │
│   Maps: (context, primitive) → suppression_weight                   │
│   Enables: Learning from failures, anti-patterns                    │
│   Analogy: Immune system (what NOT to do)                           │
│                                                                     │
│   3. STORY NETWORK (Narrative Templates)                            │
│   ──────────────────────────────────────                            │
│   Maps: perceptual_pattern → narrative_template                     │
│   Enables: Multi-step sequence prediction                           │
│   Analogy: Story grammar, familiar plots                            │
│                                                                     │
│   4. K-LINES (Co-occurrence)                                        │
│   ─────────────────────────                                         │
│   Maps: primitive_set → co-occurrence_pattern                       │
│   Enables: "Primitives that appear together"                        │
│   Analogy: Minsky's K-Line memory                                   │
│                                                                     │
│   5. SEQUENCE NETWORK (Transitions)                                 │
│   ─────────────────────────────────                                 │
│   Maps: (current_primitive, context) → P(next_primitive)            │
│   Enables: Priority ordering in search                              │
│   Analogy: Language model for primitives                            │
│                                                                     │
│   6. SOCIETY OF MIND (Multi-Agent)                                  │
│   ─────────────────────────────────                                 │
│   Maps: task_features → agent_activations                           │
│   Enables: Multi-expert voting on decomposition                     │
│   Analogy: Committee of specialists                                 │
│                                                                     │
│   7. COLOR TRANSITION (Hebbian)                                     │
│   ──────────────────────────────                                    │
│   Maps: (pred_colors, target_colors) → swap_priorities              │
│   Enables: Smart color repair ordering                              │
│   Analogy: Pavlovian conditioning                                   │
│                                                                     │
│   8. TEMPORAL NETWORK (Epoch-Based)                                 │
│   ─────────────────────────────────                                 │
│   Maps: teaching_epoch → pattern_evolution                          │
│   Enables: Long-term memory consolidation                           │
│   Analogy: Sleep-dependent memory consolidation                     │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 11.2 The Compound Effect

```
Each solved task improves ALL six networks:

  Solved Task →
    → Fix Registry: "If you see this error, try this fix"
    → Sequence Network: "After primitive A, try B"
    → K-Lines: "A, B, C often appear together"
    → Society of Mind: "Specialist X was right"
    → Primitive Stats: "Primitive A works at REGIONAL scale"
    → Color Network: "Color 3→8 is common"

Better priors → faster search → more solved → even better priors
```

### 11.3 Temporal Network Integration

The Temporal Network tracks multi-step patterns:

```
Task: 5-step transformation (A → B → C → D → E)

Temporal Network learns:
  Step 1: P(A | initial_delta) = 0.8
  Step 2: P(B | after_A) = 0.7
  Step 3: P(C | after_A_B) = 0.9
  Step 4: P(D | after_A_B_C) = 0.6
  Step 5: P(E | after_A_B_C_D) = 0.95

This enables:
  - Predicting sequence length from initial delta
  - Prioritizing likely next steps
  - Detecting when we've gone off-path
```

### 11.4 Hub-and-Spoke Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                    HUB-AND-SPOKE LEXICON                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   HUBS (Canonical Forms)                                            │
│   ──────────────────────                                            │
│   • Abstract transformation patterns                                │
│   • Example: "ROTATION_HUB" = Bundle(rot90, rot180, rot270, ...)    │
│   • Similarity to Hub tells you the FAMILY                          │
│                                                                     │
│   SPOKES (Variations)                                               │
│   ────────────────────                                              │
│   • Specific instantiations of Hubs                                 │
│   • Example: "rot90_clockwise_from_center"                          │
│   • High Hub similarity + Spoke matching = specific solution        │
│                                                                     │
│   NAVIGATION:                                                       │
│   ───────────                                                       │
│   1. Query → High similarity to ROTATION_HUB                        │
│   2. Among rotation spokes, highest sim to "rot180_spoke"           │
│   3. Try rot180 first, then nearby spokes                           │
│                                                                     │
│   The Hubs guide WHICH family                                       │
│   The Spokes specify WHICH variation                                │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 11.5 Two-Tiered Decay System

The learning networks use two-tiered decay to balance adaptation with memory preservation:

```
┌─────────────────────────────────────────────────────────────────────┐
│                    TWO-TIERED DECAY SYSTEM                          │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   PHASE 1: EXPONENTIAL DECAY (Recent Learning)                      │
│   ─────────────────────────────────────────────                     │
│                                                                     │
│   confidence(t) = confidence(t-1) × 0.97^failures                   │
│                                                                     │
│   • Rapid decay for unproven patterns                               │
│   • Allows quick adaptation to new information                      │
│   • FLOOR: 0.8 (exponential stops here)                             │
│                                                                     │
│   ────────────────────────────────────────────────────────────────  │
│                                                                     │
│   PHASE 2: LINEAR DECAY (Mature Knowledge)                          │
│   ──────────────────────────────────────────                        │
│                                                                     │
│   confidence(t) = confidence(t-1) - 0.001 × failures                │
│                                                                     │
│   • Slow decay for established patterns                             │
│   • Preserves crystallized knowledge longer                         │
│   • HARD FLOOR: 0.4 (never goes below)                              │
│                                                                     │
│   ────────────────────────────────────────────────────────────────  │
│                                                                     │
│   NODE LIFECYCLE:                                                   │
│   • Birth: Confidence > 0.5, at least 3 successes                   │
│   • Death: Confidence < 0.4, OR 10+ consecutive failures            │
│                                                                     │
│   WHY TWO TIERS:                                                    │
│   Exponential quickly eliminates weak patterns.                     │
│   Linear gives established patterns time to recover.                │
│   Hard floor prevents complete erasure of rare-but-valid patterns.  │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### 11.6 The Dreaming System

Offline consolidation through synthetic pair generation:

```
┌─────────────────────────────────────────────────────────────────────┐
│                    DREAMING SYSTEM                                  │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   HOW DREAMING WORKS                                                │
│   ──────────────────                                                │
│                                                                     │
│   1. SELECT solved task with known TierDecomposition                │
│   2. REMOVE one primitive from the solution                         │
│   3. CREATE synthetic teaching pair (reduced → original output)     │
│   4. ATTEMPT to re-solve with reduced solution                      │
│   5. LEARN from result:                                             │
│      • If successful: removed primitive was redundant               │
│      • If failed: removed primitive was CRITICAL                    │
│                                                                     │
│   ────────────────────────────────────────────────────────────────  │
│                                                                     │
│   ANTIBODY REGISTRY                                                 │
│   ─────────────────                                                 │
│                                                                     │
│   Failed approaches stored as "antibodies":                         │
│                                                                     │
│   @dataclass                                                        │
│   class Antibody:                                                   │
│       failed_pattern: TierDecomposition                             │
│       task_family: str                                              │
│       failure_count: int                                            │
│       last_failure: datetime                                        │
│       decay_rate: float                                             │
│                                                                     │
│   New attempts checked against registry:                            │
│   • Match → deprioritize (not block completely)                     │
│   • Antibodies decay over time → allow re-exploration               │
│                                                                     │
│   ────────────────────────────────────────────────────────────────  │
│                                                                     │
│   NOVEL PRIMITIVE GENERATION (RED ALERT)                            │
│   ─────────────────────────────────────────                         │
│                                                                     │
│   When persistent failure on task family:                           │
│   1. Analyze failure patterns across family                         │
│   2. Identify common missing capabilities                           │
│   3. Propose new primitive combinations                             │
│   4. Validate against existing tasks                                │
│   5. Promote if successful                                          │
│                                                                     │
│   This is how vocabulary grows organically.                         │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 12. Key Theoretical Insights

### 12.1 Transformation, Not Appearance

```
WRONG: Encode what grids LOOK LIKE
  input_features = extract_features(input)
  output_features = extract_features(output)
  match = find_similar_features(input_features)

  Problem: Same-looking grids can require different transformations

RIGHT: Encode what CHANGED
  delta = encode(output) - encode(input)
  match = find_similar_deltas(delta)

  Insight: The transformation IS the signal
```

### 12.2 Elimination Over Selection

```
WRONG: "This looks like a rotation" (60% confident)
  Action: Try rotation
  Risk: 40% chance of wasted effort

RIGHT: "This is DEFINITELY NOT color/creation/composition"
  Action: Eliminate 170 primitives
  Confidence: 99%+

  Insight: Negative information is more reliable
```

### 12.3 Progressive Refinement

```
Step 0: 485 primitives
Step 1: Bank elimination → 300 remaining
Step 2: Family probability → Top 50 prioritized
Step 3: Detection boost → Top 5 highly confident
Step 4: Execute, measure delta reduction
Step 5: Repeat with reduced delta

Each step COMPOUNDS the filtering
```

### 12.4 Distributed Representation

```
Information in HDC is SPREAD across dimensions:
  - No single dimension is critical
  - Noise affects few dimensions → graceful degradation
  - Bundled representations overlap → efficient storage

This enables:
  - Robust matching despite noise
  - Efficient superposition of multiple items
  - Recovery from partial corruption
```

### 12.5 Holographic Storage

```
Every part contains information about the whole:

Family hologram = Bundle(task_1, task_2, ..., task_n)
  - Query against any task recovers family signal
  - Empty banks STRENGTHEN with more bundling
  - Active banks STABILIZE around family signature

Like a hologram: break it in half, you still see the whole image
```

### 12.6 The World's Least Impressive AGI

```
This architecture is:
  - Not a neural network (deterministic routing)
  - Not a language model (structured search)
  - Not brute force (guided elimination)

It is:
  - A high-dimensional vector database
  - With principled elimination mechanisms
  - That learns from experience
  - And solves novel problems by composition

"The world's least impressive AGI. Also, the world's only AGI."
```

---

## Appendix: Implementation Reference

### Key Files

| File | Purpose |
|------|---------|
| `src/encoding/multi_scale.py` | 4-scale encoding implementation |
| `src/encoding/delta_encoder.py` | Delta calculation and transform signal |
| `src/encoding/lenses.py` | 5-lens orchestration |
| `src/encoding/gestalt.py` | Transformation detection (19 types) |
| `src/otp/profile.py` | OTP profile computation |
| `src/reference/theory_seeds.py` | Cold-start priors per family |
| `src/synthesis/holographic_search.py` | Main search algorithm |
| `src/basis.py` | Primitive basis (485+ primitives) |

### Configuration

```python
# HDC Parameters
DIMENSION = 8192
NUM_BANKS = 8
BANK_SIZE = DIMENSION // NUM_BANKS  # 1024

# Quantization
TERNARY_THRESHOLD = 0.1

# Scoring Weights
DETECTION_WEIGHT = 2.0
FAMILY_WEIGHT = 1.0
PROBABILITY_WEIGHT = 0.5
SIMILARITY_WEIGHT = 0.1

# Search Parameters
TOP_K_CANDIDATES = 10
MAX_DEPTH = 20
CONVERGENCE_THRESHOLD = 0.01
```

---

## Related Documentation

This document is part of a 5-document suite covering the ARC Solution System:

| Document | Purpose |
|----------|---------|
| **This Document** | Deep dive into HDC theory and holographic search (v1.1) |
| [ARC_RECURSIVE_AGI_ARCHITECTURE](./ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md) | Complete theoretical framework and "mini AGI" articulation (v12.0) |
| [ARC_CONCEPTUAL_ARCHITECTURE](./ARC_CONCEPTUAL_ARCHITECTURE.md) | Visual understanding with ASCII diagrams |
| [ARC_SOLUTION_ARCHITECTURE](./ARC_SOLUTION_ARCHITECTURE.md) | Comprehensive system architecture reference |
| [ARC_SYSTEM_WALKTHROUGH](./ARC_SYSTEM_WALKTHROUGH_v5.0.md) | Practical operations guide |

---

*Version 1.1 | January 2026*

**v1.1 Update**: Added complete 8-network ecosystem, two-tiered decay formulas, dreaming system with antibody registry, and cross-references to related documents.

*Document generated from ARC HDC System architecture and OTP theory foundations.*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- OTP theory for holographic encoding
- [[Informational Zero]] -- Typed zeros and bank elimination
- [[Multi-Scale Lens Architecture]] -- Scale x Lens encoding hierarchy
