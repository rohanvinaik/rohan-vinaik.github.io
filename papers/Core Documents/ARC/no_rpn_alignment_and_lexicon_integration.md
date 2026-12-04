---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Geometric Semantic Encoding]
---

# No‑RPN Alignment + Lexicon/Hub‑Spoke Integration Plan

Goal: Ensure the execution and encoding pipeline adheres to the **no‑RPN** principle in `CLAUDE.md`, while guaranteeing that all primitives (old + new) are encoded in the lexicon and that the hub‑and‑spoke architecture is active in the runtime pipeline.

This plan is scoped to the current codebase and references concrete files/entry points.

---

## 1) RPN Audit (Current Violations / Legacy Paths)

These locations still reference or rely on RPN/stack programs:

- `src/transformation/primitive_executor.py`  
  - `_standard_execute` is a stack machine that consumes token lists (RPN).  
  - Stack ops: `pick`, `dup`, `swap`, `rot`, `drop`, `quote`.
- `src/integration/decomposition_executor.py`  
  - Still calls `PrimitiveExecutor.execute`, which can reach stack execution if given non‑program lists.
- `src/synthesis/composite_transforms.py`  
  - `validate_composite_execution()` converts to RPN and runs stack execution.
- `src/synthesis/naive_synthesizer.py`  
  - RPN conversion paths and stack‑program execution for composites.
- `src/inference/brute_force.py`  
  - Mixed RPN/program support paths.
- `src/orchestration/regression_suite.py`  
  - RPN conversion for older decompositions.
- `src/integration/verifier_executor.py`  
  - Mentions RPN in the runtime path (stub).
- `src/orchestration/v6_integration.py`  
  - Documentation flow references RPN execution.
- `src/lexicon/rearc_baseline.py`, `src/lexicon/task_lexicon.py`  
  - RPN parsing is still present for RE‑ARC ingestion.

---

## 2) No‑RPN Execution: Required Refactor

### 2.1 Hard Rule (Runtime)
All execution in runtime must use **Program format** only:
```
[(primitive_name, {arg: value, ...}), ...]
```
and must be executed via `execute_program()` (sequential, no stack).

### 2.2 PrimitiveExecutor: Enforce Program‑Only
File: `src/transformation/primitive_executor.py`
- Change `execute()` to **reject any non‑program list**, not just string‑headed lists.
  - If `decomposition` is a list and the first element is not a 2‑tuple/list `(prim, args)`, raise immediately.
- Deprecate or remove `_standard_execute` and stack ops from runtime.
  - Option A: Delete `_standard_execute` entirely.
  - Option B: Move stack execution into a `legacy_rpn_executor.py` used only by offline migration tools.
- Ensure `execute_program()` remains the single runtime path.

### 2.3 Replace Stack Ops With Explicit Arguments
Replace legacy stack behavior using program semantics:
- `dup`: use explicit refs (`a: "input"`, `b: "input"`) rather than a stack‑dup op.
- `pick`: add a normal primitive `select_index(container, index)` or reuse `first/last`.
- `quote`, `swap`, `rot`, `drop`: eliminate from synthesis candidates; do not appear in stored programs.

### 2.4 Composite Validation
File: `src/synthesis/composite_transforms.py`
- Remove RPN conversion in `validate_composite_execution`.
- Execute with `execute_program()` directly.
- If a composite yields tuples (e.g., `dup`), consume with explicit refs or `select_index`.

### 2.5 Brute Force + Naive Synthesis
Files:
- `src/synthesis/naive_synthesizer.py`
- `src/inference/brute_force.py`

Required changes:
- Remove RPN conversion logic and any stack‑program execution paths.
- Ensure all enumeration yields Program format with explicit args and step references.
- Remove detection of “stack‑programs” (`dup`, `pick`, etc.) and replace with program‑level argument references.

### 2.6 Protocol + Regression
Files:
- `src/orchestration/regression_suite.py`
- `src/protocols.py`
- `src/integration/verifier_executor.py`
- `src/orchestration/v6_integration.py`

Actions:
- Update docs/logic to say **Program format only**.
- Remove or gate any RPN conversion.
- Ensure regression tests operate on program format.

---

## 3) Program Representation Standard (No RPN)

Adopt a single structured representation for all modules:

```
[
  ("objects", {}),
  ("argmax", {"key": "size"}),
  ("extract_subgrid", {"of": "step1"}),
  ("upscale", {"factor": 3, "of": "step2"})
]
```

Rules:
- Every step consumes **the previous step** unless `of`/`grid` explicitly references another step.
- Any “multi‑input” primitive uses explicit args (`a`, `b`) referencing `input` or prior steps.
- No implicit stacks, no positional argument popping.

---

## 4) Lexicon Encoding Alignment (Old + New Primitives)

### 4.1 Transformation Lexicon (Feature Decompositions)
File: `src/lexicon/core.py`
- For each new primitive, add a `register_transform(...)` entry with:
  - `family`
  - `activations` (features + roles)
  - `arg_schema`
  - `inverse` if applicable
  - `followers`/`predecessors` (for sequence priors)

### 4.2 Feature Banks
File: `src/lexicon/core.py`
- If a new primitive uses novel semantics (e.g., Voronoi, distance transforms), add a feature primitive:
  - Example: `register_feature("PROXIMITY_FIELD", FeatureBank.METRIC, "...")`
- Use these features in the new transform decompositions.

### 4.3 Lexicon Encoder
File: `src/lexicon/encoding.py`
- Ensure `TransformationLexiconEncoder.build()` encodes new features and transforms.
- Add scale‑specific variants if needed (e.g., `VORONOI_LOCAL` vs `VORONOI_GLOBAL`).

### 4.4 Task Lexicon Storage (Program Format)
File: `src/lexicon/task_lexicon.py`
- Continue translating RE‑ARC RPN **offline only**, but store `sig.discovered_program` as Program format with args.
- Do NOT store any raw RPN in lexicon.
- Ensure `decomposition_sequence` uses canonical primitive names (lowercase).

---

## 5) Hub‑and‑Spoke Integration (Runtime)

### 5.1 Ensure Hub‑Spoke Is Instantiated and Passed
File: `src/solver/pipeline.py`
- Instantiate `HubAndSpokeLexicon`, load it, and pass into:
  - `NaiveSynthesizer`
  - `TierSynthesizer` (if used)
  - `HolographicSearch` / `GradientSynthesizer` if they accept it
- Ensure this happens before synthesis begins.

### 5.2 Ensure Hubs Are Registered on Success
Files:
- `src/synthesis/tier_synthesizer.py`
- `src/synthesis/naive_synthesizer.py`

Actions:
- On successful program execution, register hub with:
  - canonical program (Program format)
  - args_by_step
  - `PrimitiveContext` + Scale/Lens context
- Save hub‑spoke lexicon at end of epoch or on success threshold.

### 5.3 Spoke Attachment on Near‑Miss
Files:
- `src/learning/near_miss_analyzer.py`
- `src/learning/promotion.py`

Actions:
- When a near‑miss repair succeeds, create a `Spoke`:
  - `canonical_transformation`: base hub program
  - `transformation`: repaired program
  - `args_by_step`: explicit arguments (Program format)
  - context: scale/lens/colors/background (from `PrimitiveContext`)

---

## 6) Migration of Legacy RPN Assets

Keep RE‑ARC translation for **offline ingestion only**:

- Move or rename RPN parsing utilities to `tools/rearc_import/`.
- Add a runtime guard:
  - Any RPN tokens passed into `execute()` or `DecompositionExecutor.execute()` raise.
- Convert all stored decompositions in `data/clean_decompositions.json` to Program format and re‑serialize.

---

## 7) Verification Checklist

### Runtime Guards
- `PrimitiveExecutor.execute()` rejects non‑Program lists.
- `DecompositionExecutor.execute()` rejects any RPN token lists.

### Tests (Minimum)
- Unit test: Program with explicit `a`/`b` references works (no stack ops).
- Unit test: RPN input raises in executor.
- Integration test: Hub‑spoke retrieval produces a valid Program and executes via `execute_program()`.

---

## 8) Notes on New Primitives (No‑RPN Compliance)

All new primitives must:
- Be callable as standard functions (`primitive(grid, **args)`).
- Return either grid outputs or explicit, typed values (not stack effects).
- Never rely on stack state or implicit argument popping.

If a primitive concept currently depends on stack behavior (e.g., `pick`), re‑implement it as a normal primitive with explicit inputs.

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver lexicon integration
- [[Geometric Semantic Encoding]] -- Hub-and-spoke lexicon architecture

