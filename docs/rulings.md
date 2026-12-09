# Rulings

Rohan's words on work in this repository, verbatim and dated. His words are the specification; a summary of them is a
reference, never a premise. Newest entries are appended at the end of their section.

## papers/Core Documents: the cybernetics thesis chapter

**2026-12-09, the statement and the request.** After a session reading the SquishOS clearinghouse ("the cybernetic
brain"), its specs and its source theses, Rohan:

> Good. The core thing I wanted to work on was articulating the core idea of cybernetics, specifically cybernetics as a
> field in general and how I apply it, more specifically how my "specification complexity" work is a core missing element
> that makes cybernetics a much more effective and useful/workable system, measures and balances how to measure and
> implement 2nd order cybernetics regulation and control systems through work like "significance weighting" and my
> coherence work in general, and essentially how this is a coherent thesis for how, in the modern day, with LLMs and
> neural nets in vogue, cybernetics approaches like this (and my general approach from the whole soviet science document)
> offer a useful, powerful means of building distributed, structural intelligence that is observable and determinisitc and
> a reflection of my overall approach to information theory and machine intelligence.
>
> I want you to use sub-agents to read and understand everything you need, and follow the workflow outlined in
> '/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/LLM_WORKFLOW/VOICE_MATCHED_EXPOSITION' to write
> up a whole thesis document/chapter in '/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents', to fit
> the general idea of what the documents there are trying to accomplish

The request he was answering ("Good.") was the lead's report of the cybernetic brain; that session's words are recorded
in `~/Projects/SquishOS/docs/rulings.md` (fleet section) and `~/Projects/SquishOS/docs/NEW_IDEAS.md` ("The fleet as a
control plant", "Specialization").

**The statement's moves, in his order** (the lead's list, for the outline to follow; his words are above):

1. the core idea of cybernetics, as a field in general;
2. how he applies it;
3. specification complexity as a core missing element that makes cybernetics effective and workable;
4. which measures and balances how to measure and implement second-order cybernetic regulation and control;
5. through significance weighting and his coherence work in general;
6. a coherent thesis: with LLMs and neural nets in vogue, cybernetics approaches like this, and the approach of the
   Soviet-science document, are a useful, powerful means of building distributed, structural intelligence that is
   observable and deterministic;
7. a reflection of his overall approach to information theory and machine intelligence.

**2026-12-09, "2nd order cybernetics".** Asked which sense the chapter builds on (von Foerster's observer inside the
system; the SquishOS second loop, Ashby's ultrastability and his developmental loop, that regulates the controller's own
regulation; or both), he chose "Both, joined", the option worded: "Second-order means the system observing and
regulating its own regulation: von Foerster's observer-in-the-loop, made workable by your second loop, with the guard (a
controller can't teach itself) as the join."

**2026-12-09, the question list: answer from his sources, not by asking.** Shown a list of 14 questions after the
draft, he asked: "These are a lot of questions. Does this require me to rule on them, or are they answerable from
things i've said before and/or in other projects in my prompts, or in my theses?" Shown that twelve are settled by the
workflow guide's own rules (§17 each source's status in its own setting, §18 manuscript versions, §20 code over a
lagging thesis), his earlier rulings and the first run's precedent, and the remaining two are the lead's calls, he
answered: "Yes". Applied: the σ-cybernetics link stated as his thesis from his 2026-12-09 statement; the July 2026
Specification Complexity manuscript followed; Axiom 3 read as developmental with the Writeup's wording beside it; each
source's status given in its own setting (H¹ = 0, the Computational Noether theorem, the Pesin band-rate result);
what the code builds stated where a thesis lags it; both TriageGeist objects named as the project names them;
constructed examples kept and marked; quotations of him attributed to "the operator", SquishOS's own word, and
fewer of them by role.

**2026-12-09, the boundary of that ruling.** Asked, for a slot that holds one status (e.g. the closing table's Status
cell for H¹ = 0) where his sources disagree, whether to list every source's status or ask him: "Ask please". So: a
discrepancy his sources settle is settled from them; where a single-status slot must take one of his sources'
disagreeing statuses, he is asked.

**2026-12-09, two single-status cells.** Asked for the closing table's status of `bridge_curvature_bound` (SW: an
ASSERTED Lean target; GSE_CORE_THESIS: "proved (Lean; closed 2026-08-24, audited 2026-08-26)"), he chose "Proved (GSE
thesis)": the later record governs and SW's "asserted" is the older label. Asked for H¹ = 0 (the COEC foundations'
Theorem 10.2 with a one-sentence proof; the Thesis's "could signal"; the roadmap's Lean proof of the gluing lemma, a
different statement), he chose "Stated, with proof": the foundations' theorem and its proof, not machine-checked.

**2026-12-09, professionalism: informal sources are context, not citations.** "I'd like a quick professionalism pass. It
should read properly, like a textbook chapter. It's mostly good, but it does things like cite internal documentation
that is informal, like the soviet science one. That was mostly for context and/or ideation, not, gathering ideas to
cite, not to literally cite it directly." Asked three questions, he chose: his conversational words from the rulings
log, "Absorb, don't quote" (state them as the design's requirements in the chapter's own prose; no quotation of chat,
no "he said"); the build-process provenance (Codex, the lead, his approvals, idea-log entries, consult and audit
scratch files), "Remove it" (the clearinghouse presented as a designed system cited to its specification as a
document); citations, "As proposed": cite the formal works only (Specification Complexity, Understanding as
Constrained Resolution, Significance-Weighting, What an <Object> Is, the COEC Thesis and Foundations, Ephemeris, The
Story of Stories) and the field's literature; describe the built systems (Detective, Homeostat, TrialLedger,
Regenesis, the clearinghouse) as systems, without quoting their READMEs, docstrings or internal design docs.

**2026-12-09, the rewrite and the guide.** After reading the committed chapter, Rohan:

> I tried to get another agent to do the same thing for another element of my work, but it really didn't seem to get the
> whole "like a textbook or thesis chapter" thing. It's kind of a mess. It facially follows the correct format,  but it
> WAY over-fits to the random scratch notes and projects I based it off. I'd like you to read the workflow document
> guiding it ('/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/LLM_WORKFLOW/VOICE_MATCHED_EXPOSITION/VOICE_MATCHED_EXPOSITION.md'),
> the thing it produced ('/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/THE_REGULATORS_MODEL.md'),
> then both (1) figure out how to rewrite this using the same sort of method as described to do it *properly* while also
> sounding and reading publication-ready, not like a rambling, half-crazed pile of notes no one could understand without
> reading every scratch note or paper I've written, and (2) improve the workflow document so it doesn't repeat such an
> issue?

And, on the voice profiler: "The voice profiler isn't broken, it's just incomplete with graceful degradation."

**2026-12-09, build status, and The Story of Stories.** Asked whether every build label (built, tested, live-observed,
not yet built) goes, the mechanism stated as design in the present tense, with only the mathematical labels (proved,
stated, conjectured) kept, shown §2.3's "The deficit's carry across a seat transfer is built, and tested with a runner
that delivers the files; a live check of the copy is not observed" against "The deficit is carried across a change of
seat, so that a transfer never resets it", Rohan:

> Oh lord, then yeah, I guess the STORY_OF_STORIES one needs to be rewritten properly as well. Yes, approve your
> question/suggestion, that's the better version and what I intended

**2026-12-09, measured results.** Asked whether a result found on data is kept only where the argument needs it,
stated plainly without its run history (the rule library's mean out-degree near one half against a maximum near ten,
which makes the depth paradox), and otherwise dropped (the small test of four narratives and three impersonal
processes, in the Regulators chapter's §4.1), Rohan: "Yes, that rule".

**2026-12-09, the ground for the Regulators rewrite.** Shown the ground (the chapter teaches one idea to a reader
without his repositories; his statement's order; the clearinghouse as a design, "the Captain" kept as a defined term,
the rest of the fleet out; the opening on a thermostat in the sun, returning above a heating vent as the observer in
its own plant, the load-300 case once in §2 as the design's own case; the build ledger, manuscripts, code identifiers,
audits, benchmarks and remarks on his papers out; the closing table's statuses proved, stated, conjectured), Rohan:
"Approve ground".

**2026-12-09, The Story of Stories: moves with no specified mechanism.** Shown the ground for rewriting *The Story of
Stories* (its opening half kept as the exemplar; source-as-subject citations, Lean and file names, the manuscript and
status paragraphs, the port's bug stories and the list of stories run out; §10 as the machinery stated as design; Table
5's status column out), and asked, for moves his statement describes that no source gives a mechanism for (the
cross-story inducer of "both not Y, so he dislikes Y"; connections between dimensions becoming explanatory rules),
whether (a) §10 presents every move as something the machinery does, or (b) §10 describes only what the sources give a
mechanism for, and the other moves stay in §3 and §11 as the account's moves, the page never saying the machinery lacks
them, Rohan: "(b), as recommended".
