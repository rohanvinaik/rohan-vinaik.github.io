---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Orthogonal Ternary Projection, Multi-Scale Lens Architecture]
---

# GSE Multi-Scale Orthogonal Vector Architecture

## Core Architecture

Every word is composed from **two orthogonal HDC vector spaces**:

```
word_full = bind(word_vec, sentence_vec)
```

Where:
- `word_vec`: 8192-dim SparseVector in WORD-SCALE space
- `sentence_vec`: 8192-dim SparseVector in SENTENCE-SCALE space
- `bind()`: HDC element-wise multiplication (creates orthogonal result)

Both vectors are **stored/computed from the lexicon** and composed together.

---

## Two Orthogonal HDC Spaces

### WORD-SCALE SPACE (Existing)

8192 dimensions with 62 semantic primitives across 8 banks:

| Bank | Primitives |
|------|------------|
| 0: SUBSTANTIVES | I, YOU, SOMEONE, SOMETHING, PEOPLE, BODY |
| 1: DETERMINERS | THIS, SAME, OTHER, ONE, TWO, SOME, ALL |
| 2: EVALUATORS | GOOD, BAD, BIG, SMALL, VERY, MORE |
| 3: MENTAL | THINK, KNOW, WANT, FEEL, SEE, HEAR |
| 4: ACTION | SAY, DO, HAPPEN, MOVE, BE, HAVE, LIVE, DIE |
| 5: TEMPORAL | WHEN, NOW, BEFORE, AFTER, LONG_TIME, SHORT_TIME |
| 6: SPATIAL | WHERE, HERE, ABOVE, BELOW, FAR, NEAR, INSIDE |
| 7: LOGICAL | NOT, MAYBE, CAN, BECAUSE, IF |

**Encoding**: Hadamard basis vectors, exact orthogonality

### SENTENCE-SCALE SPACE (To Implement)

SEPARATE 8192 dimensions with sentence-scale primitives:

| Bank | Category | Primitives |
|------|----------|------------|
| 0: CORE_STRUCTURE | Syntactic | SYN_SUBJ, SYN_PRED, SYN_OBJ, SYN_COMPL |
| 1: MODIFICATION | Syntactic | SYN_ADJ_MOD, SYN_ADV_MOD, SYN_DET |
| 2: TAM | Grammatical | SYN_TENSE_*, SYN_ASPECT_*, SYN_MOOD_* |
| 3: COMPARISON | Compositional | COMP_THAN, COMP_AS |
| 4: QUANTIFICATION | Compositional | COMP_HOW, COMP_WHAT |
| 5: CONSTRAINT | Compositional | COMP_JUST, COMP_ONLY, COMP_EVEN |
| 6: DISCOURSE | Compositional | COMP_BUT, COMP_SO, COMP_BECAUSE |
| 7: RESERVED | Future | (paragraph-scale integration) |

**Encoding**: Separate Hadamard basis, orthogonal to word-scale

---

## Orthogonality Guarantee

The two spaces are **perfectly orthogonal** because:

1. Different Hadamard matrices (different seeds)
2. Different primitive assignments
3. `bind(word_vec, sentence_vec)` creates result dissimilar to BOTH inputs

```python
# Word space uses HADAMARD_WORD (seed=42)
word_basis = generate_hadamard_basis(dim=8192, seed=42)

# Sentence space uses HADAMARD_SENTENCE (seed=43)
sentence_basis = generate_hadamard_basis(dim=8192, seed=43)

# Result is orthogonal to both source spaces
word_full = bind(word_vec, sentence_vec)
```

---

## Lexicon Encoding

Each lexeme stores **both** vectors:

```python
@dataclass
class LexemeEntry:
    lemma: str
    pos: str

    # Word-scale encoding (semantic primitives)
    word_vector: SparseVector  # 8192-dim, semantic bank activations

    # Sentence-scale encoding (syntactic/compositional)
    sentence_vector: SparseVector  # 8192-dim, syntactic bank activations

    # Compositional operator metadata (for COMP_* words)
    comp_primitive: Optional[str]  # "COMP_THAN", etc.
    comp_arity: int
    comp_operation: str  # "SET_DIFF", "DEGREE_QUERY", etc.
```

### Example Entries

**"dog" (content word)**:
```python
word_vector = encode_primitives(SOMETHING=1, BODY=1, ALIVE=1)
sentence_vector = encode_sentence_prims(SYN_SUBJ=1, SYN_OBJ=1)  # Can be subject or object
```

**"than" (compositional operator)**:
```python
word_vector = zero_vector()  # No word-scale semantics (informational zero)
sentence_vector = encode_sentence_prims(COMP_THAN=1)
comp_primitive = "COMP_THAN"
comp_arity = 2
comp_operation = "SET_DIFF"
```

---

## Composition Pipeline

### Word-Level Encoding

```python
def encode_word_full(lexeme: LexemeEntry) -> SparseVector:
    """Compose word and sentence vectors into full representation."""
    return bind(lexeme.word_vector, lexeme.sentence_vector)
```

### Sentence-Level Composition

```python
def encode_sentence(words: List[LexemeEntry]) -> SparseVector:
    """Compose full sentence from word representations."""

    # 1. Get full vectors for each word
    full_vectors = [encode_word_full(w) for w in words]

    # 2. Apply positional permutation (sequence encoding)
    positioned = [permute(v, position * POSITION_SHIFT) for position, v in enumerate(full_vectors)]

    # 3. Apply operator resolutions (SIGN, HIERARCHY, COMP_*)
    resolved = resolve_operators(positioned)

    # 4. Bundle all vectors into sentence representation
    return bundle(resolved)
```

---

## Compositional Operators as Set-Theoretic Operations

Each COMP_* primitive encodes a set-theoretic operation:

### COMP_THAN (SET_DIFF)

```python
def apply_than(arg1: SparseVector, arg2: SparseVector) -> SparseVector:
    """
    "X is better than Y" → SET_DIFF(X, Y)

    Encodes the DIFFERENCE between compared entities.
    Sign-aware: respects negation from preceding operators.
    """
    # Extract sentence-scale components
    sent1 = get_sentence_scale(arg1)
    sent2 = get_sentence_scale(arg2)

    # Set difference in sentence space
    diff = set_diff(sent1, sent2, sign_aware=True)

    # Preserve word-scale semantics
    word_combined = bundle([get_word_scale(arg1), get_word_scale(arg2)])

    return bind(word_combined, diff)
```

### COMP_HOW (DEGREE_QUERY)

```python
def apply_how(scope: List[SparseVector]) -> Tuple[int, SparseVector]:
    """
    "How fast?" → Extract degree from scope

    Returns hierarchy level and residual vector.
    """
    combined = bundle(scope)

    # Query EVALUATOR bank in word-scale for hierarchy markers
    word_scale = get_word_scale(combined)
    hier_level = extract_hierarchy(word_scale, bank=EVALUATORS)

    return hier_level, combined
```

### COMP_JUST (CARDINALITY_LOWER)

```python
def apply_just(base: SparseVector, quantity: SparseVector) -> SparseVector:
    """
    "just enough" → Cardinality meets lower bound exactly

    Constrains quantity to minimal sufficiency.
    """
    # Mark sentence-scale with lower bound constraint
    constraint_vec = encode_sentence_prims(COMP_JUST=1, BOUNDARY_LOWER=1)

    # Bind constraint to base
    return bind(base, constraint_vec)
```

---

## Existing Systems to Integrate

### From primitives_v2.py (lines 717-724)
```python
SENTENCE_PRIMITIVES = [
    "SYN_SUBJ", "SYN_PRED", "SYN_OBJ", "SYN_COMPL",
    "SYN_ADJ_MOD", "SYN_ADV_MOD", "SYN_DET",
    "SYN_TENSE_PAST", "SYN_ASPECT_PERF", "SYN_MOOD_INTER",
]
```
→ Move to SENTENCE-SCALE space Banks 0-2

### From scales/syntactic_structure.py
- SyntacticBank enum (CORE, MODIFICATION, TAM)
- SyntacticPrimitiveEncoder
→ Adapt to use Hadamard basis in sentence-scale space

### From patterns/networks_v2.py
- SentenceScaleNetwork (learns syntactic co-occurrence)
→ Extend to include COMP_* primitives in Banks 3-6

---

## Database Schema

### Extend `lexemes` table

```sql
-- Add sentence-scale vector storage
ALTER TABLE lexemes ADD COLUMN sentence_vector BLOB;  -- SparseVector serialized

-- Add compositional operator metadata
ALTER TABLE lexemes ADD COLUMN comp_primitive TEXT;
ALTER TABLE lexemes ADD COLUMN comp_arity INTEGER DEFAULT 0;
ALTER TABLE lexemes ADD COLUMN comp_operation TEXT;
ALTER TABLE lexemes ADD COLUMN comp_scope_terminator TEXT;
ALTER TABLE lexemes ADD COLUMN comp_sign_aware BOOLEAN DEFAULT TRUE;
```

### New table: `sentence_primitives`

```sql
CREATE TABLE sentence_primitives (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    bank INTEGER NOT NULL,  -- 0-7 in sentence-scale space
    category TEXT NOT NULL,  -- CORE, MODIFICATION, TAM, COMPARISON, etc.
    description TEXT,
    basis_seed INTEGER  -- Hadamard seed for this primitive
);

INSERT INTO sentence_primitives (name, bank, category, description) VALUES
  -- Bank 0: Core Structure
  ('SYN_SUBJ', 0, 'CORE', 'Subject syntactic role'),
  ('SYN_PRED', 0, 'CORE', 'Predicate syntactic role'),
  ('SYN_OBJ', 0, 'CORE', 'Object syntactic role'),
  ('SYN_COMPL', 0, 'CORE', 'Complement syntactic role'),

  -- Bank 1: Modification
  ('SYN_ADJ_MOD', 1, 'MODIFICATION', 'Adjectival modifier'),
  ('SYN_ADV_MOD', 1, 'MODIFICATION', 'Adverbial modifier'),
  ('SYN_DET', 1, 'MODIFICATION', 'Determiner'),

  -- Bank 2: TAM
  ('SYN_TENSE_PAST', 2, 'TAM', 'Past tense marker'),
  ('SYN_TENSE_PRES', 2, 'TAM', 'Present tense marker'),
  ('SYN_TENSE_FUT', 2, 'TAM', 'Future tense marker'),
  ('SYN_ASPECT_PERF', 2, 'TAM', 'Perfect aspect'),
  ('SYN_ASPECT_PROG', 2, 'TAM', 'Progressive aspect'),
  ('SYN_MOOD_INTER', 2, 'TAM', 'Interrogative mood'),
  ('SYN_MOOD_IMPER', 2, 'TAM', 'Imperative mood'),

  -- Bank 3: Comparison (NEW)
  ('COMP_THAN', 3, 'COMPARISON', 'Set difference comparison'),
  ('COMP_AS', 3, 'COMPARISON', 'Equation comparison'),

  -- Bank 4: Quantification (NEW)
  ('COMP_HOW', 4, 'QUANTIFICATION', 'Degree query'),
  ('COMP_WHAT', 4, 'QUANTIFICATION', 'Type query'),

  -- Bank 5: Constraint (NEW)
  ('COMP_JUST', 5, 'CONSTRAINT', 'Lower cardinality bound'),
  ('COMP_ONLY', 5, 'CONSTRAINT', 'Set restriction'),
  ('COMP_EVEN', 5, 'CONSTRAINT', 'Scalar extreme marker'),

  -- Bank 6: Discourse (NEW)
  ('COMP_BUT', 6, 'DISCOURSE', 'Adversative contrast'),
  ('COMP_SO', 6, 'DISCOURSE', 'Consequence'),
  ('COMP_BECAUSE', 6, 'DISCOURSE', 'Causal source');
```

---

## Files to Modify

### Phase 1: Sentence-Scale HDC Space

| File | Changes |
|------|---------|
| `gse/primitives_v2.py` | Create `SentenceScaleBasis` class with separate Hadamard matrix |
| `gse/vectors_v2.py` | Add `get_word_scale()`, `get_sentence_scale()`, `encode_word_full()` |
| `gse/curation/schema.py` | Add `sentence_primitives` table, extend `lexemes` |

### Phase 2: Sentence Primitive Encoding

| File | Changes |
|------|---------|
| `gse/scales/syntactic_structure.py` | Adapt to use Hadamard basis in sentence space |
| `gse/encoders/sentence_structure_encoder.py` | Convert from numpy D/N to SparseVector HDC |
| `gse/lexicon/word_encoding.py` | Generate `sentence_vector` for each lexeme |

### Phase 3: Compositional Operators

| File | Changes |
|------|---------|
| `gse/lexicon/function_words.py` | Add COMP_* primitive assignments |
| `gse/parsing/operators.py` | Add compositional operator resolution |
| `gse/composition/composer.py` | Implement `apply_than()`, `apply_how()`, `apply_just()` |

### Phase 4: Full Integration

| File | Changes |
|------|---------|
| `gse/pipeline_v2.py` | Use `encode_word_full()` in sentence processing |
| `data/lexicon.db` | Populate `sentence_vector` for all lexemes |
| `tests/test_orthogonality.py` | Verify word/sentence space orthogonality |

---

## Validation Tests

### Test 1: Space Orthogonality

```python
def test_scale_orthogonality():
    """Verify word and sentence spaces are orthogonal."""
    # Sample primitives from each space
    word_prims = [GOOD, BAD, SOMEONE, SOMETHING]
    sent_prims = [SYN_SUBJ, SYN_OBJ, COMP_THAN]

    for wp in word_prims:
        for sp in sent_prims:
            sim = cosine(wp.basis_vector, sp.basis_vector)
            assert abs(sim) < 0.01, f"{wp} and {sp} not orthogonal"
```

### Test 2: Bind Composition

```python
def test_bind_composition():
    """Verify bind creates orthogonal result."""
    word_vec = encode_primitives(GOOD=1, SOMEONE=1)
    sent_vec = encode_sentence_prims(SYN_SUBJ=1, COMP_THAN=1)

    full = bind(word_vec, sent_vec)

    # Result should be dissimilar to both inputs
    assert cosine(full, word_vec) < 0.3
    assert cosine(full, sent_vec) < 0.3
```

### Test 3: Compositional Operator Effect

```python
def test_than_comparison():
    """Verify COMP_THAN produces correct set difference."""
    # "dog is cuter than cat"
    dog = get_lexeme("dog")
    cat = get_lexeme("cat")
    cuter = get_lexeme("cuter")
    than_op = get_lexeme("than")

    # Apply comparison
    result = apply_than(
        bind(dog.word_full, cuter.word_full),  # dog is cuter
        cat.word_full  # than cat
    )

    # Result should encode comparison in sentence-scale
    assert get_sentence_scale(result).has_primitive(COMP_THAN)
```

---

## Success Metrics

1. **Orthogonality**: cos(word_basis, sentence_basis) ≈ 0 for all primitive pairs
2. **Composability**: Every lexeme produces valid word_full via bind()
3. **Separation**: word_similarity("than", "dog") = 0 (only sentence-scale active for "than")
4. **Operation correctness**: SET_DIFF, DEGREE_QUERY produce semantically valid results

## Related Concepts

- [[Geometric Semantic Encoding]] -- 8-bank semantic encoding architecture
- [[Orthogonal Ternary Projection]] -- Hadamard basis vector foundations
- [[Multi-Scale Lens Architecture]] -- Word-scale and sentence-scale vector spaces
