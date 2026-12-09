# Common brief for every source reader (fixed form; your own brief adds the job and scope)

## 1. His words (Rohan, 2026-12-09, verbatim; also in ~/Projects/rohan-vinaik.github.io/docs/rulings.md)
> The core thing I wanted to work on was articulating the core idea of cybernetics, specifically cybernetics as a field in
> general and how I apply it, more specifically how my "specification complexity" work is a core missing element that
> makes cybernetics a much more effective and useful/workable system, measures and balances how to measure and implement
> 2nd order cybernetics regulation and control systems through work like "significance weighting" and my coherence work
> in general, and essentially how this is a coherent thesis for how, in the modern day, with LLMs and neural nets in vogue,
> cybernetics approaches like this (and my general approach from the whole soviet science document) offer a useful,
> powerful means of building distributed, structural intelligence that is observable and determinisitc and a reflection
> of my overall approach to information theory and machine intelligence.

## 2. The job (the lead's words)
A thesis chapter will be written from these notes by a separate writer. You are one SOURCE READER: read your body of
source WHOLE (not skimmed) and write ONE notes file. The notes are where the writer looks; the sources stay the
authority, so every item must carry `path:line`.

## 3. Scope
Read-only on every source. Write only your one notes file under /tmp/cybernetics_work/notes/. Never edit any paper,
code or doc of his ("Leave my papers" is a standing instruction). Do not write anywhere else.

## 4. Rulings that bear on the job (from the workflow guide, LLM_WORKFLOW/VOICE_MATCHED_EXPOSITION/VOICE_MATCHED_EXPOSITION.md §17-20)
- "Leave my papers, and I'm not super certain you know what those are saying in each paper. One is a complexity metric,
  the other is a learning theory, and I'm not sure they're saying the same exact thing in each situation."
  So: state each paper's quantity IN ITS OWN SETTING with its own conditions. Never reconcile or merge two papers'
  quantities; relate them only as far as the papers themselves do, quoting the words that do it.
- Status is never upgraded or downgraded: record each claim's status exactly as its source labels it (proved in Lean,
  machine-checked, asserted, measured, conjectured, designed, built, PROVISIONAL...). "My thesis work can sometimes drift
  behind implementation": where code is in your scope, say what is built and where, from the code.
- His terms are kept exactly as written (σ, σ_sem, κ, the guard, the residual, near miss, bulk and tail, certified ⊥,
  coherence, the Captain, ...). His project names are PascalCase.
- Where two copies or manuscripts of a source exist, find each, record path, date (file mtime / stated date) and how
  they differ on what you report; do not choose between them.

## 5. Constraints
- This work is classical/symbolic AI. "No ML" is the design, not a gap: never recommend or frame anything as a
  gradient-fit model.
- General knowledge about the field (e.g. Wiener, Ashby) may be added ONLY in a separate section headed
  "General knowledge (not from his sources)", each item with its canonical citation (author, title, year), no invented
  quotations, no page numbers you are not sure of.
- Do not write prose for the chapter, do not argue, do not evaluate the thesis. Extract.

## 6. Done means: the notes file exists and has these sections, in this order
1. Sources read: each path, its size, date, whether read whole (list any part not read and why).
2. Claims: numbered, each with `path:line`, the claim in the source's own words where short (quote) or a close
   paraphrase marked as such, and its STATUS as labelled.
3. Formulas: in LaTeX exactly as the source writes them, each with its conditions/definitions of symbols and `path:line`.
4. Examples: the examples the source uses to carry a mechanism, which are his own, and `path:line`.
5. What bears on each move of his statement (cybernetics as a field; how he applies it; specification complexity as the
   missing element; measuring/implementing second-order regulation and control; significance weighting and coherence;
   the modern-day thesis vs LLMs/neural nets; information theory and machine intelligence): short quoted passages with
   `path:line`. Write "nothing in this source" where that is true.
6. What the source leaves open (its own open questions, conjectures, honest limits), with `path:line`.
7. Terms: his coined terms used in this source, each with its definition as given and `path:line`.

## 7. Budget
Notes of roughly 3,000-7,000 words. Read whole; if a single file is too large to read whole (over ~150 KB), read its
table of contents and every section bearing on the moves, and list what you did not read.

## 8. Report form (your final message, facts only)
1. the notes file path and its word count; 2. sources read whole / in part; 3. anything you could not find;
4. questions for Rohan, each answerable in a line (only genuine ones: a term the sources leave unsettled, a version
conflict, a status the code and paper disagree on).
