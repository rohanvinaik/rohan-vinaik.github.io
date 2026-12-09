# Voice-Matched Exposition

A working method for writing an explanation of a core idea of Rohan's, from his own source material, in the register of a
reference text, using the SquishOS voice profiler as the thesis *What an \<object\> is* was written with it. It covers what
is fixed before any writing; who reads, who writes and who checks; how the voice tool is run, and what it can and cannot
tell the writer; where a second reader helps; and which mistakes this process has already made. The default reference is
chapter 1 of *What an \<object\> is* (the information-theory chapter). The default concept is the one the process was
first run on: the story of stories and the path to exact learning.

This document describes the **technique**, not one piece. The worked example (Part VIII) is one explanatory chapter of
about 20,000 words, but the same shape serves another concept, another reference text, or a piece a tenth the size.

---

> **CARDINAL RULE: His words are the specification, his papers are the authority, and the voice tool only informs.**
> What the piece explains is what he said it is, in his order. The formulas, theorem numbers and status labels come from
> the papers, opened and read, never from a note or a summary. The profiler tells the writer what a revision gains and
> what it costs. It never chooses a sentence.

---

## Part I — What this is for

### 1. The job

Rohan has a body of work (papers, a code base, a statement made in conversation) and wants one piece that **teaches** it:
the problem, how he breaks the problem down, the mathematics that matters, and how the parts form one account. It is
written in the register of a text he has already approved, and it sounds like his writing, not like a language model's.
His own description of the target, for the chapter this workflow grew from, is "explicative/demonstrative, not defensive
or self-justifying. Teaching, not arguing."

He has said he has many uses for the process. Two are named: writing a thesis or concept from source material to match
the tenor of a reference, and, repeated, this exact one: using the first chapter of the *\<object\>* thesis as the
reference, write an explanation of a core idea from his work.

### 2. The parameters a session sets

Fix these before anything is read or written. Each has the default this process was first run with.

| Parameter | What it is | Default from the first run |
|---|---|---|
| **The concept** | the idea the piece explains | the story of stories, and the path to exact learning |
| **His statement** | his own words saying what the concept is and how it should be explained | a statement of about 1,300 words (the fire, Beowulf, the ternary move), plus his request |
| **The source corpus** | the papers and code the math and the built facts come from | Specification Complexity, Semantic Specification Learning, Significance Weighting, the Regenesis code and its documents |
| **The reference text** | the text whose construction and register the piece mirrors | chapter 1 of *What an \<object\> is*, lines 37-1648 of `what_an_object_is.md` |
| **The voice sources** | his own located writing that sets how sentences are built, and any coauthored text that sets professional register | his explanatory notes in the voice catalog; Winston and Holmes, *Genesis Manifesto* |
| **The length** | the scale | roughly the reference's: about 24,500 words against which the result came to about 20,000. His words: "not 5 pages, not 100" |
| **The venue** | where the piece lives | `papers/Core Documents/main_theory/` of the site repository, one file |
| **The question list** | what only he can answer | collected during the run and asked once (Part V, §23) |

A shorter piece sets the same parameters smaller: one section of a thesis is a reference of one section, a statement of
a paragraph, a corpus of one paper. Nothing below depends on the size.

### 3. What it is not

- It is not a summary of his papers. The piece explains what he said the concept is; the papers supply its mathematics.
- It is not a defence. There is no critic in the piece, no priority claim, no hedging boilerplate, no "this is novel".
- It is not a paraphrase of the reference. The reference sets how the piece is built and how it sounds; the content is
  his concept.
- It is not a place to reconcile his papers (Part V, §17).

---

## Part II — The roles

### 4. The lead and the workers

The lead is the agent Rohan is talking to. It holds the conversation and his exact words, checks what comes back against
them, and **does not write the piece**. Writing that will be kept is written by a worker, briefed in the fixed form
(`~/Projects/SquishOS/ops/agents/reference/worker-brief.md`: his words, the job, scope, rulings, constraints, done means,
budget, report form). There is the lead, and there are workers; no worker manages another.

| Role | Count | Tier | Reads | Writes |
|---|---|---|---|---|
| Lead | 1 | the session | his words, every report | briefs, the rulings file, the question list |
| Source reader | one per body of source | middle (Sonnet) | its source, whole | one notes file |
| Writer | 1, a fresh context | middle, medium effort | his statement, the notes, the sources, the reference, the voice brief | the piece, one file |
| Second reader | 1 per pass | another model family, read-only | the outline or the draft, with the source facts it needs | findings, in the reply |
| Reviewer / reviser | as needed | middle | his words and the diff | findings, or a revision |

**Why readers are middle tier.** The deep reading of mathematics, conditions and status labels needs judgment beyond a
fixed prompt, so it is not rote work and does not go to the small tier. A reader that only copied text verbatim would.

**Why one writer.** One mind holds the whole piece: its opening and its close, its terms, which example carries which
mechanism. The orchestrated workflows of this folder fan a long paper out to many section writers after the ground is
fixed (`ORCHESTRATED_MULTI_AGENT_WORKFLOWS.md`). Here the piece is one chapter of one argument, and the cost of the seams is
higher than the saving. The labour that parallelizes is the reading, so that is what fans out.

**Why the writer has a fresh context.** The lead has been told, over a long conversation, more than the piece should
contain. Rohan's instruction for the first run was to hand the writing to a sub-agent "with a whole different context from
you from what I've written and explained", so the piece rests on his words and the sources, not on the lead's gloss of
them.

### 5. What a writer never does

A writer does not judge its own work, does not commit unless the brief says so, and does not touch another file. A
second reader and a reviewer judge. The lead checks against his words. Tests do not exist for prose; the checks in Part VII
stand in for them.

---

## Part III — Before anything is read or written

### 6. Save his words first, where the project keeps them

Before reading a source or writing a sentence, record his statement of the concept and his request **verbatim and
dated**, in the project's rulings file or the place the project keeps such text (for a project without one,
`docs/rulings.md`). Corrections he makes later are added there in his words, with the date.

His statement is the specification of what the piece explains. His request is the specification of how. A summary of
either is a reference, never a premise: the lead that works from its own account of what he said builds the lead's idea.
Where his statement and a paper differ in emphasis, his statement governs what the piece is about, and the papers govern
the math.

Give the statement a stable file the readers and the writer can open whole. In the first run it was kept as a plain-text
file beside the readers' notes, and in the project's story-engine documents (`~/resume/Pipeline/docs/story_engine/THESIS.md`,
top section), and the project's rulings file pointed to it (`~/resume/Pipeline/records/AUTHOR_CONTEXT.md`).

### 7. Read his statement as a sequence of moves

His statement is not only content. It is an example of how he builds an explanation, and the piece's order follows it.
Before outlining, list the statement's **moves, in his order**, each with the words that make it. The first run's list:

1. the forest and the fire (two readings, both correct, each more correct in its own semantic domain);
2. two stories telling the same thing are "both 'bigger' and 'separate'";
3. Beowulf as epic and as the tragedy of Grendel (plural lawful readings);
4. "what *can* you know about what this person likes?";
5. one story gives a minimal set to rule out; two give a ternary statement;
6. exceptions are tolerated without killing rules;
7. rules are promoted to fact with more information;
8. the path to exact learning.

An outline that opens elsewhere, reorders these, merges two operations his statement keeps apart, or drops a possibility
he names, has departed from him. The second reader's first pass (Part VI, §25) exists to catch exactly that, and in the
first run it did: the outline had opened on the classics lover and listed Stalingrad ahead of Beowulf, where his statement
leads with the fire.

### 8. Decide the reading of his own terms from his own projects

His terms are his projects first. "The detective move" in the first statement meant his **Detective** project: a test that
kills a surviving mutant distinguishes the target from a lawful rival, so that a specification is driven to completeness.
It did not mean Sherlock Holmes. He also uses the dog in the night-time for the same point, in *What an \<object\> is*. The
first draft read the phrase as a common word and wrote a paragraph around it.

So: for each term of his that could be a common word, search his own projects, theses and notes for it before reading it
as anything else, and put the ambiguous ones on the question list. The names are PascalCase and exact (Detective, Wesker,
Regenesis, Homeostat); his coined terms (σ, σ_sem, κ, the residual, the guard, the story of stories) are kept as written.

### 9. Where the work lives

Work lives on main, in the project, where the project keeps that kind of thing. The piece is written into the site
repository at its venue from the first line, not in a scratch folder and moved later. The scratch folder (`/tmp/<name>_work/`
in the first run) holds only what is never kept: briefs, voice requests, drafts for comparison, Codex prompts and outputs.
Everything the profiler produces goes to scratch; **nothing is written into the SquishOS checkout** (Part IV).

---

## Part IV — The voice tool

All commands run from the SquishOS checkout (`cd ~/Projects/SquishOS`) as `uv run tools/voice/voice.py <command>`. The tool
changes. **Check before relying on this Part:** read `tools/voice/README.md` and `docs/voice_revision/README.md` ("Run it
from cold"), run `uv run tools/voice/voice.py buckets`, and use what they print, not what is written here. The commands
below are those of 2026-12-08.

### 10. What the profiler is, and what it is not

> "The profiler helps inspect a writing decision. The instruction and the passage's job give the decision its meaning.
> Movement toward a reference does not make a revision faithful, explanatory or worth keeping."
> (`docs/voice_revision/WRITING.md`)

Rohan's own instruction, to the thesis worker, 2026-10-04: "The voice profiler is JUST meant to tell you what you are
trying to achieve, and what you are sacrificing to get there, and what is a tolerable exchange vs a bad one. There is no
'correct' score." And: "Don't game metrics. Come by them honestly. Variety of the prose can come from actual variety or
from reducing the denominator, making the prose shorter." The rules that follow:

- **Keep the first draft before profiling,** and note deliberate departures.
- **Never revise to move a number, and never cut content to improve one.** A missing physical condition is a loss even
  if a style measure moves toward the reference.
- **The profiler does not read the argument.** It does not judge content fidelity and does not know which adjectives are
  terms. Fidelity is read separately, by a person or agent, against the sources.
- **The loop moves a draft toward whatever it is pointed at.** Choosing the reference is a decision about the piece.

### 11. The writing process, as a procedure

`docs/voice_revision/WRITING.md` gives six steps. The thesis's own version
(`~/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_work/VOICE.md`) gives the same six
for each subsection. For a whole piece they run at two levels: once for the piece to compile the brief, and for each
section as it is drafted.

1. **Take stock.** Notes on five things: what the section must leave the reader understanding, and why it matters there;
   each claim and what it rests on; the terms, equations, figures, citations and pointers that must appear; what the
   reader already holds; what comes next. This is the section's inventory.
2. **Choose the way through,** as Winston would: a familiar case in which the point is visible, a contrast case, the
   question and then its answer, or the rule and then the rule at work. Decide the moves before opening any metric.
3. **Write.** In professional register and his sentence construction, as prose meant to be read through. A list only
   where the content is a list. None of: flourishes, dramatic phrasing, quips and aphorisms, rhetorical questions fired
   at the reader, "not X but Y" as a reflex, announcements ("Here we establish..."), chat diction.
4. **Read once as a reader.** Does it do the job in the notes? Is every inventory item there?
5. **Profile, and read the profile as a trade.** Did what you meant to change move? What else changed, and does it
   matter? Does the exchange serve the section's job?
6. **Revise** for a bad trade or for anything step 4 found, naming the instruction each revision serves; or keep a cost
   and say so.

### 12. Roles of the sources

Each source has one role; do not blend them.

- **Rohan's selected writing** supplies the claims, the exact terms, the sentence movement and the ways of making a hard
  idea plain. His casual or florid turns are evidence to interpret, not wording to copy; he calls his own diction
  dramatic and florid, and the thesis does not take it.
- **Attributed Winston teaching** informs the narrative path ("Peter killed Paul with Mary": the right story frame makes
  the understanding unmistakable).
- **The coauthored *Genesis Manifesto*** demonstrates a professional register, as a model of register and never a source of
  words to borrow. It stays coauthored; it is not given to either author.
- **The reference text** (chapter 1) supplies the construction: its openings, its internal order, how a principle is
  stated with its conditions, how an example carries a mechanism (Part V, §14).
- **The writing agent's own voice** appears nowhere.

His warning about instructions, 2026-10-04: "if you tell an agent to *avoid* something, they build the opposite ... You
start off giving an LLM a guide on what it SHOULD do, then make sure it knows what it shouldn't. *Generative* AI, not
'avoidant' AI." Briefs therefore lead with what to do.

### 13. Compiling the brief

The tool compiles a **writing brief** from a request file naming source cases by role, so that the writer starts from his
located words.

1. **Check the catalog.**

       uv run tools/voice/voice.py catalog --json
       uv run tools/voice/voice.py inspect-case <CASE_ID> --role content|expression|teaching|register_example --json

   Each case is a located source with roles, facets and attributed units. In the first run the catalog held 25 cases, all
   `review_state: pending`, and none for his statement and none for the reference.
2. **Add his statement as a case, in a copy.** The private catalog is `.voice-revision/catalog/source-cases.json` in the
   checkout. To keep to "write nothing inside the SquishOS checkout", copy the catalog to scratch, add a case there (schema
   `tools/voice/contracts/source-case.schema.json`: author, roles, facets, source hash, attributed units with spans), and
   point the request's `catalog_path` at the copy. The first run gave the statement the `content` role, and the `expression`
   role for the units where he explains by example.
3. **Write the request** (`voice.composition-request/1`, schema `tools/voice/contracts/composition-request.schema.json`;
   the V7 example is `.voice-revision/v7-brief/founder-outline-review.request.json`). It carries `purpose` (scope,
   document kind, audience, the document's point, the section's job, what the reader holds before and after),
   `selected_cases` (each with a role; `unit_ids` to take only whole coherent units), `content_items` (each claim and its
   status, with source references and who approved it), `narrative` (parts and moves such as a familiar case, a question,
   a contrast, a concise landing, each with its reason), `axis_intents`, `evidence_ids` and `heldout_case_ids`.
   Anything accepted as a target and held out belongs in `heldout_case_ids` and never enters the writer's input.
4. **Compile and render.**

       uv run tools/voice/voice.py brief <request.json> --collection --output <brief.json> --json
       uv run tools/voice/voice.py render-brief <brief.json> --format markdown --output <brief.md>

   `brief` exits 0 for a complete reviewed artifact, 1 for a partial one (not writer-ready), 2 for a refusal. A partial
   brief renders only with `--review`, and the packet is then marked **REVIEW ONLY, DO NOT DRAFT**. Output commands refuse
   to overwrite a different file without `--replace`. `render-brief` runs offline and refuses a packet that carries private
   file paths in its sources.

**What happened in the first run.** `brief` exited 1 (partial): every selected case, and the request's own review, was
`attribution_pending`, and some saved evidence was incompatible with the current producer. The packet was therefore
review-only. The rendered packet was marked review-only. A session that gets a partial brief does not wait for a complete one and does not pass the review packet off as reviewed: it uses the packet, his statement and his selected notes as located voice evidence, and the report says so; it does not mark attribution as reviewed on Rohan's behalf. Attribution review is his decision, and it
belongs on the question list.

### 14. Reading the reference's construction

The writer reads the reference whole, and the lead has a reader write down its construction first. For chapter 1, the
reader's notes (`40_style_and_protocol.md` in the first run) recorded, with line numbers:

- **How it opens and closes.** One physical case (the thermometer), turned into the chapter's question, answered at the end.
- **How the problem is framed** (Shannon and Weaver, with meaning set aside), then three operations each introduced as a
  question, then a route figure with a hand-off arrow under each band.
- **How a subsection is built.** Ten of the fifteen open on a concrete everyday or puzzle case; the other five recall an
  earlier case or state the new question; none opens on a definition, a theorem or an announcement. Typical order: scene,
  coined term in bold ("We call this ..."), the math with its conditions, what the term does not claim, the literature it
  was found in, a second example, where the thesis uses it.
- **How a principle is stated with the conditions that make it exact:** the claim, the model or assumption it is relative
  to, the equality or limiting case, the citation, and what it does not say, in the same paragraph.
- **How an example carries a mechanism:** worked until the mechanism shows, then the number, then the principle named,
  then its use.
- **How math enters:** prose first, formula second, prose after; symbols introduced by "Write $S$ for ...".
- **Measured prose:** about 18 words a sentence on average, paragraphs near 104 words, 11 question marks in the whole
  chapter, "we" and never "I".
- **Section lengths** (575 to 3,274 words; median about 1,400), seven figures all in fenced text, and a closing table
  mapping each principle to where it is used.

Those are **descriptions of the reference**. They fix how the piece is built. They are not numbers to hit.

### 15. Running the profiler on a draft

**Environment.** `export GSE_REPO=<the local GSE checkout>` (`buckets` prints it; it was `/Users/rohanvinaik/Projects/gse`),
`uv sync` once, and `uv run tools/voice/voice.py identify <file>` must report `gse_found`; exit 1 means fix the engine
before reading. A reading that comes back `partial` names the producer's failure in `reading.termination`; read that first.

**Facts about running time.** GSE reads about three sentences a second. The default timeout is 300 seconds, so more than
about 2,500 words in one read is `killed`: pass `--timeout 3600` for anything paper length. Input must be plain Markdown or
text (fences, display math, tables and images are excluded by the tool), never `pdftotext` output. The raw or healed policy
is one choice, kept the same across the reference and every draft.

**Build the reference once.** There was no bucket for chapter 1. It is built from an explicitly selected file, with the
same policy as the drafts:

    uv run tools/voice/voice.py reference object-ch1 ch1.md --domain explanation --register formal \
        --raw --dictionary-path <the personal lexicon> --timeout 3600 --json > reference-build.json

where `ch1.md` is lines 37-1648 of the reference file, taken out as plain Markdown, and the dictionary path is the
personal lexicon that `buckets` prints. The build took about 35 minutes on the laptop and the result was `partial`. A
reference built from one source is one group, so it is descriptive (`no_band: missing_independent_partitions`); a
certificate needs a manifest with disjoint groups. Record where the reference is and under which name, so the next
session reuses it (Stage 7).

**Compare a draft.**

    uv run tools/voice/voice.py compare <original.md> <draft.md> --reference object-ch1 --raw \
        --dictionary-path <the personal lexicon> --timeout 3600 [--by paragraph] --json > comparison.json
    uv run tools/voice/voice.py inspect comparison.json
    uv run tools/voice/voice.py inspect comparison.json --side draft --metric len --detail evidence
    uv run tools/voice/voice.py inspect comparison.json --side draft --unit sentence:s3 --detail structure

For a new piece with no earlier version, `read` the draft alone and hold the reference's numbers beside it, or compare two
drafts of the piece. The stored buckets (`explanatory`, `winston`, and the others `buckets` lists) are compared with
`--bucket`; repeat `--reference` or `--bucket` to keep the roles separate, each with its own trade. A bucket that is
`selection_pending` or `unseeded` is refused by name. The tool prints a `NEXT` line with a reading command that carries
the options it needs (the lexicon path, `--raw`, the timeout): copy that line, with the placeholders replaced.

**Read coverage before values.** In the first run a comparison of two drafts took about 33 minutes and returned `partial`:
about 13 percent of sentences were `unread` (105 of 840 in the original, 110 of 882 in the draft), the document itself was
`unread`, and of the channels only `claims` was read, with a large share of claim keys `unsupported`. A successful read can
still carry wrong semantic readings and structural gaps (the trial found a relative clause read as a type query). So: check
the degradation codes, the claim-key support and the failed populations before a value, and name which rows were not read.

**Long commands.** A command expected to run longer than about a minute goes through the clearinghouse:
`squishos-compute run auto --wait -- <cmd>`, and a detached run is waited on with `squishos-fleet clearinghouse wait <run_id>`,
never a polling loop. In the first run neither command was on `PATH` in the shell. Check with `which squishos-compute` and
`which squishos-fleet`; if absent, say so in the report and run the command locally with the long timeout. Run the
reference build and each comparison in the background so the writer is not idle behind them.

### 16. What the profiler informed in the first run, and what it did not

It informed: **splitting overlong sentences** (the spread and burstiness of sentence length were high against the
reference), and **turning rhetorical questions into statements**. It did not move word length or type-token ratio, and
should not have: both were held by exact terms, which the rule "never flatten precise vocabulary to sound simple" keeps.
Hold such a cost visibly, with its reason, and do not revise it away. That is the use the tool is for: a measured difference, a located sentence, a
decision with its reason.

The profiler's own limit stands in the report: the measures that would say the register is right are the ones that did not
run.

---

## Part V — Writing against the sources

### 17. Never reconcile his papers

The lead and the writer of the first run treated differences between two of his papers as inconsistencies to harmonize.
His correction, on being shown the harmonized text: "Leave my papers, and I'm not super certain you know what those are
saying in each paper. One is a complexity metric, the other is a learning theory, and I'm not sure they're saying the same
exact thing in each situation."

So:

- **State each paper's quantity in its own setting, with its own conditions.** A complexity metric over programs and a
  mutation policy is not a learning theory over meanings and the dynamics of learning. The same symbol, or the same word
  (bulk and tail; entropy; σ), is a different quantity until the papers say it is the same.
- **Relate two papers only as far as the papers do.** Where a paper says it argues a correspondence without re-proving it,
  the piece says "argued", not "shown".
- **Where the meaning is unclear, quote the paper and ask.** Do not resolve it. Put it on the question list.
- **Never edit his papers.** "Leave my papers" is a standing instruction; the readers and the writer have read-only access to
  every source. A citing document is not "corrected" to agree with a source either (§18).

### 18. Manuscript versions

Two manuscripts of one paper numbered theorems differently. A citing document used the older numbering; the lead took it
for an error, had it "corrected" to the newer one, and had to have the change reverted when he said to leave his papers.
The older numbering was right for the manuscript the citing document cited.

Before treating a citation as wrong: find every copy of the cited work and its date; cite by **title and date**, not by a
path; and say once in the piece which manuscript it follows. A discrepancy that is a version difference is not a defect.

### 19. Notes are aids, sources are authority

The first run's writer took most formulas from the readers' notes and opened few sources. The Codex pass was then given the
same notes as the source facts, so an error in a note passed both. The second reader found overstatements all the same (§25), but the lesson stands: **the writer opens the source for every formula, every theorem number and every status
label**, and the fidelity reader does the same independently. A note is where to look.

The reader's notes are written for that use. Each reader takes **one** body of source, whole, and writes:

- the claims with `file:line`;
- formulas in LaTeX, as the source writes them, with their conditions;
- the **status of each claim as its source labels it**: proved in Lean, asserted, measured, conjectured, designed, built;
- the examples the source uses, and which are his own;
- what the source leaves open.

The first run used four readers: his learning theory; his complexity paper; the significance-weighting paper and the
Regenesis code; and the reference chapter with the voice protocol. Each took about two to seven minutes. The breadth is
the point: the writer holds all four sets of notes, then opens the sources.

### 20. Status is never upgraded; the thesis can drift behind the code

State every claim with the status its source gives it. Two kinds of error come from the other direction, and the first run
met both.

- **A claim stated too strongly.** The second reader found, against the sources, "carries more bits" with no source
  distribution given; "every way can be correct" where his words require a "valid and coherent" model; a result stated
  with its constants dropped (a bound "up to the set cover logarithmic factor" written without the factor); "each is the
  same object" where the paper says one contains the other under a regime; a definition labelled "Proved".
- **A claim stated too weakly.** The draft said a mechanism was "designed". His reply: "Is that not something I've built?
  My thesis work can sometimes drift behind implementation." Homeostat's coherence meter was the built instance of the
  weighted tolerance of an exception, and the code was in a project the readers had not been pointed to.

Before writing "designed", "absent" or "not built", **search the code of his projects** for the mechanism (the meter, the
matcher, the ledger, the project that names it), and say what is built and where, exactly as the code states it. Where a
single veto remains, say so plainly. Report such findings to him; the paper that lags the code is his to change, not the
piece's.

### 21. Teaching, not arguing, and how an example carries a mechanism

These are his rules for the register, and the reference's construction (§14) is how they are met.

- **State each principle with the conditions that make it exact,** in the same paragraph as the principle, and say what it
  does not claim.
- **His examples first,** then the papers' examples where they teach a mechanism. Mark any example the piece constructs as
  constructed. In the first run two were (a function `max(a, b)` with two lawful rivals to be killed, and a 27-taste toy
  with a story space), and he approved keeping them ("Sure"). A constructed example is checked by counting it: the second
  reader recomputed both and found the counts correct and one phrase too strong.
- **An example carries the mechanism; the number is attached after.** Rohan: "Numbers aren't really the point here.
  Numbers can be used when they are useful as part of telling the story, but they're only incidental."
- **No defence.** No answering a critic who is not in the piece. No benchmarks, timelines, dataset names or competing
  methods. No "this is novel".
- **The piece is one account.** A section does not become a little story of its own. Each section has its job and ends with
  a hand-off to the next.
- **Open readings stay open.** The writer explains what the source establishes and builds no theory to close what it leaves
  open. New explanation of an established result is welcome wherever a step is missing; a new theoretical claim is not.

### 22. His terms and his voice

- **No byline. No "one of us".** The reference refers to the authors as "we" and, for earlier work, "one of us (Vinaik)".
  The first draft followed that, and he said: "No, no byline". Refer to a work by its title, and to the piece's own account
  as "this account" or "the account here". Search the whole file for the author's name before it is handed over.
- **Do not write in the writing agent's voice,** and do not graft his casual sentences onto the reference's structure. His
  2026-11-30 words on the previous time: "I wanted this to sound like me and be presented with my voice. You write LLM
  slop, no matter how well-written it is."
- **Keep his exact terms.** Do not coin a synonym for σ, σ_sem, κ, surprise, the residual, near miss, bulk and tail, the
  guard, frame-of-frames, story of stories.

### 23. His questions are cheap; batch them

As the run goes, collect the genuine questions only he can answer: a term whose meaning the sources do not settle, whether
a figure opens the piece, whether a constructed example stays, whether a status in the code differs from his paper. Ask them
**once, in one message, each answerable in a line**, and record his answers, dated, in the rulings file. In the first run
that message held: the detective move, the opening, the exception's status, the byline, the constructed examples, and the
source inconsistencies. His answers were: "Yes, I meant the detective project"; "Doesn't matter"; the correction in §20;
"No, no byline"; "Sure"; and, on the inconsistencies, "Correct please", which led to the correction in §17 once he saw what
had been done.

---

## Part VI — The second reader

### 24. Codex, read-only, twice

Codex is a second reader on this process, as a model with no tools, not as a worker. The recipe is
`~/Projects/SquishOS/ops/agents/reference/codex-consultation.md`; read it, since it changes. In outline:

- **Home and room.** A model-only home (`~/.config/codex-model-only/home/`) with shell and other tools disabled, and an
  empty non-git room as the working directory. The model is named by tier: `~/Projects/SquishOS/ops/agents/bin/codex-model high`
  prints the current id. Effort `high`; never raise it unprompted.
- **The call.** From the room, with `CODEX_HOME` set to that home:
  `node ~/.claude/plugins/cache/openai-codex/codex/1.0.6/scripts/codex-companion.mjs task --fresh --cwd "$R" --model "$(codex-model high)" --effort high --prompt-file <prompt.md> > <name>.out 2>&1`.
  The plugin version in the path is that of 2026-12-08; check the directory. A prompt file avoids quoting a long prompt.
  `task --help` is not a help flag (it starts a turn with that prompt).
- **Check the budget first.** `~/Projects/SquishOS/ops/agents/bin/consult-budget` prints the account's windows. In the
  first run the weekly window stood at 98 percent used before the first pass, and the passes were still made, short. Where
  the budget is gone, a second Claude reader (a reviewer given his words and the draft) takes the place, and the report
  says that Codex was not used.
- **Write your own reading to a file first.** The second reader reads cold; the lead's reading is written down before the
  reply is opened.
- **Close what you start.** Kill the `app-server-broker.mjs serve` process the call started, and its `codex app-server`
  child.

The model sees only the prompt (it runs read-only and reads no file), so **the prompt carries everything it needs**: his
statement verbatim, the outline or the draft, and the source facts the claims rest on (the notes, labelled with their
status). That is why the second reader is no cure for a shared note error (§19): it checks the draft against the facts it
was given.

### 25. Two passes, with set questions

**Pass one, on the outline,** before the writer drafts. Ask: (a) where does the outline depart from, drop or reorder any
move of his statement (quote the words at stake)? (b) is any status too strong or too weak given the source facts? (c) is
anything an argument against a critic instead of a teaching move, or a claim the sources do not make? (d) what would a
reader with his statement but not the papers fail to understand? Ask for about 600 words, numbered, each finding with the
words it rests on. In the first run this pass caught the reordering at the opening (§7), a merged pair of operations his
statement keeps apart, a hinge his statement places before the ternary move, a status stated more firmly than his word
"hypothesized", and a section budget that came to more than the target.

**Pass two, on the full draft.** Ask for every formula, theorem number and status against the source facts, and for
anything that argues instead of teaches, in numbered findings by section. In the first run it returned eleven findings:
overreach in the opening on information (a quantity needs a distribution); a narrowing and then an overstatement of his
move; a five-field result stated without its factor; two papers' transitions merged; averages, units and conditions
blurred in the surprise result; a guard claim stronger than the code; and a gloss of the implementation broader than its
evidence. Its last finding was a positive one, that the worked counts were right. **Answer every finding:** fixed, or kept
with the reason written down. It is one reader's report, not a verdict.

### 26. Other independent readers

A reviewer (the `reviewer` subagent), given his words verbatim and the diff, reports contradictions with evidence, not
improvements. Use one after any revision that follows a ruling of his, and a fresh reader for the source-passage check
(the first run used one to go through every SC and SSL passage against its own paper, after the reconciliation error in
§17). Agreement between independent readers is evidence; disagreement is a question for him.

---

## Part VII — The ordered procedure

The steps below are the whole process, in order. A step names its parameters from §2.

### Stage 0: Ground

1. Record his statement and his request verbatim and dated in the rulings file (§6). Give the statement one stable file.
2. List the statement's moves in his order (§7). List his terms that could be common words, and search his projects for each
   (§8).
3. Name the place the piece lives (§9) and the scratch folder.
4. Check the tools: `buckets`, `identify`, `consult-budget`, `which squishos-compute` (§13, §15, §24). Say which are
   unavailable.
5. Set the parameters (§2). Choose the worker tiers and name each with its reason before launching it.

### Stage 1: Read (workers in parallel, one body of source each)

6. For each body of source, one reader (middle tier) writes notes: claims with `file:line`, formulas in LaTeX, status as
   labelled, examples, what is left open (§19). One reader reads the **reference** and writes its construction (§14), with
   the voice protocol of the process that produced it (the `v7_work/` files of the object thesis).
7. The lead reads each set of notes against his statement, and fixes any hole before the next stage.

### Stage 2: Outline and the first second-reader pass

8. The outline follows his moves in order (§7). Each section has a word budget, the status of each load-bearing claim, and
   the example that carries its mechanism. The budgets sum to the target.
9. Codex pass one on the outline (§25). The lead answers every finding in the outline.

### Stage 3: Voice brief

10. Add his statement to a copy of the catalog; write the request; compile and render the brief (§13). Report the exit code.
11. Build the reference once if it does not exist, in the background (§15), and note its name and where it is.

### Stage 4: Write (one worker, fresh context)

12. The worker is briefed in the fixed form with his words verbatim, the outline, the notes, the reference and the voice
    brief. It reads, **in this order:** his statement, twice; the reference's construction; the notes; then the reference
    itself whole; then the sources, for every formula, theorem number and status it will state (§19).
13. It drafts section by section by the six steps (§11): inventory, way through, write, read as a reader. **It keeps the
    first draft untouched** (a copy named for the version), and notes its deliberate departures.
14. It writes the piece into the venue file, and the voice work into scratch.

### Stage 5: Check

15. **Fidelity reader** (§19, §26): every formula and status against its source, independently of the notes.
16. **Voice:** run the comparison (§15). Read the trade. Revise only for an instruction missed, and write the instruction down.
17. **Codex pass two on the full draft** (§25). Answer every finding.
18. **Search the file** for the byline (§22), for "designed" and "absent" against the code (§20), for banned diction (§11), and for
    the reconciliations of §17.

### Stage 6: Him

19. The lead sends the question list in one message (§23) and records his answers dated.
20. Revision workers apply his rulings, one worker per repository at a time, one commit per unit of work. A revision that
    corrects a citation or touches a paper of his is **not** made without his word (§17, §18).
21. The lead checks the final text against his statement. The piece is his to read last.

### Stage 7: Leave the next session something

22. Record in the rulings file: the reference's name and path, the catalog case, the brief's status, the moves of his
    statement, and his answers. The next piece in the same register starts from Stage 3.

---

## Part VIII — The worked example

The first run, 2026-12-08, wrote *The Story of Stories: Specification, Surprise and the Path to Exact Learning*
(`papers/Core Documents/main_theory/STORY_OF_STORIES.md`). Its parameters were the defaults of §2. The record:

| Step | What happened |
|---|---|
| Statement | his statement of about 1,300 words (the fire, Beowulf, the ternary move), saved whole; his request of the same day |
| Readers | four, middle tier, one body of source each: his learning theory; his complexity paper; Significance Weighting with the Regenesis code; chapter 1 of the object thesis with the voice protocol. Two to seven minutes each |
| Outline | following his order; the first Codex pass found the opening reordered, a merged pair, a missing hinge and a status too firm; the outline was changed |
| Voice brief | catalog copy with his statement as a case; `brief` exit 1 (partial), review-only; used as located evidence and reported as such |
| Reference | built from chapter 1 (24,462 words) as `object-ch1`, about 35 minutes, `partial` |
| Writer | one worker, fresh context, about 1.8 hours; 12 numbered sections and a closing table; about 20,000 words against the reference's 24,500 |
| Profiling | comparison of drafts against the reference, about 33 minutes, `partial`, about 13 percent of sentences unread; used to split overlong sentences and to turn rhetorical questions into statements |
| Codex pass two | eleven findings; each answered |
| Him | one batch of questions (§23); a correction to "designed"; no byline; keep the constructed examples; the reconciliation reverted |

**The shape that came out.** The piece opens on a question (what can be known about what a person likes), takes his moves in
his order (grain and salience; plural lawful readings; the story of stories), then the three bodies of theory that make the
moves exact (Specification Complexity; Semantic Specification Learning; significance weighting and the guard), then what
the Regenesis code builds, then the path to exact learning and a closing table of principles with where each is stated and
used. The opening question is answered at the end.

**The mistakes of this run, each with the step that now prevents it:**

| What happened | What prevents it |
|---|---|
| the outline opened on the classics lover, not the fire | list his moves in his order (§7); Codex pass one |
| "the detective move" read as a figure of speech | search his projects for his terms (§8) |
| the exception update was called designed; it was built in another project | search the code before "designed" (§20) |
| a byline and "one of us (Vinaik)" followed the reference | no byline (§22) |
| two papers' quantities merged into one statement | never reconcile; each in its own setting (§17) |
| a citing document was "corrected" to the newer manuscript | find every copy and its date; cite by title and date (§18) |
| formulas taken from notes; the second reader had only the same notes | open the source for every formula (§19) |
| the profiler packet was partial and the profile was 13 percent unread | name what was unread; the tool informs only (§13, §15) |

**What it cost.** The writer's run is the large item. Reading was cheap. The long waits were local: the reference build and
each comparison, which belong on the clearinghouse when it is on `PATH`, and in the background when it is not.

---

## Part IX — Failure modes

| failure | what it looks like | the guard |
|---|---|---|
| Writing from a summary of his words | the piece is the lead's idea of the concept | verbatim statement saved first (§6) |
| Reordered or merged moves | his order is lost; two operations he keeps apart become one | list the moves; Codex pass one (§7, §25) |
| Notes as authority | a formula or status copied from a note is wrong in both the draft and its check | the writer and the fidelity reader open the source (§19) |
| Reconciling his papers | two papers' quantities presented as one | each in its own setting; ask (§17) |
| Editing his papers | a citation "fixed" in a paper of his | read-only; version and date (§18) |
| Common-word reading of his term | a paragraph built on the wrong meaning | search his projects (§8) |
| Thesis behind code | "designed" where the code is built | search the code (§20) |
| Upgraded status | "proved" where the source says asserted | status as the source labels it (§20) |
| Defence, hype, hedging | an argument against a critic who is not in the piece | teaching not arguing (§21) |
| Byline | the reference's "one of us (author)" copied | no byline (§22) |
| Chasing the profile | sentences rebuilt to move a number; exact terms flattened | profiler informs only (§10, §16) |
| The agent's voice | clean prose that is not his; his casual turns pasted onto the reference's frame | roles of sources (§12) |
| Unread rows treated as read | a `partial` comparison taken as a measurement | read coverage first (§15) |
| Silent partial brief | a review-only packet used as if reviewed | report the exit code; do not mark attribution reviewed (§13) |
| Shared note error | the second reader confirms what the notes say | the prompt carries source excerpts; the sources are opened (§19, §24) |
| Writing outside the project | the piece in scratch; the profiler's output inside the SquishOS checkout | venue from the first line; outputs to scratch (§9) |
| Heavy work on the laptop | a 35-minute build blocking the session | clearinghouse, or the background (§15) |
| Too many questions, or asked late | drafts built on a guess | batch them; ask once (§23) |
| Scale drift | 5 pages or 100 | the reference's length is the target; stop if it grows past one and a half times (§2) |

---

## Part X — The drop-in checklist

1. [ ] His statement and request are saved verbatim, dated, in the rulings file, and one stable file holds the statement.
2. [ ] The statement's moves are listed in his order, and the outline follows them.
3. [ ] His terms that could be common words are searched in his projects; the unsettled ones are on the question list.
4. [ ] The venue is a place in the project; the scratch folder holds nothing that is kept; nothing is written in the SquishOS checkout.
5. [ ] The tools are checked (`buckets`, `identify`, `consult-budget`, the clearinghouse commands), and the unavailable are named.
6. [ ] One reader per body of source, middle tier; notes carry `file:line`, LaTeX and the status as the source labels it.
7. [ ] The reference's construction is described (openings, order of a subsection, how a principle is stated, how math enters, lengths) and the reference is built once for the profiler; its name and place are recorded.
8. [ ] The outline has a budget summing to the target, a status for each load-bearing claim, and an example for each mechanism.
9. [ ] Codex pass one (or a Claude reader if the budget is gone) answered every finding on the outline.
10. [ ] The voice brief was compiled and its exit code reported; a partial brief was not treated as reviewed.
11. [ ] One writer, fresh context, briefed in the fixed form with his words verbatim; the first draft kept before profiling.
12. [ ] The writer opened the source for every formula, theorem number and status; none upgraded.
13. [ ] No two papers of his are reconciled; each quantity is in its own setting; unclear meanings are quoted and asked.
14. [ ] Manuscript versions were found and dated; the piece says once which it follows; no paper of his was edited.
15. [ ] "Designed" and "absent" were checked against the code of his projects.
16. [ ] No byline, no "one of us", no priority claim, no defence, no banned diction (a search was run).
17. [ ] A fidelity reader checked the formulas and statuses against the sources, independently of the notes.
18. [ ] The profiler comparison was run; coverage was read before values; unread rows are named; every revision names the instruction it serves; no revision was made to move a number.
19. [ ] Codex pass two (or a Claude reader) answered on the full draft; each finding is fixed or kept with its reason.
20. [ ] Constructed examples are marked as constructed and were recounted.
21. [ ] The question list was asked once, each answerable in a line, and his answers recorded dated.
22. [ ] The closing answers the opening; the piece is readable alone.
23. [ ] The commit is one per unit of work, explicit paths, no AI attribution, not pushed unless he said.
24. [ ] The reference, the catalog case and the brief status are recorded for the next session.

---

## See Also

- `ORCHESTRATED_MULTI_AGENT_WORKFLOWS.md`: the fan-out method this process uses for reading and not for writing; the fixed
  ground; independent readers; "Parallelize the labour, never the judgement."
- `SEMIOTICS_OF_COMMUNICATION.md`: narrative coherence as the first order of a technical document.
- `STRUCTURED_WEB_KNOWLEDGE_EXTRACTION.md`: the model as parser, not source, which is the same discipline as "notes are aids,
  sources are authority".

## Sources

- `~/Projects/SquishOS/docs/voice_revision/WRITING.md`, `README.md`, `REWRITE_LOOP.md`, `COLLECTIONS.md`, `TRIAL.md`, and
  `~/Projects/SquishOS/tools/voice/README.md`: the six steps, the commands, the loop's limits.
- `~/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_work/` (`VOICE.md`, `WORKFLOW.md`,
  `RULINGS.md`, `CONTRACT.md`): how the object thesis was written, and his instructions on voice in his own words.
- `~/Projects/SquishOS/ops/agents/reference/codex-consultation.md` and `worker-brief.md`: the second reader and the brief form.
- `papers/Core Documents/What_an_<object>_is/what_an_object_is.md` (chapter 1, lines 37-1648): the default reference.
- `papers/Core Documents/main_theory/STORY_OF_STORIES.md`: the worked example's result.
- Winston and Holmes, *The Genesis Manifesto*: the professional register the thesis took as a model.
