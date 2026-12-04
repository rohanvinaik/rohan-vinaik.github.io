---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# ARC Reference: Workflows

## End-to-End Task Guides

**Version**: 2.0
**Date**: January 2026
**Purpose**: Step-by-step workflows for common development tasks. "How do I do X?"

---

## Table of Contents

1. Adding a New Primitive
2. Debugging a Failed Task
3. Adding a RED ALERT Pattern
4. Modifying the Pipeline
5. Running Evaluations
6. Understanding Why a Task Failed
7. Adding a Learning Network
8. Working with the Lexicon
9. Running the Teaching Loop
10. Working with Specialized Synthesizers
11. Working with the Holographic Sequence Resolver
12. Working with Phase 5: Fragment-Based Retrieval

---

## 1. Adding a New Primitive

### 1.1 Pre-Flight Checks

Before adding a new primitive, verify:
- [ ] Can this be composed from existing primitives? (Check 03_PRIMITIVES.md)
- [ ] Is this generalizable to multiple tasks? (Not task-specific)
- [ ] Is this atomic? (Single clear operation)

**If any answer is NO, reconsider the design.**

### 1.2 Implementation Steps

**Step 1: Add the function**

File: `src/transformation/primitives.py`

Find the appropriate section based on primitive type:
- Lines 5-579: MOVEMENT FAMILY
- Lines 580-669: ROTATION FAMILY
- Lines 670-858: SCALING FAMILY
- Lines 859-932: COLOR FAMILY
- Lines 933-1309: CREATION FAMILY
- Lines 1310-1768: STRUCTURE FAMILY
- Lines 1922-2309: CONDITIONAL FAMILY

Function signature pattern:
```python
def my_primitive(grid, arg1, arg2=None, background=0):
    """
    Brief description of what this primitive does.

    Args:
        grid: Input grid (numpy array)
        arg1: Description of arg1
        arg2: Description of arg2 (optional)
        background: Background color (default 0)

    Returns:
        Transformed grid (numpy array)
    """
    # Implementation
    return result_grid
```

**Step 2: Register in primitives init**

File: `src/primitives/__init__.py`

Add to the appropriate family mapping or automatic discovery list.

**Step 3: Register in primitive registry (if needed)**

File: `data/primitive_registry.json`

Add entry with bank assignment:
```json
{
  "my_primitive": {
    "bank": 0,  // 0-7 based on semantic family
    "tier": 1,  // -1 to 3 based on abstraction level
    "args": ["arg1", "arg2"],
    "defaults": {"arg2": null, "background": 0}
  }
}
```

**Step 4: Add argument generation**

File: `src/synthesis/arg_generation.py`

Add generation logic for any non-standard arguments:
```python
def generate_my_primitive_args(context):
    """Generate candidate arguments for my_primitive."""
    # Return list of candidate argument dicts
    return [{"arg1": v1, "arg2": v2} for v1, v2 in candidates]
```

**Step 5: Add argument aliases (if needed)**

File: `src/transformation/primitive_executor.py`

If your argument names differ from conventions, add aliases in the argument normalization section.

**Step 6: Test the primitive**

```bash
# Test execution directly
python -c "
from src.transformation.primitives import my_primitive
import numpy as np
grid = np.array([[0,1,2],[3,4,5],[6,7,8]])
result = my_primitive(grid, arg1_value)
print(result)
"

# Test in synthesis context
python scripts/debug_single_task.py <task_id> --verbose
```

### 1.3 Bank Assignment Guidelines

| Bank | Semantic Family | When to Assign |
|------|-----------------|----------------|
| 0 | MOVEMENT | Primitive changes position without altering shape/color |
| 1 | ROTATION | Primitive involves rotation, reflection, or transpose |
| 2 | SCALING | Primitive changes grid dimensions |
| 3 | CREATION | Primitive draws, fills, or spawns new content |
| 4 | COLOR | Primitive manipulates color without structural change |
| 5 | STRUCTURE | Primitive modifies connections, boundaries, extensions |
| 6 | CONDITIONAL | Primitive applies logic, filtering, or perception |
| 7 | COMPOSITION | Primitive orchestrates multiple operations |

---

## 2. Debugging a Failed Task

### 2.1 Quick Diagnostic

```bash
# Run with full diagnostic output
python scripts/debug_single_task.py <task_id> --verbose

# Check if task is in baseline
grep "<task_id>" data/clean_decompositions.json
```

### 2.2 Systematic Debug Flow

**Step 1: Check delta encoding**

File to inspect: `src/encoding/delta_encoder.py`

```python
from src.encoding.delta_encoder import DeltaEncoder
from src.utils.arc_loader import load_task

task = load_task("<task_id>")
encoder = DeltaEncoder()
encoding = encoder.encode_transformation(task['train'][0])
print(f"Active banks: {encoding.active_banks}")
print(f"Zeroed banks: {encoding.zeroed_banks}")
```

**Step 2: Verify OTP elimination**

File: `src/otp/elimination.py`

Check if the correct primitive family is being eliminated:
- If correct family eliminated → Encoding issue
- If correct family NOT eliminated → Search issue

**Step 3: Check lexicon retrieval**

File: `src/lexicon/task_lexicon.py`

```python
from src.lexicon.task_lexicon import TaskLexicon
lexicon = TaskLexicon()
lexicon.load()
similar = lexicon.get_similar_tasks(encoding.unified_delta, k=5)
print(f"Similar tasks: {similar}")
```

**Step 4: Trace synthesis path**

File: `src/synthesis/tier_synthesizer.py`

Run with synthesis logging enabled:
```bash
export ARC_LOG_LEVEL=DEBUG
python scripts/debug_single_task.py <task_id> 2>&1 | grep -i synthesis
```

**Step 5: Analyze near-miss (if applicable)**

File: `src/learning/near_miss_analyzer.py`

If task reaches >75% but fails:
```python
from src.learning.near_miss_analyzer import NearMissAnalyzer
analyzer = NearMissAnalyzer()
result = analyzer.analyze(task, candidate_program, accuracy=0.85)
print(f"Error type: {result.error_type}")
print(f"Repair suggestions: {result.repair_candidates}")
```

### 2.3 Common Symptoms and Solutions

| Symptom | Likely Cause | Solution |
|---------|--------------|----------|
| Zero candidates after OTP | Wrong bank assignment | Check `primitive_registry.json` |
| Correct primitive tried, wrong args | Arg generation missing | Add to `arg_generation.py` |
| Near-miss stuck | Repair not OTP-gated | Check residual bank activity |
| Timeout | Search space too large | Verify OTP elimination working |
| Shape mismatch | Extraction not prioritized | Add extraction to detection |
| Lexicon miss | Signature drift | Check signature normalization |

---

## 3. Adding a RED ALERT Pattern

RED ALERT patterns provide O(1) solutions for high-confidence detections.

### 3.1 Implementation Steps

**Step 1: Add pattern detector**

File: `src/synthesis/naive_synthesizer.py`

Find the RED ALERT detection section (lines 2478-2747) and add:

```python
def _detect_my_pattern(self, input_grid, output_grid):
    """
    Detect my_pattern with high confidence.

    Returns:
        (confidence, primitive_name, args) or None
    """
    # Detection logic
    if high_confidence_detection:
        return (0.95, "my_primitive", {"arg": value})
    return None
```

**Step 2: Register in RED_ALERT_PRIMITIVE_MAP**

File: `src/synthesis/naive_synthesizer.py` (lines 445-485)

```python
RED_ALERT_PRIMITIVE_MAP = {
    # ... existing patterns ...
    "my_pattern": "my_primitive",
}
```

**Step 3: Add to detection dispatcher**

File: `src/synthesis/naive_synthesizer.py`

In `_get_cross_pair_red_alerts`:
```python
# Check my_pattern
my_result = self._detect_my_pattern(input_grid, output_grid)
if my_result and my_result[0] > 0.85:
    red_alerts.append(my_result)
```

**Step 4: Test the pattern**

```bash
# Find a task that should trigger the pattern
python -c "
from src.synthesis.naive_synthesizer import NaiveSynthesizer
synth = NaiveSynthesizer()
# Test on known task
"
```

### 3.2 Pattern Confidence Thresholds

| Confidence | Action |
|------------|--------|
| > 0.95 | Immediate return, skip synthesis |
| 0.85 - 0.95 | Prioritize in candidate list |
| < 0.85 | Do not use as RED ALERT |

---

## 4. Modifying the Pipeline

### 4.1 Pipeline Architecture

File: `src/solver/canonical_pipeline.py`

Stage order: `DETECT → OTP_FILTER → LEXICON → TIER → HOLO → REPAIR → VERIFY → LEARN → PERSIST`

Each stage:
1. Receives shared `context` dict
2. Modifies context (adds/updates keys)
3. Returns `StageResult`

### 4.2 Adding a New Stage

**Step 1: Define stage function**

```python
def my_stage(context: dict) -> StageResult:
    """
    My stage description.

    Inputs from context:
        - training_pairs
        - delta_encoding
        - constraint_ledger

    Outputs to context:
        - my_stage_output
    """
    # Stage logic
    context['my_stage_output'] = result
    return StageResult(success=True, message="My stage complete")
```

**Step 2: Register in stage list**

Update `STAGE_ORDER` in `canonical_pipeline.py`:
```python
STAGE_ORDER = [
    'DETECT', 'OTP_FILTER', 'MY_STAGE', 'LEXICON', ...
]
```

**Step 3: Wire stage into dispatcher**

Update `run_stage()` method to include your stage.

### 4.3 Modifying Existing Stage

1. Locate stage function in `canonical_pipeline.py`
2. Identify context keys it reads/writes
3. Make modifications
4. Test with regression suite:

```bash
./teach verify --mode=gauntlet --scope=all
```

### 4.4 Constraint Ledger Integration

If your stage generates constraints:

```python
def my_stage(context: dict) -> StageResult:
    ledger = context['constraint_ledger']

    # Add hard constraint
    ledger.vetoed_primitives.add("some_primitive")

    # Add routing decision
    ledger.scale_route = Scale.REGIONAL

    # CRITICAL: Constraints are HARD gates, not soft scores
    context['constraint_ledger'] = ledger
    return StageResult(success=True)
```

---

## 5. Running Evaluations

### 5.1 Quick Evaluation

```bash
# Small test (20 tasks, 30s timeout)
python scripts/run_depth_eval.py --dataset training --limit 20 --timeout 30

# Full training set
python scripts/run_depth_eval.py --dataset training --timeout 60

# Specific task subset
python scripts/run_depth_eval.py --tasks "task1,task2,task3"
```

### 5.2 Teaching Loop Evaluation

```bash
# Run N epochs
./teach N

# Check status
./teach status

# Interactive monitor
./teach

# Reset to phase
./teach reset 1

# Full reset
./teach reset all
```

### 5.3 Baseline Comparison

```bash
# Test against RE-ARC baseline
python scripts/test_rearc_baseline.py

# Compare specific task
python scripts/test_rearc_baseline.py --task <task_id>
```

### 5.4 Regression Testing

```bash
# Full regression gauntlet
./teach verify --mode=gauntlet --scope=all

# Quick regression check
./teach verify --mode=quick
```

---

## 6. Understanding Why a Task Failed

### 6.1 Failure Classification

| Category | Description | Next Step |
|----------|-------------|-----------|
| OTP_ELIMINATION | Correct family eliminated by OTP | Check delta encoding |
| BANK_MISMATCH | Primitive in wrong bank | Update registry |
| ARG_INFERENCE | Right primitive, wrong args | Add arg generation |
| SHAPE_MISMATCH | Output dimensions wrong | Add extraction step |
| LEXICON_MISS | Similar task not found | Check signature |
| TIMEOUT | Search exhausted | Improve OTP narrowing |
| NEAR_MISS | >75% but not 100% | Analyze residual |

### 6.2 Detailed Failure Analysis

```python
from src.orchestration.discovery import Discovery
from src.utils.arc_loader import load_task

task = load_task("<task_id>")
discovery = Discovery()
result = discovery.solve(task, verbose=True)

# Analyze failure
print(f"Stage failed: {result.failed_stage}")
print(f"Candidates tried: {result.candidates_tried}")
print(f"Best accuracy: {result.best_accuracy}")
print(f"Failure reason: {result.failure_reason}")
```

### 6.3 Common Fix Patterns

**OTP eliminating correct family:**
1. Check `delta_encoder.py` for encoding bugs
2. Verify bank assignments in `primitive_registry.json`
3. Check if background detection is wrong

**Near-miss stuck:**
1. Verify repair uses OTP gating on residual
2. Check if residual delta is being computed correctly
3. Look for missing single-step repair primitive

**Shape mismatch:**
1. Add extraction to detection phase
2. Check if Scale x Lens routing is working
3. Verify focus_bbox is being computed

---

## 7. Adding a Learning Network

### 7.1 Network Architecture Pattern

All learning networks follow this pattern:

```python
class MyNetwork:
    def __init__(self):
        self.data = {}
        self.load()

    def load(self):
        """Load from persistent storage."""
        path = "data/my_network.json"
        if os.path.exists(path):
            self.data = json.load(open(path))

    def save(self):
        """Persist to disk."""
        json.dump(self.data, open("data/my_network.json", "w"))

    def update(self, context, outcome):
        """Update network based on solve outcome."""
        # Update logic

    def query(self, context):
        """Query network for guidance."""
        # Return relevant information
```

### 7.2 Integration Points

**On success**: Update in `src/orchestration/discovery.py`
**On failure**: Update in `src/learning/censor_network.py`
**Query during synthesis**: Hook in `src/synthesis/tier_synthesizer.py`

### 7.3 Decay Integration

Add to decay system in `scripts/progressive_teacher.py`:
```python
def apply_decay(self):
    # ... existing networks ...
    self.my_network.apply_decay(epoch=self.epoch)
```

---

## 8. Working with the Lexicon

### 8.1 Task Lexicon Operations

```python
from src.lexicon.task_lexicon import TaskLexicon

lexicon = TaskLexicon()
lexicon.load()

# Query similar tasks
similar = lexicon.get_similar_tasks(delta_vector, k=5)

# Store solved task
lexicon.store_task(
    task_id="abc123",
    signature=task_signature,
    decomposition=program,
    accuracy=1.0
)

# Get decomposition templates
templates = lexicon.get_decomposition_templates(query_structure)

lexicon.save()
```

### 8.2 Hub-Spoke Operations

```python
# Access super-primitive lexicon
hub_spoke = lexicon.super_primitive_lexicon

# Query for similar hub
hub = hub_spoke.find_hub(delta_signature)

# Register as spoke
hub_spoke.register_spoke(hub_id, task_id, program)
```

### 8.3 Lexicon Debugging

```bash
# Dump lexicon stats
python -c "
from src.lexicon.task_lexicon import TaskLexicon
lex = TaskLexicon()
lex.load()
print(f'Total tasks: {len(lex.tasks)}')
print(f'Hubs: {len(lex.super_primitive_lexicon.hubs)}')
"
```

---

## 9. Running the Teaching Loop

### 9.1 Basic Commands

```bash
# Run 5 epochs
./teach 5

# Simple mode (fixed settings)
./teach simple 5

# Check current state
./teach status
```

### 9.2 Teaching Phases

| Phase | Epochs | Focus |
|-------|--------|-------|
| 1 (Bootstrap) | 0-2 | Single-primitive solutions, chunks 1-2 |
| 2 (Group 1) | 3+ | Chunks 1-5 (100 tasks) |
| 3 (Group 2) | varies | Chunks 6-10 (100 tasks) |
| 4 (Group 3) | varies | Chunks 11-15 (100 tasks) |
| 5 (Group 4) | varies | Chunks 16-20 (100 tasks) |

### 9.3 Monitoring Progress

```bash
# View epoch health dashboard
./teach

# Check specific metrics
python -c "
import json
state = json.load(open('data/progressive_state.json'))
print(f'Phase: {state[\"phase\"]}')
print(f'Epoch: {state[\"epoch\"]}')
print(f'Solved: {state[\"tasks_solved\"]}')
"
```

### 9.4 State Management

```bash
# Backup current state
python src/archive_tool.py backup

# Restore from backup
python src/archive_tool.py restore backup_20260120

# Reset to phase 1
./teach reset 1

# Full reset (WARNING: clears all learned state)
./teach reset all
```

---

## 10. Working with Specialized Synthesizers (NEW)

### 10.1 BackwardsStacker (Shrinking Tasks)

**File**: `src/synthesis/backwards_stacker.py`

When to use: Task output is smaller than input (extraction likely).

```python
from src.synthesis.backwards_stacker import BackwardsStacker
from src.constraints.constraint_ledger import ConstraintLedger

stacker = BackwardsStacker(executor, constraint_ledger)
result = stacker.solve(training_pairs)

if result.success:
    print(f"Extraction found: {result.extraction_bbox}")
    print(f"Program: {result.program}")
```

**Debugging**: Check if output appears as exact subgrid in input first.

### 10.2 ObjectDispatcher (Multi-Object Tasks)

**File**: `src/synthesis/object_dispatcher.py`

When to use: Multiple objects with 1:1 correspondence.

```python
from src.synthesis.object_dispatcher import ObjectDispatcher

dispatcher = ObjectDispatcher(executor, constraint_ledger)
result = dispatcher.solve(training_pairs)

if result.success:
    print(f"Per-object program: {result.per_object_program}")
    print(f"Full program: {result.program}")  # Wrapped with foreach
```

**Debugging**: Verify object count matches between input/output for all pairs.

### 10.3 DAGCache Integration

**File**: `src/synthesis/dag_cache.py`

The cache is integrated into the pipeline automatically. To check cache effectiveness:

```python
from src.synthesis.dag_cache import DAGCache

cache = DAGCache(max_size=10000)
# ... after synthesis ...
print(f"Cache hits: {cache._hits}")
print(f"Cache misses: {cache._misses}")
print(f"Hit rate: {cache._hits / (cache._hits + cache._misses):.2%}")
```

### 10.4 D4 Augmented Retrieval

**File**: `src/synthesis/augmented_retrieval.py`

When standard lexicon lookup fails, try D4-augmented query:

```python
from src.synthesis.augmented_retrieval import AugmentedRetrieval

retrieval = AugmentedRetrieval(lexicon)
candidates = retrieval.retrieve(delta_encoding, top_k=10)

for candidate in candidates:
    print(f"Transform: {candidate.transform_name}")
    print(f"Score: {candidate.similarity}")
    print(f"Adjusted program: {candidate.program}")
```

### 10.5 Transductive Fallback

**File**: `src/synthesis/transductive_fallback.py`

**CRITICAL**: Only use as last resort. Results are NOT crystallizable.

```python
from src.synthesis.transductive_fallback import TransductiveFallback

fallback = TransductiveFallback()
result = fallback.generate(training_pairs, test_input)

# ALWAYS check source
assert result.source == 'transduction'
assert result.crystallizable == False  # NEVER true

if result.success:
    print(f"Strategy: {result.strategy}")
    print(f"Confidence: {result.confidence}")
    # DO NOT store this in lexicon or update learning networks
```

---

## 11. Working with the Holographic Sequence Resolver (NEW)

### 11.1 Understanding the Resolver

**File**: `src/synthesis/holographic_sequence_resolver.py`

The Holographic Sequence Resolver transforms "we have similar solutions in the lexicon" into "we know the likely structure of the solution." It extracts collective patterns from multiple retrieved solutions to infer positional constraints.

**Key Insight**: The naive approach tries similar solutions one-by-one. The resolver instead asks: "What do all 50 similar solutions have *in common*? Where do they *diverge*?"

### 11.2 Basic Usage

```python
from src.synthesis.holographic_sequence_resolver import get_holographic_sequence_resolver

resolver = get_holographic_sequence_resolver()

# Resolve structure for a task delta
result = resolver.resolve(
    delta=task_delta_vector,
    top_k=50  # Number of similar solutions to analyze
)

print(f"Estimated length: {result.estimated_length}")
print(f"Hard positions: {result.hard_positions}")  # {0: 'detect_objects', 3: 'recolor'}
print(f"Soft positions: {result.soft_positions}")  # {1: ['gravity', 'slide', 'translate'], 2: ['fill', 'flood_fill']}
```

### 11.3 Understanding the Output

The resolver produces three types of constraints:

**Hard Positions** (low entropy < 0.5):
- Near-unanimous agreement across similar solutions
- Primitive is FIXED for that position
- Example: 48/50 similar solutions start with `detect_objects`

**Soft Positions** (medium entropy 0.5-2.0):
- Multiple candidates with significant support
- Synthesis should try these candidates in probability order
- Example: Position 2 shows `gravity` (45%), `slide` (35%), `translate` (15%)

**Unconstrained Positions** (high entropy > 2.0):
- High variance across similar solutions
- Position requires task-specific inference
- Fall back to full primitive search for this position

### 11.4 Integration with Constraint Ledger

```python
from src.constraints.constraint_ledger import ConstraintLedger

# Resolve structure
result = resolver.resolve(delta, top_k=50)

# Merge into constraint ledger
ledger = ConstraintLedger()
result.update_ledger(ledger)

# Ledger now contains:
# - ledger.hard_positions: {0: 'detect_objects', ...}
# - ledger.soft_positions: {1: ['gravity', 'slide'], ...}
# - ledger.estimated_length: 4

# Synthesis uses ledger constraints
for pos, primitive in ledger.hard_positions.items():
    print(f"Position {pos} FIXED to: {primitive}")

for pos, candidates in ledger.soft_positions.items():
    print(f"Position {pos} candidates: {candidates}")
```

### 11.5 Understanding the Three Similarity Signals

The resolver uses three complementary similarity measures:

```python
# 1. Position-bound similarity (what goes WHERE)
#    Preserves order via position binding
seq_sim = resolver._seq_similarity(query, solution.position_bound)

# 2. Bag similarity (WHAT primitives appear)
#    Ignores order, just checks primitive presence
bag_sim = resolver._bag_similarity(query, solution.bag)

# 3. Bank fingerprint similarity (transformation FAMILY)
#    Which OTP banks are active (MOV/ROT/SCL/etc.)
bank_sim = resolver._bank_similarity(query.fingerprint, solution.fingerprint)

# Combined with configurable weights
total_sim = 0.5 * seq_sim + 0.3 * bag_sim + 0.2 * bank_sim
```

### 11.6 Debugging the Resolver

**Low consensus (everything is SOFT):**
```python
result = resolver.resolve(delta, top_k=50)
print(f"Average entropy: {result.avg_entropy:.2f}")

# If avg_entropy > 1.5, similar solutions are too diverse
# Try: increase top_k, or check if delta encoding is correct
```

**Wrong hard constraints:**
```python
# Check what solutions were retrieved
similar = resolver._retrieve_similar(delta, k=10)
for sol in similar:
    print(f"Task: {sol.task_id}, Program: {sol.program}")
    print(f"Similarity: {sol.combined_similarity:.3f}")

# If retrieved solutions are wrong, check:
# 1. Delta encoding (is it capturing the right transformation?)
# 2. Lexicon content (are similar tasks actually solved?)
```

**Resolver being bypassed:**
```python
# Check if resolver is active in the pipeline
from src.solver.canonical_pipeline import get_pipeline_config
config = get_pipeline_config()
print(f"Resolver enabled: {config.use_sequence_resolver}")
print(f"Min solutions for resolver: {config.min_solutions_for_resolver}")
```

### 11.7 When the Resolver Helps vs. Doesn't Help

**Resolver helps when:**
- Lexicon contains 10+ similar solved tasks
- Similar tasks share structural patterns
- Task is within the span of existing solutions

**Resolver doesn't help when:**
- Lexicon is sparse (< 5 similar solutions)
- Similar solutions have fundamentally different structures
- Task requires novel primitive combinations

**Fallback behavior:**
```python
result = resolver.resolve(delta, top_k=50)

if result.confidence < 0.3:
    # Resolver lacks confidence, use full search
    print("Resolver bypassed: insufficient evidence")
    # Fall back to tier_synthesizer or holographic_search

if len(result.hard_positions) == 0:
    # No hard constraints found
    print("Resolver found no structural consensus")
    # Soft positions may still help prioritize
```

---

## 12. Working with Phase 5: Fragment-Based Retrieval (NEW)

### 12.1 Understanding the Fragment Library

**File**: `src/lexicon/fragment_library.py`

The fragment library stores reusable program fragments as "basis vectors" for the solution manifold.

```python
from src.lexicon.fragment_library import get_fragment_library, FragmentLibrary

# Get or create the global library
library = get_fragment_library(load=True)

# Check library status
print(f"Total fragments: {len(library)}")
print(library.get_stats())
print(library.get_coverage_summary())
```

### 12.2 Adding Fragments from Solved Tasks

After a task is solved, fragments are extracted and added to the library:

```python
from src.lexicon.fragment_library import get_fragment_library

library = get_fragment_library()

# Add all fragments from a successful solution
program = ['rot90', 'vmirror', 'fill']  # The solved program
task_id = 'task_abc123'

added = library.add_from_program(program, task_id)
print(f"Added {added} new fragments")

# Save to disk
library.save()
```

### 12.3 Querying the Fragment Library

```python
from src.lexicon.fragment_library import get_fragment_library
from src.encoding.program_signature import get_program_signature_encoder

encoder = get_program_signature_encoder()
library = get_fragment_library()

# Encode a program as a query signature
query_program = ['rot90', 'recolor']
query_sig = encoder.encode(query_program)

# Query for similar fragments
matches = library.query(
    query_sig,
    fragment_type=None,  # Any type (or specify FragmentType.PREFIX, etc.)
    similarity_threshold=0.1,
    top_k=5
)

for match in matches:
    print(f"Fragment: {match.fragment.primitives}")
    print(f"Similarity: {match.similarity:.3f}")
    print(f"Bank overlap: {match.bank_overlap:.3f}")
```

### 12.4 Using the Compositional Retriever

**File**: `src/synthesis/compositional_retriever.py`

The compositional retriever is the main component that finds fragment compositions for new tasks:

```python
from src.synthesis.compositional_retriever import get_compositional_retriever

retriever = get_compositional_retriever()

# Retrieve composition candidates for a task delta
candidates = retriever.retrieve(
    delta=task_delta_vector,
    detection_context=detection_context,
    story_match='gravity_drop',  # Optional: story template name
    ledger=constraint_ledger,    # Optional: for filtering
    top_k=5
)

for candidate in candidates:
    print(f"Program: {candidate.composed_program}")
    print(f"Score: {candidate.overall_score:.3f}")
    print(f"Similarity: {candidate.similarity_to_delta:.3f}")
    print(f"Bank coverage: {candidate.bank_coverage:.3f}")
    print(f"Violations: {candidate.constraint_violations}")
```

### 12.5 Adapting Fragments to Tasks

**File**: `src/synthesis/fragment_adapter.py`

When a fragment matches but needs argument adjustment:

```python
from src.synthesis.fragment_adapter import get_fragment_adapter

adapter = get_fragment_adapter()

# Adapt a fragment with variations
for adapted in adapter.adapt(
    fragment=retrieved_fragment,
    training_pairs=training_pairs,
    ledger=constraint_ledger,
    max_variations=10
):
    print(f"Adaptation type: {adapted.adaptation_type}")
    print(f"Confidence: {adapted.confidence:.2f}")
    print(f"Program: {adapted.program}")
```

### 12.6 Tracking Convergence

**File**: `src/metrics/convergence_tracker.py`

Monitor the system's progress toward fragment-based solving maturity:

```python
from src.metrics.convergence_tracker import get_convergence_tracker

tracker = get_convergence_tracker(load=True)

# Get current phase
phase = tracker.get_current_phase()
print(f"Phase: {phase}")  # 'early', 'middle', or 'mature'

# Get comprehensive summary
summary = tracker.get_summary()
print(f"Phase: {summary['phase']}")
print(f"Latest retrieval solve rate: {summary['latest_metrics']['retrieval_solve_rate']:.1%}")
print(f"Message: {summary['message']}")

# Get trend analysis
trend = tracker.get_trend('retrieval_solve_rate', n_epochs=5)
print(f"Retrieval rate trend: {trend['trend']}")  # 'increasing', 'decreasing', 'stable'
```

### 12.7 Recording Metrics During Solving

```python
from src.metrics.convergence_tracker import get_convergence_tracker

tracker = get_convergence_tracker()

# During task solving:
tracker.record_task_attempt()
tracker.record_retrieval_attempt(success=True)

# On success via retrieval:
tracker.record_single_fragment_solve()  # or
tracker.record_multi_fragment_solve(n_fragments=3)

# On primitive search fallback:
tracker.record_primitive_search_fallback(solved=True)

# At end of epoch:
metrics = tracker.finalize_epoch(
    total_tasks=100,
    library_size=len(get_fragment_library())
)
print(f"Epoch {metrics.epoch}: {metrics.retrieval_solve_rate:.1%} retrieval solve rate")

tracker.save()
```

### 12.8 Super-Primitive Censor Network

**File**: `src/learning/super_primitive_censor.py`

Learn which fragment compositions fail consistently:

```python
from src.learning.super_primitive_censor import get_super_primitive_censor

censor = get_super_primitive_censor(load=True)

# Record a composition failure
censor.record_failure(
    fragment_ids=['frag_abc123', 'frag_def456'],
    bank_signature=0b00011010,  # Banks 1, 3, 4 active
    failure_reason="Verification failed on pair 2"
)

# Check suppression before retrieval
suppression = censor.get_suppression(fragment_ids, bank_signature)
if suppression > 0.3:
    print(f"Composition suppressed (strength={suppression:.2f})")

# Filter composition candidates
filtered = censor.filter_compositions(candidates, threshold=0.3)

# At end of epoch, apply decay
censor.decay_epoch(epoch=current_epoch)
censor.save()
```

### 12.9 Debugging Phase 5 Issues

**Low retrieval success rate:**
```python
# Check library coverage
library = get_fragment_library()
summary = library.get_coverage_summary()
print(f"Total fragments: {summary['total_fragments']}")
print(f"Banks covered: {summary['banks_covered']}")
print(f"Unique source tasks: {summary['unique_source_tasks']}")
```

**Compositions being filtered incorrectly:**
```python
# Check constraint ledger
print(f"Prohibited banks: {ledger.prohibited_banks}")
print(f"Vetoed primitives: {ledger.vetoed_primitives}")

# Check super-primitive censor
censor = get_super_primitive_censor()
print(censor.get_stats())
```

**Convergence not progressing:**
```python
tracker = get_convergence_tracker()
for metric in ['retrieval_solve_rate', 'primitive_fallback_rate', 'library_size']:
    trend = tracker.get_trend(metric, n_epochs=10)
    print(f"{metric}: {trend['trend']} ({trend['first']:.3f} → {trend['last']:.3f})")
```

---

*Document 2b of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Holographic Sequence Resolver workflow added; Phase 5 (Iterative Architecture) workflows added*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver workflows
- [[Orthogonal Ternary Projection]] -- OTP bank assignment and primitive registration
- [[Geometric Semantic Encoding]] -- Primitive and lexicon workflows
