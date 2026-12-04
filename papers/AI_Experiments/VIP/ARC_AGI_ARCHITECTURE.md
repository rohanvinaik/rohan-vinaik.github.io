---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, FDSC Framework, Multi-Scale Lens Architecture]
---

# ARC-AGI Architecture: Constraint-Oriented Visual Reasoning

## A Relational AI Approach to Fluid Intelligence

**Version**: 3.0  
**Date**: December 2025  
**Status**: Architecture Specification (OTP-Grounded, Theoretically Extended)  
**Parent Project**: Relational AI  

---

## Executive Summary

This document specifies an architecture for solving ARC-AGI (Abstraction and Reasoning Corpus) puzzles using constraint propagation, hyperdimensional computing, and multi-scale visual encoding. The approach is grounded in the Relational AI framework—treating intelligence as situated navigation through constraint fields rather than statistical pattern matching.

**Core thesis**: ARC puzzles are frozen constraint fields. Training examples don't teach rules—they eliminate impossible transformations. With appropriate encoding, three examples should reduce millions of candidate transformations to a handful, solvable by lightweight models or pure vector mathematics.

**Version 2.0 additions**: Integration of Orthogonal Ternary Projection (OTP) theory, visual system neuroscience insights, physics-grounded encoding, and minimal transformation primitive vocabulary.

**Version 3.0 additions**: Trajectory analysis as universal principle, learning/problem-solving phase separation, K-line memory integration, three-attempt diversity strategy, prior taxonomy (physical/perceptual/problem-space), multi-fidelity encoding architecture, problem space meta-analysis, answer key primitive, collision classification refinement, two-pass scout strategy.

**Target**: 85-95% accuracy with sub-second inference per puzzle, no task-specific training required.

---

## Table of Contents

1. [Theoretical Foundations](#i-theoretical-foundations)
2. [ARC-AGI Problem Analysis](#ii-arc-agi-problem-analysis)
3. [OTP-Grounded Design Principles](#iii-otp-grounded-design-principles)
4. [Visual System Architecture](#iv-visual-system-architecture)
5. [Architecture Overview](#v-architecture-overview)
6. [Encoding Specification](#vi-encoding-specification)
7. [Transformation Vocabulary](#vii-transformation-vocabulary)
8. [Constraint Propagation Engine](#viii-constraint-propagation-engine)
9. [Agent Architecture](#ix-agent-architecture)
10. [Implementation Strategy](#x-implementation-strategy)
11. [Compute Budget Analysis](#xi-compute-budget-analysis)
12. [Risk Analysis & Mitigations](#xii-risk-analysis--mitigations)
13. [Research Agenda](#xiii-research-agenda)
14. [Theoretical Extensions and Refinements](#xiv-theoretical-extensions-and-refinements) ← **NEW in v3.0**
15. [Appendices](#appendices)

---

## I. Theoretical Foundations

### 1.1 Intelligence as Constraint Navigation

The dominant AI paradigm treats intelligence as computation—symbol manipulation or statistical inference. This architecture adopts an alternative view:

> **Intelligence is navigation through constraint fields by situated agents.**

This single reframing changes everything about how we approach ARC:

| Scaling Paradigm | Constraint Navigation Paradigm |
|------------------|-------------------------------|
| Learn the transformation rule | Eliminate impossible transformations |
| Fit a function to examples | Propagate constraints until one solution remains |
| Generalize from training data | Recognize structural invariants |
| More parameters = more capability | Right constraints = instant solution |

### 1.2 The Winston Map-Coloring Insight

Patrick Winston's canonical example: coloring a map of the United States such that no neighboring states share a color.

- **Naive search**: 4^50 ≈ 10^30 possibilities. Longer than the age of the universe.
- **Constraint propagation**: Seconds on 2010s laptop hardware.

The insight: most assignments are *immediately* ruled out by local constraints. You don't search the space—you propagate constraints until the solution crystallizes.

**ARC puzzles are the same problem.** Each training example is a constraint that eliminates vast swaths of the transformation space. Three examples should be overkill.

### 1.3 The ⟨K, T, I⟩ Framework

From the Relational AI project, the fundamental ontology:

- **K (Constraints)**: Boundary conditions shaping possibility space. What *can't* happen is as informative as what *can*.
- **T (Topology)**: Relational structure—how elements couple. Not elements themselves but *connections between them*.
- **I (Intentional Vectors)**: Directional pressures biasing traversal. Goals, attractors, drives.

Applied to ARC:

| ⟨K, T, I⟩ | ARC Implementation |
|-----------|-------------------|
| K (Constraints) | Training examples, grid boundaries, color palette |
| T (Topology) | Object relationships, spatial structure, transformation types |
| I (Intentional) | Core knowledge priors, gestalt preferences, consistency pressure |

### 1.4 Minsky's Society of Mind

Intelligence emerges from interaction of simple specialists, not from central executive control:

- **Math agents**: Find all possible mathematical operations (translate, rotate, scale)
- **Narrative agents**: Find the "story" that explains transformations consistently across examples
- **Collision dynamics**: Multiple hypotheses compete; resonance identifies coherent solutions

No homunculus decides. The system settles to equilibrium through constraint satisfaction.

### 1.5 The Vision-Language Isomorphism

Human visual processing and language processing share deep structural parallels:

| Language | Vision (ARC) |
|----------|--------------|
| Words (primitives) | Pixels: (color, x, y) |
| Sentences (cohesive motifs) | Objects: connected components, shapes |
| Paragraphs (gestalt patterns) | Structural relationships: containment, alignment |
| Narratives (full text) | Complete grid, including negative space |

This isomorphism is not metaphorical—it's architectural. The GSE (Geometric Semantic Encoding) system, designed for natural language, maps directly onto visual reasoning.

### 1.6 Gestalt Principles as Computational Primitives

The gestalt principles aren't heuristics—they're **evidence of fluid intelligence in non-sentient systems**. Human brains offer these pattern completions "for free," as automatic compute:

- **Proximity**: Near things group together
- **Similarity**: Like things group together
- **Continuity**: Lines continue in their established direction
- **Closure**: Incomplete shapes get mentally completed
- **Figure/Ground**: Perception separates foreground from background
- **Common fate**: Things moving together are grouped

These principles, implemented as encoding biases and transformation priors, provide the "common sense" that pure mathematical approaches lack.

---

## II. ARC-AGI Problem Analysis

### 2.1 What is ARC-AGI?

The Abstraction and Reasoning Corpus, created by François Chollet, benchmarks fluid intelligence by mimicking IQ tests given to pre-verbal children. Each task consists of:

- **Training examples**: 2-5 input→output grid pairs demonstrating a transformation
- **Test input**: A new grid requiring the same transformation
- **Goal**: Produce the correct test output
- **Attempts**: 3 submissions allowed per task

Grids are 1×1 to 30×30, using 10 colors (0-9, where 0 is typically background).

### 2.2 Why ARC is Hard for Current AI

| Challenge | Why LLMs/DNNs Fail |
|-----------|-------------------|
| No training distribution | Can't memorize patterns |
| Novel tasks every time | Can't rely on seen examples |
| Small data (2-5 examples) | Can't do statistical learning |
| Precise output required | Can't approximate or hedge |
| Compositional transformations | Atomic operations must combine correctly |

### 2.3 Core Knowledge Systems (Chollet's Design)

ARC tasks are explicitly designed around developmental psychology's "core knowledge" systems—innate human capabilities present from infancy:

**Objectness**
- Object permanence: Objects persist when occluded
- Object cohesion: Objects move as units
- Object contact: Objects influence each other through contact

**Physics Intuitions**
- Gravity: Things fall down
- Containment: Inside stays inside
- Support: Things rest on surfaces

**Goal-Directedness**
- Completion: Partial patterns get completed
- Sorting: Disorder becomes order
- Symmetry: Broken symmetry gets restored

**Numerosity**
- Counting: Number of objects matters
- One-to-one correspondence: Objects map across transformations

**Geometry**
- Lines and rectangles are salient
- Symmetry axes matter
- Grid structures are meaningful

### 2.4 Taxonomy of ARC Transformations

Based on analysis of the ARC training set:

**Pixel-Level Operations**
- Recolor: Change color of pixels matching condition
- Fill: Fill region with color
- Erase: Remove pixels matching condition

**Object-Level Operations**
- Translate: Move object by (dx, dy)
- Rotate: Rotate object (90°, 180°, 270°)
- Flip: Mirror object (horizontal, vertical)
- Scale: Enlarge or shrink object
- Copy: Duplicate object
- Delete: Remove object

**Relational Operations**
- Move-to: Move object to corner/edge/center
- Align: Align objects along axis
- Stack: Arrange objects in sequence
- Nest: Place object inside another
- Tile: Repeat object to fill space
- Mirror: Create reflection across axis

**Conditional Operations**
- For-each: Apply operation to each object/color
- If-condition: Apply only when condition met (largest, smallest, touching, inside)

**Compositional Operations**
- Gravity: Move until blocked
- Flood: Expand until boundary
- Trace: Draw line following path
- Connect: Draw line between objects
- Outline: Draw border around object
- Crop/Extend: Change grid dimensions

---

## III. OTP-Grounded Design Principles

### 3.1 Orthogonal Ternary Projection Overview

Orthogonal Ternary Projection (OTP) provides the theoretical foundation for multi-scale encoding and constraint propagation. Key principles:

**The Ternary Alphabet**: {-1, 0, +1} where:
- +1 = positive presence (member of this category)
- -1 = negative presence (opposite of this category)
- **0 = informational zero** (orthogonal to this measurement axis)

The crucial insight: **Zero doesn't mean "no information"—it means "this dimension doesn't apply."** This is fundamentally different from traditional binary encoding.

### 3.2 Background as Informational Zero

This is the key insight that reframes figure/ground analysis:

```
Traditional view:
  Background pixel = absence of information
  Foreground pixel = presence of information

OTP view:
  Background pixel = "I am confidently NOT part of the transformation"
  Foreground pixel = "I am confidently PART of the transformation"
```

**Implications**:

1. **Active Exclusion**: The background does active exclusion—it's signal, not noise
2. **Negative Space as Information**: The shape of negative space is as informative as positive space
3. **Spatial Constraints**: A puzzle with objects in corners tells you "the center is orthogonal to this transformation"
4. **Encoding Strategy**: Background pixels get `BASIS_BACKGROUND` (orthogonal to transformation space)

```python
def encode_pixel_with_otp(grid, x, y, background_color=0):
    """Encode pixel using OTP principles."""
    color = grid[y, x]
    
    if color == background_color:
        # Informational zero: orthogonal to transformation
        return BASIS_BACKGROUND  # A specific basis vector meaning "not involved"
    else:
        # Active participant in transformation
        return encode_foreground_pixel(grid, x, y, color)
```

### 3.3 Observer-Dependent Information (Multiple Lenses)

Different encoding lenses reveal different aspects of puzzle structure. A flat similarity distribution (no prominent peaks) signals that the puzzle is "transparent" to that measurement channel.

**Proposed Lens Architecture**:

```
Lens 1: COLOR SPACE
  - Encodes: color identity, color relationships, color-conditional operations
  - Basis vectors: 10 colors + color pair relationships
  - Good for: recoloring, color swaps, color-conditional transforms
  - Informational zeros: "not this color"

Lens 2: POSITION SPACE
  - Encodes: absolute/relative position, physics constraints (gravity, support)
  - Basis vectors: permutation encoding + physics dimensions
  - Good for: translation, alignment, gravity, spatial sorting
  - Informational zeros: "orthogonal to spatial transform"

Lens 3: SHAPE SPACE
  - Encodes: local patterns, gestalt membership, structural roles
  - Basis vectors: ~100 pattern templates + gestalt principles
  - Good for: rotation, reflection, shape completion, pattern matching
  - Informational zeros: "not part of this pattern"

Lens 4: TOPOLOGY SPACE
  - Encodes: connectivity, containment, boundaries, inside/outside
  - Basis vectors: topological relationships (contains, touches, inside, etc.)
  - Good for: nesting, flood fill, boundary operations, containment logic
  - Informational zeros: "no topological relationship"

Lens 5: GESTALT SPACE
  - Encodes: global structural properties (symmetry, balance, figure/ground)
  - Basis vectors: symmetry types, quadrant occupancy, structural gestalts
  - Good for: symmetry restoration, tiling, global transformations
  - Informational zeros: "no global structure constraint"
```

### 3.4 Adaptive Lens Selection

```python
def select_discriminative_lens(puzzle, lenses):
    """Query lenses until one gives peaked distribution."""
    flat_lenses = []  # Track which lenses are transparent
    
    for lens in lenses:
        encoding = encode_through_lens(puzzle, lens)
        candidates = match_to_primitives(encoding)
        
        # Check discrimination
        top_scores = [c.score for c in candidates[:5]]
        gap = top_scores[0] - top_scores[1] if len(top_scores) > 1 else 1.0
        
        if gap > DISCRIMINATION_THRESHOLD:
            return lens, candidates, flat_lenses  # Peaked distribution
        
        # Flat distribution → lens is transparent to puzzle
        # This IS information: "puzzle orthogonal to this dimension"
        flat_lenses.append(lens)
        continue
    
    # All lenses flat → novel task, need composition/meta-level
    return None, [], flat_lenses
```

### 3.5 Progressive Revelation (Monty Hall Effect)

Each training example acts like Monty revealing a "goat door"—confident exclusion that concentrates probability on fewer candidates:

```
Example 1: Generate candidates from discriminative lens
           → 1000 candidates

Example 2: Filter by application (Monty reveals goat)
           → 90% eliminated by inconsistency
           → 100 survivors

Example 3: Final filter (another goat revealed)
           → 90% eliminated
           → 10 survivors

Each ZERO (failed match) = INFORMATION
"This transformation doesn't explain example N"
```

**Key Properties**:
- Zeros (failed matches) are informational, not uninformative
- Each example eliminates ~90% of candidates (confident exclusion)
- Minority channels (fewer active transformations) provide higher SNR
- Automatic adaptation to puzzle statistics without explicit conditioning

### 3.6 Complementary Sparsity

At least one encoding channel is always sparse relative to the input:
- If puzzle is dense with color changes → position channel is sparse
- If puzzle is dense with movement → color channel is sparse
- Lower entropy puzzles → sparser encodings (emergent, not imposed)

This provides automatic noise robustness—the sparse channel gives cleaner signal.

---

## IV. Visual System Architecture

### 4.1 The Visual System as Computational Substrate

The human visual system isn't just a sensor—it's a **shared blackboard** that the entire brain reads from and writes to. Visual information traveling through the entire brain is not inefficiency; it's a computational architecture enabling:

1. **Broadcasting**: Visual state distributed to all other systems (language, motor, emotion, memory)
2. **Modulation**: All other systems can influence visual processing (attention, expectation, task framing)
3. **Cross-modal shortcuts**: Bypassing explicit reasoning through hardwired associations

### 4.2 Bidirectional Processing Architecture

Neuroscience research reveals two distinct processing modes:

**Feedforward Sweep** (Fast, ~60-80ms):
- Unconscious feature extraction
- Hardwired pattern recognition
- Mediated by AMPA receptors
- Survives anesthesia

**Recurrent Processing** (Slower, ~100-200ms):
- Conscious integration
- Figure-ground segregation
- Mediated by NMDA receptors
- Requires feedback from higher areas
- Disrupted by anesthesia

**Key Finding**: Figure-ground segregation—distinguishing objects from background—requires feedback. Anesthetized animals show normal feedforward activation but lose figure-ground modulation.

### 4.3 Implications for ARC Encoding

The visual system suggests a bidirectional encoding-interpretation loop:

```
NOT this (unidirectional):
  Grid → Encode → Transform → Output

BUT this (bidirectional):
        ┌──────────────────────────┐
        │                          │
        ▼                          │
      Grid ──► Encode ──► Interpret ──► Transform
        ▲         │          │           │
        │         │          │           │
        └─────────┴──────────┴───────────┘
              (feedback modulates encoding)
```

The encoding should be **influenced by the interpretation**. If you hypothesize "this is a rotation task," that hypothesis should feed back to emphasize rotational features. This is what prefrontal cortex does to V1.

### 4.4 Orthogonal Channels (Rods vs. Cones Principle)

Rods and cones aren't redundant—they're orthogonal along multiple axes:

| Property | Rods | Cones |
|----------|------|-------|
| Sensitivity | High (low light) | Low (bright light) |
| Resolution | Low (peripheral) | High (foveal) |
| Speed | Slow (temporal pooling) | Fast (fine timing) |
| Color | None (luminance only) | Yes (3 types) |

This is **complementary sparsity** from OTP. Each channel optimized for different regime. For ARC:

```
Channel: COLOR     POSITION    SHAPE       TOPOLOGY    MOTION
Regime:  What      Where       How         Relation    Change
Sparse:  10 colors ∞ positions ~50 shapes  ~5 types    Δ between

These channels should be ORTHOGONAL:
- Color tells you nothing about position
- Position tells you nothing about color
- Shape tells you nothing about connectivity
- Each channel is "transparent" to the others (informational zero)
```

### 4.5 The "Something's Off" Detector (Violation of Expectation)

Humans excel at detecting subtle changes in fixed backgrounds:

> *"Hm...something's off....did someone touch my books??"*

This is **violation-of-expectation** (VoE)—the same paradigm used to study infant core knowledge. The visual system maintains a predictive model and flags deviations.

**For ARC**:
- Encoding should include **predicted stability**
- Transformations detected as **violations of prediction**
- Delta between "expected" and "observed" is the signal

```python
def detect_transformation_voe(input_grid, output_grid):
    """
    Transformation = what violated predictions?
    """
    # The prediction encodes "no change" as default
    predicted = predict_no_change(input_grid)
    
    # The actual output
    actual = output_grid
    
    # The deviation is where the transformation happened
    deviation = compute_deviation(predicted, actual)
    
    # The deviation IS the transformation encoding
    return encode_deviation(deviation)
```

### 4.6 Mirror Neuron Architecture

Mirror neurons fire both when performing an action and when observing the same action. This means **patterns and transformations share representational space**.

**For ARC**:
- Seeing a pattern should *prime* the transformations that create/modify it
- Pattern encodings and transformation encodings should be in the same vector space
- This enables direct matching: "What transformation would produce this output?"

```python
# Pattern and Transformation in same space
PATTERN_SQUARE = encode("square")              # Shape encoding
TRANSFORM_DRAW_SQUARE = encode("draw_square")  # Action encoding

# These should be SIMILAR vectors
# Seeing a square primes "draw square"
# Executing "draw square" primes recognition of square

assert similarity(PATTERN_SQUARE, TRANSFORM_DRAW_SQUARE) > 0.7
```

### 4.7 Cross-Modal Binding Shortcuts

The brain has hardwired cross-modal bindings that bypass reasoning:
- Red → anger/danger
- Face symmetry → trustworthiness
- Loved one → pupil dilation + oxytocin
- Movement observation → motor cortex activation

**For ARC, core knowledge priors as cross-modal bindings**:

```python
# Core knowledge priors as encoded bindings
UNSUPPORTED_OBJECT → expect(FALL)        # Gravity
OCCLUDED_OBJECT → expect(PERSIST)        # Permanence
BOUNDARY → expect(CONTAIN)               # Containment
TOUCHING_OBJECTS → expect(INTERACT)      # Contact causality

def encode_object_with_priors(obj, context):
    """Encode object with hardwired physics expectations."""
    base = encode_shape(obj)
    
    # Cross-modal bindings
    if not has_support(obj, context):
        base = bind(base, EXPECT_FALL)
    if is_inside_boundary(obj, context):
        base = bind(base, EXPECT_CONTAINED)
    if touching_other(obj, context):
        base = bind(base, EXPECT_INTERACTION)
    
    return base
```

### 4.8 Vision as Ideation Engine

The visual system isn't just perception—it's a **simulation engine**. The feedback architecture enables:

1. **Hypothesis testing**: "What if this were a bird?" → activate bird-template, compare to input
2. **Mental rotation**: Simulate rotation in visual cortex, check if matches
3. **Counterfactual reasoning**: "What would happen if this fell?" → simulate in visual space
4. **Analogy**: "This pattern is like that pattern" → visual similarity as cognitive shortcut

**For ARC, encoding should support mental simulation**:

```python
def test_hypothesis(grid, hypothesis):
    """
    Simulate applying hypothesis, compare to observation.
    
    This is what the visual system does when you think
    "Is that a bird or a plane?"
    """
    # Activate the hypothesis (like top-down attention)
    hypothesis_encoding = encode_transformation(hypothesis)
    
    # Apply to input grid (mental simulation)
    simulated_output = apply_in_encoding_space(grid, hypothesis_encoding)
    
    # Compare to actual observation
    match_score = similarity(simulated_output, encode_grid(actual_output))
    
    return match_score
```

---

## V. Architecture Overview

### 5.1 System Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                            ARC PUZZLE INPUT                                 │
│                     (Training pairs + Test input)                           │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         MULTI-LENS ENCODING                                 │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐           │
│  │ COLOR   │  │POSITION │  │  SHAPE  │  │TOPOLOGY │  │ GESTALT │           │
│  │ LENS    │  │  LENS   │  │  LENS   │  │  LENS   │  │  LENS   │           │
│  │         │  │         │  │         │  │         │  │         │           │
│  │ Color   │  │ Physics │  │ Pattern │  │ Connect │  │ Symmetry│           │
│  │ identity│  │ gravity │  │ gestalt │  │ contain │  │ balance │           │
│  │ mapping │  │ support │  │ motifs  │  │ boundary│  │ quadrant│           │
│  └────┬────┘  └────┬────┘  └────┬────┘  └────┬────┘  └────┬────┘           │
│       │            │            │            │            │                 │
│       └────────────┴────────────┴────────────┴────────────┘                 │
│                                    │                                        │
│                          ┌─────────┴─────────┐                              │
│                          │  LENS SELECTION   │                              │
│                          │ (Peaked vs Flat)  │                              │
│                          └─────────┬─────────┘                              │
│                                    │                                        │
│                          ┌─────────┴─────────┐                              │
│                          │  UNIFIED ENCODING │                              │
│                          │  (Superposed HDC) │                              │
│                          └────────┬──────────┘                              │
│                                   │                                         │
│                          GridEncoding (8192-dim)                            │
│                          + Flat lenses as constraints                       │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                      TRANSFORMATION INFERENCE                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  For each training pair (input, output):                                    │
│                                                                             │
│  ┌─────────────┐      ┌─────────────┐      ┌─────────────┐                 │
│  │ Encode Input│      │Encode Output│      │ Compute Δ   │                 │
│  │   Grid      │ ───► │    Grid     │ ───► │  (Delta)    │                 │
│  └─────────────┘      └─────────────┘      └──────┬──────┘                 │
│                                                   │                         │
│                                                   ▼                         │
│                                    ┌──────────────────────────┐             │
│                                    │ CANDIDATE GENERATION     │             │
│                                    │ Match Δ to 36 primitives │             │
│                                    │ via cosine similarity    │             │
│                                    └─────────────┬────────────┘             │
│                                                  │                          │
│                                    Candidates ≈ 1000-10000                  │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                    MONTY HALL CONSTRAINT PROPAGATION                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ EXAMPLE 1 CONSTRAINT (Generate)                                     │   │
│  │ Generate candidates from discriminative lens                        │   │
│  │ → ~1000 candidates                                                  │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│                                    ▼                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ EXAMPLE 2 CONSTRAINT (Monty reveals goat #1)                        │   │
│  │ For each survivor: Does T(input₂) ≈ output₂?                        │   │
│  │ Zeros = INFORMATION: "This doesn't explain example 2"               │   │
│  │ Eliminate ~90% → Survivors ≈ 100                                    │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│                                    ▼                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ EXAMPLE 3 CONSTRAINT (Monty reveals goat #2)                        │   │
│  │ For each survivor: Does T(input₃) ≈ output₃?                        │   │
│  │ Zeros = INFORMATION: "This doesn't explain example 3"               │   │
│  │ Eliminate ~90% → Survivors ≈ 10                                     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  FLAT LENSES from encoding phase add constraints:                           │
│  "Solution must be orthogonal to these dimensions"                          │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         COLLISION DYNAMICS                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────┐           ┌─────────────┐           ┌─────────────┐       │
│  │ MATH AGENTS │           │  NARRATIVE  │           │   PRIOR     │       │
│  │             │           │   AGENTS    │           │  SCORING    │       │
│  │ • Transform │           │             │           │             │       │
│  │   detection │◄─────────►│ • Story     │◄─────────►│ • Core      │       │
│  │ • Parameter │  Collision│   coherence │  Collision│   knowledge │       │
│  │   inference │           │ • Role      │           │ • Physics   │       │
│  │ • Composition│          │   consistency│          │ • Gestalt   │       │
│  └─────────────┘           └─────────────┘           └─────────────┘       │
│                                    │                                        │
│                                    ▼                                        │
│                          ┌─────────────────┐                                │
│                          │   RESONANCE     │                                │
│                          │    ENGINE       │                                │
│                          │                 │                                │
│                          │ Synthesize      │                                │
│                          │ coherent answer │                                │
│                          └────────┬────────┘                                │
│                                   │                                         │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         OUTPUT SELECTION                                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Survivors = 1?  ──► HIGH CONFIDENCE: Submit as primary                    │
│                                                                             │
│  Survivors = 2-3? ──► Use all 3 attempts strategically                     │
│                                                                             │
│  Survivors > 3?  ──► Select by confidence + diversity + priors             │
│                                                                             │
│  Survivors = 0?  ──► Expand search: composition, meta-operations           │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 5.2 Data Flow Summary

```
Input: ARC Puzzle (3 training pairs + 1 test input)
       │
       ├──► Multi-lens encoding (5 parallel lenses)
       │         │
       │         ├──► Lens discrimination analysis
       │         │    (which lenses are peaked vs flat?)
       │         │
       │         └──► 7 GridEncodings + lens constraint metadata
       │
       ├──► Compute deltas (input→output for each pair)
       │         │
       │         └──► 3 TransformationEncodings
       │
       ├──► Generate candidates (match deltas to 36 primitives)
       │         │
       │         └──► ~1000-10000 candidate transformations
       │
       ├──► Propagate constraints (Monty Hall filtering)
       │         │
       │         └──► ~1-10 survivors
       │
       ├──► Collision dynamics (agents compete/synthesize)
       │         │
       │         └──► Ranked final candidates
       │
       └──► Select 3 outputs
                 │
                 └──► Submit to ARC

Output: 3 predicted grids for test input
```

### 5.3 Design Principles

1. **Cheap first, expensive later**: Start with low-resolution encodings; escalate only at decision points
2. **Elimination over search**: Don't find the answer—eliminate everything that isn't the answer
3. **Multi-lens by default**: Every grid encoded through 5 orthogonal lenses simultaneously
4. **Informational zeros**: Absence of pattern is signal (flat lenses, empty quadrants, background)
5. **Superposition-native**: Everything bundles; interference patterns ARE the representation
6. **Physics-grounded priors**: Core knowledge hardwired as encoding dimensions
7. **No training required**: System works via constraint propagation, not learned weights

---

## VI. Encoding Specification

### 6.1 Codebook Overview

| Category | Count | Purpose |
|----------|-------|---------|
| Colors | 10 | Color identity (0-9) |
| Directions | 8 | 8-connectivity neighborhood |
| Edges | 4 | Edge proximity (L/R/T/B) |
| Roles | ~15 | Structural binding markers |
| Patterns | ~100 | 2-10 pixel motifs |
| Quadrants | 4 | Global position regions |
| Symmetries | 6 | Symmetry axes |
| Gestalts | ~15 | High-level structural vibes |
| Physics | ~10 | Support, containment, contact, gravity |
| Position bases | 2 | X, Y permutation bases |
| Transforms | 36 | Minimal transformation primitives |
| Misc | ~10 | Size, aspect, density, etc. |
| **Total** | **~220** | Basis vectors |

### 6.2 Layer 0: Grid Metadata

Pre-encoding statistics that inform all other layers:

```python
@dataclass
class GridMeta:
    # Dimensions
    width: int
    height: int
    aspect_ratio: float              # width / height
    total_pixels: int                # width × height
    
    # Color statistics
    color_counts: Dict[int, int]     # {color: count}
    color_ratios: Dict[int, float]   # {color: proportion}
    background_color: int            # Most frequent (usually 0)
    foreground_colors: List[int]     # Others, sorted by frequency
    num_colors: int                  # Distinct colors present
    
    # Density
    fill_ratio: float                # Non-background / total
    bounding_box: Tuple[int,int,int,int]  # Tight bbox around foreground
    bbox_fill_ratio: float           # Foreground / bbox area
```

### 6.3 Layer 1: Pixel Primitives with Physics

Each pixel receives multi-dimensional encoding including physics constraints:

```python
def encode_pixel_physics(grid: np.ndarray, x: int, y: int, 
                         background: int = 0) -> HDCVector:
    """Encode pixel with physics-aware dimensions."""
    color = grid[y, x]
    h, w = grid.shape
    
    # Handle background specially (informational zero)
    if color == background:
        return BASIS_BACKGROUND  # Orthogonal to transformation space
    
    # Standard position
    pos_vec = encode_position(x, y, w, h)
    
    # Color identity
    color_vec = COLOR_CODEBOOK[color]
    
    # Neighborhood signature
    neighborhood_vec = encode_neighborhood(grid, x, y)
    
    # PHYSICS DIMENSIONS
    
    # Support dimension: is there something below?
    support = has_support_below(grid, x, y)
    support_vec = BASIS_SUPPORTED if support else BASIS_UNSUPPORTED
    
    # Containment dimension: inside a boundary?
    contained = is_inside_boundary(grid, x, y)
    contain_vec = BASIS_CONTAINED if contained else BASIS_FREE
    
    # Contact dimension: touching other objects?
    contacts = count_adjacent_objects(grid, x, y)
    contact_vec = permute(BASIS_CONTACT, contacts)
    
    # Edge proximity: how close to "falling off"?
    edge_dist = min(x, y, w-1-x, h-1-y)
    edge_vec = permute(BASIS_EDGE_PROXIMITY, int(1.0 / (1 + edge_dist) * 100))
    
    return bundle([
        bind(ROLE_COLOR, color_vec),
        bind(ROLE_POSITION, pos_vec),
        bind(ROLE_NEIGHBORHOOD, neighborhood_vec),
        bind(ROLE_SUPPORT, support_vec),
        bind(ROLE_CONTAINMENT, contain_vec),
        bind(ROLE_CONTACT, contact_vec),
        bind(ROLE_EDGE, edge_vec)
    ])
```

### 6.4 Layer 2: Local Patterns (with Gestalt Grounding)

Pattern detection grounded in gestalt principles:

```python
# Gestalt principles as physics grounding
GESTALT_PHYSICS_MAP = {
    'proximity': 'inverse_square',     # Nearby = stronger influence
    'similarity': 'conservation',       # Same material = same dynamics
    'continuity': 'inertia',            # In motion = stay in motion
    'closure': 'permanence',            # Occluded parts exist
    'figure_ground': 'attention',       # Behaviorally relevant
    'common_fate': 'rigid_body',        # Connected = move together
}

def encode_pattern_gestalt(pattern: PatternMatch, grid: np.ndarray) -> HDCVector:
    """Encode pattern with gestalt context."""
    base_vec = PATTERN_CODEBOOK[pattern.pattern_name]
    color_vec = COLOR_CODEBOOK[pattern.color]
    position_vec = encode_position(*pattern.anchor, *grid.shape)
    
    # Gestalt modulation
    gestalt_components = []
    
    # Continuity: does this pattern continue a line?
    if continues_line(pattern, grid):
        gestalt_components.append(BASIS_CONTINUITY)
    else:
        gestalt_components.append(BASIS_NEW_START)
    
    # Closure: is this part of an incomplete shape?
    if part_of_incomplete(pattern, grid):
        gestalt_components.append(BASIS_INCOMPLETE)
    
    # Proximity: how clustered with other patterns?
    clustering = compute_clustering(pattern, grid)
    gestalt_components.append(permute(BASIS_PROXIMITY, int(clustering * 100)))
    
    gestalt_vec = bundle(gestalt_components)
    
    return bind(bind(base_vec, color_vec), 
                bind(position_vec, gestalt_vec))
```

### 6.5 Layer 3: Objects with Roles

Objects encoded with structural roles:

```python
def encode_object(obj: GridObject, 
                  grid: np.ndarray,
                  all_objects: List[GridObject]) -> HDCVector:
    """Encode object with role in larger structure."""
    
    h, w = grid.shape
    
    # Basic properties
    color_vec = COLOR_CODEBOOK[obj.color]
    pos_vec = encode_position(int(obj.centroid[1]), int(obj.centroid[0]), w, h)
    size_vec = permute(BASIS_SIZE, int(math.log2(obj.area + 1) * 20))
    
    # Shape signature
    shape_vec = encode_shape_signature(obj, grid)
    
    # ROLE in structure
    role_components = []
    
    # Size role
    sizes = [o.area for o in all_objects]
    if obj.area == max(sizes):
        role_components.append(BASIS_ROLE_LARGEST)
    elif obj.area == min(sizes):
        role_components.append(BASIS_ROLE_SMALLEST)
    
    # Position role
    if is_centered(obj, w, h):
        role_components.append(BASIS_ROLE_CENTER)
    if is_in_corner(obj, w, h):
        role_components.append(BASIS_ROLE_CORNER)
    if is_on_edge(obj, w, h):
        role_components.append(BASIS_ROLE_EDGE)
    
    # Containment role
    for other in all_objects:
        if other.id != obj.id:
            if bbox_contains(obj.bbox, other.bbox):
                role_components.append(BASIS_ROLE_CONTAINER)
            if bbox_contains(other.bbox, obj.bbox):
                role_components.append(BASIS_ROLE_CONTAINED)
    
    role_vec = bundle(role_components) if role_components else ZERO_VEC
    
    return bundle([
        bind(ROLE_COLOR, color_vec),
        bind(ROLE_POSITION, pos_vec),
        bind(ROLE_SIZE, size_vec),
        bind(ROLE_SHAPE, shape_vec),
        bind(ROLE_STRUCTURAL, role_vec)
    ])
```

### 6.6 Layer 4: Global Gestalt with Symmetry

```python
def encode_gestalt(grid: np.ndarray, 
                   meta: GridMeta, 
                   objects: List[GridObject]) -> HDCVector:
    """Encode high-level gestalt properties."""
    
    # Symmetry analysis
    symmetry_vec = encode_symmetry(grid)
    
    # Quadrant occupancy
    quadrant_vec = encode_quadrant_occupancy(grid, meta.background_color)
    
    # Figure/ground balance
    fg_ratio = meta.fill_ratio
    balance_vec = permute(BASIS_FG_BALANCE, int(fg_ratio * 100))
    
    # Structure type detection
    structure_components = []
    
    if detect_center_figure(grid, meta, objects):
        structure_components.append(BASIS_GESTALT_CENTER_FIGURE)
    if detect_border_ring(grid, meta, objects):
        structure_components.append(BASIS_GESTALT_BORDER_RING)
    if detect_grid_structure(grid, meta, objects):
        structure_components.append(BASIS_GESTALT_GRID)
    if detect_nested(grid, meta, objects):
        structure_components.append(BASIS_GESTALT_NESTED)
    if detect_scattered(grid, meta, objects):
        structure_components.append(BASIS_GESTALT_SCATTERED)
    
    structure_vec = bundle(structure_components) if structure_components else ZERO_VEC
    
    # Negative space encoding (OTP principle: background is informational)
    negative_space_vec = encode_negative_space(grid, meta.background_color)
    
    return bundle([
        symmetry_vec,
        quadrant_vec,
        balance_vec,
        structure_vec,
        negative_space_vec
    ])

def encode_negative_space(grid: np.ndarray, background: int) -> HDCVector:
    """Encode the shape of negative space (background as informational zero)."""
    # Invert: treat background as foreground
    inverted = (grid == background).astype(int)
    
    # Extract "objects" in the negative space
    negative_objects = extract_objects(inverted * background, background=0)
    
    if not negative_objects:
        return ZERO_VEC
    
    # Encode properties of the negative space
    components = []
    
    # Is negative space connected (single region)?
    if len(negative_objects) == 1:
        components.append(BASIS_NEG_CONNECTED)
    else:
        components.append(bind(BASIS_NEG_FRAGMENTED, 
                              permute(BASIS_COUNT, len(negative_objects))))
    
    # Where is the negative space concentrated?
    neg_centroid = compute_centroid(negative_objects)
    components.append(encode_position(*neg_centroid, *grid.shape))
    
    return bundle(components)
```

### 6.7 Multi-Lens Unified Encoding

```python
@dataclass
class LensResult:
    lens_name: str
    encoding: HDCVector
    discrimination_score: float  # Gap between top candidates
    is_flat: bool               # True if no discrimination
    top_candidates: List[TransformationCandidate]

@dataclass
class GridEncoding:
    meta: GridMeta
    
    # Per-lens encodings
    color_lens: LensResult
    position_lens: LensResult
    shape_lens: LensResult
    topology_lens: LensResult
    gestalt_lens: LensResult
    
    # Unified
    unified: HDCVector
    
    # Constraints from flat lenses
    flat_lenses: List[str]  # "Puzzle is orthogonal to these dimensions"
    
    # Raw data for later use
    objects: List[GridObject]
    patterns: List[PatternMatch]
    relations: List[ObjectRelation]

def encode_grid_multilens(grid: np.ndarray, 
                          background: int = None) -> GridEncoding:
    """Complete multi-lens encoding with discrimination analysis."""
    
    meta = compute_grid_meta(grid)
    if background is None:
        background = meta.background_color
    
    # Extract structures
    objects = extract_objects(grid, background)
    patterns = detect_patterns(grid, background)
    relations = compute_object_relations(objects)
    
    # Encode through each lens
    color_enc = encode_color_lens(grid, background)
    position_enc = encode_position_lens(grid, background)
    shape_enc = encode_shape_lens(grid, patterns, objects)
    topology_enc = encode_topology_lens(grid, objects, relations)
    gestalt_enc = encode_gestalt_lens(grid, meta, objects)
    
    # Analyze discrimination for each lens
    lenses = []
    flat_lenses = []
    
    for name, encoding in [('color', color_enc), ('position', position_enc),
                           ('shape', shape_enc), ('topology', topology_enc),
                           ('gestalt', gestalt_enc)]:
        candidates = match_to_primitives(encoding)
        
        if len(candidates) >= 2:
            gap = candidates[0].score - candidates[1].score
        else:
            gap = 1.0 if candidates else 0.0
        
        is_flat = gap < DISCRIMINATION_THRESHOLD
        
        lens_result = LensResult(
            lens_name=name,
            encoding=encoding,
            discrimination_score=gap,
            is_flat=is_flat,
            top_candidates=candidates[:10]
        )
        lenses.append(lens_result)
        
        if is_flat:
            flat_lenses.append(name)
    
    # Unified encoding (weighted by discrimination)
    weighted_encodings = []
    for lens in lenses:
        weight = 1.0 + lens.discrimination_score  # Higher weight for discriminative lenses
        weighted_encodings.append(scale(lens.encoding, weight))
    
    unified = bundle(weighted_encodings)
    
    return GridEncoding(
        meta=meta,
        color_lens=lenses[0],
        position_lens=lenses[1],
        shape_lens=lenses[2],
        topology_lens=lenses[3],
        gestalt_lens=lenses[4],
        unified=unified,
        flat_lenses=flat_lenses,
        objects=objects,
        patterns=patterns,
        relations=relations
    )
```

---

## VII. Transformation Vocabulary

### 7.1 Minimal Primitive Set (36 Primitives)

Based on the hypothesis that a minimal set of ~30-50 primitives can compose to cover >90% of ARC tasks (analogous to NSM's 65 semantic primes for language):

```python
TRANSFORMATION_PRIMITIVES = {
    # MOVEMENT (6)
    'translate': {
        'description': "Move by offset",
        'parameters': ['dx', 'dy'],
        'physics_grounding': 'inertia'
    },
    'align': {
        'description': "Align to axis/reference",
        'parameters': ['axis', 'ref'],
        'physics_grounding': 'equilibrium'
    },
    'gravity': {
        'description': "Move until blocked",
        'parameters': ['direction'],
        'physics_grounding': 'gravity'
    },
    'center': {
        'description': "Move to grid center",
        'parameters': [],
        'physics_grounding': 'equilibrium'
    },
    'corner': {
        'description': "Move to specific corner",
        'parameters': ['which'],
        'physics_grounding': 'boundary_attraction'
    },
    'scatter': {
        'description': "Spread objects apart",
        'parameters': [],
        'physics_grounding': 'repulsion'
    },
    
    # ROTATION/REFLECTION (4)
    'rotate': {
        'description': "Rotate (90/180/270)",
        'parameters': ['angle'],
        'physics_grounding': 'angular_momentum'
    },
    'flip': {
        'description': "Flip H/V/diagonal",
        'parameters': ['axis'],
        'physics_grounding': 'mirror_symmetry'
    },
    'mirror': {
        'description': "Create reflection",
        'parameters': ['axis'],
        'physics_grounding': 'bilateral_symmetry'
    },
    'spiral': {
        'description': "Rotate around center",
        'parameters': ['direction'],
        'physics_grounding': 'orbital_motion'
    },
    
    # SCALING (3)
    'scale': {
        'description': "Uniform scale",
        'parameters': ['factor'],
        'physics_grounding': 'growth'
    },
    'stretch': {
        'description': "Axis-specific scale",
        'parameters': ['axis', 'factor'],
        'physics_grounding': 'deformation'
    },
    'fit': {
        'description': "Scale to fit region",
        'parameters': ['region'],
        'physics_grounding': 'containment'
    },
    
    # CREATION/DELETION (4)
    'copy': {
        'description': "Duplicate",
        'parameters': ['offset'],
        'physics_grounding': 'replication'
    },
    'tile': {
        'description': "Repeat to fill",
        'parameters': ['pattern'],
        'physics_grounding': 'periodicity'
    },
    'delete': {
        'description': "Remove",
        'parameters': [],
        'physics_grounding': 'destruction'
    },
    'spawn': {
        'description': "Create conditionally",
        'parameters': ['condition'],
        'physics_grounding': 'creation'
    },
    
    # COLOR (3)
    'recolor': {
        'description': "Change color",
        'parameters': ['mapping'],
        'physics_grounding': 'transformation'
    },
    'swap': {
        'description': "Swap two colors",
        'parameters': ['c1', 'c2'],
        'physics_grounding': 'exchange'
    },
    'inherit': {
        'description': "Copy color from reference",
        'parameters': ['source'],
        'physics_grounding': 'contagion'
    },
    
    # STRUCTURE (6)
    'outline': {
        'description': "Draw border",
        'parameters': ['width'],
        'physics_grounding': 'boundary'
    },
    'fill': {
        'description': "Fill interior",
        'parameters': ['color'],
        'physics_grounding': 'diffusion'
    },
    'connect': {
        'description': "Draw line between",
        'parameters': ['objects'],
        'physics_grounding': 'linkage'
    },
    'crop': {
        'description': "Reduce to bbox",
        'parameters': ['region'],
        'physics_grounding': 'extraction'
    },
    'extend': {
        'description': "Grow grid",
        'parameters': ['direction'],
        'physics_grounding': 'expansion'
    },
    'mask': {
        'description': "Apply mask",
        'parameters': ['pattern'],
        'physics_grounding': 'filtering'
    },
    
    # CONDITIONAL (6)
    'foreach': {
        'description': "Apply to each object/color",
        'parameters': ['type', 'operation'],
        'physics_grounding': 'iteration'
    },
    'if_largest': {
        'description': "Select by size (max)",
        'parameters': ['operation'],
        'physics_grounding': 'dominance'
    },
    'if_smallest': {
        'description': "Select by size (min)",
        'parameters': ['operation'],
        'physics_grounding': 'minority'
    },
    'if_touching': {
        'description': "Select by contact",
        'parameters': ['operation'],
        'physics_grounding': 'contact_causality'
    },
    'if_inside': {
        'description': "Select by containment",
        'parameters': ['operation'],
        'physics_grounding': 'containment'
    },
    'if_position': {
        'description': "Select by location",
        'parameters': ['region', 'operation'],
        'physics_grounding': 'spatial_filter'
    },
    
    # COMPOSITION (4)
    'sequence': {
        'description': "Do t1 then t2",
        'parameters': ['t1', 't2'],
        'physics_grounding': 'temporal_order'
    },
    'parallel': {
        'description': "Do both simultaneously",
        'parameters': ['t1', 't2'],
        'physics_grounding': 'superposition'
    },
    'conditional': {
        'description': "Do t only if condition",
        'parameters': ['cond', 't'],
        'physics_grounding': 'gating'
    },
    'inverse': {
        'description': "Undo t",
        'parameters': ['t'],
        'physics_grounding': 'reversibility'
    },
}

# Total: 36 primitives
```

### 7.2 Primitive Encoding as OTP Basis Vectors

```python
# Generate orthogonal basis vectors for each primitive
TRANSFORM_CODEBOOK = {
    name: generate_hadamard_basis(i, ENCODING_DIM)
    for i, name in enumerate(TRANSFORMATION_PRIMITIVES.keys())
}

def encode_transformation(transform_name: str, 
                          parameters: Dict = None) -> HDCVector:
    """Encode transformation as HDC vector."""
    base_vec = TRANSFORM_CODEBOOK[transform_name]
    
    if parameters:
        param_vecs = []
        for param_name, param_value in parameters.items():
            param_vec = encode_parameter(param_name, param_value)
            param_vecs.append(param_vec)
        
        return bind(base_vec, bundle(param_vecs))
    
    return base_vec

def encode_composition(transforms: List[Tuple[str, Dict]]) -> HDCVector:
    """Encode a sequence of transformations."""
    if len(transforms) == 1:
        return encode_transformation(*transforms[0])
    
    # Encode as sequence
    components = []
    for i, (name, params) in enumerate(transforms):
        # Bind with position to preserve order
        t_vec = encode_transformation(name, params)
        positioned = bind(t_vec, permute(BASIS_SEQUENCE_POSITION, i))
        components.append(positioned)
    
    return bundle(components)
```

### 7.3 Delta Encoding (Input → Output)

```python
@dataclass
class TransformationDelta:
    """Change from input to output, encoded for primitive matching."""
    
    # What changed?
    pixels_added: HDCVector
    pixels_removed: HDCVector
    pixels_recolored: HDCVector
    
    # Object-level changes
    objects_moved: Dict[int, Tuple[float, float]]
    objects_resized: Dict[int, float]
    objects_recolored: Dict[int, int]
    objects_added: List[int]
    objects_removed: List[int]
    
    # Grid-level
    size_changed: bool
    symmetry_delta: HDCVector
    
    # Unified for matching
    unified: HDCVector
    
    # VoE-style encoding: deviation from "no change" prediction
    deviation_encoding: HDCVector

def compute_delta_voe(input_enc: GridEncoding, 
                      output_enc: GridEncoding,
                      input_grid: np.ndarray,
                      output_grid: np.ndarray) -> TransformationDelta:
    """Compute delta using violation-of-expectation principle."""
    
    # Predict "no change"
    predicted_encoding = input_enc.unified
    
    # Actual output encoding
    actual_encoding = output_enc.unified
    
    # Deviation = what violated the "no change" prediction
    deviation_encoding = bundle([
        actual_encoding,
        scale(predicted_encoding, -1)  # Subtract prediction
    ])
    
    # ... rest of delta computation ...
    
    return TransformationDelta(
        # ... other fields ...
        deviation_encoding=deviation_encoding,
        unified=bundle([deviation_encoding, structural_delta])
    )
```

### 7.4 Transformation Inference

```python
def infer_transformation(delta: TransformationDelta,
                         threshold: float = 0.5) -> List[TransformationCandidate]:
    """Infer candidates by matching delta to primitives."""
    candidates = []
    
    # Match against all primitives
    for name, base_vec in TRANSFORM_CODEBOOK.items():
        similarity = cosine_similarity(delta.unified, base_vec)
        
        if similarity > threshold:
            # Infer parameters from delta details
            params = infer_parameters(name, delta)
            
            candidates.append(TransformationCandidate(
                name=name,
                confidence=similarity,
                parameters=params,
                physics_grounding=TRANSFORMATION_PRIMITIVES[name]['physics_grounding']
            ))
    
    # Sort by confidence
    candidates.sort(key=lambda c: c.confidence, reverse=True)
    
    # Also generate compositions of top candidates
    if len(candidates) < 5:
        compositions = generate_compositions(candidates[:10], delta)
        candidates.extend(compositions)
    
    return candidates
```

---

## VIII. Constraint Propagation Engine

### 8.1 Monty Hall Architecture

```python
class MontyHallPropagationEngine:
    """
    Constraint propagation using Monty Hall progressive revelation.
    
    Key principle: Each failed match is INFORMATION, not just elimination.
    Zeros tell us "this transformation doesn't explain this example."
    """
    
    def __init__(self, config: PropagationConfig = None):
        self.config = config or PropagationConfig()
    
    def solve(self, puzzle: ARCPuzzle) -> List[TransformationCandidate]:
        """Main solving loop with Monty Hall structure."""
        
        # Step 1: Multi-lens encoding
        encodings = self.encode_all_multilens(puzzle)
        
        # Step 2: Identify discriminative vs flat lenses
        discriminative_lenses = []
        constraint_lenses = []  # Flat lenses = constraints
        
        for lens in ['color', 'position', 'shape', 'topology', 'gestalt']:
            if self.is_discriminative(encodings, lens):
                discriminative_lenses.append(lens)
            else:
                constraint_lenses.append(lens)
        
        print(f"Discriminative lenses: {discriminative_lenses}")
        print(f"Constraint lenses (puzzle orthogonal): {constraint_lenses}")
        
        # Step 3: Generate candidates from discriminative lenses
        candidates = self.generate_from_discriminative(
            encodings, discriminative_lenses
        )
        print(f"Initial candidates: {len(candidates)}")
        
        # Step 4: Monty Hall filtering through examples
        for i, pair in enumerate(puzzle.training):
            survivors = []
            
            for candidate in candidates:
                # Try to apply candidate
                result = self.verify_candidate(
                    candidate, 
                    pair.input, 
                    pair.output
                )
                
                if result.success:
                    candidate.verification_scores.append(result.accuracy)
                    survivors.append(candidate)
                else:
                    # This ZERO is information!
                    # "Candidate doesn't explain example {i}"
                    pass
            
            candidates = survivors
            print(f"After example {i+1}: {len(candidates)} survivors")
            
            if len(candidates) == 0:
                # Expand search
                candidates = self.expand_search(encodings, puzzle)
        
        # Step 5: Apply constraint lens filters
        candidates = self.filter_by_constraint_lenses(
            candidates, constraint_lenses, encodings
        )
        
        # Step 6: Rank by confidence + priors
        return self.rank_candidates(candidates, puzzle)
    
    def is_discriminative(self, encodings: PuzzleEncodings, 
                          lens: str) -> bool:
        """Check if lens gives peaked vs flat distribution."""
        # Average discrimination across all grids
        scores = []
        for enc in encodings.all_grids:
            lens_result = getattr(enc, f'{lens}_lens')
            scores.append(lens_result.discrimination_score)
        
        avg_discrimination = np.mean(scores)
        return avg_discrimination > DISCRIMINATION_THRESHOLD
    
    def filter_by_constraint_lenses(self, 
                                    candidates: List[TransformationCandidate],
                                    constraint_lenses: List[str],
                                    encodings: PuzzleEncodings) -> List:
        """
        Flat lenses tell us what the solution ISN'T.
        Filter candidates that would require these dimensions.
        """
        filtered = []
        
        for candidate in candidates:
            violates_constraint = False
            
            for lens in constraint_lenses:
                # Does this transformation require this lens?
                if self.transformation_requires_lens(candidate, lens):
                    violates_constraint = True
                    break
            
            if not violates_constraint:
                filtered.append(candidate)
        
        return filtered
    
    def transformation_requires_lens(self, 
                                     candidate: TransformationCandidate,
                                     lens: str) -> bool:
        """Check if transformation fundamentally requires this lens."""
        lens_requirements = {
            'color': ['recolor', 'swap', 'inherit'],
            'position': ['translate', 'gravity', 'center', 'corner', 'align'],
            'shape': ['rotate', 'flip', 'scale', 'stretch'],
            'topology': ['fill', 'connect', 'if_inside', 'if_touching'],
            'gestalt': ['mirror', 'tile', 'symmetry_restore']
        }
        
        required_transforms = lens_requirements.get(lens, [])
        return candidate.name in required_transforms
```

### 8.2 Escalation Strategy

```python
class EscalationStrategy:
    """Handle cases where initial propagation fails."""
    
    def expand_search(self, 
                      encodings: PuzzleEncodings,
                      puzzle: ARCPuzzle) -> List[TransformationCandidate]:
        """Progressive escalation when no candidates survive."""
        
        # Level 1: Lower thresholds
        candidates = self.try_lower_thresholds(encodings)
        if candidates:
            return candidates
        
        # Level 2: Deeper composition (3 operations)
        candidates = self.try_deeper_composition(encodings, max_depth=3)
        if candidates:
            return candidates
        
        # Level 3: Try lenses that were marked as flat
        # (Maybe they're weakly discriminative)
        candidates = self.try_flat_lenses(encodings)
        if candidates:
            return candidates
        
        # Level 4: Meta-transformations
        candidates = self.try_meta_transformations(puzzle)
        if candidates:
            return candidates
        
        # Level 5: Increase encoding resolution
        high_res_encodings = self.encode_high_resolution(puzzle)
        candidates = self.generate_from_discriminative(
            high_res_encodings, 
            ['color', 'position', 'shape', 'topology', 'gestalt']
        )
        
        return candidates
    
    def try_meta_transformations(self, 
                                 puzzle: ARCPuzzle) -> List[TransformationCandidate]:
        """Try abstract meta-level transformations."""
        return [
            # "Do the same thing to each object"
            TransformationCandidate(
                name='foreach_object_infer',
                confidence=0.5,
                parameters={'infer_per_object': True}
            ),
            # "Do to X what was done to Y"
            TransformationCandidate(
                name='transfer_pattern',
                confidence=0.5,
                parameters={'reference': 'largest', 'target': 'others'}
            ),
            # "Complete the pattern"
            TransformationCandidate(
                name='complete_pattern',
                confidence=0.5,
                parameters={}
            ),
            # "Invert figure/ground"
            TransformationCandidate(
                name='invert_figure_ground',
                confidence=0.4,
                parameters={}
            )
        ]
```

---

## IX. Agent Architecture

### 9.1 Agent Types

```python
class MathAgent:
    """Finds mathematical operations in transformations."""
    
    def analyze(self, delta: TransformationDelta) -> List[MathInsight]:
        """Identify mathematical patterns in delta."""
        insights = []
        
        # Translation detection
        if delta.objects_moved:
            movements = list(delta.objects_moved.values())
            if all_equal(movements):
                insights.append(MathInsight(
                    type='uniform_translation',
                    parameters={'dx': movements[0][0], 'dy': movements[0][1]},
                    confidence=0.9
                ))
        
        # Scale detection
        if delta.objects_resized:
            scales = list(delta.objects_resized.values())
            if all_equal(scales):
                insights.append(MathInsight(
                    type='uniform_scale',
                    parameters={'factor': scales[0]},
                    confidence=0.9
                ))
        
        # Rotation detection
        rotation = detect_rotation(delta)
        if rotation:
            insights.append(rotation)
        
        # Color mapping
        color_map = detect_color_mapping(delta)
        if color_map:
            insights.append(MathInsight(
                type='color_mapping',
                parameters={'mapping': color_map},
                confidence=0.85
            ))
        
        return insights


class NarrativeAgent:
    """Finds the "story" that explains transformations consistently."""
    
    def analyze(self, examples: List[Tuple[GridEncoding, GridEncoding]],
                math_insights: List[List[MathInsight]]) -> NarrativeAnalysis:
        """Build narrative explaining all examples."""
        
        # Extract "characters" (recurring object types)
        characters = self.identify_characters(examples)
        
        # Extract "roles" (what characters do)
        roles = self.identify_roles(examples, characters, math_insights)
        
        # Check consistency across examples
        consistency = self.check_narrative_consistency(roles)
        
        return NarrativeAnalysis(
            characters=characters,
            roles=roles,
            consistency_score=consistency,
            summary=self.generate_summary(characters, roles)
        )


class PhysicsPriorAgent:
    """
    Scores candidates by alignment with physics-grounded core knowledge.
    
    Based on developmental psychology research showing infants have
    innate understanding of object permanence, gravity, containment, etc.
    """
    
    CORE_KNOWLEDGE_PRIORS = {
        # Objectness (present by 2 months)
        'object_permanence': {
            'description': "Objects persist when occluded",
            'weight': 0.15,
            'check': lambda t, i, o: t.preserves_object_count
        },
        'object_cohesion': {
            'description': "Objects move as units",
            'weight': 0.15,
            'check': lambda t, i, o: t.preserves_object_shapes
        },
        
        # Physics (present by 2-4 months)
        'gravity': {
            'description': "Unsupported objects fall",
            'weight': 0.12,
            'check': lambda t, i, o: t.respects_gravity
        },
        'support': {
            'description': "Objects rest on surfaces",
            'weight': 0.10,
            'check': lambda t, i, o: t.respects_support
        },
        'containment': {
            'description': "Inside stays inside",
            'weight': 0.10,
            'check': lambda t, i, o: t.preserves_containment
        },
        'solidity': {
            'description': "Objects don't pass through each other",
            'weight': 0.08,
            'check': lambda t, i, o: t.respects_solidity
        },
        
        # Goal-directedness
        'completion': {
            'description': "Partial patterns get completed",
            'weight': 0.10,
            'check': lambda t, i, o: t.increases_completeness
        },
        'symmetry': {
            'description': "Broken symmetry gets restored",
            'weight': 0.10,
            'check': lambda t, i, o: t.increases_symmetry
        },
        
        # Simplicity
        'occam': {
            'description': "Simpler transformations preferred",
            'weight': 0.10,
            'check': lambda t, i, o: t.complexity <= 2
        }
    }
    
    def score(self, candidate: TransformationCandidate,
              input_enc: GridEncoding,
              output_enc: GridEncoding) -> float:
        """Score candidate by core knowledge alignment."""
        score = 0.0
        
        for prior_name, prior in self.CORE_KNOWLEDGE_PRIORS.items():
            try:
                if prior['check'](candidate, input_enc, output_enc):
                    score += prior['weight']
            except Exception:
                pass  # Skip if check fails
        
        return score
```

### 9.2 Collision Dynamics

```python
class CollisionEngine:
    """Synthesizes insights from multiple agents."""
    
    def __init__(self):
        self.math_agent = MathAgent()
        self.narrative_agent = NarrativeAgent()
        self.physics_agent = PhysicsPriorAgent()
    
    def collide(self, 
                candidates: List[TransformationCandidate],
                examples: List[Tuple[Grid, Grid]],
                encodings: PuzzleEncodings) -> CollisionResult:
        """Run collision dynamics to select best candidates."""
        
        # Gather insights from each agent
        math_insights = [
            self.math_agent.analyze(encodings.deltas[i])
            for i in range(len(examples))
        ]
        
        narrative = self.narrative_agent.analyze(
            list(zip(encodings.inputs, encodings.outputs)),
            math_insights
        )
        
        # Score each candidate
        scored_candidates = []
        for candidate in candidates:
            # Math alignment
            math_score = self.compute_math_alignment(candidate, math_insights)
            
            # Narrative consistency
            narrative_score = narrative.consistency_score
            
            # Physics priors
            physics_score = self.physics_agent.score(
                candidate, encodings.inputs[0], encodings.outputs[0]
            )
            
            # Lens alignment (bonus for using discriminative lenses)
            lens_score = self.compute_lens_alignment(
                candidate, encodings
            )
            
            # Combined score
            combined = (
                math_score * 0.30 +
                narrative_score * 0.25 +
                physics_score * 0.25 +
                lens_score * 0.20
            )
            
            scored_candidates.append((candidate, combined))
        
        scored_candidates.sort(key=lambda x: x[1], reverse=True)
        
        return CollisionResult(
            collision_type=self.classify_collision(scored_candidates),
            ranked_candidates=[c for c, _ in scored_candidates],
            scores=[s for _, s in scored_candidates],
            narrative_summary=narrative.summary
        )
```

---

## X. Implementation Strategy

### 10.1 Project Structure

```
arc-solver/
├── src/
│   ├── encoding/
│   │   ├── __init__.py
│   │   ├── hdc_ops.py           # HDC primitives: bind, bundle, permute
│   │   ├── codebook.py          # Basis vector generation (OTP-grounded)
│   │   ├── pixel_encoder.py     # Layer 1: Physics-aware pixel encoding
│   │   ├── pattern_encoder.py   # Layer 2: Gestalt-grounded patterns
│   │   ├── object_encoder.py    # Layer 3: Role-aware objects
│   │   ├── gestalt_encoder.py   # Layer 4: Global structure + negative space
│   │   ├── lens_encoder.py      # Multi-lens encoding
│   │   └── grid_encoder.py      # Unified grid encoding
│   │
│   ├── transformation/
│   │   ├── __init__.py
│   │   ├── primitives.py        # 36 minimal primitives (physics-grounded)
│   │   ├── delta.py             # VoE-style delta computation
│   │   ├── inference.py         # Primitive matching
│   │   ├── application.py       # Transformation execution
│   │   └── composition.py       # Composition algebra
│   │
│   ├── propagation/
│   │   ├── __init__.py
│   │   ├── monty_hall.py        # Monty Hall propagation engine
│   │   ├── lens_selection.py    # Discriminative vs flat lens analysis
│   │   ├── filtering.py         # Candidate filtering
│   │   └── escalation.py        # Search expansion strategies
│   │
│   ├── agents/
│   │   ├── __init__.py
│   │   ├── math_agent.py        # Mathematical pattern detection
│   │   ├── narrative_agent.py   # Story consistency
│   │   ├── physics_agent.py     # Core knowledge priors
│   │   └── collision.py         # Collision dynamics
│   │
│   ├── solver/
│   │   ├── __init__.py
│   │   ├── arc_solver.py        # Main orchestration
│   │   └── submission.py        # Three-attempt strategy
│   │
│   └── utils/
│       ├── __init__.py
│       ├── grid_ops.py          # Grid manipulation
│       ├── physics_ops.py       # Physics computations (support, containment)
│       ├── visualization.py     # Debug visualization
│       └── evaluation.py        # Accuracy metrics
│
├── data/
│   ├── codebook/                # Pre-computed basis vectors
│   ├── patterns/                # Pattern library
│   └── arc/                     # ARC dataset
│
├── tests/
│   ├── test_encoding.py
│   ├── test_physics.py          # Physics prior tests
│   ├── test_lenses.py           # Multi-lens tests
│   ├── test_primitives.py       # 36 primitive coverage tests
│   └── test_solver.py
│
└── notebooks/
    ├── lens_analysis.ipynb      # Lens discrimination analysis
    ├── primitive_coverage.ipynb # 36 primitive coverage on training set
    ├── physics_grounding.ipynb  # Core knowledge validation
    └── failure_analysis.ipynb
```

### 10.2 Implementation Phases

#### Phase 1: OTP Foundation (Week 1-2)

- [ ] Implement HDC operations with informational zero support
- [ ] Generate OTP-grounded codebook
- [ ] Implement physics-aware pixel encoding
- [ ] Implement negative space encoding
- [ ] Implement multi-lens architecture
- [ ] Lens discrimination analysis

#### Phase 2: Transformation Engine (Week 3-4)

- [ ] Implement 36 minimal primitives
- [ ] VoE-style delta computation
- [ ] Primitive matching with physics grounding
- [ ] Composition algebra
- [ ] Coverage testing on ARC training set

#### Phase 3: Monty Hall Propagation (Week 5-6)

- [ ] Core propagation engine
- [ ] Discriminative vs flat lens handling
- [ ] Constraint lens filtering
- [ ] Escalation strategies
- [ ] Progressive revelation testing

#### Phase 4: Agent System (Week 7-8)

- [ ] Physics prior agent with core knowledge
- [ ] Math and narrative agents
- [ ] Collision dynamics
- [ ] Lens alignment scoring

#### Phase 5: Integration & Tuning (Week 9-10)

- [ ] End-to-end solver
- [ ] Full ARC training set evaluation
- [ ] Threshold and weight tuning
- [ ] Error analysis and categorization

---

## XI. Compute Budget Analysis

### 11.1 Per-Puzzle Breakdown

| Phase | Time (estimated) |
|-------|------------------|
| Multi-lens encoding (7 grids × 5 lenses) | ~100ms |
| Lens discrimination analysis | ~20ms |
| Delta computation (VoE-style) | ~30ms |
| Candidate generation | ~20ms |
| Monty Hall filtering | ~500ms |
| Agent collision dynamics | ~80ms |
| **Total** | **~750ms** |

With optimizations (parallel lens encoding, early termination): **~200ms**

### 11.2 Scalability

At ~750ms per puzzle:
- 400 puzzles (full ARC test set): ~5 minutes
- Competition time budget: Several hours

**Conclusion**: Compute is not a constraint.

---

## XII. Risk Analysis & Mitigations

### 12.1 Technical Risks

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| 36 primitives insufficient | Medium | High | Expand based on failure analysis |
| Lens discrimination fails | Medium | Medium | Fallback to unified encoding |
| Physics priors wrong | Low | Medium | Tune weights empirically |
| Composition explosion | Medium | Medium | Hierarchical search |
| Novel abstract tasks | High | Medium | Meta-transformation vocabulary |

### 12.2 Expected Accuracy Breakdown

| Category | Estimated Accuracy | Notes |
|----------|-------------------|-------|
| Single primitive | 40% of tasks | 95% accuracy |
| 2-primitive composition | 30% of tasks | 85% accuracy |
| 3-primitive composition | 15% of tasks | 70% accuracy |
| Novel/abstract | 15% of tasks | 40% accuracy |
| **Overall** | | **~85%** |

---

## XIII. Research Agenda

### 13.1 Research Questions Before Implementation

1. **Lens Architecture**: How many lenses are optimal? Can we derive them from first principles?

2. **Primitive Completeness**: What's the actual coverage of 36 primitives on ARC training set?

3. **Composition Algebra**: What formal structure? Group? Monoid? What identities hold?

4. **Background Exploitation**: Best encoding for negative space? Dual figure/ground encoding?

5. **Multi-Scale OTP**: How do pixel/object/grid encodings interact? Independent or bound?

6. **Visual System Grounding**: Map V1-V4 processing to encoding layers?

7. **Physics Encoding**: Which physics laws most predictive? Newton sufficient?

### 13.2 Neuroscience Research Threads

Based on the visual system analysis, these warrant deeper investigation:

1. **Recurrent processing**: How does feedback modulate encoding? Can we implement this?

2. **Mirror neuron architecture**: Patterns and transformations in same space—how exactly?

3. **VoE mechanism**: Precise encoding of "expected" vs "observed" vs "deviation"?

4. **Cross-modal binding**: Hardwired associations—is there a general mechanism?

5. **Mental simulation**: Computational difference between "seeing" and "imagining"?

### 13.3 Ablation Studies

| Component | Expected Impact if Removed |
|-----------|---------------------------|
| Multi-lens encoding | -15% accuracy |
| Physics priors | -10% accuracy |
| Negative space encoding | -5% accuracy |
| Lens discrimination | -10% accuracy |
| Monty Hall structure | -5% accuracy |
| Composition support | -20% accuracy |

---

## XIV. Theoretical Extensions and Refinements

**Version 3.0 Additions** — December 2025

This section synthesizes insights from cross-referencing the core theoretical documents (AI_PHILOSOPHY_SUMMARY, OTP_FOR_ARC_SUMMARY, FAMILY_AND_TRAJECTORY_FOR_ARC, HDC_TO_ARC_CROSSOVER, RELATIONAL_AI_IMPLEMENTATION_ROADMAP) against the architecture, identifying gaps, underdeveloped applications, and subtle insights that were not fully explored in the initial design.

---

### 14.1 Confidence Trajectories: A Universal Principle

#### The Core Insight

The GenomeVault project discovered that **the shape of confidence across multiple measurements reveals the nature of the match**—not just whether something matches, but *how* it matches. This is a universal principle that transcends the DNA domain.

**The Conceptual Foundation**:

When we test a hypothesis against multiple examples, we don't just get a set of scores—we get a *trajectory*. The trajectory's shape encodes meta-information about the hypothesis itself:

| Trajectory Shape | What It Reveals | Epistemic Status |
|------------------|-----------------|------------------|
| Rising (Ex1 < Ex2 < Ex3) | Hypothesis becoming clearer with more data | **Convergent** — genuine pattern |
| Stable high (Ex1 ≈ Ex2 ≈ Ex3) | Robust match across contexts | **Stable** — high confidence |
| Peak-then-drop (Ex1 < Ex2 > Ex3) | Partial match or overfitting | **Unstable** — requires scrutiny |
| Falling (Ex1 > Ex2 > Ex3) | Initial appearance was misleading | **Divergent** — wrong hypothesis |
| Oscillating | No consistent relationship | **Incoherent** — hypothesis doesn't apply |

**Why This Is Universal**:

This principle emerges from the nature of constraint satisfaction itself. A genuine pattern—one that reflects actual structure in the problem—should become *more* apparent as we add constraints (examples), not less. The Monty Hall effect tells us that each example concentrates probability; a rising trajectory means probability is concentrating *on this hypothesis*, while a falling trajectory means probability is concentrating *elsewhere*.

Mathematically: if hypothesis H is correct, then P(H|E₁,E₂,E₃) > P(H|E₁,E₂) > P(H|E₁). A falling trajectory implies ∂P(H|E)/∂n < 0, which means additional evidence is *disconfirming* the hypothesis.

**The Deeper Point**: Trajectory analysis lets us distinguish between:
- **True positives**: High score *and* stable/rising trajectory
- **Lucky guesses**: High score but falling trajectory (initial match was coincidental)
- **Emerging patterns**: Moderate score but rising trajectory (pattern becoming clearer)
- **Overfitting**: Peak-then-drop (matched specific features, not general pattern)

#### ARC Implementation

```python
@dataclass
class TrajectoryAnalysis:
    pattern: str  # 'RISING', 'STABLE_HIGH', 'PEAK_DROP', 'FALLING', 'OSCILLATING'
    confidence_adjustment: float  # Bonus/penalty based on trajectory
    interpretation: str
    raw_scores: List[float]

def analyze_verification_trajectory(candidate: TransformationCandidate) -> TrajectoryAnalysis:
    """
    Analyze the trajectory of verification scores across examples.
    
    Key insight: A candidate with [0.6, 0.7, 0.8] is fundamentally more
    trustworthy than one with [0.8, 0.7, 0.6], even though both average 0.7.
    """
    scores = candidate.verification_scores
    
    if len(scores) < 2:
        return TrajectoryAnalysis('INSUFFICIENT', 0.0, "Need more examples", scores)
    
    # Compute trajectory characteristics
    diffs = [scores[i+1] - scores[i] for i in range(len(scores)-1)]
    
    if all(d > 0.02 for d in diffs):
        return TrajectoryAnalysis(
            'RISING', +0.10,
            "Confidence increasing—pattern becoming clearer",
            scores
        )
    
    if all(s > 0.75 for s in scores) and max(scores) - min(scores) < 0.1:
        return TrajectoryAnalysis(
            'STABLE_HIGH', +0.15,
            "Robust match across all examples",
            scores
        )
    
    if all(d < -0.02 for d in diffs):
        return TrajectoryAnalysis(
            'FALLING', -0.20,
            "Confidence decreasing—initial match likely coincidental",
            scores
        )
    
    # Peak detection
    if len(scores) >= 3:
        peak_idx = scores.index(max(scores))
        if 0 < peak_idx < len(scores) - 1:
            if scores[peak_idx] > scores[0] and scores[peak_idx] > scores[-1]:
                return TrajectoryAnalysis(
                    'PEAK_DROP', -0.10,
                    "Peak then drop—possible overfitting or partial match",
                    scores
                )
    
    # Check for oscillation
    if len([d for d in diffs if d > 0.05]) >= 1 and len([d for d in diffs if d < -0.05]) >= 1:
        return TrajectoryAnalysis(
            'OSCILLATING', -0.15,
            "Inconsistent match—hypothesis may not generalize",
            scores
        )
    
    return TrajectoryAnalysis('AMBIGUOUS', 0.0, "No clear trajectory pattern", scores)
```

#### Multi-Depth Trajectory Extension

The trajectory principle extends beyond examples to **encoding depth**. A robust transformation should maintain confidence across encoding resolutions:

```python
def analyze_depth_trajectory(candidate, puzzle, depths=['LOW', 'MEDIUM', 'HIGH']):
    """
    Check if candidate is robust across encoding depths.
    
    Key insight from GenomeVault: If a match only works at one depth,
    it might be overfitting to encoding artifacts rather than genuine structure.
    """
    confidences = []
    for depth in depths:
        encoding = encode_at_depth(puzzle, depth)
        conf = verify_candidate(candidate, encoding)
        confidences.append(conf)
    
    if all(c > 0.7 for c in confidences):
        return 'ROBUST', +0.1
    elif confidences[0] > 0.8 and confidences[2] < 0.5:
        return 'SHALLOW_ARTIFACT', -0.15  # Overfitting to low-res features
    elif confidences[0] < 0.5 and confidences[2] > 0.8:
        return 'SUBTLE', 0.0  # Needs high-res to detect—neutral
    else:
        return 'UNCERTAIN', 0.0
```

---

### 14.2 Learning Phase vs. Problem-Solving Phase

A critical architectural distinction that was implicit but not formalized:

#### Two Distinct Phases

**LEARNING PHASE** (Offline, one-time per problem class):
- Analyze the ARC problem space itself
- Build and refine the primitive vocabulary
- Calibrate lens discrimination thresholds
- Develop K-line memory from solved puzzles
- Multi-pass deep analysis of training corpus
- Establish transformation frequency priors
- Encode conceptual understanding of the problem space

**PROBLEM-SOLVING PHASE** (Online, per-puzzle):
- Apply learned priors and structures
- Use 3 training examples for constraint collapse, NOT learning
- Rapid elimination via Monty Hall propagation
- K-line retrieval for similar puzzles
- Final answer generation

**Key Insight**: The three ARC training examples are for **constraint propagation**, not **training**. This is a fundamental distinction from machine learning paradigms. We're not learning the transformation from examples—we're using examples to eliminate impossible transformations.

#### K-Line Memory System Integration

From the Relational AI project, K-lines record successful patterns:

```python
@dataclass
class KLine:
    """Memory trace of successful problem-solving."""
    puzzle_signature: HDCVector  # Encoding of puzzle characteristics
    discriminative_lenses: List[str]
    winning_primitive: str
    composition_depth: int
    verification_trajectory: TrajectoryAnalysis
    puzzle_family: str
    timestamp: datetime

class KLineMemory:
    """
    Persistent memory across puzzles.
    Built during LEARNING PHASE, used during PROBLEM-SOLVING PHASE.
    """
    
    def record_success(self, puzzle, solution, trajectory):
        """After solving, record what worked."""
        kline = KLine(
            puzzle_signature=encode_puzzle_signature(puzzle),
            discriminative_lenses=solution.discriminative_lenses,
            winning_primitive=solution.primary_transform,
            composition_depth=solution.composition_depth,
            verification_trajectory=trajectory,
            puzzle_family=classify_puzzle_family(puzzle),
            timestamp=datetime.now()
        )
        self.store(kline)
    
    def prime_search(self, new_puzzle) -> SearchPriors:
        """
        Given a new puzzle, retrieve relevant K-lines to prime the search.
        
        This is how learning transfers: similar puzzles → similar solutions.
        """
        signature = encode_puzzle_signature(new_puzzle)
        similar_klines = self.retrieve_similar(signature, top_k=10)
        
        # Extract priors from successful past solutions
        lens_priors = Counter(k.discriminative_lenses[0] for k in similar_klines)
        transform_priors = Counter(k.winning_primitive for k in similar_klines)
        
        return SearchPriors(
            suggested_lens=lens_priors.most_common(1)[0][0],
            transform_likelihoods=transform_priors,
            expected_depth=np.mean([k.composition_depth for k in similar_klines])
        )
```

---

### 14.3 Three-Attempt Strategy: Confidence-Driven Diversity

ARC allows 3 submission attempts. The strategy should be driven by the **confidence gap** between candidates:

```python
@dataclass
class SubmissionStrategy:
    primary: TransformationCandidate
    secondary: Optional[TransformationCandidate]
    tertiary: Optional[TransformationCandidate]
    rationale: str

def select_three_attempts(candidates: List[TransformationCandidate],
                          collision_result: CollisionResult) -> SubmissionStrategy:
    """
    Select 3 submissions based on confidence gap.
    
    Key insight: Low-gap answers should involve DIVERSE architectures.
    High-gap answers should be VARIATIONS of the same architecture.
    """
    if len(candidates) == 0:
        return SubmissionStrategy(None, None, None, "No candidates")
    
    if len(candidates) == 1:
        return SubmissionStrategy(candidates[0], None, None, "Single candidate")
    
    gap = candidates[0].confidence - candidates[1].confidence
    
    if gap > 0.30:
        # HIGH CONFIDENCE: Submit variations of the winning hypothesis
        primary = candidates[0]
        # Generate parameter variations
        variations = generate_parameter_variations(primary, n=2)
        return SubmissionStrategy(
            primary=primary,
            secondary=variations[0] if variations else candidates[1],
            tertiary=variations[1] if len(variations) > 1 else None,
            rationale=f"High confidence (gap={gap:.2f}): variations of {primary.name}"
        )
    
    elif gap > 0.15:
        # MODERATE CONFIDENCE: Primary + different backup
        return SubmissionStrategy(
            primary=candidates[0],
            secondary=candidates[1],
            tertiary=candidates[2] if len(candidates) > 2 else None,
            rationale=f"Moderate confidence (gap={gap:.2f}): primary + alternatives"
        )
    
    else:
        # LOW CONFIDENCE: Maximize diversity
        # Select candidates from DIFFERENT transformation families
        diverse = select_diverse_candidates(candidates, n=3)
        return SubmissionStrategy(
            primary=diverse[0],
            secondary=diverse[1] if len(diverse) > 1 else None,
            tertiary=diverse[2] if len(diverse) > 2 else None,
            rationale=f"Low confidence (gap={gap:.2f}): maximizing diversity"
        )

def select_diverse_candidates(candidates, n=3):
    """
    Select candidates that represent different transformation families.
    
    Goal: If we're uncertain, cover different hypotheses rather than
    betting everything on one approach.
    """
    families = {
        'spatial': ['translate', 'gravity', 'center', 'corner', 'align'],
        'geometric': ['rotate', 'flip', 'scale', 'mirror'],
        'color': ['recolor', 'swap', 'inherit'],
        'structural': ['fill', 'outline', 'connect', 'crop'],
        'compositional': ['foreach', 'sequence', 'conditional']
    }
    
    selected = []
    used_families = set()
    
    for candidate in candidates:
        family = get_transformation_family(candidate.name, families)
        if family not in used_families:
            selected.append(candidate)
            used_families.add(family)
            if len(selected) >= n:
                break
    
    # Fill remaining slots with best candidates
    while len(selected) < n and len(selected) < len(candidates):
        for c in candidates:
            if c not in selected:
                selected.append(c)
                break
    
    return selected
```

---

### 14.4 Priors: Perceptual vs. Physical vs. Problem-Space

A refinement of the "physics priors" concept. The original GenomeVault priors were **objective biochemical constraints** (AT/GC ratios, codon structure). For ARC, we need to distinguish three types of priors:

#### Taxonomy of Priors

**1. PHYSICAL PRIORS** — Objective laws that apply universally:
```python
PHYSICAL_PRIORS = {
    # These are true regardless of human perception
    'conservation': "Things don't appear/disappear without cause",
    'continuity': "Smooth changes are more common than discontinuous",
    'locality': "Effects diminish with distance",
}
```

**2. PERCEPTUAL PRIORS** — Gestalt principles from human visual system:
```python
PERCEPTUAL_PRIORS = {
    # These are human-specific, not objective physics
    'proximity': "We group nearby things",
    'similarity': "We group similar things",
    'closure': "We complete incomplete shapes",
    'figure_ground': "We separate foreground from background",
    'symmetry': "We notice and prefer symmetry",
}
```

**3. PROBLEM-SPACE PRIORS** — ARC-specific statistical regularities:
```python
PROBLEM_SPACE_PRIORS = {
    # These are specific to ARC's design, learned from training set
    'grid_structure': "ARC likes grids and regular patterns",
    'color_semantics': "Colors often have consistent meaning within a task",
    'size_salience': "Largest/smallest objects often have special roles",
    'corner_markers': "Corners/edges often contain hints or keys",
}
```

#### How Priors Interact with Different Problem Types

```python
PRIOR_WEIGHTS_BY_FAMILY = {
    'P1_SPATIAL': {
        'physical': 0.4,     # Gravity, support matter here
        'perceptual': 0.3,   # Gestalt grouping relevant
        'problem_space': 0.3
    },
    'P2_COLOR_LOGIC': {
        'physical': 0.1,     # Less relevant
        'perceptual': 0.3,   # Color similarity grouping
        'problem_space': 0.6  # Color semantics dominate
    },
    'P3_GEOMETRIC': {
        'physical': 0.2,
        'perceptual': 0.5,   # Symmetry, rotation very perceptual
        'problem_space': 0.3
    },
    'P4_TOPOLOGICAL': {
        'physical': 0.3,     # Containment is quasi-physical
        'perceptual': 0.4,   # Figure/ground, closure
        'problem_space': 0.3
    },
    'P5_COMPOSITIONAL': {
        'physical': 0.2,
        'perceptual': 0.3,
        'problem_space': 0.5  # Meta-patterns are ARC-specific
    }
}
```

**Key Insight**: The gestalt principles are not "physics laws"—they're **subjective perceptual heuristics** that humans evolved. They're useful because ARC is designed by humans for humans, but they're not *true* in the way conservation laws are true.

---

### 14.5 Aggressive Compression and Multi-Fidelity Encoding

From the GenomeVault insight that information is **recovered at decode time through similarity calculation**, we can use more aggressive compression than naively expected.

#### The Theoretical Basis

In OTP, when we quantize to {-1, 0, +1}, magnitude information is discarded. But during matching:
```
similarity = Σ(encoded[d] × basis[d])
```

The magnitude **re-emerges** from the matching process. This is analogous to holographic encoding—the full signal can be reconstructed from partial information.

#### ARC Advantage: Low Stochastic Interference

DNA encoding had to contend with:
- Sequencing errors (~1%)
- Biological variation
- Complex biochemical interactions

ARC grids have **none of this**:
- Perfect data (no noise)
- Discrete colors (no continuous values)
- Small grids (max 30×30 = 900 pixels)
- Finite transformations (compositional vocabulary)

**Implication**: We can compress far more aggressively than GenomeVault.

#### Multi-Fidelity Agent Architecture

"Technocrat" and "Orator" models should prioritize different fidelity levels:

```python
class MultiFidelityArchitecture:
    """
    Balance 'forest for trees' based on system proclivities.
    
    Some agents work with lossy/compressed representations (gestalt, narrative).
    Others need pixel-perfect data (verification, application).
    """
    
    def __init__(self):
        # HIGH-LEVEL AGENTS (work with compressed/lossy encodings)
        self.gestalt_agent = GestaltAgent(fidelity='LOW')  # Big picture
        self.narrative_agent = NarrativeAgent(fidelity='LOW')  # Story coherence
        self.family_classifier = FamilyClassifier(fidelity='LOW')  # Puzzle type
        
        # MID-LEVEL AGENTS (work with medium fidelity)
        self.transform_detector = TransformDetector(fidelity='MEDIUM')
        self.composition_engine = CompositionEngine(fidelity='MEDIUM')
        
        # LOW-LEVEL AGENTS (need full fidelity)
        self.verifier = Verifier(fidelity='HIGH')  # Must check exact match
        self.applicator = Applicator(fidelity='HIGH')  # Must produce exact output
    
    def solve(self, puzzle):
        # Scout pass: LOW fidelity, fast
        low_enc = encode_at_fidelity(puzzle, 'LOW')
        family = self.family_classifier.classify(low_enc)
        gestalt_hypothesis = self.gestalt_agent.hypothesize(low_enc)
        
        # If gestalt is confident, try direct solution
        if gestalt_hypothesis.confidence > 0.8:
            # Verify at HIGH fidelity
            high_enc = encode_at_fidelity(puzzle, 'HIGH')
            if self.verifier.verify(gestalt_hypothesis, high_enc):
                return gestalt_hypothesis
        
        # Otherwise, proceed with full pipeline at appropriate fidelities
        med_enc = encode_at_fidelity(puzzle, 'MEDIUM')
        candidates = self.transform_detector.detect(med_enc)
        
        # ...
```

#### Recoverable Data Principle

**Key insight**: We can always re-encode from scratch if needed. The ARC grid is small enough that full re-encoding is cheap (~100ms). This means:

1. Start with aggressive compression for fast hypothesis generation
2. Use lossy encodings for high-level reasoning
3. Only invoke full-fidelity encoding at verification time
4. If verification fails, data is not lost—re-encode and try again

```python
def solve_with_compression_fallback(puzzle):
    """
    Try compressed first; fall back to full fidelity if needed.
    """
    # Attempt 1: Highly compressed
    compressed_enc = encode_highly_compressed(puzzle)
    candidates = generate_candidates_fast(compressed_enc)
    
    if candidates and candidates[0].confidence > 0.9:
        # Verify at full fidelity
        full_enc = encode_full_fidelity(puzzle)
        if verify_exact(candidates[0], full_enc):
            return candidates[0]
    
    # Attempt 2: Medium compression
    medium_enc = encode_medium_fidelity(puzzle)
    candidates = generate_candidates(medium_enc)
    # ...
    
    # Attempt 3: Full fidelity (slowest but most accurate)
    full_enc = encode_full_fidelity(puzzle)
    candidates = generate_candidates_exhaustive(full_enc)
    # ...
```

---

### 14.6 Problem Space Meta-Analysis

A systematic analysis of the ARC problem space itself, extracting statistical regularities that can inform priors:

#### Intra-Task Patterns (Within a Single Puzzle)

```python
@dataclass
class IntraTaskAnalysis:
    """What varies/stays constant within a single ARC task?"""
    
    # Grid dimensions
    grid_size_constant: bool  # Same size across all examples?
    size_change_pattern: Optional[str]  # 'input_larger', 'output_larger', 'varies'
    size_ratio_constant: bool  # Consistent input/output size ratio?
    
    # Color usage
    colors_used: Set[int]
    background_color: int
    color_count_constant: bool  # Same number of colors across examples?
    color_distribution_shift: Optional[Dict]  # How colors change
    
    # Object structure
    object_count_pattern: str  # 'constant', 'increasing', 'decreasing'
    component_count_constant: bool
    
    # Bounding box
    bbox_size_pattern: str  # How bounding box changes
    
    # Symmetry
    input_symmetry: List[str]  # What symmetries inputs have
    output_symmetry: List[str]  # What symmetries outputs have
    symmetry_delta: str  # 'increased', 'decreased', 'same'

def analyze_intra_task(puzzle: ARCPuzzle) -> IntraTaskAnalysis:
    """Extract patterns within a single task."""
    
    # Grid size analysis
    input_sizes = [(p.input.shape[0], p.input.shape[1]) for p in puzzle.training]
    output_sizes = [(p.output.shape[0], p.output.shape[1]) for p in puzzle.training]
    
    grid_size_constant = len(set(input_sizes)) == 1 and len(set(output_sizes)) == 1
    
    # Size change pattern
    size_changes = [
        (o[0] * o[1]) / (i[0] * i[1]) 
        for i, o in zip(input_sizes, output_sizes)
    ]
    size_ratio_constant = max(size_changes) - min(size_changes) < 0.1
    
    # Color analysis
    all_colors = set()
    color_counts_by_example = []
    for pair in puzzle.training:
        input_colors = set(pair.input.flatten())
        output_colors = set(pair.output.flatten())
        all_colors.update(input_colors, output_colors)
        
        color_counts_by_example.append({
            'input': Counter(pair.input.flatten()),
            'output': Counter(pair.output.flatten())
        })
    
    # Color distribution shift detection
    color_shift = detect_color_shift_pattern(color_counts_by_example)
    
    # Connected component analysis
    component_counts = [
        count_connected_components(p.input) 
        for p in puzzle.training
    ]
    output_component_counts = [
        count_connected_components(p.output) 
        for p in puzzle.training
    ]
    
    # Symmetry analysis
    input_symmetries = [detect_symmetries(p.input) for p in puzzle.training]
    output_symmetries = [detect_symmetries(p.output) for p in puzzle.training]
    
    return IntraTaskAnalysis(
        grid_size_constant=grid_size_constant,
        size_ratio_constant=size_ratio_constant,
        colors_used=all_colors,
        color_distribution_shift=color_shift,
        # ... etc
    )

def detect_color_shift_pattern(color_counts_by_example):
    """
    Detect systematic color count changes.
    
    Examples:
    - One color decreases by N, another increases by N → color change
    - Color counts invert → some kind of swap or inversion
    - One color disappears, another appears → replacement
    """
    shifts = []
    for example in color_counts_by_example:
        input_counts = example['input']
        output_counts = example['output']
        
        delta = {}
        all_colors = set(input_counts.keys()) | set(output_counts.keys())
        for c in all_colors:
            delta[c] = output_counts.get(c, 0) - input_counts.get(c, 0)
        
        shifts.append(delta)
    
    # Check for consistent patterns
    if all(s == shifts[0] for s in shifts):
        return {'pattern': 'CONSTANT_SHIFT', 'shift': shifts[0]}
    
    # Check for proportional patterns
    # ... more sophisticated analysis
    
    return None
```

#### Inter-Task Patterns (Across the ARC Corpus)

Statistical regularities across all ARC tasks:

```python
ARC_CORPUS_STATISTICS = {
    # Grid sizes
    'typical_input_size': (10, 10),  # Median
    'typical_output_size': (10, 10),
    'max_grid_size': (30, 30),
    'min_grid_size': (1, 1),
    
    # Color usage
    'colors_typically_used': 3.5,  # Mean colors per puzzle
    'background_color': 0,  # Almost always black
    
    # Transformation types (estimated from training set)
    'transformation_frequencies': {
        'recolor': 0.18,
        'translate': 0.15,
        'copy': 0.12,
        'fill': 0.10,
        'rotate': 0.08,
        'scale': 0.08,
        'gravity': 0.06,
        'foreach': 0.10,
        'conditional': 0.08,
        'other': 0.05,
    },
    
    # Composition depth
    'single_primitive': 0.40,  # 40% of tasks are single operation
    'two_primitive': 0.35,
    'three_plus': 0.25,
}
```

#### Example Progression Patterns

**Key insight**: Within a task, examples often follow a progression:

```python
def detect_example_progression(puzzle):
    """
    Detect if examples show a progression pattern.
    
    Common patterns:
    - Size progression: 1×1 → 2×2 → 3×3 → ...
    - Complexity progression: simple case → more complex
    - Count progression: 1 object → 2 objects → 3 objects
    """
    sizes = [p.input.shape[0] * p.input.shape[1] for p in puzzle.training]
    objects = [count_objects(p.input) for p in puzzle.training]
    
    if is_arithmetic_sequence(sizes):
        return ProgressionPattern('SIZE', sizes)
    
    if is_arithmetic_sequence(objects):
        return ProgressionPattern('OBJECT_COUNT', objects)
    
    return None
```

---

### 14.7 Answer Keys: A New Primitive

Some ARC tasks include **answer keys**—visual hints that guide the transformation:

```python
# New primitive to add to vocabulary
'answer_key': {
    'description': "A figure or marker that specifies the transformation",
    'parameters': ['key_type', 'location'],
    'physics_grounding': 'instruction',
    'examples': [
        "Small colored pixel in corner indicates output color",
        "Arrow shape indicates movement direction",
        "Number of pixels indicates repetition count",
        "Pattern in margin serves as template"
    ]
}

def detect_answer_key(grid: np.ndarray, objects: List[GridObject]) -> Optional[AnswerKey]:
    """
    Detect if any object serves as an "answer key" rather than
    participating directly in the transformation.
    
    Heuristics:
    - Isolated single pixels in corners/edges
    - Objects that don't match the main structure
    - Small objects with unique colors
    - Objects that appear in same position across all examples
    """
    candidates = []
    
    for obj in objects:
        # Check for isolation (not touching other objects)
        if is_isolated(obj, objects):
            candidates.append(obj)
        
        # Check for corner/edge position
        if is_in_corner(obj, grid.shape) or is_on_edge(obj, grid.shape):
            candidates.append(obj)
        
        # Check for unique color
        if obj.color not in [o.color for o in objects if o.id != obj.id]:
            candidates.append(obj)
    
    if not candidates:
        return None
    
    # Score candidates by how "key-like" they are
    best = max(candidates, key=lambda o: score_as_answer_key(o, grid, objects))
    
    if score_as_answer_key(best, grid, objects) > ANSWER_KEY_THRESHOLD:
        return AnswerKey(
            object=best,
            interpretation=interpret_key(best, grid),
            confidence=score_as_answer_key(best, grid, objects)
        )
    
    return None

def interpret_key(key_obj: GridObject, grid: np.ndarray) -> Dict:
    """
    Interpret what the answer key is telling us.
    """
    interpretations = {}
    
    # Color interpretation
    interpretations['target_color'] = key_obj.color
    
    # Count interpretation (area = repetition count?)
    interpretations['count'] = key_obj.area
    
    # Position interpretation
    corner = which_corner(key_obj, grid.shape)
    if corner:
        interpretations['direction'] = corner_to_direction(corner)
    
    # Shape interpretation
    if is_arrow_shape(key_obj):
        interpretations['direction'] = arrow_direction(key_obj)
    
    return interpretations
```

---

### 14.8 Collision Classification Refinement

From the Relational AI project, collision dynamics should **classify** the type of collision before resolving:

```python
COLLISION_TAXONOMY = {
    'UNANIMOUS': {
        'threshold': 0.85,
        'description': "All agents agree",
        'confidence': 0.95,
        'action': "Accept consensus"
    },
    'CONSTRUCTIVE': {
        'threshold': 0.60,
        'description': "Aligned with productive diversity",
        'confidence': 0.80,
        'action': "Synthesize perspectives"
    },
    'INTERFERENCE': {
        'threshold': 0.40,
        'description': "Partial agreement, partial conflict",
        'confidence': 0.60,
        'action': "Weighted resolution, flag uncertainty"
    },
    'DESTRUCTIVE': {
        'threshold': 0.0,
        'description': "Genuine conflict, no consensus",
        'confidence': 0.30,
        'action': "Escalate, expand search, or diversify submissions"
    }
}

def classify_collision(agent_outputs: List[AgentOutput]) -> CollisionType:
    """
    Classify the type of collision between agents.
    
    Key insight: The collision TYPE tells us what action to take,
    not just the final answer.
    """
    if len(agent_outputs) < 2:
        return 'UNANIMOUS', 0.95
    
    # Compute pairwise similarities
    similarities = []
    for i, a1 in enumerate(agent_outputs):
        for a2 in agent_outputs[i+1:]:
            sim = cosine_similarity(a1.encoding, a2.encoding)
            similarities.append(sim)
    
    avg_sim = np.mean(similarities)
    min_sim = np.min(similarities)
    
    # Classify
    if avg_sim > 0.85 and min_sim > 0.70:
        return 'UNANIMOUS', COLLISION_TAXONOMY['UNANIMOUS']['confidence']
    elif avg_sim > 0.60:
        return 'CONSTRUCTIVE', COLLISION_TAXONOMY['CONSTRUCTIVE']['confidence']
    elif avg_sim > 0.40:
        return 'INTERFERENCE', COLLISION_TAXONOMY['INTERFERENCE']['confidence']
    else:
        return 'DESTRUCTIVE', COLLISION_TAXONOMY['DESTRUCTIVE']['confidence']
```

---

### 14.9 Two-Pass Scout Strategy

From the GenomeVault insight: ~40-60% of puzzles may be solvable with minimal encoding.

```python
def solve_two_pass(puzzle: ARCPuzzle) -> Solution:
    """
    Two-pass strategy: Try cheap first, escalate only if needed.
    """
    # ═══════════════════════════════════════════
    # SCOUT PASS: Fast, shallow, compressed
    # ═══════════════════════════════════════════
    
    scout_encoding = encode_shallow(puzzle)
    scout_candidates = generate_candidates(scout_encoding, top_k=10)
    
    # Check if scout is sufficient
    if scout_candidates:
        best = scout_candidates[0]
        trajectory = analyze_verification_trajectory(best)
        
        if best.confidence > 0.85 and trajectory.pattern in ['RISING', 'STABLE_HIGH']:
            # Scout succeeded!
            return Solution(
                candidate=best,
                confidence=best.confidence,
                method='SCOUT',
                compute_cost='LOW'
            )
    
    # ═══════════════════════════════════════════
    # FULL PASS: Deep, multi-lens, expensive
    # ═══════════════════════════════════════════
    
    full_encoding = encode_deep_multilens(puzzle)
    full_candidates = generate_candidates_exhaustive(full_encoding)
    
    # Full Monty Hall propagation
    survivors = monty_hall_filter(full_candidates, puzzle.training)
    
    # Collision dynamics
    collision_result = collision_engine.collide(survivors, puzzle)
    
    return Solution(
        candidate=collision_result.best,
        confidence=collision_result.confidence,
        method='FULL',
        compute_cost='HIGH'
    )
```

---

### 14.10 Summary: Priority Additions for Version 3.0

| Addition | Section | Effort | Impact | Status |
|----------|---------|--------|--------|--------|
| Trajectory analysis | 14.1 | Medium | High | NEW |
| Learning vs. solving phases | 14.2 | Low | High | NEW |
| K-line memory | 14.2 | High | High | NEW |
| Three-attempt diversity | 14.3 | Low | Medium | NEW |
| Prior taxonomy | 14.4 | Medium | Medium | NEW |
| Multi-fidelity encoding | 14.5 | Medium | High | NEW |
| Problem space meta-analysis | 14.6 | High | Medium | NEW |
| Answer key primitive | 14.7 | Low | Medium | NEW |
| Collision classification | 14.8 | Low | Medium | NEW |
| Two-pass scout strategy | 14.9 | Low | High | NEW |

---

## Appendices

### Appendix A: HDC Operations

```python
def bind(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    """Binding operation (element-wise XOR for binary, multiply for real)."""
    return a * b

def bundle(vectors: List[np.ndarray]) -> np.ndarray:
    """Bundling operation (element-wise addition + normalization)."""
    if not vectors:
        return np.zeros(ENCODING_DIM)
    result = np.sum(vectors, axis=0)
    norm = np.linalg.norm(result)
    return result / norm if norm > 0 else result

def permute(v: np.ndarray, shift: int) -> np.ndarray:
    """Permutation operation (circular shift)."""
    return np.roll(v, shift)

def scale(v: np.ndarray, factor: float) -> np.ndarray:
    """Scale vector by factor."""
    return v * factor

def cosine_similarity(a: np.ndarray, b: np.ndarray) -> float:
    """Cosine similarity between vectors."""
    norm_a = np.linalg.norm(a)
    norm_b = np.linalg.norm(b)
    if norm_a == 0 or norm_b == 0:
        return 0.0
    return np.dot(a, b) / (norm_a * norm_b)
```

### Appendix B: 36 Transformation Primitives (Summary)

```
MOVEMENT (6):     translate, align, gravity, center, corner, scatter
ROTATION (4):     rotate, flip, mirror, spiral
SCALING (3):      scale, stretch, fit
CREATION (4):     copy, tile, delete, spawn
COLOR (3):        recolor, swap, inherit
STRUCTURE (6):    outline, fill, connect, crop, extend, mask
CONDITIONAL (6):  foreach, if_largest, if_smallest, if_touching, if_inside, if_position
COMPOSITION (4):  sequence, parallel, conditional, inverse

TOTAL: 36 primitives
```

### Appendix C: Core Knowledge Priors (Physics-Grounded)

```python
CORE_KNOWLEDGE = {
    # Objectness (2 months)
    'object_permanence': 0.15,   # Objects persist
    'object_cohesion': 0.15,    # Objects move as units
    
    # Physics (2-4 months)
    'gravity': 0.12,            # Unsupported → fall
    'support': 0.10,            # Rest on surfaces
    'containment': 0.10,        # Inside stays inside
    'solidity': 0.08,           # No interpenetration
    
    # Goals
    'completion': 0.10,         # Partial → complete
    'symmetry': 0.10,           # Restore symmetry
    
    # Simplicity
    'occam': 0.10,              # Prefer simple
}
```

### Appendix D: Gestalt → Physics Mapping

```
Proximity    → Newton's inverse-square (nearby = stronger influence)
Similarity   → Conservation laws (same material = same dynamics)
Continuity   → Inertia (objects in motion stay in motion)
Closure      → Object permanence (occluded parts exist)
Figure/Ground → Attention filtering (focus on behaviorally relevant)
Common Fate  → Rigid body dynamics (connected parts move as unit)
```

---

## References

1. Chollet, F. (2019). *On the Measure of Intelligence*. arXiv:1911.01547
2. Minsky, M. (1986). *The Society of Mind*. Simon & Schuster.
3. Winston, P. H. (2011). *The Strong Story Hypothesis*. AAAI Fall Symposium.
4. Kanerva, P. (2009). *Hyperdimensional Computing*. Cognitive Computation.
5. Spelke, E. S., & Kinzler, K. D. (2007). *Core knowledge*. Developmental Science.
6. Lamme, V. A., & Roelfsema, P. R. (2000). *The distinct modes of vision offered by feedforward and recurrent processing*. Trends in Neurosciences.
7. Baillargeon, R. (1995). *Physical reasoning in infancy*. The Cognitive Neurosciences.
8. Rizzolatti, G., & Craighero, L. (2004). *The mirror-neuron system*. Annual Review of Neuroscience.

---

**Document Version**: 3.0  
**Last Updated**: December 2025  
**Status**: Architecture Specification (OTP-Grounded, Visual System Integrated, Theoretically Extended)

---

*"The question is not 'how smart can we make it?' but 'how do we make it genuinely be what it is?'"*

*"Vision is not a sensor—it's a simulation engine."*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[Orthogonal Ternary Projection]] — Ternary encoding foundations
- [[FDSC Framework]] — Constraint navigation framework
- [[Multi-Scale Lens Architecture]] — Multi-scale encoding
