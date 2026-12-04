---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, FDSC Framework, Multi-Scale Lens Architecture]
---

# ARC Solver System Audit & Performance Improvement Prompt

**Purpose**: Guide an LLM coding agent through a systematic audit of the ARC Solver system, applying performance engineering principles from Jeff Dean and Sanjay Ghemawat while preserving the core architectural invariants.

---

## Preamble: Core Architecture (DO NOT MODIFY)

The following architectural elements are **invariant** and must be preserved:

1. **Delta Encoding**: `Δ = Encode(output) - Encode(input)` for transformation matching
2. **HDC Basis Vectors**: 8192-dimensional hyperdimensional computing vectors
3. **10-Phase Discovery Pipeline**: Ordered phases 0-10 with early exit on success
4. **Five Learning Networks**: Fix Registry, Sequence Network, K-Lines, Society of Mind, Primitive Stats
5. **Crystallization Loop**: Every success updates all networks
6. **Scale × Lens Partitioning**: 4 Scales × 4 Lenses = 16 partitions
7. **Two-Tiered Memory Decay**: Fast adaptation (3%/epoch) → Slow crystallization (0.1%/10 epochs), floor at 0.4
8. **Hub-Spoke Lexicon Hierarchy**: Archetype → Strategy → Hub → Spoke

---

## Section 1: Estimation Analysis

### 1.1 Back-of-Envelope Profiling

Before making any changes, estimate the computational profile of these critical paths:

**Task A: Profile the Main Solve Pipeline**

```
For a single task solve with K=10 candidates:

1. Delta Encoding Stage:
   - HDC encoding: ??? ops per grid cell
   - 4 Scales × 4 Lenses = 16 partition encodings
   - Estimated cost: ??? ns per training pair

2. Lexicon Lookup (Barbie Match):
   - Signatures in lexicon: ~400
   - Cosine similarity: O(8192) per comparison
   - Fuzzy routing: queries ~3-5 partitions
   - Estimated cost: ??? ns

3. Decomposition Execution:
   - RPN stack machine per candidate
   - Average decomposition length: ~3-5 primitives
   - Estimated cost: ??? ns per candidate

4. 10-Phase Repair (if needed):
   - Phase 0 (Registry): O(1) hash lookup
   - Phase 1 (Analogy): O(P) for ~283 primitives
   - Phase 2 (Color Mutations): O(C²) for 10 colors
   - ...through Phase 10
   - Estimated worst-case: ??? ms
```

**Action Items**:
- [ ] Instrument the pipeline to collect actual timing data for each stage
- [ ] Compare against estimates—identify discrepancies > 2x
- [ ] Create a reference table of operation costs for the system

### 1.2 Critical Path Identification

Using the timing data, answer:

1. What percentage of total solve time is spent in:
   - Delta encoding?
   - Lexicon matching?
   - Candidate execution?
   - Repair pipeline?

2. For failed tasks, where is time being wasted?

3. What's the distribution of solve methods? (Direct match vs. Phase N repair)

---

## Section 2: API & Interface Audit

### 2.1 Bulk API Opportunities

**Principle**: "Provide bulk ops to reduce expensive API boundary crossings"

**Audit Targets**:

```python
# Current: Individual signature lookups in task_lexicon.py
for sig in signatures:
    similarity = cosine_similarity(query, sig.delta_vector)

# Potential Bulk API:
def bulk_similarity(query: np.ndarray, signatures: List[TaskSignature]) -> np.ndarray:
    """Compute all similarities in one vectorized operation."""
    delta_matrix = np.stack([s.delta_vector for s in signatures])
    return delta_matrix @ query / (norms * query_norm)
```

**Check these files for bulk API opportunities**:
- [ ] `src/lexicon/task_lexicon.py` - Signature matching
- [ ] `src/patterns/scale_aware_sequence.py` - Transition probability lookups
- [ ] `src/patterns/klines.py` - Co-occurrence pattern retrieval
- [ ] `src/integration/decomposition_executor.py` - Batch execution
- [ ] `src/encoding/delta_encoder.py` - Multi-pair encoding

### 2.2 View Types and Allocation Avoidance

**Principle**: "Prefer view types for function arguments"

**Audit**:
```python
# Bad: Copying lists/arrays
def process_decomposition(decomposition: List[str]) -> Grid:
    local_copy = list(decomposition)  # Unnecessary copy
    ...

# Good: Accept iterables, avoid copying
def process_decomposition(decomposition: Sequence[str]) -> Grid:
    for primitive in decomposition:  # Direct iteration
        ...
```

**Check for**:
- [ ] Functions that copy input arrays unnecessarily
- [ ] Repeated `.tolist()` or `list()` calls
- [ ] String concatenation in loops (use `"".join()`)
- [ ] Numpy array copies where views suffice

### 2.3 Pre-allocated Arguments

**Principle**: "Allow higher-level callers to pass in pre-computed data"

**Example in ARC System**:
```python
# Current: scale_context computed fresh each time
def fuzzy_lookup(training_pairs, top_k=10):
    scale_context = ScaleContext.from_pairs(training_pairs)  # Computed every call
    ...

# Improved: Accept pre-computed context
def fuzzy_lookup(training_pairs, top_k=10, scale_context: Optional[ScaleContext] = None):
    if scale_context is None:
        scale_context = ScaleContext.from_pairs(training_pairs)
    ...
```

**Audit targets**:
- [ ] `ScaleContext` computation in routing
- [ ] Partition weight calculations
- [ ] Delta vector computations (cache across training pairs?)

---

## Section 3: Algorithmic Improvements

### 3.1 Complexity Analysis

**Audit each component for algorithmic efficiency**:

| Component | Current Complexity | Target | Notes |
|-----------|-------------------|--------|-------|
| Lexicon Lookup | O(N × D) | O(log N) or O(1) | D=8192 dims |
| Phase 1 Vector Analogy | O(P × D) | O(P) with caching | P=283 primitives |
| Phase 8 Substitution | O(N × P) | O(N × log P) | Could use ranked pruning |
| K-Line Retrieval | O(K) | O(1) amortized | With proper indexing |
| Fuzzy Routing | O(P × 16) | O(P × k) | k << 16 active partitions |

### 3.2 Index Structure Improvements

**For Lexicon (`src/lexicon/task_lexicon.py`)**:

Consider Approximate Nearest Neighbor (ANN) structures:
```python
# Current: Brute-force similarity
def find_similar(query_delta, k=10):
    scores = [(sig, cosine_sim(query_delta, sig.delta)) for sig in all_signatures]
    return sorted(scores, key=lambda x: -x[1])[:k]

# Improved: Use FAISS or Annoy for ANN search
import faiss

class IndexedLexicon:
    def __init__(self, signatures):
        self.index = faiss.IndexFlatIP(8192)  # Inner product = cosine for normalized
        self.index.add(np.stack([s.delta_vector for s in signatures]))
    
    def find_similar(self, query_delta, k=10):
        distances, indices = self.index.search(query_delta.reshape(1, -1), k)
        return [(self.signatures[i], d) for i, d in zip(indices[0], distances[0])]
```

**Trade-off analysis**:
- FAISS adds dependency but provides O(log N) lookup
- For N=400, may not be necessary—profile first
- For N=10,000+ (with learned primitives), becomes essential

### 3.3 Algorithm Substitutions

**Phase 2 Color Mutations**:
```python
# Current: O(C²) for all color pairs
for c1 in colors:
    for c2 in colors:
        if c1 != c2:
            try_swap(c1, c2)

# Improved: Use Color Network priors to order
# Only try top-K most likely swaps based on Hebbian weights
likely_swaps = color_network.get_top_swaps(pred_colors, target_colors, k=10)
for c1, c2 in likely_swaps:
    result = try_swap(c1, c2)
    if result.success:
        return result  # Early exit
```

---

## Section 4: Memory Representation

### 4.1 Data Structure Compaction

**HDC Vectors** (`src/basis.py`):
```python
# Current: float64 (8 bytes per dimension)
# 8192 dims × 8 bytes = 65,536 bytes per vector

# Options:
# 1. float32 (32,768 bytes) - minimal accuracy loss for cosine
# 2. int8 quantization (8,192 bytes) - requires careful normalization
# 3. Binary HDC (1,024 bytes) - significant but manageable accuracy loss
```

**Audit questions**:
- [ ] What precision is actually needed for similarity ranking?
- [ ] Can we use lower precision for storage and upcast for computation?
- [ ] Profile memory usage of lexicon with 10,000+ signatures

### 4.2 Inlined Storage for Hot Paths

**TaskSignature**:
```python
# Current (hypothetical):
@dataclass
class TaskSignature:
    task_id: str
    delta_vector: np.ndarray  # Separate allocation
    decomposition: List[str]  # Separate allocation
    metadata: Dict[str, Any]  # Separate allocation

# Improved: Single contiguous structure
class CompactSignature:
    __slots__ = ('task_id', 'delta_vector', 'decomposition', 'scale', 'lens', 'confidence')
    
    def __init__(self, ...):
        # Use numpy structured array for delta + metadata
        pass
```

### 4.3 Indices Instead of Pointers

**For Primitive References**:
```python
# Current: String references
decomposition = ["HMIRROR", "ROT90", "FILL_ENCLOSED"]

# Improved: Integer indices into primitive table
PRIMITIVE_TABLE = {0: "HMIRROR", 1: "VMIRROR", 2: "ROT90", ...}
REVERSE_TABLE = {"HMIRROR": 0, "VMIRROR": 1, "ROT90": 2, ...}

decomposition = [0, 42, 283]  # Compact, faster comparison
```

**Benefits**:
- Faster equality checks (int vs string)
- Smaller memory footprint
- Can use numpy arrays for vectorized operations

---

## Section 5: Reduce Allocations

### 5.1 Reuse Temporary Objects

**In the 10-Phase Pipeline**:
```python
# Bad: Create new grids in each phase
def phase_2_color_mutations(input_grid, target):
    for c1, c2 in color_pairs:
        result = apply_color_swap(input_grid, c1, c2)  # New allocation each time
        if matches(result, target):
            return result

# Good: Reuse scratch buffer
def phase_2_color_mutations(input_grid, target, scratch_grid=None):
    if scratch_grid is None:
        scratch_grid = np.empty_like(input_grid)
    
    for c1, c2 in color_pairs:
        apply_color_swap_inplace(input_grid, c1, c2, out=scratch_grid)
        if matches(scratch_grid, target):
            return scratch_grid.copy()  # Only copy on success
```

**Audit targets**:
- [ ] `decomposition_executor.py` - Stack machine operations
- [ ] `brute_force.py` - Phase iteration
- [ ] `delta_encoder.py` - Intermediate computations

### 5.2 Container Pre-sizing

```python
# Bad: Growing list dynamically
candidates = []
for sig in signatures:
    if sig.similarity > threshold:
        candidates.append(sig)

# Good: Pre-allocate based on expected size
candidates = [None] * estimated_count
count = 0
for sig in signatures:
    if sig.similarity > threshold:
        candidates[count] = sig
        count += 1
candidates = candidates[:count]

# Even better for numpy:
similarities = np.empty(len(signatures), dtype=np.float32)
for i, sig in enumerate(signatures):
    similarities[i] = compute_similarity(sig)
mask = similarities > threshold
return signatures[mask], similarities[mask]
```

### 5.3 Object Pooling for Hot Objects

**For Grid objects used in execution**:
```python
class GridPool:
    def __init__(self, max_size=100):
        self.pool = []
        self.max_size = max_size
    
    def acquire(self, shape):
        if self.pool:
            grid = self.pool.pop()
            if grid.shape == shape:
                grid.fill(0)
                return grid
        return np.zeros(shape, dtype=np.int8)
    
    def release(self, grid):
        if len(self.pool) < self.max_size:
            self.pool.append(grid)
```

---

## Section 6: Avoid Unnecessary Work

### 6.1 Fast Paths for Common Cases

**In V6Pipeline.solve()**:
```python
def solve(self, task):
    # FAST PATH 1: Check if task_id is already solved in lexicon
    if task.task_id in self.solved_cache:
        return self.solved_cache[task.task_id]
    
    # FAST PATH 2: Single-primitive tasks (very common)
    if self._try_single_primitive(task):
        return result
    
    # FAST PATH 3: Exact match in lexicon (no repair needed)
    exact_match = self.lexicon.exact_lookup(task.delta_signature)
    if exact_match and self._verify(exact_match, task):
        return self._crystallize_and_return(exact_match)
    
    # SLOW PATH: Full pipeline
    return self._full_pipeline_solve(task)
```

**Identify additional fast paths**:
- [ ] Tasks with identical input/output (identity transform)
- [ ] Tasks already seen with known solutions
- [ ] Single training pair tasks with high-confidence matches

### 6.2 Precomputation

**Static Precomputation** (done once at import/initialization):
```python
# In basis.py - precompute normalized basis vectors
BASIS_VECTORS_NORMALIZED = BASIS_VECTORS / np.linalg.norm(BASIS_VECTORS, axis=1, keepdims=True)

# In primitives - precompute primitive categories
PRIMITIVE_CATEGORIES = {
    "color": frozenset(["REPLACE_COLOR", "SWAP_COLORS", "FILL", ...]),
    "geometric": frozenset(["HMIRROR", "VMIRROR", "ROT90", ...]),
    "structural": frozenset(["UPSCALE", "CROP", "TILE", ...]),
}

# Precompute primitive compatibility matrix
PRIMITIVE_FOLLOWS_MATRIX = precompute_transition_compatibility()
```

**Dynamic Precomputation** (per-task, computed once):
```python
class TaskContext:
    """Precomputed properties for a task, computed once and reused."""
    
    def __init__(self, task):
        # Compute once, use everywhere
        self.colors_in_input = self._extract_colors(task.input)
        self.colors_in_output = self._extract_colors(task.output)
        self.color_delta = self.colors_in_output - self.colors_in_input
        self.grid_shape_ratio = task.output.shape / task.input.shape
        self.is_color_only = self._check_color_only(task)
        self.is_geometric_only = self._check_geometric_only(task)
        self.scale_context = ScaleContext.from_task(task)
        self.partition_weights = self._compute_partition_weights()
```

### 6.3 Deferred Computation (Lazy Evaluation)

**For Learning Network Queries**:
```python
class LazySequenceNetwork:
    """Only load/query sequence network if actually needed."""
    
    def __init__(self, path):
        self.path = path
        self._network = None
    
    @property
    def network(self):
        if self._network is None:
            self._network = self._load_network()
        return self._network
    
    def get_transition_prob(self, current, next_):
        # Only loads network on first actual use
        return self.network.get(current, {}).get(next_, 0.0)
```

**For Audit Logging** (reference the document's caution about stats collection):
```python
class ConditionalAuditLogger:
    """Only compute expensive audit data if logging is enabled."""
    
    def __init__(self, enabled=True, detailed=False):
        self.enabled = enabled
        self.detailed = detailed
    
    def log_phase_result(self, phase, result, compute_details=None):
        if not self.enabled:
            return  # No-op fast path
        
        entry = {"phase": phase, "success": result.success}
        
        # Only compute expensive details if detailed logging enabled
        if self.detailed and compute_details:
            entry["details"] = compute_details()  # Deferred computation
        
        self._write(entry)
```

### 6.4 Early Exit Patterns

**Strengthen the 10-Phase Pipeline's early exits**:
```python
def run_repair_pipeline(self, candidate, target, context):
    # Phase 0: O(1) registry lookup - ALWAYS try first
    if result := self._phase_0_registry(candidate, target):
        return result  # Exit immediately
    
    # Check if we should even try expensive phases
    similarity = self._compute_similarity(candidate, target)
    
    # EARLY EXIT: If similarity is very low, skip directly to Phase 8+
    if similarity < 0.3:
        return self._run_expensive_phases_only(candidate, target)
    
    # CONDITIONAL PHASES based on similarity thresholds
    for phase in self.phases:
        if phase.min_similarity <= similarity:
            if result := phase.run(candidate, target, context):
                return result
    
    return None
```

### 6.5 Specialize Code for Common Cases

**Decomposition Execution**:
```python
def execute(self, decomposition, grid):
    # SPECIALIZED: Single primitive (very common)
    if len(decomposition) == 1:
        return self.primitives[decomposition[0]](grid)
    
    # SPECIALIZED: Two primitives (common)
    if len(decomposition) == 2:
        return self.primitives[decomposition[1]](
            self.primitives[decomposition[0]](grid)
        )
    
    # GENERAL: Stack machine for longer sequences
    return self._stack_execute(decomposition, grid)
```

---

## Section 7: Caching Strategy

### 7.1 Multi-Level Cache Design

```
┌─────────────────────────────────────────────────────────────────┐
│                    CACHING HIERARCHY                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   L1: Task Solution Cache (in-memory, per-session)              │
│       Key: task_id                                              │
│       Value: (solution, confidence, method)                     │
│       Policy: LRU, max 1000 entries                             │
│                                                                 │
│   L2: Delta Vector Cache (in-memory, computed)                  │
│       Key: (grid_hash, scale, lens)                             │
│       Value: encoded_vector                                     │
│       Policy: LRU, max 10000 entries                            │
│                                                                 │
│   L3: Primitive Result Cache (in-memory, per-task)              │
│       Key: (primitive_name, input_grid_hash)                    │
│       Value: output_grid                                        │
│       Policy: Clear after each task, max 500 entries            │
│                                                                 │
│   L4: Lexicon Similarity Cache (computed once per query)        │
│       Key: query_delta_hash                                     │
│       Value: [(signature, similarity), ...]                     │
│       Policy: Single-entry (just the current query)             │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### 7.2 Cache Implementation

```python
from functools import lru_cache
import hashlib

def grid_hash(grid: np.ndarray) -> str:
    """Fast hash for numpy arrays."""
    return hashlib.md5(grid.tobytes()).hexdigest()

class EncodingCache:
    def __init__(self, maxsize=10000):
        self.cache = {}
        self.maxsize = maxsize
        self.hits = 0
        self.misses = 0
    
    def get_or_compute(self, grid, scale, lens, compute_fn):
        key = (grid_hash(grid), scale, lens)
        
        if key in self.cache:
            self.hits += 1
            return self.cache[key]
        
        self.misses += 1
        result = compute_fn(grid, scale, lens)
        
        if len(self.cache) >= self.maxsize:
            # Evict oldest (could use LRU for better policy)
            self.cache.pop(next(iter(self.cache)))
        
        self.cache[key] = result
        return result
    
    def stats(self):
        total = self.hits + self.misses
        return {
            "hits": self.hits,
            "misses": self.misses,
            "hit_rate": self.hits / total if total > 0 else 0
        }
```

---

## Section 8: Code Size & Complexity

### 8.1 Inline vs. Out-of-Line Decisions

**Hot path functions should be small and inlineable**:
```python
# Bad: Large function that can't be inlined
def compute_similarity(vec1, vec2):
    # 50 lines of validation, normalization, special cases...
    pass

# Good: Separate hot path from cold path
def compute_similarity(vec1, vec2):
    """Hot path - fast inner product."""
    return np.dot(vec1, vec2)  # Assumes pre-normalized

def compute_similarity_safe(vec1, vec2):
    """Cold path - with validation and normalization."""
    vec1 = np.asarray(vec1, dtype=np.float32)
    vec2 = np.asarray(vec2, dtype=np.float32)
    norm1 = np.linalg.norm(vec1)
    norm2 = np.linalg.norm(vec2)
    if norm1 == 0 or norm2 == 0:
        return 0.0
    return np.dot(vec1, vec2) / (norm1 * norm2)
```

### 8.2 Reduce Import Overhead

**Lazy imports for expensive modules**:
```python
# Bad: Import everything at module load
from src.reporting.audit import AuditLogger, AuditEvent, ...
from src.patterns.society_of_mind import SocietyOfMind, ...

# Good: Lazy imports for optional/expensive components
_audit_logger = None
def get_audit_logger():
    global _audit_logger
    if _audit_logger is None:
        from src.reporting.audit import AuditLogger
        _audit_logger = AuditLogger()
    return _audit_logger
```

---

## Section 9: Stats Collection Audit

### 9.1 Audit Logging Overhead

**Reference**: "Balance the utility of stats against the cost of maintaining that information"

**Current audit logging** (`src/reporting/audit.py`) logs 50+ event types. Audit:

1. **Measure overhead**: Time a solve with logging enabled vs disabled
2. **Sample instead of log everything**: 
   ```python
   class SampledAuditLogger:
       def __init__(self, sample_rate=0.1):
           self.sample_rate = sample_rate
       
       def log(self, event):
           if random.random() < self.sample_rate:
               self._actual_log(event)
   ```

3. **Batch writes**: Buffer log entries and write periodically
4. **Conditional detail levels**: Only compute expensive details when needed

### 9.2 Learning Network Update Frequency

**Current**: Update all 5 networks after every success

**Consider**:
- Batch updates every N successes
- Only update networks whose priors were actually used
- Async/deferred updates for non-critical networks

---

## Section 10: Audit Checklist

### Critical Path Performance

- [ ] Profile main solve pipeline end-to-end
- [ ] Identify the "critical 3%" (per Knuth)
- [ ] Measure time distribution across stages
- [ ] Profile memory allocation patterns

### Data Structure Efficiency

- [ ] Audit HDC vector precision (float64 vs float32 vs int8)
- [ ] Check for unnecessary copying in hot paths
- [ ] Evaluate batch operations vs individual lookups
- [ ] Consider ANN index for lexicon if scaling beyond 1000 signatures

### Algorithm Efficiency

- [ ] Verify early exit patterns in 10-phase pipeline
- [ ] Check for O(N²) or worse algorithms
- [ ] Audit loop structures for hoisting opportunities
- [ ] Profile phase success distribution (where do most solves come from?)

### Memory Management

- [ ] Check for memory leaks in long runs
- [ ] Profile peak memory usage
- [ ] Audit object lifetimes (create/destroy patterns)
- [ ] Consider object pooling for hot allocations

### Caching Effectiveness

- [ ] Implement cache hit/miss tracking
- [ ] Identify repeated computations
- [ ] Design cache invalidation strategy
- [ ] Size caches appropriately

### Stats/Logging Overhead

- [ ] Measure audit logging impact
- [ ] Consider sampling for high-frequency events
- [ ] Batch I/O operations
- [ ] Add conditional logging levels

---

## Section 11: Recommended Improvements (Priority Order)

### P0: Immediate Impact, Low Risk

1. **Pre-normalize all HDC vectors** at load time
2. **Add solution cache** for already-seen tasks
3. **Vectorize similarity computation** in lexicon lookup
4. **Pre-compute task context** once per task

### P1: Significant Impact, Medium Effort

5. **Implement bulk API** for sequence network queries
6. **Add grid result cache** for primitive execution
7. **Strengthen early exit logic** in repair pipeline
8. **Convert to float32** for HDC vectors (measure accuracy impact first)

### P2: Architectural Improvements

9. **Consider FAISS/Annoy** for lexicon if scaling significantly
10. **Implement object pooling** for Grid allocations
11. **Add async network updates** for crystallization
12. **Design multi-level caching strategy**

### P3: Future Considerations

13. **Binary HDC vectors** for massive scale
14. **GPU acceleration** for batch similarity
15. **Distributed lexicon** for very large ontologies

---

## Appendix: Key Files to Audit

| Priority | File | Focus Area |
|----------|------|------------|
| P0 | `src/orchestration/v6_integration.py` | Main pipeline, caching opportunities |
| P0 | `src/lexicon/task_lexicon.py` | Similarity computation, indexing |
| P0 | `src/encoding/delta_encoder.py` | Encoding efficiency, caching |
| P1 | `src/inference/brute_force.py` | Phase optimization, early exits |
| P1 | `src/integration/decomposition_executor.py` | Execution caching, pooling |
| P1 | `src/patterns/scale_aware_sequence.py` | Bulk queries |
| P2 | `src/reporting/audit.py` | Logging overhead |
| P2 | `src/basis.py` | Vector precision, precomputation |
| P2 | `src/patterns/klines.py` | Index structures |

---

## Appendix: Performance Measurement Commands

```bash
# Profile a solve run
python3 -m cProfile -o profile.stats scripts/run_v6_full_eval.py

# Analyze profile
python3 -c "
import pstats
p = pstats.Stats('profile.stats')
p.sort_stats('cumulative').print_stats(30)
"

# Memory profiling
pip install memory-profiler
python3 -m memory_profiler scripts/run_v6_full_eval.py

# Line profiling for specific functions
pip install line-profiler
kernprof -l -v scripts/run_v6_full_eval.py
```

---

*End of Audit Prompt*

---

## Meta-Instructions for LLM Agent

When executing this audit:

1. **Measure before optimizing**: Don't assume—profile first
2. **Preserve correctness**: All changes must pass existing tests
3. **One change at a time**: Measure impact of each change individually
4. **Document trade-offs**: Note any accuracy/complexity costs
5. **Respect architectural invariants**: The 8 core principles must remain intact
6. **Prefer simple over clever**: Maintainability matters

Begin with Section 1 (Estimation Analysis) to establish baselines before making any changes.

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[FDSC Framework]] — Constraint navigation framework
- [[Multi-Scale Lens Architecture]] — Multi-scale encoding
