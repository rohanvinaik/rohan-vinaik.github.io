# Data Geometry Architecture

Central reference for the unified geometric-computational framework underlying the entire research portfolio. This document serves three purposes: (1) define the domain-invariant theoretical core, (2) catalog the reusable engineering patterns that emerge when the theory meets real systems, and (3) document how each project instantiates both theory and patterns, serving as a library for adapting the architecture to new domains.

---

> **CARDINAL RULE: Internal representation and output representation are DIFFERENT.** The pipeline's ontology lookups, bank routing, and normalization are for INTERNAL coherence. The OUTPUT must emit whatever format the SCORER expects — which is defined by examining the GOLD DATA, not by the pipeline's ontology. A beautifully architected pipeline that outputs the wrong format scores zero. See Pattern 1 (Scorer-First) and Pattern 9 (Projector Boundary).

> **REACHABILITY RULE: F1 < 1.0 is a bug, not a tuning problem.** With a finite corpus and exact-match scoring, 100% recall is achievable through complete encoding + correct navigation. Every gold answer exists at known coordinates in the encoded space and has a deterministic traversal path to it. If the system cannot reach a gold answer, the encoding is incomplete or the navigation is broken — fix the structure, don't tune the weights. See Pattern 22 (Gold Reachability as Encoding Completeness Test).

---

## Part I — Theoretical Core

### 1. Thesis

**The geometry IS the semantics.** Information lives in the geometric relationships between elements, not in the elements themselves. Meaning is positional, relational, and observer-dependent. Constraint is not a limitation on computation but the computational resource that makes tractability possible.

This thesis is domain-invariant. The same structural principles apply whether the domain is genomics, chess, natural language, legal retrieval, proteomics metadata, abstract reasoning, or code quality — only the instantiation changes.

**Corollary — The Infrastructure-First Thesis:** Structured decomposition with geometric coherence detection beats monolithic generation at any scale. Handle 85-90% of the work deterministically through domain-appropriate decomposition, then use neural computation only for the irreducible residual (~10-15%). The residual is small because the constraint structure has already done the hard work.

**Caveat — The Infrastructure Integrity Principle:** When infrastructure handles 85-90% of decisions deterministically, bugs in infrastructure signals propagate to 85-90% of outputs. The neural/LLM residual cannot compensate for wrong structural signals because it *trusts* them. Deterministic does not mean correct. Infrastructure signals must be tested more rigorously than model outputs because they have higher blast radius. (See Pattern 20: Infrastructure Signal Integrity.)

**Corollary — The Computable Query Thesis:** If the domain has a finite, structured answer space, queries compile to bank-space expressions and navigation is pure math on the encoded space. Language enters at the parser boundary and never again. The output string IS a formatted projection of bank coordinates — printf, not generation. See Pattern 21 (Computable Query DSL).

> "Domain knowledge IS the algorithm."

### 2. Genesis Atoms (Tier 0)

Four foundational concepts, each with importance 1.0, that constitute the irreducible basis of the framework. Everything else is derived from or composed of these.

#### 2.1 Orthogonal Ternary Projection (OTP)

A ternary alphabet `{-1, 0, +1}` where `0` is not absence but **orthogonality** — a third informational state. Every relationship in the framework is ternary: support, contradiction, or irrelevance.

**Seven formal principles:**

1. **Ternary completeness** — three-valued logic is informationally complete
2. **Orthogonal independence** — projection bases are independent
3. **Informational Zero** — 0 as transparency, not absence (see §2.2)
4. **Progressive Revelation** — sequential observation reveals latent structure
5. **Minority Channel Advantage** — sparse representations are informationally efficient (see §2.4)
6. **Observer-Conditioned Determinism** — same system, different views depending on observation basis
7. **Geometric information** — meaning is in the geometry of relationships

**Origin:** Observed in GenomeVault (Jul 2025) while solving the ternary DNA encoding problem. The A/C/G/T alphabet naturally maps to ternary when transitions are treated as `{match, mismatch, gap}`, and the gap carries structural information.

**Propagation:** OTP propagates unchanged across 38+ documents in 10+ repos. The core insight is invariant; only the domain of application changes.

**Canonical document:** `ORTHOGONAL_TERNARY_PROJECTION_THEORY_PART2` — 3400 lines, 12+ theorems, connections to Hadamard, CDMA, Compressed Sensing, Bloom Filters, VSAs, and 17 open research questions.

#### 2.2 Informational Zero

The zero in OTP is not "nothing." It is **transparency** — a position orthogonal to the observation axis. Neither supporting (+1) nor contradicting (-1), it creates the geometric structure that makes projection meaningful.

> "The most important digit is the one that says nothing."

In binary logic there is signal and absence. In OTP there is support, contradiction, and *orthogonality*. This third state enables:

- **Sparse efficiency** — fewer non-zero positions means more information per symbol
- **Geometric structure** — zeros define the subspace that non-zeros project into
- **Observer independence** — what is zero from one projection basis may be non-zero from another
- **Silence-as-diagnostic** — a channel emitting zero is not broken; it is reporting "this dimension has no opinion" (see LintGate, emission policy)
- **Dead bank detection** — a bank that is ALL zeros across all candidates is degenerate, not silent. It wastes interference capacity. See Pattern 23 (Signal Distribution Health).

#### 2.3 GenomeVault

The first physical instantiation of OTP, discovered in hydrogen bond chemistry. DNA base pairs create naturally orthogonal reading "lenses" through 2-bond vs 3-bond hydrogen bonding patterns. Privacy-preserving genomic computing with cryptographic guarantees.

**Architecture:** 7-layer privacy pipeline — Byzantine consensus → guide strands → alignment → GDiff encoding → HDC encoding → ZK proofs → PIR queries. Achieves cryptographic privacy with sub-second queries and full analytical utility.

**Significance:** GenomeVault is where OTP was *observed*, not invented. The ternary structure was already there in the chemistry. This is what gives the framework its grounding — it was discovered in nature, not designed.

#### 2.4 Minority Channel Advantage

The minority element in a ternary representation carries disproportionate information per symbol. Fewer non-zero positions = higher surprise per position = more efficient encoding.

When most of a ternary vector is zero (the Informational Zero), the few non-zero positions carry maximum information density. **The rare signal is the valuable signal.** Directly connected to Shannon entropy — low-probability events carry more information.

**Operational consequence:** In Negative Learning, a single "DON'T" censor eliminates more wrong answers than a single "DO" exemplar provides. In OTP evaluation, the banks that fire (non-zero) carry all the discrimination; the banks that stay silent define the subspace. The neural residual learns what NOT to select (censors) more efficiently than what TO select — this asymmetry is fundamental, not accidental.

### 3. The Entity Position Vector — How OTP Becomes Coordinates (Tier 0.5)

**This is the zeroth-order requirement.** Every entity in a Data Geometry system must have a **unique position** in the multi-dimensional bank space. Without unique positions, the geometry is flat — a list, not a structure — and navigation cannot discriminate between entities. If two different entities have the same bank scores, the system is broken at the most fundamental level, equivalent to a database with duplicate keys.

#### 3.1 Signed Hierarchical Position

Each entity carries a **signed position vector** across multiple semantic dimensions. Each dimension has:

- **Sign** (+1 / -1): Direction from the zero state. +1 = more specific (descending the hierarchy). -1 = more abstract (ascending toward universals).
- **Depth**: Distance from zero. How far along the dimension the entity sits.
- **Path nodes**: The hierarchy traversed from zero to this entity's position. This is the explainability — you can trace WHY the entity is at this position.

```
dimension_positions(entity_id, dimension, path_sign, path_depth, path_nodes, zero_state)
```

**Example (sparse-wiki):**
```
Paris:   SPATIAL = +3  (Earth → Europe → France → Paris)
Europe:  SPATIAL = +1  (Earth → Europe)
Earth:   SPATIAL =  0  (the zero state itself)
```

**Example (legal retrieval):**
```
Art. 221 Abs. 1 StPO:
  TOPIC     = +3  (Law → Criminal Law → Coercive Measures → Detention Grounds)
  PROCEDURE = +2  (Procedure → Investigation → Pretrial Measures)
  REMEDY    = +1  (Remedy → Deprivation of Liberty)
  AUTHORITY = +1  (Authority → StPO)

Art. 395 StPO:
  TOPIC     = +2  (Law → Criminal Law → Appeal Procedure)
  PROCEDURE = +2  (Procedure → Appeal → Ordinary Appeal)
  REMEDY    =  0  (informational zero — remedy is orthogonal)
  AUTHORITY = +1  (Authority → StPO)
```

These entities share AUTHORITY (both StPO, same code) but have **completely different positions** on TOPIC, PROCEDURE, and REMEDY. A query about detention navigates to the high-detention region (TOPIC depth 3, path through Coercive Measures → Detention) and finds Art. 221 there. Art. 395 is in a different region entirely (TOPIC path through Appeal Procedure).

**Example (photography — LensDB):**
```
Nikkor 105mm f/2 DC:
  BOKEH     = +1  (quality: 0.92, swirl: 0.40 → t_quality: +1, t_swirl: 0)
  HERITAGE  = +1  (era: 1990s, cult_status: high → t_vintage: +1, t_cult: +1)
  SHARPNESS = +1  (center_wide: 0.88 → t_wide_open: +1)

Sigma 105mm f/1.4:
  BOKEH     = +1  (quality: 0.88, swirl: 0.25 → t_quality: +1, t_swirl: -1)
  HERITAGE  =  0  (era: 2018, cult_status: none → t_vintage: -1, t_cult: 0)
  SHARPNESS = +1  (center_wide: 0.95 → t_wide_open: +1)
```

Different positions on HERITAGE and BOKEH.t_swirl distinguish them even though they share SHARPNESS and BOKEH.t_quality.

#### 3.2 Zero State Placement

Each dimension has a **semantically meaningful zero state** — not an arbitrary origin but the natural centroid of the dimension. This is a query-distribution-aware optimization (see sparse-wiki ARCHITECTURE_DEEP_DIVE Part I):

| Domain | Dimension | Zero State | Why |
|--------|-----------|------------|-----|
| Geography | SPATIAL | Earth | All spatial queries resolve to "where on Earth?" |
| Time | TEMPORAL | Present | All temporal queries measure distance from now |
| Knowledge | DOMAIN | Knowledge | All field queries are subdivisions of knowledge |
| Swiss Law | AUTHORITY | Federal Law | All legal queries resolve within the federal code system |
| Swiss Law | TOPIC | Legal Provision | All topic queries are specializations of "what legal provision?" |
| Photography | QUALITY | Adequate | Most lenses are "adequate" — deviations carry information |

The zero state placement **folds the query distribution**, yielding 3×+ traversal savings. Entities at the zero state (depth 0) are the most-queried. Deviations in either direction (+1 more specific, -1 more abstract) are progressively rarer.

#### 3.3 The Discrimination Guarantee

**If two entities are semantically different, they MUST have different position vectors.** This is not a nice-to-have — it is the fundamental invariant of the geometry. Violations mean:

- The hierarchy is too shallow (entities collapse to the same depth)
- The dimension set is too narrow (entities that differ on an unmeasured dimension appear identical)
- The concept vocabulary is too coarse (different concepts mapped to the same anchor)

**Testing the guarantee:** For any two entities that should be distinguishable, compute the Hamming distance of their ternary signature vectors. If the distance is 0, the geometry is broken for those entities. The fix is structural: add dimensions, deepen hierarchies, or refine the concept vocabulary — never try to compensate with a model.

#### 3.4 Banks as Concurrent Signed Dimensions

Each bank in the system is an **independent signed dimension** (or set of sub-dimensions). Banks DO NOT share activation — a GEOGRAPHY anchor activates only the SPATIAL bank, a KNOWN_FOR anchor activates only the MENTAL bank (sparse-wiki pattern). This prevents semantic bleeding.

Entities are scored in each bank independently. The interference pattern across banks (OTP) is what produces the final relevance signal. But the prerequisite is that **each bank's per-entity scores are unique enough to discriminate**.

> "Instead of one spreading activation network, run multiple concurrent networks, each carrying activation through a different semantic channel." — sparse-wiki ARCHITECTURE_DEEP_DIVE Part II

#### 3.5 Navigation as Set Operations

Given an entity's position vector and a query's activation pattern, navigation is **set operations on anchor sets**:

- **Intersection** (shared meaning): `query.anchors ∩ entity.anchors` — what the query and entity have in common
- **Symmetric difference** (distinguishing features): `query.anchors △ entity.anchors` — what makes them different
- **Jaccard similarity** (semantic overlap): `|A ∩ B| / |A ∪ B|` — how much do the anchor sets overlap?

These set operations form a compositional grammar. Complex queries decompose into set expressions:

- "Statutes about detention AND proportionality" = intersection of detention-anchored and proportionality-anchored entities
- "Courts in criminal domain that cite detention statutes" = intersection of domain-filtered courts with citation-graph neighbors of detention statutes

The result is structured semantic reasoning — no embeddings, no language models, no black boxes. Every step is auditable.

### 4. First Formalizations (Tier 1)

Concepts that take the genesis atoms and give them formal mathematical or computational structure.

#### 4.1 Geometric Semantic Encoding (GSE)

Takes OTP's claim literally — "information is in the geometry of relationships" — and builds a semantic encoder around it.

**Architecture:**
- 8 semantic banks × 1024 dimensions = 8192-D space
- 62 Wierzbicka NSM (Natural Semantic Metalanguage) primitives as the basis set
- Zero learnable parameters — structure is mathematically defined, not learned
- 100% precision routing benchmark

**Core claim:** You don't need to *learn* what words mean if you can ground them in a well-structured geometric space. The geometry IS the semantics. Position in high-dimensional space corresponds directly to meaning.

**Connection to OTP:** The banks are orthogonal projections. The encoding is geometric. The meaning is relational. GSE is what happens when you take OTP seriously and build a semantic encoder around it.

**Downstream consumers:** sparse-wiki, Grail (Layer 0), ARC solvers, semantic probing tools, semantic knowledge graph.

**Key documents:** `Papers/Core Documents/GSE/` (11 documents), `Computational_Semantics_Theory`, `GEOMETRIC_SEMANTIC_COMPUTING_THESIS`.

#### 4.2 COEC — Constraint-Oriented Emergent Computation

Formal 7-tuple: `(S, C, E, Phi, R, I, P)`. Computation as trajectory through constrained state space. 9 computational classes. Proof of Turing universality.

**The key move:** Instead of specifying what a system should DO, specify what it CANNOT do. Behavior emerges from the interaction of constraints, not from explicit instruction.

- OTP gives the **representational** theory (ternary, geometric, relational)
- COEC gives the **computational** theory (constraint-bounded trajectory)
- Together they form the Constraint/OTP stream

**Compositional amplification:** Specific constraint pairs that co-support are stronger than the sum. This is not generic — the amplifying pairs are domain-specific and must be discovered empirically:
- In chess (Yami): navigator + strategy agreement amplifies
- In legal retrieval (swiss_legal): precedent + authority = 1.5x, precedent + rule = 1.0x, authority + fact = 0.8x
- In proteomics (NCEMS): cell-line + disease + tissue coherence amplifies all three

#### 4.3 FDSC Framework — Fluid Distributed Super-Computer

Privacy-preserving collaborative data analysis combining geometric feature extraction and hyperdimensional computing within a distributed architecture.

**Core principles:**
- **Geometric Feature Extraction** — persistent homology captures clusters, holes, connectivity patterns across scales
- **Hyperdimensional Encoding** — features encoded into high-dimensional vectors (thousands of dimensions)
- **Privacy-Preserving Computation** — nodes contribute only encoded information; raw data never leaves its source
- **Fluid Scalability** — dynamic participation without centralized control

**Key property:** FDSC preserves **exact geometric structure** rather than applying differential privacy noise. The hyperdimensional encoding connects directly to OTP's claim that information is in the geometry of relationships.

### 5. The Four Intellectual Streams

The entire framework organizes along four streams. Projects may participate in one or more:

| Stream | Core Question | Genesis Concept |
|--------|--------------|-----------------|
| **constraint-otp** | How does constraint create structure? | OTP, Informational Zero, GenomeVault |
| **semantic-ai** | How is meaning encoded geometrically? | GSE, sparse-wiki |
| **classical-ai** | What did Minsky/Winston get right? | Society of Mind, Negative Learning, Near-Miss Learning |
| **meaning-interface** | How do humans and machines share meaning? | Constrained Hallucination, Phenomenology of Alignment |

**Cross-stream projects:** The most powerful results come from projects that span multiple streams. Kaggle Killer is the only project spanning all four.

---

## Part II — Engineering Patterns

These are the reusable patterns that emerge when the theory meets real systems. Each pattern was discovered through implementation, validated across multiple projects, and refined through competition pressure. They are listed in the order a new project would typically encounter them.

### Output Type Taxonomy

Before selecting patterns, identify the output type. The output type determines which patterns dominate the pipeline design:

| Output Type | Structure | Example | Dominant Patterns | Less Relevant Patterns |
|------------|-----------|---------|-------------------|----------------------|
| **Set** | Variable-size collection of items | swiss_legal: set of citations | Emission policy (P8), discovery/evaluation separation (P14), healing (P18) | Column strategy (P12), ordinal optimization |
| **Table** | Per-field, per-row structured records | NCEMS: 81 SDRF columns x N rows | Column strategy (P12), emission policy (P8), shadow ledger (P5), symbolic healing (P10) | Ordinal optimization |
| **Ordinal scalar** | Single integer from a ranked scale | TriageGeist: ESI 1-5 | Confidence-gated routing (P13), hard rule override (P6b), Kuramoto convergence (P7b) | Emission policy (P8), column strategy (P12) |
| **Categorical** | Single label from unranked classes | Standard classification | Bank voting, calibrated thresholds | Ordinal optimization, emission policy |
| **Sequence** | Ordered list where position matters | Proof steps, reasoning chains | Progressive revelation, constraint propagation | Set-level emission |

**Key consequence:** For set-valued output, the pipeline must decide *how many* items to emit (precision-recall tradeoff). For ordinal output, the pipeline must decide *which rank* (adjacent-class disambiguation). For table output, the pipeline must decide *which cells to fill* (per-column emission policy). These are structurally different decisions and require different coherence methods.

### Pattern 1: Scorer-First Orientation

**Before building anything, understand the evaluation function.** The scorer defines what "correct" means, and its properties constrain the entire pipeline.

**Key scorer properties to identify:**
- **Aggregation method** — Macro F1 (each instance equally weighted) vs. micro (each prediction equally weighted). Macro means one bad instance tanks the score.
- **Match semantics** — Exact string match (swiss_legal) vs. fuzzy clustering (NCEMS uses difflib at threshold 0.80). Fuzzy means "Homo sapiens" = "Human" — semantic identity suffices.
- **Set vs. sequence** — Set-level (swiss_legal: predicted citations vs. gold citations) vs. row-level (NCEMS: per-file SDRF rows). Set-level means order doesn't matter; what matters is coverage.
- **Variable output size** — Gold sets range from 1 to 47 citations per query (swiss_legal), or vary by number of raw files per PXD (NCEMS). The pipeline must adapt output size, not use fixed counts.

**Scorer-specific post-processing:** Different scorers benefit from different optimization strategies applied AFTER the main pipeline produces raw output:

| Scorer | Post-Processing | Mechanism | Example |
|--------|----------------|-----------|---------|
| **Macro F1** (set-valued) | Emit/reject threshold calibration | Optimize the confidence threshold that decides which candidates to include | swiss_legal: per-bank ternary thresholds |
| **Fuzzy F1** (string-clustered) | Value normalization to match scorer's clustering | Map variant forms to the most common canonical form | NCEMS: `NT=` format normalization, case snapping |
| **QWK** (ordinal) | Ordinal threshold optimization on probability simplex | Compute expected value from class probabilities, optimize N-1 bin boundaries via Nelder-Mead | TriageGeist: 4-threshold optimization on OOF probabilities |
| **Accuracy** (categorical) | Calibrated probability thresholds | Adjust decision boundary per class to account for class imbalance | Standard classification |

This is a free optimization step — it doesn't change the pipeline, only how raw output is converted to submission format. Implement the scorer first (Phase 1 of the adaptation checklist), then build the post-processing after the pipeline produces raw output.

**Validated in:**
- swiss_legal: Citation-level Macro F1, exact string match. Predicting too few hurts recall; too many hurts precision.
- NCEMS: Column-level Macro F1 with difflib clustering at 0.80. "Q Exactive" = "Q-Exactive" cluster together; focus on semantic correctness, not exact formatting.
- TriageGeist: QWK threshold optimization improved score by converting probability simplex to ordinal bins with optimized boundaries.

### Pattern 2: Domain Classification as Constraint (Scale -1)

**Before any extraction or retrieval, classify the input into domain categories to eliminate 60-80% of the search space.** This is always the first pipeline stage.

**Implementation pattern:**
1. Define domain taxonomy as an enum with associated metadata (codes, divisions, keywords, expected output ranges)
2. Classify using keyword matching — no neural network needed for well-structured domain taxonomies
3. Multi-label: inputs can activate multiple domains simultaneously
4. Return activated vocabulary subsets and expected output properties

**Validated in:**
- swiss_legal: `DomainClassification` with 10 `LegalDomain`s, each mapping to statute codes + court divisions + docket prefixes. Eliminates wrong-domain statutes before any retrieval.
- NCEMS: `SchemaProfile` with 10 schema families (synthetic, microbial, plant, cell_line, tissue, etc.). Determines which SDRF columns are expected, suppressed, or require title/abstract evidence.

### Pattern 3: Multi-Scale Lens Architecture

**The unifying meta-pattern.** Any complex signal can be decomposed into orthogonal projections (lenses) applied at hierarchically nested scales. The decomposition is informational — each lens/scale pair captures a unique aspect, and mutual orthogonality ensures no redundancy.

This is OTP applied to the decomposition itself: each lens/scale partition is ternary (relevant / anti-relevant / orthogonal to this lens at this scale).

**Critical property — residual passing:** Each scale resolves uncertainties left by the scale below it. Higher scales only fire when lower scales have ambiguity. This is the GSE residual principle — don't compute what lower scales already resolved.

**The canonical scale hierarchy (from NCEMS, generalized):**

| Scale | Name | Cost | Precision | Recall | When to Fire |
|-------|------|------|-----------|--------|-------------|
| -1 | **External Metadata** | Free | Very high | Low-medium | Always — use API/structured data first |
| 0 | **Lexicon/Ontology Scan** | Zero tokens | High | Medium | Always — deterministic term-to-vocabulary mapping |
| 0.5 | **Pattern Extraction** | Zero tokens | High | Low | Always — regex for structured formats (citations, identifiers, formulas) |
| 1 | **Context Window** | Zero tokens | Medium | Medium | When Scale 0 is ambiguous — sentence-level disambiguation |
| 2 | **Section Cross-Validation** | Zero tokens | Medium | High | When Scale 1 can't confirm — abstract confirms methods, filenames corroborate |
| 3 | **Document Coherence** | Zero tokens | Medium | High | When cross-section validation completes — does the full extraction make sense? |
| 3.5 | **Coherence Inference** | Zero tokens | Medium | Medium | When evidence is absent but inferrable — sex from anatomy, disease from cell line |
| 3.75 | **Symbolic Healing** | Zero tokens | High | Medium | When confident values imply uncertain ones — constraint propagation |
| 4 | **Neural Residual** | Tokens | Variable | Variable | Only for the ~10-15% the symbolic pipeline can't resolve |

**Instances across the portfolio:**

| Project | Banks/Lenses | Scale Range | Neural Residual |
|---------|-------------|-------------|-----------------|
| **NCEMS** | 10 SDRFBanks | Scale -1 to 3.75 + LLM residual | Constrained LLM (Outlines/Gemini) |
| **swiss_legal** | 8 evaluation banks | Scale -1 to 3 + SoM navigator | 8-specialist SoM (~50K params) |
| **Yami** | 6 signal banks | Full pipeline deterministic | 294K Balanced Sashimi selector |
| **ARC-2 Solver** | 5 lenses x 4 scales | 20-cell decomposition | 8 mutually-teaching networks |
| **GSE** | 8 semantic banks | Word to sentence | None (zero parameters) |
| **GenomeVault** | H-bond reading lenses | Base to chromosome | HDC encoding |
| **LintGate** | 6 diagnostic channels | File to cross-project | Behavioral compass |

**Origin:** First appeared implicitly in GenomeVault (hydrogen bond chemistry creating orthogonal reading lenses). Made explicit as a general theory in Oct-Dec 2025 during ARC development. Validated as a competition pattern in NCEMS (Mar 2026).

### Pattern 4: Two-Layer Graph (Discovery + Anchors)

**Layer 1 (Citation/Link Graph):** Direct structural connections — what cites what, what links to what. This is the "obvious" graph. Enables spreading activation from seed entities.

**Layer 2 (Anchor Layer):** Shared semantic vocabulary — entities connected through common concepts even when they never co-occur in Layer 1. This finds the connections the citation graph can never reach.

**Key insight (from swiss_legal):** Art. 221 StPO (detention) and Art. 382 StPO (appeal standing) share the anchor `{StPO}` — the anchor layer discovers Art. 382 even though the citation graph can never reach it from Art. 221, because no court decision cites both. More powerfully, concept anchors are language-agnostic: "detention" matches "detention" regardless of whether the corpus text says "Untersuchungshaft" (DE) or "detention" (FR). Anchor set intersection IS the similarity score, bypassing cross-lingual search entirely.

**Implementation pattern:**
1. Build Layer 1 from explicit cross-references (citations, links, co-occurrences)
2. Build Layer 2 from structural metadata (section hierarchy, code membership, keyword overlap) and/or concept anchors (language-agnostic semantic decomposition)
3. Discovery traverses BOTH layers independently — no cross-layer bleeding
4. Per-bank spreading activation on Layer 2 (sparse-wiki Part II): multiple concurrent networks, each carrying activation through a different semantic channel

**Validated in:**
- swiss_legal: Layer 1 = citation graph (statute-to-court, court-to-court). Layer 2 = concept anchor index from typed skeleton extraction (language-agnostic Jaccard matching).
- NCEMS: Layer 1 = co-occurrence in public SDRF corpus. Layer 2 = ontology term hierarchy (PSI-MS, UNIMOD, DOID).
- sparse-wiki: Layer 1 = Wikipedia link graph. Layer 2 = signed semantic edges.

### Pattern 5: Shadow Ledger / Evidence Container

**Everything extracted is stored in a shadow container that is intentionally richer than the final output.** The shadow ledger holds all evidence — including values that never become emitted output. This separation is critical: extraction maximizes recall; emission maximizes precision.

**Evidence typing (from NCEMS `ShadowLedger`):**

| Scope | Meaning | Emit? |
|-------|---------|-------|
| **SAMPLE** | Directly about the experimental samples | Yes — high confidence |
| **BACKGROUND** | Mentioned in intro/discussion as context | No — would be a false positive |
| **METHOD_ONLY** | Appears in methods without sample-binding context | Maybe — depends on schema family |
| **HOST_SYSTEM** | Host organism for xenograft/infection/expression | Context only |
| **REAGENT_MEDIA** | Buffer component, culture media ingredient | No — not sample metadata |

**Each evidence record stores:**
- Value (raw extracted text)
- Normalized value (canonical form)
- SDRF key / target field
- Source section (where in the document it was found)
- Confidence score
- Scope classification (above)
- Context snippet (surrounding text for trajectory disambiguation)
- Discovery source provenance (which pipeline stage found it)

**The key principle:** The shadow ledger is never pruned. Even rejected evidence stays in the ledger for debugging, healing, and coherence calculations. The projector (Pattern 9) decides what crosses the boundary into output.

**Validated in:**
- NCEMS: `ShadowLedger` with `TypedEvidence` records, scope classification via `classify_scope()`
- swiss_legal: `EvidenceLedger` with `CitationSignals` records, discovery source tracking

### Pattern 6: Bank Evaluation and Coherence

**Every candidate is evaluated by ALL banks independently. The coherence pattern across banks determines the final decision.**

The bank evaluation pattern has three variants, selected based on the output type (see Output Type Taxonomy):

#### Variant 6a: OTP Ternary Interference (for set-valued output)

Best when the decision is emit/reject for each candidate in a set.

```
For each candidate:
  1. Score on each bank independently (continuous 0.0-1.0)
  2. Convert to ternary: +1 (supports), 0 (orthogonal), -1 (opposes)
  3. Count supports and opposes across all banks
  4. Compute interference pattern:
     - 3+ supports -> constructive interference -> emit
     - 2+ opposes -> destructive interference -> reject
     - Mixed -> ambiguous -> route to trajectory disambiguation
  5. Apply COEC compositional amplification for co-supporting bank pairs
  6. Compute final_score = weighted_raw_scores + interference_bonus
```

Ternary conversion thresholds must be calibrated per bank. Different banks have different natural score ranges. A threshold of 0.3 for AUTHORITY may be equivalent to 0.2 for RULE in terms of signal strength.

**Validated in:** swiss_legal (8 banks, ternary interference + COEC bonuses), Yami (6 banks, holographic coherence).

#### Variant 6b: Continuous Signals with Constraint Bounds (for ordinal/regression output)

Best when banks produce continuous estimates that must be fused into a single value.

Each bank returns a richer signal than ternary:
```
BankSignal(
    estimate=2.5,      # continuous point estimate (e.g., ESI 1.0-5.0)
    confidence=0.75,   # how certain this bank is
    floor=2,           # hard minimum (this bank says "MUST be >= 2")
    ceiling=3,         # hard maximum (this bank says "MUST be <= 3")
    evidence="..."     # human-readable provenance
)
```

Coherence is computed via **Kuramoto-style convergence** (see Pattern 7b) rather than ternary interference. The floor/ceiling constraints propagate as hard bounds that override the weighted average — if any bank constrains the range, the final answer stays within it.

**Validated in:** TriageGeist (11 banks, continuous ESI estimates with floor/ceiling bounds).

#### Variant 6c: Confidence-Scoped Evidence (for table/structured output)

Best when banks produce evidence with provenance that determines emission eligibility.

Each bank returns evidence with scope classification:
```
TypedEvidence(
    value="breast cancer",
    normalized="breast adenocarcinoma",
    sdrf_key="Characteristics[Disease]",
    source_section="ABSTRACT",   # where in the document
    confidence=0.75,
    scope=EvidenceScope.SAMPLE,  # vs BACKGROUND vs METHOD_ONLY
    context_snippet="..."        # surrounding text for trajectory
)
```

Coherence is determined by cross-field constraint propagation (Pattern 10) rather than bank-level interference. The emission policy (Pattern 8) gates which evidence crosses the shadow-to-output boundary based on scope, source authority, and schema family.

**Validated in:** NCEMS (10 SDRFBanks, typed evidence with scope classification).

#### Hard Rule Override (Scale 0 Priority)

Across all variants, some signals are so authoritative that they **bypass coherence entirely**. These are deterministic ground truths — clinically unambiguous, legally explicit, or structurally guaranteed.

Hard rules fire FIRST and return immediately if matched. The coherence computation never runs for these cases.

| Domain | Hard Rule | Confidence | Bypasses |
|--------|-----------|-----------|----------|
| Clinical triage | GCS <= 8 -> ESI 1 (comatose = resuscitation) | 0.99 | All coherence + model |
| Clinical triage | Cardiac arrest complaint -> ESI 1 | 0.96 | All coherence + model |
| Legal retrieval | Explicit citation in query text ("Art. 221 StPO") -> guaranteed candidate | 1.0 | Bank evaluation |
| Proteomics | PRIDE API organism/instrument -> near-ground-truth | 0.95 | Lexicon + LLM extraction |
| Chess | Forced mate detected -> only legal move | 1.0 | All coherence + model |

**The principle:** Not every decision needs the full pipeline. The most authoritative signals should short-circuit to output immediately. The pipeline's value is for the ambiguous cases — routing unambiguous cases through it wastes computation and risks contamination from weaker signals.

#### COEC Compositional Amplification

When specific bank pairs co-support, the combined signal is stronger than the sum. These pairs must be discovered empirically per domain. Two forms exist:

**Amplification bonuses** (additive): "These pairs co-supporting increases the score."

| Domain | Amplifying Pairs | Bonus |
|--------|-----------------|-------|
| Legal retrieval | precedent + authority | +1.5 |
| Legal retrieval | precedent + rule (anchor overlap) | +1.0 |
| Legal retrieval | authority + fact (same code section) | +0.8 |
| Chess | navigator + strategy agreement | Holographic coherence |

**Constraint clamping** (conditional): "These pairs co-occurring clamps the output to a specific range." This is richer than a bonus — it encodes domain reasoning as conditional rules.

| Domain | Condition | Clamped Output |
|--------|-----------|---------------|
| Clinical triage | severity <= 2.0 AND consciousness <= 2.5 | ESI <= 2, confidence >= 0.85 |
| Clinical triage | fever AND immunosuppressed | ESI <= 2.5 (sepsis risk) |
| Clinical triage | chest pain AND cardiovascular derangement | ESI <= 2 |
| Clinical triage | all banks normal AND minor complaint | ESI >= 4.5 |
| Proteomics | cell-line MCF-7 identified | Implies female + breast cancer + cell line material |

Constraint clamping is the COEC principle in its most explicit form: constraints compose to narrow the output space. Each rule is domain physics, not statistical pattern.

**The Informational Zero in bank evaluation:** A bank returning 0 (or neutral confidence) is not "missing data." It is a confident statement: "this dimension has no opinion about this candidate." This is different from -1 / low-estimate ("this dimension actively opposes") and +1 / high-estimate ("this dimension supports"). The zero shapes the geometric subspace that the non-zero signals project into.

### Pattern 7: Coherence Methods

Two coherence methods exist for resolving ambiguity. Choose based on what needs resolving:

#### Variant 7a: Trajectory Disambiguation (for candidate identity)

**"Is this the right candidate?"** — For ambiguous candidates (supports = 2-3, interference in the middle band), compute similarity at INCREASING DECOMPOSITION DEPTHS.

**The core insight (sparse-wiki Part VI):** Correct matches CONVERGE (similarity increases with depth). Wrong matches DIVERGE (similarity decreases with depth).

**Implementation pattern:**
1. Start with surface-level similarity (direct feature overlap)
2. Expand both sides one hop through shared entities, recompute similarity
3. Expand again (2nd order anchors)
4. Check the trajectory: is similarity increasing (converging) or decreasing (diverging)?
5. Dynamic weighting: more uncertain candidates get more trajectory influence on their final score

**Context-window variant (NCEMS):** Instead of graph hops, use expanding text windows (+/-50 / +/-150 / +/-300 chars). Count domain-specific anchor terms in each window. Convergence = correct assignment; divergence = false positive.

**Best for:** Set-valued output where each candidate is independently assessed. Resolves "should this citation / this term be included?"

**Validated in:**
- swiss_legal: `trajectory.py` — Jaccard similarity at increasing anchor decomposition depths
- NCEMS: `coherence.py` — anchor term density at expanding context windows, used to disambiguate OrganismPart vs Disease context (e.g., "brain" as tissue origin vs "brain cancer" as disease)

#### Variant 7b: Kuramoto Convergence (for parallel estimate fusion)

**"What's the consensus across banks?"** — When multiple banks produce continuous estimates of the same quantity, measure their agreement to determine confidence.

**Implementation pattern (from TriageGeist `coherence.py`):**
1. Collect all bank estimates with their confidences
2. Compute confidence-weighted mean (the consensus estimate)
3. Compute variance across bank estimates (how much do they agree?)
4. Apply nonlinear confidence boost based on variance:
   - Low variance (std < 0.3): strong convergence -> +0.25 confidence boost
   - Moderate (std 0.3-0.6): moderate convergence -> +0.15
   - High (std 0.6-1.0): weak convergence -> +0.05
   - Very high (std > 1.5): strong divergence -> -0.15 confidence penalty
5. Apply hard floor/ceiling constraints from individual banks
6. Feed interaction rules (COEC constraint clamping) on top of convergence

**Best for:** Ordinal or continuous output where banks produce parallel estimates that must be fused. Resolves "what ESI level? what severity score?"

**The Kuramoto analogy:** Like coupled oscillators synchronizing, banks that independently arrive at similar estimates produce a phase-locked consensus with higher confidence than any individual estimate. Banks that disagree produce destructive interference — low confidence, route to model.

**Validated in:**
- TriageGeist: 11-bank Kuramoto convergence with 6 interaction rules, producing ESI 1-5 decisions with confidence gating to model residual

### Pattern 8: Emission Policy (Schema-Family-Specific Rules)

**Not all evidence should be emitted. The emission policy defines per-schema-family rules for what crosses the boundary from shadow to output.** This is where domain knowledge gates pipeline output.

**Policy dimensions:**
- **Suppress columns** — these are never emitted for this schema family (e.g., `Sex` for microbial studies, `CellLine` for tissue studies)
- **Methods-allowed columns** — evidence from methods sections can be emitted (normally only title/abstract evidence qualifies)
- **Title/abstract-only columns** — evidence must come from the most authoritative sections
- **Expected columns** — these columns are expected to be filled; absence triggers healing
- **Output confidence thresholds** — minimum confidence per column before emission (e.g., Disease: 0.60, CellLine: 0.70, Sex: 0.70)

**Tiered emission (from swiss_legal):** When a discovery phase (e.g., citation graph harvest) produces thousands of structurally-valid candidates that all score highly on structural banks, flat score-based emission fails. Use tiered emission with per-tier caps:
- Tier 1: Framework/hard-rule candidates (curated, always emitted)
- Tier 2: Text-matched candidates (BM25/regex, need 1+ bank support)
- Tier 3: Structurally-discovered candidates (graph traversal, need 3+ bank supports)

Each tier has its own max count. This preserves targeted signals while limiting structural noise from harvest methods that trivially satisfy structural banks.

**The asymmetric emission principle:** Emission is asymmetric by design. In-domain evidence gets 0 (neutral), not +1 (support). Only wrong-domain evidence gets -1 (suppress). This prevents domain-match from inflating scores for everything while still penalizing cross-domain noise.

**Validated in:**
- NCEMS: 10 schema families (synthetic, biochemical, microbial, plant, cell_line, cell, tissue, biofluid, atlas, generic), each with explicit suppress/allow/expect rules
- swiss_legal: Domain-based emission with tiered candidate pools and per-tier score thresholds

### Pattern 9: Projector Boundary (Shadow to Output)

**The explicit boundary between shadow evidence and final output.** The projector selects, filters by schema policy, and formats. Extraction is separated from emission.

**The projector does NOT extract.** It only:
1. Selects output candidates from shadow evidence (applying confidence thresholds)
2. Applies schema/emission policy (suppressing, requiring source authority)
3. **Selects the correct REPRESENTATION for output** — the shadow holds BOTH normalized forms (for internal routing) AND original text (for scoring). The projector emits whichever representation the scorer expects.
4. Returns projection-ready maps for the output writer

**The printf projection principle:** When the answer space is finite and fully encoded, projection is formatting, not generation. A citation string is a composition of bank coordinates formatted with sprintf/printf. A structured metadata row is typed fields formatted per schema. The projector translates internal coordinates to external strings — no ambiguity, no generation, no hallucination.

**The dual-representation principle (CRITICAL):** Every extraction should store TWO forms:
- `value`: normalized/canonical form for internal use (bank routing, deduplication, coherence)
- `raw_span`: original text as it appears in the source input

The projector's job is to select WHICH form crosses the boundary. If the scorer compares raw strings (difflib, exact match), emit `raw_span`. If the scorer expects ontology identifiers, emit `value`. **This decision is determined by examining the gold data, not by the pipeline's architecture preferences.**

**The NCEMS catastrophe:** The pipeline stored both forms correctly — `value` = `"NT=Trypsin;AC=MS:1001251"`, `raw_span` = `"Trypsin Gold (Promega)"`. But the projector emitted `value` when the gold contained verbatim text. 31% of output was in the wrong format. Zero percent matched. This one projector decision was worth more F1 than all other improvements combined.

**Why this separation matters:** The same shadow ledger can be projected differently for different purposes (submission, debugging, auditing). The extraction logic never knows about output constraints. The emission logic never knows about extraction internals.

### Pattern 10: Symbolic Healing (Constraint Propagation)

**When confident values in one dimension imply values in other dimensions, propagate those implications symbolically — no LLM needed.**

**Implementation pattern (from NCEMS `symbolic_healing.py`):**

Stage 1: **Constraint propagation** from confident to uncertain cells.
- Cell line MCF-7 (confident) -> implies female, breast cancer, cell line material type
- Disease "Alzheimer" (confident) -> implies brain, elderly age range
- Instrument "Q Exactive" (confident) -> implies HCD fragmentation

The constraint graph is **domain physics**, not training data. These are facts from ATCC/Cellosaurus, mass spectrometry textbooks, and clinical knowledge.

Stage 2: **Competitive counterfactual** across coupled uncertain cells.
- Enumerate combinations of candidate values
- Score each combination by cross-field coherence rules
- Pick the winner — the combination where the most constraints are satisfied
- Falls back to greedy if enumeration exceeds 5000 combinations

**The ARC connection:** This is the ARC-2 Solver's elimination strategy applied to structured metadata. Eliminate incoherent combinations; compose from what remains.

### Pattern 11: External Ontologies/Databases as Parsers

**Don't hand-curate vocabulary — use existing domain databases as zero-cost parsers.**

Like GSE uses SentiWordNet (117K terms), VerbNet (6K), NRC (14K) as parsers for semantic banks, domain-specific projects use:

| Project | External Databases | Scale |
|---------|-------------------|-------|
| NCEMS | PSI-MS (4,071 terms), UNIMOD (1,560), DOID (14,532), Cell Ontology (18,884) | ~39K terms |
| swiss_legal | laws_de.csv (272K articles), court_considerations.csv (2.47M paragraphs) | ~2.7M entries |
| sparse-wiki | Wikipedia (250K entities, 1.5M anchors) | 250K entities |
| GenomeVault | hg38/hg19/chm13 reference genomes | ~3.2B bases |

**The pattern:** Each term is stored with its hierarchy for signed-distance navigation (MentalAtlas DimensionPosition pattern). Lookup is O(1) by name/synonym. Hierarchy enables "is-a" traversal for fuzzy matching.

### Pattern 12: Column/Field Strategy Map

**Every output dimension needs an explicit extraction strategy.** This prevents implicit assumptions and makes coverage gaps visible.

**Strategies (from NCEMS `column_strategy.py`):**

| Strategy | Description | Token Cost | Precision |
|----------|-------------|------------|-----------|
| **ONTOLOGY** | Closed vocabulary, deterministic ontology lookup | 0 | Very high |
| **API/PRIDE** | Sourced from external API (ground-truth adjacent) | 0 (network) | Very high |
| **PATTERN** | Structured format extracted by regex | 0 | High |
| **FILENAME** | Extracted from input file names | 0 | High |
| **COHERENCE** | Inferable from other extracted values | 0 | Medium |
| **LLM** | Open vocabulary, needs LLM extraction | Tokens | Variable |
| **SKIP** | Template-only column, always default value | 0 | N/A |

**The key insight:** Columns without an explicit strategy will be handled inconsistently. Mapping all 81 SDRF columns (NCEMS) or all citation types (swiss_legal) to strategies makes the engineering plan legible and the gaps actionable.

### Pattern 13: The Neural Residual (Typed Skeleton Extraction)

**The LLM fires only for the ~10-15% of output that the symbolic pipeline cannot resolve.** When it fires, it fills typed holes in predetermined skeletons — it never generates freely.

#### The Typed Skeleton Principle

LLMs should NEVER generate values. They fill typed holes in predetermined skeletons with enum-constrained values. JSON schema enforcement makes hallucination impossible by construction. This applies to concept extraction, anchor assignment, and any LLM-mediated step.

**Implementation pattern:**
```
Skeleton: {
    "concepts": List[str],           # open but bounded by prompt
    "domain": Enum["criminal", "civil", "public", ...],
    "court_type": Enum["BGE", "ATF", "DTF"],
    "relevance": Enum["high", "medium", "low"]
}
```

The LLM receives the skeleton with typed holes and fills them. Constrained decoding (Outlines, structured outputs API) guarantees every token is from the allowed vocabulary. The skeleton IS the contract — anything outside the skeleton is discarded.

**Three integration modes (ordered by constraint strength):**

1. **Constrained decoding** (Outlines + local model): Every output token is guaranteed to be from a pre-defined vocabulary via Pydantic Literal types. The model CAN'T hallucinate values outside the vocabulary. Best for concept extraction, anchor assignment, domain classification.

2. **Candidate selection** (Claude/Gemini): The LLM receives structured candidates (A, B, C, D) with evidence summaries and selects IDs or abstains. No free-text generation reaches the output.

3. **Boundary disambiguation** (local Ollama): The LLM receives structured patient/case data and picks between exactly 2 options (e.g., "ESI 3 or ESI 4?"). The LLM resolves the boundary, not the full classification. Only fires when the model is uncertain between adjacent classes.

#### Confidence-Gated Routing

The pipeline routes cases through a cascade where each level is slower/more expensive but handles harder cases. Confidence gates determine when to escalate:

```
Input -> Scale 0-3: Geometric pipeline (deterministic, zero tokens)
           |
           +-- confidence >= threshold_high -> EMIT (done, ~85% of cases)
           |
           +-- confidence < threshold_high -> Scale 4: Trained model (fast, ~10-15%)
                  |
                  +-- model confidence high -> EMIT
                  |
                  +-- model top-2 gap < uncertainty_threshold -> Scale 5: LLM (~3-5%)
                         |
                         +-- LLM fills typed skeleton -> EMIT
```

**Key property:** Each level is cheaper/faster than the next. The gate determines whether escalation is needed. Cases that the geometric pipeline handles with high confidence never touch the model or LLM — saving tokens, compute, and latency.

#### Negative Learning and K-Line Memories in the Neural Residual

The neural residual learns what NOT to select (censors) more efficiently than what TO select. This follows directly from the Minority Channel Advantage (Genesis Atom 2.4): a single "DON'T" eliminates more wrong answers than a single "DO" provides.

**Implementation:**
- **Hard negative mining**: For each positive example, mine structurally similar negatives (same domain, same code, but wrong citation). These are the cases where the deterministic pipeline is most likely to fail.
- **Asymmetric loss**: 10x penalty for false positive censors (saying "this IS gold" when it isn't) vs. false negatives. Precision on the censor signal matters more than recall — a missed censor is a false positive in the output.
- **K-line memories** (Minsky): Encode patterns like "THIS is always wrong" as persistent memories. A K-line memory fires when the current candidate matches a known-bad pattern. Three censor types: move/candidate censors, strategy/pattern censors, and combination censors (this pair of candidates never co-occurs).

**The asymmetry is fundamental:** In a sparse answer space (the correct citations are a tiny fraction of all candidates), learning to eliminate is mathematically more efficient than learning to select. Each censor removes candidates from the search space; each exemplar only confirms one.

**Validated confidence thresholds:**
- TriageGeist: geometric threshold = 0.70 (resolves ~75% of cases), LLM uncertainty threshold = 0.15 (top-2 probability gap)
- NCEMS: per-column confidence thresholds (Disease: 0.60, CellLine: 0.70, Sex: 0.70)
- swiss_legal: interference supports >= 3 for constructive (emit), <= 1 for reject

**The Constrained Hallucination principle:** The LLM's output is untrusted intermediate. The grammar/schema constrains it to valid output. Hallucination is channeled into the structured output space where it becomes *useful* (creative extraction of cell types, treatments) rather than harmful (inventing instruments that don't exist).

### Pattern 14: Discovery vs. Evaluation Separation (with Categorical Pre-Filtering)

**Discovery generates the candidate set. Evaluation scores every candidate independently. These are separate pipeline phases.** But between discovery and evaluation, insert a categorical pre-filter: **don't do work that provably can't produce results.**

#### Phase 0: Categorical Pre-Filtering

Before evaluating candidates, filter to the structurally-possible subset. If a candidate is in the wrong structural category, no amount of bank scoring will make it right — skip it before evaluation.

**The principle:** Categorical impossibility is cheap to check and eliminates entire classes of candidates. This is not approximation — it is provable exclusion. A court decision from the wrong BGE domain cannot be relevant. A statute from a code not activated by domain classification cannot be relevant. A cell line from a species not matching the organism cannot be relevant.

**Implementation pattern:**
1. After discovery produces the raw candidate set, check each candidate against structural invariants
2. Candidates that violate any invariant are removed before bank evaluation
3. Track filtered candidates separately (they may reveal encoding gaps)

**Examples of categorical filters:**
- Legal: court is from BGE domain X but query activates domain Y -> skip
- Legal: statute is from a code not in the activated domain set -> skip
- Proteomics: organism is "E. coli" but cell line is mammalian -> skip
- Chess: move puts own king in check -> skip (the legal move generator already handles this)

**Why this matters for the full pipeline:** Categorical filtering reduces the evaluation workload by 60-80% in practice. More importantly, it prevents structurally-impossible candidates from consuming interference capacity — a false positive that passes categorical filtering is a harder problem than one that doesn't.

#### Phase 1: Discovery

**Discovery methods are NOT signals.** They just populate the candidate set:
- Explicit extraction (regex, pattern matching)
- Lexicon/ontology lookup
- BM25/embedding retrieval
- Citation graph traversal
- Per-bank spreading activation
- Cross-lingual search

#### Phase 2: Evaluation

**Evaluation banks score EVERY remaining candidate on ALL dimensions:**
- Each bank evaluates independently
- Banks compute from structural position, not text (language-agnostic by construction)
- Ternary conversion creates the interference pattern
- Compositional amplification for co-supporting bank pairs

**Why separation matters:** A candidate found by BM25 and a candidate found by graph traversal get identical evaluation treatment. The discovery source becomes metadata (tracked in the shadow ledger as `discovery_sources`) but doesn't influence the score. Only the structural position matters. This prevents discovery bias from contaminating evaluation.

### Pattern 15: Cross-Lingual Bridge

**Translate the query, not the corpus.** When the query language differs from the corpus language, augment the query with domain-specific translations rather than translating the entire corpus.

**Implementation (from swiss_legal):**
- Maintain a curated English-to-German legal term dictionary (~190 entries)
- Augment each English query with German equivalents before BM25 search
- The German law corpus stays untranslated — BM25 matches the German terms in the augmented query
- For trilingual court search: maintain parallel DE/FR/IT dictionaries and run independent FTS5 searches per language bank (constructive interference when multiple languages agree)
- **Critical: use target-language terms ONLY for corpus-specific search.** English tokens in a German BM25 index are noise — they match nothing useful but inflate scores for irrelevant results. The `bridge_query_terms_only()` pattern separates the target-language terms from the original query.

**Why not translate the corpus?** The corpus is large (272K statutes, 2.47M court paragraphs). Translation would lose legal precision. The query is small (one question). Domain-specific term dictionaries are high-precision. The cross-lingual bridge is asymmetric by design.

**The concept anchor alternative:** When the domain has a language-agnostic concept vocabulary (Pattern 4, Layer 2), concept anchors bypass cross-lingual search entirely. "Detention" matches "detention" as a concept anchor regardless of the surface language. This is the GSE architecture applied to cross-lingual retrieval.

### Pattern 16: Public Reference Profiles as Informational Zero

**Mine existing public databases for per-family column ratios and display forms.** These serve as the Informational Zero — the baseline expectation against which deviations are measured.

**Implementation (from NCEMS `public_reference.py`):**
1. Build profiles from 257 real public SDRF annotations (excluding competition data)
2. For each schema family, compute: which columns are filled at what rate, what display forms are most common, what cell-line profiles exist
3. At inference, compare extracted values against the reference profile
4. Values matching the reference get a conformity bonus; values deviating get flagged for review

**The sparse-wiki analog:** Earth as the computed zero-state from which all positions are measured. Here, the public SDRF corpus is the computed zero-state from which all new extractions are measured.

### Pattern 17: Framework Sections / Universal Boilerplate

**Some output elements are always relevant regardless of the specific input.** Identifying and pre-loading these eliminates a class of recall errors.

**Examples:**
- swiss_legal: `Art. 100 Abs. 1 BGG` (appeal deadline) appears in 9/10 val queries. Procedural framework sections (appeal, costs, defense) are always relevant when their parent code is activated.
- NCEMS: `Label`, `Instrument`, `CleavageAgent`, `Organism` are always filled (100% gold fill rate). `Modification` slots follow predictable patterns (Carbamidomethyl for alkylation, Oxidation for common PTMs).

**Implementation pattern:**
1. Analyze gold/training data for elements with >90% occurrence
2. Pre-load these as universal candidates with moderate confidence
3. Let bank evaluation confirm or suppress them per-query
4. Track which universal candidates are actually gold vs. noise

### Pattern 18: Healing (Phase D)

**After the main pipeline produces output, a second pass promotes low-confidence candidates that meet structural criteria.** This is different from the main pipeline — it's a targeted rescue of candidates that ALMOST made the cutoff.

**Healing criteria (must meet N of M):**
- Graph-connected to seeds (precedent link)
- Found by multiple independent discovery methods (convergence)
- Correct authority/domain match
- Structural position consistent with query pattern (procedural article, correct code section)

**The key constraint:** Healing is a *constraint-satisfier*, not a generator. It picks from the existing candidate set. It never introduces new candidates. This prevents hallucination while recovering true positives that the interference pattern missed.

### Pattern 19: Benchmark-Driven Calibration

**Hand-set thresholds should be calibrated from training data.** The architecture provides the structure; the data provides the numbers.

**What to calibrate:**
- Bank ternary conversion thresholds (per bank)
- Final score weights (per bank)
- COEC compositional amplification bonuses (per bank pair)
- Emission confidence thresholds (per output column/field)
- Healing criteria thresholds (how many criteria required)
- Trajectory convergence thresholds (what counts as "converging")

**How to calibrate:** Run the pipeline on training data with current thresholds. For each threshold, grid-search or use Bayesian optimization to find the value that maximizes the competition metric. Use holdout folds to prevent overfitting.

**The anti-pattern:** Both swiss_legal and NCEMS have hand-tuned thresholds that were never systematically calibrated. This is the single largest source of avoidable F1 loss in both projects.

### Pattern 20: Infrastructure Signal Integrity

**Infrastructure signals must be tested more rigorously than model outputs.** When the deterministic pipeline handles 85-90% of decisions, a bug in a signal computation function silently corrupts the majority of outputs. The neural/LLM residual trusts the infrastructure signals — it has no way to detect that a structural score was computed from the wrong board state or that an operator precedence error miscounts features.

**The asymmetry:** A model bug typically produces *wrong predictions* that are detectable via evaluation metrics. An infrastructure signal bug produces *wrong inputs to correct computations* — the coherence engine faithfully fuses garbage signals into confident-looking garbage decisions. The metrics may not catch this if the bug is systematic (e.g., consistently overestimating one signal shifts all decisions by a fixed amount, which threshold calibration might accidentally compensate for).

**Validated bugs from the Yami audit:**

| Bug | Location | Impact |
|-----|----------|--------|
| Operator precedence in backward pawn counter | `position_signals.py:366` | Over-counts backward pawns -> inflates pawn structure score for ALL positions |
| Opponent profiler logic error | `opponent_profile.py:207` | MODERATE assigned too broadly -> risk tolerance miscalibrated for most opponents |
| Post-move board state for capture detection | `candidate_signals.py:249` | Checks opponent's captures instead of candidate's -> material change computation wrong for ALL candidates |

**None of these bugs caused the system to lose a game** — the infrastructure-first thesis is robust enough that three signal bugs across 8,100 lines still produced 0 losses in 628 games. But they do explain the consistent material disadvantage against strong opponents (avg 5 vs 17 material) and the draw-dominant pattern. Fixing them would likely improve win rate at high ELO levels.

**Testing protocol for infrastructure signals:**
1. **Unit test each signal function** with known board positions and expected outputs
2. **Cross-validate signal values** against an oracle (Stockfish evaluation) on a calibration set
3. **Ablation test** each signal: disable one signal at a time and measure the metric change. If disabling a signal *improves* the metric, the signal is either wrong or the weight is wrong.
4. **Distribution tests**: check that signal value distributions match expected ranges across a large position sample. Outliers indicate bugs.

**The meta-principle:** The infrastructure-first thesis's greatest strength (determinism, reproducibility, zero hallucination) is also its greatest risk surface. Deterministic errors are invisible to the coherence layer. Test the infrastructure like you'd test a compiler, not like you'd test a model.

### Pattern 21: Computable Query DSL

**When the answer space is finite and fully encoded, queries compile to bank-space expressions and navigation is pure math.** Language enters at the parser boundary and never again.

**The core insight:** In domains with structured answer spaces (legal citations, chess moves, ontology terms), the query-to-answer path can be formalized as a sequence of operations on the encoded space. The query "What statutes apply to detention appeals in criminal law?" compiles to:

```
(bank=DOMAIN, direction=activate, scope=criminal)
(bank=RULE, direction=search, scope=detention)
(bank=PROCEDURE, direction=search, scope=appeal)
(bank=AUTHORITY, direction=filter, scope=BGE_domain_match)
```

Each activation narrows the candidate space. The final candidates are the intersection of all bank activations. The output citation string IS a formatted projection of the bank coordinates that survived all filters.

**Three-phase architecture:**

1. **Parse** (language to bank-space): The only phase where natural language matters. A parser (regex, keyword matching, or LLM with typed skeleton) converts the query into a list of `(bank, direction, scope, target)` activations. This is the language boundary — everything after this is symbolic.

2. **Navigate** (bank-space operations): Pure math on the encoded space. Activate banks, traverse graphs, compute interference, filter categorically. No text processing, no embeddings, no language models. Navigation is deterministic given the bank activations.

3. **Project** (bank-space to output string): The output string is a formatted projection of the bank coordinates. `printf("Art. %d Abs. %d %s", article_num, paragraph_num, code_abbrev)` — not generation, not selection, just formatting. The citation string is a composition of structural fields that the encoding already knows.

**Why this matters:** The computable query DSL makes the entire pipeline auditable. Every step is a deterministic operation on a finite space. There is no "black box" between query and answer — only a sequence of verifiable set operations. Debugging is trivial: which bank activation is wrong? Which navigation step missed a candidate?

**Connection to Gold Reachability (Pattern 22):** If the query DSL is complete (every gold answer has a compilation path from its query), then F1 < 1.0 means either the parser missed a bank activation, the navigator missed a traversal path, or the projector formatted incorrectly. Each failure mode is independently testable.

**Validated in:**
- swiss_legal: English queries compile to domain activations + concept anchors + citation patterns. Navigation through citation graph + anchor matching. Projection via citation string formatting.
- Yami: Board state compiles to 6-bank ternary vector. Navigation through 729-bin space. Projection to algebraic notation.

### Pattern 22: Gold Reachability as Encoding Completeness Test

**With a finite corpus and exact-match scoring, 100% recall is achievable through complete encoding + correct navigation. F1 < 1.0 is a bug, not a tuning problem.**

**The principle:** Every gold answer exists somewhere in the encoded space. If the encoding is complete, every gold answer has known bank coordinates. If the navigation is correct, every gold answer has a deterministic traversal path from the query. Therefore:

```
encoding_complete AND navigation_correct => recall = 1.0
precision_policy_correct => precision = 1.0
recall = 1.0 AND precision = 1.0 => F1 = 1.0
```

Any F1 < 1.0 decomposes into exactly three failure categories:
1. **Encoding gap**: The gold answer doesn't exist at any bank coordinates (it was never indexed, or it was indexed at wrong coordinates)
2. **Navigation failure**: The gold answer exists at known coordinates but the traversal from the query doesn't reach it (missing graph edge, missing concept anchor, missing domain activation)
3. **Emission failure**: The gold answer was reached and scored but not emitted (threshold too high, wrong tier, categorical filter too aggressive, wrong output format)

**The reachability audit:**
1. For each gold answer in the validation set, verify it exists in the encoded space
2. For each gold answer, trace backward from its coordinates to find at least one traversal path from the query
3. Classify any unreachable gold answers by failure category
4. Fix encoding gaps and navigation failures structurally — do not try to compensate with model tuning

**Example (swiss_legal):** 251 gold citations across 10 validation queries. Reachability audit found:
- 149 statutes: 100% in DB with concept anchors at correct coordinates
- 78 courts: reachable via direct citation links from seed statutes
- 23 courts: reachable via sibling expansion (same BGE volume)
- 1 court: reachable via reverse citation lookup
- Total: 251/251 = 100% structurally reachable

The remaining F1 gap (actual F1 << 1.0) is entirely emission failure — the candidates are found but the scoring/thresholding is wrong. This diagnosis is actionable in a way that "F1 is low, tune harder" is not.

**Why this pattern is powerful:** It converts a continuous optimization problem (improve F1) into a discrete debugging problem (which gold answers are unreachable and why). Discrete problems have solutions; continuous problems have approximations.

### Pattern 23: Signal Distribution Health

**Dead banks (all-zero signals) waste interference capacity. Degenerate distributions mask real signal. Monitor the health of every signal channel.**

**The problem:** When a bank produces the same score for every candidate (all zeros, all ones, or any constant), it contributes no discrimination to the interference pattern. It occupies a dimension in the bank-space but carries zero information. Worse, it may shift the interference threshold in ways that suppress useful signals from other banks.

**Health metrics per bank:**
- **Standard deviation**: std = 0 means the bank is dead. std < 0.05 means near-dead.
- **Skew**: Heavy skew means most candidates get the same score, with a few outliers. The bank discriminates only at the tail.
- **Range**: If max - min < 0.1, the bank has no dynamic range.
- **Zero ratio**: What fraction of candidates score exactly 0? If > 95%, the bank fires too rarely to contribute to interference.

**Diagnostic protocol:**
1. After the encoding phase, compute health metrics for every bank across a representative candidate set
2. Flag dead banks (std < 0.05) and degenerate banks (zero_ratio > 0.95 or range < 0.1)
3. Investigate root cause: Is the bank's scoring function broken? Is the input data missing the features this bank measures? Is the bank irrelevant for this domain?
4. Either fix the bank, remove it from interference computation, or replace it with a bank that carries signal

**Connection to Infrastructure Integrity (Pattern 20):** A dead bank is a specific instance of an infrastructure signal bug. But unlike the bugs in Pattern 20 (which produce wrong values), a dead bank produces no values — it is silent when it should speak. The infrastructure-first thesis's blast radius applies: if a bank that should carry 12.5% of the discrimination (1/8 banks) is dead, the remaining banks must compensate, and the interference pattern loses a dimension of resolution.

**Validated in:**
- swiss_legal: EMISSION bank was near-dead (zero ratio > 0.98) because emission policy returned 0 (neutral) for almost all candidates. Fixed by adding per-tier emission logic.
- Yami: Signal distribution analysis across 628 games revealed PIECE_DOMAIN bank had low variance against weak opponents (where all moves are roughly equal on piece placement).

### Pattern 24: Multilingual Symbolic Mining (Scale 0.5 Enhancement)

**Citation patterns are rigid syntactic structures. A single regex pass with language-specific patterns mines millions of links in seconds. No LLM needed for structured citation formats.**

**The insight:** Legal citations, bibliographic references, chemical formulas, gene identifiers, and other structured identifiers follow rigid syntactic patterns that vary by language/convention but are fully capturable by regular expressions. These patterns are the cheapest possible Scale 0.5 operation — zero tokens, zero model inference, millisecond execution.

**Multilingual pattern families (legal domain example):**

| Language | Citation Pattern | Example |
|----------|-----------------|---------|
| German (DE) | `Art. {N} [Abs. {M}] {Code}` | Art. 221 Abs. 1 StPO |
| French (FR) | `art. {N} [al. {M}] {Code}` | art. 221 al. 1 CPP |
| Italian (IT) | `art. {N} [cpv. {M}] {Code}` | art. 221 cpv. 1 CPP |
| DE court | `BGE {vol} {div} {page}` | BGE 132 I 21 |
| FR court | `ATF {vol} {div} {page}` | ATF 132 I 21 |
| IT court | `DTF {vol} {div} {page}` | DTF 132 I 21 |

**Code abbreviation translation:** The same statute has different abbreviations in different languages (FR CPP = DE StPO = IT CPP). A translation table normalizes these to canonical form, enabling cross-lingual citation graph construction from monolingual regex passes.

**Scale:** A single regex pass over 1.68M court texts with language-specific patterns extracts 1.8M+ citation links in seconds. This is the Layer 1 graph (Pattern 4) built entirely from symbolic mining — no embeddings, no LLM calls, no semantic analysis. The structural information is in the syntax.

**Generalization beyond legal:** Any domain with rigid identifier formats benefits from this pattern:
- Proteomics: PRIDE accession numbers (PXD######), UniProt IDs, PSI-MS terms
- Genomics: Gene symbols, SNP identifiers (rs######), chromosomal coordinates
- Chemistry: IUPAC names, CAS numbers, InChI keys
- Academic: DOIs, arXiv IDs, PubMed IDs

### Pattern 25: Embarrassingly Parallel Data Generation

**Training data for the neural residual is generated by running the deterministic pipeline on labeled queries. This is embarrassingly parallel.**

**The pattern:** The deterministic pipeline (Scales 0-3) produces features for every candidate. When gold labels are available, running the pipeline on labeled queries produces `(features, label)` pairs — the training data for the neural residual (Scale 4).

**Implementation:**
1. Split labeled queries across N machines
2. Each machine runs the full deterministic pipeline independently
3. Each machine writes JSONL: one line per (query, candidate, features, is_gold) tuple
4. Merge JSONL files from all machines
5. Train the neural residual on the merged dataset

**Why this works:** The deterministic pipeline has no shared state between queries. Each query's features depend only on the encoded corpus (which is read-only) and the query itself. No synchronization, no communication, no shared memory. The only requirement is that all machines have the same encoded corpus.

**Scaling:** With K machines and N labeled queries, data generation takes O(N/K) time per machine. The merge step is trivial (concatenate JSONL files). This pattern enables generating training data from large labeled sets (1000+ queries) overnight on commodity hardware.

**Validated in:**
- swiss_legal: Val data (10 queries) generated on one machine. Train data (1,139 queries) generation split across 3 machines (macpro, homebridge, primary).
- Yami: 294K training positions generated by running the signal pipeline on Lichess game databases, split across machines.

---

## Part III — Project Instantiations

Each project takes the theoretical core and engineering patterns and adapts them to a specific domain. This section documents the domain-specific choices using an expanded adaptation template.

### Adaptation Template (Expanded)

When entering a new domain, answer these questions:

**Theory questions:**
1. **What are the lenses?** — What orthogonal projections decompose this domain's signal?
2. **What are the scales?** — What hierarchical levels does the signal span?
3. **What is the zero-state?** — What serves as the informational zero / reference frame?
4. **Where is the constraint?** — What domain constraints shape the computation?
5. **What is the interference pattern?** — How do the projections compose to yield the answer?

**Engineering questions:**
6. **What is the scorer?** — What does "correct" mean? (Pattern 1)
7. **What is the domain taxonomy?** — How does Scale -1 classification work? (Pattern 2)
8. **What external ontologies exist?** — What can be loaded as zero-cost parsers? (Pattern 11)
9. **What is always relevant?** — What are the framework sections / universal boilerplate? (Pattern 17)
10. **What does the shadow look like?** — What evidence types exist beyond what gets emitted? (Pattern 5)
11. **What column strategies apply?** — Which output dimensions use which extraction strategy? (Pattern 12)
12. **What cross-field constraints exist?** — What implications flow between confident and uncertain dimensions? (Pattern 10)

**Completeness questions (new):**
13. **Is the answer space finite?** — If yes, apply the Computable Query DSL (Pattern 21). If no, the neural residual handles more than 10-15%.
14. **Can reachability be verified?** — If yes, apply Gold Reachability (Pattern 22) and treat F1 < 1.0 as a bug.
15. **What categorical filters exist?** — What structural invariants allow pre-filtering before evaluation? (Pattern 14)
16. **What rigid syntactic patterns exist?** — What can be mined with regex at Scale 0.5? (Pattern 24)

---

### NCEMS — Proteomics Metadata Extraction

**Streams:** constraint-otp, semantic-ai, classical-ai, meaning-interface (all four)

**Domain thesis:** Experimental metadata extraction is constrained structured extraction, not NER. Domain knowledge (biochemistry, mass spectrometry, cell biology) encoded as ontologies and lexicons resolves 85% of the output. The LLM handles only the irreducible open-vocabulary residual.

**Result:** F1 0.677 on training benchmark vs. leader 0.407 (+66%). ~4 hours of coding. Zero LLM in initial submission.

**Theory answers:**

| Question | Answer |
|----------|--------|
| **Lenses** | 10 SDRFBanks: INSTRUMENT, CLEAVAGE, FRAGMENTATION, ANALYZER, MODIFICATION, ORGANISM, DISEASE, CELL, LABEL, SAMPLE |
| **Scales** | Scale -1 (PRIDE API) -> Scale 0 (ontology scan) -> Scale 0.5 (regex patterns) -> Scale 1 (context window) -> Scale 2 (section cross-validation + filenames) -> Scale 3 (document coherence) -> Scale 3.5 (coherence inference) -> Scale 3.75 (symbolic healing) -> Scale 4 (LLM residual) |
| **Zero-state** | Public SDRF corpus profiles — per-family column ratios and display forms from 257 annotated projects |
| **Constraint** | SDRF schema (81 columns with defined semantics), ontology vocabularies (PSI-MS, UNIMOD, DOID, Cell Ontology), cell-line fact tables (ATCC/Cellosaurus), competition evaluation function |
| **Interference** | Multi-layer convergence scoring + cross-bank coherence rules (cell line -> disease + tissue + sex) |

**Engineering answers:**

| Question | Answer |
|----------|--------|
| **Scorer** | Macro F1 with difflib clustering at 0.80. "Q Exactive" = "Q-Exactive" cluster. Semantic identity, not exact match. |
| **Domain taxonomy** | 10 schema families: synthetic, biochemical, microbial, plant, cell_line, cell, tissue, biofluid, atlas, generic |
| **External ontologies** | PSI-MS (4,071), UNIMOD (1,560), DOID (14,532), Cell Ontology (18,884) — ~39K terms total, loaded at startup |
| **Framework sections** | Organism, CleavageAgent, Label, Instrument always filled. Modification slots follow predictable patterns. |
| **Shadow evidence** | Typed evidence with scope (SAMPLE/BACKGROUND/METHOD_ONLY/HOST_SYSTEM/REAGENT_MEDIA), source section, confidence, context snippet |
| **Column strategies** | 81 columns mapped: ONTOLOGY (closed vocab), PRIDE (API), PATTERN (regex), FILENAME, LLM (open vocab), COHERENCE (inferrable), SKIP (<3% fill) |
| **Cross-field constraints** | Cell-line -> sex + disease + tissue (40+ entries from ATCC). Disease -> age range. Instrument -> fragmentation method. Organism -> disease blocklist. |

**Unique patterns:**
- **Competitive counterfactual:** Enumerates combinations of candidate values, scores by cross-field coherence, picks the globally optimal combination. ARC-2 elimination applied to metadata.
- **Sex inference from anatomy:** Female/male signals from tissue terms and cell-line derivation. 3+ concordant signals required. No default prior.
- **Organism-disease blocklist:** Microbial studies suppress mammalian disease terms. Plant studies suppress mammalian host defaults.

---

### swiss_legal — Legal Citation Retrieval

**Streams:** constraint-otp, semantic-ai, classical-ai, meaning-interface (all four)

**Domain thesis:** Legal retrieval is computable navigation over a finite, fully-encoded citation space. The citation graph transforms 2.47M court decisions from unsearchable to navigable. Every gold citation exists at known bank coordinates with a deterministic traversal path. F1 < 1.0 is an encoding or navigation bug, not a tuning problem.

**Architecture: Computable Query DSL + SoM Navigator**

The system is a clean two-layer design:
1. **Deterministic encoding** (Scales -1 through 3): Multilingual regex mining (1.8M+ citation links from 1.68M court texts), concept anchor extraction (typed skeleton via local LLM), PageRank on full graph (751K nodes). Language enters at the parser boundary and never again.
2. **SoM neural navigator** (Scale 4): 8-specialist ensemble + orchestrator operating ONLY on 30-D numerical features. Routes queries through the bank-space geometry. Learns what NOT to emit via hard negative mining + asymmetric loss.

**Theory answers:**

| Question | Answer |
|----------|--------|
| **Lenses** | 8 evaluation banks: AUTHORITY, RULE, FACT, REASONING, PROCEDURE, REMEDY, PRECEDENT, JURISDICTION |
| **Scales** | Scale -1 (domain classification) -> Scale 0 (concept mapping + explicit citations) -> Scale 0.5 (multilingual citation regex: DE Art./Abs./BGE, FR art./al./ATF, IT art./cpv./DTF) -> Scale 1 (BM25 with target-language-only terms) -> Scale 2 (citation graph traversal + anchor spreading) -> Scale 3 (8-bank OTP evaluation + trajectory disambiguation) -> Scale 4 (SoM neural navigator) |
| **Zero-state** | Generic ML baseline — the "start from scratch" approach with no domain knowledge |
| **Constraint** | Swiss legal code hierarchy, citation graph structure (1.8M+ links), domain taxonomy (10 legal domains), evaluation function (exact citation-match F1), code abbreviation translation tables (FR CPP = DE StPO) |
| **Interference** | OTP ternary interference across 8 banks with COEC compositional amplification for specific bank pairs |

**Engineering answers:**

| Question | Answer |
|----------|--------|
| **Scorer** | Citation-level Macro F1. Exact string match. Each query equally weighted. Citation granularity: Art. X Code is INVALID when Art. X Abs. Y Code exists in corpus. |
| **Domain taxonomy** | 10 LegalDomains: obligations, civil, criminal, public, social, procedure, debt, intl_private, transport, other |
| **External ontologies** | laws_de.csv (272K statute articles with title hierarchy), court_considerations.csv (2.47M court paragraphs), citation link graph (1.8M+ edges from multilingual regex mining) |
| **Framework sections** | Art. 100 Abs. 1 BGG (appeal deadline) in 9/10 queries. Procedural framework sections always loaded when parent code activates. |
| **Shadow evidence** | EvidenceLedger with CitationSignals: 8 bank scores + 8 ternary values + interference + discovery sources |
| **Column strategies** | Two types: statutes (extracted via concept map + BM25 + graph) and court decisions (discovered via intermediary harvest + court-to-court spreading) |
| **Cross-field constraints** | precedent + authority amplify 1.5x. Same-code articles cluster. Wrong-domain articles get -0.8 suppression. Wrong-BGE-domain courts categorically filtered before evaluation. |
| **Categorical filters** | Court BGE domain must match query domain. Statute code must be in activated domain set. Article-level citations filtered when paragraph-level exists. |
| **Gold reachability** | 251/251 (100%) — every val gold citation structurally reachable (149 statutes in DB, 78 courts via direct links, 23 via sibling expansion, 1 via reverse lookup) |

**Unique patterns:**
- **Computable query DSL:** English queries compile to (bank, direction, scope, target) activations. Navigation is pure set operations on the encoded space. Citation output is printf-formatted bank coordinates.
- **Multilingual citation mining (Scale 0.5):** Single regex pass with DE/FR/IT patterns + code abbreviation translation extracts 1.8M+ links from 1.68M court texts. Zero LLM cost.
- **Typed skeleton concept extraction:** LLM fills JSON-schema-constrained skeletons (domain enum, concept list, relevance enum) for 23K+ statutes. Hallucination impossible by construction.
- **Court intermediary harvest:** Courts are pre-curated bundles of legal reasoning + citation references. Finding the right courts gives citation SEEDS for free.
- **Trilingual search:** Three parallel language banks (DE/FR/IT) with constructive interference when multiple languages agree on a citation.
- **Cross-lingual bridge:** English-to-target-language term dictionaries; target-language terms ONLY for BM25 corpus search.
- **SoM with K-line censors:** 8-specialist neural navigator learns what NOT to emit. Hard negative mining from structurally-similar-but-wrong candidates. Asymmetric loss (10x FP penalty). K-line memories encode "patterns like THIS are always wrong."
- **Three-machine parallel training data generation:** Deterministic pipeline features generated embarrassingly parallel across machines, merged as JSONL.

---

### TriageGeist — Clinical Triage Prediction

**Streams:** constraint-otp, classical-ai, semantic-ai (3 of 4)

**Domain thesis:** Clinical triage IS classification over a structured domain with finite primitives. The decision decomposes into 11 orthogonal clinical axes, each producing a continuous ESI estimate with constraint bounds. Kuramoto convergence across banks produces a confidence-gated decision — high confidence goes to geometric output, low confidence routes to a trained model, boundary uncertainty routes to LLM disambiguation.

**Output type:** Ordinal scalar (ESI 1-5)

**Theory answers:**

| Question | Answer |
|----------|--------|
| **Lenses** | 11 clinical banks: SEVERITY (NEWS2), CONSCIOUSNESS (GCS), RESPIRATORY (SpO2/RR), CARDIOVASCULAR (HR/BP/SI), THERMAL (temp), PAIN (score+location), COMPLAINT (text lexicon), HISTORY (25 comorbidity flags), DEMOGRAPHIC (age/sex), UTILIZATION (prior visits/meds), ARRIVAL (mode/origin) |
| **Scales** | Scale 0 (bank decomposition + hard rules) -> Scale 1 (Kuramoto coherence + interaction rules) -> Scale 2 (CatBoost residual for uncertain cases) -> Scale 3 (LLM boundary disambiguation) |
| **Zero-state** | Normal vitals baseline — a patient with GCS 15, normal SpO2/HR/BP/temp, no comorbidities, walk-in arrival maps to ESI 5 |
| **Constraint** | ESI decision rules (clinical protocols), NEWS2 clinical thresholds, vital sign cutoffs, comorbidity risk tables, floor/ceiling bounds from individual banks |
| **Interference** | Kuramoto convergence: variance-based confidence boost/penalty across 11 continuous bank estimates + 6 interaction rules as constraint clamping |

**Engineering answers:**

| Question | Answer |
|----------|--------|
| **Scorer** | Likely QWK (ordinal-aware) or macro F1. QWK optimizer implemented. Verification needed. |
| **Domain taxonomy** | Not needed — single domain (emergency triage). |
| **External ontologies** | Clinical complaint patterns (~65 regex patterns), ICD-10/SNOMED-CT concepts, NEWS2 scoring table |
| **Framework sections** | NEWS2 is always computed. Complaint classification always runs. History bank always evaluates 25 flags. |
| **Shadow evidence** | BankDecomposition with BankSignals (estimate + confidence + floor + ceiling + evidence string). TriageDecision with evidence trail. |
| **Column strategies** | N/A — single ordinal output, not multi-column. |
| **Cross-field constraints** | 6 interaction rules: severity+consciousness -> ESI <= 2, fever+immunosuppressed -> sepsis risk, chest pain+CV derangement -> ESI <= 2, coagulopathy+bleeding -> escalate, all normal+minor -> ESI >= 4.5 |

**Unique patterns:**
- **Confidence-gated cascade:** Explicit three-tier routing: geometric (75%) -> CatBoost (20%) -> LLM (5%). Cleanest implementation of the infrastructure-first thesis.
- **Floor/ceiling bank constraints:** Each bank contributes hard bounds on the final ESI, not just a point estimate. If CONSCIOUSNESS says "ESI must be <= 2" and COMPLAINT says "ESI must be >= 4", the conflict is detected by high variance -> low confidence -> route to model.
- **QWK threshold optimization:** Instead of argmax on class probabilities, compute expected ESI value and optimize 4 ordinal boundaries via Nelder-Mead.

---

### Yami -- Chess Compiler

**Streams:** constraint-otp, classical-ai, semantic-ai (3 of 4)

**Domain thesis:** Chess decomposes into deterministic layers that compute structured signals. The correct move exists as an interference pattern across 6 independent signal sources. 90%+ of the work is handled deterministically; a small residual selector (neural model or LLM) picks from 3-5 pre-validated candidates.

**Output type:** Single categorical (one move per position)

**Results:** 0 losses across 628 games against opponents from Random Player through Stockfish at ELO 3190. 54 wins, 574 draws. Peak ELO 3,207 [3103-3310] 95% CI. 294K-parameter neural model (multiple architectures trained), LLM fallback path via Claude API. $0 compute, 77 seconds training, <10ms inference.

**Codebase:** ~8,100 lines across 39 source modules + 15 scripts. The cleanest module separation in the portfolio.

**Architecture:**
```
Board -> Legal moves -> Tactical scoping + censors -> Endgame/Opening
  -> Holographic Coherence Engine:
      6-Bank Navigator (729-bin ternary navigation)
      Strategy Library (20 encoded strategies)
      Temporal Society of Mind (6 specialist agents)
      GM Pattern Database (empirical move frequencies)
      K-Line Memory (7,723 winning patterns)
      2-Ply Look-Ahead (mate threat detection)
      Opponent Profiler (behavioral risk calibration)
      -> OTP Ternary Interference Pattern Detection
  -> Candidate filtering (3-5 annotated moves)
  -> Neural selection (294K Balanced Sashimi) OR LLM (Claude API)
  -> Legal verification
```

**Theory answers:**

| Question | Answer |
|----------|--------|
| **Lenses** | 6-bank navigator: AGGRESSION, PIECE_DOMAIN, COMPLEXITY, INITIATIVE, KING_PRESSURE, PHASE — each ternary `{-1,0,+1}`, combined: 3^6 = 729 navigational bins |
| **Scales** | Layer 1 (legal moves) -> Layer 2 (tactical scoping) -> Layer 3 (endgame tablebase) -> Layer 4 (opening book) -> Layer 5 (6-bank navigator) -> Layer 6 (candidate filtering) -> Layer 7 (neural/LLM selection) -> Layer 8 (legal verification) |
| **Zero-state** | Legal move set after tactical scoping and censoring — the starting candidate pool |
| **Constraint** | Board state, legal moves, censor stack (negative learning), opponent model (behavioral compass), strategy library activation conditions |
| **Interference** | OTP ternary interference across 5 signal banks (navigator, strategy, temporal SoM, K-line, GM patterns) -> constructive (3+ agree) / destructive (2+ oppose) / orthogonal |

**Unique patterns (originated here, ported to other projects):**

- **OTP Ternary Interference** — the original `MoveSignals` with 5 ternary values and constructive/destructive interference computation. Ported directly to swiss_legal's `CitationSignals`.
- **Negative Learning Censors** — Minsky's censors formalized: 3 censor types (move, strategy, pattern) with 10x asymmetric loss (penalize false negatives more than false positives). Censor-failed moves get `final_score *= 0.1`. Ported to swiss_legal's SoM as K-line memories.
- **Behavioral Compass (Observer-Conditioned Determinism)** — Opponent profiler along 4 axes (tactical skill, aggressiveness, consistency, pressure rate) -> risk tolerance (0.0-1.0) that modulates interference thresholds. Same strategy, different caution. Against weak opponents, accept higher-variance moves; against strong opponents, only low-variance.
- **Temporal Society of Mind** — 4-phase FSM (RECOGNITION -> PLANNING -> EXECUTION -> VERIFICATION) with 6 specialist agents. Agent convergence is the Kuramoto signal — when all specialists agree, confidence amplifies nonlinearly. Original implementation adapted for TriageGeist's 11-bank Kuramoto convergence.
- **Strategy Library as Domain Lexicon** — 20 chess strategies encoded from chess theory as multi-move patterns with navigation profiles and activation conditions. Queryable by nav_vector + anchor Jaccard similarity.
- **~100 Chess Anchors** — tactical (fork, pin, skewer), strategic (outpost, passed-pawn, bishop-pair), positional (opposition, zugzwang), phase (development, endgame-technique). This is Layer 2 — connecting moves through shared chess concepts.
- **Candidate Signal Vector (~60 dimensions)** — the most detailed evidence container in the portfolio. Every candidate move gets: navigator OTP (2), SoM agent scores (7), strategy alignment (2), GM patterns (3), K-line memory (2), look-ahead (1), censor pass (1), interference (1), tactical motifs (17 one-hot), move geometry (8), post-move evaluation (8).

**Residual selector architecture evolution:**

| Version | Type | Params | Status |
|---------|------|--------|--------|
| Balanced Sashimi (configs A-E) | Ternary neural model, STE training | ~294K | Trained, multiple variants |
| Signal Fusion Model | Cross-attention, position-to-candidate modulation | ~15K | Implemented, not yet integrated into engine |
| LLM (Claude API) | Picks from 3-5 annotated candidates | ~1T+ (external) | Default path, used for benchmarks |

**The infrastructure thesis validation:** Whether the residual selector is a 15K fusion model, a 294K Balanced Sashimi, or a trillion-parameter LLM API call, the infrastructure thesis holds. The infrastructure computes ALL signals deterministically. The selector only arbitrates. 0 losses across 628 games regardless of selector type.

**Known infrastructure bugs (Pattern 20 example):**
- Operator precedence error in backward pawn counter -> over-counts for all positions
- Opponent profiler logic error -> MODERATE assigned too broadly
- Post-move board state confusion in capture detection -> material change unreliable

These bugs explain the consistent material disadvantage against strong opponents (avg 5 vs 17 material) and draw-dominant play pattern, but do NOT cause losses — the architecture is robust enough to absorb signal errors.

---

### ARC-2 Solver — Abstract Reasoning

**Streams:** constraint-otp, classical-ai, semantic-ai (3 of 4)

**Domain thesis:** Abstract reasoning tasks decompose into a multi-scale grid where elimination (via Informational Zero) is more reliable than selection. 58% average elimination per step.

**Architecture:** 20-cell decomposition (4 scales x 5 lenses). Hub-spoke lexicon with Merkle tree validation. Censor network (Negative Learning applied to ARC). Story network (Winston's narrative intelligence). UDLA (Universal Distributable Learning Architecture).

**Key design decision:** "Elimination over selection. Use informational zeros to rule out transformation families, then compose from what remains."

---

### GenomeVault — Privacy-Preserving Genomics

**Streams:** constraint-otp (primary)

| Question | Answer |
|----------|--------|
| **Lenses** | Orthogonal hydrogen-bond reading lenses (2-bond vs 3-bond pairs) |
| **Scales** | Base, codon, gene, chromosome |
| **Zero-state** | Consensus genome (Byzantine consensus across public references) |
| **Constraint** | Privacy constraints shape computation — nodes contribute only encoded info; raw data never leaves source |
| **Interference** | 7-layer pipeline: consensus -> guides -> alignment -> GDiff -> HDC -> ZK proofs -> PIR queries |

**Performance:** Full pipeline 2.11s, HDC encoding 0.5ms (99.2% accuracy), ZK proof 0.74s (128-bit security), PIR query 4.33ms (0 bits leaked).

---

### LintGate — Code Quality Supervision

**Streams:** constraint-otp, classical-ai, meaning-interface (3 of 4)

| Question | Answer |
|----------|--------|
| **Lenses** | 6 intellectual layers (lossy lenses): lint, tests, deps, git, behavior, theory |
| **Scales** | File, project, cross-project |
| **Zero-state** | Silence-as-diagnostic — when a channel says nothing, that IS information |
| **Constraint** | Constraints with confidence and decay — COEC at the meta-level |
| **Interference** | Cross-channel convergence — when lint + tests + git all point at the same files, that convergence IS the diagnosis |

---

### sparse-wiki — World Knowledge Grounding

**Streams:** semantic-ai (primary)

| Question | Answer |
|----------|--------|
| **Lenses** | Signed graph edges: `{related, anti-related, orthogonal}` |
| **Scales** | Entity, category, domain |
| **Zero-state** | Earth (the computed Informational Zero — universal reference frame) |
| **Constraint** | Graph structure constrains traversal paths; ternary edges enforce semantic disambiguation |
| **Interference** | Spread activation from zero-state through signed graph resolves unknown terms to grounded meanings |

---

### MentalAtlas — Personal Knowledge Graph

**Streams:** semantic-ai, meaning-interface

| Question | Answer |
|----------|--------|
| **Lenses** | EPA (Evaluation/Potency/Activity), streams, tiers, compass axes |
| **Scales** | Anchor, document, family, stream, whole-graph |
| **Zero-state** | Home node — the computed center of the knowledge graph |
| **Constraint** | Frontmatter schema, ingestion rules, family/compass structure |
| **Interference** | Spread activation across signed links surfaces non-obvious connections between concepts |

---

## Part IV — Adaptation Guide

### When to Apply This Architecture

The architecture is strongest when the domain has:

1. **Decomposable structure** — the signal can be factored into independent (orthogonal) projections
2. **Hierarchical scales** — the same data has different structure at different resolutions
3. **Constraint-rich** — domain knowledge provides constraints that narrow the solution space
4. **Sparse answers** — the correct answer is a minority pattern within a large space of wrong answers
5. **Formal evaluation** — a scoring function exists (not subjective review)
6. **Structured output** — the answer has defined format, not free-form text
7. **Finite answer space** (bonus) — if the answer space is enumerable, the Computable Query DSL applies and F1 = 1.0 is the target, not the aspiration

### The Cannibalization Protocol

When entering a new domain via Kaggle Killer:

1. **Score alignment** — use MentalAtlas graph activation to find which existing concepts/projects are relevant (gate: composite >= 0.60)
2. **Understand the scorer** — implement the evaluation function locally before writing any pipeline code (Pattern 1)
3. **Classify the domain** — what is Scale -1? What taxonomy eliminates search space? (Pattern 2)
4. **Identify the lenses** — what orthogonal decompositions does this domain naturally support?
5. **Map the scales** — what hierarchical levels exist? (there are always at least 2)
6. **Find the zero** — what serves as the reference frame or baseline? (Pattern 16)
7. **Find external ontologies** — what databases can be loaded as free parsers? (Pattern 11)
8. **Mine symbolic patterns** — what rigid syntactic structures can regex extract at Scale 0.5? (Pattern 24)
9. **Map column strategies** — which output dimensions use which extraction strategy? (Pattern 12)
10. **Identify universal boilerplate** — what is always relevant regardless of input? (Pattern 17)
11. **Enumerate constraints** — what domain knowledge narrows the solution space? Each constraint is a computational resource, not a limitation
12. **Identify categorical filters** — what structural invariants enable pre-filtering? (Pattern 14)
13. **Define the emission policy** — what evidence types exist? What scope classification? What should and shouldn't cross the shadow-to-output boundary? (Patterns 5, 8, 9)
14. **Select components** — which Component Library entries port to this domain?
15. **Build the interference** — how do the lenses compose? What does the answer look like when you overlay all projections? (Pattern 6)
16. **Verify reachability** — can every gold answer be reached from its query through the encoding? (Pattern 22)
17. **Calibrate from training** — run the pipeline, measure, optimize thresholds (Pattern 19)
18. **Monitor signal health** — check bank distributions for dead/degenerate channels (Pattern 23)

### Validated Domain Adaptations

| Domain | Lenses | Scales | Zero-State | Key Pattern | Result |
|--------|--------|--------|------------|-------------|--------|
| Proteomics (NCEMS) | 10 SDRFBanks | Scale -1 to 3.75 + LLM | Public SDRF corpus | Symbolic healing, emission policy | +66% F1 over leader |
| Legal retrieval (swiss_legal) | 8 evaluation banks | Scale -1 to 4 (SoM) | Generic ML baseline | Computable query DSL, 100% gold reachability, multilingual mining | Architecture complete, 100% reachability verified |
| Clinical triage (TriageGeist) | 11 clinical banks | Scale 0-1 (geometric) + Scale 2 (CatBoost) + Scale 3 (LLM) | Normal vitals baseline | Kuramoto convergence, confidence-gated cascade | Ready, leaderboard empty |
| Chess (Yami) | 6 holographic banks | Full deterministic + 294K selector | Legal move set | Behavioral compass, interference detection | 0 losses / 628 games, ELO 3207 |
| Abstract reasoning (ARC) | 5 x 4 = 20 cells | Pixel -> Motif -> Figure -> Grid | Full transformation space | Elimination over selection | 58% elimination per step |
| Genomics (GenomeVault) | H-bond lenses | Base -> Chromosome | Consensus genome | Privacy as constraint | 0.5ms, 99.2% accuracy |
| Code quality (LintGate) | 6 diagnostic channels | File -> Cross-project | Silence | Cross-channel convergence | Production supervision tool |
| Semantics (GSE) | 8 semantic banks | Word -> Sentence | NSM primitives | Zero parameters | 100% routing precision |
| World knowledge (sparse-wiki) | Signed graph edges | Entity -> Domain | Earth | Concurrent bank activation | 250K entities grounded |

### Common Anti-Patterns

| Anti-Pattern | What Goes Wrong | Correct Pattern |
|-------------|----------------|-----------------|
| **LLM-all-the-way-down** | Generates freely, hallucinates, no constraint | LLM fills typed skeletons as residual (Pattern 13) |
| **LLM generates values** | Model invents identifiers, citations, names that don't exist | Typed skeleton extraction: LLM fills enum-constrained holes, never generates (Pattern 13) |
| **Embed-and-rank** | Treats everything as embedding similarity | Structure IS the signal; embeddings are one bank among many (Pattern 6) |
| **Hand-tuned forever** | Thresholds never calibrated from data | Benchmark-driven calibration (Pattern 19) |
| **Discovery = evaluation** | Discovery sources influence scores | Separation of discovery and evaluation (Pattern 14) |
| **Emit everything** | No precision control, F1 drops from false positives | Shadow ledger + emission policy (Patterns 5, 8, 9) |
| **Single-language assumption** | Misses cross-lingual corpus | Translate query, not corpus (Pattern 15) |
| **English terms in foreign BM25** | English tokens pollute language-specific indices, match nothing useful | Target-language terms ONLY for corpus search (Pattern 15) |
| **Try-a-4th-approach** | Cycling through approaches without understanding constraints | Enumerate constraint space, verify coverage (COEC) |
| **Monolithic extractor** | 4000-line file mixing extraction, evaluation, emission, scoring | Separate concerns per engineering pattern |
| **Submission script accumulation** | Multiple submission scripts with duplicated ensemble training, divergent hyperparameters, copy-pasted data loading | ONE canonical submission script from the start; archive earlier iterations, don't duplicate |
| **Wrong coherence method for output type** | Using OTP ternary for ordinal output, or Kuramoto convergence for set-valued output | Match coherence method to output type (see Output Type Taxonomy + Pattern 6 variants) |
| **Hard rules buried in coherence** | Deterministic ground truths processed through the full coherence pipeline instead of short-circuiting | Hard rule override fires FIRST, bypasses all scoring (Pattern 6, Hard Rule Override) |
| **Output in wrong format** | Pipeline normalizes to ontology/internal format instead of gold format; EVERY cell mismatches; worth more F1 than all other improvements combined | EXAMINE GOLD DATA. Emit what the scorer expects, not what the ontology says. (Cardinal Rule, Pattern 9) |
| **Trust infrastructure because deterministic** | Infrastructure signal bugs propagate to 85-90% of decisions; residual can't compensate for wrong inputs | Infrastructure Signal Integrity testing protocol (Pattern 20) |
| **Evaluate structurally impossible candidates** | Wasting interference capacity scoring candidates that can't be right | Categorical pre-filtering before evaluation (Pattern 14) |
| **Dead banks in interference** | All-zero banks waste interference dimensions, shift thresholds | Signal distribution health monitoring (Pattern 23) |
| **F1 < 1.0 is normal** | Treating suboptimal recall as "the best we can do" when the answer space is finite | Gold reachability audit — F1 < 1.0 is a bug (Pattern 22) |
| **Duplicated utility functions** | Same computation implemented in multiple modules, diverge silently over time | Each computation has ONE canonical module; others import from it |
| **Train/inference feature mismatch** | Features computed during training are hardcoded to 0.0 at inference for speed; model trains on distribution it never sees at runtime | Either compute ALL features at inference or remove them from training |
| **Article-level when paragraph-level exists** | Emitting coarser granularity citation when finer-grained exists in corpus — guaranteed false positive | Emit only citation strings that exist verbatim in the corpus at the finest available granularity |

---

*Architecture document v5.0 — March 27, 2026. Expanded from v4.0 with findings from swiss_legal encoding completion session. Added Reachability Rule to preamble. Added Computable Query Thesis to Part I. New patterns: Pattern 21 (Computable Query DSL), Pattern 22 (Gold Reachability as Encoding Completeness Test), Pattern 23 (Signal Distribution Health), Pattern 24 (Multilingual Symbolic Mining), Pattern 25 (Embarrassingly Parallel Data Generation). Upgraded Pattern 13 (Neural Residual) with Typed Skeleton Extraction and Negative Learning/K-lines. Upgraded Pattern 14 (Discovery vs Evaluation) with Categorical Pre-Filtering. Upgraded Pattern 8 (Emission Policy) with Tiered Emission. Upgraded Pattern 15 (Cross-Lingual Bridge) with target-language-only BM25 and concept anchor alternative. Updated swiss_legal instantiation with computable query DSL, 100% gold reachability, multilingual mining, SoM navigator architecture. Updated adaptation template with completeness questions. 6 new anti-patterns. 25 engineering patterns, 9 project instantiations.*
