# HDC / Vector-Symbolic Techniques — a grounded catalogue

**Purpose.** A single compressed, *grounded* reference to the novel Hyperdimensional-Computing / vector-symbolic techniques implemented across **`genomevault`** and **`ARC`** — so the "nonsense cooking" of the olden days is recoverable without re-reading thesis files. Distilled 2026-09-16 from a firsthand code survey.

**Reading discipline (why this is trustworthy).** Code is ground truth; docs/theses/scratch notes are leads. Every entry carries a `file:line` and a status label:
- **IMPLEMENTED-AND-WORKING** — shipped, runnable, (usually) wired into a consumer.
- **IMPLEMENTED-PARTIAL** — works but has a known bug or a single/absent consumer.
- **DOCUMENTED-ONLY** — not currently runnable as described (code moved/lost/broken, or committed results don't match the doc's claim). This flags a **persistence/recovery gap, not a failure**: per the author these techniques existed and worked — so it's an idea to *recover*, not aspiration to discount.

**On the labels (author's note).** Everything catalogued here existed and worked at some point; the labels track what is *runnable today*, not whether a technique was ever real or useful. "Deprecated" / "documented-only" is overwhelmingly a persistence artifact — code that drifted, was superseded, and never re-wired — not a verdict on the idea. This reference exists precisely because the ideas outran their persistence. Mine deprecated code for the mechanism; don't dismiss it for the label.

**Provenance warnings — read before mining genomevault:**
- **`genomevault/hypervector/` is DEPRECATED** (`genomevault/hypervector/__init__.py:4-13` → "use `hypervector_transform.AdaptiveEncoder`"). The **live** package is `genomevault/hypervector_transform/` + the `hdv_validation/hdc_experimentation/` research tree. Several strong ideas (ECC budget, bit-packed Hamming, bio-aware decoder) live in the *dead* package — the ideas are sound and worked; the current code needs recovery/re-wiring, not reinvention.
- Two headline ideas show a **doc/artifact mismatch worth re-examining** (not necessarily dead): "vibe collapse" (encode-high-k / decode-low-k) is IMPLEMENTED (`E26b_vibe_collapse.py:77`) but its *committed* results lose all 4 comparisons while a doc labels it "(Validated)" — the committed test may simply not be where it worked; a useful negative to re-check either way. The E10 "topological chunk header" has config+results but no run script currently in the tree.
- The literal **3D-h5 tensor** was *not* confirmed; the real unusual layout is a multi-bank × multi-precision *ladder* h5 with int4 nibble-packing (see §Compression).

**The one-sentence throughline.** Across both repos the recurring move is the replacement of standard HDC's *probabilistic* foundation ("high-dim random vectors are ≈orthogonal whp") with **deterministic structure** ("exactly orthogonal by construction"), plus **the zero made load-bearing** and **disagreement treated as information**.

---

## 1. Deterministic / exact orthogonality + the meaningful zero

**Complementary-pair (Watson-Crick) two-vector encoding + magnitude-then-sign readout** — IMPLEMENTED-AND-WORKING. Two vectors `AT_vec`, `GC_vec`; each base lands in exactly ONE vector with exactly one sign (A→+1/T→−1 in AT; G→+1/C→−1 in GC) → cross-pair interference *structurally* zero, not merely small. Maximally-sparse position codebook (each position → one dim, ±1). Two-stage retrieval: `|sim_AT|` vs `|sim_GC|` picks the pair, sign picks the base — decide-or-abstain with an explicit confidence ratio.
`genomevault/hypervector_transform/complementary_pair_encoder.py:122` (codebook), `:230` (encode), `:326` (query); balanced-ternary `TernaryEnhancedEncoder:429`. *A clean precision-over-coverage primitive: one dim, one sign → zero interference + magnitude-then-sign confidence.*

**Split-ternary encoder with meaningful-zero "bank transparency"** — IMPLEMENTED-AND-WORKING. Each base projects onto 3 biophysical axes, but each bank is *transparent* (contributes literal 0) to bases outside its domain (Hydrophobic sees only A/T, MajorGroove only G/C). Sparsity is *emergent from transparency*, not thresholding. Bank 3 (Hinge) is second-order (dinucleotide Y-R/R-Y step).
`.../hdc_experimentation/encoders/encode_3bank_split_architecture.py:59` (banks), `:194` (encode). *The zeros are semantically load-bearing — the substrate that makes the disagreement stack (§2) possible.*

**Bank-partitioned Hadamard-OTP substrate (ARC), exact orthogonality + antonym-as-negation** — IMPLEMENTED-AND-WORKING (core). D=8192 = 8 banks × 1024 dims; every grid/object/transform/program is a `SparseVector` of {−1,0,+1} tagged with a `bank`; primitives are *exact Hadamard rows confined to one bank* → cross-bank cosine exactly 0, antonyms exact negations. "Structured, not random, HDC." OTP per-color: each of 10 colors owns a dedicated 64-dim slice → `⟨color_i, color_j⟩ = 0` exactly.
`ARC/src/vectors.py:1-19`, `ARC/src/basis.py:161` (`get_color`), `:200` (positions).

**Set-algebra realized directly as VSA operators (ARC)** — IMPLEMENTED-AND-WORKING. `intersection → bind`, `union → bundle`, `complement → swap +/− indices` (ternary negation), `difference A−B → bind(A, ¬B)`; `ColorSelector → bind(base, get_color)`. Roles are *cross-bank* vectors bridging all 8 banks. (Role *inference* itself, `src/primitives/roles.py:364`, is symbolic/non-HDC and feeds a `RoleContext` that gets bound in.)
`ARC/src/encoding/tier_encoder.py:315` (`encode_selector`), `:458`, `:468`.

---

## 2. Disagreement-as-information (the "three-legged stool")

**`ComprehensiveErrorProfiler` — cross-precision agreement-pattern bucketing** — IMPLEMENTED-AND-WORKING (as an analysis engine; NOT wired — `main()` is a template, `query_func` caller-supplied). Profiles four precision legs (float32/int8/int4/binary) and mines where they *disagree*: `compare_error_overlap` = Jaccard of error-position sets between two precisions; `analyze_error_transitions` maps each position → the *set of precisions that err there* and buckets by that agreement-pattern tuple (only-int4-fails vs all-fail vs none — the disagreement pattern IS the signal); `statistical_comparison` runs Z-test/McNemar.
`genomevault/hypervector_transform/error_profiler.py:306,335,365,236`. Sibling `debug/compare_float32_int8_vectors.py:67` shows the precisions differ in *normalization locus* (query-time L2 vs baked-in scale) — representation choice, not bit-depth, can flip the answer. *The closest existing thing to "disagreement across representations = confidence"; the agreement-pattern bucketing is directly reusable as an abstain/route signal.*

**Cross-bank "Monty Hall" consistency — near-zero as a confirming vote** — IMPLEMENTED-AND-WORKING. Agreement is NOT "banks agree on a base." It is: one bank confident AND the sibling bank *appropriately quiet (near-zero)* confirms the base isn't in its domain. If *both* banks are confident → impossible for a valid nucleotide → **error/corruption flag with no ground truth**. Yields THREE/TWO/NO-AGREE tiers stratifying accuracy; the "impossible" (±1,±1) state is quantified (~1.2%) and used to *gate* a neighbor-decoder on whether errors cluster spatially.
`.../E01_cross_bank_consistency/run_experiment.py:133,160-217`; `.../E21_error_clustering/run_error_clustering.py:42`. *Genuinely HDC-specific: the orthogonal split-ternary makes the zero informative.*

---

## 3. Engineered codebook-independence (the load-bearing, counterintuitive insight)

**A committee sharing one codebook gives ~100% *correlated* errors** (different feature schemes select the *same* dimensions per position) → ensembling buys **zero** error-correction. Fix: each encoder gets its own seed → independent random projections → real error independence. Validated as a GO/NO-GO gate (max φ<0.25, scaled 4-way<35, incl. the margin=0 worst case).
`.../shared/clinical_encoders/multi_seed_encoder.py:8-18,434,640`; gate at `.../E25_clinical_committee/scripts/E25e_independence_matrix.py:77,320,343`. IMPLEMENTED. *Profound: ensembling is worthless unless independence is engineered into the projection GEOMETRY, not just the feature scheme. Any committee/error-correction design must measure this, not assume it.*

---

## 4. Committee / margin / adaptive-k / capacity

**Clinical committee of orthogonal-error-mode encoders (stakes-adaptive depth)** — IMPLEMENTED-AND-WORKING. Four encoders with deliberately different error geometries (2-bank / 4-bank one-hot / 3-axis biophysical / 6-bank trinucleotide) vote; consensus is margin-weighted with tiers UNANIMOUS/STRONG/MAJORITY/CONFLICT and a `needs_review` **abstain** flag. **Validation depth scales with stakes** — Pathogenic → all 4, Benign → 2, escalate if margin low.
`.../shared/clinical_encoders/committee.py:53,144,194,306`. *Precision-over-coverage as an architecture; the at-scale existence proof for committee+flag error correction (single-encoder 0.65% → committee+flag toward zero on 3.7M ClinVar positions).*

**`AdaptiveSparseHadamardCodebook` + `DifficultyScorer`** — IMPLEMENTED-AND-WORKING (numba). Per-chunk adaptive sparsity: k∈{4,6,8} chosen by a pre-encoding difficulty score (GC-extremity², N-density, homopolymer runs); hard chunks get more redundancy; k-dependent seeds guarantee *zero dimension overlap* between codebook spaces. Margin decode (`margin=|abs_h−abs_g|`) tracks margin-0 tie count/fix-rate as a built-in error-concentration diagnostic.
`genomevault/hypervector_transform/adaptive_encoder.py:382,505,636,668,877`. Two orthogonal axes of the same "spend capacity where needed": **value/application-aware k** (`E22`) and **codon-phase-aware k with the prior *checked before spending*** (`E20:425`). A calibrated-k analysis can **re-decode a chunk at a different k than it was encoded at** (`E_calibrated_k:40`) — the stored vector is re-readable at variable precision.

**Biophysical (3,1) property code with a redundant parity axis** — IMPLEMENTED. Three binary axes; only *two* name a base, so the third H-bond axis is a built-in **error-detecting parity dimension** (chemistry-grounded ECC). Margin = `min` over the three axes (weakest-axis bottleneck). Context binding by dimension-index rotation keyed by a `(base*4+neighbor)%k` hash.
`.../clinical_encoders/multi_seed_encoder.py:212,264,301`.

**Reconstructed-hinge tie-break + margin-gated neighbor voting** — IMPLEMENTED-AND-WORKING. Purine/pyrimidine axis *reconstructed* as `sim_h + sim_g` (no third bank stored), applied ONLY to low-margin ties whose candidates are in *different* purine/pyrimidine classes, skipped where structurally useless (`E16i:67,103`). Neighbor-decoding overrides only low-margin decisions and only when ±window neighbors strongly agree; high-margin never touched (`E18:56`). *Clean "split the hard residual by why it's hard."*

**ECC-HDC (ε, δ) budget allocator** — IMPLEMENTED-PARTIAL / **DEPRECATED package** (revive, don't ship). Derives dimension via Johnson-Lindenstrauss `d ≥ 2·ln(4/δ)/ε²` and repeats via Hoeffding `k ≥ ln(4/δ)/(2ε²)` from an accuracy/confidence dial; ECC modeled as `effective_ε = ε·√2`; aggregate by **median-of-repeats**. Correction step is a stub ("would use syndrome decoding"); endpoint runs on mock data.
`genomevault/hypervector/error_handling.py:226,104,372`. *A genuinely novel HDC control surface: (ε,δ) → (dimension, repeats).*

---

## 5. Compression / storage / higher-order operators

**`SelectiveHDVEncoder` — one rich local object → many tiny task-shaped HVs** — IMPLEMENTED. A comprehensive local GDiff (~150 MB, AES-encrypted) never leaves the device; an *analysis schema* selects a weighted subset of 10 feature categories → a 512 B–64 KB task-specific HDV (claimed 2000-20000× bandwidth reduction). Roll-value encoding (`np.roll`) bound by circular convolution (rfft); 7 schemas; k-anonymity/entropy in output metadata.
`genomevault/differential_encoding/gdiff/selective_hdv_encoder.py:145,318,326`. *Keep the rich object local; transmit a task-shaped projection — the schema layer is itself an abstain/scope mechanism.*

**GDiff differential (delta) hypervector — delta as a first-class HV** — IMPLEMENTED-AND-WORKING (fully wired). Encodes what CHANGED (variants vs a guide reference), not raw sequence: a 95-D difference vector random-projected then role-filler bound with position-range/chromosome/ref-id/diff-type roles. Two novelties: position is sinusoidal on the *center* but **amplitude-modulated by cluster span** via `tanh(span/1e5+0.1)` (locus + extent in one filler); chromosome encoded as a *permutation* of a shared base; bind is FFT circular convolution.
`genomevault/differential_encoding/hypervector_encoder.py:170,274,337,413`. *The canonical "encode what changed, not what is" template.* (ARC mirror: `DeltaEncoder.encode_transformation`, `Δ = Encode(out) − Encode(in)`, `ARC/src/encoding/delta_encoder.py:220`.)

**`HypervectorBinder` — five binding algebras under one dispatch** — IMPLEMENTED-PARTIAL. MULTIPLY, CIRCULAR (FFT conv), PERMUTATION, XOR, FOURIER, each with matching `unbind`; plus `PositionalBinder` (sinusoidal fillers), `CrossModalBinder` (per-modality hash-seeded, bundled + pairwise circular-bound). Bug: `_permutation_unbind:202` (`len(known_vectors + 1)` → TypeError). Sibling `binding_operations.py` is a degenerate duplicate (always multiplies).
`genomevault/hypervector_transform/binding.py:53,316,398`.

**`HDCSimilarity._weighted_similarity` — sparsity-adaptive Jaccard⊕cosine** — IMPLEMENTED. Blends structural (Jaccard over active dims) with magnitude (cosine over co-active dims), blend sliding with sparsity: `structure_weight = 0.3 + 0.4*sparsity`. Sparse fingerprints judged on which dims fire, dense on magnitude.
`genomevault/hypervector_transform/similarity.py:89`.

**Precision-ladder h5 + bit-packed Hamming** — IMPLEMENTED-AND-WORKING. int4 quantized then *2-values-per-byte nibble-packed* (`.../quantization/generate_int4_quantized_h5.py:23-56`, `unpack_int4_to_int8:59`), binary/ternary siblings. Binary HVs packed into uint64 with a cached 16-bit popcount LUT (+numba path) for Hamming search (`genomevault/hypervector/index.py:54,453`, LUT `operations/hamming_lut.py:25`; `pack_bits`/`unpack_bits` at `encoding/packed.py:12`). (Caveat: a richer `PackedGenomicEncoder` in an example is DOCUMENTED-ONLY/broken; `advanced_compression.py:36`'s 3-tier JL scheme is corrupted spec, not code.)

**Superposition consensus graph-genome — conservation-gated single-vs-multi-path** — IMPLEMENTED-AND-WORKING. A sliding window classifies each region conserved (≥95% agreement → *one* path, fast) vs variable (→ *multiple* superposition paths weighted by allele frequency), exported as a VG/GFA variation graph.
`genomevault/reference/superposition_consensus_builder.py:223,405,821`. *Superposition kept only where the data is genuinely ambiguous — "abstain into a set of alternatives rather than force one answer."*

---

## 6. Topological "headers" computed off the hypervector

**20-bit self-calibrating biophysical signature** — IMPLEMENTED-AND-WORKING. 10 orthogonal 2-bit layers (composition, thermodynamic stability, flexibility, strand skew, transition richness, complexity, pathway dominance, compositional tension, dinucleotide resonance, information density) computed *from bank-magnitude statistics only*, each threshold calibrated from actual bank-distribution percentiles, driving a popcount pre-filter ~470× faster than k-mer.
`.../query/biophysical_query_engine.py:28,64`. *Exactly "a header computed off the hypervector → high-level topological insight."* Lighter version (family/topology from bank stats: AT/GC ratio = mean-magnitude ratio; complexity = Hinge-bank variance) at `.../E03_lambda_bounds_calibration/run_experiment.py:42`.

---

## 7. ARC — HDC in a spatial × color semantic domain

- **Per-pixel 7-component encoder** — IMPLEMENTED-PARTIAL. bind(color, role); absolute position = bind(bundle(permute(pos,x·37),permute(pos,y·41+1000)),ABS_POS) (prime multipliers → orthogonal coords); relative position; edge-distance; a **neighbor signature** = bundle of bind(neighbor_dir,neighbor_color) over 8-connectivity; density; a SUPPORTED/UNSUPPORTED **physics token**. Objects = bundle of pixels; grid = bundle of objects. `ARC/src/encoding/pixel_vectors.py:74,156,17`.
- **Attention-weighted bundling** — IMPLEMENTED-PARTIAL. Pixels weighted (object 3× / boundary 5× / symmetry-axis 8× / rare 10×) and bundled as *repeated copies* so crystallization points dominate the vote. `ARC/src/encoding/attention_encoder.py:216`.
- **`HolographicSearcher` — program synthesis as gradient descent in HV space** — IMPLEMENTED-AND-WORKING. **Golden delta** (`:2199`): stack per-pair deltas, `confidence=1/(1+variance)`, `golden=mean·confidence` — invariant dims spike, variants blur. OTP match *recomputed from the residual each step* (`:2692,682`), not frozen. Ternary-agreement predictor on sign-matched non-zero dims (zeros = "not relevant", `:2742`). Monty-Hall elimination boost (`:2570`); zero-activity banks as elimination signals (`:4549`). Phase-transition detection = Jaccard on active-bank sets between steps (`:747`). `ARC/src/synthesis/holographic_search.py`.
- **`HolographicSequenceResolver` — Needleman-Wunsch/MSA over primitive sequences using HDC similarity as the substitution score** — IMPLEMENTED-AND-WORKING. Progressive MSA with affine gaps + medoid anchor; per-slot distributions → hard/soft/veto constraints with Shannon entropy; dual signature (position-bound + order-free "bag"). `ARC/src/synthesis/holographic_sequence_resolver.py:461,781,556,179,617`. *Bioinformatics alignment applied to program space via HDC.*
- **Exclusion-based background detection (background-by-exclusion, NOT frequency)** — IMPLEMENTED-AND-WORKING. 5-stage exclusion: border/frame → structural lines/grids → bounded-object exclusion → **negative-space analysis** ("does treating this color as background create more coherent objects?") → positive-heuristic → cross-pair consensus vote. `ARC/src/encoding/background_detector.py:50,82,359,143`.
- **Ground/"basement" reference layer (Layer-0 resemblance subspace)** — IMPLEMENTED-AND-WORKING. A virtual bank 8 = last 128 dims of every physical bank (`GROUND_OFFSET=896`), orthogonal to all transformation primitives, holding reference vectors (R_empty/R_full/R_noise), canonical shapes, numerals, axes; detection does resemblance-to-baseline + rotation-aware template matching. `ARC/src/encoding/ground_symbols.py:476`, `ground_detection.py:278,200`. *A reference/proper-noun subspace that structurally cannot collide with transforms.*
- **`TaskStructuralProfile` + mechanism fingerprint** — IMPLEMENTED-AND-WORKING. A `"{mechanism}|{forces}|{dim_change}|{symmetry}"` string across the 8 banks; similarity = mechanism relatedness + Jaccard on forces/roles + cosine ("changed the same way," pixel-independent). `SparseVectorCache` is the cleanup/associative memory (BLAS batch cosine + top-k). `ARC/src/encoding/structural_profile.py:21,73,463`.
- **Grid-STATE-aware color-transition network** — IMPLEMENTED-AND-WORKING. Hebbian net over color swaps at global / primitive-context / grid-state-aware granularities (state = dominant color, #colors, symmetry bins, density bin). `ARC/src/patterns/color_transition_network.py:104,52,296`.
- **Novel core operators (all `ARC/src/vectors.py`/`basis.py`, IMPLEMENTED-AND-WORKING):** bank-aware similarity pruning (returns 0 without computing when banks differ, `:266`); minority-preserving `weighted_bundle` (commit past 5% weight, `:510`); typed argument subspaces (each `ArgumentType` its own 32-dim Hadamard block → `gravity(down)` ≠ `gravity(up)`, `:743`); rotation-as-mirror-pair (`rot90 = bundle(permute(transpose),permute(vmirror))`, `basis.py:697`); tier-weighted composite similarity (`basis.py:868`).

---

## 8. Ranked — the most striking / transferable

1. **Cross-representation disagreement = information** — the "three-legged stool" as a real mechanism: cross-precision agreement-pattern bucketing (`error_profiler.py:335`) + cross-bank Monty-Hall where a *quiet* bank confirms and *two loud* banks flag corruption with no ground truth (`E01:160`). The deepest, most transferable idea.
2. **Engineered codebook-independence** (`multi_seed_encoder.py:8,434`) — ensembling buys zero error-correction unless independence is designed into the projection geometry; validated as a GO/NO-GO gate. Rare and load-bearing.
3. **Bank-partitioned Hadamard-OTP with exact orthogonality + antonym-as-negation + set-algebra as VSA ops** (ARC `vectors.py`, `tier_encoder.py:315`). Structured, not random, HDC where semantics are *exact*.
4. **Complementary-pair / split-ternary meaningful-zero encoding** (`complementary_pair_encoder.py:122`, `encode_3bank_split_architecture.py:59`) — one dim, one sign → structurally zero interference + magnitude-then-sign decide/abstain. The primitive under #1 and #2.
5. **HDC-similarity sequence alignment** (Needleman-Wunsch/MSA over program primitives, `holographic_sequence_resolver.py:461`) + **golden-delta variance suppression** (synthesis as gradient descent in HV space, `holographic_search.py:2199`).
6. **GDiff: delta as a first-class hypervector** with span-modulated sinusoidal position + permutation-encoded chromosome (`differential_encoding/hypervector_encoder.py:170,274`); + `SelectiveHDVEncoder` projecting one rich local object into many tiny task-shaped HVs (`gdiff/selective_hdv_encoder.py:145`).
7. **Difficulty/stakes/phase-driven adaptive-k** — three orthogonal axes of "spend capacity where needed" (`adaptive_encoder.py:636`; `E22`; `E20:425`), with margin-0 tracking as a free confidence diagnostic.
8. **Clinical committee** (`committee.py:53`) — orthogonal-error-mode encoders, margin-weighted, `needs_review` abstain, stakes-adaptive depth — the shipped, at-scale precision-over-coverage architecture.

**DOCUMENTED-ONLY leads (ideas to recover/re-verify — they existed, they drifted):** writes-per-dimension capacity law `(N·k)/D`, larger-D-wins at equal ratio (`docs/TIERED_UNCERTAINTY_AWARE_ARCHITECTURE.md §2.2`); three-tier uncertainty storage (Tier-0 compact → committee overlay on low-margin → human queue); E10 8-byte topological chunk header with a trajectory-pattern byte (config+results, no run script); committee error-independence multiplication `P(committee error)=∏P(encoderᵢ)≈3×10⁻⁸` (target, not measured end-to-end); "vibe collapse" (**refuted by its own results**).
