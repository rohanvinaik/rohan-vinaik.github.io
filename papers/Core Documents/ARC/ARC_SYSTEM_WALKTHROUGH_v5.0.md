---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# ARC System Walkthrough

**Version 6.0** | January 2026

A practical operational guide for running and maintaining the ARC recursive learning system.

> **v6.0 Update**: Updated cross-references to match documentation suite (v12.0 AGI Architecture, v2.0 Conceptual Architecture, v1.1 HDC Holographic Answer Space, v2.1 Solution Architecture). Added 8 learning networks reference, two-tiered decay formulas, and spoke promotion criteria.

> **v5.5 Update**: COMPREHENSIVE AUDIT FIX - Implementation of synthesized external + independent audit findings:
>
> **New Detection Capabilities**:
> - `_detect_gravity_pattern()` in naive_synthesizer.py - Physics-based movement detection
> - `detect_periodicity()` now fully implemented (was a stub) - Tile repetition detection
> - `detect_holes()` in perception_primitives.py - Enclosed region topology detection
> - Ground symbol boost increased from 0.15 to 0.40
>
> **Enhanced Learning**:
> - `DimensionalCoordinator.get_context_for_task()` - Session history carryover
> - `DimensionalCoordinator.record_attempt()` - Primitive attempt tracking
> - Anti-Hebbian learning in temporal.py: 1.3x/0.6x exponential factors (was 1.1x/0.9x)
> - `_handle_near_miss()` in tier_synthesizer.py - 80-99% accuracy learning
>
> **Tier-Aware Execution**:
> - `execute_tier_decomposition()` in primitive_executor.py - Full tier component execution
> - UDLA boost enhanced to 30% with canonicalization
> - Two-tier censor filtering (soft 0.7, hard 0.8)

> **v5.4 Update**: CRITICAL SYNTHESIS FIX - Connected detection layer to execution layer:
> - Name canonicalization (`canonicalize()`) now bridges detection names to DSL names
> - Stack semantics fixed to return `stack[-1]` instead of searching backward
> - PIR integrated into argument inference for object-aware parameter extraction
> - See [Part VIII: Critical Fixes](./ARC_CONCEPTUAL_ARCHITECTURE.md#part-viii-critical-fixes-v14) for details

> **v5.3 Update**: Critical fix for HDC architecture - clarified distinction between Scale×Lens (perceptual) and OTP Banks (routing) encoding systems. Fixed bank profile extraction to use transform_delta (bank-organized) instead of unified_delta (Scale×Lens bundled). Updated theory_seeds naming to match TransformFamily enum.

> **v5.2 Update**: Added Phase D enhancements: bank-specific HDC similarity for near-miss analysis, conditional primitive execution path, extent modifiers (ByDistance, ByLayer), IterationMode enforcement, and PIR→operators connection.

> **v5.1 Update**: Added tier validation infrastructure (TierValidator, RoleInferrer, CombinatorExpander, MaterializationPlan, DirectionResolver) to file inventory.

> **For conceptual understanding**, see [ARC Conceptual Architecture v2.0](./ARC_CONCEPTUAL_ARCHITECTURE.md)
> **For theoretical foundations**, see [ARC Recursive AGI Architecture v12.0](./ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md)
> **For HDC theory**, see [HDC Holographic Answer Space v1.1](./HDC_Holographic_Answer_Space.md)
> **For system architecture**, see [ARC Solution Architecture v2.1](./ARC_SOLUTION_ARCHITECTURE.md)

---

## Table of Contents

1. [Executive Summary](#1-executive-summary)
2. [Quick Start](#2-quick-start)
3. [System States](#3-system-states)
4. [Project Organization](#4-project-organization)
5. [Background Detection](#5-background-detection)
6. [File Inventory](#6-file-inventory)
7. [The Teaching Loop](#7-the-teaching-loop)
8. [Epoch Management](#8-epoch-management)
9. [Ground Zero & Pre-Flight](#9-ground-zero--pre-flight)
10. [Troubleshooting](#10-troubleshooting)
11. [Command Reference](#11-command-reference)
12. [Quick Reference Card](#12-quick-reference-card)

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
- **Delta Encoding**: Capture transformation, not appearance ([details](./ARC_CONCEPTUAL_ARCHITECTURE.md#hdc-encoding-hierarchy))
- **RED ALERT**: Pattern detection before search ([details](./ARC_CONCEPTUAL_ARCHITECTURE.md#red-alert-pattern-detection-before-search))
- **OTP Routing**: 8-bank elimination system ([details](./ARC_CONCEPTUAL_ARCHITECTURE.md#part-iii-the-search-space-problem))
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

## 4. Project Organization

The project follows a clean structure with entry points at root and specialized directories for different purposes.

```
/Users/rohanvinaik/ARC/
├── arc                           # Main CLI entry point
├── run_discovery.py              # Discovery loop runner
├── run_epoch.py                  # Epoch orchestration
├── cli.py                        # Legacy CLI interface
│
├── src/                          # Core source code (DO NOT reorganize)
│   ├── dsl/                      # DSL primitives (CRITICAL)
│   │   └── dsl.py                # 300+ primitives (~6800 lines)
│   ├── synthesis/                # Synthesis engine
│   │   └── naive_synthesizer.py  # RED ALERT + synthesis (~6100 lines)
│   ├── primitives/               # Primitive registration
│   ├── encoding/                 # HDC, delta encoding
│   ├── learning/                 # UDLA networks
│   ├── patterns/                 # Society of Mind, sequences
│   ├── otp/                      # OTP bank routing
│   └── utils/                    # Logging, helpers
│
├── data/                         # Learning state (JSON files)
│   ├── task_lexicon.json         # Crystallized solutions
│   ├── censor_network.json       # Learned failures
│   ├── near_miss_store.json      # Near-miss patterns
│   ├── epoch_state.json          # Current epoch
│   └── ground_zero/              # Baseline reference state
│
├── tests/                        # Test files
│   └── test_regression.py        # Core regression tests
│
├── scripts/                      # Utility scripts
│   ├── debug/                    # Debug scripts
│   ├── analysis/                 # Analysis tools
│   └── tools/                    # Validators, rebuilders
│
├── prompts/arc/                  # Prompt orchestration
│   ├── REFERENCE.md              # Quick reference
│   ├── ORCHESTRATOR.md           # Full context
│   └── AGENT_PROMPT.md           # Agent instructions
│
├── logs/                         # Session logs
│
└── archive/                      # Old scripts, logs
    ├── deprecated_scripts/
    └── old_logs/
```

### Critical Files (DO NOT MODIFY without care)
| File | Reason |
|------|--------|
| `src/dsl/dsl.py` | Core 300+ primitives, RPN notation |
| `src/synthesis/naive_synthesizer.py` | Main synthesis engine |
| `src/primitives/primitive_registry.py` | Scale×Lens registration |
| `data/experimental_primitives.json` | Discovered primitive code templates |

---

## 5. Background Detection

### The Figure-Ground Problem

ARC tasks use any color (0-9) for any role. Background is **NOT** always 0.
The system identifies background by **exclusion** - what's left after identifying structural elements.

### The 5-Stage Pipeline

The `BackgroundDetector` class (`src/encoding/background_detector.py`) implements:

```
┌─────────────────────────────────────────────────────────────┐
│              BACKGROUND DETECTION PIPELINE                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. BORDER DETECTION     Colors forming grid edges          │
│        ↓                 → Excluded from background         │
│                                                             │
│  2. STRUCTURAL DETECTION Colors in lines/grids              │
│        ↓                 → Excluded from background         │
│                                                             │
│  3. OBJECT DETECTION     Colors forming bounded objects     │
│        ↓                 → Excluded from background         │
│                                                             │
│  4. NEGATIVE SPACE       Coherence check on remainder       │
│        ↓                 → Verify candidate fills space     │
│                                                             │
│  5. FINAL SELECTION      Weighted scoring of candidates     │
│        ↓                 → Pick highest confidence          │
│                                                             │
│  OUTPUT: (background_color, confidence, excluded_colors)    │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Key File

`src/encoding/background_detector.py` - Contains `BackgroundDetector` and `BackgroundDetectionResult`

### Confidence Levels

| Confidence | Meaning | System Behavior |
|------------|---------|-----------------|
| **> 0.8** | Background is clear | Full confidence in color primitives |
| **0.5-0.8** | Some ambiguity | Consider alternative backgrounds |
| **< 0.5** | Highly ambiguous | Penalize color primitives, prioritize spatial |

### Background-Aware Systems

The detected background and confidence propagate through:

1. **PrimitiveContext**: Stores `background_color`, `background_confidence`, `excluded_from_background`
2. **Primitive Scoring**: Color primitives penalized when `background_confidence < 0.6`
3. **Near-Miss Analysis**: Color confusion errors annotated with background context
4. **Error-to-Censor Learning**: Reduced penalties for color errors when background is ambiguous

### Debugging Commands

```bash
# Check background detection in logs
grep -E "background_(color|confidence)" logs/arc_*.log | tail -10

# Check excluded colors
grep "excluded_from_background" logs/arc_*.log | tail -5

# Verify detection on specific task
python3 -c "
from src.encoding.background_detector import BackgroundDetector
import numpy as np
grid = np.array([[0,0,0],[0,1,0],[0,0,0]])
result = BackgroundDetector().detect(grid)
print(f'Background: {result.background_color}, Confidence: {result.confidence:.2f}')
"
```

### Common Background Misdetection

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| `color_confusion` errors with non-zero background | Task uses color N as background | Check if excluded_colors is wrong |
| Fill operations affect wrong regions | Background misidentified | Review 5-stage pipeline output |
| Slide primitives don't clear correctly | Hardcoded `== 0` in primitive | Use `background` parameter |

---

## 6. File Inventory

### Core Code (`src/`)
```
src/
├── dsl/
│   └── dsl.py                    # 300+ primitive functions (~6800 lines)
├── synthesis/
│   ├── naive_synthesizer.py      # RED ALERT + synthesis (~6100 lines)
│   ├── tier_synthesizer.py       # Tier-based synthesis with validation
│   ├── tier_detector.py          # Tier decomposition detection
│   └── tier_arg_generator.py     # Tier-to-argument translation
├── primitives/
│   ├── __init__.py               # Tier decomposition system (Tier -1 to Tier 2)
│   ├── primitive_registry.py     # Scale×Lens registration (~750 lines)
│   ├── selectors.py              # Tier 0.5 selection primitives
│   ├── roles.py                  # Tier 0.75 role assignment + RoleInferrer
│   ├── forces.py                 # Tier 1.5 physics forces + FORCE_REQUIREMENTS
│   ├── combinators.py            # Tier 2 combinators + CombinatorExpander
│   ├── modifiers.py              # Tier -1 modifiers + DirectionResolver
│   └── materialization.py        # Dependency-aware selector resolution
├── validation/
│   ├── __init__.py               # Validation module exports
│   └── tier_validator.py         # TierValidator + FORCE_ROLE_REQUIREMENTS
├── encoding/
│   ├── hdc.py                    # HDC operations
│   ├── delta_encoder.py          # Delta encoding
│   ├── ground_symbols.py         # Layer 0 symbols
│   ├── perceptual.py             # PIR extraction
│   ├── tier_encoder.py           # TierDecomposition HDC encoding
│   └── background_detector.py    # 5-stage background detection
├── lexicon/
│   ├── tiers.py                  # Tier 0-3 primitives (perception to narrative)
│   ├── tier_lexicon.py           # TierLexicon storage and retrieval
│   └── rearc_baseline.py         # RE-ARC translation layer (400 baselines)
├── learning/
│   ├── dimensions/               # UDLA networks
│   │   ├── temporal.py
│   │   ├── spatial.py
│   │   ├── fidelity.py
│   │   └── coordinator.py
│   ├── censor_network.py         # Negative learning
│   └── near_miss_analyzer.py     # Near-miss analysis + bank similarity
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
| `tier_lexicon.json` | Tier decomposition signatures | 400 RE-ARC baselines |
| `clean_decompositions.json` | RE-ARC RPN decompositions | 400 task decompositions |
| `near_miss_store.json` | Near-miss patterns | `{"near_misses": []}` |
| `censor_network.json` | Learned failures | `{"sequential": {}}` |
| `experimental_primitives.json` | Candidate primitives | `{}` |
| `complexity_model.json` | Depth predictions | `{}` |
| `temporal_network.json` | Temporal patterns | `{}` |
| `spatial_network.json` | Spatial patterns | `{}` |
| `fidelity_network.json` | Fidelity adjustments | `{}` |
| `used_tasks.txt` | Excluded tasks | empty |

### Tier System Files
The tier-based decomposition system provides structured transformation representations:

| File | Purpose |
|------|---------|
| `src/primitives/__init__.py` | Tier decomposition primitives (Tier -1 to Tier 2) |
| `src/encoding/tier_encoder.py` | TierDecomposition dataclass + HDC encoding |
| `src/lexicon/tier_lexicon.py` | Storage/retrieval for tier decompositions |
| `src/lexicon/rearc_baseline.py` | RE-ARC to tier translation layer |
| `src/lexicon/tiers.py` | Tier 0-3 primitive definitions |

The tier hierarchy:
- **Tier -1**: Modifiers (Direction, StopCondition, ExtentModifiers)
- **Tier 0**: Perception queries (DETECT_OBJECTS, etc.) + Conditional execution
- **Tier 0.5**: Selectors (OFCOLOR, OBJECTS, REGION)
- **Tier 0.75**: Roles (ATTRACTOR, MOBILE, ANCHOR)
- **Tier 1**: Atomic transforms (rot90, hmirror, recolor)
- **Tier 1.5**: Forces (GRAVITY, ATTRACT, REPEL) with extent modifiers
- **Tier 2**: Combinators (COMPOSE, CHAIN, REPEAT) with IterationMode

### Phase D Enhancements

The system includes advanced features for near-miss learning and primitive execution:

**Bank-Specific HDC Similarity** (`src/learning/near_miss_analyzer.py`):
- Computes per-bank cosine similarity (8 banks × 1024 dims)
- Detects "high bank sim + low pixel accuracy" pattern
- Suggests primitives from matched transformation family
- `BankSimilarityResult` dataclass for structured analysis

**Conditional Primitive Execution** (`src/synthesis/tier_synthesizer.py`):
- `PrimitiveCategory`: TRANSFORM, CONDITIONAL, COMPOSITION, PERCEPTION
- `execute_with_category()` routes by primitive type
- Conditional primitives evaluate perception before execution

**Extent Modifiers** (`src/primitives/modifiers.py`):
- `ByDistance(n)`: Limit force to n cells from source
- `ByLayer(n)`: Apply force through n BFS layers
- `apply_with_extent()` integrates with force execution

**IterationMode Enforcement** (`src/primitives/combinators.py`):
- `IterationMode`: UNTIL_STABLE, UNTIL_BLOCKED, FIXED_COUNT, UNTIL_CONDITION
- `IterationController` manages loop termination
- `with_iteration_control()` wrapper function

**PIR→Operators Connection** (`src/synthesis/naive_synthesizer.py`):
- `_select_operators_from_pir()` maps PIR features to operators
- Symmetry → ApplyIfSymmetric, Layers → ApplyAtLayer, etc.

### Logs (`logs/`)
```
logs/
├── arc_YYYYMMDD_HHMMSS.log      # Human-readable session log
└── events.jsonl                  # Machine-readable events
```

---

## 6.5. Encoding Architecture: Scale×Lens vs OTP Banks

**CRITICAL**: The system uses two separate encoding systems that must NOT be conflated:

```
┌─────────────────────────────────────────────────────────────────────────┐
│              TWO ENCODING SYSTEMS (NOT TO BE CONFLATED)                 │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│   SYSTEM A: SCALE × LENS (Perceptual Analysis)                          │
│   ─────────────────────────────────────────────                         │
│   Purpose: Encode WHAT grids contain                                    │
│   Structure: 4 Scales × 5 Lenses = 20 partitions                        │
│   Output: unified_delta (bundled perceptual features)                   │
│   Used by: ScaleContext routing, lens discrimination                    │
│                                                                         │
│   Scales: PIXEL, LOCAL, REGIONAL, GLOBAL                                │
│   Lenses: COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL                   │
│                                                                         │
│   SYSTEM B: OTP BANKS (Transformation Routing)                          │
│   ────────────────────────────────────────────                          │
│   Purpose: Route to WHICH transformation families to try                │
│   Structure: 8 Banks × 1024 dims = 8192 total                           │
│   Output: transform_delta (bank-organized)                              │
│   Used by: OTP elimination, bank-guided chaining                        │
│                                                                         │
│   BANK → FAMILY MAPPING (from TransformFamily enum):                    │
│   Bank 0: MOVEMENT     (translate, gravity, shift, align)               │
│   Bank 1: ROTATION     (rot90, hmirror, vmirror, transpose)             │
│   Bank 2: SCALING      (upscale, downscale, crop, tile)                 │
│   Bank 3: CREATION     (copy, delete, spawn, paint)                     │
│   Bank 4: COLOR        (recolor, swap, fill, replace)                   │
│   Bank 5: STRUCTURE    (outline, connect, crop, extend)                 │
│   Bank 6: CONDITIONAL  (foreach, if_largest, extract)                   │
│   Bank 7: COMPOSITION  (sequence, compose, chain, iterate)              │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

### Common Mistake (v5.3 Fix)

The `_get_bank_profile()` method was incorrectly slicing `unified_delta` as if it were bank-organized:

```python
# WRONG - unified_delta is Scale×Lens bundled, NOT bank-organized!
delta_dense = delta_encoding.unified_delta.to_dense()
num_banks = 8
bank_size = len(delta_dense) // num_banks  # This slices by Scale×Lens, not banks!
```

**Correct approach** - use `transform_delta` from the gestalt encoder:

```python
# CORRECT - transform_delta IS bank-organized (8 banks × 1024 dims)
transform_delta = delta_encoder.lens_encoder.gestalt_encoder.encode_transformation_delta(inp, out)
# Now slice properly by DIMS_PER_BANK (1024)
```

### Key Files

| File | Role |
|------|------|
| `src/encoding/delta_encoder.py` | Produces both unified_delta (Scale×Lens) and routes to gestalt encoder for transform_delta (banks) |
| `src/vectors.py` | Defines `N_BANKS=8`, `DIMS_PER_BANK=1024`, `D=8192` |
| `src/primitives/__init__.py` | TransformFamily enum defines bank names |
| `src/reference/theory_seeds.py` | Cold-start priors for OTP routing (uses same names as TransformFamily) |
| `src/synthesis/tier_synthesizer.py` | Uses `_get_bank_profile()` for bank-guided synthesis |

### Debugging Bank Profiles

```bash
# Verify bank-family alignment is consistent
python3 scripts/test_bank_alignment.py

# Check transform_delta vs unified_delta dimensions
python3 -c "
from src.vectors import N_BANKS, DIMS_PER_BANK, D
print(f'N_BANKS={N_BANKS}, DIMS_PER_BANK={DIMS_PER_BANK}, Total D={D}')
print(f'Expected: 8 banks × 1024 = 8192')
"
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

## 8. Epoch Management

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
Epoch 0: Random 50 from teaching set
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

## 9. Ground Zero & Pre-Flight

### Ground Zero State
A clean baseline with:
- `epoch_state.json` = `{"epoch": 0}`
- All learning networks empty (`{}`)
- 16 bootstrap signatures in lexicon
- Regression tests: 16/16 passing

### Reset to Ground Zero
```bash
# CAUTION: This loses all learned data

# Clear learning networks
echo '{}' > data/censor_network.json
echo '{}' > data/temporal_network.json
echo '{}' > data/spatial_network.json
echo '{}' > data/fidelity_network.json
echo '{}' > data/cross_dimension_network.json
echo '{"near_misses": [], "pattern_counts": {}, "total_analyzed": 0}' > data/near_miss_store.json
echo '{}' > data/experimental_primitives.json
echo '{}' > data/complexity_model.json
echo '{}' > data/sequence_network.json
echo '{}' > data/scale_aware_sequence.json

# Reset epoch
echo '{"epoch": 0}' > data/epoch_state.json

# Clear used tasks
> data/used_tasks.txt

# Verify baseline
./arc verify
```

### Pre-Flight Checklist (Before Epoch)
```bash
# 1. Verify regression suite
./arc verify
# Expected: 16/16 passed (100%)

# 2. Check system status
./arc status
# Confirm epoch number, lexicon size

# 3. Verify no syntax errors
python3 -m py_compile src/dsl/dsl.py
python3 -m py_compile src/synthesis/naive_synthesizer.py

# 4. Ready to proceed
./arc run discover --tasks 50
```

---

## 10. Troubleshooting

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
# See Section 8 for full procedure

# Quick network reset (preserves lexicon)
rm data/censor_network.json
rm data/temporal_network.json
rm data/spatial_network.json
./arc verify  # Re-establish baseline
```

---

## 11. Command Reference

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
| Script | Location | Purpose |
|--------|----------|---------|
| `run_discovery.py` | root | Core discovery logic |
| `run_epoch.py` | root | Epoch orchestration |
| `test_regression.py` | tests/ | Regression test runner |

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
├── tests/
│   └── test_regression.py        # Regression tests
└── src/
    ├── dsl/dsl.py                # Primitives
    └── synthesis/naive_synthesizer.py  # Engine
```

---

## 12. Quick Reference Card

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
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  CONCEPTUAL GUIDE: ARC_CONCEPTUAL_ARCHITECTURE.md                │
│  THEORY DOC:       ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md       │
│  HDC DEEP DIVE:    HDC_Holographic_Answer_Space.md               │
│  FULL REFERENCE:   ARC_SOLUTION_ARCHITECTURE.md                  │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

## Related Documentation

This document is part of a 5-document suite covering the ARC Solution System:

| Document | Purpose |
|----------|---------|
| [ARC_RECURSIVE_AGI_ARCHITECTURE](./ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md) | Complete theoretical framework and "mini AGI" articulation |
| [ARC_CONCEPTUAL_ARCHITECTURE](./ARC_CONCEPTUAL_ARCHITECTURE.md) | Visual understanding with ASCII diagrams |
| [HDC_Holographic_Answer_Space](./HDC_Holographic_Answer_Space.md) | Deep dive into HDC theory and holographic search |
| [ARC_SOLUTION_ARCHITECTURE](./ARC_SOLUTION_ARCHITECTURE.md) | Comprehensive system architecture reference |
| **This Document** | Practical operations guide |

---

*Version 5.5 | January 2026*
*Rohan Vinaik*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- OTP bank profile and elimination
- [[Geometric Semantic Encoding]] -- Primitive encoding and delta detection
