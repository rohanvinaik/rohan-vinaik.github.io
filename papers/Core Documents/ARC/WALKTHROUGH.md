---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection]
---

# ARC Progressive Teaching System Walkthrough

## A Practical Guide to Understanding and Running the System

**Version**: 1.0
**Date**: January 2026

---

## 1. Quick Start

### 1.1 Prerequisites

- Python 3.10+
- NumPy, SciPy
- ~2GB disk space for data files
- Optional: Ollama (for LLM-assisted features)

### 1.2 Installation

```bash
cd /Users/rohanvinaik/ARC
export PYTHONPATH="$(pwd)"

# Verify setup
python3 -c "from src.utils.arc_loader import load_dataset; print('OK')"
```

### 1.3 Running Your First Teaching Epoch

```bash
# Run 5 epochs of progressive teaching
./teach 5

# Monitor progress in real-time (separate terminal)
./teach status

# Interactive monitoring dashboard
./teach
```

### 1.4 Key Commands

| Command | Description |
|---------|-------------|
| `./teach 10` | Run 10 teaching epochs |
| `./teach status` | Show current progress |
| `./teach` | Interactive monitor (60s refresh) |
| `./teach reset 1` | Reset to Phase 1 |
| `./teach reset all` | Full reset (clear all progress) |
| `./teach simple 5` | Simple mode (fixed settings) |

---

## 2. System Overview

### 2.1 High-Level Pipeline

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                         TEACHING PIPELINE                                    │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   ┌─────────┐     ┌────────────┐     ┌─────────┐     ┌──────────────┐       │
│   │  TASK   │────▶│   DELTA    │────▶│  ROUTE  │────▶│  SYNTHESIZE  │       │
│   │ (I/O)   │     │  ENCODE    │     │         │     │              │       │
│   └─────────┘     └────────────┘     └─────────┘     └──────────────┘       │
│                                                              │               │
│                                                              ▼               │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                         EVALUATE                                    │   │
│   │                      (predicted vs expected)                        │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                              │                                               │
│              ┌───────────────┼───────────────┐                              │
│              ▼               ▼               ▼                              │
│        ┌──────────┐   ┌──────────────┐  ┌──────────────┐                    │
│        │ PERFECT  │   │  NEAR-MISS   │  │   FAILURE    │                    │
│        │  100%    │   │   >75%       │  │    <75%      │                    │
│        └────┬─────┘   └──────┬───────┘  └──────┬───────┘                    │
│             │                │                  │                            │
│             ▼                ▼                  ▼                            │
│     ┌─────────────┐  ┌────────────────┐  ┌─────────────┐                    │
│     │ CRYSTALLIZE │  │ LEARN ERRORS   │  │ UPDATE      │                    │
│     │ to Lexicon  │  │ near_miss.json │  │ CENSORS     │                    │
│     └─────────────┘  └────────────────┘  └─────────────┘                    │
│             │                                                                │
│             ▼                                                                │
│     ┌─────────────────────────────────────────────┐                         │
│     │         UPDATE LEARNING NETWORKS            │                         │
│     │  (Sequence, K-Lines, Temporal, Story, etc.) │                         │
│     └─────────────────────────────────────────────┘                         │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 2.2 Data Flow

```
INPUT TASK
    │
    ├──▶ delta_encoder.py ──▶ DeltaEncoding (Δ vector, bank activities)
    │
    ├──▶ semantic_router.py ──▶ RoutingDecision (scale, lens, allowed primitives)
    │
    ├──▶ multi_stage_synthesizer.py ──▶ Candidate decompositions
    │
    ├──▶ primitive_executor.py ──▶ Execute each candidate
    │
    ├──▶ evaluator.py ──▶ Fitness scores
    │
    └──▶ discovery.py ──▶ Crystallize if perfect, learn if near-miss
```

---

## 3. Directory Structure

### 3.1 Source Code (`src/`)

```
src/
├── orchestration/          # Teaching sessions, discovery handling
│   ├── discovery.py        # Solution crystallization, lexicon updates
│   └── teaching_session.py # Session management, audit logging
│
├── primitives/             # Primitive definitions and registry
│   ├── primitive_registry.py   # 4×5 matrix, birth/death tracking
│   └── argument_inferrer.py    # Argument inference for primitives
│
├── transformation/         # Execution engine
│   ├── primitive_executor.py   # Stack-based RPN execution
│   └── primitive_types.py      # Type definitions
│
├── lexicon/                # Solution storage
│   ├── task_lexicon.py         # TaskSignature storage
│   ├── hub_spoke_lexicon.py    # Hub-and-Spoke graph
│   └── tier_lexicon.py         # Complexity tiers
│
├── encoding/               # HDC vector encoding
│   ├── delta_encoder.py        # Δ = Encode(Out) - Encode(In)
│   ├── scale_context.py        # ScaleContext dataclass
│   └── gestalt.py              # Global structure detection
│
├── synthesis/              # Solution generation
│   ├── multi_stage_synthesizer.py  # Bank-guided synthesis
│   ├── decomposition_planner.py    # Complexity estimation
│   └── lens_stage.py               # Per-lens stage tracking
│
├── inference/              # Search and evaluation
│   ├── evaluator.py            # Fitness scoring
│   ├── barbie.py               # Lexicon-matching inference
│   └── brute_force.py          # Learning-guided exploration
│
├── learning/               # Learning networks
│   ├── censor_network.py       # Negative learning
│   ├── near_miss_analyzer.py   # >75% accuracy analysis
│   ├── dreaming.py             # Training pair generation
│   └── dimensions/             # Dimensional learning
│       └── coordinator.py      # Cross-dimensional orchestration
│
├── patterns/               # Pattern memory
│   ├── klines.py               # K-line pattern store
│   ├── sequence_network.py     # Transition probabilities
│   └── society_of_mind.py      # Multi-agent coordination
│
├── routing/                # Task routing
│   └── semantic_router.py      # Scale×Lens routing
│
├── grammar/                # Set-theoretic operations
│   └── set_operations.py       # Constraint composition
│
└── utils/                  # Utilities
    ├── arc_loader.py           # ARC dataset loading
    └── grid_ops.py             # Grid manipulation
```

### 3.2 Scripts (`scripts/`)

```
scripts/
├── progressive_teacher.py  # Main teaching loop with phases
├── autonomous_teacher.py   # Monitor dashboard, log parsing
└── run_discovery.py        # Single-task discovery runner
```

### 3.3 Data Files (`data/`)

| File | Purpose | When Modified |
|------|---------|---------------|
| `task_lexicon.json` | Solved task solutions | On discovery |
| `progressive_state.json` | Phase, epoch, history | Every epoch |
| `epoch_state.json` | Current epoch number | Every epoch |
| `near_miss_store.json` | >75% accuracy failures | On near-miss |
| `censor_network.json` | Negative learning rules | On failure patterns |
| `clean_decompositions.json` | RE-ARC baseline solutions | Static reference |

### 3.4 Logs (`logs/`)

```
logs/
├── discovery_YYYYMMDD_HHMMSS.log  # Per-session discovery logs
├── arc_YYYYMMDD_HHMMSS.log        # General system logs
└── teaching_audit.json            # Structured audit records
```

---

## 4. The Teaching Process

### 4.1 Progressive Phases

The system advances through 4 phases of increasing difficulty:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        PROGRESSIVE DIFFICULTY                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Phase 1: RE-ARC Bootstrap                                                  │
│  ├── Tasks: 400 RE-ARC (known decompositions)                               │
│  ├── max_length: 4                                                          │
│  ├── timeout: 12s                                                           │
│  └── Target: 15% solve rate OR 60 total solutions                           │
│                                                                             │
│  Phase 2: RE-ARC Intermediate                                               │
│  ├── Tasks: 400 RE-ARC                                                      │
│  ├── max_length: 8                                                          │
│  ├── timeout: 20s                                                           │
│  └── Target: 25% solve rate OR 100 total solutions                          │
│                                                                             │
│  Phase 3: RE-ARC Advanced                                                   │
│  ├── Tasks: 400 RE-ARC                                                      │
│  ├── max_length: 15                                                         │
│  ├── timeout: 45s                                                           │
│  └── Target: 40% solve rate OR 160 total solutions                          │
│                                                                             │
│  Phase 4: Full ARC-2                                                        │
│  ├── Tasks: 1000 ARC training tasks                                         │
│  ├── max_length: 30                                                         │
│  ├── timeout: 90s                                                           │
│  └── Target: Continue until convergence                                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.2 Why "Teaching" Not "Training"

This is deliberate terminology. The system is not trained via gradient descent on large datasets. Instead:

1. **Teaching implies curriculum**: Progressive difficulty, scaffolded learning
2. **Teaching implies few examples**: Learn from 2-4 examples per task
3. **Teaching implies understanding**: Solutions are interpretable decompositions
4. **Teaching implies transfer**: Learned patterns apply to novel tasks

### 4.3 Epoch Structure

Each epoch:
1. Selects tasks based on current phase
2. Attempts each task with phase-appropriate settings
3. Records discoveries, near-misses, failures
4. Updates learning networks
5. Checks phase advancement criteria
6. Saves state

---

## 5. Core Pipeline Walkthrough

### 5.1 Step 1: Task Loading

```python
# src/utils/arc_loader.py
from src.utils.arc_loader import load_dataset

dataset = load_dataset("training")  # Returns Dict[task_id, task_data]

task = dataset["ea786f4a"]
# task["train"]: List of (input, output) training pairs
# task["test"]: List of (input, output) test pairs
```

### 5.2 Step 2: Delta Encoding

```python
# src/encoding/delta_encoder.py
from src.encoding.delta_encoder import DeltaEncoder

encoder = DeltaEncoder()
delta = encoder.encode(input_grid, output_grid)

# delta.scale_deltas: Dict[Scale, SparseVector]
# delta.lens_deltas: Dict[Lens, SparseVector]
# delta.unified_delta: SparseVector
# delta.scale_discrimination: Dict[Scale, float]  # Which scale changed most
# delta.detected_primitives: Dict[str, float]     # Detected transformations
```

### 5.3 Step 3: Routing Decision

```python
# src/routing/semantic_router.py
from src.routing.semantic_router import SemanticRouter

router = SemanticRouter()
decision = router.route(delta)

# decision.partition_id: int (0-19)
# decision.primary_scale: Scale
# decision.primary_lens: Lens
# decision.allowed_primitives: Set[str]
# decision.banned_primitives: Set[str]
# decision.boosted_primitives: Set[str]
```

### 5.4 Step 4: Primitive Synthesis

```python
# src/synthesis/multi_stage_synthesizer.py
from src.synthesis.multi_stage_synthesizer import MultiStageSynthesizer

synth = MultiStageSynthesizer()
candidates = synth.synthesize(delta, decision, max_length=4)

# candidates: List[List[Tuple[str, dict]]]
# Each candidate is a decomposition: [(prim_name, args), ...]
```

### 5.5 Step 5: Evaluation

```python
# src/inference/evaluator.py
from src.inference.evaluator import Evaluator
from src.transformation.primitive_executor import PrimitiveExecutor

executor = PrimitiveExecutor()
evaluator = Evaluator()

for candidate in candidates:
    predicted = executor.execute(input_grid, candidate)
    result = evaluator.evaluate(predicted, expected_output)

    # result.fitness: float (0.0 - 1.0)
    # result.pixel_accuracy: float
    # result.is_perfect: bool
    # result.error_mask: np.ndarray
```

### 5.6 Step 6: Discovery Handling

```python
# src/orchestration/discovery.py
from src.orchestration.discovery import DiscoveryHandler

handler = DiscoveryHandler()

if result.is_perfect:
    discovery = handler.handle_discovery(
        task_id=task_id,
        program=candidate,
        scale_context=decision.scale_context,
        fitness=result.fitness
    )
    # Canonicalizes, updates lexicon, updates learning networks
```

---

## 6. Solution Storage

### 6.1 task_lexicon.json Format

```json
{
  "signatures": {
    "ea786f4a": {
      "task_id": "ea786f4a",
      "decomposition_sequence": ["diagonal_cross_from_hole"],
      "discovered_program": [["diagonal_cross_from_hole", {"background": 0}]],
      "source": "discovered",
      "solve_timestamp": "2026-01-14T12:30:00"
    }
  }
}
```

### 6.2 Two Fields for Solutions

| Field | Format | Purpose |
|-------|--------|---------|
| `decomposition_sequence` | `["prim1", "prim2"]` | HDC encoding (primitive names only) |
| `discovered_program` | `[["prim1", {args}], ...]` | Re-execution (full program with args) |

The `discovered_program` field is preferred for verification because it includes arguments.

### 6.3 Verification Process

```python
# scripts/progressive_teacher.py → run_verify
def run_verify():
    lexicon = load_lexicon()
    passed = 0

    for task_id, sig in lexicon["signatures"].items():
        task = load_task(task_id)
        program = sig.get("discovered_program") or sig["decomposition_sequence"]

        for input_grid, expected in task["train"]:
            predicted = executor.execute(input_grid, program)
            if np.array_equal(predicted, expected):
                passed += 1

    return passed == total
```

### 6.4 Generated Primitive Normalization

During synthesis, temporary `gen_*` primitives may be created:

```
gen_fill_contained_4 → fill_interior
gen_attract_left → gravity
gen_slide_to_edge → slide_to_boundary
```

The `_normalize_generated_primitives` function in `discovery.py` translates these before storage:

```python
GEN_TRANSLATIONS = {
    'gen_fill_contained': 'fill_interior',
    'gen_attract': 'gravity',
    'gen_slide': 'slide_to_boundary',
}
```

---

## 7. Learning Networks

### 7.1 Sequence Network

Learns which primitives follow which:

```
P(next_primitive | current_primitive)

Example:
P(fill_interior | find_objects) = 0.35
P(translate | rotate_90) = 0.12
```

Updated on every discovery with the observed transitions.

### 7.2 K-Lines (Pattern Completion)

Stores successful primitive combinations for pattern matching:

```
K-Line: {rotate_90, mirror_vertical} → often followed by {translate}

Query: "I have rotate_90 and mirror_vertical, what's missing?"
Response: "Consider adding translate"
```

### 7.3 Censor Network

Records what NOT to try:

```python
# Three types of censors
perceptual_censors[(perception, primitive)] = suppression_weight
sequential_censors[(prev_primitive, primitive)] = suppression_weight
outcome_censors[(archetype, primitive)] = suppression_weight

# Query
suppressions = censor_network.query({
    'candidates': ['rotate_90', 'fill_interior'],
    'last_primitive': 'find_objects',
    'scale': Scale.REGIONAL
})
# Returns: {'rotate_90': 0.3, 'fill_interior': 0.0}
```

### 7.4 Near-Miss Analyzer

Captures high-accuracy failures (>75%) for learning:

```python
@dataclass
class NearMissAnalysis:
    task_id: str
    achieved_accuracy: float  # e.g., 0.87
    error_type: str  # 'extra', 'missing', 'wrong_color'
    pixel_errors: List[PixelError]
    bank_similarities: Dict[str, float]
```

Near-misses are valuable: they indicate we're close to the solution.

---

## 8. Key Files Reference

| Category | File | Primary Purpose |
|----------|------|-----------------|
| **Entry Points** | `teach` | Launcher script |
| | `scripts/progressive_teacher.py` | Main teaching loop |
| | `scripts/autonomous_teacher.py` | Monitor dashboard |
| **Core Pipeline** | `src/encoding/delta_encoder.py` | Transformation encoding |
| | `src/routing/semantic_router.py` | Scale×Lens routing |
| | `src/synthesis/multi_stage_synthesizer.py` | Solution generation |
| | `src/transformation/primitive_executor.py` | RPN execution |
| | `src/inference/evaluator.py` | Fitness scoring |
| **Discovery** | `src/orchestration/discovery.py` | Solution crystallization |
| | `src/orchestration/teaching_session.py` | Session management |
| **Learning** | `src/learning/censor_network.py` | Negative learning |
| | `src/learning/near_miss_analyzer.py` | Error analysis |
| | `src/patterns/klines.py` | Pattern memory |
| | `src/patterns/sequence_network.py` | Transition learning |
| **Storage** | `src/lexicon/task_lexicon.py` | Solution persistence |
| | `data/task_lexicon.json` | Stored solutions |
| | `data/progressive_state.json` | Teaching state |

---

## 9. Debugging Guide

### 9.1 Common Issues

**Verification fails with `gen_` primitives:**
```
Error: Unknown primitive 'gen_fill_contained_4'
```
Solution: Add translation to `GEN_TRANSLATIONS` in `discovery.py`

**Solutions not being stored:**
```
Discovery triggered but lexicon unchanged
```
Check: Is `_crystallize_to_lexicon` being called? Does `discovered_program` exist?

**Monitor shows wrong counts:**
```
Solved: 0 but lexicon has entries
```
Check: Log parsing in `parse_log_metrics` looks for `[DISCOVERY] Task`

**Phase not advancing:**
```
Stuck at Phase 1 after many epochs
```
Check: Is solve rate below 15%? Are there 60+ total solutions?

### 9.2 Log File Interpretation

Discovery logs (`discovery_*.log`) contain structured entries:

```
[ROUTING] Task ea786f4a: Scale=REGIONAL, Lens=TOPOLOGY
[SYNTHESIS] Candidates generated: 15
[EVAL] Best fitness: 0.92 (near-miss)
[DISCOVERY] Task ea786f4a solved: ['diagonal_cross_from_hole']
```

Key markers:
- `[DISCOVERY]` = Perfect solution found
- `[NEAR-MISS]` = >75% accuracy, learning triggered
- `[TIMEOUT]` = Task exceeded time limit
- `[RED ALERT]` = Pattern detected but no solution

### 9.3 Performance Tuning

**Reduce timeout for faster iteration:**
```python
# In progressive_teacher.py
PHASES[1]["timeout"] = 8  # Reduced from 12
```

**Increase max_length for complex tasks:**
```python
PHASES[3]["max_length"] = 20  # Increased from 15
```

**Adjust tasks per epoch:**
```python
PHASES[1]["tasks_per_epoch"] = 30  # Increased from 20
```

---

## 10. Extending the System

### 10.1 Adding New Primitives

```python
# In src/primitives/primitive_registry.py

def new_primitive(grid: np.ndarray, color: int = 0) -> np.ndarray:
    """Description of what this primitive does."""
    # Implementation
    return modified_grid

registry.register_primitive(
    name='new_primitive',
    func=new_primitive,
    default_args={'color': 0},
    metadata=PrimitiveMetadata(
        name='new_primitive',
        primary_scale=Scale.REGIONAL,
        primary_lens=Lens.COLOR,
        secondary_scales={Scale.LOCAL},
        secondary_lenses=set(),
        is_core=False
    )
)

registry.save()
```

### 10.2 Adding Primitive Translations

```python
# In src/orchestration/discovery.py → _normalize_generated_primitives

GEN_TRANSLATIONS = {
    'gen_fill_contained': 'fill_interior',
    'gen_attract': 'gravity',
    'gen_slide': 'slide_to_boundary',
    'gen_new_pattern': 'your_registered_equivalent',  # Add here
}
```

### 10.3 Modifying Phase Settings

```python
# In scripts/progressive_teacher.py

PHASES = {
    1: {
        "name": "Custom Phase",
        "task_set": "rearc",
        "max_length": 6,        # Customize
        "timeout": 15,          # Customize
        "tasks_per_epoch": 25,  # Customize
        "target_solve_rate": 0.20,
        "target_total": 80,
    },
    # ...
}
```

### 10.4 Adding New Learning Networks

```python
# Create new network in src/learning/

class NewNetwork(LearningNetwork):
    def __init__(self):
        self.weights = {}

    def update(self, discovery: Discovery):
        """Called on each discovery."""
        pass

    def query(self, context: Dict) -> List[Tuple[str, float]]:
        """Return (primitive, score) predictions."""
        pass

# Register in Society of Mind
# src/patterns/society_of_mind.py
self.new_network = NewNetwork()
```

---

## Quick Reference Card

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                          QUICK REFERENCE                                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  COMMANDS                          DATA FILES                               │
│  ────────                          ──────────                               │
│  ./teach 10    Run 10 epochs       task_lexicon.json      Solutions         │
│  ./teach       Interactive         progressive_state.json Phase/epoch       │
│  ./teach status Show progress      near_miss_store.json   Learning data     │
│  ./teach reset all Full reset      censor_network.json    Negative rules    │
│                                                                             │
│  PIPELINE                          LEARNING                                 │
│  ────────                          ────────                                 │
│  1. delta_encoder.py   Encode      • Sequence: transitions                  │
│  2. semantic_router.py Route       • K-Lines: patterns                      │
│  3. synthesizer        Generate    • Censors: what NOT to do                │
│  4. executor           Execute     • Near-miss: error learning              │
│  5. evaluator          Score                                                │
│  6. discovery          Store       PHASES                                   │
│                                    ──────                                   │
│  KEY CLASSES                       1. Bootstrap  (len=4,  t=12s)            │
│  ───────────                       2. Intermed   (len=8,  t=20s)            │
│  DeltaEncoding   Transformation    3. Advanced   (len=15, t=45s)            │
│  RoutingDecision Scale×Lens        4. Full ARC-2 (len=30, t=90s)            │
│  Discovery       Solved task                                                │
│  TaskSignature   Stored solution                                            │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

*For theoretical foundations, see THEORY.md. For the full 7-system architecture, see ARCHITECTURE.md.*

## Related Concepts

- [[ARC-2 Solver]] -- ARC progressive teaching system
- [[Orthogonal Ternary Projection]] -- OTP-based pipeline operations
