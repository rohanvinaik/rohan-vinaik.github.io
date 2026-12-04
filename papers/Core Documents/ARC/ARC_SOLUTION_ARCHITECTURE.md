---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Geometric Semantic Encoding, Multi-Scale Lens Architecture]
---

# ARC Solution Architecture

**Complete System Architecture Document**

Version 2.1 | January 2026

**v2.1 Update**: Added spoke promotion criteria (10 successes, 0.85 confidence), updated cross-references.

Author: System Design Document

---

## Table of Contents

1. Executive Summary
2. System Overview: The Master Architecture
3. The Four Foundational Pillars
4. 20-Cell Perceptual Partitioning System
5. HDC Encoding Architecture
6. Extended Tier Hierarchy of Primitives
7. TierDecomposition: The Unified Representation
8. Tier Validation Pipeline
9. Hub-and-Spoke Lexicon Architecture
10. Merkle Tree Validation & Solution Space
11. HDC Constraint System
12. Learning Networks Architecture
13. Task Solution System
14. Dreaming System
15. Complete Integration Flow
16. Appendix: Quick Reference Tables

## 1. Executive Summary

The ARC Solution Architecture is a recursive learning system designed to solve abstract reasoning tasks through constraint-guided transformation synthesis. The system operates on three fundamental insights:

  1. Transformation over Appearance: We encode what changed between input and output (delta encoding), not what things look like. This enables transfer learning across visually dissimilar tasks.

  2. Elimination over Enumeration: Rather than searching through millions of possible programs, we eliminate impossible transformation families before search begins, reducing the problem to similarity maximization.

  3. Crystallized Experience: Solved problems become structured knowledge in a hierarchical lexicon, enabling O(log N) retrieval and progressive skill acquisition.

┌─────────────────────────────────────────────────────────────────────────────┐
│                        ARC Solution: THE CORE INSIGHT                       │
│                                                                             │
│    Traditional Approach:        ARC Solution Approach:                      │
│    ─────────────────────        ─────────────────                           │
│                                                                             │
│    Input → [???] → Output       Input ─────┐                                │
│                                            │                                │
│    Try all 10^6 programs?       Delta = Output - Input                      │
│                                            │                                │
│    Combinatorial explosion!     Holographic projection narrows to           │
│                                 ~50-100 candidate primitives                │
│                                            │                                │
│                                 Similarity maximization solves              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 2. System Overview: The Master Architecture

### 2.1 Complete System Diagram
╔═══════════════════════════════════════════════════════════════════════════════╗
║                  ARC Solution: COMPLETE SYSTEM ARCHITECTURE                   ║
╠═══════════════════════════════════════════════════════════════════════════════╣
║                                                                               ║
║  ┌────────────────────────────────────────────────────────────────────────┐   ║
║  │                              INPUT LAYER                               │   ║
║  │  ┌───────────┐    ┌───────────┐    ┌───────────┐    ┌───────────┐      │   ║
║  │  │  Input    │    │  Output   │    │  Training │    │   Test    │      │   ║
║  │  │   Grid    │    │   Grid    │    │   Pairs   │    │  Inputs   │      │   ║
║  │  └─────┬─────┘    └─────┬─────┘    └─────┬─────┘    └─────┬─────┘      │   ║
║  └────────┼────────────────┼────────────────┼────────────────┼────────────┘   ║
║           │                │                │                │                ║
║           ▼                ▼                ▼                ▼                ║
║  ┌─────────────────────────────────────────────────────────────────────────┐  ║
║  │                            PERCEPTION LAYER                             │  ║
║  │  ┌────────────────────────────────────────────────────────────────────┐ │  ║
║  │  │  PIR Extraction ───► Background Detection ───► Object Segmentation │ │  ║
║  │  │         │                     │                       │            │ │  ║
║  │  │         ▼                     ▼                       ▼            │ │  ║
║  │  │  ┌──────────────┐    ┌──────────────┐    ┌───────────────────┐     │ │  ║
║  │  │  │  Symmetry    │    │  Containment │    │  Gestalt Features │     │ │  ║
║  │  │  │  Detection   │    │   Analysis   │    │     Analysis      │     │ │  ║
║  │  │  └──────────────┘    └──────────────┘    └───────────────────┘     │ │  ║
║  │  └────────────────────────────────────────────────────────────────────┘ │  ║
║  │                                    │                                    │  ║
║  │                                    ▼                                    │  ║
║  │  ┌──────────────────────────────────────────────────────────────────┐   │  ║
║  │  │              HDC ENCODING HIERARCHY (4 LAYERS)                   │   │  ║
║  │  │  Layer 0: Ground Symbols (25 canonical vectors)                  │   │  ║
║  │  │  Layer 1: Perceptual Features (PIR → HDC)                        │   │  ║
║  │  │  Layer 2: Delta Encoding (Output - Input)                        │   │  ║
║  │  │  Layer 3: Task Signatures (Perceptual ⊕ Transform)               │   │  ║
║  │  └──────────────────────────────────────────────────────────────────┘   │  ║
║  └─────────────────────────────────────────────────────────────────────────┘  ║
║                                      │                                        ║
║                                      ▼                                        ║
║  ┌─────────────────────────────────────────────────────────────────────────┐  ║
║  │                            ROUTING LAYER                                │  ║
║  │                                                                         │  ║
║  │     ┌────────────────┐   ┌────────────────┐   ┌────────────────┐        │  ║
║  │     │  OTP ROUTER    │   │  20-CELL       │   │  RED ALERT     │        │  ║
║  │     │  (8 Banks)     │   │  PARTITIONING  │   │  DETECTION     │        │  ║
║  │     │                │   │  (Scale×Lens)  │   │  (12 Patterns) │        │  ║
║  │     │  Eliminates    │   │                │   │                │        │  ║
║  │     │  ~58% search   │   │  Focuses       │   │  O(1) Solution │        │  ║
║  │     │  space         │   │  attention     │   │  for known     │        │  ║
║  │     │                │   │                │   │  patterns      │        │  ║
║  │     └───────┬────────┘   └─────────┬──────┘   └───────┬────────┘        │  ║
║  │             │                      │                  │                 │  ║
║  │             └─────────────────────┬┴──────────────────┘                 │  ║
║  │                                   │                                     │  ║
║  │                                   ▼                                     │  ║
║  │  ┌──────────────────────────────────────────────────────────────────┐   │  ║
║  │  │           CONSTRAINT NARROWING (HDC Holographic Space)           │   │  ║
║  │  │                                                                  │   │  ║
║  │  │   300+ primitives → ~50-100 candidates via similarity matching   │   │  ║
║  │  └──────────────────────────────────────────────────────────────────┘   │  ║
║  └─────────────────────────────────────────────────────────────────────────┘  ║
║                                    │                                          ║
║                                    ▼                                          ║
║  ┌─────────────────────────────────────────────────────────────────────────┐  ║
║  │                      SYNTHESIS LAYER                                    │  ║
║  │                                                                         │  ║
║  │  ┌────────────────────────────────────────────────────────────────┐     │  ║
║  │  │  TIER DECOMPOSITION ENGINE                                     │     │  ║
║  │  │                                                                │     │  ║
║  │  │  Tier 3: Narrative ──────────────────────────────────────┐     │     │  ║
║  │  │  Tier 2: Combinators ─────────────────────────────────┐  │     │     │  ║
║  │  │  Tier 1.5: Forces ─────────────────────────────────┐  │  │     │     │  ║
║  │  │  Tier 1: Atomic Transforms ─────────────────────┐  │  │  │     │     │  ║
║  │  │  Tier 0.75: Roles ───────────────────────────┐  │  │  │  │     │     │  ║
║  │  │  Tier 0.5: Selectors ─────────────────────┐  │  │  │  │  │     │     │  ║
║  │  │  Tier 0: Perception ───────────────────┐  │  │  │  │  │  │     │     │  ║
║  │  │  Tier -1: Modifiers ────────────────┐  │  │  │  │  │  │  │     │     │  ║
║  │  │                                     │  │  │  │  │  │  │  │     │     │  ║
║  │  │                                     ▼  ▼  ▼  ▼  ▼  ▼  ▼  ▼     │     │  ║
║  │  │                         [TierDecomposition Object]             │     │  ║
║  │  └────────────────────────────────────────────────────────────────┘     │  ║
║  │                                    │                                    │  ║
║  │                                    ▼                                    │  ║
║  │  ┌────────────────────────────────────────────────────────────────┐     │  ║
║  │  │  TIER VALIDATION PIPELINE                                      │     │  ║
║  │  │                                                                │     │  ║
║  │  │  TierValidator → RoleInferrer → CombinatorExpander →           │     │  ║
║  │  │  MaterializationPlan → DirectionResolver → ValidationResult    │     │  ║
║  │  └────────────────────────────────────────────────────────────────┘     │  ║
║  │                                    │                                    │  ║
║  │                                    ▼                                    │  ║
║  │  ┌────────────────────────────────────────────────────────────────┐     │  ║
║  │  │  PRIMITIVE EXECUTION & VERIFICATION                            │     │  ║
║  │  │                                                                │     │  ║
║  │  │  Execute → Compare to Expected → Physics Constraints Check     │     │  ║
║  │  └────────────────────────────────────────────────────────────────┘     │  ║
║  └─────────────────────────────────────────────────────────────────────────┘  ║
║                                    │                                          ║
║              ┌─────────────────────┼─────────────────────┐                    ║
║              │                     │                     │                    ║
║              ▼                     ▼                     ▼                    ║
║         [SOLUTION]            [NEAR-MISS]            [FAILURE]                ║
║              │                     │                     │                    ║
║              ▼                     ▼                     ▼                    ║
║  ┌─────────────────────────────────────────────────────────────────────────┐  ║
║  │                          LEARNING LAYER                                 │  ║
║  │                                                                         │  ║
║  │  ┌───────────────────────────────────────────────────────────────────┐  │  ║
║  │  │        UDLA: UNIFIED DIMENSIONAL LEARNING ARCHITECTURE            │  │  ║
║  │  │                                                                   │  │  ║
║  │  │    ┌───────────┐  ┌───────────┐  ┌───────────┐  ┌───────────┐     │  │  ║
║  │  │    │ TEMPORAL  │  │  SPATIAL  │  │  FIDELITY │  │   CROSS   │     │  │  ║
║  │  │    │ "What     │  │ "What     │  │ "What     │  │ Aggregates│     │  │  ║
║  │  │    │  follows  │  │  works on │  │  params   │  │ all dims  │     │  │  ║
║  │  │    │  what?"   │  │  this     │  │  work     │  │ with      │     │  │  ║
║  │  │    │           │  │  shape?"  │  │  here?"   │  │ learned   │     │  │  ║
║  │  │    │           │  │           │  │           │  │ weights   │     │  │  ║
║  │  │    └───────────┘  └───────────┘  └───────────┘  └───────────┘     │  │  ║
║  │  └───────────────────────────────────────────────────────────────────┘  │  ║
║  │                                    │                                    │  ║
║  │  ┌───────────────────────────────────────────────────────────────────┐  │  ║
║  │  │  SOCIETY OF MIND (Agency Architecture)                            │  │  ║
║  │  │                                                                   │  │  ║
║  │  │  Perceptual Agency → Transformation Agency → Meta Agency          │  │  ║
║  │  │       (30%)                  (40%)              (30%)             │  │  ║
║  │  └───────────────────────────────────────────────────────────────────┘  │  ║
║  │                                    │                                    │  ║
║  │  ┌───────────────────────────────────────────────────────────────────┐  │  ║
║  │  │  SPECIALIZED NETWORKS                                             │  │  ║
║  │  │                                                                   │  │  ║
║  │  │  Story Network ←──── Censor Network ←──── Two-Tiered Decay        │  │  ║
║  │  │  (narratives)        (what to avoid)       (memory preservation)  │  │  ║
║  │  └───────────────────────────────────────────────────────────────────┘  │  ║
║  └─────────────────────────────────────────────────────────────────────────┘  ║
║                                       │                                       ║
║                                       ▼                                       ║
║  ┌─────────────────────────────────────────────────────────────────────────┐  ║
║  │                            KNOWLEDGE LAYER                              │  ║
║  │                                                                         │  ║
║  │  ┌───────────────────────────────────────────────────────────────────┐  │  ║
║  │  │  HUB-AND-SPOKE LEXICON                                            │  │  ║
║  │  │                                                                   │  │  ║
║  │  │       Hub: Canonical transformation pattern                       │  │  ║
║  │  │       Spokes: Task-specific adaptations                           │  │  ║
║  │  │                                                                   │  │  ║
║  │  │  O(log N) retrieval via hierarchical organization                 │  │  ║
║  │  └───────────────────────────────────────────────────────────────────┘  │  ║
║  │                                    │                                    │  ║
║  │  ┌───────────────────────────────────────────────────────────────────┐  │  ║
║  │  │  MERKLE TREE VALIDATION                                           │  │  ║
║  │  │                                                                   │  │  ║
║  │  │  • Cryptographic audit trail for solutions                        │  │  ║
║  │  │  • Shared holographic space discovery                             │  │  ║
║  │  │  • Cross-partition similarity detection                           │  │  ║
║  │  └───────────────────────────────────────────────────────────────────┘  │  ║
║  │                                    │                                    │  ║
║  │  ┌───────────────────────────────────────────────────────────────────┐  │  ║
║  │  │  DREAMING SYSTEM                                                  │  │  ║
║  │  │                                                                   │  │  ║
║  │  │  Offline consolidation, perturbation exploration, skill synthesis │  │  ║
║  │  └───────────────────────────────────────────────────────────────────┘  │  ║
║  └─────────────────────────────────────────────────────────────────────────┘  ║
║                                                                               ║
╚═══════════════════════════════════════════════════════════════════════════════╝

### 2.2 Data Flow Summary

StageInputProcessOutputInputRaw grid pairsLoad & validateGrid matricesPerceptionGrid matricesPIR extraction, segmentationPerceptual recordsEncodingPerceptual recordsHDC encoding, delta computation8192-D vectorsRoutingHDC vectorsOTP elimination, Scale×Lens, RED ALERTCandidate primitivesSynthesisCandidatesTier decomposition, validation, executionTransformation programsLearningResultsUDLA update, censor update, crystallizationUpdated networksKnowledgeLearned patternsLexicon storage, Merkle validationSearchable knowledge

## 3. The Four Foundational Pillars

The entire system rests on four orthogonal mechanisms, each solving a distinct problem.┌──────────────────────────────────────────────────────────────────────────────┐
│                             THE FOUR PILLARS                                 │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ╔═══════════════╗  ╔═══════════════╗  ╔═══════════════╗  ╔═══════════════╗  │
│  ║      HDC      ║  ║    LEXICON    ║  ║  SCALE×LENS   ║  ║      OTP      ║  │
│  ║   (8192-D)    ║  ║  (Hub-Spoke)  ║  ║   (4×5=20)    ║  ║   (8 Banks)   ║  │
│  ╠═══════════════╣  ╠═══════════════╣  ╠═══════════════╣  ╠═══════════════╣  │
│  ║               ║  ║               ║  ║               ║  ║               ║  │
│  ║   SEMANTIC    ║  ║ CRYSTALLIZED  ║  ║  PERCEPTUAL   ║  ║    SEARCH     ║  │
│  ║  SIMILARITY   ║  ║  EXPERIENCE   ║  ║ PARTITIONING  ║  ║  ELIMINATION  ║  │
│  ║               ║  ║               ║  ║               ║  ║               ║  │
│  ╠═══════════════╣  ╠═══════════════╣  ╠═══════════════╣  ╠═══════════════╣  │
│  ║               ║  ║               ║  ║               ║  ║               ║  │
│  ║  Enables      ║  ║  O(log N)     ║  ║  4 Scales:    ║  ║  Bank silence ║  │
│  ║  "similar to" ║  ║  retrieval    ║  ║  PIXEL→GLOBAL ║  ║  = family     ║  │
│  ║  comparisons  ║  ║  of solved    ║  ║               ║  ║  elimination  ║  │
│  ║  via cosine   ║  ║  problems     ║  ║  5 Lenses:    ║  ║               ║  │
│  ║  distance     ║  ║               ║  ║  COLOR→RELAT  ║  ║  ~58% space   ║  │
│  ║               ║  ║               ║  ║               ║  ║  reduction    ║  │
│  ║               ║  ║               ║  ║               ║  ║               ║  │
│  ╚═══════════════╝  ╚═══════════════╝  ╚═══════════════╝  ╚═══════════════╝  │
│                                                                              │
│  HOW THEY INTERACT:                                                          │
│  ──────────────────                                                          │
│                                                                              │
│  1. HDC encodes task → delta vector (8192-D)                                 │
│  2. OTP analyzes banks → eliminates impossible families                      │
│  3. Scale×Lens partitions → focuses on active perceptual cells               │
│  4. LEXICON matches → retrieves similar solved problems                      │
│  5. Combined constraints → narrow search to ~50-100 candidates               │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘

### 3.1 Pillar Interaction Matrix

HDCLEXICONSCALE×LENSOTPHDC—Similarity search keyEncodes cell features8 banks structureLEXICONIndex by signature—Cell-specific patternsFamily-organizedSCALE×LENSFeatures → vectorsCell-based retrieval—Bank-cell mappingOTPBank activityFamily filteringCell→Bank routing—

## 4. 20-Cell Perceptual Partitioning System

### 4.1 The Scale×Lens MatrixThe 20-cell system partitions perception along two orthogonal dimensions:
Scale (4 levels): The granularity of analysis
Lens (5 types): The feature type being analyzed
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SCALE × LENS: 20-CELL PARTITIONING                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│              │  COLOR    │  SHAPE    │ TOPOLOGY  │  GESTALT  │ RELATIONAL   │
│              │   (C)     │   (S)     │    (T)    │    (G)    │    (R)       │
│  ────────────┼───────────┼───────────┼───────────┼───────────┼───────────── │
│              │           │           │           │           │              │
│    GLOBAL    │  [C-G]    │  [S-G]    │  [T-G]    │  [G-G]    │   [R-G]      │
│    (entire   │  Palette  │  Bounding │  Connect- │  Global   │   Grid       │
│     grid)    │  mapping  │  box      │  edness   │  symmetry │   relations  │
│              │           │           │           │           │              │
│  ────────────┼───────────┼───────────┼───────────┼───────────┼───────────── │
│              │           │           │           │           │              │
│   REGIONAL   │  [C-R]    │  [S-R]    │  [T-R]    │  [G-R]    │   [R-R]      │
│   (objects/  │  Object   │  Object   │  Contain- │  Gestalt  │   Object     │
│    regions)  │  recolor  │  shapes   │  ment     │  groups   │   relations  │
│              │           │           │           │           │              │
│  ────────────┼───────────┼───────────┼───────────┼───────────┼───────────── │
│              │           │           │           │           │              │
│    LOCAL     │  [C-L]    │  [S-L]    │  [T-L]    │  [G-L]    │   [R-L]      │
│    (3×3      │  3×3      │  Local    │  Local    │  Local    │   Neighbor   │
│     window)  │  patterns │  patterns │  links    │  patterns │   relations  │
│              │           │           │           │           │              │
│  ────────────┼───────────┼───────────┼───────────┼───────────┼───────────── │
│              │           │           │           │           │              │
│    PIXEL     │  [C-P]    │  [S-P]    │  [T-P]    │    —      │   [R-P]      │
│    (single   │  Pixel    │  Cell     │  Adjacent │  (N/A at  │   Pixel      │
│     cells)   │  color    │  type     │  pixels   │  pixel)   │   compare    │
│              │           │           │           │           │              │
│  ────────────┴───────────┴───────────┴───────────┴───────────┴───────────── │
│                                                                             │
│  TOTAL: 20 cells (4 scales × 5 lenses), minus 1 (PIXEL-GESTALT = N/A)       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 4.2 Cell-to-Primitive Mapping

Each primitive is registered to one or more cells. When perception indicates activity in a cell, registered primitives are boosted.
┌─────────────────────────────────────────────────────────────────────────────┐
│                      CELL → PRIMITIVE REGISTRATION                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  CELL [C-G] (Color-Global):                                                 │
│  ├── replace_all_colors                                                     │
│  ├── palette_normalize                                                      │
│  ├── global_recolor                                                         │
│  └── invert_colors                                                          │
│                                                                             │
│  CELL [S-G] (Shape-Global):                                                 │
│  ├── rot90, rot180, rot270                                                  │
│  ├── hmirror, vmirror                                                       │
│  ├── transpose                                                              │
│  └── resize_grid                                                            │
│                                                                             │
│  CELL [T-R] (Topology-Regional):                                            │
│  ├── fill_interior                                                          │
│  ├── detect_containment                                                     │
│  ├── extract_contained                                                      │
│  └── frame_objects                                                          │
│                                                                             │
│  CELL [G-G] (Gestalt-Global):                                               │
│  ├── complete_symmetry                                                      │
│  ├── enforce_periodicity                                                    │
│  └── balance_quadrants                                                      │
│                                                                             │
│  CELL [R-R] (Relational-Regional):                                          │
│  ├── attract_objects                                                        │
│  ├── align_objects                                                          │
│  ├── sort_by_size                                                           │
│  └── stack_objects                                                          │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 4.3 Interface with Solution Generation
┌─────────────────────────────────────────────────────────────────────────────┐
│              20-CELL PARTITIONING ↔ SOLUTION GENERATION                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                      TASK INPUT                                             │
│                          │                                                  │
│                          ▼                                                  │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                    CELL ACTIVATION ANALYSIS                           │  │
│  │                                                                       │  │
│  │  For each cell [Scale, Lens]:                                         │  │
│  │      activation[cell] = compute_feature_delta(input, output, cell)    │  │
│  │                                                                       │  │
│  │  Example result:                                                      │  │
│  │      [C-R] = 0.85  (strong color change at regional scale)            │  │
│  │      [S-G] = 0.92  (strong shape change at global scale)              │  │
│  │      [T-R] = 0.30  (weak topology change at regional)                 │  │
│  │      ...                                                              │  │
│  └───────────────────────────┬───────────────────────────────────────────┘  │
│                              │                                              │
│                              ▼                                              │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                    PRIMITIVE BOOSTING                                 │  │
│  │                                                                       │  │
│  │  For each primitive P:                                                │  │
│  │      boost[P] = Σ (activation[cell] × registration[P, cell])          │  │
│  │                                                                       │  │
│  │  Example:                                                             │  │
│  │      rot90 registered to [S-G] with weight 1.0                        │  │
│  │      [S-G] activation = 0.92                                          │  │
│  │      boost[rot90] = 0.92 × 1.0 = 0.92                                 │  │
│  └───────────────────────────┬───────────────────────────────────────────┘  │
│                              │                                              │
│                              ▼                                              │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                    CANDIDATE RANKING                                  │  │
│  │                                                                       │  │
│  │  final_score[P] = base_score[P] + cell_boost[P] + lexicon_match[P]    │  │
│  │                                                                       │  │
│  │  Top candidates passed to synthesis engine                            │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 5. HDC Encoding Architecture

### 5.1 The Four-Layer Encoding Hierarchy
┌─────────────────────────────────────────────────────────────────────────────┐
│                    HDC ENCODING: FOUR-LAYER HIERARCHY                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  LAYER 3: TASK SIGNATURES (8192-D)                                          │
│  ─────────────────────────────────                                          │
│                                                                             │
│      task_signature = 0.7 × transform_sig ⊕ 0.3 × perceptual_sig            │
│                                                                             │
│      This is the FINAL representation used for:                             │
│      • Lexicon similarity search                                            │
│      • OTP bank analysis                                                    │
│      • Cross-task transfer                                                  │
│                                                                             │
│                              ▲                                              │
│                              │                                              │
│  ────────────────────────────┼───────────────────────────────────────────── │
│                              │                                              │
│  LAYER 2: DELTA ENCODING (8192-D)                                           │
│  ────────────────────────────                                               │
│                                                                             │
│      delta = encode(output) - encode(input)                                 │
│                                                                             │
│      KEY INSIGHT: Encodes what CHANGED, not what things LOOK LIKE           │
│                                                                             │
│      Two tasks with different colors/shapes but same transformation         │
│      will have SIMILAR deltas → enables transfer learning                   │
│                                                                             │
│                              ▲                                              │
│                              │                                              │
│  ────────────────────────────┼───────────────────────────────────────────── │
│                              │                                              │
│  LAYER 1: PERCEPTUAL ENCODING (8192-D)                                      │
│  ─────────────────────────────────────                                      │
│                                                                             │
│      PIR features → HDC vectors                                             │
│                                                                             │
│      Encodes:                                                               │
│      • Object count and sizes                                               │
│      • Color distribution                                                   │
│      • Symmetry types and axes                                              │
│      • Containment relationships                                            │
│      • Gestalt groupings                                                    │
│                                                                             │
│                              ▲                                              │
│                              │                                              │
│  ────────────────────────────┼───────────────────────────────────────────── │
│                              │                                              │
│  LAYER 0: GROUND SYMBOLS (25 canonical vectors)                             │
│  ──────────────────────────────────────────────                             │
│                                                                             │
│      The "atoms" of the HDC encoding:                                       │
│                                                                             │
│      NUMERIC (10):     N_0, N_1, N_2, ... N_9                               │
│                        (encode quantities, positions, colors)               │
│                                                                             │
│      SHAPE (7):        S_point, S_line, S_rect, S_square,                   │
│                        S_triangle, S_diagonal, S_complex                    │
│                        (encode object geometries)                           │
│                                                                             │
│      REFERENCE (2):    R_empty, R_full                                      │
│                        (encode binary states)                               │
│                                                                             │
│      AXIS (4):         A_horizontal, A_vertical,                            │
│                        A_diagonal_main, A_diagonal_anti                     │
│                        (encode orientations)                                │
│                                                                             │
│      DIRECTION (2):    D_in, D_out                                          │
│                        (encode containment direction)                       │
│                                                                             │
│                                                                             │
│      Each ground symbol uses sparse Hadamard encoding (8192-D)              │
│      Cosine similarity between any two = 0.0 (mathematically orthogonal)    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 5.2 OTP Theory: Conceptual Basis

The Orthogonal Ternary Projection (OTP) theory provides the conceptual foundation for how HDC encodings partition into transformation families.
┌─────────────────────────────────────────────────────────────────────────────┐
│                      OTP THEORY: CONCEPTUAL FOUNDATION                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  CORE PRINCIPLE: "Informational Zeros"                                      │
│  ─────────────────────────────────────                                      │
│                                                                             │
│  In OTP encoding, zeros are NOT absence — they are INFORMATION.             │
│  A zero in a bank means: "this transformation is NOT in this family"        │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │   THREE TYPES OF ZERO:                                              │    │
│  │                                                                     │    │
│  │   Type 1: Absence       → Unused capacity (no information)          │    │
│  │   Type 2: Structural    → Predetermined by structure (low info)     │    │
│  │   Type 3: Orthogonality → ACTIVE EXCLUSION (HIGH information) ★     │    │
│  │                                                                     │    │
│  │   The system exploits Type 3 zeros for elimination                  │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  THE EIGHT OTP BANKS (each 1024 dimensions):                                │
│  ────────────────────────────────────────────                               │
│                                                                             │
│   Bank │ Dims        │ Family      │ Example Primitives                     │
│   ─────┼─────────────┼─────────────┼──────────────────────────────────────  │
│    0   │ 0-1023      │ MOVEMENT    │ translate, gravity, shift, slide       │
│    1   │ 1024-2047   │ ROTATION    │ rot90, rot180, hmirror, vmirror        │
│    2   │ 2048-3071   │ SCALING     │ upscale, downscale, crop, tile         │
│    3   │ 3072-4095   │ CREATION    │ copy, delete, spawn, paint             │
│    4   │ 4096-5119   │ COLOR       │ recolor, swap, fill, replace           │
│    5   │ 5120-6143   │ STRUCTURE   │ outline, connect, crop, extend         │
│    6   │ 6144-7167   │ CONDITIONAL │ foreach, if_largest, extract           │
│    7   │ 7168-8191   │ COMPOSITION │ sequence, compose, chain, iterate      │
│                                                                             │
│  ELIMINATION MECHANISM:                                                     │
│  ──────────────────────                                                     │
│                                                                             │
│   ┌─────────────────────────────────────────────────────────────────────┐   │
│   │                                                                     │   │
│   │   Delta encoding →  Analyze per-bank activity  →  If bank[i] ≈ 0    │   │
│   │                                                                     │   │
│   │                                  ↓                                  │   │
│   │                                                                     │   │
│   │                ELIMINATE all primitives in family[i]                │   │
│   │                                                                     │   │
│   │                                  ↓                                  │   │
│   │                                                                     │   │
│   │               Average: 5.1 families eliminated per task             │   │
│   │               Average: 58.5% search space reduction                 │   │
│   │                                                                     │   │
│   └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 5.3 HDC Encoding Example
┌─────────────────────────────────────────────────────────────────────────────┐
│                       HDC ENCODING: WORKED EXAMPLE                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  TASK: Rotate grid 90° clockwise                                            │
│                                                                             │
│  INPUT:          OUTPUT:                                                    │
│  ┌───────┐       ┌───────┐                                                  │
│  │ 1 2 3 │       │ 7 4 1 │                                                  │
│  │ 4 5 6 │  ───▶ │ 8 5 2 │                                                  │
│  │ 7 8 9 │       │ 9 6 3 │                                                  │
│  └───────┘       └───────┘                                                  │
│                                                                             │
│  STEP 1: Ground Symbol Encoding                                             │
│  ─────────────────────────────                                              │
│                                                                             │
│  Input features:                                                            │
│   • Colors present: {1,2,3,4,5,6,7,8,9} → bundle(N_1...N_9)                 │
│   • Grid size: 3×3 → bind(N_3, N_3)                                         │
│   • Shape: square → S_square                                                │
│                                                                             │
│  STEP 2: Perceptual Encoding (PIR → HDC)                                    │
│  ───────────────────────────────────────                                    │
│                                                                             │
│  PIR extraction:                                                            │
│   • Object count: 1 (whole grid as single object)                           │
│   • Symmetry: None detected                                                 │
│   • Containment: None                                                       │
│                                                                             │
│  perceptual_sig = bundle(object_features) = [... 8192 dims ...]             │
│                                                                             │
│  STEP 3: Delta Encoding                                                     │
│  ──────────────────────                                                     │
│                                                                             │
│  encode(input)  = [..., 0.2, -0.1, 0.3, ...]  (8192-D)                      │
│  encode(output) = [..., 0.4, 0.2, -0.1, ...]  (8192-D)                      │
│                                                                             │
│  delta = encode(output) - encode(input)                                     │
│        = [..., 0.2, 0.3, -0.4, ...]  (8192-D)                               │
│                                                                             │
│  STEP 4: Bank Analysis (OTP)                                                │
│  ───────────────────────────                                                │
│                                                                             │
│   Bank 0 (MOVEMENT):    L2_norm = 0.05  → LOW → ELIMINATE                   │
│   Bank 1 (ROTATION):    L2_norm = 0.89  → HIGH → KEEP ★                     │
│   Bank 2 (SCALING):     L2_norm = 0.02  → LOW → ELIMINATE                   │
│   Bank 3 (CREATION):    L2_norm = 0.01  → LOW → ELIMINATE                   │
│   Bank 4 (COLOR):       L2_norm = 0.01  → LOW → ELIMINATE                   │
│   Bank 5 (STRUCTURE):   L2_norm = 0.12  → WEAK → KEEP                       │
│   Bank 6 (CONDITIONAL): L2_norm = 0.03  → LOW → ELIMINATE                   │
│   Bank 7 (COMPOSITION): L2_norm = 0.08  → WEAK → KEEP                       │
│                                                                             │
│  RESULT: 5 banks eliminated (62.5% reduction)                               │
│  REMAINING CANDIDATES: rot90, rot180, rot270, hmirror, vmirror, transpose   │
│                                                                             │
│  STEP 5: Task Signature                                                     │
│  ──────────────────────                                                     │
│                                                                             │
│  task_sig = 0.7 × delta + 0.3 × perceptual_sig                              │
│                                                                             │
│  This signature is:                                                         │
│   • Used for lexicon similarity search                                      │
│   • Indexed in Merkle tree for validation                                   │
│   • Compared against known task signatures                                  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 6. Extended Tier Hierarchy of Primitives

### 6.1 The Complete Tier System
┌─────────────────────────────────────────────────────────────────────────────┐
│                         EXTENDED TIER HIERARCHY                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 3: NARRATIVE                                                    │  │
│  │  ─────────────────                                                    │  │
│  │                                                                       │  │
│  │  High-level operations with story-level semantics                     │  │
│  │                                                                       │  │
│  │  Examples:                                                            │  │
│  │   • attract_to_reference     (objects move toward reference point)    │  │
│  │   • complete_pattern         (finish an incomplete pattern)           │  │
│  │   • propagate_signal         (spread information through grid)        │  │
│  │   • resolve_conflict         (handle overlapping objects)             │  │
│  │                                                                       │  │
│  │  These decompose into Tier 2 combinators + Tier 1 transforms          │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 2: COMBINATORS                                                  │  │
│  │  ───────────────────                                                  │  │
│  │                                                                       │  │
│  │  Composition operators that chain, repeat, or conditionally apply     │  │
│  │                                                                       │  │
│  │  ┌─────────────┬────────────────────────────────────────────────────┐ │  │
│  │  │ COMPOSE     │ Apply A, then apply B to result                    │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ CHAIN       │ Apply sequence [A, B, C, ...] in order             │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ REPEAT(n)   │ Apply A exactly n times                            │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ FOREACH     │ Apply A to each object in selection                │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ UNTIL_STABLE│ Apply A until grid stops changing                  │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ IF_THEN_ELSE│ If condition, apply A; else apply B                │ │  │
│  │  └─────────────┴────────────────────────────────────────────────────┘ │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 1.5: FORCES                                                     │  │
│  │  ────────────────                                                     │  │
│  │                                                                       │  │
│  │  Dynamics governing movement and interaction                          │  │
│  │                                                                       │  │
│  │  ┌─────────────┬────────────────────────────────────────────────────┐ │  │
│  │  │ GRAVITY     │ Objects fall in direction until blocked            │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ ATTRACT     │ Objects move toward ATTRACTOR role                 │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ REPEL       │ Objects move away from REPELLER role               │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ PROPAGATE   │ Information spreads from SOURCE                    │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ COLLECT     │ Objects gather at ANCHOR point                     │ │  │
│  │  └─────────────┴────────────────────────────────────────────────────┘ │  │
│  │                                                                       │  │
│  │  Forces require ROLES to be assigned (see Tier 0.75)                  │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 1: ATOMIC TRANSFORMS                                            │  │
│  │  ─────────────────────────                                            │  │
│  │                                                                       │  │
│  │  Single-step transformations (the core building blocks)               │  │
│  │                                                                       │  │
│  │  GEOMETRIC:    rot90, rot180, rot270, hmirror, vmirror, transpose     │  │
│  │  COLOR:        recolor, replace_color, swap_colors, invert            │  │
│  │  SCALING:      upscale, downscale, crop, resize, tile                 │  │
│  │  CREATION:     copy, delete, spawn, paint, draw_line                  │  │
│  │  STRUCTURE:    fill, outline, connect, extend, split                  │  │
│  │  MOVEMENT:     translate, shift, slide                                │  │
│  │                                                                       │  │
│  │  These are the ~300+ executable primitives in the DSL                 │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 0.75: ROLES                                                     │  │
│  │  ────────────────                                                     │  │
│  │                                                                       │  │
│  │  Semantic role assignments for objects in the grid                    │  │
│  │                                                                       │  │
│  │  ┌─────────────┬────────────────────────────────────────────────────┐ │  │
│  │  │ MOBILE      │ Objects that can be moved by forces                │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ ANCHOR      │ Fixed reference points (don't move)                │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ ATTRACTOR   │ Objects that pull other objects toward them        │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ REPELLER    │ Objects that push other objects away               │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ SOURCE      │ Origin points for propagation                      │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ TARGET      │ Destination for directed operations                │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ REFERENCE   │ Template objects for pattern matching              │ │  │
│  │  ├─────────────┼────────────────────────────────────────────────────┤ │  │
│  │  │ OBSTACLE    │ Objects that block movement                        │ │  │
│  │  └─────────────┴────────────────────────────────────────────────────┘ │  │
│  │                                                                       │  │
│  │  Roles are inferred by the RoleInferrer using 5 heuristics            │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 0.5: SELECTORS                                                  │  │
│  │  ───────────────────                                                  │  │
│  │                                                                       │  │
│  │  Operations selecting grid subsets by property                        │  │
│  │                                                                       │  │
│  │  BY COLOR:     OFCOLOR(c), EXCEPT_COLOR(c)                            │  │
│  │  BY SIZE:      LARGEST, SMALLEST, SIZE_BETWEEN(a, b)                  │  │
│  │  BY POSITION:  IN_QUADRANT(q), AT_EDGE, CENTER                        │  │
│  │  BY PROPERTY:  OBJECTS, CONNECTED_COMPONENTS, CONTIGUOUS              │  │
│  │  BY RELATION:  CONTAINING, CONTAINED_BY, ADJACENT_TO                  │  │
│  │                                                                       │  │
│  │  Selectors return a MASK or list of object IDs                        │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER 0: PERCEPTION                                                   │  │
│  │  ──────────────────                                                   │  │
│  │                                                                       │  │
│  │  Information extraction (no transformation applied)                   │  │
│  │                                                                       │  │
│  │  DETECT_OBJECTS:      Segment grid into distinct objects              │  │
│  │  DETECT_SYMMETRY:     Find symmetry axes and types                    │  │
│  │  DETECT_CONTAINMENT:  Find nested object relationships                │  │
│  │  DETECT_PERIODICITY:  Find repeating patterns                         │  │
│  │  DETECT_BOUNDARIES:   Find edges and borders                          │  │
│  │  DETECT_NOISE:        Identify noise vs. signal                       │  │
│  │                                                                       │  │
│  │  These operations populate the PIR                                    │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                      │                                      │
│                                      ▼                                      │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │  TIER -1: MODIFIERS                                                   │  │
│  │  ──────────────────                                                   │  │
│  │                                                                       │  │
│  │  Meta-parameters that modify primitive execution                      │  │
│  │                                                                       │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐ │  │
│  │  │  ACTIVE MODIFIERS (change execution behavior)                    │ │  │
│  │  │  ─────────────────────────────────────────                       │ │  │
│  │  │                                                                  │ │  │
│  │  │  DIRECTION:        UP, DOWN, LEFT, RIGHT, DIAGONAL               │ │  │
│  │  │  AXIS:             HORIZONTAL, VERTICAL, DIAGONAL_MAIN/ANTI      │ │  │
│  │  │  STOP_CONDITION:   UNTIL_EDGE, UNTIL_BLOCKED, UNTIL_COLOR        │ │  │
│  │  │  WRAP_MODE:        CLAMP, WRAP, REFLECT                          │ │  │
│  │  └──────────────────────────────────────────────────────────────────┘ │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐ │  │
│  │  │  EXTENT MODIFIERS (constrain spatial scope)                      │ │  │
│  │  │  ─────────────────────────────────────────                       │ │  │
│  │  │                                                                  │ │  │
│  │  │  BY_DISTANCE(n):   Only affect cells within n steps              │ │  │
│  │  │  BY_LAYER(n):      Only affect n BFS layers from source          │ │  │
│  │  │  BY_RADIUS(r):     Only affect cells within radius r             │ │  │
│  │  │  BY_SCALE(s):      Apply at specific scale level                 │ │  │
│  │  └──────────────────────────────────────────────────────────────────┘ │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐ │  │
│  │  │  RELATIONAL MODIFIERS (conditional execution)                    │ │  │
│  │  │  ────────────────────────────────────────────                    │ │  │
│  │  │                                                                  │ │  │
│  │  │  IF_DISTANCE_FROM(ref, op, n):  Execute if distance condition    │ │  │
│  │  │  IF_ADJACENT_TO(color):         Execute if adjacent to color     │ │  │
│  │  │  IF_CONTAINED_BY(obj):          Execute if inside container      │ │  │
│  │  │  IF_LARGER_THAN(ref):           Execute if larger than ref       │ │  │
│  │  └──────────────────────────────────────────────────────────────────┘ │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 6.2 Tier Composition Example
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TIER COMPOSITION: GRAVITY DROP EXAMPLE                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  TASK: Objects fall to bottom of grid                                       │
│                                                                             │
│  INPUT:              OUTPUT:                                                │
│  ┌───────────┐       ┌───────────┐                                          │
│  │ . . 3 . . │       │ . . . . . │                                          │
│  │ . 2 . . . │       │ . . . . . │                                          │
│  │ . . . 4 . │  ───▶ │ . . . . . │                                          │
│  │ . . . . . │       │ . 2 . 4 . │                                          │
│  │ . . . . . │       │ . . 3 . . │                                          │
│  └───────────┘       └───────────┘                                          │
│                                                                             │
│  TIER DECOMPOSITION:                                                        │
│  ───────────────────                                                        │
│                                                                             │
│  Tier 3 (Narrative):                                                        │
│      gravity_drop_all                                                       │
│            │                                                                │
│            ▼                                                                │
│  Tier 2 (Combinators):                                                      │
│      FOREACH(objects) ──► UNTIL_STABLE                                      │
│            │                                                                │
│            ▼                                                                │
│  Tier 1.5 (Forces):                                                         │
│      GRAVITY                                                                │
│            │                                                                │
│            ▼                                                                │
│  Tier 1 (Atomic):                                                           │
│      translate(dy=+1, dx=0)                                                 │
│            │                                                                │
│            ▼                                                                │
│  Tier 0.75 (Roles):                                                         │
│      {obj_1: MOBILE, obj_2: MOBILE, obj_3: MOBILE}                          │
│            │                                                                │
│            ▼                                                                │
│  Tier 0.5 (Selectors):                                                      │
│      OFCOLOR(2), OFCOLOR(3), OFCOLOR(4)  →  objects                         │
│            │                                                                │
│            ▼                                                                │
│  Tier 0 (Perception):                                                       │
│      DETECT_OBJECTS()  →  3 objects found                                   │
│            │                                                                │
│            ▼                                                                │
│  Tier -1 (Modifiers):                                                       │
│      direction: DOWN                                                        │
│      stop_condition: UNTIL_EDGE                                             │
│      iteration_mode: UNTIL_STABLE                                           │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 7. TierDecomposition: The Unified Representation

### 7.1 Structure Definition
┌──────────────────────────────────────────────────────────────────────────────┐
│                      TierDecomposition DATA STRUCTURE                        │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌────────────────────────────────────────────────────────────────────────┐  │
│  │  class TierDecomposition:                                              │  │
│  │                                                                        │  │
│  │      # TIER 1: Core operation                                          │  │
│  │      atomic_primitive: str           # e.g., "hmirror", "rot90"        │  │
│  │                                                                        │  │
│  │      # TIER 0.5: Selection criteria                                    │  │
│  │      selectors: Dict[str, Any]       # {"color": 3, "size": "largest"} │  │
│  │                                                                        │  │
│  │      # TIER 0.75: Role assignments                                     │  │
│  │      roles: Dict[str, str]           # {"obj_1": "MOBILE"}             │  │
│  │                                                                        │  │
│  │      # TIER 1.5: Dynamic forces                                        │  │
│  │      forces: List[str]               # ["GRAVITY", "ATTRACT"]          │  │
│  │                                                                        │  │
│  │      # TIER 2: Composition operators                                   │  │
│  │      combinators: List[str]          # ["COMPOSE", "FOREACH"]          │  │
│  │                                                                        │  │
│  │      # TIER -1: Modifier parameters                                    │  │
│  │      modifiers: Dict[str, Any]       # {"direction": "DOWN"}           │  │
│  │                                                                        │  │
│  │      # Metadata                                                        │  │
│  │      confidence: float               # 0.0 - 1.0                       │  │
│  │      source_pattern: Optional[str]   # "rearc", "learned", "novel"     │  │
│  │                                                                        │  │
│  │  Methods:                                                              │  │
│  │      is_tier_based() → bool          # Has non-atomic components?      │  │
│  │      get_tier_summary() → str        # Human-readable summary          │  │
│  │      to_dict() → dict                # JSON serialization              │  │
│  │      from_dict(d) → TierDecomposition # Deserialization                │  │
│  │      get_hdc_signature() → np.array  # 8192-D encoding                 │  │
│  │                                                                        │  │
│  └────────────────────────────────────────────────────────────────────────┘  │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘

### 7.2 Decomposition JSON 

Examplejson{
  "atomic_primitive": "gravity",
  "selectors": {
    "type": "OFCOLOR",
    "colors": [2, 3, 4]
  },
  "roles": {
    "obj_1": "MOBILE",
    "obj_2": "MOBILE",
    "obj_3": "MOBILE"
  },
  "forces": ["GRAVITY"],
  "combinators": ["FOREACH", "UNTIL_STABLE"],
  "modifiers": {
    "direction": "DOWN",
    "stop_condition": "UNTIL_EDGE",
    "iteration_mode": "UNTIL_STABLE"
  },
  "confidence": 0.95,
  "source_pattern": "rearc_baseline"
}

## 8. Tier Validation Pipeline

### 8.1 The Full Validation Flow
┌─────────────────────────────────────────────────────────────────────────────┐
│                           TIER VALIDATION PIPELINE                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  TierDecomposition (candidate)                                              │
│           │                                                                 │
│           ▼                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 1: TierValidator                                             │    │
│  │  ─────────────────────────────────────────                          │    │
│  │                                                                     │    │
│  │  Checks:                                                            │    │
│  │   • Atomic primitive exists in registry                             │    │
│  │   • Force-Role requirements satisfied                               │    │
│  │   • Combinator compatibility                                        │    │
│  │   • Modifier value ranges                                           │    │
│  │                                                                     │    │
│  │  FORCE_ROLE_REQUIREMENTS:                                           │    │
│  │  ┌──────────────┬──────────────────────────────────────────────┐    │    │
│  │  │ Force        │ Required Roles                               │    │    │
│  │  ├──────────────┼──────────────────────────────────────────────┤    │    │
│  │  │ GRAVITY      │ MOBILE                                       │    │    │
│  │  │ ATTRACT      │ MOBILE + ATTRACTOR                           │    │    │
│  │  │ REPEL        │ MOBILE + REPELLER                            │    │    │
│  │  │ SPREAD       │ SOURCE                                       │    │    │
│  │  │ COLLECT      │ MOBILE + ANCHOR                              │    │    │
│  │  └──────────────┴──────────────────────────────────────────────┘    │    │
│  │                                                                     │    │
│  │  Output: {is_valid: bool, errors: [...], warnings: [...]}           │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 2: RoleInferrer                                              │    │
│  │  ─────────────────────────────────────────                          │    │
│  │                                                                     │    │
│  │  If roles are missing, infer them using 5 heuristics:               │    │
│  │                                                                     │    │
│  │  1. STATIC vs MOVING   → ANCHOR vs MOBILE                           │    │
│  │  2. SIZE ASYMMETRY     → Larger objects = ATTRACTOR                 │    │
│  │  3. COLOR FREQUENCY    → Minority color = MARKER                    │    │
│  │  4. EDGE BEHAVIOR      → Objects at edges = OBSTACLE                │    │
│  │  5. CONTAINMENT        → Container = ANCHOR, Contained = MOBILE     │    │
│  │                                                                     │    │
│  │  Output: TierDecomposition with populated roles                     │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │  STAGE 3: CombinatorExpander                                         │   │
│  │  ─────────────────────────────────────────                           │   │
│  │                                                                      │   │
│  │  Expands combinators into executable sequences:                      │   │
│  │                                                                      │   │
│  │  FOREACH(objects, transform)  →  [transform(obj) for obj in objects] │   │
│  │  CHAIN([A, B, C])             →  [A, B, C] (sequential)              │   │
│  │  UNTIL_STABLE(A)              →  while(changed) { A }                │   │
│  │                                                                      │   │
│  │  Output: Expanded execution plan                                     │   │
│  └────────────────────────────────┬─────────────────────────────────────┘   │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 4: MaterializationPlan                                       │    │
│  │  ─────────────────────────────────────────                          │    │
│  │                                                                     │    │
│  │  Creates dependency graph and determines execution order:           │    │
│  │                                                                     │    │
│  │  Dependency Graph (Topological Sort):                               │    │
│  │                                                                     │    │
│  │      background ──────► foreground ──────► mobile                   │    │
│  │      (resolve first)    (second)          (last)                    │    │
│  │                                                                     │    │
│  │  Output: Ordered list of operations                                 │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 5: DirectionResolver                                         │    │
│  │  ─────────────────────────────────────────                          │    │
│  │                                                                     │    │
│  │  Resolves implicit directions:                                      │    │
│  │                                                                     │    │
│  │  • GRAVITY → Default direction: DOWN                                │    │
│  │  • ATTRACT → Computed: toward ATTRACTOR centroid                    │    │
│  │  • SLIDE   → From PIR: detected slide direction                     │    │
│  │                                                                     │    │
│  │  Output: Fully specified modifiers                                  │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  ValidationResult                                                   │    │
│  │  ─────────────────                                                  │    │
│  │                                                                     │    │
│  │  {                                                                  │    │
│  │      is_valid: bool,                                                │    │
│  │      errors: List[ValidationError],                                 │    │
│  │      warnings: List[ValidationWarning],                             │    │
│  │      materialization_plan: List[Operation],                         │    │
│  │      inferred_roles: Dict[str, str],                                │    │
│  │      resolved_modifiers: Dict[str, Any]                             │    │
│  │  }                                                                  │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  VALUE: Tier validation prevents falling down rabbit holes of malformed     │
│  decomposition pathways. Invalid decompositions are caught EARLY, before    │
│  expensive execution attempts.                                              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 9. Hub-and-Spoke Lexicon Architecture

### 9.1 Conceptual Structure
┌─────────────────────────────────────────────────────────────────────────────┐
│                    HUB-AND-SPOKE LEXICON ARCHITECTURE                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  CONCEPT:                                                                   │
│  ─────────                                                                  │
│                                                                             │
│  • HUB: Canonical transformation pattern (the abstract "essence")           │
│  • SPOKES: Task-specific adaptations (concrete implementations)             │
│                                                                             │
│  This enables O(log N) retrieval: search hubs first, then explore spokes.   │
│                                                                             │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                                                                       │  │
│  │                           ┌─────────────┐                             │  │
│  │                           │  ROTATION   │                             │  │
│  │                           │    HUB      │                             │  │
│  │                           │             │                             │  │
│  │                           │ Canonical:  │                             │  │
│  │                           │ rot90       │                             │  │
│  │                           └──────┬──────┘                             │  │
│  │              ┌───────────────────┼───────────────────┐                │  │
│  │              │                   │                   │                │  │
│  │              ▼                   ▼                   ▼                │  │
│  │       ┌───────────┐       ┌───────────┐       ┌───────────┐           │  │
│  │       │  SPOKE 1  │       │  SPOKE 2  │       │  SPOKE 3  │           │  │
│  │       │           │       │           │       │           │           │  │
│  │       │ Task: 001 │       │ Task: 047 │       │ Task: 203 │           │  │
│  │       │ rot90     │       │ rot90 +   │       │ FOREACH   │           │  │
│  │       │ (simple)  │       │ recolor   │       │ rot90     │           │  │
│  │       │           │       │           │       │           │           │  │
│  │       └───────────┘       └───────────┘       └───────────┘           │  │
│  │                                                                       │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
│  HIERARCHICAL ORGANIZATION:                                                 │
│  ─────────────────────────────                                              │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │  Level 0: Transform Families (8 families from OTP banks)            │    │
│  │      │                                                              │    │
│  │      ├── MOVEMENT                                                   │    │
│  │      ├── ROTATION                                                   │    │
│  │      ├── SCALING                                                    │    │
│  │      ├── CREATION                                                   │    │
│  │      ├── COLOR                                                      │    │
│  │      ├── STRUCTURE                                                  │    │
│  │      ├── CONDITIONAL                                                │    │
│  │      └── COMPOSITION                                                │    │
│  │                                                                     │    │
│  │  Level 1: Hubs (canonical patterns within each family)              │    │
│  │      │                                                              │    │
│  │      └── ROTATION/                                                  │    │
│  │          ├── rot90_hub                                              │    │
│  │          ├── rot180_hub                                             │    │
│  │          ├── hmirror_hub                                            │    │
│  │          └── vmirror_hub                                            │    │
│  │                                                                     │    │
│  │  Level 2: Spokes (task-specific implementations)                    │    │
│  │      │                                                              │    │
│  │      └── rot90_hub/                                                 │    │
│  │          ├── task_001_spoke                                         │    │
│  │          ├── task_047_spoke                                         │    │
│  │          └── task_203_spoke                                         │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 9.2 Lexicon Operations
┌─────────────────────────────────────────────────────────────────────────────┐
│                            LEXICON OPERATIONS                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  QUERY FLOW (for new task):                                                 │
│  ─────────────────────────────                                              │
│                                                                             │
│      New Task                                                               │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  1. Compute task signature (HDC 8192-D)   │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  2. OTP bank analysis → Family filter     │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  3. Search relevant family hubs           │  ◄── O(log N)            │
│      │     (cosine similarity on hub signatures) │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  4. Retrieve top-k matching hubs          │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  5. Search spokes within matching hubs    │  ◄── Focused search      │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  6. Adapt best spoke to new task          │                          │
│      │     (parameter adjustment, context fit)   │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      Candidate TierDecomposition                                            │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  STORAGE FLOW (after solving task):                                         │
│  ─────────────────────────────────────                                      │
│                                                                             │
│      Solved Task + TierDecomposition                                        │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  1. Compute decomposition signature       │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  2. Find matching hub (or create new)     │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ├──── Match found ────►  Add as new spoke                          │
│          │                                                                  │
│          └──── No match ────────► Create new hub + spoke                    │
│                                                                             │
│      ┌───────────────────────────────────────────┐                          │
│      │  3. Update hub centroid (running average) │                          │
│      └───────────────────────────────────────────┘                          │
│          │                                                                  │
│          ▼                                                                  │
│      ┌───────────────────────────────────────────┐                          │
│      │  4. Index in Merkle tree                  │                          │
│      └───────────────────────────────────────────┘                          │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  SPOKE PROMOTION CRITERIA (Spoke → Hub):                                    │
│  ─────────────────────────────────────────                                  │
│                                                                             │
│      • success_count >= 10 (must solve 10 different tasks)                  │
│      • confidence >= 0.85 (accumulated confidence score)                    │
│      • existing_hubs_in_family >= 3 (ensures family maturity)               │
│      • passes validation against existing hubs (no conflicts)               │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 9.3 Lexicon ↔ 20-Cell Translation

The lexicon bridges solved task decompositions and the 20-cell partitioning system:
┌─────────────────────────────────────────────────────────────────────────────┐
│                      LEXICON ↔ 20-CELL TRANSLATION                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  DIRECTION 1: Solved Task → Cell Activation Profile                         │
│  ────────────────────────────────────────────────────                       │
│                                                                             │
│  When a task is solved, we extract which cells were "active":               │
│                                                                             │
│      TierDecomposition                                                      │
│           │                                                                 │
│           ▼                                                                 │
│      ┌─────────────────────────────────────────────────────────────┐        │
│      │  Analyze atomic_primitive, selectors, roles, forces         │        │
│      │                                                             │        │
│      │  rot90 → activates [S-G] (Shape-Global)                     │        │
│      │  OFCOLOR(3) → activates [C-R] (Color-Regional)              │        │
│      │  containment → activates [T-R] (Topology-Regional)          │        │
│      └─────────────────────────────────────────────────────────────┘        │
│           │                                                                 │
│           ▼                                                                 │
│      Cell Activation Vector: [0, 0, 1, 0, 0, 1, 0, 0, 1, 0, ...]            │
│                                                                             │
│  This profile is stored with the spoke for future matching                  │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  DIRECTION 2: New Task Perception → Lexicon Query                           │
│  ─────────────────────────────────────────────────                          │
│                                                                             │
│  When analyzing a new task, perception provides cell activations:           │
│                                                                             │
│      New Task PIR                                                           │
│           │                                                                 │
│           ▼                                                                 │
│      ┌─────────────────────────────────────────────────────────────┐        │
│      │  Cell activation analysis:                                  │        │
│      │                                                             │        │
│      │  [C-R] = 0.1  (weak color change)                           │        │
│      │  [S-G] = 0.9  (strong shape change)                         │        │
│      │  [G-G] = 0.8  (symmetry detected)                           │        │
│      └─────────────────────────────────────────────────────────────┘        │
│           │                                                                 │
│           ▼                                                                 │
│      Query lexicon for spokes with similar cell profiles                    │
│           │                                                                 │
│           ▼                                                                 │
│      Retrieve: "tasks with high [S-G] and [G-G] activation"                 │
│           │                                                                 │
│           ▼                                                                 │
│      Transfer: Apply their TierDecompositions as candidates                 │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  VALUE: This translation enables the system to:                             │
│  • Find perceptually similar tasks (same cell profile)                      │
│  • Transfer solutions across visually different but structurally similar    │
│    problems                                                                 │
│  • Guide search toward primitives that worked on similar perceptual         │
│    patterns                                                                 │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 10. Merkle Tree Validation & Solution Space

### 10.1 Merkle Tree Structure
┌─────────────────────────────────────────────────────────────────────────────┐
│                    MERKLE TREE VALIDATION SYSTEM                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  PURPOSE:                                                                   │
│  ─────────                                                                  │
│                                                                             │
│  1. AUDIT TRAIL: Cryptographic proof that a solution was derived correctly  │
│  2. SOLUTION SPACE NAVIGATION: Shared structure reveals holographic spaces  │
│  3. CROSS-PARTITION DISCOVERY: Find connections between different task sets │
│                                                                             │
│  TREE STRUCTURE:                                                            │
│  ────────────────                                                           │
│                                                                             │
│                               ┌─────────────┐                               │
│                               │    ROOT     │                               │
│                               │   HASH_R    │                               │
│                               └──────┬──────┘                               │
│                                      │                                      │
│                     ┌────────────────┴───────────────┐                      │
│                     │                                │                      │
│              ┌──────┴─────┐                    ┌─────┴──────┐               │
│              │  FAMILY_0  │                    │  FAMILY_1  │               │
│              │ (MOVEMENT) │                    │ (ROTATION) │               │
│              │  HASH_F0   │                    │  HASH_F1   │               │
│              └─────┬──────┘                    └──────┬─────┘               │
│                    │                                  │                     │
│           ┌────────┴────────┐                ┌────────┴────────┐            │
│           │                 │                │                 │            │
│      ┌────┴──────┐     ┌────┴──────┐    ┌────┴──────┐    ┌─────┴─────┐      │
│      │  HUB_0_0  │     │  HUB_0_1  │    │  HUB_1_0  │    │  HUB_1_1  │      │
│      │(translate)│     │ (gravity) │    │  (rot90)  │    │ (hmirror) │      │
│      │  HASH_H00 │     │  HASH_H01 │    │  HASH_H10 │    │  HASH_H11 │      │
│      └─────┬─────┘     └─────┬─────┘    └─────┬─────┘    └─────┬─────┘      │
│            │                 │                │                │            │
│        ┌───┴───┐         ┌───┴──┐         ┌───┴──┐         ┌───┴───┐        │
│        │       │         │      │         │      │         │       │        │
│      ┌─┴──┐  ┌─┴──┐    ┌─┴──┐ ┌─┴──┐    ┌─┴──┐ ┌─┴──┐    ┌─┴──┐  ┌─┴──┐     │
│      │S_1 │  │S_2 │    │S_3 │ │S_4 │    │S_5 │ │S_6 │    │S_7 │  │S_8 │     │
│      │T001│  │T015│    │T022│ │T089│    │T003│ │T047│    │T012│  │T099│     │
│      └────┘  └────┘    └────┘ └────┘    └────┘ └────┘    └────┘  └────┘     │
│                                                                             │
│  Each leaf (spoke) contains:                                                │
│   • Task ID                                                                 │
│   • TierDecomposition                                                       │
│   • HDC signature                                                           │
│   • Cell activation profile                                                 │
│   • Content hash = SHA256(decomposition + signature)                        │
│                                                                             │
│  Each internal node:                                                        │
│   • Hash = SHA256(left_child_hash + right_child_hash)                       │
│   • Representative signature = avg(child_signatures)                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 10.2 Holographic Space Discovery

The Merkle tree enables discovery of "holographic spaces" — regions of the solution space where multiple tasks share structural patterns despite being in different partitions.┌─────────────────────────────────────────────────────────────────────────────┐
│                    HOLOGRAPHIC SPACE DISCOVERY                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  SCENARIO:                                                                  │
│  ──────────                                                                 │
│                                                                             │
│  New task T_new has high HDC similarity to tasks from DIFFERENT partitions: │
│                                                                             │
│      Task T_new                                                             │
│           │                                                                 │
│           ▼                                                                 │
│      ┌─────────────────────────────────────────┐                            │
│      │  HDC Similarity Search:                 │                            │
│      │                                         │                            │
│      │  T_003 (ROTATION partition):  sim=0.85  │                            │
│      │  T_089 (MOVEMENT partition):  sim=0.82  │                            │
│      │  T_201 (COLOR partition):     sim=0.79  │                            │
│      └─────────────────────────────────────────┘                            │
│                                                                             │
│  These tasks are in different OTP families, but share HDC similarity.       │
│  This indicates a HOLOGRAPHIC SPACE — a shared structural pattern.          │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  DISCOVERY PROCESS:                                                         │
│  ────────────────────                                                       │
│                                                                             │
│    ┌───────────────────────────────────────────────────────────────────┐    │
│    │                                                                   │    │
│    │   T_003 (rot90)      T_089 (gravity)      T_201 (recolor)         │    │
│    │        │                   │                    │                 │    │
│    │        └─────────┬─────────┴────────────────────┘                 │    │
│    │                  │                                                │    │
│    │                  ▼                                                │    │
│    │        ┌─────────────────────┐                                    │    │
│    │        │ SHARED STRUCTURE:   │                                    │    │
│    │        │                     │                                    │    │
│    │        │ • All use FOREACH   │ ◄── Common combinator              │    │
│    │        │ • All have MOBILE   │ ◄── Common role                    │    │
│    │        │ • All use object    │ ◄── Common selector                │    │
│    │        │   segmentation      │                                    │    │
│    │        │                     │                                    │    │
│    │        └─────────────────────┘                                    │    │
│    │                  │                                                │    │
│    │                  ▼                                                │    │
│    │        HOLOGRAPHIC SPACE:                                         │    │
│    │        "Multi-object operations with per-object transforms"       │    │
│    │                                                                   │    │
│    └───────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  SOLUTION SPACE CONSTRAINT:                                                 │
│  ──────────────────────────────                                             │
│                                                                             │
│  The holographic space CONSTRAINS the search for T_new:                     │
│                                                                             │
│      Instead of:  Try all 300+ primitives                                   │
│                                                                             │
│      Do:          Focus on primitives that:                                 │
│                   1. Use FOREACH combinator                                 │
│                   2. Require MOBILE role                                    │
│                   3. Operate on segmented objects                           │
│                                                                             │
│  This converts COMBINATORIAL EXPLOSION into SIMILARITY MAXIMIZATION:        │
│                                                                             │
│      "Which candidate primitive, when tested, best aligns the               │
│       T_new signature with the holographic space?"                          │
│                                                                             │
│  Candidates that INCREASE similarity are prioritized.                       │
│  Candidates that DECREASE similarity are deprioritized.                     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 10.3 Merkle Proof for Audit
┌─────────────────────────────────────────────────────────────────────────────┐
│                    MERKLE PROOF FOR SOLUTION AUDIT                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  To prove that spoke S_5 (task T_003) is a valid member of the lexicon:     │
│                                                                             │
│  PROOF PATH:                                                                │
│                                                                             │
│      S_5 (leaf) → HUB_1_0 → FAMILY_1 → ROOT                                 │
│                                                                             │
│  VERIFICATION:                                                              │
│                                                                             │
│      1. Compute hash(S_5) → h5                                              │
│      2. Get sibling S_6's hash → h6                                         │
│      3. Compute hash(h5 + h6) → should equal HUB_1_0's hash                 │
│      4. Get sibling HUB_1_1's hash                                          │
│      5. Compute hash(HUB_1_0 + HUB_1_1) → should equal FAMILY_1's hash      │
│      6. Get sibling FAMILY_0's hash                                         │
│      7. Compute hash(FAMILY_0 + FAMILY_1) → should equal ROOT's hash        │
│                                                                             │
│  If all verifications pass, the solution is provably in the lexicon.        │
│                                                                             │
│  VALUE:                                                                     │
│  ──────                                                                     │
│   • Tamper detection: Any modification invalidates the proof                │
│   • Efficient updates: Only affected path needs recomputation               │
│   • Audit trail: Can prove when and how a solution was added                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 11. HDC Constraint System

### 11.1 The Holographic Narrowing Process
┌─────────────────────────────────────────────────────────────────────────────┐
│                           HDC CONSTRAINT SYSTEM                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  CORE PRINCIPLE:                                                            │
│  ────────────────                                                           │
│                                                                             │
│  The HDC representation creates a "holographic" space where the task's      │
│  delta encoding and the gestalt-based state space partitioning together     │
│  constrain the search space of candidate primitives.                        │
│                                                                             │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                                                                       │  │
│  │                    CONSTRAINT NARROWING PIPELINE                      │  │
│  │                                                                       │  │
│  │  Stage 1: OTP Bank Elimination                                        │  │
│  │  ────────────────────────────────                                     │  │
│  │                                                                       │  │
│  │      300+ primitives                                                  │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ┌──────────────────────────────────────────────────┐             │  │
│  │      │  Delta encoding → Per-bank activity analysis     │             │  │
│  │      │                                                  │             │  │
│  │      │  Bank 0 (MOVEMENT):    0.05 → ELIMINATE          │             │  │
│  │      │  Bank 1 (ROTATION):    0.89 → KEEP               │             │  │
│  │      │  Bank 2 (SCALING):     0.02 → ELIMINATE          │             │  │
│  │      │  ...                                             │             │  │
│  │      └──────────────────────────────────────────────────┘             │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ~125 primitives (58% eliminated)                                 │  │
│  │                                                                       │  │
│  │  ───────────────────────────────────────────────────────────────────  │  │
│  │                                                                       │  │
│  │  Stage 2: Scale×Lens Cell Filtering                                   │  │
│  │  ─────────────────────────────────────                                │  │
│  │                                                                       │  │
│  │      ~125 primitives                                                  │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ┌──────────────────────────────────────────────────┐             │  │
│  │      │  PIR → Cell activation → Boost registered prims  │             │  │
│  │      │                                                  │             │  │
│  │      │  [S-G] = 0.92 → boost rot90, hmirror, vmirror    │             │  │
│  │      │  [C-R] = 0.10 → slight boost to recolor          │             │  │
│  │      │  [T-R] = 0.30 → moderate boost to fill           │             │  │
│  │      └──────────────────────────────────────────────────┘             │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ~80 prioritized primitives                                       │  │
│  │                                                                       │  │
│  │  ───────────────────────────────────────────────────────────────────  │  │
│  │                                                                       │  │
│  │  Stage 3: Lexicon Holographic Matching                                │  │
│  │  ──────────────────────────────────────                               │  │
│  │                                                                       │  │
│  │      ~80 primitives                                                   │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ┌──────────────────────────────────────────────────┐             │  │
│  │      │  Task signature → Cosine similarity to lexicon   │             │  │
│  │      │                                                  │             │  │
│  │      │  Find similar solved tasks                       │             │  │
│  │      │  Extract their decompositions                    │             │  │
│  │      │  Boost primitives that appear in similar tasks   │             │  │
│  │      │                                                  │             │  │
│  │      │  Holographic space detected:                     │             │  │
│  │      │  "Rotation family with object preservation"      │             │  │
│  │      └──────────────────────────────────────────────────┘             │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ~50 highly-ranked candidates                                     │  │
│  │                                                                       │  │
│  │  ───────────────────────────────────────────────────────────────────  │  │
│  │                                                                       │  │
│  │  Stage 4: Learning Network Adjustments                                │  │
│  │  ──────────────────────────────────────                               │  │
│  │                                                                       │  │
│  │      ~50 candidates                                                   │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      ┌──────────────────────────────────────────────────┐             │  │
│  │      │  UDLA predictions, Censor suppressions,          │             │  │
│  │      │  Story Network guidance                          │             │  │
│  │      │                                                  │             │  │
│  │      │  Temporal: "After detection, often rot90"        │             │  │
│  │      │  Censor: "Suppress upscale (prior failures)"     │             │  │
│  │      │  Story: "Symmetry completion → hmirror"          │             │  │
│  │      └──────────────────────────────────────────────────┘             │  │
│  │            │                                                          │  │
│  │            ▼                                                          │  │
│  │      FINAL: Top 10-20 candidates for synthesis trial                  │  │
│  │                                                                       │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
│  RESULT: 300+ → ~15 candidates (95% reduction in search space)              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 11.2 Similarity Maximization vs. Combinatorial Search
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SIMILARITY MAXIMIZATION                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  TRADITIONAL APPROACH (Combinatorial):                                      │
│  ──────────────────────────────────────                                     │
│                                                                             │
│      For depth in [1, 2, 3, 4]:                                             │
│          For each primitive combination of length depth:                    │
│              Execute and check if correct                                   │
│                                                                             │
│      Complexity: O(P^D) where P=primitives, D=depth                         │
│                  300^4 = 8.1 billion combinations for depth 4               │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  ARC Solution APPROACH (Similarity Maximization):                           │
│  ──────────────────────────────────────                                     │
│                                                                             │
│      1. Compute task signature S_task (8192-D)                              │
│      2. Identify holographic space H from similar solved tasks              │
│      3. For each candidate primitive P:                                     │
│             - Predict result signature S_predicted                          │
│             - Compute similarity: sim(S_predicted, H)                       │
│      4. Rank candidates by similarity                                       │
│      5. Try top candidates first                                            │
│                                                                             │
│      Complexity: O(C × D) where C=candidates (~15), D=depth                 │
│                  15 × 4 = 60 evaluations for depth 4                        │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  MATHEMATICAL FORMULATION:                                                  │
│                                                                             │
│      Objective: argmax_P [ sim(S_task ⊕ P_signature, H) ]                   │
│                                                                             │
│      Where:                                                                 │
│       • S_task = task's delta signature                                     │
│       • P_signature = primitive's contribution to signature                 │
│       • H = holographic space (centroid of similar solved tasks)            │
│       • sim = cosine similarity                                             │
│       • ⊕ = binding operation (multiply and normalize)                      │
│                                                                             │
│  The primitive that MAXIMIZES alignment with the holographic space          │
│  is most likely to be correct.                                              │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 12. Learning Networks Architecture

### 12.1 UDLA: Unified Dimensional Learning Architecture
┌─────────────────────────────────────────────────────────────────────────────┐
│                    UDLA: UNIFIED DIMENSIONAL LEARNING                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ARCHITECTURE:                                                              │
│  ─────────────                                                              │
│                                                                             │
│      ┌─────────────────────────────────────────────────────────────────┐    │
│      │                                                                 │    │
│      │   ┌───────────────┐   ┌───────────────┐   ┌───────────────┐     │    │
│      │   │   TEMPORAL    │   │    SPATIAL    │   │   FIDELITY    │     │    │
│      │   │   DIMENSION   │   │   DIMENSION   │   │   DIMENSION   │     │    │
│      │   │               │   │               │   │               │     │    │
│      │   │ "What follows │   │ "What works   │   │ "What params  │     │    │
│      │   │  what?"       │   │  on this      │   │  work here?"  │     │    │
│      │   │               │   │  structure?"  │   │               │     │    │
│      │   └───────┬───────┘   └───────┬───────┘   └───────┬───────┘     │    │
│      │           │                   │                   │             │    │
│      │           └─────────┬─────────┴─────────┬─────────┘             │    │
│      │                     │                   │                       │    │
│      │                     ▼                   ▼                       │    │
│      │           ┌─────────────────────────────────────┐               │    │
│      │           │           CROSS DIMENSION           │               │    │
│      │           │                                     │               │    │
│      │           │   Aggregates predictions from all   │               │    │
│      │           │   dimensions with learned weights   │               │    │
│      │           │                                     │               │    │
│      │           │   prediction = Σ w_i × dim_i_pred   │               │    │
│      │           └─────────────────────────────────────┘               │    │
│      │                                                                 │    │
│      └─────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  TEMPORAL DIMENSION:                                                        │
│  ────────────────────                                                       │
│                                                                             │
│  Learns primitive sequences: P(next_primitive | current_primitive, context) │
│                                                                             │
│      Transition Matrix:                                                     │
│      ┌────────────┬─────────┬─────────┬─────────┬─────────┐                 │
│      │            │ rot90   │ hmirror │ recolor │ fill    │                 │
│      ├────────────┼─────────┼─────────┼─────────┼─────────┤                 │
│      │ detection  │  0.35   │  0.25   │  0.15   │  0.20   │                 │
│      │ rot90      │  0.05   │  0.10   │  0.30   │  0.40   │                 │
│      │ hmirror    │  0.10   │  0.05   │  0.35   │  0.35   │                 │
│      │ ...        │  ...    │  ...    │  ...    │  ...    │                 │
│      └────────────┴─────────┴─────────┴─────────┴─────────┘                 │
│                                                                             │
│  SPATIAL DIMENSION:                                                         │
│  ───────────────────                                                        │
│                                                                             │
│  Learns grid structure → primitive mapping:                                 │
│                                                                             │
│      Input features:                                                        │
│       • Grid size (bucketed: S/M/L)                                         │
│       • Object count                                                        │
│       • Symmetry type                                                       │
│       • Color complexity                                                    │
│                                                                             │
│      Output: Probability distribution over primitives                       │
│                                                                             │
│  FIDELITY DIMENSION:                                                        │
│  ────────────────────                                                       │
│                                                                             │
│  Learns task-specific parameter adjustments:                                │
│                                                                             │
│      For each (task_archetype, primitive) pair:                             │
│       • Track which parameter settings succeeded                            │
│       • Learn default values that work for similar tasks                    │
│       • Adjust based on PIR features                                        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 12.2 Society of Mind (Agency Architecture)
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SOCIETY OF MIND: AGENCY ARCHITECTURE                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Replaces flat voting with hierarchical deliberation:                       │
│                                                                             │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                       PERCEPTUAL AGENCY (30%)                         │  │
│  │  ─────────────────────────────────────────────                        │  │
│  │                                                                       │  │
│  │  Agents:                                                              │  │
│  │   • Segmentation Agent:  Interprets object boundaries                 │  │
│  │   • Containment Agent:   Detects nested structures                    │  │
│  │   • Symmetry Agent:      Identifies symmetry patterns                 │  │
│  │   • Noise Agent:         Distinguishes signal from noise              │  │
│  │                                                                       │  │
│  │  Output: PIR-based recommendations + cross-agency messages            │  │
│  │                                                                       │  │
│  │  Example message:                                                     │  │
│  │  {sender: PERCEPTUAL, type: "interpretation",                         │  │
│  │   content: {objects: 3, containment: true, symmetry: "horizontal"}}   │  │
│  │                                                                       │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                    │                                        │
│                                    ▼ broadcasts                             │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                    TRANSFORMATION AGENCY (40%)                        │  │
│  │  ─────────────────────────────────────────────                        │  │
│  │                                                                       │  │
│  │  Sub-agencies:                                                        │  │
│  │   • Geometric Sub-agency:   Rotation, mirror, translation             │  │
│  │   • Color Sub-agency:       Recolor, swap, fill                       │  │
│  │   • Scaling Sub-agency:     Resize, crop, tile                        │  │
│  │   • Composition Sub-agency: Sequences, conditions                     │  │
│  │                                                                       │  │
│  │  Role: Propose transformations based on perceptual interpretation     │  │
│  │                                                                       │  │
│  │  Example: Receives "symmetry: horizontal"                             │  │
│  │           → Geometric sub-agency boosts HMIRROR by 0.3                │  │
│  │                                                                       │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                    │                                        │
│                                    ▼                                        │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                         META AGENCY (30%)                             │  │
│  │  ─────────────────────────────────────────                            │  │
│  │                                                                       │  │
│  │  Networks:                                                            │  │
│  │   • Story Network:   Applies narrative templates                      │  │
│  │   • Censor Network:  Enforces suppressions                            │  │
│  │   • Compass:         Trajectory-based routing                         │  │
│  │                                                                       │  │
│  │  Role: Coordinate, apply high-level guidance, enforce constraints     │  │
│  │                                                                       │  │
│  │  Example: Story "containment_fill" active                             │  │
│  │           → Boost FILL_INTERIOR by 0.4                                │  │
│  │           Censor on UPSCALE in this context                           │  │
│  │           → Suppress UPSCALE by 0.7                                   │  │
│  │                                                                       │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                    │                                        │
│                                    ▼                                        │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                          AGGREGATION                                  │  │
│  │  ─────────────────────────────────────                                │  │
│  │                                                                       │  │
│  │  Weights: Perceptual 30%, Transformation 40%, Meta 30%                │  │
│  │                                                                       │  │
│  │  Final score = 0.3 × perceptual_boost                                 │  │
│  │              + 0.4 × transformation_boost                             │  │
│  │              + 0.3 × meta_adjustment                                  │  │
│  │                                                                       │  │
│  │  Apply all constraints (Meta agency can VETO)                         │  │
│  │                                                                       │  │
│  │  Output: Ranked primitive recommendations                             │  │
│  │                                                                       │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 12.3 Censor Network (Negative Learning)┌─────────────────────────────────────────────────────────────────────────────┐
│                    CENSOR NETWORK: NEGATIVE LEARNING                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  PURPOSE: Learn what NOT to do from failures                                │
│                                                                             │
│  THREE CENSOR TYPES:                                                        │
│  ────────────────────                                                       │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  1. PERCEPTUAL CENSORS                                              │    │
│  │     ──────────────────                                              │    │
│  │                                                                     │    │
│  │     Key: (pir_signature, primitive) → suppression_weight            │    │
│  │                                                                     │    │
│  │     Example: "If PIR shows no containment, suppress FILL_INTERIOR"  │    │
│  │                                                                     │    │
│  │     Entry: (no_containment_sig, FILL_INTERIOR) → 0.45               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  2. SEQUENTIAL CENSORS                                              │    │
│  │     ───────────────────                                             │    │
│  │                                                                     │    │
│  │     Key: (last_primitive, candidate) → suppression_weight           │    │
│  │                                                                     │    │
│  │     Example: "After UPSCALE, don't immediately try DOWNSCALE"       │    │
│  │                                                                     │    │
│  │     Entry: (UPSCALE, DOWNSCALE) → 0.80                              │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  3. OUTCOME CENSORS                                                 │    │
│  │     ───────────────                                                 │    │
│  │                                                                     │    │
│  │     Key: (archetype, primitive) → suppression_weight                │    │
│  │                                                                     │    │
│  │     Example: "For symmetry-type tasks, PARTITION rarely works"      │    │
│  │                                                                     │    │
│  │     Entry: (symmetry_archetype, PARTITION) → 0.65                   │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  LEARNING DYNAMICS:                                                         │
│  ───────────────────                                                        │
│                                                                             │
│   • Failures STRENGTHEN censors (increase suppression)                      │
│   • Successes WEAKEN censors (decrease suppression)                         │
│   • Activation threshold: 3 failures before censor activates                │
│   • Max suppression: 0.95 (never 100% — always a chance)                    │
│   • Generalization: After 5+ failures across contexts → abstract censor     │
│                                                                             │
│  UPDATE RULE:                                                               │
│  ────────────                                                               │
│                                                                             │
│      On failure:                                                            │
│          censor[(context, primitive)].count += 1                            │
│          if count >= THRESHOLD:                                             │
│              suppression = min(0.95, base_rate × sqrt(count))               │
│                                                                             │
│      On success:                                                            │
│          censor[(context, primitive)].count = max(0, count - 2)             │
│          suppression *= 0.8                                                 │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 12.4 Story Network (Narrative Intelligence)┌─────────────────────────────────────────────────────────────────────────────┐
│                    STORY NETWORK: NARRATIVE TEMPLATES                       │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  PURPOSE: Map perceptual patterns to transformation narratives              │
│                                                                             │
│  BUILT-IN STORIES:                                                          │
│  ──────────────────                                                         │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  CONTAINMENT_FILL                                                   │    │
│  │  ──────────────────                                                 │    │
│  │                                                                     │    │
│  │  Trigger:  has_containment=true, containment_depth > 0              │    │
│  │                                                                     │    │
│  │  Plot:     PERCEIVE:DETECT_CONTAINMENT                              │    │
│  │            → IDENTIFY:inner_region                                  │    │
│  │            → TRANSFORM:FILL_INTERIOR                                │    │
│  │            → VERIFY:containment_preserved                           │    │
│  │                                                                     │    │
│  │  Anti-patterns: FILL_EXTERIOR, DELETE_BOUNDARY                      │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  SYMMETRY_COMPLETION                                                │    │
│  │  ─────────────────────                                              │    │
│  │                                                                     │    │
│  │  Trigger:  has_partial_symmetry=true, symmetry_confidence > 0.6     │    │
│  │                                                                     │    │
│  │  Plot:     PERCEIVE:DETECT_SYMMETRY                                 │    │
│  │            → IDENTIFY:missing_region                                │    │
│  │            → TRANSFORM:MIRROR_AND_OVERLAY                           │    │
│  │            → VERIFY:symmetry_complete                               │    │
│  │                                                                     │    │
│  │  Variations: horizontal, vertical, diagonal, point                  │    │
│  │  Anti-patterns: BREAK_SYMMETRY, ASYMMETRIC_FILL                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  NOISE_REMOVAL                                                      │    │
│  │  ─────────────                                                      │    │
│  │                                                                     │    │
│  │  Trigger:  noise_ratio > 0.1, has_structure=true                    │    │
│  │                                                                     │    │
│  │  Plot:     PERCEIVE:DETECT_NOISE                                    │    │
│  │            → IDENTIFY:noise_pixels                                  │    │
│  │            → TRANSFORM:REMOVE_NOISE                                 │    │
│  │            → VERIFY:structure_preserved                             │    │
│  │                                                                     │    │
│  │  Variations: delete_noise, recolor_to_background, smooth            │    │
│  │  Anti-patterns: AMPLIFY_NOISE, TRANSFORM_NOISE_AS_SIGNAL            │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  Additional stories: PATTERN_PROPAGATION, OBJECT_TRANSFORM,                 │
│                      BOUNDARY_TRACE, GRAVITY_SETTLE, COLOR_SWAP             │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  STORY MATCHING:                                                            │
│  ────────────────                                                           │
│                                                                             │
│      1. Evaluate trigger match (PIR features → trigger features)            │
│      2. Check delta alignment (delta vector similarity to story)            │
│      3. Boost by historical success rate                                    │
│      4. Return top 3 stories with confidence scores                         │
│                                                                             │
│  STORY GUIDANCE:                                                            │
│  ───────────────                                                            │
│                                                                             │
│      • Plot provides decomposition hints (what to try)                      │
│      • Anti-patterns feed into Censor Network (what to avoid)               │
│      • Variations suggest alternative implementations                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 12.5 Two-Tiered Decay System
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TWO-TIERED DECAY: MEMORY PRESERVATION                    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  PRINCIPLE: Memory should NEVER fully decay                                 │
│  ──────────────────────────────────────────                                 │
│                                                                             │
│  Rare-but-valid patterns must be preserved indefinitely.                    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │  TIER 1: EXPONENTIAL DECAY (Recent Learning)                        │    │
│  │  ──────────────────────────────────────────────                     │    │
│  │                                                                     │    │
│  │  • Rate: 3% per epoch (0.97 multiplier)                             │    │
│  │  • Range: 1.0 → 0.8                                                 │    │
│  │  • Purpose: Recent successes decay quickly to allow adaptation      │    │
│  │                                                                     │    │
│  │  Weight after N epochs: max(1.0 × 0.97^N, 0.8)                      │    │
│  │                                                                     │    │
│  │  Example: 1.0 → 0.97 → 0.94 → 0.91 → ... → 0.8 (stops at floor)     │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                      │                                      │
│                                      │ when weight reaches 0.8              │
│                                      ▼                                      │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │  TIER 2: LINEAR DECAY (Mature Knowledge)                            │    │
│  │  ───────────────────────────────────────                            │    │
│  │                                                                     │    │
│  │  • Rate: 0.1% every 10 epochs                                       │    │
│  │  • Range: 0.8 → 0.4 (HARD FLOOR)                                    │    │
│  │  • Purpose: Gradual forgetting of infrequently used patterns        │    │
│  │                                                                     │    │
│  │  CRITICAL: Weight NEVER goes below 0.4                              │    │
│  │  This ensures crystallized knowledge persists indefinitely          │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  VISUALIZATION:                                                             │
│                                                                             │
│      Weight                                                                 │
│        │                                                                    │
│    1.0 ┤ ○                                                                  │
│        │  ╲                                                                 │
│    0.9 ┤   ╲ ← Tier 1: Exponential                                          │
│        │    ╲                                                               │
│    0.8 ┤─────●──────────────────────────────────────────────                │
│        │      ╲                                                             │
│    0.7 ┤       ╲                                                            │
│        │        ╲ ← Tier 2: Linear                                          │
│    0.6 ┤         ╲                                                          │
│        │          ╲                                                         │
│    0.5 ┤           ╲                                                        │
│        │            ╲                                                       │
│    0.4 ┤─────────────●════════════════════════════════════ ← HARD FLOOR     │
│        │                                                                    │
│    0.0 ┼──────────────────────────────────────────────────▶ Epochs          │
│        0    10   20   30   40   50  ...                                     │
│                                                                             │
│  ADAPTIVE DECAY:                                                            │
│  ───────────────                                                            │
│                                                                             │
│   • High variance in performance → Slower decay (preserve learning)         │
│   • Low variance + high accuracy → Faster decay (more flexibility)          │
│   • Low accuracy → Very slow decay (don't lose knowledge)                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 12.6 Tiered Network Architecture Summary
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TIERED NETWORK ORGANIZATION                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  TIER A: REACTIVE (O(1) Response)                                           │
│  ─────────────────────────────────                                          │
│   • Censor Network:     Suppression lookup by context                       │
│   • Fix Registry:       Error → Fix mapping (antibodies)                    │
│   • RED ALERT:          Pattern → Solution mapping                          │
│                                                                             │
│  TIER B: SEQUENTIAL (Within-Decomposition Patterns)                         │
│  ──────────────────────────────────────────────────                         │
│   • Sequence Network:     P(next_prim | current_prim, context)              │
│   • Cross-Scale Network:  P(next_scale | current_scale, primitive)          │
│   • Color Network:        Color swap Hebbian weights                        │
│                                                                             │
│  TIER C: STRUCTURAL (Cross-Decomposition Memory)                            │
│  ────────────────────────────────────────────────                           │
│   • K-Lines:          Primitive co-occurrence clusters                      │
│   • Hub Registry:     Complete decomposition storage                        │
│   • Spoke Registry:   Adaptation patterns                                   │
│   • Primitive Stats:  Scale×Lens success/failure tracking                   │
│                                                                             │
│  TIER D: ORCHESTRATION (Meta-Coordination)                                  │
│  ─────────────────────────────────────────                                  │
│   • Story Network:    Narrative template matching                           │
│   • Agency Weights:   Expert voting calibration                             │
│   • Compass:          Trajectory-based routing                              │
│                                                                             │
│  INTERACTION FLOW:                                                          │
│                                                                             │
│      Tier D (Story)     →  provides narrative guidance                      │
│           ↓                                                                 │
│      Tier C (K-Lines)   →  provides structural templates                    │
│           ↓                                                                 │
│      Tier B (Sequence)  →  provides transition probabilities                │
│           ↓                                                                 │
│      Tier A (Censors)   →  provides instant O(1) suppressions               │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

## 13. Task Solution System

### 13.1 Complete Solution Pipeline
┌─────────────────────────────────────────────────────────────────────────────┐
│                    TASK SOLUTION SYSTEM: COMPLETE PIPELINE                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                           TASK INPUT                                        │
│                               │                                             │
│                               ▼                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 1: PERCEPTUAL INTERPRETATION RECORD (PIR)                    │    │
│  │  ─────────────────────────────────────────────────                  │    │
│  │                                                                     │    │
│  │  Extract:                                                           │    │
│  │   • Background detection (exclusion-based)                          │    │
│  │   • Object segmentation                                             │    │
│  │   • Containment relations                                           │    │
│  │   • Symmetry detection                                              │    │
│  │   • Noise analysis                                                  │    │
│  │   • Gestalt features                                                │    │
│  │                                                                     │    │
│  │  Output: Complete PIR structure                                     │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 2: RED ALERT CHECK                                           │    │
│  │  ─────────────────────────────                                      │    │
│  │                                                                     │    │
│  │  High-confidence pattern matching (12 patterns):                    │    │
│  │                                                                     │    │
│  │  ┌──────────────────┬───────────────────────────────────────────┐   │    │
│  │  │ Pattern          │ Solution                                  │   │    │
│  │  ├──────────────────┼───────────────────────────────────────────┤   │    │
│  │  │ Color Mapping    │ recolor(from, to)                         │   │    │
│  │  │ Rotation         │ rot90/180/270                             │   │    │
│  │  │ Mirror           │ flip_h/flip_v                             │   │    │
│  │  │ Periodicity      │ tile/repeat                               │   │    │
│  │  │ Gravity          │ gravity_drop                              │   │    │
│  │  │ Fill             │ flood_fill                                │   │    │
│  │  │ Slide            │ slide_to_edge                             │   │    │
│  │  │ Crop             │ crop_to_content                           │   │    │
│  │  │ Upscale          │ upscale(factor)                           │   │    │
│  │  │ Downscale        │ downscale(factor)                         │   │    │
│  │  │ Outline          │ draw_outline                              │   │    │
│  │  │ Delete Noise     │ remove_noise                              │   │    │
│  │  └──────────────────┴───────────────────────────────────────────┘   │    │
│  │                                                                     │    │
│  │  If pattern detected with confidence > 0.85:                        │    │
│  │      → BYPASS search, return O(1) solution                          │    │
│  │                                                                     │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                     NO RED ALERT  │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 3: HDC ENCODING & OTP ROUTING                                │    │
│  │  ──────────────────────────────────────                             │    │
│  │                                                                     │    │
│  │  1. Compute delta encoding: delta = encode(output) - encode(input)  │    │
│  │  2. Analyze per-bank activity                                       │    │
│  │  3. Eliminate silent banks (activity < 0.1)                         │    │
│  │  4. Apply minority channel boost (sparse banks get 1.3× boost)      │    │
│  │                                                                     │    │
│  │  Result: ~58% search space eliminated                               │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 4: LEXICON LOOKUP                                            │    │
│  │  ────────────────────────                                           │    │
│  │                                                                     │    │
│  │  Check if task is "previously seen":                                │    │
│  │                                                                     │    │
│  │  1. Compute task signature                                          │    │
│  │  2. Search lexicon for similarity > 0.90                            │    │
│  │                                                                     │    │
│  │  If MATCH FOUND:                                                    │    │
│  │      → Retrieve stored TierDecomposition                            │    │
│  │      → Adapt parameters to new task                                 │    │
│  │      → Execute and verify                                           │    │
│  │                                                                     │    │
│  │  If NO MATCH:                                                       │    │
│  │      → Proceed to naive synthesis                                   │    │
│  │                                                                     │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                     NAIVE TASK    │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 5: HDC-BASED SEARCH SPACE NARROWING                          │    │
│  │  ──────────────────────────────────────────                         │    │
│  │                                                                     │    │
│  │  1. Cell activation analysis (20 cells)                             │    │
│  │  2. UDLA predictions (temporal, spatial, fidelity)                  │    │
│  │  3. Story Network matching                                          │    │
│  │  4. Censor suppressions                                             │    │
│  │  5. Holographic space identification                                │    │
│  │                                                                     │    │
│  │  Result: Top 10-20 candidate primitives ranked by score             │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│                                   ▼                                         │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │  STAGE 6: SYNTHESIS TRIALS                                          │    │
│  │  ──────────────────────────                                         │    │
│  │                                                                     │    │
│  │  For each candidate decomposition (ranked by score):                │    │
│  │      1. Tier validation (fast rejection of invalid)                 │    │
│  │      2. Execute on input                                            │    │
│  │      3. Compare result to expected output                           │    │
│  │      4. If match → SOLUTION FOUND                                   │    │
│  │      5. If near-miss → Record for analysis                          │    │
│  │      6. If fail → Record for learning                               │    │
│  │                                                                     │    │
│  │  Physics constraints applied during scoring:                        │    │
│  │   • OBJECT_COHESION: Connected pixels stay connected                │    │
│  │   • OBJECT_PERSISTENCE: Objects don't appear/disappear              │    │
│  │   • CONTACT_MECHANICS: Objects interact through adjacency           │    │
│  │   • CONTAINMENT_PRESERVATION: Nesting preserved                     │    │
│  │   • OCCLUSION_ORDERING: Hidden objects stay hidden                  │    │
│  │                                                                     │    │
│  └────────────────────────────────┬────────────────────────────────────┘    │
│                                   │                                         │
│              ┌────────────────────┼────────────────────┐                    │
│              │                    │                    │                    │
│              ▼                    ▼                    ▼                    │
│         SOLUTION             NEAR-MISS              FAILURE                 │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘

### 13.2 Near-Miss System
┌──────────────────────────────────────────────────────────────────────────────┐
│                    NEAR-MISS ANALYSIS SYSTEM                                 │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  DEFINITION: A near-miss is when the transformation is ALMOST correct        │
│              (pixel accuracy 70-95%, or correct structure with wrong params) │
│                                                                              │
│  DETECTION:                                                                  │
│  ───────────                                                                 │
│                                                                              │
│      Result vs Expected comparison:                                          │
│                                                                              │
│      1. Pixel accuracy: count(matching_pixels) / total_pixels                │
│      2. Structural match: object count, positions, shapes similar?           │
│      3. Bank-specific HDC: which transformation families are close?          │
│                                                                              │
│      Near-miss criteria:                                                     │
│       • Pixel accuracy in [0.70, 0.95], OR                                   │
│       • Max bank similarity > 0.85 with pixel accuracy < 0.95                │
│                                                                              │
│  ─────────────────────────────────────────────────────────────────────────   │
│                                                                              │
│  BANK-SPECIFIC NEAR-MISS DETECTION:                                          │
│  ────────────────────────────────────                                        │
│                                                                              │
│      For each of 8 HDC banks:                                                │
│          bank_sim[i] = cosine(result_delta[bank_i], expected_delta[bank_i])  │
│                                                                              │
│      IF max(bank_sim) > 0.85 AND pixel_accuracy < 0.95:                      │
│          → "Right transformation FAMILY, wrong PARAMETERS"                   │
│                                                                              │
│      Example:                                                                │
│          MOVEMENT bank similarity = 0.92                                     │
│          Pixel accuracy = 65%                                                │
│          → Suggests: Try gravity_up, slide_left, translate_by_vector         │
│                      (same family, different variant)                        │
│                                                                              │
│  ─────────────────────────────────────────────────────────────────────────   │
│                                                                              │
│  NEAR-MISS RESOLUTION STRATEGIES:                                            │
│  ─────────────────────────────────                                           │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐     │
│  │                                                                     │     │
│  │  Strategy 1: PARAMETER ADJUSTMENT                                   │     │
│  │  ──────────────────────────────                                     │     │
│  │                                                                     │     │
│  │  Same primitive, different parameters:                              │     │
│  │   • translate(dx=1) → translate(dx=2)                               │     │
│  │   • recolor(from=3, to=5) → recolor(from=3, to=7)                   │     │
│  │   • crop(margin=1) → crop(margin=0)                                 │     │
│  │                                                                     │     │
│  └─────────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐     │
│  │                                                                     │     │
│  │  Strategy 2: VARIANT SUBSTITUTION                                   │     │
│  │  ─────────────────────────────                                      │     │
│  │                                                                     │     │
│  │  Same family, different primitive:                                  │     │
│  │   • gravity_down → gravity_up                                       │     │
│  │   • hmirror → vmirror                                               │     │
│  │   • rot90 → rot270                                                  │     │
│  │                                                                     │     │
│  └─────────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐     │
│  │                                                                     │     │
│  │  Strategy 3: SELECTOR REFINEMENT                                    │     │
│  │  ───────────────────────────────                                    │     │
│  │                                                                     │     │
│  │  Same transform, different selection:                               │     │
│  │   • ALL_OBJECTS → LARGEST_ONLY                                      │     │
│  │   • OFCOLOR(3) → OFCOLOR(3) AND NOT AT_EDGE                         │     │
│  │   • OBJECTS → OBJECTS EXCEPT BACKGROUND                             │     │
│  │                                                                     │     │
│  └─────────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  ┌─────────────────────────────────────────────────────────────────────┐     │
│  │                                                                     │     │
│  │  Strategy 4: COMBINATOR ADDITION                                    │     │
│  │  ────────────────────────────                                       │     │
│  │                                                                     │     │
│  │  Add missing composition:                                           │     │
│  │   • gravity → UNTIL_STABLE(gravity)                                 │     │
│  │   • recolor → FOREACH(objects, recolor)                             │     │
│  │   • translate → REPEAT(3, translate)                                │     │
│  │                                                                     │     │
│  └─────────────────────────────────────────────────────────────────────┘     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### 13.3 Novel Primitive Generation System

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    NOVEL PRIMITIVE GENERATION                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  When standard primitives fail and near-miss analysis is exhausted,         │
│  the system attempts to GENERATE new primitives by composition.             │
│                                                                             │
│  GENERATION STRATEGIES:                                                     │
│  ────────────────────────                                                   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │  Strategy 1: PRIMITIVE CHAINING                                     │    │
│  │  ──────────────────────────────                                     │    │
│  │                                                                     │    │
│  │  Combine 2-3 atomic primitives:                                     │    │
│  │                                                                     │    │
│  │      If task needs: "rotate AND recolor"                            │    │
│  │      Generate: CHAIN([rot90, recolor(3, 5)])                        │    │
│  │                                                                     │    │
│  │  HDC-guided selection:                                              │    │
│  │   • Identify top-k active banks                                     │    │
│  │   • Select one primitive from each active bank                      │    │
│  │   • Combine in order of bank importance                             │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │  Strategy 2: FORCE INSTANTIATION                                    │    │
│  │  ───────────────────────────────                                    │    │
│  │                                                                     │    │
│  │  Create new force-based primitive:                                  │    │
│  │                                                                     │    │
│  │      Detect: Objects moving toward specific point                   │    │
│  │      Generate: ATTRACT with inferred ATTRACTOR                      │    │
│  │                                                                     │    │
│  │      Detect: Objects spreading from center                          │    │
│  │      Generate: PROPAGATE with inferred SOURCE                       │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                                                                     │    │
│  │  Strategy 3: CONDITIONAL SYNTHESIS                                  │    │
│  │  ─────────────────────────────────                                  │    │
│  │                                                                     │    │
│  │  Create condition-based primitive:                                  │    │
│  │                                                                     │    │
│  │      If different objects transformed differently:                  │    │
│  │      Generate: IF_THEN_ELSE(condition, transform_A, transform_B)    │    │
│  │                                                                     │    │
│  │      Example:                                                       │    │
│  │          IF object.color == 3 THEN recolor(3, 5)                    │    │
│  │          ELSE recolor(object.color, 0)                              │    │
│  │                                                                     │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  VALIDATION OF NOVEL PRIMITIVES:                                            │
│  ─────────────────────────────────                                          │
│                                                                             │
│      Generated primitive must:                                              │
│       1. Pass tier validation                                               │
│       2. Solve at least one teaching pair correctly                         │
│       3. Generalize to other teaching pairs                                 │
│                                                                             │
│      If validated:                                                          │
│       • Add to experimental primitives registry                             │
│       • Track success rate                                                  │
│       • Promote to main registry after 5+ successes                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 14. Dreaming System

### 14.1 Offline Consolidation

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    DREAMING SYSTEM: OFFLINE CONSOLIDATION                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  PURPOSE:                                                                   │
│  ─────────                                                                  │
│                                                                             │
│  The dreaming system operates during idle periods to:                       │
│   1. Consolidate learned patterns                                           │
│   2. Explore perturbations of successful solutions                          │
│   3. Synthesize new skills from existing knowledge                          │
│   4. Prune and optimize network weights                                     │
│                                                                             │
│  ─────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  PHASE 1: PATTERN CONSOLIDATION                                             │
│  ────────────────────────────────                                           │
│                                                                             │
│      ┌─────────────────────────────────────────────────────────────────┐    │
│      │                                                                 │    │
│      │  For each recently solved task:                                 │    │
│      │                                                                 │    │
│      │  1. Extract TierDecomposition                                   │    │
│      │  2. Identify similar decompositions in lexicon                  │    │
│      │  3. Compute hub centroid update                                 │    │
│      │  4. Strengthen shared patterns (K-lines)                        │    │
│      │  5. Update UDLA transition probabilities                        │    │
│      │                                                                 │    │
│      │  Result: Patterns become more robust and generalizable          │    │
│      │                                                                 │    │
│      └─────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  PHASE 2: PERTURBATION EXPLORATION                                          │
│  ─────────────────────────────────                                          │
│                                                                             │
│      ┌─────────────────────────────────────────────────────────────────┐    │
│      │                                                                 │    │
│      │  For each successful solution:                                  │    │
│      │                                                                 │    │
│      │  1. Generate N perturbations:                                   │    │
│      │      • Parameter variations (±10%, ±20%)                        │    │
│      │      • Selector alternatives (LARGEST → SMALLEST)               │    │
│      │      • Combinator modifications (CHAIN → COMPOSE)               │    │
│      │                                                                 │    │
│      │  2. Test each perturbation on original task                     │    │
│      │  3. Record which perturbations still solve correctly            │    │
│      │  4. Store as "equivalence class" for transfer                   │    │
│      │                                                                 │    │
│      │  Result: Discover solution space structure                      │    │
│      │                                                                 │    │
│      └─────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  PHASE 3: SKILL SYNTHESIS                                                   │
│  ─────────────────────────                                                  │
│                                                                             │
│      ┌─────────────────────────────────────────────────────────────────┐    │
│      │                                                                 │    │
│      │  Identify recurring sub-patterns across decompositions:         │    │
│      │                                                                 │    │
│      │  1. Analyze all spokes in each hub                              │    │
│      │  2. Find common subsequences                                    │    │
│      │  3. Abstract into reusable "skill blocks"                       │    │
│      │                                                                 │    │
│      │  Example:                                                       │    │
│      │      Pattern: DETECT_OBJECTS → FOREACH → transform              │    │
│      │      Skill: "per_object_transform" macro                        │    │
│      │                                                                 │    │
│      │  Result: Higher-level primitives emerge automatically           │    │
│      │                                                                 │    │
│      └─────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  PHASE 4: NETWORK OPTIMIZATION                                              │
│  ────────────────────────────                                               │
│                                                                             │
│      ┌─────────────────────────────────────────────────────────────────┐    │
│      │                                                                 │    │
│      │  1. Apply two-tiered decay to all weights                       │    │
│      │  2. Prune censor entries with count < activation threshold      │    │
│      │  3. Merge similar hub entries (cosine > 0.95)                   │    │
│      │  4. Recompute Merkle tree hashes                                │    │
│      │  5. Compact lexicon storage                                     │    │
│      │                                                                 │    │
│      │  Result: Efficient memory utilization                           │    │
│      │                                                                 │    │
│      └─────────────────────────────────────────────────────────────────┘    │
│                                                                             │
│  DREAMING SCHEDULE:                                                         │
│  ───────────────────                                                        │
│                                                                             │
│   • Phase 1: After every 10 solved tasks                                    │
│   • Phase 2: After every 50 solved tasks                                    │
│   • Phase 3: After every 100 solved tasks                                   │
│   • Phase 4: After every epoch (full teaching pass)                         │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 14.2 Dreaming System Flow Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    DREAMING SYSTEM: COMPLETE FLOW                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│                         IDLE TRIGGER                                        │
│                              │                                              │
│                              ▼                                              │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                     PHASE 1: CONSOLIDATION                            │  │
│  │                                                                       │  │
│  │  Recent Solutions ──► Extract Patterns ──► Update Hub Centroids       │  │
│  │         │                                          │                  │  │
│  │         └──────────► Strengthen K-Lines ◄──────────┘                  │  │
│  │                              │                                        │  │
│  │                              ▼                                        │  │
│  │                    Update UDLA Networks                               │  │
│  └───────────────────────────────┬───────────────────────────────────────┘  │
│                                  │                                          │
│                                  ▼                                          │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                     PHASE 2: PERTURBATION                             │  │
│  │                                                                       │  │
│  │  ┌─────────────┐     ┌─────────────┐     ┌─────────────┐              │  │
│  │  │  Solution   │ ──► │  Generate   │ ──► │   Test      │              │  │
│  │  │             │     │  Variants   │     │  Variants   │              │  │
│  │  └─────────────┘     └─────────────┘     └──────┬──────┘              │  │
│  │                                                 │                     │  │
│  │                                                 ▼                     │  │
│  │                              ┌─────────────────────────────┐          │  │
│  │                              │  Record Equivalence Classes │          │  │
│  │                              └─────────────────────────────┘          │  │
│  └───────────────────────────────┬───────────────────────────────────────┘  │
│                                  │                                          │
│                                  ▼                                          │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                     PHASE 3: SKILL SYNTHESIS                          │  │
│  │                                                                       │  │
│  │  All Spokes ──► Find Common Subsequences ──► Abstract to Skill Blocks │  │
│  │                                                       │               │  │
│  │                                                       ▼               │  │
│  │                              ┌─────────────────────────────────┐      │  │
│  │                              │  Register New Macro Primitives  │      │  │
│  │                              └─────────────────────────────────┘      │  │
│  └───────────────────────────────┬───────────────────────────────────────┘  │
│                                  │                                          │
│                                  ▼                                          │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │                     PHASE 4: OPTIMIZATION                             │  │
│  │                                                                       │  │
│  │  Apply Decay ──► Prune Censors ──► Merge Hubs ──► Recompute Merkle    │  │
│  │                                                          │            │  │
│  │                                                          ▼            │  │
│  │                              ┌─────────────────────────────────┐      │  │
│  │                              │     Compact & Save State        │      │  │
│  │                              └─────────────────────────────────┘      │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 15. Complete Integration Flow

### 15.1 End-to-End Cycle Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                 COMPLETE INTEGRATION: THE ARC Solution CYCLE                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  This diagram shows how ALL components work together in a single cycle:     │
│                                                                             │
│  ═══════════════════════════════════════════════════════════════════════    │
│                                                                             │
│                              NEW TASK                                       │
│                                 │                                           │
│                                 ▼                                           │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │                         PERCEPTION                                   │   │
│  │                                                                      │   │
│  │  PIR Extraction ──► Background Detection ──► Object Segmentation     │   │
│  │         │                    │                      │                │   │
│  │         └────────────────────┴──────────────────────┘                │   │
│  │                              │                                       │   │
│  │                              ▼                                       │   │
│  │              Symmetry • Containment • Gestalt • Noise                │   │
│  │                              │                                       │   │
│  └──────────────────────────────┼───────────────────────────────────────┘   │
│                                 │                                           │
│                                 ▼                                           │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │                          ENCODING                                    │   │
│  │                                                                      │   │
│  │  Layer 0: Ground Symbols ──► Layer 1: Perceptual ──►                 │   │
│  │  Layer 2: Delta ──► Layer 3: Task Signature (8192-D)                 │   │
│  │                              │                                       │   │
│  └──────────────────────────────┼───────────────────────────────────────┘   │
│                                 │                                           │
│                    ┌────────────┴────────────┐                              │
│                    │                         │                              │
│                    ▼                         ▼                              │
│  ┌────────────────────────┐    ┌────────────────────────┐                   │
│  │      OTP ROUTING       │    │   20-CELL ACTIVATION   │                   │
│  │                        │    │                        │                   │
│  │  8 Banks analyzed      │    │  Scale × Lens matrix   │                   │
│  │  ~58% eliminated       │    │  Primitive boosting    │                   │
│  │                        │    │                        │                   │
│  └───────────┬────────────┘    └───────────┬────────────┘                   │
│              │                             │                                │
│              └──────────────┬──────────────┘                                │
│                             │                                               │
│                             ▼                                               │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │                      RED ALERT CHECK                                 │   │
│  │                                                                      │   │
│  │  12 high-confidence patterns ──► O(1) solution if matched            │   │
│  │                                                                      │   │
│  └────────────────────────────────┬─────────────────────────────────────┘   │
│                                   │                                         │
│               ┌───────────────────┴───────────────────┐                     │
│               │ NO RED ALERT                          │ RED ALERT           │
│               ▼                                       ▼                     │
│  ┌────────────────────────┐              ┌────────────────────────┐         │
│  │   LEXICON LOOKUP       │              │   DIRECT SOLUTION      │         │
│  │                        │              │                        │         │
│  │   Similar task?        │              │   Execute pattern      │         │
│  │   sim > 0.90 → adapt   │              │   Verify correctness   │         │
│  └───────────┬────────────┘              └─────────────┬──────────┘         │
│              │                                         │                    │
│              │ NO MATCH                                │ SOLUTION           │
│              ▼                                         │                    │
│  ┌──────────────────────────────────────────────────┐  │                    │
│  │              CONSTRAINT NARROWING                │  │                    │
│  │                                                  │  │                    │
│  │  UDLA predictions ◄──► Story Network matching    │  │                    │
│  │         │                      │                 │  │                    │
│  │         ▼                      ▼                 │  │                    │
│  │  Censor suppressions ◄──► Holographic space      │  │                    │
│  │         │                      │                 │  │                    │
│  │         └──────────────────────┘                 │  │                    │
│  │                   │                              │  │                    │
│  │                   ▼                              │  │                    │
│  │         300+ → ~15 candidates                    │  │                    │
│  │                                                  │  │                    │
│  └───────────────────────┬──────────────────────────┘  │                    │
│                          │                             │                    │
│                          ▼                             │                    │
│  ┌─────────────────────────────────────────────────┐   │                    │
│  │                  SYNTHESIS                      │   │                    │
│  │                                                 │   │                    │
│  │  For each candidate (ranked):                   │   │                    │
│  │      1. Tier Validation ──► Reject invalid      │   │                    │
│  │      2. Execute on input                        │   │                    │
│  │      3. Compare to expected output              │   │                    │
│  │      4. Physics constraints check               │   │                    │
│  │                                                 │   │                    │
│  └───────────────────────┬─────────────────────────┘   │                    │
│                          │                             │                    │
│        ┌─────────────────┼─────────────────┐           │                    │
│        │                 │                 │           │                    │
│        ▼                 ▼                 ▼           │                    │
│   [SOLUTION]        [NEAR-MISS]       [FAILURE]        │                    │
│        │                 │                 │           │                    │
│        │                 │                 │           │                    │
│        │    ┌────────────┘                 │           │                    │
│        │    │                              │           │                    │
│        │    ▼                              │           │                    │
│        │ ┌──────────────────────────┐      │           │                    │
│        │ │  NEAR-MISS RESOLUTION    │      │           │                    │
│        │ │                          │      │           │                    │
│        │ │  • Parameter adjustment  │      │           │                    │
│        │ │  • Variant substitution  │      │           │                    │
│        │ │  • Selector refinement   │      │           │                    │
│        │ │  • Combinator addition   │      │           │                    │
│        │ │                          │      │           │                    │
│        │ └──────────┬───────────────┘      │           │                    │
│        │            │                      │           │                    │
│        │            ▼                      │           │                    │
│        │     Retry synthesis ──────────────┤           │                    │
│        │                                   │           │                    │
│        └──────────────────┬────────────────┘           │                    │
│                           │                            │                    │
│                           ▼                            │                    │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │                        LEARNING                                      │   │
│  │                                                                      │   │
│  │  On SUCCESS:                    On FAILURE:                          │   │
│  │   • Update UDLA networks         • Strengthen censors                │   │
│  │   • Strengthen K-lines           • Update failure counts             │   │
│  │   • Add to lexicon               • Record for near-miss              │   │
│  │   • Update Merkle tree                                               │   │
│  │                                                                      │   │
│  └──────────────────────────────────┬───────────────────────────────────┘   │
│                                     │                                       │
│                                     ▼                                       │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │                       KNOWLEDGE STORE                                │   │
│  │                                                                      │   │
│  │  Lexicon (Hub-Spoke) ◄──► Merkle Tree ◄──► Network Weights           │   │
│  │                                                                      │   │
│  └──────────────────────────────────┬───────────────────────────────────┘   │
│                                     │                                       │
│                                     ▼                                       │
│  ┌──────────────────────────────────────────────────────────────────────┐   │
│  │                        DREAMING                                      │   │
│  │                    (offline, periodic)                               │   │
│  │                                                                      │   │
│  │  Consolidation • Perturbation • Skill Synthesis • Optimization       │   │
│  │                                                                      │   │
│  └──────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ═══════════════════════════════════════════════════════════════════════    │
│                                                                             │
│  CYCLE COMPLETE → Ready for next task (with all accumulated knowledge)      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 15.2 Key Integration Points Summary

| Interface | From → To | Data Exchanged |
|-----------|-----------|----------------|
| PIR→HDC | Perception→Encoding | Feature vectors, object lists |
| HDC→OTP | Encoding→Routing | 8192-D signature, bank activities |
| OTP→Synthesis | Routing→Synthesis | Eliminated families, candidate list |
| 20-Cell→Synthesis | Routing→Synthesis | Primitive boost scores |
| Lexicon→Synthesis | Knowledge→Synthesis | Similar decompositions |
| Synthesis→UDLA | Synthesis→Learning | Success/failure outcomes |
| Synthesis→Censor | Synthesis→Learning | Failure contexts |
| UDLA→Synthesis | Learning→Synthesis | Transition probabilities |
| Story→Synthesis | Learning→Synthesis | Narrative templates |
| Success→Lexicon | Synthesis→Knowledge | TierDecomposition |
| Success→Merkle | Synthesis→Knowledge | Solution hash, signature |
| Dreaming→Networks | Consolidation→Learning | Weight updates |
| Dreaming→Lexicon | Consolidation→Knowledge | Hub merges, prunes |

### 15.3 Component Communication Protocol

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    COMPONENT COMMUNICATION PROTOCOL                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  MESSAGE TYPES:                                                             │
│  ───────────────                                                            │
│                                                                             │
│  1. PERCEPTION_COMPLETE                                                     │
│     From: Perception Layer                                                  │
│     To: Encoding Layer, Routing Layer                                       │
│     Payload: {pir: PIR, background: int, objects: List[Object]}             │
│                                                                             │
│  2. ENCODING_COMPLETE                                                       │
│     From: Encoding Layer                                                    │
│     To: Routing Layer, Synthesis Layer                                      │
│     Payload: {signature: np.array[8192], delta: np.array[8192]}             │
│                                                                             │
│  3. ROUTING_RESULT                                                          │
│     From: Routing Layer                                                     │
│     To: Synthesis Layer                                                     │
│     Payload: {                                                              │
│         eliminated_banks: List[int],                                        │
│         candidate_primitives: List[str],                                    │
│         cell_activations: Dict[str, float],                                 │
│         red_alert: Optional[str]                                            │
│     }                                                                       │
│                                                                             │
│  4. SYNTHESIS_RESULT                                                        │
│     From: Synthesis Layer                                                   │
│     To: Learning Layer, Knowledge Layer                                     │
│     Payload: {                                                              │
│         status: "success" | "near_miss" | "failure",                        │
│         decomposition: Optional[TierDecomposition],                         │
│         confidence: float,                                                  │
│         near_miss_info: Optional[NearMissInfo]                              │
│     }                                                                       │
│                                                                             │
│  5. LEARNING_UPDATE                                                         │
│     From: Learning Layer                                                    │
│     To: Knowledge Layer                                                     │
│     Payload: {                                                              │
│         network_updates: Dict[str, WeightDelta],                            │
│         censor_updates: List[CensorEntry],                                  │
│         lexicon_entry: Optional[LexiconEntry]                               │
│     }                                                                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 16. Appendix: Quick Reference Tables

### 16.1 OTP Bank Reference

| Bank | Dims | Family | Key Primitives |
|------|------|--------|----------------|
| 0 | 0-1023 | MOVEMENT | translate, gravity, shift, slide, align |
| 1 | 1024-2047 | ROTATION | rot90, rot180, rot270, hmirror, vmirror, transpose |
| 2 | 2048-3071 | SCALING | upscale, downscale, crop, resize, tile |
| 3 | 3072-4095 | CREATION | copy, delete, spawn, paint, draw_line |
| 4 | 4096-5119 | COLOR | recolor, replace, swap, fill, invert |
| 5 | 5120-6143 | STRUCTURE | outline, connect, extend, split, merge |
| 6 | 6144-7167 | CONDITIONAL | if_symmetric, if_contained, foreach |
| 7 | 7168-8191 | COMPOSITION | sequence, compose, chain, repeat |

### 16.2 Tier Hierarchy Reference

| Tier | Name | Purpose | Examples |
|------|------|---------|----------|
| 3 | NARRATIVE | Story-level semantics | attract_to_reference, complete_pattern |
| 2 | COMBINATORS | Composition operators | COMPOSE, CHAIN, FOREACH, UNTIL_STABLE |
| 1.5 | FORCES | Dynamic interactions | GRAVITY, ATTRACT, REPEL, PROPAGATE |
| 1 | ATOMIC | Core transforms | rot90, recolor, translate, fill |
| 0.75 | ROLES | Semantic assignments | MOBILE, ANCHOR, ATTRACTOR, SOURCE |
| 0.5 | SELECTORS | Subset selection | OFCOLOR, LARGEST, OBJECTS, CONTAINED |
| 0 | PERCEPTION | Information extraction | DETECT_OBJECTS, DETECT_SYMMETRY |
| -1 | MODIFIERS | Execution parameters | Direction, Axis, StopCondition, Extent |

### 16.3 Scale×Lens Cell Reference

| Cell ID | Scale | Lens | Example Features |
|---------|-------|------|------------------|
| [C-G] | Global | Color | Palette map, color distribution |
| [S-G] | Global | Shape | Bounding box, overall geometry |
| [T-G] | Global | Topology | Connectedness, path structure |
| [G-G] | Global | Gestalt | Global symmetry, periodicity |
| [R-G] | Global | Relational | Grid-level relations |
| [C-R] | Regional | Color | Object recoloring |
| [S-R] | Regional | Shape | Object shapes |
| [T-R] | Regional | Topology | Containment |
| [G-R] | Regional | Gestalt | Object groupings |
| [R-R] | Regional | Relational | Inter-object relations |
| [C-L] | Local | Color | 3×3 color patterns |
| [S-L] | Local | Shape | Local geometric patterns |
| [T-L] | Local | Topology | Local connectivity |
| [G-L] | Local | Gestalt | Local pattern templates |
| [R-L] | Local | Relational | Neighbor relations |
| [C-P] | Pixel | Color | Individual pixel color |
| [S-P] | Pixel | Shape | Cell type classification |
| [T-P] | Pixel | Topology | Pixel adjacency |
| [R-P] | Pixel | Relational | Pixel comparisons |

### 16.4 Physics Constraints Reference

| Constraint | Description | Violation Cost |
|------------|-------------|----------------|
| OBJECT_COHESION | Connected pixels stay connected | 0.8 |
| OBJECT_PERSISTENCE | Objects don't appear/disappear | 0.9 |
| CONTACT_MECHANICS | Objects interact via adjacency | 0.6 |
| CONTAINMENT_PRESERVATION | Nesting relationships preserved | 0.7 |
| OCCLUSION_ORDERING | Occluded objects stay occluded | 0.5 |

### 16.5 Learning Network Reference

| Network | Tier | Purpose | Update Trigger |
|---------|------|---------|----------------|
| Censor | A (Reactive) | Suppress known failures | Failure |
| Fix Registry | A (Reactive) | Error→Fix mappings | Near-miss resolution |
| Sequence | B (Sequential) | Primitive transitions | Success |
| Cross-Scale | B (Sequential) | Scale-to-scale patterns | Success |
| Color | B (Sequential) | Color swap weights | Success |
| K-Lines | C (Structural) | Co-occurrence clusters | Success |
| Hub Registry | C (Structural) | Decomposition storage | Success |
| Spoke Registry | C (Structural) | Adaptations | Success |
| Primitive Stats | C (Structural) | Success/failure rates | Always |
| Story Network | D (Orchestration) | Narrative templates | Success (strengthens) |
| Agency Weights | D (Orchestration) | Expert calibration | Periodic |
| Compass | D (Orchestration) | Trajectory routing | Success |

### 16.6 RED ALERT Patterns Reference

| Pattern | Detection Criteria | Direct Solution |
|---------|-------------------|-----------------|
| Color Mapping | Consistent 1:1 color replacement | `recolor(from, to)` |
| Rotation 90° | Shape preserved, 90° rotated | `rot90` |
| Rotation 180° | Shape preserved, 180° rotated | `rot180` |
| Rotation 270° | Shape preserved, 270° rotated | `rot270` |
| H-Mirror | Horizontal reflection detected | `hmirror` |
| V-Mirror | Vertical reflection detected | `vmirror` |
| Periodicity | Repeating pattern structure | `tile(n, m)` |
| Gravity | Objects at boundary after | `gravity_drop(dir)` |
| Fill | Interior regions filled | `flood_fill(color)` |
| Slide | Objects at opposite boundary | `slide_to_edge(dir)` |
| Crop | Output is subset of input | `crop_to_content` |
| Upscale | Output is integer multiple | `upscale(factor)` |

### 16.7 Force-Role Requirements Reference

| Force | Required Roles | Description |
|-------|----------------|-------------|
| GRAVITY | MOBILE | Objects fall in direction |
| ATTRACT | MOBILE + ATTRACTOR | Objects move toward attractor |
| REPEL | MOBILE + REPELLER | Objects move away from repeller |
| SPREAD | SOURCE | Information propagates from source |
| COLLECT | MOBILE + ANCHOR | Objects gather at anchor |
| PROPAGATE | SOURCE + TARGET | Signal travels from source to target |

### 16.8 Extent Modifier Reference

| Modifier | Parameters | Effect |
|----------|------------|--------|
| BY_DISTANCE(n) | n: int | Only affect cells within n Manhattan distance |
| BY_LAYER(n) | n: int | Only affect n BFS layers from source |
| BY_RADIUS(r) | r: float | Only affect cells within Euclidean radius r |
| BY_SCALE(s) | s: Scale | Apply at specific scale level only |
| BY_QUADRANT(q) | q: Quadrant | Apply only to specific quadrant |

### 16.9 File Structure Reference

| Component | Primary Files |
|-----------|---------------|
| HDC Encoding | `src/encoding/hdc.py`, `ground_symbols.py`, `delta_encoder.py` |
| Perception | `src/encoding/perceptual.py`, `background_detector.py` |
| OTP Routing | `src/otp/routing.py` |
| Tier Decomposition | `src/primitives/tier_decomposition.py` |
| Tier Validation | `src/validation/tier_validator.py`, `roles.py`, `combinators.py` |
| Lexicon | `data/tier_lexicon.json`, `src/lexicon/tier_lexicon.py` |
| Learning Networks | `data/*.json` network files, `src/networks/*.py` |
| Synthesis | `src/synthesis/tier_synthesizer.py`, `naive_synthesizer.py` |
| Primitives | `src/primitives/__init__.py`, `primitive_executor.py` |
| Dreaming | `src/consolidation/dreaming.py` |

### 16.10 Ground Symbol Reference

| Category | Symbols | Count | Usage |
|----------|---------|-------|-------|
| NUMERIC | N_0 through N_9 | 10 | Quantities, positions, colors |
| SHAPE | S_point, S_line, S_rect, S_square, S_triangle, S_diagonal, S_complex | 7 | Object geometries |
| REFERENCE | R_empty, R_full | 2 | Binary states |
| AXIS | A_horizontal, A_vertical, A_diagonal_main, A_diagonal_anti | 4 | Orientations |
| DIRECTION | D_in, D_out | 2 | Containment direction |

**Total: 25 canonical ground symbols**

Each ground symbol uses sparse Hadamard encoding in 8192 dimensions with:
- Values: ternary {-1, 0, +1} from Hadamard matrix rows
- Pairwise cosine similarity: 0.0 (exact mathematical orthogonality)
- This enables clean OTP elimination with no noise leakage between families

---

## Related Documentation

This document is part of a 5-document suite covering the ARC Solution System:

| Document | Purpose |
|----------|---------|
| [ARC_RECURSIVE_AGI_ARCHITECTURE](./ARC_RECURSIVE_AGI_ARCHITECTURE_v11.0.md) | Complete theoretical framework and "mini AGI" articulation |
| [ARC_CONCEPTUAL_ARCHITECTURE](./ARC_CONCEPTUAL_ARCHITECTURE.md) | Visual understanding with ASCII diagrams |
| [HDC_Holographic_Answer_Space](./HDC_Holographic_Answer_Space.md) | Deep dive into HDC theory and holographic search |
| **This Document** | Comprehensive system architecture reference |
| [ARC_SYSTEM_WALKTHROUGH](./ARC_SYSTEM_WALKTHROUGH_v5.0.md) | Practical operations guide |

---

## Document History

| Version | Date | Changes |
|---------|------|---------|
| 2.1 | January 2026 | Terminology consistency, cross-references |
| 2.0 | December 2025 | Complete rewrite with full integration diagrams |
| 1.4 | December 2025 | Critical synthesis fixes |
| 1.3 | December 2025 | OTP bank naming corrections |
| 1.2 | December 2025 | Phase D enhancements |
| 1.1 | December 2025 | Tier validation architecture |
| 1.0 | December 2025 | Initial architecture document |

---

*ARC Solution: ARC Solution Architecture*
*Complete System Architecture Document v2.1*
*January 2026*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver
- [[Orthogonal Ternary Projection]] -- OTP elimination and constraint system
- [[Geometric Semantic Encoding]] -- Delta encoding and primitive scoring
- [[Multi-Scale Lens Architecture]] -- 20-cell partitioning and multi-scale encoding
