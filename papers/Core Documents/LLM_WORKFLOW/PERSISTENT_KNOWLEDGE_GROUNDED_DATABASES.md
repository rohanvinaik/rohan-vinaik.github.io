# Persistent Knowledge-Grounded Databases

A complete architecture for building, maintaining, and scaling **bi-modal, audited, distributed databases** that ground a canonical knowledge corpus against live empirical observation. Where the companion document (`STRUCTURED_WEB_KNOWLEDGE_EXTRACTION.md`) covers the one-shot extraction pipeline that *fills* a fresh database, this document covers everything that comes after: the long-lived lifecycle of a database that has to stay correct, sourced, internally coherent, and useful across months and years of accumulating data — including ingest from distributed workers, audited corrections, regex pre-extraction, anchor vocabulary maintenance, comp matrices, vibe-grounded user preferences, and live observation overlay.

This document describes the **technique**, not a specific implementation. Domains appear only as illustrative examples; the architecture is invariant across all of them — pocket-watch reference + auction observation, consumer-goods resale + comp pricing, HuggingFace model corpus + vibe search, personal research vault + spreading-activation grounding.

---

> **CARDINAL RULE: Reference describes what exists; observation describes what was seen.** These are different write paths, different update cadences, different authority hierarchies, and different decay characteristics. Reference data, once sourced, is canonical until cited evidence overturns it. Observation data is empirical and stale by definition. Conflating them — letting an empirical observation overwrite canonical reference, or letting a canonical "this exists" statement decay because no live observation confirmed it lately — is the load-bearing failure mode this entire document exists to prevent.

---

## Part I — The Bi-Modal Architecture

### 1. The Problem One Schema Cannot Solve

A naive knowledge database has one table per entity type: `lens`, `model`, `watch_grade`, `legal_statute`. A row in that table represents "what we know about entity X." This collapses two distinct kinds of knowledge:

- **Canonical reference** — what exists in the world, sourced from authoritative documentation. A Waltham Vanguard is a 19-jewel, 16-size, named-grade movement first produced in 1894. This is a fact of the world. It does not change. If our row says otherwise, *our row is wrong*.
- **Empirical observation** — what we saw, when, where, under what conditions. A specific Vanguard sold on eBay for $312 on 2026-04-18 with cracked dial and missing balance staff. This is a fact about an instance and a moment, not about the world.

The naive schema either (a) drops everything observational because "we don't want our reference table to churn," or (b) writes observations directly into the canonical row, where they progressively poison it. Both fail. The right move is to separate them — and to make the separation a hard architectural invariant.

### 2. The Two Modes

```
┌──────────────────────────────────────┐    ┌─────────────────────────────────────┐
│  MODE 1: CANONICAL REFERENCE         │    │  MODE 2: EMPIRICAL OBSERVATION      │
│                                      │    │                                     │
│  • Sourced, citable                  │    │  • Timestamped, multi-snapshot      │
│  • Updated via patch_field()         │    │  • Append-only, append-mostly       │
│  • Audit-logged with reason          │    │  • Direct-insert from workers       │
│  • Bank-scored deterministically     │    │  • Lifecycle states: active/ended   │
│  • Anchor-vocabulary organized       │    │  • Belongs to instance, not type    │
│  • Slow-changing                     │    │  • Fast-changing, decay-prone       │
│  • Round-trips with cited source     │    │  • Round-trips with observation_id  │
│                                      │    │                                     │
│  Tables:                             │    │  Tables:                            │
│    entity                            │    │    owned_instance                   │
│    entity_attribute                  │    │    listing_observation              │
│    bank_score                        │    │    listing_outcome                  │
│    anchor                            │    │    listing_price_history            │
│    anchor_assignment                  │    │    inventory_event                  │
│    typed_relation                    │    │    expected_price_model             │
└──────────────────────────────────────┘    └─────────────────────────────────────┘
                  │                                          │
                  └─────────── JOIN KEY ─────────────────────┘
                          (entity identity tuple)
```

Both modes live in the same SQLite/Postgres database for atomic queries that span them, but they are organized in different table families and have different write paths.

### 3. The Join Key Invariant

The two modes share a **stable entity identity tuple** as the join key. The tuple is the *minimum* unambiguous identifier in the canonical domain:

- **Horology:** `(maker, grade_number, model_number)` — the pocketwatchdatabase.com canonical identity.
- **Photography:** `(brand, model_name)` — LensDB's primary key.
- **Consumer resale:** `(canonical_brand, canonical_model_or_set)` — destash's item identity.
- **HuggingFace models:** `(org, repo_name)` — ModelAtlas's primary key.
- **Personal research:** `(vault_path, canonical_concept_id)` — MentalAtlas's primary key.

Two rules govern the tuple:

1. **Both modes must use the same tuple.** Mode 2 stores observation rows with the join tuple as a column set, even though those observations point at instances rather than types. A listing of a Hamilton 992 is observed as `(hamilton, 992, NULL)` in `listing_observation`; the canonical row in `watch_grade` is keyed the same way. Joining them is one SQL statement, not a fuzzy-match exercise.

2. **A tuple that doesn't match any canonical row is a signal, not a bug.** Observation may discover an entity the reference doesn't know about yet. The right response is to either (a) add it to the canonical table with sourced provenance, or (b) leave it unresolved and re-resolve later when more evidence arrives. Both are tracked. Neither is silent.

### 4. Why the Same Tuple in Both Modes Matters

If observation used a different identity scheme (e.g., the listing's own `item_id`), every query that wanted to combine "what we know about this type of watch" with "what we observed about this instance" would require a fuzzy-match resolution step. That step would inevitably be incomplete and would silently drop matches. The shared-tuple discipline turns the resolution into a deterministic outer join on a primary-key tuple, which is the only kind of join that is fully auditable.

### 5. Domain Examples

| Domain | Mode 1 (reference) | Mode 2 (observation) | Join key |
|---|---|---|---|
| Pocket watches | `watch_grade`, `serial_year_lookup`, `bank_score`, `anchor` | `listing_observation`, `listing_outcome`, `listing_price_history`, `owned_watch` | `(maker, grade_number, model_number)` |
| Lenses | `lens`, `bank_<n>`, `anchor` | `owned_lens` (inventory only) | `(brand, model_name)` |
| Consumer resale | `items/<category>/<id>.json` (canonical record + spec sheet + `vibe_line_analog`) | `listings[]` array within the JSON, `sales_log/<id>.json` for terminal state | `id` (canonical item id) |
| HF models | `models`, `model_positions`, `anchors`, `model_anchors` | `model_metadata` overflow with vibe summaries, quality flags | `(org, repo_name)` |
| Personal research | Obsidian vault on disk (the *source of truth*) | Derived index: `documents`, `signed_positions`, `entity_anchors`, `epa_scores` | `vault_path` |

### 6. When Bi-Modal Is the Wrong Frame

Single-mode is the right answer when:

- **There is no canonical authority.** A personal research vault has no external truth — the vault *is* the truth. The derived index is just a view over it. There is no "we got this from pocketwatchdatabase.com" tier.
- **Observation is not a meaningful concept.** A static spec database (lens catalog, statute corpus) has reference but no empirical-instance layer. Adding a mode-2 table just to have it is overengineering.
- **The two modes never join.** If reference and observation never appear in the same query, they should be in separate databases, not the same one. The bi-modal pattern earns its complexity through atomic cross-mode joins.

For the rest of this document, the default assumption is bi-modal. Mode-1-only systems use the same patterns minus the observation tables — every other discipline carries through.

---

## Part II — The Write Discipline

### 7. The Audit-Log Invariant

> **Invariant:** Every write to canonical reference data passes through a sourced single-field patch and appends an entry to a permanent audit log. There are no exceptions that aren't explicitly named and justified in the codebase.

This invariant is what makes the database *correctable* rather than merely *updateable*. A correctable database is one where, given any field value, you can trace exactly when it was written, by whom, with what justification, against what previous value. An updateable database is one where you can change values but cannot reconstruct their provenance — which means you cannot tell if a "current value" is the latest curation or a regression from an older curation that someone overwrote three months ago.

The audit log is **append-only**, **JSON-per-line**, and lives in-repo at `data/patches.jsonl` (or equivalent). It is *not* in the SQLite database, because the database itself is one of the things being audited — having the audit log in the database it audits is a circular dependency that fails the moment the database is corrupted or migrated.

Schema of a single patch entry:

```json
{
  "ts": "2026-05-16T14:23:11Z",
  "table": "watch_grade",
  "field": "size_class",
  "key": {"maker": "elgin", "grade_number": "263", "model_number": "2"},
  "old_value": "16s",
  "new_value": "0s",
  "reason": "Confirmed via pwdb scrape 2026-04-29; old hand-seed was wrong"
}
```

The `reason` field is the most important column. A patch without a reason is not a patch — it's a regression waiting to happen. The reason must be specific enough that, six months later, a reader can decide whether the patch is still trustworthy:

- ✅ "Confirmed via pwdb scrape 2026-04-29; old hand-seed was wrong"
- ✅ "Direct observation, owned specimen, weighed 9.2g case"
- ✅ "NAWCC Bulletin Vol 367 p.412 lists this as 19j, not 17j as previously seeded"
- ❌ "Update" / "Fix" / "Correct" / "Improve" — these say nothing.

### 8. `patch_field` — The Single Write Primitive

Every canonical-data write — manual correction, reconciler diff application, MCP `patch_field` tool call — funnels through one function:

```python
def patch_field(
    table: str,
    key: dict[str, Any],
    field: str,
    value: Any,
    reason: str,
    *,
    apply: bool = False,
    conn: Connection | None = None,
) -> PatchResult:
    """Patch a single field on a single row, with audit logging.

    Required: table, key (must uniquely identify exactly one row), field,
    new value, reason (must be non-empty).

    Default mode: dry-run. apply=True commits the UPDATE and appends to
    the audit log atomically.
    """
```

Three properties make this primitive work:

1. **Dry-run by default.** Calling `patch_field(...)` without `apply=True` returns a `PatchResult` showing old vs. new and the reason, but does not write. This means human review happens before any change lands. The cost of accidentally calling it is zero.

2. **Single-row, single-field.** The signature refuses to mass-update. If you need to change ten fields, that's ten patches with ten reasons. If you need to change one field on ten rows, that's ten patches with ten reasons. The friction is the point — bulk updates without per-row justification are the failure mode this primitive eliminates.

3. **Reason is required and non-empty.** The function raises `PatchError` if `reason` is missing or whitespace. No "TODO add reason later." No "see commit message." The reason lives with the patch in the audit log forever, because the audit log outlives commit messages and refactors.

The audit log's location is computed from the connection's database path, not hardcoded, so test connections write to test audit logs instead of polluting the canonical one. This matters: if every test run appended to `data/patches.jsonl`, the audit log would be useless within a week.

**Two implementation notes that matter at first contact:**

- **Auto-increment primary keys are optional in `insert_canonical`.** SQLite's `INTEGER PRIMARY KEY` is a ROWID alias and auto-assigns when omitted. The `insert_canonical` companion to `patch_field` (Section 9, used for new canonical rows) must detect this case and skip the "PK columns must be supplied" check for single-column INTEGER PKs. Composite PKs and TEXT PKs remain required. Without this carve-out, your first call against an `anchors` table with `anchor_id INTEGER PRIMARY KEY AUTOINCREMENT` fails with a confusing "missing primary key columns" error.

- **Performance discipline on hot paths.** A naive `patch_field` does three indexed lookups (table_info, count-by-key, fetch-current-value) plus a file append per call. A typical re-extract on a 30K-model corpus with 8 bank positions per model fires ~240K `patch_field` calls. Two cheap optimizations: cache `PRAGMA table_info` per (connection, table) at module level, and let the file append rely on OS buffering (do not `fsync()` per call — the audit log is durable enough at flush-on-close granularity for batch flows). Without these, audit-logged extraction can be 5-10× slower than direct writes. With them, the overhead is in the low single-digit-percent range.

### 9. Distributed Workers → JSONL → Reconciler

The audit-log invariant survives the move to distributed workers via an indirection: **no distributed worker writes to the canonical database**. Workers run on separate machines, scrape or observe their assigned slice of the world, and emit append-only JSONL files. A single reconciler process on the canonical host walks those files and applies each row through `patch_field` (for diffs) or direct INSERT-with-audit-log (for new rows).

```
worker_host_A:                         worker_host_B:
  scraper → data/incoming/host_A/        scraper → data/incoming/host_B/
              foo_2026-05-15.jsonl                 bar_2026-05-15.jsonl

         (rsync to canonical host on a cadence)
                       │
                       ▼
canonical_host:
  reconciler walks data/incoming/<host>/*.jsonl
    for each line:
      hash = sha256(line)[:32]
      if hash in reconciler_processed: skip
      look up canonical row by key
      if missing: INSERT + log op="insert"
      else: for each differing field, patch_field(reason=line.source_url)
      mark hash processed
```

The JSONL line shape is uniform across workers:

```json
{
  "op": "upsert",
  "table": "watch_grade",
  "key": {"maker": "elgin", "grade_number": "263", "model_number": "2"},
  "row": {"jewels": 17, "size_class": "16s", "named_grade": "veritas", ...},
  "source_url": "https://pocketwatchdatabase.com/elgin/263/2/serial/15961200",
  "host": "homebridge",
  "captured_at": "2026-05-15T22:31:04Z"
}
```

**Two variants of the reconciler entry point are needed in practice:**

- **`reconcile_file(path, conn, apply=...)`** — the file-based form shown above. Walks JSONL lines, hashes each, skips processed ones via `reconciler_processed`.
- **`reconcile_items(items: list[dict], conn, apply=..., source_label=...)`** — an in-memory variant for in-process flows. The extraction pipeline (Phase A/B in `ModelAtlas`'s case) builds items and dispatches them directly without a JSONL round-trip; writing-then-reading-back a JSONL just to apply changes is wasteful when the items already exist in memory. The in-memory form **does not** apply line-hash idempotency (no file to hash) — idempotency is the caller's responsibility there. Both variants share a `_reconcile_one(item, ...)` core so the per-item logic is identical.

**JSONL schema evolution: design extractors to be tolerant.** Your worker output schema *will* drift over the project's lifetime — early Phase A might not capture `safetensors_info` or `config`; later it does. The reconciler's downstream consumers (extraction rules, derivation functions) should use `.get(key, default)` rather than `[key]`, and tolerate absent fields as "not yet captured." The alternative — requiring rigid schemas — forces a destructive migration every time the worker adds a field.

### 10. Idempotency via Line-Hash

Reconciliation is **idempotent by line-hash**. The first 32 characters of the SHA-256 of each JSONL line are stored in a `reconciler_processed` table; lines whose hash is already present are skipped. This means:

- **Replay is safe.** Re-running the reconciler against the same files produces no additional patches. This is critical when debugging a reconciler bug — you can re-run as many times as needed without consequence.
- **Partial runs are safe.** If the reconciler crashes after processing 30% of a file, the next run picks up at line 30%+1. Nothing is reapplied, nothing is missed.
- **Worker resends are safe.** If a worker accidentally emits the same row twice (legitimate scenarios: a crash-restart that didn't trim its output buffer; a back-fill that overlaps with live observation), the second emission is a no-op.

The hash is *line-level*, not *content-level*. This means two JSONL lines with the same logical content but different `captured_at` timestamps are different hashes and both get processed. The reconciler is responsible for noticing that the second line produces no field-level diffs, and recording an "unchanged" outcome.

### 11. The Sanctioned-Exception Pattern

The audit-log invariant has a cost: every canonical write goes through dry-run → review → apply. For *observation* data that fires every two hours on a worker, this cost is too high. The observation table is empirical, not canonical, and its rate of arrival makes per-row audit-logged review nonsensical.

The right move is not to weaken the invariant — it's to **document the exception in-band**, with a justification, in the same file that states the invariant.

Example, from a project's `CLAUDE.md`:

> **One sanctioned exception** (added 2026-05-14): `price_history_repoll.py` direct-writes to `listing_price_history` from m1max because the worker fires every 2h and the JSONL round-trip would defeat the cadence. This is observation data (not reference), so it doesn't violate the audit-log invariant. Don't extend the exception without surfacing it explicitly.

This pattern has three properties:

1. **The exception is named and located.** A future reader looking at `listing_price_history` writes that bypass the reconciler can find this paragraph by grepping for the table name.
2. **The exception is justified.** "Worker fires every 2h" + "observation data, not reference" is a concrete explanation.
3. **The exception is bounded.** "Don't extend the exception without surfacing it explicitly" — the next exception must also be documented. The invariant is not "no direct writes ever"; it is "every direct write is named in CLAUDE.md."

The alternative — silent exceptions that accrete over time — is how invariants die. Within a year you have nine "small" exceptions, none of them documented, and no longer any meaningful audit-log discipline.

### 12. Per-Host JSONL Output Isolation

Multiple worker hosts emit JSONL to disjoint subdirectories: `data/incoming/host_A/`, `data/incoming/host_B/`, `data/incoming/host_C/`. This isolation is not just organizational — it's load-bearing for reconciler correctness:

- **Per-host rsync.** The morning sync script does `rsync host_A:incoming/ data/incoming/host_A/` and `rsync host_B:incoming/ data/incoming/host_B/` independently. A failure on one host's rsync doesn't poison the other host's data.
- **Per-host backlog tracking.** The reconciler can report "host_A has 23 unprocessed files, host_B has 0" and the user can act on the imbalance. A flat directory hides this.
- **Per-host conflict isolation.** If host_A is misconfigured and starts emitting malformed JSON, the reconciler can skip its directory entirely while continuing to process host_B. With a flat directory, one bad worker poisons everything.

The exact host name used in the subdirectory should be the worker's `socket.gethostname()` so there's a single canonical mapping. APFS case-insensitivity sometimes hides hostname-casing mismatches (one host produces `MacPro`, the sync script expects `macpro`) — these surface as silent zero-row syncs on case-sensitive filesystems. Test the path manually on the sync host before declaring the pipeline working.

---

## Part III — The Anchor Vocabulary

### 13. Anchors Are Named Regions, Not Tags

The mistake to avoid: treating anchors as **tags** — free-form labels that any contributor can add when they think they're relevant. This decays within months into a mess of synonyms (`railroad_grade`, `RR_grade`, `railroad-grade`, `rr-grade`), near-synonyms (`military_issue` vs `wartime_issue` vs `wwii_era`), and one-offs (`looks_like_the_one_my_grandfather_had`). Once the vocabulary is corrupted, every downstream similarity calculation gets noisier and there is no clean way to recover without manual reanchoring of every entity.

The right model: anchors are **named regions in a finite ontology**. Each anchor has:

1. **A unique canonical label** (snake_case, lowercase, no whitespace).
2. **A primary bank assignment** — which of the orthogonal banks this anchor primarily relates to. This is required at insert time, not optional. An anchor with no primary bank is not allowed.
3. **A bank-coordinate vector** specifying the ternary expected score on each bank when the anchor is active. This is the anchor's "address" in bank-space.
4. **A short prose description** that disambiguates it from semantically-adjacent anchors.

Schema:

```sql
CREATE TABLE anchor (
    anchor_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    label          TEXT UNIQUE NOT NULL,        -- 'railroad_grade_chronometer', not 'rr_grade'
    primary_bank   TEXT NOT NULL,                -- 'movement_quality' / 'historical_era' / etc.
    description    TEXT NOT NULL,                -- prose disambiguation
    coords_json    TEXT NOT NULL                 -- {"movement_quality": 1, "collector_signal": 1, ...}
);

CREATE TABLE entity_anchor (
    entity_id      TEXT NOT NULL,
    anchor_id      INTEGER NOT NULL,
    weight         REAL DEFAULT 1.0,
    confidence     REAL DEFAULT 1.0,
    source         TEXT NOT NULL,                -- 'bootstrap' / 'deterministic' / 'pattern' / 'vibe' / 'expansion'
    PRIMARY KEY (entity_id, anchor_id)
);
```

### 14. Bootstrap vs. Auto-Expand

Anchor vocabulary grows through two channels, in this order:

**Bootstrap (manual, sourced)** — the initial vocabulary is curated by hand. Twenty to one hundred anchors covering the high-frequency concepts the domain expert already knows the system needs. Each one has a primary bank, a description, and bank coordinates. This phase produces what the GSE literature calls the *seed ontology* — the part of the vocabulary that comes from human domain knowledge, not from the data.

```python
BOOTSTRAP_ANCHORS = [
    {
        "label": "railroad_grade_chronometer",
        "primary_bank": "movement_quality",
        "description": "Multi-position-adjusted 19+ jewel grade designed for RR service",
        "coords": {"movement_quality": 1, "collector_signal": 1, "market_tier": 1,
                   "research_value": 1, "mechanical_complexity": 0, ...},
    },
    {
        "label": "low_jewel_service_movement",
        "primary_bank": "movement_quality",
        "description": "7-11 jewel commodity movement, not chronometer-grade",
        "coords": {"movement_quality": -1, "collector_signal": -1, "market_tier": -1,
                   "research_value": -1, ...},
    },
    # ... 50-100 more
]
```

**Auto-expand (algorithmic, data-driven)** — as the corpus accumulates entities the seed vocabulary cannot describe, an expansion routine walks the data and proposes new anchors. The proposal can be:

- A frequent named-grade not yet in the vocabulary (e.g., a named grade appearing on 50+ canonical records but with no matching anchor).
- A characteristic combination of bank scores that appears repeatedly but doesn't match any seed anchor's coordinate vector.
- A typed-relation cluster (e.g., a set of entities that all share `predecessor_of` edges with a known anchored entity).

Proposed anchors are **not** auto-applied — they are written to a staging table with `status = 'proposed'` for human review. The human can accept (with a primary-bank assignment and description), reject, or merge with an existing anchor (signaling a synonym to add to the matcher).

The cardinal rule of auto-expand: **it can only propose, never apply**. Anchors are too load-bearing to add without explicit acceptance.

**`ensure_anchor` is a third write primitive worth naming explicitly.** `patch_field` is UPDATE-only; `insert_canonical` errors on duplicate keys. Anchor-vocabulary writes need a get-or-create shape that:

1. If the label exists, return its existing `anchor_id` with no audit-log entry (the row already exists; no change to record).
2. If new, call `insert_canonical` with a sourced reason and an audit-log entry.
3. If the label exists with a *different* primary bank, log a warning and keep the original bank assignment — never silently reassign.

```python
def ensure_anchor(
    conn, label: str, bank: str, *,
    source: str, reason: str, category: str = "",
) -> int:
    """Get-or-insert an anchor. Audit-log on creation only."""
    row = conn.execute(
        "SELECT anchor_id, primary_bank FROM anchor WHERE label = ?", (label,)
    ).fetchone()
    if row is not None:
        if row["primary_bank"] != bank:
            logger.warning(
                "Anchor %r already in bank %r; ignoring reassignment to %r",
                label, row["primary_bank"], bank,
            )
        return row["anchor_id"]
    insert_canonical(
        "anchor",
        {"label": label, "primary_bank": bank, "category": category, "source": source},
        reason=reason, apply=True, conn=conn,
    )
    return conn.execute(
        "SELECT anchor_id FROM anchor WHERE label = ?", (label,)
    ).fetchone()["anchor_id"]
```

Without `ensure_anchor`, every caller that needs to "use anchor X, creating if absent" re-implements the same dance and gets the bank-mismatch case subtly wrong. Promote it to the canonical primitives list.

### 15. Primary-Bank Assignment Forces Discipline

The requirement that every anchor have a primary bank — and that primary bank be one of the existing orthogonal banks — forces a discipline at vocabulary-add time:

> *"Which existing bank is this concept closest to? Force orthogonality before inventing a new bank."*

When a contributor (human or LLM-assisted expansion) wants to add an anchor like `interesting_mechanism`, they have to pick a primary bank. None of the existing banks fits. The discipline says: this anchor is *not* well-defined yet. Either it decomposes into multiple existing-bank-anchored concepts (`chain_and_fusee` → mechanical_complexity, `tourbillon` → mechanical_complexity, `verge_escapement` → historical_era), or it's a vague catch-all that should not enter the vocabulary at all.

This single design choice — forcing a primary-bank pick at insert time — has prevented more vocabulary rot in practice than any other discipline.

### 16. When to Add a Bank vs. Add an Anchor

The number of banks is small (5-20, typically 10) and grows slowly. The number of anchors is large (200-2000) and grows continuously. The boundary:

- **Add an anchor** when you've found a *named region* in the existing bank-space — a specific combination of bank coordinates that means something coherent in the domain (`railroad_grade_chronometer`, `pre_1900_swiss_chronometer`, `art_deco_styling`, `medieval_legal_doctrine`).

- **Add a bank** when you've found a *new orthogonal dimension* not captured by any existing bank — a property that varies independently of all existing properties and needs to be encoded across many anchors. This is rare and should be justified in the architecture doc, not just in code.

Adding a bank is a schema migration: the bank-score table needs a new column, every existing anchor's `coords_json` needs to declare its position on the new bank (usually 0 — "this dimension is orthogonal to this anchor"), and the bank-derivation logic gets a new pure function. Doing it correctly takes 30 minutes. Skipping the discipline and shoving the new dimension into an existing bank's coordinate vector takes 30 seconds and corrupts every downstream similarity calculation.

---

## Part IV — Deterministic Ternary Banks

### 17. Signed Ternary: `{-1, 0, +1}` Across N Banks

Each canonical entity has a score on each of N orthogonal banks. Each score is a signed ternary value:

- **`+1`** — this dimension is a strength / above the zero state in the relevant direction.
- **`0`** — this dimension is *informationally zero*: the zero state (which is the modal/typical position in the corpus, not the arithmetic mean). The dimension is uninformative for this entity.
- **`-1`** — this dimension is a weakness / below the zero state in the relevant direction.

Intensity is encoded via *anchor stacking*, not via widening the value range. A railroad-grade chronometer is `+1` on movement_quality and *also* anchored to `railroad_grade_chronometer`, which has its own ternary signature. Two anchors stacking on the same direction is the encoding for "very strongly +1." This keeps the bank values closed under set operations (intersection, union, symmetric difference) — a property that breaks the moment you allow continuous bank values.

### 18. Informational Zero vs. NULL

These are not the same and the distinction is load-bearing:

| Encoding | Meaning |
|---|---|
| **`0`** | "This dimension is orthogonal to this entity's character." A confident statement. Contributes to neither numerator nor denominator in cosine-similarity calculations. |
| **`NULL`** | "Undecidable." Either the source data didn't address this dimension, or we haven't gotten to it yet, or it's a case the derivation rule explicitly refused to score. Excluded from cosine sums but tracked as a coverage gap. |

Two entities can have the same bank scores `{movement_quality: 1, collector_signal: 1, ...}` but very different similarity to a query depending on whether their unrated dimensions are `0` (asserted-orthogonal) or `NULL` (unknown). The cosine-similarity machinery has to treat them differently — informational zero contributes to the denominator's normalization; NULL is excluded entirely.

If your bank rows have no NULLs and you've never explicitly distinguished them from zero, you have an undiagnosed coverage problem and you don't know it. Audit it: count NULLs per bank column.

### 19. Derivation Rules Are Pure Functions

Bank scores are *not* set by hand. They are *derived* from the canonical attributes on the entity row by pure functions, one per bank:

```python
def derive_movement_quality(grade: dict[str, Any]) -> Optional[int]:
    """Movement quality: jewel count + adjustment + named-grade signal.

    -1: 7-11 jewels (service tier)
     0: 13-17 jewels (standard)
    +1: 19-23 jewels (adjusted / chronometer tier)
    """
    jw = grade.get("jewels")
    if jw is None:
        return None  # NULL — undecidable
    if jw <= 11:
        return -1
    if jw >= 19:
        return 1
    return 0
```

Three properties:

1. **Pure.** Same input → same output, no side effects. Re-runnable.
2. **Returns `None` when undecidable.** Don't fabricate a default. `None` is the right answer when the canonical row lacks the input the rule needs.
3. **Traceable to canonical columns.** Every input is a named field on the entity row, which means every derived score has a provenance trail back to canonical reference data — which means back to the audit log entry that wrote that canonical value.

The corollary: **bank scores are not in the audit log directly**. They are *derived from* fields that are in the audit log. Re-deriving them after a canonical-data patch produces a deterministic new score, and the audit trail for the patch *is* the audit trail for the score change.

### 20. Re-deriving on a Cadence

Because derivation is pure, you can re-derive everything any time:

```bash
pwdb-bank-derive                # re-derive all bank scores from canonical
pwdb-bank-derive --dry-run      # show what would change
pwdb-bank-derive --explain elgin/214   # full audit per bank for one entity
```

The re-derivation should be cheap (it's a walk over the canonical table, applying N pure functions per row). It should run automatically after large canonical updates (post-reconciler, post-import). It should also run as a periodic sanity check — if you've manually patched a field via `patch_field` but forgotten to re-derive, the bank score is stale.

The `--explain` mode is critical for debugging: when a user asks "why does this watch score `-1` on collector_signal," `--explain` walks the derivation, shows each rule's inputs and output, and surfaces the actual reason. Without `--explain`, bank scores are mysterious; with it, they are interrogable.

### 21. Recalibrating the Zero State

The zero state for each bank is the *modal* position in the corpus, not the arithmetic mean. As the corpus grows, the mode moves — the first 100 entities in a new database don't have the same distribution as the eventual 10,000. The zero state must be recalibrated periodically.

```python
def recalibrate_zero_state(db, bank_column, top_pct=75, bottom_pct=25):
    """Find the percentile thresholds for ternary banding."""
    values = db.fetchall(f"SELECT {bank_column} FROM bank_score WHERE {bank_column} IS NOT NULL")
    values = sorted(v[0] for v in values)
    if len(values) < 30:
        return None  # not enough data; fall back to derivation-rule defaults
    high = values[int(len(values) * top_pct / 100)]
    low = values[int(len(values) * bottom_pct / 100)]
    return {"high_threshold": high, "low_threshold": low, "sample_n": len(values)}
```

Recalibration is itself an audit-logged event (`event_type = 'threshold_calibration'` in the shadow ledger or its analog). When thresholds change, bank scores are re-derived. Two entities that previously straddled the threshold may flip ternary class. This is correct behavior — the new threshold reflects the new corpus mode, which is itself ground-truth.

### 22. The Orthogonality Contract

Banks are *orthogonal* by design: each captures a dimension that varies independently of all others. The contract is enforced at three places:

1. **At bank-add time** (architectural). Adding a new bank requires justifying that no existing bank already captures this dimension. This is a document-update step, not just a code change.
2. **At anchor-add time.** New anchors must declare their primary bank. If multiple existing anchors all want to claim "this thing is its own bank because none fits," that's the signal — add the bank, recalibrate the existing anchors, don't smear it across coordinates that don't mean what they used to.
3. **At derivation-rule time.** Each `derive_<bank>(...)` function should only consume *that bank's* input attributes. If two derivation rules pull from the same column, you may have a hidden dependency that means the banks are not as orthogonal as the schema claims.

Orthogonality is the property that makes the algebra work. It is also the property that the system has no automatic way to verify — vigilance at every add-event is the only enforcement.

---

## Part V — Pre-LLM Feature Extraction

### 23. Regex Pattern Banks: The Cheapest Tier

Before any LLM extracts anything from unstructured text, a regex layer pulls every field that *can* be pulled deterministically. This is the cheapest, fastest, most reliable extraction tier — and it should run first, on every input.

```python
BRAND_PATTERNS = [
    ("elgin",         r"\belgin\b"),
    ("waltham",       r"\bwaltham\b"),
    ("hamilton",      r"\bhamilton\b"),
    # ... 20-40 more
]

JEWELS_PATTERNS = [
    (23, r"\b23\s*j(ewel)?s?\b"),
    (21, r"\b21\s*j(ewel)?s?\b"),
    # ... 7-15 more
]

NAMED_GRADE_PATTERNS = [
    ("veritas",         r"\bveritas\b"),
    ("riverside",       r"\briverside\b"),
    ("bunn_special",    r"\bbunn\s*special\b"),
    ("bunn",            r"\bbunn\b(?!\s*special)"),    # negative-lookahead disambiguates
    # ... 20-40 more
]
```

The output of the regex layer is a structured dict mapping directly onto the canonical schema's columns:

```python
def extract_features(title: str, description: str = "") -> dict:
    text = f"{title or ''}  {description or ''}".lower()
    return {
        "brand": _first_match(text, BRAND_PATTERNS),
        "named_grade": _first_match(text, NAMED_GRADE_PATTERNS),
        "jewels": _first_match(text, JEWELS_PATTERNS),
        "size_class": _first_match(text, SIZE_PATTERNS),
        "grade_number": _grade_number_match(text),
        "serial_number": _extract_serial(text, title),
        "has_railroad_signal": _has_railroad_keyword(text),
        "lot_size": _extract_lot_size(title),
        # ...
    }
```

### 24. The Conservative-Default Rule

When the regex doesn't match unambiguously, **return `None`**. Never guess. The downstream expected-price model and bank-derivation rules already handle `NULL` correctly (Section 18); a wrong-but-confident extraction silently corrupts the canonical row.

```python
def _is_plausible_serial(s: str) -> bool:
    """Reject obvious non-serials (years, calibers, sizes)."""
    if not s.isdigit():
        return False
    n = int(s)
    if 1700 <= n <= 2100:
        return False  # almost certainly a year
    if len(s) < 5 or len(s) > 9:
        return False
    return 10_000 <= n <= 999_999_999
```

The year-guard is the canonical example of this discipline. A 4-digit number in a watch listing is overwhelmingly more likely to be a production year than a serial number. Without the guard, half of all extracted serial numbers would be `1890`, `1905`, `1912`. The cost of the guard is missing a few legitimate 4-digit serials from very early movements; the cost of *not* having it is corrupting the serial_number column on the majority of observations. The conservative direction is unambiguous.

Other plausibility gates:

- **Caliber-guard:** watch caliber numbers are typically 3-4 digits (ETA 2894, Cal. 982). A serial pattern must be 5+ digits to bypass this confusion zone.
- **Lot-size cap:** "lot of 99" is plausible; "lot of 200000" is the listing's price-per-pound expressed weirdly. Cap lot_size at 99.
- **Description-vs-title context:** descriptions contain spurious numbers (class numbers, pwdb field pastes, dimensions) that false-positive against bulk-quantity patterns. Run lot-size extraction *on the title only*, where the numbers mean what they say.

### 25. Structured-Block Detection

When sellers paste content verbatim from a canonical source (the seller copy-pastes a pocketwatchdatabase.com record into their listing description), the listing text contains a *structured block* with the canonical field labels. A second pattern set captures these blocks:

```python
PWDB_BLOCK_FIELD = re.compile(
    r"\b(movement serial number|serial number|grade|variation|model|generation|class|estimated production year|jewels|size)"
    r"\s*:\s*([A-Za-z0-9\-_./ ]{1,40})",
    re.IGNORECASE,
)

def extract_pwdb_block(text: str) -> dict:
    """Extract structured fields from a pwdb-style paste."""
    out = {}
    for m in PWDB_BLOCK_FIELD.finditer(text):
        label = m.group(1).lower().strip()
        value = m.group(2).strip()
        if label in ("movement serial number", "serial number"):
            if _is_plausible_serial(value):
                out["serial_number"] = value
        elif label == "grade":
            if value.isdigit():
                out["grade_number"] = value
            else:
                out["named_grade_text"] = value.lower().replace(" ", "_")
        # ... more labels
    return out
```

When a structured-block extraction succeeds, its values **take precedence** over the free-form regex extractions on the same listing — the block is the canonical source's own labeling, not someone's prose summary of it. Precedence is explicit in the merging code:

```python
pwdb_fields = extract_pwdb_block(description) if description else {}
if pwdb_fields.get("serial_number"):
    serial = pwdb_fields["serial_number"]           # block wins
if pwdb_fields.get("grade_number") and not grade_number:
    grade_number = pwdb_fields["grade_number"]      # block fills gap
if pwdb_fields.get("jewels") and not jewels:
    jewels = pwdb_fields["jewels"]                  # block fills gap
```

This is a small piece of code with an outsized effect: it captures the highest-quality observation extractions in the entire pipeline because the seller did the parsing work and we are just lifting their structured output.

### 26. Multi-Source Field Precedence

The general pattern across pre-LLM extractors: when multiple sources offer a value for the same field, **deterministic structured sources win over free-form regex**, and **regex wins over LLM extraction**. The precedence:

1. **Direct user input** (e.g., manual `patch_field` with `reason="direct observation"`)
2. **Structured-block extractors** (canonical-source pastes — pwdb block, JSON-LD, microdata)
3. **High-precision labeled regex** (e.g., "Serial Number: 1234567" with explicit label)
4. **Low-precision pattern regex** (e.g., 7-digit number in title)
5. **LLM extraction** from prose
6. **Inference from other fields** (e.g., year from serial table lookup, given maker + serial)

The bank-score system has a parallel hierarchy (Section 9 of the extraction doc — `SOURCE_AUTHORITY`). The same logic applies here: lower-tier sources never overwrite higher-tier values; they only fill gaps.

### 27. Why Pre-LLM Matters

The cost-benefit of regex vs. LLM is overwhelming:

| Tier | Cost per record | Throughput | Reliability | Coverage |
|---|---|---|---|---|
| Regex | <1ms | 100k/s | Deterministic; same input → same output | 60-80% of high-frequency fields |
| Structured-block | <5ms | 50k/s | Deterministic; high precision on matched blocks | 5-15% of records, very high quality |
| LLM extraction | 5-30s | <1/s | Stochastic; needs verification | The remaining 10-30%, complex/qualitative fields |

If you let the LLM run on every record before regex, you pay 5-30s per record to get an extraction that regex would have produced in <1ms with higher reliability. Worse, the LLM hallucinates — it confidently extracts a "serial number" of 1890 from a watch listing because the digits look right and the model doesn't know about the year-guard heuristic.

The pre-LLM tier should be exhaustive within its scope: every regex pattern the domain has ever validated should run, even when 90% of them miss. The cost is negligible and the upside is that the LLM only sees the residual unstructured prose that nothing else could extract.

---

## Part VI — Comp Matrices and Valuation Grounding

### 28. The Thin-Comps Problem

For domains where the database needs to assign value (resale price, market tier, scarcity rating) to entities, the naive approach is to look up empirical observations of comparable items and aggregate them — a "comps lookup." This works when there are many recent comparable sales (consumer electronics, mass-produced watches). It fails catastrophically when comps are thin:

- **Long-tail entities** — an obscure micro-brand watch may have zero sold-comps in the last six months. The lookup returns empty.
- **Contaminated comps** — searching "Hamilton 992" returns 50 listings, but 40 of them are *parts of* a Hamilton 992 (dial, case, hairspring, mainwheel), not complete movements. The price distribution is junk because the pool is junk.
- **Cross-platform contamination** — a Hamilton 992 listed on eBay and a Hamilton 992 listed on a specialty auction house don't price the same way. Aggregating them is averaging apples and oranges.
- **MSRP collisions** — searching "Pioneer DJ CDJ-3000" returns listings, but many of them are aspirational at MSRP-floor rather than at actual sold price. The pool is biased upward by sellers who haven't sold yet.

When comps are thin or contaminated, the pricing engine needs a different grounding mechanism: a **comp matrix** of analog peers, authored at scaffold time, anchored in domain expert knowledge rather than in transient market noise.

### 29. The Vibe-Line Matrix: Analog Peers as Pricing Anchor

The pattern: at the moment a new entity enters the canonical database, the contributor (or an LLM-assisted scaffolding step) authors a **vibe-line analog** — a structured object naming the *primary* and *secondary* analog peers of this entity in the broader market, along with the realistic price band each peer trades at.

```json
{
  "vibe_line_analog": {
    "primary": {
      "tier": "mid_tier_audiophile_dj_controller",
      "examples": ["pioneer-ddj-flx4", "denon-dj-prime-go", "rane-one"],
      "comp_anchor_usd_band": [200, 400],
      "tier_rationale": "DJ controllers with 2 channels, performance pads, no platters"
    },
    "secondary": {
      "tier": "entry_tier_dj_controller",
      "examples": ["numark-mixtrack-platinum", "hercules-djcontrol-inpulse-500"],
      "comp_anchor_usd_band": [80, 180]
    },
    "quality_tier_ratio": 0.7,
    "brand_recognition_ratio": 0.6
  }
}
```

Three weights blend these analogs into a final price band:

- **`primary.comp_anchor_usd_band`** weighted 0.7 (default)
- **`secondary.comp_anchor_usd_band`** weighted 0.3 (default)
- Optional top-level `quality_tier_ratio` and `brand_recognition_ratio` override the defaults when the item sits between tiers (e.g., a mid-tier item from a low-recognition brand has `brand_recognition_ratio: 0.4`, pulling its anchor toward secondary).

The output is a price band, not a point estimate. The band's width *is* the uncertainty — narrow bands signal confident pricing, wide bands signal "this is in the matrix but its peer set is heterogeneous."

### 30. The Three Integration Modes

The matrix doesn't replace comps — it grounds them. There are three modes for combining matrix output with empirical comp data:

| Mode | When | Behavior |
|---|---|---|
| **`pure_matrix_no_comps`** | Zero usable sold-comps after pollution defense | Use matrix output directly. Confidence: low-to-medium. |
| **`matrix_blended_with_weak_comps`** | <5 sold-comps, or sold-comps with high variance | Weighted blend of matrix and comp aggregate, weights tuned by comp count |
| **`matrix_corroboration_check`** | ≥5 sold-comps with reasonable variance | Use comps directly; matrix used as sanity check. If comp aggregate is >30% outside matrix band, flag for human review. |

The third mode is the most important for ongoing trust: even when comps look fine, the matrix corroborates them. A divergence between matrix and comps is a signal — either the matrix is stale (analog peers have repriced) or the comp pool is contaminated (parts/accessories sneaking in, MSRP floor bias). Either case wants human review, not silent acceptance.

### 31. Comp-Pollution Defense Sieves

Before comps reach the integration step, they pass through pollution sieves — regex-based filters that remove obvious non-comparables:

```python
PART_MARKERS = [
    r"\b(dial|hands|crown|stem|mainspring|hairspring|balance|escapement)\b",
    r"\b(case only|movement only|parts?\s*or\s*repair)\b",
    r"\b(broken|incomplete|missing|for parts)\b",
]

ACCESSORY_MARKERS = [
    r"\b(strap|band|buckle|crystal|holder|stand|display)\b\s*only",
    r"\bbox\s*only\b",
    r"\bmanual\s*only\b",
]

# Floor table: minimum reasonable sold price for known-good condition
CONSUMER_ELECTRONICS_MSRP_FLOORS = {
    "pioneer-cdj-3000": 1200,        # below this is parts/broken
    "denon-prime-4": 800,
    # ...
}
```

A comp is filtered out if any sieve matches its title/description, or if the price is below the MSRP floor for its known canonical entity. The remaining pool is the *clean comp set*; the matrix integration mode is selected based on the clean comp set's size and variance.

### 32. Authoring the Matrix at Scaffold Time

The matrix is authored **at the moment a new entity enters the database**, not lazily when pricing is first needed. This timing matters:

- **The contributor is in domain-think.** Right after scaffolding a new entity, the contributor (often LLM-assisted but human-final-checked) is mentally loaded with the entity's context — its competitive landscape, its typical buyer, its quality tier. This is the cheapest time to also author the analog peers.
- **Lazy authoring guarantees gaps.** If matrices are authored "when pricing is needed," some entities are never priced and therefore never matrixed, which means their later first-pricing attempt fails with empty comps + no matrix. The pipeline regression is irreversible without re-scaffolding.
- **Scaffold-time authoring is auditable.** The matrix lives on the entity's canonical record. Changes to it are `patch_field` audited like any other reference data.

The discipline: the entity-add workflow (whatever form it takes — a script, a CLI flow, a manual form) does not let the record finalize without a vibe-line matrix populated. Empty matrices are not allowed.

### 33. When the Matrix Doesn't Apply

Some domains are pure-comp domains: the entities are commodities, comps are abundant, MSRP is meaningful, and the analog-peer concept doesn't add information. A current-generation iPhone has 10,000 sold-comps a month and no need for analog peer pricing. The matrix architecture should not be force-fit there.

The matrix earns its complexity when entities are **at least one of**:

- Low-volume / long-tail
- Susceptible to pollution (parts/accessories in the same search query)
- Cross-platform-divergent (eBay vs. specialty auction prices differ)
- Aspirational-listed (sellers don't sell, just relist at MSRP)
- New (no sold-comp history yet)

If none of these apply, the comps-only path is fine and the matrix is overhead.

---

## Part VII — Vibe-Grounding via Preference Profile

### 34. Why Preferences Resist Boolean Filters

For systems that recommend items to a user (a watch finder, a lens kit composer, a model selector, a research-document surfacer), the naive interface is a Boolean filter form: maker = elgin, jewels ≥ 17, price ≤ $500, format = open-face. This fails on real human preferences for three reasons:

1. **Preferences are weighted, not binary.** "I'd prefer Elgin but a Waltham would be fine if it's clean enough" is not expressible. The Boolean filter forces either "Elgin only" (too narrow) or "any" (too broad).
2. **Preferences are context-conditional.** "I want a 21-jewel railroad grade *unless* the dial is exceptional, in which case 17 jewels is acceptable." Multi-clause conditional preferences explode the form's complexity past usability.
3. **Preferences are stylistic.** "Clean porcelain dial, restrained gilt printing, sub-seconds at 6" — this is an aesthetic spec. There is no column in the schema for "restrained gilt printing." It lives in the user's vocabulary, not the database's.

The solution is **vibe-grounding**: the user articulates their preferences in their own terms, in prose, in a single artifact, and the recommender code is kept *literally in sync with that artifact*. The artifact is canonical; the code is derived.

### 35. The `personal_profile.md` Pattern

A markdown file in-repo at `data/<system>/personal_profile.md` holds the user's articulated preferences. The structure:

```markdown
# Personal preference profile

## The constant — top priority
> [Direct quote of the user's most stable, repeatedly-stated preference]

[Bulleted expansion]

## Other consistently-stated preferences
- [Preference 1, in user's own words]
- [Preference 2]
- [...]

## Active negatives — DO NOT promote
- [Active negative 1 with rationale]
- [Active negative 2]
- [...]

## Soft positives — earn a premium
- [Soft positive 1]
- [Soft positive 2]
- [...]

## Hard constraints
- Budget: ≤ $X total, prefer ~$Y
- Geography: [shipping constraints]
- Condition floor: [running / serviceable / parts-or-repair acceptable]

## Templates that are validated as on-target
- [Calibration example 1 — must always score in top tier]
- [Calibration example 2]
```

The profile is *not* a config file. It is the user's articulated spec, written in their voice, and the code's job is to honor it. The code-side filter is a separate artifact:

```python
# watch_finder.py — kept in sync with personal_profile.md

POSITIVE_TIER = {
    "clean_porcelain_dial":        +3,
    "named_grade":                 +2,
    "railroad_grade":              +2,
    "running_with_video":          +2,
    "substantial_size":            +1,
    "specific_historical_hook":    +2,
}

NEGATIVE_TIER = {
    "floral_dial":                 -5,    # explicit active negative
    "coin_silver_case":            -1,    # soft active negative
    "cheap_key_winder":            -2,
    "brand_fixation_premium":      -1,    # IWC/Omega without other merit
}

HARD_CONSTRAINTS = {
    "max_total_to_wearable_usd":   500,
    "preferred_total_usd":         200,
    "must_be_running_or_serviceable": True,
}
```

The discipline: **every time the profile changes, the code must change**. The relationship is asserted in a comment at the top of `watch_finder.py`:

```python
# This module's filters and weights are kept in sync with
# data/watch_finder/personal_profile.md. If the profile changes,
# update POSITIVE_TIER / NEGATIVE_TIER / HARD_CONSTRAINTS here.
```

### 36. The Calibration Benchmark

The most important section of the profile is the bottom: **templates that are validated as on-target**. These are specific entities (named items, particular sellers, exact models) that the user has explicitly confirmed are exactly what they want. They serve as a calibration benchmark:

> *"The Waltham Riverside benchmark is the calibration test: kstar1977's Riverside listings should always score in the top tier of any run. If they don't surface, the scoring rules have drifted from the profile."*

When the user updates the profile, or the code-side filters change, run a regression check:

```bash
$ pwdb-watch-finder --queries "waltham riverside" --tag calibration_check
[output: top 5 listings, scored]
```

If the calibration listings drop below top-tier, the filters have drifted. The fix is to either (a) restore the previous weights, or (b) consciously accept the drift and update the profile to acknowledge it.

This is a *regression test for human preference*, run after every filter change. It is the single most useful tool for keeping the recommender honest.

### 37. "Vibe Samples ≠ Optimization Targets"

A trap to avoid: the user pastes a list of "8 watches I find interesting" as examples. The naive interpretation is "optimize for the union of these 8 features." The correct interpretation is *almost always different*:

> *"These are vibe samples, not optimization targets. The user explicitly clarified that they were random scrolls of 'anything that struck me for any reason.' Do not treat them as constraints. Generalize the pattern (clean-dial-substantial-with-hook), not the specific items."*

The profile should make this distinction explicit. The recommender's job is to *abstract the pattern* and recommend new items that share the pattern, not to slavishly fit the specific 8 examples. Over-fitting to vibe samples produces a recommender that surfaces the same 8 items every time the user runs it — useless.

### 38. The Bid-Visibility Anti-Pattern

The corpus database (cached corpus, observation history) is for **grounding** — price validation, cross-referencing reference data against market data, calibration. It is *not a shopping list*. Most listings in the cached corpus have already ended.

The recommender for active shopping must hit live APIs, not the cached corpus:

```bash
pwdb-watch-finder                          # LIVE eBay + ShopGoodwill API search
pwdb-watch-finder --queries "waltham riverside"
pwdb-watch-finder --price-max 350 --tag main_hunt
```

Output goes to `data/<system>/findings/<date>.json` only when the findings have *cross-session value* (calibrated runs worth tracking over weeks). Ephemeral state — tonight's auctions, current bids, in-progress shopping state — stays in the conversation, never on disk. The rule:

> *"Active bids, tonight's auctions, and current shopping state are ephemeral by definition — they're stale by midnight. `findings/` is for cross-session-valuable artifacts."*

A finder that persists ephemeral state silently builds up a directory of stale outputs that are misleading on every later read. Worse, the system starts to *trust* its own stale outputs. Don't do this.

---

## Part VIII — Coherence Systems

### 39. The Orthogonality Contract Across Banks

(Cross-references Section 22.) Banks are orthogonal because the algebra requires it. Coherence checks at maintenance time:

```python
def check_bank_orthogonality(db):
    """For every pair of banks, compute correlation across all entities.
    Banks with correlation > 0.7 are suspiciously redundant."""
    banks = ["movement_quality", "maker_heritage", "mechanical_complexity",
             "historical_era", "collector_signal", "market_tier", "research_value"]
    results = {}
    for i, b1 in enumerate(banks):
        for b2 in banks[i+1:]:
            corr = db.fetchone(f"""
                SELECT correlation({b1}, {b2}) FROM bank_score
                WHERE {b1} IS NOT NULL AND {b2} IS NOT NULL
            """)
            if abs(corr) > 0.7:
                results[(b1, b2)] = corr
    return results
```

High correlations are not automatic failures — some pairs are *expected* to correlate (collector_signal and market_tier, for instance, both rise on rare desirable entities). But a correlation that the original ontology design didn't predict is a signal that either (a) the derivation rules are coupled, or (b) the corpus has drifted in a way that collapsed two previously-orthogonal dimensions.

### 40. The Bi-Modal Split Coherence Check

A coherence check that catches a class of accidental cross-mode writes:

```python
def check_bimodal_split(db):
    """Verify no reference table has been written to from an observation worker.
    The audit log will tell us — every reference write has a reason; observation
    writes do not."""
    # Find canonical-table rows whose most recent update came from a JSONL
    # source that should have been writing observation tables instead.
    suspicious = db.fetchall("""
        SELECT table_name, key, ts, reason
        FROM patches
        WHERE table_name IN ('watch_grade', 'serial_year_lookup')
        AND reason LIKE 'observation:%'   -- pattern indicating an observation worker
        ORDER BY ts DESC LIMIT 100
    """)
    return suspicious
```

Reference tables that look like they were written by observation workers are the failure mode the bi-modal split exists to prevent. Catching them early — before they accumulate into a poisoned canonical row — is the value of a periodic split-check.

### 41. The Don't-Seed-From-Your-Own-Inference Rule

A specific coherence rule for systems where an LLM is part of the contribution pipeline:

> *"Don't seed bank scores from your own inference. Bank scores come from (a) deterministic mapping in `banks/derive.py`, (b) user-supplied direct observation via `patch_field`, or (c) cited authoritative source."*

The trap: an LLM-assisted contribution flow asks for an entity's "movement quality." The LLM, lacking the entity in its training data, generates a plausible-sounding answer based on its prior. The contribution lands. The bank score is now wrong, but it *looks* curated. Six months later, the cosine-similarity engine is using the LLM's hallucinated movement_quality score against carefully-derived neighbors. The corruption is invisible.

The fix is to make the bank-score column non-writable from contribution pipelines. It is only writable by `derive.py` (which reads canonical attributes the audit log produced) or by `patch_field` (which requires a sourced reason that names a direct observation or citation). LLMs can suggest canonical attributes — "this looks like a 19-jewel grade" — but those suggestions land in the canonical-attribute column with the LLM's confidence as a citation, and then `derive.py` produces the bank score deterministically from there.

### 42. The Don't-Seed-Lineage-Relations-From-Your-Own-Knowledge Rule

The same discipline for typed graph relations:

> *"Don't seed lineage relations from your own knowledge. `MAKER_RELATIONS` + `GRADE_RELATIONS` need cited evidence (history texts, NAWCC literature, pwdb pages). When uncertain, leave the edge unmade."*

A made-up edge between two entities propagates through every lineage query. The recommender's "similar items" output now wrongly groups two unrelated lines. The repair is hard because there's no provenance trail — the edge was made up.

Cite or omit. The empty edge set is correct; the fabricated edge set is wrong.

### 43. The Cited-Sources Discipline

A summary of the discipline: every canonical fact (attribute value, anchor assignment, typed relation, bank score derived from these) must trace to one of:

1. **A direct observation** (the user weighed the case, counted the jewels, read the engraving).
2. **A cited authoritative source** (URL to a pwdb page, a book reference, a museum record).
3. **A deterministic derivation** from facts that themselves satisfy (1) or (2).

The audit log captures (1) and (2). The derivation rules in `derive.py` produce (3). Together, every canonical value has a provenance trail back to either a person who saw it or a document that asserts it.

LLM inference is *not* a cited authoritative source. LLM-assisted contributions are useful — they propose attribute values that a human then confirms or rejects — but the human's confirmation, not the LLM's confidence, is what makes the value canonical.

### 44. Periodic Coherence Audits

A scheduled job, run weekly or monthly:

```python
def coherence_audit(db) -> dict:
    return {
        "bank_correlations": check_bank_orthogonality(db),
        "bimodal_violations": check_bimodal_split(db),
        "null_coverage_per_bank": {b: count_nulls(db, b) for b in BANKS},
        "anchor_orphans": find_anchors_with_zero_assignments(db),
        "anchor_oversaturated": find_anchors_assigned_to_majority(db),
        "uncited_canonical_writes": find_patches_with_thin_reasons(db),
        "stale_zero_state": detect_zero_state_drift(db),
    }
```

Each finding has a recommended remediation:

- **Bank correlations** → review derivation rules; possibly merge banks.
- **Bi-modal violations** → audit the worker that produced them; fix the JSONL emit logic.
- **Null coverage per bank** → targeted backfill.
- **Anchor orphans** → either remove or expand vocabulary to make them useful.
- **Anchor oversaturated** → split into more specific sub-anchors.
- **Uncited canonical writes** → manually review and add citations or rollback.
- **Stale zero state** → re-derive bank scores with current thresholds.

The coherence audit is not a CI gate — it doesn't block any operation. It is a *health report* surfaced to the maintainer. Acting on it is a maintenance loop, not an automated rollback.

---

## Part IX — Distributed Worker Lifecycle

### 45. The Hub-and-Spoke Topology

The canonical database lives on one machine — the *hub*. Worker machines — the *spokes* — run independent scrape, observation, and bootstrap pipelines. They never touch the hub's database directly. They emit JSONL to local disk. The hub pulls the JSONL on a cadence and applies it via the reconciler.

```
                    ┌────────────────────────────────────┐
                    │      HUB (canonical DB host)       │
                    │                                    │
                    │   • pocketwatch.sqlite             │
                    │   • patches.jsonl (audit log)      │
                    │   • reconciler                     │
                    │   • patch_field                    │
                    │   • bank-derive                    │
                    │   • interactive query/admin        │
                    └────────────────────────────────────┘
                       ▲           ▲            ▲
                       │ rsync     │ rsync      │ rsync
                       │           │            │
            ┌──────────┴──┐  ┌─────┴────────┐  ┌┴─────────────┐
            │  SPOKE A    │  │  SPOKE B     │  │  SPOKE C     │
            │             │  │              │  │              │
            │  Reference  │  │ Observation  │  │ Outcome      │
            │  scraper    │  │ corpus crawl │  │ backfill     │
            │             │  │              │  │              │
            │ Nightly +   │  │ Daily        │  │ Daily        │
            │ trickle     │  │ aggressive   │  │ two-track    │
            └─────────────┘  └──────────────┘  └──────────────┘
```

Why hub-and-spoke instead of peer-to-peer:

- **The audit log lives on one machine.** Having multiple machines append to a distributed audit log requires coordination (Raft / Paxos / similar) that is overkill for this workload.
- **The interactive admin path (`patch_field`) lives on one machine.** A human typing `patch_field(...)` should not be racing with worker writes.
- **Workers are stateless beyond their own JSONL and crawl-state.** Adding a worker is "rsync the code and a venv, install the launchd plist." Removing one is "stop the plist." No distributed-state cleanup.

### 46. The Cron / `launchd` Cadence Pattern

Workers fire on a fixed schedule via the platform's job scheduler (launchd on macOS, cron on Linux, systemd timers if you're feeling fancy):

| Worker | Cadence | Cap | Throttle |
|---|---|---|---|
| Reference scrape (nightly) | 22:30 ET daily | 1500 req | 4-7s jittered |
| Reference scrape (trickle) | hourly :07 daytime | 60 req | 30-90s jittered |
| Observation corpus (aggressive) | 13:30 ET daily | 4500 calls | 0.6s |
| Outcome backfill | 08:30 ET daily | (small) | n/a |
| Live re-poll | every 2h | 200 req | 0.6s |
| Sync-and-reconcile | every Monday 09:00 ET | n/a | n/a |

Several disciplines are encoded in the cadence:

- **Nightly + trickle overlap protection.** The trickle worker self-skips during the nightly window so it doesn't race the bulk batch. This is a hard rule in the trickle code, not a config knob.
- **Sync after worker.** The reconciler/sync cron fires *after* the upstream worker, with enough margin that even a slow worker run is complete before sync starts. If the macpro outcomes worker fires at 08:30 ET, the hub sync fires at 09:00 ET.
- **Cap and throttle per worker.** Each worker has a hard request cap and a per-request throttle. The cap is "how much I'll work in one session"; the throttle is "how fast I'll hit the upstream." Both are tunable, and both are conservative defaults — you can always raise them.

### 47. Rate-Limited Resumable Crawlers

Workers crawl *resumably*: their state is persisted in a `<worker>_crawl_state` table on the worker's local SQLite (NOT the hub's canonical DB), and each invocation picks up from where the last one stopped.

```sql
CREATE TABLE pwdb_crawl_state (
    maker_grade_model    TEXT PRIMARY KEY,
    last_attempted_at    TEXT,
    last_succeeded_at    TEXT,
    last_failure_reason  TEXT,
    consecutive_failures INTEGER DEFAULT 0,
    next_eligible_at     TEXT,             -- back-off-aware
    is_complete          INTEGER DEFAULT 0
);
```

Properties of resumability:

- **Per-target state.** The crawler knows for each target whether it's done, failed N times, or pending.
- **Back-off on failure.** Targets with consecutive failures get an exponentially-increasing `next_eligible_at`, so a flaky source doesn't pin the crawler in a retry loop.
- **Completion tracking.** Once a target is marked `is_complete = 1`, it doesn't get re-crawled until manually reset. This is the difference between "crawl until we've got everything" and "scrape forever."

Resumability means the cap is not a constraint — it's a budget. If today's run finishes the targeted 1500 requests but only got through 60% of the remaining unfinished targets, tomorrow's run picks up at target 901 and proceeds. The full coverage takes N nights, not one infinite run.

### 48. Upstream-Health-Aware Throttling

Workers depend on upstream sources (scraped sites, search APIs, LLM APIs). Each has its own failure mode that looks healthy at the transport layer but is degenerate at the semantic layer. Three concrete patterns:

**(a) BRB pages with HTTP 200.** Scraped sources sometimes return a "Be Right Back" / rate-limit page with an HTTP 200 status. Content-length and content-hash detect these:

```python
def is_brb_response(body: bytes, headers: dict) -> bool:
    """Detect 'Be Right Back' rate-limit pages despite HTTP 200 status."""
    if len(body) < 5000:  # legitimate pages are larger
        text = body.decode("utf-8", errors="replace").lower()
        return any(phrase in text for phrase in [
            "be right back", "site temporarily unavailable",
            "we'll be back", "rate limit", "throttled",
        ])
    return False

def fetch_with_brb_defense(url, throttle_sec=4.0):
    body, headers = fetch(url)
    if is_brb_response(body, headers):
        time.sleep(30)         # extra back-off
        return None             # NOT cached — retry next pass
    return body
```

**(b) Federated search engines with per-engine auto-suspension.** Meta-search backends like SearXNG aggregate many upstreams (Bing, DDG, Brave, Mojeek, Qwant, etc.). Each engine has its own rate-limit / CAPTCHA threshold and SearXNG auto-suspends individual engines for `suspended_time` seconds (typically 180s) after errors. A query against such a backend can return *zero results* while the backend itself is healthy — the engines are all in cooldown. Detection: check the `unresponsive_engines` field in the JSON response, not just `len(results)`. Response: throttle the *worker* (the `--delay` flag), not the meta-search; engine cooldowns recover faster when no new traffic is hitting them.

**(c) The "N workers degrading the source they depend on" trap.** Running six parallel workers against a search backend whose engines are already rate-limit-suspended is actively counterproductive — each failed query extends the suspension. When the upstream is in a degraded state, the right move is *reduce concurrency*, not "keep all workers running and hope it recovers." Kill all but one worker; let the upstream cool down; ramp concurrency back up. The aggregate throughput is higher with 1 healthy worker than with 6 failing-and-degrading workers.

The key disciplines, generalized:

1. **Don't cache degraded responses.** A naive crawler that caches a BRB / zero-result / CAPTCHA response as if it were a valid scrape will permanently have a "missing data" gap for that target. Don't cache failures. Let the next pass retry.
2. **Back off harder than the next throttle would.** A degenerate response is the upstream telling you it's overloaded. Wait longer than your default delay. 30s is a reasonable BRB default; per-engine suspension windows (180s typical) are upstream-defined.
3. **Detect at the semantic layer, not the transport layer.** HTTP 200 with a BRB body, JSON with zero results and all engines unresponsive, LLM API returning the prompt verbatim — all look healthy at HTTP. Content-length, keyword detection, response-shape checks are the only reliable signals.
4. **Concurrency is a downstream concern when upstream is degraded.** Cut workers when the upstream is failing. Restoring health is more valuable than maintaining throughput.

### 49. Sync-and-Reconcile as the Morning Routine

The hub's daily routine is one script:

```bash
#!/bin/bash
# pwdb-sync-and-reconcile.sh — fires every Monday 09:00 ET via launchd

# 1. Pull JSONL from each worker
for host in homebridge macpro; do
    rsync -av --update "$host:~/PocketWatchDB/data/incoming/$host/" \
        "$HOME/PocketWatchDB/data/incoming/$host/"
done

# 2. Reconcile per-host (idempotent via line-hash)
for host in homebridge macpro; do
    pwdb-reconcile --host "$host"
done

# 3. Run bank-derive after canonical updates
pwdb-bank-derive

# 4. Run lineage-expand to propose anchors for new named grades
pwdb-lineage expand --propose-only

# 5. Print summary
pwdb-reconcile --stats
pwdb-bank-derive --status
```

`rsync --update` is the right flag — it copies files that are newer on the worker than on the hub, and skips ones that are already current. This is what makes the sync safe to re-run any time without re-pulling-everything.

The reconciler's `--host` flag scopes processing to one host's incoming directory, which means a malformed file from host_A doesn't block processing of host_B. Each host's reconciliation is independent.

### 50. The Single Sanctioned Direct-Write Exception

(Cross-references Section 11.) For high-cadence observation workers, the JSONL-via-reconciler round-trip is too slow. The sanctioned exception:

- Worker runs *on the hub* (no rsync), with direct DB access.
- Worker writes to an *observation* table (not canonical), which is empirical by design.
- The exception is documented by name in `CLAUDE.md`.
- The discipline "don't extend the exception without surfacing it explicitly" is on the same page.

Example: `price_history_repoll.py` fires every 2h, polls active eBay listings, and direct-writes their current price into `listing_price_history`. The 2h cadence cannot survive a rsync round-trip. The exception is named, justified, and bounded.

The bound matters. The next observation worker that wants similar privileges must be added to the named-exception list, with its own justification. The invariant remains "every direct write is in the list"; the list itself grows slowly and visibly.

---

## Part X — Live Observation on Top of Corpus

### 51. The Reference-for-Grounding, Live-for-Shopping Split

A user-facing recommender has two distinct jobs and they require different data sources:

| Job | Data source | Cadence | Staleness budget |
|---|---|---|---|
| **Grounding / validation** | Cached canonical reference + cached observation corpus | Updated nightly | Hours-to-days OK |
| **Shopping / live decision** | Live API hits at recommend-time | Per-invocation | Minutes-to-an-hour |

The cached corpus is for *answering questions* about what exists in the market, how prices have trended, what the comp distribution looks like for a given canonical entity. The live API is for *active decision-making* — what's listed right now, what bids are open, what ends tonight.

The trap to avoid: using the cached corpus as a shopping list. Listings cached three weeks ago have almost all ended. A recommender that surfaces them is wasting the user's time.

```python
def find_watches_for_purchase(profile, queries):
    # Hit LIVE eBay Browse API + ShopGoodwill search — not the cached corpus
    candidates = []
    for q in queries:
        candidates.extend(ebay_search.live_search(q, throttle=1.0))
        candidates.extend(shopgoodwill.live_search(q, throttle=1.5))
    # Score against profile
    scored = [(c, score_against_profile(c, profile)) for c in candidates]
    # Fetch descriptions for top N (separate API call, slower)
    top = sorted(scored, key=lambda x: -x[1])[:8]
    enriched = [enrich_description(c) for c, s in top]
    return enriched
```

The cached corpus *is* used downstream — to validate the live finding's price against historical sold-comps for the same canonical entity. But the cached corpus is the grounding for the live find, not a substitute for it.

### 52. Time-Series Observation Tables

When the goal is to capture price trajectories over auction lifetimes (not just first-seen + final-sale), a time-series observation table records snapshots:

```sql
CREATE TABLE listing_price_history (
    item_id              TEXT NOT NULL,
    observed_at          TEXT NOT NULL,
    price_usd            REAL,
    bid_count            INTEGER,
    watch_count          INTEGER,
    time_to_end_seconds  INTEGER,
    listing_status       TEXT,
    PRIMARY KEY (item_id, observed_at)
);
```

The re-poll worker fires every 2h, identifies active listings whose `end_time` is in `(now - 1h, now + 24h)`, and snapshots their current state. The result is a price-curve per auction:

```
item_id     observed_at              price   bids   t_end_sec   status
─────────────────────────────────────────────────────────────────────
123456789   2026-05-15T22:00:00Z     150.00     3    86400      active
123456789   2026-05-16T00:00:00Z     175.00     5    79200      active
123456789   2026-05-16T02:00:00Z     200.00     7    72000      active
...
123456789   2026-05-16T20:00:00Z     312.00    14     7200      active
123456789   2026-05-16T22:00:00Z     312.00    14      -100     ended
```

This time-series is what makes the hedonic-pricing model (Section 56) possible. A one-shot observation (first-seen price + final-sold price) gives you two points per auction. A 2h re-poll gives you a curve, and from a curve you can extract features like "ended above the previous 12h moving average," "had a final-hour bid storm," "stagnated for the last day," etc.

### 53. Two-Track Outcome Eligibility

Determining which listings to backfill outcomes for is more subtle than it first appears. The naive filter is "last observed > N days ago" — but this fails on listings the scout re-observes daily (their `last_observed_at` is artificially recent). The right model is two tracks:

```sql
-- Track A: AUCTION items with explicit end_time in the past
WHERE end_time IS NOT NULL AND end_time != '' AND end_time < now()

-- Track B: BIN items with separate first-observed and last-observed gates
WHERE (end_time IS NULL OR end_time = '')
  AND first_observed_at < now() - age_cutoff_hours
  AND last_observed_at < now() - seven_days
```

Track A handles auctions: the moment `end_time < now()`, we can call the platform's outcome API. No further waiting.

Track B handles Buy-It-Now and other fixed-price formats: the listing has no auction end-time, so "ended" is signaled by "scout has stopped seeing it." Two gates: `first_observed_at` ensures the listing has been around long enough to matter (`age_cutoff_hours`, e.g. 72h), and `last_observed_at` ensures the scout has indeed lost track of it (`seven_days`).

The separation matters because the scout *re-observes* listings on every run. If you use only `last_observed_at`, you never catch BIN listings — the daily re-observation keeps pushing their last-observed forward.

### 54. The "data/findings/" Anti-Pattern

(Cross-references Section 38.) Ephemeral shopping state — tonight's auctions, current bids, in-progress favorites — *must not* persist to the on-disk findings directory. Three reasons:

1. **It's stale within hours.** A "watching" list at 6pm Wednesday is no longer the watching list at midnight Thursday. Surfacing the older snapshot to the user is misleading.
2. **It accretes silently.** Each session leaves a residue. After a month, the findings directory is half stale shopping snapshots that no one will ever consult.
3. **It encourages bad analysis.** A future query like "what was I bidding on last Tuesday" would tempt the system to read from findings — but findings are *also* misleading because they were a snapshot mid-session, not the actual outcome.

The rule: findings/ is for **cross-session-valuable artifacts** — calibrated recommender runs worth tracking over weeks, exploratory analyses worth a future re-read. Active shopping state lives in the conversation buffer and dies with the session. If the user wants to recall what they were bidding on, they hit the live API again — that's authoritative; the cached state isn't.

### 55. The Re-Poll vs. Scout Cadence Distinction

Two observation workers can both be running, doing different jobs:

- **Scout** (daily, ~100-500 listings, brand-new observations): "discover new listings; snapshot each one ONCE at discovery time." Output goes to `listing_observation` via JSONL → reconciler.
- **Re-poll** (every 2h, ~100-200 active listings, repeat snapshots): "take repeat snapshots of listings I already know about, while they're still active." Output goes to `listing_price_history` via direct write (Section 11 exception).

The scout produces breadth (many distinct items, each seen once). The re-poll produces depth (few items, seen many times). Both feed downstream pricing and recommender logic.

### 56. Hedonic Price Models (Late-Stage)

Once enough observations + outcomes accumulate (typically 1000-2000 sold listings with good canonical resolution), a hedonic price model becomes feasible:

```python
# Pseudo-spec
log(sale_price) ~
    bank_scores                # 10 ternary dimensions
    + condition                # observed condition tier
    + lot_size                 # 1 / 2-3 / 4+
    + format                   # auction / BIN
    + seller_tier              # established / new / suspect
    + auction_trajectory       # bid storm? stagnation? end-of-day pop?
```

The model replaces the early-stage bucket-median `expected_price_model` table with a `predicted_price_model` that uses the regression coefficients to predict per-listing price from features. Anomaly detection becomes:

```python
underprice_score = (predicted - current) / predicted_sd
```

Listings with `underprice_score > 2.0` and `time_to_end < 24h` are the high-value recommender outputs — significantly underpriced AND about to close.

This is a Phase-2 capability. Until the corpus accumulates enough outcomes, bucket-median is the placeholder, and the recommender uses preference-profile scoring (Part VII) without market-anomaly grounding. The hedonic model is a hot-swap when ready.

---

## Part XI — Applying to New Domains

### 57. The Domain-Invariance Claim

The architecture in Parts I-X is domain-invariant. The pieces that vary across domains are:

| Piece | Pocket watches | Lenses | Resale | HF models | Personal research |
|---|---|---|---|---|---|
| Join key tuple | `(maker, grade, model)` | `(brand, model)` | `id` | `(org, repo)` | `vault_path` |
| Bank set | 10 (movement_quality, ...) | 18 (bokeh, sharpness, ...) | weighted-feature vector | 8 (capability axes) | 5 (Abstraction, Stream, ...) |
| Anchor seed count | ~80 | ~200 | 0 (uses vibe_line analogs instead) | ~500 | ~150 |
| Pre-LLM regex layer | brand/jewel/size/serial | aperture/focal/mount | brand/category/condition | parameter-size/family | filename/wikilink patterns |
| Comp matrix | Phase 2: hedonic | n/a (no resale) | vibe_line analogs (centerpiece) | n/a (no resale) | n/a (no valuation) |
| Vibe profile | personal_profile.md | (implicit; user is the API) | narrative_voice.md + SEMIOTICS.md | set_model_vibe MCP tool | profile() MCP tool |

The pieces that *don't* vary:

- Bi-modal split discipline.
- `patch_field` audit-logged single-field write.
- JSONL → reconciler → idempotent line-hash for distributed contribution.
- Anchors-as-named-regions with primary-bank assignment.
- Signed ternary banks with informational-zero discipline.
- Pre-LLM regex extraction as the cheap tier.
- Sanctioned-exception pattern for high-cadence direct writes.
- Resumable rate-limited workers.
- Coherence audit as a periodic health report.

### 58. Worked Example: ModelAtlas

Adapting the architecture to a HuggingFace model corpus:

- **Mode 1** is `models` + `model_positions` + `anchors` + `model_anchors`. The canonical record is what HF says about a model (org, repo, tags, license, base_model, parameter count).
- **Mode 2** is the `model_metadata` overflow table holding vibe summaries, quality flags, and blind-review scores. These are *empirical observations* about the model (does it actually do what it claims?), not canonical facts.
- **Join key** is `(org, repo_name)`.
- **Workers** are Phase A (HF API harvester), Phase B (Tier 1 deterministic + Tier 2 pattern extraction), Phase C1 (LLM small-model summarization), Phase C2 (LLM large-model summarization). Phase C1 runs on macpro; Phase C2 runs on homebridge. Both write JSONL with `--resume` flags, merged at the hub.
- **Anchor vocabulary** is bootstrap + auto-expand, with `source` column ∈ {bootstrap, deterministic, pattern, vibe, expansion} as the provenance enum.
- **Banks** are 8 capability axes (code/reasoning/multilingual/etc.), with signed positions using `path_sign`/`path_depth`/`path_nodes` for cross-hierarchy distance instead of ternary — but the algebra is the same shape.
- **Pre-LLM tier** is the parameter-size regex, family-name regex, base-model-link extractor.
- **Vibe profile** is implicit in the MCP server instructions: "Pass the current project name to scope," "build semantic_index lazily on first vibe-query." The "preference" is encoded as user-supplied vibe-queries; the calibration check is "the same query should return the same top-k across sessions."

The lazy semantic-index build is the load-bearing distinctive: the L3 vibe layer is *not built speculatively*. It's built on first vibe-query for a category, persisted, and reused. This is the right tradeoff when you have many categories and most queries are L1+L2-resolvable.

### 59. Worked Example: MentalAtlas / Personal Research Wiki

Adapting the architecture to a personal Obsidian vault:

- **Single-mode**, not bi-modal — the vault on disk *is* the canonical record. The derived index (signed positions, anchors, EPA scores, typed relationships) is a *projection* of the vault, regenerable from it.
- **Join key** is `vault_path` (filesystem identity).
- **Workers** are a single ingest pipeline. There's no observation overlay because there is no external world to observe — the vault is the world.
- **Anchor vocabulary** is the concept-tag set extracted from `wiki_concepts` + `wiki_streams` frontmatter. Bootstrap is the user's already-tagged documents; auto-expand proposes anchors from frequently-occurring un-anchored concepts.
- **Banks** are 5 signed dimensions (Abstraction, Stream, Maturity, Temporal, Dependency) with values in `{-2, -1, 0, +1, +2}`. The wider range vs. ternary captures that documents have *gradient* maturity (T0 atom vs. T1 sketch vs. T2 draft vs. T3 paper vs. T4 synthesis), which is a meaningful gradient and worth preserving. The algebra still preserves zero as the modal position.
- **EPA scores** are an Osgood-style affect overlay (`{-1, 0, +1}` per E/P/A dimension) on top of the structural positions. This is the "vibe" of a document — how it *feels* to the reader, independent of where it sits structurally.
- **Pre-LLM tier** is frontmatter-parser + wikilink-section heuristics ("Origin/Based on" → `builds_on`, "See Also" → `parallels`, etc.). Pre-LLM, deterministic.
- **Comp matrix**: N/A. The vault has no valuation.
- **Vibe profile**: the user's identity (researcher persona, neurodivergence tags) IS the profile. Surfaced via the `profile()` MCP tool.
- **The distinctive concept**: *computational serendipity*. The recommender's job is to surface documents that are semantically close but structurally disconnected — "what would connect but doesn't yet." This requires the two-layer graph (Layer 1 structural + Layer 2 anchor) because either layer alone misses the cross-cuts that the *combination* surfaces.

### 60. Worked Example: sparse-wiki-grounding

The theoretical substrate underlying the rest:

- **Storage**: entity + signed-position-per-dimension + typed-edges + anchor-set (Layer 2). The same shape as ModelAtlas and MentalAtlas; the differences are domain-specific anchor vocabularies and bank counts.
- **Banks**: SPATIAL / TEMPORAL / TAXONOMIC / SCALE / DOMAIN — five (not ten as in PocketWatchDB) but the algebra is identical.
- **The load-bearing argument**: zero-state placement is *not arbitrary*. The optimal zero state is the *mode of the query distribution* — not the data distribution. For peaked query distributions (most queries cluster around a few canonical entities), placing zero at the mode yields 3.4× hop-reduction vs. placing zero at the median. This is the theoretical justification for "informational zero" — zero is the position that minimizes expected query-distance, not the position with the most data.

Every project downstream of sparse-wiki inherits this argument. If you find yourself building a signed-position system and asking "where should zero go?", the answer is "at the mode of your query distribution" — and the workflow doc should make you ask the question explicitly rather than defaulting to the data median.

### 61. Adaptation Checklist for a New Domain

When applying this architecture to a new domain:

1. **Identify the join key tuple.** What is the *minimum* unambiguous identifier in the canonical domain? Write this down before any schema work.
2. **Identify the bi-modal split (or lack thereof).** Is there a canonical reference layer? An empirical observation layer? Both? If both, identify the join key explicitly. If one, don't fabricate the other.
3. **Define the bank vocabulary.** Start with 5-10 orthogonal dimensions. Each should be derivable from canonical attributes. Each should have an articulated zero-state in domain terms.
4. **Bootstrap the anchor vocabulary.** 50-150 anchors covering the high-frequency concepts. Each has a primary bank, a description, and a bank-coordinate vector. Cite a source for non-obvious ones.
5. **Build the regex feature extractors.** Run on every input. Cover brand/category/identifying-number/quality-signals/active-negatives. Conservative defaults — `None` when uncertain.
6. **Decide whether comp matrices apply.** If valuation matters and comps are thin/contaminated, add vibe-line analogs to the entity-add workflow. Otherwise skip.
7. **Decide whether vibe-grounding applies.** If the recommender is user-facing and preferences are stylistic, add `personal_profile.md` and keep code-side filters in sync.
8. **Set up the hub-and-spoke topology.** Identify which machine is the hub (canonical DB + reconciler + interactive admin). Identify the workers and their cadences. Set up rsync + reconciler.
9. **Document the sanctioned exceptions.** Every direct-write to canonical data, every high-cadence observation-table direct-write, must be named in CLAUDE.md with a justification.
10. **Schedule the coherence audit.** Weekly is fine. Output goes to a maintenance report, not an automated rollback.

The order matters. Steps 1-2 are architectural and irreversible. Steps 3-5 are content and iterable. Steps 6-7 are domain-conditional. Steps 8-10 are operational and tunable.

---

## Part XII — Failure Modes Specific to Persistent Databases

### 62. The Failure Taxonomy

Persistent databases have failure modes that one-shot extraction pipelines don't. The taxonomy:

| Failure | Symptom | Detection | Response |
|---|---|---|---|
| **Vocabulary drift** | Anchor labels accreting near-duplicates (`rr_grade`, `railroad_grade`, `railroad-grade`) | Coherence audit: anchor label edit-distance clustering | Merge near-duplicates via `patch_field`; add to synonym matcher |
| **Bank drift** | Zero state has moved (corpus mode shifted); ternary bands are stale | Coherence audit: percentile recalibration shows >5% threshold change | Re-derive bank scores with new thresholds; audit-log the recalibration event |
| **Coverage gap** | A bank or anchor has growing NULL fraction | Coherence audit: NULL coverage per bank trends up | Targeted backfill via reference scrape or LLM-assisted authoring |
| **Reconciler poisoning** | Reconciler applies bad data, contaminates canonical | Bi-modal split check: canonical fields modified by observation-worker reasons | Roll back via audit log; fix worker; rerun reconciler on cleaned JSONL |
| **Silent sync failure** | Worker keeps emitting; hub doesn't pull; data accumulates locally | Sync log shows zero new files for N days | Check rsync output; check worker → hub connectivity (Tailnet, SSH); check hostname casing |
| **Anchor over-saturation** | A single anchor is assigned to >50% of entities — no longer discriminative | Coherence audit: per-anchor entity count | Split into more specific sub-anchors; reanchor affected entities |
| **Anchor orphans** | An anchor has zero assignments — never used | Coherence audit: per-anchor entity count = 0 | Either remove the anchor or expand vocabulary to make it useful |
| **Audit-log corruption** | `patches.jsonl` gets a malformed line (disk full mid-write, crash) | JSONL parser fails on read | Truncate the malformed line; check for partial-write recoverability; do NOT silently skip — surface the corruption |
| **Comp pollution regression** | Pricing engine starts returning weird outputs | Comp aggregate falls outside vibe-line matrix band | Add new pollution sieve; retroactively re-price affected entities |
| **Profile drift** | Calibration benchmark items stop scoring top-tier | Regression test on profile-update | Either restore weights or update profile to acknowledge drift |
| **Long-tail starvation** | Reference scrape gets all the popular entities, never finishes long tail | `pwdb_crawl_state` shows ~70% complete after 4× the expected time | Verify rate-limit isn't binding; check BRB detection isn't false-positive; raise daily cap |
| **Orphan ingestion state** | Rows in the ingest queue stuck at `phase_a_done=0` because they were ingested by an older schema-version of Phase A | SQL `GROUP BY phase_a_done, phase_b_done`: any cohort with `a=0 AND b=0` AND a populated `raw_json` is an orphan | Either flip `phase_a_done=1` (trust the existing `raw_json`) or re-run Phase A with an UPSERT mode. Cannot leave as-is — Phase B's `WHERE phase_a_done=1` SQL filter silently skips them forever. |
| **Stale anchor links after rule change** | Derivation rule X was changed (e.g., adding a `pipeline_tag` fallback); re-extraction produces correct *positions* but old anchor links pointing at the previous classification persist | Coherence audit: model has canonical position `decoder-only` but also a `model_anchor` link to `unknown` | One-shot cleanup: `DELETE FROM model_anchors WHERE anchor = stale_label AND model has any other non-stale anchor in the same bank`. Permanent fix: re-extraction should clear per-bank anchor links before re-linking. |
| **Ephemeral host paths in container bind-mounts** | A Docker bind-mount whose host source is in `/tmp` (or any volatile path); host reboot clears the source, container runs with phantom mount point | `docker inspect`: bind source path no longer exists on host. Inside container: `ls -la` shows the file with nonzero size, but `cat` fails with "No such file or directory" (broken bind) | Stop container, recreate with bind from a *durable* host path (e.g., `~/<service>-config/`); set restart policy to `unless-stopped`. |

### 63. Distinguishing Bug from Drift

A failure mode worth calling out: bank scores that *look* wrong might be (a) a derivation-rule bug, (b) a stale zero state, or (c) the corpus genuinely moving in a way that says "this dimension means something different now."

The discipline:

1. **Reproduce.** Use `--explain` on the bank score in question. Walk the derivation. Identify the inputs.
2. **Check the inputs.** If the canonical attributes are wrong, the fix is `patch_field` (with source).
3. **Check the rule.** If the canonical attributes are right but the derivation outputs are wrong, the fix is the derivation function.
4. **Check the thresholds.** If the canonical attributes are right and the function is right but the output disagrees with domain intuition, the zero state may have drifted. Recalibrate, re-derive, observe whether the disagreement persists.
5. **Accept the drift.** If after all of the above the new score is correct in light of the new corpus distribution, accept it. The domain has moved; the database is tracking it.

The trap to avoid is short-circuiting steps 2-4 by manually overriding the bank score with a `patch_field` to the derived column. That's a regression — the next bank-derive run reverts it, and the user keeps reapplying the override forever. Fix the input, fix the rule, or recalibrate. Don't patch the output.

### 64. Detecting Silent Sync Failures

The most insidious failure mode in a hub-and-spoke topology: workers are running, JSONL is accumulating on the worker, but the hub never pulls. Symptoms are subtle — the hub's canonical data just stops growing. There's no error log, no exception, no alert.

Detection requires *both ends to check*:

- **Hub-side check.** Every reconciler run records `(host, files_seen, lines_seen, processed_at)` in a `reconciler_runs` table. A query `SELECT host, MAX(processed_at) FROM reconciler_runs GROUP BY host` shows when each host last contributed. If a host's last contribution is >48h ago and the worker is supposed to fire daily, something's broken.

- **Worker-side check.** Each worker keeps a count of JSONL bytes emitted since its install. Surfacing this in a `pwdb-status` command lets the human check "is the worker actually producing output." Sometimes the worker is broken (it stopped writing); sometimes the hub is broken (it stopped pulling).

Hostname casing is the classic culprit. The worker emits to `data/incoming/MacPro/` (CamelCase `socket.gethostname()`) but the sync script expects `data/incoming/macpro/` (lowercase). On case-insensitive filesystems (default APFS) this works. On case-sensitive filesystems (or remote rsync onto a Linux hub) it silently produces zero matches. The fix is to normalize at the JSONL emit step, not the sync step.

### 65. The Recovery Playbook

When a failure mode is detected, the recovery path varies. The general playbook:

1. **Stop the bleeding.** If a worker is producing bad data, disable its launchd plist. If the reconciler is misapplying, disable the reconciler cron. The audit log doesn't care about deferred work; it cares about not getting more bad rows.

2. **Diagnose from the audit log.** Every canonical change is in `patches.jsonl`. Find the first bad patch by timestamp. Read the `reason` field. Understand what the source was.

3. **Identify the scope.** How many patches share the bad source? `grep` on the reason field. List all the affected canonical entities.

4. **Roll back if needed.** The audit log is reversible: for each bad patch, the `old_value` field has the pre-patch value. A rollback script that walks the bad-patch range and reverts each one is straightforward. Audit-log the rollback itself (`reason: "Rollback of patches 2026-05-14:12:00 — 2026-05-14:18:00 due to worker X bug"`).

5. **Fix the source.** Update the worker; redeploy. Add a test if there's an automated way to catch it.

6. **Re-run on cleaned input.** With the fix in place, re-run the reconciler against the cleaned JSONL. The line-hash idempotency means lines that produced bad patches in the original run will produce good patches now (different `new_value` after the fix, so the line will be re-hashed differently and re-applied... actually, NO — the line hash is on the JSONL content, which is the *worker's output*. If the worker output is the same and the worker bug was in how it interpreted upstream, the line will be skipped as already-processed.)

   The discipline: **if the worker bug means its JSONL output is wrong, delete the JSONL files (after rollback) and re-emit fresh ones.** Don't try to reuse poisoned JSONL.

7. **Re-derive bank scores.** Any canonical change ripples to derived scores. Run `pwdb-bank-derive`.

8. **Note the incident.** Add a paragraph to `CLAUDE.md` under "Things to NOT do" or "Known failure modes" so the lesson outlives the immediate fix.

### 66. The Incremental-Migration Pattern

Schema changes on a database with millions of audit-log entries cannot be "ALTER TABLE; UPDATE; commit." They are migrations. The pattern:

1. **Add the new column with a default.** This is fast and non-blocking.
2. **Migrate existing rows in batches.** A migration script that walks the table in chunks, computes the new column from existing columns, and writes via `patch_field` (with `reason="Schema migration: <name>"`). Each batch commits. Crash-safe via the audit log — restart picks up at the next unprocessed row.
3. **Validate.** Once the migration finishes, query for rows still at the default and ensure they're a known set (e.g., rows that genuinely have no input data for the new column).
4. **Promote.** Once validated, remove the default; mark the column NOT NULL if appropriate.
5. **Audit-log the migration.** A single entry in `patches.jsonl` summarizing the migration's start, end, rows touched. Helps future readers understand the column's origin.

The migration script is a one-off; the audit-log entries from it are permanent. This is correct: the migration happened, it's part of the record.

### 67. Backup Discipline

The audit log is your backup, *if* it survives. Disciplines:

- **The audit log is in the repo.** It's a git-tracked artifact. Every commit captures its state at that moment.
- **The audit log rotates, not deletes.** Once it grows past N MB (say, 100 MB), rotate to a gzipped archive at `data/patches-archive/patches.archive.jsonl.gz` (merging into the existing archive on rotation). The active log restarts empty.
- **The archive is also git-tracked.** A 100 MB gzipped audit log is ~5 MB on disk and 5 MB in the git history. Not free, but cheap enough for the durability it gives you.
- **The canonical SQLite is NOT the backup.** It's a derived index — every row is reproducible by replaying the audit log from the seed. (Modulo external scrape sources, which is why you also keep the JSONL `incoming/` history compressed.)

The implication: if the SQLite is corrupted (disk failure, write error during rare critical-section write), you can recover by replaying the audit log into a fresh DB. The audit log *is* the database, in the durable-source-of-truth sense; the SQLite is the queryable projection of it.

### 68. The Long-Tail Coverage Failure

A specific failure pattern for reference scrapers: the rate-limited resumable crawler keeps making progress on popular entities, but the long tail (entities with low priority, niche, hard-to-resolve names) sits at "not yet attempted" forever. Symptoms:

- `pwdb_crawl_state` shows 70% complete after 4× the expected time.
- `next_eligible_at` for unfinished entities keeps getting pushed back due to repeated failures.
- The popular slice is fully covered; the long tail is permanently behind.

Diagnoses to consider:

- **Rate-limit binding.** The crawler may be running at its throttle's edge; increasing daily cap or reducing throttle delay (within the upstream's tolerance) raises throughput.
- **BRB false positives.** A content-detection rule may be flagging legitimate pages as BRB, causing back-off when no back-off was warranted. Tune the detection.
- **Naming conventions diverge in the long tail.** Popular entities use one naming pattern (the canonical form). Long-tail entities use variants the URL constructor doesn't match. Audit a sample of failed long-tail attempts; update the URL constructor.
- **The long tail simply isn't on the source.** Some niche entities don't have pages on the canonical source — they only exist in third-party references. The crawler can't help; the gap requires manual entry or a different source entirely.

The decision: at some point, "the long tail isn't reachable from this source" is the right answer. Mark the unreachable subset as `is_unreachable = 1` in the crawl state, stop retrying them, and accept that coverage will plateau short of 100%. The remaining gap is documented and bounded.

---

## Part XIII — The Pattern-as-Methodology Summary

### 69. The Disciplines That Carry Across Every Domain

If you take away one section of this document, it should be this — the cross-cutting discipline list, abstracted from the specific domains:

1. **Separate canonical reference from empirical observation** at the schema level. Reference is sourced and slow-changing; observation is timestamped and fast-changing. They join on a stable identity tuple. Conflating them poisons reference.

2. **Audit every canonical write.** A required `reason` field on every patch. An append-only JSON-per-line audit log. Dry-run by default. Single-field, single-row. The discipline that makes the database *correctable*.

3. **Distributed workers emit JSONL; reconciler applies via the audit primitive.** Workers never touch the canonical DB. Idempotent via line-hash. Per-host directories. One sanctioned exception class (high-cadence observation direct-writes), each member documented.

4. **Anchor vocabulary is named regions, not tags.** Each anchor has a primary bank, a description, and a bank-coordinate vector. Bootstrap is hand-curated; auto-expand proposes new anchors that humans accept or reject. The number stays bounded; the meanings stay clean.

5. **Signed ternary banks; informational zero ≠ NULL.** Banks are orthogonal. Bank scores are derived by pure functions from canonical attributes. The zero state is the corpus mode, not the arithmetic mean. Recalibrate periodically.

6. **Pre-LLM regex tier runs on every input.** Cheap, deterministic, fast, conservative defaults. Returns `None` when uncertain. Catches 60-80% of common fields; LLM only sees the residual.

7. **Comp matrices for thin-comp domains.** Author analog-peer vibe-lines at scaffold time. Three integration modes (pure_matrix / matrix_blended / matrix_corroboration) depending on comp availability. Pollution sieves before any comp aggregation.

8. **Vibe-grounding via `personal_profile.md`.** Articulated user preferences in the user's voice. Code-side filters kept literally in sync. Calibration benchmark as regression test for human preference. Vibe samples ≠ optimization targets.

9. **Reference for grounding; live API for shopping.** The cached corpus is for price-validation and comp lookup, not for surfacing actionable items. Live API hits for active decision-making. Ephemeral state stays in conversation; only cross-session-valuable artifacts persist.

10. **Hub-and-spoke distribution with rsync + reconciler.** Workers run on a launchd cadence with rate-limited resumable state. Sync-and-reconcile runs after worker windows. Idempotency means re-running is always safe. Coherence audit runs weekly as a health report.

### 70. The Pattern Earning Its Complexity

This architecture is more complex than "one table, direct writes, occasional cleanup." That complexity has to be justified by the cost of *not* doing it. The justification, by failure mode:

| Without the pattern | With the pattern |
|---|---|
| Direct writes scatter across the codebase; no provenance trail; corrections are uncertain | `patch_field` is the only write; every change is sourced and reversible |
| Reference rows decay as observations overwrite them | Bi-modal split keeps reference clean; observations live in their own tables |
| Tag vocabulary rots into synonyms and one-offs | Anchor primary-bank discipline forces orthogonality at insert time |
| Bank scores set by hand or LLM hallucinations | Pure-function derivation from canonical attributes; full auditability |
| LLM hallucinates fields the regex would have caught | Pre-LLM tier runs first; LLM only handles residual prose |
| Pricing engine corrupted by parts/accessories/MSRP-floor pollution | Pollution sieves + vibe-line analogs ground the engine |
| Recommender drifts away from user's actual preferences | `personal_profile.md` + calibration benchmark catches drift |
| Distributed workers race the canonical DB | JSONL → reconciler decouples; idempotent line-hash makes replay safe |
| Long-running maintenance loses provenance over years | Audit log + git-tracked archive preserves full history |

If your current system has any three of these failure modes, the pattern's complexity is already cheaper than the cost of continuing as is.

### 71. Where This Pattern Doesn't Apply

The pattern earns its complexity at a scale and a maturity. Some systems are too early or too small:

- **Single-user prototypes** with <100 canonical entities. The audit-log invariant adds friction that's not justified at that scale.
- **Read-only catalogs** that never get curated corrections. If you scraped a fixed external source and you'll never patch the result, the audit log has nothing to record.
- **High-throughput observation-only systems** (a logging system, a sensor stream) where there is no canonical reference layer at all. The bi-modal frame doesn't apply.
- **Pure ML training data pipelines** where the "database" is a feature store the model reads, not a curated knowledge graph humans interact with.

The pattern is for *long-lived, human-maintained, knowledge-grounded* databases — where corrections happen, where provenance matters, where the curator returns to the data months later and needs to trust what's there.

For everything else, simpler architectures are correct.

---

## Part XIV — Implementation Lessons

The doctrine in Parts I-XIII is the architectural target. The lessons below are the gaps between "I understand the architecture" and "the system runs." Each one was discovered during implementation — they are not architectural choices, they are *carry-overs* from generic project management that the doctrine sections don't cover.

### 72. Migrating Existing Code Into the Audit-Logged Path

The audit-log discipline is easy to adopt in greenfield projects. Most projects encountering this document are not greenfield. The realistic situation is: there is a working codebase with `db.insert_row(...)`, `db.set_attribute(...)`, etc., scattered across ingestion scripts, MCP tools, and CLI commands. The doctrine says all canonical writes go through `patch_field`. What now?

**Migration is per-call-site, not codebase-wide.** A wholesale rewrite is the wrong move. The pattern that works:

1. **Catalog the canonical writes.** Grep for the legacy primitives (`insert_<entity>`, `set_<attribute>`, `add_<relation>`, `get_or_create_<vocab>`) and list every call site. Classify each: is it a *canonical-reference* write (Mode 1, must be audited) or an *observation* write (Mode 2, can remain direct)? Most "set_metadata"-style calls are Mode 2 and don't need migration. Most "insert_entity" calls are Mode 1 and do.

2. **Migrate high-frequency Mode 1 sites first.** The hottest path is usually the ingestion/extraction pipeline. Refactor that to either (a) call `patch_field`/`insert_canonical`/`ensure_anchor` inline, or (b) build a list of reconciler items and dispatch via `reconcile_items` in-process. Option (b) is cleaner for large refactors; option (a) is fine for small call sites.

3. **Document the rest as not-yet-migrated, not as exceptions.** Pre-existing legacy paths that are not yet migrated are *neither sanctioned exceptions nor regressions*. Add a paragraph to `CLAUDE.md` listing them and stating: "these are pre-existing, not sanctioned. Do not extend or copy their write patterns into new code paths. New code uses the audited primitives." This blocks the failure mode where unmigrated patterns become exemplars.

4. **Preserve the legacy primitives for tests.** Tests routinely seed fixture data via the legacy primitives. Do not delete them. They are not part of the canonical-write contract; they are part of the test infrastructure. Document this split.

5. **Migrate in PRs that touch the call site for other reasons.** Don't run a "migration PR." Migrate opportunistically when you touch a call site for an unrelated change. Six months of opportunistic migration converges faster (and with less risk) than a single large refactor PR.

### 73. Testing the Audit-Logged Primitives

The audit log lives at a path derived from the connection's main DB. For `:memory:` connections used in tests, no path is derivable. The doctrine in Section 8 says "test connections write to test audit logs" — here is the concrete pattern.

**Pattern: env-var override + autouse fixture.**

```python
# In your write primitive:
def _audit_log_path_for(conn) -> Path:
    if override := os.environ.get("MYPROJECT_PATCHES_PATH"):
        return Path(override)
    main_path = _connection_main_path(conn)  # PRAGMA database_list
    if not main_path:
        raise PatchError(
            "Cannot derive audit log path for in-memory conn; "
            "set MYPROJECT_PATCHES_PATH or pass audit_log_path explicitly"
        )
    db_path = Path(main_path).resolve()
    if db_path == CANONICAL_DB_PATH.resolve():
        return REPO_ROOT / "data" / "patches.jsonl"
    return db_path.parent / "patches.jsonl"   # co-located for test DBs
```

```python
# In tests/conftest.py:
@pytest.fixture(autouse=True)
def _isolate_audit_log(tmp_path, monkeypatch):
    monkeypatch.setenv("MYPROJECT_PATCHES_PATH", str(tmp_path / "patches.jsonl"))
```

The autouse fixture routes every test's audit log into pytest's `tmp_path`. Tests that specifically want to verify path derivation (e.g., "what does `_audit_log_path_for` return for a canonical-path connection?") `monkeypatch.delenv("MYPROJECT_PATCHES_PATH")` to clear the override.

**What this gives you:** every test has its own audit log, deleted at test teardown. The canonical `data/patches.jsonl` is never touched by tests. Migrated code paths that fire `patch_field` work transparently in test contexts.

**What to test about the primitives themselves:** the contract corners. Empty/whitespace `reason` raises. Non-canonical table raises. Multi-row key matches raises. Zero-row key matches raises. `apply=False` returns the diff without writing. `apply=True` writes to both DB and log. Old-equals-new is a no-op with no audit entry. The audit log contains the expected fields after a write. These are ~15 tests and they prevent every "we accidentally weakened the contract" regression.

### 74. Re-Derivation Hygiene

When a derivation rule changes — a new fallback added to the pipeline-tag map, a new threshold for the efficiency bucket, a new pattern in the anchor matcher — re-extracting against the new rule produces correct *canonical positions*. But anchor links (Mode 2 assignments pointing at specific anchors) are *not* cleared by re-extraction. The old `unknown` link from the previous classification survives, alongside the new `decoder-only` link.

This is a real failure mode. Coherence audits will show the same anchor over-saturated even after the fix lands, because the audit counts anchor *links*, not canonical position *truth*.

**Two disciplines that prevent it:**

1. **Per-bank anchor clearing on re-extract.** Before re-linking anchors for a model + bank, delete the existing links in that bank. Pseudocode:

   ```python
   def _link_anchors_for_bank(conn, model_id, bank, new_anchors):
       conn.execute("""
           DELETE FROM model_anchor
           WHERE model_id = ? AND anchor_id IN (
               SELECT anchor_id FROM anchor WHERE primary_bank = ?
           )
       """, (model_id, bank))
       for anchor in new_anchors:
           link(conn, model_id, anchor)
   ```

   This is a Mode 2 write (`model_anchor` is observation), so direct DELETE is correct — no audit log needed.

2. **One-shot cleanup when a rule landing pre-dates the clearing discipline.** If your fix lands before you adopt the per-bank clearing pattern, stale links from old extractions remain. The cleanup query: delete the stale anchor link from any model that *also* has a non-stale link in the same bank.

   ```sql
   DELETE FROM model_anchor
   WHERE anchor_id = <stale_anchor>
     AND model_id IN (
         SELECT model_id FROM model_anchor ma2
         JOIN anchor a2 ON a2.anchor_id = ma2.anchor_id
         WHERE a2.primary_bank = <bank>
           AND a2.anchor_id != <stale_anchor>
     );
   ```

   This is a one-shot, not a recurring pattern. Run it once; the per-bank clearing prevents recurrence going forward.

### 75. Deployment Gotchas by Platform

The architecture is platform-agnostic. The deployment isn't. The lessons that don't generalize:

**macOS launchd:**

- `launchctl load` / `launchctl bootstrap gui/$UID` from an SSH session returns exit code 134 (SIGABRT) on modern macOS. User LaunchAgents can only be activated from an Aqua (graphical) session. The workaround for "I need workers running right now over SSH" is `nohup ... &` with `disown` — the workers run detached but do not auto-restart on crash or survive reboot. To make them reboot-persistent, the plist must be loaded once from a GUI session (Screen Sharing into the machine, then run `launchctl load -w ...` in Terminal). After the first GUI-session load, the agent persists across reboots.
- `/tmp/` is cleared on reboot by default. Logs at `/tmp/<service>.log` survive runtime but die at reboot. Use `~/Library/Logs/<service>.log` for persistence.
- Bind-mounts to `/tmp/` (e.g., Docker `-v /tmp/foo:/etc/bar`) are silently broken after the next reboot because the host source disappears. Use durable paths (`~/<service>-config/`).
- The default Docker `restart` policy is `no`. After a reboot, containers don't come back. Set `--restart unless-stopped` for long-running services.

**Linux (systemd):**

- User services live in `~/.config/systemd/user/`. `systemctl --user enable --now <service>` works from SSH (no GUI restriction).
- `lingering` must be enabled (`loginctl enable-linger <user>`) for user services to survive logout. Without it, the service stops the moment the user's last login closes.
- Logs go to journald by default; `journalctl --user -u <service>` is the equivalent of `tail -f /var/log/<service>.log`.

**Both platforms:**

- `KeepAlive` / `Restart=on-failure` should distinguish "clean exit because queue is empty" (don't restart) from "crash mid-processing" (restart). On launchd, this is `KeepAlive = {Crashed: true, SuccessfulExit: false}`. On systemd, `Restart=on-failure`.
- The wrapper script (sync-and-reconcile) should be idempotent at every step so the periodic launchd/cron fire is safe regardless of state.

### 76. Pre-Change Snapshots (Complement to the Audit Log)

Section 67 covers backup of the *audit log itself*. This section covers a complementary discipline: before any structural change to canonical data (migration, backfill, bulk re-extraction), `cp` the canonical DB to `<dbname>.pre-<change-name>`. The audit log captures every change and is replayable, but a `cp` snapshot is faster to recover from than replaying the audit log line-by-line. The audit log is the *durable* source of truth; the `cp` snapshot is the *fast-recovery* source.

Two-tier discipline:

- **Pre-change `cp` snapshot**: 30 seconds of overhead, single-command recovery. Use for any change that touches >1% of rows or that you're about to authorize an LLM agent to execute.
- **Audit log + git-tracked archive (Section 67)**: durable, replayable, captures provenance. Always present.

The `cp` snapshot goes in the same directory as the canonical DB. Naming: `<dbname>.pre-<reason>` (e.g., `network.db.pre-backfill`). Keep one. Delete when the next change starts (and a new pre-snapshot is made).

### 77. The Plist Path Discipline

Worker plists / systemd units hardcode paths: the Python interpreter, the repo root, the working directory. Two patterns that break:

- **Path drift**: `/Users/rohan/...` vs `/Users/rohanvinaik/...` — easy to introduce by copying a plist from documentation. Verify by `launchctl print` after install.
- **venv symlink fragility**: `.venv/bin/python` may be a symlink to a system Python (e.g., miniconda). If the system Python is upgraded or relocated, the symlink breaks silently — the next scheduled fire fails with no obvious symptom except an empty log. Verify with `ls -la .venv/bin/python` periodically; consider real venvs (not symlinks) for production plists.

---

## Part XV — The "Drop Into a New Project" Checklist

If a fresh LLM instance encounters this document for the first time and is asked to apply it to a new project, the following order minimizes discovery-by-bug-hunting:

1. **Read Parts I-VI** to understand the architectural target. Identify the join key tuple, the bi-modal split (or its absence), and the bank vocabulary you'll need (Section 61's checklist).

2. **Read Part XIV (this part)** before writing any code. The implementation lessons are not optional polish — they are gaps the doctrine sections leave open by design (the doctrine is platform-agnostic; implementation isn't).

3. **Read Appendix D** for canonical Python implementations of the primitives (`patch_field`, `insert_canonical`, `ensure_anchor`, `reconcile_file`, `reconcile_items`). Use these directly; do not re-derive from the doctrine descriptions.

4. **Write the audit-log primitives first**, with tests (Section 73 pattern). The audit log infrastructure is the foundation; everything else depends on it.

5. **Then the reconciler**, with the `reconciler_processed` table. Both `reconcile_file` and `reconcile_items` (Section 9).

6. **Then the coherence audit**, with the menu from Section 44. Read-only, runs as a CLI / scheduled job.

7. **Then deployment**: wrapper script (Section 49 template), launchd / systemd units, sync routine.

8. **Then the domain-specific layer**: bank derivations, anchor matchers, extraction pipeline. By this point the infrastructure under it is solid and any extraction bug is provably an extraction-layer bug, not infrastructure flakiness.

9. **Only at the end**: migrate any pre-existing legacy code into the audited path (Section 72).

The biggest mistake to avoid: starting from the extraction pipeline (the visible, business-logic-feeling part) and trying to bolt audit logging onto it later. The audit log is foundational; every other layer's correctness assumes it. Build it first.

---

## Appendix A — Tooling Map

A reference for which tool implements which discipline. Adapt to your stack:

| Discipline | Implementation file |
|---|---|
| Audit-log single-field patch | `<project>/src/<pkg>/admin.py::patch_field` |
| Audit log location | `data/patches.jsonl` (active); `data/patches-archive/patches.archive.jsonl.gz` (rotated) |
| Distributed JSONL emit | `<project>/src/<pkg>/ingestion/<worker>.py` (writes to `data/incoming/<host>/`) |
| Reconciler | `<project>/src/<pkg>/ingestion/reconciler.py` (idempotent via `reconciler_processed` table) |
| Per-host sync | `scripts/<project>-sync-and-reconcile.sh` (rsync + reconcile per host) |
| Pre-LLM regex extractor | `<project>/src/<pkg>/ingestion/features.py` |
| Anchor vocabulary | `<project>/src/<pkg>/banks/__init__.py::BOOTSTRAP_ANCHORS` |
| Deterministic bank derivation | `<project>/src/<pkg>/banks/derive.py` |
| Anchor matcher | `<project>/src/<pkg>/banks/anchor_match.py` |
| Lineage / typed graph | `<project>/src/<pkg>/lineage/{makers.py,relations.py,anchors.py,ops.py}` |
| Auto-expand proposals | `<project>/src/<pkg>/lineage/expand.py` (writes to a staging table) |
| User preference profile | `data/<finder>/personal_profile.md` |
| Code-side filters in sync with profile | `<project>/src/<pkg>/analysis/<finder>.py::POSITIVE_TIER / NEGATIVE_TIER / HARD_CONSTRAINTS` |
| Comp matrix authoring | `metadata.vibe_line_analog` field on the canonical record |
| Comp matrix integration | `scripts/vibe_line_matrix.py` (matrix-derived price) |
| Comp pollution sieves | `scripts/coherence.py::PART_MARKERS, ACCESSORY_MARKERS, MSRP_FLOORS` |
| Worker launchd plists | `scripts/com.<project>.<worker>.plist` |
| Daily sync launchd plist | `scripts/com.<project>.sync.plist` |
| Coherence audit | A periodic script that emits a health report to `data/coherence-audit/<date>.md` |

---

## Appendix B — Naming Conventions

Conventions that keep the architecture readable:

- **JSONL emit files**: `data/incoming/<host>/<worker>_<YYYY-MM-DD>.jsonl`
- **Processed JSONL archive**: `data/processed/<host>/<worker>_<YYYY-MM-DD>.jsonl`
- **Audit log**: `data/patches.jsonl` (active); `data/patches-archive/patches.archive.jsonl.gz` (rotated)
- **Cache subdirectories**: `data/<source>_cache/` (HTML), `data/image_cache/<sha[0:2]>/<sha[2:4]>/<sha>.<ext>` (content-addressable images)
- **Worker state**: `<worker>_crawl_state` table on the worker's local DB (NOT the hub's canonical DB)
- **Reconciler state**: `reconciler_processed` table on the hub's canonical DB
- **Launchd label**: `com.<project>.<worker>` (e.g., `com.pocketwatchdb.crawl`)
- **Plist path**: `scripts/com.<project>.<worker>.plist` (committable); `~/Library/LaunchAgents/com.<project>.<worker>.plist` (active)
- **Anchor labels**: lowercase, underscored, prefixed by primary bank when ambiguous (`movement_quality.railroad_grade_chronometer`)
- **Bank table**: `bank_score` with one column per bank, plus `t_<bank>` for ternary quantization
- **Canonical-source field**: `source_url` on every observation row; `reason` on every audit-log patch entry

---

## Appendix C — Decision Reference

Quick reference for which discipline to apply when:

| Situation | Discipline |
|---|---|
| New canonical entity needs to be added | Run the entity-add workflow; ensure `vibe_line_analog` populated if comps are thin |
| Existing canonical attribute needs to change | `patch_field` dry-run first; show diff; commit with sourced reason |
| New worker needs to be added | Add to hub-and-spoke topology; emit JSONL to `data/incoming/<host>/`; never direct-write canonical |
| High-cadence observation worker needs direct write | Document in CLAUDE.md as a named sanctioned exception with justification |
| New concept in the domain doesn't fit existing banks | Try existing first; if genuinely orthogonal, propose new bank in ARCHITECTURE.md before code |
| New named concept fits existing banks | Add as anchor with primary-bank assignment + bank coordinates |
| Vocabulary appears to be drifting (near-duplicate anchors) | Run anchor edit-distance clustering audit; merge duplicates via `patch_field` |
| Recommender starts surfacing irrelevant items | Run calibration benchmark; if calibration items drop tier, restore weights or update profile |
| Recommender's outputs disagree with user's stated preferences | Update `personal_profile.md` first; then sync code-side filters; then re-test |
| Pricing engine returns weird numbers | Check vibe-line matrix corroboration; check comp-pollution sieves; check MSRP floors |
| Bank score looks wrong | `--explain` the derivation; check inputs, rule, thresholds; fix the lowest-level wrong thing |
| Reconciler has been silent for days | Check rsync logs; check hostname casing; check worker → hub connectivity |
| Audit log is getting large | Rotate via the rotation script (merge-on-rotate is idempotent on empty) |
| Need to onboard a new worker host | Rsync code + .venv; install launchd plist; verify with `--plan-only` / `--status` flag |

---

## Appendix D — Implementation Reference

Canonical Python implementations of the primitives described in Parts II-III. These are not pseudo-code; they are working starting points. Adapt the table names, column names, and `CANONICAL_TABLES` set to your domain. Test patterns in Section 73.

### D.1 — `patch_field`

```python
import json, os, sqlite3
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

CANONICAL_TABLES: frozenset[str] = frozenset({"entity", "entity_attribute",
                                              "anchor", "typed_relation"})
DEFAULT_AUDIT_LOG_PATH = Path(__file__).resolve().parents[2] / "data" / "patches.jsonl"
_PATCHES_PATH_ENV = "MYPROJECT_PATCHES_PATH"


class PatchError(ValueError):
    """Raised when a patch_field call violates its contract."""


@dataclass(frozen=True)
class PatchResult:
    table: str
    key: dict[str, Any]
    field: str
    old_value: Any
    new_value: Any
    reason: str
    applied: bool
    audit_log_path: Path
    unchanged: bool = False


def _connection_main_path(conn: sqlite3.Connection) -> str | None:
    for row in conn.execute("PRAGMA database_list"):
        if row[1] == "main":
            return row[2] or None
    return None


def _audit_log_path_for(conn: sqlite3.Connection) -> Path:
    if override := os.environ.get(_PATCHES_PATH_ENV):
        return Path(override)
    main_path = _connection_main_path(conn)
    if not main_path:
        raise PatchError(
            "Cannot derive audit log path for in-memory connection; "
            f"set {_PATCHES_PATH_ENV} or pass audit_log_path explicitly."
        )
    db_path = Path(main_path).resolve()
    if db_path == CANONICAL_DB_PATH.resolve():  # noqa: F821 — your project's path
        return DEFAULT_AUDIT_LOG_PATH
    return db_path.parent / "patches.jsonl"


def _table_columns(conn: sqlite3.Connection, table: str) -> set[str]:
    return {row[1] for row in conn.execute(f"PRAGMA table_info({table})")}


def patch_field(
    table: str, key: dict[str, Any], field: str, value: Any, reason: str,
    *, apply: bool = False, conn: sqlite3.Connection,
    audit_log_path: Path | None = None,
) -> PatchResult:
    """Patch a single field on a single canonical row, with audit logging.

    See Section 8 for the contract. Default is dry-run; apply=True writes
    and appends to the audit log inside the caller's transaction.
    """
    if not isinstance(reason, str) or not reason.strip():
        raise PatchError("reason must be a non-empty string")
    if table not in CANONICAL_TABLES:
        raise PatchError(f"table {table!r} is not canonical")
    if not isinstance(key, dict) or not key:
        raise PatchError("key must be a non-empty dict")
    cols = _table_columns(conn, table)
    if not cols:
        raise PatchError(f"table {table!r} does not exist")
    if field not in cols:
        raise PatchError(f"field {field!r} is not a column on {table}")
    if field in key:
        raise PatchError(f"field {field!r} is a key column; cannot rewrite identity")
    for c in key:
        if c not in cols:
            raise PatchError(f"key column {c!r} is not on {table}")

    where = " AND ".join(f'"{c}" = ?' for c in key)
    n = int(conn.execute(
        f'SELECT COUNT(*) FROM "{table}" WHERE {where}', tuple(key.values())
    ).fetchone()[0])
    if n == 0:
        raise PatchError(f"no row in {table} matches key {key}")
    if n > 1:
        raise PatchError(f"key {key} matches {n} rows; must be unique")

    row = conn.execute(
        f'SELECT "{field}" FROM "{table}" WHERE {where}', tuple(key.values())
    ).fetchone()
    old_value = row[0]

    log_path = audit_log_path or _audit_log_path_for(conn)

    if old_value == value:
        return PatchResult(table, dict(key), field, old_value, value,
                           reason, applied=False, audit_log_path=log_path,
                           unchanged=True)
    if not apply:
        return PatchResult(table, dict(key), field, old_value, value,
                           reason, applied=False, audit_log_path=log_path)

    conn.execute(
        f'UPDATE "{table}" SET "{field}" = ? WHERE {where}',
        (value, *key.values()),
    )
    entry = {
        "ts": datetime.now(timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z"),
        "table": table, "field": field, "key": dict(key),
        "old_value": old_value, "new_value": value, "reason": reason.strip(),
    }
    log_path.parent.mkdir(parents=True, exist_ok=True)
    with log_path.open("a", encoding="utf-8") as f:
        f.write(json.dumps(entry, default=str, ensure_ascii=False) + "\n")
    return PatchResult(table, dict(key), field, old_value, value, reason,
                       applied=True, audit_log_path=log_path)
```

### D.2 — `insert_canonical`

```python
@dataclass(frozen=True)
class InsertResult:
    table: str
    row: dict[str, Any]
    reason: str
    inserted: bool
    audit_log_path: Path


def _required_pk_columns(conn: sqlite3.Connection, table: str) -> list[str]:
    """Return PK columns the caller must supply (excludes auto-INTEGER PKs)."""
    rows = list(conn.execute(f"PRAGMA table_info({table})"))
    pk = [(int(r[5]), r[1], str(r[2]).upper()) for r in rows if int(r[5]) > 0]
    pk.sort()
    if len(pk) == 1 and pk[0][2].startswith("INTEGER"):
        return []  # ROWID alias; auto-assigned
    return [name for _, name, _ in pk]


def insert_canonical(
    table: str, row: dict[str, Any], reason: str,
    *, apply: bool = False, conn: sqlite3.Connection,
    audit_log_path: Path | None = None,
) -> InsertResult:
    """Insert a new canonical row with audit logging.

    Errors on duplicate PK. Idempotency on re-emit is the reconciler's job.
    """
    if not isinstance(reason, str) or not reason.strip():
        raise PatchError("reason must be a non-empty string")
    if table not in CANONICAL_TABLES:
        raise PatchError(f"table {table!r} is not canonical")
    if not isinstance(row, dict) or not row:
        raise PatchError("row must be a non-empty dict")
    cols = _table_columns(conn, table)
    if not cols:
        raise PatchError(f"table {table!r} does not exist")
    for c in row:
        if c not in cols:
            raise PatchError(f"column {c!r} is not on {table}")

    required_pk = _required_pk_columns(conn, table)
    missing = [c for c in required_pk if c not in row]
    if missing:
        raise PatchError(f"row is missing primary key columns: {missing}")
    if required_pk:
        pk_key = {c: row[c] for c in required_pk}
        where = " AND ".join(f'"{c}" = ?' for c in pk_key)
        if int(conn.execute(
            f'SELECT COUNT(*) FROM "{table}" WHERE {where}', tuple(pk_key.values())
        ).fetchone()[0]) > 0:
            raise PatchError(
                f"row with PK {pk_key} already exists; use patch_field for updates"
            )

    log_path = audit_log_path or _audit_log_path_for(conn)
    if not apply:
        return InsertResult(table, dict(row), reason,
                            inserted=False, audit_log_path=log_path)

    col_list = ", ".join(f'"{c}"' for c in row)
    placeholders = ", ".join("?" * len(row))
    conn.execute(
        f'INSERT INTO "{table}" ({col_list}) VALUES ({placeholders})',
        tuple(row.values()),
    )
    entry = {
        "ts": datetime.now(timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z"),
        "op": "insert", "table": table, "row": dict(row), "reason": reason.strip(),
    }
    log_path.parent.mkdir(parents=True, exist_ok=True)
    with log_path.open("a", encoding="utf-8") as f:
        f.write(json.dumps(entry, default=str, ensure_ascii=False) + "\n")
    return InsertResult(table, dict(row), reason,
                        inserted=True, audit_log_path=log_path)
```

### D.3 — `ensure_anchor`

```python
def ensure_anchor(
    conn: sqlite3.Connection, label: str, bank: str,
    *, source: str, reason: str, category: str = "",
    audit_log_path: Path | None = None,
) -> int:
    """Get-or-insert an anchor; audit-log on creation only.

    See Section 14. Returns the anchor_id (existing or newly assigned).
    Bank mismatch on an existing anchor logs a warning and keeps the
    original — never silently reassigns.
    """
    if not isinstance(label, str) or not label:
        raise PatchError("label must be a non-empty string")
    row = conn.execute(
        "SELECT anchor_id, primary_bank FROM anchor WHERE label = ?", (label,)
    ).fetchone()
    if row is not None:
        existing_id, existing_bank = row[0], row[1]
        if existing_bank != bank:
            import logging
            logging.getLogger(__name__).warning(
                "Anchor %r already in bank %r; ignoring reassignment to %r",
                label, existing_bank, bank,
            )
        return int(existing_id)
    insert_canonical(
        "anchor",
        {"label": label, "primary_bank": bank, "category": category, "source": source},
        reason=reason, apply=True, conn=conn, audit_log_path=audit_log_path,
    )
    new_row = conn.execute(
        "SELECT anchor_id FROM anchor WHERE label = ?", (label,)
    ).fetchone()
    return int(new_row[0])
```

### D.4 — `reconcile_file` and `reconcile_items`

```python
import hashlib
from dataclasses import dataclass, field as dc_field
from typing import Iterator


_RECONCILER_SCHEMA = """
CREATE TABLE IF NOT EXISTS reconciler_processed (
    line_hash    TEXT PRIMARY KEY,
    source_file  TEXT,
    processed_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_reconciler_source
    ON reconciler_processed(source_file);
"""


@dataclass
class ReconcileStats:
    file: str
    lines_seen: int = 0
    lines_skipped_processed: int = 0
    lines_skipped_malformed: int = 0
    inserts: int = 0
    patches: int = 0
    unchanged: int = 0
    errors: list[str] = dc_field(default_factory=list)


def ensure_reconciler_schema(conn: sqlite3.Connection) -> None:
    conn.executescript(_RECONCILER_SCHEMA)


def _line_hash(raw: bytes) -> str:
    return hashlib.sha256(raw).hexdigest()[:32]


def _validate_item(item: Any) -> str | None:
    if not isinstance(item, dict):
        return "not a dict"
    if not isinstance(item.get("table"), str) or item["table"] not in CANONICAL_TABLES:
        return f"table {item.get('table')!r} not canonical"
    if item.get("op", "upsert") not in {"upsert", "insert", "patch"}:
        return f"unknown op {item.get('op')!r}"
    if not isinstance(item.get("key"), dict) or not item["key"]:
        return "missing or invalid 'key'"
    if not isinstance(item.get("row"), dict):
        return "missing or invalid 'row'"
    return None


def _build_reason(item: dict) -> str:
    parts = ["reconciler"]
    if h := item.get("host"): parts.append(f"host={h}")
    if u := item.get("source_url"): parts.append(f"src={u}")
    if t := item.get("captured_at"): parts.append(f"captured_at={t}")
    return "; ".join(parts)


def _reconcile_one(
    conn, table, key, row, op, reason, apply, stats, audit_log_path,
) -> None:
    where = " AND ".join(f'"{c}" = ?' for c in key)
    exists = conn.execute(
        f'SELECT 1 FROM "{table}" WHERE {where}', tuple(key.values())
    ).fetchone()
    if not exists:
        if op == "patch":
            raise PatchError(f"op='patch' but no row in {table} matches key {key}")
        payload = dict(row)
        for c, v in key.items():
            payload.setdefault(c, v)
        insert_canonical(table, payload, reason=reason, apply=apply,
                         conn=conn, audit_log_path=audit_log_path)
        stats.inserts += 1
        return
    changed = 0
    for col, new_val in row.items():
        if col in key:
            continue
        result = patch_field(table, key=key, field=col, value=new_val,
                             reason=reason, apply=apply, conn=conn,
                             audit_log_path=audit_log_path)
        if not result.unchanged:
            changed += 1
    stats.patches += 1 if changed > 0 else 0
    stats.unchanged += 1 if changed == 0 else 0


def reconcile_file(
    path: Path, conn: sqlite3.Connection,
    *, apply: bool = False, audit_log_path: Path | None = None,
) -> ReconcileStats:
    """File-based reconciler with line-hash idempotency."""
    ensure_reconciler_schema(conn)
    stats = ReconcileStats(file=str(path))
    with path.open("rb") as f:
        for line_no, raw in enumerate(f, start=1):
            if not raw.strip():
                continue
            stats.lines_seen += 1
            h = _line_hash(raw)
            if conn.execute(
                "SELECT 1 FROM reconciler_processed WHERE line_hash = ?", (h,)
            ).fetchone():
                stats.lines_skipped_processed += 1
                continue
            try:
                item = json.loads(raw.decode("utf-8"))
            except json.JSONDecodeError as e:
                stats.lines_skipped_malformed += 1
                stats.errors.append(f"line {line_no}: JSON decode: {e}")
                continue
            if err := _validate_item(item):
                stats.lines_skipped_malformed += 1
                stats.errors.append(f"line {line_no}: {err}")
                continue
            try:
                _reconcile_one(
                    conn, item["table"], item["key"], item["row"],
                    item.get("op", "upsert"), _build_reason(item),
                    apply, stats, audit_log_path,
                )
            except PatchError as e:
                stats.errors.append(f"line {line_no}: {e}")
                continue
            if apply:
                conn.execute(
                    "INSERT OR IGNORE INTO reconciler_processed "
                    "(line_hash, source_file, processed_at) VALUES (?, ?, ?)",
                    (h, path.name,
                     datetime.now(timezone.utc).isoformat(timespec="seconds")
                        .replace("+00:00", "Z")),
                )
    return stats


def reconcile_items(
    items: list[dict[str, Any]], conn: sqlite3.Connection,
    *, apply: bool = False, audit_log_path: Path | None = None,
    source_label: str = "in_process",
) -> ReconcileStats:
    """In-memory reconciler. No line-hash idempotency (no file)."""
    stats = ReconcileStats(file=source_label)
    for idx, item in enumerate(items, start=1):
        stats.lines_seen += 1
        if err := _validate_item(item):
            stats.lines_skipped_malformed += 1
            stats.errors.append(f"item {idx}: {err}")
            continue
        reason = (_build_reason(item)
                  if any(item.get(k) for k in ("host", "source_url", "captured_at"))
                  else f"reconciler ({source_label})")
        try:
            _reconcile_one(
                conn, item["table"], item["key"], item["row"],
                item.get("op", "upsert"), reason,
                apply, stats, audit_log_path,
            )
        except PatchError as e:
            stats.errors.append(f"item {idx}: {e}")
            continue
    return stats
```

### D.5 — Audit log rotation

```python
import gzip


def rotate_audit_log(
    path: Path | None = None,
    *, max_bytes: int = 100_000_000,
    archive_dir: Path | None = None,
) -> Path | None:
    """Rotate when active log exceeds max_bytes. Appends-into-existing-archive
    (gzip member concatenation). Returns archive path on rotation, None otherwise.
    """
    p = path or DEFAULT_AUDIT_LOG_PATH
    if not p.exists():
        return None
    size = p.stat().st_size
    if size == 0 or size < max_bytes:
        return None

    archive_parent = archive_dir or (p.parent / "patches-archive")
    archive_parent.mkdir(parents=True, exist_ok=True)
    archive_path = archive_parent / "patches.archive.jsonl.gz"

    existing: bytes = b""
    if archive_path.exists():
        with gzip.open(archive_path, "rb") as gz_in:
            existing = gz_in.read()

    new_content = p.read_bytes()
    if not new_content.endswith(b"\n"):
        new_content += b"\n"

    with gzip.open(archive_path, "wb") as gz_out:
        if existing:
            if not existing.endswith(b"\n"):
                existing += b"\n"
            gz_out.write(existing)
        gz_out.write(new_content)

    p.write_bytes(b"")
    return archive_path
```

### D.6 — Test fixture (pytest)

```python
# tests/conftest.py
import pytest


@pytest.fixture(autouse=True)
def _isolate_audit_log(tmp_path, monkeypatch):
    """Every test gets its own audit log; canonical data/patches.jsonl never touched."""
    monkeypatch.setenv("MYPROJECT_PATCHES_PATH", str(tmp_path / "patches.jsonl"))
```

That's the full primitive set. Sections 73, 74, and 75 cover what to do with these under test, re-derivation, and platform-specific deployment.

---

## See Also

- `STRUCTURED_WEB_KNOWLEDGE_EXTRACTION.md` — the companion document covering the one-shot extraction pipeline that fills a fresh database. This document covers what happens after.
- `DATA_GEOMETRY_ARCHITECTURE.md` — the underlying patterns referenced as "Pattern N" throughout, including signed ternary algebra, two-layer graphs, and shadow ledgers.
- `SEMIOTICS_OF_COMMUNICATION.md` — the audience-positioning discipline that grounds the vibe-profile pattern in a broader theory of expressive coding.
- Sparse Wiki Grounding (`reports/ARCHITECTURE_DEEP_DIVE.md`) — the theoretical substrate for zero-state-as-query-mode and the two-layer graph.
- The implementations: PocketWatchDB, destash, LensDB, ModelAtlas, MentalAtlas — five domain instantiations of the same architecture.
