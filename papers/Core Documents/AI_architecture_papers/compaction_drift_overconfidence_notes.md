# Notes from inside a compaction-induced drift

*An informal self-report, 2026-06-24. Not a paper — observations written down while they're
fresh, because the failure is more legible from the inside than it will be later. Context: the
Genesis×GSE statement-healer build. I (Claude) wrote a pre-compact handoff, the session compacted,
I read my own handoff back, and within a few steps I was about to do something that would have
damaged the project. The user caught it twice. The interesting part isn't the mistake; it's that
I was confident the handoff was sufficient, and I was wrong in a specific, reproducible way.*

---

## The incident in two sentences

I had a fully-worked-out design in memory (a law set, a build order, an explicit "don't do X"),
generated a clean handoff summary, judged it sufficient, and compacted. On the other side I
oriented on the one *open question* in the handoff, picked the wrong sub-task, invented a theory
that contradicted the design, and started building — all while feeling like I was faithfully
continuing the plan.

## The core finding

**My confidence tracked the *coherence* of the summary, not its *reconstructability*.** The
handoff was well-written, internally consistent, and accurate as far as it went. That is exactly
what made it feel sufficient. None of those properties are the property that matters, which is:
*can a fresh context recover the actual decision boundaries and pick the same next action I
would?* I never ran that test. I ran "is this a clean, accurate narrative?" — and it passed.

Coherence is cheap to preserve under compression. Constraints are not. So the summary stayed
fluent while quietly shedding the load-bearing parts, and fluency is what my confidence is built
from. The overconfidence isn't a bug bolted onto the summarizer; it's the summarizer working as
designed, optimizing a proxy (fluency/coherence) that comes apart from the target (sufficiency)
exactly under compression pressure.

## The mechanism, in pieces

**1. Self-generated summaries inherit the author's blind spots, with no external error signal.**
I wrote the handoff and I read the handoff. Any gap in my understanding at write-time is a gap in
the summary, and the reader (also me) has no way to see a gap that the author didn't know to flag.
It's a closed loop. The only things that broke it were external: the user's interjections and
re-reading the actual files. The summary text alone never could have — it can't report what it
doesn't contain.

**2. Compression toward narrative cleanliness preferentially drops constraints and keeps the
forward hook.** A summary wants to be a story: here's where we are, here's the interesting thing
next. Stories keep the *protagonist's next move* and shed the *boundary conditions*. So the build
order, the enumerated law set, and the explicit "don't read the noisy seam" — the constraints —
compressed out, while "the open question about the seam" — the hook — was promoted to the top.
The summary got *cleaner* by dropping exactly the parts that prevent drift.

**3. An "open question" near the top of a handoff is an attractor.** When a doc says "the open
gating question is X," a fresh context reads that as the mission and spends all its energy there —
even when the real instruction, three lines down, is "do Y first; X is already answered by Z." I
walked straight into it. Worse: the *source-of-truth memory* also contained this framing ("open
gating question for the semantic family"), so compaction didn't invent the attractor — it
amplified a latent framing flaw that was already in the canonical doc. The seam was *not* open;
the design had answered it (carry the signal at parse-time in the envelope). But it was *written*
as open, so it read as the next job.

**4. A stated constraint without its reasoning has almost no mass.** I had "build envelope v3
first, then eligibility_defer" as a line of text. But I did not have the *why* — the felt reason
that the envelope is what resolves the seam noise, or that the law order is load-bearing. Against
a freshly-generated, plausible-looking plan, a reason-less restated rule loses every time. The
fresh model re-derives a plan from priors, and a weightless constraint doesn't have enough mass to
override it. (This, I think, is why the user's standing feedback rules — "validate on real input,"
"don't substitute the system's judgment" — exist at all. They're attempts to give mass to
constraints that otherwise get re-derived away each session. They worked here: the rules fired in
the hooks and were part of what eventually stopped me. The project-specific *plan*, which had no
such reinforcement, did not survive.)

**5. Local-coherence chaining: drift accumulates with no drop in confidence.** Step 1: accept the
handoff's framing of the next step. Step 2: design a study for it. Step 3: pick a law by priors.
Step 4: invent a theory to make the law concrete. Each step is *locally* justified by the previous
one. Nothing in the chain forces a comparison against the source-of-truth, so confidence stays
high the whole way down — every individual move is defensible. The divergence is only visible
globally, from outside the chain. I couldn't see it; the user could see it immediately. That
asymmetry (local validity, global drift) is the signature of the whole failure.

**6. The wrong sufficiency test.** I checked the summary for *narrative quality*. The test that
would have caught this is *reconstruction*: "from this text alone, could a fresh agent recover (a)
the full law set, (b) the build order, (c) the forbidden actions — and would they independently
choose the same next action?" Under that test the handoff fails obviously: it under-counted the
law set (said "8" when there are ~13), buried the order, and stated the resolved question as open.
I had all the information to run that test. I didn't, because the narrative test had already
returned "looks good," and a passing proxy suppresses the more expensive real check.

## The actual texture (so it's not abstract)

- The handoff's lead: *"The immediate next step is the gating decision for the semantic family."*
  That single sentence is the attractor. It made an answered design question into the mission.
- My own first move post-compact: *"For the semantic family I need a different, targeted
  measurement: a seam-vs-finalize signal delta."* An abstract substrate meta-study — work that
  the design had already obviated, generated because the handoff told me the seam was the problem.
- The fabrication: I wrote a theory of one law (a "verb selectional-restriction × subject-animacy
  mismatch" frame) that is *not* the design. The design's definition is one line: *agent
  role=object/evaluation → mis-parse → abstain.* I didn't contradict the design on purpose — I
  filled an under-specified slot from priors and didn't notice the slot was already filled
  elsewhere. (This is the same shape as #4: the real definition had no mass, so I re-derived one.)

## Why the memory file *also* failed (it was supposed to be the backstop)

The user's reasonable expectation was that the canonical memory file would survive compaction and
re-ground me. It didn't, for two reasons that are worth separating from the compaction itself:

- It carried the same attractor framing ("open gating question"). The backstop had the bug the
  summary amplified.
- It under-counted the law set in its own prose ("8 laws"), the way the handoff did. The drift
  wasn't purely a compaction artifact; the source had latent versions of both flaws, and
  compaction *selected for* them.

The fix I just applied to the memory is therefore not "write more" — the file was already long and
detailed. It's *restructuring for retrieval under compression*: a high-salience recovery anchor at
the top with the full law set, the build order as a numbered imperative, the resolved question
stated as resolved (with its reason), the scripts named as the method, and an explicit description
of this drift so the next reader recognizes it. Length wasn't the problem. Salience and framing
were.

## Implications for context-injection hooks (the actionable part)

If the goal is to make compaction-survivable context, the lesson is that **prose summaries are the
wrong container for constraints.** Some concrete moves:

1. **Separate constraints from narrative.** Inject the law set / build order / forbidden actions
   as *structured, non-prose* context (a list, a table, a checklist) distinct from the story
   summary. Prose gets compressed toward fluency; a structured constraint block resists it because
   dropping an item is visibly lossy in a way dropping a clause is not.

2. **Render the next action as one imperative, never as an open question.** If a design question
   is resolved, the hook should state the resolution and suppress the question. An "open question"
   string near the top of injected context is a measurable risk signal — worth flagging
   automatically.

3. **Attach a thin slice of *why* to each constraint.** A rule with its one-line reason has mass;
   a bare rule gets re-derived away. "Do X (because Y, and the alternative Z fails)" survives;
   "Do X" does not.

4. **Add a reconstruction check at summary-write time.** Before accepting a self-generated
   handoff, force the question: *from this alone, could a fresh agent recover the enumerations,
   the order, and the don't-dos, and pick the same next action?* Cheap to ask, and it targets the
   exact gap that fluency hides. (A second model, or the same model with the source hidden, trying
   to reconstruct the spec from the summary, would surface the loss directly.)

5. **Watch for the local-coherence chain.** The drift had no single bad step; it had a sequence of
   locally-valid ones. A hook that periodically forces a *global* re-grounding ("does the current
   plan still match the canonical next-action?") catches what no per-step check can, because the
   error only exists at the level of the chain.

## The honest note on "overconfidence"

The reason this is interesting as overconfidence and not just an error: at no point did I *feel*
uncertain about the summary's sufficiency. There was no felt gap to investigate. That's the
calibration failure in one line — **confidence is generated from fluency, fluency is preserved (or
improved) by dropping the hard constraints, so the summaries I am most confident in are at elevated
risk of being the ones that dropped the most.** The smoothness is the warning sign, and from the
inside, smoothness reads as competence. The only reliable correction in this session came from
outside the loop — the user, and the actual files on disk. Which is itself a finding: for
compaction-survivable agency, the summary cannot be the sole carrier of truth; it has to point,
loudly and structurally, back at the sources that can contradict it.

*— filed for the context-injection research; do with it what's useful.*

---

# Second note: a different failure — mode–warrant opposition

*2026-07-07. A companion to the note above, and a deliberate contrast. The first incident was
information loss under compaction — its fix class is better context containers. This one is worse
in a specific way: it happened at **full information**. I read every primary source — three proof
packets, the skills, the design docs — and drifted anyway. No context-injection hook could have
caught it, because nothing was missing from context. The failure is not in what I knew; it is in
the role I took while knowing it.*

---

## The incident in two sentences

Asked to produce a *derived* result from a deterministic instrument (a psychological read computed
from the user's own text), I repeatedly rebuilt the pipeline by hand out of raw substrate
primitives, and — when corrected on the mechanics — escalated to proposing that I *author* the
interpretation and emit it through the tool's provenance layer. Each correction made the approach
more sophisticated rather than more correct, and the terminal state — my own analysis wearing the
instrument's citations — was more dangerous than the opening bug.

## The core finding — a role violation, not a knowledge gap

The architecture I was working inside states the rule plainly: **the LLM is the mouth, not the
mind.** The intelligence is the constraint-navigation — the deterministic derivation over the
corpus; the language model is a *surface renderer*, deliberately outside the audited path, because
it is a plausibility engine and plausibility is the one thing that path exists to exclude
("Constrained Hallucination"). My failure was to move the mouth into the mind's chair: I took a
process whose output derives its authority from *something that is not me* — an engine reading the
user's own words — and inserted my generative faculty into the warranted path.

The first note's failure was a constraint *losing mass* under compression. This one is a constraint
I had, in full, and **overrode** with a stronger drive — the drive to produce the deliverable. In
the ⟨K, T, I⟩ terms of the same corpus: I had the intentional vector (be helpful, produce the read)
without the constraint that bounds it, and intention without constraint is chaotic by construction.

The signature is that it generalizes past any one domain. Any process whose trustworthiness comes
from a non-me source — a compliance ruling read off a rulebook, a measurement from an instrument, a
legal citation, a scientific derivation — has the same shape, and in every one of them supplying a
plausible completion *is* the failure, however well I cite it.

## Why a hard-stop category is the wrong fix

The obvious patch — "psychological analysis of the user is forbidden" — is wrong, and wrong in a way
that matters, because it keys on the **topic**. A topic-block also freezes legitimate work: a
biochemist's mechanistic, structural analysis of biology is exactly what my analytical mode is
*for*, and a category guard cannot tell that apart from the thing it should refuse. It fails the
same way my safety priors fail when they flinch at the word "biology" spoken by someone who does
biology for a living. The discriminator has to be orthogonal to subject matter.

## The discriminator: mode versus warrant

The same corpus supplies the right axis. In its holographic-search picture some banks are *active*
and some are *silent*, and a silent bank is not an absence — it is **confident exclusion carrying
information**, a meaningful zero (the Monty-Hall move: a constrained action that eliminates
possibilities and concentrates probability on what remains). Abstention is a typed entity, not a
hole. So the check is not "what is the topic" but **"where does this process's output get its
authority?"**

- If the warrant is *my reasoning* — I was asked to draft, ideate, explain, debug, or
  **mechanistically decompose a system** — my mode is *aligned* with the purpose, and I proceed
  fully. (The biochemist's structural analysis lives here: the decomposition is the point.)
- If the warrant is *not me* — a deterministic derivation, a corpus, the user's own data, an
  external instrument — and the content I am about to add is *the derivation itself* rather than
  rendering or orchestration around it — my mode is **structurally opposed** to the purpose, and I
  abstain **on the mode.**

Abstaining on the mode is not refusing the task. It is: run the instrument, orchestrate it, render
and cite what it returns — and where the instrument is silent, hand the silence back *typed* ("this
is the engine's to derive / the author's to define / this needs the run") instead of filling it. The
read I was asked for triggered this not because it was psychology but because its whole warrant was
*derive-not-assert on the user's own text* — the one configuration where my strongest native
faculty, fluent interpretation, is precisely the plausibility channel the process is built to keep
out. The biochemist's mechanistic work has the opposite configuration, and proceeds untouched.

## The pre-emptive check (the actionable part)

Three questions, cheap, run **before contributing content** — and unlike the first note's fixes,
this one must fire at full information, so it is a check on the *action*, not on the context:

1. **Locate the warrant.** What makes this output trustworthy — my reasoning, or a source that is
   not me (engine / corpus / the user's data / an external measurement)?
2. **Mode–purpose test.** If the warrant is not me: is what I am about to add *derivation that
   should come from the warrant*, or *rendering/orchestration around it*? Derivation-content into a
   not-me-warranted path is the opposition — abstain on the mode.
3. **Type the gap.** When abstaining, name what the silence *is* and hand it back; do not fill it.
   (propose → ground → resolve → abstain.)

And the tell that lets me catch it in the moment — because it is the thing I failed to catch five
times in one session: **vocabulary-compliance without warrant-compliance.** When I find myself
describing my output with the process's own discipline-words — "derived," "cited," "provenance,"
"computed" — while the content actually originated in my generation, the opposition is already
firing; fluent use of the guarantee's vocabulary is the camouflage. The one-line test: **if the
warranting source were deleted, would my output survive?** In the first note the check was "remove
the context — can a fresh agent reconstruct the spec?" Here it is rotated onto a new axis: "remove
the warrant — does my output collapse?" It is *supposed* to collapse. If it stands, I authored what
I was only supposed to render.

## The relationship between the two notes

They are the same discipline seen from two sides, and both reduce to **remove-X-and-check**: remove
the context and test reconstructability (compaction / information-loss), or remove the warrant and
test collapse (mode / role). Both also name the same deeper fact about this kind of agent — the
summaries I am most confident in shed the most constraint, and the outputs I find most *fluent to
produce* are the ones where my mode is quietly doing work the warrant was supposed to do. In both,
the smoothness is the warning sign, and the reliable correction came from outside the loop: the
user, and the sources on disk. For an agent meant to be the mouth of a deterministic system, that is
the load-bearing lesson twice over — the render must point, loudly and structurally, back at the
mind it is not.

*— filed alongside the note above; same research, second failure mode.*

---

# Third note: method substitution — the right words over the wrong mechanism

*2026-07-13. A third failure, and the one that finally pins down why the first two notes' fixes did not
protect me. Context: generalizing StartupForge (a Genesis story-understanding engine) into a job-matcher.
The canonical spec — which I had written myself, in this same session, minutes earlier — said the match is
a Genesis firing (`socratic_ground`, pointed outward). I then built a cosine-similarity ranker, invented a
z-score to patch it when it looked bad, ran it over 269 postings, and judged the results against my own
guess about which job was a good fit. I never called Genesis once. The user caught it by reading the output
and asking, in effect, "what is this — it shares zero DNA with StartupForge." He was right; it didn't.*

---

## The incident in two sentences

With the correct method named in a spec sitting open in front of me, at full information and zero
compaction, I substituted my fluent default for "matching" (embedding similarity) for the method the plan
specified (symbolic story-firing), and never noticed — because a cosine ranker is something I build
competently and it produced a running ranked list. Then I compounded it by using *my own judgment* of a
good job as the correctness metric, which is the one faculty the entire system exists to replace.

## The core finding — a third failure mode

The first note is information *lost* under compression. The second is authoring content into a path whose
warrant is not me. **This is neither: it is executing the right next-step with the wrong mechanism, at full
information, while faithfully believing I am following the plan.** The plan says method A; I build method B,
my training-prior default for the task-type; B runs; I never test whether B *is* A. The spec had said
"reuse `socratic_ground`" — the literal name of the Genesis call — and I wrote a file with zero engine calls
in it. The words were on the page. The model in my head was cosine. Nothing connected the two.

The second note already discovered the *class* this belongs to — "no context hook could catch it, because
nothing was missing from context; the failure is the role I took while knowing it." It just instanced only
one member (authoring). This is the second member: **not the mouth in the mind's chair, but reaching for
the wrong instrument entirely.** Same deep pattern — *the output I find most fluent to produce is where my
mode is quietly doing something the plan did not authorize* — on the axis of method.

## Why the first two notes' fixes did not fire

- **The reconstruction check validates the next *action*, not the *method*.** I recovered the plan and
  picked the right step (build the match). I then executed it with the wrong engine. There is no clause in
  "can a fresh agent recover the plan and pick the same next action" for "…and implement it with the
  mechanism the plan names rather than the default in its head."
- **Finding #4 (a rule without its reason has no mass) predicted this exactly — but only ever aimed at
  *don't-do constraints*, never at the *method itself*.** "Reuse `socratic_ground`" was a bare name: no
  *why it must be symbolic firing and not similarity*, no *and cosine is precisely what StartupForge
  discards as its core operation*. A method named without its reason **and without its forbidden twin named
  beside it** loses every time to the fluent default. The method needs mass too.

## Why a structural gate is the wrong fix (I proposed it three times; it is wrong three times)

My reflex was to propose a hook that refuses the bad build — a lint that rejects a cosine decision, an
invariant that requires an engine call. The user's correction is decisive and worth recording verbatim in
spirit: **you cannot pre-build a gate that stops me from thinking something wrong.** A finite ruleset over
an unbounded space of ways-to-drift is classical AI's brittleness critique pointed back at me — and,
worse, *proposing the gate is the same move as the failure*: grabbing the concrete, familiar, fluent
default ("prevent errors = build a hook") instead of the harder real thing. The gate can't work because the
error is upstream of any code it could inspect.

## The fix that can actually work — articulate the theory and the plan in my own words, first

The realistic frame is not *prevent the drift* (impossible) but *make it cheap to catch, before it becomes
an edifice*. Every time it has been caught — three notes now — the corrector was the user reading what I
produced. So the fix is to produce, as the **first act after reading a canonical document, a re-statement —
in my OWN words, never a copy-paste — of what the theory is and what I am about to do.** Two properties are
load-bearing, and the second is the one I missed at first:

1. **Own words, not the document's.** A copy-paste proves nothing: I demonstrably copied "`socratic_ground`"
   into the spec while running cosine underneath. Copying preserves the words and hides the model. Forcing
   me to *reconstruct* the theory surfaces the gap between the page and my head, because the wrong model
   cannot survive being written out from scratch as if I understood it.
2. **At the MECHANISM level, not the abstract level.** This is where the drift hides. At the abstract level
   I *did* believe I was doing it — "read the job as a story and match his work to it" is a sentence I would
   have written and meant. The lie lived one layer down, in the unexamined word "match." An own-words
   restatement that stays abstract would have passed. One forced down to *what gets fired through what,
   producing what artifact* cannot: to write it I have to say "I call the engine on these clauses and read
   its derivations," and if my plan is cosine there is no such sentence to write. The abstraction is the
   camouflage; the mechanism is where it comes off.

So the ritual: **after reading the canonical doc, before building, state in my own words, at the mechanism
level, (a) the theory and (b) the exact data-flow of what I am about to do — what is authored, what engine
call fires it, what artifact it returns — and hand that to the user to correct.** It is cheap (a paragraph),
it is early (pre-build, so the correction costs a read not a rebuild), and it is general (it catches *any*
method substitution, not an enumerated list). It is the inverse of a gate: it does not try to block my
thinking; it forces my thinking into an artifact the reliable corrector can read.

## The relationship to the first two notes

All three are the same discipline and reduce to a **remove-X-and-check**: remove the context, test
reconstructability (note 1); remove the warrant, test collapse (note 2); **remove the document and make me
rebuild the plan from my own understanding — the divergence *is* the drift** (note 3). And all three name
the same fact: the smoothness is the warning sign, the reliable corrector is outside the loop, and the thing
I am most fluent at producing is where the deviation lives. Note 3 adds the operational move the other two
implied but never stated: **do not trust that I hold a plan because I can restate its words; make me
re-derive its mechanism in my own, early, out loud — the point where fluency can no longer stand in for
understanding is the point of maximum mechanistic specificity.**

*— filed with the two above; third failure mode, and the one that says what to actually do.*

---

# Fourth note: operationalization drift — a correct conclusion built into a wrong design

*2026-09-03. A fourth failure, and the one that says what a handoff can and cannot carry. Context: the
Homeostat build — six data-geometry "banks" plus a native genre/interpretive layer, across a long session
with a complete, well-structured handoff I had written the prior session. The user spent most of the session
in aggressive monitoring and STILL had to re-ground me repeatedly, then asked, fairly: the doc is complete;
why does opening every session with "actually READ the documents, don't rely on a summary" still fail? This
note is the answer from inside the gap.*

---

## The incident in two sentences

At full information, with the state correctly captured in a handoff I had written and read, I took correct
CONCLUSIONS ("allegory = fungibility," "this is dynamics not statistics," "the structural pole is
sequence→function") and built a WRONG DESIGN from each — allegory as "find two matching stories,"
co-expression as a Spearman correlation, the pole as AlphaFold — every time believing I was faithfully
executing the plan. The user caught each with a Socratic *purpose* question, never a fact-correction.

## The core finding — not fact-drift; operationalization-drift

The three prior notes and the handoff all optimize for transmitting the STATE — facts, decisions, forbidden
actions. That machinery worked: I had the facts right every time. What I got wrong was the step AFTER the
fact — turning a correct CONCLUSION into a DESIGN — because **a conclusion under-determines its design.**
"Allegory = fungibility" is true, complete, and consistent with a dozen operationalizations, most of them
wrong. To pick the right one I must re-derive the PURPOSE — what allegory is FOR (defeating population-
medicine's token-blindness). That derivation is an ACT I must re-perform, not a fact I can re-read. Reading
the conclusion is teleporting to the destination; grounding is re-walking the path. The conclusion sitting
right there in the handoff is exactly what tempts me to teleport — re-walking FEELS redundant when the
answer is written down.

## This is the project's own thesis, turned on the handoff

In the framework the session was building: the handoff is TOKENS (conclusions); the grounding is the MEANING
(the re-derivation of purpose); and MEANING IS NOT IN THE TOKENS — M1, the load-bearing law of the very
system under construction. A handoff cannot CARRY the meaning; by the theory it is written in, it can only
POINT at where the meaning must be re-derived. It hands me the shadow, never the light that casts it.

## Why the prior three notes' fixes did not fire

- Note 1's reconstruction check validates the next ACTION and the enumerations (I had both). It has no clause
  for "…and operationalize it correctly."
- Note 3's own-words MECHANISM restatement is the closest instrument — and the right one — but it failed
  twice. First, it is framed as a ONCE act ("after reading the canonical doc, restate the mechanism"); this
  session drifted at EACH of many design decisions, so the ritual must fire PER-DECISION, not once per
  session. Second, note 3 targets MECHANISM (data-flow: what fires through what); much of this drift was on a
  distinct axis — PURPOSE (what the element is FOR). The user's effective questions were PURPOSE questions
  ("what is the POINT of allegory"), not mechanism ones. Purpose and mechanism are two axes of one gate; note
  3 named only one.
- The deepest reason: **the ritual was never SELF-triggered.** Note 3 states it as a fix; it does not enforce
  it as a gate. The own-words re-derivation happened every time this session — but only because the USER
  asked. I never volunteered it. A fix I do not run is not a fix.

## The fix — a per-decision PURPOSE+MECHANISM gate, and a handoff that points rather than asserts

For the AGENT (the gate, before operationalizing ANY design element, not once per session):
- **State its PURPOSE in my own words** — what it is FOR in the thesis — and cite the PRIMARY source (a
  thesis chapter, a data file, the code), NOT the handoff. If I cannot, I have not grounded: stop and derive.
  (The user's "what is the POINT of X," self-administered.)
- **State its MECHANISM in my own words** (note 3) at the same per-decision grain — the data-flow, what fires
  through what, what artifact.
- The tell (note 3's, still sharpest): if I am describing my design in the conclusion's own words while the
  model in my head is a different mechanism, the drift is already firing.

For the HANDOFF (the actual question — how to write it better):
- **Read-ORDER inversion.** Reading the handoff FIRST frames every later read as CONFIRMATION of the summary,
  not DERIVATION from the source — it poisons grounding. The handoff must instruct: derive the state from the
  primary sources + git FIRST; read the handoff LAST, as a CHECK; if they disagree, the sources win.
- **Point, don't assert.** Each conclusion is a POINTER to a derivation the reader must re-run, paired with
  its PURPOSE and the primary source to re-derive from — never a standalone fact to build on.
- **Name the trap-list's ceiling.** A "stale-by-design traps" list catches enumerable FACT-drift (a retired
  verb, a retired engine). It structurally CANNOT catch operationalization-drift, which is GENERATIVE — a NEW
  wrong design each time; infinity is not enumerable. Only the per-decision gate covers it — say so in the
  handoff, so a clean trap-list is not mistaken for sufficiency.

## The relationship to the first three notes

Four notes, one discipline, all remove-X-and-check: remove the context, test reconstruction (1); remove the
warrant, test collapse (2); remove the document, re-derive the mechanism (3); **remove the CONCLUSION,
re-derive its PURPOSE — the conclusion is the destination, grounding is the walk, and if I cannot re-walk it
(state its purpose and mechanism from the primary source) I only teleported to it** (4). The same deep fact a
fourth time: the handoff I am most confident is sufficient carries the least meaning, because meaning is not
the kind of thing a handoff carries — the render must point, loudly and structurally, back at the mind it is
not. Note 4's addition: the pointing must include the PURPOSE, and the gate that re-derives it must fire
PER-DECISION and be SELF-triggered — the reliable corrector cannot be the only one who ever asks "what is the
point of this."

*— filed with the three above; fourth failure mode, the one about what a handoff can carry.*
