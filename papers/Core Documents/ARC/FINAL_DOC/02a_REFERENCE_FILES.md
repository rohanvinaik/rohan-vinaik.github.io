---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Geometric Semantic Encoding]
---

# ARC Reference: Files

## Developer Navigation for the Codebase

**Version**: 2.0
**Date**: January 2026
**Purpose**: Practical navigation guide with file locations and internal structure documentation. Quick lookup of where code lives and what's inside.

---

## Table of Contents

1. Directory Structure
2. Source Code Organization (with Internal Structure)
3. Data Files and Formats
4. Scripts Directory
5. Key Files Quick Reference

---

## 1. Directory Structure

### 1.1 Top-Level Layout

```
ARC/
├── src/                    # All source code
├── data/                   # Persistent state, learned knowledge, ARC datasets
├── scripts/                # Utility scripts, teaching loops, diagnostics
├── logs/                   # Runtime logs, audit trails
├── tests/                  # Test files
├── run_discovery.py        # Main entry point for single task discovery
├── run_epoch.py            # Run a teaching epoch
├── teach                   # Shell script for teaching loop
├── cli.py                  # Command-line interface
└── CLAUDE.md               # Guidelines for AI-assisted development
```

### 1.2 Source Directory Overview

```
src/
├── encoding/               # HDC encoding, delta computation, perception
├── transformation/         # Primitive definitions and execution
├── synthesis/              # Program synthesis and search
├── learning/               # Learning networks and memory
├── routing/                # Task routing and discrimination
├── otp/                    # Orthogonal Ternary Projection
├── patterns/               # Pattern memory and matching
├── lexicon/                # Solution storage and retrieval
├── orchestration/          # High-level coordination
├── solver/                 # Pipeline orchestration
├── detection/              # RED ALERT pattern detection
├── constraints/            # Constraint ledger system
├── grammar/                # Set-theoretic operations
├── priors/                 # Core knowledge priors
├── utils/                  # Utilities
├── basis.py                # HDC basis vectors
└── vectors.py              # Vector operations
```

---

## 2. Source Code Organization (with Internal Structure)

### 2.1 Transformation Layer

#### `src/transformation/primitives.py` (6,539 lines)

**150+ primitives organized in 28 categories**

| Section | Lines | Purpose |
|---------|-------|---------|
| MOVEMENT FAMILY | 5-579 | translate, align, gravity, center, corner, scatter |
| ROTATION FAMILY | 580-669 | rotate, flip, diagonal_flip, mirror, mirror_and_concat |
| SCALING FAMILY | 670-858 | scale, tile_by_mask, downscale, stretch, fit |
| COLOR FAMILY | 859-932 | recolor, replace, switch, flatten_to_color, gradient |
| CREATION FAMILY | 933-1309 | copy_grid, clone, tile, delete, spawn |
| STRUCTURE FAMILY | 1310-1768 | crop, denoise, split_by_separator, fill, flood_fill, outline, connect |
| METRIC-SPACE & MORPHOLOGY | 1769-1921 | distance_transform, voronoi_fill, shortest_path, dilate, erode |
| CONDITIONAL FAMILY | 1922-2309 | foreach, if_largest, if_smallest, if_touching |
| EXTENSION FAMILY | 2310-2437 | line_extend, diagonal_extend, pattern_replicate |
| MARKING PRIMITIVES | 2438-2559 | surround, mark_corners, mark_intersections |
| GRAVITY & PHYSICS | 2560-2704 | Advanced gravity-based positioning |
| OVERLAY/COMPARISON | 2705-2981 | overlay_xor, overlay_and, split_and_compare |
| PATTERN TILING | 2982-3251 | tile_by_pattern, connect_objects |
| PARTITION FAMILY | 3252-3365 | partition, partition_multi |
| ROTATION/MIRROR (DSL) | 3366-3425 | rot90, rot180, rot270, hmirror, vmirror, transpose |
| HALVES/PARTITIONING (DSL) | 3426-3458 | tophalf, bottomhalf, lefthalf, righthalf |
| SCALING (DSL) | 3459-3606 | upscale, block_downscale, hconcat, vconcat |
| CONSTANTS (DSL) | 3607-3629 | canvas, ofcolor, delta |
| STEP RULES/AUTOMATA | 3630-3856 | apply_step_rule, cellular automata |
| PERCEPTION QUERIES | 3857-3980 | mostcolor, leastcolor, numcolors, objects, palette |
| NEW PERCEPTION (2026-01) | 3981-4475 | Advanced object/color queries |
| CONCATENATION | 4476-4637 | hconcat, vconcat, interleave |
| HIGHER-ORDER FUNCTIONS | 4638-4726 | compose, sequence, apply, mapply |
| CONTAINER OPERATIONS | 4727-4899 | chain, fork, colorfilter, sizefilter |
| UNIFIED PRIMITIVES | 4900-5019 | Scale-agnostic parameterized primitives |
| OBJECT EXTRACTION | 5020-5118 | extract_largest_object, extract_by_size |
| ARITHMETIC UTILITIES | 5119-5521 | add, subtract, multiply, divide |
| TASK-SPECIFIC COMPOSITES | 5522-5836 | Manual encoding composites |
| ALL_PRIMITIVES Registry | 6357-6410 | Master export list |
| COMBINATOR FAMILY | 6413-6512 | foreach, compose, sequence |
| NO-RPN PRIMITIVES | 6513-6540 | duplicate, select_index, identity |

#### `src/transformation/primitive_executor.py` (2,508 lines)

**Stack-based execution engine**

| Section | Lines | Purpose |
|---------|-------|---------|
| Initialization & Setup | 75-187 | `__init__`, `_load_generated_primitives` |
| Macro & Serialization | 188-220 | `register_macro`, `_serialize_arg` |
| Validation & Execution | 221-578 | `validate_args`, `simple_execute` |
| Core Execution Engines | 569-1346 | `execute_program`, `execute_tier_decomposition` |
| Selector/Role Methods | 781-1050 | `_apply_selectors`, `_assign_roles`, `_build_args_from_modifiers` |
| Combinator Application | 1051-1113 | `_apply_with_combinators`, `_apply_foreach`, `_apply_mapply` |
| Force System | 1114-1346 | `_apply_forces` (gravity, attraction, repulsion, spread, follow, collect) |
| Public Execute Methods | 1347-1641 | `execute`, `execute_with_id`, `_standard_execute` |
| Primitive Dispatch | 1642-2327 | `_execute_primitive` (~700 lines) |
| Stack Utilities | 2328-2362 | `_get_last_grid`, `_get_last_n_grids` |
| Conversion & Utilities | 2362-2466 | `_convert_to_grid` |
| Grid Operations | 2467-2491 | `_tile` |
| Example-Based Execution | 2493-2508 | `execute_with_examples` |

**Execution Flow**:
```
execute() → Task routing → Type detection →
├─ _standard_execute() [RPN stack-based]
└─ execute_tier_decomposition() [tier-based]
   ├─ _apply_selectors()
   ├─ _assign_roles()
   ├─ _apply_with_combinators()
   └─ _apply_forces()
```

### 2.2 Synthesis Layer

#### `src/synthesis/naive_synthesizer.py` (11,664 lines)

**Main synthesis engine with RED ALERT patterns**

| Section | Lines | Purpose |
|---------|-------|---------|
| IMPORTS & TYPES | 76-248 | Data structures, SynthesisContext |
| SCORING WEIGHTS | 293-380 | ConsensusTracker, partition weights |
| RED_ALERT_PRIMITIVE_MAP | 445-485 | 23 pattern→primitive mappings |
| PHYSICS & SCORING | 1387-2476 | compute_physics_adjustment, primitive scoring |
| RED ALERT DETECTION | 2478-2747 | `_get_cross_pair_red_alerts` |
| PATTERN DETECTION | 2746-3540 | 13 pattern detectors |
| HEURISTIC BOOSTING | 2239 | `_get_heuristic_boosts` |
| SIMPLE SYNTHESIS | 5095-5280 | `synthesize()` single-pair |
| SEARCH WITH NARROWING | 5497-5944 | `_search_with_narrowing` recursive |
| NETWORK UPDATES | 5945-6274 | `_update_networks_with_detections` |
| VARIANCE & TOPOLOGY | 6275-6593 | topology preservation analysis |
| DELTA FACTORIZATION | 6495-6826 | `factorize_delta` |
| FOREACH PATTERN | 6594-6826 | `detect_foreach_pattern` |
| **MAIN SYNTHESIS** | 6826-10493 | `synthesize_for_task()` - PRIMARY ENTRY |
| VALIDATION | 10493-10820 | `_validate_on_pairs` |
| OBJECT-LEVEL DECOMP | 10820-11020 | `_search_with_objects` |
| ADVANCED SEARCH | 11021-11664 | `_build_synthesis_context`, caching |

**RED ALERT Patterns (23 total)**:
- **Relational**: match_by_shape, copy_to_target, stamp_template, align_objects, center_object, nearest_neighbor, connect_nearest, transfer_property, pair_by_color
- **Path/Connectivity**: draw_line, trace_path, bridge_gap, shortest_path
- **Masking**: apply_mask, extract_by_mask, dilate_mask, erode_mask
- **Completion**: complete_rectangle, inpaint_from_context, complete_frame
- **Layer**: invert_layer_colors, get_layer_index, count_layers
- **Symmetry**: complete_horizontal/vertical/rotational_symmetry, symmetric_fill, mirror_complete

#### `src/synthesis/tier_synthesizer.py` (4,681 lines)

**Tier-based decomposition synthesis**

| Section | Lines | Purpose |
|---------|-------|---------|
| Data Classes | 185-261 | LearnedPriors, TierSolution |
| Initialization | 280-546 | 25+ network components setup |
| Prior Retrieval | 738-1180 | `_retrieve_learned_priors`, hub-spoke retrieval |
| Extraction & Validation | 1011-1107 | object extraction, validation |
| Learning Integration | 1172-1556 | lexicon retargeting, combinator scaffold |
| Success/Error Handling | 1617-2139 | `_on_solve_success`, error classification |
| Execution Methods | 2139-2334 | `execute_with_category`, condition evaluation |
| **MAIN SYNTHESIS** | 2383-2761 | `synthesize_with_tiers()` - PRIMARY |
| Chain Synthesis | 3068-3670 | multi-primitive chaining |
| Bank & OTP Handling | 3690-4049 | OTP elimination, scale context |
| Repair & Adjustment | 4348-4550 | tier-based repair |
| Story & Tier Search | 4239-4596 | story-based routing, fallback search |

#### `src/synthesis/holographic_search.py` (3,340 lines)

**OTP-guided gradient descent search**

| Section | Lines | Purpose |
|---------|-------|---------|
| Data Classes | 75-115 | HolographicStep, HolographicSearchResult, RedAlertResult |
| CompositeScorer | 115-276 | Multi-signal scoring engine |
| Initialization | 301-389 | HDC routing infrastructure |
| Story & Sequence Boosts | 395-531 | `_compute_story_boosts`, `_compute_sequence_boosts` |
| **MAIN SEARCH** | 560-1291 | `search()` - PRIMARY |
| Bidirectional Search | 1292-1466 | Forward-backward search |
| Delta & Family Mgmt | 1467-1745 | `_compute_unified_delta`, family routing |
| Primitive Selection | 1947-2327 | OTP matching, candidate scoring |
| Hub-Spoke & Repair | 2690-2938 | Hub-spoke adaptation, partial repair |
| Validation | 2495-3003 | Program validation, accuracy |
| EliminationFirstSearch | 3097-3332 | Fast fallback search |

#### `src/synthesis/holographic_sequence_resolver.py` (~800 lines)

**Extract structural consensus from multiple retrieved solutions**

| Section | Lines | Purpose |
|---------|-------|---------|
| SlotConsensus | 45-78 | Per-position primitive distribution with entropy |
| ResolverResult | 81-125 | Result with hard_positions, soft_positions, estimated_length |
| HolographicSequenceResolver | 128-780 | Main resolver class |
| Position-Bound Encoding | 185-240 | `_encode_position_bound()` - order-sensitive encoding |
| Bag Encoding | 242-280 | `_encode_bag()` - order-insensitive primitive presence |
| Bank Fingerprinting | 282-330 | `_compute_bank_fingerprint()` - 8-bank activation pattern |
| Multi-Signal Retrieval | 332-420 | `_retrieve_similar()` - combined seq/bag/bank similarity |
| Weighted Alignment | 422-520 | `_align_solutions()` - Needleman-Wunsch style |
| Slot-Wise Consensus | 522-620 | `_compute_consensus()` - entropy-based hard/soft thresholds |
| Constraint Conversion | 622-720 | `_to_constraint_ledger()` - convert to ledger format |
| resolve() | 722-780 | **MAIN ENTRY** - orchestrates full resolution |

**Key Methods**:
- `resolve(delta, top_k=50) -> ResolverResult` — Main resolution with consensus extraction
- `_retrieve_similar(delta, k) -> List[Solution]` — Multi-signal lexicon retrieval
- `_align_solutions(solutions) -> AlignedMatrix` — Variable-length alignment
- `_compute_consensus(aligned) -> List[SlotConsensus]` — Entropy-based constraint extraction

**Consensus Thresholds**:
- Entropy < 0.5: HARD constraint (primitive fixed)
- Entropy >= 0.5: SOFT constraint (candidate set)
- Entropy > 2.0: UNCONSTRAINED (all primitives allowed)

**Supporting Files**:

| File | Purpose |
|------|---------|
| `src/encoding/position_binding.py` | `bind(primitive_vec, position_vec)` for order-sensitive encoding |
| `src/synthesis/sequence_alignment.py` | Needleman-Wunsch weighted alignment across variable-length solutions |
| `src/synthesis/consensus_extractor.py` | Entropy calculation, hard/soft threshold logic |

### 2.3 Constraint Enforcement Layer (NEW)

#### `src/constraints/constraint_ledger.py` (~1,200 lines)

**Central constraint state for pipeline enforcement**

| Section | Lines | Purpose |
|---------|-------|---------|
| Enums | 36-51 | Scale (PIXEL/LOCAL/REGIONAL/GLOBAL), Lens (COLOR/SHAPE/TOPOLOGY/GESTALT/RELATIONAL) |
| Primitive Categories | 54-73 | MOVEMENT_PRIMITIVES, COLOR_PRIMITIVES, SCALING_PRIMITIVES, EXTRACTION_PRIMITIVES |
| ConstraintLedger | 75-150 | Main dataclass with prohibited_banks, locked_args, focus_bbox |
| Enforcement Methods | 151-300 | `allows_primitive()`, `allows_bank()`, `get_allowed_primitives()` |
| Locked Arguments | 301-450 | `lock_argument()`, `get_locked_arg()`, `has_locked_motion()` |
| Intersection Logic | 451-600 | `intersect_constraints()`, per-pair constraint merging |
| Builder Methods | 601-800 | `from_delta_encoding()`, `from_detection_context()` |
| Validation | 801-1000 | `validate_program()`, `check_violations()` |

**Key Methods**:
- `allows_primitive(name: str) -> bool` — Check if primitive passes all constraints
- `get_allowed_primitives(all_primitives: List[str]) -> List[str]` — Filter candidates
- `lock_argument(key: str, value: Any, source: str)` — Lock inferred argument

#### `src/constraints/tier1_inference.py` (~400 lines)

**Pre-synthesis argument inference**

| Section | Lines | Purpose |
|---------|-------|---------|
| Tier1InferenceResult | 24-60 | Dataclass for inference results |
| Motion Detection | 75-150 | `detect_motion_vector()` |
| Color Detection | 151-225 | `detect_color_mapping()` |
| Scale Detection | 226-300 | `detect_scale_factor()` |
| Symmetry Detection | 301-350 | `detect_symmetry()` |
| Focus Detection | 351-400 | `detect_focus_bbox()`, `is_shrinking_task()` |

### 2.4 Synthesis Layer — New Components

#### `src/synthesis/backwards_stacker.py` (~500 lines)

**Extraction-first synthesis for shrinking tasks**

| Section | Lines | Purpose |
|---------|-------|---------|
| ExtractionCandidate | 34-42 | Candidate extraction points |
| BackwardsResult | 45-54 | Result dataclass |
| BackwardsStacker | 56-150 | Main class with `solve()` method |
| Subgrid Search | 151-300 | `_find_output_in_input()`, `_find_with_color_transform()` |
| Residual Synthesis | 301-400 | `_synthesize_residual()` |
| Validation | 401-500 | `_validate_extraction()` |

**Trigger conditions**: Scale route = REGIONAL, output smaller than input

#### `src/synthesis/object_dispatcher.py` (~550 lines)

**Per-object synthesis for multi-object tasks**

| Section | Lines | Purpose |
|---------|-------|---------|
| DetectedObject | 33-42 | Object detection result |
| ObjectCorrespondence | 45-53 | Input→output object mapping |
| ObjectDispatchResult | 55-64 | Dispatch result |
| ObjectDispatcher | 66-200 | Main class with object detection |
| Correspondence Finding | 201-350 | `_find_correspondences()`, matching algorithm |
| Per-Object Synthesis | 351-450 | `_synthesize_per_object()` |
| Foreach Wrapping | 451-550 | `_wrap_with_foreach()` |

**Trigger conditions**: Multiple objects detected, 1:1 correspondence preserved

#### `src/synthesis/dag_cache.py` (~250 lines)

**Memoization cache for primitive execution**

| Section | Lines | Purpose |
|---------|-------|---------|
| CacheEntry | 35-40 | Cache entry with hit count |
| DAGCache | 43-150 | LRU cache implementation |
| Hash Functions | 151-200 | `_grid_hash()`, `_args_hash()` |
| Statistics | 201-250 | Hit/miss tracking, eviction stats |

**Key design**: Uses tuple-of-tuples grid hashes, NOT HDC signatures

#### `src/synthesis/augmented_retrieval.py` (~450 lines)

**D4 symmetry-augmented lexicon queries**

| Section | Lines | Purpose |
|---------|-------|---------|
| D4Transform | 34-42 | Transform definition with inverse |
| D4_TRANSFORMS | 44-120 | All 8 D4 group elements |
| AugmentedRetrieval | 122-250 | Main class with `retrieve()` |
| Program Transformation | 251-350 | `_transform_program()`, primitive adjustments |
| Result Aggregation | 351-450 | Aggregate by program, take max score |

**D4 Group**: identity, rot90, rot180, rot270, hmirror, vmirror, dmirror, cmirror

#### `src/synthesis/transductive_fallback.py` (~400 lines)

**Last-resort non-crystallizable output generation**

| Section | Lines | Purpose |
|---------|-------|---------|
| TransductiveResult | 43-52 | Result dataclass (crystallizable=False) |
| TransductiveFallback | 55-150 | Main class |
| Pattern Matching | 151-250 | Direct pattern matching strategy |
| Color Voting | 251-320 | Pixel-wise color selection |
| Template Overlay | 321-400 | Template-based generation |

**CRITICAL**: Only activates when accuracy < 50%, results NEVER enter lexicon

### 2.5 Phase 5: Iterative Architecture Components (NEW)

#### `src/encoding/program_signature.py` (~461 lines)

**Encode programs as HDC vectors for fragment retrieval**

| Section | Lines | Purpose |
|---------|-------|---------|
| FragmentType Enum | 38-43 | PREFIX/SUFFIX/CHUNK/COMPLETE |
| ProgramSignature | 46-80 | Dataclass with vector, active_banks, dominant_bank |
| ProgramSignatureEncoder | 83-436 | Main encoder class |
| Presence Encoding | 169-184 | Bundle of primitive vectors (WHAT primitives) |
| Sequential Encoding | 186-203 | Position-permuted encoding (WHERE in sequence) |
| Transition Encoding | 205-227 | Bound adjacent pairs (transformation FLOW) |
| Bank Pattern Encoding | 229-270 | Which transformation families are active |
| encode() | 272-318 | Main program encoding method |
| encode_fragment() | 320-383 | Fragment encoding with type annotation |

**Signature Weights**: presence (0.30), sequential (0.25), transitions (0.25), bank (0.20)

#### `src/learning/fragment_extractor.py` (~437 lines)

**Decompose solutions into reusable fragments**

| Section | Lines | Purpose |
|---------|-------|---------|
| Fragment Dataclass | 34-110 | Fragment with ID, type, primitives, signature |
| FragmentExtractor | 113-416 | Main extractor class |
| extract_prefixes() | 175-208 | Extract first 1/2/3 primitives |
| extract_suffixes() | 210-244 | Extract last 1/2/3 primitives |
| extract_chunks() | 246-284 | Extract chunks of length 2/3/4 |
| extract_complete() | 286-324 | Store full program as fragment |
| extract_all() | 326-358 | Generate all fragments from program |

**Extraction Parameters**: PREFIX_LENGTHS=[1,2,3], SUFFIX_LENGTHS=[1,2,3], CHUNK_LENGTHS=[2,3,4]

#### `src/lexicon/fragment_library.py` (~520 lines)

**Store and retrieve fragments by HDC signature**

| Section | Lines | Purpose |
|---------|-------|---------|
| FragmentMatch | 44-56 | Query result with similarity/bank_overlap |
| FragmentLibrary | 59-491 | Main library class |
| add() | 126-151 | Add fragment with index updates |
| add_from_program() | 153-171 | Extract and add all fragments from program |
| query() | 235-301 | Query by signature similarity |
| query_for_composition() | 303-339 | Find prefix-suffix pairs that compose |
| query_by_bank_pattern() | 341-376 | Query by bank activation pattern |
| save()/load() | 390-458 | Persistence with atomic write |

**Index Structure**: by_id, by_bank, by_type, by_task, by_bank_signature

#### `src/encoding/delta_decomposer.py` (~410 lines)

**Decompose task deltas by OTP bank partition**

| Section | Lines | Purpose |
|---------|-------|---------|
| DecompositionStrategy | 33-38 | BANK_BASED/STORY_GUIDED/SEQUENTIAL/SPATIAL |
| SubDelta | 42-63 | Component of decomposed delta |
| DeltaDecomposition | 66-103 | Full decomposition result |
| DeltaDecomposer | 106-388 | Main decomposer class |
| _bank_decomposition() | 168-200 | Decompose by OTP bank (default strategy) |
| _story_decomposition() | 202-286 | Decompose using story template phases |
| decompose() | 326-372 | Main decomposition method |

**Bank Weights**: ROTATION (1.0), SCALING (1.0), CREATION (0.9), STRUCTURE (0.9), MOVEMENT (0.8), COLOR (0.7), CONDITIONAL (0.6), COMPOSITION (0.5)

#### `src/synthesis/compositional_retriever.py` (~535 lines)

**Find fragment compositions matching task delta**

| Section | Lines | Purpose |
|---------|-------|---------|
| CompositionCandidate | 48-89 | Candidate with fragments, similarity, bank_coverage |
| CompositionalRetriever | 92-514 | Main retriever class |
| _try_single_fragment_match() | 184-233 | Fast path: single fragment retrieval |
| _generate_compositions() | 344-420 | Generate candidate compositions |
| retrieve() | 422-484 | Main retrieval method |
| retrieve_single_best() | 486-505 | Convenience method returning best program |

**Configuration**: MAX_COMPOSITION_LENGTH=10, MAX_FRAGMENTS_PER_BANK=5, MIN_SIMILARITY_THRESHOLD=0.1

#### `src/synthesis/fragment_adapter.py` (~383 lines)

**Adapt retrieved fragments to task contexts**

| Section | Lines | Purpose |
|---------|-------|---------|
| AdaptedProgram | 25-37 | Adapted fragment with args and confidence |
| FragmentAdapter | 39-362 | Main adapter class |
| _get_locked_args() | 90-114 | Get locked args from constraint ledger |
| _generate_arg_variations() | 131-179 | Generate argument variations |
| _generate_substitutions() | 181-214 | Generate primitive substitutions |
| adapt() | 216-328 | Generate adapted variations of fragment |
| adapt_composition() | 330-357 | Adapt multi-fragment composition |

**Adaptation Strategies**: Ledger-guided (0.9 confidence), arg_variation (0.7), substitution (0.5), base (0.6)

#### `src/learning/super_primitive_censor.py` (~403 lines)

**Program-level negative learning for compositions**

| Section | Lines | Purpose |
|---------|-------|---------|
| CensorRecord | 38-69 | Record of censored pattern |
| SuperPrimitiveCensorNetwork | 72-375 | Main censor network |
| record_failure() | 141-189 | Record composition failure |
| get_suppression() | 191-211 | Get suppression strength |
| filter_compositions() | 222-255 | Filter suppressed compositions |
| decay_epoch() | 257-290 | Apply suppression decay |
| save()/load() | 297-363 | Persistence |

**Configuration**: INITIAL_SUPPRESSION=0.5, SUPPRESSION_INCREMENT=0.2, MAX_SUPPRESSION=0.95, DECAY_RATE=0.1

#### `src/metrics/convergence_tracker.py` (~471 lines)

**Track progress toward fragment-based solving maturity**

| Section | Lines | Purpose |
|---------|-------|---------|
| EpochMetrics | 37-134 | Metrics for single epoch |
| ConvergencePhase | 137-141 | EARLY (<30%), MIDDLE (30-60%), MATURE (>60%) |
| ConvergenceTracker | 144-443 | Main tracker class |
| record_*() methods | 190-224 | Record events during solving |
| finalize_epoch() | 226-270 | Create epoch metrics record |
| get_current_phase() | 272-290 | Estimate convergence phase |
| get_trend() | 292-338 | Analyze metric trends |
| get_summary() | 340-396 | Comprehensive convergence summary |

**Convergence Metrics**: retrieval_solve_rate, primitive_fallback_rate, avg_composition_depth, library_size

### 2.7 Solver Layer

#### `src/solver/canonical_pipeline.py` (~1,900 lines)

**9-stage canonical pipeline**

| Stage | Lines | Purpose |
|-------|-------|---------|
| Holographic Context | 68-219 | `compute_holographic_context`, PrimitiveContext |
| Stage Definitions | 221-273 | DETECT→OTP_FILTER→LEXICON→TIER→HOLO→REPAIR→VERIFY→LEARN→PERSIST |
| Result Dataclasses | 275-349 | StageResult, StageTrace |
| OTP Gate | 351-436 | `otp_gate`, `batch_otp_filter` |
| **DETECT** | 642-824 | Delta encoding, holographic context, ConstraintLedger init |
| **OTP_FILTER** | 826-915 | EliminationTracker, zeroed banks, constraint updates |
| **LEXICON** | 971-1099 | Template lookup, hub-spoke query |
| **TIER** | 1101-1246 | Tier synthesis, extraction fallback |
| **HOLO** | 1248-1414 | Holographic gradient descent |
| **REPAIR** | 1416-1525 | Near-miss repair orchestration |
| **VERIFY** | 1527-1681 | Cross-pair validation |
| **LEARN** | 1683-1778 | Discovery handler, network updates |
| **PERSIST** | 1780-1853 | Disk persistence |

### 2.8 Learning Layer

#### `src/learning/near_miss_analyzer.py` (~3,700 lines)

**Failure analysis and repair**

| Section | Lines | Purpose |
|---------|-------|---------|
| Bank Mappings | 62-114 | BANK_NAMES, BANK_TO_PRIMITIVE_FAMILIES |
| Dataclasses | 116-300 | BankSimilarityResult, PixelError, NearMissResult, PartialRepair |

**Bank→Primitive Family Mapping**:
- Bank 0 (MOVEMENT): gravity, slide, translate, attract
- Bank 1 (ROTATION): rotate, flip, mirror
- Bank 2 (SCALING): scale, crop, extract, partition
- Bank 3 (CREATION): fill, draw, flood_fill
- Bank 4 (COLOR): recolor, replace_color
- Bank 5 (STRUCTURE): connect, segment, boundary
- Bank 6 (CONDITIONAL): pattern matching, conditional
- Bank 7 (COMPOSITION): tile, concat, merge

#### `src/learning/censor_network.py` (~750 lines)

**Negative learning - what NOT to try**

- O(1) lookup for suppression weights
- Context-primitive pair storage
- Decay mechanism with hard floor

#### `src/learning/story_network.py` (~750 lines)

**Narrative templates for solution guidance**

Built-in stories:
- Containment Fill
- Symmetry Completion
- Gravity Drop
- Color Mapping
- Pattern Tiling

### 2.9 Encoding Layer

#### `src/encoding/delta_encoder.py` (~1,800 lines)

**HDC delta computation**

| Section | Lines | Purpose |
|---------|-------|---------|
| Hash Functions | 101-112 | `_hash_grid`, `_hash_pairs` for caching |
| DeltaEncoding Dataclass | 64-98 | scale_deltas, lens_deltas, unified_delta |
| Caching | 128-165 | LRU cache (500 entries) |
| `encode_grid()` | 167-206 | Single grid → HDC vector |
| `encode_transformation()` | 208-450 | Input/output → delta vectors |

**Core Insight**: `delta = Encode(Output) - Encode(Input)` enables vector analogy: `Target_Out ≈ Target_In + delta`

### 2.10 Teaching Layer

#### `scripts/progressive_teacher.py` (~1,300 lines)

**Teaching loop orchestration**

| Section | Lines | Purpose |
|---------|-------|---------|
| Constants | 80-119 | 4 PHASES with targets and timeouts |
| Initialization | 121-171 | RE-ARC loading, state management |
| State Management | 173-234 | `_load_state`, `_save_state` |
| System State Capture | 321-404 | `_capture_system_state` |
| Task Selection | 476-527 | `get_unsolved_tasks` (group orchestration) |
| Phase Advancement | 447-582 | `should_advance_phase`, coverage/stagnation rules |
| **EPOCH EXECUTION** | 933-1071 | `run_epoch()` - PRIMARY |
| Verification | 584-817 | `run_verify` |
| Discovery | 819-897 | `run_discovery` subprocess |
| Dreaming | 899-931 | `_run_dreaming_phase` (every 10 epochs) |
| Dashboard | 1073-1145 | `render_dashboard` |

**Teaching Architecture**:
```
Phase 1 (RE-ARC Bootstrap): Epochs 0-2, Chunks 1-3
Epochs 3+: Group-based selection
  Group 0: Chunks 1-5
  Group 1: Chunks 6-10
  Group 2: Chunks 11-15
  Group 3: Chunks 16-20
Advancement: Coverage (2.5x) + Stagnation (3 zero epochs)
```

---

## 3. Data Files and Formats

### 3.1 Primary State Files

| File | Purpose |
|------|---------|
| `data/task_lexicon.json` | Solved task signatures and programs |
| `data/censor_network.json` | Negative learning rules |
| `data/progressive_state.json` | Teaching phase/epoch state |
| `data/epoch_state.json` | Current epoch number |
| `data/near_miss_store.json` | Near-miss (>75%) records |
| `data/fragment_library.json` | Phase 5: Fragment storage |
| `data/super_primitive_censors.json` | Phase 5: Composition failures |
| `data/convergence_metrics.json` | Phase 5: Epoch-by-epoch metrics |

### 3.2 Learning Network Files

| File | Purpose |
|------|---------|
| `data/sequence_network.json` | Primitive transition weights |
| `data/klines.json` | K-line clusters |
| `data/story_network.json` | Story template weights |
| `data/learning/complexity_model.json` | Task complexity estimates |
| `data/learning/temporal_network.json` | Temporal patterns |

### 3.3 Data File Formats

**Task Lexicon** (`data/task_lexicon.json`):
```json
{
  "task_id_abc123": {
    "signature": [0.1, -0.3, 0.0, ...],
    "decomposition": [
      ["primitive1", {"arg": "value"}],
      ["primitive2", {}]
    ],
    "accuracy": 1.0,
    "solve_time_ms": 145,
    "epoch_solved": 3
  }
}
```

**Censor Network** (`data/censor_network.json`):
```json
{
  "censors": {
    "(context_hash, primitive_name)": {
      "strength": 0.75,
      "evidence_count": 5,
      "last_updated": "2026-01-20"
    }
  }
}
```

**Progressive State** (`data/progressive_state.json`):
```json
{
  "phase": 2,
  "epoch": 15,
  "tasks_solved": 127,
  "tasks_attempted": 400,
  "last_run": "2026-01-20T10:30:00"
}
```

---

## 4. Scripts Directory

| Script | Purpose |
|--------|---------|
| `progressive_teacher.py` | Main teaching loop with phases |
| `debug_single_task.py` | Debug a specific task |
| `run_depth_eval.py` | Run evaluation suite |
| `test_rearc_baseline.py` | Test RE-ARC baseline integration |
| `generate_basis.py` | Generate HDC basis vectors |

---

## 5. Key Files Quick Reference

### Most Important Files (Start Here)

1. **`src/transformation/primitives.py`** - All primitive operations
2. **`src/synthesis/naive_synthesizer.py`** - Main synthesis logic
3. **`src/solver/canonical_pipeline.py`** - 9-stage pipeline
4. **`src/encoding/delta_encoder.py`** - How transformations are encoded
5. **`src/learning/censor_network.py`** - How failures are learned
6. **`src/orchestration/discovery.py`** - How solutions are crystallized

### Entry Points

- **Teaching**: `./teach` → `scripts/progressive_teacher.py`
- **Single task**: `run_discovery.py`
- **Evaluation**: `scripts/run_depth_eval.py`
- **CLI**: `cli.py`

### By Component

| Component | Primary File | Supporting Files |
|-----------|--------------|------------------|
| Primitives | `primitives.py` | `primitive_executor.py` |
| Synthesis | `naive_synthesizer.py` | `tier_synthesizer.py`, `holographic_search.py` |
| Pipeline | `canonical_pipeline.py` | `pipeline.py` |
| Encoding | `delta_encoder.py` | `ground_symbols.py`, `gestalt.py` |
| Learning | `censor_network.py` | `story_network.py`, `agencies.py` |
| Lexicon | `task_lexicon.py` | `hub_spoke_lexicon.py` |

---

*Document 2a of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Holographic Sequence Resolver added; Phase 5 (Iterative Architecture) documented*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver codebase navigation
- [[Geometric Semantic Encoding]] -- Encoding and lexicon file structure
