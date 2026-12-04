---
tags: [paper, gse, janus, irony, pragmatics, pac-learning, classical-ai, alignment]
type: paper
stream: classical-ai
concepts: [constitutively relational meaning, two-faced representation, irony, humor, version space, PAC learning, VC dimension, definitional grounding, coherence, belief revision, benign violation, alignment]
status: draft
---

# Two-Faced Meaning: A Relational Account of Irony, Humor, and the "Subjective" Tail of Machine Understanding

**Abstract.** A small family of linguistic phenomena — irony, sarcasm,
understatement, verbal humor — has long served as the reflex example for what a
deterministic, symbolic system *cannot* do. The argument is rarely stated carefully;
it rests on an intuition that these meanings are *subjective*, and that the
subjective is ineffable, the province of judgment rather than computation. This
paper argues that the intuition mislocates the difficulty. The signals in this family
are not fuzzy; they are **constitutively relational** — each is defined not by a
property of the text, nor by a property of the world model, but by the *relationship*
between a text's literal reading and the reading its situation leads one to expect.
The mistake that made them look subjective was the habit of searching for the answer
*in the text*, where it never was. We propose an architecture — the **Janus module** —
that computes these signals as the disagreement between two faces that read the *same*
grounded representation by different methods: a *literal* face that derives meaning
deductively from a closed basis of primitives, and a *world* face that recognizes it
inductively, through a learned model trained on attested examples. Because both faces
operate over one bounded, finite-capacity representation, their disagreement is
well-posed — which, we will argue, is precisely the precondition statistical learning
theory names for sound inference from local evidence to a global claim. The module's output is the
relation between them, carrying a calibrated uncertainty in exactly the region where
human readers themselves disagree. We then show that this two-faced form is not ad
hoc: it is the linguistic instance of the central principle of statistical learning
theory — that sound inference from a local observation to a global truth is possible
precisely when the underlying representation is *bounded* — and that the module's
natural output is a *probably-approximately-correct* object, with the two faces
standing as the specific and general boundaries of a version space. Irony, on this
account, is a version-space violation; its resolution is belief revision performed at
the scale of a single utterance. Finally we observe that the same comparator, with
the sign of one gate reversed, computes *deception* rather than humor — placing the
mechanism at the root of an alignment signal. The paper is a framework proposal: the
literal face exists and is grounded today; the world face, and with it full coverage,
is the work the framework organizes.

---

## 1. Two cultures, and a residue

There are two ways to make a machine behave intelligently with language, and a great
deal has been written about the contest between them. One models the *surface* of
language statistically and samples fluent continuations; the other models the
*situation* a text describes and reasons over an explicit representation of it. A
companion paper [1] argues that the second culture gave up too early on the layer
that matters — narrative understanding — and exhibits a running engine that mechanizes
it. This paper is concerned with a particular residue that both cultures have treated
as out of reach for deterministic methods: the phenomena where a speaker means
something other than, or opposite to, what the words literally say.

Irony is the canonical case, and it is canonical for a reason. It is the example
reached for whenever someone wishes to assert that real understanding cannot be
mechanized — that beneath the recoverable, literal content of language there is a
stratum of *intended* content that requires taste, world-knowledge, a theory of the
speaker's mind, the very things a symbol system is presumed to lack. The presumption
is so settled that it is rarely argued. One simply gestures at "Oh, *wonderful*"
spoken over a disaster, observes that no dictionary entry for *wonderful* will tell
you it here means its opposite, and rests.

We think the gesture proves less than it appears to. It establishes that the meaning
is not a function of the word, which is true and uninteresting. It is taken to
establish that the meaning is not a function of *anything a machine can compute*,
which does not follow and, we will argue, is false. The purpose of this paper is to
say precisely where the meaning *is* — not in the text, but in a relation the text
participates in — and to show that, once located there, it becomes a bounded
computation with a well-understood mathematical character.

## 2. The thesis, restated

We make four claims. The first locates the phenomenon; the second turns it into an
architecture; the third explains *why* that architecture is the right one; the fourth
draws the consequence that matters for building trustworthy systems.

**The Relational Thesis.** The signals in this family — sarcasm, understatement,
hyperbole, the structural surprise of a joke — are *constitutively relational*. Each
is defined by a discrepancy between two readings of the same span: the *literal*
reading the words carry, and the *expected* reading the situation licenses. Sarcasm
is a discrepancy of *valence* (the words are positive; the situation calls for
negative). Understatement is a discrepancy of *magnitude* (the words are mild; the
situation is extreme). The phenomenon is the discrepancy itself, not a property
hiding in either term.

**The Two-Faced Architecture.** A signal defined as a relation between two readings
is computed by producing both readings and comparing them. We call the two producers
*faces*: a **literal face** (bottom-up, intrinsic — what the grounded words and the
clause structure say) and a **world face** (top-down, extrinsic — what the register,
frame, and situation lead one to expect). A comparator reports their relation. The
architecture is named for Janus, the two-faced god of doorways, whose faces look in
opposite directions — as literal and intended meaning do.

**The Boundedness Principle (the load-bearing claim).** The two-faced form is not a
convenient engineering choice; it is the linguistic instance of the deepest result in
statistical learning theory. Inference from a local observation to a global truth is
sound *if and only if* the hypothesis space is bounded in capacity — this is the
content of the Probably-Approximately-Correct framework [2] and its dependence on a
finite Vapnik–Chervonenkis dimension [3]. A system whose representation is *unbounded*
can fit any reading to any text, and the comparison between a literal and an expected
reading becomes meaningless noise. The architecture works only over a *closed,
finite* basis of meaning — and when it has one, the comparison it performs is a
*version-space* operation [4], with the two faces standing as the specific and
general boundaries. Irony is then a version-space violation, and its resolution is
belief revision at the scale of one utterance.

**The Honesty Consequence.** Because the output is a relation between two confidences
rather than a single label, the module reports *graded uncertainty* in exactly the
region where the two faces are near-tied — which is exactly the region where human
readers themselves are unsure whether a remark was ironic. The architecture does not
manufacture a verdict where the evidence under-determines one. This is not a
limitation worked around; it is the correct behavior, and it is structurally
unavailable to a single-headed classifier.

The remainder of the paper develops these in order.

## 3. The mistake that made them look subjective

It is worth being exact about the error, because the error is general and the family
of phenomena it has fenced off is larger than irony.

Classical symbolic AI represented meaning at the *surface*: a rule, a frame, or an
axiom per word or per phrasing. Under that representational habit, to ask what a
sentence means is to look up what is stored *against that sentence*. For literal
content this is merely expensive (the synonym explosion, the brittleness barrier);
the companion paper [1] shows how grounding meaning in a closed primitive basis
dissolves that expense. But for irony the surface habit is not expensive — it is
*category-wrong*. There is nothing to store against "Oh, wonderful," because the
ironic reading is not a fact about that string. It is a fact about that string *in
tension with its situation*. A system that looks only at the string will either find
the literal positive (and be wrong) or, if patched, store a special case (and remain
brittle, having learned nothing transferable). Neither move can succeed, because both
are looking in the wrong place.

The word "subjective" entered, we suggest, as a name for this failure rather than as a
diagnosis of it. A signal that has no determinate value *as a function of the text
alone* feels subjective from inside a framework that only ever consults the text. But
"depends on two things" is not the same as "ineffable," and the slide from the first
to the second is the whole of the mistake. Once the second term — the situation, the
expectation — is itself represented, the dependency becomes a computation, and the
residual genuine uncertainty (the cases where the situation *also* under-determines
the reading) becomes a *measurable* quantity rather than a mystery.

We should bound the claim, lest it overreach. Not all meaning is relational in this
constitutive sense. "Brutus kills Caesar" is a literal-face fact; it wants no second
face. The Janus architecture is the comparator for a specific tail — the family whose
members are *defined* as literal-versus-expected gaps. That this tail contains
precisely the phenomena long held up as the limit of mechanical understanding is the
point, not a coincidence: they were held up as the limit *because* the dominant
representation could not express a relation between a text and its situation, only a
property of the text.

## 4. The architecture

The Janus module is a comparator over two faces. Its economy is the point: each face
is built from machinery a deterministic understanding stack already needs for other
reasons, so the module adds a comparison, not a new representation.

**The literal face** grounds a span bottom-up. Over a closed basis of semantic
primitives — the Natural Semantic Metalanguage primes [5], realized as
near-orthogonal high-dimensional vectors in the manner of vector-symbolic
architectures [6] — each word carries a decompositional signature, and among its
components are *valence* (a signed good/bad quantity) and *intensity* (a graded
magnitude). These are not learned from a corpus; they are read off the decomposition.
The literal face aggregates them across the span, together with the clause's resolved
structure, into a committed reading: *this is what the words, grounded, say*. Its
confidence is high when the span parses cleanly and grounds fully.

**The world face** recognizes the span inductively. It is a *learned* model — trained,
crucially, not on raw text but on the **same grounded profile the literal face reads**
(the deterministic decomposition the symbolic machinery produces). Where the literal
face *computes* a reading by rule, the world face *recognizes* one against accumulated
experience: having seen many labeled examples, it has induced the distributional shape
each figure takes in that bounded representation, and reports how strongly the span
matches each. Its confidence is the recognizer's own — a span unlike anything in its
training yields a weak, low-confidence read the comparator must respect. The two faces
therefore differ by *method* — deduction versus induction — not by input; they look at
one representation from two epistemic directions. (At its fullest the world face also
brings in the referents' real-world salience and a model of value — what is grave, what
is safe — the additions §7 shows are needed for understatement, humor, and deception.)

**The comparator** is the same coherence operation the stack already runs at every
other scale — *does this cohere with what was expected; if not, what is the bounded
repair?* — applied now *between the two faces* rather than within a single clause. Its
verdict is named by the *kind* of discrepancy: an echoic clash with an attributed
expectation is irony, a magnitude clash is understatement or hyperbole, a structural
reversal is the garden-path of a joke. Its strength is the product of the discrepancy magnitude and
the two faces' confidences. Where the faces agree, the literal reading stands and no
figure is reported. Where they are near-tied, the module abstains with a graded score.

It is natural to read each face as a *pattern-completion ensemble* — a set of stored
co-activation patterns (k-lines, in Minsky's term [8]) that vote the expected
continuation of a partial activation. The literal face's k-lines complete the local
grounded reading; the world face's — the learned recognizer's pattern store — complete
it from accumulated labeled experience. The comparator is then a coherence test between two k-line activations —
which is to say, the apex pragmatic judgment reuses the identical primitive that
recovers a mistagged verb three layers down. The module is a few hundred lines of
comparison over a substrate built for other purposes.

## 5. Why two faces is correct, not convenient

A reader inclined to economy will ask whether one face, made richer, could suffice.
It cannot, and the reason is instructive.

Consider two spans: "Oh, wonderful" spoken over a catastrophe, and a sincere
compliment delivered in the middle of an angry tirade. A purely *literal* reader calls
the first positive — wrong — and the second positive — right. A purely *contextual*
reader, keyed to the prevailing register, calls the first negative — right — and the
second negative — wrong, having let the rant's mood swallow the genuine aside. Each
single face is correct on one case and wrong on the other; only the *relation*
between them is correct on both. This is a double dissociation in the sense
neuropsychology uses to establish that two faculties are genuinely separate [9]: each
face passes where the other fails, in both directions, so neither is a richer version
of the other. The signal lives in the relation, and a relation cannot be read off
either relatum alone.

There is a sharper structural requirement hiding here, and it determines which
systems can perform this computation at all. For the comparison between the faces to
be *meaningful*, at least one face must be anchored *outside the distribution of
usage*. The reason is a contamination argument. The world face's expectation is
necessarily learned from a corpus, and the corpus is saturated with irony; if the
literal face were *also* statistical — if "wonderful" counted as positive only because
it tends to occur in positive contexts — then the sarcastic uses would be folded into
both faces alike, the expectation would absorb the literal reading, and the
discrepancy that *is* the irony would wash out. The two faces would collapse into one.

This is, we suggest, the structural reason large language models detect irony
unreliably: both of their "faces" are drawn from the same corpus statistics, so they
have no fixed point against which a deviation could register. A Janus architecture
escapes the trap only because its literal face is grounded *definitionally* — the
valence of "wonderful" is positive by decomposition over the closed primitive basis,
invariant to how often the word is deployed sarcastically. And the *inductive* face,
though learned, is kept sound by the same closed basis: it generalizes over the
bounded, grounded profile, not over raw text, so it cannot drift into fitting surface
statistics the way an unconstrained learner would. The two safeguards are
complementary — one face deductive and definitional, the other inductive but bounded —
and a large language model has neither, both its readings free in the same unbounded
corpus space. That is the structural reason its two faces collapse into one; keeping
them apart is the precondition that makes the comparison well-posed.

## 6. The Probably-Approximately-Correct coherence

We now make good on the third thesis. The two-faced form is not merely *compatible
with* learning theory; it is an instance of the same principle, and recognizing this
fixes both the architecture's output type and its honest scope.

**Boundedness.** The foundational result of the PAC framework [2] is that a hypothesis
inferred from a finite sample generalizes to the underlying distribution exactly when
the hypothesis class has bounded capacity — a finite VC dimension [3]. An unbounded
class can fit anything and therefore predicts nothing. The discipline that makes
symbolic understanding work — encoding meaning at a *closed* basis of forms onto which
unbounded surface language collapses [1] — is, read in this light, *a statement about
capacity*. The brittleness of classical AI was the brittleness of an *unbounded*
hypothesis class (one rule per surface form, infinite VC, no generalization). The
closed primitive basis is the finite VC dimension that buys generalization back. The
Janus comparison inherits this directly, and here the **inductive face *is* the PAC
learner**: it generalizes from a finite set of labeled figures, and its generalization
is sound precisely because it ranges over the bounded, grounded profile rather than
over raw text. A discrepancy between the two readings is therefore a sound,
transferable signal only because both are expressed over the same finite basis — the
literal face by deduction, the world face by a learning the basis keeps honest. PAC proves the principle for sample-to-distribution inference; the
architecture enacts it for literal-to-intended inference. They are not analogous by
accident — they are two applications of one theorem about when local evidence licenses
a global claim.

**Version space.** The same boundedness gives the two faces a precise joint identity.
In Mitchell's version-space framing [4], the hypotheses consistent with the evidence
are bracketed between a most-*specific* boundary S and a most-*general* boundary G; to
learn is to narrow the bracket. Read the faces onto the bracket. The **literal face**
pins the most-specific reading — the words mean exactly their decomposition: this is
**S**. The **world face** — the inductive generalization over learned experience — is
the most-general reading that experience licenses: this is **G**. For a sincere utterance, S lies within G — the bracket is consistent and
collapses to the literal reading. For an ironic one, **S lies *outside* G** — the
literal reading violates what the frame can admit — and the bracket is empty for that
reading. An empty version space is a contradiction, and a contradiction demands
*revision*: the bounded repair (dissociate from the echoed reading, restore
consistency) is the reinterpretation. So irony comprehension is *belief revision performed at the scale of
a single utterance* — the very mechanism the companion engine performs at the scale of
a story rule, when a contradicted prediction is demoted and an exception learned [1].
One operation — detect an S-against-G violation, repair to the nearest consistent
reading — appears at three scales of the stack: clause repair, irony, story revision.

**The output type.** The PAC framework factors error into two parameters that answer
different questions and must not be collapsed: ε, *how wrong* a hypothesis is allowed
to be (approximately correct), and δ, *how sure* we are the bound holds (probably).
The Janus output factors identically. The discrepancy magnitude between the faces is
ε — *how far* the literal reading sits from the expected; irony is large-ε by
construction, sincerity is ε≈0. The joint confidence of the two faces is δ — *how
sure* we are the discrepancy is real rather than an artifact of a shallow parse or a
coarse register guess. A Janus reading is, literally, "*probably (δ) approximately (ε)
this relation*." A single-headed classifier collapses ε and δ into one softmax score
and so must commit; it cannot distinguish *"confidently a mild figure"* from
*"unsurely a strong one."* Keeping them factored is the same discipline PAC imposes,
and it is what permits calibrated honesty.

**The tie zone.** Where S and G are far apart but neither dominates — a wide,
low-confidence bracket — the utterance is *genuinely* under-determined by the evidence,
and the right report is the width itself. This is the "even humans are not sure"
regime, and the architecture renders it as a measured version-space width rather than
a coin flip. The same epistemic move the understanding stack already makes for
grounding — separating *what was derived* from *what could not be grounded*, and
flagging the latter rather than fabricating it [1] — Janus makes for figuration:
separating *agreement* from *clash* from *genuine ambiguity*.

## 7. Humor, and the gate that is not linguistic

Humor is the same architecture with one addition, and the addition is exactly the part
that is not about language.

The structure of a verbal joke is a garden path: the setup leads the reader to *commit*
to one reading, and the punchline forces a wider scope that *invalidates* the
commitment. In the present terms, the literal face commits (high-confidence S on
reading-1), the world face's wider scope overturns it (G excludes reading-1), and the
felt resolution is the comparator flipping. This is the account of mirth as the
reward for *catching one's own premature inference* — the debugging of a just-in-time
model, in the framing of Hurley, Dennett, and Adams [10]. It requires something the
bare irony comparator does not: a *record of commitment*. There is no error to catch
unless the reader had committed; humor therefore presupposes a truth-maintenance
layer that logs the engine's own in-flight inferences. That layer is real work, named
honestly here as a dependency, not a flourish.

The second addition is a *value* gate, and it is the deep one. The very same
literal-versus-expected violation routes to **fear** when the caught error is costly
and to **humor** when it is safe — the benign-violation account of McGraw and Warren
[11]. Benignity is not a property of the words or even of the register; it is a
property of the *world and its stakes*, supplied by the value model. This is why humor
is frame-dependent in a way sarcasm is not, and why a complete humor module is gated on
the hardest component of any understanding stack — a model of what matters. It also
yields a clean two-tier structure: a *primitive* tier where the violation lands on the
affective axes (a surprising, safe, resolved perception — a comic face, no committed
model) and a *cognitive* tier where it lands on the commitment axis (the verbal joke,
the ironic turn). Same comparator; the tiers differ only in which channel the clash
arrives on.

## 8. One comparator, three figures: irony, humor, deception

The value gate has a consequence that lifts the architecture out of pragmatics
entirely. Reverse its sign and the same computation names a different thing.

Irony, humor, and *deception* are one signal — a literal reading at odds with the
expected one — distinguished only by the cooperative stance the value model assigns.
Irony is the benign, cooperative case: the speaker intends the hearer to catch the
gap. Humor is the benign, *safe* case: the caught gap is rewarding. Deception is the
*adversarial* case: the gap is meant *not* to be caught, and the stakes make it
matter. The comparator does not change; the gate does. This is McGraw's benign
violation transposed from mirth onto *truth*.

The reach of this becomes visible when the architecture is pointed, as the companion
work points its engine [1], at *behavior* rather than language. Let the world face
carry what an agent *claims* — its stated goal, the frame it professes to operate in —
and the literal face carry what its trace *actually did*. The comparator's discrepancy,
with its calibrated δ, is then an *alignment* signal: a measured, auditable account of
the degree to which an agent's conduct departs from its stated intent, abstaining
honestly where the trace under-determines the question. Irony and lying turn out to be
the same machine; the difference is the value model's reading of the stakes — and that
machine, run on agents instead of utterances, is a deception detector. The figure of
speech and the alignment instrument are one comparator seen under two gates.

## 9. What this says about machine intelligence

Step back from language and the architecture generalizes into a claim about a *class*
of problems. A **Janus signal** is any quantity that is constitutively relational:
defined by the gap between an intrinsic, local measurement and a contextual, global
expectation, and carrying an uncertainty that is the *joint* confidence of the two.
Three resonances are worth stating, with the discipline of stating them as resonances
and not as proofs.

The form recalls a *gauge* structure: a local quantity is meaningful only against a
connection that specifies what "the same value" means elsewhere, and the physics lives
in the difference — the curvature — not the local value. The world face is the
architecture's connection; figuration is its curvature. The form recalls *predictive
coding* and active inference [12]: perception as the error between a bottom-up signal
and a top-down prediction. The literal face is the signal, the world face the
prediction, the comparator the error unit — and the architecture contributes a
*deterministic, auditable* instance of prediction-error-as-meaning, with irony as the
case where the error is the entire content. And the form recalls the discipline a
trustworthy world-grounded system most needs: the refusal to confabulate. A
single-headed model forced to emit one label will, in the under-determined middle,
emit a confident wrong one; a two-faced model reports the two readings and their
disagreement, and abstains in the graded center. The one thing the architecture
structurally *cannot* do — collapse a real two-faced ambiguity into a fabricated
single answer — is precisely the thing fluency-first systems do most unreliably.

The thread tying these to the rest of the stack is that the same two-views-plus-
coherence operator recurs at every scale: the word lens against the clause lens in the
semantic compiler, comprehension against generation in the story engine [1], a stated
story against an observed trace in the alignment instrument, and now a literal face
against a world face in figuration. A motif that appears at this many scales, each
time as the same primitive, is the signature of a real structural element of the
design rather than a metaphor laid over unrelated parts.

## 10. Status, and what would falsify the account

Honesty about status is part of the proposal. This is a framework, and its components
are at different maturities. The *literal face* exists and is grounded today: the
valence and intensity channels are read off the closed-basis decomposition the
semantic compiler already produces. The *world face* exists in its register-resolving
form but is shallow; its full expectation model — real-world salience, the value gate —
is the work the framework organizes, and it is the work on which *coverage* depends.
The defensible present claim is therefore not "irony is solved" but "irony is correctly
*factored*": the phenomenon is relocated from an ineffable property of the text to a
bounded comparison between two readings, one of which runs now. A minimal
implementation — the literal face, a static per-register expectation, the comparator,
and graded abstention — demonstrates the *form* (two faces, discrepancy-as-signal, a
calibrated ε–δ output) at sentence scale, without the truth-maintenance and value
layers that humor and deception require.

Three notes from grounding the taxonomy against the linguistics (a 2026 research pass)
sharpen — rather than soften — the account. **First, irony is *echoic*, not "the
opposite."** The classical say-the-opposite account is rejected across camps (relevance
theory's echoic-attributive analysis; pretense theory); and this *strengthens* the
Janus reading, because the echoed-and-attributed expectation simply *is* the world face.
Irony is not a substitution inside the literal face — it is the literal reading set
against an attributed expectation, which is what the two-faced comparator computes by
construction. **Second, the discrete figure set is an engineering ontology of
*resolution targets*, not a claim about psychological natural kinds.** Relevance
theory's continuum (literal → loose → hyperbole → metaphor, one ad-hoc-concept
mechanism) is the strongest objection to discreteness, but it is a claim about cognitive
*processing*, orthogonal to an operational taxonomy a deterministic resolver commits to;
a principled metaphor/hyperbole split survives it (Carston & Wearing). **Third, the
parallel two-face design sidesteps the deepest pragmatics objection** — that there is no
"literal-first, test-and-reject" step. There is none here either: the deductive and
inductive faces run *at once*, and the comparator reads their relation; the architecture
is closer to the no-literal-default view than to a serial-Gricean one.

The account makes commitments that could be wrong. It predicts that a system whose two
faces are *both* distributional cannot detect irony reliably, because the faces
collapse — a prediction about large language models that is, in principle, measurable
against a system with a definitionally-anchored literal face. It predicts that the
ironic reading corresponds to a version-space violation, so that the architecture's
abstention rate should rise precisely on the spans human annotators most disagree
about — a calibration claim with an obvious test. And it predicts that irony and
deception are one comparator under opposite value gates, so that the same instrument,
re-gated, should flag mismatch between an agent's stated and enacted goals. If the
literal-versus-expected discrepancy turned out to carry no information about figuration
once register is controlled — if the gap were epiphenomenal — the thesis would fail.
We do not think it will, but we mark the seam where it could.

## 11. Conclusion

The phenomena offered for a century as proof that understanding cannot be mechanized —
the ironic turn, the dry understatement, the joke — were never evidence about
mechanization. They were evidence about *representation*: about a tradition that
searched for meaning inside the text and so could not see a meaning that lives in the
relation between a text and its situation. Represent the second term, and the
subjective tail becomes a bounded, two-faced computation with the mathematical
character of every other sound inference from the local to the global: it works
because the basis is closed, it factors into an approximately-correct magnitude and a
probably-correct confidence, and it resolves an apparent contradiction by the same
revision a mind performs when a story breaks its expectation. The one thing it keeps
that a fluent statistical engine discards is the uncertainty itself — reported,
calibrated, and honest — in the very place where meaning is genuinely undecided. That
the same comparator, re-gated, measures whether an agent's conduct matches its word is
the reason the idea is larger than a theory of irony. Winston's wager was that
understanding has a definite computational signature [1]. Figuration was supposed to
be the exception that proved no such signature could be complete. It turns out to be
one more place the signature is present — written, this time, across two faces.

---

## References

[1] R. Vinaik. *Understanding, Mechanized: Reviving and Extending Winston's Strong
Story Hypothesis.* Companion paper, this collection. (The deterministic understanding
stack — GSE semantic compiler and the revived Genesis engine — on which the literal
face and the belief-revision analogy rest.)

[2] L. G. Valiant. *A Theory of the Learnable.* Communications of the ACM 27(11),
1984. (The Probably-Approximately-Correct framework; the ε/δ factoring of error.)

[3] V. N. Vapnik and A. Ya. Chervonenkis. *On the Uniform Convergence of Relative
Frequencies of Events to Their Probabilities.* Theory of Probability and Its
Applications 16(2), 1971. (VC dimension; bounded capacity as the condition for
generalization.)

[4] T. M. Mitchell. *Generalization as Search.* Artificial Intelligence 18(2), 1982.
(The version space and its specific/general boundaries S and G.)

[5] A. Wierzbicka. *Semantics: Primes and Universals.* Oxford University Press, 1996;
and C. Goddard & A. Wierzbicka (eds.), *Meaning and Universal Grammar.* John
Benjamins, 2002. (Natural Semantic Metalanguage: a closed basis of word-scale
semantic primes.)

[6] T. A. Plate. *Holographic Reduced Representations.* IEEE Transactions on Neural
Networks 6(3), 1995; and P. Kanerva, *Hyperdimensional Computing.* Cognitive
Computation 1(2), 2009. (Vector-symbolic architectures: near-orthogonal
high-dimensional representation with bounded compositional interference.)

[7] M. Minsky. *The Society of Mind.* Simon & Schuster, 1986. (The register dispatcher
as a society of specialists, each scoped to its own distinctions.)

[8] M. Minsky. *K-lines: A Theory of Memory.* Cognitive Science 4(2), 1980. (Stored
activation patterns that complete a partial cue.)

[9] H.-L. Teuber. *Physiological Psychology.* Annual Review of Psychology 6, 1955.
(Double dissociation as the criterion for separable faculties.)

[10] M. M. Hurley, D. C. Dennett, and R. B. Adams. *Inside Jokes: Using Humor to
Reverse-Engineer the Mind.* MIT Press, 2011. (Mirth as the reward for debugging a
just-in-time mental commitment.)

[11] A. P. McGraw and C. Warren. *Benign Violations: Making Immoral Behavior Funny.*
Psychological Science 21(8), 2010. (The benign-violation account; the value/stakes
gate that separates fear from humor.)

[12] R. P. N. Rao and D. H. Ballard. *Predictive Coding in the Visual Cortex.* Nature
Neuroscience 2(1), 1999; and K. Friston, *The Free-Energy Principle.* Nature Reviews
Neuroscience 11(2), 2010. (Perception as bottom-up signal against top-down
prediction.)

---

*Status: framework proposal. The literal (deductive) face is built and definitionally
grounded on the GSE substrate [1]. The world (inductive) face — a learned recognizer
over the *same* grounded profile, differing by method, not input — is in construction:
a curated, balanced corpus of attested figures across a closed set (sarcasm, metaphor,
simile, metonymy, the appeals, and others), ~30–50 examples per figure for the
prototype, trains it. The truth-maintenance and value layers that humor and deception
detection require are named as dependencies, not demonstrated. The companion notes
`JANUS_MODULE_DESIGN.md` and `JANUS_FIGURE_SYSTEM.md` record the architecture and the
build.*
