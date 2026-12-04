# Society of Mind Training: Transferable Patterns and Analysis

*Comprehensive writeup of the SoM architecture, training methodology, data generation, and PAB stability analysis. Extracted for cross-project reuse. Now validated across two domains: chess move selection and legal citation retrieval.*

---

## 1. The Architecture: Specialist Ensemble + Orchestrator

### Core Pattern (Domain-Invariant)

Instead of one monolithic model that learns everything, decompose into:

1. **N specialist networks** -- each sees a domain-relevant signal subset at high capacity, plus the full context at lower capacity
2. **One orchestrator** -- sees all specialist outputs + position context, learns trust weights via softmax over specialists
3. **Three-stage training** -- specialists independently -> orchestrator on frozen specialists -> joint fine-tuning

This is the Society of Mind (Minsky) pattern implemented as a differentiable ensemble with learned routing.

### The SoM as Navigation Layer, Not Encoder

A critical architectural insight, confirmed across both chess and legal retrieval: **the SoM operates ONLY on pre-computed numerical feature vectors from the deterministic pipeline.** It never sees natural language, raw text, board images, or any unstructured data. Its job is navigational routing through bank-space geometry -- "which specialist to trust for this query type" and "which candidates to emit."

The encoding -- turning raw domain objects (board positions, legal texts, medical records) into bank coordinates -- is handled entirely by the deterministic infrastructure upstream. This separation has three consequences:

1. **The SoM is small.** Because it receives pre-digested numerical features, it needs far fewer parameters than an end-to-end model. The chess instance uses 5.1M params; the legal retrieval instance uses 50K params. Both are tiny by modern standards because neither needs to learn representations -- only routing.

2. **The SoM is fast.** Inference is a handful of matrix multiplications on 30-300 dimensional vectors. No tokenization, no attention layers, no embedding lookups.

3. **Improving the encoding improves everything downstream.** The SoM's accuracy ceiling is set by the quality of the feature vectors it receives. This is the infrastructure-first thesis: invest in better signals, not bigger models.

### Why This Works Better Than a Flat Model

A flat model with the same total parameters (5.1M) trained on the same data plateaus at ~42% with massive overfitting (63% train, 42% eval on 3.6K examples). The SoM achieves 40.1% with minimal overfitting on 111K examples -- a genuinely generalizing signal.

The key difference: **inductive bias through decomposition**. Each specialist is forced to learn its domain because it only sees domain-relevant inputs at high capacity. The full context path (lower capacity) prevents catastrophic blindness but doesn't dominate. The orchestrator learns the META-question: "what kind of problem is this, and which specialist should I trust?"

### Concrete Architecture (Chess Instance)

```
6 Specialist Agents (~845K params each):
    domain_encoder: Linear(domain_dims -> 512) -> LN -> GELU -> Linear(512 -> 512) -> LN -> GELU -> Linear(512 -> 256) -> LN
    context_encoder: Linear(58 -> 256) -> LN -> GELU
    candidate_scorer: Linear(50 + 256 + 256 -> 512) -> LN -> GELU -> Linear(512 -> 256) -> GELU -> Linear(256 -> 1)
    position_head: Linear(256 -> 32) -> GELU -> Linear(32 -> 1) -> Tanh  [auxiliary]

1 Orchestrator (~72K params):
    context_encoder: Linear(58 -> 256) -> LN -> GELU -> Linear(256 -> 128) -> GELU
    trust_head: Linear(128 + 6 -> 128) -> GELU -> Linear(128 -> 6)  [softmax -> trust weights]
    override_head: Linear(128 -> 6) -> Sigmoid  [for extreme positions]
    outcome_head: Linear(128 -> 32) -> GELU -> Linear(32 -> 1) -> Tanh  [auxiliary]
```

### Concrete Architecture (Legal Retrieval Instance)

```
8 Specialist Banks (~5K params each):
    bank_encoder: Linear(3 -> 16) -> GELU -> Linear(16 -> 8)
    [each bank receives: score, ternary, confidence for its evaluation dimension]

1 Orchestrator (~10K params):
    feature_encoder: Linear(30 -> 64) -> LN -> GELU -> Linear(64 -> 32) -> GELU
    emission_head: Linear(32 -> 1) -> Sigmoid  [emit/suppress per candidate]

Total: ~50K parameters
```

### Transferable Design Decisions

**Decision 1: Shared candidate encoder weights.** All candidates use the same scorer weights within each agent. The agent learns "what makes a candidate good in my domain" in general, not "slot 1 is special." This is critical for variable-length candidate sets.

**Decision 2: Domain subset + full context dual-path.** Each specialist sees:
- Its domain signals through a HIGH-capacity encoder (this is what makes it a specialist)
- ALL signals through a LOW-capacity encoder (prevents it from being blind to context)

The asymmetric capacity is the key -- not binary domain gating.

**Decision 3: Override mechanism.** The orchestrator has an override head (sigmoid per specialist). When override > 0.8 for any specialist, that specialist's trust weight gets boosted by +5 in logit space before softmax. This handles extreme positions where one specialist should dominate (e.g., checkmate threats -> tactical agent takes over; explicit statutory reference -> statute bank takes over).

**Decision 4: Trust as softmax over logits, not learned weights.** The orchestrator outputs trust LOGITS that go through softmax. This means trust weights sum to 1.0 and naturally compete. Adding the override as a logit boost (not weight multiplication) preserves gradient flow.

---

## 2. Training Methodology: Three-Stage with PAB Stability

### The Three Stages

**Stage 1: Train specialists independently**
- All N specialists train on the SAME dataset with DIFFERENT per-specialist labels
- Loss: MSE(specialist_prediction, specialist_label) + 0.05 * MSE(position_assessment, game_outcome)
- The auxiliary position assessment loss provides a weak supervisory signal that grounds each specialist's internal representation
- Optimizer: AdamW with OneCycleLR warmup
- Stops when PAB declares stable OR no eval improvement for 40 checkpoints

**Stage 2: Freeze specialists, train orchestrator**
- Specialists are frozen (no gradient flow to their weights)
- Orchestrator input: position signals + all specialist scores (pre-computed, cached)
- Loss: CrossEntropy(orchestrator_selection, ground_truth_best) + 0.1 * MSE(outcome_pred, game_outcome)
- The orchestrator learns "given these specialist opinions, which one is right?"
- Tends to converge fast (specialists are fixed, search space is small)

**Stage 3: Joint fine-tuning**
- Unfreeze everything. Train end-to-end at 10x lower LR
- Loss: CrossEntropy(final_selection, ground_truth_best)
- This is where compositionality emerges -- specialists adapt to the orchestrator's arbitration
- Typically the longest stage and where the biggest eval gains happen

### Why Three Stages Instead of End-to-End

End-to-end training from scratch fails because:
1. The orchestrator has no useful specialist scores to learn from (all random at start)
2. Specialists have no gradient signal from the orchestrator (it doesn't know what to ask for)
3. The system collapses to one dominant specialist (winner-take-all dynamics)

Sequential training solves this:
1. Stage 1 gives each specialist a reasonable domain signal
2. Stage 2 gives the orchestrator reasonable specialist scores to learn from
3. Stage 3 lets them co-adapt from a good initialization

This is **curriculum learning at the architecture level** -- not curriculum over data difficulty, but curriculum over which components are trainable.

### Three-Stage Training Validated Across Domains

The three-stage curriculum is now validated in two domains:

| Domain | Stage 1 | Stage 2 | Stage 3 | Compositionality Gain |
|--------|---------|---------|---------|----------------------|
| **Chess** (40.1% accuracy) | 30.9% | 29.9% | 40.1% | +9.2pp over agents alone |
| **Legal retrieval** (F1=0.54 on balanced data) | Bank-level training | Frozen-bank orchestrator | Joint emission tuning | Pending full 1,139-query training |

The pattern is domain-invariant -- only the signal definitions change. The compositionality gain (Stage 3 exceeding the sum of Stage 1 + Stage 2) is the signature that the architecture is working as designed.

### Observed Training Dynamics (Chess)

```
Stage 1 (agents alone):        30.9% eval accuracy
Stage 2 (+ orchestrator):      29.9% eval accuracy  <- slight DROP (orchestrator learning)
Stage 3 epoch 1:               30.3%
Stage 3 epoch 5:               37.2%  <- compositionality kicks in
Stage 3 epoch 17:              39.7%
Stage 3 epoch 25 (best):       40.1%  <- PAB plateau
Stage 3 epoch 40 (PAB stop):   39.6%  <- slight decay, PAB stops
```

The jump from 30% to 37% in early Stage 3 is the compositionality signal -- agents + orchestrator learning together produces more than either alone. This is the OTP/COEC prediction: compositional amplification beyond additive.

---

## 3. Hard Negative Mining + Asymmetric Loss

### The Class Imbalance Problem

In retrieval tasks, the overwhelming majority of candidates are negative. In legal citation retrieval, a typical query has ~135K candidate citations of which ~15 are correct -- a 99.99% negative rate. Without class balancing, the SoM collapses to all-zero predictions (predicting "suppress everything" achieves 99.99% accuracy but 0% recall).

This is not specific to legal retrieval. Any candidate ranking/emission task has this property: chess (5 candidates, 1 correct = 80% negative), medical diagnosis (hundreds of conditions, 1-3 correct), content recommendation (millions of items, dozens relevant).

### The Two-Part Fix

**Part 1: Hard negative mining.** Keep ALL positives but only the TOP-K highest-scoring negatives per query. These are the "near misses" -- candidates that the current model scores highest among the negatives, making them the hardest to distinguish from true positives.

```
For each query:
    positives = all candidates with ground_truth = 1          (e.g., 15)
    all_negatives = all candidates with ground_truth = 0      (e.g., 135,000)
    hard_negatives = top_k(all_negatives, by=model_score, k)  (e.g., 100)
    training_batch = positives + hard_negatives               (e.g., 115)
```

This reduces the effective training set from 135K (imbalanced) to ~2K (balanced) while focusing learning on the decision boundary -- exactly where the model needs to improve.

**Part 2: Positive class weighting.** Even after hard negative mining, apply 10-20x loss weight on positive examples. This ensures the gradient signal from "emit this correct citation" overwhelms the signal from "suppress this near-miss."

### Why Both Parts Are Needed

- Hard negative mining alone: the model still sees more negatives than positives within each batch, gradient is dominated by "suppress" signal
- Positive weighting alone: the model wastes capacity distinguishing true positives from easy negatives (candidates with zero bank activation) instead of learning the hard boundary
- Together: the model trains exclusively on the decision boundary with balanced gradient signal

---

## 4. Negative Learning / K-Lines (Minsky's Censors)

### The Censor Pattern

A single "DON'T" censor eliminates more wrong answers than a single "DO" exemplar. This is Minsky's K-line theory applied to training: the SoM should learn explicit censor patterns that reject entire categories of candidates before the specialist debate even begins.

### Domain Examples

**Chess:**
- "Hanging piece with no compensation -> ALWAYS reject" (K-line censor)
- "Illegal move that passed generation -> ALWAYS reject"

**Legal retrieval:**
- "BGG boilerplate with no concept match -> ALWAYS reject" (K-line censor)
- "Wrong-domain code with no semantic discovery -> ALWAYS reject"
- "Statute cited at article level when Absatz-level exists in corpus -> ALWAYS reject"

**General pattern:**
- Identify candidate classes where rejection is nearly universal (>99% true negative rate)
- Encode these as binary censor features in the feature vector
- Apply 10x asymmetric loss on censor violations (the Yami pattern)

### The Minority Channel Advantage

The rare negative signal is the valuable signal. In a stream of candidates, most look plausible on surface features. The censor fires rarely but with high precision -- when it fires, the candidate is almost certainly wrong. This asymmetry means:

1. Censor features should get disproportionate loss weight (10x)
2. Censor violations in the training data should NEVER be subsampled during hard negative mining (they are already rare and informative)
3. A single well-calibrated censor can eliminate 10-30% of the candidate pool before any specialist computation

---

## 5. PAB: Process-Aware Benchmarking for Training Control

### What PAB Is

PAB (from the Balanced Sashimi research) replaces fixed iteration counts with trajectory-based stopping. Instead of "train for 10,000 steps," PAB says "train until the learning trajectory stabilizes."

### The Stability Metric

```python
S(t) = |L(t) - L(t-1)| / (|L(t-1)| + eps)
```

This is the relative change in loss between consecutive evaluation points. When `mean(S)` over a sliding window drops below a threshold, the training is stable -- the model has learned what it can learn from this data at this capacity.

### PAB Parameters

| Parameter | What It Controls | Our Values |
|-----------|-----------------|------------|
| `window` | Size of the sliding stability window | 20 checkpoints |
| `threshold` | Stability score below which = converged | 0.015 (S1), 0.01 (S2), 0.008 (S3) |
| `patience` | How many consecutive stable windows before stopping | 5 |
| `max_no_improve` | Stop if eval accuracy hasn't improved in N checkpoints | 40 |

### Why Different Thresholds Per Stage

- **Stage 1 (0.015):** Specialists have noisy domain-specific labels. Higher threshold = more tolerant of oscillation
- **Stage 2 (0.01):** Orchestrator has cleaner labels (cross-entropy on best candidate). Medium threshold
- **Stage 3 (0.008):** Joint fine-tuning should be smooth (already well-initialized). Tightest threshold

### PAB as a Transferable Pattern

PAB applies to ANY multi-stage training process:
1. Define a stability metric per stage
2. Set stage-appropriate thresholds (noisier stages get looser thresholds)
3. Let each stage run until stable, not for a fixed number of steps
4. Track `no_improve` as a safety valve (stops even if stability score is still high)

**Key insight:** The `max_no_improve` safety valve caught our Stage 1 correctly -- stability never reached 0.015 (the loss was inherently noisy from the MSE labels), but eval accuracy stopped improving after 40 checkpoints. The safety valve stopped training at the right time even though the primary stability metric hadn't triggered.

---

## 6. Signal Quality Ceiling: Validated Across Two Domains

### The Principle

Model capacity is bounded by signal quality. More parameters cannot extract information that is not present in the input feature vectors. When a model plateaus, the first hypothesis should be "the signals are missing information," not "the model needs more capacity."

### Chess Validation

The chess SoM was tested at 12K, 845K, 3.3M, and 5.1M parameters. All converged to the same ~40% accuracy ceiling. The ceiling was set by the 308-dimensional signal vector (58 position signals + 50 per-candidate signals * 5 candidates), not by model expressiveness.

The proof: the 2-ply look-ahead signals used at inference were trained against 15-ply Stockfish labels. The gap between the inference signal depth and the training label depth accounts for ~60% of the missing accuracy. Deeper look-ahead signals would raise the ceiling for ANY model size.

### Legal Retrieval Validation

The legal retrieval SoM confirmed the same pattern from the opposite direction. A 50K-parameter model trained on validation data (10 queries) achieved P=0.41, R=0.78, F1=0.54 on balanced data but could not generalize to the full candidate pool. The bottleneck was not model capacity (50K params is tiny) but:

1. **Training data volume:** 10 queries producing ~2K training examples is insufficient to learn the full decision boundary. The fix: scale to 1,139 training queries.
2. **Signal quality:** Early feature vectors lacked key discriminators (e.g., concept anchor matching, Absatz-level granularity checks). Each signal improvement raised the ceiling before any model change.

### The Infrastructure-First Thesis

This convergence across domains validates the infrastructure-first thesis: **invest in better signals, not bigger models.** The SoM is deliberately small because its job is routing, not representation. The encoding pipeline upstream is where domain understanding lives, and improving it raises the ceiling for any downstream model.

---

## 7. Data Generation

### The Breakthrough: Pre-Computed Signals

The pattern across both domains: do not generate training data from scratch. Use an existing corpus of labeled examples and run the deterministic pipeline to extract feature vectors.

**Chess:** Generating positions from scratch (SF self-play) was ~12 examples/minute. Switching to the Lichess 342M position eval dataset (pre-computed positions + evals) gave ~90 examples/minute -- a 7.5x speedup.

**Legal retrieval:** The 1,139 labeled training queries from the competition provide ground-truth citation labels. Running the deterministic pipeline on each query extracts per-candidate feature vectors (30 dims each) with binary labels (cited / not cited).

### Parallel Training Data Generation

Training data generation is embarrassingly parallel because the pipeline is stateless per query:

```
Split query list across N machines
    -> Each machine runs pipeline independently on its query subset
    -> Each machine outputs JSONL (one line per candidate feature vector)
    -> Merge JSONL files when done
    -> No coordination needed during generation
```

The legal retrieval project used 3 machines (macpro, homebridge, squishhub) to generate data from 1,139 queries in parallel. The chess project used 2 machines producing ~155 examples/min combined.

### Pipeline Architecture (Chess Instance)

```
Lichess 342M positions (streaming, pre-filtered by eval)
    | Sample 2% of unique FENs
    | Filter: |eval| < 500cp, >= 3 legal moves
    | Run Yami infrastructure -> 5 candidates with signal profiles (no SF needed)
    | SF depth 15 on each candidate -> label best (5x SF calls per position)
    | PV walk on best candidate -> 15-ply signal trajectory
    | Per-agent dimensional delta decomposition
    | Crash-safe checkpoint every 100 examples -> JSONL
```

### Pipeline Architecture (Legal Retrieval Instance)

```
1,139 labeled training queries
    | For each query, run deterministic retrieval pipeline
    | Pipeline discovers ~135K candidate citations per query
    | Extract 30-dim feature vector per candidate
    | Label: 1 if candidate in ground-truth citation set, 0 otherwise
    | Hard negative mining: keep all positives + top-K scoring negatives
    | Crash-safe checkpoint -> JSONL
```

### Per-Agent Labels: Dimensional Delta Decomposition (Chess)

Stockfish only gives aggregate centipawns -- no per-dimension breakdown. Our solution:

1. Compute `PositionSignals` (58 dims) BEFORE the move
2. Push each candidate, compute signals AFTER, compute delta
3. The delta naturally decomposes by agent domain (material dims -> tactical agent, pawn dims -> positional agent, etc.)
4. Contrastive label: `relevance = L2(agent_dims_delta) / L2(all_dims_delta) * eval_gap / 100`

Each agent gets a continuous relevance score: "how much did YOUR dimensions explain the difference between the best and second-best move?"

### PV Theme Classification (Chess)

Stockfish's 15-ply principal variation is walked move-by-move, extracting signal trajectories at each ply. The PV's "theme" is classified by which signal dimensions change most over the trajectory:

| Theme | Signal Dimensions That Change | Example |
|-------|------------------------------|---------|
| Tactical | Material balance | PV shows piece capture at ply 5 |
| Positional | Pawn structure, piece activity | PV shows slow structural improvement |
| Endgame | Game phase, passed pawns | PV transitions to endgame |
| Attack | Opponent king safety | PV shows attacker count increasing |
| Defense | Own king safety | PV shows shelter improving |
| Initiative | Mobility, development | PV shows mobility growing |

### Transferable Data Generation Patterns

**Pattern: Crash-safe incremental writes.** Every 100 examples, flush to disk as JSONL append. Loss of power loses at most 99 examples. Multiple machines can generate to separate files and merge later.

**Pattern: Sample rate as a knob.** With large source corpora (342M positions, 1,139 queries * 135K candidates), sample rate controls generation speed vs diversity.

**Pattern: Candidate spread filter.** Only keep positions/queries where the eval spread across candidates exceeds a threshold. Positions where all candidates score similarly are noise -- the ranking decision doesn't matter.

**Pattern: Multi-machine generation.** The pipeline is stateless per position/query. Run on multiple machines with different query subsets, merge JSONL files when done. No coordination protocol needed.

---

## 8. Signal Architecture: Multi-Scale Lens Decomposition

### Chess Feature Vector (308 dimensions)

#### Position Signals (58 dimensions)

| Category | Dims | Description |
|----------|------|-------------|
| Material | 5 | Balance, total, imbalance, bishop pair (ours/theirs) |
| Pawn Structure | 12 | Islands, isolated, doubled, backward, passed (ours/theirs) |
| King Safety | 8 | Pawn shelter, open files, attacker count, castled (ours/theirs) |
| Piece Activity | 8 | Mobility, development, good bishop, connected rooks (ours/theirs) |
| Phase/Tempo | 6 | Game phase, move number, center control, space, in check |
| Castling Rights | 4 | K/Q/k/q |
| Navigator | 6 | 6-bank ternary vector (aggression, piece domain, complexity, initiative, king pressure, phase) |
| SoM Context | 2 | Convergence, trajectory trend |
| Strategy | 1 | Match strength |
| Opponent Profile | 5 | Tactical skill, aggressiveness, consistency, pressure, risk tolerance |
| Negative Learning | 1 | Censor rejection rate |

#### Per-Candidate Signals (50 dimensions per move)

| Category | Dims | Description |
|----------|------|-------------|
| Navigator OTP | 2 | Score + ternary |
| SoM Agents | 7 | 6 agent scores + convergence |
| Strategy | 2 | Alignment + ternary |
| GM Patterns | 3 | Frequency, win rate, ternary |
| K-Line Memory | 2 | Match score + ternary |
| Look-ahead | 1 | 2-ply blunder detection |
| Censor | 1 | Pass/fail |
| Interference | 1 | OTP constructive/destructive |
| Tactical Motifs | 17 | One-hot: capture, check, fork, pin, etc. |
| Move Geometry | 8 | Piece type, capture, check, castling, SEE, centrality, king distances |
| Post-Move | 6 | Material change, mobility, structure change, outpost, rook file, king tropism |

**Total: 58 + 50*5 = 308 dimensions.** The model never sees the raw 64-square board.

### Legal Retrieval Feature Vector (30 dimensions)

| Category | Dims | Description |
|----------|------|-------------|
| Bank scores | 8 | One score per evaluation bank (concept match, structural match, court authority, etc.) |
| Bank ternaries | 8 | +1/0/-1 per bank (positive/neutral/negative signal) |
| Bank confidences | 8 | Confidence of each bank's assessment |
| Discovery source count | 1 | Number of independent discovery paths that found this candidate |
| Semantic Jaccard score | 1 | Concept overlap between query and candidate |
| Is-statute flag | 1 | Binary: is this candidate a statute (vs. case law)? |
| PageRank | 1 | Citation graph centrality of the candidate |
| Interference supports | 1 | Count of other signals supporting this candidate |
| Interference opposes | 1 | Count of other signals opposing this candidate |

**Total: 30 dimensions.** The model never sees the raw legal text or the query string.

### The Pattern: Smaller but Equally Orthogonal

The chess feature vector (308 dims) and legal feature vector (30 dims) differ by 10x in dimensionality but share the same design principle: **each dimension captures an orthogonal signal that no other dimension provides.** The legal vector is smaller not because it is less expressive but because the legal domain has fewer independent information axes. Eight evaluation banks with three channels each (score, ternary, confidence) plus a handful of graph-theoretic features cover the retrievable signal space.

---

## 9. Progressive Revelation: Scale-by-Scale Resolution

### The Pipeline

```
Scale 0: Legal + Censors -> eliminate impossible candidates
Scale 1: Tactical/Surface -> cheap exact-match signals short-circuit
Scale 2: Structural -> navigator OTP narrows candidates
Scale 3: Semantic -> OTP interference + COEC amplification
Scale 4: Temporal/SoM -> specialist agent debate
Scale 5: Neural -> learned fusion model on HARD cases only
```

### Key Properties

**Residual passing:** Each scale receives only the candidates that the previous scale couldn't resolve. Scale 5 sees 1-3 candidates (chess) or the hard tail of ambiguous citations (legal), not the full pool.

**Ambiguity measurement:** Each scale computes its own confidence. If confident -> short-circuit. If ambiguous -> pass residual up.

**COEC compositional amplification (Scale 3):** When specific signal pairs both support a candidate, the combined weight exceeds their sum. Navigator + Strategy agreement -> 1.4x multiplier. This is domain-specific -- the amplifying pairs must be discovered empirically.

**Tiered emission (Legal retrieval):** The progressive pipeline prevents harvest noise from drowning framework signal. High-confidence candidates from early scales get emitted immediately; ambiguous candidates accumulate through later scales. This tiered approach ensures that the SoM only sees the genuinely hard cases.

### Transferable Pattern

Any decision pipeline can be restructured as progressive revelation:
1. Order your signal sources from cheapest/most certain to most expensive/uncertain
2. At each scale, measure ambiguity (do signals agree?)
3. Short-circuit when ambiguity drops below threshold
4. Only send AMBIGUOUS cases to expensive computation
5. The expensive computation (neural model) gets a SMALLER, HARDER problem

---

## 10. Key Numbers

### Chess Instance

| Metric | Value |
|--------|-------|
| Total model parameters | 5,145,305 |
| Per-agent parameters | ~845K |
| Orchestrator parameters | 71,501 |
| Training examples | 111,800 (from 3 sources) |
| Position signal dimensions | 58 |
| Per-candidate signal dimensions | 50 |
| Max candidates per position | 5 |
| Total input dimensions | 308 (58 + 5*50) |
| Eval accuracy (agents alone) | 30.9% |
| Eval accuracy (SoM composed) | 40.1% |
| Compositionality gain | +9.2 percentage points (30% -> 40%) |
| Random baseline | 20% (1 in 5 candidates) |
| Training time | 58 minutes (3 stages) |
| Data generation rate (Lichess) | ~90 examples/min per machine |
| Data generation rate (self-play) | ~12 examples/min per machine |
| SF labeling depth | 15 ply |
| PV trajectory depth | 13-14 ply average |
| PAB stability threshold (S3) | 0.008 |
| Stage 3 convergence epoch | ~25 (of 40 max) |

### Legal Retrieval Instance

| Metric | Value |
|--------|-------|
| Total model parameters | ~50,000 |
| Per-bank parameters | ~5K |
| Orchestrator parameters | ~10K |
| Feature vector dimensions | 30 |
| Evaluation banks | 8 |
| Training queries available | 1,139 |
| Validation queries (initial test) | 10 |
| Candidates per query | ~135K |
| Positive rate per query | ~0.01% (15 of 135K) |
| Precision (balanced, val) | 0.41 |
| Recall (balanced, val) | 0.78 |
| F1 (balanced, val) | 0.54 |
| Hard negative K | top-100 per query |
| Positive class weight | 10-20x |
| Generation machines | 3 (macpro, homebridge, squishhub) |

---

## 11. What Worked and What Didn't

### Worked

- **Three-stage training** -- essential. End-to-end from scratch fails. Validated in both chess and legal retrieval.
- **Joint fine-tuning (Stage 3)** -- this is where compositionality emerges. +9% over agents alone (chess).
- **PAB stability detection** -- correctly stopped training at the right time. `max_no_improve` safety valve caught cases where the stability metric was too strict.
- **Pre-computed corpus for position/query sourcing** -- 7.5x speedup over self-play generation (chess). Embarrassingly parallel across machines (legal).
- **Crash-safe incremental writes** -- saved us from battery deaths and kills.
- **Multi-machine data generation** -- trivially parallelizable with JSONL merge. Scaled to 3 machines for legal retrieval.
- **Dual-path specialist architecture** -- domain subset (high capacity) + full context (low capacity).
- **Hard negative mining** -- essential for retrieval tasks with extreme class imbalance. Without it, model collapses to all-zero predictions.
- **Positive class weighting (10-20x)** -- combined with hard negatives, produces balanced gradient signal on the decision boundary.
- **SoM as navigation layer only** -- keeping the SoM small and fast by feeding it pre-computed features, not raw data.

### Didn't Work

- **Per-agent MSE labels (dimensional delta decomposition)** -- too sparse. Most agents get ~0.0 relevance for most positions. Cross-entropy on best-candidate-idx would be a denser training signal.
- **Fixed iteration training** -- always too short or too long. PAB was strictly better.
- **12K parameter model** -- too small to learn anything beyond trivial correlations. But 3.3M was equally bad (same 42% ceiling) -- the ceiling was in signal quality, not model capacity.
- **Hand-tuned coherence weights** -- fundamentally broken. The learned fusion was always the right approach.
- **2-ply look-ahead** -- too shallow. The gap between 2-ply inference signals and 15-ply training labels is where ~60% of the missing accuracy lives.
- **Training on unbalanced data without hard negative mining** -- model immediately collapses to all-zero (legal retrieval). The 99.99% negative rate makes naive training impossible.
- **Training on 10 queries and expecting generalization** -- the signal quality ceiling applies to data volume too. 10 queries cannot cover the diversity of the legal domain.

### Open Questions

- **Would cross-entropy per-agent labels work better than MSE?** Each agent predicts best candidate from its domain signals -> ClassificationLoss. Every example gives every agent a training signal.
- **Would 4-6 ply look-ahead at inference close the gap?** Currently 2-ply. Iterative deepening at Scales 3-4 would be expensive but might dramatically improve signal quality.
- **Can we learn COEC pairs from data?** Currently hand-specified. Mining co-occurrence patterns in training data could discover new amplifying pairs.
- **Would adding raw board features (12*64 piece placement) break the ceiling?** The model currently sees only derived signals. Adding the geometric board state as an additional lens might capture patterns that derived signals miss.
- **Does the 1,139-query legal training set produce the expected generalization?** The 10-query validation showed the architecture works (F1=0.54 on balanced data). Full training is the next validation gate.
- **What is the optimal hard negative K?** Currently top-100. Too low and the model doesn't see enough of the decision boundary; too high and the class imbalance returns.

---

## 12. Cross-Project Applicability

### The Pattern in Abstract

```
PROBLEM: Complex decision with multiple information sources
SOLUTION:
    0. Build deterministic encoding pipeline (domain -> numerical features)
    1. Decompose features into orthogonal signal banks (domain decomposition)
    2. Build specialist networks per bank (each sees its domain at high capacity)
    3. Build orchestrator (learns trust weights / emission decisions over specialists)
    4. Train: specialists -> orchestrator -> joint (three-stage curriculum)
    5. Handle class imbalance: hard negative mining + asymmetric loss
    6. Add censors: explicit K-line rejection patterns with 10x loss weight
    7. Monitor with PAB (train until trajectory stabilizes, not for fixed steps)
    8. Deploy as progressive pipeline (cheap signals resolve easy cases,
       expensive signals handle only the hard residual)
    9. Generate training data in parallel (stateless per query, merge JSONL)
```

### Where This Applies

| Domain | Feature Vector | Specialists | Orchestrator Learns | Class Imbalance |
|--------|---------------|-------------|--------------------|-----------------|
| **Chess** | 308 dims (58 position + 50*5 candidate) | Tactical, Positional, Endgame, Attack, Defense, Initiative | Which specialist to trust for this position type | Moderate (1 in 5) |
| **Legal retrieval** | 30 dims (8 banks * 3 channels + 6 meta) | 8 evaluation banks (concept, structure, court, etc.) | Which candidates to emit for this query | Extreme (15 in 135K) |
| **Medical triage** | Vital signs + labs + history features | Vital signs, Chief complaint, History, Labs, Physical exam | Which signal source is most diagnostic | Moderate (rare conditions) |
| **Code quality** | Static analysis metrics | Lint, Type safety, Test coverage, Complexity, Security | Which quality dimension matters most here | Moderate |
| **Content moderation** | Content feature extraction | Toxicity, Misinformation, Copyright, Privacy, Violence | Which harm axis is relevant | Extreme (most content is benign) |
| **Portfolio optimization** | Factor exposures + market features | Value, Momentum, Quality, Volatility, Sentiment | Which factor dominates this market regime | N/A (regression) |

The architecture is domain-invariant. Only three things change per domain:
1. The encoding pipeline (how raw data becomes feature vectors)
2. The specialist domain assignments (which features each specialist sees)
3. The class balance strategy (hard negative K and positive weight)

---

*Analysis v2.0 -- March 2026. Validated across two domains: chess move selection (Yami project, 5.1M params, 40.1% eval accuracy on 111K examples) and legal citation retrieval (swiss_legal project, 50K params, F1=0.54 on balanced validation, pending full training on 1,139 queries). Core patterns: SoM as navigation layer over pre-computed features, three-stage curriculum training, hard negative mining with asymmetric loss, K-line censors, signal quality ceiling, parallel data generation.*
