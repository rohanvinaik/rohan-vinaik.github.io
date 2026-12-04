---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework]
---

# ARC Solver: System Walkthrough

A practical guide for running, understanding, and debugging the system.

---

## Quick Start

```bash
# 1. Run full evaluation on RE-ARC (400 tasks)
PYTHONPATH=/Users/rohanvinaik/ARC python3 scripts/run_v6_full_eval.py

# 2. Run on a single task
PYTHONPATH=/Users/rohanvinaik/ARC python3 -c "
from src.orchestration.v6_integration import V6Pipeline
from src.utils.arc_loader import load_task
task = load_task('data/arc-agi-2/data/training/00d62c1b.json')
pipeline = V6Pipeline()
result = pipeline.solve(task)
print(f'Success: {result.success}, Method: {result.method}')
"
```

---

## System Architecture

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         ARC SOLVER OVERVIEW                                 │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   INPUT                                                                     │
│   ─────                                                                     │
│   Training Pairs: [(input₁, output₁), (input₂, output₂), ...]              │
│   Test Input: input_test                                                    │
│                                                                             │
│   PIPELINE                                                                  │
│   ────────                                                                  │
│                                                                             │
│   ┌──────────────┐    ┌──────────────┐    ┌──────────────┐                 │
│   │    ENCODE    │───►│    MATCH     │───►│   EXECUTE    │                 │
│   │              │    │              │    │              │                 │
│   │ Delta Vector │    │ Barbie Smash │    │ RPN Stack    │                 │
│   │ Scale × Lens │    │ 70% Δ + 30%  │    │ Machine      │                 │
│   └──────────────┘    └──────────────┘    └──────┬───────┘                 │
│                                                  │                         │
│                              ┌───────────────────┴───────────────────┐     │
│                              │                                       │     │
│                              ▼                                       ▼     │
│                       ┌──────────────┐                        ┌──────────┐ │
│                       │   SUCCESS    │                        │  REPAIR  │ │
│                       │              │                        │          │ │
│                       │ Crystallize  │                        │ 10-Phase │ │
│                       │ to Networks  │                        │ Pipeline │ │
│                       └──────────────┘                        └──────────┘ │
│                                                                             │
│   OUTPUT                                                                    │
│   ──────                                                                    │
│   Predicted output grid for test input                                      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Key Files

### Core Pipeline

| File | Purpose |
|------|---------|
| `src/orchestration/v6_integration.py` | Main V6 pipeline - routes tasks, matches, executes |
| `src/inference/barbie.py` | Barbie Method - smashes training pairs against lexicon |
| `src/inference/brute_force.py` | 10-Phase Discovery Pipeline for repair |
| `src/integration/decomposition_executor.py` | RPN stack machine execution |

### Encoding & Matching

| File | Purpose |
|------|---------|
| `src/lexicon/task_lexicon.py` | TaskSignature storage, delta encoding |
| `src/encoding/delta_encoder.py` | Transformation delta computation |
| `src/basis.py` | 8192-dim HDC basis vectors |

### Learning Networks

| File | Purpose |
|------|---------|
| `src/patterns/scale_aware_sequence.py` | Sequence transition probabilities |
| `src/patterns/klines.py` | K-Line co-occurrence patterns |
| `src/inference/fix_registry.py` | Error → Fix antibody mappings |
| `src/society/society_of_mind.py` | Multi-agent voting system |

### Data Files

| File | Purpose |
|------|---------|
| `data/task_lexicon.json` | Encoded task signatures + decompositions |
| `data/clean_decompositions.json` | 400 RE-ARC ground truth decompositions |
| `data/sequence_network.json` | Learned primitive transitions |
| `data/klines.json` | Stored K-Line patterns |

---

## Two Ways to Start

### Option A: Naive Bootstrap (Tabula Rasa)

Start with empty networks, discover everything from scratch.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         NAIVE BOOTSTRAP                                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STARTING STATE                                                            │
│   • Lexicon: EMPTY                                                          │
│   • Learning Networks: UNIFORM priors (no knowledge)                        │
│   • Primitives: 283 DSL operations (the only knowledge)                     │
│                                                                             │
│   WHAT HAPPENS                                                              │
│   1. Tasks processed in complexity order                                    │
│   2. Pure HDC similarity guides primitive selection                         │
│   3. Each success teaches the networks                                      │
│   4. Priors emerge from practice                                            │
│                                                                             │
│   USE WHEN                                                                  │
│   • Testing true zero-shot capability                                       │
│   • Benchmarking baseline performance                                       │
│   • Research into self-bootstrapping                                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

```bash
# Run naive bootstrap
python3 run_discovery.py --mode naive --max-tasks 100
```

### Option B: RE-ARC Bootstrap (Recommended)

Seed with RE-ARC decompositions, then teach on new tasks.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         RE-ARC BOOTSTRAP                                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STARTING STATE                                                            │
│   • Lexicon: 215-400 task signatures with decompositions                    │
│   • Learning Networks: Taught on RE-ARC transitions                         │
│   • Primitives: 283 DSL operations                                          │
│                                                                             │
│   WHAT HAPPENS                                                              │
│   1. Barbie matches new tasks against known signatures                      │
│   2. Delta similarity finds structurally similar tasks                      │
│   3. Retrieved decompositions executed directly                             │
│   4. Failures repaired via 10-Phase Pipeline                                │
│   5. Successes crystallized back to networks                                │
│                                                                             │
│   USE WHEN                                                                  │
│   • Production evaluation                                                   │
│   • Maximizing accuracy                                                     │
│   • Teaching on new datasets (ARC-2)                                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

```bash
# Populate lexicon from RE-ARC
python3 scripts/populate_lexicon_with_deltas.py

# Run evaluation
python3 scripts/run_v6_full_eval.py
```

---

## The Solve Pipeline (Step by Step)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SOLVE PIPELINE                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   STAGE 1: DELTA ENCODE                                                     │
│   ─────────────────────                                                     │
│   For each training pair: Δ = Encode(output) - Encode(input)                │
│   Compute at 4 Scales × 4 Lenses = 16 partitions                            │
│   Find partition with MAX discrimination (most change)                      │
│                                                                             │
│   STAGE 2: ROUTE                                                            │
│   ────────────────                                                          │
│   Assign task to Scale × Lens partition (0-15)                              │
│   Filter primitives to those appropriate for partition                      │
│                                                                             │
│   STAGE 3: BARBIE MATCH                                                     │
│   ─────────────────────                                                     │
│   Query delta: transformation_delta_vector from training pairs              │
│   Score: 70% delta similarity + 30% appearance similarity                   │
│   Return top-K matches with decompositions                                  │
│                                                                             │
│   STAGE 4: EXECUTE                                                          │
│   ───────────────                                                           │
│   For each match: execute decomposition on test input                       │
│   Verify: does result match expected output?                                │
│                                                                             │
│   STAGE 5: REPAIR (if needed)                                               │
│   ─────────────────────────────                                             │
│   If no exact match: run 10-Phase Discovery Pipeline                        │
│   Try cheap repairs first, expensive last                                   │
│                                                                             │
│   STAGE 6: CRYSTALLIZE                                                      │
│   ────────────────────                                                      │
│   On success: update all 5 learning networks                                │
│   System becomes smarter for next task                                      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## The 10-Phase Discovery Pipeline

When a match fails, the system attempts repair in order of cost:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    10-PHASE DISCOVERY PIPELINE                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   PHASE   │ NAME                  │ COST   │ CONDITION                      │
│   ────────│───────────────────────│────────│────────────────────────────────│
│   0       │ Registry Lookup       │ O(1)   │ Always                         │
│   1       │ Vector Analogy        │ O(K)   │ Always                         │
│   2       │ Color Mutations       │ O(C²)  │ Always                         │
│   3       │ Sibling Swaps         │ O(S)   │ Always                         │
│   4       │ Post-Processing       │ O(P)   │ Always                         │
│   5       │ Speculative Spokes    │ O(L)   │ sim > 80%                      │
│   6       │ Learned Color Repairs │ O(R)   │ sim > 80%                      │
│   7       │ Temporal Probing      │ O(T)   │ sim > 90%                      │
│   8       │ Substitution          │ O(N×P) │ Always                         │
│   9       │ Append/Prepend        │ O(P)   │ Always                         │
│   10      │ Scale Operations      │ O(S)   │ Always                         │
│                                                                             │
│   EARLY EXIT: Pipeline stops immediately when a fix is found                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## The Five Learning Networks

Every success teaches all five networks:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    THE FIVE LEARNING NETWORKS                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   1. FIX REGISTRY (Antibodies)                                              │
│      ────────────────────────────                                           │
│      Maps: error_signature → fix_operation                                  │
│      Enables: O(1) lookup in Phase 0                                        │
│      File: data/fix_registry.json                                           │
│                                                                             │
│   2. SEQUENCE NETWORK (Transitions)                                         │
│      ──────────────────────────────                                         │
│      Maps: (current_primitive, context) → P(next_primitive)                 │
│      Enables: Priority ordering in expensive search                         │
│      File: data/sequence_network.json                                       │
│                                                                             │
│   3. K-LINES (Co-occurrence)                                                │
│      ───────────────────────                                                │
│      Maps: primitive_set → co-occurrence_pattern                            │
│      Enables: "Primitives that appear together"                             │
│      File: data/klines.json                                                 │
│                                                                             │
│   4. SOCIETY OF MIND (Agents)                                               │
│      ────────────────────────                                               │
│      Maps: task_features → agent_activations                                │
│      Enables: Multi-expert voting                                           │
│      File: data/society_weights.json                                        │
│                                                                             │
│   5. PRIMITIVE REGISTRY (Scale×Lens Stats)                                  │
│      ─────────────────────────────────────                                  │
│      Maps: (primitive, scale, lens) → success_count                         │
│      Enables: Partition-aware primitive ranking                             │
│      File: data/primitive_registry.json                                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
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
│   PIXEL      │ replace        │ draw           │ filter         │           │
│   (1×1)      │ switch         │                │                │           │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   LOCAL      │ fill_small     │ neighbors      │ connect        │ local_sym │
│   (3×3)      │                │                │ border         │           │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   REGIONAL   │ paint          │ hull           │ objects        │ obj_sym   │
│   (objects)  │ fill           │ box            │ partition      │           │
│   ───────────┼────────────────┼────────────────┼────────────────┼───────────│
│   GLOBAL     │ palette        │ upscale        │ compose        │ rotate    │
│   (grid)     │ mostcolor      │ crop           │ merge          │ mirror    │
│                                                                             │
│   partition_id = scale_index × 4 + lens_index                               │
│   Example: REGIONAL/COLOR = 2 × 4 + 0 = 8                                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## How to Reset / Debug

### Reset to Clean State

```bash
# Delete learned networks (keep lexicon)
rm data/sequence_network.json
rm data/klines.json
rm data/fix_registry.json

# Delete everything (full reset)
rm data/task_lexicon.json
rm data/*.json
```

### Repopulate Lexicon from RE-ARC

```bash
# Repopulate with transformation deltas
python3 scripts/populate_lexicon_with_deltas.py

# Or manually:
python3 -c "
from src.lexicon.task_lexicon import TransformationLexicon
lexicon = TransformationLexicon()
lexicon.populate_from_rearc()
lexicon.save('data/task_lexicon.json')
"
```

### Reteach Sequence Network

```bash
python3 -c "
from src.patterns.scale_aware_sequence import ScaleAwareSequenceNetwork
import json

# Load decompositions
with open('data/clean_decompositions.json') as f:
    decomps = json.load(f)

# Create and teach network
network = ScaleAwareSequenceNetwork()
for task_id, decomp in decomps.items():
    network.observe_successful_sequence(decomp, context=None)

network.save('data/sequence_network.json')
print(f'Taught on {len(decomps)} decompositions')
"
```

### Debug a Single Task

```bash
python3 -c "
import logging
logging.basicConfig(level=logging.DEBUG)

from src.orchestration.v6_integration import V6Pipeline
from src.utils.arc_loader import load_task

task = load_task('data/arc-agi-2/data/training/YOUR_TASK_ID.json')
pipeline = V6Pipeline()
result = pipeline.solve(task, timeout=60.0)

print(f'Success: {result.success}')
print(f'Method: {result.method}')
print(f'Confidence: {result.confidence}')
"
```

---

## How the System Grows

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SYSTEM GROWTH OVER TIME                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   EPOCH 0 (Naive Start)                                                     │
│   • Lexicon: Empty                                                          │
│   • Networks: Uniform (no priors)                                           │
│   • Success rate: ~7% (single-primitive tasks only)                         │
│                                                                             │
│   EPOCH 10 (Learning Begins)                                                │
│   • Lexicon: ~20 solved tasks                                               │
│   • Networks: Sparse priors forming                                         │
│   • Success rate: ~30%                                                      │
│                                                                             │
│   EPOCH 50 (Rich Knowledge)                                                 │
│   • Lexicon: ~100 solved tasks                                              │
│   • Networks: Strong priors for common patterns                             │
│   • Success rate: ~50%                                                      │
│                                                                             │
│   EPOCH 100+ (Mature System)                                                │
│   • Lexicon: 200+ solved tasks                                              │
│   • Networks: Dense, accurate priors                                        │
│   • Success rate: 54%+ (current best)                                       │
│                                                                             │
│   THE COMPOUND EFFECT                                                       │
│   Each solved task improves ALL networks                                    │
│   Better priors → faster search → more solved → better priors               │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Memory Never Forgotten

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TWO-TIERED MEMORY DECAY                                  │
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
│   TIER 1 (epochs 0-10): Fast adaptation, decay to 0.8                       │
│   TIER 2 (epochs 10+):  Slow crystallization, floor at 0.4                  │
│                                                                             │
│   GUARANTEE: Learned patterns NEVER drop below 40% weight                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Common Commands

### Evaluation

```bash
# Full RE-ARC evaluation (400 tasks)
PYTHONPATH=/Users/rohanvinaik/ARC python3 scripts/run_v6_full_eval.py

# Quick test (10 tasks)
PYTHONPATH=/Users/rohanvinaik/ARC python3 -c "
from scripts.run_v6_full_eval import main
# Modify script to limit tasks
"
```

### Teaching the System

```bash
# Teach from RE-ARC decompositions
python3 scripts/save_learned_to_networks.py

# Teach from evaluation results
python3 -c "
import json
from src.patterns.scale_aware_sequence import ScaleAwareSequenceNetwork

# Load results
with open('data/v6_full_eval_results.json') as f:
    results = json.load(f)

# Load decompositions
with open('data/clean_decompositions.json') as f:
    decomps = json.load(f)

# Teach on solved tasks
network = ScaleAwareSequenceNetwork()
network.load('data/sequence_network.json')

for solved in results['solved']:
    task_id = solved['task_id']
    if task_id in decomps:
        network.observe_successful_sequence(decomps[task_id])

network.save('data/sequence_network.json')
"
```

### Checking System State

```bash
# Check lexicon size
python3 -c "
import json
with open('data/task_lexicon.json') as f:
    data = json.load(f)
print(f'Signatures: {len(data.get(\"signatures\", {}))}')
"

# Check decomposition count
python3 -c "
import json
with open('data/clean_decompositions.json') as f:
    data = json.load(f)
print(f'Decompositions: {len(data)}')
"

# Check network density
python3 -c "
import json
with open('data/sequence_network.json') as f:
    data = json.load(f)
print(f'Primitives: {len(data.get(\"index\", {}))}')
print(f'Transitions: {len(data.get(\"edges\", []))}')
"
```

---

## Troubleshooting

| Problem | Cause | Solution |
|---------|-------|----------|
| 0% success | Empty lexicon | Run `populate_lexicon_with_deltas.py` |
| All errors | Missing delta vectors | Repopulate lexicon with deltas |
| Very slow | BruteForce running | Check patience setting (default 2000) |
| Low transfer | Appearance matching | Ensure 70/30 delta/appearance ratio |
| Memory error | Large matrices | Use sparse network storage |

---

## Architecture Summary

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    WHAT MAKES THIS SYSTEM WORK                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   1. DELTA ENCODING (not appearance)                                        │
│      Match on WHAT CHANGED, not what things look like                       │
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
│      Every success teaches 5 networks                                       │
│      System gets smarter over time                                          │
│                                                                             │
│   5. NEVER FORGET                                                           │
│      Two-tiered decay with hard floor                                       │
│      Learned knowledge persists indefinitely                                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Current Performance

| Metric | Value |
|--------|-------|
| RE-ARC tasks | 391 |
| Solved (100%) | 212 (54.2%) |
| Near-miss (>90%) | 1 (0.3%) |
| Failed | 178 (45.5%) |
| Errors | 0 (0.0%) |

*Results from v6_full_eval_results.json, December 2025*

---

*End of Walkthrough*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
