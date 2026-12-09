# Run record: *The Regulator's Model*, rewritten, 2026-12-09

The third run of `VOICE_MATCHED_EXPOSITION.md`, and the first under its §21 (rewriting a piece that already exists). The
lead's record, from the session. The scratch folder (`/tmp/regulators_rewrite/`: the original, the drafts, the revision
brief, the readers' replies) was lost when the machine went down on 2026-12-09; what follows states their substance.
The original is recoverable as `git show e3f06e5:"papers/Core Documents/THE_REGULATORS_MODEL.md"`.

## His words and rulings

All in `docs/rulings.md`, cybernetics section, 2026-12-09: the request ("it WAY over-fits to the random scratch notes
and projects I based it off"); "The voice profiler isn't broken, it's just incomplete with graceful degradation"; build
status stated as design, only mathematical labels kept; measured results only where the argument needs them; "Approve
ground".

## The diagnosis of the second run

The guide's §34 records it (D1 to D5): incidents from a session log handed to the writer as "his examples"; the rules
for handling sources surfacing as prose (at least 43 sentences with a source as subject, against none in chapter 1); every
check pulling toward the sources and none toward the reader; no ground; *The Story of Stories* used as a second model.

## The run

| Step | What happened | Commit |
|---|---|---|
| Guide | revised positive-first (Part I, the page; §3, two layers; §20, the ground; §21, rewriting; §25, status; §32, readers; §33, content checks); a worker, Sonnet | `7caabd5`, `433fdd2` |
| Ground | `GROUND.md`, approved ("Approve ground") | `72fde4f` |
| Writer | one worker, Sonnet, fresh context, from the ground; 23,213 → 19,727 words; source-as-subject sentences 66 → 0 real; status words 87 → 14, all ordinary uses | `7c9764f` |
| Readers | fidelity, outside, narrative, all Sonnet, read-only, in parallel | — |
| Revision | one worker, Sonnet, from the lead's 24-item brief; 19,727 → 17,805 words | `db2f54f` |
| Cells | two Table 1 cells brought within the three labels; a worker, Haiku | `dad5883` |
| Profile | one compare, original against final, against `object-ch1` (below) | — |

## The readers, and what was done

- **Fidelity.** 171 formulas compared, 163 identical, the other 8 exactly those the ground drops. Five status or scope
  slips: the bounded-bridge greedy guarantee lost the word conjecture; σ's row called a definition proved; σ as a
  formal measure of the gap lost its status; Ephemeris's path-coverage result lost its testbed; the coherence
  operators' common shape lost "not a theorem". All restored.
- **Outside.** It could state the thesis and the three answers. Its findings: Homeostat naming two things; the thesis
  stated without its limit (σ pins the decision functions, not the measured tables or the observable), and §8.3 calling
  the transport conjectured against Table 1's "stated"; "a fitted line" against "nothing is fitted"; the five-machine
  case told twice with different counts; H¹ = 0, the typed hole, the spine and other terms never explained; symbols with
  two meanings. All repaired; the thesis is stated, per his ruling, with its limit beside it in §3.5.
- **Narrative.** The spine reads as one account; the middle (§2.4, §4.1, §5, §6.2–§6.3, §7.5–§7.6) read as islands,
  announcements and claims followed by unneeded qualifications. Applied, except where the ground keeps the content: §4.1's
  falsifiability core, §3.2's "what sets σ apart", §7.5 and §7.6 (one case each), and the narrow-and-avoidable sentence
  on machine learning, which is his position.

Cut by the revision under the brief: the Computational Noether theorem (the chapter does not use it); Homeostat's second
operator and its meter (so *The Story of Stories* is no longer cited); TrialLedger's name (typed closure is described by
what it does); the exclusions and interlocks from §4.3's list.

## The profile

Run locally, at low priority, one compare at a time: the inputs, the 40 MB reference and the GSE checkout are on this
laptop, and the two compares had been running concurrently when the machine went down. The reference was checked first
with two short excerpts: `compatibility: compatible`, on both lines.

**Result** (2026-12-09; `compare` of the original, 23,213 words, against the final, 17,807, human output; status
`partial`, the tool degrading gracefully where a producer is absent). Coverage: the final's 816 sentences, 717 read, 3
partial, 96 unread (11.8 percent); of the channels only `claims` read. This time the GSE producer ran, so register
movement and assertion were measured; unread rows: `rare`, `jargon`, `ungrounded`, `threads`, `derivable_share`,
`pointers`, `entity_density`, `edge_density`, `node_pos`.

| Row | Original | Final | Chapter 1 (mean ± sd over 41 pieces) |
|---|---|---|---|
| words per sentence (`len`) | 19.40 | 18.89 | 17.98 ± 1.82 |
| its spread (`len_sd`) | 9.81 | 9.96 | 8.93 ± 1.18 |
| burstiness | 0.506 | 0.527 | 0.499 ± 0.060 |
| commas per sentence | 1.17 | 1.18 | 1.34 ± 0.28 |
| parentheses | 0.085 | 0.109 | 0.314 ± 0.100 |
| dashes | 0.0056 | 0.0012 | 0 |
| questions | 0.008 | 0.015 | 0.005 ± 0.025 |
| type-token ratio | 0.655 | 0.638 | 0.669 ± 0.023 |
| hapax share | 0.769 | 0.752 | 0.757 ± 0.024 |
| word length | 4.67 | 4.62 | 4.53 ± 0.13 |
| assertion | 0.928 | 0.919 | 0.933 ± 0.044 |
| register movement (`regdyn`) | 0.376 | 0.397 | 0.374 ± 0.059 |
| lift rate | 0.494 | 0.449 | 0.471 ± 0.033 |

**Read as a trade.** Sentence length, word length, dashes and hapax share moved toward chapter 1; every measured row
but the type-token ratio sits within one standard deviation of it. The type-token ratio fell about 1.3 sd below: the
chapter is shorter and keeps its exact terms (σ, the guard, the deficit) where they recur, a cost held and not revised
away. The question rate rose: its question sentences are the chapter's three-part question, stated in the Abstract,
The Question and the answer, two quoted questions in §3.2 and §8's opening on the thermostat; none is fired at the
reader, and the structure is the ground's. No revision follows from the profile.
