---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding]
---

# Atomic Primitive Expansion and Integration Plan (Aligned to Current Library)

Goal: Add truly atomic primitives that are not already present in the current primitive library, and make sure they are fully integrated across routing, synthesis, and learning so they actually get used.

This plan reflects what is already in `src/transformation/primitives.py` and the current pipeline wiring (OTP elimination, PrimitiveContext, effect signatures, tier synthesis, stack executor).

---

## 0) Alignment With Existing Primitives (No Dupes)

These already exist and should be reused rather than duplicated:
- `permute_colors` already supports atomic color mappings.
- `objects` already supports `connectivity=4|8`.
- `mask` and `mask_apply` already exist for masked transforms.
- `position_of_color`, `manhattan`, `euclidean` exist for point-based geometry.
- `is_symmetric`, `is_symmetric_h`, `is_symmetric_v` exist (boolean only).
- `connect` and `connect_objects` draw straight-line connections (no obstacle-aware pathing).
- `align` exists but is a placeholder; it should be implemented rather than replaced.

The additions below focus strictly on missing atomic capabilities.

---

## 0.1) Bank + Category Pre-Assignments (Aligned to Current Registries)

This table is pre-checked against:
- `src/primitives/__init__.py` (TransformFamily / OTP banks)
- `src/primitives/primitive_types.py` (PrimitiveCategory / Tier)

Legend:
- **Registry action**: where to register so synthesis and routing use the primitive
- **Category**: from `PrimitiveCategory` in `src/primitives/primitive_types.py`

| Primitive | Output Type | Family/Bank | Category | Tier | Registry Action |
|---|---|---|---|---|---|
| match_objects | object pairs | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` (do NOT add to `TRANSFORMATION_PRIMITIVES`) |
| order_objects | object list | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| nearest_object | object or list | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| object_centroid | Position | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| infer_color_map | dict | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| offset_between | (dy,dx) | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| object_adjacency | edge list | CONDITIONAL (6) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| extract_symmetry_axis | axis descriptor | STRUCTURE (5) | PERCEPTION | 0 | `PERCEPTION_RETURN_TYPES` + `ALL_PRIMITIVES` |
| distance_transform | grid | STRUCTURE (5) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| voronoi_fill | grid | COLOR (4) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| shortest_path | mask/grid | STRUCTURE (5) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| fill_holes | grid | COLOR (4) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| convex_hull | mask/grid | STRUCTURE (5) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| skeletonize | mask/grid | STRUCTURE (5) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| dilate | grid | STRUCTURE (5) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| erode | grid | STRUCTURE (5) | TRANSFORM | 1 | `TRANSFORMATION_PRIMITIVES` + `ALL_PRIMITIVES` |
| align (implement) | grid | MOVEMENT (0) | TRANSFORM | 1 | add to `TRANSFORMATION_PRIMITIVES` + implement placeholder |

Notes:
- The PERCEPTION primitives above should **not** be candidates in synthesis search; they are arg/value producers for composition.
- Update `src/synthesis/effect_signatures.py` to skip primitives whose category is not TRANSFORM.

---

## 1) New Atomic Primitives (Missing in Current Library)

Atomic here means: cannot be expressed with the current primitives without loops, global optimization, or missing data constructors.

### A) Object Correspondence and Ordering (Perception)

1. `match_objects`
   - Category: PERCEPTION (bank 6 via `PrimitiveCategory`)
   - Signature: `match_objects(source, target, cost="shape+pos+size+color", bijective=True, max_dist=None) -> List[Tuple[obj, obj]]`
   - Why atomic: Global bipartite assignment is not representable with current primitives.
   - Output: list of object pairs for downstream transforms.

2. `order_objects`
   - Category: PERCEPTION (bank 6)
   - Signature: `order_objects(objects, key="x|y|size|color|centroid", tie="stable") -> List[obj]`
   - Why atomic: No general sort primitive exists; current ops can only pick argmax/argmin.

3. `nearest_object`
   - Category: PERCEPTION (bank 6)
   - Signature: `nearest_object(objects, reference, metric="manhattan", k=1) -> obj or List[obj]`
   - Why atomic: Requires distance computation + argmin over a set.

4. `object_centroid`
   - Category: PERCEPTION (bank 6)
   - Signature: `object_centroid(obj, background=0) -> Position`
   - Why atomic: No tuple constructor exists; centroid extraction is not expressible via current arithmetic primitives.

### B) Metric-Space Transforms (Structure / Creation)

5. `distance_transform`
   - Family: STRUCTURE (bank 5)
   - Signature: `distance_transform(grid, seed_color=None, background=0, metric="manhattan") -> grid`
   - Why atomic: Requires global shortest-distance computation.
   - Use: nearest-seed fill, gradient-based tasks.

6. `voronoi_fill`
   - Family: COLOR (bank 4)
   - Signature: `voronoi_fill(grid, seed_color=None, background=0, metric="manhattan", tie="stable") -> grid`
   - Why atomic: Requires argmin over distance field for each cell.

7. `shortest_path`
   - Family: STRUCTURE (bank 5)
   - Signature: `shortest_path(grid, start_color, end_color, obstacle_color=0, metric="manhattan") -> mask`
   - Why atomic: Requires global path search (BFS/Dijkstra).

### C) Topology and Morphology (Structure / Creation)

8. `fill_holes`
   - Family: COLOR (bank 4)
   - Signature: `fill_holes(grid, background=0, connectivity=4, fill_color=None) -> grid`
   - Why atomic: Needs topological hole detection (exterior flood + invert).

9. `convex_hull`
   - Family: STRUCTURE (bank 5)
   - Signature: `convex_hull(grid, background=0, fill=True) -> mask or grid`
   - Why atomic: Global hull computation is not in current library.

10. `skeletonize`
    - Family: STRUCTURE (bank 5)
    - Signature: `skeletonize(grid, background=0, connectivity=8) -> mask`
    - Why atomic: Requires iterative thinning, no erosion/dilation primitives exist.

11. `dilate` / `erode`
    - Family: STRUCTURE (bank 5)
    - Signature: `dilate(grid, background=0, connectivity=4, iterations=1) -> grid`
    - Signature: `erode(grid, background=0, connectivity=4, iterations=1) -> grid`
    - Why atomic: Morphological ops are used internally but are not primitives.
    - Note: With these, `open`/`close` can be composed (no need to add).

### D) Alignment and Symmetry (Movement / Structure)

12. `align` (implement placeholder)
    - Family: MOVEMENT (bank 0) + STRUCTURE (bank 5)
    - Signature: `align(grid, obj_id, target_pos, background=0, mode="overlap") -> grid`
    - Implementation: search translations to maximize overlap with target.
    - Why atomic: requires global search over translations.

13. `extract_symmetry_axis`
    - Category: PERCEPTION (bank 6)
    - Signature: `extract_symmetry_axis(grid, background=0, axes="h|v|d|c") -> SymmetryAxis`
    - Why atomic: needs symmetry scoring + axis localization.
    - Use: feed axis into `mirror` and `symmetric_fill`.

### E) Mapping and Offsets (Perception)

14. `infer_color_map`
    - Category: PERCEPTION (bank 6)
    - Signature: `infer_color_map(input_grid, output_grid, background=0) -> Dict[color, color]`
    - Why atomic: Requires cross-grid reasoning; not derivable from current primitives.
    - Intended use: feed mapping into `permute_colors`.

15. `offset_between`
    - Category: PERCEPTION (bank 6)
    - Signature: `offset_between(a, b, ref="centroid|bbox") -> Offset`
    - Why atomic: No tuple constructor; no direct object offset primitive exists.
    - Intended use: feed into `translate`.

16. `object_adjacency`
    - Category: PERCEPTION (bank 6)
    - Signature: `object_adjacency(objects, connectivity=4) -> List[Tuple[i, j]]`
    - Why atomic: Requires pairwise adjacency checks across a set; no loops in program space.

---

## 2) Enhancements to Existing Primitives (Grounded to Current Code)

These changes make new atomic outputs composable without creating black-box macros.

1. `translate`
   - Add: `offset_ref` (tuple) and `dx_ref`/`dy_ref` (scalar) in arg generation.
   - Implementation: do NOT change `translate` signature; resolve refs in arg generation.

2. `permute_colors`
   - Add: `mapping_ref` support in arg generation (map to `mapping`).
   - Implementation: keep `permute_colors(grid, mapping)` unchanged.

3. `connect_objects` / `connect`
   - Add: `path_mode="straight|shortest"` and `avoid_color`.
   - If `path_mode="shortest"`, call `shortest_path` per object pair.

4. `fill` / `flood_fill`
   - Add: `mask` optional argument in `fill` (or route to `mask_apply`).
   - Use `fill_holes` output as a mask when appropriate.

5. `mirror` / `symmetric_fill`
   - Add: `axis_ref` support in arg generation; resolve to `axis`.
   - Use `extract_symmetry_axis` to supply axis.

6. `movement`
   - Keep signature unchanged; add arg generation for `obstacle_colors` from `object_adjacency`.

---

## 3) Pipeline Propagation Checklist (Concrete to Current Code)

Each new primitive must be wired through the following files. Skipping any step will make the primitive inert.

### Step 1: Implement + Register
- Add functions to `src/transformation/primitives.py`.
- Add names to `ALL_PRIMITIVES` in the same file (lowercase).

### Step 2: Family Routing (OTP / Banks)
- Add uppercase names to `TRANSFORMATION_PRIMITIVES` in `src/primitives/__init__.py` **only for grid→grid transforms**.
- Ensure `PRIMITIVE_TO_FAMILY` resolves the new names.
- If a primitive is PERCEPTION-only, update `src/primitives/primitive_types.py` (`PERCEPTION_RETURN_TYPES`) and **do not** add it to `TRANSFORMATION_PRIMITIVES`.

### Step 3: Executor Arg Aliases
- Update `ARG_ALIASES` in `src/transformation/primitive_executor.py` for:
  - `mapping_ref` → `mapping`
  - `axis_ref` → `axis`
  - `offset_ref` → `dx, dy` (resolve before executor if preferred)

### Step 4: PrimitiveContext Extensions
- Extend `src/encoding/primitive_context.py` with:
  - `object_centroids`, `object_bboxes`, `object_graph`, `symmetry_axis`
  - `distance_maps` (if precomputed for speed)
  - `color_mapping` (if inferred from input/output)
- Add them to `PrimitiveContext.to_arg_context()`.

### Step 5: Arg Generation
- Update `src/synthesis/arg_generation.py` to:
  - Generate args for new primitives.
  - Resolve `mapping_ref`, `offset_ref`, `axis_ref` from context.
- Update `src/synthesis/tier_arg_generator.py` and `src/synthesis/semantic_translator.py`
  to map role/force detections to these new args.

### Step 6: Effect Signatures
- Add new grid transforms to `src/synthesis/effect_signatures.py` and regenerate
  `data/effect_signatures.json`.
- Skip non-grid primitives by checking `PrimitiveCategory` before attempting signature generation.

### Step 7: Search + Repair Integration
- Add new primitives to candidate lists in:
  - `src/synthesis/holographic_search.py`
  - `src/synthesis/gradient_synthesizer.py`
- Add new arg dimensions to repair sweeps in `src/learning/near_miss_analyzer.py`.

### Step 8: Learning Networks
- Update vocabulary lists for:
  - `src/patterns/sequence_network.py`
  - `src/learning/kline_store.py`
  - `src/learning/story_network.py`
  - `src/learning/censor_network.py` (negative learning for new prims)

### Step 9: Tests
- Unit tests for each primitive (correctness + edge cases).
- One integration test per category:
  - Object matching + translation
  - Voronoi or distance-based fill
  - Hole filling or convex hull
  - Symmetry axis + mirror

---

## 4) Suggested Implementation Order (Highest Impact First)

1. `infer_color_map` + `permute_colors` integration
2. `match_objects` + `offset_between`
3. `distance_transform` + `voronoi_fill`
4. `fill_holes` + `dilate/erode`
5. `shortest_path` + `connect_objects(path_mode="shortest")`
6. `extract_symmetry_axis` + `mirror(axis_ref=...)`
7. `convex_hull` + `skeletonize`

---

## 5) Validation Targets

- New primitives appear in OTP routing and are selectable in synthesis.
- Effect signature cache includes them and influences ranking.
- At least one real task or synthetic proxy is solved only after adding the new primitive.

---

## 6) Implementation Tickets (File-Level Checklists)

### Ticket 1: Type + Registry Wiring
Files:
- `src/primitives/primitive_types.py`
- `src/primitives/__init__.py`
- `src/synthesis/effect_signatures.py`

Checklist:
- Add return dataclasses: `ObjectMatches`, `ObjectOrder`, `ObjectAdjacency`, `ColorMap`, `Offset`, `SymmetryAxis`.
- Register new PERCEPTION primitives in `PERCEPTION_RETURN_TYPES`.
- Add grid transforms to `TRANSFORMATION_PRIMITIVES` with assigned families.
- In `effect_signatures`, skip primitives whose category is not TRANSFORM.

### Ticket 2: Perception/Data Primitives
Files:
- `src/transformation/primitives.py`
- `src/transformation/primitive_executor.py` (arg aliases)
- `src/encoding/primitive_context.py`

Checklist:
- Implement: `match_objects`, `order_objects`, `nearest_object`, `object_centroid`, `infer_color_map`, `offset_between`, `object_adjacency`, `extract_symmetry_axis`.
- Add to `ALL_PRIMITIVES`.
- Extend `PrimitiveContext` with computed fields and expose them via `to_arg_context()`.

### Ticket 3: Metric-Space Transforms
Files:
- `src/transformation/primitives.py`
- `src/primitives/__init__.py`
- `src/synthesis/arg_generation.py`

Checklist:
- Implement: `distance_transform`, `voronoi_fill`, `shortest_path`.
- Add to `ALL_PRIMITIVES` and `TRANSFORMATION_PRIMITIVES`.
- Add arg generation for new primitives (seed_color, metric, obstacle_color).

### Ticket 4: Morphology + Topology
Files:
- `src/transformation/primitives.py`
- `src/primitives/__init__.py`
- `src/synthesis/arg_generation.py`

Checklist:
- Implement: `fill_holes`, `dilate`, `erode`, `convex_hull`, `skeletonize`.
- Add to `ALL_PRIMITIVES` and `TRANSFORMATION_PRIMITIVES`.
- Expose connectivity/iterations in arg generation.

### Ticket 5: Alignment + Symmetry Integration
Files:
- `src/transformation/primitives.py`
- `src/synthesis/arg_generation.py`
- `src/transformation/primitive_executor.py`

Checklist:
- Implement `align` placeholder (translation search for max overlap).
- Add `axis_ref`/`offset_ref`/`mapping_ref` alias support if needed.
- Wire `extract_symmetry_axis` outputs into `mirror`/`symmetric_fill` arg generation.

### Ticket 6: Search + Learning Integration
Files:
- `src/synthesis/holographic_search.py`
- `src/synthesis/gradient_synthesizer.py`
- `src/learning/near_miss_analyzer.py`
- `src/patterns/sequence_network.py`
- `src/learning/kline_store.py`
- `src/learning/story_network.py`
- `tests/` (new tests)

Checklist:
- Add new grid transforms to candidate lists.
- Expand repair sweeps to include new args (metric, connectivity, obstacle_color).
- Extend learning networks vocab to include new primitives.
- Add unit tests for each primitive and at least one integration test per category.

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver primitive library
- [[Orthogonal Ternary Projection]] -- OTP bank assignments for new primitives
- [[Geometric Semantic Encoding]] -- Primitive encoding and effect signatures
