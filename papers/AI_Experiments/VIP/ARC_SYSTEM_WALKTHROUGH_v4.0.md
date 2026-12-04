---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework]
---

# ARC System Walkthrough

**Version 4.0** | December 2025

A comprehensive operational guide for understanding, running, and improving the ARC recursive learning system.

---

## Table of Contents

1. [Executive Summary](#1-executive-summary)
2. [Quick Start](#2-quick-start)
3. [System States](#3-system-states)
4. [The Four Pillars](#4-the-four-pillars)
5. [HDC Encoding Hierarchy](#5-hdc-encoding-hierarchy)
6. [File Inventory](#6-file-inventory)
7. [The Teaching Loop](#7-the-teaching-loop)
8. [Synthesis Pipeline](#8-synthesis-pipeline)
9. [OTP Routing](#9-otp-routing)
10. [Learning Networks (UDLA)](#10-learning-networks-udla)
11. [Primitive System](#11-primitive-system)
12. [Epoch Management](#12-epoch-management)
13. [Troubleshooting](#13-troubleshooting)
14. [Command Reference](#14-command-reference)
15. [Architecture Summary](#15-architecture-summary)

---

## 1. Executive Summary

### What This System Does
Solves ARC (Abstraction and Reasoning Corpus) tasks through recursive self-improvement without gradient descent.

### Key Commands
```bash
./arc verify                      # Must pass 100%
./arc run discover --tasks 50     # Run discovery
./arc run debug                   # Analyze failures
./arc status                      # Check system state
```

### Key Files
| File | Purpose |
|------|---------|
| `src/dsl/dsl.py` | 300+ primitives |
| `src/synthesis/naive_synthesizer.py` | Synthesis engine |
| `data/task_lexicon.json` | Crystallized solutions |
| `data/censor_network.json` | Learned failures |

### Key Concepts
- **Delta Encoding**: Capture transformation, not appearance
- **RED ALERT**: Pattern detection before search
- **OTP Routing**: 8-bank elimination system
- **Regression**: 100% pass rate non-negotiable

---

## 2. Quick Start

### Option 1: Verify Current State
```bash
cd /Users/rohanvinaik/ARC
PYTHONPATH=. ./arc verify
```
Expected: `16/16 passed (100%)`

### Option 2: Run Discovery
```bash
PYTHONPATH=. ./arc run discover --tasks 50 --timeout 10 --shuffle
```
Runs 50 random tasks, reports solve rate and near-misses.

### Option 3: Run Debug Analysis
```bash
PYTHONPATH=. ./arc run debug
```
Analyzes near-misses and experimental primitives.

### Option 4: Check Status
```bash
PYTHONPATH=. ./arc status
```
Shows epoch number, lexicon size, near-miss count.

### State Check Sequence
```
1. ./arc verify        → Must pass 100%
2. ./arc status        → Check epoch and coverage
3. ./arc run discover  → Explore new tasks
4. ./arc run debug     → Analyze results
5. ./arc verify        → Confirm no regression
```

---

## 3. System States

```
┌─────────────────────────────────────────────────────────────────┐
│                    STATE 0: GROUND ZERO                         │
│                                                                 │
│   • Empty/minimal learning networks                             │
│   • Regression suite: 16 core tasks                             │
│   • Lexicon: bootstrap signatures only                          │
│   • Action: Run ./arc verify, then ./arc run discover           │
├─────────────────────────────────────────────────────────────────┤
│                    STATE 1: BOOTSTRAP COMPLETE                  │
│                                                                 │
│   • Regression suite established (16/16 passing)                │
│   • Epoch 0 complete                                            │
│   • Near-misses identified for analysis                         │
│   • Action: ./arc run debug, analyze patterns                   │
├─────────────────────────────────────────────────────────────────┤
│                    STATE 2: TEACHING IN PROGRESS                │
│                                                                 │
│   • Multiple epochs complete                                    │
│   • Growing lexicon (50+ signatures)                            │
│   • Learning networks populated                                 │
│   • Action: Continue teaching loop                              │
├─────────────────────────────────────────────────────────────────┤
│                    STATE 3: MATURE SYSTEM                       │
│                                                                 │
│   • Rich lexicon (100+ signatures)                              │
│   • Stable performance on known tasks                           │
│   • Well-populated censor network                               │
│   • Action: Focus on near-miss analysis                         │
└─────────────────────────────────────────────────────────────────┘
```

### Detecting Current State
```bash
./arc status
```

Output interpretation:
- `Epoch: 0, Lexicon: 16` → Ground Zero / Bootstrap
- `Epoch: 1-5, Lexicon: 30-80` → Teaching in Progress
- `Epoch: 5+, Lexicon: 100+` → Mature System

---

## 4. The Four Pillars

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

### Pillar 1: HDC (Hyperdimensional Computing)
- 8192-dimensional vectors
- Cosine similarity for semantic matching
- Operations: bundle (OR), bind (AND), permute (sequence)

### Pillar 2: Lexicon
- Hub = general transformation family
- Spoke = specific task solution
- O(log N) retrieval via hierarchical indexing

### Pillar 3: Scale×Lens
- 4 Scales: PIXEL, LOCAL, REGIONAL, GLOBAL
- 5 Lenses: COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL
- 20 partitions total for routing

### Pillar 4: OTP (Orthogonal Ternary Projection)
- 8 semantic banks (GEOMETRIC, SIZE, POSITION, COLOR, SHAPE, STRUCTURE, COMPOSITE, LOGIC)
- Zero activation = family elimination
- ~58% search space reduction

---

## 5. HDC Encoding Hierarchy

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

### Encoding Files
| Layer | Implementation |
|-------|----------------|
| Ground Symbols | `src/encoding/ground_symbols.py` |
| Perceptual | `src/encoding/perceptual.py` |
| Delta | `src/encoding/delta_encoder.py` |
| Signatures | `src/encoding/hdc.py` |

---

## 6. File Inventory

### Core Code (`src/`)
```
src/
├── dsl/
│   └── dsl.py                    # 300+ primitive functions (~6800 lines)
├── synthesis/
│   └── naive_synthesizer.py      # RED ALERT + synthesis (~6100 lines)
├── primitives/
│   └── primitive_registry.py     # Scale×Lens registration (~750 lines)
├── encoding/
│   ├── hdc.py                    # HDC operations
│   ├── delta_encoder.py          # Delta encoding
│   ├── ground_symbols.py         # Layer 0 symbols
│   └── perceptual.py             # PIR extraction
├── learning/
│   ├── dimensions/               # UDLA networks
│   │   ├── temporal.py
│   │   ├── spatial.py
│   │   ├── fidelity.py
│   │   └── coordinator.py
│   ├── censor_network.py         # Negative learning
│   └── near_miss_analyzer.py     # Near-miss analysis
├── patterns/
│   ├── society_of_mind.py        # Agent coordination
│   └── sequence_network.py       # Sequence patterns
├── otp/
│   └── routing.py                # OTP bank routing
└── utils/
    └── arc_logger.py             # Structured logging
```

### Data Files (`data/`)
| File | Purpose | Reset Value |
|------|---------|-------------|
| `epoch_state.json` | Current epoch number | `{"epoch": 0}` |
| `task_lexicon.json` | Crystallized solutions | 16 bootstrap entries |
| `near_miss_store.json` | Near-miss patterns | `{"near_misses": []}` |
| `censor_network.json` | Learned failures | `{"sequential": {}}` |
| `experimental_primitives.json` | Candidate primitives | `{}` |
| `complexity_model.json` | Depth predictions | `{}` |
| `temporal_network.json` | Temporal patterns | `{}` |
| `spatial_network.json` | Spatial patterns | `{}` |
| `fidelity_network.json` | Fidelity adjustments | `{}` |
| `used_tasks.txt` | Excluded tasks | empty |

### Logs (`logs/`)
```
logs/
├── arc_YYYYMMDD_HHMMSS.log      # Human-readable session log
└── events.jsonl                  # Machine-readable events
```

---

## 7. The Teaching Loop

```
┌──────────────────────────────────────────────────────────────┐
│                     THE TEACHING LOOP                        │
└──────────────────────────────────────────────────────────────┘

    ┌──────────┐
    │ DISCOVER │  Run 50 fresh tasks
    │   (1)    │  Record: solved, near-miss, errors
    └────┬─────┘
         │
         ▼
    ┌──────────┐
    │  DEBUG   │  Analyze near-misses (>75% accuracy)
    │   (2)    │  Identify: patterns, bugs, gaps
    └────┬─────┘
         │
         ▼
    ┌──────────┐
    │ DIAGNOSE │  Extract failure patterns
    │   (3)    │  Categorize: missing prim, bug, detector
    └────┬─────┘
         │
         ▼
    ◇──────────◇
   ╱ Actionable ╲   YES → ┌───────────┐
  ╱   pattern?   ╲───────▶│ IMPLEMENT │ Add primitive / fix bug
  ╲              ╱        │    (4)    │
   ╲            ╱         └─────┬─────┘
    ◇──────────◇                │
         │ NO                   │
         ▼                      ▼
    ┌──────────┐          ┌──────────┐
    │  VERIFY  │◀─────────│  VERIFY  │
    │   (5)    │          │   (5)    │
    └────┬─────┘          └──────────┘
         │
         ▼
    ◇──────────◇
   ╱   100%     ╲   YES → Loop back to DISCOVER
  ╱   passed?    ╲─────────────────────────────┐
  ╲              ╱                             │
   ╲            ╱                              │
    ◇──────────◇                               │
         │ NO                                  │
         ▼                                     │
    ┌──────────┐                               │
    │   FIX    │  Investigate regression       │
    │REGRESSION│  MUST fix before continuing   │
    └────┬─────┘                               │
         │                                     │
         ▼                                     │
    Back to VERIFY                             │
         ▲                                     │
         └─────────────────────────────────────┘
```

### Phase Commands
```bash
# Phase 1: DISCOVER
./arc run discover --tasks 50 --timeout 10 --shuffle

# Phase 2: DEBUG
./arc run debug

# Phase 3: DIAGNOSE (manual analysis)
grep "RED ALERT" logs/arc_*.log | grep -v SUCCESS | tail -10
grep "Validation failed" logs/arc_*.log | tail -5

# Phase 4: IMPLEMENT (if needed)
# Edit src/dsl/dsl.py, src/synthesis/naive_synthesizer.py

# Phase 5: VERIFY
./arc verify
```

---

## 8. Synthesis Pipeline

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

### RED ALERT Patterns (12+)
| Pattern | Detection | Direct Solution |
|---------|-----------|-----------------|
| Color Mapping | Consistent recolor | `recolor(from, to)` |
| Rotation | Shape preserved, rotated | `rot90/180/270` |
| Mirror | Symmetric transform | `flip_h/v` |
| Periodicity | Repeating structure | `tile/repeat` |
| Gravity | Objects at boundaries | `gravity_drop` |
| Fill | Interior filling | `flood_fill` |
| Slide | Movement to boundary | `slide_to_edge` |

### Key Entry Points
| Function | File:Line | Purpose |
|----------|-----------|---------|
| `synthesize_for_task()` | naive_synthesizer.py:3974 | Main entry |
| `_get_cross_pair_red_alerts()` | naive_synthesizer.py:539 | RED ALERT hub |
| Pattern detectors | naive_synthesizer.py:1198-2682 | 13 methods |

---

## 9. OTP Routing

```
┌──────────────────────────────────────────────────────────────┐
│                    OTP: 8 SEMANTIC BANKS                     │
└──────────────────────────────────────────────────────────────┘

    Bank 0: GEOMETRIC          Bank 4: SHAPE
    ┌──────────────────┐       ┌──────────────────┐
    │ rot90, rot180    │       │ outline, expand  │
    │ flip_h, flip_v   │       │ erode, dilate    │
    │ transpose        │       │ scale            │
    └──────────────────┘       └──────────────────┘

    Bank 1: SIZE               Bank 5: STRUCTURE
    ┌──────────────────┐       ┌──────────────────┐
    │ crop, pad        │       │ extract_objects  │
    │ scale_up/down    │       │ partition        │
    │ trim             │       │ select_by_*      │
    └──────────────────┘       └──────────────────┘

    Bank 2: POSITION           Bank 6: COMPOSITE
    ┌──────────────────┐       ┌──────────────────┐
    │ shift, translate │       │ concat, overlay  │
    │ gravity_drop     │       │ stack, merge     │
    │ slide_to_edge    │       │ compose          │
    └──────────────────┘       └──────────────────┘

    Bank 3: COLOR              Bank 7: LOGIC
    ┌──────────────────┐       ┌──────────────────┐
    │ recolor, fill    │       │ AND, OR, XOR     │
    │ swap_colors      │       │ NOT, mask        │
    │ palette_map      │       │ filter           │
    └──────────────────┘       └──────────────────┘

┌──────────────────────────────────────────────────────────────┐
│                    ROUTING LOGIC                             │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│   For each bank:                                             │
│     activation = Σ (primitive_vectors · task_vector)         │
│                                                              │
│   IF activation ≈ 0:                                         │
│     ELIMINATE entire bank from search                        │
│                                                              │
│   Minority Channel Boost:                                    │
│     Sparse banks get higher weight                           │
│     (fewer primitives = higher signal-to-noise)              │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Example Routing Trace
```
Task: Rotate grid 90° clockwise

Bank Analysis:
  Bank 0 (GEOMETRIC): activation = 0.89  ← HIGH
  Bank 1 (SIZE):      activation = 0.02  ← ELIMINATE
  Bank 2 (POSITION):  activation = 0.05  ← ELIMINATE
  Bank 3 (COLOR):     activation = 0.01  ← ELIMINATE
  Bank 4 (SHAPE):     activation = 0.12  ← keep (weak)
  Bank 5 (STRUCTURE): activation = 0.03  ← ELIMINATE
  Bank 6 (COMPOSITE): activation = 0.08  ← keep (weak)
  Bank 7 (LOGIC):     activation = 0.01  ← ELIMINATE

Eliminated: 5 banks (62.5%)
Remaining: rot90, rot180, rot270, flip_h, flip_v, transpose, ...
```

---

## 10. Learning Networks (UDLA)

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

### UDLA Coordinator
```python
# src/learning/dimensions/coordinator.py

class DimensionalCoordinator:
    def __init__(self):
        self.temporal = TemporalDimensionNetwork()
        self.spatial = SpatialDimensionNetwork()
        self.fidelity = FidelityDimensionNetwork()
        self.cross = CrossDimensionNetwork()

    def predict(self, context) -> List[Tuple[str, float, str]]:
        """Returns [(primitive, confidence, source), ...]"""
        # Query all dimensions, aggregate via cross
```

### Network Files
| Network | File | Content |
|---------|------|---------|
| Temporal | `temporal_network.json` | Sequence patterns |
| Spatial | `spatial_network.json` | Structure→primitive mappings |
| Fidelity | `fidelity_network.json` | Parameter adjustments |
| Cross | `cross_dimension_network.json` | Aggregation weights |
| Censor | `censor_network.json` | Suppressed patterns |

---

## 11. Primitive System

### Four Tiers
```
┌──────────────────────────────────────────────────────────────┐
│                    PRIMITIVE TIERS                           │
├──────────────────────────────────────────────────────────────┤
│  TIER 3: NARRATIVE                                           │
│  High-level operations with story-level semantics            │
│  Examples: attract_to_reference, complete_pattern            │
├──────────────────────────────────────────────────────────────┤
│  TIER 2: COMPOUND                                            │
│  Learned sequences promoted from Tier 1                      │
│  Examples: gravity_drop, extend_to_boundary                  │
├──────────────────────────────────────────────────────────────┤
│  TIER 1: ATOMIC                                              │
│  Single-step transformations                                 │
│  Examples: rot90, recolor, shift, crop, fill                 │
├──────────────────────────────────────────────────────────────┤
│  TIER 0: PERCEPTION                                          │
│  Information extraction (no transformation)                  │
│  Examples: mostcolor, palette, objects, partition            │
└──────────────────────────────────────────────────────────────┘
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

### Adding a New Primitive

**Step 1: Add function to dsl.py**
```python
# src/dsl/dsl.py (Section 11-13, ~line 4500)

def my_new_primitive(grid: Grid, param: Integer) -> Grid:
    """Brief description of what this does."""
    h = len(grid)
    w = len(grid[0]) if h > 0 else 0
    result = [[grid[r][c] for c in range(w)] for r in range(h)]
    # Transformation logic here
    return tuple(tuple(row) for row in result)
```

**Step 2: Register in primitive_registry.py**
```python
# src/primitives/primitive_registry.py

CORE_PRIMITIVES = {
    # ... existing entries ...
    "my_new_primitive": {
        "func": my_new_primitive,
        "scale": "REGIONAL",
        "lens": "SHAPE",
        "bank": 4,  # SHAPE bank
    },
}
```

**Step 3: Add RED ALERT detector (optional)**
```python
# src/synthesis/naive_synthesizer.py (~line 2100)

def _detect_my_pattern(self, pairs, pir):
    """Detect if task matches my_new_primitive pattern."""
    # Pattern detection logic
    if matches:
        return [("my_new_primitive", confidence, {"param": value})]
    return []
```

**Step 4: Verify**
```bash
./arc verify  # Must still pass 100%
```

---

## 12. Epoch Management

### Epoch Structure
```
┌──────────────────────────────────────────────────────────────┐
│                      EPOCH TIMELINE                          │
└──────────────────────────────────────────────────────────────┘

   START          DISCOVER       DEBUG         END
     │               │             │            │
     ▼               ▼             ▼            ▼
┌─────────┐    ┌──────────┐  ┌──────────┐  ┌─────────┐
│ PRE-REG │───▶│   RUN    │─▶│ ANALYZE  │─▶│POST-REG │
│ VERIFY  │    │  TASKS   │  │  RESULTS │  │ VERIFY  │
│         │    │ (50-100) │  │          │  │         │
└─────────┘    └──────────┘  └──────────┘  └─────────┘
     │                                          │
     │        Must pass 100%                    │
     │        before proceeding                 │
     ▼                                          ▼
   GATE 1                                    GATE 2
```

### Go/No-Go Gates
| Gate | Condition | Action on Fail |
|------|-----------|----------------|
| PRE-REG | 100% regression pass | Fix before starting |
| POST-REG | 100% regression pass | Rollback changes |

### Task Rotation Strategy
```
Epoch 0: Random 50 from training set
Epoch 1: Random 50 excluding epoch 0 solved
Epoch 2: Random 50 excluding epochs 0-1 solved
...
Epoch N: Focus on near-misses from previous epochs
```

### Checkpointing
After each successful epoch:
```bash
# Automatic checkpoint saved to:
data/checkpoints/epoch_N_YYYYMMDD_HHMMSS/
├── task_lexicon.json
├── censor_network.json
├── temporal_network.json
├── spatial_network.json
├── fidelity_network.json
└── near_miss_store.json
```

---

## 13. Troubleshooting

### Decision Tree
```
┌──────────────────────────────────────────────────────────────┐
│                    TROUBLESHOOTING                           │
└──────────────────────────────────────────────────────────────┘

     ./arc verify fails?
            │
            ▼
    ◇───────────────◇
   ╱ Specific task  ╲ YES ──▶ Check that task's primitive
  ╱  failing?        ╲        for bugs
  ╲                  ╱
   ╲                ╱
    ◇───────────────◇
            │ ALL FAILING
            ▼
    Check imports, syntax errors in dsl.py
            │
            ▼
     ./arc run discover hangs?
            │
            ▼
    ◇───────────────◇
   ╱ Specific task  ╲ YES ──▶ Timeout issue, check
  ╱  hanging?        ╲        complexity_model.json
  ╲                  ╱
   ╲                ╱
    ◇───────────────◇
            │ ALL HANGING
            ▼
    Check infinite loops in primitives
            │
            ▼
     Near-misses stuck at same accuracy?
            │
            ▼
    Missing primitive for that pattern
    OR wrong parameters being generated
```

### Common Errors
| Error | Cause | Solution |
|-------|-------|----------|
| `IndexError: index out of bounds` | Shape mismatch | Add bounds check |
| `KeyError: 'primitive_name'` | Missing registration | Add to CORE_PRIMITIVES |
| `Timeout` | Wrong routing | Check OTP bank assignment |
| `Wrong output` | Primitive bug | Unit test the primitive |
| `TypeError: unhashable` | Grid not tupled | Ensure `tuple(tuple(row))` |

### Log Analysis Commands
```bash
# Find errors
grep -i "error\|exception\|traceback" logs/arc_*.log | tail -10

# Find near-misses
grep "NEAR_MISS\|Accuracy:" logs/arc_*.log | tail -10

# Find RED ALERT hits
grep "RED_ALERT\|RED ALERT" logs/arc_*.log | tail -10

# Find specific primitive issues
grep "my_primitive" logs/arc_*.log | tail -10
```

### Reset Procedures
```bash
# Reset to ground zero (CAUTION: loses all learning)
rm data/censor_network.json
rm data/temporal_network.json
rm data/spatial_network.json
rm data/near_miss_store.json
echo '{"epoch": 0}' > data/epoch_state.json
./arc verify  # Re-establish baseline
```

---

## 14. Command Reference

### CLI Commands (`./arc`)
| Command | Purpose | Example |
|---------|---------|---------|
| `verify` | Run regression tests | `./arc verify` |
| `status` | Show system state | `./arc status` |
| `run discover` | Discovery phase | `./arc run discover --tasks 50` |
| `run debug` | Debug analysis | `./arc run debug` |
| `run epoch` | Full epoch cycle | `./arc run epoch --auto-approve` |
| `teach` | Multi-epoch teaching | `./arc teach --epochs 5` |
| `logs` | View recent logs | `./arc logs --tail 50` |

### Discover Options
```bash
./arc run discover \
    --tasks 50 \          # Number of tasks
    --timeout 10 \        # Per-task timeout (seconds)
    --max-length 4 \      # Max primitive sequence length
    --shuffle \           # Randomize task order
    --seed 42             # Random seed for reproducibility
```

### Python Scripts
| Script | Purpose |
|--------|---------|
| `run_discovery.py` | Core discovery logic |
| `run_epoch.py` | Epoch orchestration |
| `test_regression.py` | Regression test runner |

### Data File Locations
```
/Users/rohanvinaik/ARC/
├── arc                           # CLI entry point
├── data/
│   ├── task_lexicon.json         # Solutions
│   ├── censor_network.json       # Failures
│   ├── near_miss_store.json      # Near-misses
│   └── epoch_state.json          # Current epoch
├── logs/
│   └── arc_YYYYMMDD_HHMMSS.log   # Session logs
└── src/
    ├── dsl/dsl.py                # Primitives
    └── synthesis/naive_synthesizer.py  # Engine
```

---

## 15. Architecture Summary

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

---

## Quick Reference Card

```
┌──────────────────────────────────────────────────────────────────┐
│                    ARC QUICK REFERENCE                           │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  VERIFY:     ./arc verify            (must pass 100%)            │
│  DISCOVER:   ./arc run discover --tasks 50                       │
│  DEBUG:      ./arc run debug                                     │
│  STATUS:     ./arc status                                        │
│                                                                  │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  PRIMITIVES: src/dsl/dsl.py          (Section 11-13, ~4500)      │
│  SYNTHESIS:  src/synthesis/naive_synthesizer.py                  │
│  REGISTRY:   src/primitives/primitive_registry.py                │
│                                                                  │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  LEXICON:    data/task_lexicon.json  (crystallized solutions)    │
│  CENSOR:     data/censor_network.json (learned failures)         │
│  EPOCH:      data/epoch_state.json   (current epoch number)      │
│                                                                  │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  FOUR PILLARS: HDC, Lexicon, Scale×Lens, OTP                     │
│  TEACHING LOOP: DISCOVER → DEBUG → DIAGNOSE → IMPLEMENT → VERIFY │
│  GOLDEN RULE: Regression must pass 100% before proceeding        │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

Extra visuals to include:

## Perceptual Interpretation Record (PIR)

Before any transformation, the system builds a complete perceptual analysis:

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

## OTP: Orthogonal Ternary Projection (Search Space Pruning)

**Enhanced in v5.0**: The OTP module now includes high-level OTP Router with theory seeds.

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
│                                                                             │
│   Bank 0 [0-1023]:     GEOMETRIC    rot90, hmirror, transpose...            │
│   Bank 1 [1024-2047]:  SIZE         upscale, downscale, crop...             │
│   Bank 2 [2048-3071]:  POSITION     translate, gravity, wrap...             │
│   Bank 3 [3072-4095]:  COLOR        recolor, fill, flood_fill...            │
│   Bank 4 [4096-5119]:  SHAPE        hline, vline, outline...                │
│   Bank 5 [5120-6143]:  STRUCTURE    select_largest, split...                │
│   Bank 6 [6144-7167]:  COMPOSITE    hconcat, vconcat, stack...              │
│   Bank 7 [7168-8191]:  LOGIC        and, or, xor...                         │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   ELIMINATION MECHANISMS                                                    │
│                                                                             │
│   1. BANK-BASED ELIMINATION (Monty Hall Effect)                             │
│      If delta encoding has zero activity in a bank →                        │
│      ALL primitives in that bank are eliminated from search                 │
│      Example: Zero in bank 0 → eliminate all GEOMETRIC primitives           │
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
│   INTEGRATION POINTS                                                        │
│                                                                             │
│   NaiveSynthesizer (naive_synthesizer.py)                                   │
│   └── apply_otp_elimination() + OTPRouter.route()                           │
│       └── Filters ranked list before search begins                          │
│       └── Applies minority boost from RoutingResult                         │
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

## The Agency Architecture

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

## The Censor Network (Negative Learning)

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

## The Story Network (Narrative Intelligence)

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


## Physics Constraints

Soft constraints based on core physics principles:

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

## Physics Constraints in Synthesis

Physics constraints now directly affect primitive scoring:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    PHYSICS-AWARE SCORING                                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STEP 1: INFER CONSTRAINTS FROM PIR                                        │
│   ────────────────────────────────────                                      │
│   infer_constraints_from_pairs(training_pairs):                             │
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
│   IMPLEMENTATION                                                            │
│   File: src/synthesis/naive_synthesizer.py                                  │
│   Methods:                                                                  │
│     - infer_constraints_from_pairs()  : PIR-based inference                 │
│     - compute_physics_adjustment()    : Constraint compatibility score      │
│                                                                             │
│   File: src/lexicon/tiers.py                                                │
│   Data: PRIMITIVE_PHYSICS_MAP (37 primitives mapped)                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```


## The Tiered Network Architecture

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
└─────────────────────────────────────


## Two-Tiered Decay System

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
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   IMPLEMENTATION                                                            │
│   File: src/patterns/sequence_network.py                                    │
│   Methods:                                                                  │
│     - apply_decay()        : Apply two-tiered decay                         │
│     - refresh_weight()     : Reset weight to 1.0 on re-observation          │
│     - record_performance() : Track for adaptive tuning                      │
│     - get_effective_counts(): Counts weighted by decay                      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```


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
│   IMPLEMENTATION                                                            │
│   File: src/learning/complexity_model.py                                    │
│   Data: data/complexity_model.json                                          │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```


*Version 4.0 | December 2025*
*Rohan Vinaik*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
