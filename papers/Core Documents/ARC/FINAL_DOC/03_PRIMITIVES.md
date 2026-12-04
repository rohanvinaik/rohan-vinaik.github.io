---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# ARC Primitives System

## The Vocabulary of Transformation

**Version**: 5.0
**Date**: January 2026
**Purpose**: Deep dive into the primitive system—the atomic operations that compose all solutions.

---

## 1. The Compositional Philosophy

### 1.1 Why Composition Matters

The ARC system uses a **compositional learning architecture** where:
- **Primitives** are atomic building blocks
- **Programs** are sequences of composed primitives
- **Learning** operates on compositional patterns, not black-box solutions

This design is fundamental. If you encode task-specific black-box functions, you **ruin the learning orchestration**. The learning networks need to:
- Recognize compositional patterns across tasks
- Generalize from primitive combinations
- Build complexity from simple operations

### 1.2 The Anti-Pattern: Black-Box Functions

**WRONG** (task-specific function):
```python
def solve_task_xyz(grid):
    """Solves one specific task."""
    colors = count_colors(grid)
    largest = find_largest(grid)
    return upscale(largest, colors)
```

**CORRECT** (decomposed composition):
```
Step 1: objects()               → Find all objects
Step 2: argmax('size')          → Select largest
Step 3: extract_subgrid()       → Extract bounding box
Step 4: colorcount()            → Count colors
Step 5: upscale(factor=<computed>) → Scale by computed value
```

The second approach:
- Uses existing primitives
- Passes computed values between steps
- Can generalize to similar tasks
- Supports learning network pattern recognition

### 1.3 Program Format

Programs are stored as lists of (primitive_name, arguments) tuples:

```python
[
    ["objects", {}],
    ["argmax", {"property": "size"}],
    ["extract_subgrid", {}],
    ["upscale", {"factor": 3}]
]
```

Executed sequentially by `PrimitiveExecutor`, where each step's output feeds the next step's input.

**Canonicalization & Aliases**:
- Detection names are canonicalized via `src/primitives/name_map.py` (e.g., `swap_colors` → `switch`).
- Legacy aliases are resolved by `PrimitiveExecutor` (e.g., `rot90` → `rotate`, `hconcat` → `concat`).
- Deprecated stack ops are not part of the executable vocabulary (`dup` is removed; `repeat` is treated as an alias of `tile`).

### 1.4 Registration & Filtering Flow (Current)

The primitive pipeline now has a single canonical source of truth:

1. **Implementation**: `src/transformation/primitives.py` defines the callable functions.
2. **Canonical vocabulary**: `src/primitives/__init__.py` exposes `ALL_PRIMITIVES`.
3. **Registry**: `PrimitiveRegistry` auto-registers every canonical primitive and assigns Scale×Lens
   (explicit when known, heuristics otherwise). Uppercase names are compatibility aliases only.
4. **Filtering**: `ConstraintLedger` + `CandidateGenerator` draw from the registry/canonical list and
   enforce OTP eliminations and vetoes (no bypass paths).
5. **Detection**: RED_ALERT/composite detections are canonicalized and validated; any program still
   must pass ledger gating before execution.

### 1.5 Parameter Inference Principle

**CRITICAL**: Primitives should NEVER have hardcoded task-specific defaults. All parameters should be:
- **Explicitly provided** via computed arguments
- **Inferred from the grid** at runtime (e.g., `background=None` → auto-detect)
- **Passed from Tier-1 inference** (locked arguments)

```python
# WRONG: Hardcoded defaults
def crop_region(grid, r1=0, c1=0, r2=2, c2=2):  # 2x2 is task-specific!
    ...

# CORRECT: Inferred or required parameters
def crop_region(grid, r1=0, c1=0, r2=None, c2=None):  # None → use grid dims
    if r2 is None: r2 = grid.shape[0]
    if c2 is None: c2 = grid.shape[1]
    ...
```

**Implementation**:
- `src/transformation/primitives.py` — concrete primitive implementations
- `src/primitives/__init__.py` — canonical vocabulary (`ALL_PRIMITIVES`, currently 275 lowercase names)
- `src/primitives/primitive_registry.py` — auto-registers the full canonical list and assigns Scale×Lens

---

## 2. The 8 Semantic Banks (OTP Architecture)

The 8192-dimensional HDC space is partitioned into 8 semantic banks, each 1024 dimensions wide. This enables **family-level elimination** during search.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                      8 SEMANTIC BANKS (8192-D total)                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Bank 0 (dims 0-1023):     MOVEMENT    translate, gravity, slide, center   │
│  Bank 1 (dims 1024-2047):  ROTATION    rot90, mirror, transpose, flip      │
│  Bank 2 (dims 2048-3071):  SCALING     upscale, downscale, crop, tile      │
│  Bank 3 (dims 3072-4095):  CREATION    draw, fill, spawn, paint            │
│  Bank 4 (dims 4096-5119):  COLOR       recolor, swap_colors, gradient      │
│  Bank 5 (dims 5120-6143):  STRUCTURE   segment, merge, connect, outline    │
│  Bank 6 (dims 6144-7167):  CONDITIONAL if_largest, foreach, if_color       │
│  Bank 7 (dims 7168-8191):  COMPOSITION overlay, sequence, concat, pick     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 2.1 Bank-Guided Elimination

When a task's delta encoding shows **zero activity** in a bank, that entire family is eliminated from search:

```
Delta analysis for task abc123:
  Bank 0 (MOVEMENT):    0.82 activity  → INCLUDE
  Bank 1 (ROTATION):    0.00 activity  → ELIMINATE (~50 primitives)
  Bank 2 (SCALING):     0.00 activity  → ELIMINATE (~30 primitives)
  Bank 3 (CREATION):    0.15 activity  → INCLUDE
  Bank 4 (COLOR):       0.91 activity  → INCLUDE (high priority)
  Bank 5 (STRUCTURE):   0.00 activity  → ELIMINATE (~40 primitives)
  Bank 6 (CONDITIONAL): 0.03 activity  → LOW PRIORITY
  Bank 7 (COMPOSITION): 0.12 activity  → INCLUDE

Search space reduced by ~55% before synthesis begins
```

### 2.2 Partition Exemption for Conditionals

Conditional primitives (bank 6) are **exempt from partition-based elimination** in the synthesis pipeline. This is because conditionals are higher-order meta-operations—they wrap other primitives and their Scale×Lens partition assignment (e.g., REGIONAL/TOPOLOGY) reflects their abstraction level, not the underlying transformation they apply. If partition elimination removed them, no multi-object task could ever reach `if_largest` or `foreach` when the delta encoding routes to PIXEL-scale partitions.

Bank-level OTP elimination still applies: if bank 6 has zero activity, conditionals are eliminated alongside everything else in that bank.

**Implementation**: `ConstraintLedger` + `CandidateGenerator` enforce this globally. See
`src/constraints/constraint_ledger.py` and `src/synthesis/candidate_generator.py`.

### 2.3 Antonym System (Sign-Based Abstraction)

Primitives that are semantic opposites share the same HDC base vector with opposite signs. This enables **antonym retrieval** where a negative correlation (cosine ≈ -1) indicates the inverse operation is needed.

**Registered Antonym Pairs** (28 pairs):

| Primitive A | Primitive B | Semantic Relationship |
|-------------|-------------|----------------------|
| `ROT90` | `ROT270` | Rotation direction |
| `ROT180` | `IDENTITY` | Half turn vs no turn |
| `HMIRROR` | `VMIRROR` | Mirror axis |
| `DMIRROR` | `CMIRROR` | Diagonal axis |
| `HCONCAT` | `VCONCAT` | Concatenation axis |
| `HCONCAT_SELF` | `VCONCAT_SELF` | Self-concat direction |
| `TOPHALF` | `BOTTOMHALF` | Vertical position |
| `LEFTHALF` | `RIGHTHALF` | Horizontal position |
| `UPSCALE` | `DOWNSCALE` | Scale direction |
| `HUPSCALE` | `HDOWNSCALE` | Horizontal scale |
| `VUPSCALE` | `VDOWNSCALE` | Vertical scale |
| `UPSCALE_BY_NUMCOLORS` | `DOWNSCALE_BY_NUMCOLORS` | Property-based scaling |
| `UPSCALE_BY_COLORCOUNT` | `DOWNSCALE_BY_COLORCOUNT` | Property-based scaling |
| `CROP` | `EXTEND` | Shrink to content vs expand |
| `COPY` | `DELETE` | Create vs remove |
| `PAINT` | `UNDERPAINT` | Foreground vs background |
| `MOSTCOLOR` | `LEASTCOLOR` | Color frequency |
| `ARGMAX` | `ARGMIN` | Extremum direction |
| `FIRST` | `LAST` | Sequence position |
| `LBIND` | `RBIND` | Partial application side |
| `ATTRACT_TO_REFERENCE` | `SLIDE_TO_BOUNDARY` | Toward object vs toward edge |
| `HPERIOD` | `VPERIOD` | Period axis |
| `OUTBOX` | `INBOX` | Bounding box region |
| `VALMAX` | `VALMIN` | Value extremum |
| `ASINDICES` | `TOOBJECT` | Index conversion direction |
| `INCREMENT` | `DECREMENT` | Arithmetic direction |

**Constraint**: Antonym pairs must be in the **same semantic bank** to share HDC encoding. Cross-bank pairs (e.g., FILL↔OUTLINE) cannot use sign-based abstraction.

**Implementation**: `src/primitives/__init__.py:ANTONYM_PAIRS`

---

## 3. The Extended Tier Hierarchy

Knowledge is organized into a hierarchical tier system from Tier -1 to Tier 3:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         TIER HIERARCHY                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Tier 3: NARRATIVE        High-level solution story                        │
│          │                "Gravity Drop All Objects"                        │
│          │                                                                  │
│  Tier 2: COMBINATORS      Orchestration primitives                         │
│          │                FOREACH, IF_LARGEST, APPLY_UNTIL_STABLE           │
│          │                                                                  │
│  Tier 1.5: FORCES         Higher-order spatial physics                     │
│          │                GRAVITY, ATTRACT, REPEL                           │
│          │                                                                  │
│  Tier 1: ATOMIC           Low-level mechanical transforms                   │
│          │                rot90, hmirror, translate, recolor                │
│          │                                                                  │
│  Tier 0.75: ROLES         Functional assignments                           │
│          │                MOBILE, ANCHOR, SOURCE, TARGET                    │
│          │                                                                  │
│  Tier 0.5: SELECTORS      Sub-selection filters                            │
│          │                OFCOLOR(n), LARGEST_OBJECT, INNER_REGION          │
│          │                                                                  │
│  Tier 0: PERCEPTION       Initial state extraction                         │
│          │                DETECT_OBJECTS, FIND_SYMMETRY                     │
│          │                                                                  │
│  Tier -1: MODIFIERS       Execution parameters                             │
│                           direction, iteration_mode, stop_condition         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 3.1 Tier-1 Inference: Locked Arguments

Before synthesis begins, the **Tier-1 Inferrer** analyzes training pairs to detect and lock arguments:

| Detection | Locked Argument | Example Value |
|-----------|-----------------|---------------|
| Scale factor from dimensions | `scale_factor`, `is_downscale` | 3, True |
| Scale source from properties | `scale_source` | "numcolors", "numobjects", "fixed" |
| Color mapping | `color_mapping` | {2: 5} |
| Motion vector | `motion_vector` | (0, 3) |
| Symmetry axis | `symmetry_axis` | "h", "v", "d" |
| Fixed output size | `fixed_output_size`, `crop_bounds` | (2, 2), (0, 0, 2, 2) |
| Background color | `background` | 0 |

These locked arguments are passed to synthesis as **non-negotiable constraints**. The synthesizer must honor them rather than search around them.

**Implementation**: `src/constraints/tier1_inference.py`

### 3.2 Tier Interaction Example: Gravity Drop

A task where objects "fall" to the bottom decomposes as:

| Tier | Component | What It Does |
|------|-----------|--------------|
| 0 | `objects()` | Find 3 connected objects on black background |
| 0.5 | `ofcolor(!background)` | Filter for non-background objects |
| 0.75 | `role=MOBILE` | Assign objects as movable |
| 1.5 | `GRAVITY` | Apply gravity force |
| -1 | `direction=DOWN, stop=BLOCKED` | Modifiers for the force |
| 2 | `FOREACH(objects)` | Apply to each object |
| 2 | `APPLY_UNTIL_STABLE` | Repeat until no change |
| 3 | "Gravity Drop" | Crystallized solution narrative |

This decomposition enables **transfer learning**: if the next task involves attraction to a color instead of falling, swap only the Force (Gravity→Attract) and Modifier (DOWN→ColorRef).

---

## 4. The Complete Primitive Library

**Canonical vocabulary**: 275 primitive names (lowercase) in `src/primitives/__init__.py`.
The registry auto-registers this list and assigns Scale×Lens; the registry size is larger
because it also contains uppercase aliases and learned primitives.

### 4.0 Research-Based Additions (January 2026)

Based on analysis of ARC-DSL, Icecuber, PeARL, ARGA, and VIMRL systems:

| Primitive | Bank | Description | Source |
|-----------|------|-------------|--------|
| `if_largest` | CONDITIONAL | Apply op to largest object | New |
| `if_smallest` | CONDITIONAL | Apply op to smallest object | New |
| `if_color` | CONDITIONAL | Apply op to objects of given color | New |
| `if_inside` | CONDITIONAL | Apply op to contained objects | New |
| `if_touching` | CONDITIONAL | Apply op to objects touching reference | New |
| `apply_until_stable` | CONDITIONAL | Iterate until fixed point | ARC-DSL, VIMRL |
| `shoot` | STRUCTURE | Ray projection from point | ARC-DSL |
| `shoot_all` | STRUCTURE | Shoot from all non-bg pixels | ARC-DSL |
| `hperiod` | PERCEPTION | Detect horizontal period | ARC-DSL |
| `vperiod` | PERCEPTION | Detect vertical period | ARC-DSL |
| `extract_period_tile` | SCALING | Extract minimal repeating tile | ARC-DSL |
| `cellwise` | STRUCTURE | Apply cellular rule | ARC-DSL |
| `occurrences` | PERCEPTION | Count pattern occurrences | ARC-DSL |
| `find_pattern_positions` | PERCEPTION | Find all pattern locations | ARC-DSL |
| `outbox` | PERCEPTION | Bounding box mask | ARC-DSL |
| `inbox` | PERCEPTION | Interior mask | ARC-DSL |
| `asindices` | PERCEPTION | Grid → index set | ARC-DSL |
| `toobject` | CREATION | Index set → grid | ARC-DSL |
| `backdrop` | CREATION | Canvas matching content bbox | ARC-DSL |
| `gravitate_toward` | MOVEMENT | Move toward target centroid | ARC-DSL |
| `valmax` / `valmin` | PERCEPTION | Max/min non-bg value | ARC-DSL |
| `frontiers_partition` | STRUCTURE | Partition by bg frontiers | ARC-DSL |
| `underfill` | CREATION | Fill below non-bg pixels | ARC-DSL |
| `invert_colors` | COLOR | Invert all color values | General |
| `shift_colors` | COLOR | Shift colors with wraparound | General |
| `sort_objects_by_row/col` | PERCEPTION | Sort objects spatially | General |

### 4.1 Bank 0: MOVEMENT (~38 primitives)

Movement primitives change position without altering shape or color.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `translate` | dx, dy, background | Shift grid content by offset |
| `gravity` | direction, background, color | Move pixels until blocked |
| `gravity_drop` | direction, background | Simplified gravity |
| `gravitate_toward` | target_color, mobile_color, bg | Move toward target centroid |
| `center` | background | Center content in grid |
| `corner` | which, background | Move content to corner |
| `scatter` | background | Spread objects apart |
| `slide_to_boundary` | direction, background | Slide until edge |
| `move_into_container` | background | Move objects into enclosures |
| `attract_to_reference` | reference_color, background | Move toward reference |
| `align` | target_pos, mode | Translate to maximize overlap |

**Key implementation detail**: `gravity()` supports color-specific gravity where only pixels of a specified color fall while others act as obstacles. `gravitate_toward()` moves objects toward a centroid rather than in a fixed direction.

### 4.2 Bank 1: ROTATION (~20 primitives)

Rotations, reflections, and orientation transforms.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `rot90` | --- | Rotate 90 degrees clockwise |
| `rot180` | --- | Rotate 180 degrees |
| `rot270` | --- | Rotate 270 degrees clockwise |
| `hmirror` | --- | Flip horizontally (left-right) |
| `vmirror` | --- | Flip vertically (top-bottom) |
| `dmirror` | --- | Flip across main diagonal |
| `cmirror` | --- | Flip across anti-diagonal |
| `transpose` | --- | Matrix transpose |
| `flip` | axis | Flip along specified axis |
| `diagonal_flip` | diagonal | Flip across main or anti-diagonal |
| `mirror` | axis | Mirror operation |
| `mirror_and_concat` | axis | Mirror and append to original |
| `concat_mirror` | axis, reverse | Concatenate with mirrored version |
| `quad_mirror` | --- | 4-way mirror (tile all orientations) |

### 4.3 Bank 2: SCALING (~30 primitives)

Size and resolution modifications.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `upscale` | factor | Upscale by integer factor |
| `downscale` | factor | Reduce resolution (mode pooling) |
| `hupscale` | factor | Horizontal upscale only |
| `vupscale` | factor | Vertical upscale only |
| `hdownscale` | factor | Horizontal downscale only |
| `vdownscale` | factor | Vertical downscale only |
| `upscale_by_numcolors` | offset | Scale factor = number of colors |
| `upscale_by_colorcount` | background | Scale factor = non-bg color count |
| `downscale_by_numcolors` | offset | Downscale by color count |
| `downscale_by_colorcount` | background | Downscale by non-bg colors |
| `stretch` | axis, factor | Stretch along one axis |
| `fit` | target_h, target_w | Fit to target dimensions |
| `crop` | background | Remove empty borders |
| `crop_region` | r1, c1, r2, c2 | Extract rectangular region |
| `crop_to_color` | color, margin | Crop to bbox of specific color |
| `trim` | background | Remove border pixels |
| `tile` | reps_y, reps_x | Tile pattern N times M times |
| `tile_by_mask` | background | Tile based on mask pattern |
| `tile_by_pattern` | background | Intelligent pattern tiling |
| `compress` | background | Remove empty rows AND columns |
| `compress_rows` | background | Remove empty rows only |
| `compress_cols` | background | Remove empty columns only |
| `tophalf` | --- | Extract top half |
| `bottomhalf` | --- | Extract bottom half |
| `lefthalf` | --- | Extract left half |
| `righthalf` | --- | Extract right half |
| `hsplit` | n | Split horizontally into n parts |
| `vsplit` | n | Split vertically into n parts |
| `expand_shape_diagonal` | scale, background, marker_color | L-shape to diagonal blocks |

### 4.4 Bank 3: CREATION (~40 primitives)

Drawing, filling, and generating new content.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `fill` | color, background | Fill non-background pixels |
| `flood_fill` | start, color | Flood fill from point |
| `flood_fill_from_marker` | marker_color, fill_color | Fill from marker positions |
| `spawn` | pattern, position | Place pattern at position |
| `clone` | source, target | Clone objects |
| `delete` | condition | Remove objects by condition |
| `outline` | color | Draw outline around objects |
| `surround` | color, diagonal | Surround objects with color |
| `draw_border` | color, width | Draw border around grid |
| `draw_line` | r1, c1, r2, c2, color | Bresenham line drawing |
| `mark_corners` | color | Mark corner positions |
| `mark_intersections` | color | Mark line intersections |
| `mark_centers` | color | Mark object centers |
| `paint` | color, positions | Paint specific positions |
| `underpaint` | color, positions | Paint behind existing content |
| `underfill` | fill_color, background | Fill below non-bg pixels |
| `checkerboard` | h, w, color1, color2 | Generate checkerboard pattern |
| `stripes_horizontal` | color1, color2, width | Horizontal stripe pattern |
| `stripes_vertical` | color1, color2, width | Vertical stripe pattern |
| `diagonal_fill` | color, direction | Fill along diagonal |
| `hollow_rect` | h, w, color | Generate hollow rectangle |
| `fill_gap_horizontal` | color, background | Fill horizontal gaps |
| `fill_gap_vertical` | color, background | Fill vertical gaps |
| `backdrop` | background | Canvas matching content bbox |
| `toobject` | indices, color, shape | Index set to grid |

### 4.5 Bank 4: COLOR (~40 primitives)

Color manipulation without structural change.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `recolor` | old_color, new_color | Replace one color with another |
| `replace` | replacee, replacer | Flexible color replacement |
| `switch` | c1, c2 | Swap two colors |
| `swap_colors` | c1, c2 | Swap two colors (alias) |
| `flatten_to_color` | target_color | Make all non-bg one color |
| `recolor_many` | source_colors, target | Multiple colors to one |
| `recolor_except_dominant` | target_color | Recolor non-dominant |
| `recolor_isolated` | from, to | Recolor isolated pixels |
| `recolor_by_size` | from, to, condition | Recolor by object size |
| `recolor_by_position` | map_col | Color based on position |
| `inherit` | source | Inherit color from source |
| `gradient` | start, end, direction | Apply color gradient |
| `invert` | max_color | Invert color values |
| `invert_colors` | max_color | Invert all color values |
| `shift_colors` | offset, max_color, bg | Shift colors with wraparound |
| `permute_colors` | mapping | Permute color palette |
| `mostcolor` | background | Get most common color |
| `leastcolor` | background | Get least common color |
| `colorcount` | background | Count unique colors |
| `numcolors` | --- | Total color count |

### 4.6 Bank 5: STRUCTURE (~55 primitives)

Structural analysis and modification.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `connect` | color | Connect objects with lines |
| `connect_objects` | line_color, method | Connect with various methods |
| `extend` | direction, amount | Extend grid in direction |
| `line_extend` | background, directions | Extend lines to edges |
| `line_extend_to_intersection` | intersection_color | Extend until intersection |
| `shoot` | r, c, direction, color, bg | Ray projection from point |
| `shoot_all` | direction, color, bg | Shoot from all non-bg pixels |
| `diagonal_extend` | background | Extend diagonal lines |
| `diagonal_connect` | background | Connect diagonal neighbors |
| `pattern_replicate` | period_y, period_x | Replicate detected pattern |
| `overlay` | layer, position | Overlay one grid on another |
| `overlay_xor` | left, right | XOR overlay operation |
| `overlay_and` | left, right | AND overlay operation |
| `split_by_separator` | separator_color | Split grid by separator |
| `split_and_compare` | separator_color, operation | Split and compare halves |
| `frontiers_partition` | background | Partition by bg frontiers |
| `hconcat` | grid1, grid2 | Horizontal concatenation |
| `vconcat` | grid1, grid2 | Vertical concatenation |
| `hconcat_self` | --- | Concat grid with itself horizontally |
| `vconcat_self` | --- | Concat grid with itself vertically |
| `complete_horizontal_symmetry` | background | Complete partial H-symmetry |
| `complete_vertical_symmetry` | background | Complete partial V-symmetry |
| `propagate_right` | background | Propagate values rightward |
| `propagate_left` | background | Propagate values leftward |
| `propagate_down` | background | Propagate values downward |
| `propagate_up` | background | Propagate values upward |
| `cellwise` | rule, background | Apply cellular rule to grid |
| **Metric-Space** | | |
| `distance_transform` | seed_color, metric | Distance from seeds |
| `voronoi_fill` | seed_color, metric | Fill by nearest seed |
| `shortest_path` | start, end, obstacle | BFS pathfinding |
| **Morphology** | | |
| `fill_holes` | connectivity | Fill topological holes |
| `dilate` | iterations | Morphological dilation |
| `erode` | iterations | Morphological erosion |
| `convex_hull` | fill | Compute convex hull |
| `skeletonize` | --- | Medial axis thinning |

### 4.7 Bank 6: CONDITIONAL (~42 primitives)

Conditional operations, object-selective transforms, filtering, and perception.

This bank contains two categories: **conditional/iterative primitives** (higher-order operations that selectively apply transforms to objects) and **perception/selection primitives** (object detection, filtering, spatial queries).

#### 4.7.1 Conditional/Iterative Primitives (First-Class, January 2026)

These are higher-order primitives that accept a callable `operation` argument and apply it selectively. They share a common architecture built on three helper functions:

| Helper | Purpose |
|--------|---------|
| `_detect_objects_labeled(grid, bg)` | Color-aware connected-component detection. Splits by color first, then labels within each color. Returns `(labeled, num_objects, sizes)`. |
| `_resolve_reference_mask(grid, ref, bg)` | Resolves a reference token (`"color:<n>"`, `"border"`, `"largest"`, `"smallest"`) to a boolean mask. |
| `_extract_object_bbox(grid, mask, bg)` | Extracts an object's sub-grid from its mask. Returns `(obj_grid, bbox)`. |
| `_apply_op_to_bbox(result, mask, obj, bbox, op, bg, placement)` | Applies operation to object sub-grid, pastes result back. Handles shape changes via `placement` (`"center"` or `"topleft"`). |

**Conditional primitives**:

| Primitive | Signature | Description |
|-----------|-----------|-------------|
| `foreach` | `(grid, operation, target="objects", background=0, placement="center")` | Apply `operation` to every connected object individually, paste results back. |
| `if_largest` | `(grid, operation, background=0, placement="center")` | Apply `operation` only to the largest connected object (by pixel count). All other objects are unchanged. |
| `if_smallest` | `(grid, operation, background=0, placement="center")` | Apply `operation` only to the smallest connected object. |
| `if_color` | `(grid, color, operation, background=0, placement="center")` | Apply `operation` to objects whose dominant color (>50% non-bg pixels) matches `color`. |
| `if_inside` | `(grid, container, operation, background=0, placement="center")` | Apply `operation` to objects whose bounding box is strictly inside `container`. `container` is resolved via `_resolve_reference_mask`. |
| `if_touching` | `(grid, reference, operation, background=0, placement="center")` | Apply `operation` to objects with any pixel 4-adjacent to a `reference` mask pixel. `reference` is resolved via `_resolve_reference_mask`. |
| `apply_until_stable` | `(grid, transform_func, max_iter=0)` | Apply `transform_func` repeatedly until the grid stops changing (fixed point). Includes 3-hash cycle detection to break oscillations. Default `max_iter=0` means `2 * (h + w)`. |

**How `operation` arguments are resolved**: The `PrimitiveExecutor` callable bridge (Section 5.3) resolves `operation` from:
- **String**: `"hmirror"` → looked up in registered primitives → function reference
- **Dict protocol**: `{"name": "recolor", "args": {"old_color": 1, "new_color": 5}}` → wrapped into `lambda g: recolor(g, old_color=1, new_color=5)`

#### 4.7.2 Perception and Selection Primitives

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `symmetric_fill` | color | Fill to create symmetry |
| `extract_subgrid` | marker_color | Extract marked region |
| `objects` | background, connectivity | Find connected objects |
| `sizefilter` | threshold, condition | Filter by size |
| `colorfilter` | color, keep | Filter by color |
| `argmax` | property | Select by maximum property |
| `argmin` | property | Select by minimum property |
| `first` | --- | Select first element |
| `last` | --- | Select last element |
| `leftmost_object` | background | Extract leftmost object |
| `rightmost_object` | background | Extract rightmost object |
| `uppermost_object` | background | Extract uppermost object |
| `lowermost_object` | background | Extract lowermost object |
| `sort_objects_by_row` | background | Sort objects by row position |
| `sort_objects_by_col` | background | Sort objects by column position |
| `match_objects` | method | Bipartite object matching |
| `order_objects` | property | Sort objects by property |
| `nearest_object` | reference, metric | Find nearest object |
| `bounding_box` | color, background | Get bounding box |
| `is_symmetric` | axis | Check symmetry |
| `touches_border` | --- | Check if touches edge |
| `hperiod` | background | Detect horizontal period |
| `vperiod` | background | Detect vertical period |
| `occurrences` | pattern, background | Count pattern occurrences |
| `find_pattern_positions` | pattern, bg | Find all pattern locations |
| `outbox` | background | Bounding box mask |
| `inbox` | background | Interior mask |
| `asindices` | color, background | Grid to index set |
| `valmax` / `valmin` | background | Max/min non-bg value |

### 4.8 Bank 7: COMPOSITION (~25 primitives)

Higher-order composition operations.

| Primitive | Parameters | Description |
|-----------|------------|-------------|
| `partition` | index, count, axis | Split into N parts |
| `partition_multi` | rows, cols | Multi-dimensional split |
| `extract_grid_cell` | n, row, col | Extract cell from grid |
| `extract_period_tile` | background | Extract minimal repeating tile |
| `interleave` | axis | Interleave rows/columns |
| `count_to_output` | count_what | Output based on count |
| `spread_pattern` | stride, offsets | Spread pattern with stride |
| `fill_row_pattern` | cycle | Fill rows with pattern |
| `fill_diagonal_pattern` | cycle, direction | Fill diagonals |
| `pick` | index | Pick element from list |
| `compose` | f, g | Compose two functions |
| `chain` | operations | Chain multiple operations |
| `sequence` | operations | Sequential execution |
| `power` | operation, n | Apply operation n times |
| `fork` | f, g, h | Fork-join pattern |
| `lbind` | f, arg | Left partial application |
| `rbind` | f, arg | Right partial application |

### 4.9 Arithmetic Operations

For computed arguments in multi-step programs:

| Primitive | Description |
|-----------|-------------|
| `add(a, b)` | Addition |
| `subtract(a, b)` | Subtraction |
| `multiply(a, b)` | Multiplication |
| `divide(a, b)` | Integer division |
| `halve(n)` | Divide by 2 |
| `modulo(a, b)` | Modulo operation |
| `increment(n)` | Add 1 |
| `decrement(n)` | Subtract 1 |

---

## 5. Execution Engine

### 5.1 Stack-Based Architecture

The `PrimitiveExecutor` uses a stack-based model:
1. Each primitive pops its arguments from the stack
2. Executes the operation
3. Pushes results back to the stack

```python
# Example execution of: objects → argmax(size) → recolor(5)
stack = [input_grid]

# Step 1: objects()
objects_list = primitive_executor.execute("objects", stack.pop())
stack.append(objects_list)

# Step 2: argmax(size)
largest = primitive_executor.execute("argmax", stack.pop(), property="size")
stack.append(largest)

# Step 3: recolor(5)
result = primitive_executor.execute("recolor", stack.pop(), new_color=5)
stack.append(result)
```

### 5.2 Locked Argument Candidates

When Tier-1 inference detects locked arguments, the executor generates **priority candidates**:

| Locked Argument | Generated Candidates |
|-----------------|---------------------|
| `scale_factor=3, is_downscale=False` | `upscale(factor=3)` |
| `scale_source=numcolors` | `upscale_by_colorcount()` |
| `color_mapping={2: 5}` | `recolor(old=2, new=5)` |
| `motion_vector=(0, 3)` | `translate(dx=3, dy=0)` |
| `symmetry_axis=h` | `hmirror()` |
| `fixed_output_size=(2,2)` | `crop_region(0, 0, 2, 2)` |

These candidates are tried **before** enumeration search.

**Implementation**: `src/synthesis/naive_synthesizer.py:_generate_locked_arg_candidates()`

### 5.3 Callable Bridge (Higher-Order Argument Resolution)

The `PrimitiveExecutor` resolves callable arguments (e.g., the `operation` parameter in `if_largest`) from serialized formats into actual function references. This enables programs to pass primitive names as arguments to higher-order primitives.

**Resolution modes**:

```python
# 1. STRING RESOLUTION: Primitive name → function reference
# "hmirror" → primitives["hmirror"] (the actual function)
if isinstance(val, str):
    resolved = self.primitives.get(val.lower())
    if resolved:
        call_kwargs[param] = resolved

# 2. DICT PROTOCOL: {"name": "recolor", "args": {"old_color": 2, ...}}
# Wraps into a lambda that pre-binds the inner arguments
elif isinstance(val, dict) and 'name' in val:
    op_name = val['name']
    op_args = val.get('args', {})
    resolved_fn = self.primitives.get(op_name.lower())
    if resolved_fn:
        call_kwargs[param] = lambda g, fn=resolved_fn, a=op_args: fn(g, **a)
```

**Argument aliases**: The executor also resolves argument name variations via `ARG_ALIASES`. This handles cases where different primitives use different names for the same concept:

| Canonical | Aliases |
|-----------|---------|
| `old_color` | `from_color`, `replacee`, `source_color` |
| `new_color` | `to_color`, `replacer`, `dest_color`, `fill_color` |
| `factor` | `scale`, `scale_factor`, `multiplier`, `n` |
| `background` | `bg`, `bg_color`, `background_color` |
| `operation` | `func_name`, `function`, `transform`, `op` |

**Implementation**: `src/transformation/primitive_executor.py:ARG_ALIASES` and the callable resolution block (~lines 491-526).

---

## 6. Evidence Gating for Conditional Primitives

### 6.1 PrimitiveContext

Before synthesis, a `PrimitiveContext` is computed from each input grid. This provides hierarchical perception data that gates which primitives receive arg generation:

```python
@dataclass
class PrimitiveContext:
    # PIXEL SCALE
    background_color: int = 0
    background_confidence: float = 0.0
    color_palette: Set[int]
    color_histogram: Dict[int, int]

    # LOCAL SCALE
    edge_density: float = 0.0

    # REGIONAL SCALE
    n_objects: int = 0
    object_colors: Dict[int, int]
    has_nested_objects: bool = False
    containment_depth: int = 0

    # GLOBAL SCALE
    periodicity: Optional[Tuple[int, int]] = None
```

Computed via `PrimitiveContext.compute_from_grid(grid)`, which runs PIXEL → LOCAL → REGIONAL → GLOBAL detection in order.

The REGIONAL scale uses **color-aware connected-component detection**: it splits by color first, then labels connected components within each color. This matches ARC's notion of "object" (same-color connected region) and prevents a surrounding frame from merging unrelated objects into one blob.

After **consensus background override** in the pipeline (where `detect_background_consensus(training_pairs)` corrects the single-grid background detector), `PrimitiveContext.recompute_regional(grid)` is called to recalculate `n_objects`, `has_nested_objects`, and `containment_depth` with the corrected background color.

**Implementation**: `src/encoding/primitive_context.py`

### 6.2 Evidence Gates

The argument generation module (`src/synthesis/arg_generation.py`) checks `PrimitiveContext` fields before generating arguments for conditional primitives. If evidence is absent, arg generation returns an empty list, saving search budget:

| Primitive | Gate Condition | Rationale |
|-----------|---------------|-----------|
| `if_largest`, `if_smallest` | `n_objects >= 2` | Need multiple objects to select among |
| `if_color` | `n_objects >= 2` AND `len(color_palette) >= 2` | Need multi-colored multi-object grid |
| `if_inside` | `has_nested_objects == True` | Need containment structure |
| `if_touching` | `n_objects >= 2` | Need objects that could touch |
| `apply_until_stable` | `has_nested_objects` OR `periodicity is not None` OR `edge_density > 0.3` | Need iterative structure evidence |
| `foreach` | No gate (always allowed) | Universal — any multi-object task could use it |

When **no context is available** (legacy callers, empty context dict), all gates are bypassed to preserve backward compatibility.

**Implementation**: `src/synthesis/arg_generation.py`, evidence gate blocks around lines 1023-1112.

---

## 7. Scale x Lens Partition System

### 7.1 The 4x5 Partition Grid

Every primitive is assigned to one cell in a 4-Scale x 5-Lens grid (20 total partitions):

```
             COLOR    SHAPE    TOPOLOGY   GESTALT   RELATIONAL
PIXEL        recolor  crop     fill       identity  ---
LOCAL        ---      outline  connect    ---       ---
REGIONAL     if_color objects  if_largest foreach   if_touching
GLOBAL       numcolors upscale apply_u_s  hmirror   ---
```

**Conditional primitive assignments**:

| Primitive | Scale | Lens |
|-----------|-------|------|
| `if_largest` | REGIONAL | TOPOLOGY |
| `if_smallest` | REGIONAL | TOPOLOGY |
| `if_color` | REGIONAL | COLOR |
| `if_inside` | REGIONAL | TOPOLOGY |
| `if_touching` | REGIONAL | RELATIONAL |
| `foreach` | REGIONAL | TOPOLOGY |
| `apply_until_stable` | GLOBAL | TOPOLOGY |

**Implementation**: `src/primitives/primitive_registry.py:CORE_PRIMITIVES`

---

## 8. Modifiers and Constraints

### 8.1 Extent Modifiers

Control *where* a primitive applies:

| Modifier | Description |
|----------|-------------|
| `ByDistance(n)` | Limit to Manhattan distance n |
| `ByLayer(n)` | Apply through n BFS layers |
| `ByRadius(r)` | Constrain to Euclidean radius r |

### 8.2 Iteration Modes

Control *how many times* a primitive executes:

| Mode | Description |
|------|-------------|
| `ONCE` | Execute once and return |
| `UNTIL_STABLE` | Repeat until no change (fixed point) |
| `UNTIL_BLOCKED` | Continue until obstacle hit |
| `FIXED_COUNT(n)` | Repeat exactly n times |

### 8.3 Direction Parameters

Spatial direction for movement/extension:

```
UP, DOWN, LEFT, RIGHT
DIAGONAL_MAIN, DIAGONAL_ANTI
ALL_CARDINAL, ALL_DIAGONAL
```

---

## 9. Background Detection

### 9.1 The 5-Stage Exclusion Pipeline

Background detection uses exclusion rather than frequency:

```
Stage 1: Border Detection
         → Identify colors forming complete edges → Exclude as "Structural"

Stage 2: Structural Detection
         → Identify colors forming grids/patterns → Exclude as "Pattern Carriers"

Stage 3: Object Detection
         → Identify colors forming bounded shapes → Exclude as "Content"

Stage 4: Negative Space Coherence
         → Check if remaining candidates fill space consistently

Stage 5: Weighted Selection
         → Score remaining candidates, select highest
```

### 9.2 Why Exclusion Beats Frequency

Consider a task with a thick gray border (60% of pixels) and black interior:
- **Frequency analysis**: Selects gray as background (wrong)
- **Exclusion analysis**: Gray forms border (Stage 1) → excluded; Black passes coherence (Stage 4) → correct

### 9.3 Consensus Background Override

The single-grid `BackgroundDetector` can produce incorrect results (e.g., returning bg=1 for a grid that is 85% color-0). The pipeline addresses this via `detect_background_consensus(training_pairs)`, which aggregates background votes across all training pairs. After override, `PrimitiveContext.recompute_regional()` is called to recalculate `n_objects` and containment with the corrected background.

**Implementation**: `src/encoding/background_detector.py`, `src/synthesis/naive_synthesizer.py`

---

## 10. Primitive Families Quick Reference

| Family | Bank | Count | Example Primitives |
|--------|------|-------|-------------------|
| MOVEMENT | 0 | ~38 | translate, gravity, gravitate_toward, center, align |
| ROTATION | 1 | ~20 | rot90, hmirror, vmirror, dmirror, quad_mirror |
| SCALING | 2 | ~32 | upscale, downscale, crop, tile, compress, extract_period_tile |
| CREATION | 3 | ~40 | fill, draw_line, checkerboard, backdrop, toobject, underfill |
| COLOR | 4 | ~40 | recolor, switch, gradient, invert_colors, shift_colors |
| STRUCTURE | 5 | ~55 | connect, shoot, cellwise, propagate, frontiers_partition |
| CONDITIONAL | 6 | ~42 | **if_largest, if_smallest, if_color, if_inside, if_touching, foreach, apply_until_stable**, argmax, hperiod, asindices |
| COMPOSITION | 7 | ~25 | partition, compose, pick, lbind, rbind, fork, chain |
| **TOTAL** | --- | **275** | Canonical lowercase vocabulary |

Counts are approximate and evolve as primitives are added; use `PrimitiveRegistry` or `src/primitives/__init__.py` for the authoritative canonical list.

---

## 11. Adding New Primitives

When adding a new primitive:

1. **Check if it can be composed** from existing primitives first
2. **Ensure it's generalizable** to multiple tasks
3. **Make it atomic** - one clear operation
4. **Assign to correct bank** based on transformation family
5. **Document parameters** clearly
6. **Infer parameters** from grid when possible (avoid hardcoded defaults)
7. **Register antonyms** if applicable

The goal is not just to solve tasks, but to solve them in a way that **teaches the learning networks compositional patterns**.

### 11.1 Primitive Encoding Pattern

Every primitive follows this pattern:

```python
def my_primitive(grid: np.ndarray, arg1: int, arg2: int = None,
                 background: int = 0) -> np.ndarray:
    """
    Brief description of what this primitive does.

    Args:
        grid: Input grid (numpy array)
        arg1: Description of arg1
        arg2: Description of arg2 (inferred from grid if None)
        background: Background color (default 0)

    Returns:
        Transformed grid (numpy array)
    """
    # Infer parameters from grid when None
    if arg2 is None:
        arg2 = infer_from_grid(grid)

    # Implementation
    return result_grid
```

### 11.2 Conditional Primitive Pattern

Higher-order primitives that accept callable operations follow this pattern:

```python
def my_conditional(grid: np.ndarray, operation: callable,
                   background: int = 0, placement: str = "center") -> np.ndarray:
    """Apply operation selectively to objects meeting a criterion."""
    result = grid.copy()
    labeled, n_objects, sizes = _detect_objects_labeled(grid, background)
    if n_objects == 0:
        return result

    for obj_id in range(1, n_objects + 1):
        obj_mask = (labeled == obj_id)
        if not _meets_criterion(obj_mask, ...):  # Selection logic
            continue
        obj_grid, bbox = _extract_object_bbox(grid, obj_mask, background)
        _apply_op_to_bbox(result, obj_mask, obj_grid, bbox,
                          operation, background, placement)
    return result
```

### 11.3 Bank Assignment Guidelines

| Bank | Semantic Family | Assign When |
|------|-----------------|-------------|
| 0 | MOVEMENT | Primitive changes position without altering shape/color |
| 1 | ROTATION | Primitive involves rotation, reflection, or transpose |
| 2 | SCALING | Primitive changes grid dimensions |
| 3 | CREATION | Primitive draws, fills, or spawns new content |
| 4 | COLOR | Primitive manipulates color without structural change |
| 5 | STRUCTURE | Primitive modifies connections, boundaries, extensions |
| 6 | CONDITIONAL | Primitive applies selective logic, filtering, or perception |
| 7 | COMPOSITION | Primitive orchestrates multiple operations |

### 11.4 Antonym Registration

If adding a primitive with a semantic opposite:

```python
# In src/primitives/__init__.py
ANTONYM_PAIRS = [
    ...
    ("MY_PRIMITIVE", "MY_PRIMITIVE_INVERSE"),  # Add pair
]
```

**Constraint**: Both primitives must be in the **same bank**.

### 11.5 Theory Compliance Checklist

Before adding any primitive:

- [ ] Not task-specific (no hardcoded task IDs in name or docs)
- [ ] No hardcoded color values (use parameters or inference)
- [ ] No hardcoded dimensions (use parameters or inference)
- [ ] Can't be easily composed from existing primitives
- [ ] Generalizes to multiple task patterns
- [ ] Assigned to correct semantic bank
- [ ] Antonym registered if applicable
- [ ] Added to ALL_PRIMITIVES list
- [ ] Evidence gate added in arg_generation.py (if conditional)

---

## 12. RE-ARC DSL Reference

The RE-ARC DSL is used **for reference and exploration only**—it provides insight into how tasks might be decomposed but is NOT part of the computation pipeline.

### 12.1 RE-ARC to Tier Mapping (Reference)

| RE-ARC Category | Our Tier | Examples |
|-----------------|----------|----------|
| Stack operations (PICK, QUOTE) | N/A (RPN-specific) | Not needed |
| Type conversions (ASTUPLE, TOINDICES) | Tier 0.5 | asindices, toobject |
| Transforms (HMIRROR, ROT90) | Tier 1 | Direct mapping |
| Selectors (OBJECTS, OFCOLOR) | Tier 0.5 | Direct mapping |
| Combinators (COMPOSE, MAPPLY) | Tier 2 | Direct mapping |
| Forces (GRAVITATE) | Tier 1.5 | gravitate_toward |
| Arithmetic (ADD, SUBTRACT) | Tier 1 (values) | Direct mapping |
| Iteration (APPLY_UNTIL_STABLE) | Tier 2 | apply_until_stable |
| Ray operations (SHOOT) | Tier 1 | shoot, shoot_all |
| Periodicity (HPERIOD, VPERIOD) | Tier 0.5 | hperiod, vperiod |
| Cellular (CELLWISE) | Tier 1 | cellwise |

### 12.2 Coverage Statistics

- **RE-ARC DSL functions**: 468
- **Our canonical primitives**: 275 (lowercase), plus aliases/learned registry entries
- **Effective coverage**: High (exact % tracked by audit tooling; RPN-only ops excluded)

The reduced count reflects:
1. Elimination of RPN stack operations (not needed)
2. Consolidation of aliases into single primitives
3. Proper decomposition of composites into atomics

---

## 13. Cross-System Primitive Analysis

Based on research of major ARC solver systems:

### 13.1 Systems Analyzed

| System | Primitives | Key Innovation |
|--------|------------|----------------|
| ARC-DSL (Hodel) | 160 | Comprehensive, generic primitives |
| Icecuber | 142 | 42 n-ary to 142 unary via currying |
| PeARL/DreamCoder | 77 | Types + higher-order functions |
| ARGA | ~50 | Graph abstractions, constraint pruning |
| VIMRL | 76 | Core knowledge priors |

### 13.2 Key Primitives Adopted

From ARC-DSL:
- `shoot` / `shoot_all` - Ray projection
- `hperiod` / `vperiod` - Periodicity detection
- `asindices` / `toobject` - Index set conversion
- `outbox` / `inbox` - Bounding box operations
- `gravitate_toward` - Centroid-based movement
- `frontiers_partition` - Background-based partitioning
- `underfill` - Support/shadow filling
- `valmax` / `valmin` - Value extrema

From VIMRL:
- `apply_until_stable` - Fixed-point iteration
- `cellwise` - Cellular automaton rules

### 13.3 Core Knowledge Prior Coverage

| Prior | Primitives Supporting It |
|-------|-------------------------|
| **Objectness** | objects, asindices, outbox, inbox, frontiers_partition, if_largest, if_smallest, foreach |
| **Goal-directedness** | gravity, gravitate_toward, shoot, apply_until_stable |
| **Topology** | connect, cellwise, frontiers_partition, inbox, if_inside, if_touching |
| **Arithmetic** | add, subtract, increment, decrement, occurrences |
| **Symmetry** | hmirror, vmirror, complete_*_symmetry, is_symmetric |
| **Periodicity** | hperiod, vperiod, extract_period_tile, tile |
| **Selective attention** | if_largest, if_smallest, if_color, if_inside, if_touching |

---

*Document 03 of 7 | ARC Documentation Suite | January 2026*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver primitive system
- [[Orthogonal Ternary Projection]] -- 8 semantic banks and tier hierarchy
- [[Geometric Semantic Encoding]] -- Compositional primitive philosophy
