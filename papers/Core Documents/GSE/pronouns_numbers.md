---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, Informational Zero, Multi-Scale Lens Architecture]
---

# GSE Sentence-Scope Encoding Architecture Expansion

## Executive Summary

Expand the GSE lexicon from word-level semantic primitives to a complete sentence-level parsing system. This addresses the **6,888 unencoded words** (pronouns, numbers, function words) whose meaning is primarily grammatical rather than semantic.

**Core Insight**: Words like "I/you/he/she" have cosine similarity ≈ 1.0 at the word level (all are SOMEONE) but differ in grammatical features that matter at sentence level. This is the "informational zero" concept from `sentence_architecture.md`.

| Current State | Target State |
|--------------|--------------|
| 18,622 lexemes | 18,622 lexemes (same) |
| 6,888 with 0 primitives (37%) | <500 with 0 primitives (<3%) |
| Word-level primitives only | Word + grammatical + SYN_* dimensions |
| 72 semantic primitives | 72 semantic + 45 SYN_* + gram features |

---

## Part 1: What the 6,888 Unencoded Words Actually Are

Categories based on analysis of the audit results:

| Category | Est. Count | Encoding Approach |
|----------|------------|-------------------|
| **Pronouns** | ~50 | SOMEONE/SOMETHING + gram features |
| **Numbers** | ~100 | QUANTITY hierarchy |
| **Determiners** | ~30 | Already OPERATOR, add DEFINITENESS |
| **Prepositions** | ~50 | Already OPERATOR, add spatial/temporal |
| **Conjunctions** | ~20 | Already OPERATOR, add clause relations |
| **Proper nouns** | ~3000 | SOMEONE/SOMETHING + named entity type |
| **Technical terms** | ~2000 | Domain-specific primitives |
| **Low-frequency** | ~1500 | Standard encoding (missed earlier) |

---

## Part 2: Grammatical Feature Expansion

### Current State (in `gse/lexicon/word_encoding.py`)
```python
@dataclass
class GrammaticalFeatures:
    tense: Optional[str] = None      # past, present, future
    aspect: Optional[str] = None     # simple, progressive, perfect
    mood: Optional[str] = None       # indicative, subjunctive, imperative
    person: Optional[str] = None     # first, second, third
    number: Optional[str] = None     # singular, plural
    case: Optional[str] = None       # nominative, accusative, genitive
```

### Expansion Required
```python
@dataclass
class GrammaticalFeatures:
    # Existing
    tense: Optional[str] = None
    aspect: Optional[str] = None
    mood: Optional[str] = None
    person: Optional[str] = None
    number: Optional[str] = None
    case: Optional[str] = None

    # New additions
    gender: Optional[str] = None           # masculine, feminine, neuter
    definiteness: Optional[str] = None     # definite, indefinite, demonstrative
    voice: Optional[str] = None            # active, passive, middle
    polarity: Optional[str] = None         # positive, negative
    animacy: Optional[str] = None          # animate, inanimate
    reflexivity: Optional[str] = None      # reflexive, reciprocal, none
    deixis: Optional[str] = None           # proximal, distal, medial
```

---

## Part 3: Pronoun Encoding System

### Design Principle
All pronouns share SOMEONE=1 (or SOMETHING=1 for "it/what"). Differentiation via gram features.

### Complete Pronoun Mapping

| Pronoun | Semantic | Person | Number | Gender | Case |
|---------|----------|--------|--------|--------|------|
| I | SOMEONE=1 | 1 | sing | - | nom |
| me | SOMEONE=1 | 1 | sing | - | acc |
| he | SOMEONE=1 | 3 | sing | masc | nom |
| she | SOMEONE=1 | 3 | sing | fem | nom |
| it | SOMETHING=1 | 3 | sing | neut | - |
| they | SOMEONE=1 | 3 | plur | - | nom |
| who | SOMEONE=1 | - | - | - | nom (interrog) |
| what | SOMETHING=1 | - | - | neut | - (interrog) |

**Key files to modify:**
- `gse/lexicon/word_encoding.py` - Add gender to GrammaticalFeatures
- Create `gse/lexicon/pronouns.py` - Pronoun encoding definitions

---

## Part 4: Numeral Encoding System

### Two Orthogonal Systems (Mutual Transparency Rule)

Numbers are encoded via **iterative modifiers on SING/PLUR primitives**:

**System 1: SING/ZERO (Existence)**
- Encodes presence/absence of a singular entity
- `SING=1` → exists as one
- `ZERO=1` → non-existence (with negative modifier on SING)

**System 2: PLUR/ZERO (Multiplicity)**
- Encodes presence/absence of multiples
- `PLUR=1` → more than one
- `ZERO=1` → no multiples (with negative modifier on PLUR)

### Encoding Strategy

| Number | Encoding |
|--------|----------|
| 0, none | ZERO=1 (absence of both SING and PLUR) |
| 1, one | SING=1 |
| 2, two | SING=1, PLUR=1, HIER_PLUS=1 |
| 3, three | SING=1, PLUR=1, HIER_PLUS=2 |
| 10, ten | SING=1, PLUR=1, HIER_PLUS=4 |
| many | PLUR=1, HIER_PLUS=3 (unspecified count) |
| all, every | PLUR=1, HIER_PLUS=5 (maximal) |

This is intentionally inefficient for large numbers (NLP-focused, not math-focused).
A math-focused system would use base-10 as a primitive.

### Mutual Transparency Rule (New Semantic Rule)
```
SING/ZERO and PLUR/ZERO are mutually transparent lenses:
- If SING=1 and PLUR=0 → exactly one
- If SING=1 and PLUR=1 → at least one, with multiplicity
- If ZERO=1 → neither SING nor PLUR can be 1
```

**Key file to create:** `gse/lexicon/numerals.py`

---

## Part 5: Modifier Hierarchy System

Four core scales, each with 11 positions (-5 to +5):

### INTENSITY Scale
```
-5: not at all     0: [neutral]     +5: absolutely
-3: slightly       +2: very
-1: somewhat       +4: extremely
```

### QUANTITY Scale
```
-5: none           0: [neutral]     +5: all
-3: few            +2: many
-1: some           +4: most
```

### CERTAINTY Scale
```
-5: impossible     0: [neutral]     +5: certainly
-3: unlikely       +2: probably
-1: maybe          +4: definitely
```

### FREQUENCY Scale
```
-5: never          0: [neutral]     +5: always
-3: rarely         +2: often
-1: sometimes      +4: usually
```

**Key file to create:** `gse/lexicon/modifier_hierarchy.py`

---

## Part 6: Expanded SYN_* Primitives

### Current (10 primitives)
```
SYN_SUBJ, SYN_OBJ, SYN_OBJ2, SYN_PRED, SYN_COMPL,
SYN_DET, SYN_ADJ_MOD, SYN_ADV_MOD, SYN_PP_MOD, SYN_CLAUSE_MOD
```

### Expansion to 45+ primitives

**Argument Structure (12)**
```
SYN_SUBJ, SYN_OBJ, SYN_OBJ2, SYN_COMPL, SYN_PRED,
SYN_AGENT, SYN_PATIENT, SYN_EXPERIENCER, SYN_THEME,
SYN_GOAL, SYN_SOURCE, SYN_INSTRUMENT
```

**Modification (10)**
```
SYN_DET, SYN_ADJ_MOD, SYN_ADV_MOD, SYN_PP_MOD, SYN_CLAUSE_MOD,
SYN_DEGREE_MOD, SYN_MANNER_MOD, SYN_TEMP_MOD, SYN_LOC_MOD, SYN_CAUSE_MOD
```

**Clause Types (8)**
```
SYN_MAIN, SYN_SUBORD, SYN_RELATIVE, SYN_COMPLEMENT,
SYN_ADVERBIAL, SYN_CONDITIONAL, SYN_CONCESSIVE, SYN_PURPOSE
```

**Information Structure (8)**
```
SYN_TOPIC, SYN_FOCUS, SYN_GIVEN, SYN_NEW,
SYN_CONTRAST, SYN_EMPHASIS, SYN_BACKGROUND, SYN_FOREGROUND
```

**Discourse Relations (7)**
```
SYN_CONTINUATION, SYN_ELABORATION, SYN_CONTRAST_D,
SYN_CAUSE_D, SYN_RESULT, SYN_TEMPORAL_D, SYN_ADDITIVE
```

---

## Part 7: Database Schema Changes

### New Tables
```sql
-- Grammatical feature values (separate from primitives)
CREATE TABLE gram_feature_values (
    id INTEGER PRIMARY KEY,
    lexeme_id INTEGER NOT NULL,
    feature TEXT NOT NULL,      -- 'person', 'number', 'gender', etc.
    value TEXT NOT NULL,        -- '1', 'sing', 'masc', etc.
    FOREIGN KEY (lexeme_id) REFERENCES lexemes(id),
    UNIQUE(lexeme_id, feature)
);

-- Hierarchy positions for modifier words
CREATE TABLE hierarchy_levels (
    id INTEGER PRIMARY KEY,
    lexeme_id INTEGER NOT NULL,
    scale TEXT NOT NULL,        -- 'INTENSITY', 'QUANTITY', etc.
    direction INTEGER NOT NULL, -- -1 or +1
    level INTEGER NOT NULL,     -- 1-5
    FOREIGN KEY (lexeme_id) REFERENCES lexemes(id)
);

-- SYN_* dimension instantiation per word
CREATE TABLE syn_dimensions (
    id INTEGER PRIMARY KEY,
    lexeme_id INTEGER NOT NULL,
    dimension TEXT NOT NULL,    -- 'SYN_SUBJ', 'SYN_OBJ', etc.
    instantiated INTEGER DEFAULT 0,
    FOREIGN KEY (lexeme_id) REFERENCES lexemes(id)
);
```

---

## Part 8: Implementation Phases

### Phase 1: Schema Migration (1 script)
- Create `scripts/migrate_schema.py`
- Add new tables, columns
- Non-destructive migration

### Phase 2: Pronoun Encoding (~50 words)
- Create `gse/lexicon/pronouns.py`
- Create `scripts/encode_pronouns.py`
- Populate gram_feature_values

### Phase 3: Numeral Encoding (~100 words)
- Create `gse/lexicon/numerals.py`
- Create `scripts/encode_numerals.py`
- Populate hierarchy_levels

### Phase 4: Function Word Enhancement (~100 words)
- Update existing 142 OPERATORs
- Add definiteness to determiners
- Add clause relations to conjunctions

### Phase 5: Modifier Hierarchy (~200 words)
- Create `gse/lexicon/modifier_hierarchy.py`
- Populate hierarchy_levels for degree words

### Phase 6: SYN_* Instantiation (all words)
- Create `scripts/instantiate_syn.py`
- Populate syn_dimensions based on POS

### Phase 7: Proper Noun Encoding (~3000 words)
- SOMEONE (people) or SOMETHING (places/orgs)
- Named entity type as metadata

### Phase 8: Validation
- Re-run Stage 5/6 audit
- Verify rule compliance

---

## Part 9: Files to Create/Modify

| File | Action | Purpose |
|------|--------|---------|
| `gse/lexicon/word_encoding.py` | Modify | Add gender to GrammaticalFeatures |
| `gse/lexicon/pronouns.py` | Create | Pronoun encoding definitions |
| `gse/lexicon/numerals.py` | Create | Numeral encoding definitions |
| `gse/lexicon/modifier_hierarchy.py` | Create | Hierarchy scale definitions |
| `gse/primitives_v2.py` | Modify | Add new SYN_* primitives |
| `scripts/migrate_schema.py` | Create | Database migration |
| `scripts/encode_pronouns.py` | Create | Populate pronoun encodings |
| `scripts/encode_numerals.py` | Create | Populate numeral encodings |
| `scripts/instantiate_syn.py` | Create | Populate SYN_* dimensions |

---

## Summary

This expansion transforms the GSE lexicon from a word-level semantic database into a complete sentence-parsing foundation:

1. **Pronouns**: I/you/he/she → all SOMEONE=1, differentiated by gram features
2. **Numbers**: 0-all mapped to QUANTITY hierarchy scale
3. **Grammatical decomposition**: Tense, aspect, mood, voice, person, number, gender, case
4. **Modifier stacking**: "very extremely" → nested INTENSITY operations
5. **O(1) parsing**: Pre-computed SYN_* masks enable fast role assignment
6. **Self-auditing**: Same Stage 5/6 pipeline works on new encodings

The 6,888 unencoded words become <500 after this expansion.

## Related Concepts

- [[Geometric Semantic Encoding]] -- Lexicon encoding with semantic primitives
- [[Informational Zero]] -- Word-level cosine similarity 1.0 resolved by sentence-scale features
- [[Multi-Scale Lens Architecture]] -- Word-scale vs sentence-scale encoding distinction
