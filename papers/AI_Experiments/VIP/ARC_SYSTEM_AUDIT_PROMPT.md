---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Negative Learning, Society of Mind]
---

# ARC Architecture System Audit Prompt v2.1

## For LLM Coding Agent

---

## Context: What You Are Auditing

You are auditing a codebase that implements a **Self-Bootstrapping Constraint Navigation** architecture for abstract visual reasoning (ARC puzzles). This is not a standard neural network or LLM wrapper—it is a symbolic-subsymbolic hybrid system based on:

1. **Hyperdimensional Computing (HDC)** for semantic representation
2. **Hierarchical decomposition** into primitives executed on an RPN stack machine
3. **Multi-scale processing** (pixel → motif → figure → grid)
4. **Tiered learning networks** organized by response speed (Reactive → Sequential → Structural → Orchestration)
5. **Negative learning** through the Censor Network (learning what NOT to do)
6. **Narrative intelligence** through the Story Network (pattern → story mapping)
7. **Physics-aware validation** (object cohesion, persistence, contact mechanics)
8. **Agency architecture** with hierarchical deliberation
9. **Comprehensive audit/logging/reporting** at every pipeline stage

The system claims to implement recursive self-improvement in a bounded domain. Your audit must verify:
- **Structural Integrity**: Does the code do what it claims?
- **Conceptual Alignment**: Does the implementation match the theoretical architecture?
- **Codebase Hygiene**: Is the code clean, organized, and free of deprecated artifacts?
- **Audit Completeness**: Are all key events logged and reportable?

---

## Part 0: Codebase Hygiene and Organization

### 0.1 File Organization Audit

**Objective**: Ensure the codebase has clean, rational organization with no deprecated artifacts.

**Expected directory structure**:
```
/Users/rohanvinaik/ARC/
├── src/
│   ├── basis.py                    # HDC basis generation
│   ├── vectors.py                  # HDC vector operations
│   ├── encoding/                   # Encoding systems
│   │   ├── delta_encoder.py
│   │   ├── multi_scale.py
│   │   ├── lenses.py
│   │   └── scale_context.py
│   ├── transformation/             # Primitives and execution
│   │   ├── primitives.py
│   │   ├── primitive_executor.py
│   │   ├── perception_primitives.py  # NEW: Tier 0 perception
│   │   └── primitive_tiers.py        # NEW: Tier registry
│   ├── learning/                   # Learning networks
│   │   ├── fix_registry.py         # Tier A: Reactive
│   │   ├── censor_network.py       # Tier A: Reactive (NEW)
│   │   ├── scale_aware_sequence.py # Tier B: Sequential
│   │   ├── cross_scale_sequence.py # Tier B: Sequential (NEW)
│   │   ├── kline_store.py          # Tier C: Structural
│   │   ├── primitive_stats.py      # Tier C: Structural
│   │   ├── agencies.py             # Tier D: Orchestration (NEW)
│   │   ├── compass.py
│   │   ├── dreaming.py
│   │   └── network_tiers.py        # NEW: Tier base classes
│   ├── patterns/                   # Pattern networks
│   │   ├── sequence_network.py
│   │   ├── klines.py
│   │   ├── society_of_mind.py
│   │   ├── story_network.py        # NEW: Narrative intelligence
│   │   └── vector_analogy.py
│   ├── lexicon/                    # Lexicon management
│   │   ├── task_lexicon.py
│   │   ├── hub_spoke_lexicon.py
│   │   ├── spoke.py
│   │   └── fixes.py
│   ├── constraints/                # NEW: Constraint systems
│   │   └── physics.py
│   ├── inference/                  # Search and inference
│   │   └── brute_force.py
│   ├── integration/                # Execution integration
│   │   └── decomposition_executor.py
│   ├── orchestration/              # Pipeline orchestration
│   │   ├── v6_integration.py       # Main pipeline
│   │   └── discovery.py
│   ├── reporting/                  # Audit and reporting
│   │   ├── audit.py
│   │   └── generator.py
│   └── utils/                      # Utilities
│       ├── arc_loader.py
│       └── numba_ops.py
├── data/                           # Persistent data
│   ├── lexicon/
│   ├── primitive_stats.json
│   ├── censor_network.json
│   └── story_network.json
├── archive/                        # DEPRECATED code (see 0.2)
├── tests/
└── logs/
```

**What to check**:
```
□ All active code is in src/ with logical subdirectory organization
□ No duplicate files with similar names (e.g., network.py vs networks.py)
□ No orphaned files (imported by nothing, executed by nothing)
□ No files with development artifacts in names (_old, _backup, _v2, _test, _copy)
□ Import statements use consistent paths (no relative imports mixing with absolute)
□ __init__.py files exist where needed for package imports
□ No circular import dependencies
```

### 0.2 Deprecated Code Cleanup

**Objective**: Move deprecated/unused code to archive folder for clarity.

**Action required**:
```
1. Identify all files that are:
   - Not imported by any active code
   - Superseded by newer implementations
   - Marked with TODO/DEPRECATED comments
   - Test/experimental files not in tests/

2. Move identified files to: /Users/rohanvinaik/ARC/archive/
   - Preserve directory structure within archive
   - Add README.md in archive explaining what each file was

3. Create manifest: /Users/rohanvinaik/ARC/archive/MANIFEST.md
   - List each archived file
   - Explain why it was archived
   - Note which file supersedes it (if applicable)
```

**Candidates to check for archival**:
```
□ Old learning network implementations (pre-tiered architecture)
□ Experimental primitive implementations
□ Old pipeline versions (v4, v5 if v6 is active)
□ Test scripts that are now in tests/
□ Development notebooks not actively used
□ Redundant utility functions
```

### 0.3 Naming Convention Audit

**Objective**: Ensure consistent, clear naming throughout codebase.

**Expected conventions**:
```
Files:        snake_case.py
Classes:      PascalCase
Functions:    snake_case
Constants:    UPPER_SNAKE_CASE
Private:      _leading_underscore
Modules:      Descriptive, no abbreviations (primitive_executor.py not prim_exec.py)
```

**What to check**:
```
□ No files with generic names (utils.py should be more specific)
□ No single-letter variable names except loop indices
□ No Hungarian notation or type prefixes
□ Class names match file names (PrimitiveExecutor in primitive_executor.py)
□ Test files named test_<module>.py
```

---

## Part 1: Structural Integrity Audit

### 1.1 HDC Architecture Verification

**What to check**:

```
□ Vector dimensionality is consistent (expected: 8192-dimensional sparse ternary)
□ Ternary encoding is properly implemented (-1, 0, +1), not binary or continuous
□ Sparsity is controlled (~2% non-zero density)
□ Core operations implemented correctly:
  - bind(): Element-wise multiplication, associative, reversible
  - bundle(): Element-wise addition with normalization
  - weighted_bundle(): Discrimination-weighted bundling (NEW)
  - permute(): Sequence position encoding
  - cosine_similarity(): With Numba JIT acceleration
□ Quasi-orthogonality maintained (random vectors have near-zero similarity)
```

**Key files**:
```
src/vectors.py          - SparseVector class, all operations
src/basis.py            - PrimitiveBasis generation
src/utils/numba_ops.py  - JIT-accelerated similarity
```

**Verification method**:
```python
# Generate 100 random basis vectors
# Compute pairwise similarities
# Assert: mean similarity < 0.1, max similarity < 0.3
# Verify: (A * B) * B ≈ A (binding is recoverable)
# Verify: sim(A, A+B) > 0.5 (bundling preserves components)
# Verify: weighted_bundle respects discrimination scores
```

---

### 1.2 DSL/RPN Stack Machine Verification

**What to check**:

```
□ Primitives catalogued with consistent interface
□ Each primitive has: name, arity, scale, lens, HDC vector
□ Stack machine execution is deterministic
□ Single-primitive fast path (L=1) bypasses stack machine (PERFORMANCE)
□ Execution trace recorded for debugging
□ Intermediate states inspectable
□ Primitives compose correctly via stack operations
```

**Key files**:
```
src/transformation/primitive_executor.py  - Stack machine, fast paths
src/transformation/primitives.py          - Primitive definitions
src/dsl/dsl.py                            - DSL functions (if separate)
```

**Verification method**:
```python
# For each primitive P:
#   - Execute P on test inputs
#   - Verify output type matches declared output type
#   - Verify trace contains all intermediate states
# For L=1 decompositions:
#   - Verify fast path is taken (check trace for "[FAST]" marker)
# For composite decompositions:
#   - Verify execution order matches RPN semantics
```

---

### 1.3 Scale×Lens Partitioning Verification

**What to check**:

```
□ 4×4 matrix implemented (4 scales × 4 lenses = 16 partitions)
□ Each primitive assigned to primary partition
□ Discrimination scores computed per-partition
□ Routing uses discrimination to select primary partition
□ Fuzzy routing weights adjacent partitions (NEW)
□ Search order respects partition adjacency
```

**Key files**:
```
src/encoding/scale_context.py     - Scale, Lens enums, ScaleContext
src/lexicon/task_lexicon.py       - FuzzyPartitionRouter (NEW)
src/orchestration/v6_integration.py - SemanticRouter usage
```

**Partition definitions**:

| Scale | Description | Expected primitives |
|-------|-------------|---------------------|
| PIXEL | 1×1 operations | replace, switch, draw |
| LOCAL | 3×3 neighborhood | fill, neighbors, connect, border |
| REGIONAL | Connected components | paint, recolor, hull, box, objects, partition |
| GLOBAL | Entire grid | palette, upscale, crop, rotate, mirror, compose |

---

### 1.4 Tiered Learning Networks Verification

**This is the NEW architecture. Verify all four tiers.**

#### Tier A: Reactive Networks (O(1) response)

```
□ Fix Registry (Antibodies)
  - Maps error_signature → fix_operation
  - O(1) lookup implemented
  - File: src/learning/fix_registry.py

□ Censor Network (Negative Learning) [NEW]
  - Maps (context, primitive) → suppression_weight
  - Three censor types: perceptual, sequential, outcome
  - Learns from FAILURES, decays on success
  - Generalization from specific to abstract
  - File: src/learning/censor_network.py
```

#### Tier B: Sequential Networks (Temporal patterns)

```
□ Scale-Aware Sequence Network
  - Maps (primitive_A, Scale, Lens) → P(primitive_B)
  - Hierarchical backoff: partition → scale → lens → universal
  - Bulk query methods for efficiency
  - File: src/patterns/scale_aware_sequence.py

□ Cross-Scale Sequence Network [NEW]
  - Maps (primitive, scale_A, lens_A) → P(scale_B, lens_B)
  - Learns Scale×Lens TRAVERSAL patterns
  - Primitive-conditioned transitions
  - File: src/learning/cross_scale_sequence.py
```

#### Tier C: Structural Networks (Cross-task memory)

```
□ K-Lines (Co-occurrence)
  - Maps primitive_set → co-occurrence_pattern
  - Context-aware retrieval with Scale×Lens boosting
  - Batch add methods for efficiency
  - File: src/learning/kline_store.py

□ Primitive Stats Registry
  - Maps (primitive, scale, lens) → (successes, failures)
  - Wilson score confidence computation
  - Death candidate identification
  - Compound primitive registration
  - File: src/learning/primitive_stats.py
```

#### Tier D: Orchestration Networks (Meta-coordination)

```
□ Society of Mind (Agency Architecture) [RESTRUCTURED]
  - Hierarchical agencies: Perceptual, Transformation, Repair, Meta
  - Intra-agency voting, inter-agency communication
  - Structured message passing
  - File: src/learning/agencies.py

□ Story Network (Narrative Intelligence) [NEW]
  - Maps perceptual_signature → story_template
  - Built-in stories: containment_fill, symmetry_completion, noise_removal, etc.
  - Anti-patterns feed into Censor Network
  - File: src/learning/story_network.py (or src/patterns/story_network.py)
```

**Verification method**:
```python
# For Censor Network:
#   - Simulate 5+ failures with same (context, primitive)
#   - Verify suppression weight increases
#   - Verify suppression is applied in query()
#   - Simulate success → verify decay

# For Story Network:
#   - Create PIR with containment
#   - Query stories → verify containment_fill matches
#   - Verify anti-patterns returned

# For Cross-Scale Sequence:
#   - Record successful decomposition with scale sequence
#   - Verify transitions learned
#   - Query predictions → verify learned transitions appear

# For Agency Architecture:
#   - Invoke SocietyOfMind.deliberate()
#   - Verify all agencies contribute votes
#   - Verify inter-agency messages sent
```

---

### 1.5 Physics Constraints Verification [NEW]

**What to check**:

```
□ PhysicsValidator class exists and is integrated into pipeline
□ Five constraint types implemented:
  - Object Cohesion: Connected pixels stay connected
  - Object Persistence: Objects don't appear/disappear arbitrarily
  - Contact Mechanics: Objects interact through adjacency
  - Containment Preservation: Nested regions persist
  - Occlusion Ordering: Depth ordering consistent
□ Constraints are SOFT (violation reduces score, doesn't block)
□ Violation costs are configurable
□ Physics score integrated into V6Result
```

**Key files**:
```
src/constraints/physics.py              - PhysicsValidator
src/orchestration/v6_integration.py     - Integration point
```

**Verification method**:
```python
# Create before/after grids that violate cohesion (split object)
# Verify: PhysicsValidator detects violation
# Verify: Violation severity is reasonable
# Verify: Violation doesn't completely block candidate

# Verify integration:
# Run solve() and check V6Result.physics_score exists
```

---

### 1.6 Perception Primitives Verification [NEW]

**What to check**:

```
□ Tier 0 perception primitives exist (read-only, don't transform)
□ PerceptualInterpretationRecord (PIR) dataclass defined
□ Perception primitives implemented:
  - detect_objects()
  - detect_containment()
  - detect_symmetry()
  - detect_noise()
  - detect_periodicity()
  - detect_correspondence()
□ build_pir() aggregates all perceptions
□ PIR is built at start of solve() and passed to networks
```

**Key files**:
```
src/transformation/perception_primitives.py  - Perception primitives
src/transformation/primitive_tiers.py        - Tier registry
```

---

### 1.7 Ten-Phase Discovery Pipeline Verification

**What to check**:

```
□ Phases ordered correctly (O(1) before O(N))
□ Early exit on success implemented
□ Gate conditions respected
□ Censor Network consulted before executing candidates (NEW)
□ Story Network provides narrative hints (NEW)
□ Agency deliberation used for candidate ranking (NEW)
□ Physics validation applied to results (NEW)
```

**Expected phase order with NEW integrations**:
```
Phase 0: Registry Lookup           O(1)      Always
         + Censor check (skip if heavily suppressed)
Phase 1: Vector Analogy            O(K)      Always
         + Story matching (narrative hints)
Phase 2: Color Mutations           O(C²)     Always
Phase 3: Sibling Swaps             O(S)      Always
Phase 4: Post-Processing           O(P)      Always
Phase 5: Speculative Spokes        O(L)      sim > 80%
Phase 6: Learned Color Repairs     O(R)      sim > 80%
Phase 7: Temporal Probing          O(T)      sim > 90%
Phase 8: Substitution              O(N×P)    Always
Phase 9: Append/Prepend            O(P)      Always
Phase 10: Scale Operations         O(S)      Always
         + Physics validation on all successful results
```

---

### 1.8 Hierarchical Lexicon Verification

**What to check**:

```
□ Four-level hierarchy: Archetype → Strategy → Hub → Spoke
□ Hub-and-Spoke structure with automatic promotion
□ Promotion criteria: ≥10 successes, ≥85% confidence, ≥3 hubs
□ Promoted spokes become compound primitives
□ Compass signal computed during descent
```

**Key files**:
```
src/lexicon/task_lexicon.py       - TransformationLexicon
src/lexicon/hub_spoke_lexicon.py  - HubAndSpokeLexicon, promotion
src/lexicon/spoke.py              - Spoke dataclass
```

---

### 1.9 Delta Encoding Verification

**What to check**:

```
□ Delta computed as: Encode(Output) - Encode(Input)
□ Per-scale delta computation (scale_deltas dict)
□ Per-lens delta computation (lens_deltas dict)
□ Discrimination scores select most informative partition
□ Encoding cache with LRU eviction (PERFORMANCE)
□ Abstract delta encoding for dimension-changing transforms
```

**Key files**:
```
src/encoding/delta_encoder.py     - DeltaEncoder, caching
src/encoding/multi_scale.py       - MultiScaleEncoder
src/encoding/lenses.py            - LensEncoder
```

---

## Part 2: Conceptual Alignment Audit

### 2.1 Multi-Scale Encoding Architecture

The system should implement **different transformation vocabularies for different scales**.

**Pixel Level ("Word" level)**:
```
□ HDC vectors encode single pixel "vibe"
□ Codebook influenced by neighbor patterns
□ Multiple broadcast radii give local/regional/global population vibes
```

**Local Environment Scale**:
```
□ Library of 2-10 pixel patterns encoded
□ Importance scales logarithmically with pattern size
□ High-confidence hit on larger pattern takes precedence
```

**Global Level (Gestalt)**:
```
□ Structural primitives focus on gestalt patterns
□ Low-resolution "vibes" over whole grid:
  - Four shapes in four quadrants
  - One large figure in center
  - Pixels hugging edges
  - Bisecting lines
  - Connected figure groups
```

---

### 2.2 Temporal Learning and Multi-Dimensional Decomposition

**Expected behavior**:

For a 5-step transformation (5 primitives in decomposition):
1. Color transition network probes single-pixel changes at each temporal step
2. Cross-scale sequence network tracks scale transitions per step
3. System finds local minimum of (pixel_changes × temporal_nodes × scale_transitions)
4. Successful combinations saved as lexicon variations

```
□ Temporal network exists and tracks multi-step transformations
□ Color transition network probes individual pixel changes per step
□ Cross-scale sequence network tracks scale traversal patterns
□ System explores decomposition space as: (pixel_change, temporal_slice, scale_context) tuples
□ Variations saved to extend base lexicon
```

---

### 2.3 Narrative Intelligence (Story Network)

**Expected behavior**:

```
□ Perceptual patterns trigger story templates
□ Stories provide transformation narrative (perceive → identify → transform → verify)
□ Stories include variations (different implementations of same pattern)
□ Stories include anti-patterns (feed to Censor Network)
□ Story selection uses HDC similarity + historical success rate
```

**Built-in stories to verify**:
```
- containment_fill: Detected containment → Fill interior
- symmetry_completion: Partial symmetry → Complete via mirror
- noise_removal: Detected noise → Remove and reveal structure
- pattern_propagation: Detected periodicity → Tile/extend
- object_transform: Multiple similar objects → Transform all
- boundary_trace: Object boundaries → Modify boundaries
```

---

### 2.4 Negative Learning (Censor Network)

**Expected behavior**:

```
□ System learns from FAILURES, not just successes
□ Perceptual censors: "If perception X, don't try primitive Y"
□ Sequential censors: "After primitive X, don't try primitive Y"
□ Outcome censors: "For archetype X, primitive Y never works"
□ Censors strengthen on failure, decay on success (self-correction)
□ Abstract censors generalize from specific to categorical
□ Suppression applied during candidate scoring (multiply by 1-suppression)
```

---

### 2.5 Agency Architecture (Society of Mind)

**Expected behavior**:

```
□ Flat voting replaced with hierarchical agencies
□ Four agencies: Perceptual, Transformation, Repair, Meta
□ Each agency contains specialized agents
□ Intra-agency voting produces agency decision
□ Inter-agency communication via structured messages
□ Meta agency coordinates Story, Censor, Compass
```

**Agency structure**:
```
META AGENCY (coordinates)
├── Story Agent (narrative selection)
├── Censor Agent (suppression application)
├── Compass Agent (trajectory interpretation)
└── Backtrack Agent (retreat decisions)

PERCEPTUAL AGENCY
├── Segmentation Agent
├── Containment Agent
├── Symmetry Agent
└── Noise Agent

TRANSFORMATION AGENCY
├── Geometric Sub-Agency (Mirror, Rotate, Translate)
├── Color Sub-Agency (Recolor, Swap, Fill)
├── Scaling Sub-Agency (Upscale, Downscale, Crop)
└── Compositional Sub-Agency (Tile, Overlay, Concatenate)

REPAIR AGENCY
├── Fix Registry Agent
├── Color Repair Agent
└── Spoke Generation Agent
```

---

### 2.6 Physics-Aware Search

**Expected behavior**:

```
□ Candidate decompositions validated against physics constraints
□ Violations reduce score but don't completely block
□ Physics score recorded in V6Result
□ Common violations logged for analysis:
  - Object split (cohesion violation)
  - Object appearance/disappearance (persistence violation)
  - Action at distance (contact violation)
  - Containment break (containment violation)
```

---

### 2.7 Constraint Field Navigation

**Expected behavior**:

```
□ Meta-analysis extracts constraints before search:
  - Grid size changes
  - Color count changes
  - Component count changes
  - Symmetry changes
□ Constraints propagate to prune search space
□ Censor Network provides additional pruning based on history
□ Story Network provides top-down constraint from narrative
```

---

## Part 3: Audit, Logging, and Reporting Integration

### 3.1 Audit System Verification

**What to check**:

```
□ AuditLogger singleton exists and is accessible
□ AuditEvent enum covers all key events:

PIPELINE PHASES:
  - PHASE_START, PHASE_SUCCESS, PHASE_FAILURE
  - TASK_START, TASK_END
  - EARLY_EXIT

ENCODING:
  - DELTA_ENCODING_GENERATED
  - SCALE_CONTEXT_COMPUTED

ROUTING:
  - SEMANTIC_ROUTING_DECISION
  - PARTITION_SELECTED
  - FUZZY_ROUTING_WEIGHTS

LEXICON:
  - LEXICON_LOOKUP
  - HUB_MATCH_FOUND
  - SPOKE_GENERATED
  - SPOKE_LEARNED

LEARNING NETWORKS:
  - SEQUENCE_NETWORK_UPDATE
  - KLINE_RETRIEVAL
  - KLINE_CREATED
  - PRIMITIVE_STATS_UPDATE
  - CENSOR_LEARNED (NEW)
  - STORY_MATCHED (NEW)
  - AGENCY_DELIBERATION (NEW)

PHYSICS (NEW):
  - PHYSICS_VALIDATION
  - PHYSICS_VIOLATION

ONTOLOGY:
  - PRIMITIVE_BIRTH
  - PRIMITIVE_DEATH
  - CRYSTALLIZATION

□ All events include: timestamp, event_type, description, metrics dict
□ Session statistics tracked (tasks solved, learning events, etc.)
```

**Key files**:
```
src/reporting/audit.py      - AuditLogger, AuditEvent enum
src/reporting/generator.py  - Report generation
```

### 3.2 Logging Integration Points

**Verify logging at these critical points in v6_integration.py**:

```
□ Task start: task_id, input shape, training pair count
□ Delta encoding: scale, lens, discrimination scores
□ Story matching: story name, confidence
□ Censor check: primitives suppressed and why
□ Agency deliberation: votes from each agency
□ Candidate execution: decomposition, success/failure, partial match %
□ Physics validation: score, violations
□ Task end: success, method, confidence, duration
□ Learning: which networks updated
```

### 3.3 Report Generation

**What to check**:

```
□ Markdown report generation works
□ Report includes:
  - Executive summary (tasks solved, success rate)
  - Phase success distribution
  - Scale×Lens partition usage matrix
  - Event type distribution
  - Detailed task traces
□ JSON summary available for programmatic access
□ Event icons for visual reports
```

**Verification method**:
```python
# Run solve on 5+ tasks
# Generate report
# Verify all sections populated
# Verify JSON summary matches markdown
```

---

## Part 4: Performance and Caching Verification

### 4.1 Caching Systems

**What to check**:

```
□ Solution Cache (V6Pipeline)
  - O(1) lookup for previously solved tasks
  - LRU eviction when max_size exceeded
  - get_cache_stats() returns hit/miss rates

□ Delta Encoding Cache (DeltaEncoder)
  - Grid-hash based cache keys
  - LRU eviction
  - get_cache_stats() available

□ Execution Result Cache (DecompositionExecutor)
  - (grid_hash, decomp_hash) → result
  - Caches both successes AND failures
  - get_cache_stats() available
```

### 4.2 Fast Paths

**What to check**:

```
□ Identity Transform Fast Path
  - If all training pairs have input == output
  - Skip full pipeline, return immediately

□ Single-Primitive Fast Path
  - If decomposition length == 1
  - Bypass stack machine, execute primitive directly

□ Bulk Query Methods
  - predict_next_bulk() in sequence network
  - Amortizes matrix selection overhead
```

---

## Part 5: Codebase Cleanup Actions

### 5.1 Identify Deprecated Code

**Run this analysis**:

```python
# For each .py file in src/:
#   1. Check if imported by any other file
#   2. Check for TODO/FIXME/DEPRECATED comments
#   3. Check for old version markers (_v2, _old, etc.)
#   4. Check modification date vs. main pipeline files

# Flag for review:
#   - Files not imported anywhere
#   - Files with DEPRECATED markers
#   - Files older than 30 days with no recent imports
```

### 5.2 Archive Procedure

**For each deprecated file**:

```
1. Verify it's truly unused (grep for imports)
2. Create archive/original/path/filename.py
3. Add entry to archive/MANIFEST.md:
   - Original location
   - Reason for archival
   - Superseding file (if any)
   - Date archived
4. Remove from src/
5. Run tests to verify nothing breaks
```

### 5.3 Import Cleanup

**What to check**:

```
□ No unused imports in any file
□ No wildcard imports (from x import *)
□ Imports ordered: stdlib, third-party, local
□ No circular import dependencies
□ All imports use consistent style (absolute preferred)
```

### 5.4 Dead Code Removal

**Check for**:

```
□ Functions defined but never called
□ Classes defined but never instantiated
□ Variables assigned but never read
□ Commented-out code blocks (should be removed or archived)
□ print() statements that should be logger calls
```

---

## Part 6: Output Format

### Per-Section Output

For each section, produce:

```markdown
## [Section Name]

### Status: PASS / PARTIAL / FAIL

### Findings:
- [Specific finding with code reference]

### Code Locations:
- `file_path:line_number` - Description

### Discrepancies:
- Expected: [What spec says]
- Actual: [What code does]

### Actions Taken:
- [If cleanup was performed, describe what was done]

### Recommendations:
- [Remaining improvements needed]
```

### Final Summary

```markdown
## Audit Summary

### Structural Integrity
- HDC Architecture: PASS/PARTIAL/FAIL
- DSL/RPN Stack Machine: PASS/PARTIAL/FAIL
- Scale×Lens Partitioning: PASS/PARTIAL/FAIL
- Tiered Learning Networks: PASS/PARTIAL/FAIL
- Physics Constraints: PASS/PARTIAL/FAIL
- Perception Primitives: PASS/PARTIAL/FAIL
- Ten-Phase Pipeline: PASS/PARTIAL/FAIL
- Hierarchical Lexicon: PASS/PARTIAL/FAIL
- Delta Encoding: PASS/PARTIAL/FAIL

### Conceptual Alignment
- Multi-Scale Encoding: PASS/PARTIAL/FAIL
- Temporal Learning: PASS/PARTIAL/FAIL
- Narrative Intelligence: PASS/PARTIAL/FAIL
- Negative Learning: PASS/PARTIAL/FAIL
- Agency Architecture: PASS/PARTIAL/FAIL
- Physics-Aware Search: PASS/PARTIAL/FAIL

### Audit Integration
- Event Coverage: PASS/PARTIAL/FAIL
- Logging Points: PASS/PARTIAL/FAIL
- Report Generation: PASS/PARTIAL/FAIL

### Performance
- Caching: PASS/PARTIAL/FAIL
- Fast Paths: PASS/PARTIAL/FAIL

### Codebase Hygiene
- File Organization: PASS/PARTIAL/FAIL
- Naming Conventions: PASS/PARTIAL/FAIL
- Import Structure: PASS/PARTIAL/FAIL
- Dead Code: PASS/PARTIAL/FAIL

### Files Archived
1. [path] - [reason]
2. ...

### Critical Issues (Must Fix)
1. ...

### Important Issues (Should Fix)
1. ...

### Minor Issues (Nice to Fix)
1. ...

### Overall Assessment
[Paragraph summarizing system health, alignment with theory, and readiness for production]
```

---

## Appendix A: Key Files Reference

### Core Architecture
```
src/vectors.py                    - HDC vector operations
src/basis.py                      - Basis generation
src/encoding/delta_encoder.py     - Delta encoding with cache
src/encoding/scale_context.py     - Scale, Lens, ScaleContext
```

### Transformation
```
src/transformation/primitives.py           - Primitive definitions
src/transformation/primitive_executor.py   - RPN stack machine
src/transformation/perception_primitives.py - Tier 0 perception (NEW)
```

### Learning Networks
```
src/learning/fix_registry.py        - Tier A: Antibodies
src/learning/censor_network.py      - Tier A: Negative learning (NEW)
src/patterns/scale_aware_sequence.py - Tier B: Sequence
src/learning/cross_scale_sequence.py - Tier B: Cross-scale (NEW)
src/learning/kline_store.py         - Tier C: K-Lines
src/learning/primitive_stats.py     - Tier C: Stats
src/learning/agencies.py            - Tier D: Society of Mind (NEW)
src/patterns/story_network.py       - Tier D: Narrative (NEW)
```

### Constraints
```
src/constraints/physics.py          - Physics validation (NEW)
```

### Orchestration
```
src/orchestration/v6_integration.py - Main pipeline
src/inference/brute_force.py        - Search phases
```

### Reporting
```
src/reporting/audit.py              - AuditLogger
src/reporting/generator.py          - Report generation
```

---

## Appendix B: Checklist for Complete Audit

```
□ Part 0: Codebase Hygiene
  □ 0.1 File organization verified
  □ 0.2 Deprecated code archived
  □ 0.3 Naming conventions verified

□ Part 1: Structural Integrity
  □ 1.1 HDC architecture
  □ 1.2 DSL/RPN stack machine
  □ 1.3 Scale×Lens partitioning
  □ 1.4 Tiered learning networks
  □ 1.5 Physics constraints
  □ 1.6 Perception primitives
  □ 1.7 Ten-phase pipeline
  □ 1.8 Hierarchical lexicon
  □ 1.9 Delta encoding

□ Part 2: Conceptual Alignment
  □ 2.1 Multi-scale encoding
  □ 2.2 Temporal learning
  □ 2.3 Narrative intelligence
  □ 2.4 Negative learning
  □ 2.5 Agency architecture
  □ 2.6 Physics-aware search
  □ 2.7 Constraint navigation

□ Part 3: Audit Integration
  □ 3.1 Audit system
  □ 3.2 Logging points
  □ 3.3 Report generation

□ Part 4: Performance
  □ 4.1 Caching systems
  □ 4.2 Fast paths

□ Part 5: Cleanup Actions
  □ 5.1 Deprecated code identified
  □ 5.2 Archive procedure executed
  □ 5.3 Imports cleaned
  □ 5.4 Dead code removed
```

---

## Notes for the Auditor

1. **Verify behavior, not just presence.** A class named `CensorNetwork` might exist without actually suppressing anything. Test actual behavior.

2. **The tiered architecture is critical.** Verify that networks are actually organized by tier and communicate appropriately.

3. **Negative learning is novel.** The Censor Network represents a significant departure from standard ML. Verify it actually learns from failures.

4. **Story Network is narrative intelligence.** Verify stories trigger based on perception and provide actionable guidance.

5. **Physics are soft constraints.** They should reduce scores, not block candidates entirely (some tasks intentionally violate physics).

6. **Audit logging must be comprehensive.** Every key decision should be logged. If you can't trace a solve path through logs, the audit system is incomplete.

7. **Cleanup is part of the audit.** Don't just report deprecated code—move it to archive/ with proper documentation.

8. **Performance matters.** Verify caches have reasonable hit rates after multiple solves.

---

*End of Audit Prompt v2.1*

## Related Concepts

- [[ARC-2 Solver]] — ARC benchmark solver
- [[Negative Learning]] — Learning from failures
- [[Society of Mind]] — Multi-agent cognitive architecture
