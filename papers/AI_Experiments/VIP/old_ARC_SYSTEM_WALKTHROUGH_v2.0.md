---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework]
---

# ARC Solver: System Walkthrough

A practical guide for running, understanding, debugging, and teaching the system.

**Version**: 2.1
**Date**: December 2025
**Last Updated**: 2025-12-27

---

## Document Purpose

This document serves as a **practical roadmap** for:
- Running the system in different modes
- Understanding the solve pipeline stage by stage
- Teaching the system (populating learning networks)
- Debugging and resetting to earlier states
- Observing how the system grows as an AI

For theoretical foundations, see `ARC_RECURSIVE_AGI_ARCHITECTURE_v8.0.md`.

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
│   → Use for: True tabula rasa experiments                                   │
│                                                                             │
│   STATE 1: LEXICON SEEDED                                                   │
│   ─────────────────────                                                     │
│   • Lexicon: Populated with RE-ARC signatures + decompositions              │
│   • Learning Networks: EMPTY or UNIFORM                                     │
│   • Primitives: 283 built-in                                                │
│   • Learned Primitives: NONE                                                │
│   → Use for: Testing matching without learning priors                       │
│                                                                             │
│   STATE 2: NETWORKS TAUGHT                                                  │
│   ────────────────────────                                                  │
│   • Lexicon: Populated                                                      │
│   • Learning Networks: Taught on RE-ARC transitions                         │
│   • Primitives: 283 built-in                                                │
│   • Learned Primitives: NONE                                                │
│   → Use for: Production evaluation                                          │
│                                                                             │
│   STATE 3: ONTOLOGY EXPANDED                                                │
│   ──────────────────────────                                                │
│   • Lexicon: Populated + new discoveries                                    │
│   • Learning Networks: Continuously updated                                 │
│   • Primitives: 283+ (includes learned primitives)                          │
│   • Learned Primitives: Growing from auto_improve.py                        │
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

## Key Files

### Core Pipeline

| File | Purpose |
|------|---------|
| `src/orchestration/v6_integration.py` | Main pipeline - routes, matches, executes |
| `src/inference/barbie.py` | Barbie Method - smashes pairs against lexicon |
| `src/inference/brute_force.py` | 10-Phase Discovery Pipeline |
| `src/integration/decomposition_executor.py` | RPN stack machine |

### Encoding & Matching

| File | Purpose |
|------|---------|
| `src/lexicon/task_lexicon.py` | TaskSignature storage, delta encoding |
| `src/encoding/delta_encoder.py` | Transformation delta computation |
| `src/basis.py` | 8192-dim HDC basis vectors |

### Learning Networks

| File | Purpose | Data File |
|------|---------|-----------|
| `src/patterns/scale_aware_sequence.py` | Transition probabilities | `data/sequence_network.json` |
| `src/patterns/klines.py` | Co-occurrence patterns | `data/klines.json` |
| `src/learning/dreaming.py` | Error→Fix antibodies | `data/fix_registry.json` |
| `src/patterns/society_of_mind.py` | Multi-agent voting | `data/society_weights.json` |
| `src/learning/primitive_stats.py` | Scale×Lens primitive stats | `data/primitive_stats.json` |
| `src/patterns/color_transition_network.py` | Color swap Hebbian weights | `data/color_network.json` |

### Ontology Expansion

| File | Purpose |
|------|---------|
| `src/transformation/learned_primitives.py` | Discovered primitive implementations |
| `src/lexicon/hub_spoke_lexicon.py` | Hub-Spoke storage with **automatic promotion** |
| `data/learned_primitives.json` | Learned primitive metadata |
| `data/learned_primitives_metadata.json` | Verification history |

### Routing & Matching

| File | Purpose |
|------|---------|
| `src/lexicon/task_lexicon.py` | TaskSignature storage + **FuzzyPartitionRouter** |
| `src/encoding/lenses.py` | Multi-lens encoding with **discrimination-weighted bundle** |
| `src/encoding/scale_context.py` | Scale×Lens context with partition weights |

### Audit & Reporting

| File | Purpose |
|------|---------|
| `src/reporting/audit.py` | Comprehensive event logging with 50+ event types |
| `src/reporting/generator.py` | Markdown/JSON report generation |
| `logs/audit/` | JSONL audit logs and session summaries |

### Scripts

| Script | Purpose |
|--------|---------|
| `scripts/populate_lexicon_with_deltas.py` | STATE 0 → STATE 1 |
| `scripts/save_learned_to_networks.py` | STATE 1 → STATE 2 |
| `scripts/run_v6_full_eval.py` | Evaluate current state |
| `auto_improve.py` | Recursive learning (STATE 2 → STATE 3) |
| `run_discovery.py --mode naive` | Self-bootstrap (STATE 0 → STATE 3) |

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
│                                                                             │
│   STEP 3: EVALUATE                                                          │
│   $ python3 scripts/run_v6_full_eval.py                                     │
│   • Tests on RE-ARC (or ARC-2)                                              │
│   • Crystallizes successes back to networks                                 │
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
│   • Priors emerge from practice                                             │
│                                                                             │
│   WHAT HAPPENS                                                              │
│   Epoch 0:   ~7% success (single-primitive tasks)                           │
│   Epoch 10:  ~30% success (priors forming)                                  │
│   Epoch 50:  ~50% success (rich knowledge)                                  │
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

### Decision Tree

```
                         START
                           │
                           ▼
              ┌────────────────────────┐
              │ Want to test true      │
              │ zero-shot capability?  │
              └────────────────────────┘
                    │           │
                   YES          NO
                    │           │
                    ▼           ▼
            ┌───────────┐  ┌───────────────────────┐
            │ Path B:   │  │ Want maximum accuracy │
            │ Naive     │  │ immediately?          │
            └───────────┘  └───────────────────────┘
                                  │           │
                                 YES          NO
                                  │           │
                                  ▼           ▼
                          ┌───────────┐  ┌────────────────────┐
                          │ Path A:   │  │ Custom: Seed with  │
                          │ RE-ARC    │  │ subset, test on    │
                          │ Bootstrap │  │ held-out           │
                          └───────────┘  └────────────────────┘
```

---

## The Solve Pipeline (Stage by Stage)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SOLVE PIPELINE                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   INPUT: Training pairs [(in₁,out₁), (in₂,out₂), ...] + Test input          │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 1: DELTA ENCODE                                               │   │
│   │ For each training pair: Δ = Encode(output) - Encode(input)          │   │
│   │ Compute at 4 Scales × 4 Lenses = 16 partitions                      │   │
│   │ Find partition with MAX discrimination (most change)                │   │
│   │                                                                     │   │
│   │ Key insight: Match on TRANSFORMATION, not appearance                │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 2: ROUTE                                                      │   │
│   │ Assign to Scale × Lens partition (0-15)                             │   │
│   │ Filter primitives to partition-appropriate subset                   │   │
│   │                                                                     │   │
│   │ Example: Color change at object level → REGIONAL/COLOR (partition 8)│   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 3: BARBIE MATCH                                               │   │
│   │ Query: transformation_delta_vector from training pairs              │   │
│   │ Score: 70% delta similarity + 30% appearance similarity             │   │
│   │ Return: Top-K matches with their decompositions                     │   │
│   │                                                                     │   │
│   │ Key insight: Delta similarity finds structurally similar transforms │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                              │
│                              ▼                                              │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ STAGE 4: EXECUTE                                                    │   │
│   │ For each candidate: execute decomposition on test input             │   │
│   │ Verify: does result match expected output on ALL training pairs?    │   │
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
│   │ STAGE 5a: CRYSTALLIZE  │   │ STAGE 5b: REPAIR                       │   │
│   │ Update all 5 networks  │   │ Run 10-Phase Discovery Pipeline        │   │
│   │ System gets smarter    │   │ Try cheap fixes first, expensive last  │   │
│   │                        │   │ If success → crystallize               │   │
│   │ (See crystallization)  │   │ (See 10-phase pipeline)                │   │
│   └────────────────────────┘   └────────────────────────────────────────┘   │
│                                                                             │
│   OUTPUT: Predicted grid for test input                                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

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
│   INSIGHT: Phase 0 (antibody lookup) often succeeds in O(1), skipping all    │
│   ════════════════════════════════════════════════════════════════════════   │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Phase Dependencies

```
Phases 0-4: Always run (cheap)
            │
            ├── If best_sim > 80%  → Also run Phases 5-6
            │
            └── If best_sim > 90%  → Also run Phase 7
            
Phases 8-10: Always run if earlier phases fail (expensive but exhaustive)
```

---

## The Five Learning Networks

Every success teaches all five networks simultaneously:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    THE FIVE LEARNING NETWORKS                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ 1. FIX REGISTRY (Antibodies)                                        │   │
│   │    Maps: error_signature → fix_operation                            │   │
│   │    Enables: O(1) lookup in Phase 0                                  │   │
│   │    Analogy: Immune system memory                                    │   │
│   │    File: data/fix_registry.json                                     │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ 2. SEQUENCE NETWORK (Transitions)                                   │   │
│   │    Maps: (current_primitive, context) → P(next_primitive)           │   │
│   │    Enables: Priority ordering in expensive search phases            │   │
│   │    Analogy: Language model for primitives                           │   │
│   │    File: data/sequence_network.json                                 │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ 3. K-LINES (Co-occurrence)                                          │   │
│   │    Maps: primitive_set → co-occurrence_pattern                      │   │
│   │    Enables: "Primitives that appear together"                       │   │
│   │    Analogy: Minsky's K-Line memory                                  │   │
│   │    File: data/klines.json                                           │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ 4. SOCIETY OF MIND (Multi-Agent)                                    │   │
│   │    Maps: task_features → agent_activations                          │   │
│   │    Enables: Multi-expert voting on decomposition components         │   │
│   │    Analogy: Committee of specialists                                │   │
│   │    File: data/society_weights.json                                  │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ 5. PRIMITIVE STATS REGISTRY (Scale×Lens Stats) [ENHANCED v2.1]      │   │
│   │    Maps: (primitive, scale, lens) → (successes, failures)           │   │
│   │    Enables: Partition-aware primitive ranking with Wilson score     │   │
│   │    NEW: Death candidate detection for underperforming primitives    │   │
│   │    NEW: Compound primitive tracking for promoted spokes             │   │
│   │    Analogy: Context-dependent word frequency with confidence        │   │
│   │    File: data/primitive_stats.json                                  │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │ 6. COLOR TRANSITION NETWORK (Hebbian Color Learning)                │   │
│   │    Maps: (pred_colors, target_colors) → swap_priorities             │   │
│   │    Enables: Smart color repair ordering                             │   │
│   │    Analogy: Pavlovian conditioning for color associations           │   │
│   │    File: data/color_network.json                                    │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│   ════════════════════════════════════════════════════════════════════════  │
│   THE COMPOUND EFFECT                                                       │
│   Each solved task improves ALL six networks                                │
│   Better priors → faster search → more solved → even better priors          │
│   ════════════════════════════════════════════════════════════════════════  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### Primitive Stats Registry Details (NEW in v2.1)

```python
from src.learning.primitive_stats import PrimitiveStatsRegistry
from src.encoding.scale_context import Scale, Lens

# Initialize registry
stats = PrimitiveStatsRegistry(data_path="data/primitive_stats.json")

# Record observations
stats.observe_success("HMIRROR", Scale.GLOBAL, Lens.GESTALT)
stats.observe_failure("UPSCALE", Scale.LOCAL, Lens.COLOR)

# Get partition-aware priority ordering
priorities = stats.get_priority_order(Scale.GLOBAL, Lens.GESTALT)
# Returns: [("HMIRROR", 0.92), ("VMIRROR", 0.88), ...]

# Find underperforming primitives
death_candidates = stats.get_death_candidates()
# Returns primitives with >50 uses but <10% success rate

# Register compound primitives (from spoke promotion)
stats.register_compound_primitive(
    name="HMIRROR_ROT90",
    sequence=["HMIRROR", "ROT90"],
    source="spoke_promotion"
)

# Get partition leaderboard
top_primitives = stats.get_partition_leaderboard(
    Scale.REGIONAL, Lens.SHAPE, top_k=10
)

# Save (auto-saves on destruction)
stats.save()
```

---

## Teaching the System

The system learns through "teaching"—observing successful decompositions and updating its networks.

### Teaching Methods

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
│                                                                             │
│   METHOD 2: TEACH FROM EVALUATION (Incremental)                             │
│   ──────────────────────────────────────────────                            │
│   Source: Successful solves during run_v6_full_eval.py                      │
│   Automatic: Crystallization happens after each success                     │
│                                                                             │
│   What it does:                                                             │
│   • After each successful solve, updates all 5 networks                     │
│   • Fix Registry learns error→fix mappings                                  │
│   • Society of Mind adjusts agent weights                                   │
│                                                                             │
│   METHOD 3: TEACH VIA AUTO-IMPROVE (Recursive)                              │
│   ─────────────────────────────────────────────                             │
│   Source: auto_improve.py discoveries                                       │
│   Command: python3 auto_improve.py --tasks arc2 --max-tasks 100             │
│                                                                             │
│   What it does:                                                             │
│   • All of Method 2, plus:                                                  │
│   • Discovers and verifies new primitives                                   │
│   • Expands ontology (vocabulary growth)                                    │
│   • Promotes Spokes → Patterns → Strategies                                 │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Teaching Commands

```bash
# Teach from RE-ARC decompositions (STATE 1 → STATE 2)
python3 scripts/save_learned_to_networks.py

# Manually teach a single network
python3 -c "
from src.patterns.scale_aware_sequence import ScaleAwareSequenceNetwork
import json

with open('data/clean_decompositions.json') as f:
    decomps = json.load(f)

network = ScaleAwareSequenceNetwork()
for task_id, decomp in decomps.items():
    network.observe_successful_sequence(decomp, context=None)

network.save('data/sequence_network.json')
print(f'Taught on {len(decomps)} decompositions')
"

# Teach from evaluation results
python3 -c "
import json
from src.patterns.scale_aware_sequence import ScaleAwareSequenceNetwork

with open('data/v6_full_eval_results.json') as f:
    results = json.load(f)
with open('data/clean_decompositions.json') as f:
    decomps = json.load(f)

network = ScaleAwareSequenceNetwork()
network.load('data/sequence_network.json')

for solved in results['solved']:
    if solved['task_id'] in decomps:
        network.observe_successful_sequence(decomps[solved['task_id']])

network.save('data/sequence_network.json')
print(f'Taught on {len(results[\"solved\"])} solved tasks')
"
```

---

## Ontology Expansion (Learning New Primitives)

The system can discover and integrate new primitives—this is the core of recursive self-improvement.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    ONTOLOGY EXPANSION                                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   WHEN IT HAPPENS                                                           │
│   • 10-Phase Pipeline exhausted without success                             │
│   • LLM (or other method) proposes candidate primitive                      │
│   • Candidate passes verification                                           │
│                                                                             │
│   THE PROCESS                                                               │
│                                                                             │
│   ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌───────────┐ │
│   │   PROPOSE    │───►│   VERIFY     │───►│  REGISTER    │───►│ INTEGRATE │ │
│   │              │    │              │    │              │    │           │ │
│   │ LLM suggests │    │ Test on all  │    │ Add to HDC   │    │ Available │ │
│   │ new primitive│    │ training     │    │ basis vectors│    │ for use   │ │
│   │              │    │ pairs        │    │              │    │           │ │
│   └──────────────┘    └──────────────┘    └──────────────┘    └───────────┘ │
│                              │                                              │
│                              │ FAIL                                         │
│                              ▼                                              │
│                       ┌──────────────┐                                      │
│                       │   DISCARD    │                                      │
│                       │ (no harm)    │                                      │
│                       └──────────────┘                                      │
│                                                                             │
│   KEY FILES                                                                 │
│   • src/transformation/learned_primitives.py  (implementations)             │
│   • data/learned_primitives.json              (registry)                    │
│   • data/learned_primitives_metadata.json     (verification history)        │
│                                                                             │
│   EXAMPLE: FILL_ENCLOSED                                                    │
│   Before: Tasks requiring enclosed-region filling → FAIL                    │
│   After:  New primitive available → SOLVABLE                                │
│   Bonus:  Can combine with existing primitives for novel solutions          │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Automatic Spoke Promotion (NEW in v2.1)

Spokes (contextual fixes) can now be **automatically promoted** to first-class primitives:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    AUTOMATIC SPOKE PROMOTION                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PROMOTION CRITERIA                                                        │
│   ──────────────────                                                        │
│   A spoke pattern is promoted when ALL conditions are met:                  │
│                                                                             │
│   1. GENERALIZATION: Pattern appears across ≥3 distinct hubs                │
│   2. RELIABILITY:    Average confidence ≥85%                                │
│   3. SIGNIFICANCE:   Total successes ≥10                                    │
│                                                                             │
│   EXAMPLE                                                                   │
│   ────────                                                                  │
│   Spoke pattern ("HMIRROR", "ROT90") appears in:                            │
│   • Hub A: 5 successes, 1 failure (83% confidence)                          │
│   • Hub B: 4 successes, 0 failures (100% confidence)                        │
│   • Hub C: 3 successes, 0 failures (100% confidence)                        │
│   • Hub D: 2 successes, 1 failure (67% confidence)                          │
│                                                                             │
│   Total: 14 successes, 4 hubs, 87% avg confidence → PROMOTED                │
│   New primitive: HMIRROR_ROT90                                              │
│                                                                             │
│   USAGE                                                                     │
│   ─────                                                                     │
│   from src.lexicon.hub_spoke_lexicon import HubAndSpokeLexicon              │
│                                                                             │
│   lexicon = HubAndSpokeLexicon()                                            │
│                                                                             │
│   # Check candidates                                                        │
│   candidates = lexicon.analyze_promotion_candidates()                       │
│   print(f"Found {len(candidates)} promotion candidates")                    │
│                                                                             │
│   # Run promotion cycle                                                     │
│   promoted = lexicon.run_promotion_cycle(                                   │
│       primitive_registry=stats_registry,                                    │
│       audit_logger=audit_logger,                                            │
│       max_promotions=5                                                      │
│   )                                                                         │
│   print(f"Promoted: {promoted}")                                            │
│                                                                             │
│   # Get statistics                                                          │
│   stats = lexicon.get_promotion_statistics()                                │
│   print(stats)                                                              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Viewing Learned Primitives

```bash
# List learned primitives
python3 -c "
import json
try:
    with open('data/learned_primitives.json') as f:
        data = json.load(f)
    print(f'Learned primitives: {len(data)}')
    for name in data:
        print(f'  • {name}')
except FileNotFoundError:
    print('No learned primitives yet')
"

# View implementation
cat src/transformation/learned_primitives.py
```

---

## Scale × Lens Routing

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SCALE × LENS MATRIX (16 Partitions)                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│              │   COLOR        │   SHAPE        │  TOPOLOGY      │ GESTALT   │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   PIXEL      │ 0: replace     │ 1: draw        │ 2: filter      │ 3:        │
│   (1×1)      │    switch      │                │                │           │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   LOCAL      │ 4: fill_small  │ 5: neighbors   │ 6: connect     │ 7: sym    │
│   (3×3)      │                │                │    border      │           │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   REGIONAL   │ 8: paint       │ 9: hull        │ 10: objects    │ 11: obj   │
│   (objects)  │    fill        │    box         │     partition  │     sym   │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   GLOBAL     │ 12: palette    │ 13: upscale    │ 14: compose    │ 15: rotate│
│   (grid)     │     mostcolor  │     crop       │     merge      │     mirror│
│                                                                             │
│   FORMULA: partition_id = scale_index × 4 + lens_index                      │
│   EXAMPLE: REGIONAL/COLOR = 2 × 4 + 0 = 8                                   │
│                                                                             │
│   ROUTING: Discrimination score = 1 - sim(input, output) per partition      │
│            Highest discrimination = primary routing target                  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Fuzzy Routing (NEW in v2.1)

Instead of hard-assigning tasks to a single partition, the system now uses **fuzzy routing**:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    FUZZY PARTITION ROUTING                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   WEIGHT DISTRIBUTION                                                       │
│   ─────────────────────                                                     │
│   Primary partition:       50% weight                                       │
│   Adjacent partitions:     15% each (same scale OR same lens)               │
│   Other partitions:        2% each (minimal exploration)                    │
│                                                                             │
│   EXAMPLE: Task routes to REGIONAL/SHAPE (partition 9)                      │
│                                                                             │
│   Partition 9 (REGIONAL/SHAPE):     0.50  ← Primary                         │
│   Partition 8 (REGIONAL/COLOR):     0.15  ← Same scale                      │
│   Partition 10 (REGIONAL/TOPOLOGY): 0.15  ← Same scale                      │
│   Partition 5 (LOCAL/SHAPE):        0.15  ← Same lens                       │
│   Partition 13 (GLOBAL/SHAPE):      0.15  ← Same lens                       │
│   Others:                           0.02 each                               │
│                                                                             │
│   BENEFITS                                                                  │
│   ────────                                                                  │
│   • Handles edge cases where primary partition is wrong                     │
│   • Retrieves candidates from multiple partitions proportionally            │
│   • Combined scoring: 60% delta similarity + 40% appearance                 │
│                                                                             │
│   USAGE                                                                     │
│   from src.lexicon.task_lexicon import FuzzyPartitionRouter                 │
│   router = FuzzyPartitionRouter(lexicon)                                    │
│   results = router.fuzzy_lookup(training_pairs, top_k=10)                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Discrimination-Weighted Bundle (NEW in v2.1)

When combining lens encodings, the system now uses **discrimination-based weighting**:

```python
# Lenses with higher discrimination scores get more influence
# Flat lenses (score ~0): weight ~1.0 (baseline)
# Discriminative lenses (score 0.2-0.5): weight 1.2-1.5 (boosted)

from src.vectors import weighted_bundle

# Example: COLOR lens is discriminative, TOPOLOGY is flat
vectors_and_weights = [
    (color_vec, 1.4),      # High discrimination → boosted
    (shape_vec, 1.2),      # Medium discrimination
    (topology_vec, 1.0),   # Flat → baseline
    (gestalt_vec, 1.1),    # Low discrimination
]

unified = weighted_bundle(vectors_and_weights, normalize=True)
```

---

## System Growth Over Time

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SYSTEM GROWTH (The AI Learning Curve)                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   Success                                                                   │
│   Rate                                                                      │
│   60% │                                              ●●●●●●●●●●●●●●●●●●●●●  │
│       │                                          ●●●●                       │
│   50% │                                      ●●●●                           │
│       │                                   ●●●                               │
│   40% │                               ●●●                                   │
│       │                           ●●●                                       │
│   30% │                       ●●●                                           │
│       │                   ●●●                                               │
│   20% │               ●●●                                                   │
│       │           ●●●                                                       │
│   10% │       ●●●                                                           │
│       │   ●●●                                                               │
│    0% │●●                                                                   │
│       └─────────────────────────────────────────────────────────────────►   │
│         0    10   20   30   40   50   60   70   80   90  100  ...  Epochs   │
│                                                                             │
│   EPOCH 0:   ~7%  - Only single-primitive tasks (by chance)                 │
│   EPOCH 10:  ~30% - Sparse priors forming                                   │
│   EPOCH 50:  ~50% - Rich knowledge, composite solutions                     │
│   EPOCH 100: ~54% - Mature system, dense priors                             │
│   EPOCH N:   ??? - Continues improving with new primitives                  │
│                                                                             │
│   KEY INSIGHT: This is a LEARNING curve, not a training curve               │
│                The system genuinely gets smarter with experience            │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Memory: Two-Tiered Decay

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TWO-TIERED MEMORY (Never Forget)                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   Weight                                                                    │
│   1.0 │■■■■                                                                 │
│   0.9 │    ■■■■                                                             │
│   0.8 │        ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■  ← Tier 1 floor           │
│   0.7 │                                        ■■■■■■■■                     │
│   0.6 │                                                ■■■■■■■■             │
│   0.5 │                                                        ■■■■         │
│   0.4 │════════════════════════════════════════════════════════════  FLOOR  │
│       └────────────────────────────────────────────────────────────►        │
│         0    10    20    30    40    50    60    70    80    90   100       │
│                                 Epochs                                      │
│                                                                             │
│   TIER 1 (epochs 0-10):  Fast adaptation                                    │
│                          Decay: 3% per epoch                                │
│                          Floor: 0.8                                         │
│                                                                             │
│   TIER 2 (epochs 10+):   Slow crystallization                               │
│                          Decay: 0.1% per 10 epochs                          │
│                          Floor: 0.4 (HARD)                                  │
│                                                                             │
│   GUARANTEE: Learned patterns NEVER drop below 40% weight                   │
│              Knowledge persists indefinitely                                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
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

print('LEARNING NETWORKS:')
has_seq = check_file('data/sequence_network.json', 'Sequence Network')
has_kl = check_file('data/klines.json', 'K-Lines')
has_fix = check_file('data/fix_registry.json', 'Fix Registry')
has_soc = check_file('data/society_weights.json', 'Society of Mind')
has_prim = check_file('data/primitive_registry.json', 'Primitive Registry')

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
rm -f data/klines.json
rm -f data/fix_registry.json
rm -f data/society_weights.json
rm -f data/primitive_registry.json
rm -f data/learned_primitives.json
rm -f data/learned_primitives_metadata.json
echo "Reset to STATE 0 (Ground Zero)"

# RESET TO STATE 1 (Lexicon Seeded Only)
rm -f data/sequence_network.json
rm -f data/klines.json
rm -f data/fix_registry.json
rm -f data/society_weights.json
rm -f data/primitive_registry.json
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

### Create Backup Before Reset

```bash
# Create timestamped backup
BACKUP_DIR="data/backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
cp data/*.json "$BACKUP_DIR/" 2>/dev/null
echo "Backed up to $BACKUP_DIR"
```

### Debug a Single Task

```bash
# With full logging
python3 -c "
import logging
logging.basicConfig(level=logging.DEBUG, format='%(name)s: %(message)s')

from src.orchestration.v6_integration import V6Pipeline
from src.utils.arc_loader import load_task

task = load_task('data/arc-agi-2/data/training/YOUR_TASK_ID.json')
pipeline = V6Pipeline()
result = pipeline.solve(task, timeout=60.0)

print()
print('=' * 60)
print(f'Success: {result.success}')
print(f'Method: {result.method}')
print(f'Confidence: {result.confidence}')
if hasattr(result, 'decomposition'):
    print(f'Decomposition: {result.decomposition}')
"
```

### Trace Execution

```bash
# Trace a specific decomposition
python3 -c "
from src.integration.decomposition_executor import get_decomposition_executor
from src.utils.arc_loader import load_task
import numpy as np

task = load_task('data/arc-agi-2/data/training/YOUR_TASK_ID.json')
executor = get_decomposition_executor()

decomp = ['HMIRROR']  # Replace with actual decomposition
test_input = task.training_pairs[0][0]

print('Input:')
print(np.array(test_input))
print()

result = executor.execute(decomp, test_input, trace=True)

print('Output:')
print(result)
"
```

---

## Audit Logging & Reporting (NEW in v2.1)

The system now includes comprehensive audit logging for monitoring, debugging, and analysis.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    AUDIT LOGGING SYSTEM                                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   EVENT CATEGORIES (50+ Event Types)                                        │
│   ───────────────────────────────────                                       │
│                                                                             │
│   Pipeline Phases         Learning Networks        Ontology Evolution       │
│   ───────────────         ─────────────────        ──────────────────       │
│   PHASE_0_REGISTRY        KLINE_RETRIEVAL          PRIMITIVE_BIRTH          │
│   PHASE_1_ANALOGY         KLINE_REINFORCED         PRIMITIVE_DEATH          │
│   PHASE_2_COLOR_MUTATION  SEQUENCE_NETWORK_QUERY   SPOKE_PROMOTED           │
│   PHASE_3_SIBLING_SWAP    SEQUENCE_NETWORK_UPDATE  SPOKE_LEARNED            │
│   PHASE_4_POST_PROCESS    COLOR_NETWORK_PRIORITY                            │
│   PHASE_5_SPOKE_RETRIEVAL SOCIETY_COORDINATION                              │
│   PHASE_6_COLOR_REPAIR    VECTOR_ANALOGY_PREDICTION                         │
│   PHASE_7_TEMPORAL_PROBE                                                    │
│   PHASE_8_SUBSTITUTION    Cybernetic Repair        Task Lifecycle           │
│   PHASE_9_APPEND_PREPEND  ─────────────────        ──────────────           │
│   PHASE_10_SCALE_OPS      CYBERNETIC_REPAIR_START  TASK_START               │
│                           CYBERNETIC_REPAIR_SUCCESS TASK_SOLVED             │
│   Scale-Aware             MASKED_APPLICATION       TASK_FAILED              │
│   ───────────             SPECULATIVE_LIFTING      TASK_TIMEOUT             │
│   SCALE_CONTEXT_CREATED   TEMPORAL_INJECTION       SOLUTION_CRYSTALLIZED    │
│   FUZZY_ROUTING_DECISION  SPATIAL_DIAGNOSIS                                 │
│   PARTITION_WEIGHTS_COMPUTED                                                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Using the Audit Logger

```python
from src.reporting.audit import AuditLogger, AuditEvent, get_audit_logger

# Option 1: Use global singleton
audit = get_audit_logger()

# Option 2: Create custom logger
audit = AuditLogger(log_dir=Path("logs/my_experiment"))

# Log task lifecycle
audit.start_task("task_123")
audit.log_phase_start(0, "task_123")  # Phase 0: Registry Lookup
audit.log_phase_success(0, ["HMIRROR"], similarity=1.0)
audit.end_task("task_123", success=True, method="direct", solution=["HMIRROR"])

# Log learning events
audit.log_spoke_learned(
    hub_id="mirror_tasks",
    spoke_pattern=["HMIRROR", "VMIRROR"],
    confidence=0.95
)

audit.log_crystallization(
    task_id="task_123",
    solution=["HMIRROR"],
    networks_updated=["sequence", "klines", "society"]
)

# Log scale context
audit.log_scale_context(
    scale="GLOBAL",
    lens="GESTALT",
    partition_id=15,
    confidence=0.88
)

# Get session summary
summary = audit.get_session_summary()
print(f"Solved: {summary['stats']['tasks_solved']}/{summary['stats']['tasks_attempted']}")

# End session (writes summary file)
audit.end_session()
```

### Generating Reports

```bash
# Generate Markdown report from latest log
python3 -m src.reporting.generator --log-dir logs/audit --output report.md

# Generate JSON summary
python3 -m src.reporting.generator --log-dir logs/audit --format json --output summary.json

# Specify a particular log file
python3 -m src.reporting.generator --log-file logs/audit/audit_20251227_143022.jsonl
```

### Report Contents

The generated Markdown report includes:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    REPORT SECTIONS                                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   1. EXECUTIVE SUMMARY                                                      │
│      • Tasks attempted/solved/failed                                        │
│      • Solve rate percentage                                                │
│      • Spokes learned, primitives born                                      │
│                                                                             │
│   2. PHASE SUCCESS DISTRIBUTION                                             │
│      • Bar chart showing which phases found solutions                       │
│      • Helps identify which phases are most effective                       │
│                                                                             │
│   3. SCALE×LENS PARTITION USAGE                                             │
│      • 4×4 matrix showing partition hit counts                              │
│      • Reveals routing patterns                                             │
│                                                                             │
│   4. ARCHITECTURAL THEORY COVERAGE                                          │
│      • List of theory sections exercised                                    │
│      • Maps implementation to documentation                                 │
│                                                                             │
│   5. EVENT TYPE DISTRIBUTION                                                │
│      • Top 20 event types by count                                          │
│      • Shows system activity patterns                                       │
│                                                                             │
│   6. DETAILED TASK TRACES                                                   │
│      • Per-task execution paths                                             │
│      • Timestamps, events, solutions                                        │
│      • Duration and solution length                                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Session Statistics

The logger tracks comprehensive statistics automatically:

```python
@dataclass
class SessionStats:
    tasks_attempted: int = 0
    tasks_solved: int = 0
    tasks_failed: int = 0

    # Solve methods breakdown
    solved_direct: int = 0      # Matched exactly
    solved_spoke: int = 0       # Required spoke fix
    solved_deep_search: int = 0 # Found via brute force
    solved_llm: int = 0         # Required LLM assistance

    # Learning events
    spokes_learned: int = 0
    primitives_born: int = 0
    primitives_died: int = 0

    # Phase success counts
    phase_successes: Dict[str, int]   # {"Phase_0": 5, "Phase_2": 3, ...}

    # Partition usage
    partition_usage: Dict[int, int]   # {0: 10, 5: 7, 15: 23, ...}

    # Timing
    total_time_ms: float = 0.0
    avg_task_time_ms: float = 0.0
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
| No audit logs | Logger not enabled | Check `AuditLogger(enabled=True)` |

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
| Decomposition count | `python3 -c "import json; print(len(json.load(open('data/clean_decompositions.json'))))"` |
| Network density | `python3 -c "import json; d=json.load(open('data/sequence_network.json')); print(len(d.get('edges', [])))"` |

### Current Performance

| Metric | Value |
|--------|-------|
| RE-ARC tasks | 391 |
| Solved (100%) | 212 (54.2%) |
| Near-miss (>90%) | 1 (0.3%) |
| Failed | 178 (45.5%) |
| Errors | 0 (0.0%) |

*Results from v6_full_eval_results.json, December 2025*

---

## Architecture Summary

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    WHAT MAKES THIS SYSTEM WORK                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   1. DELTA ENCODING                                                         │
│      Match on WHAT CHANGED, not appearance                                  │
│      Δ = Encode(output) - Encode(input)                                     │
│                                                                             │
│   2. HIERARCHICAL LEXICON                                                   │
│      Archetype → Strategy → Hub → Spoke                                     │
│      O(log N) search, not O(N)                                              │
│                                                                             │
│   3. 10-PHASE REPAIR                                                        │
│      Cheap fixes first, expensive last                                      │
│      Phase 0 often succeeds in O(1)                                         │
│                                                                             │
│   4. CRYSTALLIZATION                                                        │
│      Every success teaches 6 networks                                       │
│      System becomes smarter over time                                       │
│                                                                             │
│   5. ONTOLOGY EXPANSION                                                     │
│      New primitives discovered and integrated                               │
│      Vocabulary grows with experience                                       │
│      [NEW] Automatic spoke-to-primitive promotion                           │
│                                                                             │
│   6. NEVER FORGET                                                           │
│      Two-tiered decay with hard floor at 0.4                                │
│      Learned knowledge persists indefinitely                                │
│                                                                             │
│   7. FUZZY ROUTING (NEW v2.1)                                               │
│      Multi-partition weighted lookup                                        │
│      Handles edge cases and borderline tasks                                │
│                                                                             │
│   8. COMPREHENSIVE AUDIT (NEW v2.1)                                         │
│      50+ event types for full observability                                 │
│      Session statistics, phase analysis, reports                            │
│                                                                             │
│   ════════════════════════════════════════════════════════════════════════  │
│   THE RESULT: A system that recursively improves itself                     │
│   with full observability and automatic ontology growth                     │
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

---

*End of Walkthrough*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
