---
tags: [paper, reference]
type: reference
stream: constraint-otp
concepts: [ARC-2 Solver, Orthogonal Ternary Projection, Minority Channel Advantage]
---

# Pipeline Theory Compliance Audit

**Date**: January 28, 2026
**Scope**: Full audit of `./teach` pipeline against THEORETICAL_SOUL (09) and OTP_THEORY_ARC_APPLICATION
**Method**: Automated code exploration + manual verification of specific claims
**Overall Compliance**: ~75%

---

## Executive Summary

The `./teach` pipeline routes through `progressive_teacher.py` → `run_discovery.py` → `canonical_pipeline.py`, which implements an 8-stage theory-compliant path via `run_theory_compliant()`. The core OTP elimination, constraint ledger, and crystallization systems are correctly implemented. Seven specific gaps were identified and verified, ranging from structural dead code to missing capability for conditional/fixed-point tasks.

---

## Architecture: Two Pipeline Paths

The `CanonicalPipeline` class contains **two** execution paths:

| Path | Method | Stages | Used By |
|------|--------|--------|---------|
| **Theory-Compliant** | `run_theory_compliant()` | 8 explicit sequential calls | `./teach` (default) |
| **Legacy** | `run()` | 10-stage loop via `Stage` enum | CLI tools, arena, diagnostics |

The `Stage` enum defines 10 values (DETECT, OTP_FILTER, RETRIEVE, LEXICON, TIER, HOLO, REPAIR, VERIFY, LEARN, PERSIST), but the theory path combines REPAIR+VERIFY into `VERIFY_REPAIR` and omits PERSIST.

**Default routing**: `use_theory_compliant=True` and `use_naive=True` → all `./teach` tasks use the theory-compliant path. A dead legacy path at `run_discovery.py:773` calls `self.synthesizer.synthesize()` where `self.synthesizer` is `None`; it would crash if reached. It is unreachable in default configuration.

---

## Fully Implemented (Theory-Compliant)

### 1. OTP Typed-Zero Elimination
- Hard gate via `otp_gate()` rejects primitives in zeroed banks
- Per-pair ledger building + cross-pair intersection (UNION for prohibitions, INTERSECTION for locked args)
- Strict zeros (`nnz==0`) block even lexicon-protected primitives
- Soft zeros (`nnz>0`, activity < threshold) allow lexicon bypass

### 2. Unified Constraint Ledger
- `ConstraintLedger` carries: `prohibited_banks`, `active_banks`, `locked_args`, `priority_primitives`, `strict_zero_banks`, `monotone_vetoes`, `near_miss_pool`, `corrected_bank_signals`, `archetype_match`, `bank_consistency`
- All reachable synthesizers (NaiveSynthesizer, HolographicSearcher, TierSynthesizer, BackwardsStacker, RED_ALERT) receive and enforce the ledger
- `GradientSynthesizer` does NOT receive the ledger, but is dead code (unreachable from `./teach`)

### 3. Minority Channel SNR Boost
- `SNR = 1/sqrt(activity + eps)` applied to minority banks
- Score cap removed (uncapped for ranking differentiation)
- Cross-pair consistency gates unreliable boosts (consistency < 0.5 suppresses)

### 4. Margin-Confidence → Routing
- `OTPProfileResolver.compute_profile()` computes `overall_confidence`
- Signal stabilization: prefers `scale_presence` over `scale_discrimination`
- `TheoryRouter` modulates routing decisions and search depth by margin

### 5. Kuramoto Oscillators
- Full engine in `src/society/kuramoto.py` (354 lines)
- Cross-pair coherence checker in `src/synthesis/kuramoto_coherence.py` (496 lines)
- Society of Mind integration with 8 coupled oscillator networks

### 6. Four Coherence Gates (Implemented, Soft-Gating)
- Gate 1 (pre-execution): Signature projection estimate — standby
- Gate 2 (post-execution): Cosine + bank + variance + deceptive detection — logging only
- Gate 3 (residual update): Deceptive local improvement detection — standby
- Gate 4 (Kuramoto): Dynamics-based coherence — soft-gating
- Comment in `tier_synthesizer.py:3207`: "Don't hard reject — log and continue for now"

### 7. Fragment Crystallization + Quality Gates
- Three tiers: ROBUST (weight=1.0), FRAGILE (weight=0.5), REJECTED (weight=0.0)
- Metrics: delta variance ≤0.05, bank stability ≥0.9, determinism ≥1.0, coherence ≥0.8

### 8. Learning Networks
- Censor network: perceptual/sequential/outcome/abstract censors with decay
- Story network: 16 built-in templates + auto-generation from programs
- Near-miss analyzer: 3,592 lines, multi-index retrieval, repair tracking
- Base rate accumulation: `bank_base_rates.json` (uniform priors, updated per-task)
- Perspective weights: `perspective_weights.json` (7 perspectives, ±2% per-task updates)
- Zero-pattern archetypes: infrastructure ready, data file empty

### 9. Seven Analytical Perspectives

| Perspective | Implemented | Feeds Ledger | Hard Gate |
|---|---|---|---|
| 1. Invariant/Conservation | FULL | YES (monotone veto) | YES |
| 2. Input-Only Structure | FULL | PARTIAL (boost only) | NO |
| 3. Output-Only Shape | FULL | YES (hard veto) | YES |
| 4. Contrast Encoding | PARTIAL (computed, unused) | NO | NO |
| 5. Causal Depth Estimator | FULL | INDIRECT (max_steps) | YES |
| 6. Behavioral Similarity | PARTIAL (soft vote only) | NO | NO |
| 7. Per-Pair Variance | PARTIAL | YES (bank activation) | PARTIAL |

### 10. Depth Expansion
- `adaptive_params.py`: 15 → 140 over epochs (formula: `15 + min(epoch*2, 50) + compounds + hubs`)
- `run_discovery.py`: dynamic expansion via `max(10, longest_solved * 1.25)`
- `theory_router.py`: per-route `max_steps` from 1–15 based on estimated depth
- `synthesis_config.py`: `HOLOGRAPHIC_MAX = 50`
- SYNTHESIZE stage default: 5, expandable to 8 from lexicon hints

---

## Verified Gaps

### Gap 1: Legacy `_run_retrieve()` Indentation Bug (CONFIRMED)

**Location**: `canonical_pipeline.py:4630-4687`

The verification block (execute candidates against training pairs) is inside the `else:` branch — it only runs when there are **no** candidates. When retrieval finds candidates, they are logged but never verified or returned.

**Impact**: Fragment retrieval is dead in the legacy `run()` path. The theory path `_theory_retrieve()` is correctly implemented and does execute+verify.

**Severity**: MEDIUM (legacy path only; theory path works)

---

### Gap 2: Coherence Gates Not Enforcing (CONFIRMED)

**Location**: `tier_synthesizer.py:3207-3216`

Gates detect incoherent cross-pair deltas and deceptive local improvements but only log — no rejection. The theory treats coherence as a validity oracle (Part V of THEORETICAL_SOUL).

**Impact**: Deceptive local improvements and incoherent candidates proceed through synthesis unchecked. Statistics are being gathered for future enablement.

**Severity**: HIGH (conceptual mismatch with theory)

---

### Gap 3: Dead Legacy Pipeline Paths (CONFIRMED)

**Locations**:
- `run_discovery.py:773`: Dead path calling `self.synthesizer.synthesize()` where `self.synthesizer=None`
- `canonical_pipeline.py:run()`: Legacy 10-stage loop with the retrieve indentation bug
- `--no-theory-pipeline` flag: Disables theory path, RED_ALERT bypasses constraint gating

**Impact**: Dead code creates confusion. If `--no-theory-pipeline` is used, constraints are partially bypassed.

**Severity**: LOW (unreachable in default config, but structural hygiene needed)

---

### Gap 4: Conditional/Fixed-Point Primitives Are Stubs (CONFIRMED)

**Location**: `src/transformation/primitives.py:1138-1153, 6206-6229`

| Primitive | Status | Details |
|---|---|---|
| `if_touching` | STUB | Returns `grid` unchanged |
| `if_inside` | STUB | Returns `grid` unchanged |
| `if_color` | STUB | Returns `grid` unchanged |
| `if_largest` | STUB | Delegates to `foreach` with "lazy placeholder" comment |
| `if_smallest` | STUB | Delegates to `foreach` with "lazy placeholder" comment |
| `apply_until_stable` | IMPLEMENTED | But executor can't pass callable args from JSON |

All six are registered in `ALL_PRIMITIVES` and discoverable by synthesis. The JSON-based `PrimitiveExecutor` deserializes arguments as strings/ints — no mechanism converts a primitive name string into a callable function reference.

**Impact**: These waste search budget (tried but produce no-ops), can produce false positive crystallizations, and block solving conditional/fixed-point ARC tasks.

**Severity**: HIGH (capability gap + search pollution)

---

### Gap 5: Contrast Signal Computed But Not Wired (CONFIRMED)

**Location**: `canonical_pipeline.py:2287-2336`

Contrast signal (`this_task_encoding - centroid(nearest_K)`) is computed and stored in `ctx.encoding.contrast_signal`. Nothing downstream reads it. The `contrast_modifiers` field specified in the theory doc is not present in `ConstraintLedger`.

**Destination**: Should modulate `priority_primitives` in the ledger or influence synthesizer selection in `TheoryRouter`.

**Severity**: LOW-MEDIUM (computed work is wasted; routing misses anti-neighbor signal)

---

### Gap 6: Perspective Weights Not in Per-Task Ledger (CONFIRMED)

**Location**: `data/perspective_weights.json` (global file), not in `ConstraintLedger`

`TheoryRouter` reads weights directly from the file at routing time. Downstream synthesizers cannot access perspective weights through the ledger. This violates "everything flows through the ledger."

**Severity**: LOW (routing works but synthesizers can't use learned weights)

---

### Gap 7: SYNTHESIZE Stage Depth Conservatively Bounded (CONFIRMED)

**Location**: `canonical_pipeline.py:3247-3260`

Default depth = 5, expandable to 8 from lexicon hints. The holographic searcher itself allows 50 steps, and adaptive params grow global cap to 140. But the SYNTHESIZE stage's bound of 8 is conservative relative to the system's actual capacity.

**Severity**: LOW-MEDIUM (limits multi-step solutions in the theory path specifically)

---

## Implementation Priority

| # | Fix | Impact | Effort |
|---|---|---|---|
| 1 | Remove legacy `run()` path OR fix `_run_retrieve()` indentation + redirect all callers to theory path | Eliminates dead code and retrieve bug | Medium |
| 2 | Add coherence gate enforcement toggle | Activates theory's validity oracle | Low |
| 3 | Remove dead legacy paths in `run_discovery.py` | Structural hygiene | Low |
| 4 | Implement callable-arg bridge for `if_*` / `apply_until_stable` primitives | Enables conditional/fixed-point task solving | Medium |
| 5 | Wire contrast signal into ledger `priority_primitives` or router | Activates anti-neighbor routing | Low |
| 6 | Attach perspective weights to per-task `ConstraintLedger` | Theory compliance for unified flow | Low |
| 7 | Raise SYNTHESIZE depth bound based on routing confidence | Enables deeper multi-step solutions | Low |

---

## Missing ConstraintLedger Fields (from OTP doc Part 14.2)

| Field | Status |
|---|---|
| `behavioral_rankings: Dict[str, float]` | MISSING — no independent behavioral vote in ledger |
| `conditional_boost: Dict[int, float]` | MISSING — only boolean set, no boost factors |
| `contrast_modifiers: Dict[str, float]` | MISSING — contrast signal not routed |
| `difficulty_score: float` | MISSING — no multi-factor composite |
| `perspective_weights: Dict[str, float]` | MISSING from per-task ledger (exists globally) |

---

*Document generated from automated codebase audit + manual verification*
*Source documents: 09_THEORETICAL_SOUL.md, OTP_THEORY_ARC_APPLICATION.md*

## Related Concepts

- [[ARC-2 Solver]] -- ARC benchmark solver pipeline
- [[Orthogonal Ternary Projection]] -- OTP typed-zero elimination compliance
- [[Minority Channel Advantage]] -- SNR boost in minority banks
