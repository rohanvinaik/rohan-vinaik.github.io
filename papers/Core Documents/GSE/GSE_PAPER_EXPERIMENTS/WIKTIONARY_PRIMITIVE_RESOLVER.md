---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [Geometric Semantic Encoding, sparse-wiki]
---

# Wiktionary-Based Primitive Resolver

## Architecture Design (Inspired by Sparse Wiki)

**Goal**: Build a fast, clean, dictionary-encoded system for resolving GSE primitives from Wiktionary data.

---

## 1. Core Innovation: Definition-Based Primitive Decomposition

Unlike the existing regex-based parser, this system:

1. **Pre-computes** primitive assignments for all 200K+ Wiktionary words
2. **Dictionary-encodes** definition features to save space and speed up queries
3. **Extracts genus** (IS-A) relationships from definitions
4. **Uses semantic relations** (synonyms/antonyms) for spreading activation

### Key Insight

Wiktionary definitions have predictable structure:
```
"dog" → "A domesticated carnivorous mammal..."
         ↓
genus: "mammal" (ALIVE=1, BODY=1)
differentia: "domesticated" (SOMEONE=1, WITH=1)
             "carnivorous" (ALIVE=1, BODY=1)
```

By extracting the **genus** (hypernym), we inherit primitives from more general concepts.

---

## 2. Database Schema (Dictionary-Encoded)

```sql
-- =============================================================================
-- PRIMITIVE RESOLVER DATABASE (wiktionary_primitives.db)
-- =============================================================================

-- Dictionary of primitive feature patterns (stored ONCE)
-- Each pattern maps definition features → primitive assignments
CREATE TABLE feature_dictionary (
    feature_id INTEGER PRIMARY KEY,
    pattern_type TEXT NOT NULL,      -- 'keyword', 'genus', 'pos', 'etymology'
    pattern TEXT NOT NULL,           -- The feature (e.g., "mammal", "to move")
    UNIQUE(pattern_type, pattern)
);

-- Feature → Primitive mappings
CREATE TABLE feature_primitives (
    feature_id INTEGER NOT NULL,
    primitive TEXT NOT NULL,
    value INTEGER NOT NULL,          -- -1, 0, +1
    confidence REAL DEFAULT 0.8,
    PRIMARY KEY (feature_id, primitive),
    FOREIGN KEY (feature_id) REFERENCES feature_dictionary(feature_id)
);

-- Pre-computed word → primitives (fast lookup)
-- This is the main query table
CREATE TABLE word_primitives (
    id INTEGER PRIMARY KEY,
    word TEXT NOT NULL,
    pos TEXT,
    primitive TEXT NOT NULL,
    value INTEGER NOT NULL,
    confidence REAL NOT NULL,
    source TEXT NOT NULL,            -- 'definition', 'genus', 'synonym', 'antonym'
    UNIQUE(word, pos, primitive)
);

CREATE INDEX idx_word_primitives_word ON word_primitives(word);
CREATE INDEX idx_word_primitives_prim ON word_primitives(primitive);

-- Genus (IS-A) relationships extracted from definitions
-- "dog" → genus: "mammal" → genus: "animal" → genus: "organism"
CREATE TABLE genus_hierarchy (
    word TEXT NOT NULL,
    pos TEXT,
    genus TEXT NOT NULL,             -- The hypernym from definition
    depth INTEGER DEFAULT 1,         -- Distance from word (1 = direct genus)
    confidence REAL DEFAULT 0.8,
    PRIMARY KEY (word, pos, genus)
);

CREATE INDEX idx_genus_word ON genus_hierarchy(word);
CREATE INDEX idx_genus_genus ON genus_hierarchy(genus);

-- Semantic relations (synonyms, antonyms)
CREATE TABLE semantic_relations (
    source_word TEXT NOT NULL,
    target_word TEXT NOT NULL,
    relation TEXT NOT NULL,          -- 'synonym', 'antonym', 'hypernym', 'hyponym'
    weight REAL DEFAULT 1.0,
    PRIMARY KEY (source_word, target_word, relation)
);

CREATE INDEX idx_relations_source ON semantic_relations(source_word);
CREATE INDEX idx_relations_target ON semantic_relations(target_word);

-- Precomputed confidence scores per word
CREATE TABLE word_stats (
    word TEXT PRIMARY KEY,
    primitive_count INTEGER,         -- How many primitives assigned
    avg_confidence REAL,
    sources TEXT,                    -- JSON array of sources
    genus_depth INTEGER              -- Max depth of genus chain followed
);
```

---

## 3. Feature Dictionary

### 3.1 Keyword Features (from definition text)

```python
KEYWORD_FEATURES = {
    # Entity types
    "person": {"SOMEONE": 1, "ALIVE": 1},
    "human": {"SOMEONE": 1, "ALIVE": 1},
    "animal": {"ALIVE": 1, "BODY": 1},
    "mammal": {"ALIVE": 1, "BODY": 1},
    "plant": {"ALIVE": 1, "BODY": 1},
    "thing": {"SOMETHING": 1},
    "object": {"SOMETHING": 1, "BODY": 1},
    "place": {"WHERE": 1},
    "location": {"WHERE": 1},
    "time": {"WHEN": 1},
    "period": {"WHEN": 1},

    # Actions
    "move": {"MOVE": 1},
    "motion": {"MOVE": 1},
    "say": {"SAY": 1},
    "speak": {"SAY": 1, "WORDS": 1},
    "think": {"THINK": 1},
    "know": {"KNOW": 1},
    "feel": {"FEEL": 1},
    "emotion": {"FEEL": 1},
    "see": {"SEE": 1},
    "hear": {"HEAR": 1},
    "touch": {"TOUCH": 1},

    # Evaluative
    "good": {"GOOD": 1},
    "bad": {"GOOD": -1},
    "big": {"BIG": 1},
    "large": {"BIG": 1},
    "small": {"BIG": -1},
    "little": {"BIG": -1},
}
```

### 3.2 Genus Features (from IS-A extraction)

When we extract "dog" → genus: "mammal", we inherit mammal's primitives:
- mammal → ALIVE=1, BODY=1, SOMEONE=0, SOMETHING=1

### 3.3 POS-Based Features

```python
POS_FEATURES = {
    "verb": {"DO": 1},
    "noun": {"SOMETHING": 1},
    "adjective": {"BE": 1},
    "adverb": {"BE": 1},
    "pronoun": {"SOMEONE": 1},
}
```

---

## 4. Genus Extraction Algorithm

```python
def extract_genus(definition: str) -> Optional[str]:
    """
    Extract the genus (hypernym) from a definition.

    Wiktionary definitions typically start with:
    - "A <genus> that..." (nouns)
    - "To <genus>..." (verbs)
    - "Having/being <genus>..." (adjectives)

    Examples:
        "A domesticated mammal" → "mammal"
        "To move quickly" → "move"
        "Having a large size" → "large"
    """
    patterns = [
        # Noun patterns
        r'^(?:A|An|The)\s+(?:\w+\s+)*?(\w+)(?:\s+(?:that|which|of|used|from))',
        r'^(?:A|An|The)\s+(\w+)',

        # Verb patterns
        r'^To\s+(\w+)',

        # Adjective patterns
        r'^(?:Having|Being|Of)\s+(?:a\s+)?(\w+)',
        r'^(\w+)(?:\s+in\s+(?:nature|character|quality))',
    ]

    for pattern in patterns:
        match = re.match(pattern, definition, re.IGNORECASE)
        if match:
            return match.group(1).lower()

    return None
```

---

## 5. Build Pipeline

```
┌─────────────────────┐
│  Wiktionary JSON    │  (kaikki.org dump)
│   ~1M entries       │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  1. Extract Genus   │  "dog" → genus: "mammal"
│  Parse definitions  │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  2. Build Genus     │  mammal → animal → organism → entity
│  Hierarchy          │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  3. Feature Lookup  │  Match definition against feature dictionary
│                     │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  4. Inherit from    │  dog inherits from mammal's primitives
│  Genus Chain        │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  5. Semantic        │  Spread through synonyms/antonyms
│  Spreading          │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  wiktionary_        │  Pre-computed, dictionary-encoded
│  primitives.db      │  Fast O(1) lookup
└─────────────────────┘
```

---

## 6. Query Interface

```python
class WiktionaryPrimitiveResolver:
    """
    Fast, clean primitive resolution from pre-computed Wiktionary data.

    Lookup time: O(1) - just a database query
    Coverage: ~200K words with ~40+ primitives each
    """

    def __init__(self, db_path: str = "data/wiktionary_primitives.db"):
        self.conn = sqlite3.connect(db_path)
        self.conn.row_factory = sqlite3.Row

    def get_primitives(self, word: str, pos: str = None) -> Dict[str, int]:
        """
        Get all primitive assignments for a word.

        Returns:
            Dict[primitive, value] where value is -1, 0, or +1
        """
        if pos:
            cursor = self.conn.execute("""
                SELECT primitive, value, confidence
                FROM word_primitives
                WHERE word = ? AND pos = ?
                ORDER BY confidence DESC
            """, (word.lower(), pos))
        else:
            cursor = self.conn.execute("""
                SELECT primitive, value, confidence
                FROM word_primitives
                WHERE word = ?
                ORDER BY confidence DESC
            """, (word.lower(),))

        primitives = {}
        for row in cursor:
            if row['primitive'] not in primitives:
                primitives[row['primitive']] = row['value']

        return primitives

    def get_genus_chain(self, word: str) -> List[str]:
        """Get the IS-A hierarchy for a word."""
        cursor = self.conn.execute("""
            SELECT genus, depth
            FROM genus_hierarchy
            WHERE word = ?
            ORDER BY depth
        """, (word.lower(),))
        return [row['genus'] for row in cursor]

    def spread_through_synonyms(
        self,
        word: str,
        primitives: Dict[str, int],
        depth: int = 1
    ) -> Dict[str, int]:
        """
        Spread primitive assignments through synonym network.

        If "happy" has FEEL=1, GOOD=1 and "joyful" is a synonym,
        we can infer joyful likely has similar primitives.
        """
        cursor = self.conn.execute("""
            SELECT target_word, relation, weight
            FROM semantic_relations
            WHERE source_word = ? AND relation = 'synonym'
        """, (word.lower(),))

        for row in cursor:
            synonym = row['target_word']
            syn_prims = self.get_primitives(synonym)

            # Merge with decay
            for prim, val in syn_prims.items():
                if prim not in primitives:
                    primitives[prim] = val * row['weight'] * 0.5

        return primitives
```

---

## 7. Integration with Audit System

```python
# In daemon/audit_daemon.py

from gse.curation.wiktionary_resolver import WiktionaryPrimitiveResolver

class AuditDaemon:
    def __init__(self):
        # ... existing init ...
        self.wikt_resolver = WiktionaryPrimitiveResolver()

    def process_word(self, word, engine, ...):
        # 1. Get pre-computed Wiktionary primitives (fast!)
        wikt_primitives = self.wikt_resolver.get_primitives(word['lemma'])

        # 2. Merge with other sources
        for prim, val in wikt_primitives.items():
            if prim not in profile.constraints:
                # Add as inferential evidence
                profile.add_constraint(prim, val, source="wiktionary", confidence=0.7)

        # 3. Continue with existing flow...
```

---

## 8. Expected Coverage

| Source | Primitives Covered | Confidence |
|--------|-------------------|------------|
| Genus extraction | SOMEONE, SOMETHING, ALIVE, BODY | 0.85 |
| Definition keywords | MOVE, SAY, THINK, FEEL, SEE, HEAR | 0.80 |
| POS-based | DO, BE, SOMETHING | 0.75 |
| Semantic spreading | All primitives | 0.60 |

**Total coverage**: 50+ primitives per content word (vs. current 23)

---

## 9. Performance Characteristics

| Operation | Time | Notes |
|-----------|------|-------|
| Simple lookup | 0.05ms | Direct word → primitives |
| With genus chain | 0.1ms | Follow IS-A hierarchy |
| With spreading | 1-5ms | Through synonym network |

**Database size**: ~100-200MB (dictionary-encoded)
**Build time**: ~10-15 minutes (one-time)

---

## 10. Comparison to Current System

| Aspect | Current (Regex) | New (Dictionary-Encoded) |
|--------|-----------------|--------------------------|
| Lookup time | ~5ms (regex matching) | ~0.05ms (index lookup) |
| Coverage | ~15 primitives | ~50 primitives |
| Consistency | Variable | Pre-computed, consistent |
| Genus inheritance | No | Yes |
| Semantic spreading | No | Yes |

## Related Concepts

- [[Geometric Semantic Encoding]] -- Primitive decomposition for 200K+ words
- [[sparse-wiki]] -- Sparse Wiki architecture inspiring dictionary-encoded design
