---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding, Multi-Scale Lens Architecture]
---

# ARC Conceptual Architecture: From Theory to Engineering

**Version 2.0** | January 2026

*How the ARC system translates theoretical principles into engineered reality.*

**v2.0 Update**: Comprehensive rewrite with enhanced ASCII diagrams:
- Added Master System Flow (biochemistry pathway style)
- Added Merkle Tree O(1) Compatibility visualization
- Added Hub-and-Spoke Lexicon with promotion criteria
- Added 8 Learning Networks integration diagram
- Updated 20-Cell Encoding Matrix (detailed)

> **v1.5 Update**: COMPREHENSIVE AUDIT FIX - Synthesized fixes from external + independent audits targeting 98-100% detection and 70-90% synthesis:
>
> **Detection Enhancements (Phase 7)** - Targeting 98-100% detection:
> 1. **Gravity Detector** (+5-8%): `_detect_gravity_pattern()` with obstacle detection and directional analysis
> 2. **Periodicity Fix** (+3-5%): Fixed `detect_periodicity()` stub with full tile repetition detection
> 3. **Ground Symbol Boost** (+2-4%): Increased boost from 0.15 to 0.40
> 4. **Hole/Topology Detection** (+2-4%): New `detect_holes()` for enclosed background regions
>
> **Learning Network Fixes (Phase 8)** - Enabling active learning:
> 1. **DimensionalContext Carryover**: Session persistence via `_session_context` in coordinator
> 2. **Anti-Hebbian Learning**: Exponential factors (1.3x success / 0.6x failure) replacing weak 1.1x/0.9x
> 3. **Near-Miss Learning**: `_handle_near_miss()` captures 80-99% accuracy attempts for proportional learning
>
> **Tier Execution Integration (Phases 2-3)**:
> 1. **Tier-Aware Execution**: `execute_tier_decomposition()` method with selector/role/force/combinator support
> 2. **UDLA Boost Enhancement**: 20%→30% with canonicalization
> 3. **Censor Filtering**: Two-tier filtering (soft 0.7 threshold, hard 0.8 filter)

> **v1.4 Update**: CRITICAL SYNTHESIS FIX - Four root cause fixes that bridge the gap between 93.6% detection and 6.1% synthesis:
> 1. **Name Mapping**: Added `canonicalize()` call in tier_synthesizer to translate detection names (e.g., 'crop_to_content') to DSL names (e.g., 'crop')
> 2. **Executor Aliasing**: Added canonicalization fallback in primitive_executor.simple_execute() for unknown primitives
> 3. **Stack Semantics**: Fixed RE-ARC stack return to use stack[-1] (top) not iterate backward to stack[0] (original input)
> 4. **PIR Integration**: Connected PerceptualInterpretationRecord to argument inference for object-aware parameter extraction

> **v1.3 Update**: Critical fix for HDC architecture - corrected bank-family naming to match TransformFamily enum (MOVEMENT, ROTATION, SCALING, CREATION, COLOR, STRUCTURE, CONDITIONAL, COMPOSITION). Fixed documentation of OTP bank layout and routing examples.

> **v1.2 Update**: Added Phase D enhancements: Bank-specific HDC similarity visualization, conditional primitive execution flow, extent modifiers diagram, IterationMode control, and PIR→operators pipeline.

> **v1.1 Update**: Added Tier Validation Architecture section with ASCII visualization of TierValidator, RoleInferrer, CombinatorExpander, MaterializationPlan, and DirectionResolver pipeline.

---

## Document Purpose

This document bridges the gap between:
- **Theory** → [ARC Recursive AGI Architecture v11.0](./ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md)
- **Practice** → [ARC System Walkthrough v5.0](./ARC_SYSTEM_WALKTHROUGH_v5.0.md)

Where the Theory document explains *why* and the Walkthrough explains *how to run*, this document explains *how it works*—the engineering translation of each theoretical component.

---

## Table of Contents

1. [Part I: The Computational Foundation](#part-i-the-computational-foundation)
2. [Part II: Perception Layer](#part-ii-perception-layer)
3. [Part III: The Search Space Problem](#part-iii-the-search-space-problem)
4. [Part IV: The Synthesis Engine](#part-iv-the-synthesis-engine)
5. [Part V: The Learning Architecture](#part-v-the-learning-architecture)
6. [Part VI: The Primitive System](#part-vi-the-primitive-system)
7. [Part VII: Integration](#part-vii-integration)

---

## Part I: The Computational Foundation

### The Four Pillars

The entire system rests on four foundational mechanisms. Each solves a specific problem in the reasoning pipeline.

```
┌────────────────────────────────────────────────────────────────┐
│                      THE FOUR PILLARS                          │
├────────────────┬────────────────┬───────────────┬──────────────┤
│      HDC       │    LEXICON     │  SCALE×LENS   │     OTP      │
│   (8192-D)     │  (Hub-Spoke)   │   (4×5=20)    │  (8 Banks)   │
├────────────────┼────────────────┼───────────────┼──────────────┤
│ Semantic       │ Crystallized   │ Perceptual    │ Search       │
│ similarity     │ experience     │ partitioning  │ elimination  │
├────────────────┼────────────────┼───────────────┼──────────────┤
│ Cosine         │ Hierarchical   │ Scale: PIXEL, │ Bank silence │
│ distance       │ retrieval      │ LOCAL,        │ = elimination│
│                │                │ REGIONAL,     │              │
│                │                │ GLOBAL        │              │
├────────────────┼────────────────┼───────────────┼──────────────┤
│ src/encoding/  │ data/          │ src/encoding/ │ src/otp/     │
│ hdc.py         │ task_lexicon   │ perceptual.py │ routing.py   │
│                │ .json          │               │              │
└────────────────┴────────────────┴───────────────┴──────────────┘
```

**Why these four?**

1. **HDC (Hyperdimensional Computing)**: Provides the *language* for comparing transformations. Without it, we'd need exact matches. With it, we can say "this task is *similar to* that task" and transfer knowledge.

2. **Lexicon**: The *memory* of solved problems. But not just raw solutions—organized hierarchically so retrieval is O(log N) rather than O(N). Hubs group similar transformations; spokes are specific adaptations.

3. **Scale×Lens**: The *perceptual filter*. A 30×30 grid has vastly more structure than we can exhaustively analyze. Scale×Lens partitions perception into 20 manageable channels, each asking a different question about the input.

4. **OTP Routing**: The *eliminator*. 300+ primitives × depth 4 = millions of possible programs. OTP eliminates entire families of primitives before search begins, cutting the space by ~58%.

---

### HDC Encoding Hierarchy

Information flows through four encoding layers, from raw pixels to semantic signatures.

```
┌──────────────────────────────────────────────────────────────┐
│                    LAYER 3: SIGNATURES                       │
│                                                              │
│   task_signature = perceptual_sig ⊕ transform_sig            │
│   Transform = 0.7×delta + 0.3×appearance                     │
└──────────────────────────────────┬───────────────────────────┘
                                   │
┌──────────────────────────────────▼───────────────────────────┐
│                    LAYER 2: DELTAS                           │
│                                                              │
│   delta = encode(output) - encode(input)                     │
│   Captures transformation, not endpoints                     │
└──────────────────────────────────┬───────────────────────────┘
                                   │
┌──────────────────────────────────▼───────────────────────────┐
│                    LAYER 1: PERCEPTUAL                       │
│                                                              │
│   PIR (Perceptual Interpretation Record)                     │
│   Objects, colors, symmetry, boundaries                      │
└──────────────────────────────────┬───────────────────────────┘
                                   │
┌──────────────────────────────────▼───────────────────────────┐
│                    LAYER 0: GROUND SYMBOLS                   │
│                                                              │
│   N_1...N_10  (numeric)      S_point, S_line...  (shape)    │
│   R_empty, R_full  (reference)    A_h, A_v  (axis)          │
│   25 canonical reference vectors                             │
└──────────────────────────────────────────────────────────────┘
```

**The Key Insight: Delta Encoding**

Traditional approaches encode what the input and output *look like*. We encode what *changed*.

```
Input:  [red square at top-left]     → encode → vector_input
Output: [red square at bottom-right] → encode → vector_output

Delta = vector_output - vector_input
      = "movement from top-left to bottom-right"
```

This means two tasks with completely different colors, shapes, and sizes can have *identical* deltas if they share the same transformation. That's the foundation of transfer learning in this system.

**Implementation Files:**
| Layer | Implementation |
|-------|----------------|
| Ground Symbols | `src/encoding/ground_symbols.py` |
| Perceptual | `src/encoding/perceptual.py` |
| Delta | `src/encoding/delta_encoder.py` |
| Signatures | `src/encoding/hdc.py` |

---

## Part II: Perception Layer

### Perceptual Interpretation Record (PIR)

Before any transformation is attempted, the system builds a complete perceptual analysis of the input. This isn't just preprocessing—it's the foundation for all routing decisions.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    PERCEPTUAL INTERPRETATION RECORD (PIR)                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   OBJECT-LEVEL ANALYSIS                                                     │
│   ─────────────────────                                                     │
│   DetectedObject:                                                           │
│       id: "obj_1"                                                           │
│       pixels: {(0,0), (0,1), (1,0), (1,1)}                                  │
│       color: 3                                                              │
│       bounding_box: (0, 0, 1, 1)                                            │
│       centroid: (0.5, 0.5)                                                  │
│       area: 4                                                               │
│       perimeter: 4                                                          │
│       is_noise: False                                                       │
│                                                                             │
│   CONTAINMENT RELATIONS                                                     │
│   ─────────────────────                                                     │
│   ContainmentRelation:                                                      │
│       container: "obj_1"                                                    │
│       contained: ["obj_2", "obj_3"]                                         │
│       depth: 1                                                              │
│                                                                             │
│   SYMMETRY DETECTION                                                        │
│   ──────────────────                                                        │
│   symmetry_type: SymmetryType.HORIZONTAL                                    │
│   symmetry_axis: 4.5  (between rows 4 and 5)                                │
│   symmetry_confidence: 0.92                                                 │
│                                                                             │
│   NOISE DETECTION                                                           │
│   ───────────────                                                           │
│   noise_mask: [[0,0,1],[0,0,0],[1,0,0]]                                     │
│   noise_ratio: 0.07                                                         │
│                                                                             │
│   GESTALT FEATURES                                                          │
│   ────────────────                                                          │
│   figure_ground_ratio: 0.35                                                 │
│   quadrant_distribution: {"NW": 0.4, "NE": 0.3, "SW": 0.2, "SE": 0.1}       │
│   dominant_axis: "horizontal"                                               │
│                                                                             │
│   META                                                                      │
│   ────                                                                      │
│   confidence: 0.88                                                          │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

**Why build a PIR?**

The PIR enables *pattern-driven routing*. Instead of blindly trying all 300+ primitives, the system can reason:

- "PIR shows containment → try FILL_INTERIOR first"
- "PIR shows horizontal symmetry → try HMIRROR"
- "PIR shows high noise_ratio → try DENOISE"

This is the perceptual foundation for the Story Network (Part V).

---

### Background Detection: The Foundation of Figure-Ground

Background detection is **foundational** to the entire perception layer.
Unlike simple "most common color" heuristics, we use **exclusion-based detection**.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    BACKGROUND DETECTION BY EXCLUSION                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   WHY EXCLUSION WORKS                                                       │
│   ───────────────────                                                       │
│   • ARC can use ANY color for ANY role (color 0 is not always background)   │
│   • Structural elements (borders, lines) may be the most common color       │
│   • Background is defined by what it ISN'T: not a border, not an object,    │
│     not a pattern carrier                                                   │
│                                                                             │
│   5-STAGE PIPELINE                                                          │
│   ────────────────                                                          │
│   Stage 1: Border Detection     - Colors forming complete grid edges        │
│   Stage 2: Structural Detection - Colors forming lines, grids, patterns     │
│   Stage 3: Object Detection     - Colors forming bounded objects            │
│   Stage 4: Negative Space       - Coherence check on remaining candidates   │
│   Stage 5: Final Selection      - Weighted scoring, pick highest confidence │
│                                                                             │
│   OUTPUT                                                                    │
│   ──────                                                                    │
│   BackgroundDetectionResult:                                                │
│       background_color: int          # Detected background (0-9)            │
│       confidence: float              # 0.0 to 1.0                           │
│       excluded_colors: Set[int]      # Colors confirmed as NOT background   │
│       is_ambiguous: bool             # True if confidence < 0.5             │
│       alternatives: List[Tuple]      # Backup candidates with scores        │
│                                                                             │
│   INTEGRATION POINTS                                                        │
│   ──────────────────                                                        │
│   • PrimitiveContext: Stores background_color, background_confidence        │
│   • HDC Encoders: All use detected background for figure-ground masks       │
│   • RED ALERTs: Pattern detection uses background for color filtering       │
│   • Near-Miss Analysis: Background confidence affects repair strategies     │
│   • Primitive Scoring: Color primitives penalized when bg_conf < 0.6        │
│                                                                             │
│   KEY FILE: src/encoding/background_detector.py                             │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

**Why exclusion beats frequency?**

Consider a task where color 5 fills the border (most common) but the interior empty space is color 0. A frequency-based approach would call 5 the background, missing that the actual background is 0. Exclusion correctly identifies that 5 is structural (forms the border) and eliminates it, leaving 0 as the true background.

---

## Part III: The Search Space Problem

### OTP: Orthogonal Ternary Projection

With 300+ primitives and depth-4 search, we face millions of possible programs. OTP solves this by *eliminating entire families* before search begins.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    OTP ELIMINATION SYSTEM (v5.0)                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   CORE INSIGHT: "Informational Zeros"                                       │
│   ─────────────────────────────────────                                     │
│   In OTP encoding, zeros are NOT absence - they are INFORMATION.            │
│   A zero in a bank means: "this transformation is NOT in this family"       │
│   This enables automatic elimination of entire primitive families.          │
│                                                                             │
│   THE THREE TYPES OF ZERO                                                   │
│   ───────────────────────                                                   │
│   Type 1: Absence      - Unused capacity (no information)                   │
│   Type 2: Structural   - Predetermined by structure (low info)              │
│   Type 3: Orthogonality - Active exclusion (HIGH information) ← WE USE THIS │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   BANK LAYOUT (8 banks × 1024 dims = 8192 total)                            │
│   *** NOTE: These match TransformFamily enum in src/primitives/__init__.py  │
│                                                                             │
│   Bank 0 [0-1023]:     MOVEMENT     translate, gravity, shift, align...     │
│   Bank 1 [1024-2047]:  ROTATION     rot90, rot180, hmirror, vmirror...      │
│   Bank 2 [2048-3071]:  SCALING      upscale, downscale, crop, tile...       │
│   Bank 3 [3072-4095]:  CREATION     copy, delete, spawn, paint...           │
│   Bank 4 [4096-5119]:  COLOR        recolor, swap, fill, replace...         │
│   Bank 5 [5120-6143]:  STRUCTURE    outline, connect, crop, extend...       │
│   Bank 6 [6144-7167]:  CONDITIONAL  foreach, if_largest, extract...         │
│   Bank 7 [7168-8191]:  COMPOSITION  sequence, compose, chain, iterate...    │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   ELIMINATION MECHANISMS                                                    │
│                                                                             │
│   1. BANK-BASED ELIMINATION (Monty Hall Effect)                             │
│      If delta encoding has zero activity in a bank →                        │
│      ALL primitives in that bank are eliminated from search                 │
│      Example: Zero in bank 1 → eliminate all ROTATION primitives            │
│                                                                             │
│   2. ANTONYM ELIMINATION                                                    │
│      When a primitive is detected with high confidence →                    │
│      Its antonym is automatically eliminated                                │
│                                                                             │
│      Antonym pairs:                                                         │
│      • rot90 ↔ rot270                                                       │
│      • hmirror ↔ vmirror                                                    │
│      • hconcat ↔ vconcat                                                    │
│      • upscale ↔ downscale                                                  │
│                                                                             │
│   3. MINORITY CHANNEL BOOST (NEW v5.0)                                      │
│      SNR ∝ 1/√(channel_load)                                                │
│      Minority banks (low activity) get 1.3× boost                           │
│      Sparse channels provide STRONGER signal than dense ones                │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   OTP ROUTER (NEW v5.0)                                                     │
│                                                                             │
│   The OTPRouter provides high-level family routing:                         │
│                                                                             │
│   1. Compute OTP profile (per-bank activity, density, load)                 │
│   2. Apply Monty Hall elimination (zero banks → eliminate families)         │
│   3. Apply minority boost (sparse banks → boost families)                   │
│   4. Match against family holograms + theory seeds                          │
│   5. Return RoutingResult with scores and recommendations                   │
│                                                                             │
│   Theory Seeds: Cold-start priors define expected bank patterns per family  │
│   Family Holograms: Bundled representations with OTP signatures             │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   METRICS (2025-12-29 v5.0)                                                 │
│                                                                             │
│   Average families eliminated: 5.1 per task                                 │
│   Average search space reduction: 58.5%                                     │
│   Tasks with minority boost: 38%                                            │
│   New task solve rate: 10% (up from 8% baseline)                            │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### OTP Routing Example

```
Task: Rotate grid 90° clockwise

Bank Analysis:
  Bank 0 (MOVEMENT):    activation = 0.05  ← ELIMINATE
  Bank 1 (ROTATION):    activation = 0.89  ← HIGH
  Bank 2 (SCALING):     activation = 0.02  ← ELIMINATE
  Bank 3 (CREATION):    activation = 0.01  ← ELIMINATE
  Bank 4 (COLOR):       activation = 0.01  ← ELIMINATE
  Bank 5 (STRUCTURE):   activation = 0.12  ← keep (weak)
  Bank 6 (CONDITIONAL): activation = 0.03  ← ELIMINATE
  Bank 7 (COMPOSITION): activation = 0.08  ← keep (weak)

Eliminated: 5 banks (62.5%)
Remaining: rot90, rot180, rot270, hmirror, vmirror, transpose, ...
```

The search immediately focuses on the correct family (ROTATION, Bank 1).

---

### Hub-and-Spoke Lexicon Architecture

The Lexicon stores solutions in a hierarchical hub-spoke structure enabling efficient retrieval:

```
┌─────────────────────────────────────────────────────────────────────────────────────────┐
│                           HUB-AND-SPOKE LEXICON                                         │
├─────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                         │
│                                       ┌─────────┐                                       │
│                                       │   HUB   │                                       │
│                                  ┌────│(canonic)│────┐                                  │
│                                  │    └────┬────┘    │                                  │
│                                  │         │         │                                  │
│                       ┌──────────┴───┐     │    ┌────┴──────────┐                       │
│                       │              │     │    │               │                       │
│                  ┌────┴────┐    ┌────┴────┐    ┌────┴────┐    ┌────┴────┐              │
│                  │ Spoke A │    │ Spoke B │    │ Spoke C │    │ Spoke D │              │
│                  │ succ: 7 │    │ succ: 3 │    │ succ:10 │    │ succ: 1 │              │
│                  │ conf:0.8│    │ conf:0.6│    │ conf:0.9│    │ conf:0.4│              │
│                  └────┬────┘    └────┬────┘    └────┬────┘    └────┬────┘              │
│                       │              │              │              │                    │
│                       ▼              ▼              ▼              ▼                    │
│                    GROWING        GROWING       PROMOTE!        DECAY                   │
│                                                     │                                   │
│                                                     ▼                                   │
│   ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│   │                     PROMOTION CRITERIA                                          │   │
│   │                                                                                 │   │
│   │   ✓ success_count >= 10  (must solve 10 different tasks)                       │   │
│   │   ✓ confidence >= 0.85   (accumulated confidence score)                        │   │
│   │   ✓ existing_hubs_in_family >= 3  (ensures family maturity)                    │   │
│   │   ✓ passes validation against existing hubs  (no conflicts)                    │   │
│   │                                                                                 │   │
│   │   Result: Spoke C → New Hub                                                     │   │
│   └─────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                         │
│   ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│   │                     TWO-TIERED DECAY                                            │   │
│   │                                                                                 │   │
│   │   Phase 1: Exponential Decay                                                    │   │
│   │   confidence = confidence × 0.97^failures                                       │   │
│   │   Floor: 0.8 (stop exponential at this point)                                   │   │
│   │                                                                                 │   │
│   │   Phase 2: Linear Decay                                                         │   │
│   │   confidence = confidence - 0.001 × failures                                    │   │
│   │   Hard Floor: 0.4 (below this → node death)                                     │   │
│   │                                                                                 │   │
│   │   Node Birth:  Confidence > 0.5, at least 3 successes                          │   │
│   │   Node Death:  Confidence < 0.4, OR 10+ consecutive failures                   │   │
│   └─────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                         │
└─────────────────────────────────────────────────────────────────────────────────────────┘
```

---

### Merkle Tree O(1) Compatibility

The lexicon uses a Merkle tree with bank bitmasks for instant compatibility checking:

```
┌─────────────────────────────────────────────────────────────────────────────────────────┐
│                           MERKLE TREE COMPATIBILITY                                     │
├─────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                         │
│                                    QUERY ENCODING                                       │
│                               active_banks = 0b10110001                                 │
│                                        │                                                │
│                                        ▼                                                │
│   ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│   │                              ROOT NODE                                          │   │
│   │                 silent_banks = 0b00000000                                       │   │
│   │                                                                                 │   │
│   │      contradiction = 0b10110001 & 0b00000000 = 0                               │   │
│   │      Result: COMPATIBLE ✓ (explore children)                                   │   │
│   └────────────────────────────────────┬────────────────────────────────────────────┘   │
│                                        │                                                │
│            ┌───────────────────────────┼───────────────────────────┐                    │
│            ▼                           ▼                           ▼                    │
│   ┌─────────────────┐         ┌─────────────────┐         ┌─────────────────┐          │
│   │    NODE A       │         │    NODE B       │         │    NODE C       │          │
│   │silent=0b00001110│         │silent=0b00100000│         │silent=0b10000000│          │
│   │                 │         │                 │         │                 │          │
│   │0b10110001 &     │         │0b10110001 &     │         │0b10110001 &     │          │
│   │0b00001110       │         │0b00100000       │         │0b10000000       │          │
│   │= 0b00000000 ✓   │         │= 0b00100000 ✗   │         │= 0b10000000 ✗   │          │
│   │COMPATIBLE       │         │PRUNE SUBTREE    │         │PRUNE SUBTREE    │          │
│   └────────┬────────┘         └─────────────────┘         └─────────────────┘          │
│            │                       ELIMINATED                  ELIMINATED               │
│            ▼                                                                            │
│   EXPLORE SUBTREE A                                                                     │
│   (only compatible path)                                                                │
│                                                                                         │
│   ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│   │   O(1) BITWISE CHECK:                                                           │   │
│   │                                                                                 │   │
│   │   @dataclass                                                                    │   │
│   │   class BankMetadata:                                                           │   │
│   │       active_banks: int      # Bitmask of required banks (8 bits)              │   │
│   │       silent_banks: int      # Bitmask of eliminated banks                     │   │
│   │       bank_signatures: Dict[int, bytes]                                        │   │
│   │                                                                                 │   │
│   │   contradiction = query_active_banks & node.silent_banks                       │   │
│   │                                                                                 │   │
│   │   if contradiction != 0:                                                        │   │
│   │       skip_entire_subtree()  # Instant elimination                             │   │
│   │   else:                                                                         │   │
│   │       explore_children()     # Potentially valid                               │   │
│   └─────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                         │
│   This bitwise operation enables instant pruning of incompatible subtrees.             │
│   If the query requires Bank 2 (SCALING) but a subtree's solutions all                 │
│   eliminate Bank 2, skip the entire subtree in O(1) time.                              │
│                                                                                         │
└─────────────────────────────────────────────────────────────────────────────────────────┘
```

---

## Part IV: The Synthesis Engine

### Pipeline Overview

```
┌──────────────────────────────────────────────────────────────┐
│                    SYNTHESIS PIPELINE                        │
└──────────────────────────────────────────────────────────────┘

           INPUT                          OUTPUT
          (grid)                         (grid)
             │                              ▲
             ▼                              │
    ┌─────────────────┐                     │
    │   PIR Extract   │  Perceptual         │
    │                 │  Interpretation     │
    └────────┬────────┘                     │
             │                              │
             ▼                              │
    ┌─────────────────┐                     │
    │   RED ALERT     │──────YES───────────▶│
    │   Check         │  Direct solution    │
    └────────┬────────┘                     │
             │ NO                           │
             ▼                              │
    ┌─────────────────┐                     │
    │   OTP Route     │  Eliminate          │
    │                 │  ~58% search space  │
    └────────┬────────┘                     │
             │                              │
             ▼                              │
    ┌─────────────────┐                     │
    │   Constraint    │  Delta-guided       │
    │   Narrowing     │  search             │
    └────────┬────────┘                     │
             │                              │
             ▼                              │
    ◇─────────────────◇                     │
   ╱    Solution       ╲   YES             │
  ╱     found?          ╲─────────────────▶│
  ╲                     ╱                   │
   ╲                   ╱                    │
    ◇─────────────────◇                     │
             │ NO                           │
             ▼                              │
    ┌─────────────────┐                     │
    │   Deepen or     │                     │
    │   Fail          │                     │
    └─────────────────┘
```

### RED ALERT: Pattern Detection Before Search

RED ALERT patterns are high-confidence detectors that bypass search entirely.

| Pattern | Detection | Direct Solution |
|---------|-----------|-----------------|
| Color Mapping | Consistent recolor | `recolor(from, to)` |
| Rotation | Shape preserved, rotated | `rot90/180/270` |
| Mirror | Symmetric transform | `flip_h/v` |
| Periodicity | Repeating structure | `tile/repeat` |
| Gravity | Objects at boundaries | `gravity_drop` |
| Fill | Interior filling | `flood_fill` |
| Slide | Movement to boundary | `slide_to_edge` |

When RED ALERT fires, synthesis completes in O(1) instead of O(search_space).

### Physics Constraints

Soft constraints based on core physics principles influence scoring:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    PHYSICS CONSTRAINTS                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   FIVE PHYSICS PRINCIPLES                                                   │
│   ───────────────────────                                                   │
│                                                                             │
│   1. OBJECT_COHESION      Connected pixels tend to stay connected           │
│      Violation: Objects split unexpectedly                                  │
│      Cost: 0.8                                                              │
│                                                                             │
│   2. OBJECT_PERSISTENCE   Objects don't appear/disappear arbitrarily        │
│      Violation: New colors appear, colors disappear                         │
│      Cost: 0.9                                                              │
│                                                                             │
│   3. CONTACT_MECHANICS    Objects interact through adjacency                │
│      Violation: Large movement without contact                              │
│      Cost: 0.6                                                              │
│                                                                             │
│   4. CONTAINMENT_PRESERVATION  Nesting relationships preserved              │
│      Violation: Enclosed regions change unexpectedly                        │
│      Cost: 0.7                                                              │
│                                                                             │
│   5. OCCLUSION_ORDERING   Occluded objects stay occluded                    │
│      Violation: Hidden objects revealed without cause                       │
│      Cost: 0.5                                                              │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   KEY: These are SOFT constraints                                           │
│        Violations reduce score but don't prohibit                           │
│        Some ARC tasks intentionally violate physics                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Physics-Aware Scoring

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    PHYSICS-AWARE SCORING                                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STEP 1: INFER CONSTRAINTS FROM PIR                                        │
│   ────────────────────────────────────                                      │
│   infer_constraints_from_pairs(teaching_pairs):                             │
│       - Object count preserved → PERSISTENCE                                │
│       - Containment structures → CONTAINMENT                                │
│       - No teleportation → CONTINUITY                                       │
│       - Default: COHESION (objects stay whole)                              │
│                                                                             │
│   STEP 2: COMPUTE PHYSICS ADJUSTMENT                                        │
│   ────────────────────────────────────                                      │
│   For each primitive:                                                       │
│       adjustment = compute_physics_adjustment(prim, inferred_constraints)   │
│                                                                             │
│       Respects constraints → Positive adjustment (+0.2 max)                 │
│       Violates constraints → Negative adjustment (-0.2 max)                 │
│       Unknown physics → Small penalty (-0.1)                                │
│                                                                             │
│   STEP 3: APPLY TO SCORES                                                   │
│   ────────────────────────                                                  │
│   final_score = base_score + physics_adjustment                             │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   EXAMPLE ADJUSTMENTS                                                       │
│   ───────────────────                                                       │
│   Constraints: [COHESION, PERSISTENCE]                                      │
│                                                                             │
│   replace:  +0.20 (respects both)                                           │
│   rot90:    +0.00 (respects cohesion only)                                  │
│   delete:   -0.10 (violates persistence)                                    │
│   fill:     -0.20 (doesn't respect either, respects containment)            │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Part V: The Learning Architecture

### The 8 Learning Networks (Complete Ecosystem)

The system employs 8 specialized learning networks that collaborate via the Society of Mind:

```
┌─────────────────────────────────────────────────────────────────────────────────────────┐
│                              8 LEARNING NETWORKS                                        │
├─────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                         │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                  UDLA                                            │   │
│  │                (Unified Dimensional Learning Architecture)                       │   │
│  │                                                                                  │   │
│  │  ┌───────────────┐   ┌───────────────┐   ┌───────────────┐   ┌───────────────┐  │   │
│  │  │   TEMPORAL    │   │   SPATIAL     │   │   FIDELITY    │   │    CROSS      │  │   │
│  │  │               │   │               │   │               │   │               │  │   │
│  │  │ Sequential    │   │ Grid-based    │   │ Precision/    │   │ Inter-dim     │  │   │
│  │  │ patterns      │   │ relationships │   │ Recall opt    │   │ correlation   │  │   │
│  │  └───────────────┘   └───────────────┘   └───────────────┘   └───────────────┘  │   │
│  └─────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                         │
│  ┌─────────────────────────┐   ┌─────────────────────────┐   ┌─────────────────────────┐│
│  │      CENSOR             │   │       STORY             │   │      K-LINES            ││
│  │                         │   │                         │   │                         ││
│  │  Failure patterns       │   │  Narrative patterns     │   │  Minsky associative     ││
│  │  Anti-patterns          │   │  Multi-step sequences   │   │  Activation spreading   ││
│  │  Confidence decay       │   │  Task family similar    │   │  Context retrieval      ││
│  └─────────────────────────┘   └─────────────────────────┘   └─────────────────────────┘│
│                                                                                         │
│  ┌─────────────────────────┐   ┌─────────────────────────┐   ┌─────────────────────────┐│
│  │     SEQUENCE            │   │    SOCIETY OF MIND      │   │    COLOR TRANSITION     ││
│  │                         │   │                         │   │                         ││
│  │  Primitive sequences    │   │  Agent collaboration    │   │  Palette transforms     ││
│  │  Transition probs       │   │  Conflict resolution    │   │  Semantic color rels    ││
│  │  Subsequence detect     │   │  Consensus mechanisms   │   │  Palette signatures     ││
│  └─────────────────────────┘   └─────────────────────────┘   └─────────────────────────┘│
│                                                                                         │
│  ┌─────────────────────────┐                                                            │
│  │      TEMPORAL           │                                                            │
│  │                         │   Network Role Summary:                                    │
│  │  Time-based evolution   │   • UDLA: 4-dimensional learning coordination             │
│  │  Teaching epoch track   │   • Censor: "What NOT to do" from failures                │
│  │  Long-term memory       │   • Story: Narrative templates for task types             │
│  └─────────────────────────┘   • K-Lines: Episodic memory associations                 │
│                                • Sequence: Primitive transition patterns                │
│                                • Society: Agent voting and conflict resolution          │
│                                • Color: Palette transformation patterns                 │
│                                • Temporal: Epoch-based pattern evolution               │
│                                                                                         │
└─────────────────────────────────────────────────────────────────────────────────────────┘
```

### UDLA: Unified Dimensional Learning Architecture

Four specialized networks, each learning a different aspect of transformation knowledge.

```
┌──────────────────────────────────────────────────────────────┐
│           UNIFIED DIMENSIONAL LEARNING ARCHITECTURE          │
└──────────────────────────────────────────────────────────────┘

┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐
│    TEMPORAL     │   │     SPATIAL     │   │    FIDELITY     │
│                 │   │                 │   │                 │
│  "What follows  │   │  "What works    │   │  "What params   │
│   what?"        │   │   on this       │   │   work here?"   │
│                 │   │   structure?"   │   │                 │
│  Sequences of   │   │  Grid features  │   │  Task-specific  │
│  primitives     │   │  → primitives   │   │  refinements    │
│                 │   │                 │   │                 │
│  temporal_      │   │  spatial_       │   │  fidelity_      │
│  network.json   │   │  network.json   │   │  network.json   │
└────────┬────────┘   └────────┬────────┘   └────────┬────────┘
         │                     │                     │
         └──────────┬──────────┴──────────┬──────────┘
                    │                     │
                    ▼                     ▼
         ┌─────────────────────────────────────────┐
         │                  CROSS                  │
         │                                         │
         │   Aggregates predictions from all       │
         │   dimensions with learned weights       │
         │                                         │
         │   cross_dimension_network.json          │
         └─────────────────────────────────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │  CENSOR NETWORK │
                    │                 │
                    │  "What to       │
                    │   avoid"        │
                    │                 │
                    │  censor_        │
                    │  network.json   │
                    └─────────────────┘
```

### The Agency Architecture (Society of Mind)

Replaces flat multi-agent voting with hierarchical deliberation:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    AGENCY ARCHITECTURE (Society of Mind)                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ PERCEPTUAL AGENCY                                                   │   │
│   │ ─────────────────                                                   │   │
│   │ Agents: Segmentation, Containment, Symmetry, Noise                  │   │
│   │ Role:   Interpret the grid, broadcast structural findings           │   │
│   │ Output: PIR-based recommendations + cross-agency messages           │   │
│   │                                                                     │   │
│   │ Example output:                                                     │   │
│   │   Message: {sender: PERCEPTUAL, type: "interpretation",             │   │
│   │            content: {objects: 3, containment: true, symmetry: "h"}} │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              │ broadcasts                                   │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ TRANSFORMATION AGENCY                                               │   │
│   │ ─────────────────────────                                           │   │
│   │ Sub-agencies: Geometric, Color, Scaling, Composition                │   │
│   │ Role:         Propose transformations based on interpretation       │   │
│   │ Output:       Primitive recommendations with confidence scores      │   │
│   │                                                                     │   │
│   │ Example: Receives "symmetry: horizontal" → boosts HMIRROR           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ META AGENCY                                                         │   │
│   │ ───────────                                                         │   │
│   │ Networks: Story Network, Censor Network, Compass                    │   │
│   │ Role:     Coordinate, apply narrative guidance, enforce suppressions│   │
│   │ Output:   Final recommendation ordering + constraints               │   │
│   │                                                                     │   │
│   │ Example: Story "containment_fill" active → boost FILL_INTERIOR      │   │
│   │          Censor on UPSCALE in this context → suppress by 0.7        │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ AGGREGATION                                                         │   │
│   │ ───────────                                                         │   │
│   │ Weights: Perceptual 30%, Transformation 40%, Meta 30%               │   │
│   │ Apply:   All constraints (meta agency can veto)                     │   │
│   │ Output:  Ranked primitive recommendations                           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### The Censor Network (Negative Learning)

Learns what NOT to do from failures:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    CENSOR NETWORK (Negative Learning)                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   THREE CENSOR TYPES                                                        │
│   ──────────────────                                                        │
│                                                                             │
│   1. PERCEPTUAL CENSORS                                                     │
│      "If the PIR shows no containment, don't try FILL_INTERIOR"             │
│      Key: (pir_signature, primitive) → suppression_weight                   │
│                                                                             │
│   2. SEQUENTIAL CENSORS                                                     │
│      "After UPSCALE, don't immediately try DOWNSCALE"                       │
│      Key: (last_primitive, candidate) → suppression_weight                  │
│                                                                             │
│   3. OUTCOME CENSORS                                                        │
│      "For symmetry-type problems, PARTITION rarely works"                   │
│      Key: (archetype, primitive) → suppression_weight                       │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   LEARNING DYNAMICS                                                         │
│   ─────────────────                                                         │
│   • Failures strengthen censors                                             │
│   • Successes weaken censors (self-correction)                              │
│   • Activation threshold: 3 failures before censor activates                │
│   • Max suppression: 0.95 (never 100% - always a chance)                    │
│   • Generalization: After 5+ failures across contexts → abstract censor     │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   EXAMPLE                                                                   │
│   ───────                                                                   │
│   Task PIR: {containment: false, symmetry: none}                            │
│   Tried: FILL_INTERIOR → Failed                                             │
│   Tried: FILL_INTERIOR → Failed                                             │
│   Tried: FILL_INTERIOR → Failed                                             │
│                                                                             │
│   Censor activated: (no_containment, FILL_INTERIOR) → 0.30 suppression      │
│                                                                             │
│   Next similar task: FILL_INTERIOR score reduced by 30%                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### The Story Network (Narrative Intelligence)

Maps perceptual patterns to transformation narratives:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    STORY NETWORK (Narrative Intelligence)                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   BUILT-IN STORIES                                                          │
│   ────────────────                                                          │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ CONTAINMENT_FILL                                                    │   │
│   │ Trigger: has_containment=true, containment_depth>0                  │   │
│   │ Plot:    PERCEIVE:DETECT_CONTAINMENT → IDENTIFY:inner_region        │   │
│   │          → TRANSFORM:FILL_INTERIOR → VERIFY:containment_preserved   │   │
│   │ Anti-patterns: FILL_EXTERIOR, DELETE_BOUNDARY                       │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ SYMMETRY_COMPLETION                                                 │   │
│   │ Trigger: has_partial_symmetry=true, symmetry_confidence>0.6         │   │
│   │ Plot:    PERCEIVE:DETECT_SYMMETRY → IDENTIFY:missing_region         │   │
│   │          → TRANSFORM:MIRROR_AND_OVERLAY → VERIFY:symmetry_complete  │   │
│   │ Variations: horizontal, vertical, diagonal, point                   │   │
│   │ Anti-patterns: BREAK_SYMMETRY, ASYMMETRIC_FILL                      │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ NOISE_REMOVAL                                                       │   │
│   │ Trigger: noise_ratio>0.1, has_structure=true                        │   │
│   │ Plot:    PERCEIVE:DETECT_NOISE → IDENTIFY:noise_pixels              │   │
│   │          → TRANSFORM:REMOVE_NOISE → VERIFY:structure_preserved      │   │
│   │ Variations: delete_noise, recolor_to_background, smooth             │   │
│   │ Anti-patterns: AMPLIFY_NOISE, TRANSFORM_NOISE_AS_SIGNAL             │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   Additional stories: PATTERN_PROPAGATION, OBJECT_TRANSFORM, BOUNDARY_TRACE │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   STORY MATCHING                                                            │
│   ──────────────                                                            │
│   1. Evaluate trigger match (PIR features → trigger features)               │
│   2. Check delta alignment (delta vector similarity)                        │
│   3. Boost by historical success rate                                       │
│   4. Return top 3 stories with confidence scores                            │
│                                                                             │
│   STORY GUIDANCE                                                            │
│   ─────────────                                                             │
│   • Plot provides decomposition hints                                       │
│   • Anti-patterns feed into Censor Network                                  │
│   • Variations suggest alternative implementations                          │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Tiered Network Architecture

Networks organized by computational profile and role:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TIERED NETWORK ARCHITECTURE                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   TIER A: REACTIVE (O(1) Response)                                          │
│   ────────────────────────────────                                          │
│   • Censor Network:  Suppression lookup by context                          │
│   • Fix Registry:    Error → Fix mapping (antibodies)                       │
│                                                                             │
│   TIER B: SEQUENTIAL (Within-Decomposition Patterns)                        │
│   ──────────────────────────────────────────────────                        │
│   • Sequence Network:     P(next_prim | current_prim, context)              │
│   • Cross-Scale Network:  P(next_scale | current_scale, primitive)          │
│   • Color Network:        Color swap Hebbian weights                        │
│                                                                             │
│   TIER C: STRUCTURAL (Cross-Decomposition Memory)                           │
│   ────────────────────────────────────────────────                          │
│   • K-Lines:          Primitive co-occurrence clusters                      │
│   • Hub Registry:     Complete decomposition storage                        │
│   • Spoke Registry:   Adaptation patterns                                   │
│   • Primitive Stats:  Scale×Lens success/failure tracking                   │
│                                                                             │
│   TIER D: ORCHESTRATION (Meta-Coordination)                                 │
│   ─────────────────────────────────────────                                 │
│   • Story Network:    Narrative template matching                           │
│   • Agency Weights:   Expert voting calibration                             │
│   • Compass:          Trajectory-based routing                              │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   TIER INTERACTION                                                          │
│                                                                             │
│   Tier D (Story)     →  provides narrative guidance                         │
│        ↓                                                                    │
│   Tier C (K-Lines)   →  provides structural templates                       │
│        ↓                                                                    │
│   Tier B (Sequence)  →  provides transition probabilities                   │
│        ↓                                                                    │
│   Tier A (Censors)   →  provides instant O(1) responses                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Two-Tiered Decay System

The SequenceNetwork uses two-tiered decay to balance learning and memory:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TWO-TIERED DECAY SYSTEM                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PRINCIPLE: Memory should NEVER fully decay                                │
│   ─────────────────────────────────────────                                 │
│   Rare-but-valid patterns must be preserved indefinitely                    │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   TIER 1: EXPONENTIAL DECAY (Recent Learning)                               │
│   ────────────────────────────────────────────                              │
│   • Rate: 3% per epoch (0.97 multiplier)                                    │
│   • Range: 1.0 → 0.8                                                        │
│   • Purpose: Recent successes decay quickly to allow adaptation             │
│                                                                             │
│   Weight after N epochs: max(1.0 × 0.97^N, 0.8)                             │
│   Example: 1.0 → 0.97 → 0.94 → ... → 0.8 (stops at floor)                   │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   TIER 2: LINEAR DECAY (Mature Knowledge)                                   │
│   ─────────────────────────────────────────                                 │
│   • Rate: 0.1% every 10 epochs                                              │
│   • Range: 0.8 → 0.4 (HARD FLOOR)                                           │
│   • Purpose: Gradual forgetting of infrequently used patterns               │
│                                                                             │
│   CRITICAL: Weight NEVER goes below 0.4                                     │
│   This ensures crystallized knowledge persists indefinitely                 │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   ADAPTIVE DECAY                                                            │
│   ──────────────                                                            │
│   • High variance in performance → Slower decay (preserve learning)         │
│   • Low variance + high accuracy → Faster decay (more flexibility)          │
│   • Low accuracy → Very slow decay (don't lose knowledge)                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Part VI: The Primitive System

### Extended Tier Hierarchy

The system uses an extended tier hierarchy that captures finer-grained decomposition:

```
┌──────────────────────────────────────────────────────────────┐
│                    EXTENDED TIER HIERARCHY                   │
├──────────────────────────────────────────────────────────────┤
│  TIER 3: NARRATIVE                                           │
│  High-level operations with story-level semantics            │
│  Examples: attract_to_reference, complete_pattern            │
├──────────────────────────────────────────────────────────────┤
│  TIER 2: COMBINATORS                                         │
│  Composition operators that chain or repeat primitives       │
│  Examples: COMPOSE, CHAIN, REPEAT, FOREACH, SEQUENCE         │
├──────────────────────────────────────────────────────────────┤
│  TIER 1.5: FORCES                                            │
│  Dynamics governing movement and interaction                 │
│  Examples: GRAVITY, ATTRACT, REPEL, PROPAGATE                │
├──────────────────────────────────────────────────────────────┤
│  TIER 1: ATOMIC TRANSFORMS                                   │
│  Single-step transformations (the core building blocks)      │
│  Examples: rot90, hmirror, vmirror, recolor, shift, fill     │
├──────────────────────────────────────────────────────────────┤
│  TIER 0.75: ROLES                                            │
│  Semantic role assignments for objects                       │
│  Examples: ATTRACTOR, MOBILE, ANCHOR, REFERENCE, TARGET      │
├──────────────────────────────────────────────────────────────┤
│  TIER 0.5: SELECTORS                                         │
│  Operations selecting grid subsets by property               │
│  Examples: OFCOLOR, OBJECTS, REGION, LARGEST, SMALLEST       │
├──────────────────────────────────────────────────────────────┤
│  TIER 0: PERCEPTION                                          │
│  Information extraction (no transformation)                  │
│  Examples: DETECT_OBJECTS, DETECT_SYMMETRY, DETECT_CONTAINMENT│
├──────────────────────────────────────────────────────────────┤
│  TIER -1: MODIFIERS                                          │
│  Meta-parameters that modify primitive execution             │
│  Examples: Direction.UP, StopCondition.UNTIL_EDGE, Axis.H    │
└──────────────────────────────────────────────────────────────┘
```

### TierDecomposition: Unified Representation

Every transformation is represented as a structured `TierDecomposition`:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TierDecomposition Structure                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   atomic_primitive: str           # Core Tier 1 operation (e.g., "hmirror") │
│   selectors: Dict[str, Any]       # Tier 0.5 criteria {"color": 3}          │
│   roles: Dict[str, str]           # Tier 0.75 roles {"obj_1": "MOBILE"}     │
│   forces: List[str]               # Tier 1.5 dynamics ["GRAVITY"]           │
│   combinators: List[str]          # Tier 2 composition ["COMPOSE"]          │
│   modifiers: Dict[str, Any]       # Tier -1 params {"direction": "DOWN"}    │
│   confidence: float               # Decomposition confidence (0.0-1.0)      │
│   source_pattern: Optional[str]   # Origin ("rearc", "learned", etc.)       │
│                                                                             │
│   Methods:                                                                  │
│   - is_tier_based() -> bool       # Has non-atomic components?              │
│   - get_tier_summary() -> str     # Human-readable summary                  │
│   - to_dict() -> dict             # JSON serialization                      │
│   - from_dict(d) -> TierDecomposition  # Deserialization                    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### RE-ARC Baseline Integration

The system includes 400 baseline decompositions from the RE-ARC project:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    RE-ARC BASELINE SYSTEM                                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   Source: data/clean_decompositions.json                                    │
│   Format: RPN (Reverse Polish Notation) with PICK stack manipulation        │
│                                                                             │
│   Translation Layer: src/lexicon/rearc_baseline.py                          │
│   - Parses RE-ARC RPN decompositions                                        │
│   - Maps 180 unique RE-ARC primitives to tier components                    │
│   - Converts to TierDecomposition format                                    │
│   - Populates TierLexicon with 400 baselines                                │
│                                                                             │
│   Pattern Distribution:                                                     │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ geometric  ████████████████████████████████████  35%                │   │
│   │ color      ██████████████████████████  25%                          │   │
│   │ composition ████████████████████  20%                               │   │
│   │ complex    ████████████████████  20%                                │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   Key Functions:                                                            │
│   - parse_rearc_decomposition(task_id, ops) -> RearcDecompositionPattern    │
│   - translate_to_tier_decomposition(pattern) -> TierDecomposition           │
│   - populate_tier_lexicon_from_rearc(lexicon, limit) -> int                 │
│   - get_baseline_for_task(task_id) -> Optional[TierDecomposition]           │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### TierLexicon: Storage and Retrieval

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TierLexicon Architecture                                 │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   Storage: data/tier_lexicon.json                                           │
│                                                                             │
│   Structure:                                                                │
│   {                                                                         │
│     "signatures": {                                                         │
│       "task_id_1": TierDecomposition.to_dict(),                             │
│       "task_id_2": TierDecomposition.to_dict(),                             │
│       ...                                                                   │
│     },                                                                      │
│     "metadata": {                                                           │
│       "created": "2025-12-30T...",                                          │
│       "version": "1.0",                                                     │
│       "baseline_count": 400                                                 │
│     }                                                                       │
│   }                                                                         │
│                                                                             │
│   Operations:                                                               │
│   - add(task_id, decomposition)    # Add new decomposition                  │
│   - get(task_id) -> TierDecomposition  # Retrieve by ID                     │
│   - find_similar(decomposition, top_k) -> List  # Similarity search         │
│   - save() / load()                # Persistence                            │
│                                                                             │
│   Integration with HDC:                                                     │
│   - Each TierDecomposition is encoded as an 8192-D HDC vector               │
│   - Similarity search uses cosine distance                                  │
│   - Enables transfer learning between similar decompositions                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Tier Validation Architecture

The tier system includes a validation layer ensuring decompositions are semantically well-formed:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TIER VALIDATION PIPELINE                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   TierDecomposition                                                         │
│         │                                                                   │
│         ▼                                                                   │
│   ┌─────────────────┐     ┌──────────────────────────────────────────────┐ │
│   │  TierValidator  │────▶│ FORCE_ROLE_REQUIREMENTS                      │ │
│   └────────┬────────┘     │   GRAVITY  → requires MOBILE                 │ │
│            │              │   ATTRACT  → requires MOBILE + ATTRACTOR     │ │
│            ▼              │   SPREAD   → requires SOURCE                 │ │
│   ┌─────────────────┐     │   COLLECT  → requires MOBILE + ANCHOR        │ │
│   │  RoleInferrer   │     └──────────────────────────────────────────────┘ │
│   │  (5 heuristics) │                                                      │
│   └────────┬────────┘     Heuristics:                                      │
│            │              • Static vs Moving → ANCHOR vs MOBILE            │
│            ▼              • Size asymmetry → ATTRACTOR (larger)            │
│   ┌─────────────────┐     • Color frequency → MARKER (minority)            │
│   │ CombinatorExpndr│     • Edge behavior → OBSTACLE                       │
│   └────────┬────────┘                                                      │
│            │                                                               │
│            ▼                                                               │
│   ┌─────────────────┐     ┌──────────────────────────────────────────────┐ │
│   │MaterializePlan  │────▶│ Dependency Graph (Topological Sort)          │ │
│   └────────┬────────┘     │   background ──▶ foreground ──▶ mobile       │ │
│            │              │   (resolve first)    (second)    (last)      │ │
│            ▼              └──────────────────────────────────────────────┘ │
│   ┌─────────────────┐                                                      │
│   │DirectionResolver│     Force defaults: GRAVITY → DOWN                   │
│   └────────┬────────┘     Computed: ATTRACT → toward ATTRACTOR centroid    │
│            │                                                               │
│            ▼                                                               │
│   ValidationResult                                                         │
│   ├─ is_valid: bool                                                        │
│   ├─ errors: List[ValidationError]                                         │
│   └─ warnings: List[ValidationError]                                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

Key files:
- `src/validation/tier_validator.py` - TierValidator, FORCE_ROLE_REQUIREMENTS
- `src/primitives/roles.py` - RoleInferrer with semantic heuristics
- `src/primitives/combinators.py` - CombinatorExpander
- `src/primitives/materialization.py` - MaterializationPlan, DependencyGraph
- `src/primitives/modifiers.py` - DirectionResolver

### Bank-Specific HDC Similarity (Phase D)

The near-miss analyzer uses bank-specific similarity to identify transformation families:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    BANK-SPECIFIC NEAR-MISS DETECTION                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   8192-DIM HDC VECTOR (8 Banks × 1024 Dims)                                │
│   ─────────────────────────────────────────                                 │
│                                                                             │
│   ┌─────────┬─────────┬─────────┬─────────┬─────────┬─────────┬─────────┬───────┐
│   │MOVEMENT │ROTATION │ SCALING │CREATION │  COLOR  │STRUCTURE│CONDITION│COMPOSE│
│   │ 0-1023  │1024-2047│2048-3071│3072-4095│4096-5119│5120-6143│6144-7167│7168-  │
│   └────┬────┴────┬────┴────┬────┴────┬────┴────┬────┴────┬────┴────┬────┴───┬───┘
│        │         │         │         │         │         │         │        │
│        ▼         ▼         ▼         ▼         ▼         ▼         ▼        ▼
│   ┌────────────────────────────────────────────────────────────────────────────┐
│   │  Per-Bank Cosine Similarity Computation                                   │
│   │  sim[i] = cosine(task_delta[bank_i], candidate_delta[bank_i])             │
│   └─────────────────────────────────────────┬──────────────────────────────────┘
│                                             │                                  │
│                                             ▼                                  │
│   ┌─────────────────────────────────────────────────────────────────────────┐  │
│   │  CRITICAL PATTERN DETECTION                                             │  │
│   │  ───────────────────────────                                            │  │
│   │                                                                         │  │
│   │  IF max(bank_similarity) > 0.85  AND  pixel_accuracy < 0.95             │  │
│   │       ↓                                                                 │  │
│   │  THEN: "Right transformation FAMILY, wrong PARAMETERS"                  │  │
│   │                                                                         │  │
│   │  Example: MOVEMENT bank = 0.92, pixel accuracy = 65%                    │  │
│   │  Suggests: Try gravity_up, slide_left, translate_by_vector              │  │
│   │                                                                         │  │
│   └─────────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
│   BANK_TO_PRIMITIVE_FAMILIES Mapping:                                       │
│   ──────────────────────────────────                                        │
│   MOVEMENT  → gravity_down, gravity_up, slide_left, slide_right, translate  │
│   ROTATION  → rot90, rot180, rot270, transpose                              │
│   SCALING   → upscale, downscale, crop, resize                              │
│   CREATION  → fill, draw_line, stamp, create_object                         │
│   COLOR     → recolor, replace_color, swap_colors, palette_map              │
│   STRUCTURE → extract_objects, split, merge, connect                        │
│   CONDITION → apply_if_symmetric, apply_if_contained                        │
│   COMPOSE   → repeat, foreach, chain, sequence                              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### PIR→Operators Connection (Phase D)

Perception features directly guide composition operator selection:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    PIR-DRIVEN OPERATOR SELECTION                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PIR Analysis                                                              │
│        │                                                                    │
│        ▼                                                                    │
│   ┌─────────────────┐                                                       │
│   │ symmetry_type   │──────▶ ApplyIfSymmetric                              │
│   │ (H, V, DIAG)    │       (gate transform on symmetry)                   │
│   └─────────────────┘                                                       │
│   ┌─────────────────┐                                                       │
│   │ layer_count > 1 │──────▶ ApplyAtLayer                                  │
│   │                 │       (process layers separately)                     │
│   └─────────────────┘                                                       │
│   ┌─────────────────┐                                                       │
│   │containment_depth│──────▶ ApplyToContained                              │
│   │      > 0        │       (transform inner objects)                       │
│   └─────────────────┘                                                       │
│   ┌─────────────────┐                                                       │
│   │ noise_level     │──────▶ FilterNoise                                   │
│   │    > 0.1        │       (preprocess to remove noise)                    │
│   └─────────────────┘                                                       │
│   ┌─────────────────┐                                                       │
│   │ has_periodicity │──────▶ ApplyPeriodic                                 │
│   │    = true       │       (tile/repeat operations)                        │
│   └─────────────────┘                                                       │
│                                                                             │
│   File: src/synthesis/naive_synthesizer.py :: _select_operators_from_pir()  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Extent Modifiers & IterationMode (Phase D)

Spatial constraints and iteration control for force execution:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    EXTENT MODIFIERS                                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ByDistance(n=3)                    ByLayer(n=2)                           │
│   ───────────────                    ────────────                           │
│                                                                             │
│   ┌─────────────────┐                ┌─────────────────┐                    │
│   │ . . . . . . . . │                │ . . . . . . . . │                    │
│   │ . . . * . . . . │ *=source       │ . 2 2 2 2 2 . . │ 2=layer 2          │
│   │ . . * * * . . . │ *=affected     │ . 2 1 1 1 2 . . │ 1=layer 1          │
│   │ . * * X * * . . │ X=source       │ . 2 1 X 1 2 . . │ X=source           │
│   │ . . * * * . . . │ dist≤3         │ . 2 1 1 1 2 . . │                    │
│   │ . . . * . . . . │                │ . 2 2 2 2 2 . . │                    │
│   │ . . . . . . . . │                │ . . . . . . . . │                    │
│   └─────────────────┘                └─────────────────┘                    │
│                                                                             │
│   Usage: GRAVITY with ByDistance(3) only affects cells ≤3 from boundary    │
│          SPREAD with ByLayer(2) propagates through 2 BFS layers            │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                    ITERATION MODES                                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   IterationMode.UNTIL_STABLE   ──▶ repeat until grid unchanged              │
│   IterationMode.UNTIL_BLOCKED  ──▶ repeat until force can't move            │
│   IterationMode.FIXED_COUNT(n) ──▶ repeat exactly n times                   │
│   IterationMode.UNTIL_CONDITION──▶ repeat until PIR condition met           │
│                                                                             │
│   IterationController enforces termination:                                 │
│   ┌────────────────────────────────────────────────────────────────────┐    │
│   │  while controller.should_continue(grid, iteration_count):         │    │
│   │      grid = apply_force(grid, force)                              │    │
│   │      if controller.check_termination(grid, prev_grid):            │    │
│   │          break                                                     │    │
│   └────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│   Files: src/primitives/modifiers.py, src/primitives/combinators.py        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Conditional Primitive Execution (Phase D)

Perception-gated transformation execution:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    CONDITIONAL PRIMITIVE EXECUTION                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   execute_with_category(grid, primitive, args, context)                     │
│        │                                                                    │
│        ▼                                                                    │
│   ┌────────────────────────────────────────────────────────────────────┐    │
│   │  get_primitive_category(primitive)                                 │    │
│   └──────────────────────────────┬─────────────────────────────────────┘    │
│                                  │                                          │
│          ┌───────────────────────┼───────────────────────┐                  │
│          ▼                       ▼                       ▼                  │
│   ┌─────────────┐         ┌─────────────┐         ┌─────────────┐          │
│   │  TRANSFORM  │         │ CONDITIONAL │         │ COMPOSITION │          │
│   │             │         │             │         │             │          │
│   │ Direct      │         │ Evaluate    │         │ Expand and  │          │
│   │ execution   │         │ perception  │         │ execute     │          │
│   │             │         │ condition   │         │ sequence    │          │
│   └──────┬──────┘         └──────┬──────┘         └──────┬──────┘          │
│          │                       │                       │                  │
│          │                       ▼                       │                  │
│          │               ┌──────────────┐                │                  │
│          │               │ is_symmetric?│                │                  │
│          │               │ is_contained?│                │                  │
│          │               │ object_count?│                │                  │
│          │               └───────┬──────┘                │                  │
│          │                 TRUE/FALSE                    │                  │
│          │               ┌───┴───┐                       │                  │
│          │               ▼       ▼                       │                  │
│          │          then_branch else_branch              │                  │
│          │               │       │                       │                  │
│          └───────────────┴───────┴───────────────────────┘                  │
│                                  │                                          │
│                                  ▼                                          │
│                            Result Grid                                      │
│                                                                             │
│   File: src/synthesis/tier_synthesizer.py :: execute_with_category()        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Scale×Lens Partitioning (20 Cells)

```
              │ COLOR   │ SHAPE   │ TOPOLOGY │ GESTALT  │ RELATIONAL
──────────────┼─────────┼─────────┼──────────┼──────────┼───────────
GLOBAL        │ palette │ bounds  │ connect- │ symmetry │ grid
              │ map     │         │ edness   │          │ relations
──────────────┼─────────┼─────────┼──────────┼──────────┼───────────
REGIONAL      │ object  │ object  │ contain- │ gestalt  │ object
              │ recolor │ shape   │ ment     │ groups   │ relations
──────────────┼─────────┼─────────┼──────────┼──────────┼───────────
LOCAL         │ 3x3     │ local   │ local    │ local    │ neighbor
              │ color   │ pattern │ links    │ patterns │ relations
──────────────┼─────────┼─────────┼──────────┼──────────┼───────────
PIXEL         │ pixel   │ cell    │ pixel    │ N/A      │ pixel
              │ color   │ type    │ adjacent │          │ compare
```

Each primitive is registered to one or more cells. When perceptual analysis indicates activity in a cell, primitives registered to that cell are boosted.

### Complexity Model

Predicts solution length from task profile:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    COMPLEXITY MODEL                                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PURPOSE: Predict solution length from task profile                        │
│                                                                             │
│   PROFILE FEATURES                                                          │
│   ────────────────                                                          │
│   • Grid size (input and output)                                            │
│   • Object count                                                            │
│   • Color complexity                                                        │
│   • Symmetry presence                                                       │
│   • Shape change magnitude                                                  │
│                                                                             │
│   BUCKETING                                                                 │
│   ─────────                                                                 │
│   Grid size: S (small), M (medium), L (large)                               │
│   Color count: S, M, L                                                      │
│   Object count: S, M, L                                                     │
│                                                                             │
│   Bucket format: "{grid}_{color}_{object}"                                  │
│   Examples: "S_S_S" (simple), "L_M_L" (complex)                             │
│                                                                             │
│   OUTPUTS                                                                   │
│   ───────                                                                   │
│   • Predicted length (1-15)                                                 │
│   • Confidence (0-1)                                                        │
│   • Search range (min_len, max_len)                                         │
│                                                                             │
│   USAGE IN SYNTHESIS                                                        │
│   ──────────────────                                                        │
│   if complexity_model:                                                      │
│       profile = complexity_model.extract_profile(inp, out, context)         │
│       predicted_length = complexity_model.predict_length(profile)           │
│       min_len, max_len = complexity_model.get_search_range(profile)         │
│       effective_max_length = max(default_max, max_len)                      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Part VII: Integration

### Full Architecture Diagram

```
┌──────────────────────────────────────────────────────────────────────┐
│                    ARC RECURSIVE LEARNING SYSTEM                     │
│                        Architecture v4.0                             │
└──────────────────────────────────────────────────────────────────────┘

                         ┌───────────────┐
                         │  TASK INPUT   │
                         │  (grid pairs) │
                         └───────┬───────┘
                                 │
                                 ▼
┌────────────────────────────────────────────────────────────────────┐
│                        PERCEPTION LAYER                            │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                │
│  │     PIR     │  │    HDC      │  │   Ground    │                │
│  │  Extraction │  │  Encoding   │  │   Symbols   │                │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘                │
│         └────────────────┴────────────────┘                        │
│                          │                                         │
└──────────────────────────┼─────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────────────────────┐
│                        ROUTING LAYER                               │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                │
│  │    OTP      │  │  Scale×Lens │  │  RED ALERT  │                │
│  │   Banks     │──│  Partition  │──│   Check     │                │
│  │  (8 banks)  │  │  (20 cells) │  │  (12 pats)  │                │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘                │
│         └────────────────┴────────────────┘                        │
│                          │                                         │
└──────────────────────────┼─────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────────────────────┐
│                       SYNTHESIS LAYER                              │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                │
│  │ Constraint  │  │  Primitive  │  │  Validation │                │
│  │  Narrowing  │──│  Execution  │──│             │                │
│  │             │  │  (300+)     │  │             │                │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘                │
│         └────────────────┴────────────────┘                        │
│                          │                                         │
└──────────────────────────┼─────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────────────────────┐
│                       LEARNING LAYER                               │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                │
│  │    UDLA     │  │   Censor    │  │   Society   │                │
│  │ (4 dims)    │──│   Network   │──│  of Mind    │                │
│  │ T,S,F,C     │  │  (failures) │  │  (agents)   │                │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘                │
│         └────────────────┴────────────────┘                        │
│                          │                                         │
└──────────────────────────┼─────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────────────────────┐
│                      KNOWLEDGE LAYER                               │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐                │
│  │   Lexicon   │  │ Experimental│  │  Regression │                │
│  │ (hub-spoke) │──│ Primitives  │──│    Suite    │                │
│  │             │  │             │  │   (100%)    │                │
│  └─────────────┘  └─────────────┘  └─────────────┘                │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
                           │
                           ▼
                  ┌───────────────┐
                  │    OUTPUT     │
                  │   (solved/    │
                  │  near-miss/   │
                  │    fail)      │
                  └───────────────┘
```

### How the Pieces Connect

1. **Input → Perception**: Task grids enter the Perception Layer, where PIR extracts structure and HDC encodes the transformation delta using ground symbols.

2. **Perception → Routing**: The encoded representation flows to the Routing Layer, where OTP eliminates impossible primitive families, Scale×Lens partitions attention, and RED ALERT checks for known patterns.

3. **Routing → Synthesis**: Surviving primitives enter constraint-guided search. Physics constraints adjust scores. Solutions are validated against all teaching pairs.

4. **Synthesis → Learning**: Results flow to the Learning Layer. Successes strengthen UDLA networks; failures strengthen censors. The Agency architecture coordinates.

5. **Learning → Knowledge**: Verified solutions crystallize in the Lexicon. Experimental primitives are stored for evaluation. Regression suite guards against degradation.

6. **Knowledge → Future Tasks**: The next task benefits from all accumulated knowledge—similar tasks found in Lexicon, censor patterns avoided, UDLA predictions applied.

---

## Part VIII: Critical Fixes (v1.4)

### The Detection-Synthesis Gap

Prior to v1.4, the system achieved 93.6% detection accuracy but only 6.1% synthesis accuracy. This massive gap indicated fundamental disconnects between the detection layer and the execution layer.

**Root Cause Analysis** identified four critical disconnects:

```
BEFORE v1.4:
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Detection  │ ──? │    Name     │ ──? │  Execution  │
│ (93.6% acc) │     │  Mismatch   │     │ (6.1% acc)  │
└─────────────┘     └─────────────┘     └─────────────┘
     │                    │                    │
     │  'crop_to_content' │     'crop'         │
     │  'swap_colors'     │     'switch'       │
     │                    │                    │
     └────── NEVER ───────┴──── CONNECTED ─────┘

AFTER v1.4:
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Detection  │ ──► │ CANONICALIZE│ ──► │  Execution  │
│ (93.6% acc) │     │ name_map.py │     │  (target:   │
└─────────────┘     └─────────────┘     │   70-90%)   │
                                        └─────────────┘
```

### Fix 1: Name Canonicalization in Synthesis

**File**: `src/synthesis/tier_synthesizer.py`

The detection layer produces human-readable names (e.g., 'crop_to_content', 'swap_colors'). The DSL layer expects registry names (e.g., 'crop', 'switch'). The `canonicalize()` function in `src/primitives/name_map.py` maps 75+ detection names to their DSL equivalents.

```python
# BEFORE: Detection name passed directly (fails lookup)
primitive = decomp.atomic_primitive  # 'crop_to_content'

# AFTER: Canonicalize before lookup
from src.primitives.name_map import canonicalize
primitive = canonicalize(decomp.atomic_primitive)  # 'crop'
```

### Fix 2: Executor Alias Fallback

**File**: `src/transformation/primitive_executor.py`

The `simple_execute()` method now has a canonicalization fallback for unknown primitives:

```python
prim_fn = self.primitives.get(prim_key)
if prim_fn is None:
    canonical_key = canonicalize(prim_key)
    if canonical_key != prim_key:
        prim_fn = self.primitives.get(canonical_key)
```

### Fix 3: Stack Semantics Correction

**File**: `src/transformation/primitive_executor.py`

RE-ARC programs expect results at `stack[-1]` (top). The previous implementation searched backward through the entire stack, potentially returning the original input at `stack[0]`.

```python
# BEFORE: Searches entire stack, may return original input
for val in reversed(stack):
    if is_grid(val):
        return to_numpy(val), trace
return grid, trace  # WRONG: Returns original input!

# AFTER: Only check top positions
if is_grid(stack[-1]):
    return to_numpy(stack[-1]), trace
if len(stack) >= 2 and is_grid(stack[-2]):
    return to_numpy(stack[-2]), trace
return None, trace  # Correct: Return None on failure
```

### Fix 4: PIR Integration for Argument Inference

**File**: `src/transformation/inference.py`

PIR (Perceptual Interpretation Record) now feeds into argument inference, providing:
- Object segmentation for per-object operations
- Symmetry detection for mirror/rotate operations
- Containment relations for fill/frame operations
- Object correspondence for relational operations

```python
def _infer_args(self, prim_name, input_grid, output_grid, voe):
    # Get PIR for object-aware inference
    pir_in = self._get_pir(input_grid, "input")
    pir_out = self._get_pir(output_grid, "output")

    if prim_name == "TRANSLATE":
        # Use PIR object correspondence for precise translation detection
        if pir_in and pir_out and len(pir_in.objects) == 1:
            in_obj = pir_in.objects[0]
            out_obj = pir_out.objects[0]
            dy = out_obj.centroid[0] - in_obj.centroid[0]
            dx = out_obj.centroid[1] - in_obj.centroid[1]
            return {"dx": dx, "dy": dy}
```

### Implementation Files Summary

| Fix | File | Function Modified |
|-----|------|-------------------|
| 1 | `src/synthesis/tier_synthesizer.py` | `_get_primitive_from_decomposition()` |
| 2 | `src/transformation/primitive_executor.py` | `simple_execute()` |
| 3 | `src/transformation/primitive_executor.py` | `_standard_execute()` |
| 4 | `src/transformation/inference.py` | `_infer_args()`, `_get_pir()` |

---

## Cross-Reference Guide

### Document Suite

This document is part of a 5-document suite covering the ARC Solution System:

| Document | Purpose |
|----------|---------|
| [ARC_RECURSIVE_AGI_ARCHITECTURE](./ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md) | Complete theoretical framework and "mini AGI" articulation (v12.0) |
| **This Document** | Visual understanding with ASCII diagrams |
| [HDC_Holographic_Answer_Space](./HDC_Holographic_Answer_Space.md) | Deep dive into HDC theory and holographic search |
| [ARC_SOLUTION_ARCHITECTURE](./ARC_SOLUTION_ARCHITECTURE.md) | Comprehensive system architecture reference |
| [ARC_SYSTEM_WALKTHROUGH](./ARC_SYSTEM_WALKTHROUGH_v5.0.md) | Practical operations guide |

### Topic Cross-References

| Topic | Theory Document | HDC Document | Solution Architecture | Walkthrough |
|-------|-----------------|--------------|----------------------|-------------|
| HDC Foundations | Sections 5, 9 | Part 2 | Section 5 | Quick Start |
| Lexicon Design | Section 6 | Part 11.4 | Section 9 | File Inventory |
| OTP Theory | Section 8 | Part 3-4 | Section 5.2 | Command Reference |
| 20-Cell System | Section 10 | Part 6-7 | Section 4 | — |
| Tier Hierarchy | Section 11 | — | Sections 6-8 | Pipeline Architecture |
| UDLA Networks | Section 17 | Part 11 | Section 12 | Troubleshooting |
| Censor Learning | Section 18 | — | Section 12.2 | Debug Analysis |
| Teaching Loop | Section 22 | — | Section 15 | Epoch Management |
| Dreaming System | — | — | Section 14 | — |

---

*Version 2.0 | January 2026*

**v2.0 Update**: Added comprehensive ASCII diagrams for Hub-and-Spoke Lexicon, Merkle Tree O(1) Compatibility, and 8 Learning Networks ecosystem.

*Rohan Vinaik*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- OTP bank routing and elimination
- [[Multi-Scale Lens Architecture]] -- Scale x Lens perceptual encoding
- [[Geometric Semantic Encoding]] -- Semantic primitive foundations
