---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# Plan: 80-100% Solution Rate for 1-5 Extra Step Tasks

## Executive Summary

The architecture is **remarkably complete** but has **critical wiring gaps**. The path to 80-100% solution rate requires:
1. Wiring existing components together (highest impact, lowest effort)
2. Adding per-step residual tracking with **hard OTP constraints** (not just prefiltering)
3. **Delta factorization** for compositional solving (reduces effective depth)
4. **Story scaffolding** as real program skeletons (not just hints)
5. **Deterministic role-to-argument binding** (critical for 4-5 step sequences)
6. Pre-computing effect signature atlas (massive search speedup)
7. Enabling meet-in-the-middle search (helps 4+ step tasks)

**Estimated effort: ~10-12 days focused development**

---

## Current State Assessment

### Already Working
| Component | Status | Location |
|-----------|--------|----------|
| OTP Elimination | PREFILTER ONLY | `src/otp/elimination.py` - reduces 468→~100 primitives |
| Holographic Search | PARTIAL | `src/synthesis/holographic_search.py` - delta magnitude only |
| MCTS | FULL | `src/synthesis/mcts_search.py` - UCB1, max_depth=5 |
| CensorNetwork | PRIMITIVE ONLY | Suppresses primitives, not arg signatures |
| KLineStore | FULL | Pattern completion boosts active |
| SequenceNetwork | PARTIAL | Per-step only, not pre-filter |
| StoryNetwork | HINTS ONLY | No skeleton instantiation |
| Arg Binding | PARTIAL | Context-driven but no role binding |
| RED ALERT | FULL | 26 detectors for instant solutions |

### Critical Gaps
1. **OTP as hard per-step constraint**: Only used in prefiltering, not during search
2. **Delta factorization**: No decomposition of separable changes
3. **Story scaffolding**: Just hints, not PERCEIVE/IDENTIFY/TRANSFORM/VERIFY skeletons
4. **Role-to-argument binding**: No MOBILE/ANCHOR/CONTAINER role system
5. **Arg-level negative learning**: Censor only tracks primitives, not (prim, arg) pairs
6. **Per-step residual delta**: Computed once, not updated per step
7. **`LearningPriors.sequence_priors`**: Defined but NEVER POPULATED

---

## Implementation Phases

### Phase 1: Wire Learning Signals (1 day)
**Goal**: Connect existing learning networks that are disconnected.

**1.1 Populate `sequence_priors` in pipeline.py (lines 1230-1246)**
```python
# In _prefilter_with_learning_networks(), add:
if hasattr(self, 'sequence_network') and self.sequence_network:
    if tier_detections:
        for tier_name, decomp in tier_detections.items():
            prim = getattr(decomp, 'atomic_primitive', tier_name)
            if prim:
                predictions = self.sequence_network.predict_next(prim, top_k=10)
                for next_prim, prob in predictions:
                    priors.sequence_priors[next_prim] = max(
                        priors.sequence_priors.get(next_prim, 0), prob
                    )
```

**1.2 Wire story anti-patterns to censor (pipeline.py)**
```python
# After getting story hints:
for story_instance in stories[:3]:
    anti_patterns = story_instance.template.anti_patterns
    for anti in anti_patterns:
        priors.censor_suppressions[anti.lower()] = 0.8
```

**Files**: `src/solver/pipeline.py`

---

### Phase 2: Hard OTP Constraints Per Step (2 days)
**Goal**: Enforce OTP "informational zero" as a HARD constraint at every step, not just prefiltering.

**2.1 Track active/zeroed banks from residual delta (holographic_search.py)**
```python
def _get_zeroed_banks(self, residual_delta: np.ndarray) -> Set[int]:
    """Identify banks with zero activity in residual delta."""
    zeroed = set()
    for bank_id in range(8):
        start = bank_id * 1024
        end = start + 1024
        bank_activity = np.abs(residual_delta[start:end]).sum()
        if bank_activity < self.BANK_ZERO_THRESHOLD:  # e.g., 0.01
            zeroed.add(bank_id)
    return zeroed
```

**2.2 Hard-filter candidates whose effect signatures activate zeroed banks**
```python
def _filter_by_otp_hard(self, candidates: List[str], zeroed_banks: Set[int]) -> List[str]:
    """Remove primitives whose effects would activate zeroed banks."""
    filtered = []
    for prim in candidates:
        prim_banks = self.effect_cache.get_active_banks(prim)
        if not prim_banks.intersection(zeroed_banks):
            filtered.append(prim)
    return filtered
```

**2.3 Apply at EVERY expansion step in search loop**
```python
# In search loop, after computing current_residual:
zeroed_banks = self._get_zeroed_banks(current_residual)
candidates = self._filter_by_otp_hard(all_candidates, zeroed_banks)
# Only proceed with OTP-valid candidates
```

**Files**: `src/synthesis/holographic_search.py`, `src/otp/elimination.py`

---

### Phase 3: Delta Factorization & Program Composition (2 days)
**Goal**: If delta is separable (e.g., independent object changes), solve micro-programs and compose.

**3.1 Detect separable delta components (new: src/synthesis/delta_factorizer.py)**
```python
class DeltaFactorizer:
    def factorize(self, input_grid: np.ndarray, output_grid: np.ndarray,
                  pir: PIR) -> List[DeltaComponent]:
        """
        Decompose delta into independent components.

        Returns list of DeltaComponent, each with:
        - affected_region: bounding box or object mask
        - local_delta: HDC encoding of just this component's change
        - is_independent: True if no spatial overlap with other components
        """
        components = []

        # Use PIR object segmentation
        for obj_id, obj in enumerate(pir.objects):
            obj_input = self._extract_region(input_grid, obj.mask)
            obj_output = self._extract_region(output_grid, obj.mask)

            if not np.array_equal(obj_input, obj_output):
                local_delta = self._encode_local_delta(obj_input, obj_output)
                components.append(DeltaComponent(
                    object_id=obj_id,
                    mask=obj.mask,
                    local_delta=local_delta,
                    is_independent=self._check_independence(obj.mask, pir)
                ))

        return components
```

**3.2 Solve micro-programs for independent components**
```python
def solve_factored(self, training_pairs, factorization: List[DeltaComponent]):
    """Solve each independent component, then compose."""
    micro_programs = []

    for component in factorization:
        if component.is_independent:
            # Solve just this component's transformation
            local_pairs = self._extract_component_pairs(training_pairs, component)
            micro_result = self.holo_searcher.search(local_pairs, max_steps=2)
            if micro_result.success:
                micro_programs.append((component, micro_result.program))

    # Compose using foreach/compose combinators
    if len(micro_programs) == len([c for c in factorization if c.is_independent]):
        return self._compose_programs(micro_programs)

    return None  # Fall back to unified search
```

**3.3 Add combinator primitives for composition**
```python
# Combinators: foreach_object, compose, overlay
def foreach_object(grid: np.ndarray, inner_program: List, pir: PIR) -> np.ndarray:
    """Apply inner_program to each detected object independently."""
    result = grid.copy()
    for obj in pir.objects:
        obj_region = extract_region(grid, obj.mask)
        transformed = execute_program(inner_program, obj_region)
        result = overlay(result, transformed, obj.mask)
    return result
```

**Files**: `src/synthesis/delta_factorizer.py` (new), `src/synthesis/composite_transforms.py`, `src/primitives/combinators.py`

---

### Phase 4: Story Network as Program Scaffolding (2 days)
**Goal**: Transform story network from "hints" to actual skeleton instantiation with holes to fill.

**4.1 Define story skeletons with phases (story_network.py)**
```python
@dataclass
class StorySkeleton:
    """Executable program skeleton with holes."""
    name: str
    phases: List[StoryPhase]  # PERCEIVE, IDENTIFY, TRANSFORM, VERIFY

@dataclass
class StoryPhase:
    phase_type: Literal['PERCEIVE', 'IDENTIFY', 'TRANSFORM', 'VERIFY']
    fixed_primitives: List[str]  # Known primitives for this phase
    holes: List[HoleSpec]  # Slots to fill via search
    constraints: Dict[str, Any]  # OTP banks, lens requirements

@dataclass
class HoleSpec:
    name: str
    expected_tier: int  # 0=perception, 1=transform, 2=combinator
    otp_banks: Set[int]  # Allowed banks for this hole
    role_binding: Optional[str]  # e.g., "MOBILE", "ANCHOR"
```

**4.2 Instantiate skeleton and constrain search to fill holes**
```python
def solve_with_skeleton(self, skeleton: StorySkeleton, training_pairs):
    """Fill holes in skeleton via constrained search."""
    program = []

    for phase in skeleton.phases:
        # Add fixed primitives
        program.extend(phase.fixed_primitives)

        # Fill holes with constrained search
        for hole in phase.holes:
            candidates = self._get_hole_candidates(hole)
            # Search only within hole's OTP banks and tier
            hole_result = self.holo_searcher.search_constrained(
                training_pairs,
                allowed_primitives=candidates,
                max_steps=1,
                role_binding=hole.role_binding
            )
            if hole_result.success:
                program.extend(hole_result.program)
            else:
                return None  # Skeleton didn't work

    return program
```

**4.3 Built-in story skeletons**
```python
GRAVITY_DROP_SKELETON = StorySkeleton(
    name="GravityDrop",
    phases=[
        StoryPhase('PERCEIVE', ['objects'], []),
        StoryPhase('IDENTIFY', [], [HoleSpec('mobile_selector', tier=0.5, banks={0})]),
        StoryPhase('TRANSFORM', ['gravity'], [HoleSpec('direction', tier=-1, banks={0})]),
        StoryPhase('VERIFY', [], [])
    ]
)

FILL_INTERIOR_SKELETON = StorySkeleton(
    name="FillInterior",
    phases=[
        StoryPhase('PERCEIVE', ['detect_containment'], []),
        StoryPhase('IDENTIFY', [], [HoleSpec('container_selector', tier=0.5, banks={5})]),
        StoryPhase('TRANSFORM', ['flood_fill'], [HoleSpec('fill_color', tier=-1, banks={4})]),
        StoryPhase('VERIFY', [], [])
    ]
)
```

**Files**: `src/learning/story_network.py`, `src/synthesis/skeleton_solver.py` (new)

---

### Phase 5: Deterministic Role-to-Argument Binding (1.5 days)
**Goal**: Per-object background, container context, and MOBILE/ANCHOR/CONTAINER roles eliminate argument search.

**5.1 Define role system (src/transformation/role_binder.py)**
```python
class RoleBinder:
    """Bind perceptual roles to argument values deterministically."""

    def bind_roles(self, pir: PIR, delta_encoding) -> Dict[str, Any]:
        """
        Returns role bindings:
        - MOBILE: objects that move (detected from delta)
        - ANCHOR: objects that block movement
        - CONTAINER: objects with interior regions
        - BACKGROUND: dominant color outside objects
        - LOCAL_BACKGROUND: per-object perimeter color
        """
        roles = {}

        # Detect mobile objects (centroid shift between input/output)
        roles['MOBILE'] = self._detect_mobile_objects(pir)
        roles['MOBILE_COLOR'] = self._get_mobile_color(pir, roles['MOBILE'])

        # Detect anchor objects (static, adjacent to mobile path)
        roles['ANCHOR'] = self._detect_anchors(pir, roles['MOBILE'])
        roles['ANCHOR_COLOR'] = self._get_anchor_color(pir, roles['ANCHOR'])

        # Detect containers (objects with holes/interior)
        roles['CONTAINER'] = self._detect_containers(pir)

        # Background inference
        roles['BACKGROUND'] = self._detect_global_background(pir)
        roles['LOCAL_BACKGROUND'] = {
            obj.id: self._compute_local_background(pir, obj)
            for obj in pir.objects
        }

        return roles

    def bind_args(self, primitive: str, roles: Dict[str, Any]) -> List[Dict]:
        """Generate argument sets from role bindings (not enumeration)."""
        if primitive in ['gravity', 'slide', 'move']:
            return [{'mobile_color': roles['MOBILE_COLOR'],
                     'stop_color': roles['ANCHOR_COLOR']}]
        elif primitive in ['fill', 'flood_fill']:
            return [{'fill_color': roles['MOBILE_COLOR'],
                     'marker_color': roles['CONTAINER'].get('boundary_color')}]
        # ... etc
```

**5.2 Integrate into holographic search**
```python
# In search loop, before generating args:
roles = self.role_binder.bind_roles(pir, current_residual)
for prim in candidates:
    args_list = self.role_binder.bind_args(prim, roles)
    # args_list is now 1-3 options, not 10-20
```

**Files**: `src/transformation/role_binder.py` (new), `src/synthesis/holographic_search.py`

---

### Phase 6: Arg-Level Negative Learning (1 day)
**Goal**: Track (context, primitive, arg_signature) failures, not just primitive failures.

**6.1 Extend CensorNetwork for arg signatures (censor_network.py)**
```python
class ArgCensorEntry:
    primitive: str
    arg_signature: Tuple  # e.g., (('color', 3), ('direction', 'up'))
    context_hash: str
    strength: float
    failure_count: int

def record_arg_failure(self, primitive: str, args: Dict, context: Dict):
    """Record that this (primitive, args) combination failed in context."""
    arg_sig = self._args_to_signature(args)
    key = (context['hash'], primitive, arg_sig)

    if key in self.arg_censors:
        self.arg_censors[key].failure_count += 1
        self.arg_censors[key].strength = min(0.95,
            self.arg_censors[key].strength + 0.1)
    else:
        self.arg_censors[key] = ArgCensorEntry(
            primitive=primitive,
            arg_signature=arg_sig,
            context_hash=context['hash'],
            strength=0.3,
            failure_count=1
        )

def query_arg_suppression(self, primitive: str, args: Dict,
                          context: Dict) -> float:
    """Return suppression weight for this (primitive, args) in context."""
    arg_sig = self._args_to_signature(args)
    key = (context['hash'], primitive, arg_sig)
    if key in self.arg_censors:
        return self.arg_censors[key].strength
    return 0.0
```

**6.2 Apply arg-level suppression in search**
```python
# When scoring a (primitive, args) candidate:
arg_suppression = self.censor_network.query_arg_suppression(prim, args, context)
if arg_suppression > 0.7:
    continue  # Hard skip
score *= (1.0 - arg_suppression)  # Soft penalty
```

**Files**: `src/learning/censor_network.py`, `src/synthesis/holographic_search.py`

---

### Phase 7: Per-Step Residual Tracking (1 day)
**Goal**: Track delta reduction after each step to guide subsequent primitive selection.

**7.1 Modify HolographicStep dataclass (holographic_search.py line 67)**
```python
@dataclass
class HolographicStep:
    # existing fields...
    residual_delta: Optional[np.ndarray] = None
    zeroed_banks: Set[int] = field(default_factory=set)
    otp_alignment_score: float = 0.0
    learning_signal_score: float = 0.0
```

**7.2 Update search loop**
```python
# After applying primitive:
new_residual, new_mag = self._compute_unified_delta(new_grids, target_grids)
new_zeroed_banks = self._get_zeroed_banks(new_residual)

steps.append(HolographicStep(
    ...,
    residual_delta=new_residual,
    zeroed_banks=new_zeroed_banks
))

# Use for next step
current_residual = new_residual
current_zeroed_banks = new_zeroed_banks
```

**Files**: `src/synthesis/holographic_search.py`

---

### Phase 8: Effect Signature Atlas (1 day)
**Goal**: Pre-compute primitive effect signatures for instant ranking.

**8.1 Pre-compute atlas (one-time)**
```bash
python -c "from src.synthesis.effect_signatures import EffectSignatureCache; \
           c = EffectSignatureCache(); c.compute_all_signatures(); c.save()"
```

**8.2 Load at startup (pipeline.py ~line 200)**
```python
effect_path = Path("data/effect_signatures.json")
self.effect_cache = EffectSignatureCache.load(effect_path) if effect_path.exists() else None
```

**8.3 Add `get_active_banks()` method for OTP enforcement**
```python
def get_active_banks(self, primitive: str) -> Set[int]:
    """Return set of OTP banks this primitive typically activates."""
    if primitive not in self._signatures:
        return set(range(8))  # Unknown = don't filter
    sig = self._signatures[primitive]
    return {b for b in range(8) if sig.bank_activity[b] > 0.1}
```

**Files**: `src/synthesis/effect_signatures.py`, `src/solver/pipeline.py`

---

### Phase 9: Holographic Step Scoring with Calibrated Weights (1.5 days)
**Goal**: Multi-signal composite score with validated per-lens/bank weights.

**9.1 Create composite scorer (holographic_search.py)**
```python
def _compute_step_score(self, primitive, args, current_grid, target_grid,
                        current_residual, program_so_far, active_lens) -> float:
    # 1. Delta reduction
    new_grid = self.executor.simple_execute(primitive, current_grid, args)
    delta_reduction = (old_mag - new_mag) / (old_mag + 1e-6)

    # 2. OTP alignment (hard-filtered already, but score for ranking)
    otp_score = self._compute_otp_alignment(primitive, current_residual)

    # 3. Effect signature match
    effect_score = self.effect_cache.score_against_residual(primitive, current_residual)

    # 4. Learning signals
    learning_score = self._compute_learning_signal(primitive, program_so_far)

    # Lens-specific weights (calibrated per lens)
    weights = self.LENS_WEIGHTS.get(active_lens, self.DEFAULT_WEIGHTS)

    return (weights['delta'] * delta_reduction +
            weights['otp'] * otp_score +
            weights['effect'] * effect_score +
            weights['learning'] * learning_score)
```

**9.2 Calibrate weights via ablation (scripts/calibrate_weights.py)**
```python
# Run ablation study per lens/bank combination
# Compare: delta-only, delta+otp, delta+otp+effect, full
# Output optimal weights per lens
```

**Files**: `src/synthesis/holographic_search.py`, `scripts/calibrate_weights.py` (new)

---

### Phase 10: Meet-in-the-Middle Search (1 day)
**Goal**: Enable bidirectional search for 4+ step tasks.

**10.1 Add search_bidirectional method (holographic_search.py)**
- Expand from input (forward) and target (backward) simultaneously
- Use OTP elimination on both directions
- Meet when forward frontier hash matches backward frontier hash

**10.2 Register invertible primitives**
```python
PRIMITIVE_INVERSES = {
    'rot90': 'rot270', 'rot270': 'rot90', 'rot180': 'rot180',
    'hmirror': 'hmirror', 'vmirror': 'vmirror', 'transpose': 'transpose',
    'swap_colors': 'swap_colors',
}
```

**10.3 Invoke for deep tasks (pipeline.py)**
```python
if not result.success and predicted_depth >= 4:
    result = self.holo_searcher.search_bidirectional(training_pairs, timeout=45)
```

**Files**: `src/synthesis/holographic_search.py`, `src/solver/pipeline.py`

---

### Phase 11: Budget-Aware Execution (0.5 days)
**Goal**: Use 180 second budget intelligently.

```python
BUDGET_ALLOCATION = {
    'red_alert': 5,              # Instant solve patterns
    'skeleton_matching': 10,     # Try story skeletons
    'factored_solve': 20,        # Delta factorization + micro-programs
    'holographic_greedy': 30,    # Greedy descent
    'holographic_beam': 50,      # Beam search
    'bidirectional': 40,         # Meet-in-middle
    'mcts_fallback': 25,         # Tree search
}
```

**Files**: `src/solver/pipeline.py`

---

## Verification Steps

1. **After Phase 1**: Run `pytest tests/test_learning_priors_integration.py` - confirm sequence_priors populated
2. **After Phase 2**: Log zeroed banks per step, confirm hard filtering applied
3. **After Phase 3**: Test on multi-object tasks, confirm factored solving works
4. **After Phase 4**: Test skeleton instantiation, confirm holes filled correctly
5. **After Phase 5**: Log role bindings, confirm args reduced to 1-3 per primitive
6. **After Phase 6**: Confirm arg failures recorded and suppressed
7. **After Phase 9**: Run ablation, validate weight calibration
8. **Final**: Run full eval, target metrics below

---

## Success Criteria

| Step Count | Current | After Phase 5 | Final Target |
|------------|---------|---------------|--------------|
| 1-step | ~15% | 70% | 90% |
| 2-step | ~5% | 50% | 80% |
| 3-step | ~2% | 35% | 70% |
| 4-step | ~1% | 25% | 60% |
| 5-step | ~0% | 15% | 50% |

---

## Critical Files

| File | Changes |
|------|---------|
| `src/solver/pipeline.py` | Wire sequence_priors, anti-patterns, effect cache, budget |
| `src/synthesis/holographic_search.py` | Hard OTP, per-step residual, composite scoring, bidirectional |
| `src/synthesis/delta_factorizer.py` | NEW: Factorize separable deltas |
| `src/synthesis/skeleton_solver.py` | NEW: Story skeleton instantiation |
| `src/transformation/role_binder.py` | NEW: Deterministic role-to-arg binding |
| `src/learning/censor_network.py` | Arg-level negative learning |
| `src/learning/story_network.py` | Skeleton definitions |
| `src/synthesis/effect_signatures.py` | Atlas, `get_active_banks()` |

---

## Implementation Order (by impact/effort)

1. Phase 1: Wire learning signals (1 day) - immediate impact
2. Phase 2: Hard OTP per step (2 days) - core theory alignment
3. Phase 5: Role-to-argument binding (1.5 days) - cuts branching 5x
4. Phase 3: Delta factorization (2 days) - reduces effective depth
5. Phase 4: Story scaffolding (2 days) - structured search
6. Phase 6: Arg-level censoring (1 day) - prevents repeated failures
7. Phase 7: Per-step residual (1 day) - enables subsequent phases
8. Phase 8: Effect atlas (1 day) - speedup
9. Phase 9: Calibrated scoring (1.5 days) - optimization
10. Phase 10: Bidirectional (1 day) - helps 4+ steps
11. Phase 11: Budget allocation (0.5 days) - final optimization

**Total: ~12 days**

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver architecture
- [[Orthogonal Ternary Projection]] -- OTP hard constraints for per-step elimination
- [[Geometric Semantic Encoding]] -- Semantic encoding foundations for primitives
