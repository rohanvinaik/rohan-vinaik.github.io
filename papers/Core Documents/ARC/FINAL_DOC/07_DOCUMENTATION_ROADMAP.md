---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection]
---

# ARC Documentation Roadmap

## Purpose

This document routes you to the right documentation based on what you need to do.
**Read this AFTER reading PIPELINE_FIX_CONTEXT.md.**

---

## Document Suite Overview

| # | Document | Purpose | Primary Audience |
|---|----------|---------|------------------|
| 00 | PIPELINE_FIX_CONTEXT.md | Cold-start LLM onboarding | LLM (first read) |
| 01 | SYSTEM_OVERVIEW.md | Engineering execution guide, debugging paths | LLM + Human |
| 02a | REFERENCE_FILES.md | File locations, internal structure (incl. Holographic Sequence Resolver) | LLM + Human |
| 02b | REFERENCE_WORKFLOWS.md | End-to-end workflows (add primitive, debug failure, use resolver, etc.) | LLM + Human |
| 03 | PRIMITIVES.md | Complete primitive documentation | LLM + Human |
| 04 | EPOCH_SYSTEM.md | Teaching/learning pipeline engineering doc | LLM |
| 05 | CONCEPTUAL_BASIS.md | Theory/philosophy (incl. Architecture at a Glance, Holographic Sequence Resolver) | Human (papers) |
| 06 | MASTER_ARCHITECTURE.md | Visual diagrams for system understanding | LLM + Human |
| 07 | DOCUMENTATION_ROADMAP.md | Problem-to-document routing guide (this file) | LLM |
| 08 | ITERATIVE_HDC_ARCHITECTURE.md | Theory-to-implementation gap analysis for iterative decomposition | LLM + Human |
| 09 | THEORETICAL_SOUL.md | Deep conceptual foundations—WHY the architecture works | Human (papers) + LLM |

---

## Problem-to-Document Routing

### "Task is failing completely (0% accuracy)"

1. **Check constraint ledger**: 00_PIPELINE_FIX_CONTEXT.md - Section 16 (Constraint Ledger Architecture)
2. **Verify OTP elimination**: 01_SYSTEM_OVERVIEW.md - Section 5 (Constraint Ledger)
3. **Check Tier-1 inference**: 02a_REFERENCE_FILES.md - Section 2.3 (`tier1_inference.py`)
4. **Verify bank assignments**: 03_PRIMITIVES.md - Section 2 (8 Semantic Banks)
5. **Follow workflow**: 02b_REFERENCE_WORKFLOWS.md - Section 2 (Debugging a Failed Task)

### "Near-miss stuck at X% (75-99%)"

1. **Understand repair pipeline**: 04_EPOCH_SYSTEM.md - Section 2.2 (Near-Miss)
2. **Check OTP gating on residual**: 01_SYSTEM_OVERVIEW.md - Section 5 (Constraint Ledger)
3. **File structure**: 02a_REFERENCE_FILES.md - `near_miss_analyzer.py`
4. **Theory**: 05_CONCEPTUAL_BASIS.md - Part VII (Residual Delta Synthesis)

### "Need to add a new primitive"

1. **Workflow**: 02b_REFERENCE_WORKFLOWS.md - Section 1 (Adding a New Primitive)
2. **Primitive patterns**: 03_PRIMITIVES.md - Section 9 (Adding New Primitives)
3. **File structure**: 02a_REFERENCE_FILES.md - `primitives.py` structure
4. **Bank assignment**: 03_PRIMITIVES.md - Section 2 (8 Semantic Banks)

### "Learning not improving over epochs"

1. **Learning mechanics**: 04_EPOCH_SYSTEM.md - Section 3 (Learning Networks)
2. **Decay system**: 04_EPOCH_SYSTEM.md - Section 4 (Two-Tiered Decay)
3. **Alignment metrics**: 04_EPOCH_SYSTEM.md - Section 9 (Alignment Metrics)

### "Search space too large / slow synthesis"

1. **OTP elimination**: 01_SYSTEM_OVERVIEW.md - Section 2 (Core Mechanism)
2. **Constraint flow**: 01_SYSTEM_OVERVIEW.md - Section 5 (Constraint Ledger)
3. **DAG cache**: 02a_REFERENCE_FILES.md - Section 2.4 (`dag_cache.py`)
4. **Verify bank zeros**: 03_PRIMITIVES.md - Section 2.1 (Bank-Guided Elimination)
5. **Theory**: 05_CONCEPTUAL_BASIS.md - Part III (Informational Zero)

### "Shrinking task not solved"

1. **BackwardsStacker**: 02a_REFERENCE_FILES.md - Section 2.4 (`backwards_stacker.py`)
2. **Focus bbox detection**: 02a_REFERENCE_FILES.md - Section 2.3 (`tier1_inference.py`)
3. **Scale routing**: 00_PIPELINE_FIX_CONTEXT.md - Section 18 (Implemented Strategies)

### "Multi-object task not solved"

1. **ObjectDispatcher**: 02a_REFERENCE_FILES.md - Section 2.4 (`object_dispatcher.py`)
2. **Foreach combinator**: 03_PRIMITIVES.md - Section 3 (Combinators)
3. **Object detection**: 01_SYSTEM_OVERVIEW.md - Section 5.3 (RED ALERT Detection)

### "Don't understand why the system does X"

1. **Conceptual foundation**: 05_CONCEPTUAL_BASIS.md
2. **Visual diagrams**: 06_MASTER_ARCHITECTURE.md
3. **Engineering view**: 01_SYSTEM_OVERVIEW.md

### "Why does the architecture work? / What's the deep theory?"

1. **Theoretical soul**: 09_THEORETICAL_SOUL.md - Complete conceptual foundation
2. **Key concepts**:
   - Typed zeros and Monty Hall effect: 09_THEORETICAL_SOUL.md - Part II
   - Solutions as basis vectors: 09_THEORETICAL_SOUL.md - Part III
   - Iterative residual principle: 09_THEORETICAL_SOUL.md - Part IV
   - Coherence as validity oracle: 09_THEORETICAL_SOUL.md - Part V
   - Three-layer architecture: 09_THEORETICAL_SOUL.md - Part VI
3. **Implementation gaps**: 08_ITERATIVE_HDC_ARCHITECTURE.md - Part VIII (Audit Findings)
4. **Ledger semantics (monotone vs revisable)**: 09_THEORETICAL_SOUL.md - Part IV

### "Iterative decomposition not working / Phase transitions not detected"

1. **Theory**: 08_ITERATIVE_HDC_ARCHITECTURE.md - Part III (Iterative Decomposition Algorithm)
2. **Implementation status**: 08_ITERATIVE_HDC_ARCHITECTURE.md - Part IX (Implementation Status)
3. **Ledger semantics**: 09_THEORETICAL_SOUL.md - Part IV (Monotone vs Revisable)
4. **File**: 02a_REFERENCE_FILES.md - `iterative_decomposer.py`

### "Need to modify pipeline stages"

1. **Pipeline overview**: 00_PIPELINE_FIX_CONTEXT.md - Section 3 (Pipeline Overview)
2. **Stage detail**: 01_SYSTEM_OVERVIEW.md - Section 4 (Pipeline Stages)
3. **File locations**: 02a_REFERENCE_FILES.md - Section 2 (Source Code Organization)
4. **Workflow**: 02b_REFERENCE_WORKFLOWS.md - Section 4 (Modifying the Pipeline)

### "Lexicon not retrieving similar tasks"

1. **Lexicon architecture**: 04_EPOCH_SYSTEM.md - Section 3.8 (Super-Primitive Lexicon)
2. **File structure**: 02a_REFERENCE_FILES.md - `task_lexicon.py`
3. **Hub-spoke diagram**: 06_MASTER_ARCHITECTURE.md - Section 10 (Hub-and-Spoke Lexicon)

### "Holographic sequence resolver not working"

1. **Resolver mechanics**: 02a_REFERENCE_FILES.md - Section 2.2 (`holographic_sequence_resolver.py`)
2. **Workflow**: 02b_REFERENCE_WORKFLOWS.md - Section 11 (Working with the Holographic Sequence Resolver)
3. **Theory**: 05_CONCEPTUAL_BASIS.md - Part VII-B (The Holographic Sequence Resolver)
4. **Consensus not converging**: Check lexicon size; need 10+ similar solved tasks

### "Fragment retrieval not working (Phase 5)"

1. **Fragment library**: 02a_REFERENCE_FILES.md - Section 2.5 (Phase 5 Components)
2. **Compositional retriever**: 02b_REFERENCE_WORKFLOWS.md - Section 12 (Fragment-Based Retrieval)
3. **Convergence tracking**: 04_EPOCH_SYSTEM.md - Section 8.5 (Phase 5 Convergence Phases)
4. **Theory**: 05_CONCEPTUAL_BASIS.md - Part VII-B (Iterative Architecture)

### "Need to understand convergence metrics (Phase 5)"

1. **Convergence tracker**: 02a_REFERENCE_FILES.md - Section 2.5 (`convergence_tracker.py`)
2. **Phase definitions**: 04_EPOCH_SYSTEM.md - Section 8.5 (Convergence Phases)
3. **Workflow**: 02b_REFERENCE_WORKFLOWS.md - Section 11.6 (Tracking Convergence)

### "Need to understand tier decomposition"

1. **Tier hierarchy**: 03_PRIMITIVES.md - Section 3 (Extended Tier Hierarchy)
2. **Tier validation**: 03_PRIMITIVES.md - Section 6 (Execution Engine)
3. **Visual diagram**: 06_MASTER_ARCHITECTURE.md - Section 7 (Extended Tier Hierarchy)

### "RED ALERT pattern not detected"

1. **Pattern list**: 01_SYSTEM_OVERVIEW.md - Section 5.3 (RED ALERT Detection)
2. **Implementation**: 02a_REFERENCE_FILES.md - `naive_synthesizer.py` (RED ALERT section)
3. **Workflow**: 02b_REFERENCE_WORKFLOWS.md - Section 3 (Adding RED ALERT Patterns)

---

## Key Concepts Quick Reference

| Concept | Primary Doc | Section |
|---------|-------------|---------|
| Constraint Ledger | 00_PIPELINE_FIX_CONTEXT.md | Section 16 |
| Tier-1 Inference | 02a_REFERENCE_FILES.md | Section 2.3 |
| OTP Bank Elimination | 03_PRIMITIVES.md | Section 2 |
| Pipeline Stages | 00_PIPELINE_FIX_CONTEXT.md | Section 3 |
| Tier Hierarchy | 03_PRIMITIVES.md | Section 3 |
| BackwardsStacker | 02a_REFERENCE_FILES.md | Section 2.4 |
| ObjectDispatcher | 02a_REFERENCE_FILES.md | Section 2.4 |
| DAG Cache | 02a_REFERENCE_FILES.md | Section 2.4 |
| D4 Augmented Retrieval | 02a_REFERENCE_FILES.md | Section 2.4 |
| Transductive Fallback | 02a_REFERENCE_FILES.md | Section 2.4 |
| **Holographic Sequence Resolver** | 02a_REFERENCE_FILES.md | Section 2.2 |
| Near-Miss Repair | 04_EPOCH_SYSTEM.md | Section 2.2 |
| Learning Networks | 04_EPOCH_SYSTEM.md | Section 3 |
| Alignment Metrics | 04_EPOCH_SYSTEM.md | Section 9 |
| Holographic Theory | 05_CONCEPTUAL_BASIS.md | Parts II, VII |
| Iterative Architecture | 05_CONCEPTUAL_BASIS.md | Part VII-B |
| **Solutions as Basis Vectors** | 05_CONCEPTUAL_BASIS.md | Part VII-B |
| Fragment Library | 02a_REFERENCE_FILES.md | Section 2.5 |
| Compositional Retriever | 02a_REFERENCE_FILES.md | Section 2.5 |
| Convergence Tracker | 04_EPOCH_SYSTEM.md | Section 8.5 |
| Super-Primitive Censor | 02a_REFERENCE_FILES.md | Section 2.5 |
| HDC Encoding | 06_MASTER_ARCHITECTURE.md | Section 4 |
| Scale x Lens | 06_MASTER_ARCHITECTURE.md | Section 5 |
| Hub-Spoke Lexicon | 06_MASTER_ARCHITECTURE.md | Section 10 |
| RED ALERT Patterns | 01_SYSTEM_OVERVIEW.md | Section 5.3 |
| **Architecture at a Glance** | 05_CONCEPTUAL_BASIS.md | After Preface |

---

## Canonical Pipeline Stages

When debugging or modifying the pipeline, this is the canonical stage order (updated for Phase 5):

```
DETECT → INFER → OTP_FILTER → [RESOLVE] → [RETRIEVE] → LEXICON → ROUTE → TIER/HOLO → REPAIR → VERIFY → [CRYSTALLIZE] → LEARN → PERSIST
```

| Stage | Purpose | Primary File |
|-------|---------|--------------|
| DETECT | Delta encoding, holographic context, ConstraintLedger init | `canonical_pipeline.py` |
| INFER | Tier-1 argument inference, populate locked_args | `tier1_inference.py` |
| OTP_FILTER | EliminationTracker, zeroed banks, hard constraint updates | `canonical_pipeline.py` |
| RESOLVE | Holographic sequence resolver: infer structural consensus from similar solutions | `holographic_sequence_resolver.py` |
| RETRIEVE (Phase 5) | Fragment-based compositional retrieval | `compositional_retriever.py` |
| LEXICON | Template lookup, D4-augmented hub-spoke query | `task_lexicon.py`, `augmented_retrieval.py` |
| ROUTE | BackwardsStacker for shrinking, ObjectDispatcher for multi-object | `backwards_stacker.py`, `object_dispatcher.py` |
| TIER | Tier synthesis, extraction fallback | `tier_synthesizer.py` |
| HOLO | Holographic gradient descent with DAG cache | `holographic_search.py`, `dag_cache.py` |
| REPAIR | Near-miss repair orchestration | `repair_orchestrator.py` |
| VERIFY | Cross-pair validation | `canonical_pipeline.py` |
| CRYSTALLIZE (Phase 5) | Fragment extraction from successful solutions | `fragment_extractor.py` |
| LEARN | Discovery handler, network updates, super-primitive censoring | `discovery.py`, `super_primitive_censor.py` |
| PERSIST | Disk persistence | `canonical_pipeline.py` |
| FALLBACK | Transductive last-resort (non-crystallizable) | `transductive_fallback.py` |

---

## Critical Invariants (Always True)

These are facts that must hold across the entire system:

1. **OTP elimination is HARD, not soft** - Zero-activity banks result in categorical primitive elimination via `ledger.allows_primitive()`
2. **Constraint Ledger flows through all stages** - No candidate generation may violate ledger constraints
3. **Solutions must be compositional** - No task-specific black-box functions
4. **Cross-pair constraints are INTERSECTED, not averaged** - One pair veto = primitive eliminated
5. **Argument inference is Tier -1** - Computed values from `tier1_inference.py` are locked, not searched
6. **Replay verification is mandatory** - Stored solutions must pass replay before crystallization
7. **Transductive results are NEVER crystallizable** - Results from `transductive_fallback.py` do not enter lexicon or update learning networks

---

## Document Reading Order

### For New LLM Sessions (Cold Start)

1. **00_PIPELINE_FIX_CONTEXT.md** - Essential orientation
2. **This document** - Route to what you need
3. Whatever is relevant to your task

### For Understanding the System

1. **01_SYSTEM_OVERVIEW.md** - How the machine works
2. **06_MASTER_ARCHITECTURE.md** - Visual system diagrams
3. **05_CONCEPTUAL_BASIS.md** - Why these ideas (if needed)

### For Debugging

1. **02b_REFERENCE_WORKFLOWS.md** - Find the debugging workflow
2. **02a_REFERENCE_FILES.md** - Locate relevant code
3. **01_SYSTEM_OVERVIEW.md** - Understand system behavior

### For Implementation Work

1. **02b_REFERENCE_WORKFLOWS.md** - Find the workflow
2. **03_PRIMITIVES.md** - Primitive system details
3. **02a_REFERENCE_FILES.md** - File locations

---

## Troubleshooting: "I Still Can't Find What I Need"

If this roadmap doesn't route you to the answer:

1. **Terminology mismatch**: Check 01_SYSTEM_OVERVIEW.md Section 7 (Glossary)
2. **Implementation vs Theory**: Implementation in 01-04; Theory in 05
3. **Visual understanding needed**: Always check 06_MASTER_ARCHITECTURE.md
4. **File locations**: Always available in 02a_REFERENCE_FILES.md
5. **Step-by-step guidance**: Always in 02b_REFERENCE_WORKFLOWS.md

---

*Document 7 of 7 | ARC Documentation Suite | January 2026*
*Last Updated: January 24, 2026 -- Holographic Sequence Resolver routing added; Architecture at a Glance referenced; Phase 5 documented*

## Related Concepts

- [[ARC-2 Solver]] -- ARC documentation suite routing
- [[Orthogonal Ternary Projection]] -- OTP theory and pipeline references
