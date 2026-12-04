# Orchestrated Multi-Agent Workflows

A working method for spreading one large piece of intellectual work (a paper, an audit, a design, a migration)
across many stateless LLM agents without losing the single mind the work needs. It covers when to fan out and when
not to; the fixed ground every worker writes against; how a worker is briefed; how workers talk to each other; how
one author takes the whole back; how the result is checked; and the mechanics of a scripted workflow runner.

This document describes the **technique**, not one implementation. The worked example (Part X) is a paper, but the
same shape serves any work that is too large for one context and too coupled to be split blindly.

---

> **CARDINAL RULE: Parallelize the labour, never the judgement.** Workers draft, check and converse in parallel.
> The ground they write against, and the whole they write into, are each held by one mind.

---

## Part I — When to fan out, and when not to

### 1. The trade

A multi-agent run buys two things: more total reasoning than one context can hold, and parallel wall-clock. It pays
for both in tokens. Anthropic's report on its research system puts agents at about four times the tokens of a chat,
and multi-agent systems at about fifteen times; token usage alone explained most of the variance in performance on
their browsing benchmark. So the question is never "would more agents help?" (they usually would). It is "is this
work worth fifteen times the tokens, and can it be decomposed without losing its coherence?"

### 2. What decomposes well

- **Breadth over independent material.** Reading many sources, auditing many files, sweeping many channels: each
  worker's result stands on its own, and the lead only merges.
- **Many lenses on one object.** Independent checks of one draft (fidelity, argument, readability, citations):
  each lens sees what the others cannot, and they meet only in the verdict.
- **Sections of one argument, once the argument is fixed.** A paper decomposes *after* its thesis, vocabulary and
  outline exist, not before.

### 3. What does not

Anthropic's own caution: multi-agent systems underperform where every agent must share the same context, or where
there are many dependencies between agents. Most coding is like this. So is writing, if the thesis is not yet
settled. Cognition's "Don't Build Multi-Agents" gives the mechanism. Every action a worker takes carries implicit
decisions, and parallel workers who cannot see each other's decisions make conflicting ones. Their example is a
game split between two subagents: one built a background in one art style, the other a character in another,
because the framing that would have aligned them was lost in delegation.

The remedy is not "never fan out". It is to decide the coupled things (thesis, terms, outline, style) *before* the
fan-out, in one mind, and hand them to every worker whole.

### 4. Scale effort to the task

Anthropic's rule of thumb: a simple fact-finding task gets one agent and a few tool calls; a comparison gets two to
four; a genuinely complex task gets ten or more. Their early failures included fifty subagents spawned for a simple
query, and workers distracting each other with too many updates. Count the workers from the decomposition, never
the other way round.

---

## Part II — The shape

### 5. Orchestrator and workers

One lead (the orchestrator) holds the plan, the state and the judgement. Workers are **stateless and narrow**: each
receives a complete brief, does one thing, writes its result somewhere durable, and hands back a reference. The
setups that hold up share this property. The main loop carries the state; when two agents are made peers sharing
one memory, coherence goes.

### 6. Files, not messages

Workers write their outputs to files (a section draft, a card, a manifest) and return a short reference. Anthropic
recommends exactly this: store the work in external systems and pass lightweight references back to the
coordinator, which prevents information loss across stages and saves the lead's context. The file is also the
provenance: what each worker produced survives the run, and can be read, diffed and re-run.

### 7. Stages, with the lead reading between them

Run a large job as several workflows in sequence, not one. After each, the lead reads the result before deciding
the next. A bad first stage then costs only itself, and the later, more expensive stages run on material the lead
has seen. Where a human owns the work, their checkpoint goes between stages too, never only at the end.

A typical sequence for a document is **draft → converse and revise → integrate and verify**, three workflows with
the lead in the loop between them (Part X).

---

## Part III — The fixed ground

### 8. The static middle

Every worker writes against the same fixed ground, handed to it whole. The name is borrowed from a
balanced-ternary design, where every reading is written as below, at or above a *static middle*: one reference,
fixed before any measurement, that makes every worker's output comparable with every other's. In a writing
workflow the static middle is four documents:

1. **The brief of the whole.** The thesis in one sentence and its supporting claims, the audience, the length, and
   what is *not* claimed.
2. **The style sheet.** Voice (who "we" is), register, how sources appear in the prose, what is never done.
3. **The glossary.** Every term the work defines, defined once. A worker may not coin a synonym for a glossary
   term.
4. **The whole outline, with every section's brief.** Each worker sees what its neighbours will cover, so it
   neither duplicates them nor contradicts them.

### 9. Why the ground comes first

The ground is where the coupled decisions live. Fixing them before the fan-out is what turns a tightly coupled
task (Part I, §3) into a decomposable one. Rewriting the ground mid-run invalidates every draft written against
the old ground, so it is agreed with the owner of the work before any worker starts.

### 10. The source is not the text

When the work draws on a large record of someone's words (meeting notes, a founder's messages, interview
transcripts), the record is the *source of the ideas*, never the prose. A worker that pastes the record produces a
dump; a worker that explains the ideas in its own voice produces a document. The style sheet says so, and the
verification stage (Part VI) checks that every idea is faithful to the record while the prose is the document's
own.

---

## Part IV — The worker's brief

### 11. Four things every brief contains

Anthropic's list: an **objective**, an **output format**, **guidance on the tools and sources** to use, and
**clear task boundaries**. Without them workers duplicate each other, overlap, or misread their task. In practice:

- **Objective:** one self-contained unit, stated as what the reader should understand when it is done, not as a
  topic.
- **Output format:** the file path, the length, the headings, and any structured side-output (§12).
- **Sources:** exactly which documents, sections and line ranges to read, and which never to load whole. A map of
  sources prepared by the lead (a *context pack*) lets each worker read its own part in isolation.
- **Boundaries:** what belongs to neighbouring sections, what the worker must not decide, and what it must not
  touch (production code, other workers' files, the ground).

### 12. The interface card

Beside its main output, each worker writes a short structured card:

- the terms it defines or relies on;
- the claims it makes that other sections will lean on;
- the claims it borrows from other sections;
- the figures or examples it wants;
- its open seams: what it could not settle.

The cards are how the later stages see the joins without reading every draft.

### 13. Decide or abstain

A worker that has nothing clear to say about something says so, and says why. An abstention is information; a
confident filler paragraph is noise that the integrator must later find and cut. Briefs make abstention a legal,
expected output.

### 14. Tools, and the machine they run on

- **Resource-heavy tools are for the lead only.** A worker that starts its own language server, database or
  indexing service multiplies memory by the number of concurrent workers. In one case, four building agents at once pushed a
  laptop past 25 GB and the session had to be quit; a language server started by each agent, measured at about
  1.5 GB apiece and growing, was the likely multiplier. Workers orient with light tools (reading files, a ranked repository map), never with per-agent servers.
- **Never load a very large document whole.** The brief names the sections and line ranges; the worker reads
  those.
- **Writing into shared state is fenced.** Workers never commit, never overwrite each other's files, and never
  modify the thing being described (in a paper about a code base, the code base). Any tool a worker runs writes
  into a fresh output location.

---

## Part V — Cross-talk by depth

### 15. The lenses' conversation

Sections written in isolation meet at seams: shared terms, shared mechanisms, claims one makes and another relies
on. The borrowed model here is a microscopy pipeline in which several independent lenses each read a volume at
their own depth. Lenses that sit at a similar depth read each other and clean up each other's view. Lenses at
different depths do not talk, because they are looking at different things. The conversation never merges them
into one lens; it yields a cleaner view for each.

As a workflow stage:

1. **Pairs by depth.** From the outline, list the pairs of sections that share mechanisms or terms: the near
   depths. Sections far apart get no pair.
2. **One worker per pair.** It reads the two drafts and their cards, and writes the connective material each
   section should carry about the other: the definitions to align, the references to add, the contradictions to
   resolve, proposed text for each side. Or it **abstains**: nothing useful to say at this depth.
3. **The composite sweep.** One worker reads *only the cards* of every section, and points to the seams no pair
   covers: a term defined two ways, a claim leaned on that no section makes, a figure wanted twice. (In the
   borrowed pipeline, the composite view points to light that no lens holds.)

### 16. The owner revises

Each section is revised by one worker, never by several at once. It receives its draft, every note addressed to
it, and the sweep's notes. It applies what improves the whole and may decline a note, with its reason written
down. Two pair workers editing one file concurrently would conflict; one reviser per section never does.

---

## Part VI — One author, then adversarial readers

### 17. The integrator

One worker takes the whole back. For a document it writes the parts that depend on everything: the abstract, the
introduction, the transitions between sections, and the conclusion. It checks that the argument develops in the
order the brief sets, and harmonizes terms against the glossary. A second worker can follow it as an editor, for
one voice and to cut repetition. There is one author, whatever the number of drafters.

### 18. Readers, each through one lens

Verification is several independent readers, each prompted to find what is wrong through one lens, never "review
this". For a document:

- **Fidelity:** every claim traced to its source; every attributed phrase checked word for word against the
  record.
- **Argument:** is it an argument or a summary? Does each section carry the claim it was given? Does anything
  overclaim?
- **The outside reader:** someone intelligent who does not know the project. Is it readable, are terms defined
  before use, do the figures help?
- **Citations and history:** every reference real, every date and attribution right (this reader may search the
  web).

A perspective-diverse panel catches failures that redundancy cannot: three identical skeptics find the same
thing three times.

### 19. Fix what the readers agree on

A final worker applies the fixes that survive: those more than one reader raised, or one reader proved against the
source. Fixes are never self-certified: the worker that wrote a sentence does not judge it.

### 20. Then an independent reader, then the owner

After the run, the lead reads the result, then an independent model reads it cold (a second model family is
useful here, prompted read-only, with the lead's own reading written down *before* the second one is opened), and
then the owner of the work. Agreement between independent readings is evidence; disagreement is a question for the
owner.

---

## Part VII — The mechanics of a scripted workflow runner

These notes are for Claude Code's Workflow tool, a JavaScript runner that orchestrates subagents deterministically.
The patterns carry over to any runner with the same primitives.

### 21. The primitives

- `agent(prompt, opts)` starts one subagent and returns a promise. Options: `label`; `phase` (a progress group);
  `schema` (a JSON Schema, which forces structured output, returned already validated); `model`; `effort` (up to
  `max`); `isolation: 'worktree'` (a fresh git worktree: costly, only for workers that mutate files in parallel);
  `agentType`. It resolves to `null` if the worker is skipped or dies, so results are filtered.
- `pipeline(items, stage1, stage2, …)` runs each item through every stage independently, with **no barrier**
  between stages: item A can be in stage three while item B is in stage one. This is the default.
- `parallel(thunks)` is a **barrier**: it waits for every thunk. Use it only when the next stage truly needs every
  result at once (deduplication across all findings, an early exit on zero, a stage that compares against all the
  others).
- `phase(title)`, `log(message)`, `args` (the run's input), `budget` (the turn's token target, if one was set) and
  `workflow(name or path, args)` (a nested run, one level deep).

### 22. The rules that bite

- The script starts with `export const meta = { name, description, phases }`, a **pure literal**: no variables,
  calls or interpolation. Phase titles must match the `phase()` calls exactly.
- Plain JavaScript, never TypeScript.
- `Date.now()`, `Math.random()` and an argument-free `new Date()` throw, because they would break resume. Pass
  timestamps in through `args`, and vary prompts by index instead of randomness.
- Concurrency is capped (at most sixteen at once, fewer on a small machine); excess agents queue.
- Subagents receive the same project instruction files as the lead; name the specific rule a stage needs rather
  than pasting the files.
- Session MCP servers are reachable from workers. That is the path by which a heavy per-agent server (Part IV, §14)
  multiplies, so briefs forbid it by name.

### 23. Pipeline by default

A barrier is justified only by a cross-item dependency. "I need to flatten first" is not one: do the flattening
inside a pipeline stage. A barrier after uneven stages wastes the fast workers' time while the slowest finishes.

For work shaped like a graph rather than a list (a pair stage that needs two particular drafts, a revision that
needs every note addressed to one section), promises compose directly: each downstream agent awaits exactly the
upstream results it needs, and nothing more.

### 24. Resume and iteration

Every run persists its script and returns a run id. After a pause, a kill or an edit, re-running the saved script
with the run id replays every unchanged `agent()` call from cache and runs only what changed. So the script is
iterated by editing its saved file, never by retyping it, and a failed late stage does not repay the early ones.

### 25. Quality patterns worth knowing

- **Adversarial verify:** several skeptics per finding, each told to refute it; the finding survives only a
  majority.
- **Perspective-diverse verify:** each verifier a distinct lens (Part VI, §18).
- **Judge panel:** several independent attempts from different angles, scored by judges, the winner kept and the
  best ideas of the others grafted on.
- **Loop until dry:** keep spawning finders until several rounds in a row find nothing new; dedupe against
  everything seen, not only against what was confirmed, or rejected findings return forever.
- **Completeness critic:** a last worker asks what is missing (a source unread, a lens not run, a claim
  unverified), and its answer is the next round's work.
- **No silent caps:** whatever bounds coverage (top-N, sampling, no retry) is logged, so a truncated run never
  reads as a complete one.

---

## Part VIII — Failure modes

| failure | what it looks like | the guard |
|---|---|---|
| Conflicting implicit decisions | two sections define one term two ways; two workers pick incompatible styles | the fixed ground (Part III); cross-talk by depth (Part V) |
| The dump | the source record pasted as prose; quotation where explanation should be | "the source is not the text" (§10); the argument reader (§18) |
| Summary substitution | the lead orchestrates from a compressed summary of prior work, not from the record | ground the lead first (Part IX) |
| Overspawn | fifty workers for a task that needed five | count from the decomposition (§4) |
| Memory blowup | per-worker servers multiplying with concurrency | heavy tools for the lead only (§14) |
| Context overload | a worker loading a very large document whole and losing its task | line-ranged sources in the brief (§11) |
| Concurrent edits | two workers revising one file | one owner per file (§16) |
| Self-certification | a worker judging its own output; a check that restates the claim | independent readers (§18–§20) |
| Barrier waste | fast workers idle behind a barrier with no cross-item need | pipeline by default (§23) |
| Silent truncation | a sampled or capped run reported as complete | no silent caps (§25) |
| Filler over abstention | confident paragraphs where the worker had nothing to say | decide or abstain (§13) |

---

## Part IX — Ground the lead before it fans out

A workflow multiplies whatever the lead understands, including what it misunderstands. So the lead's own grounding
comes first, and it is never taken from a summary. From long work across context compactions, the protocol that
held:

1. **Read the record, not a summary of it.** The owner's own words, the commit history, the prior exchanges with
   any independent reader, and the documents that connect to the task, each read directly. A compaction summary,
   or the lead's own earlier plan, is a reference, never a premise: it can name the wrong next step with complete
   confidence.
2. **Write the understanding down**, marking what is the owner's and what is the lead's construction.
3. **Check it with an independent reader**, read-only, the lead's version committed first.
4. **Bring it to the owner and have it validated** before any change is made or any worker is started.

The failure this guards against is concrete. A lead that resumed from a summary once built and ran the stage the
summary called "step one", an item of its own earlier plan, while the work the owner was waiting for sat
untouched. Another time, a component was run on the raw data instead of on the cleaned residual the owner's design
specified, because the pull-out system built in an earlier session was never carried into it. In a fan-out,
either mistake would have been copied into every worker.

---

## Part X — A worked design: a paper in three workflows

The plan below is for a large technical paper (about 20,000 to 25,000 words, fourteen sections) explaining a
classical-AI computer-vision system. It is a design, stated before the run, and it applies Parts II to VI
directly. Every worker runs at the strongest model and effort available; the owner judged one paper worth the
tokens.

**Before any workflow: the ground.** The thesis in one sentence and four hypotheses, agreed with an independent
reader and with the owner; the style sheet (the voice is the two authors'; the owner's recorded words are the
source, never the prose); the glossary; the outline with every section's brief; and a context pack that maps
every section to the exact sources and line ranges its writer reads.

**Workflow 1, drafting (14 workers, no barriers).**
- Twelve section writers, one per self-contained concept, each writing its section and its interface card. The
  introduction and conclusion are left to the integrator, since they depend on everything.
- A figure scout, who finds the saved outputs and the tools that made them, maps each planned figure to an
  existing image or to a tool that can make it, runs the tool into a fresh output location where needed, and
  records every figure's provenance.
- A diagram draftsman, who draws the system's structure as text diagrams.

The lead reads every draft and card before the next workflow.

**Workflow 2, the conversation and revision (about 27 workers).**
- About fourteen pair workers, one for each pair of sections at a near depth. Each writes the connective material
  both sections need, or abstains.
- One composite sweep over all the cards.
- Twelve revisers, one per section, each with its draft, its notes and the figure manifest.

**Workflow 3, one author and the readers (7 workers).**
- An integrator: the abstract, the introduction, the transitions, the conclusion, the check that the argument
  develops.
- An editor: one voice, and repetition cut.
- Four readers in parallel: fidelity to the record, argument, the outside reader, citations and history.
- A final hand that applies the fixes the readers agree on.

**After the runs.** The lead reads the whole. An independent model reads it cold. The owner reads it last.

About 48 workers in all. The count follows from the decomposition (twelve sections, fourteen near pairs, four
reading lenses), not from a target. A leaner variant runs one cross-talk worker per group of sections and two
readers, about 36.

---

## Part XI — The drop-in checklist

1. [ ] Is the work worth about fifteen times the tokens of doing it in one context? If not, do it in one context.
2. [ ] Is the lead grounded from the record, its understanding checked independently and validated by the owner?
3. [ ] Is the ground written and agreed: brief, style sheet, glossary, outline with every brief?
4. [ ] Is there a context pack mapping each unit of work to its exact sources?
5. [ ] Does every brief carry an objective, an output format, sources and boundaries?
6. [ ] Does every worker write to a file and return a reference, with an interface card beside it?
7. [ ] Is abstention a legal output?
8. [ ] Are heavy per-worker tools forbidden by name, and are very large documents never loaded whole?
9. [ ] Are the stages separate workflows, with the lead (and the owner) reading between them?
10. [ ] Is cross-talk limited to near pairs, with a composite sweep for the seams no pair covers?
11. [ ] Does one worker own each file, with declined notes recorded with reasons?
12. [ ] Is there one integrating author?
13. [ ] Are the readers independent, each through one lens, with fixes applied only where they agree?
14. [ ] Is the script pipeline-by-default, with barriers only for cross-item needs?
15. [ ] Are caps and samples logged?
16. [ ] Does an independent model read the result cold, and does the owner read it last?

---

## See Also

- `SEMIOTICS_OF_COMMUNICATION.md` — narrative coherence as the first order of a technical document; what the
  integrator (Part VI) is for.
- `STRUCTURED_WEB_KNOWLEDGE_EXTRACTION.md` — the LLM as parser, not source: the same discipline as "the source is
  not the text" (§10).

## Sources

- Anthropic, "How we built our multi-agent research system" (June 2025):
  <https://www.anthropic.com/engineering/built-multi-agent-research-system>. The orchestrator-worker pattern; the
  four things a subagent brief contains; effort scaled to complexity; artifacts with lightweight references;
  where multi-agent systems underperform; token economics. Simon Willison's notes on it:
  <https://simonwillison.net/2025/Jun/14/multi-agent-research-system/>.
- Cognition, "Don't Build Multi-Agents" (June 2025): <https://cognition.com/blog/dont-build-multi-agents>. Share
  context; actions carry implicit decisions; conflicting parallel decisions. Walden Yan's later note that some
  multi-agent setups do work: <https://x.com/walden_yan/status/2047054554433462360>.
- STORM (Stanford, 2024): research, multi-perspective questions, an outline, then section drafting, for
  encyclopedic articles. A summary: <https://angelina-yang.medium.com/storm-ai-agents-for-long-form-writing-50e676309cf9>.
- F. Huot et al., "Agents' Room: Narrative Generation through Multi-step Collaboration", ICLR 2025:
  <https://arxiv.org/abs/2410.02603>. Narrative writing decomposed into subtasks for specialized agents; expert
  readers preferred the results.
- PaperOrchestrator (Springer, 2026): <https://link.springer.com/article/10.1007/s44443-026-00708-4>. Outline,
  section-by-section drafting, and a full-text consistency pass: the common shape of paper-writing pipelines.
- Claude Code's Workflow tool and its authoring reference: the primitives, pipeline versus barrier, resume, and the
  quality patterns of Part VII.
