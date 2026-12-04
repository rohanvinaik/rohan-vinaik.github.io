---
tags: [paper, classical-ai, structured-symbolic-ai, hdc, society-of-mind, k-lines, near-miss, law-as-architecture, process-aware-benchmarking, biology]
type: paper
stream: classical-ai
concepts: [structured symbolic AI, structured domain, discrete ground state, lossy lenses in concurrence, clean structural signal, law-reflecting checks, law-built structure, exactly orthogonal banked substrate, informational zero, nameable difference, profile as key, K-line of recognition expectation and procedure, trust radius, conciliar recall, near-miss censor, society of agencies, per-agency curriculum, graded judgment, anytime re-normalization, process-aware benchmarking]
status: draft
---

# Structured Symbolic AI: How a Domain Thought Random Becomes a Solvable System

**Abstract.** A large family of problems is handed to machine learning because it *looks*
random. Biology is the leading case: the data are noisy, the objects crowd and blur, and the rules
seem too many to write down. This paper argues that the appearance is a category mistake. Such a
domain is not unknown. It is a *stack of structured systems*, each obeying laws we already know,
and its combined output is complicated in the way a constraint problem is complicated: the answer
is fixed by rules, and a search that ignores them takes forever. Winston stated the classical
version of this in one line: *"The act of detailed description may turn probabilistic regularities
into entirely deterministic constraints"* [8, p. 270]. Waltz's line-labeling program is its
classic demonstration [10]. The author's version is that machine learning is random spamming
constrained by output, and classical AI is compute spamming constrained by rules *and* output.

We call the architecture that makes this operational **Structured Symbolic AI (SSAI)**. Its
precondition is stated once, in §3: stated laws, a discrete ground state, an instrument whose
lossy views can each be read against one law, a structural signal that is clean for what is being
learned, and checks that are the laws evaluated on the output. Given that, the architecture has
four organs:

1. **Law-built structure.** A few deliberately lossy views ("lenses") and cheap priors, each
   measuring one thing, combined by concurrence rather than blended. This is the structure of the
   companion paper *Law as Architecture* [1] made concrete: each lens reads the observation
   against one term of the domain's law and carries that term's one thin unknown, and the priors
   are the regime key. The structure resolves most of each component of the problem. What it
   leaves is not noise but the residue where a thin unknown was guessed rather than known.
2. **A new substrate.** A deterministic hyperdimensional code, built by the author across genomic
   and abstract-reasoning systems [2–4], that departs from textbook hyperdimensional computing
   (dense random vectors, bundling, cosine) [14, 15]. Its banks are exactly orthogonal Hadamard
   rows. Its zero is informational ("no reading here; look elsewhere"). Its counts are kept, so
   each row's value decodes exactly. It is compared by a popcount, bank by bank. Because the banks
   are exact and each carries one facet, *the difference between two situations can be named*.
   Winston's learner needs exactly that, and Minsky said in 1979 that he saw no easy way to
   provide it [5, Note 11].
3. **A learner in the Minsky–Winston tradition.** A society of agencies, each defined by its own
   output check and taught from its own curriculum. Knowledge is held as K-lines keyed by
   situation profiles in the substrate. Recall is conciliar: it abstains on conflict. Revision is
   by near misses, one named difference at a time, and chance floors refuse what the sample cannot
   support.
4. **Process-aware benchmarking** of each agency's learning trajectory [20], read as an explicit,
   measured version of the supervisor Minsky called the B-brain [6, §6.4]. Minsky held that a
   child's learning-to-learn cannot be observed [6, §17.6]; an engineered society records every
   step of it.

The composition is designed to resolve the residue: the part of such problems assumed to belong
to machine learning or to intuition. It does so explicitly, deterministically and auditably. We
develop it as an evolution of Minsky's and Winston's work, section by section and with their text
(§13). We develop it against a running instantiation, the tracking of cell nuclei through
time-lapse microscopy of developing tissue (§11). And we state what runs today and what would
falsify the account (§12).

---

## 1. Two regimes, and the mistake of calling a domain random

There are two ways to get an answer out of a computer that no one has written down.

**Machine learning** assumes that the structure and dynamics of the problem space are unknown or
unknowable. Its input is training data and its oracle is an empirical result. It is optimized to
use whatever measurable signals are available to hit that result, by finding patterns and
heuristics. Its black box is not an artifact to be solved; it is inherent, and a learning system
without one would be something other than machine learning. This is genuinely valuable. It lets
us predict systems that are real and useful but whose drivers are unknown, or far too complicated
to model, such as a consumer's behavior across a whole life. It is valuable *because* we do not
always know what drives a problem.

**Classical AI** assumes the opposite: that we know what drives the problem, and that the problem
is merely complicated and noisy, so that finding the right answer naively takes too long. Its
move is to propagate the *logic* of the problem space so that the rules cut the search.

Winston's classroom demonstration is the cleanest illustration, and its details matter [9].
Coloring the map of the contiguous United States with four colors by a depth-first search that
checks each new color only against states already colored would, in his estimate, *"take more
than the lifetime of the universe"*. He added *"I'm not real sure and I don't have a proof"*, and
promised the same problem *"lickety-split in just couple of seconds"* by the next class [9,
Lecture 7, p. 2]. The slow run is not naive enumeration. It is ordinary search under an ordering
he says he *"arranged ... to be especially ugly"*, with Texas left for last, so that *"you get
yourself into a bind by your fourth choice, that you don't discover until you're 48th choice"*
[9, Lecture 8, pp. 2, 11]. The fix is to check local constraints at each assignment, so that a
blunder is found at the step that made it.

Three details from the same lecture shape this paper:

- **What to propagate.** Propagating through every reduced domain gave zero dead ends. Propagating
  only through domains reduced to a single value gave *"a couple of dead ends"* and fewer than
  1,000 constraint checks, and Winston named it the winner. *"It does seem to do some good to
  propagate through the things that have changed and been reduced to a single value"* [9,
  Lecture 8, pp. 9–10]. How much computation to spend is itself something to get right.
- **Propagation needs a seed.** Before any assignment, *"constraint propagation just sits there
  ... doing nothing"* [9, Lecture 8, p. 2]. In Waltz's line labeling the strong constraint is at
  the scene's border, and the analysis starts there [8, pp. 260, 272; 10, p. 298].
- **Order is structure too.** Winston called it *"the dirty little secret"*: *"If we had arranged
  our states from most constrained to least constrained, ordinary depth first search with none of
  this stuff we talked about today would work just fine"* [9, Lecture 8, p. 12].

The lesson is not that one trick makes an intractable search trivial. It is that every piece of
structure — which variable first, which constraint, how far to propagate — cuts the work, and
that you use all of it.

Waltz's thesis is the vision-domain proof. He built his filtering program only as a preprocessor
for a tree search, and found that *"in the first few scenes I tried, this program found a unique
label for each line"* [10, p. 19]. What remained was either *"essentially ambiguous"* or needed
more global agreement. The work grew *"proportional to the number of line segments and not an
exponential function of the number"* [10, pp. 26–27]. He attributed this to *"the value of precise
descriptions"* [10, p. 61]. Winston drew the general principles from it. First, *"when a domain is
well understood, it is often possible to describe the objects in the domain in a way that uncovers
useful, interacting constraints"* [8, p. 249]. Second, a computer that is to be intelligent *"must
exploit those constraints and regularities, no matter of what the computer happens to be made"*
[8, p. 260].

The two regimes can each be put in one line, and the lines are the author's, not Winston's.
**Machine learning is random spamming constrained by output. Classical AI is compute spamming
constrained by rules and output.** Both may spend a great deal of computation; only one is told
what the answer must satisfy before it starts. Where we do know what drives a problem, machine
learning takes what can be explained simply and spends computation on everything, everywhere, at
once. That is inefficient and inscrutable exactly where neither is necessary. Winston's own view
was milder: statistical tools are *"just part of the answer ... not the whole answer"* [13,
§1.2.3]. We claim no more from him than the principles quoted above.

**The mistake.** A domain is routinely assigned to machine learning because its data look noisy.
But noisy data are not evidence that the domain is unstructured. They are evidence that many
structured processes are superimposed and seen through a lossy instrument. The question that
decides the regime is not "is the data messy?" but "do we know the laws that generate it?" When
we do, the mess is a constraint problem in disguise.

## 2. Biology is a structured domain

Biology is the paradigm case of a domain treated as random that is in fact rigidly structured.
In one precise sense it is more structured than physics. Physics is agnostic to outcome: it is
entropically neutral and simply does what it does. Biology exists to extract meaning from entropy
in order to do one thing, live, and it is constrained twice over: by the bounds of physics, and by
energy, its supreme deciding oracle. Every process costs energy, energy is expensive, and its
absence is death. So any process that does not serve life needs a strong justification for
selection to have kept it. The consequences are laws a computational system can use directly:

- **Time runs one way.** Cells are born, live, divide and die. None reverses the sequence, none
  vanishes, and none appears from nothing. A system that concludes otherwise has made a mistake,
  and the mistake is information about the system, not about the cell.
- **Movement is expensive, so cells barely move.** They move when something pushes them (the
  world, or their neighbors in a confluent sheet), and that movement obeys Newton's second law.
  When a whole field shifts together, the shift is a measured quantity, not an uncertainty.
  Holding still also costs energy, so there is a small random jiggle: a random walk.
- **Division is expensive and rare.** It is selected for because it resets the rising cost of
  living in one unit, and one cell becomes exactly two.
- **Space is exclusive.** Two cells do not occupy one place.
- **Depth is nearly still.** Cells are fixed to a plate; floating cells are washed off when the
  plate is prepared.

The state such a system describes is also *discrete*. At every moment there is a true, countable
set of objects at true places, and one correct answer, in time as in space. The record is a
one-way, causal story with an explanation for each discrete state. That is the kind of problem
classical AI is for, and the kind of story Winston's later program set out to understand [12, 21].

The particular problems we point such a system at are friendlier still. A typical experiment
presents one cell type doing one thing in one condition, selected to emit one discrete signal:
fluorescent light. That signal is bounded by optics. It adds, it falls off past an object's edge,
and it throws a halo that fades with distance. The laws also say which reductions are safe. What
the structure holds nearly constant, here depth and short spans of time, can be flattened without
losing the answer. The structure of such a problem is not hidden; it is obvious once it is looked
for.

One more consequence follows, and the architecture leans on it everywhere: **there is no noise**,
in the working sense. When two measurements that are each correct by definition disagree, the
disagreement is information about the object — two things stacked where one was assumed, or an
object at a depth one view cannot see. It is not something to average away.

## 3. The thesis: definition and precondition

**Definition.** *Structured symbolic AI* resolves a problem by law-built structure over a lossy
instrument. It learns the residue with a classical learner whose knowledge is keyed in an exact
symbolic code and whose every judgment is a discrete check derived from the domain's laws.
"Structured" refers to conditions P1–P3 below; "symbolic" refers to the discrete checks and the
K-lines.

**The precondition, stated once.** A domain is solvable this way when:

- **P1. Its generating laws can be stated.** The laws, not a model of the data.
- **P2. Its state is discrete.** At each moment there is a true, countable configuration and one
  correct answer. Every check therefore passes or fails, and every failure names a mistake rather
  than a noise level. This is what separates biology from the consumer of §1. A consumer's
  behavior has no discrete ground state the laws fix.
- **P3. Its instrument's lossy views can each be read against one law.** Each view keeps what one
  law makes readable and drops what the laws hold constant.
- **P4. It offers a structural signal that is clean for what is being learned.** A signal is clean
  *relative to an agency* when it does not depend on the capability that agency is learning. A
  count of objects is clean for extracting them. A set of fully resolved anchor points is clean
  for following objects between them, but not for the extraction that produced it.
- **P5. The laws can be evaluated on the output as discrete checks.** Conservation of what is
  counted, exclusivity, well-formedness, exhaustion of the residue, and agreement at the anchors.

There are two kinds of check, and they must not be confused:

- **Law checks** run on the output alone: nothing overlaps, every unit is well formed, nothing
  object-like remains. They need no outside source, and they can only ever *support* a judgment.
- **Signal checks** compare the output with a clean signal. They *establish* a judgment only when
  the signal resolves individual cases, as a known-correct sample or an expert's call does. A
  signal that constrains only an aggregate, such as a count, is a stopping oracle: *keep trying*.
  It supports and never establishes.

We make five claims, in the order the architecture depends on them.

**The Structured-Domain Thesis (precondition).** Where P1–P5 hold, the problem is a classical-AI
problem, however noisy its data. It is the constraint problem of §1 at the scale of a biological
record.

**The Lossy-Lens Thesis (structure).** Most of each component of a structured problem can be
resolved by a small set of deliberately lossy views, each measuring one thing and knowing no
question, combined by concurrence. Reducing a signal before reading it raises its signal-to-noise
for categorical questions, the way a person squints at an ambiguous shape. The laws license which
reduction is safe. This looks like a contradiction of Waltz, who found that precise distinctions
produced his unique labelings and that *"one should not be afraid of semi-infinities"* [10,
pp. 299–300]. It is not. Each lens is lossy about the signal, but the joint description is the
precise description in Waltz's sense: many independent lenses, a banked profile with each reading
bound to its role, and every disagreement kept. How much of each component the structure
resolves is measured per domain. In the running instantiation it is, on the domain expert's
estimate, about three-quarters (§11).

**The Substrate Thesis (representation).** A deterministic code with exactly orthogonal banks, an
informational zero and exact counts lets every situation the structure meets be profiled cheaply.
The profile of a situation can therefore be the key under which knowledge about it is stored and
recalled, and the difference between two profiles decodes to named banks and rows.

**The Classical-Learner Thesis (learning).** Given the structure and the substrate, the residue is
learned by a society of agencies in the Minsky–Winston tradition. The knowledge is K-lines whose
values are recognitions, expectations or the structure's own procedures. They are recalled by
resemblance within a radius set on the null, revised by near misses one named difference at a
time, floored by what the sample supports, and taught from curricula composed per agency, never
from one monolithic labeled pile.

**The Process Thesis (judgment).** Each agency is judged by its learning trajectory against its
own output check. Its risk is read as three counts (resolved, abstained, wrong), never as one
rate. Beside the risk are its stability, the gap between taught and held-out cases, how its rules
settle, which kinds of answer it learns early, late or unstably, how it holds up across
conditions, and what it costs.

## 4. Structured systems and lossy views in combination

The first move is to stop looking for *the* measurement of a messy domain and to look instead for
a set of cheap, lossy, independent ones. Each is a lens: a measurement that is correct by
definition because it measures and does not judge. A lens that scores how sharp the edges of an
image slice are knows nothing about cells; it reports sharpness. A lens that scores how cleanly an
image splits into bright objects and background reports that. Each finds its own best view of the
data and speaks only where it can say something. Where it cannot, it abstains, and the abstention
is recorded as a fact. These are Minsky's agents: *"Each mental agent by itself can only do some
simple thing that needs no mind or thought at all"* [6, p. 17]. As his memo puts it, *"No single
one of these little agents knows very much by itself"* [5, p. 4].

**Combining lenses is not blending.** A body of lenses convenes on a question, and truth is
assigned by **concurrence**. Where independent views agree, the answer is taken. Where they
disagree, nothing is assigned and the disagreement is kept, because in a rigidly structured domain
it is telling us something about the object. There is classical support for refusing to blend:

- Winston warned that *"any counting scheme for combining evidence is limited, because all
  information is compressed into a singularly inexpressive number"* [8, p. 359].
- Minsky showed that feature-weighing machines lose the relations between their evidence [6,
  §19.7].
- Papert's Appearance administrator *"say[s] nothing at all when something appears both taller
  and thinner"*, and control passes to an administrator with a different kind of evidence [6,
  §10.4, p. 102].

Concurrence is the many-view case of the collection's two-views-plus-comparator operator [22].

**Independence is measured, not assumed.** Concurrence counts for something only if the lenses
fail independently. The author's genomic work found that a committee of encoders sharing one
codebook made about 100% correlated errors and bought no error correction at all. Encoders built
on different decompositions made 373 times fewer joint errors. Independence there became a
go/no-go gate that is measured before anything relies on it [3, B.2, F.4; 4, §3].

**The structure works in rounds.** It pulls out what it resolves confidently. It cleans up what
that leaves behind by the laws of the instrument; in microscopy, a removed object's halo is taken
out by the optics of its light. It then reads the remainder again from scratch. Once the obvious
cases are gone, a lens that would do damage over the whole field can be exactly right on what is
left. This is the grey-box loop of [1] (§5): resolve the informative part first, then the rest.

Alongside the lenses sit the **priors**: cheap readings of the whole field, computed once. How
dense is the signal, how is it spread, how does it vary in depth, does the field move? They decide
nothing about any object. They route the work, they set the regime under which every thin unknown
is chosen, and they bound the certainty of carrying objects through time (§5). Minsky's account of
the vision work behind *The Society of Mind* is the precedent: *"no single method ever worked well
by itself"*, and the robot *"also had to exploit other types of knowledge about which kinds of
objects were likely to be seen"* [6, Postscript, p. 324].

This structure is built by hand, from the domain's laws and a domain expert's reading of the data.
In a structured domain it gets most of the way. Its residue is not noise: the objects it cuts
wrongly, the cells it misses in crowded places, the positions it cannot carry far enough. The
residue is where the structure's thin unknowns were guessed rather than known.

## 5. The structure is law as architecture

The companion paper [1] argues that when a governing law is known, its structure should become the
network's topology:

- an nth-order law is realized as n composed first-order specialists, each supplying the one thin
  unknown it owns;
- supervision happens only at the composite;
- the error propagates through the same composition as the signal;
- the thin unknowns are recalled by resemblance from a memory;
- the physically impossible is forbidden by near-miss censors;
- the unknowns are stratified by regime.

The structure of §4 is such a network, term by term.

**The object law, and the lenses as its terms.** In the running instantiation the law for one
object reads:

- a nucleus is a contiguous, roughly spherical shape with a bright center;
- its light adds and falls off by optics;
- no two nuclei share a place.

Each lens reads the observation against one term of that law — edge, contrast, how cleanly light
parts from background, how much of the view is dark — and carries that term's one open parameter:
a scale, a depth, a reach. **A thin unknown is never fitted to a loss.** It is chosen from a small
set of physically sane values for the context (a nucleus's size, the reach of a haze) and recalled
per regime by the memory of §8. Concurrence is the composition. It is [1]'s agreement of
independent channels (its §10), not a blend. The composite, the set of objects pulled out of a
field, is what is checked against the structural signal. "Supervised only at the composite" means
here that only the composite is checked.

**The priors are the regime key.** This is [1]'s Stratification Thesis: *"the regime must be part
of the key before the law's unknowns are read off the memory"* [1, §8]. The cheap readings of §4
are that key, read once per field.

**The rounds are the grey-box loop.** [1]'s loop resolves the informative stretches, lets the law
supply values over the holes, and re-resolves under the censors [1, §4]. The rounds of §4 do the
same over a field.

**Motion is a composed law too.** A position over time is made of four terms:

- the anchor where the object was resolved;
- the motion known to be shared (the field's measured shift, which is *known*, not uncertain);
- the object's own line;
- the jiggle, a random walk whose envelope is simulated Monte-Carlo style around the prediction.

The domain expert's refinement is that the plane's motion is itself a sum of parts: a first-order
drift, a second term, and a small random floor. Motion in depth is a separate, smaller and more
stochastic law, and separating the two makes each a cleaner lens on the other.

**Uncertainty has two sources, handled differently.** The first is the known terms: how
accurately an object was resolved, bucketed by *how* it was resolved and summarized by a bound on
its mean, plus the measured shared shift. Their errors propagate through the composition, as in
[1, §10]. The second is the jiggle, the law's one thin unknown in time. It is measured, not
assumed, by an anytime-valid empirical-Bernstein confidence sequence. The one used is the
predictable plug-in sequence of Waudby-Smith and Ramdas [18, Thm. 2], a closed-form counterpart of
the sequence of Howard et al. [19]. Such a sequence bounds the *mean* of bounded observations at
every moment simultaneously. It is valid at arbitrary stopping times, so consulting it spends no
confidence [18, §1]. That validity has conditions [18, App. E.5]:

- each observation lies in a known range;
- its conditional mean is constant within a segment.

The observation here is the ratio of a look's offset to the jiggle's envelope at that elapsed
time. The sequence is kept two ways: accumulated over the whole record, and restarted at each
re-normalization. The author's answer on this was "Both": the behavior is steady, so the
accumulated sequence converges, and the restarted one is a nearly orthogonal second reading. The
sequence certifies a mean. It certifies neither one object's position nor any frame at which
nothing was looked at.

**When to look.** Each object carries its remaining error R: at an anchor, its resolution bound;
after a look, that look's own error. It also carries the elapsed time Δt since then. At every step
its budget is

  B(t) = R + U · envelope(Δt),

where U is the sequence's upper bound on the mean ratio. When B reaches the domain's tolerance (in
the instantiation, the competition's 7 µm), the object is looked at. Where U exceeds 1, the looks'
offsets are larger than the jiggle allows beyond chance: the cheap correction is no longer trusted
there, and the next look is a full re-measure. Where R alone reaches the tolerance, no look can
bring the object under it, and it is re-measured. The tolerance is the domain's and the trigger is
the guarantee's; nothing in the rule is a dial.

**The extension over time, which is this paper's and not [1]'s.** Carry by law. Look where the
certified bound says the carried answer may have left its tolerance. At the look, *re-normalize*
rather than start over: the correction is the difference between what the law predicted and what
the signal shows, and the system continues from the corrected state, as an ephemeris is re-grounded
against a new observation. A look is not an analysis from scratch. Is there a blob of signal at
the predicted place, is it black, or is the peak shifted to one side? Over a short step the
relative pattern *between* objects is conserved, so a look re-normalizes the mapping of the whole
pattern to where the jiggle has moved it; it does not re-find each object alone. An object that
shares nearly all of its filled volume with the object at the next step is the same object. What
the pattern's shift does not account for goes on to the resolution machinery. A change of profile
that is not a shift, a shape changing rather than moving, is never counted as an offset. It goes
to the agency that reads events.

**Anchors, placed unevenly on purpose.** The general pattern recurs across structured domains:
**resolve fully at a few anchors, carry by law between them, and let a certified bound decide when
a cheap look or a full re-measure is due.** Anchors are to a record what the border is to a Waltz
drawing: where the constraint is strongest and propagation starts [8, p. 272]. They are spaced
*unevenly* by design, at a third, a half and two-thirds of the record in the instantiation, so
that no regularity of their spacing is available to be learned in place of the law. Change
between anchors is linear or absent. Whatever breaks linearity across the pairwise comparisons of
the anchors is the jiggle, isolated as a clean measure of uncertainty.

Between two anchors the prediction is checked from both directions. The author's
information-theoretic argument is that two independent traces, run from opposite anchors, make
the chance that an error survives within both bounds collapse quickly. That is an argument about
the collapse of uncertainty, and it is measured, not assumed. Where the two traces agree, the
pairing is *supported*; a position between the anchors is *established* only by a full
measurement at that step (§6). The traces also carry a sandwich rule: an object absent both before
and after cannot exist in between.

**The ideal is that a full re-measure is never needed beyond the anchors.** The anchors are the
only full measurements. The cheap field readings serve as the prior on the carry's certainty, and
a cheap look at each predicted place carries every identified object through every step. The
re-measure is the fallback the bound calls when the carry fails, and each call teaches where the
laws broke.

**Where a residual is an error, and where it is an event.** The author's genomic work gave a
sharp test: a large deviation where the law is tight is an error; where the law is loose, it is a
real event [3, B.3]. It turns "failures are not noise" into a discrete decision about whether a
residual is corrected or preserved.

## 6. The clean structural signal, and checks that are the laws

What separates a domain that structured symbolic AI can train on from one it cannot is not the
amount of data. It is whether the domain supplies a structural signal clean for each thing to be
learned, and whether the laws can be evaluated against it as discrete checks. Minsky's puzzle
principle is the reason this suffices: *"We can program a computer to solve any problem by trial
and error, without knowing how to solve it in advance, provided only that we have a way to
recognize when the problem is solved"* [6, §7.3, p. 73]. The signal is a recognizer of success,
not a solution. It takes several forms, and a real domain usually offers more than one:

- **A census.** The domain says roughly how many objects there are. A count is not a label for any
  object, and it is never used to cut a set down to size: it is an oracle for *keep trying*. (In
  the instantiation the census is the same objects frame by frame, not a new population each
  frame.)
- **Anchors.** A few points resolved in full by the heavy structure. They are the reference for
  following objects once the extraction agencies have re-resolved and validated them. Until then
  they are measurements with a known error, good for measuring containment, overlap and the motion
  of a clean subset.
- **A tolerance.** A physical budget within which an answer counts as right. Pass or fail against
  it is a binary signal.
- **Known-correct samples.** Cases resolved by an independent authority. They are correct where
  they reach and silent where they do not. In the instantiation they are a random sparse sample of
  all the cells, not a census.
- **Generated measurements.** Because the heavy structure can resolve any point in full, teaching
  can have as many full measurements as it needs, at any interval, each carrying the extraction's
  own measured error, without those measurements being needed at run time.

Which signal is clean depends on what is being learned (P4):

| what is being learned | clean for it | not clean for it |
|---|---|---|
| extracting every object, and only objects | the census; the known-correct samples; the expert's call on a picture | the anchors, which the extraction produced |
| making each extracted object single | the known-correct samples; the expert's call; the count as a check | a count reached, alone (it supports) |
| following objects between anchors | re-resolved and validated anchors; generated full measurements; known-correct tracks | the traces' own agreement (it supports) |
| reading events such as division | known-correct events; the laws of the event (one becomes exactly two) | a trace that happens to fork |

Against these signals, the checks are the laws evaluated, in families any domain can instantiate:

- conservation of what is counted: nothing vanishes and nothing appears from nothing;
- exclusivity of assignment: nothing overlaps;
- well-formedness of each extracted unit: here, contiguous with one bright center;
- exhaustion of the residue: nothing object-like remains when the work is declared done;
- agreement of carried state with re-measured state at the anchors;
- the domain's discrete event rules: here, a division makes exactly two.

Each such check is deterministic and discrete, and it is interpretable at the point where it
fails. It is a test, not a generator: *"logic can be only a fraction of the reasoning; it can
serve as a test to keep us from coming to invalid conclusions, but it cannot tell us which ideas
to generate"* [6, §18.1, p. 186]. What to generate is the learner's job (§8).

**Every judgment is graded.** A check that relies on the capability being taught cannot certify
that capability, so judgments carry grades:

- **Established:** confirmed by a source independent of the capability. That means a
  known-correct sample where it reaches; the domain expert's call; the engineer's read of the
  pictures; or a full measurement at that point, for a position between anchors.
- **Supported:** consistent with the structure's own checks but not independently confirmed.
  Examples: a count reached with the lenses finding nothing in the remainder, a single dome and
  top, or two traces meeting.
- **Unresolved:** the checks disagree or are silent.

Consistency is never promoted to truth by wording. Knowledge is written from established cases.
Supported cases teach only within a category whose representative sample has been read. Unresolved
cases go to inspection. One rule is fixed and is not a policy's to change: a case resolved with a
recalled K-line's help never counts toward writing, confirming or setting the radius of that same
K-line. **The memory does not teach itself** [LAYER2_DESIGN §5.6, in the instantiation].

**The expert as oracle.** A structured domain always has one more source of truth, and it is
cheap: a domain expert who can look at a picture and say what it is. Valiant's learning protocol
allows exactly this: *"the oracle may be a human expert, a database of past observations, some
deduction system, or a combination of these"* [17, p. 1136]. Winston proposed it as future work:
*"If the machine could ask the teacher questions, it would open up another powerful kind of
finesse"* [7, p. 197]. The roles are divided:

- the engineer reads a representative sample of each bucket of confidently resolved cases;
- the expert, the one who *can* make the calls no check settles, takes the uncertain ones.

Winston's wavefront says which questions are worth the expert's time [9, Lecture 15, pp. 15–16].
A mistake just beyond what the learner nearly knows is the teaching moment. One far beyond it is
recorded and deferred. This is not labeling a dataset. It is a teacher answering the few questions
only a teacher can.

## 7. The substrate: a deterministic, exactly orthogonal code

Classical AI has always depended on its descriptions. Winston put it most strongly: *"No kind of
learning need be desperately complicated once the descriptive machinery is available, but all
constitute opaque, intractable processes without it"* [7, pp. 126–127]. And later, more briefly:
*"you can't learn anything unless you build descriptions"* [9, Lecture 15, p. 19]. The weak point
of his own learner was the machinery that compares descriptions: *"The network matching program,
although it is at the core of the entire system, is a hastily programmed, slow and stubborn
stumblebum"* [7, p. 252]. Minsky named two more obstacles:

- **The duplication problem.** *"The states of two different agencies cannot be compared unless
  those agencies themselves are virtually identical"* [6, §23.2, p. 239].
- **Random wiring.** Randomly wired distributed codes have *"very few accidental interactions"*,
  but they make it *"very hard for a transmitting-agency to learn how to exploit a
  receiving-agency's abilities"* [6, §20.9, p. 215].

**The tradition the substrate departs from.** Hyperdimensional computing already supplies much of
the machinery, and it is credited here:

- **Near-orthogonality as the point of randomness.** A new random vector is approximately
  orthogonal to everything in use, and *"the ease of making nearly orthogonal vectors is a major
  reason for using hyperdimensional representation"* [15, p. 146].
- **Signed ternary codes from accumulation.** Summing and taking the sign gives a ternary code
  unless ties are broken [15, p. 148]. Random indexing uses sparse signed codes, accumulated [15,
  p. 153].
- **Role–filler binding** [15, p. 150; 16].
- **Comparison as a popcount** of an XOR [15, p. 147].
- **Clean-up memory as nearest-neighbor search** [15, p. 146].
- **Confidence from distance to the threshold.** In sparse distributed memory, the distance of a
  summed counter from its threshold is the confidence of each output bit [14, §3.2]. Plate adds a
  no-decision region for unclear top matches [16, 2003, p. 101].

Kanerva also says outright that *"a system that works in spite of randomness is easy to design
and does not necessarily require randomness"* [15, p. 143]. Plate's analysis has *"no stochastic
operations, only randomly chosen vectors"* [16, 2003, p. 101]. So determinism alone is not what
is new.

**What is new** is the author's, built across a genomic encoder [2, 3] and an abstract-reasoning
system [4]. The genomic record describes the move as replacing *"standard HDC's probabilistic
foundation ('high-dim random vectors are ≈orthogonal whp') with deterministic structure ('exactly
orthogonal by construction'), plus the zero made load-bearing and disagreement treated as
information"* [4]. In detail:

- **Exact orthogonality, by construction.** The space is partitioned into banks. Each bank's rows
  are Hadamard rows confined to that bank [4, §1]. Rows within a bank are therefore exactly
  orthogonal, and banks share no support, so the cosine between banks is exactly zero. The price is
  stated honestly: a bank of width b holds at most b mutually orthogonal rows. That is the
  classical trade in which exact decoding limits the roles to the dimension [16, 2003, p. 71], and
  past it interference becomes statistical again [15, p. 146].
- **The partition is a deliberate return to fields.** Kanerva's holistic representation spreads
  information over every component, *"very different from the encoding of data in computers and
  databases where the bits are grouped into fields"* [15, p. 142]. The bank partition gives each
  facet of a situation its own field: its appearance, its shape, its surroundings, its regime.
  Plate's objection to role blocks (they cannot nest, and similarity between roles is hard to
  represent [16, 2003, pp. 15–16, 48]) is accepted deliberately. The facets here are flat, and
  what the learner needs is a named, non-interfering difference per facet.
- **Two readings, both kept.** A measurement is quantized to a row of its bank (a bin bound to a
  role) and counted, and the integer sum of those rows is the *count bundle*. A dot product of the
  count bundle with a regenerated row returns exactly that row's count, undiluted by any other row,
  because the rows are exactly orthogonal [instantiation, `codes.decoded`]. The sign of the bundle
  is the ternary profile. On it the same dot product is a one-bit read of presence, and its margin
  is the confidence, with no second calculation [3, A.1]. The magnitude is not recovered from the
  signs. A normalized sum *"is not affected by doubling the counts"* [15, p. 147], and
  superposition *"does not allow for recall or reconstruction ... but it does allow for
  recognition"* [16, 2003, p. 98]. So the substrate keeps the counts for the exact decode and the
  signs for cheap comparison.
- **The informational zero.** A zero means "no reading here; look elsewhere", never "nothing is
  there" [2, §9; 3, A.3]. Of the three kinds of zero (absence, structural, orthogonality), it is
  the third, which carries information [2, §9.1]. Valiant's learning protocol has the closest
  formal precedent, a value `*` meaning *"undetermined"* [17, p. 1136]. Winston's identifier
  treated partial views the same way: it *"ignores all omissions"* but rejects on *"details
  specifically forbidden"* [7, p. 227]. Three states of a bank follow:
  - not read: it makes no claim and is left out of every comparison;
  - read and quiet on both sides: agreement on absence;
  - read and quiet on one side only: a fact of difference, the dog that did not bark.
- **Disagreement inside the code.** One bank confident while its sibling is appropriately quiet
  confirms. Two loud banks that should exclude each other flag an error without consulting any
  ground truth [4, §2]. This is a law check computed in the substrate itself.
- **Values bound to roles, inside the bank.** A voxel's brightness is written bound to its role in
  its object (peak, shell, rim, hole, skirt, surroundings), as a row of its bank. Without the
  binding, a superposed profile cannot say which part a brightness belongs to [16, 2003, p. 111].
  Binding by full-width circular convolution would spread a value over every bank and break the
  partition, so here binding is a row per role and bin within one bank.
- **Cheap comparison.** A profile is packed as two bit-planes per bank, one for signs and one for
  non-zeros. Resemblance per bank is 1 − 2 × (differing dimensions)/width, exact, from popcounts
  alone, over the banks both keys write [instantiation, `codes.differing`, `codes.resemblance`].
- **The header.** Paired bits over the banks' magnitudes give a whole region or frame a cheap
  reading [3, F.1]:
  - each pair can read `00`, the header abstaining on that layer;
  - each cut is a percentile of the population's own distribution, so nothing is hand-set;
  - it needs no history, so it speaks at the first frame;
  - it is read by a bitwise vote.

  The author's ruling fixes its place: *"The header is 'metadata', not a verdict on meaning"* [3,
  F.0]. It narrows where heavier work runs and never decides what anything is. Whether it saves
  anything is measured per domain; in the genomic precedent its accuracy and size delivered and
  its routing speed-up did not [3, F.2].
- **Differences are profiles.** The difference between two profiles is itself a profile: what
  changed. Winston wrote differences as descriptions so that *"two difference descriptions can be
  compared as handily as any other pair"* [7, p. 105]. Kanerva's holistic mapping between records
  loses the pairs on which they agree [15, p. 151]. A banked delta names what changed and leaves
  the agreeing facets untouched.

**Why this is the substrate the learner needs.** Because each bank is exact and carries one facet,
the difference between a failure and the nearest success decodes to *named banks and rows*. Under
random, approximately orthogonal codes a difference is smeared across every component and names
nothing. Because the codes are regenerated deterministically, a K-line's key is reproduced
identically on any run and machine. Because one codebook writes every situation (an object, a
frame, a present case, a stored key), any two can be compared bank by bank without duplicating
agencies; that is an engineered answer to Minsky's duplication problem. Because each bank has a
meaning, the substrate keeps the "few accidental interactions" of distributed codes while
answering Minsky's objection to random wiring. The chain runs: exact profile, then K-line key,
then named difference, then censor or split (§8). It fills the gap Minsky left when he tried to fit
Winston's learning to K-lines. He saw that *"prevention pointers"* would need agents that disable
a class-accepting agent, *"I do not see any easy way to do that"*, and that *"Crucial to Winston's
scheme is the detection and analysis of Differences"* [5, Note 11, p. 21].

**Its place, and its limits.** The substrate narrows and never decides. Each of its readings is a
measurement or a route, and the decisions are the agencies' [3, F.5]. This is Kanerva's own
separation: *"the memory assigns no meaning to the data beyond the reliability estimate"* [14,
§9]. It is also Minsky's caution. He would seek the answer to the association problem not *"in any
clever coding scheme"* but in the society itself, although *"any such inventions might help make
brains more efficient"* [5, p. 10]. The organizing work stays with the decomposition into agencies.
The code makes it cheap and exact.

Four properties are **measured on each domain before anything leans on them**:

- **Capacity:** how many patterns a bank holds before it blurs. The genomic rule that accuracy
  collapses past about 1.5 writes per dimension is documented only and has not been re-run [3,
  F.4].
- **Independence of the banks' failures.** Orthogonality prevents interference in the code, not
  correlated errors in what fills it.
- **Survival:** whether what each agency needs survives in the profile. That includes an object's
  kind, and a step's where, what and why.
- **Density,** which is the data's to set: the genomic figure came from the nucleotide encoding
  and is not a law [3, F.3].

One genomic idea, "vibe collapse", is refuted by its own results and is not used [3, F.4].

The same balanced-ternary family carries the data in [1] as a smeared codebook [1, §6]. This
substrate adds exact bank orthogonality and the partition that makes a difference nameable.

## 8. The learner: a society of agencies in the Minsky–Winston tradition

With structure and substrate in place, the learner is the classical one, taken literally and
extended where the tradition left an open problem.

### 8.1 A society, not a model

The residue is divided among **agencies**, and *an agency is defined by its output check*.
Capabilities judged by the same law-reflecting check against the same clean signal form one
agency. A capability that needs a different check is a separate agency, with its own curriculum
and its own trajectory. Many thin unknowns can sit inside one agency.

This follows Minsky's definition of an agency as *"any assembly of parts considered in terms of
what it can accomplish as a unit"* [6, Glossary, p. 326]. It also follows his rule for learning:
*"The recognition of what events should be considered 'memorable' ... cannot be a single, uniform
process"*. It *"must usually be made by some other agency that has engaged the present one for a
purpose"* [5, p. 14]. The minimal learner then has *"at least three nets — G, K, and P — in which
the first controls how the second learns to operate the third"* [5, p. 16]. Here:

- G is the agency's job and its output check;
- K is its store of K-lines;
- P is the structure's own tools: the lenses, the cuts, the looks.

Each agency is also a difference-engine in Minsky's sense. Its desired situation is its check
passed; the differences that arouse it are the named differences the substrate decodes; and the
procedures it recalls act to reduce them [6, §7.8, p. 78].

Minsky's agencies depend on one another and form heterarchies, with loops [6, §1.3, §3.4]. SSAI
keeps the loops (§8.7) but makes each agency *separately taught and separately judged*. That
independence is this architecture's design, not Minsky's picture.

What the agencies learn is, in Papert's sense, administrative. *"Some of the most crucial steps in
mental growth are based not simply on acquiring new skills, but on acquiring new administrative
ways to use what one already knows"* [6, §10.4, p. 102]. The structure already has the skills; the
residue is knowing *when* to use which, at which setting, and when to give in and do the heavy
computation.

### 8.2 K-lines, and what this architecture adds to them

Minsky's definition is the starting point. *"When later activated, the K-line induces a partial
mental state resembling the one that created it"* [5, p. 1]. *"The function of a memory is to
re-create a state of mind"* [5, p. 2]. Of the approaches he surveyed, he aligned K-lines with one:
*"Remember 'methods', not answers"* [5, p. 5]. His illustration in the book is a K-line of *tools*:
smear red paint on your hands, and every tool you use on a job is marked [6, §8.1, p. 82]. He also
says what the illustration lacks. *"But suppose you had tried to use a certain wrench, and it
didn't fit. It wouldn't be so good to paint that tool red. To make our K-lines work efficiently,
we'd need more clever policies"* [6, §8.1, p. 82].

In this architecture a K-line has three parts:

- **A key:** the profile of the situation in the substrate, read within the agency's question.
  Minsky links a K-node to a goal and activates it by an "and" of the goal and a perceptual
  condition [5, pp. 7, 16]; here the goal is the agency's question, and the condition is a graded
  resemblance over an exact profile.
- **A value,** of one of three kinds:
  - a **recognition**: what the situation holds (a cell, debris, part of a cell);
  - an **expectation**: the usual change across one step, and its envelope;
  - a **procedure**: the structure's tools, in order, with their settings, the outcome, and the
    whole cost.
- **A trust radius:** the resemblance within which the K-line speaks. It is set on the null, at
  the point where the resemblance chance alone produces ends. It is never set by hand, and never
  by where one outcome's cases separate from another's.

Four of these are extensions, and are marked as such:

- **Order.** Minsky *"suppressed any discussion of sequential activity"* and noted only that *"a
  K-node could be made to activate a sequence of other K-nodes"*. He thought this obvious [5, Note
  11, p. 21]. An ordered procedure takes that direction.
- **Outcome and cost** are what Minsky's "more clever policies" asked for. Nothing in *The Society
  of Mind* makes a procedure's cost part of what a K-line records.
- **Recall by resemblance** is a composition of two of the approaches Minsky listed: a search for
  the "nearest match", and remembering methods [5, p. 5]. The first is closer to Kanerva's memory
  [14] than to Minsky's K-line.
- **The trust radius is not Minsky's level-band.** His level-band is a band of *levels* in the
  agent hierarchy to which a K-line attaches [5, p. 8; 6, §8.5]. It is not a radius of
  resemblance. Its nearest ancestor is the activation radius of a sparse distributed memory, which
  that literature sets per location [14, §2.2, §8]. The criterion differs: here the radius is set
  on the null.

The level-band survives in how a recalled procedure is applied. Minsky: *"it is not the goal of
Memory to produce a perfect hallucination ... A memory should induce a state through which we see
current reality as an instance of the remembered event"* [5, p. 8]. Here a recalled procedure fixes
the intermediate choices: which tool, at which setting, in which order. The present data at the
lower levels and the agency's whole check at the top stay free. That is *"a computation analogous
to one from the memorable past, but sensitive to present goals and circumstances"* [5, p. 9].

**The store.** K-lines live in a store descended from Kanerva's sparse distributed memory [14],
addressed in the banked code. Its read ends in a clean-up against the stored keys that names which
K-lines were recalled and how closely each resembles the cue. The instantiation uses that clean-up
directly, and adds hard locations only when a measured store outgrows a popcount scan.

Recall departs from the tradition's pooling. A sparse distributed memory sums what every activated
location holds; *"this pooling constitutes a majority rule"* [14, §2.2]. [1]'s memory returns a
closeness-weighted blend of stored coefficients [1, §6]. Here conflicting recalls are *refused*.
A procedure is discrete, and two cannot be averaged. Under concurrence a disagreement is
information. And the sparse-distributed-memory literature itself documents what pooling does to
clustered data: *"many of the active locations are activated repeatedly so that they, too, are
mostly wasted as their contents turn into noise"* [14, §8]. What carries over from [1] is the key:
a profile in the data's own code, recalled by resemblance within a radius.

### 8.3 Recall in the run is conciliar

A case is decided in five steps:

1. The present situation is written as its profile.
2. Every K-line within its trust radius speaks. A K-line that shares no written bank with the case
   makes no claim.
3. **Where the answers conflict, the agency abstains.** The hand-built structure's own path runs,
   and the abstention is recorded. This is the principle Minsky credits to Papert. When *"a single
   viewpoint produces two conflicting suggestions in a certain situation, it is often better not to
   seek a compromise, but to seek another, less ambiguous viewpoint!"* [5, p. 13]. Noncompromise is
   one of three policies Minsky lists for a recalled K-line that conflicts with present agents [6,
   §8.2, p. 83]; here the less ambiguous viewpoint is the law-built structure.
4. **Among compatible procedures the cheapest is tried first.** Cost never decides between
   conflicting answers, only between compatible procedures.
5. **A recalled procedure is applied to the present case one operation at a time.** Each operation
   must pass the domain's laws and its own local check:
   - a removal must leave none of the object's own signal behind;
   - a cut must follow a real valley between two peaks, and give parts that are each contiguous and
     each hold a peak. A part may still hold several objects and need a further cut.
   - a look must find exactly one candidate inside its envelope.

   The agency's whole check applies to the finished task, never to each step, so work that takes
   several steps can proceed.

An operation that fails its local check is refused, the next recalled procedure is tried, and the
refusal is recorded as a near miss for that K-line. That is the ill-fitting wrench, no longer
painted red.

Minsky's two kinds of negative device map onto this exactly [6, §27.2–27.3, pp. 275–276]:

- The per-operation checks are **suppressors**. A suppressor waits for a proposed action and
  blocks it.
- The near-miss rule of §8.4, applied to the situation before a procedure is recalled, is a
  **censor**. A censor *"intercept[s] the states of mind that usually precede"* the bad one and
  deflects the course early.

Winston's identifier treats a forbidden relation the same way: a MUST-NOT difference is *"such a
serious association impediment that identification of the unknown with the model is rejected
outright"* [7, pp. 213–214].

### 8.4 Revision by near misses

**Winston's near miss.** Winston defines a near miss as a sample *"quite like the concept to be
learned but which differs from that concept in only a few significant points at most"* [7, pp.
6–7]. His ideal is one respect: *"Small differences permit the machine to localize some part of its
current opinion about a concept for improvement"* [7, p. 132]. His model marks *"those relations
and properties that must and must not be in evidence"*, as emphatic MUST and MUST-NOT links [7,
pp. 121, 128]. One near miss suffices to install one [7, p. 141]. The famous result is one-shot
learning, and it rests on a teacher. The teacher chooses bona fide near misses. The learner
presumes the teacher is telling the truth: that is Winston's felicity condition [8, p. 358; 9,
Lecture 15].

**What changes when the failures come from the run.** SSAI's failures are not chosen by a teacher,
so no felicity condition guarantees that a failure is a bona fide near miss. Winston named the
hazard himself: statistics over a short sequence would forbid a property *"even though [its]
absence was by coincidence"* [7, p. 131]. He also named the older fallacy that *"frequent
appearance means importance"* [7, p. 131]. His conditional allowance is the warrant for what
follows. Relations might be made MUST *"by virtue of frequent occurrence ... done with care, with
the assumptions behind the action somehow indicated"* [7, p. 197]. The chance floor below is that
care: it stands in for the teacher's guarantee.

**The rule** follows the author's Layer-2 design [instantiation, LAYER2_DESIGN §5.4] and its
engine:

1. A near miss is a case whose outcome was not X but which recalled an X K-line inside that
   K-line's trust radius.
2. Its *candidate* difference is the row, among the banks both keys read, on which it diverges most
   from that K-line. The exact decode on the count bundle names it. Whether that difference is the
   cause is established on the case.
3. The near misses gathered on one K-line are tested against that K-line's own successes on that
   difference, by an exact test at the chance floor used everywhere (z = 3).
   - **Where the difference shows in the failures beyond chance, it becomes a censor.** This is
     Winston's MUST-NOT, and his MUST read as a veto on a missing requirement. Minsky calls both
     prevention [6, §12.3, p. 121].
   - **Where the successes are the side that varies, the K-line is split.** A new K-line is written
     whose key claims only the rows on which the successes agree, with its radius set again on its
     own null. The original is kept, and is read through its split.
   - **Where neither clears the floor, nothing is written.** The failures stay recorded, and the
     agency abstains in their situation meanwhile.

Only a censor excludes the failure's situation outright. A split changes what a K-line claims. In
Winston's terms it is closer to his drop-link generalization on the positives than to a
specialization, and it keeps the general K-line. That also honors his no-altering principle: when
a known example fails to match a general model, *"create a special-case exception model"* [8,
p. 358]. Winston names that principle as his term for one of Minsky's laws of noncompromise [8,
p. 363]. It honors Minsky's advice as well: rather than alter a working method, add censors that
*"remember particular circumstances in which M fails"* [6, §9.3, p. 96].

**A failure that differs in several respects** teaches nothing until failures like it share one
consistent difference. This is stricter than Winston. He ranked several differences by level,
formed one hypothesis per possible sole cause, kept a tree of models and backed up on
contradiction [7, pp. 147–156]. It is Winston's wait-and-see principle, *"When there is doubt about
what to do, do nothing"* [8, p. 358]. It is also Minsky's protection against *"far misses"* [5,
Note 11, p. 22]: *"Most differences are redundant. Most of the rest are accidents"* [6, §12.3,
p. 121]. Two refinements from Winston are open:

- counting one difference with several manifestations as one: he installed the arch's two support
  links jointly [7, p. 167];
- ranking differences by level before abstaining [7, p. 149].

**Generalization.** *"The examples always generalize, and the near misses always specialize"* [9,
Lecture 15, p. 13]. Here the positive side widens in two ways:

- each established success of the same outcome is written as its own K-line. The memory is keyed
  by instances, unlike Winston's single evolving model per concept. This is Minsky's accumulation,
  in which a box, a chair and a table become "something to stand on" [5, p. 13];
- the split drops claims the successes do not share.

A retraction rule — a later success that violates a censor closes it, and revision returns to
where the censor was installed, as Winston backs up [7, pp. 154–156] — is not yet stated in the
design, and is open.

**Why this closes Minsky's open problem.** Minsky tried to fit Winston's learner into K-lines and
found the two missing pieces: prevention pointers, and the detection of differences [5, Note 11].
In this architecture the exact decode names the difference, and the censor is a keyed record that
prevents. Whether the pair works in practice is a commitment the architecture could fail (§12).

### 8.5 The floors, and why few examples suffice

Three chance floors apply, each an exact test against the null at the same threshold:

- a row is kept only where it shows beyond chance;
- a K-line speaks only inside a radius its null cannot reach;
- a censor or split is written only where its difference clears the floor.

Their rationale is Valiant's learnability criterion [17], now called PAC learning (the term is not
in the 1984 paper). Two parts of it matter:

- **Decide or abstain.** Valiant's deduced expression *"never says yes when it should not but may
  say no on a small fraction of the probability space of positive examples"* [17, p. 1135]. That
  one-sided error is the architecture's rule: an abstention is allowed, a false answer is not.
- **Sample bounds, read backward.** Valiant's L(h, S) ≤ 2h(S + ln h) is the number of examples
  *sufficient* for learning [17, p. 1137]. Using it as an acceptance rule, where a rule is trusted
  only as far as the sample allows, is this architecture's inversion of it.

Floors refuse rules; they are not why few examples suffice. Few examples suffice for three
reasons:

1. **The space of rules is small by construction.** Rules range over named rows of a fixed code,
   revised one difference at a time.
2. **The structure names and sequences the intermediate concepts.** Valiant's own conclusion is
   that *"a good teacher would have to identify, name, and sequence these intermediate concepts in
   the manner of a programmer"* [17, pp. 1135–1136].
3. **Each agency nearly knows what it is learning already.** Martin's law, as stated and
   attributed by Winston: *"You cannot learn anything unless you almost know it already"* [8,
   pp. 359, 363]. The structure supplies the "almost". Winston also reads the law as built-in
   knowledge, in which learning reduces to setting *"which way a particular switch is set"* [8,
   p. 588].

Kanerva reports the same of sparse distributed memory. Single-trial learning is easy to show, and
the hard part is *"choosing an appropriate data representation"* [14, §4].

### 8.6 Cost is part of what is learned

Every tool application's cost is measured and written into its K-line. A procedure's cost is
judged over the whole task it completes: a cheap observation that forces corrections later can
lose to a dearer one that does not.

*When to give in and do the heavy computation* is itself handed an objective metric: the anytime
bound of §5. At every step it says whether the cheap correction can still be trusted. Minsky's
memo foresaw a controller of this kind. It would bias a computation to *"try a more general
method"* or *"pay more attention to the input"* without understanding its details [5, Note 5,
p. 19].

Among procedures that pass, teaching learns the cheapest by a local descent:

1. Procedures are tried cheapest first until one passes the whole check; that one is the
   incumbent.
2. On a sample of cases, the incumbent's cheaper and dearer neighbors are run too.
3. The one with the least mean whole cost that passes on every case of the sample is kept.
4. The rule is applied again at every step.

No global optimum is claimed. Winston's demonstration of partial propagation beating full
propagation on constraint checks is the classical precedent for treating how much to compute as
part of the problem [9, Lecture 8, p. 10]. His thesis names the missing faculty: an interactive
system *"will probably involve selection of one method from several possibilities among which there
are trades between speed and accuracy"* [7, p. 253]. Making cost part of what a K-line records has
no precedent in *The Society of Mind*, and is claimed as new.

### 8.7 Cooperation, and what a revision sets off

Agencies hand each other work. One that follows objects through time asks the one that finds
objects to look again where an object should be and is not. One that resolves an object as two at
a later point tells the one that cut it as one at an earlier point. This is Minsky's heterarchy:
*"when two agents need to use each other's skills, then neither one can be 'on top'"* [6, §3.4,
p. 35].

When an object is revised:

- the affected counts are recomputed;
- the old identity is retired and new identities are issued;
- every trace that touched it is re-run;
- the teaching cases built on it are marked superseded — kept, never deleted — and derived again;
- the revision is recorded with its cause.

Minsky worried that a memory which only adds connections would saturate, and asked for *"a special
revision mechanism"* [5, Note 12, p. 22]. Supersession and the floors are that mechanism.

What no agency can settle is reported as unresolved, with every reading attached. It is never
assigned by guess.

## 9. Training data, correctly understood

The most consequential error in building such a system is to collect its training data the way
machine learning does: one large pile of labeled examples, from which a flexible model is expected
to discover what matters. The classical tradition diagnosed this long ago:

- Winston rejected showing a machine *"vast numbers of As"* in the hope it would notice what
  recurs. That *"assumes that the frequently seen properties are essential ones, which can be a bad
  rule"*, and it leaves *"little possibility for skillful teaching"* [7, p. 130].
- Minsky's early reinforcement machine taught him that *"We cannot learn to solve hard problems by
  indiscriminately reinforcing agents or their connections"* [6, §7.6, p. 76].
- Minsky also warned that *"No single sense of 'good' or 'bad' can reflect much of what went on
  inside all your agencies"* [6, §9.2, p. 95].

Fed one monolithic pile, a learner of this kind would be expected to fail in three ways at once:

- every recalled case would blend incompatible regimes: [1]'s warning of a coefficient recalled
  without its regime, and the memory literature's contents that *"turn into noise"*;
- every near miss would differ in many respects, so no censor would form;
- the floors would refuse everything as chance.

The system would do nothing, and the failure would read, misleadingly, like weak features. This is
a claim about the incremental one-difference learner facing cases far from anything it nearly
knows, which is a violation of Martin's law. It is not a claim that a classical learner cannot
learn from a batch. Winston showed a batch method, a beam search from a seed over all positives
and negatives at once, that was *"better than the plant pathology books"* [9, Lecture 15, pp.
12–13].

So the training data of structured symbolic AI are **curricula, one per agency**:

- **Composed for one question.** Each agency's set holds the cases its own check judges, and
  nothing else. (§11 gives the four sets of the instantiation.)
- **Organized by context.** Cases are bucketed by *how* the structure resolved them (which lenses
  concurred, how cleanly, at what cost) and by the cheap readings of their field. A thin unknown
  means one thing in one regime and another across regimes.
- **Confident signal teaches first.** Within each bucket, the cases the independent readings agree
  on clearly teach the positive side. The engineer reads a representative sample of each bucket,
  and the uncertain calls go to the domain expert.
- **Contrasts are deliberate.** Negatives are gathered as carefully as positives, and near misses,
  the cases that almost passed, are the most valuable of all [7, p. 132].
- **Taught at the wavefront.** Failures just beyond what an agency nearly knows are taught first;
  those far beyond it are recorded and deferred [9, Lecture 15, pp. 15–16].
- **Generated, not merely collected.** The heavy structure can resolve any point of the domain in
  full, so extra full measurements are made where a curriculum needs them.
- **Progressive where time is involved.** Following is taught from single steps to longer and
  longer spans between generated full measurements, with the cheap readings acting as a bridle.
  Minsky: *"By making each step small enough ... the child will remain able to use previous skills
  to test and modify the growing new structures"* [6, §22.4, p. 229].
- **Graded.** Every case carries its grade and its source; a supported case is not dressed as an
  established one.
- **Never self-taught.** No case resolved with a K-line's help teaches that K-line (§6).

The run itself is the generator. Its execution record is never filtered when it is written, and
selection is a separate step that reads the record and never prunes it.

Is a designed curriculum just programming the machine? Winston answered in 1970 that this is
*"probably an exaggerated fear"* [7, p. 132]. Teaching is how children learn too.

That the system needs little data is not a hope in this regime. It follows from the design, and it
is tested by §12.

## 10. Judging the learner by its process

Each agency is benchmarked by its trajectory, following Process-Aware Benchmarking [20]: judge a
learner by how it acquires its rules, not by one endpoint score. At every teaching step, on
held-out whole units (whole images, whole records) that never taught it, six things are read:

- **Risk, as three counts, never one rate:** resolved and passing the check; abstained (unresolved,
  or stopped and not shown complete); and wrong. The last two both fail the agency's check, but
  they are kept apart, because turning wrong answers into abstentions is progress. A confident
  partial answer is a rule; a mislabel is a hole.
- **Stability:** how much the held-out risk moves from step to step, S = (1/(T−1)) Σ |R_t −
  R_{t+1}|.
- **The gap:** G(t), taught risk against held-out risk.
- **Rule evolution,** measured with the substrate's own delta. After each step the memory's state
  is a vector in the same banked code, and the divergence is the per-bank magnitude of the delta
  between successive states [instantiation, LAYER2_DESIGN §7.1]. The learner is benchmarked with
  the instrument it learns from. Divergence should settle as rules form. If it stays high, the
  agency is storing instances, and the answer is more structure, not more memory: *"the structures
  that result ... are so fragile and specialized that children can apply them only to contexts
  almost exactly like those in which they were learned"* [6, §10.8, p. 106].
- **Kinds of answer learned early, late or unstably,** and **robustness across conditions,** read
  as two separate axes. The classes are the kinds of answer an agency gives: a cell, debris or part
  of a cell; one object or several; continuation or division. The conditions are what change how
  well an answer can be read without changing what it is: density, depth, a record held out whole.
  Robustness is how held-out risk degrades across them.
- **Cost,** beside risk.

The trajectory also has a process-weighted summary, E_PAB = Σ w_t R_t. The single-score benchmark
is the case with all the weight on the last step. If every step's held-out risk is within ε, so is
E_PAB. Both statements are proved in Lean in the reconciled toolkit [20]. The weights w_t are a
declared choice.

**The trajectory is information about what the agency does.** A rate moving never by itself
chooses the next change.

**Plateaus.** Minsky warned that outward plateaus can hide development: *"One would observe only
'plateaus,' during which there were few apparent changes in behavior, followed by 'spurts of
growth'"* [6, §17.5, p. 178]. So a plateau is read with rule evolution. Flat risk while the K-lines
are still changing is a different state from flat risk with settled rules. Only the second forces
a decision, taken with the domain expert on the evidence:

- accept the performance;
- teach further;
- or build the structure that is missing.

Minsky's rules of development bear on the choice. *"It rarely pays to tamper with a rule that
nearly always works"* [6, §12.9, p. 127]. But once an agency *"becomes too hard to change ... it is
time to build another one"* [6, §17.7, p. 180].

**Promotion.** A taught agency takes control of a context only when its trajectory is stable and
its result is better than the hand-built path's on its own check. That is Minsky's rule for
development: *"keep each new stage suppressed ... until it passes tests to verify that it is at
least as capable as its predecessor"* [6, §17.1, p. 174].

**An explicit B-brain.** Minsky's B-brain watches the A-brain rather than the world and can
*"assess a client's mental strategy without having to understand all the details of that client's
profession"* [6, §6.4, p. 59]. He also wrote that *"certain types of mental growth can never be
directly observed at all ... those all-important 'B-brain' processes with which we learn new ways
to learn"* [6, §17.6, p. 179]. In an engineered society every K-line written, every censor formed
and every step's held-out risk is recorded. Trajectory benchmarking observes what Minsky said could
not be observed.

## 11. A running instantiation: following every nucleus through a developing tissue

The architecture is being built against a problem posed as a machine-learning competition: from
time-lapse volumetric microscopy of developing tissue, find every cell nucleus at every time point
and link each to itself through time, including through divisions. We give the mapping, not the
mechanics; the specifics of how nuclei are resolved are this domain's, and the pattern is the
paper's.

| organ | in this instantiation |
|---|---|
| the laws | a nucleus is a contiguous, roughly spherical shape with a bright center; light adds and falls off by optics; nuclei do not overlap, vanish or appear; they move when pushed, share the field's measured shift, and jiggle; they barely move in depth; they divide into exactly two |
| the lossy lenses | four views that reduce the movie from four dimensions to a plane at the depth each sees best (edge sharpness, contrast, how cleanly light parts from background, how much of the view is dark); combined by concurrence and read in rounds until the volume holds no nucleus-shaped signal |
| the priors | cheap readings of each movie, computed once: density, spread, depth profile, whether the field moves |
| the clean structural signals | the hosts' estimate of how many cells the movie holds (the same cells frame by frame), for extraction; three frames per movie resolved in full as anchors, at a third, a half and two-thirds, spaced unevenly on purpose, for following; the 7 µm tolerance; a random sparse sample of hand-annotated cells; any further frame resolvable in full for teaching |
| the substrate | sixteen banks of 512, exactly orthogonal; an object's light bound to its roles, a frame's header (its cheap readings), and a look written as three parts kept apart: the offset in micrometers, the change in the object's profile, and the pattern of its neighbors |
| the agencies | the four below |

**The four agencies**, each defined by its check, with what it learns, in the author's words where
quoted:

1. **Extraction: every cell, and only cells.**
   - *Check:* the census as "keep trying"; a remainder holding no cell-like structure; every
     annotated cell inside a taken cell where the annotation reaches.
   - *Its loop has four separate acts:*
     - continue while a round takes cells;
     - change the search when a round takes nothing but the remainder or the count says more
       remain;
     - declare completion only when every tool application finds nothing cell-like;
     - otherwise stop at the safety limit, recorded as "stopped, not shown empty", which is never
       a completion.
   - *Learns:* *"what cells look like when we pull them out, what it takes to pull out cells ...
     and not leave noise behind, reject residual crap as 'not cells', and find cells from data when
     it's harder and messier."*
2. **Singulation: one cell each.**
   - *Check:* the census, and the one-cell tooling (one dome, one top with a fall, one hump in
     depth).
   - *Its tools:* a cut along the fall between two tops; a cut between two humps in depth; a strip
     of a fringe; a join of a fragment to its whole cell. A fragment never becomes a second
     identity.
   - *Learns:* to do *"PERFECTLY (within reason)"* what the tooling already does well.
3. **Following: every cell through every frame, cheaply.**
   - *Check:* landing on its own cell at the next anchor, from both sides; positions within 7 µm
     at frames resolved in full between the anchors; the annotated tracks where they reach.
   - *Its tools:* the prediction, the Monte-Carlo envelope, the cheap look, the lenses round the
     prediction, and the full re-measure, governed by the rule of §5.
   - *Learns:* *"when and where the physics and random jitter breaks, what changes in a cell's
     position over single time points, what cheap measures resolve identity in each time point"*.
     Also how often to look, and when to climb.
4. **Division: read on every cell.**
   - *Check:* divisions found, missed and falsely called, and parent-to-daughter links right.
   - *Its tools:* the author's earlier division reader: the chapters of the cell cycle read from a
     cell's own light against its own usual, its trace aligned against the division story, and the
     mother-and-daughters relation.
   - *Learns:* confirmed divisions as K-lines, with confounders (touching non-sisters, unparted
     doublets, cells at the edge) as censors.

**The honest status** comes from an audit of 2026-09-27, checked by an independent reader.

*Extraction and singulation.* The lenses, the rounds, the anchors, the carrying and the anytime
bound run. On the domain expert's reading, the extraction already pulls out real cells from messy
data, and his estimate is that each built component is about three-quarters right. Measured on the
43 densest teaching movies:
- the extraction stops at its six-round guard while still taking cells on 4,094 of 4,126 frames;
- nothing in the run yet reads the census;
- at the anchor frames, 112 of 865 annotated cells lie inside no taken cell (67 of them failing
  only on depth), and 76 lie inside two or more.

The one-cell layer is not built, and the peaks reading it relies on is recorded as broken: it reads
zero on 58 of 75 confirmed single nuclei.

*Division.* The reader is ported and scaffolded but not wired, so no lineage is produced. A first
survey on 38 divisions in 22 movies finds the mother dimming two to four frames before her last.

*Following.* One running piece is not yet law-built as §5 requires. The motion law's constants
(drift, diffusion and floor, in the plane and in depth) are today a least-squares solve over the
annotated nuclei of 199 movies, shipped as a table the run reads. That is a fitted model inside
the carry. The audit records it as a conflict with this architecture, to be replaced by motion
measured per context and held by the following agency's expectation K-lines.

*Substrate and memory.* The carrier is built: sixteen exactly orthogonal banks of 512, the exact
row decode, and packed comparison by popcount. So is a K-line store whose recall abstains on
conflict and lets censors veto. The carrier today compares only the banks both keys write; it does
not yet score one-sided silence as a difference. The paired-bit header is not built. The profiles
this design needs have not been measured for capacity, independence or what survives in them. The
memory acts nowhere in the run: only a pilot and the tests call its recall.

*The pilot.* A pilot of teaching ran before this design was agreed. Its object memory was taught
from 115 hand-read cases and judged on 13 held out, with a held-out rate choosing each next step.
It did show one near-miss effect: after keying by how a cell was resolved, a clump that the flat
key had called one nucleus now abstained. Its position memory took the annotated tracks as its
only truth and used the anytime bound as a static certificate, not as the policy. The census, the
empty-remainder check and the full measurements at extra frames were all recorded, but no teaching
step read them, and no trajectory was run. The author's diagnosis is that it was taught the way
machine learning is taught: from one pile, against labels. The design of §§3–10 is the correction.
No agency has yet been taught under it.

## 12. What generalizes, and what would falsify it

The pattern applies wherever a domain has stated laws, a discrete ground state, a lossy but
informative instrument, and a clean structural signal. To apply it:

1. State the laws.
2. Name one lossy view per term of the law, each with its one thin unknown.
3. Read the priors as regime keys.
4. Name each clean signal and the agency it is clean for.
5. Write the law checks.
6. Define the agencies by their checks.
7. Measure the substrate's capacity, the banks' independence and what survives in the profile.
8. Compose a curriculum per agency.
9. Judge each agency by its trajectory.

A second domain shows the shape. The geosteering problem of [1] maps onto it; this is a mapping,
not a run:

- **Laws:** the reference well's response and the geometry of dip along the trajectory.
- **Lenses:** the composed response, geometry and structure specialists, each with its thin
  unknown.
- **Priors:** drilling phase and geological domain, as regime keys.
- **Clean signals:** the heel's known position; neighbors of known state; the held-out well's
  measured log where it exists.
- **Law checks:** the envelope censor, and the motion-evidence censor ("the bit cannot move through
  varying rock without the log varying").

In each such domain, the assignment to machine learning rests on the same mistake: reading the
noise of superimposed structure as the absence of structure.

Minsky called *The Society of Mind* a book of speculations: each idea *"another implement to keep
inside one's toolbox for making theories of the mind"* [6, Postscript, pp. 322–323]. This
architecture builds several of those implements in a domain with stated laws, so they can fail.
The commitments are:

1. **The lenses suffice for most of the job.** A small set of lossy lenses in concurrence resolves
   most of each component of a structured problem. If a domain's structure cannot be read by any
   combination of cheap views, the first organ does not stand.
2. **A clean signal exists for each agency.** The domain offers a structural signal that is clean
   relative to each agency, and law checks computable on its output. Without one there is nothing
   to teach against but labels, and the learner collapses into a poor imitation of machine
   learning.
3. **The substrate keeps what is needed.** Its profiles preserve what each agency needs, its banks
   fail independently, and a bank holds what it must before it blurs. All three are measured per
   domain before anything is taught.
4. **Historical continuity.** Resemblance of situation profiles predicts resemblance of the
   procedure that works. Winston named this precondition for recall by analogy: *"A situation that
   is similar to a past situation generally leads to similar results or conclusions"* [11, p. 2].
5. **The learning converges.** K-line learning with near-miss revision converges on the residue:
   each agency's trajectory settles, its rules stabilize, and its held-out wrong answers fall
   without its abstentions swallowing the gain. A trajectory whose rule evolution never settles
   says the structure, not the memory, is incomplete.
6. **Cost falls as the agencies learn.** Fewer full measurements, cheaper looks, and the same or
   better passes, toward no full re-measure beyond the anchors. If teaching made the system more
   accurate only by making it more expensive, the economic half of the thesis would fail.

## 13. The lineage: what this takes from Minsky and Winston, and where it goes further

The author's claim is that SSAI is an evolution of the Minsky–Winston program. Winston's thesis
names Minsky and Papert among those who *"contributed significantly to the technical content"* [7,
p. 2]. *The Society of Mind* builds its account of learning on *"a computer program developed by
Patrick Winston in 1970"*, with the external teacher replaced by the concern of an agency inside
the learner [6, §12.2, p. 120]. The table sets each move beside its source.

| the classical idea | where | what SSAI adds or changes |
|---|---|---|
| a mind as a society of simple agents; agencies judged by what they accomplish as a unit | [6] p. 17, p. 23, Glossary | agencies defined by their output checks, separately taught and judged; lenses as agents that measure one thing and know no question |
| memorability judged by the engaging agency; three nets G, K, P | [5] pp. 14, 16 | G is the agency's check, K its store, P the structure's own tools |
| K-lines re-create a partial state; remember methods, not answers | [5] pp. 1–5; [6] §8.1 | keys as exact profiles; values of three kinds; order, outcome and whole cost recorded; the wrench's "more clever policies" as per-operation checks and recorded refusals |
| the level-band | [5] p. 8; [6] §8.5 | kept as the rule of application; a separate trust radius, set on the null, governs recall |
| noncompromise; Papert's administrators | [5] p. 13; [6] §3.2, §8.2, §10.4 | conciliar recall: conflict abstains, the law-built structure is the less ambiguous viewpoint |
| censors and suppressors; learning from failure | [6] §9.3, §27.2–27.3 | censors formed from near misses and keyed on the situation; per-operation law checks as suppressors |
| prevention pointers and difference detection, "no easy way" | [5] Note 11 | the exact decode names the difference; the censor is a keyed, stored prevention |
| near misses; MUST and MUST-NOT; one-shot learning under a trusted teacher | [7] pp. 6–7, 121–141; [8] p. 358 | failures from the run, not a teacher, so a chance floor stands in for the felicity condition, on Winston's own conditional allowance [7] p. 197 |
| the matcher as the bottleneck | [7] p. 252 | correspondence fixed by construction where the law-built structure fixes the roles; a popcount in place of a graph search (a correspondence step is still needed where the number of parts varies) |
| differences as descriptions | [7] p. 105 | deltas in the same exact code, naming what changed and leaving the rest untouched |
| the duplication problem; the objection to random wiring | [6] §23.2, §20.9 | one deterministic codebook for every situation; banks with meaning and exactly zero crosstalk |
| describe-to-explain; convergent intelligence; constraint propagation (Waltz) | [8] pp. 249, 260, 270; [10] | lenses and law checks as the description; anchors as the border where propagation starts |
| no tuned numbers | [7] p. 224; [11] p. 16 | nothing is a dial: radii set on the null, confidence levels set from the measured trade-off between cost and passes |
| ask the teacher; the wavefront; Martin's law | [7] p. 197; [9] L15; [8] p. 359 | the domain expert as oracle for the uncertain calls; curricula taught at each agency's wavefront |
| the B-brain; learning-to-learn cannot be observed; stages suppressed until tested | [6] §6.4, §17.6, §17.1 | process-aware benchmarking as a measured B-brain over recorded trajectories; promotion only when better than the hand-built path |
| speed against accuracy in an interactive system | [7] p. 253 | cost as part of what a K-line records, learned by local descent under the check |
| directed perception; the "opposite polarity" to bulldozer computing | [12] pp. 346, 351 | the bound directs a cheap look where the carried answer may have drifted; heavy computation placed under the structure's understanding (the author's claim; Winston only poses the problem) |

What is not taken is as important:

- Minsky's cross-exclusion, in which *"the most active agent will quickly 'lock out' all the
  others"* [6, §16.4, p. 166], would assign truth by one voice.
- The sparse distributed memory's majority pooling blends.
- Winston's weighting formula for ranking models is one he himself disowned.

## 14. Conclusion

The problems offered as proof that a domain needs machine learning — noisy images, crowded
objects, behavior that looks stochastic — are rarely evidence that the domain is unknown. They are
evidence that many known structures are superimposed and seen through a lossy instrument.

- Build the structure from the laws, with cheap lenses that each measure one thing and agree or
  disagree informatively, and let it resolve what it can.
- Give the domain's own clean signals their place as the checks, and evaluate the laws against
  them as explicit, discrete tests.
- Write every situation in a deterministic, exactly orthogonal code, so that it can be the key of
  a memory and so that the difference between two situations has a name.
- Let a society of classical learners learn the residue from curricula composed for each of their
  questions, judged by their trajectories: K-lines of recognition, expectation and procedure,
  recalled conciliarly, revised by named near misses, and floored by what the sample supports.

The learning machinery is Minsky's and Winston's; the substrate is new; the work is the substrate
and the composition together. The claim is that the composition does, explicitly and cheaply, what
the scaling era assumed only a black box could do.

---

## References

Locators: memo pages for [5]; the 1988 Touchstone paperback for [6]; printed pages of the 1970
report for [7]; the May 1993 corrected printing for [8]; OCW transcript pages for [9].

[1] R. Vinaik. *Law as Architecture: Differential-Equation Structure as Network Topology, with a
Recollective Memory and Coherent-Replicate Imputation.* Companion paper, this collection. (The
governing law made into the network; thin unknowns per regime; error propagated through the law;
the grey-box loop; the recollective memory.)

[2] R. Vinaik. *Orthogonal Ternary Projection: A Theory of Geometric Information and Informational
Zeros.* Version 1.0, November 2025, this collection. (The informational zero and its taxonomy,
§9; progressive revelation; complementary sparsity.)

[3] R. Vinaik. *The GenomeVault HDC Substrate and the Cell-Tracking Intelligence Layer.*
Engineering record (the instantiation's `docs/HDC_SUBSTRATE.md`), with its GenomeVault sources
sha256-pinned. (Accumulate-then-sign and the margin as confidence, A.1; Hadamard-signed sparse
codes, A.2; orthogonal ternary projection, A.3; the independent committee, B.2; the
template-residual test, B.3; the self-calibrating header and the ruling that it is metadata, F.0–F.1;
status corrections, F.4.)

[4] R. Vinaik. *HDC / Vector-Symbolic Techniques — a grounded catalogue.* This collection
(`main_theory/HDC_VECTOR_SYMBOLIC_TECHNIQUES.md`), 2026. (The bank-partitioned Hadamard substrate of
the abstract-reasoning system, §1; cross-bank consistency, §2; codebook independence as a gate, §3;
status labels.)

[5] M. Minsky. *K-Lines: A Theory of Memory.* MIT AI Memo 516, June 1979; revised in Cognitive
Science 4(2):117–133, 1980, doi:10.1207/s15516709cog0402_1.

[6] M. Minsky. *The Society of Mind.* Simon & Schuster, 1986 (pages from the Touchstone paperback,
1988).

[7] P. H. Winston. *Learning Structural Descriptions from Examples.* Ph.D. thesis, MIT, January
1970; issued as MIT Project MAC TR-76 and MIT AI-TR-231, September 1970. Condensed in P. H. Winston
(ed.), *The Psychology of Computer Vision*, McGraw-Hill, 1975.

[8] P. H. Winston. *Artificial Intelligence*, 3rd ed. Addison-Wesley, 1992. (Ch. 12, symbolic
constraints and propagation, pp. 249–281; Ch. 16, learning by analyzing differences, pp. 349–363.)

[9] P. H. Winston. *6.034 Artificial Intelligence*, Fall 2010. MIT OpenCourseWare lecture
transcripts: Lecture 7, "Constraints: Interpreting Line Drawings"; Lecture 8, "Constraints: Search,
Domain Reduction"; Lecture 15, "Learning: Near Misses, Felicity Conditions".

[10] D. L. Waltz. *Generating Semantic Descriptions From Drawings of Scenes With Shadows.* MIT
AI-TR-271, November 1972.

[11] P. H. Winston. *Learning and Reasoning by Analogy: The Details.* MIT AI Memo 520, 1979
(revised 1980); the long form of Communications of the ACM 23(12), 1980.

[12] P. H. Winston. *The Strong Story Hypothesis and the Directed Perception Hypothesis.* AAAI Fall
Symposium FS-11-01, 2011, pp. 345–352.

[13] P. H. Winston. *The Next 50 Years: A Personal View.* Preprint, 2012 (MIT DSpace
1721.1/108137).

[14] P. Kanerva. *Sparse Distributed Memory.* MIT Press, 1988. Mechanics quoted from P. Kanerva,
"Sparse Distributed Memory and Related Models," RIACS TR 92.10, 1992, published as ch. 3 of M. H.
Hassoun (ed.), *Associative Neural Memories*, Oxford University Press, 1993, pp. 50–76.

[15] P. Kanerva. *Hyperdimensional Computing: An Introduction to Computing in Distributed
Representation with High-Dimensional Random Vectors.* Cognitive Computation 1(2):139–159, 2009,
doi:10.1007/s12559-009-9009-8.

[16] T. A. Plate. *Holographic Reduced Representations.* IEEE Transactions on Neural Networks
6(3):623–641, 1995; and *Holographic Reduced Representation: Distributed Representation for
Cognitive Structures*, CSLI Lecture Notes 150, CSLI Publications, 2003.

[17] L. G. Valiant. *A Theory of the Learnable.* Communications of the ACM 27(11):1134–1142, 1984,
doi:10.1145/1968.1972.

[18] I. Waudby-Smith and A. Ramdas. *Estimating Means of Bounded Random Variables by Betting.*
Journal of the Royal Statistical Society Series B 86(1):1–27, 2024 (with discussion),
doi:10.1093/jrsssb/qkad009. (The predictable plug-in empirical-Bernstein confidence sequence,
Thm. 2; the paper's headline result is its betting sequences, which it reports as tighter.)

[19] S. R. Howard, A. Ramdas, J. McAuliffe and J. Sekhon. *Time-uniform, nonparametric,
nonasymptotic confidence sequences.* Annals of Statistics 49(2):1055–1080, 2021.

[20] P. Pal. *Process-Aware Benchmarking*: the toolkit pabkit and the position paper *Position:
Process Makes Perfect — Transforming How We Benchmark Machine Learning Models* (manuscript, 2025).
Completed as its author intended, with the mathematics proved in Lean, in
github.com/rohanvinaik/pabkit-reconciled. (Stability, the generalization gap, rule-formation
divergence, early, late and unstable classes, robustness, E_PAB.)

[21] R. Vinaik. *Understanding, Mechanized: Reviving and Extending Winston's Strong Story
Hypothesis.* Companion paper, this collection. (The same near-miss and coherence machinery at the
level of narrative.)

[22] R. Vinaik. *Two-Faced Meaning: A Relational Account of Irony, Humor, and the "Subjective" Tail
of Machine Understanding.* Companion paper, this collection. (The two-views-plus-comparator
operator, of which concurrence is the many-view case.)

---

*Status: framework statement with a running instantiation. In the instantiation the law-built
structure runs: the lenses, the rounds, the anchors, the carrying and the anytime bound. On the
domain expert's estimate each built component is about three-quarters right. The motion law's
constants there are still a fit, to be replaced. The one-cell layer and the division links are not
yet built. The substrate's carrier and a K-line store are built; the memory acts in no run yet. The
per-agency curricula, the teaching and the process-aware benchmarking follow a design agreed in
full before any teaching resumes. That design and its derivation are kept with the instantiation,
in `cell_tracking/docs/exchanges/codex/design_from_the_top_v4.md`. It separates the author's
stated design from the engineering constructions agreed with it. Where this paper states the
near-miss rule in its three outcomes (censor, split, nothing) and the risk as three counts, it
follows the author's Layer-2 design over that record's shorter wording.*
