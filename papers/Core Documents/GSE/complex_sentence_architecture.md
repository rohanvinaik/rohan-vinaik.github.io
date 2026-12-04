---
tags: [paper, reference, architecture]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Informational Zero, Orthogonal Ternary Projection, sparse-wiki, clause-graph]
---

# Completing GSE: The Complex-Sentence Architecture

> Sequel to `sentence_architecture.md`. That doc built the **single-clause**
> machine (two orthogonal lenses, a left-to-right state machine of grammatical
> operators executing set-theory operations, grammar as state-space collapse).
> This doc specifies the **completion to multi-clause sentences** — the gap
> between "see Spot run" and Macbeth-grade Genesese — and shows it is the *same*
> machine applied recursively, made convergent by the **sparse-wiki traversal
> mechanism**. Scope stays at the *sentence* (paragraph/full-text remain
> deferred per `sentence_architecture.md` line 152; cross-sentence narrative is
> **Genesis's** job, not GSE's).

---

## 0. Thesis: the completion is recursion, not addition

The single-clause engine is already the whole engine. A **clause is a
"super-word"**: clause-scale grammar collapses the clause-graph exactly as
word-scale grammar collapses the word-graph in `sentence_architecture.md`. The
state machine, the set-theory operators, the grammar-collapse, the
informational-zero pre-instantiation — all apply unchanged, one scale up. We do
**not** add a new subsystem; we **lift the existing one** and add ~4 clause-scale
operators.

The reason this lift is safe — doesn't explode into combinatorial parse
ambiguity — is the **sparse-wiki property**, transposed from entity-grounding to
grammar (§2).

---

## 1. What's already built (the floor)

From `sentence_architecture.md`, verified in code (`gse.api` + `gse.symbolic`):

- **Two orthogonal lenses.** Word-lens = tense-blind semantic identity
  (`ran`=`run`, sim 1.0); sentence-lens = grammatical roles + operations. A token
  is `<word vec> ⋅ <sentence vec>`.
- **The state machine.** Left-to-right; each primitive resolves as encountered;
  the resolved instantiation becomes the operand for the next operator.
- **Set-theory operators** at the clause level: `THAN` (signed set-difference),
  `HOW`, `JUST`, `CAUSAL_SOURCE`/`CONSEQUENCE`, `BIND_EQ`, `SET_RESTRICT`, etc.
- **SYN_\* primitives** (the sentence-lens roles): `SYN_SUBJ/PRED/OBJ/COMPL`,
  `SYN_ADJ_MOD/ADV_MOD/DET`, `SYN_TENSE_*/ASPECT_*/MOOD_*`.
- **Grammar-as-collapse + informational-zero.** Each word's possible roles are
  pre-instantiated as informational-0 dimensions → O(1) sentence-map; grammar
  constrains each node to ~2–3 args across ~2–3 states.
- **Modifier hierarchy** (sign / hierarchy / operation; ternary order-of-magnitude).

This handles a *single* clause: `Comparison`, `Causation`, `TypeAssertion`,
`Equality`, `Contrast`, queries. It does **not** handle a sentence made of
*several* clauses bound by connectives.

---

## 2. Why multi-clause doesn't explode — the sparse-wiki mechanism, transposed

`sentence_architecture.md` (line 64) already worried about combinatorial
explosion and answered it for single sentences (grammar + unidirectional
temporal structure). The completion needs the *same* guarantee at clause scale.
Sparse-wiki supplies the precise mechanism — it is the convergent-traversal
engine, and grammar is its analog at every term:

| sparse-wiki (entity grounding) | complex-sentence parsing | role |
|---|---|---|
| **decay-bounded spreading**: `a(d) ≤ a₀·(decay·w)^d`, geometric contraction | **grammar-bounded branching**: each node → ~2–3 args across ~2–3 states; clause-nesting capped by the center-embedding limit (~2–3) | the **contraction operator** — depth's contribution vanishes, the search can't blow up |
| **orthogonal facets** (SPATIAL/TEMPORAL/TAXONOMIC/…) → evidence *concentrates*; depth *reduces* uncertainty | **orthogonal SYN_\* roles** + agreement + the informational-0 pre-instantiation → each word's role is **over-determined** by subject/verb/object/number constraints; the correct parse wins by a widening gap | **evidence concentration** — more grammatical context = *less* ambiguity, not more |
| **abstain under ambiguity** (return None when top-2 score gap < threshold) | **weight, don't commit** under genuine structural ambiguity; the learning network biases toward well-formed structure (Royal Order of Adjectives, etc.) | **honest non-commitment** — preserves determinism by refusing a forced guess |
| **signed coordinates from a zero-state**, query-folding (3–4× savings) | the **informational-0** instantiation IS the zero-state; pre-folding the grammar's expected structure is the same free-win | the same placement trick |

**The headline:** *grammar is to sentence-parsing what decay+facets are to
sparse-wiki spreading* — a contraction that makes deeper structure converge
rather than explode. The merkle-tree / learning-network recursion
`sentence_architecture.md` already gestures at **is** this scale-invariant
convergent traversal. We are not inventing a parser; we are recognizing that the
sparse-wiki traversal you already built **is** the parser, run on the grammar
graph.

And the other half of sparse-wiki ports directly: **OOV grounding**. `Macbeth`,
`Dunsinane`, `thane` resolve to world positions via the sparse-wiki banks,
feeding the entity nodes of the clause-graph — so unknown content never stalls
the parse.

---

## 3. The completion: a clause-scale lens, three operators

### 3.1 A third orthogonal lens

`sentence_architecture.md` stacks word ⊥ sentence. The completion adds
**clause ⊥ {word, sentence}**: a token is `<word> ⋅ <sentence> ⋅ <clause>`. The
clause-lens carries the connective roles and the clause-linking operators. It is
mutually transparent to the lower lenses (informational-0 in single-clause
inputs), so nothing about the existing single-clause path changes.

### 3.2 Clause segmentation (the boundary operator)

Use the doc's own **punctuation-as-sentence-primitive** insight (the comma
example, line 66), extended to **connective tokens** as boundary/clause-role
operators:

- Commas, semicolons → soft boundaries (lists, appositives, relative-clause
  delimiters).
- Subordinators/relativizers (`because`, `so`, `who`, `which`, `that`, `when`,
  `if`) and coordinators (`and`, `or`, `but`) → clause-linking operators with a
  pre-instantiated clause-role universe.

Output: an ordered list of **clause-spans**, each a sub-state-machine parsed by
the *existing* single-clause engine into a clause-predicate.

### 3.3 Clause-linking operators (each a set-theory op, in the `THAN` idiom)

Resolved left-to-right; each takes resolved clause-predicates as operands
(recursion). Encode them exactly like `THAN` — signed/typed set operations:

- **`BECAUSE` / `SO`** — causal relation between two clause-subgraphs. You already
  have `CAUSAL_SOURCE`/`CONSEQUENCE` at the atom level; **lift them to take
  clause-predicates as operands.** `X because Y` → `Cause(effect=⟦X⟧, cause=⟦Y⟧)`.
  Order matters and is symbolically distinct (see §5).
- **`WHO`/`WHICH`/`THAT`** — relative attachment as **set-restriction**: the
  sub-clause predicate restricts/annotates its antecedent entity (the antecedent
  is the shared operand). `Duncan, who is Macduff's friend` → the `Duncan` entity
  carries the embedded `friend(Duncan, Macduff)` predicate. (This is `SET_RESTRICT`
  lifted to a clause.)
- **`TO` (control/raising)** — nested operand: the inner clause is the *object-set*
  of the outer verb. `persuade Macbeth to want to become king` →
  `persuade(LadyM, Macbeth, want(Macbeth, become(Macbeth, king)))`. Pure recursion.
- **`AND` (coordination)** — set-union of subjects sharing a predicate.
  `A, B, and C are persons` → predicate applied across the union `{A,B,C}`.

### 3.4 Recursive embedding (the operand rule)

A clause-predicate may be an **operand** to a clause-operator — the doc's
state-machine rule ("resolved instantiation = operand for the next operator"),
lifted to clauses. Bounded by the center-embedding limit, so by §2 it converges.
This is the single mechanism that yields arbitrary (bounded-depth) complex
sentences.

---

## 4. Encoding notes (faithful to the HDC / ternary / informational-0 substrate)

- Clause-linking operators are **HDC vectors in the clause lens**, orthogonal to
  word/sentence — composed by dot product like everything else. No new math.
- **Informational-0 pre-instantiation extends:** each connective's possible
  clause-roles are pre-instantiated, giving the same O(1) clause-map construction
  and the same query-folding free-win as the word scale.
- The **state machine lifts**: clause-states replace word-states; resolve each
  clause to its predicate, then the resolved predicate is the operand for the
  next clause-operator. Same left-to-right, same order-of-operations.
- **Determinism is preserved**: every clause-operator is a typed set operation;
  the output is a derivation (a clause-graph), not a score. Ambiguity is handled
  by *weighting/abstaining*, never by a probabilistic commit at the semantic
  layer (the spaCy front-end remains the only non-deterministic component).

---

## 5. Validation shape (light, in the proof-suite idiom)

Mirror the existing `symbolic_proof_suite` guarantees, lifted to clauses:

- **Clause-order distinctness (the argument-swap guarantee, lifted).**
  `X because Y` vs `Y because X` must be **symbolically distinct** while
  **HDC-similar** — the same jewel as `dog cuter than cat` vs `cat cuter than
  dog`, one scale up. This is the regression-guarded headline result for the
  completion.
- **Systematicity over novel clauses (woodles-and-weedles, lifted).** A complex
  sentence with *novel* content (`The zorble, who is Glorp's friend, blibbed the
  florp because the florp glibbed`) must decompose through the **same** clause
  machinery as a known-content one. Pass = the extension is genuinely
  compositional, not pattern-matched.
- **Convergence/abstention.** Genuinely ambiguous attachment returns a weighted
  set (or abstains), never a silent wrong commit — the sparse-wiki score-gap
  behavior at clause scale.

---

## 6. Scope boundary (where GSE stops and Genesis starts)

The completion target is the **complex sentence**, not the paragraph. The
clause-graph is the deepest structure GSE produces. **Cross-sentence narrative —
coreference across sentences, the revenge arc, story-level inference — is
Genesis's job**, fed by the clause-graphs GSE emits. This is the clean seam that
makes the whole Genesis×GSE build coherent:

> GSE parses **language → clause-graph (Innerese)**; Genesis parses
> **clause-graphs → narrative**. Macbeth is the meeting point: GSE must handle
> its complex *sentences*; Genesis already handles its *story*.

The clause-graph is isomorphic to Genesis's nested Innerese (see
`Genesis/docs/gse_innerese_adapter_spec.md` for the per-construction mapping), so
completing GSE this way simultaneously completes the Genesis adapter. One build,
two payoffs.

---

## 7. Build order (suggested, for the GSE repo)

1. **Clause segmenter** (punctuation + connective primitives) → ordered
   clause-spans. Reuses the existing tokenizer/SYN_\* tagging.
2. **Lift `CAUSAL_SOURCE`/`CONSEQUENCE`** to take clause-predicate operands
   (`BECAUSE`/`SO`) — the highest narrative value, and you already have the atoms.
3. **`AND` coordination** (set-union subjects) — cheap, high-frequency.
4. **`WHO/WHICH/THAT` relative** (clause-lifted `SET_RESTRICT`).
5. **`TO` control nesting** (pure recursion) — the deepest, do last.
6. **Proof-suite additions** (§5) as you go.

Each step is a new clause-operator + a dispatch entry — the doc's
"provably-trivial extension" rule, now at clause scale, with the sparse-wiki
contraction guaranteeing the search stays bounded.

---

*Grounded in `sentence_architecture.md` (the single-clause design) and the
verified sparse-wiki convergent-traversal mechanism. The transposition in §2
(grammar = sparse-wiki's contraction operator) is the load-bearing claim; §3's
operators are its application. Companion: `gse_innerese_adapter_spec.md` (the
Genesis-side contract this clause-graph feeds).*
