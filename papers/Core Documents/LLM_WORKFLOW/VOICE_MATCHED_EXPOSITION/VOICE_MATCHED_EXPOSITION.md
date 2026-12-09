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

## The files beside this guide

All paths are relative to this guide. The folder `VOICE_MATCHED_EXPOSITION/` holds this document and the data of the first
run, kept so the next run can reuse them and not rebuild them.

| Path | What it is | What it is for |
|---|---|---|
| `reference/object-ch1.json` | the voice reference built from chapter 1 of *What an \<object\> is* (`voice.reference/1`, `metrics_version voice.metrics/1`, `reading_schema voice.reading/1`, domain `explanation`, register `formal`, status `partial`, 41 pieces of 500 words, `--raw`, 40 MB) | pass it to `compare --reference object-ch1`; it saves the 35-minute build (§15) |
| `run/ACTUAL_RUN_RECORD.md` | the writer's record of the first run, from its transcript: commands, order, timings, refusals, waste, what it would do next time | the source of every command and timing in this guide; read it when a step here is unclear |
| `run/OUTLINE.md` | the outline the writer worked from, with a status on each load-bearing claim | an example of an outline in the form §25 asks for |
| `run/voice/request.json` | the `voice.composition-request/1` file | a model for the request (§13); copy and change |
| `run/voice/source-cases-copy.json` | the catalog copy with his statement added as a case | a model for adding a case (§13); it holds private source text |
| `run/voice/case_template_dump.json` | the case used as the template for the new one | shows the fields of a case |
| `run/voice/brief.json`, `brief.md`, `brief.stdout` | the partial brief, its review-only rendering, and the `brief` command's output | what a partial brief looks like (`brief.md` opens "REVIEW ONLY - DO NOT DRAFT") |
| `run/reference-build.json`, `run/reference-build.err` | the build's output, byte-identical to `reference/object-ch1.json`, and its stderr (the printed `NEXT` command) | the `.err` shows the next command; the `.json` is a duplicate and may be deleted to save 40 MB |
| `run/compare-v1-v3.txt` | the one used comparison (human output, `partial`) | what a comparison prints, and what it does not (§15) |
| `run/compare-v3-v4.txt` | empty: the killed comparison | evidence of the waste (§15) |
| `run/read-v2.err` | the stderr of the unused `read` (its 2.1 GB output was deleted) | the printed `NEXT` command |
| `run/codex-prompt1.md`, `run/codex-out1.txt` | the outline pass: prompt (3,486 words) and reply | a model prompt and the form of the findings (§24, §25) |
| `run/codex-prompt2.md`, `run/codex-out2.txt` | the full-draft pass: prompt (31,839 words) and reply | the same for pass two |
| `run/consult-budget-before.txt`, `run/consult-budget-after.txt` | the Codex budget windows before and after | what the budget check prints (§24) |

**Care.** The reference, the catalog copy and the prompts contain source prose. The tool's README says private reference
records contain source prose and must remain untracked; here they sit in a repository folder by decision, and the chapter
they carry is already in this repository.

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
   checkout (keys `schema`, `created_at`, `purpose`, `cases`). To keep to "write nothing inside the SquishOS checkout",
   load it with a short Python script run from scratch, copy a case of the same kind as a template (the run used
   `rohan-note-information-theory-intuition`), append the new case, and save the whole catalog to scratch
   (`/tmp/main_theory_work/voice/source-cases-copy.json`). The case the run added,
   `rohan-statement-story-of-stories-20261208`, had: `source` (path, sha256 of the file, `source_group:
   rohan_conversational_notes`, date, format `text`); `units`, one per non-empty line (seven), each with `unit_id`, a
   character `span`, the sha256 of its text and the text; `attribution` (author, speaker, `quoted_speaker: null`, an
   evidence string, state `verified`); `facets` (conversational, explanatory, conceptual); `roles` (the statement as
   `content` and as `expression`, each with a selection reason); and `review` (`agent_proposed`, state `pending`).
   Check the copy with
   `uv run tools/voice/voice.py inspect-case rohan-statement-story-of-stories-20261208 --role content --catalog <copy> --json`;
   the run's verdict was `admitted`. Point the request's `catalog_path` at the copy.
3. **Write the request** (`voice.composition-request/1`, schema `tools/voice/contracts/composition-request.schema.json`),
   modelled on `.voice-revision/v7-brief/founder-outline-review.request.json`; the first run's request is `run/voice/request.json`. It carries `purpose` (scope,
   document kind, audience, the document's point, the section's job, what the reader holds before and after),
   `selected_cases` (each with a role; `unit_ids` to take only whole coherent units), `content_items` (each claim, with
   `source_refs` into the statement's units and who approved it), `narrative` (parts and moves), `axis_intents`,
   `lexicon_identity` (copied from the V7 example), `evidence_ids` and `heldout_case_ids`. The run's request had 11
   content items, 8 narrative parts, 5 moves, nine selected cases (the statement; his notes on information theory,
   Don Quixote, kind-of, negative specification, did-a-thing and how-to-speak; the Genesis Manifesto as the register
   example), three saved reference buckets as evidence, and `accepted-v7-s35` held out.

   **Three things in the request each cost a failed run:**
   - **Dependencies are shared symbolic tokens, never part ids.** The first `brief` returned `unresolved_symbolic_relation`
     on `broken_part_seam`, because the request used part ids as `dependencies_in` and `dependencies_out`. Part A's out token
     must equal part B's in token (the run used `fire-readings`, `plural-readings` and so on; the first part's in was
     `statement`, the last part's out `chapter`).
   - **No path-like text in a selected unit.** One unit of `rohan-note-negative-specification` (u6) contained a
     `/Users/...` path, and `render-brief` refused with `private_path_unredacted`. The run restricted `unit_ids` to
     exclude it.
   - **No path in the attribution evidence string either.** The same refusal came from the run's own evidence string,
     which named a `/tmp` path. Reword it. Find such text by grepping the saved brief and the catalog copy for `/Users`
     and `/tmp` before rendering.
4. **Compile and render.** From the SquishOS checkout:

       uv run tools/voice/voice.py brief <request.json> --collection --output <brief.json> --json > brief.stdout 2>&1
       uv run tools/voice/voice.py render-brief <brief.json> --review --format markdown --output <brief.md>

   `brief` exits 0 for a complete reviewed artifact, 1 for a partial one (not writer-ready), 2 for a refusal. A partial
   brief renders only with `--review`, and the packet is then marked **REVIEW ONLY, DO NOT DRAFT**. Output commands refuse
   to overwrite a different file without `--replace`; after fixing a request, re-run both with `--replace`.

**What happened in the first run.** `brief` exited 1 (`partial`) on the first run, for `attribution_pending` (every selected
case and the request's own review), the `broken_part_seam` above, and `evidence_incompatible` (three saved reference
buckets: `rohan-conversational-explanatory`, `rohan-formal-argumentative-neutral` and `winston-holmes-manifesto-vision`).
After the token fix and the path fixes it exited 1 again with only `attribution_pending` and `evidence_incompatible`.
`render-brief --review --replace` then succeeded (about 17,500 words, first line "# REVIEW ONLY - DO NOT DRAFT"). The
render's exit code was not captured. The packet stays partial until Rohan reviews the attributions and the saved evidence
is rebuilt; neither is the writer's to do, and attribution review belongs on the question list.

**What the writer actually drafted from.** Not the rendered packet. The writer opened `brief.md` only to grep its headings and
read a few slices (purpose, content items, the Winston passage, the unknowns) and never read its 17,500 words. The
request's content items and moves were the writer's own outline restated, so the packet added nothing the outline did not
say. The writer wrote from, in the order read: his statement; the reference's construction notes; the three source notes;
chapter 1 whole; the thesis's `VOICE.md`, `RULINGS.md` and the head of `WORKFLOW.md`; the first 45 paragraphs of his
explaining prose (`tools/voice/refs/his_explaining.json`); and then its own outline. It did not read `CONTRACT.md`,
`VOICE_TABLE.md`, SquishOS's `WRITING.md` or `REWRITE_LOOP.md` in full (it relied on the construction notes), and it saw
about the first third of the Manifesto inside the rendered packet. Two consequences for the next session: the brief step
is cheap and was done before the outline, but with a partial packet it is a record of the plan, not a source of voice; and
the reading list of the process the thesis itself followed (§11, §12) should be read in full, not relied on in summary.


### 14. Reading the reference's construction

The lead has a reader write down the reference's construction first, with line numbers (`40_style_and_protocol.md` in the
first run), and the writer reads the reference whole. For chapter 1 the notes recorded:

- **Opening and closing.** One physical case (the thermometer), turned into the chapter's question and answered at the end;
  Shannon and Weaver framing the problem, three operations each introduced as a question, a route figure with a hand-off
  arrow under each band.
- **A subsection.** Ten of fifteen open on a concrete everyday or puzzle case, the rest recall an earlier case or state the
  new question, none opens on a definition or an announcement. Order: scene, coined term in bold ("We call this ..."), the
  math with its conditions, what the term does not claim, the literature, a second example, where the thesis uses it.
- **A principle** is stated with the model it is relative to, its limiting case, its citation and what it does not say, in
  one paragraph. **An example** is worked until the mechanism shows, then the number, then the principle named. **Math**
  enters as prose, formula, prose, with symbols introduced by "Write $S$ for ...".
- **Measured prose:** about 18 words a sentence, paragraphs near 104 words, 11 question marks in the whole chapter, "we"
  and never "I". Sections run 575 to 3,274 words (median about 1,400); seven figures, all in fenced text; a closing table
  mapping each principle to where it is used.

These **describe the reference**. They fix how the piece is built. They are not numbers to hit.

### 15. Running the profiler on a draft

**Environment.** From the SquishOS checkout (`cd ~/Projects/SquishOS`):
`export GSE_REPO=/Users/rohanvinaik/Projects/gse` (`buckets` prints it), and
`export VOICE_DATA_ROOT=<a directory for the reference and its output>` (the run used `/tmp/main_theory_work/voicedata`
for the reference, `read` and `compare` runs, and only `GSE_REPO` for `identify`, `catalog` and `brief`). `uv sync` once.
`uv run tools/voice/voice.py identify <file>` must print `"verdict": "gse_found"`; exit 1 means fix the engine before
reading. The dictionary path used on every GSE-reading run was the personal lexicon that `buckets` and the collection
settings name: `/Users/rohanvinaik/Projects/SquishOS/.voice-revision/buckets/seed-20261023T020426Z/lexicon-v2/runtime-v2.json`.
Check that path in `buckets` output before using it. A reading that comes back `partial` names the producer's failure in
`reading.termination`; read that first.

**Facts about running time.** GSE reads about three sentences a second, and a `compare` reads both of its inputs. The
default timeout is 300 seconds, so more than about 2,500 words in one read is `killed`: pass `--timeout 3600` for
anything paper length. In the run, one 20,000-word draft took about 16 to 17 minutes to read, so a `compare` of two drafts
took about 33 minutes. Input must be plain Markdown or text (fences, display math, tables and images are excluded by the
tool), never `pdftotext` output. The raw or healed policy is one choice, kept the same across the reference and every
draft; the run used `--raw` throughout.

**Reuse the saved reference; build only if it is refused.** The reference for chapter 1 is saved beside this guide as
`reference/object-ch1.json`, so the 35-minute build is skipped. The tool looks for a reference at
`$VOICE_DATA_ROOT/references/<name>.json`, so make a data root and put the file there:

    mkdir -p <durable-dir>/voicedata/references
    cp "<this folder>/reference/object-ch1.json" <durable-dir>/voicedata/references/object-ch1.json
    chmod 600 <durable-dir>/voicedata/references/object-ch1.json
    export GSE_REPO=/Users/rohanvinaik/Projects/gse VOICE_DATA_ROOT=<durable-dir>/voicedata

(The file's mode in the first run was rw-------; it holds source prose.) Then pass `--reference object-ch1` to `compare`
(below).

**Check that it is still compatible.** The reference carries its measurement identity (`schema voice.reference/1`,
`metrics_version voice.metrics/1`, `reading_schema voice.reading/1`, and a `provenance` block naming the vocabulary and
resources it was measured with), and the source it was built from by hash (`source_manifests`; the first run's source was
`ch1.md`, 24,462 words, `--raw`). The tool's own verdict is the test, and `compare` prints it twice: in the header
(`compatibility: compatible ()`) and on the reference's line (`reference: object-ch1 ... compatibility=compatible`). In the
first run both read `compatible`. Run the cheapest comparison that exercises it, and read those two lines before spending 30
minutes on a real one: `compare` two short files (a few hundred words each) with the same `--reference object-ch1 --raw
--dictionary-path ... ` options (this check is a proposal; the first run did not run it). If either line says anything
else (`rebuild_required` or a named incompatibility), the code, metric, resource or policy identity has changed since 2026-12-08;
`docs/voice_revision/WRITING.md` says to rebuild the sources under a **new private data root** and keep the old report with
its reason, never to relabel it. Also use the same `--raw` and the same dictionary as the reference, since the policy
must match across a comparison.

**To rebuild** (for a different reference text, or after an incompatibility), take its lines out as plain Markdown (for
chapter 1: `sed -n 37,1648p "<the reference file>" > ch1.md`, 24,462 words by `wc -w`), and run it in the background,
started in the first minutes of the job:

    export GSE_REPO=/Users/rohanvinaik/Projects/gse VOICE_DATA_ROOT=<durable-dir>/voicedata
    nohup uv run tools/voice/voice.py reference object-ch1 <ch1.md> --domain explanation \
        --register formal --raw --dictionary-path <the personal lexicon> --timeout 3600 --json \
        > reference-build.json 2> reference-build.err &

**Without `--collection`.** That flag would have written the reference into the collection's reference root inside the
SquishOS checkout. Leaving it off kept the checkout clean, and the cost was that the collection's `explanatory` and
`winston` buckets were not available in the same comparison (and the run's saved evidence for them was flagged
incompatible in any case). The first build took about 35 minutes (parent process idle, the GSE `probe.py` child at 87 to 93
percent CPU), from 19:57 to about 20:33; its exit code was not captured because it was detached. It produced the saved file:
status `partial`, 41 pieces of 500 words (`whole-sentence-within-source/1`), bands `no_band: missing_independent_partitions`
(one source is one group, so it is descriptive; a certificate needs a manifest with disjoint groups). Its stderr printed
the next command (the `compare` form below). The first run started the build about 35 minutes into the job, after its advisor
call, which had said to start it early.

**Compare a draft: the command that was run.**

    uv run tools/voice/voice.py compare <original.md> <draft.md> --reference object-ch1 --raw \
        --dictionary-path <the personal lexicon> --timeout 3600 > compare.txt 2> compare.err

No `--json` and no `--by`: the default human output is about 15 KB and readable. The run's one useful comparison compared
the draft as it stood before the second reader's edits with a later snapshot of it (20:37 to 21:10, about 33 minutes).
The output prints a header `comparison - <hash> - partial`; coverage (original 840 sentences: 734 read, 105 unread;
draft 882: 771 read, 110 unread; failed utterances 107 and 112); structural gaps by code (`missing_predicate` 1,415 and
1,502, `ambiguous_predicate_witness`, `empty_operand`); the channel states (`resolution`, `fold`, `graph`, `flags`,
`mentions` all `unread`; `claims` `read`); then one line per row (`len`, `len_sd`, `burst`, `comma`, `semi`, `paren`,
`dash`, `q`, `ttr`, `hapax`, `wlen`, `claim`, `assert`, `neg`, `regdyn`, and others). Nine rows were `unread` (`rare`,
`jargon`, `ungrounded`, `threads`, `derivable_share`, `pointers`, `entity_density`, `edge_density`, `node_pos`).

**What the human output does not print: the reference's own values.** It printed `reference context: state=unavailable`
and only a line naming `object-ch1` with `support=59 rows`; the per-row reference trade was not in it. The run took the
reference's values from the reference file itself, with Python: `json.load(open(".../object-ch1.json"))["summaries"][row]`
gives, for a scalar row, `n=41`, the mean and the sd over the 500-word pieces. It then compared those to the draft's column
by eye. **No `inspect` command was ever run.** The `inspect` forms in `docs/voice_revision/WRITING.md` work on a saved
`--json` comparison; the run did not use them, so this document does not claim what they would have shown.

**What not to run.** Three runs produced nothing used:
- `read <draft> --raw ... --by paragraph --timeout 3600 --json` (20:16, about 21 minutes) wrote a 2.1 GB JSON that was
  never opened and was deleted. A located unit is the only reason to ask for it.
- A second `compare` of the final text against its previous snapshot (21:11, killed by hand at about 21:40, no output)
  could only re-measure edits already known (sentence splits, question trimming).
- The first `read`, run before the text was final.

Run the profiler **once, on near-final text, after the second reader's edits**, as a human-output `compare <original>
<draft> --reference <ref>`. For a piece with no earlier version, compare two snapshots of the same piece, or `read` it
and pull the reference's means from its JSON.

**Long sentences: find them with a script, not the profiler.** The run wrote a short regex splitter over the Markdown
(strip fences, tables, headings and display math; split on `.?!` before a capital) and printed sentences over 48 words. Its
first hit (146 words) was a splitting artifact of the script; seven real ones were split by hand.

**Read coverage before values.** The comparison above returned `partial`, with about 13 percent of sentences `unread`, the
document `unread`, and of the channels only `claims` read. A successful read can still carry wrong semantic readings and
structural gaps (the trial found a relative clause read as a type query). So: check the degradation codes, the claim-key
support and the failed populations before a value, and name which rows were not read.

**Waiting.** A foreground `sleep` is blocked by the harness; a foreground `until ...; sleep 5; done` loop is allowed but is
moved to the background after 180 seconds. What worked: `timeout 178 bash -c 'until [ -s FILE ]; do sleep 5; done'`
repeated, or a Monitor on a background until-loop with a notification. The run polled about 25 times during the compare
runs. A job launched with `nohup ... &` inside a backgrounded shell is reported by the harness as complete at once; the
real completion is the output file.

**Long commands.** Rohan's rule is that a command expected to run longer than about a minute goes through the clearinghouse:
`squishos-compute run auto --wait -- <cmd>`, and a detached run is waited on with `squishos-fleet clearinghouse wait <run_id>`.
The run did not use the fleet: the inputs and GSE were local and each job was a single file. About two hours of the
session's wall-clock went to GSE reads (the reference 35 minutes, the unused `read` 21, the compare 33, the killed compare
about 30). Check with `which squishos-compute` and `which squishos-fleet` (neither was found on this shell's `PATH` when
this document was written); if absent, say so in the report.


### 16. What the profiler informed in the first run, and what it did not

It informed two things, both from the one comparison that was used (draft before the second reader's edits against a later
snapshot, read against the `object-ch1` means):
- **Sentence-length spread and burstiness were high:** `len_sd` 11.2 against the reference's 8.9, `burst` 0.587 against 0.499.
  Seven long sentences, found by the script (§15), were split by hand.
- **The question rate was high:** `q` 0.017 against 0.005. The four-question list in the opening section became statements,
  and one rhetorical question in the section on significance was rewritten.

It was looked at and left: `len` (19.1 against 18.0), `comma`, word length, `ttr` (the technical terms must stay exact, so
repeating them is a cost to hold visibly, not to revise away), `paren` (lower than the reference), and `assert`, `neg`,
`regdyn`. It did not inform any content, ordering, status label, theorem number, example, figure or the abstract; those
came from the second reader, the writer's own checks against the sources, and the advisor call. The first draft was
written and saved before any profiling. The `read` and the final `compare` led to no edit. The profiler's own limit stands:
the measures that would say the register is right (`rare`, `jargon` and the structural channels) were `unread`.

**The tool's measured cost on this piece:** one used comparison (33 minutes, two edits' worth of decisions) from about two
hours of GSE time. That is the reason to run it once, late, on near-final text.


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
- **The call, as run** (both passes), from the empty room:
  `R=/tmp/main_theory_work/codex-room; cd $R && CODEX_HOME=~/.config/codex-model-only/home nohup node ~/.claude/plugins/cache/openai-codex/codex/1.0.6/scripts/codex-companion.mjs task --fresh --cwd "$R" --model "$(~/Projects/SquishOS/ops/agents/bin/codex-model high)" --effort high --prompt-file /tmp/main_theory_work/codex-prompt1.md > /tmp/main_theory_work/codex-out1.txt 2>&1 &`
  (the second pass used `codex-prompt2.md` and `codex-out2.txt`). `codex-model high` printed `gpt-6.2-sol`. The plugin version
  in the path is that of 2026-12-08; check the directory. A prompt file avoids quoting a long prompt. `task --help` is not a
  help flag (it starts a turn with that prompt).
- **Completion is the output file, not the harness.** Because the call was `nohup ... &` inside a backgrounded shell, the
  harness reported the task complete at once. The real end is the line `[codex] Turn completed.` in the out file; the run
  waited with an `until grep -q "Turn completed" <out>` loop (§15, Waiting). Pass one answered in about one to two minutes,
  pass two in about four to five (reconstructed from file timestamps).
- **Check the budget first.** `~/Projects/SquishOS/ops/agents/bin/consult-budget` prints the account's windows. In the
  first run the weekly window stood at 98 percent used before the first pass, and the passes were still made, short. Where
  the budget is gone, a second Claude reader (a reviewer given his words and the draft) takes the place, and the report
  says that Codex was not used.
- **Write your own reading to a file first.** The second reader reads cold; the lead's reading is written down before the
  reply is opened.
- **Close what you start, and only that.** `ps -axo pid,ppid,etime,command | grep -i "app-server-broker\|codex app-server"`
  showed three brokers in the run. The one started by this job was identified by its elapsed time (about 1 hour 10
  minutes) and confirmed by `ps -p <pid of the app-server> -wwE | grep CODEX_HOME` showing the model-only home; the broker
  and its child were killed. The other two (about 8 and 23 hours old) belonged to other sessions and were left.

The model sees only the prompt (it runs read-only and reads no file), so **the prompt carries everything it needs**. Pass one
(3,486 words): the framing (the author builds classical, symbolic work and "no machine learning" is the design; do not
suggest gradient-fit models), the instructions, his statement verbatim, the outline, and a digest of source facts with their
statuses. Pass two (31,839 words): the instructions, his statement, the full draft, and excerpts of the notes (the line
ranges of the complexity, learning-theory and significance-weighting notes the draft leans on). The excerpts were from the
writer's own notes. That is why the second reader is no cure for a shared note error (§19): it checks the draft against the facts it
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

10. **First:** for chapter 1 as the reference, copy `reference/object-ch1.json` into a data root and run the compatibility
    check (§15). For any other reference text, start its build in the background in the first minutes (about 35 minutes
    for 24,500 words; nothing else waits on it until Stage 5; the first run started it 35 minutes in).
11. Add his statement to a copy of the catalog; write the request with symbolic dependency tokens and no paths in units or
    evidence; compile and render the brief (§13). Report the exit codes. Expect `partial`; it stays partial until Rohan reviews
    the attributions. Treat the packet as a record of the plan, not as a source of voice.

### Stage 4: Write (one worker, fresh context)

12. The worker is briefed in the fixed form with his words verbatim, the outline, the notes, the reference and the voice
    brief. It reads, **in this order:** his statement, twice; the reference's construction; the notes; then the reference
    itself whole; then the sources, for every formula, theorem number and status it will state (§19).
13. It drafts section by section by the six steps (§11): inventory, way through, write, read as a reader. In the run the
    writer drafted straight into the venue file, section by section in order, with no separate section writers. **Save a
    named copy of the draft before any profiling** (the run's `STORY_OF_STORIES.v1.md` was saved after the first reading's
    edits and before the second reader's, which is the copy the profiler was first pointed at), and note deliberate
    departures.
14. It writes the piece into the venue file, and the voice work into scratch. A replacement helper that ignores whitespace
    differences is useful, but it leaves long single lines; the run needed a re-wrap script (fill to 118 columns, skipping
    fences, tables, headings and `$$` lines) after every batch of edits. Keep the reference's line-wrapping in mind.

### Stage 5: Check

15. **Fidelity reader** (§19, §26): every formula and status against its source, independently of the notes.
16. **Codex pass two on the full draft** (§25). Answer every finding; edit.
17. **Voice, once, after those edits, on near-final text:** one human-output `compare` against the reference (§15). Read
    coverage, then the values; pull the reference's means from its JSON. Revise only for an instruction missed, and write the
    instruction down. Find long sentences with a script, not the profiler. Do not run a `read --json`, and do not run a
    second compare of the final text.
18. **Search the file** for the byline (§22), for "designed" and "absent" against the code (§20), for banned diction (§11), and for
    the reconciliations of §17.

### Stage 6: Him

19. The lead sends the question list in one message (§23) and records his answers dated.
20. Revision workers apply his rulings, one worker per repository at a time, one commit per unit of work. A revision that
    corrects a citation or touches a paper of his is **not** made without his word (§17, §18).
21. The lead checks the final text against his statement. The piece is his to read last.

### Stage 7: Leave the next session something

22. Save what the run produced beside this guide (a new reference under `reference/`; the record, outline, request, brief,
    comparisons and Codex prompts and replies under `run/`, or a new run's folder), and record in the rulings file: the reference's name and path (including `VOICE_DATA_ROOT`), the catalog case, the brief's status, the moves of his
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
| Voice brief | catalog copy with his statement as a case; `brief` exit 1 (partial) on three reasons, a symbolic-token fix and two path refusals; rendered with `--review`; the writer only grepped it and drafted from his statement, the notes, chapter 1 and the thesis's voice documents (§13) |
| Reference | built from chapter 1 (24,462 words) as `object-ch1`, `--raw`, no `--collection`, about 35 minutes, `partial`, started late; now saved as `reference/object-ch1.json` |
| Writer | one worker, fresh context, about 1.8 hours; 12 numbered sections and a closing table; about 20,000 words against the reference's 24,500 |
| Profiling | one used comparison (about 33 minutes, `partial`, about 13 percent of sentences unread, no `inspect`), one unused `read` (21 minutes, 2.1 GB), one killed compare (about 30 minutes); the used one informed seven sentence splits and the question rate (§16) |
| Codex pass two | eleven findings; each answered |
| Him | one batch of questions (§23); a correction to "designed"; no byline; keep the constructed examples; the reconciliation reverted |

**What is still reconstructed in this document.** Taken from the run's own record (`ACTUAL_RUN_RECORD.md`, written by the
writer from its transcript) and marked there as captured or not: the commands in §13 and §15 and the Codex call in §24, the
elapsed times of the profiler runs and the reference build, and the profile values in §16. Not captured, in that record:
the exit codes of `identify`, `render-brief`, the reference build and the compare runs; the exact flags of the first `brief`
call (given in §13 as typed from memory) and of the `read`; the Codex timings (from file timestamps). The reader times, the
writer's 1.8 hours and the Codex budget figure are the lead's. The tool changes, so check each command against
`tools/voice/README.md` before running it.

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
| the brief failed three times (part ids as dependencies, a path in a unit, a path in an evidence string) | symbolic tokens, no paths (§13) |
| the reference build started 35 minutes in; a `read` and a final compare were run and not used (about 50 minutes, 2.1 GB) | build first; one human-output compare on near-final text (§15) |
| the human `compare` output did not print the reference's values | read the reference JSON's `summaries` (§15) |
| a `nohup` Codex job was reported complete at once | wait for `Turn completed` in the out file (§24) |

**What it cost.** The writer's run is the large item (about 1.8 hours, the lead's figure). Reading was cheap. About two hours
of wall-clock went to GSE reads, local and in the background; only one of the four produced anything used (§15).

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
| Heavy work on the laptop | a 35-minute build blocking the session | the background, started first; the clearinghouse if on `PATH` (§15) |
| Profiler runs that measure nothing new | a 2 GB `read --json`, a second compare of the final text | one human-output compare on near-final text (§15) |
| A brief that fails on paths and part ids | three refusals before a packet renders | tokens and no paths (§13) |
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
10. [ ] The saved `reference/object-ch1.json` was copied into a data root and its compatibility lines read as `compatible` (or it was rebuilt under a new root); a new reference text's build was started in the first minutes; the voice brief was compiled with symbolic tokens and no paths, and its exit code reported; a partial brief was not treated as reviewed or as a source of voice.
11. [ ] One writer, fresh context, briefed in the fixed form with his words verbatim; the first draft kept before profiling.
12. [ ] The writer opened the source for every formula, theorem number and status; none upgraded.
13. [ ] No two papers of his are reconciled; each quantity is in its own setting; unclear meanings are quoted and asked.
14. [ ] Manuscript versions were found and dated; the piece says once which it follows; no paper of his was edited.
15. [ ] "Designed" and "absent" were checked against the code of his projects.
16. [ ] No byline, no "one of us", no priority claim, no defence, no banned diction (a search was run).
17. [ ] A fidelity reader checked the formulas and statuses against the sources, independently of the notes.
18. [ ] One profiler comparison was run, after the second reader's edits; coverage was read before values; unread rows are named; every revision names the instruction it serves; no revision was made to move a number.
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

- `reference/object-ch1.json` and `run/` beside this guide: the data of the first run (the table above).
- `~/Projects/SquishOS/docs/voice_revision/WRITING.md`, `README.md`, `REWRITE_LOOP.md`, `COLLECTIONS.md`, `TRIAL.md`, and
  `~/Projects/SquishOS/tools/voice/README.md`: the six steps, the commands, the loop's limits.
- `~/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_work/` (`VOICE.md`, `WORKFLOW.md`,
  `RULINGS.md`, `CONTRACT.md`): how the object thesis was written, and his instructions on voice in his own words.
- `~/Projects/SquishOS/ops/agents/reference/codex-consultation.md` and `worker-brief.md`: the second reader and the brief form.
- `papers/Core Documents/What_an_<object>_is/what_an_object_is.md` (chapter 1, lines 37-1648): the default reference.
- `papers/Core Documents/main_theory/STORY_OF_STORIES.md`: the worked example's result.
- Winston and Holmes, *The Genesis Manifesto*: the professional register the thesis took as a model.
