# Run record: the cybernetics chapter, 2026-12-09

The second run of `VOICE_MATCHED_EXPOSITION.md`. The first run's record is `../run/ACTUAL_RUN_RECORD.md`. This record states
what the saved files show; where a figure comes from the lead's brief and is not in a saved file, it says so.

## Parameters

- Concept: cybernetics as a field and as he applies it; specification complexity as the element that makes cybernetic
  regulation workable; second-order regulation (both senses, joined by the guard) measured and implemented through
  significance weighting and his coherence work; structural, observable, deterministic intelligence against LLMs and
  neural nets; a reflection of his approach to information theory and machine intelligence (`OUTLINE.md`, first lines).
- His statement: verbatim and dated in `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/docs/rulings.md`, section
  "papers/Core Documents: the cybernetics thesis chapter" (the statement, its seven moves, and his answers of this run).
- Source corpus: eight reader bodies, one notes file each, in `/tmp/cybernetics_work/notes/` (not copied; see below):
  01_cybernetics_soviet_coec, 02_specification_complexity, 03_significance_ssl, 04_coherence, 05_squishos_brain,
  06_ephemeris_ansatz_kami, 07_structural_intelligence_vs_llms, 08_reference_construction. The first seven are source
  readers (`READER_COMMON.md`, `WRITER_BRIEF.md` step 4); the eighth reads the reference's construction and the voice rules
  (`WRITER_BRIEF.md` step 2).
- Reference: `object-ch1`, reused unchanged from the first run (no new reference). `VOICE_DATA_ROOT=/tmp/cybernetics_work/voicedata`
  (reference file `/tmp/cybernetics_work/voicedata/references/object-ch1.json`). Compatibility: "compatible"
  (`compat/compare.txt` line 3; line 85: `reference: object-ch1 domain=explanation register=formal compatibility=compatible support=59 rows`).
- Venue: `papers/Core Documents/THE_REGULATORS_MODEL.md`, top level, beside `STORY_OF_STORIES.md` (`OUTLINE.md`).
- Length: outline target about 22,000 words, stop if past 1.5x the reference chapter 1 (24,462 words) (`OUTLINE.md`).
  The committed chapter counts 24,205 words by `wc -w` at the time of this record.

## Catalog case and brief

- Catalog case id `rohan-statement-cybernetics-20261209`, admitted (as given in the lead's brief). Request and catalog copy:
  `voice/request.json`, `voice/source-cases-copy.json`.
- Brief status `partial`; reason codes in `voice/brief.json`: `attribution_pending`, `evidence_incompatible`. Exit code 1 and
  "rendered --review" are as given in the lead's brief; `voice/render.stdout` (not copied) shows `"state": "rendered"`,
  `"review": true`. The request's own review state is `pending`, reviewer `agent_proposed` (`voice/request.json`).

## The second reader

Gemini 4 Carbon, high effort, via Antigravity, because Codex's weekly window was 98% used (as given in the lead's brief).

- Pass one: 10 numbered findings (`agy/pass1.json`, response field; prompt `agy/prompt1.md`). Answers entered in `OUTLINE.md`
  ("Answers to the second reader's pass one"); the first outline is `OUTLINE.v1.md`.
- Pass two: 24 numbered findings (`agy/pass2.txt`; prompt `agy/prompt2.md`). Dispositions: `findings/G_gemini_pass2_dispositions.md`.

## The fidelity readers

Three readers, one per range of the v1 draft (`FIDELITY_COMMON.md`; the notes in `findings/`). Numbered items in each file:
A (lines 1-527) 13 (its header: "findings 1-9, 11-13 real"; no item 10 in the file); B (lines 528-1029) 16; C (1030-end) 11.
Total 40 numbered items. The writer's dispositions of them: `writer/DISPOSITIONS.md`.

## The voice comparison

One comparison, v1 against v2 (`voice/compare-v1-v2.txt`; status `partial`, compatibility `compatible`).

- Coverage: draft 1,032 sentences: 893 read, 20 partial, 119 unread (11.5% unread; the original: 945 sentences, 105 unread).
  Of the eight channels, only `claims` was read; `resolution`, `fold`, `graph`, `flags`, `mentions` and others read `unread`.
- Rows it informed: `len` 20.90 (v1) against 20.94 (v2); `len_sd` 11.77 against 12.10; `burst` 0.563 against 0.578. The
  comparison is between the two drafts. The reference figures given in the lead's brief (`len` 18.0, `len_sd` 8.9) are not in
  this file or in any other file copied here.
- `compat/compare.txt` is the compatibility check of two short probes (a, b), not a chapter comparison.

## What was done in response

Sentence splits (the scripts are in `/tmp/cybernetics_work/writer/`). Later re-measure within paragraphs, as given in the
lead's brief: mean 20.0 words, 2 sentences over 45; this figure is not in a copied file. The chapter's commits:

- `80f1a80` Core Documents: The Regulator's Model, cybernetics, specification and structural intelligence (voice-matched exposition run of 2026-12-09)
- `c8728fc` Core Documents: The Regulator's Model, his triage ruling applied; shorter sentences
- `8cc6d16` Core Documents: The Regulator's Model, two status rulings applied; consolidation built

## His rulings of this run

Not restated here: `rulings.md` (path above) holds them verbatim: "Both, joined"; the question-list ruling ("Yes"); the
boundary ("Ask please"); the two single-status cells.

## Not copied (in `/tmp/cybernetics_work/`)

- Reader notes: `notes/01_cybernetics_soviet_coec.md`, `notes/02_specification_complexity.md`, `notes/03_significance_ssl.md`,
  `notes/04_coherence.md`, `notes/05_squishos_brain.md`, `notes/06_ephemeris_ansatz_kami.md`,
  `notes/07_structural_intelligence_vs_llms.md`, `notes/08_reference_construction.md`.
- Draft versions: `writer/THE_REGULATORS_MODEL.v1.md` to `v5.md`; revision scripts `writer/revise*.py`, `v3*.py`, `v4*.py`, `split_list.py`.
- Also not copied: `voice/render.stdout`, `voice/statement.txt`, `voice/compare-v1-v2.err`, `agy/pass*.err`, `agy/pass2.json`,
  `compat/a.md`, `compat/b.md`, `voicedata/`.

## What the next run should do differently

(a) The lead asked 14 questions that his sources and the guide's own rules already settled. Check §17, §18 and §20 and his
prior rulings before asking; ask only for a single-status slot where his sources disagree (his ruling, "Ask please").

(b) A long-sentence script must split within paragraphs, not across headings. The lead's first script over-counted by 51.

(c) The fidelity readers found misattributions the writer made from notes: option text presented as his words
(`findings/A_lines_1-527.md` item 1), and Claude's or Codex's shapes presented as his (item 4: the equations are Codex's).
Brief the writer on provenance tiers explicitly.
