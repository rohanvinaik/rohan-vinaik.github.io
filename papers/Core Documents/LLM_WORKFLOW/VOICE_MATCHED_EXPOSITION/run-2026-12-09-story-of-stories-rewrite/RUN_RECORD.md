# Run record: *The Story of Stories*, rewritten, 2026-12-09

The fourth run of `VOICE_MATCHED_EXPOSITION.md`, under its §21 (rewriting a piece that already exists). The lead's
record, from the session. The scratch folder (`/tmp/sos_rewrite/`) was lost when the machine went down on 2026-12-09;
what follows states the substance of its briefs and the readers' replies. The original is recoverable as
`git show 597cda0:"papers/Core Documents/STORY_OF_STORIES.md"`.

## His words and rulings

His statement of 2026-12-08 is verbatim at the top of `~/resume/Pipeline/docs/story_engine/THESIS.md`. In
`docs/rulings.md`, 2026-12-09: "I guess the STORY_OF_STORIES one needs to be rewritten properly as well"; build status
stated as design; measured results only where the argument needs them; and, for moves his statement describes with no
specified mechanism, "(b), as recommended" (the machinery section describes only what the sources give a mechanism for;
the other moves stay in §3 and §11 as the account's moves, and the page never says the machinery lacks them).

## The run

| Step | What happened | Commit |
|---|---|---|
| Ground | `GROUND.md`, his ruling (b) applied | `f469000` |
| His move | the file moved from `main_theory/` to Core Documents, his move of 2026-12-08, committed unchanged | `597cda0` |
| Writer | one worker, Sonnet, fresh context; 22,435 → 20,702 words; source-subject sentences 91 → 0 real, abbreviation citations 89 → 0 outside parenthetical theorem citations; status words 30 → 8, all ordinary | `dd05960` |
| Readers | fidelity, outside, narrative, all Sonnet, read-only, in parallel | — |
| Revision | one worker, Sonnet, from the lead's 33-item brief; 20,702 → 18,546 words | `3fecf81` |
| Attribution | "truth is the integration of orthogonal wrongs" is his (H3 of `New_Work/NARRATIVE_MEANING.md`, which "refines Winston's plural-coherence"), not Winston's; the sentence now says so; a worker, Haiku | `67e3d9e` |
| Profile | one compare, original against final, against `object-ch1` (below) | — |

## The readers, and what was done

- **Fidelity.** 415 formulas compared, 412 identical, 3 dropped by the ground. Repaired: σ's robustness across policies
  marked "stated" (it is the framework's central open problem: conjectured); the bridge counterexample marked "proved"
  (stated: constructive, measured); the proved bridge bound restated in its real-number contraction form, with its
  holding for greedy promotion on a rule graph the conjecture; an untested prediction dropped; the frame cost law marked
  stated; "no policy is canonical" narrowed to the framework; the NML regret given to leading order; reverse learning
  given as a reading; the forgetting equivalence conjectured; the knee's cause kept to a dense genealogy.
- **Outside.** It could state the question and the answer. Its findings: "SC" as both a paper and a quantity; σ² in §1
  against σ from §4; a dozen letters with two meanings; Genesis, GSE, the controller, Homeostat's vocabulary and the
  grounding functional used before they are described; the depth paradox reading as a contradiction. Repaired: the paper
  is cited by title, symbols renamed per part, terms defined at first use or dropped, the paradox's step made explicit.
- **Narrative.** The opening half (§1–§3) reads as one account; from §4 the chapter became an exposition of the sources
  and a toolbox, the classics lover returning only at section ends. The revision lets his question drive §4–§11, opens §8
  and §9 on cases, carries one running case through §10, and moves the status apparatus to the closing table. Declined:
  cutting Detective from §3 ("the detective move" is his term, and he confirmed it means the project; it is now
  introduced for a stranger) and cutting Table 6 (the ground keeps it).

## The profile

Run locally, at low priority, one compare at a time, after the Regulators compare; the reference was checked as
compatible first.

**Result** (2026-12-09; `compare` of the original, 22,435 words, against the final, 18,570, human output; status
`partial`, the tool degrading gracefully where a producer is absent; reference `compatible`). Coverage: the final's
807 sentences, 701 read, 1 partial, 105 unread (13.0 percent); of the channels only `claims` read. Unread rows:
`rare`, `jargon`, `ungrounded`, `threads`, `derivable_share`, `pointers`, `entity_density`, `edge_density`, `node_pos`.

| Row | Original | Final | Chapter 1 (mean ± sd over 41 pieces) |
|---|---|---|---|
| words per sentence (`len`) | 19.24 | 18.39 | 17.98 ± 1.82 |
| its spread (`len_sd`) | 11.11 | 10.36 | 8.93 ± 1.18 |
| burstiness | 0.577 | 0.563 | 0.499 ± 0.060 |
| commas per sentence | 1.33 | 1.14 | 1.34 ± 0.28 |
| parentheses | 0.230 | 0.097 | 0.314 ± 0.100 |
| dashes | 0.0041 | 0.0087 | 0 |
| questions | 0.011 | 0.017 | 0.005 ± 0.025 |
| type-token ratio | 0.649 | 0.638 | 0.669 ± 0.023 |
| hapax share | 0.757 | 0.743 | 0.757 ± 0.024 |
| word length | 4.64 | 4.60 | 4.53 ± 0.13 |
| assertion | 0.921 | 0.903 | 0.933 ± 0.044 |
| register movement (`regdyn`) | 0.403 | 0.391 | 0.374 ± 0.059 |
| lift rate | 0.446 | 0.498 | 0.471 ± 0.033 |

**Read as a trade.** Sentence length, its spread and burstiness moved toward chapter 1, and register movement, assertion,
word length, commas and hapax share sit within one standard deviation of it. Parentheses fell well below chapter 1:
the per-sentence pointers into his papers were what the ground removed, a cost taken on purpose. The type-token ratio
is about 1.4 sd low, as in the companion chapter: the exact terms recur and stay. The dashes counted are the arrow
notation of role-frames (*Macbeth —kill→ Duncan*), not prose dashes. The question sentences are the chapter's own
question, Weaver's three questions, the Stalingrad objection, his "can we say that he loves tragedies?", two quoted
questions, and three section openings that put the question the section answers (§7 twice, §8's hand-off); none is
fired at the reader. No revision follows from the profile.
