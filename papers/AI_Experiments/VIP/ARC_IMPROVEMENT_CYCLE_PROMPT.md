---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework]
---

# ARC Solver Iterative Improvement Prompt

---

## TL;DR — Critical Path (If Context Limited)

**Read this if nothing else:**

1. **State 0 First** — Reset all `data/*.json` before debugging primitives
2. **Don't Hallucinate** — If diagnostics fail, fix instrumentation (Priority Zero)
3. **Dimension 8192** — All HDC vectors must match basis dimension
4. **Verify Storage** — Crystallization can fail silently; confirm data persists
5. **Batch Ops** — Use `batch_*` functions, not loops
6. **3-Guess Fallback** — "Candidates: 1" is ideal, but flat profiles get 3 tries
7. **No Hacky Fixes** — Declare NO-OP if architectural limit reached

---

## Agent Compatibility & Configuration

### Supported Agents

| Agent | Plan Mode | Configuration |
|-------|-----------|---------------|
| **Claude Code** | Native (`Shift+Tab`) | Default settings work |
| **Gemini CLI** | Via GEMINI.md or `/plan` | Add system prompt file |
| **Google Antigravity** | Native (Plan/Fast toggle) | Use "Plan Mode" for this prompt |
| **Codex CLI** | Prompt-based | Include plan instruction |
| **Aider/Cline** | Prompt-based | Include plan instruction |

### Required Agent Capabilities

Before starting, verify your agent can:
```
□ Read files from local filesystem
□ Execute bash/shell commands  
□ Write/modify files
□ Maintain context over 5000+ tokens
□ Follow multi-step instructions without drift
□ Handle structured output formats
```

### Agent-Specific Setup

**Claude Code:**
```bash
# No special setup needed
# Use Shift+Tab to enter Plan Mode before executing
```

**Gemini CLI:**
```bash
# Create ~/.gemini/GEMINI.md with:
# "You are in Plan Mode. Analyze and plan before executing. 
#  Do not modify files until plan is approved."
```

**Google Antigravity:**
```
1. Open workspace at /Users/rohanvinaik/ARC
2. Select "Plan Mode" (not Fast Mode) in agent settings
3. Set Terminal Policy to "Review" or "Agent Decides"
4. Paste this prompt in the agent chat
5. Agent will generate Plan Artifact before executing
```

**Cross-Platform Notes:**
- **macOS/Linux:** Commands work as written
- **Windows:** Replace `rm -f` with `del /f`, use backslash paths
- **Antigravity:** Handles path translation automatically

---

## Critical Constraints (Read First)

These constraints apply throughout the entire improvement cycle:

1. **Always run from State 0** when debugging primitives or encodings
2. **Never hallucinate diagnostics** — if analysis scripts fail, fix instrumentation first
3. **Verify crystallization** — confirm solutions are actually stored, not silently dropped
4. **Maintain dimension 8192** — all HDC vectors must match basis dimension
5. **"Candidates tried: 1"** is the goal, but 3-guess fallback exists for flat profiles
6. **No hacky workarounds** — if a fix is out of scope, declare NO-OP and document why

---

## Instructions

**First, analyze and plan. Then, execute.**

Use your planning capabilities to analyze the full project architecture before implementing any changes. Read the reference documents, trace the pipeline, understand the integration points, then create a detailed implementation plan. Only after the plan is reviewed should you proceed to execute changes.

Plan out, then execute, the full suite of fixes discoverable by analyzing the error profiles/mismatch in the implementation of the project code against the analysis provided here in a manner in alignment with the core ideas outlined in these documents:

**Reference Documents:**
- Core Theory: `/Users/rohanvinaik/rohan-vinaik.github.io/papers/AI_Experiments/VIP/ARC_CORE_INSIGHT_REPOSITORY.md`
- System Walkthrough: `/Users/rohanvinaik/rohan-vinaik.github.io/papers/AI_Experiments/VIP/ARC_SYSTEM_WALKTHROUGH_v3.0.md`

**Core Principle:** "Deduce, don't search." Goal is "Candidates tried: 1" via Holographic Constraint Collapse.

---

## No-Op Protocol

If the Diagnostic Analysis reveals that the error profile matches a known "Hard Limit" of the current architecture, explicitly state:

```
NO-OP DECLARATION
─────────────────
Reason: [Specific architectural limitation]
Affected Tasks: [task_ids]
Required Change: [What would fix it]
Scope: [Why this is out of scope for current cycle]
Recommendation: [Defer to cycle N / requires architectural change / etc.]
```

**Do not implement hacky workarounds** that technically "fix" the test but violate the architecture. Examples:
- Hardcoding task-specific logic
- Bypassing HDC routing for special cases
- Adding primitives that don't integrate with learning networks

---

## Analysis Failure Protocol (Priority Zero)

**If diagnostic scripts fail to run or produce malformed output:**

```
PRIORITY ZERO: FIX INSTRUMENTATION
──────────────────────────────────
Status: Diagnostic scripts failed
Error: [actual error message]
Action: Fix logging/instrumentation BEFORE any primitive work

Do NOT:
- Hallucinate diagnostic data to satisfy output format
- Proceed with optimization based on guessed metrics
- Skip diagnostics and go straight to implementation

MUST:
1. Identify which script failed and why
2. Fix the script or its dependencies
3. Re-run diagnostics successfully
4. Only then proceed with analysis
```

This takes absolute precedence. Bad diagnostics lead to wrong fixes.

---

## IMPORTANT: Run From State 0 (Ground Zero)

**For proper primitive and encoding debugging, always run from State 0:**

```
STATE 0: GROUND ZERO
────────────────────
• Lexicon: EMPTY
• Learning Networks: EMPTY or UNIFORM
• Primitives: 283 built-in DSL operations
• Learned Primitives: NONE
• Censors: EMPTY
• Stories: BUILT-IN ONLY
→ Use for: True tabula rasa experiments, primitive debugging
```

**Why State 0?** Learning networks can mask primitive bugs. A broken primitive might still "work" if learned priors route around it. State 0 tests pure HDC similarity + RED ALERTs + primitives with no learned compensation.

**Reset and Run Naive (macOS/Linux):**
```bash
# Reset to State 0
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

# Run naive discovery
python3 run_discovery.py --mode naive --max-tasks 50 --max-length N --timeout T
```

**Reset (Windows PowerShell):**
```powershell
Remove-Item data\*.json -Force -ErrorAction SilentlyContinue
Write-Host "Reset to STATE 0 (Ground Zero)"
python run_discovery.py --mode naive --max-tasks 50 --max-length N --timeout T
```

**What State 0 Testing Reveals:**
- Primitive implementation bugs
- HDC encoding issues
- RED ALERT detection gaps
- RPN serialization errors
- Parameter inference failures
- Routing/partition mismatches

**Cycle Pattern:** After implementing fixes, always re-run from State 0 to verify primitive correctness before testing with learning networks enabled.

---

## Multi-Guess Strategy

The competition allows **3 guesses per test task**. The system supports this:

**Primary Goal:** "Candidates tried: 1" — perfect routing produces single correct answer

**Fallback (Flat Profile):** When confidence is low or profile has high variance:
```python
# In synthesis, if routing_confidence < 0.4 or score_gap < 0.15:
#   Generate up to 3 candidate decompositions
#   Rank by: HDC similarity, physics constraints, censor network
#   Return top 3 as guesses
```

**When to use multi-guess:**
- Routing confidence < 0.4
- Top-2 primitive score gap < 0.15 (flat profile)
- Multiple RED ALERTs fire with similar strength
- Cross-pair variance is high

**Track in diagnostics:** How many tasks required multi-guess vs single-shot?

---

## Pre-Flight Logic Check

Before writing implementation code, verify:

### 1. Import Cycles
Will adding this primitive class create a cycle?
```
Common cycles to avoid:
- primitive_registry.py ↔ perception_primitives.py
- basis.py ↔ encoding/*.py
- naive_synthesizer.py ↔ primitive_executor.py
```

### 2. Type Safety
| Context | Expected Type | Common Mistake |
|---------|---------------|----------------|
| HDC space | `SparseVector` | Using dense `np.ndarray` |
| Pixel space | `np.ndarray` | Using DSL tuple format |
| DSL execution | `tuple[tuple[int]]` | Using numpy array |
| Serialization | `int`, `str`, `list` | Using `np.int64`, `np.ndarray` |

### 3. Dimension Integrity
```python
# VERIFY: All new vectors have dimension 8192
assert new_vector.dimension == 8192, f"Dimension mismatch: {new_vector.dimension}"
assert new_vector.dimension == self.basis.dimension
```

**Common bug:** New primitives defaulting to wrong dimensions or dense vectors, breaking `bank_aware_dot` optimization.

### 4. Serialization Safety
Can the arguments be serialized to JSON for `task_lexicon.json`?
```python
# BAD: np.int64 doesn't serialize
{"color": np.int64(5)}  # Fails

# GOOD: Convert to native Python types
{"color": int(5)}  # Works
```

---

## Diagnostic Analysis Requirements

**Every cycle MUST include a complete diagnostic analysis of integration test output.**

### 1. Routing & Confidence Analysis

For each task in the test run, capture and analyze:

```
ROUTING ANALYSIS
────────────────
Task ID | Scale | Lens | Confidence | Top Primitive | Score | Result
--------|-------|------|------------|---------------|-------|--------
abc123  | PIXEL | COLOR| 0.87       | recolor       | 0.92  | SOLVED
def456  | REGIONAL| TOPO| 0.34      | hmirror       | 0.41  | FAILED
ghi789  | OBJECT| SHAPE| 0.12       | (none)        | 0.08  | TIMEOUT
```

**Key Metrics:**
- **Routing Confidence:** Delta encoding's partition discrimination score
- **Top Primitive Score:** HDC similarity between delta and best primitive
- **Score Gap:** Difference between #1 and #2 primitive (discrimination)

**Routing Health Indicators:**
| Confidence | Interpretation | Action |
|------------|----------------|--------|
| > 0.7 | Strong routing | Trust the partition |
| 0.4 - 0.7 | Moderate | Check if correct partition |
| < 0.4 | Weak routing | Likely wrong partition or missing primitive |

### 2. Timeout Failure Analysis

**Timeouts are NOT random failures.** They indicate specific pathologies:

```
TIMEOUT ANALYSIS
────────────────
Task ID | Time | Candidates Tried | Last Phase | Bottleneck
--------|------|------------------|------------|------------
ghi789  | 30s  | 847              | Phase 8    | Substitution loop
jkl012  | 30s  | 2               | Phase 1    | Vector similarity (slow)
mno345  | 30s  | 12              | Phase 2    | Color mutation explosion
```

**Timeout Categories:**

| Pattern | Signal | Root Cause | Fix |
|---------|--------|------------|-----|
| **Search Explosion** | Candidates > 500 | Weak routing, no constraints | Add RED ALERT, improve routing |
| **Slow Similarity** | Candidates < 10, still timeout | Non-JIT paths, no batch | Enable Numba, use batch ops |
| **Phase Stuck** | Single phase consumes time | Unbounded search in phase | Add phase-level timeouts |
| **Parameter Inference** | Right primitive, wrong args | Repeated retries with params | Fix unbinding logic |
| **Missing Early Exit** | High-confidence match ignored | RED ALERT not triggering | Fix detection logic |

**Extract from timeout tasks:**
1. Which phase consumed the most time?
2. How many candidates were tried?
3. What was the routing confidence?
4. Was there a partial match (high similarity but wrong)?
5. What primitives were tried repeatedly?

### 3. Failure Mode Classification

After each run, classify ALL failures:

```
FAILURE CLASSIFICATION
──────────────────────
Category              | Count | Example Tasks      | Priority
----------------------|-------|--------------------|---------
Vocabulary Gap        | 5     | abc, def, ghi      | HIGH
Routing Failure       | 8     | jkl, mno, pqr      | HIGH  
Timeout (Explosion)   | 3     | stu, vwx           | MEDIUM
Timeout (Slow Path)   | 2     | yza, bcd           | LOW
Parameter Inference   | 4     | efg, hij           | MEDIUM
Composition Depth     | 2     | klm, nop           | LOW
```

### 4. RED ALERT Effectiveness

Track RED ALERT performance:

```
RED ALERT ANALYSIS
──────────────────
Detection Type        | Triggered | Led to Solve | False Positive
----------------------|-----------|--------------|----------------
Geometric Transform   | 12        | 11 (92%)     | 1
Color Mapping         | 8         | 6 (75%)      | 2
Position Shift        | 5         | 5 (100%)     | 0
Topology Preserved    | 3         | 2 (67%)      | 1
Many-to-One Color     | 2         | 2 (100%)     | 0
```

**RED ALERT Health:**
- Triggered but didn't solve → Detection is correct, primitive is wrong/missing
- Should have triggered, didn't → Detection logic gap
- False positive → Over-sensitive detection

### 5. Partition Distribution

Analyze which Scale×Lens partitions are being used:

```
PARTITION USAGE
───────────────
Scale    | Lens     | Tasks Routed | Solve Rate | Avg Confidence
---------|----------|--------------|------------|----------------
PIXEL    | COLOR    | 15           | 80%        | 0.72
PIXEL    | SHAPE    | 3            | 33%        | 0.45
REGIONAL | COLOR    | 8            | 62%        | 0.58
REGIONAL | TOPOLOGY | 12           | 75%        | 0.68
OBJECT   | GESTALT  | 2            | 0%         | 0.21
```

**Imbalanced partitions indicate:**
- Missing primitives in low-solve-rate partitions
- Incorrect routing (tasks going to wrong partition)
- Underdeveloped encoding for that lens

### 6. Multi-Guess Analysis

Track single-shot vs multi-guess performance:

```
GUESS ANALYSIS
──────────────
Strategy      | Tasks | Solved | Rate
--------------|-------|--------|------
Single-shot   | 35    | 28     | 80%
Multi-guess   | 15    | 9      | 60%
  - Guess 1   |       | 5      | 33%
  - Guess 2   |       | 3      | 20%
  - Guess 3   |       | 1      | 7%
```

**Insights:**
- High multi-guess rate → Routing needs improvement
- Guess 2/3 succeeding → Close but not quite, parameter inference issue
- Multi-guess failing → Wrong primitive space entirely

---

## Performance Optimization Features

The codebase has extensive performance optimizations that MUST be utilized:

### Numba JIT Acceleration
**Files:** `src/vectors.py`, `src/utils/numba_ops.py`

```python
# Warmup at startup (avoids cold-start latency)
from src.utils.numba_ops import NumbaWarmer
NumbaWarmer.warmup()  # Pre-compiles all JIT functions

# Key optimized functions:
grid_similarity_fast()           # O(H×W) pixel comparison
cosine_similarity_batch()        # Parallel batch cosine (BLAS-optimized)
batch_color_replace_check_parallel()  # Test multiple color swaps
multi_scale_similarity()         # 4-level similarity pyramid
```

**Verification:** Check `NUMBA_AVAILABLE` flag. If False, using slow fallbacks.

### HDC Vector Optimizations
**File:** `src/vectors.py`

| Feature | Speedup | Usage |
|---------|---------|-------|
| `SparseVector` | 10-100x | Ternary vectors (0, +1, -1) |
| `bank_aware_dot()` | ~8x | Skips 87.5% of comparisons |
| `SparseVectorCache` | 5-10x | Batch similarity with BLAS |
| `_sparse_dot_jit()` | 3-5x | Numba-optimized intersection |

```python
# Use bank-aware operations
vec1.bank_aware_cosine(vec2)  # Auto-skips if banks differ

# Use cache for repeated queries
cache = SparseVectorCache(dimension=8192, capacity=1000)
cache.add("key", sparse_vec)
similarities = cache.batch_cosine(query)  # Single BLAS call
top_k = cache.get_top_k(query, k=10)
```

### HDC Integrity Check
```python
# Add to any new primitive or encoding:
def verify_hdc_integrity(vector: SparseVector, context: str = ""):
    assert vector.dimension == 8192, f"Dimension mismatch in {context}: {vector.dimension}"
    assert isinstance(vector, SparseVector), f"Type mismatch in {context}: {type(vector)}"
    assert vector.bank is not None or vector.nnz == 0, f"Missing bank assignment in {context}"
```

### Stack-Based Execution (RPN)
**Files:** `src/dsl/stack_executor.py`, `src/transformation/primitive_executor.py`

- Decompositions execute as RPN stack operations
- 38 GRID_PRIORITY primitives have direct implementations (bypass DSL)
- Macro system for compound primitives:

```python
executor.register_macro("HMIRROR_ROT90", ["HMIRROR", "ROT90"])
```

### Batch Operations
**File:** `src/utils/numba_ops.py`

```python
# Instead of loop:
# for pair in color_pairs: check_one(pair)

# Use batch:
match_flags, similarities = batch_color_replace_check_parallel(
    grid, target, color_pairs  # Nx2 array
)
```

### Two-Tiered Decay (Never Forget)
**File:** `src/patterns/sequence_network.py`

| Tier | Range | Rate | Purpose |
|------|-------|------|---------|
| Tier 1 | 1.0 → 0.8 | 3% per epoch | Recent learning (fast adaptation) |
| Tier 2 | 0.8 → 0.4 | 0.1% per 10 epochs | Mature knowledge (slow decay) |

**Hard floor at 0.4** — learned patterns never fully decay.

### Performance Verification Checklist

Before running evaluation:
```bash
# 1. Check Numba availability
python3 -c "from src.utils.numba_ops import NUMBA_AVAILABLE; print(f'Numba: {NUMBA_AVAILABLE}')"

# 2. Warmup JIT (add to startup)
python3 -c "from src.utils.numba_ops import NumbaWarmer; NumbaWarmer.warmup(); print('Warmed')"

# 3. Check SparseVector cache usage
python3 -c "from src.vectors import SparseVectorCache; print('Cache available')"

# 4. Verify bank-aware operations
python3 -c "from src.vectors import SparseVector; v=SparseVector.zeros(8192); print(f'Bank-aware: {hasattr(v, \"bank_aware_dot\")}')"
```

---

## System State Awareness

Check current system state:

```bash
python3 -c "
import os, json
def check(path, name):
    if os.path.exists(path):
        try:
            data = json.load(open(path))
            print(f'  ✓ {name}: {len(data) if isinstance(data, (list, dict)) else \"exists\"}')
            return True
        except: return True
    print(f'  ✗ {name}: missing'); return False

print('State check:')
lex = check('data/task_lexicon.json', 'Lexicon')
seq = check('data/sequence_network.json', 'Sequence')
lp = check('data/learned_primitives.json', 'Learned Prims')
print(f'STATE: {0 if not lex else 1 if not seq else 2 if not lp else 3}')
"
```

**States:** 0=Ground Zero, 1=Lexicon Seeded, 2=Networks Taught, 3=Ontology Expanded

**State Transition Scripts:**
| Transition | Script |
|------------|--------|
| Any → 0 | `rm data/*.json` (see full reset above) |
| 0 → 1 | `python3 scripts/populate_lexicon_with_deltas.py` |
| 1 → 2 | `python3 scripts/save_learned_to_networks.py` |
| 2 → 3 | `python3 auto_improve.py --tasks arc2` |

---

## Execution Guidelines

### Timeout Handling
Ensure testing runs have sufficient time per task. **If the script times out, don't just keep re-trying it.** Extract useful information from truncated output to guide better estimates.

### Primitive Integration
New primitives must be **fully integrated** into:
- The lexicon system
- The HDC architecture (basis vectors)
- The learning network systems (all tiers)
- The DSL/RPN/stack-based execution pipeline
- The primitive executor (GRID_PRIORITY if direct implementation)

### Learning Network Wiring
The learning networks are populated by training runs. Ensure the pipeline:
- Utilizes **constraint narrowing** (RED ALERTs, variance suppression, topology preservation) to guide learning
- Properly **crystallizes** successes to ALL networks (see Crystallization section)
- Feeds failures to the **Censor Network**

### Progressive Complexity
**Increase max-length and timeout with each cycle:**

```
Cycle 1:  --max-length 2  --timeout 30
Cycle 2:  --max-length 3  --timeout 45
...
Current:  --max-length N  --timeout T
Next:     --max-length N+1 --timeout T+15
```

---

## Key Pipeline Files

| Component | File |
|-----------|------|
| Main Pipeline | `src/orchestration/v6_integration.py` |
| Naive Synthesizer | `src/synthesis/naive_synthesizer.py` |
| Delta Encoder | `src/encoding/delta_encoder.py` |
| Primitive Executor | `src/transformation/primitive_executor.py` |
| Perception/PIR | `src/transformation/perception_primitives.py` |
| 10-Phase Repair | `src/inference/brute_force.py` |
| Society of Mind | `src/learning/agencies.py` |
| Numba Ops | `src/utils/numba_ops.py` |
| HDC Vectors | `src/vectors.py` |
| Basis | `src/basis.py` |

---

## Error Profile Analysis

Categorize failures from analysis output:

| Category | Signal | Action |
|----------|--------|--------|
| **Vocabulary Gap** | RED ALERT fires, no solution | Add primitive |
| **Composition Depth** | Partial match, needs higher L | Increase max_length or add compound |
| **Parameter Inference** | Correct primitive, wrong params | Fix unbinding/inference |
| **Routing Failure** | Low confidence, wrong partition | Fix delta channels |
| **Missing RED ALERT** | Pattern exists, not detected | Add PIR detection |
| **Performance Bottleneck** | Slow tasks, timeouts | Use batch ops, check Numba |

---

## Tiered Network Architecture

Ensure changes respect the tiered network structure:

**Tier A: Reactive (O(1))**
- `src/learning/censor_network.py` → `data/censor_network.json`
- `src/learning/dreaming.py` → `data/fix_registry.json`

**Tier B: Sequential (Within-Decomposition)**
- `src/patterns/scale_aware_sequence.py` → `data/sequence_network.json`
- `src/learning/cross_scale_sequence.py` → `data/cross_scale_sequence.json`

**Tier C: Structural (Cross-Decomposition)**
- `src/patterns/klines.py` → `data/klines.json`
- `src/learning/primitive_stats.py` → `data/primitive_stats.json`

**Tier D: Orchestration (Meta)**
- `src/learning/story_network.py` → `data/story_network.json`
- `src/learning/agencies.py` → `data/agency_weights.json`

---

## Crystallization Requirements

On SUCCESS, update ALL networks:
```python
# Tier D
story_network.learn(experience, success=True)

# Tier C
klines.reinforce(program)
hub_registry.add_solution(task_id, program)
primitive_stats.observe_successes(program, scale, lens)

# Tier B
sequence_network.observe_successful_sequence(program)
cross_scale_network.learn(experience, success=True)

# Tier A
censor_network.learn(experience, success=True)  # Weaken censors
fix_registry.maybe_record_fix(result)
```

On FAILURE, update censors:
```python
censor_network.learn(experience, success=False)  # Strengthen suppressions
```

### Crystallization Verification

**After crystallization, verify storage actually succeeded:**

```python
# Verify K-Line storage
stored = klines.retrieve(program_signature)
assert stored is not None, f"K-Line storage failed for {program_signature}"

# Verify Hub Registry
entry = hub_registry.get(task_id)
assert entry is not None, f"Hub registry storage failed for {task_id}"

# Verify Sequence Network
transitions = sequence_network.get_transitions(program[0])
assert len(transitions) > 0, f"Sequence network update failed"
```

**Common silent failures:**
- Serialization errors with `np.int64` or custom types
- Key collisions in JSON storage
- File permission issues on `data/*.json`

---

## 10-Phase Repair Pipeline

When RED ALERTs and direct matching fail, repair attempts run in cost order:

| Phase | Name | Cost | Purpose |
|-------|------|------|---------|
| 0 | Registry Lookup | O(1) | Check FixRegistry antibodies |
| 1 | Vector Analogy | O(K) | HDC-rank primitives |
| 2 | Color Mutations | O(C²) | Try color swaps |
| 3 | Sibling Swaps | O(S) | HMIRROR↔VMIRROR etc |
| 4 | Post-Processing | O(P) | Append rotations |
| 5 | Speculative Spokes | O(L) | Known Spoke lookup |
| 6 | Learned Color Repairs | O(R) | Color patterns |
| 7 | Temporal Probing | O(T) | Insert at position |
| 8 | Substitution | O(N×P) | Replace primitives |
| 9 | Append/Prepend | O(P) | Add at boundaries |
| 10 | Scale Operations | O(S) | UPSCALE, TILE, etc |

**Early exit on success. Failed attempts feed Censor Network.**

---

## Latent Feature Verification

Many features may not trigger during debugging (RED ALERTs catch solutions first), but must work in the real pipeline:

| Feature | Verify | Test Method |
|---------|--------|-------------|
| Delta Factorization | SparseVector type compat | Unit test with multi-step task |
| Gradient Pruning | Error magnitude calc | Force L>1 task |
| Censor Suppression | .query() returns weights | Check after failures |
| Story Network | Template encoding | Query with known PIR |
| K-Line Retrieval | Storage/retrieval | Check after crystallization |
| Two-Tiered Decay | 0.4 hard floor | Decay test over epochs |
| ComplexityModel | Profile extraction | Predict on varied tasks |
| Physics Constraints | Adjustment scoring | Check primitive scores |
| Society of Mind | Agency deliberation | Check recommendations |
| Numba JIT | NUMBA_AVAILABLE flag | Import check |
| SparseVectorCache | Batch cosine | Cache hit rate |
| Bank-Aware Dot | Skip ratio | Profile cross-bank queries |
| Multi-Guess | Fallback activation | Force low-confidence task |

**Verification approach:**
1. Unit tests for isolated exercise
2. Forced activation (bypass RED ALERTs)
3. Type compatibility checks
4. Integration smoke tests
5. Performance profiling

---

## Primitive Integration Checklist

For each new primitive:
```
□ 1. src/primitives/[category]_primitives.py — Implementation
□ 2. src/primitives/primitive_registry.py — Register with metadata
□ 3. src/basis.py — Add HDC basis vector (dimension=8192, bank assigned)
□ 4. src/transformation/primitive_executor.py — GRID_PRIORITY if needed
□ 5. src/routing/semantic_router.py — Scale×Lens partition
□ 6. src/lexicon/tiers.py — PRIMITIVE_PHYSICS_MAP entry
□ 7. tests/test_primitives.py — Unit test
□ 8. Verify: primitive in self.registry.primitives
□ 9. Verify: RED ALERT detection if applicable
□ 10. Verify: RPN serialization handles argument types (JSON-safe)
□ 11. Verify: Macro registration if compound primitive
□ 12. Verify: Bank assignment via infer_bank() is correct
□ 13. Verify: No import cycles introduced
□ 14. Verify: Type safety (SparseVector vs np.ndarray)
```

---

## Regression Testing

Before committing:
```bash
python3 -m pytest tests/ -v
python3 run_discovery.py --max-tasks 20 --timeout 15  # Quick smoke test
```

**Verification scripts:**
```bash
python3 check_primitives.py                    # Primitive loading/execution
python3 reproduction_verification.py           # Solution reproducibility
python3 audit_transformation_consistency.py    # Transformation behavior
```

---

## Cross-Agent Validation Matrix

After each improvement cycle, verify the prompt works correctly:

| Check | Claude Code | Gemini CLI | Antigravity |
|-------|-------------|------------|-------------|
| Plan Mode activated | ✓ (Shift+Tab) | ✓ (GEMINI.md) | ✓ (Plan toggle) |
| Diagnostics generated | [ ] | [ ] | [ ] |
| NO-OP protocol followed | [ ] | [ ] | [ ] |
| Output format complete | [ ] | [ ] | [ ] |
| State 0 reset performed | [ ] | [ ] | [ ] |
| Crystallization verified | [ ] | [ ] | [ ] |

**If an agent fails any check:**
1. Note which section was ignored/misunderstood
2. Consider adding emphasis or repetition for that section
3. Test with simplified instructions if context overload suspected

---

## Expected Output Format

```
Implementation Complete - Summary

═══════════════════════════════════════════════════════════════════════════════
INSTRUMENTATION STATUS
═══════════════════════════════════════════════════════════════════════════════

Diagnostic Scripts: [PASSED / FAILED]
- run_discovery.py: [✓/✗]
- check_primitives.py: [✓/✗]
- Logging output: [valid/malformed/missing]

If FAILED: See "Analysis Failure Protocol" — fix instrumentation before proceeding.

═══════════════════════════════════════════════════════════════════════════════
DIAGNOSTIC ANALYSIS
═══════════════════════════════════════════════════════════════════════════════

ROUTING ANALYSIS
────────────────
Task ID   | Scale    | Lens     | Confidence | Top Primitive | Score | Result
----------|----------|----------|------------|---------------|-------|--------
[task_id] | [scale]  | [lens]   | [0.XX]     | [primitive]   | [0.XX]| [status]
...

Routing Health: [X]% high confidence, [Y]% moderate, [Z]% weak
Average Confidence: [0.XX]
Partitions with <50% solve rate: [list]

TIMEOUT ANALYSIS
────────────────
Task ID   | Time  | Candidates | Last Phase | Bottleneck Type
----------|-------|------------|------------|----------------
[task_id] | [Xs]  | [N]        | Phase [N]  | [category]
...

Timeout Breakdown:
- Search Explosion: [N] tasks
- Slow Similarity: [N] tasks  
- Phase Stuck: [N] tasks
- Parameter Inference: [N] tasks

FAILURE CLASSIFICATION
──────────────────────
Category              | Count | Example Tasks        | Priority
----------------------|-------|----------------------|---------
Vocabulary Gap        | [N]   | [task1, task2, ...]  | [H/M/L]
Routing Failure       | [N]   | [task1, task2, ...]  | [H/M/L]
Timeout (Explosion)   | [N]   | [task1, task2, ...]  | [H/M/L]
...

RED ALERT ANALYSIS
──────────────────
Detection Type        | Triggered | Led to Solve | False Positive | Missed
----------------------|-----------|--------------|----------------|-------
Geometric Transform   | [N]       | [N] ([X]%)   | [N]            | [N]
Color Mapping         | [N]       | [N] ([X]%)   | [N]            | [N]
...

PARTITION DISTRIBUTION
──────────────────────
Scale    | Lens     | Tasks Routed | Solve Rate | Avg Confidence
---------|----------|--------------|------------|----------------
[scale]  | [lens]   | [N]          | [X]%       | [0.XX]
...

MULTI-GUESS ANALYSIS
────────────────────
Strategy      | Tasks | Solved | Rate
--------------|-------|--------|------
Single-shot   | [N]   | [N]    | [X]%
Multi-guess   | [N]   | [N]    | [X]%
  - Guess 1   |       | [N]    | [X]%
  - Guess 2   |       | [N]    | [X]%
  - Guess 3   |       | [N]    | [X]%

═══════════════════════════════════════════════════════════════════════════════
IMPLEMENTATION SUMMARY
═══════════════════════════════════════════════════════════════════════════════

Results
| Metric                     | Before | After        |
|----------------------------|--------|--------------|
| Regression Tests           | X/X    | X/X (100%)   |
| Integration Test (State 0) | XX.X%  | XX.X%        |
| New primitives working     | X/X    | X/X (list)   |
| Current max-length         | N      | N+1          |
| System State               | 0      | 0            |
| Numba Status               | ✓/✗    | ✓            |
| Avg Routing Confidence     | 0.XX   | 0.XX         |
| Timeout Rate               | X%     | X%           |
| Multi-Guess Rate           | X%     | X%           |

Changes Implemented
Phase 1: [Component] ([file])
- [Change description]

Pre-Flight Checks Performed
- Import cycles: [None found / Fixed X]
- Type safety: [Verified / Fixed X]
- Dimension integrity: [All 8192 / Fixed X]
- Serialization: [JSON-safe / Fixed X]

Crystallization Verification
- K-Lines stored: [N] new entries
- Hub Registry: [N] new solutions
- Sequence Network: [N] new transitions
- Silent failures: [None / Fixed X]

Error Pattern Analysis (from diagnostics above)
| Pattern              | Tasks            | Gap                    | Fix Applied
|----------------------|------------------|------------------------|-------------
| [Pattern signature]  | [task IDs]       | [Missing capability]   | [Yes/No/NO-OP]

NO-OP Declarations (if any)
| Tasks        | Reason                    | Deferred To
|--------------|---------------------------|-------------
| [task_ids]   | [architectural limit]     | Cycle [N]

Latent Feature Status
| Feature              | Triggered? | Verified? | Issues Found           |
|----------------------|------------|-----------|------------------------|
| Delta Factorization  | No         | Yes       | [Issue or None]        |
| Numba JIT            | Yes        | Yes       | None                   |
| Multi-Guess Fallback | Yes        | Yes       | None                   |
...

Performance Notes
- Numba warmup: [X ms]
- Avg task time: [X ms]
- Batch ops used: [Y/N]
- Bank-aware skip rate: [X]%

═══════════════════════════════════════════════════════════════════════════════
NEXT PHASE OPTIMIZATION TARGETS
═══════════════════════════════════════════════════════════════════════════════

Based on diagnostic analysis:

1. **Routing Improvements**
   - Partition [X] has low confidence ([0.XX]) → [specific fix]
   - [N] tasks misrouted to wrong lens → [specific fix]

2. **Timeout Fixes**
   - [N] tasks stuck in Phase [X] → Add phase timeout / improve [component]
   - Search explosion in [task_ids] → Add RED ALERT for [pattern]

3. **Missing Primitives** (from Vocabulary Gap analysis)
   - Pattern: [signature] → Add primitive: [name]
   - Pattern: [signature] → Add primitive: [name]

4. **RED ALERT Gaps**
   - [N] tasks should trigger [detection_type] but don't → Fix in [file]

5. **Performance Bottlenecks**
   - [component] not using batch ops → Refactor to use [function]
   - [N] tasks hitting slow path → Enable [optimization]

6. **Multi-Guess Optimization**
   - [N] tasks solved only on guess 2/3 → Improve [routing/parameter inference]

Recommended Next Improvements (Priority Order)
1. [Specific primitive or enhancement] — addresses [N] failures
2. [Specific primitive or enhancement] — addresses [N] failures
3. [Specific primitive or enhancement] — addresses [N] failures

Next Cycle Parameters
--max-length X --timeout Y
```

---

## Anti-Patterns (Critical — Review Before Each Cycle)

**Planning & Execution:**
- ❌ Executing changes without planning first
- ❌ Re-running timeouts hoping for different results
- ❌ Implementing hacky workarounds instead of declaring NO-OP
- ❌ Hallucinating diagnostics when scripts fail

**Integration:**
- ❌ Adding primitives without full integration checklist
- ❌ Creating import cycles between modules
- ❌ Type mismatches (SparseVector vs np.ndarray vs tuple)
- ❌ Dimension mismatches (must be 8192)
- ❌ Non-JSON-serializable arguments (np.int64, np.ndarray)

**Testing:**
- ❌ Testing only at State 3 (learning networks mask primitive bugs)
- ❌ Not resetting to State 0 before debugging primitives
- ❌ Skipping regression tests
- ❌ Not verifying crystallization actually stored data

**Performance:**
- ❌ Using loop-based operations when batch versions exist
- ❌ Skipping Numba warmup (causes cold-start latency)
- ❌ Not using bank-aware dot products (wastes 87.5% of comparisons)
- ❌ Creating SparseVectors without proper bank assignment
- ❌ Increasing timeout instead of fixing routing/encoding

**Architecture:**
- ❌ Breaking "Candidates tried: 1" on previously-solved tasks
- ❌ Forgetting to increment max-length
- ❌ Not wiring primitives into learning network feedback
- ❌ Not updating ALL tiered networks on crystallization
- ❌ Forgetting PRIMITIVE_PHYSICS_MAP entry for new primitives
- ❌ Adding compound primitives without macro registration

**Diagnostics:**
- ❌ Skipping diagnostic analysis before planning next phase
- ❌ Treating all timeouts the same (different root causes)
- ❌ Ignoring low-confidence routing as "good enough"
- ❌ Not tracking RED ALERT effectiveness
- ❌ Not analyzing multi-guess vs single-shot performance

---

## Quick Reference Card

**Copy this to agent context if main prompt is too long:**

```
ARC IMPROVEMENT QUICK REFERENCE
───────────────────────────────
1. STATE 0 FIRST: rm data/*.json before debugging
2. DON'T HALLUCINATE: Fix broken scripts, don't fake output
3. DIM 8192: All HDC vectors must match basis
4. VERIFY STORAGE: Crystallization fails silently
5. BATCH OPS: Use batch_*, not loops
6. 3 GUESSES OK: Flat profiles get multi-guess fallback
7. NO HACKS: Declare NO-OP if limit reached

KEY FILES:
- Pipeline: src/orchestration/v6_integration.py
- Synthesis: src/synthesis/naive_synthesizer.py
- Executor: src/transformation/primitive_executor.py
- Vectors: src/vectors.py (SparseVector, bank_aware_dot)
- Numba: src/utils/numba_ops.py (NumbaWarmer.warmup())

DIAGNOSTIC MUST-HAVES:
- Routing confidence per task
- Timeout breakdown (explosion vs slow path)
- RED ALERT effectiveness
- Multi-guess vs single-shot rate
```

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
