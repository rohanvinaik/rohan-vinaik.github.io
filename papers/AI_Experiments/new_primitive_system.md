---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Multi-Scale Lens Architecture]
---

# Primitive Decomposition Strategy & Prompt System Update Plan

## Executive Summary

**Goal**: Redesign the primitive system with proper decomposition following the pattern:
```
[modifier] + [force/transform] + [role assignment] + [selector] → Grid
```

**Core Principle**: Decomposition over creation. Every primitive should be expressible as a composition of lower-tier components.

---

## Part 1: The Refined Tier System

```
Tier -1: Modifiers (Adverbs)
    │
    ▼
Tier 0: Perception (Queries)
    │
    ▼
Tier 0.5: Selectors (Nouns)
    │
    ▼
Tier 0.75: Roles (Semantic Labels)
    │
    ▼
Tier 1: Atomic Transforms (Verbs)
    │
    ▼
Tier 1.5: Forces (Physics Verbs)
    │
    ▼
Tier 2: Combinators (Grammar)
    │
    ▼
Tier 3: Learned Compounds (Idioms)
```

---

## Part 2: Tier Specifications

### Tier -1: Modifiers (Adverbs)

Modifiers define HOW an operation executes without changing WHAT it does.

```python
# Direction modifiers
UP, DOWN, LEFT, RIGHT, DIAGONAL, ORTHOGONAL, ALL_DIRECTIONS

# Stopping conditions
UNTIL_EDGE, UNTIL_COLOR(c), UNTIL_OBSTACLE, UNTIL_STABLE, N_TIMES(n)

# Strength/extent
FULL, PARTIAL, BY_DISTANCE(d), BY_LAYER(l)

# Iteration mode
GREEDY, LAZY, BREADTH_FIRST, DEPTH_FIRST

# Modifier composition
stop = UNTIL_COLOR(0) | UNTIL_EDGE  # Stop at black OR edge
direction = DOWN & ORTHOGONAL       # Down, orthogonal only
```

### Tier 0: Perception (Queries)

Return metadata, not transformed grids. Answer questions about the grid.

```python
# Scalar queries
count_objects(grid, selector) -> int
count_colors(grid) -> int
get_dimensions(grid) -> (h, w)
measure_distance(grid, from_sel, to_sel) -> int

# Predicate queries
is_symmetric(grid, axis) -> bool
is_connected(grid, selector) -> bool
contains(grid, pattern) -> bool
touches_edge(grid, selector) -> bool

# Structure queries
get_layer_map(grid, background) -> Grid[int]
get_symmetry_info(grid) -> SymmetryInfo
get_periodicity(grid, axis) -> Period
get_bounding_box(grid, selector) -> BBox

# Differential Perception (comparing input→output)
diff_colors(inp, out) -> (added: Set, removed: Set, changed: Dict)
diff_positions(inp, out, color) -> (moved: List[Vector])
diff_structure(inp, out) -> StructuralDiff
```

### Tier 0.5: Selectors (Nouns)

Selectors define WHAT to operate on. Composable predicates over grid positions.

```python
# Basic selectors
color(c)           # All pixels of color c
colors(*cs)        # All pixels of colors in cs
all_except(c)      # All pixels except color c
background()       # Detected background
foreground()       # All non-background

# Structural selectors
objects()          # Connected components
object_by_size(n)  # nth largest object (0=largest)
region(bbox)       # Pixels in bounding box

# Positional selectors
at_layer(n)        # Pixels at layer n from edge
at_distance(n, from_sel)  # Pixels at distance n from selection
at_edge()          # Boundary pixels
at_center()        # Center region

# Property selectors
by_size(pred)      # Objects where size matches predicate
by_shape(template) # Objects matching shape template
by_property(fn)    # Generic property filter

# Composition
sel1 & sel2        # Intersection
sel1 | sel2        # Union
~sel               # Complement
sel1 - sel2        # Difference
```

**Selection carries context:**
```python
@dataclass
class Selection:
    positions: FrozenSet[Tuple[int, int]]
    source_selector: Selector
    metadata: Dict  # bounding_box, centroid, color, etc.

    def centroid(self) -> Tuple[int, int]: ...
    def bounding_box(self) -> BBox: ...
    def as_mask(self, shape) -> np.ndarray: ...
```

### Tier 0.75: Roles (Semantic Labels)

Roles are semantic labels assigned to selections. Bridge between selectors and transforms.

```python
# Role assignment
assign_role(selector, role) -> RoleBinding

# Built-in roles
ATTRACTOR   # Things that pull others
ATTRACTED   # Things that move toward attractors
OBSTACLE    # Things that block movement
CONTAINER   # Things that enclose others
CONTENT     # Things inside containers
MARKER      # Small indicators (often single pixel)
ANCHOR      # Reference points that don't move
MOBILE      # Things that can move
GUIDE       # Lines/paths that constrain movement

# Usage
roles = {
    ATTRACTOR: color(1),
    ATTRACTED: color(2),
    OBSTACLE: color(3) | at_edge()
}
apply_force(grid, force=GRAVITY, roles=roles)
```

**Why separate from selectors?** Same color might play different roles in different tasks. Roles are task-level semantics; selectors are grid-level mechanics.

### Tier 1: Atomic Transforms (Verbs)

Pure, single-concern operations. Grid + selector(s) → Grid.

```python
# Color transforms
recolor(grid, from_sel, to_color) -> Grid
swap(grid, sel1, sel2) -> Grid
invert(grid, selector) -> Grid

# Position transforms
translate(grid, selector, vector) -> Grid
rotate(grid, selector, angle, pivot) -> Grid
reflect(grid, selector, axis) -> Grid

# Shape transforms
scale(grid, selector, factor) -> Grid
crop(grid, selector) -> Grid
pad(grid, amount, fill_color) -> Grid

# Structural transforms
fill(grid, selector, color) -> Grid
outline(grid, selector, color) -> Grid
hollow(grid, selector) -> Grid
connect(grid, sel1, sel2, color) -> Grid
```

**Constraint**: Atomic transforms contain NO iteration, conditionals, or role inference.

### Tier 1.5: Forces (Physics Layer)

Parameterized movement patterns. Unifies gravity, attraction, slide, etc.

```python
@dataclass
class Force:
    type: ForceType      # GRAVITY, ATTRACT, REPEL, SPREAD, FOLLOW
    direction: Direction  # Static or computed
    stopping: StopCondition
    strength: float = 1.0

class ForceType(Enum):
    GRAVITY    # Move in constant direction
    ATTRACT    # Move toward target
    REPEL      # Move away from target
    SPREAD     # Expand in all directions (flood fill)
    FOLLOW     # Move along guide path

# Unified interface
def apply_force(
    grid: Grid,
    force: Force,
    mobile: Selector,           # What moves
    target: Selector = None,    # For ATTRACT/REPEL
    obstacle: Selector = None,  # What blocks
    guide: Selector = None,     # For FOLLOW
) -> Grid
```

**Decomposition examples:**
```python
# gravity_drop
gravity_drop = partial(apply_force,
    force=Force(GRAVITY, DOWN, UNTIL_OBSTACLE))

# slide_to_boundary
slide_to_boundary = lambda grid, c, boundary_c: apply_force(
    grid,
    force=Force(GRAVITY, DOWN, UNTIL_COLOR(boundary_c)),
    mobile=color(c)
)

# attract_to_reference
attract_to_reference = lambda grid, mobile_c, ref_c: apply_force(
    grid,
    force=Force(ATTRACT, computed_direction, UNTIL_ADJACENT),
    mobile=color(mobile_c),
    target=color(ref_c)
)

# flood_fill
flood_fill = lambda grid, start_sel, wall_c: apply_force(
    grid,
    force=Force(SPREAD, ALL_DIRECTIONS, UNTIL_COLOR(wall_c)),
    mobile=start_sel
)
```

### Tier 2: Combinators (Grammar)

Define HOW to apply transforms—iteration, conditionals, mapping.

```python
# Iteration
repeat(n, transform) -> Transform
until_stable(transform) -> Transform
until(predicate, transform) -> Transform
while_(predicate, transform) -> Transform

# Mapping
foreach(selector, transform) -> Transform
map_property(selector, property, fn) -> Transform

# Conditionals
if_then_else(predicate, t_true, t_false) -> Transform
when(predicate, transform) -> Transform
unless(predicate, transform) -> Transform

# Composition
sequence(*transforms) -> Transform
parallel(*transforms) -> Transform
branch(fn, *transforms) -> Transform

# Reduction
fold(selector, combine_fn, transform) -> Transform
```

**Example compositions:**
```python
# For each object, if complete rectangle, fill interior
pattern = foreach(
    objects(),
    when(is_complete_rectangle, fill(interior(), MARKER_COLOR))
)

# Gravity until stable
gravity_settle = until_stable(
    apply_force(Force(GRAVITY, DOWN, UNTIL_OBSTACLE), mobile=foreground())
)
```

### Tier 3: Learned Compounds (Idioms)

Named compositions that emerge from the teaching loop.

```python
@dataclass
class LearnedCompound:
    name: str
    composition: Transform  # Tier 0-2 expression
    signature: HDCVector    # For retrieval
    frequency: int          # Usage count
    source_tasks: List[str]
```

**Promotion criteria:**
- Appears in 3+ solved tasks
- Accuracy when applied is >90%
- Composition is non-trivial (depth > 2)

---

## Part 3: Inference Functions

For parameters that should be inferred from context:

```python
infer_background(grid) -> int
infer_fill_color(grid, region) -> int
infer_direction(grid, mobile, target) -> Direction
infer_scale_factor(inp, out) -> int
infer_period(grid, axis) -> int
```

---

## Part 4: Error-to-Dimension Mapping

For near-miss repair, errors map to fixable dimensions:

```python
ERROR_TO_DIMENSION = {
    'color_mismatch': 'color_inference',      # Fix infer_fill_color
    'position_shift': 'direction_modifier',   # Fix force direction
    'incomplete_fill': 'stopping_condition',  # Fix UNTIL_*
    'boundary_overshoot': 'obstacle_selector',# Fix what blocks
    'wrong_objects': 'selector_scope',        # Fix selection
}
```

---

## Part 5: Prompt System Update Plan

### Files to Update

| File | Changes |
|------|---------|
| `AGENT_PROMPT.md` | Add decomposition philosophy, tier system overview |
| `PRIMITIVES.md` | Complete rewrite with new framework |
| `REFERENCE.md` | Update tier reference, add force primitives |
| `ORCHESTRATOR.md` | Update quick reference |
| `phases/debug.md` | Add error-to-dimension debugging |
| `phases/diagnose.md` | Update with decomposition patterns |

### Implementation Order

1. **Selectors first** — Foundational, testable in isolation
2. **Perception queries** — Enable selector validation
3. **Atomic transforms** — Simple, easy to verify
4. **Forces** — Unify existing movement primitives
5. **Combinators** — Enable composition
6. **Roles** — Add once forces work
7. **Modifiers** — Refine as patterns emerge
8. **Learned compounds** — Emerge from teaching loop

---

## Part 6: Validation Checklist

| Principle | How Framework Satisfies It |
|-----------|---------------------------|
| Modifiers are first-class | Tier -1 modifiers are values that compose |
| Roles are explicit | Tier 0.75 separates role binding from selection |
| Selectors are composable | `&`, `|`, `~`, `-` operators |
| Forces are unified | Single `apply_force()` with ForceType enum |
| Decomposition over creation | Tier 3 stores compositions, not monolithic code |
| Every primitive decomposes | Tier 3 items expressible in Tier 0-2 |
| No hard-coded concerns | Modifiers, selectors, roles are parameters |
| Agent can diagnose | ERROR_TO_DIMENSION maps errors to fixable components |

---

## Part 7: Prompt Content to Write

### AGENT_PROMPT.md: Add Decomposition Philosophy Section

```markdown
## Decomposition Philosophy

### The Tier System
```
Tier -1: Modifiers (Adverbs) - HOW operations execute
Tier 0: Perception (Queries) - Grid questions
Tier 0.5: Selectors (Nouns) - WHAT to operate on
Tier 0.75: Roles (Semantic Labels) - WHO plays what part
Tier 1: Atomic Transforms (Verbs) - Single operations
Tier 1.5: Forces (Physics) - Movement patterns
Tier 2: Combinators (Grammar) - Composition patterns
Tier 3: Learned Compounds (Idioms) - Discovered patterns
```

### The Decomposition Test

Before implementing ANY primitive, ask:
1. Can this be expressed with existing lower-tier components?
2. Is each component independently useful?
3. Could the components combine with other primitives?

### Composition Over Creation

When debugging a near-miss:
1. First try: Different modifier (direction, stopping)
2. Second try: Different selector/role
3. Third try: Different force type
4. LAST resort: New primitive (and decompose it!)
```

### PRIMITIVES.md: Complete Rewrite

See Part 2 above for full tier specifications.

### phases/debug.md: Add Error Debugging Section

```markdown
## Error-to-Dimension Debugging

| Error Type | Dimension to Fix | Example Fix |
|------------|------------------|-------------|
| `color_mismatch` | color_inference | Check infer_fill_color |
| `position_shift` | direction_modifier | Try different direction |
| `incomplete_fill` | stopping_condition | Change UNTIL_* |
| `boundary_overshoot` | obstacle_selector | Expand obstacle selection |
| `wrong_objects` | selector_scope | Refine object selector |

When near-miss occurs at >85% accuracy:
1. Identify error type from diff
2. Look up dimension in table
3. Try alternative values for that dimension
4. If still failing, consider adding perception query
```
# ARC System Deep Audit & Comprehensive Repair Plan

**Version 3.0 - SYNTHESIZED AUDIT** | December 31, 2025

## Executive Summary

This plan synthesizes **TWO audits**:
1. **External Audit** (`/Users/rohanvinaik/Downloads/ARC_SYSTEM_AUDIT_v1.0.md`) - 7 critical gaps
2. **Independent Audit** (deep exploration of theory vs implementation) - 6 additional gaps

Combined, these address **13 gaps** preventing target performance:
- **Current**: 93.6% detection, 6.1% synthesis
- **External Audit Target**: ~95% detection, 70-90% synthesis
- **User-Specified Target**: **98-100% detection**, 70-90% synthesis

---

## Independent Audit Findings (Additional Gaps)

### Detection Pipeline Gaps (17-29% Capability Loss)

| Gap | Impact | Source |
|-----|--------|--------|
| Missing gravity detector | +5-8% detection | Independent |
| `detect_periodicity()` is a STUB (lines 201-204) | +3-5% detection | Independent |
| Ground symbols boost +0.15 vs +0.40 | +2-4% detection | Independent |
| Missing hole/topology detection | +2-4% detection | Independent |
| Missing movement vector tracking | +3-5% detection | Independent |

### Learning Network Disconnection (Wired but NOT Teaching)

| Issue | Location | Source |
|-------|----------|--------|
| `DimensionalContext` always starts empty | `coordinator.py` | Independent |
| No `prev_primitives` history carryover | `coordinator.py` | Independent |
| Only learns on SUCCESS, not failures | `temporal_network.py` | Independent |
| Hebbian is 1.1x/0.9x (too weak) | `temporal_network.py` | Independent |
| No anti-Hebbian weakening | All networks | Independent |
| No near-miss learning (90% matches discarded) | `tier_synthesizer.py` | Independent |

### Pipeline Integration Gaps (Theory vs Implementation)

| Theory Concept | Status | Source |
|----------------|--------|--------|
| 400 RE-ARC baselines | Loaded but NOT queried in `run_discovery.py` | Independent |
| Family Encoding (Layer 4) | NOT IMPLEMENTED | Independent |
| Barbie method SMASH | NOT IMPLEMENTED | Independent |
| Merkle tree history | NOT IMPLEMENTED | Independent |

---

## External Audit Gap Analysis (Original 7 Gaps)

| Gap | Issue | Status | Impact |
|-----|-------|--------|--------|
| #1 | Name canonicalization missing in naive_synthesizer | **CRITICAL** | 0% execution of detected patterns |
| #2 | Tier system bypassed in execution | **CRITICAL** | No compositional reasoning |
| #3 | Learning networks not influencing execution | **HIGH** | No accumulated knowledge |
| #4 | OTP PRIMITIVE_TO_BANK incomplete (55/300+) | **MEDIUM** | Weak routing accuracy |
| #5 | PIR → Synthesis disconnected | **HIGH** | No perceptual guidance |
| #6 | RE-ARC baselines not queryable by delta | **HIGH** | No transfer learning |
| #7 | Compound primitive generation broken | **MEDIUM** | No learning of new primitives |

---

## Combined Gap Analysis (All 13 Gaps)

| # | Gap | Source | Impact | Priority |
|---|-----|--------|--------|----------|
| 1 | Name canonicalization missing | External | 0% execution | **CRITICAL** |
| 2 | Tier system bypassed | External | No composition | **CRITICAL** |
| 3 | Missing gravity detector | Independent | +5-8% detection | **CRITICAL** |
| 4 | `detect_periodicity()` is STUB | Independent | +3-5% detection | **CRITICAL** |
| 5 | Ground symbols boost too weak | Independent | +2-4% detection | **HIGH** |
| 6 | Learning networks not teaching | External+Independent | No learning | **HIGH** |
| 7 | `DimensionalContext` always empty | Independent | No carryover | **HIGH** |
| 8 | Anti-Hebbian too weak (0.9x) | Independent | No suppression | **HIGH** |
| 9 | 400 RE-ARC baselines not queried | Independent | No transfer | **HIGH** |
| 10 | Family Encoding not implemented | Independent | No Layer 4 | **HIGH** |
| 11 | PIR → Synthesis disconnected | External | No perception | **MEDIUM** |
| 12 | OTP PRIMITIVE_TO_BANK incomplete | External | Weak routing | **MEDIUM** |
| 13 | Barbie method SMASH missing | Independent | No lexicon query | **MEDIUM** |

---

## Phase 1: CRITICAL - Fix Detection → Execution Pipeline

### Task 1.1: Add Global Canonicalization to naive_synthesizer.py

**File**: `src/synthesis/naive_synthesizer.py`

**Problem**: `canonicalize()` is imported only once locally inside `compute_primitive_scores()`. All 40+ `_detect_*` methods return literal strings as boost keys.

**Fix**:
1. Add global import at top of file:
```python
from src.primitives.name_map import canonicalize
```

2. Wrap ALL boost assignments in canonicalize():
```python
# BEFORE
boosts["crop_to_content"] = 0.95
boosts["swap_colors"] = 0.9

# AFTER
boosts[canonicalize("crop_to_content")] = 0.95
boosts[canonicalize("swap_colors")] = 0.9
```

**Locations** (from exploration):
- Lines 801-851: RED ALERT boost population
- Lines 862-881: Color mapping boosts
- Lines 1111-1180: Pattern-based boosts
- Lines 1233-1268: Path/mask boosts
- Lines 1279-1312: Pattern detection boosts
- All `_detect_*` methods returning primitive names

### Task 1.2: Verify Stack Semantics Fix

**File**: `src/transformation/primitive_executor.py`

**Status**: Previously fixed in v1.4 session
**Verify**: Ensure `_standard_execute()` returns `stack[-1]` not original input

---

## Phase 2: HIGH - Implement Tier-Aware Execution

### Task 2.1: Create execute_tier_decomposition() Method

**File**: `src/transformation/primitive_executor.py`

**Problem**: No method exists to execute TierDecomposition with full tier awareness. Current execution ignores roles, forces, and combinators.

**New Method**:
```python
def execute_tier_decomposition(
    self,
    grid: np.ndarray,
    decomposition: TierDecomposition,
    context: Dict[str, Any]
) -> Tuple[Optional[np.ndarray], List[str]]:
    """
    Execute a TierDecomposition with full tier awareness.

    Steps:
    1. Apply Tier 0.5 selectors to identify targets
    2. Apply Tier 0.75 roles for object semantics
    3. Execute Tier 1 atomic transform with Tier -1 modifiers
    4. Apply Tier 1.5 forces if present
    5. Wrap in Tier 2 combinators for iteration
    """
    trace = []

    # Step 1: Apply selectors
    targets = self._apply_selectors(grid, decomposition.selectors, context)
    trace.append(f"Selectors: {len(targets)} targets")

    # Step 2: Assign roles
    if decomposition.roles:
        role_context = self._assign_roles(grid, targets, decomposition.roles)
        context.update(role_context)

    # Step 3: Get primitive and args
    prim_name = canonicalize(decomposition.atomic_primitive)
    args = self._build_args_from_modifiers(decomposition.modifiers, context)

    # Step 4: Handle combinators
    if decomposition.combinators:
        result = self._apply_with_combinators(grid, prim_name, args, decomposition.combinators)
    else:
        result = self.simple_execute(prim_name, grid, args)

    # Step 5: Apply forces
    if decomposition.forces and result is not None:
        result = self._apply_forces(result, decomposition.forces, context)

    return result, trace
```

### Task 2.2: Wire TierSynthesizer to Use Tier-Aware Execution

**File**: `src/synthesis/tier_synthesizer.py`

**Change** in `_try_decomposition()`:
```python
# BEFORE (line ~779)
result = self._validate_on_all_pairs(primitive, args, training_pairs)

# AFTER
result = self.executor.execute_tier_decomposition(grid, decomp, self.context)
```

---

## Phase 3: HIGH - Connect Learning Networks to Execution

### Task 3.1: Enforce UDLA Suggestions in Candidate Ranking

**File**: `src/synthesis/tier_synthesizer.py`

**Problem**: UDLA suggestions are computed but only weakly applied to decomposition ordering.

**Fix** in `_rank_decompositions()`:
```python
def _rank_decompositions(self, decompositions, training_pairs):
    udla_suggestions = self._get_udla_suggestions(training_pairs)

    for decomp in decompositions:
        score = decomp.confidence

        # UDLA boost (up to 30%)
        for prim, conf, dim in udla_suggestions:
            if canonicalize(prim) == canonicalize(decomp.atomic_primitive):
                score *= (1 + conf * 0.3)

        # Censor suppression
        suppressions = self._get_censor_suppressions([decomp.atomic_primitive], training_pairs)
        if decomp.atomic_primitive in suppressions:
            score *= (1 - suppressions[decomp.atomic_primitive])
```

### Task 3.2: Enforce Censor Network Filtering

**File**: `src/synthesis/tier_synthesizer.py`

**Problem**: Censor suppressions are computed but not applied to filter candidates.

**Fix**: After getting suppressions, actually filter/penalize candidates:
```python
# Filter out highly suppressed candidates
candidates = [(p, c, a) for p, c, a in candidates
              if suppressions.get(canonicalize(p), 0) < 0.8]
```

---

## Phase 4: HIGH - Enable RE-ARC Transfer Learning

### Task 4.1: Add Delta-Based Similarity Search

**File**: `src/lexicon/tier_lexicon.py`

**Problem**: No `find_similar_by_delta()` method exists. Cannot query RE-ARC baselines by transformation delta.

**New Method**:
```python
def find_similar_by_delta(
    self,
    target_delta: np.ndarray,
    top_k: int = 5
) -> List[Tuple[TierDecomposition, float]]:
    """
    Find decompositions with similar transformation deltas.
    Uses cosine similarity on HDC-encoded deltas.
    """
    results = []

    for task_id, entry in self.entries.items():
        stored_delta = entry.get('hdc_delta')
        if stored_delta is None:
            continue

        sim = np.dot(target_delta, stored_delta) / (
            np.linalg.norm(target_delta) * np.linalg.norm(stored_delta) + 1e-8
        )
        results.append((entry['decomposition'], sim))

    results.sort(key=lambda x: x[1], reverse=True)
    return results[:top_k]
```

### Task 4.2: Query RE-ARC Before Synthesis

**File**: `src/synthesis/tier_synthesizer.py`

**Add to** `synthesize_with_tiers()`:
```python
# FIRST: Check RE-ARC baselines
baseline_matches = self._query_rearc_baselines(training_pairs)
if baseline_matches:
    for decomp, similarity in baseline_matches:
        if similarity > 0.7:
            result = self._try_decomposition(decomp, training_pairs)
            if result and result.accuracy >= 100.0:
                logger.info(f"RE-ARC baseline match! sim={similarity:.2f}")
                return result
```

---

## Phase 5: MEDIUM - Expand OTP Routing Coverage

### Task 5.1: Expand PRIMITIVE_TO_BANK Mapping

**File**: `src/otp/elimination.py`

**Problem**: Only 55 explicit mappings. Need comprehensive coverage.

**Fix**: Expand to 200+ explicit mappings organized by bank:
```python
PRIMITIVE_TO_BANK = {
    # MOVEMENT (Bank 0) - 30+ primitives
    'translate': 0, 'shift': 0, 'gravity': 0, 'gravity_drop': 0,
    'slide': 0, 'move': 0, 'center': 0, 'corner': 0, 'push': 0,
    'nudge': 0, 'drag': 0, 'convey': 0, 'propel': 0,

    # ROTATION (Bank 1) - 20+ primitives
    'rot90': 1, 'rot180': 1, 'rot270': 1, 'hmirror': 1, 'vmirror': 1,
    'dmirror': 1, 'cmirror': 1, 'transpose': 1, 'flip': 1, 'spin': 1,

    # SCALING (Bank 2) - 15+ primitives
    'upscale': 2, 'downscale': 2, 'scale': 2, 'crop': 2, 'trim': 2,
    'subgrid': 2, 'resize': 2, 'magnify': 2, 'shrink': 2, 'zoom': 2,

    # CREATION (Bank 3) - 25+ primitives
    'fill': 3, 'paint': 3, 'draw_line': 3, 'canvas': 3, 'box': 3,
    'outline': 3, 'spawn': 3, 'stamp': 3, 'create': 3, 'generate': 3,

    # COLOR (Bank 4) - 20+ primitives
    'recolor': 4, 'replace': 4, 'switch': 4, 'swap_colors': 4,
    'flood_fill': 4, 'colorfilter': 4, 'tint': 4, 'shade': 4,

    # STRUCTURE (Bank 5) - 20+ primitives
    'objects': 5, 'partition': 5, 'connect': 5, 'extract': 5,
    'split': 5, 'merge': 5, 'segment': 5, 'cluster': 5,

    # CONDITIONAL (Bank 6) - 15+ primitives
    'foreach': 6, 'mapply': 6, 'apply': 6, 'sfilter': 6,
    'mfilter': 6, 'branch': 6, 'switch_case': 6,

    # COMPOSITION (Bank 7) - 15+ primitives
    'hconcat': 7, 'vconcat': 7, 'compose': 7, 'chain': 7,
    'repeat': 7, 'power': 7, 'sequence': 7, 'stack': 7,
}
```

---

## Phase 6: MEDIUM - Connect PIR to Synthesis

### Task 6.1: Wire PIR Operators to Decomposition

**File**: `src/synthesis/naive_synthesizer.py`

**Problem**: `_select_operators_from_pir()` exists but return value is never used.

**Fix** in `synthesize_for_task()`:
```python
# Build PIR
pir = build_pir(inp)

# Get operator suggestions
pir_operators = self._select_operators_from_pir(pir)

# Apply to decompositions
for decomp in detected_decompositions:
    if not decomp.combinators:
        decomp.combinators = []
    decomp.combinators.extend(pir_operators)

# Use PIR for constraint narrowing
if pir.symmetry_type and pir.symmetry_type.value != "NONE":
    for i, (prim, conf, args) in enumerate(candidates):
        if prim in ['hmirror', 'vmirror', 'rot180', 'dmirror']:
            candidates[i] = (prim, conf * 1.5, args)
```

---

## Phase 7: CRITICAL - Detection Enhancement (Independent Audit)

### Task 7.1: Implement Gravity Detector (+5-8%)

**File**: `src/synthesis/naive_synthesizer.py`

**Problem**: 34 `_detect_*` methods exist but NO gravity detector despite gravity being a common ARC pattern.

**Implementation**:
```python
def _detect_gravity(self, inp: np.ndarray, out: np.ndarray, delta: np.ndarray) -> Dict[str, float]:
    """Detect gravity/falling object patterns."""
    boosts = {}

    # Detect downward movement of non-background pixels
    inp_objects = self._find_connected_components(inp)
    out_objects = self._find_connected_components(out)

    for inp_obj in inp_objects:
        for out_obj in out_objects:
            if self._same_shape(inp_obj, out_obj):
                dy = out_obj.center_y - inp_obj.center_y
                dx = out_obj.center_x - inp_obj.center_x

                if dy > 0 and abs(dx) < 2:  # Moved down, not sideways
                    # Check if stopped at obstacle
                    if self._hits_obstacle_below(out, out_obj):
                        boosts[canonicalize("gravity")] = 0.95
                        boosts[canonicalize("gravity_drop")] = 0.90
                    else:
                        boosts[canonicalize("translate")] = 0.7

    return boosts
```

**Add to detection chain** at line ~1350:
```python
boosts.update(self._detect_gravity(inp, out, delta))
```

### Task 7.2: Fix `detect_periodicity()` Stub (+3-5%)

**File**: `src/transformation/perception_primitives.py`

**Current (Lines 201-204)**:
```python
def detect_periodicity(grid: np.ndarray) -> Tuple[Optional[Tuple[int, int]], float]:
    """Detect repeating patterns. STUB - needs implementation."""
    return (None, 0.0)
```

**Fix**:
```python
def detect_periodicity(grid: np.ndarray) -> Tuple[Optional[Tuple[int, int]], float]:
    """
    Detect repeating tile patterns in grid.
    Returns (period_x, period_y) and confidence.
    """
    h, w = grid.shape
    best_period = None
    best_confidence = 0.0

    # Try candidate periods
    for py in range(1, h // 2 + 1):
        for px in range(1, w // 2 + 1):
            if h % py != 0 or w % px != 0:
                continue

            # Extract base tile
            tile = grid[:py, :px]

            # Check if tile repeats
            matches = 0
            total = 0
            for y in range(0, h, py):
                for x in range(0, w, px):
                    region = grid[y:y+py, x:x+px]
                    if region.shape == tile.shape:
                        total += 1
                        if np.array_equal(region, tile):
                            matches += 1

            if total > 1:
                conf = matches / total
                if conf > best_confidence:
                    best_confidence = conf
                    best_period = (px, py)

    return best_period, best_confidence
```

### Task 7.3: Boost Ground Symbol Detection (+2-4%)

**File**: `src/synthesis/naive_synthesizer.py`

**Current** (around line 1100):
```python
ground_boost = 0.15  # Weak signal
```

**Fix**:
```python
ground_boost = 0.40  # Match detected primitive boost strength
```

### Task 7.4: Add Hole/Topology Detection (+2-4%)

**File**: `src/transformation/perception_primitives.py`

**Add new function**:
```python
def detect_holes(grid: np.ndarray, background: int = 0) -> List[Dict]:
    """
    Detect holes (enclosed background regions) in objects.
    Returns list of hole descriptors.
    """
    from scipy import ndimage

    holes = []
    # Find all connected components of background
    bg_mask = (grid == background).astype(int)
    labeled, num_features = ndimage.label(bg_mask)

    for i in range(1, num_features + 1):
        component = (labeled == i)

        # Check if this background region is enclosed (doesn't touch edges)
        if not (component[0, :].any() or component[-1, :].any() or
                component[:, 0].any() or component[:, -1].any()):
            # This is a hole
            coords = np.argwhere(component)
            holes.append({
                'center': coords.mean(axis=0).tolist(),
                'size': len(coords),
                'bbox': (coords.min(axis=0).tolist(), coords.max(axis=0).tolist())
            })

    return holes
```

---

## Phase 8: HIGH - Learning Network Fixes (Independent Audit)

### Task 8.1: Fix DimensionalContext Carryover

**File**: `src/learning/dimensions/coordinator.py`

**Problem**: Context always starts empty. No history preserved.

**Fix** - Add class-level state:
```python
class DimensionalCoordinator:
    _session_context: Dict[str, Any] = {}  # Persistent across calls

    def get_context(self, task_id: str, training_pairs: List) -> DimensionalContext:
        """Get context with session history."""
        ctx = DimensionalContext()

        # Load session history
        if task_id in self._session_context:
            ctx.prev_primitives = self._session_context[task_id].get('prev_primitives', [])
            ctx.failed_sequences = self._session_context[task_id].get('failed_sequences', [])

        # Run network analysis
        ctx.temporal_suggestions = self.temporal.suggest(training_pairs, ctx.prev_primitives)
        ctx.spatial_suggestions = self.spatial.analyze(training_pairs)
        ctx.fidelity_score = self.fidelity.compute(training_pairs)
        ctx.censor_suppressions = self.censor.get_suppressions(ctx.prev_primitives)

        return ctx

    def record_attempt(self, task_id: str, primitive: str, success: bool):
        """Record attempt for learning."""
        if task_id not in self._session_context:
            self._session_context[task_id] = {'prev_primitives': [], 'failed_sequences': []}

        self._session_context[task_id]['prev_primitives'].append(primitive)

        if not success:
            self._session_context[task_id]['failed_sequences'].append(
                self._session_context[task_id]['prev_primitives'].copy()
            )
```

### Task 8.2: Implement Anti-Hebbian Learning

**File**: `src/learning/temporal/temporal_network.py`

**Current**:
```python
def update_on_result(self, sequence: List[str], success: bool):
    factor = 1.1 if success else 0.9  # Too weak!
```

**Fix**:
```python
def update_on_result(self, sequence: List[str], success: bool, confidence: float = 1.0):
    """
    Hebbian/Anti-Hebbian learning with exponential updates.

    Success: weight *= (1 + 0.3 * confidence)  # Up to 1.3x
    Failure: weight *= (1 - 0.4 * confidence)  # Down to 0.6x (anti-Hebbian)
    """
    for i in range(len(sequence) - 1):
        edge = (canonicalize(sequence[i]), canonicalize(sequence[i+1]))

        if edge not in self.weights:
            self.weights[edge] = 1.0

        if success:
            # Hebbian: strengthen successful paths
            self.weights[edge] *= (1 + 0.3 * confidence)
            self.weights[edge] = min(self.weights[edge], 5.0)  # Cap at 5x
        else:
            # Anti-Hebbian: weaken failed paths
            self.weights[edge] *= (1 - 0.4 * confidence)
            self.weights[edge] = max(self.weights[edge], 0.1)  # Floor at 0.1x
```

### Task 8.3: Add Near-Miss Learning

**File**: `src/synthesis/tier_synthesizer.py`

**Problem**: 90% matches are discarded. Should learn from near-misses.

**Add after validation** (around line 820):
```python
def _handle_near_miss(self, decomp: TierDecomposition, accuracy: float, training_pairs: List):
    """Learn from near-misses (80-99% accuracy)."""
    if 80 <= accuracy < 100:
        # This decomposition is CLOSE - strengthen its components
        self.coordinator.temporal.update_on_result(
            [decomp.atomic_primitive],
            success=False,  # Not full success
            confidence=accuracy / 100.0  # But proportional learning
        )

        # Record what went wrong
        for pair in training_pairs:
            if not self._validate_single_pair(decomp, pair):
                self.coordinator.record_near_miss(
                    decomp.atomic_primitive,
                    pair,
                    accuracy
                )
```

---

## Phase 9: HIGH - RE-ARC Baseline Integration (Independent Audit)

### Task 9.1: Query RE-ARC Baselines in run_discovery.py

**File**: `src/cli/run_discovery.py` (or main synthesis entry)

**Problem**: 400 baselines in `data/clean_decompositions.json` loaded but NEVER queried.

**Fix** - Add before synthesis loop:
```python
def _query_rearc_baselines(self, training_pairs: List) -> Optional[TierDecomposition]:
    """Query RE-ARC baselines before attempting synthesis."""
    if not hasattr(self, '_rearc_baselines'):
        import json
        with open('data/clean_decompositions.json') as f:
            self._rearc_baselines = json.load(f)

    # Encode training pairs using HDC
    query_vector = self.encoder.encode_training_pairs(training_pairs)

    best_match = None
    best_similarity = 0.0

    for task_id, baseline in self._rearc_baselines.items():
        baseline_vector = baseline.get('hdc_encoding')
        if baseline_vector is None:
            continue

        similarity = self._cosine_similarity(query_vector, baseline_vector)

        if similarity > best_similarity:
            best_similarity = similarity
            best_match = baseline

    if best_similarity > 0.85:  # High confidence threshold
        return TierDecomposition.from_dict(best_match['decomposition'])

    return None
```

### Task 9.2: Implement Barbie Method SMASH

**File**: `src/lexicon/tier_lexicon.py`

**Theory**: "SMASH" training pairs together in HDC space to create query vector.

**Implementation**:
```python
def query_by_smash(self, training_pairs: List[Tuple[np.ndarray, np.ndarray]], top_k: int = 5) -> List[Tuple[str, float]]:
    """
    Barbie method: SMASH training pairs into single query vector.

    SMASH = XOR of all (input_hdc XOR output_hdc) across pairs
    This captures the "transformation essence" across examples.
    """
    smash_vector = None

    for inp, out in training_pairs:
        inp_hdc = self.encoder.encode(inp)
        out_hdc = self.encoder.encode(out)

        # XOR captures transformation
        pair_xor = np.logical_xor(inp_hdc > 0, out_hdc > 0).astype(float)
        pair_xor = pair_xor * 2 - 1  # Convert to bipolar

        if smash_vector is None:
            smash_vector = pair_xor
        else:
            # SMASH: accumulate XORs
            smash_vector = np.sign(smash_vector + pair_xor)

    # Query lexicon with smash vector
    return self.query_by_vector(smash_vector, top_k)
```

---

## Phase 10: HIGH - Family Encoding Layer 4 (Independent Audit)

### Task 10.1: Create Family Encoder

**File**: `src/encoding/family_encoder.py` (NEW FILE)

**Theory**: Layer 4 groups similar transformations into "families" for transfer.

**Implementation**:
```python
"""
Family Encoding (Layer 4) - Groups similar transformations.

Families:
- SPATIAL: translate, rotate, mirror, scale
- COLOR: recolor, swap, fill, flood
- STRUCTURAL: partition, merge, connect, extract
- CONDITIONAL: foreach, filter, branch
- COMPOSITE: chain, repeat, compose
"""

from dataclasses import dataclass
from typing import Dict, List, Set
import numpy as np

TRANSFORMATION_FAMILIES = {
    'SPATIAL': {'translate', 'shift', 'move', 'rot90', 'rot180', 'rot270',
                'hmirror', 'vmirror', 'dmirror', 'scale', 'upscale', 'downscale',
                'gravity', 'gravity_drop', 'slide'},
    'COLOR': {'recolor', 'replace', 'swap_colors', 'fill', 'flood_fill',
              'paint', 'tint', 'colorize'},
    'STRUCTURAL': {'partition', 'merge', 'connect', 'extract', 'split',
                   'crop', 'trim', 'subgrid', 'objects'},
    'CONDITIONAL': {'foreach', 'mapply', 'apply', 'sfilter', 'mfilter',
                    'branch', 'switch'},
    'COMPOSITE': {'chain', 'compose', 'repeat', 'power', 'sequence',
                  'hconcat', 'vconcat'},
}

@dataclass
class FamilyEncoding:
    """Encoding of a transformation at the family level."""
    primary_family: str
    secondary_families: List[str]
    family_vector: np.ndarray  # HDC vector representing family membership

class FamilyEncoder:
    """Encodes transformations at the family level."""

    def __init__(self, dim: int = 10000):
        self.dim = dim
        self._family_vectors = self._generate_family_vectors()

    def _generate_family_vectors(self) -> Dict[str, np.ndarray]:
        """Generate orthogonal HDC vectors for each family."""
        vectors = {}
        for family in TRANSFORMATION_FAMILIES:
            vectors[family] = np.random.choice([-1, 1], size=self.dim)
        return vectors

    def encode_primitive(self, primitive: str) -> FamilyEncoding:
        """Encode a primitive at the family level."""
        from src.primitives.name_map import canonicalize
        prim = canonicalize(primitive)

        primary = None
        secondary = []

        for family, members in TRANSFORMATION_FAMILIES.items():
            if prim in members:
                if primary is None:
                    primary = family
                else:
                    secondary.append(family)

        if primary is None:
            primary = 'COMPOSITE'  # Default

        # Create family vector
        vector = self._family_vectors[primary].copy()
        for fam in secondary:
            vector = np.sign(vector + 0.5 * self._family_vectors[fam])

        return FamilyEncoding(primary, secondary, vector)

    def find_family_siblings(self, primitive: str) -> List[str]:
        """Find other primitives in the same family."""
        encoding = self.encode_primitive(primitive)
        family = encoding.primary_family
        return list(TRANSFORMATION_FAMILIES.get(family, set()))
```

### Task 10.2: Wire Family Encoding to Synthesis

**File**: `src/synthesis/tier_synthesizer.py`

**Add family-based fallback**:
```python
def _expand_with_family_siblings(self, primitive: str, confidence: float) -> List[Tuple[str, float]]:
    """If primitive fails, try family siblings."""
    siblings = self.family_encoder.find_family_siblings(primitive)

    # Return siblings with reduced confidence
    return [(sib, confidence * 0.7) for sib in siblings if sib != primitive]
```

---

## Phase 11: Documentation Updates

### Task 7.1: Update Architecture Documents

After implementation, update:
1. `/Users/rohanvinaik/rohan-vinaik.github.io/papers/AI_Experiments/VIP/ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md`
   - Bump to v11.4
   - Add v11.4 Update section documenting comprehensive fixes

2. `/Users/rohanvinaik/rohan-vinaik.github.io/papers/AI_Experiments/VIP/ARC_SYSTEM_WALKTHROUGH_v5.0.md`
   - Bump to v5.5
   - Add troubleshooting section for new integration points

3. `/Users/rohanvinaik/rohan-vinaik.github.io/papers/AI_Experiments/VIP/ARC_CONCEPTUAL_ARCHITECTURE.md`
   - Bump to v1.5
   - Update Part VIII with additional fixes
   - Add new diagrams showing tier-aware execution flow

4. `/Users/rohanvinaik/ARC/prompts/arc/REFERENCE.md`
   - Add comprehensive tier execution section
   - Update name canonicalization examples
   - Add RE-ARC baseline query documentation

---

## Implementation Order

```
=== EXTERNAL AUDIT PHASES ===

Phase 1: Detection → Execution (HIGHEST IMPACT)
├── Task 1.1: Global canonicalization in naive_synthesizer.py
└── Task 1.2: Verify stack semantics

Phase 2: Tier-Aware Execution
├── Task 2.1: Create execute_tier_decomposition()
└── Task 2.2: Wire TierSynthesizer to use it

Phase 3: Learning Networks (External)
├── Task 3.1: Enforce UDLA suggestions
└── Task 3.2: Enforce Censor filtering

Phase 4: RE-ARC Transfer (External)
├── Task 4.1: Add find_similar_by_delta()
└── Task 4.2: Query baselines before synthesis

Phase 5: OTP Expansion
└── Task 5.1: Expand PRIMITIVE_TO_BANK (55 → 200+)

Phase 6: PIR Connection
└── Task 6.1: Wire PIR operators to decomposition

=== INDEPENDENT AUDIT PHASES ===

Phase 7: Detection Enhancement (CRITICAL for 98-100%)
├── Task 7.1: Implement gravity detector (+5-8%)
├── Task 7.2: Fix detect_periodicity() stub (+3-5%)
├── Task 7.3: Boost ground symbols 0.15→0.40 (+2-4%)
└── Task 7.4: Add hole/topology detection (+2-4%)

Phase 8: Learning Network Fixes
├── Task 8.1: Fix DimensionalContext carryover
├── Task 8.2: Implement anti-Hebbian learning (exponential)
└── Task 8.3: Add near-miss learning (80-99% accuracy)

Phase 9: RE-ARC Baseline Integration
├── Task 9.1: Query RE-ARC baselines in run_discovery.py
└── Task 9.2: Implement Barbie method SMASH

Phase 10: Family Encoding (Layer 4)
├── Task 10.1: Create family_encoder.py (NEW FILE)
└── Task 10.2: Wire family encoding to synthesis

Phase 11: Documentation
└── Task 11.1: Update all architecture documents to reflect fixes
```

---

## Files to Modify

### External Audit Files

| Phase | File | Changes |
|-------|------|---------|
| 1 | `src/synthesis/naive_synthesizer.py` | Global canonicalize import, wrap all boost keys |
| 2 | `src/transformation/primitive_executor.py` | Add execute_tier_decomposition() method |
| 2 | `src/synthesis/tier_synthesizer.py` | Wire tier-aware execution |
| 3 | `src/synthesis/tier_synthesizer.py` | Enforce UDLA/Censor |
| 4 | `src/lexicon/tier_lexicon.py` | Add find_similar_by_delta() |
| 4 | `src/synthesis/tier_synthesizer.py` | Query RE-ARC baselines |
| 5 | `src/otp/elimination.py` | Expand PRIMITIVE_TO_BANK |
| 6 | `src/synthesis/naive_synthesizer.py` | Wire PIR operators |

### Independent Audit Files

| Phase | File | Changes |
|-------|------|---------|
| 7.1 | `src/synthesis/naive_synthesizer.py` | Add `_detect_gravity()` method |
| 7.2 | `src/transformation/perception_primitives.py` | Fix `detect_periodicity()` stub |
| 7.3 | `src/synthesis/naive_synthesizer.py` | Change ground_boost 0.15→0.40 |
| 7.4 | `src/transformation/perception_primitives.py` | Add `detect_holes()` function |
| 8.1 | `src/learning/dimensions/coordinator.py` | Fix DimensionalContext carryover |
| 8.2 | `src/learning/temporal/temporal_network.py` | Implement anti-Hebbian (exponential) |
| 8.3 | `src/synthesis/tier_synthesizer.py` | Add `_handle_near_miss()` |
| 9.1 | `src/cli/run_discovery.py` | Add RE-ARC baseline query |
| 9.2 | `src/lexicon/tier_lexicon.py` | Implement Barbie SMASH |
| 10.1 | `src/encoding/family_encoder.py` | **NEW FILE** - FamilyEncoder class |
| 10.2 | `src/synthesis/tier_synthesizer.py` | Wire family encoding |
| 11 | `VIP/*.md`, `prompts/arc/*.md` | Documentation updates |

---

## Verification Strategy

After each phase:
```bash
# Syntax check
PYTHONPATH=. python -c "from src.synthesis.naive_synthesizer import NaiveSynthesizer"

# Unit tests
PYTHONPATH=. ./arc verify

# Quick synthesis test
PYTHONPATH=. python -c "
from src.synthesis.tier_synthesizer import TierSynthesizer
from src.transformation.primitive_executor import PrimitiveExecutor
import numpy as np
# Test code here
"

# Full pipeline test (after all phases)
PYTHONPATH=. ./arc run discover --tasks 50 --timeout 30
```

---

## Expected Outcomes

| Metric | Before | After External Audit | After Independent Audit | Combined |
|--------|--------|---------------------|------------------------|----------|
| Detection | 93.6% | ~95% | **98-100%** | **98-100%** |
| Synthesis | 6.1% | ~25-30% | ~50-60% | **70-90%** |
| OTP elimination | ~30% | ~40% | ~55% | ~58% |
| Transfer learning | None | RE-ARC queries | Family-based | Full |
| Learning | None | Weak UDLA | Active Hebbian | Full |

### Detection Improvement Breakdown (Independent Audit)

| Fix | Expected Gain | Cumulative |
|-----|--------------|------------|
| Gravity detector | +5-8% | 98.6-101.6% |
| Periodicity stub fix | +3-5% | 96.6-98.6% |
| Ground symbol boost | +2-4% | 95.6-97.6% |
| Hole/topology detection | +2-4% | 95.6-97.6% |

*Note: Some gains overlap; realistic combined gain is 4-7% beyond external audit's 95%*

---

## Checklist

### External Audit Tasks

- [ ] P1.1: Global canonicalization in naive_synthesizer.py
- [ ] P1.2: Verify stack semantics fix
- [ ] P2.1: execute_tier_decomposition() in primitive_executor.py
- [ ] P2.2: Wire TierSynthesizer to tier-aware execution
- [ ] P3.1: Enforce UDLA suggestions in ranking
- [ ] P3.2: Enforce Censor filtering
- [ ] P4.1: find_similar_by_delta() in tier_lexicon.py
- [ ] P4.2: Query RE-ARC before synthesis
- [ ] P5.1: Expand PRIMITIVE_TO_BANK to 200+
- [ ] P6.1: Wire PIR operators to decomposition

### Independent Audit Tasks

- [ ] P7.1: Implement gravity detector in naive_synthesizer.py
- [ ] P7.2: Fix detect_periodicity() stub in perception_primitives.py
- [ ] P7.3: Boost ground symbols 0.15→0.40
- [ ] P7.4: Add detect_holes() in perception_primitives.py
- [ ] P8.1: Fix DimensionalContext carryover in coordinator.py
- [ ] P8.2: Implement anti-Hebbian learning (exponential decay)
- [ ] P8.3: Add near-miss learning (80-99% accuracy)
- [ ] P9.1: Query RE-ARC baselines in run_discovery.py
- [ ] P9.2: Implement Barbie method SMASH in tier_lexicon.py
- [ ] P10.1: Create family_encoder.py (NEW FILE)
- [ ] P10.2: Wire family encoding to synthesis

### Documentation Tasks

- [ ] P11.1: Update ARC_RECURSIVE_AGI_ARCHITECTURE to v11.5
- [ ] P11.2: Update ARC_SYSTEM_WALKTHROUGH to v5.5
- [ ] P11.3: Update ARC_CONCEPTUAL_ARCHITECTURE to v1.5
- [ ] P11.4: Update prompts/arc/REFERENCE.md

---

## Key Differences: External vs Independent Audit

| Aspect | External Audit | Independent Audit |
|--------|----------------|-------------------|
| Detection target | 95% | **98-100%** |
| Gravity detector | Not mentioned | **Critical gap (+5-8%)** |
| Periodicity stub | Not identified | **Critical gap (+3-5%)** |
| Family Encoding | Not mentioned | **Layer 4 NOT implemented** |
| Barbie method | Not mentioned | **SMASH not implemented** |
| Near-miss learning | Not mentioned | **90% matches discarded** |
| DimensionalContext | Partially addressed | **Always starts empty** |
| Anti-Hebbian | Not mentioned | **Only weak 0.9x decay** |

---

## CRITICAL: Maximum Decomposition Framework

**User Requirement**: "A horizontal and a vertical line are a combination of [line] and [rot90]. RIGOROUSLY document EVERY POSSIBLE decomposition that aligns with this primitive decomposition priority."

### Core Principle

Every compound primitive MUST be expressible as a composition of lower-tier atomic operations. The atomic foundation is:

**THE SINGLE ATOMIC PRIMITIVE**: `draw_line(grid, start, end, color)`
- Draws from point A to point B using Bresenham's algorithm
- Location: `src/dsl/dsl.py:10183`
- ALL line-based operations compose from this

### Tier Hierarchy for Decomposition

```
TIER -1: MODIFIERS
├── direction: UP, DOWN, LEFT, RIGHT
├── bounds: (min_r, max_r, min_c, max_c)
├── colors: frame_color, marker_color, background
└── distance: integer offset

TIER 0: PERCEPTION
├── ofcolor(grid, color) → positions
├── bounding_box(positions) → bounds
├── is_boundary(pos, bounds) → bool
└── is_interior(pos, bounds) → bool

TIER 0.5: SELECTORS
├── filter_by_row(positions, row) → positions
├── filter_by_column(positions, col) → positions
├── group_by_row(positions) → {row: positions}
└── group_by_column(positions) → {col: positions}

TIER 1: ATOMIC TRANSFORMS
├── draw_line(grid, start, end, color) ← FUNDAMENTAL
├── set_pixel(grid, pos, color)
└── clear_region(grid, bounds, background)

TIER 2: COMBINATORS
├── foreach(collection, transform)
├── compose(f1, f2, ...)
└── bind(func, **partial_args)
```

---

## Case Study: Task baf41dbf (extend_frame_to_markers)

### Task Analysis

**Input Pattern**:
- Rectangular frame of color 3 with internal grid lines
- Scattered markers of color 6

**Output Pattern**:
- Frame extends to be adjacent to all markers
- Internal lines extend to span the new boundaries

### Current Implementation (MONOLITHIC - ANTI-PATTERN)

**Location**: `src/dsl/dsl.py:6541-6664` (123 lines!)

**Problems**:
1. Single function does EVERYTHING
2. No reusable components
3. Cannot compose with other primitives
4. Task-specific logic embedded

### Maximum Decomposition

```python
# =============================================================================
# TIER 0: PERCEPTION - Find what we're working with
# =============================================================================

def find_frame_structure(grid, frame_color):
    """
    Perceive a frame and its internal structure.
    Returns: FrameStructure(boundary_lines, internal_h_lines, internal_v_lines)
    """
    positions = ofcolor(grid, frame_color)
    bounds = bounding_box(positions)

    # Separate boundary from interior
    boundary = filter_boundary(positions, bounds)
    interior = filter_interior(positions, bounds)

    # Group interior by orientation
    h_lines = group_by_row(interior)      # {row: [cols]}
    v_lines = group_by_column(interior)   # {col: [rows]}

    return FrameStructure(bounds, h_lines, v_lines)

def find_marker_positions(grid, marker_color):
    """Perceive marker locations."""
    return ofcolor(grid, marker_color)

# =============================================================================
# TIER 1.5: FORCES - Compute target state
# =============================================================================

def compute_adjacent_bounds(old_bounds, marker_positions):
    """
    Compute new bounds such that frame is adjacent to all markers.

    Force: "attract" bounds toward markers until adjacent.
    """
    r_min, r_max, c_min, c_max = old_bounds
    new_bounds = list(old_bounds)

    for mr, mc in marker_positions:
        # Extend up if marker above
        if mr < r_min:
            new_bounds[0] = min(new_bounds[0], mr + 1)
        # Extend down if marker below
        if mr > r_max:
            new_bounds[1] = max(new_bounds[1], mr - 1)
        # Extend left if marker left
        if mc < c_min:
            new_bounds[2] = min(new_bounds[2], mc + 1)
        # Extend right if marker right
        if mc > c_max:
            new_bounds[3] = max(new_bounds[3], mc - 1)

    return tuple(new_bounds)

# =============================================================================
# TIER 1: ATOMIC TRANSFORMS - Individual operations
# =============================================================================

def draw_horizontal_line(grid, row, c_start, c_end, color):
    """Draw horizontal line = draw_line with same row."""
    return draw_line(grid, (row, c_start), (row, c_end), color)

def draw_vertical_line(grid, col, r_start, r_end, color):
    """Draw vertical line = draw_line with same column."""
    return draw_line(grid, (r_start, col), (r_end, col), color)

def draw_rectangle_frame(grid, bounds, color):
    """
    Draw rectangle outline = 4 draw_line calls.

    DECOMPOSITION:
      draw_rectangle_frame = compose(
        draw_horizontal_line(top),
        draw_horizontal_line(bottom),
        draw_vertical_line(left),
        draw_vertical_line(right)
      )
    """
    r_min, r_max, c_min, c_max = bounds
    grid = draw_horizontal_line(grid, r_min, c_min, c_max, color)  # Top
    grid = draw_horizontal_line(grid, r_max, c_min, c_max, color)  # Bottom
    grid = draw_vertical_line(grid, c_min, r_min, r_max, color)    # Left
    grid = draw_vertical_line(grid, c_max, r_min, r_max, color)    # Right
    return grid

def clear_frame_region(grid, bounds, background=0):
    """Clear a rectangular region (only frame_color pixels)."""
    r_min, r_max, c_min, c_max = bounds
    result = [list(row) for row in grid]
    for r in range(r_min, r_max + 1):
        for c in range(c_min, c_max + 1):
            if result[r][c] == frame_color:
                result[r][c] = background
    return tuple(tuple(row) for row in result)

# =============================================================================
# TIER 2: COMBINATORS - Compose the solution
# =============================================================================

def extend_frame_to_markers_decomposed(
    grid, frame_color, marker_color, background=0
):
    """
    Maximum decomposition solution for baf41dbf.

    COMPOSITION TREE:

    extend_frame_to_markers =
      compose(
        # PERCEIVE
        find_frame_structure(frame_color),
        find_marker_positions(marker_color),

        # COMPUTE FORCE
        compute_adjacent_bounds,

        # TRANSFORM
        clear_frame_region(old_bounds),
        draw_rectangle_frame(new_bounds),
        foreach(internal_h_lines, extend_h_line_to_new_width),
        foreach(internal_v_lines, extend_v_line_to_new_height)
      )
    """
    # STEP 1: PERCEIVE
    frame = find_frame_structure(grid, frame_color)
    markers = find_marker_positions(grid, marker_color)

    # STEP 2: COMPUTE NEW BOUNDS (FORCE)
    old_bounds = frame.bounds
    new_bounds = compute_adjacent_bounds(old_bounds, markers)
    new_r_min, new_r_max, new_c_min, new_c_max = new_bounds

    # STEP 3: CLEAR OLD FRAME
    result = clear_frame_region(grid, old_bounds, background)

    # STEP 4: DRAW NEW BOUNDARY (4 draw_line compositions)
    result = draw_rectangle_frame(result, new_bounds, frame_color)

    # STEP 5: EXTEND INTERNAL HORIZONTAL LINES
    # foreach(h_lines, draw_horizontal_line)
    for row in frame.h_lines:
        if new_r_min < row < new_r_max:  # Still interior
            result = draw_horizontal_line(
                result, row, new_c_min + 1, new_c_max - 1, frame_color
            )

    # STEP 6: EXTEND INTERNAL VERTICAL LINES
    # foreach(v_lines, draw_vertical_line)
    for col in frame.v_lines:
        if new_c_min < col < new_c_max:  # Still interior
            result = draw_vertical_line(
                result, col, new_r_min + 1, new_r_max - 1, frame_color
            )

    return result
```

### Decomposition Verification Checklist

| Component | Tier | Existing? | Location |
|-----------|------|-----------|----------|
| `draw_line` | 1 | ✓ | `dsl.py:10183` |
| `ofcolor` | 0 | ✓ | `dsl.py:1234` |
| `bounding_box` | 0 | ✓ | `dsl.py:1301` (as `ulcorner`/`lrcorner`) |
| `filter_boundary` | 0.5 | ✗ | **NEED TO ADD** |
| `filter_interior` | 0.5 | ✗ | **NEED TO ADD** |
| `group_by_row` | 0.5 | ✗ | **NEED TO ADD** |
| `group_by_column` | 0.5 | ✗ | **NEED TO ADD** |
| `compute_adjacent_bounds` | 1.5 | ✗ | **NEED TO ADD** |
| `draw_horizontal_line` | 1 | ✓ | Wrapper around `draw_line` |
| `draw_vertical_line` | 1 | ✓ | Wrapper around `draw_line` |
| `draw_rectangle_frame` | 1 | ✓ | `dsl.py:10228` (but can compose from draw_line) |
| `foreach` | 2 | ✓ | `dsl.py` (as `mapply`) |
| `compose` | 2 | ✓ | `dsl.py:600` |

### Missing Atomic Primitives to Add

**1. Position Selectors (Tier 0.5)**

```python
# File: src/dsl/dsl.py - Add to SECTION 3: BASIC PRIMITIVES

def filter_boundary_positions(positions, bounds):
    """
    Filter positions to keep only those on the boundary.
    Tier 0.5 Selector.
    """
    r_min, r_max, c_min, c_max = bounds
    return frozenset(
        (r, c) for r, c in positions
        if r == r_min or r == r_max or c == c_min or c == c_max
    )

def filter_interior_positions(positions, bounds):
    """
    Filter positions to keep only those in the interior.
    Tier 0.5 Selector.
    """
    r_min, r_max, c_min, c_max = bounds
    return frozenset(
        (r, c) for r, c in positions
        if r_min < r < r_max and c_min < c < c_max
    )

def group_positions_by_row(positions):
    """
    Group positions by their row coordinate.
    Tier 0.5 Selector.
    Returns: {row: frozenset of columns}
    """
    from collections import defaultdict
    groups = defaultdict(set)
    for r, c in positions:
        groups[r].add(c)
    return {r: frozenset(cols) for r, cols in groups.items()}

def group_positions_by_column(positions):
    """
    Group positions by their column coordinate.
    Tier 0.5 Selector.
    Returns: {col: frozenset of rows}
    """
    from collections import defaultdict
    groups = defaultdict(set)
    for r, c in positions:
        groups[c].add(r)
    return {c: frozenset(rows) for c, rows in groups.items()}
```

**2. Force Primitive (Tier 1.5)**

```python
# File: src/dsl/dsl.py - Add to SECTION 12: COMPOUND PRIMITIVES

def compute_bounds_adjacent_to_markers(
    current_bounds: Tuple[int, int, int, int],
    marker_positions: FrozenSet[Tuple[int, int]]
) -> Tuple[int, int, int, int]:
    """
    Compute new bounds such that they are adjacent to all markers.

    Tier 1.5 Force: "attract" bounds toward markers.

    Args:
        current_bounds: (r_min, r_max, c_min, c_max)
        marker_positions: Set of (row, col) marker positions

    Returns:
        New bounds tuple
    """
    r_min, r_max, c_min, c_max = current_bounds
    new_r_min, new_r_max = r_min, r_max
    new_c_min, new_c_max = c_min, c_max

    for mr, mc in marker_positions:
        if mr < r_min:
            new_r_min = min(new_r_min, mr + 1)  # Adjacent = marker + 1
        if mr > r_max:
            new_r_max = max(new_r_max, mr - 1)  # Adjacent = marker - 1
        if mc < c_min:
            new_c_min = min(new_c_min, mc + 1)
        if mc > c_max:
            new_c_max = max(new_c_max, mc - 1)

    return (new_r_min, new_r_max, new_c_min, new_c_max)
```

---

## Implementation Priority for baf41dbf

### Phase 1: Add Missing Tier 0.5 Selectors
1. `filter_boundary_positions()`
2. `filter_interior_positions()`
3. `group_positions_by_row()`
4. `group_positions_by_column()`

### Phase 2: Add Tier 1.5 Force
1. `compute_bounds_adjacent_to_markers()`

### Phase 3: Rewrite `extend_frame_to_markers` Using Composition
- Delete current 123-line monolithic implementation
- Replace with ~30-line composed version
- Verify all training pairs pass

### Phase 4: Add Detection
- Add `_detect_frame_extension()` to `naive_synthesizer.py`
- Register boost: `boosts[canonicalize("extend_frame_to_markers")] = 0.95`

### Phase 5: E2E Verification
```bash
PYTHONPATH=/Users/rohanvinaik/ARC python3 tests/test_e2e_pipeline.py --task baf41dbf --verbose
```

---

## Anti-Patterns to Avoid

### ❌ WRONG: Monolithic Primitive

```python
def extend_frame_to_markers(grid, frame_color, marker_color):
    # 100+ lines doing everything inline
    # No reusable components
    # Cannot compose with other operations
    pass
```

### ✓ CORRECT: Maximum Decomposition

```python
extend_frame_to_markers = compose(
    find_frame_structure,           # Tier 0: Perception
    find_marker_positions,          # Tier 0: Perception
    compute_adjacent_bounds,        # Tier 1.5: Force
    clear_old_frame,                # Tier 1: Transform
    draw_rectangle_frame,           # Tier 1: Transform (4x draw_line)
    foreach(h_lines, extend_h),     # Tier 2 + Tier 1
    foreach(v_lines, extend_v)      # Tier 2 + Tier 1
)
```

---

## COMPREHENSIVE PRIMITIVE AUDIT

### Summary Statistics

| Tier | Count | Description |
|------|-------|-------------|
| -1 (Modifiers) | 2 | Type aliases, constants |
| 0 (Perception) | 85 | Pure queries, no transformation |
| 0.5 (Selectors) | 35 | Filter/extract subsets |
| 1 (Atomic Transforms) | 95 | Indivisible operations |
| 1.5 (Forces) | 40 | Physical-like behaviors |
| 2 (Combinators) | 25 | Higher-order functions |
| 3 (Compound - ANTI-PATTERN) | **75+** | **NEED DECOMPOSITION** |
| **TOTAL** | ~370+ | Functions in dsl.py |

---

## TRUE ATOMIC PRIMITIVES (Level 0 - Irreducible)

These are the canonical building blocks. ALL other primitives should compose from these.

### 1. PIXEL OPERATIONS
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `set_pixel` | 3528 | `(grid, row, col, color) -> Grid` | ✓ EXISTS |
| `get_pixel` | - | `(grid, row, col) -> Integer` | ✗ **MISSING** |

### 2. ROTATION (Single Atomic)
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `rot90` | 1465 | `(grid) -> Grid` | ✓ TRUE ATOMIC |
| `rot180` | 1471 | Should = `rot90(rot90(grid))` | ✗ **REIMPLEMENTS** |
| `rot270` | 1477 | Should = `rot90(rot90(rot90(grid)))` | ✗ **REIMPLEMENTS** |

### 3. MIRROR (Two Atomics)
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `vmirror` | 1489 | `(piece) -> Piece` | ✓ TRUE ATOMIC |
| `hmirror` | 1483 | `(piece) -> Piece` | ✓ TRUE ATOMIC |
| `dmirror` | 1510 | Diagonal | ✓ ATOMIC (transpose) |
| `cmirror` | 1495 | = `vmirror(dmirror(vmirror))` | ✓ **CORRECT COMPOSITION** |

### 4. FILL/PAINT
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `fill` | 1544 | `(grid, value, patch) -> Grid` | ✓ TRUE ATOMIC |
| `paint` | 1568 | `(grid, obj) -> Grid` | ✓ TRUE ATOMIC |

### 5. LINE DRAWING
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `draw_line` | 10183 | `(grid, start, end, color) -> Grid` | ✓ TRUE ATOMIC (Bresenham) |

### 6. COLOR MAPPING
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `recolor` | 1221 | `(value, patch) -> Object` | ✓ TRUE ATOMIC |

### 7. QUERY PRIMITIVES
| Primitive | Line | Signature | Status |
|-----------|------|-----------|--------|
| `height` | 1096 | `(piece) -> Integer` | ✓ TRUE ATOMIC |
| `width` | 1107 | `(piece) -> Integer` | ✓ TRUE ATOMIC |
| `shape` | 1118 | = `(height, width)` | ✓ Correct composition |

---

## CRITICAL COMPOSITION VIOLATIONS

### Rotation Family (Should Compose from rot90)
```python
# CURRENT (WRONG - reimplements):
def rot180(grid): return tuple(tuple(row[::-1]) for row in grid[::-1])
def rot270(grid): return tuple(tuple(row[::-1]) for row in zip(*grid[::-1]))[::-1]

# SHOULD BE:
def rot180(grid): return rot90(rot90(grid))
def rot270(grid): return rot90(rot90(rot90(grid)))
```

### Fill Family (Should Compose from fill)
```python
# row_fill CURRENT (WRONG - reimplements):
def row_fill(grid, row, color):
    return tuple(tuple(color for c in range(w)) if r == row else grid[r] ...)

# SHOULD BE:
def row_fill(grid, row, color):
    indices = frozenset((row, c) for c in range(width(grid)))
    return fill(grid, color, indices)
```

### Pixel Operations (Should Use set_pixel)
```python
# copy_pixel CURRENT (WRONG):
result[dst_row][dst_col] = grid[src_row][src_col]

# SHOULD BE:
src_color = get_pixel(grid, src_row, src_col)
return set_pixel(grid, dst_row, dst_col, src_color)
```

---

## TIER 3 ANTI-PATTERNS (75+ Functions)

### Worst Offenders (>100 lines, massive duplication)

| Function | Line | Lines | Issue | Decomposition Needed |
|----------|------|-------|-------|---------------------|
| `extend_to_boundary` | 6394 | 147 | 4 code paths, 33 conditionals | 5 functions |
| `slide_to_next_marker` | 7335 | 134 | 3 nested concerns | 5 functions |
| `extend_frame_to_markers` | 6541 | 126 | 3 concerns mixed | 6 functions |
| `fill_diagonal_x_regions` | 6199 | 100 | Task-specific hardcoding | 4 functions |
| `clear_noise_near_boundary` | 7237 | 98 | Duplicated v/h branches | 3 functions |
| `extend_partial_by_template` | 7763 | 97 | Undecomposed | Review |

### Directional Duplication Families

**GRAVITY FAMILY** (6 functions = 130 lines of duplicated code)
- `gravity_down` (3972), `gravity_up` (3995), `gravity_left` (4016), `gravity_right` (4037)
- `gravity_drop` (6299), `gravity_collapse_to_row` (5119)
- **CONSOLIDATE TO:** `gravity(grid, color, direction, style, background)`

**PROPAGATE FAMILY** (8 functions = 250+ lines)
- `propagate_right/left/down/up` (3031-3094)
- `propagate_to_neighbors` (5955), `propagate_with_bounds` (3170)
- `propagate_to_center` (4993), `inverse_pyramid_propagate` (6750)
- **CONSOLIDATE TO:** `propagate(grid, src_color, tgt_color, direction, bounds)`

**EXTEND FAMILY** (7 functions = 298+ lines)
- `extend_down/up/left/right` (1989-2096)
- `extend_to_edge` (3786), `extend_to_boundary` (6394), `extend_frame_to_markers` (6541)
- **CONSOLIDATE TO:** `extend(grid, color, direction, style, background)`

### Dead Code (Unused/Underutilized)
| Function | Line | Lines | Usage |
|----------|------|-------|-------|
| `draw_line` | 10183 | 45 | Called 1x (tests only) |
| `draw_rectangle` | 10228 | 33 | Called 1x (tests only) |

---

## COMPOSITION DEPENDENCY GRAPH

```
LEVEL 0 - TRUE ATOMICS (Irreducible):
├── PIXEL: set_pixel, get_pixel (MISSING)
├── TRANSFORM: rot90, vmirror, hmirror, dmirror
├── FILL: fill, paint
├── LINE: draw_line
├── COLOR: recolor
└── QUERY: height, width

LEVEL 1 - Direct Compositions (Use 1 Atomic):
├── rot180 = rot90 ∘ rot90 (CURRENTLY REIMPLEMENTS - FIX)
├── rot270 = rot90 ∘ rot90 ∘ rot90 (CURRENTLY REIMPLEMENTS - FIX)
├── cmirror = vmirror ∘ dmirror ∘ vmirror (CORRECT)
├── shape = (height, width) (CORRECT)
├── row_fill = fill ∘ row_indices (CURRENTLY REIMPLEMENTS - FIX)
├── col_fill = fill ∘ col_indices (CURRENTLY REIMPLEMENTS - FIX)
└── copy_pixel = get_pixel + set_pixel (CURRENTLY REIMPLEMENTS - FIX)

LEVEL 2 - Spatial Operations:
├── gravity(direction) = compose directional primitives
├── propagate(direction) = compose directional primitives
├── extend(direction) = compose directional primitives
└── draw_rectangle = 4x draw_line (CURRENTLY REIMPLEMENTS)

LEVEL 3 - Complex Compounds (Should Compose from L0-L2):
├── extend_to_boundary = detect_orientation + extend(direction)
├── extend_frame_to_markers = find_box + expand + draw_rectangle + foreach
├── fill_interior = flood_fill + invert
├── complete_symmetry = mirror + merge
└── [75+ more functions needing decomposition]
```

---

## REFACTORING PRIORITY ROADMAP

### Phase 0: Add Missing Atomic
- [ ] Add `get_pixel(grid, row, col) -> Integer`

### Phase 1: Fix Composition Violations
- [ ] `rot180` = `rot90(rot90(grid))`
- [ ] `rot270` = `rot90(rot90(rot90(grid)))`
- [ ] `row_fill` uses `fill()`
- [ ] `col_fill` uses `fill()`
- [ ] `copy_pixel` uses `get_pixel` + `set_pixel`
- [ ] `swap_pixels` uses `get_pixel` + `set_pixel`

### Phase 2: Consolidate Directional Families
- [ ] `gravity(direction)` - consolidates 6 functions (130 lines → 30)
- [ ] `propagate(direction)` - consolidates 8 functions (250 lines → 50)
- [ ] `extend(direction)` - consolidates 7 functions (298 lines → 50)

### Phase 3: Decompose Worst Offenders
- [ ] `extend_to_boundary` (147 lines → 5 functions)
- [ ] `slide_to_next_marker` (134 lines → 5 functions)
- [ ] `extend_frame_to_markers` (126 lines → 6 functions)
- [ ] `fill_diagonal_x_regions` (100 lines → 4 functions)

### Phase 4: Remove Dead Code
- [ ] Verify `draw_line` usage, integrate or remove
- [ ] Verify `draw_rectangle` usage, integrate or remove

---

## REQUIRED PRIMITIVE DESIGN PROCESS

**This process MUST be followed when designing new primitives based on discovery phase results:**

### Step 1: Pattern Analysis
1. Identify the transformation from input→output
2. List ALL sub-operations involved
3. Document what changes vs what stays the same

### Step 2: Decomposition Check
For EACH sub-operation, ask:
- Does this exist as a Level 0-1 atomic? → USE IT
- Can it be expressed as composition of atomics? → COMPOSE IT
- Is it truly new and irreducible? → Document why before creating

### Step 3: Tier Assignment
| If the operation... | Assign Tier |
|---------------------|-------------|
| Queries without transforming | 0 |
| Filters/selects subsets | 0.5 |
| Assigns semantic roles | 0.75 |
| Single indivisible transform | 1 |
| Physical-like behavior (gravity/attract) | 1.5 |
| Higher-order (foreach/compose) | 2 |
| Composes multiple tiers | 3 (MUST DECOMPOSE) |

### Step 4: Implementation Rules
1. **NEVER** create 50+ line functions
2. **NEVER** duplicate directional logic (use parameters)
3. **NEVER** hardcode task-specific values
4. **ALWAYS** compose from existing atomics when possible
5. **ALWAYS** use `draw_line` for line operations (not reimplementing)
6. **ALWAYS** use `fill` for bulk fill operations (not reimplementing)

### Step 5: Verification
Before adding primitive:
```bash
# Check if atomic exists
grep -n "def <primitive_name>" src/dsl/dsl.py

# Check for similar functions
grep -n "<keyword>" src/dsl/dsl.py

# Verify no reimplementation
# If >30 lines, likely needs decomposition
```

---

## PROMPT DOCUMENT UPDATES REQUIRED

### File: `prompts/arc/AGENT_PROMPT.md`

Add the following section after "The Decomposition Test" (around line 224):

```markdown
### MANDATORY: Maximum Decomposition Analysis

**Before implementing ANY new primitive, you MUST complete this analysis:**

#### Step 1: Identify TRUE ATOMICS Used

Reference the canonical atomic primitives:

| Category | Atomic | Location |
|----------|--------|----------|
| PIXEL | `set_pixel`, `get_pixel` | dsl.py:3528, MISSING |
| TRANSFORM | `rot90` | dsl.py:1465 |
| MIRROR | `vmirror`, `hmirror`, `dmirror` | dsl.py:1483-1510 |
| FILL | `fill`, `paint` | dsl.py:1544, 1568 |
| LINE | `draw_line` | dsl.py:10183 |
| COLOR | `recolor` | dsl.py:1221 |
| QUERY | `height`, `width` | dsl.py:1096, 1107 |

#### Step 2: Document Decomposition Tree

For the proposed primitive, write:
```
my_primitive = compose(
    tier_0_perception_call,     # e.g., ofcolor(grid, color)
    tier_0.5_selector_call,     # e.g., filter_by_position
    tier_1_atomic_transform,    # e.g., draw_line, rot90
    tier_2_combinator           # e.g., foreach, compose
)
```

#### Step 3: Verify Composition Rules

| Rule | Check |
|------|-------|
| Uses existing atomics? | `grep -n "def <name>" src/dsl/dsl.py` |
| < 30 lines? | Count lines in implementation |
| No directional duplication? | Check for _up/_down/_left/_right variants |
| No hardcoded colors? | Check for literal color values |
| No task-specific logic? | Check for grid size assumptions |

#### Step 4: Anti-Pattern Detection

**REJECT if any apply:**
- [ ] Function > 50 lines
- [ ] Reimplements rot90/vmirror/fill/draw_line logic
- [ ] 4+ directional variants exist or will be created
- [ ] Contains task-specific hardcoded values
- [ ] Cannot be composed with other primitives

**Example WRONG:**
```python
def extend_frame_to_markers(grid, frame_color, marker_color):
    # 126 lines doing EVERYTHING inline
    # BAD: Monolithic, non-composable
```

**Example CORRECT:**
```python
def extend_frame_to_markers(grid, frame_color, marker_color):
    frame = find_frame_structure(grid, frame_color)    # Tier 0
    markers = ofcolor(grid, marker_color)              # Tier 0
    new_bounds = compute_adjacent_bounds(frame, markers) # Tier 1.5
    result = clear_region(grid, frame.bounds)          # Tier 1
    result = draw_rectangle(result, new_bounds, frame_color) # Tier 1 (4x draw_line)
    for line in frame.internal_lines:                  # Tier 2 foreach
        result = extend_line(result, line, new_bounds) # Tier 1
    return result
    # GOOD: 10 lines, composes from existing atomics
```
```

### File: `prompts/arc/PRIMITIVES.md`

Add section: "Canonical Atomic Reference"

```markdown
## Canonical Atomic Reference

The following are TRUE ATOMIC primitives that ALL other operations should compose from:

### Level 0 - Irreducible Operations

| Primitive | Tier | Signature | Purpose |
|-----------|------|-----------|---------|
| `set_pixel` | 1 | `(grid, r, c, color) -> Grid` | Write single pixel |
| `get_pixel` | 0 | `(grid, r, c) -> Integer` | Read single pixel (MISSING - ADD) |
| `rot90` | 1 | `(grid) -> Grid` | 90° rotation (others compose from this) |
| `vmirror` | 1 | `(piece) -> Piece` | Vertical flip |
| `hmirror` | 1 | `(piece) -> Piece` | Horizontal flip |
| `dmirror` | 1 | `(piece) -> Piece` | Diagonal flip (transpose) |
| `fill` | 1 | `(grid, value, patch) -> Grid` | Bulk fill |
| `paint` | 1 | `(grid, obj) -> Grid` | Paint object |
| `draw_line` | 1 | `(grid, start, end, color) -> Grid` | Bresenham line |
| `recolor` | 1 | `(value, patch) -> Object` | Color mapping |
| `height` | 0 | `(piece) -> Integer` | Grid height |
| `width` | 0 | `(piece) -> Integer` | Grid width |

### Correct Composition Examples

```python
# rot180 SHOULD BE:
def rot180(grid): return rot90(rot90(grid))

# rot270 SHOULD BE:
def rot270(grid): return rot90(rot90(rot90(grid)))

# draw_rectangle SHOULD BE:
def draw_rectangle(grid, bounds, color):
    grid = draw_line(grid, (r1,c1), (r1,c2), color)  # top
    grid = draw_line(grid, (r2,c1), (r2,c2), color)  # bottom
    grid = draw_line(grid, (r1,c1), (r2,c1), color)  # left
    grid = draw_line(grid, (r1,c2), (r2,c2), color)  # right
    return grid
```

### 75+ Functions Needing Decomposition

See plan file for complete list. Priority:
1. `extend_to_boundary` (147 lines)
2. `slide_to_next_marker` (134 lines)
3. `extend_frame_to_markers` (126 lines)
4. Gravity family (6 functions, 130 lines duplicated)
5. Propagate family (8 functions, 250 lines duplicated)
6. Extend family (7 functions, 298 lines duplicated)
```

---

## EXECUTION CHECKLIST

### Immediate Actions (This Session)

- [ ] Add `get_pixel` atomic to `src/dsl/dsl.py`
- [ ] Fix `rot180` to compose from `rot90`
- [ ] Fix `rot270` to compose from `rot90`
- [ ] Add Maximum Decomposition section to `AGENT_PROMPT.md`
- [ ] Add Canonical Atomic Reference to `PRIMITIVES.md`
- [ ] Add Tier 0.5 selectors for baf41dbf
- [ ] Rewrite `extend_frame_to_markers` using composition
- [ ] Verify with E2E test

### Future Sessions (Systematic Refactoring)

- [ ] Consolidate gravity family → single `gravity(direction)` function
- [ ] Consolidate propagate family → single `propagate(direction)` function
- [ ] Consolidate extend family → single `extend(direction)` function
- [ ] Decompose remaining 75+ Tier 3 anti-patterns
- [ ] Remove dead code (`draw_line`, `draw_rectangle` - verify usage first)

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[Multi-Scale Lens Architecture]] — Multi-scale encoding system
