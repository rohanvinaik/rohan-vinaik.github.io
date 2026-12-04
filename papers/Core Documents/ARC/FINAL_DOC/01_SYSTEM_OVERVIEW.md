---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# ARC System Overview

## A Constraint-Navigating Architecture for Visual Reasoning

**Version**: 2.0
**Date**: January 2026
**Purpose**: High-level introduction for newcomers to understand what this system is, why it exists, and how it approaches the problem of machine reasoning.

---

## 1. The Core Problem: Why ARC Matters

### 1.1 What is ARC?

The Abstraction and Reasoning Corpus (ARC) is a benchmark designed by Francois Chollet specifically to test *fluid intelligence*—the ability to solve novel problems through reasoning rather than pattern retrieval. Unlike benchmarks that reward memorization or statistical pattern matching, ARC tasks require:

- **Novel recombination**: Each task is unique; no amount of memorization helps
- **Few-shot learning**: Only 2-4 example input-output pairs per task
- **Spatial reasoning**: Grid-based transformations requiring geometric understanding
- **Compositionality**: Complex transformations built from simpler operations

Each ARC task presents a small number of training examples (input-output grid pairs) and asks the solver to predict the output for a held-out test input. The transformation rule is never stated explicitly—it must be inferred from examples.

### 1.2 Why Traditional AI Fails

Modern AI systems excel at *crystallized intelligence*—retrieving learned patterns from massive datasets. A language model can tell you the capital of France because it memorized this fact during training. But ARC tasks cannot be memorized: each task requires discovering a transformation rule from just a handful of examples, then applying that rule to a novel input.

The challenge is combinatorial. With hundreds of possible transformation primitives and tasks potentially requiring multiple sequential operations, exhaustive search faces an intractable O(n^k) explosion—where n is the number of primitives and k is the number of steps.

**The search space is astronomical**: 500 primitives with transformations up to 10 steps yields 500^10 ≈ 10^27 possibilities. No amount of compute makes brute-force viable.

### 1.3 What This System Demonstrates

This project demonstrates that fluid intelligence can emerge from principled constraint navigation rather than brute-force search or neural scaling. The system:

- Solves ARC tasks without language models, neural training, or exhaustive search
- Learns from experience, improving its performance over time
- Composes solutions from primitive operations that generalize across tasks
- Runs on a laptop in milliseconds per task

---

## 2. The Fundamental Insight: Elimination Over Enumeration

### 2.1 The Paradigm Shift

The core insight driving this architecture:

> **It is far easier to confidently exclude impossibilities than to directly identify solutions.**

Rather than searching through possibilities asking "is this the answer?", we ask "what can this definitely *not* be?" and eliminate entire families of candidates based on observable evidence.

### 2.2 The Monty Hall Analogy

The Monty Hall problem illustrates how elimination increases confidence in remaining options. When Monty opens a door revealing no prize, the probability of the unchosen door being correct jumps from 1/3 to 2/3.

This system exploits this principle systematically:

```
Initial state: 300+ primitives, uniform prior
Observation: COLOR bank shows zero activity in delta encoding
Inference: Eliminate ~60 color-related primitives
Remaining: ~240 primitives (20% reduction)

Second observation: ROTATION bank shows zero activity
Inference: Eliminate ~50 rotation/reflection primitives
Remaining: ~190 primitives (cumulative 37% reduction)

...continue until viable candidates remain...
```

Each observation eliminates families of primitives that *cannot* be the answer, concentrating probability mass on what remains.

**Critical Implementation Point**: These eliminations are **categorical**, not probabilistic. When a bank shows zero activity, the primitives in that family are removed from consideration entirely—they are not scored lower or deprioritized. The system does not "prefer" to avoid them; it **cannot** select them.

This distinction matters enormously. If elimination is treated as soft scoring (e.g., "color primitives get -10 points"), the search space remains large and the multiplicative narrowing effect is lost. If elimination is categorical ("color primitives are removed from the candidate set"), the search space shrinks exponentially with each eliminated bank.

### 2.3 The Informational Zero

In standard encoding schemes, zero means "absence of signal"—it's informationally empty. This system uses **sparse ternary vectors** where zero carries explicit meaning: "this dimension is definitively not relevant to this symbol."

This reframing is crucial. When a transformation's encoding shows zero activity in certain semantic banks, we can confidently eliminate entire families of primitives associated with those banks. Zero becomes a *positive assertion* of irrelevance, not a mere absence.

### 2.4 Complexity Reduction

This elimination-based approach transforms the complexity profile:

| Approach | Complexity | With 300 primitives, 5 steps |
|----------|------------|------------------------------|
| Exhaustive search | O(n^k) | 300^5 = 2.4 × 10^12 |
| Elimination-guided | O(k log n) | 5 × log(300) ≈ 40 |

The system doesn't find needles in haystacks—it burns away the hay until only needles remain.

---

## 3. The Four Pillars

The system rests on four conceptual pillars that work together to enable tractable constraint navigation:

```
┌──────────────────────────────────────────────────────────────┐
│                      THE FOUR PILLARS                        │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│         ┌───────────────────┐  ┌───────────────────┐         │
│         │        HDC        │  │      LEXICON      │         │
│         │  (Representation) │  │   (Experience)    │         │
│         │                   │  │                   │         │
│         │  8192-D vectors   │  │  Solved tasks as  │         │
│         │  encode what the  │  │  crystallized     │         │
│         │  transformation   │  │  knowledge for    │         │
│         │  IS and ISN'T     │  │  transfer         │         │
│         └───────────────────┘  └───────────────────┘         │
│                                                              │
│         ┌───────────────────┐  ┌───────────────────┐         │
│         │    SCALE×LENS     │  │       OTP         │         │
│         │   (Perception)    │  │   (Elimination)   │         │
│         │                   │  │                   │         │
│         │  4 scales × 5     │  │  8 semantic banks │         │
│         │  lenses = 20-cell │  │  enable family-   │         │
│         │  routing matrix   │  │  level pruning    │         │
│         └───────────────────┘  └───────────────────┘         │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### 3.1 Pillar 1: Hyperdimensional Computing (HDC)

HDC provides the representational foundation. Every transformation is encoded as an 8192-dimensional vector where:

- **Primitives** have characteristic signatures
- **Deltas** (input→output changes) encode *what transformed*, not what things look like
- **Similarity** between delta and primitive vectors guides search (cosine similarity acts as a compass)
- **Stacking** multiple training examples amplifies consistent features and blurs variance

The key insight: we encode *transformations*, not *appearances*. This makes the same rotation operation recognizable whether it's rotating a red square or a blue triangle.

**Implementation**: `src/encoding/delta_encoder.py`, `src/encoding/ground_symbols.py`

### 3.2 Pillar 2: The Lexicon (Crystallized Experience)

The lexicon stores solved tasks as reusable knowledge:

- Each solution produces an HDC signature capturing the transformation pattern
- Similar signatures suggest similar solutions (transfer learning)
- A hub-and-spoke architecture organizes solutions by archetype with variations

When encountering a new task, the system first checks: "Have I seen something like this before?" High-similarity matches enable direct adaptation; moderate similarity provides starting points; low similarity falls back to search.

**Implementation**: `src/lexicon/task_lexicon.py`, `src/lexicon/tier_lexicon.py`

### 3.3 Pillar 3: Scale×Lens Partitioning

Transformations operate at different scales and through different perceptual lenses:

| Scale | Description | Example Operations |
|-------|-------------|-------------------|
| PIXEL | Individual cells | Set color, flip bit |
| LOCAL | 3×3 neighborhoods | Edge detect, smooth |
| REGIONAL | Coherent objects | Move, fill, gravity |
| GLOBAL | Whole grid | Reflect, tile, symmetry |

| Lens | Description | Example Features |
|------|-------------|------------------|
| COLOR | Palette and distribution | Recolor, swap |
| SHAPE | Geometry and boundaries | Rotate, crop |
| TOPOLOGY | Connectivity and containment | Fill interior, connect |
| GESTALT | Figure-ground, symmetry | Complete pattern |
| RELATIONAL | Spatial relationships | Align, stack |

The 4×5 matrix creates 20 perceptual cells. Scale discrimination scores identify *where* transformation happens; lens analysis identifies *what kind* of transformation. This routing narrows search by 60-80% before synthesis begins.

**Implementation**: `src/otp/scale_lens.py`, `src/routing/semantic_router.py`

### 3.4 Pillar 4: Orthogonal Ternary Projection (OTP)

OTP partitions the 8192-dimensional HDC space into 8 semantic banks:

| Bank | Dimensions | Family | Example Primitives |
|------|------------|--------|-------------------|
| 0 | 0-1023 | MOVEMENT | translate, gravity, slide |
| 1 | 1024-2047 | ROTATION | rot90, mirror, transpose |
| 2 | 2048-3071 | SCALING | upscale, crop, tile |
| 3 | 3072-4095 | CREATION | copy, delete, spawn |
| 4 | 4096-5119 | COLOR | recolor, swap, fill |
| 5 | 5120-6143 | STRUCTURE | outline, connect, extend |
| 6 | 6144-7167 | CONDITIONAL | if_symmetric, foreach |
| 7 | 7168-8191 | COMPOSITION | sequence, chain, repeat |

When a transformation's delta encoding shows zero activity in a bank, all primitives in that family can be eliminated. This is the "informational zero" in action—silence in a bank is definitive evidence that those transformation types are not involved.

**Hard Constraint, Not Soft Score**: Bank zeros must be treated as **hard elimination constraints**, not as scoring penalties. When Bank 4 (COLOR) shows zero activity:
- ❌ Wrong: Score color primitives lower in candidate ranking
- ✅ Correct: Remove color primitives from candidate set entirely

The theoretical power of OTP comes from its multiplicative narrowing effect. If each bank has a 50% chance of being zero, and zeros eliminate 12% of primitives on average, then:
- 1 zero bank: 88% remain
- 3 zero banks: 68% remain
- 5 zero banks: 53% remain

This multiplicative narrowing only works if zeros are categorical. Soft scoring converts multiplication to addition, losing the exponential reduction.

**Implementation**: `src/otp/elimination.py`, `src/encoding/bank_metadata.py`

---

## 4. How the System Learns

### 4.1 The Teaching Loop

The system improves through experience via a teach-evaluate-learn cycle:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                          TEACHING PIPELINE                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│   ┌─────────┐     ┌────────────┐     ┌─────────┐     ┌──────────────┐      │
│   │  TASK   │────▶│   DELTA    │────▶│  ROUTE  │────▶│  SYNTHESIZE  │      │
│   │ (I/O)   │     │  ENCODE    │     │         │     │              │      │
│   └─────────┘     └────────────┘     └─────────┘     └──────────────┘      │
│                                                              │              │
│                                                              ▼              │
│   ┌─────────────────────────────────────────────────────────────────────┐  │
│   │                         EVALUATE                                    │  │
│   │                      (predicted vs expected)                        │  │
│   └─────────────────────────────────────────────────────────────────────┘  │
│                              │                                              │
│              ┌───────────────┼───────────────┐                             │
│              ▼               ▼               ▼                             │
│        ┌──────────┐   ┌──────────────┐  ┌──────────────┐                   │
│        │ SUCCESS  │   │  NEAR-MISS   │  │   FAILURE    │                   │
│        │  100%    │   │   >75%       │  │    <75%      │                   │
│        └────┬─────┘   └──────┬───────┘  └──────┬───────┘                   │
│             │                │                  │                           │
│             ▼                ▼                  ▼                           │
│     ┌─────────────┐  ┌────────────────┐  ┌─────────────┐                   │
│     │ CRYSTALLIZE │  │ ANALYZE ERROR  │  │ UPDATE      │                   │
│     │ to Lexicon  │  │ for repair     │  │ CENSORS     │                   │
│     └─────────────┘  └────────────────┘  └─────────────┘                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.2 Three Outcome Pathways

**Success (100% accuracy)**: The solution is crystallized into the lexicon. Learning networks are updated to reinforce the successful pattern: sequence transitions are strengthened, K-lines record co-occurring primitives, and the story network notes which narrative template succeeded.

**Near-Miss (>75% accuracy)**: The transformation is *almost* correct. The system analyzes the error—wrong parameters? wrong variant? wrong selector?—and attempts repair. Near-misses are valuable learning signals because they indicate the right transformation family was found.

**Failure (<75% accuracy)**: The approach didn't work. The censor network records this context-primitive pair to suppress future attempts. Censors implement *negative learning*: the system learns what NOT to try in similar situations.

### 4.3 The Learning Networks

Multiple specialized networks learn different aspects of the solution space:

| Network | What It Learns | Tier |
|---------|----------------|------|
| **Censor Network** | What NOT to try (negative learning) | A: Reactive |
| **Sequence Network** | Primitive transition probabilities | B: Sequential |
| **K-Lines** | Primitive co-occurrence clusters | C: Structural |
| **Story Network** | Narrative templates (perceive→transform→verify) | D: Orchestration |
| **Society of Mind** | Agent voting and consensus | D: Orchestration |

These networks operate at different timescales and abstraction levels, collectively building up the system's expertise.

**Implementation**: `src/learning/censor_network.py`, `src/learning/story_network.py`, `src/learning/agencies.py`, `src/patterns/sequence_network.py`, `src/learning/kline_store.py`

### 4.4 Memory Preservation

The system uses a two-tiered decay mechanism to balance plasticity with stability:

- **Tier 1 (Recent)**: Exponential decay at 3% per epoch (multiplier 0.97), floor at 0.8
- **Tier 2 (Mature)**: Linear decay at 0.1% per 10 epochs, hard floor at 0.4

The hard floor at 0.4 ensures rare-but-valid patterns are never completely forgotten. A pattern that worked once maintains minimum weight indefinitely, available for retrieval if similar situations arise.

---

## 5. System Capabilities

### 5.1 What the System Does

1. **Solves ARC tasks** by inferring transformation rules from examples
2. **Learns from experience** to improve performance over time
3. **Composes primitives** into multi-step solutions
4. **Transfers knowledge** between similar tasks via the lexicon
5. **Generates new primitives** when existing vocabulary is insufficient

### 5.2 Current Implementation Status

The system is fully operational with core components production-ready:

| Component | Status | File |
|-----------|--------|------|
| 150+ transformation primitives | Production | `src/transformation/primitives.py` |
| Stack-based executor | Production | `src/transformation/primitive_executor.py` |
| Delta encoding (HDC) | Production | `src/encoding/delta_encoder.py` |
| **Constraint Ledger** | **Production** | `src/constraints/constraint_ledger.py` |
| **Tier-1 Inference** | **Production** | `src/constraints/tier1_inference.py` |
| 23+ RED ALERT patterns | Production | `src/synthesis/naive_synthesizer.py` |
| Censor network | Production | `src/learning/censor_network.py` |
| Story network | Production | `src/learning/story_network.py` |
| Society of Mind agents | Production | `src/learning/agencies.py` |
| Scale×Lens routing | Production | `src/otp/scale_lens.py` |
| Tier synthesizer | Production | `src/synthesis/tier_synthesizer.py` |
| **BackwardsStacker** | **Production** | `src/synthesis/backwards_stacker.py` |
| **ObjectDispatcher** | **Production** | `src/synthesis/object_dispatcher.py` |
| **DAG Cache** | **Production** | `src/synthesis/dag_cache.py` |
| **D4 Augmented Retrieval** | **Production** | `src/synthesis/augmented_retrieval.py` |
| **Transductive Fallback** | **Production** | `src/synthesis/transductive_fallback.py` |
| **Program Signature Encoder** | **Production** | `src/encoding/program_signature.py` |
| **Fragment Extractor** | **Production** | `src/learning/fragment_extractor.py` |
| **Fragment Library** | **Production** | `src/lexicon/fragment_library.py` |
| **Delta Decomposer** | **Production** | `src/encoding/delta_decomposer.py` |
| **Compositional Retriever** | **Production** | `src/synthesis/compositional_retriever.py` |
| **Fragment Adapter** | **Production** | `src/synthesis/fragment_adapter.py` |
| **Super-Primitive Censor** | **Production** | `src/learning/super_primitive_censor.py` |
| **Convergence Tracker** | **Production** | `src/metrics/convergence_tracker.py` |

### 5.3 RED ALERT: O(1) Pattern Detection

For certain high-confidence patterns, the system bypasses search entirely:

- **Color mapping**: Consistent 1:1 color replacement detected → `recolor(from, to)`
- **Rotation**: Shape preserved with rotation → `rot90`, `rot180`, `rot270`
- **Mirror**: Reflection detected → `hmirror`, `vmirror`
- **Periodicity**: Repeating pattern → `tile(n, m)`
- **Gravity**: Objects at boundary after transformation → `gravity_drop(dir)`
- **Fill**: Interior regions filled → `flood_fill(color)`

When these patterns are detected with high confidence (>85%), the solution is returned immediately without search. This is "RED ALERT" detection—the system recognizes the transformation type instantly.

**Implementation**: `src/synthesis/naive_synthesizer.py` (Section 3: RED ALERT Detection, ~650 lines)

---

## 6. Constraint Ledger Architecture (IMPLEMENTED)

The **Constraint Ledger** (`src/constraints/constraint_ledger.py`) is the central enforcement mechanism that accumulates hard constraints during DETECT and flows through every subsequent stage:

```python
@dataclass
class ConstraintLedger:
    # === OTP Elimination State (HARD CONSTRAINTS) ===
    prohibited_banks: Set[int] = field(default_factory=set)
    active_banks: Set[int] = field(default_factory=lambda: set(range(8)))
    eliminated_primitives: Set[str] = field(default_factory=set)
    elimination_reasons: Dict[str, str] = field(default_factory=dict)

    # === Scale/Lens Routing (HARD ROUTING) ===
    scale_route: Optional[Scale] = None  # PIXEL/LOCAL/REGIONAL/GLOBAL
    lens_route: Optional[Lens] = None    # COLOR/SHAPE/TOPOLOGY/GESTALT/RELATIONAL

    # === Tier -1 Locked Arguments (MUST HONOR) ===
    locked_args: Dict[str, Any] = field(default_factory=dict)
    # Keys: 'motion_vector', 'color_mapping', 'scale_factor', 'symmetry_axis', 'background'

    # === Focus Window (MANDATORY for shrinking tasks) ===
    focus_bbox: Optional[Tuple[int, int, int, int]] = None
    is_shrinking_task: bool = False

    # === Vetoed Primitives ===
    vetoed_primitives: Set[str] = field(default_factory=set)
```

**Key Enforcement Methods**:
- `allows_primitive(name: str) -> bool` — Check if primitive passes ALL constraints
- `allows_bank(bank_id: int) -> bool` — Check if bank is not prohibited
- `get_allowed_primitives(all_primitives: List[str]) -> List[str]` — Filter candidate list

**Tier-1 Inference** (`src/constraints/tier1_inference.py`) populates `locked_args`:
- Motion detection → `locked_args['motion_vector']`
- Color mapping detection → `locked_args['color_mapping']`
- Scale factor detection → `locked_args['scale_factor']`
- Focus bbox detection → `focus_bbox`, `is_shrinking_task`

**Constraint Flow**: DETECT builds ledger → Tier1Inference populates locked_args → every subsequent stage calls `ledger.allows_primitive()` before generating candidates.

**Critical**: Constraints are **HARD gates**, not soft scores. Candidates violating the ledger are not generated, not deprioritized.

---

## 7. Specialized Synthesis Strategies (IMPLEMENTED)

The pipeline includes specialized synthesizers that activate based on task characteristics:

### 7.1 BackwardsStacker (Shrinking Tasks)

**File**: `src/synthesis/backwards_stacker.py`

**Trigger**: Scale route = REGIONAL AND output smaller than input

**Strategy**: Search BACKWARDS from output to find where in input it came from:
1. Scan all positions where output could be a subgrid of input
2. For exact matches → generate extraction program
3. For near-matches → extract + synthesize residual transformation

**Complexity reduction**: O(WH) instead of O(P^K) where WH is grid dimensions and P^K is primitive search space.

### 7.2 ObjectDispatcher (Multi-Object Tasks)

**File**: `src/synthesis/object_dispatcher.py`

**Trigger**: Multiple objects detected AND 1:1 correspondence preserved

**Strategy**: Find per-object transformation, wrap with `foreach`:
1. Detect objects in input and output
2. Match objects by position/color/shape similarity
3. Verify uniform per-object transformation across all pairs
4. Return `foreach(per_object_program)`

**Complexity reduction**: O(N × P^K) instead of O(P^(N×K)) for N objects.

### 7.3 DAGCache (Memoization)

**File**: `src/synthesis/dag_cache.py`

**Purpose**: Cache primitive execution results during search to avoid redundant computation.

**Key design decisions**:
- Uses tuple-of-tuples grid hashes (deterministic, exact)
- Does NOT use HDC signatures (approximate)
- Per-task cache cleared between tasks
- LRU eviction when exceeding max_size

### 7.4 AugmentedRetrieval (D4 Symmetry)

**File**: `src/synthesis/augmented_retrieval.py`

**Purpose**: Query lexicon with D4 symmetry variants to find rotated/reflected versions of known solutions.

**D4 Group (8 elements)**: identity, rot90, rot180, rot270, hmirror, vmirror, dmirror, cmirror

**Strategy**: Query with all 8 variants, UN-TRANSFORM returned programs to match original orientation.

### 7.5 TransductiveFallback (Last Resort)

**File**: `src/synthesis/transductive_fallback.py`

**Trigger**: Synthesis accuracy < 50% (all other approaches failed)

**CRITICAL CONSTRAINTS**:
- Results are **NEVER crystallizable** (never enter lexicon)
- Results do **NOT update** learning networks
- Marked with `source='transduction'`

**Strategies**: Direct pattern matching, color voting, template overlay.

---

## 8. Phase 5: Iterative Architecture (IMPLEMENTED)

Phase 5 implements the "solutions as basis vectors" architecture described in 05_CONCEPTUAL_BASIS.md Part VII-B. This enables compositional fragment retrieval where solved tasks become reusable transformation lenses.

### 8.1 Core Concept

As the system solves tasks, each solution is decomposed into fragments and stored in a fragment library. Future tasks can be solved by:
1. Retrieving similar fragments from the library
2. Composing fragments to match the task delta
3. Adapting arguments using the constraint ledger
4. Falling back to primitive search only when retrieval fails

**Key Insight**: The fragment library is a growing basis for the solution manifold. As more tasks are solved, "solving" transforms from "search" into "recognition."

### 8.2 Phase 5 Components

| Component | File | Purpose |
|-----------|------|---------|
| **ProgramSignatureEncoder** | `src/encoding/program_signature.py` | Encode programs as HDC vectors (presence/sequential/transition/bank components) |
| **FragmentExtractor** | `src/learning/fragment_extractor.py` | Decompose solutions into prefix/suffix/chunk/complete fragments |
| **FragmentLibrary** | `src/lexicon/fragment_library.py` | Store/retrieve fragments with O(1) bank-based indexing |
| **DeltaDecomposer** | `src/encoding/delta_decomposer.py` | Decompose task deltas by OTP bank partition |
| **CompositionalRetriever** | `src/synthesis/compositional_retriever.py` | Find fragment compositions matching delta |
| **FragmentAdapter** | `src/synthesis/fragment_adapter.py` | Adapt retrieved fragments to task context |
| **SuperPrimitiveCensorNetwork** | `src/learning/super_primitive_censor.py` | Program-level negative learning |
| **ConvergenceTracker** | `src/metrics/convergence_tracker.py` | Track progress toward mature phase |

### 8.3 Pipeline Integration

Phase 5 adds two stages to the pipeline:

```
DETECT → ... → [RETRIEVE] → LEXICON → ... → VERIFY → [CRYSTALLIZE] → LEARN
                    ↑                                       ↑
           CompositionalRetriever                  FragmentExtractor
```

**RETRIEVE (before LEXICON)**: CompositionalRetriever attempts fragment-based solving:
- Decomposes delta by bank partition
- Queries library for matching fragments
- Composes fragments in story-guided order
- Returns composition candidates if similarity > threshold

**CRYSTALLIZE (after VERIFY)**: FragmentExtractor decomposes successful solutions:
- Extracts prefix fragments (lengths 1-3)
- Extracts suffix fragments (lengths 1-3)
- Extracts chunk fragments (lengths 2-4)
- Stores complete program as fragment
- Updates library indices

### 8.4 Convergence Phases

The system progresses through three phases based on retrieval success rate:

| Phase | Retrieval Solve Rate | Characteristics |
|-------|---------------------|-----------------|
| **Early** | < 30% | Building library, mostly primitive search |
| **Middle** | 30-60% | Library has coverage, mixed approaches |
| **Mature** | > 60% | Most tasks solved via retrieval |

**Convergence Indicators**:
- Retrieval success rate increasing
- Primitive search fallback decreasing
- Library growth rate decreasing (coverage approaching)
- Censor triggers decreasing (fewer false matches)

### 8.5 Fragment Types

| Type | Definition | Extracted Lengths |
|------|------------|-------------------|
| **complete** | Full program | All primitives |
| **prefix** | First N primitives | 1, 2, 3 |
| **suffix** | Last N primitives | 1, 2, 3 |
| **chunk** | Any contiguous subsequence | 2, 3, 4 |

### 8.6 The Linear Combination Principle

In HDC space, the compositional property holds:
```
bundle(F1.sig, F2.sig, ..., Fk.sig) ≈ delta
```

This means we can find fragments whose signatures COMPOSE to match the task delta. The retriever implements this via:
1. Single-fragment match (exact retrieval, fast path)
2. Bank-based decomposition (one fragment per active bank)
3. Two-fragment composition (ordered by story network)

---

## 9. Debugging Guide

### Common Symptoms and Solutions

| Symptom | Likely Cause | Where to Look |
|---------|--------------|---------------|
| Task fails with 0% accuracy | OTP eliminating correct family | Check `delta_encoder.py`, verify bank assignments |
| Correct primitive tried, wrong args | Missing arg generation | Add to `src/synthesis/arg_generation.py` |
| Near-miss stuck at 75-99% | Repair not OTP-gated on residual | Check `near_miss_analyzer.py` |
| Synthesis timeout | Search space too large | Verify OTP elimination is working |
| Shape mismatch (wrong dimensions) | Extraction not prioritized | Add extraction to detection phase |
| Lexicon returns nothing | Signature normalization drift | Check signature computation |

### Diagnostic Commands

```bash
# Debug single task
python scripts/debug_single_task.py <task_id> --verbose

# Check delta encoding
python -c "
from src.encoding.delta_encoder import DeltaEncoder
from src.utils.arc_loader import load_task
task = load_task('<task_id>')
enc = DeltaEncoder()
result = enc.encode_transformation(task['train'][0])
print(f'Active banks: {result.active_banks}')
print(f'Zeroed banks: {result.zeroed_banks}')
"

# Verify OTP elimination
python scripts/debug_otp_elimination.py --task <task_id>
```

---

## 10. How to Navigate This Documentation

This System Overview is part of the 7-document suite:

| # | Document | Purpose | Read When |
|---|----------|---------|-----------|
| 00 | PIPELINE_FIX_CONTEXT | Cold-start LLM onboarding | First thing at session start |
| 01 | **SYSTEM_OVERVIEW** (this) | Engineering execution guide | Understanding how system works |
| 02a | REFERENCE_FILES | File locations, internal structure | Working with code |
| 02b | REFERENCE_WORKFLOWS | End-to-end task workflows | "How do I do X?" |
| 03 | PRIMITIVES | Transformation operations and tiers | Understanding primitives |
| 04 | EPOCH_SYSTEM | Learning loop and memory | Understanding learning |
| 05 | CONCEPTUAL_BASIS | HDC, OTP, theory | Understanding "why" (for papers) |
| 06 | MASTER_ARCHITECTURE | Complete technical diagrams | Full system visualization |
| 07 | DOCUMENTATION_ROADMAP | Problem→document routing | Finding specific info |

---

## 11. Key Concepts Glossary

| Term | Definition |
|------|------------|
| **ARC** | Abstraction and Reasoning Corpus—the benchmark being solved |
| **Delta** | The encoded difference between input and output: Δ = Encode(Output) - Encode(Input) |
| **HDC** | Hyperdimensional Computing—8192-D vectors for semantic representation |
| **OTP** | Orthogonal Ternary Projection—8-bank elimination mechanism |
| **Primitive** | Atomic transformation operation (rotate, recolor, fill, etc.) |
| **Decomposition** | Sequence of primitives that implements a transformation |
| **Lexicon** | Storage of solved task signatures and decompositions |
| **Scale** | Perceptual granularity: PIXEL, LOCAL, REGIONAL, GLOBAL |
| **Lens** | Perceptual modality: COLOR, SHAPE, TOPOLOGY, GESTALT, RELATIONAL |
| **Censor** | Suppression rule learned from failures |
| **K-Line** | Cluster of frequently co-occurring primitives |
| **Story** | Narrative template mapping perception to transformation |
| **RED ALERT** | High-confidence pattern enabling O(1) solution |
| **Constraint Ledger** | Central constraint state enforcing OTP elimination, routing, locked args |
| **Tier-1 Inference** | Pre-synthesis argument detection (motion, color, scale, focus) |
| **BackwardsStacker** | Extraction-first synthesis for shrinking tasks |
| **ObjectDispatcher** | Per-object synthesis with foreach wrapping |
| **DAGCache** | Memoization cache for primitive execution |
| **Transductive Fallback** | Last-resort output generation (non-crystallizable) |
| **Fragment** | Reusable program fragment (prefix/suffix/chunk/complete) |
| **Fragment Library** | Basis vector library storing fragments by HDC signature |
| **Program Signature** | HDC encoding of a program capturing transformation semantics |
| **Compositional Retriever** | Component that finds fragment compositions matching task delta |
| **Super-Primitive** | Crystallized solution functioning as a reusable transformation lens |
| **Convergence Tracker** | Metrics tracking progress toward fragment-based solving maturity |

---

## 12. Getting Started

To begin working with the system:

1. **Read the Reference Files** (02a_REFERENCE_FILES.md) for directory structure and key files
2. **Explore the primitives** in `src/transformation/primitives.py` (~6,500 lines, 150+ operations)
3. **Run the teaching loop** via `./teach 5` to see learning in action
4. **Check the lexicon** in `data/task_lexicon.json` for solved task signatures

For theoretical depth, proceed to Document 05 (CONCEPTUAL_BASIS). For technical architecture, proceed to Document 06 (MASTER_ARCHITECTURE).

---

*Document 01 of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Phase 5 (Iterative Architecture) documented*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- Elimination-based constraint navigation
- [[Geometric Semantic Encoding]] -- Primitive decomposition foundations
