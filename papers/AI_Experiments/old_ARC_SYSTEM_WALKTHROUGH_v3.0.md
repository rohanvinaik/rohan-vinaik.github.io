---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework]
---

# ARC Solver: System Walkthrough

A practical guide for running, understanding, debugging, and teaching the system.

**Version**: 5.0
**Date**: December 2025
**Last Updated**: 2025-12-29

---

## Document Purpose

This document serves as a **practical roadmap** for:
- Running the system in different modes
- Understanding the solve pipeline stage by stage
- Teaching the system (populating learning networks)
- Debugging and resetting to earlier states
- Observing how the system grows as an AI

For theoretical foundations, see `ARC_RECURSIVE_AGI_ARCHITECTURE_v10.0.md` (v12.0).

---

## Quick Start

```bash
# Set environment
export PYTHONPATH=/Users/rohanvinaik/ARC

# Option 1: Run full evaluation (RE-ARC seeded)
python3 scripts/run_v6_full_eval.py

# Option 2: Solve a single task
python3 -c "
from src.orchestration.v6_integration import V6Pipeline
from src.utils.arc_loader import load_task
task = load_task('data/arc-agi-2/data/training/00d62c1b.json')
pipeline = V6Pipeline()
result = pipeline.solve(task)
print(f'Success: {result.success}, Method: {result.method}')
"

# Option 3: Run naive bootstrap (tabula rasa)
python3 run_discovery.py --mode naive --max-tasks 100

# Option 4: Test simple tasks
python3 test_simple_tasks.py
```

---

## System States

The system can exist in different states. Understanding these states is key to debugging and experimentation.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SYSTEM STATES                                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STATE 0: GROUND ZERO                                                      │
│   ────────────────────                                                      │
│   • Lexicon: EMPTY                                                          │
│   • Learning Networks: EMPTY or UNIFORM                                     │
│   • Primitives: 283 built-in DSL operations                                 │
│   • Learned Primitives: NONE                                                │
│   • Censors: EMPTY                                                          │
│   • Stories: BUILT-IN ONLY                                                  │
│   → Use for: True tabula rasa experiments                                   │
│                                                                             │
│   STATE 1: LEXICON SEEDED                                                   │
│   ─────────────────────                                                     │
│   • Lexicon: Populated with RE-ARC signatures + decompositions              │
│   • Learning Networks: EMPTY or UNIFORM                                     │
│   • Primitives: 283 built-in                                                │
│   • Learned Primitives: NONE                                                │
│   • Censors: EMPTY                                                          │
│   • Stories: BUILT-IN ONLY                                                  │
│   → Use for: Testing matching without learning priors                       │
│                                                                             │
│   STATE 2: NETWORKS TAUGHT                                                  │
│   ────────────────────────                                                  │
│   • Lexicon: Populated                                                      │
│   • Learning Networks: Taught on RE-ARC transitions                         │
│   • Primitives: 283 built-in                                                │
│   • Learned Primitives: NONE                                                │
│   • Censors: Learning from failures                                         │
│   • Stories: BUILT-IN + learned statistics                                  │
│   → Use for: Production evaluation                                          │
│                                                                             │
│   STATE 3: ONTOLOGY EXPANDED                                                │
│   ──────────────────────────                                                │
│   • Lexicon: Populated + new discoveries                                    │
│   • Learning Networks: Continuously updated                                 │
│   • Primitives: 283+ (includes learned primitives)                          │
│   • Learned Primitives: Growing from auto_improve.py                        │
│   • Censors: Rich negative knowledge                                        │
│   • Stories: BUILT-IN + learned + discovered                                │
│   → Use for: Full recursive self-improvement                                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### State Transitions

```
                    populate_lexicon_with_deltas.py
    STATE 0 ───────────────────────────────────────────► STATE 1
   (Ground Zero)                                      (Lexicon Seeded)
        │                                                   │
        │                                                   │
        │ run_discovery.py --mode naive        save_learned_to_networks.py
        │ (self-bootstrap path)                             │
        │                                                   ▼
        │                                              STATE 2
        │                                           (Networks Taught)
        │                                                   │
        │                                                   │
        └──────────────────────────────────────────────────►│
                                                            │
                                              auto_improve.py
                                              (recursive learning)
                                                            │
                                                            ▼
                                                       STATE 3
                                                  (Ontology Expanded)
```

---

## The Four Pillars (v5.0)

The architecture rests on **four orthogonal pillars** that work together:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         THE FOUR PILLARS                                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PILLAR 1: HDC (Hyperdimensional Computing)                                │
│   ──────────────────────────────────────────                                │
│   Dimension: 8192 dims (ternary: -1, 0, +1)                                 │
│   Role:      Cosine similarity as semantic compass                          │
│   Key File:  src/basis.py, src/vectors.py                                   │
│                                                                             │
│   PILLAR 2: LEXICON (Crystallized Experience)                               │
│   ───────────────────────────────────────────                               │
│   Contents:  TaskSignatures with delta encodings                            │
│   Role:      Match new tasks against known decompositions                   │
│   Key File:  src/lexicon/task_lexicon.py                                    │
│                                                                             │
│   PILLAR 3: MULTI-SCALE LENS (4×5 Grid)                                     │
│   ─────────────────────────────────────────                                 │
│   Scales:    PIXEL → LOCAL → REGIONAL → GLOBAL                              │
│   Lenses:    COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL                    │
│   Role:      Encode at different spatial granularities                      │
│   Key File:  src/encoding/multi_scale.py, src/otp/scale_lens.py             │
│                                                                             │
│   PILLAR 4: OTP ROUTING (Bank-Based Elimination)                            │
│   ──────────────────────────────────────────────                            │
│   Banks:     8 banks × 1024 dims = 8192 total                               │
│   Role:      Informational zeros; Monty Hall elimination                    │
│   Key File:  src/reference/otp_router.py, src/otp/elimination.py            │
│                                                                             │
│   ═══════════════════════════════════════════════════════════════════════   │
│   These pillars are ORTHOGONAL: each provides information the others        │
│   cannot. The interaction produces emergent capabilities.                   │
│   ═══════════════════════════════════════════════════════════════════════   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## The Four-Layer HDC Encoding Hierarchy

The HDC system operates across multiple encoding layers that work together:

```
┌────────────────────────────────────────────────────────────────────────────┐
│                    HDC ENCODING HIERARCHY (OTP-Enhanced)                   │
├────────────────────────────────────────────────────────────────────────────┤
│                                                                            │
│   LAYER 4: FAMILY HOLOGRAM                   ┌─────────────────────────┐   │
│   Bundle all tasks of a family into a        │ src/reference/          │   │
│   single hologram. Empty banks become        │   family_holograms.py   │   │
│   routing signals via OTP principle.         └─────────────────────────┘   │
│                                                         │                  │
│                                                         ▼                  │
│   LAYER 3: LEXICON ENCODING                  ┌─────────────────────────┐   │
│   Bundle(Delta, Direct, PrimitiveStack)      │ src/lexicon/            │   │
│   Each TaskSignature = complete              │   task_lexicon.py       │   │
│   "reference hologram" for matching.         └─────────────────────────┘   │
│                                                         │                  │
│                                                         ▼                  │
│   LAYER 2: DELTA ENCODING                    ┌─────────────────────────┐   │
│   Δ = Encode(Output) - Encode(Input)         │ src/encoding/           │   │
│   Captures WHAT CHANGED, not what exists.    │   delta_encoder.py      │   │
│   Zero in bank = ORTHOGONAL to that family.  └─────────────────────────┘   │
│                                                         │                  │
│                                                         ▼                  │
│   LAYER 1: DIRECT ENCODING                    ┌─────────────────────────┐  │
│   Pixel → Motif → Shape → Grid features       │ src/encoding/           │  │
│   4 Scales × 5 Lenses = 20 partitions         │   multi_scale.py        │  │
│                                               └─────────────────────────┘  │
│                                                         │                  │
│                                                         ▼                  │
│   LAYER 0: GROUND SYMBOLS (Basement) ← NOT YET IMPLEMENTED                 │
│   Reference vectors for grounding: N_1..N_n (counts), S_point..S_L         │
│   (shapes), R_empty/R_full (references), A_horizontal..A_diagonal (axes)   │
│                                                                            │
└────────────────────────────────────────────────────────────────────────────┘
```

### How the Layers Work Together

```
TASK ARRIVES
     │
     ▼
┌────────────────────────────────────────────────────────────────────────────┐
│ LAYER 1: DIRECT ENCODE                                                     │
│ For each training pair:                                                    │
│   - Encode input at 4 scales (PIXEL, LOCAL, REGIONAL, GLOBAL)              │
│   - Through 5 lenses (COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL)         │
│   - Result: 20 partition encodings per grid                                │
└────────────────────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────────────────────┐
│ LAYER 2: DELTA ENCODE                                                      │
│ For each training pair:                                                    │
│   Δᵢ = Encode(outputᵢ) - Encode(inputᵢ)                                    │
│   Consensus = Bundle(Δ₁, Δ₂, ..., Δₙ)                                      │
│                                                                            │
│ KEY INSIGHT: Zero delta in a bank means transformation is ORTHOGONAL       │
│ to that bank's family. This is an INFORMATIONAL ZERO with HIGH signal.     │
└────────────────────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────────────────────┐
│ LAYER 4: OTP FAMILY ROUTING (before Layer 3!)                              │
│ Analyze per-bank activity:                                                 │
│   - Zero banks → ELIMINATE family (100% confidence)                        │
│   - Minority banks (< 1/8 load) → BOOST family (high SNR)                  │
│   - Majority banks → standard weighting                                    │
│                                                                            │
│ Typical result: 5.1 families eliminated = 58.5% search space reduction     │
└────────────────────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────────────────────┐
│ LAYER 3: LEXICON MATCH                                                     │
│ Query remaining families with:                                             │
│   Score = 0.7 × delta_similarity + 0.3 × appearance_similarity             │
│                                                                            │
│ Retrieve: TaskSignature with decomposition (primitive sequence)            │
│ Execute: On test input via RPN stack machine                               │
│ Validate: Against ALL training pairs                                       │
└────────────────────────────────────────────────────────────────────────────┘
```

### The Vector Field Navigation Metaphor

The HDC space is a navigable vector field with ternary signals:

```
TOPOLOGY (Codebook)          SIGNALS (Ternary)           WEIGHTS (Learning)
───────────────────          ─────────────────           ──────────────────
Hadamard signs               +1 = "this way"             Bank importance
create orthogonal            -1 = "opposite"             Transition priors
neighborhoods                 0 = "not relevant"         Censor suppressions

                    ↓                ↓                         ↓
                    └────────────────┼─────────────────────────┘
                                     │
                                     ▼
                    GRADIENT DESCENT on potential field
                    Low potential = arrows agree (compatible)
                    High potential = arrows disagree (incompatible)
```

---

## Codebase Architecture

### Clean Codebase Structure

The codebase has been cleaned up with 42 deprecated files moved to the `archive/` directory. The archive system includes:

- `src/archive_tool.py` - Automated archival tool
- `archive/MANIFEST.md` - Manifest tracking all archived files

Archived files are organized by category:
- DSL files (generators, executors, extractors)
- Transformation files (lexicon, binding, composition)
- Encoding files (grid, cache, HDC bridge)
- Learning files (tuners, sparse transitions)
- Inference files (pixel probing, parameter inference)
- Other utilities (merkle, state space, cascade)

### Key Files

#### Core Pipeline

| File | Purpose |
|------|---------|
| `src/orchestration/v6_integration.py` | Main pipeline with tiered component integration |
| `src/inference/barbie.py` | Barbie Method - smashes pairs against lexicon |
| `src/inference/brute_force.py` | 10-Phase Discovery Pipeline with Society of Mind |
| `src/transformation/primitive_executor.py` | Execution engine with macro system |

The core pipeline (`v6_integration.py`) imports and initializes all tiered components:

```python
# Tiered component imports (Lines 41-48)
from src.learning.censor_network import CensorNetwork
from src.learning.story_network import StoryNetwork
from src.learning.cross_scale_sequence import CrossScaleSequenceNetwork
from src.learning.agencies import SocietyOfMind
from src.constraints.physics import PhysicsValidator
from src.learning.primitive_stats import PrimitiveStatsRegistry

# Component initialization (Lines 156-178)
self.censor_network = CensorNetwork()
self.story_network = StoryNetwork()
self.physics_validator = PhysicsValidator()
self.primitive_stats = PrimitiveStatsRegistry()
self.society_of_mind = SocietyOfMind()

# Network binding
self.society_of_mind.set_networks(
    color_network=self.color_network,
    pixel_lifter=self.pixel_lifter,
    story_network=self.story_network,
    censor_network=self.censor_network,
    compass=self.compass
)
```

#### Perception & Encoding

| File | Purpose |
|------|---------|
| `src/transformation/perception_primitives.py` | Tier 0 perception primitives, PIR construction |
| `src/lexicon/task_lexicon.py` | TaskSignature storage, delta encoding |
| `src/encoding/delta_encoder.py` | Transformation delta computation |
| `src/basis.py` | 8192-dim HDC basis vectors |

#### OTP: Orthogonal Ternary Projection (v5.0 Enhanced)

| File | Purpose |
|------|---------|
| `src/otp/__init__.py` | Module exports |
| `src/otp/elimination.py` | EliminationTracker, bank-based search space pruning |
| `src/otp/profile.py` | OTPEncodingProfile, BankMetadata dataclasses |
| `src/otp/scale_lens.py` | Scale×Lens partition encoding (20 partitions × 64 dims) |

**New in v5.0: OTP Router and Theory Seeds**

| File | Purpose |
|------|---------|
| `src/reference/__init__.py` | Reference module exports |
| `src/reference/otp_router.py` | OTPRouter, RoutingResult, family routing with Monty Hall elimination |
| `src/reference/family_holograms.py` | FamilyHologram with OTP signatures |
| `src/reference/theory_seeds.py` | FAMILY_OTP_SEEDS for 8 families (cold-start priors) |

The OTP module implements "informational zeros" from OTP theory - when an encoding has zero activity in a bank, ALL primitives in that bank are eliminated from search. This achieves **58.5% average search space reduction** and improved new-task solve rate from 8% → 10%.

```python
from src.otp.elimination import EliminationTracker
from src.reference.otp_router import get_otp_router, RoutingResult

# Low-level elimination
tracker = EliminationTracker()
tracker.observe_encoding(delta.unified_delta)  # Bank-based elimination
tracker.observe_detected(detected_primitives)  # Antonym elimination
print(tracker.summary())  # "Eliminated: 18/30 (60% reduction)"

# High-level OTP routing (v5.0)
router = get_otp_router()
result: RoutingResult = router.route(delta.unified_delta)
print(f"Top family: {result.top_family}")
print(f"Eliminated: {result.eliminated_families}")
print(f"Boosted: {result.boosted_families}")
print(f"Concentration boost: {result.concentration_boost:.3f}")
```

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

#### Physics & Constraints

| File | Purpose |
|------|---------|
| `src/constraints/physics.py` | Soft physics constraints (cohesion, persistence, etc.) |

#### Ontology Expansion

| File | Purpose |
|------|---------|
| `src/transformation/learned_primitives.py` | Discovered primitive implementations |
| `src/lexicon/hub_spoke_lexicon.py` | Hub-Spoke storage with **automatic promotion** |
| `data/learned_primitives.json` | Learned primitive metadata |
| `data/learned_primitives_metadata.json` | Verification history |

#### Routing & Matching

| File | Purpose |
|------|---------|
| `src/lexicon/task_lexicon.py` | TaskSignature storage + **FuzzyPartitionRouter** |
| `src/encoding/lenses.py` | Multi-lens encoding with **discrimination-weighted bundle** |
| `src/encoding/scale_context.py` | Scale×Lens context with partition weights |

#### Audit & Verification

| File | Purpose |
|------|---------|
| `src/audit_tool.py` | Codebase hygiene and integrity verification |
| `src/reporting/audit.py` | Comprehensive event logging with 60+ event types |
| `src/reporting/generator.py` | Markdown/JSON report generation |
| `src/reporting/verify_system.py` | System verification utilities |
| `logs/audit/` | JSONL audit logs and session summaries |

The audit system (`src/audit_tool.py`) provides:
- Codebase hygiene checking
- Import graph analysis for unused file detection
- HDC integrity verification
- Entry point reachability analysis

#### Scripts

| Script | Purpose |
|--------|---------|
| `scripts/populate_lexicon_with_deltas.py` | STATE 0 → STATE 1 |
| `scripts/save_learned_to_networks.py` | STATE 1 → STATE 2 |
| `scripts/run_v6_full_eval.py` | Evaluate current state |
| `auto_improve.py` | Recursive learning (STATE 2 → STATE 3) |
| `run_discovery.py --mode naive` | Self-bootstrap (STATE 0 → STATE 3) |
| `check_primitives.py` | Verify primitive loading and execution |
| `reproduction_verification.py` | Verify solution reproducibility |
| `test_simple_tasks.py` | Test pipeline on simple tasks |
| `select_simple_tasks.py` | Select and filter simple tasks |
| `debug_repair.py` | Debug repair mechanism |
| `audit_transformation_consistency.py` | Audit transformation behavior |
| `scripts/test_otp_integration.py` | OTP integration tests |
| `scripts/eval_detection_otp.py` | Detection evaluation with OTP |
| `scripts/test_bucket_detection.py` | ARC-2 bucket detection tests |

---

## Two Paths to Intelligence

### Path A: RE-ARC Bootstrap (Recommended)

Seed with human-verified decompositions, then grow from there.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         RE-ARC BOOTSTRAP PATH                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STEP 1: SEED LEXICON                                                      │
│   $ python3 scripts/populate_lexicon_with_deltas.py                         │
│   • Loads 400 RE-ARC decompositions                                         │
│   • Computes transformation deltas for each                                 │
│   • Stores TaskSignatures with delta vectors                                │
│                                                                             │
│   STEP 2: TEACH NETWORKS                                                    │
│   $ python3 scripts/save_learned_to_networks.py                             │
│   • Observes all decomposition sequences                                    │
│   • Builds transition probabilities                                         │
│   • Populates K-Line patterns                                               │
│   • Initializes story statistics                                            │
│                                                                             │
│   STEP 3: EVALUATE                                                          │
│   $ python3 scripts/run_v6_full_eval.py                                     │
│   • Tests on RE-ARC (or ARC-2)                                              │
│   • Crystallizes successes back to networks                                 │
│   • Learns censors from failures                                            │
│                                                                             │
│   STEP 4: RECURSIVE IMPROVEMENT (optional)                                  │
│   $ python3 auto_improve.py --tasks arc2                                    │
│   • Discovers new primitives                                                │
│   • Expands ontology                                                        │
│   • System becomes smarter                                                  │
│                                                                             │
│   ADVANTAGES                                                                │
│   • Fast convergence (~54% accuracy immediately)                            │
│   • Human-verified starting point                                           │
│   • Lower variance in results                                               │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Path B: Naive Bootstrap (Tabula Rasa)

Start with nothing but primitives. Discover everything.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         NAIVE BOOTSTRAP PATH                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STEP 1: ENSURE GROUND ZERO                                                │
│   $ rm data/*.json                                                          │
│   • Empty lexicon                                                           │
│   • Empty networks                                                          │
│   • Only primitives remain                                                  │
│                                                                             │
│   STEP 2: RUN DISCOVERY                                                     │
│   $ python3 run_discovery.py --mode naive --max-tasks 400                   │
│   • Tasks processed in complexity order                                     │
│   • Pure HDC similarity guides search                                       │
│   • Each success teaches networks                                           │
│   • Each failure teaches censors                                            │
│   • Priors emerge from practice                                             │
│                                                                             │
│   WHAT HAPPENS                                                              │
│   Epoch 0:   ~7% success (single-primitive tasks)                           │
│   Epoch 10:  ~30% success (priors forming, censors activating)              │
│   Epoch 50:  ~50% success (rich knowledge, stories learned)                 │
│   Epoch 100: ~54%+ success (mature system)                                  │
│                                                                             │
│   ADVANTAGES                                                                │
│   • True zero-shot demonstration                                            │
│   • Proves self-bootstrapping capability                                    │
│   • Research into emergence                                                 │
│                                                                             │
│   DISADVANTAGES                                                             │
│   • Slow initial progress                                                   │
│   • Higher variance                                                         │
│   • Requires patience                                                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## The Tiered Primitive System

Primitives are organized into four tiers based on their function:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TIERED PRIMITIVE SYSTEM                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   TIER 0: PERCEPTION (Read-Only Analysis)                                   │
│   ─────────────────────────────────────────                                 │
│   • DETECT_OBJECTS      - Segment grid into connected components            │
│   • DETECT_CONTAINMENT  - Find nested region relationships                  │
│   • DETECT_SYMMETRY     - Identify symmetry type, axis, confidence          │
│   • DETECT_NOISE        - Find isolated, non-structural pixels              │
│   • DETECT_PERIODICITY  - Find repeating tile patterns                      │
│   • DETECT_CORRESPONDENCE - Match objects across grids                      │
│                                                                             │
│   Output: Perceptual Interpretation Record (PIR)                            │
│   Runs: FIRST, before any transformation                                    │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   TIER 1: ATOMIC (Single Discrete Transformation)                           │
│   ────────────────────────────────────────────────                          │
│   • HMIRROR, VMIRROR, DMIRROR  - Mirror operations                          │
│   • ROT90, ROT180, ROT270      - Rotation operations                        │
│   • UPSCALE, DOWNSCALE         - Scale operations                           │
│   • FILL, RECOLOR, SWAP        - Color operations                           │
│   • TRANSLATE, MOVE            - Position operations                        │
│   • ... (283 total built-in)                                                │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   TIER 2: COMPOUND (Frequently-Occurring Sequences)                         │
│   ──────────────────────────────────────────────────                        │
│   • FILL_INTERIOR     → [DETECT_CONTAINMENT, IDENTIFY_INNER, FILL]          │
│   • COMPLETE_SYMMETRY → [DETECT_SYMMETRY, IDENTIFY_MISSING, MIRROR, OVERLAY]│
│   • DENOISE           → [DETECT_NOISE, DELETE_NOISE, FILL_BACKGROUND]       │
│   • HMIRROR_ROT90     → [HMIRROR, ROT90] (promoted from spoke)              │
│                                                                             │
│   Note: Compound primitives are registered as MACROS in the executor        │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   TIER 3: NARRATIVE (Story-Level Patterns)                                  │
│   ─────────────────────────────────────────                                 │
│   • "containment_fill"      - Fill interior of contained regions            │
│   • "symmetry_completion"   - Complete partial symmetry                     │
│   • "noise_removal"         - Remove noise to reveal pattern                │
│   • "pattern_propagation"   - Tile pattern across grid                      │
│   • "object_transform"      - Apply transformation to detected objects      │
│   • "boundary_trace"        - Trace or modify object boundaries             │
│                                                                             │
│   Note: Stories map to Tier 2 compounds or Tier 1 atomics via bindings      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Tier Expansion

```python
from src.transformation.primitive_tiers import build_tier_registry

registry = build_tier_registry()

# Get tier of a primitive
tier = registry.get_tier("FILL_INTERIOR")  # Returns PrimitiveTier.COMPOUND

# Expand to atomic sequence
atomics = registry.expand_to_atomic("FILL_INTERIOR", pir=pir)
# Returns: ["DETECT_CONTAINMENT", "IDENTIFY_INNER", "FILL"]

# Expand a story to concrete primitives
atomics = registry.expand_to_atomic("symmetry_completion", pir=pir)
# Returns: ["DETECT_SYMMETRY", "IDENTIFY_MISSING", "HMIRROR", "OVERLAY"]
```

### Test Coverage

The tiered system is validated by comprehensive test suites:

- `tests/test_tiered_system.py` (229 lines) - Tests the 4-tier primitive architecture
- `tests/test_primitive_scopes.py` (194 lines) - Tests Scale×Lens partition primitives

```bash
# Run tier system tests
python3 -m pytest tests/test_tiered_system.py -v

# Run primitive scope tests
python3 -m pytest tests/test_primitive_scopes.py -v
```

---

## The Primitive Executor

The primitive executor (`src/transformation/primitive_executor.py`) is the component that executes primitives on grids. It includes several key features:

### Macro System

The executor includes a **macro registry** for compound primitives:

```python
class PrimitiveExecutor:
    def __init__(self):
        self.macros: Dict[str, List[str]] = {}  # Registry for sequential macros
    
    def register_macro(self, name: str, program: List[str]):
        """Register a sequential macro."""
        self.macros[name] = program
```

Macros allow Tier 2 compound primitives to be registered and executed as a single unit. When the system discovers a frequently-successful sequence, it can be promoted to a macro.

### Grid Priority Primitives

38 primitives have **grid-priority** implementations that override the DSL versions. These are primitives where direct grid manipulation is more reliable:

```
Grid Priority Primitives (38 total):

Color:      REPLACE_COLOR, SWITCH_COLOR, MAP_COLOR, MOST_COMMON_COLOR, RECOLOR_BY_SIZE
Scaling:    UPSCALE, UPSCALE_BY_FACTOR, DOWNSCALE, CROP, TILE, REPEAT
Structure:  FILL, FILL_RECTANGLE, FILL_INTERIOR, FILL_HOLES, FILL_BOUNDARY
Movement:   TRANSLATE, MOVE_OBJECT, SHIFT, GRAVITY
Rotation:   ROT90, ROT180, ROT270, ROTATE_CW, ROTATE_CCW
Creation:   CREATE_GRID, COPY_REGION, EXTRACT_OBJECT, MASK
Extension:  EXTEND, EXTEND_PATTERN, CONTINUE_SEQUENCE
Conditional: IF_COLOR, IF_SIZE, IF_POSITION, FILTER_BY
```

### Simple Execute Interface

The `simple_execute()` method provides direct primitive invocation with automatic type handling:

```python
def simple_execute(self, primitive: str, grid, **kwargs) -> np.ndarray:
    """
    Direct primitive invocation with automatic type handling.
    
    - Handles numpy/tuple grid conversion automatically
    - Supports argument alias mapping (old_color ↔ from_color)
    - Returns numpy array
    """
```

### Using the Executor

```python
from src.transformation.primitive_executor import PrimitiveExecutor

executor = PrimitiveExecutor()

# Register a macro
executor.register_macro("HMIRROR_ROT90", ["HMIRROR", "ROT90"])

# Execute a primitive
result = executor.execute("HMIRROR", grid)

# Execute with simple interface (handles type conversions)
result = executor.simple_execute("REPLACE_COLOR", grid, old_color=1, new_color=2)

# Check if primitive is grid-priority
if "FILL" in executor.grid_priority_primitives:
    print("FILL uses direct grid implementation")
```

---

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

### Building the PIR

```python
from src.transformation.perception_primitives import build_pir

# Build PIR for a grid
pir = build_pir(grid)

# Access components
print(f"Objects: {len(pir.objects)}")
print(f"Containment: {len(pir.containment)}")
print(f"Symmetry: {pir.symmetry_type.value} ({pir.symmetry_confidence:.2f})")
print(f"Noise ratio: {pir.noise_ratio:.2f}")

# Use PIR to guide decisions
if pir.containment:
    print("Consider FILL_INTERIOR story")
if pir.symmetry_confidence > 0.6:
    print(f"Consider symmetry completion on {pir.symmetry_type.value} axis")
```

---

## The Solve Pipeline (Stage by Stage)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SOLVE PIPELINE (v5.0)                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   INPUT: Training pairs [(in₁,out₁), (in₂,out₂), ...] + Test input          │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 0: BUILD PIR                                                  │   │
│   │ Run perception primitives on test input                             │   │
│   │ Detect: objects, containment, symmetry, noise, periodicity          │   │
│   │                                                                     │   │
│   │ Key insight: Understand structure BEFORE attempting transformation  │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 1: STORY MATCHING                                             │   │
│   │ Query Story Network with PIR features                               │   │
│   │ If confidence > 0.7: Try story-guided search first                  │   │
│   │                                                                     │   │
│   │ Key insight: Narrative guidance constrains search top-down          │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 2: DELTA ENCODE                                               │   │
│   │ For each training pair: Δ = Encode(output) - Encode(input)          │   │
│   │ Compute at 4 Scales × 5 Lenses = 20 partitions (incl. RELATIONAL)   │   │
│   │ Find partition with MAX discrimination (most change)                │   │
│   │                                                                     │   │
│   │ Key insight: Match on TRANSFORMATION, not appearance                │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 3: AGENCY DELIBERATION                                        │   │
│   │ Perceptual Agency:     Analyze PIR, broadcast interpretation        │   │
│   │ Transformation Agency: Propose primitives based on interpretation   │   │
│   │ Meta Agency:           Apply story guidance, censor suppressions    │   │
│   │                                                                     │   │
│   │ Key insight: Multiple experts negotiate, not flat voting            │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 4: BARBIE MATCH                                               │   │
│   │ Query: transformation_delta_vector from training pairs              │   │
│   │ Score: 70% delta similarity + 30% appearance similarity             │   │
│   │ Apply: Censor suppressions to candidate scores                      │   │
│   │ Return: Top-K matches with their decompositions                     │   │
│   │                                                                     │   │
│   │ Key insight: Delta similarity finds structurally similar transforms │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 5: EXECUTE & VALIDATE                                         │   │
│   │ For each candidate: execute decomposition on test input             │   │
│   │ Verify: does result match expected output on ALL training pairs?    │   │
│   │ Check: physics constraints (cohesion, persistence, etc.)            │   │
│   │                                                                     │   │
│   │ Execution: RPN stack machine, deterministic, traceable              │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                    ┌─────────┴─────────┐                                    │
│                    │                   │                                    │
│               SUCCESS              FAILURE                                  │
│                    │                   │                                    │
│                    ▼                   ▼                                    │
│   ┌────────────────────────┐   ┌────────────────────────────────────────┐   │
│   │ STAGE 6a: CRYSTALLIZE  │   │ STAGE 6b: REPAIR                       │   │
│   │ Update all networks    │   │ Run 10-Phase Discovery Pipeline        │   │
│   │ (including Story,      │   │ Try cheap fixes first, expensive last  │   │
│   │  Censor, CrossScale,   │   │ Use FixRegistry for predictive fixes   │   │
│   │  PrimitiveStats)       │   │ Use SelectorLearner for scoped fixes   │   │
│   │ System gets smarter    │   │ If success → crystallize               │   │
│   └────────────────────────┘   │ If failure → teach censors             │   │
│                                └────────────────────────────────────────┘   │
│                                                                             │
│   OUTPUT: Predicted grid for test input                                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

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

### Using OTP Elimination

```python
from src.otp.elimination import EliminationTracker, PRIMITIVE_TO_BANK
from src.reference.otp_router import get_otp_router, reset_otp_router

# Create tracker (auto-populates with all known primitives)
tracker = EliminationTracker()
print(f"Starting with {len(tracker.all_primitives)} primitives")

# 1. Bank-based elimination from encoding
eliminated = tracker.observe_encoding(delta.unified_delta)
print(f"Eliminated {eliminated} by zero banks")

# 2. Antonym elimination from detected primitives
detected = {"rot90": 0.95, "vmirror": 0.90}
antonym_eliminated = tracker.observe_detected(detected, threshold=0.85)
print(f"Eliminated {antonym_eliminated} by antonym detection")

# 3. Get search space reduction
print(tracker.summary())  # "Eliminated: 18/30 (60% reduction)"

# 4. Prune candidate list
candidates = ["rot90", "rot270", "hmirror", "fill", "upscale"]
remaining = tracker.prune_candidates(candidates)
# Returns: ["rot90", "fill", "upscale"] (rot270 and hmirror eliminated)
```

### Using the OTP Router (v5.0)

```python
from src.reference.otp_router import get_otp_router, reset_otp_router, RoutingResult

# Initialize router (singleton with thread safety)
reset_otp_router()  # Clear previous state
router = get_otp_router()
print(f"OTP Router: {len(router.families)} families")

# Route a task's delta encoding
result: RoutingResult = router.route(delta.unified_delta)

# RoutingResult contains:
print(f"Top family: {result.top_family}")                 # Best matching family
print(f"Family scores: {result.family_scores}")           # All family scores
print(f"Eliminated: {result.eliminated_families}")        # Families with zero banks
print(f"Boosted: {result.boosted_families}")              # Families with minority boost
print(f"Concentration boost: {result.concentration_boost:.3f}")  # Monty Hall effect

# Use routing result to boost primitive scores
for prim, base_score in candidate_scores:
    family = router.get_primitive_family(prim)
    if family in result.boosted_families:
        boosted_score = base_score * 1.3 * result.concentration_boost
        print(f"{prim}: {base_score:.3f} → {boosted_score:.3f} (boosted)")
```

### Scale×Lens Encoding (4×5 = 20 Partitions)

The OTP module provides Scale×Lens partition encoding for fine-grained transformation tagging:

```python
from src.otp.scale_lens import get_scale_lens_encoding, SCALES, LENSES

# 4 Scales × 5 Lenses = 20 partitions
print(f"Scales: {SCALES}")   # ['PIXEL', 'LOCAL', 'REGIONAL', 'GLOBAL']
print(f"Lenses: {LENSES}")   # ['COLOR', 'SHAPE', 'TOPOLOGY', 'GESTALT', 'RELATIONAL']

# Get encoding for a specific partition
encoding = get_scale_lens_encoding("GLOBAL", "GESTALT")
# Returns SparseVector with 64 non-zero dims in the partition's subspace
```

**The 4×5 Matrix:**

```
           │   COLOR      │   SHAPE      │  TOPOLOGY    │   GESTALT    │ RELATIONAL
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
PIXEL      │ replace      │ draw         │ filter       │              │ neighbor
(1×1)      │ switch       │              │              │              │ adjacency
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
LOCAL      │ fill         │ neighbors    │ connect      │ local_sym    │ local_graph
(3×3)      │              │              │ border       │              │ cluster
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
REGIONAL   │ paint        │ hull         │ objects      │ obj_sym      │ containment
(objects)  │ recolor      │ box          │ partition    │              │ hierarchy
───────────┼──────────────┼──────────────┼──────────────┼──────────────┼────────────
GLOBAL     │ palette      │ upscale      │ compose      │ rotate       │ spectral
(grid)     │ mostcolor    │ crop         │ merge        │ mirror       │ signature
```

The **RELATIONAL** lens (v5.0) uses spectral signatures (Laplacian eigenvalues) to capture how objects relate to each other—containment, adjacency, and topological structure.

---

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

### Using the Society of Mind

The Society of Mind is integrated into the inference pipeline (`brute_force.py`):

```python
from src.learning.agencies import SocietyOfMind
from src.inference.brute_force import BruteForceSolver

# Create and configure Society of Mind
society = SocietyOfMind()

# Connect external networks
society.set_networks(
    color_network=color_network,
    pixel_lifter=pixel_lifter,
    story_network=story_network,
    censor_network=censor_network,
    compass=compass
)

# Create solver with society integration
solver = BruteForceSolver(society=society)

# The solver uses shared networks from society
# solver.color_network = society.color_network
# solver.pixel_lifter = society.pixel_lifter

# Full deliberation
context = {'pir': pir, 'delta': delta, 'task': task}
recommendations = society.deliberate(context)

# Returns: [("FILL_INTERIOR", 0.85), ("HMIRROR", 0.62), ...]
for primitive, score in recommendations[:5]:
    print(f"  {primitive}: {score:.2f}")
```

---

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

### Using the Censor Network

```python
from src.learning.censor_network import CensorNetwork

censor = CensorNetwork()

# Query suppressions for candidates
context = {
    'candidates': ['FILL_INTERIOR', 'HMIRROR', 'UPSCALE'],
    'pir': pir,
    'last_primitive': 'DETECT_OBJECTS',
    'archetype': 'symmetry'
}
suppressions = censor.query(context)
# Returns: {'FILL_INTERIOR': 0.30, 'HMIRROR': 0.0, 'UPSCALE': 0.15}

# Apply to candidate scores
adjusted = censor.apply_suppression(
    candidates=[('FILL_INTERIOR', 0.8), ('HMIRROR', 0.7)],
    context=context
)
# Returns: [('HMIRROR', 0.7), ('FILL_INTERIOR', 0.56)]

# Learn from failure
censor.learn({
    'primitive': 'UPSCALE',
    'pir': pir,
    'last_primitive': 'HMIRROR',
    'archetype': 'color_mapping'
}, success=False)

# Get statistics
stats = censor.get_statistics()
print(f"Perceptual censors: {stats['perceptual_censors']}")
print(f"Sequential censors: {stats['sequential_censors']}")
print(f"Active censors: {stats['active_perceptual']}")
```

---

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

### Using the Story Network

```python
from src.learning.story_network import StoryNetwork

stories = StoryNetwork()

# Query for matching stories
context = {'pir': pir, 'delta': delta, 'task_id': task.id}
matches = stories.query(context)

for story_instance in matches:
    print(f"Story: {story_instance.template.name}")
    print(f"  Confidence: {story_instance.confidence:.2f}")
    print(f"  Hints: {story_instance.get_decomposition_hint()}")
    print(f"  Anti-patterns: {story_instance.template.anti_patterns}")

# Learn from success/failure
stories.learn({'story_name': 'containment_fill'}, success=True)

# Get anti-patterns for censor feeding
anti = stories.get_anti_patterns('containment_fill')
# Returns: ['FILL_EXTERIOR', 'DELETE_BOUNDARY']
```

---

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

### Using the Physics Validator

```python
from src.constraints.physics import PhysicsValidator

validator = PhysicsValidator()

# Validate a single transition
violations = validator.validate_transition(
    before=input_grid,
    after=output_grid,
    primitive="FILL_INTERIOR"
)

for v in violations:
    print(f"Violation: {v.constraint.value}")
    print(f"  Severity: {v.severity:.2f}")
    print(f"  Description: {v.description}")

# Get physics score (1.0 = perfect, 0.0 = severe violations)
physics_score = validator.compute_physics_score(violations)
print(f"Physics score: {physics_score:.2f}")

# Validate entire decomposition
score, all_violations = validator.validate_decomposition(
    input_grid=task.test_input,
    decomposition=['HMIRROR', 'FILL_INTERIOR'],
    executor=executor
)
print(f"Decomposition physics score: {score:.2f}")
```

---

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
└─────────────────────────────────────────────────────────────────────────────┘
```

### Network Files

| Network | Tier | Data File |
|---------|------|-----------|
| Censor Network | A | `data/censor_network.json` |
| Fix Registry | A | `data/fix_registry.json` |
| Sequence Network | B | `data/sequence_network.json` |
| Cross-Scale Network | B | `data/cross_scale_sequence.json` |
| Color Network | B | `data/color_network.json` |
| K-Lines | C | `data/klines.json` |
| Primitive Stats | C | `data/primitive_stats.json` |
| Story Network | D | `data/story_network.json` |
| Agency Weights | D | `data/agency_weights.json` |

### Primitive Stats Registry

The `PrimitiveStatsRegistry` (Tier C) tracks primitive success/failure statistics across Scale×Lens partitions:

```python
from src.learning.primitive_stats import PrimitiveStatsRegistry

stats = PrimitiveStatsRegistry()

# Record an observation
stats.observe('FILL_INTERIOR', partition='regional_color', success=True)

# Query statistics
fill_stats = stats.get_stats('FILL_INTERIOR')
print(f"Overall success rate: {fill_stats['success_rate']:.2f}")
print(f"By partition: {fill_stats['by_partition']}")

# Get best primitives for a partition
best = stats.get_best_primitives('regional_topology', top_k=5)
```

The primitive stats file (`data/primitive_stats.json`, 19.8 KB) includes:
- Per-primitive success/failure counts
- Partition-specific statistics (pixel_color, regional_color, regional_topology, etc.)
- Compound primitive tracking

---

## The 10-Phase Discovery Pipeline

When matching fails, repair is attempted in order of computational cost:

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                    10-PHASE DISCOVERY PIPELINE                               │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   PHASE │ NAME                  │ COST   │ CONDITION   │ WHAT IT DOES        │
│   ──────┼───────────────────────┼────────┼─────────────┼──────────────────── │
│   0     │ Registry Lookup       │ O(1)   │ Always      │ Check antibodies    │
│   1     │ Vector Analogy        │ O(K)   │ Always      │ HDC-rank primitives │
│   2     │ Color Mutations       │ O(C²)  │ Always      │ Try color swaps     │
│   3     │ Sibling Swaps         │ O(S)   │ Always      │ HMIRROR↔VMIRROR     │
│   4     │ Post-Processing       │ O(P)   │ Always      │ Append rotations    │
│   5     │ Speculative Spokes    │ O(L)   │ sim > 80%   │ Known Spoke lookup  │
│   6     │ Learned Color Repairs │ O(R)   │ sim > 80%   │ Color patterns      │
│   7     │ Temporal Probing      │ O(T)   │ sim > 90%   │ Insert at position  │
│   8     │ Substitution          │ O(N×P) │ Always      │ Replace primitives  │
│   9     │ Append/Prepend        │ O(P)   │ Always      │ Add at boundaries   │
│   10    │ Scale Operations      │ O(S)   │ Always      │ UPSCALE, TILE, etc  │
│                                                                              │
│   ════════════════════════════════════════════════════════════════════════   │
│   EARLY EXIT: Pipeline stops IMMEDIATELY when a working fix is found         │
│   CENSOR INTEGRATION: Failed attempts update censor network                  │
│   FIX REGISTRY: Successful fixes are recorded for future predictive use      │
│   SELECTOR LEARNER: Context-specific fixes are learned for scoped repair     │
│   ════════════════════════════════════════════════════════════════════════   │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Inference Components

The brute force solver (`src/inference/brute_force.py`) integrates with the Society of Mind and includes specialized learning components:

```python
class BruteForceSolver:
    def __init__(self, society: SocietyOfMind = None, ...):
        self.society = society
        
        # Share networks from society
        if society:
            self.color_network = society.color_network
            self.pixel_lifter = society.pixel_lifter
        
        # Learning components for repair
        self.fix_registry = FixRegistry()        # Predictive fixes
        self.selector_learner = SelectorLearner()  # Scoped fixes
```

**FixRegistry**: Stores error → fix mappings learned from successful repairs. When a particular error pattern is encountered, the registry can predict which fix is likely to work.

**SelectorLearner**: Learns scoped fixes that apply to specific contexts (conditioned on PIR features). Unlike global fixes, scoped fixes enable context-sensitive repair strategies.

---

## Teaching the System

The system learns through "teaching"—observing successful decompositions and failed attempts.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TEACHING METHODS                                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   METHOD 1: TEACH FROM RE-ARC (Batch)                                       │
│   ─────────────────────────────────────                                     │
│   Source: data/clean_decompositions.json (400 verified decompositions)      │
│   Command: python3 scripts/save_learned_to_networks.py                      │
│                                                                             │
│   What it does:                                                             │
│   • Iterates through all decompositions                                     │
│   • Observes each primitive sequence                                        │
│   • Updates Sequence Network transitions                                    │
│   • Populates K-Line patterns                                               │
│   • Records Scale×Lens statistics                                           │
│   • Initializes story success counts                                        │
│                                                                             │
│   METHOD 2: TEACH FROM EVALUATION (Incremental)                             │
│   ──────────────────────────────────────────────                            │
│   Source: Successes AND failures during run_v6_full_eval.py                 │
│   Automatic: Learning happens after each task                               │
│                                                                             │
│   On SUCCESS:                                                               │
│   • Update all tiered networks                                              │
│   • Story Network learns success                                            │
│   • Cross-Scale Network learns traversal                                    │
│   • Primitive Stats records success                                         │
│   • Censors weaken (self-correction)                                        │
│                                                                             │
│   On FAILURE:                                                               │
│   • Censor Network learns suppression                                       │
│   • Story Network learns failure                                            │
│   • Primitive Stats records failure                                         │
│                                                                             │
│   METHOD 3: TEACH VIA AUTO-IMPROVE (Recursive)                              │
│   ─────────────────────────────────────────────                             │
│   Source: auto_improve.py discoveries                                       │
│   Command: python3 auto_improve.py --tasks arc2 --max-tasks 100             │
│                                                                             │
│   What it does:                                                             │
│   • All of Method 2, plus:                                                  │
│   • Discovers and verifies new primitives                                   │
│   • Creates new story templates from patterns                               │
│   • Promotes Spokes → Patterns → Strategies                                 │
│   • Registers new macros in the executor                                    │
│   • Generalizes censors from repeated failures                              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Crystallization (Learning from Success)

When a task is solved, ALL networks are updated:

```python
def crystallize(task, result, pir, story):
    """Propagate learning to all networks."""
    
    experience = {
        'task_id': task.task_id,
        'decomposition': result.program,
        'pir': pir,
        'success': True,
        'story_name': story.template.name if story else None,
        'scale_sequence': extract_scale_sequence(result.program)
    }
    
    # Tier D: Orchestration
    story_network.learn(experience, success=True)
    
    # Tier C: Structural
    klines.reinforce(result.program)
    hub_registry.add_solution(task.task_id, result.program)
    primitive_stats.observe_successes(result.program, pir.scale, pir.lens)
    
    # Tier B: Sequential
    sequence_network.observe_successful_sequence(result.program)
    cross_scale_network.learn(experience, success=True)
    
    # Tier A: Reactive
    censor_network.learn(experience, success=True)  # Weaken censors
    fix_registry.maybe_record_fix(result)
```

---

## Debugging & Reset

### Check Current State

```bash
# What state am I in?
python3 -c "
import os
import json

def check_file(path, name):
    if os.path.exists(path):
        try:
            with open(path) as f:
                data = json.load(f)
            count = len(data) if isinstance(data, (list, dict)) else 'N/A'
            print(f'  ✓ {name}: {count} entries')
            return True
        except:
            print(f'  ✓ {name}: exists (non-JSON)')
            return True
    else:
        print(f'  ✗ {name}: missing')
        return False

print('LEXICON:')
has_lex = check_file('data/task_lexicon.json', 'TaskSignatures')

print('TIER A NETWORKS (Reactive):')
has_cen = check_file('data/censor_network.json', 'Censor Network')
has_fix = check_file('data/fix_registry.json', 'Fix Registry')

print('TIER B NETWORKS (Sequential):')
has_seq = check_file('data/sequence_network.json', 'Sequence Network')
has_css = check_file('data/cross_scale_sequence.json', 'Cross-Scale Network')

print('TIER C NETWORKS (Structural):')
has_kl = check_file('data/klines.json', 'K-Lines')
has_prim = check_file('data/primitive_stats.json', 'Primitive Stats')

print('TIER D NETWORKS (Orchestration):')
has_story = check_file('data/story_network.json', 'Story Network')
has_ag = check_file('data/agency_weights.json', 'Agency Weights')

print('ONTOLOGY EXPANSION:')
has_lp = check_file('data/learned_primitives.json', 'Learned Primitives')

print()
if not has_lex and not has_seq:
    print('STATE: 0 (Ground Zero)')
elif has_lex and not has_seq:
    print('STATE: 1 (Lexicon Seeded)')
elif has_lex and has_seq and not has_lp:
    print('STATE: 2 (Networks Taught)')
elif has_lex and has_seq and has_lp:
    print('STATE: 3 (Ontology Expanded)')
"
```

### Reset to Specific States

```bash
# RESET TO STATE 0 (Ground Zero)
rm -f data/task_lexicon.json
rm -f data/sequence_network.json
rm -f data/cross_scale_sequence.json
rm -f data/klines.json
rm -f data/fix_registry.json
rm -f data/censor_network.json
rm -f data/story_network.json
rm -f data/agency_weights.json
rm -f data/primitive_stats.json
rm -f data/learned_primitives.json
rm -f data/learned_primitives_metadata.json
echo "Reset to STATE 0 (Ground Zero)"

# RESET TO STATE 1 (Lexicon Seeded Only)
rm -f data/sequence_network.json
rm -f data/cross_scale_sequence.json
rm -f data/klines.json
rm -f data/fix_registry.json
rm -f data/censor_network.json
rm -f data/story_network.json
rm -f data/primitive_stats.json
rm -f data/learned_primitives.json
python3 scripts/populate_lexicon_with_deltas.py
echo "Reset to STATE 1 (Lexicon Seeded)"

# RESET TO STATE 2 (Networks Taught, No Learned Primitives)
rm -f data/learned_primitives.json
rm -f data/learned_primitives_metadata.json
python3 scripts/populate_lexicon_with_deltas.py
python3 scripts/save_learned_to_networks.py
echo "Reset to STATE 2 (Networks Taught)"
```

### Debug a Single Task

```bash
# With full logging
python3 -c "
import logging
logging.basicConfig(level=logging.DEBUG, format='%(name)s: %(message)s')

from src.orchestration.v6_integration import V6Pipeline
from src.utils.arc_loader import load_task
from src.transformation.perception_primitives import build_pir

task = load_task('data/arc-agi-2/data/training/YOUR_TASK_ID.json')

# Build PIR first
pir = build_pir(task.test_input)
print('PIR Analysis:')
print(f'  Objects: {len(pir.objects)}')
print(f'  Containment: {len(pir.containment)}')
print(f'  Symmetry: {pir.symmetry_type.value} ({pir.symmetry_confidence:.2f})')
print(f'  Noise ratio: {pir.noise_ratio:.2f}')
print()

pipeline = V6Pipeline()
result = pipeline.solve(task, timeout=60.0)

print('=' * 60)
print(f'Success: {result.success}')
print(f'Method: {result.method}')
print(f'Confidence: {result.confidence}')
if hasattr(result, 'physics_score'):
    print(f'Physics score: {result.physics_score}')
if hasattr(result, 'decomposition'):
    print(f'Decomposition: {result.decomposition}')
"
```

### Verify Primitives

```bash
# Check primitive loading and execution
python3 check_primitives.py

# Verify solution reproducibility
python3 reproduction_verification.py --task YOUR_TASK_ID

# Audit transformation consistency
python3 audit_transformation_consistency.py
```

### Run Audit Tool

```bash
# Run codebase audit
python3 -c "
from src.audit_tool import run_audit

# Run all checks
results = run_audit()

print('AUDIT RESULTS:')
print(f'  Hygiene check: {results[\"hygiene\"]}')
print(f'  Import graph: {results[\"imports\"]}')
print(f'  HDC integrity: {results[\"hdc\"]}')
print(f'  Entry points: {results[\"entry_points\"]}')
"
```

---

## Troubleshooting

| Symptom | Likely Cause | Solution |
|---------|--------------|----------|
| 0% success rate | Empty lexicon | Run `populate_lexicon_with_deltas.py` |
| Low transfer | Appearance matching | Verify 70/30 delta/appearance ratio |
| Very slow | BruteForce grinding | Check patience (default 2000) |
| Memory error | Large sparse matrices | Enable sparse storage mode |
| Import errors | PYTHONPATH not set | `export PYTHONPATH=/Users/rohanvinaik/ARC` |
| JSON decode error | Corrupted data file | Delete and regenerate |
| All tasks fail | Missing delta vectors | Repopulate lexicon with deltas |
| Stories not matching | Empty story network | Initialize with built-in stories |
| Censors too aggressive | Low activation threshold | Increase ACTIVATION_THRESHOLD |
| Physics violations | Unexpected transformations | Check physics validator costs |
| Primitive not found | Not in grid-priority or DSL | Check executor.register_macro() |
| Macro expansion fails | Malformed macro sequence | Verify macro registration |
| OTP over-elimination | Correct primitive eliminated | Check bank mapping in PRIMITIVE_TO_BANK |
| OTP no reduction | Encoding in all banks | Verify encoding has sparse bank activity |

---

## Quick Reference

### State Transitions

| From | To | Command |
|------|------|---------|
| 0 | 1 | `python3 scripts/populate_lexicon_with_deltas.py` |
| 1 | 2 | `python3 scripts/save_learned_to_networks.py` |
| 2 | 3 | `python3 auto_improve.py --tasks arc2` |
| Any | 0 | `rm data/*.json` |

### Key Metrics

| Metric | Command |
|--------|---------|
| Lexicon size | `python3 -c "import json; print(len(json.load(open('data/task_lexicon.json'))['signatures']))"` |
| Censor count | `python3 -c "from src.learning.censor_network import CensorNetwork; c=CensorNetwork(); print(c.get_statistics())"` |
| Story success rates | `python3 -c "from src.learning.story_network import StoryNetwork; s=StoryNetwork(); print({n: st.success_rate for n,st in s.stories.items()})"` |
| Primitive stats | `python3 -c "from src.learning.primitive_stats import PrimitiveStatsRegistry; p=PrimitiveStatsRegistry(); print(p.get_summary())"` |
| OTP reduction | `python3 -c "from src.otp.elimination import EliminationTracker, PRIMITIVE_TO_BANK; print(f'Primitives tracked: {len(PRIMITIVE_TO_BANK)}')"` |

### Verification Scripts

| Script | Purpose |
|--------|---------|
| `check_primitives.py` | Verify primitive loading and execution |
| `reproduction_verification.py` | Verify solution reproducibility |
| `test_simple_tasks.py` | Test pipeline on simple tasks |
| `audit_transformation_consistency.py` | Audit transformation behavior |
| `src/reporting/verify_system.py` | System verification utilities |
| `scripts/test_otp_integration.py` | OTP module and integration tests |
| `scripts/eval_detection_otp.py` | Synthetic task detection with OTP |
| `scripts/test_bucket_detection.py` | ARC-2 bucket detection with OTP |

---

## Architecture Summary

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    WHAT MAKES THIS SYSTEM WORK (v5.0)                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   THE FOUR PILLARS                                                          │
│   ════════════════                                                          │
│   1. HDC:        8192 dims, cosine similarity as semantic compass           │
│   2. LEXICON:    TaskSignatures with delta encodings                        │
│   3. MULTI-SCALE: 4×5 grid (PIXEL→GLOBAL × 5 lenses incl. RELATIONAL)       │
│   4. OTP:        8 banks, informational zeros, Monty Hall elimination       │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   1. PERCEPTUAL INTERPRETATION (PIR)                                        │
│      Understand structure BEFORE transforming                               │
│      Objects, containment, symmetry, noise, gestalt                         │
│                                                                             │
│   2. TIERED PRIMITIVES                                                      │
│      Perception → Atomic → Compound → Narrative                             │
│      Higher tiers expand to lower tiers                                     │
│      Compound primitives registered as MACROS in executor                   │
│                                                                             │
│   3. PRIMITIVE EXECUTOR                                                     │
│      38 grid-priority primitives override DSL                               │
│      Macro system for compound primitive registration                       │
│      Simple execute interface with automatic type handling                  │
│                                                                             │
│   4. AGENCY ARCHITECTURE                                                    │
│      Perceptual, Transformation, Meta agencies                              │
│      Hierarchical deliberation, not flat voting                             │
│      Society of Mind integration with shared networks                       │
│                                                                             │
│   5. NEGATIVE LEARNING (Censors)                                            │
│      Learn what NOT to do from failures                                     │
│      Perceptual, sequential, outcome censors                                │
│                                                                             │
│   6. NARRATIVE INTELLIGENCE (Stories)                                       │
│      Map perceptual patterns to transformation stories                      │
│      Top-down guidance constrains search                                    │
│                                                                             │
│   7. PHYSICS CONSTRAINTS                                                    │
│      Soft constraints: cohesion, persistence, contact                       │
│      Violations reduce score but don't prohibit                             │
│                                                                             │
│   8. DELTA ENCODING                                                         │
│      Match on WHAT CHANGED, not appearance                                  │
│      Δ = Encode(output) - Encode(input)                                     │
│                                                                             │
│   9. HIERARCHICAL LEXICON                                                   │
│      Archetype → Strategy → Hub → Spoke                                     │
│      O(log N) search, not O(N)                                              │
│                                                                             │
│   10. TIERED NETWORKS                                                       │
│       Reactive (O(1)) → Sequential → Structural → Orchestration             │
│       Each tier serves a specific computational role                        │
│       Primitive Stats Registry tracks partition-specific statistics         │
│                                                                             │
│   11. 10-PHASE REPAIR                                                       │
│       Cheap fixes first, expensive last                                     │
│       FixRegistry for predictive fixes                                      │
│       SelectorLearner for scoped, context-sensitive fixes                   │
│                                                                             │
│   12. OTP SEARCH PRUNING (v5.0 Enhanced)                                    │
│       Bank-based elimination (Monty Hall effect)                            │
│       Minority channel boost (SNR ∝ 1/√load)                                │
│       Theory seeds + Family holograms for routing                           │
│       58.5% search space reduction, 10% new-task solve rate                 │
│                                                                             │
│   13. NEVER FORGET                                                          │
│       Two-tiered decay with hard floor at 0.4                               │
│       Learned knowledge persists indefinitely                               │
│                                                                             │
│   14. CLEAN CODEBASE                                                        │
│       42 deprecated files archived                                          │
│       Audit tool for hygiene verification                                   │
│       Comprehensive test coverage                                           │
│                                                                             │
│   ════════════════════════════════════════════════════════════════════════  │
│   THE RESULT: A system that learns from both successes AND failures         │
│   with perceptual understanding, narrative guidance, and physics grounding  │
│   OTP routing eliminates 58% of search space BEFORE enumeration             │
│   ════════════════════════════════════════════════════════════════════════  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 2.0 | December 2025 | Initial comprehensive walkthrough |
| 2.1 | 2025-12-27 | Added: Fuzzy routing, weighted bundle, automatic spoke promotion, primitive stats registry, comprehensive audit logging |
| 3.0 | 2025-12-27 | Major upgrade: Tiered primitives, Agency architecture, Censor network, Story network, Physics constraints, Cross-scale sequence network, PIR |
| 3.1 | 2025-12-27 | Codebase cleanup: 42 deprecated files archived. Integrated: primitive executor with macro system and grid-priority primitives, Society of Mind integration in brute_force inference, FixRegistry and SelectorLearner for predictive/scoped fixes, audit tool for codebase hygiene, new test suites for tiered system and primitive scopes |
| 3.2 | 2025-12-27 | Major integration: RED ALERT cross-pair validation, Two-Tiered Decay in SequenceNetwork (0.4 hard floor), ComplexityModel for adaptive search depth, Physics constraints wired into primitive scoring, PIR-based structural pattern detection, Cross-pair object correspondence |
| 4.0 | 2025-12-29 | **OTP Integration**: New `src/otp/` module with EliminationTracker for bank-based search space pruning (55% average reduction). Antonym elimination (rot90↔rot270, hmirror↔vmirror). Scale×Lens partition encoding (20 partitions × 64 dims). OTP integrated into NaiveSynthesizer.apply_otp_elimination() and MCTSSynthesizer. Fixed line detectors (hline, vline, draw_line, outline) achieving 80% synthetic top-1, 84% top-3. Detector fixes for gestalt.py line continuation and outline scoring. |
| 5.0 | 2025-12-29 | **OTP Router & Theory Seeds**: New `src/reference/` module with OTPRouter, FamilyHologram, TheorySeed. Monty Hall effect for family elimination. Minority channel SNR boost (1.3×). Search space reduction improved from 55% → 58.5%. New task solve rate: 10% (up from 8%). Added Four Pillars concept. 4×5 Scale×Lens matrix with RELATIONAL lens. OTPEncodingProfile and BankMetadata dataclasses. Cold-start priors via FAMILY_OTP_SEEDS for 8 families. |

---

## The RED ALERT System

The most fundamental insight: if a transformation works on ALL training pairs, it is almost certainly THE solution.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    RED ALERT DETECTION SYSTEM                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PRINCIPLE                                                                 │
│   ─────────                                                                 │
│   Single-pair match:   Weak signal (could be coincidence)                   │
│   All-pair match:      RED ALERT (high confidence solution)                 │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   DETECTION LAYERS                                                          │
│                                                                             │
│   1. GEOMETRIC TRANSFORMS (Immediate Check)                                 │
│      rot90, rot180, rot270, hmirror, vmirror, transpose, identity           │
│      → Check if transform works on ALL pairs → EARLY EXIT if yes            │
│                                                                             │
│   2. PIR-BASED STRUCTURAL PATTERNS                                          │
│      • Symmetry creation (horizontal/vertical/point)                        │
│      • Object count changes (consistent +N or -N)                           │
│      • Noise removal patterns                                               │
│      • Containment relationship changes                                     │
│      → Boost primitives that match structural changes                       │
│                                                                             │
│   3. CROSS-PAIR OBJECT CORRESPONDENCE                                       │
│      • Match objects between input/output within each pair                  │
│      • Track consistent color mappings (e.g., 1→2 in all pairs)             │
│      • Detect consistent position shifts                                    │
│      • Identify consistent deletions                                        │
│      → 100% consistency = high-confidence transformation                    │
│                                                                             │
│   ─────────────────────────────────────────────────────────────────────     │
│                                                                             │
│   IMPLEMENTATION                                                            │
│   File: src/synthesis/naive_synthesizer.py                                  │
│   Methods:                                                                  │
│     - _get_cross_pair_red_alerts()     : Geometric + PIR analysis           │
│     - _get_pir_based_red_alerts()      : Structural pattern detection       │
│     - analyze_cross_pair_correspondence(): Object-level consistency         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### RED ALERT in Action

```python
from src.synthesis.naive_synthesizer import NaiveSynthesizer

# When synthesis runs:
# 1. Check geometric transforms on ALL pairs
exact_match, boosts = synthesizer._get_cross_pair_red_alerts(training_pairs)

if exact_match:
    # Found transformation that works on ALL pairs!
    # Example: "rot180 works on ALL 3 training pairs"
    return NaiveSynthesisResult(success=True, program=[(exact_match, {})])

# 2. If no exact match, use boosts to guide search
# Boosts come from:
#   - PIR symmetry analysis
#   - Object correspondence
#   - Color mapping detection
```

---

## The NaiveSynthesizer Pipeline

The NaiveSynthesizer is the core program synthesis engine:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    NAIVE SYNTHESIZER PIPELINE                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   INPUT: Training pairs + Test input                                        │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 1: RED ALERT CHECK                                             │   │
│   │ Check for exact transformation match on ALL pairs                   │   │
│   │ If found → IMMEDIATE SUCCESS (early exit)                           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 2: DELTA ENCODE                                                │   │
│   │ Compute consensus delta from all training pairs                     │   │
│   │ Build multi-scale representation                                    │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 2.5: COMPLEXITY MODEL (Adaptive Search Depth)                  │   │
│   │ Extract task profile → Predict solution length                      │   │
│   │ Adjust max_length based on confidence                               │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 3: PHYSICS CONSTRAINT INFERENCE                                │   │
│   │ Analyze PIR to infer which physics rules apply                      │   │
│   │ • Object count preserved → PERSISTENCE                              │   │
│   │ • Containment structures → CONTAINMENT                              │   │
│   │ • No large moves → CONTINUITY                                       │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 4: SCORE PRIMITIVES                                            │   │
│   │ Base: Partition weight × HDC similarity                             │   │
│   │ + RED ALERT boosts                                                  │   │
│   │ + Physics constraint adjustments                                    │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 4.5: OTP ROUTING (v5.0 Enhanced)                               │   │
│   │ OTPRouter.route() for family routing with theory seeds              │   │
│   │ Bank-based elimination (Monty Hall effect)                          │   │
│   │ Minority channel boost (SNR ∝ 1/√load)                              │   │
│   │ Average 58.5% search space reduction                                │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STEP 5: SEARCH WITH CROSS-PAIR VALIDATION                           │   │
│   │ For length = 1 to max_length:                                       │   │
│   │   Search for program                                                │   │
│   │   VALIDATE: Must work on ALL training pairs                         │   │
│   │   If validated → SUCCESS                                            │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   OUTPUT: NaiveSynthesisResult with program or failure                      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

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

### Decay Example

```python
from src.patterns.sequence_network import SequenceNetwork

sn = SequenceNetwork()
sn.observe_successful_sequence(['ROT90', 'FILL'])

# Initial: weight = 1.0

# After 10 epochs of decay:
for _ in range(10):
    sn.apply_decay()
# weight ≈ 0.8 (reached tier1 floor)

# After 200 epochs:
for _ in range(190):
    sn.apply_decay()
# weight ≈ 0.78 (slowly approaching tier2 floor)

# After 1000 epochs:
# weight ≥ 0.4 (NEVER goes below hard floor)
```

---

## ComplexityModel Integration

Predicts solution depth to optimize search:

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

---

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

---

*End of Walkthrough*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
