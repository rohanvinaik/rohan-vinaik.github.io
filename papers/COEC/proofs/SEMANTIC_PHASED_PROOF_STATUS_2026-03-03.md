# COEC Proof Status — Hard Mathematical Blockers Only

Date: 2026-03-03

This document intentionally tracks **only genuinely difficult, non-trivial mathematical work** still open in the Lean formalization. Mechanical parser/syntax/API drift items are excluded.

## Current Snapshot (post-cleanup)

- Proof targets passing: **8 / 25**
- Proof targets failing: **17 / 25**
- Combined phase targets passing: **1 / 7**

Passing proofs: `01, 03, 04, 06, 07, 09, 14, 15`.

## Scope Filter (what is intentionally removed)

The following are **not** tracked here unless they expose deeper theory gaps:
- parser/token issues (`unexpected token`, stray `end`, reserved identifier collisions)
- brittle tactic surface failures when a direct replacement is routine
- API/name drift from Mathlib updates (unless it forces theorem reformulation)

This keeps the file focused on novel proof obligations only.

---

## Phase B — Dynamics / Information / Optimization

### P2 — Fixed-point guarantee (non-expansive regime)
**Hard blocker:** Formalizing the non-expansive fixed-point theorem at the right generality (compactness/convexity assumptions and associated existence argument), not just contraction-specialized cases.

### P5 — Free-energy ↔ log-posterior stationary-point equivalence
**Hard blocker:** Rigorous differential bridge between COEC free-energy stationarity and posterior stationarity in the chosen function-space setting; current failures indicate unresolved derivative-transport reasoning, not a formatting issue.

### P17 — Convex COEC tractability theorem
**Hard blocker:** Completing a coherent convex-analysis argument chain (feasible region structure, convex closure/intersection lemmas, and optimization existence/tractability statements) under consistent typing assumptions.

---

## Phase C — Computability / Complexity

### P8 — Catalytic space compression
**Hard blocker:** Proving meaningful asymptotic compression bounds requires a sharper formal computational model and nontrivial simulation inequalities.

### P16 — COEC → SAT reduction
**Hard blocker:** End-to-end reduction proof still needs mathematically complete correctness + polynomial-size bounds + bidirectional satisfiability correspondence.

### P24 — Probabilistic completeness
**Hard blocker:** Final theorem needs a mathematically clean sample-complexity derivation over Float/Nat interfaces (confidence bound statement and proof architecture), not just syntactic repairs.

---

## Phase D — Structural / Topological / Categorical

### P10 — Persistent homology stability
**Hard blocker:** Formal interleaving/bottleneck stability argument remains incomplete at the theorem level.

### P11 — Hypervector distortion/collision guarantees
**Hard blocker:** High-dimensional concentration argument (distance/inner-product preservation and failure-probability control) remains unfinished.

### P21 — Homotopy lifting robustness
**Hard blocker:** Quantitative robustness extension of homotopy-lifting principles is not yet formally discharged.

### P22 — Hypervector error-correction capacity
**Hard blocker:** Capacity/min-distance/decoding-threshold chain is incomplete and requires substantial coding-theoretic formalization.

### P25 — Index-theoretic COEC manifold result
**Hard blocker:** Core geometric-analytic bridge (typed differential-geometric setup to index statement) remains open and is inherently high-complexity.

---

## Phase E — Security / Monitoring

### P12 — PoC ledger security theorem
**Hard blocker:** Security argument still lacks full reduction-complete formal closure (proof structure is present, but final cryptographic argument chain is incomplete).

### P13 — Runtime drift audit bound
**Hard blocker:** Final concentration-bound closure for drift guarantees remains mathematically incomplete.

---

## Phase F — Physical / Unified Inference Extensions

### P18 — Quantum-COEC speedup
**Hard blocker:** Requires a complete query-model formalization and rigorous Grover-style complexity transfer argument.

### P19 — Landauer work lower bound
**Hard blocker:** Thermodynamic inequality closure (entropy production/work lower bound) is still open.

### P20 — Sheafified active inference equivalence
**Hard blocker:** Full categorical equivalence construction (functorial correspondence + coherence) remains nontrivial and unfinished.

---

## Priority Order (math-first)

1. **P5, P17** (core dynamical/optimization correctness)
2. **P16, P24** (complexity and probabilistic completeness foundations)
3. **P10, P11, P22, P25** (topological/geometric heavy theorems)
4. **P18, P19, P20** (advanced extension layer)

This order maximizes downstream reuse while keeping effort on mathematically substantive closure only.
