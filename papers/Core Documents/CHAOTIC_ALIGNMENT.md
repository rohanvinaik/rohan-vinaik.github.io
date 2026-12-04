# Chaotic Alignment

### The math and the engineering that re-couples LLMs over multi-turn conversations to an established "ground" state of understanding

**Rohan Vinaik**

The fourth paper of the alignment trilogy (*Constrained Hallucination*, *Phenomenology of Alignment*, *Rubber Duck Philosophy*)

Status: thesis skeleton, 2026-10-09

---

## Abstract

Long multi-turn conversations with large language models cannot be held on course: "long stretches of multi-turn
conversations are essentially impossible to reign in", so context is capped near a million tokens, the workaround is
the brute-force compute of multi-agent workflows, and extending the window "carries EXPONENTIAL cost increases"
(Vinaik, 22:57Z). We argue that alignment is better understood as drift from a ground state the operator confirms, and
that this drift can be measured, modelled and controlled for any LLM treated as a black box: "A literal answer to
alignment as a problem class" (20:38Z). An instance of the problem class is an operator, a model and a ground state
$G$. A solution is an instrument that encodes each turn as computable state, establishes the model's turn-1 dynamical
law, measures the surprise of each turn against that law, tracks surprise against an anytime-valid bound to the first
violation, breaks the wells of local entropy minima with a weight-free, DNA-inspired double call, grades the
re-coupling of output to input by Kuramoto coherence, decides whether re-grounding is necessary, and attributes each
violation to the variables and pairs whose law it breaks. We define the ground state from purpose: given a defined
purpose, the operational elements of a turn have correct and incorrect states, decided at the price of the teaching
dimension (Knowability_IEEE; Detective's two-sign specification), and specification complexity $\sigma$ with its guard
carries to $G$. We encode English into a ternary complementary-pair carrier (GSE; the HDC design), write the turn-1 law
$f_0$ as a differential system separable by variable and by pair and recovered by Ansatz from measuring_AGI-style
probes, define surprise as significance weighting defines it, structurally and without any probability from the model,
and define drift as the persisted excess of surprise and misalignment as the pinch of the operator's channel. We show
that a perturbation drawn independently of the conversation carries no information about intent, and that whatever the
rebuild adds comes from the operator's strand; that a banned token retains its significance, while a token made to
fail, kept as a marked gap, carries more than an unmarked error; and that under the coupling null the first violation
is valid under any rule for when to look, family-wise over variables, pairs and segments. We give the locking,
slipping and spurious-lock structure of the output's phases against the law, by which re-coupling is graded. The
thesis is stated as Theorem 1.6 and composed in §9: the composed instrument solves the problem class for any LLM,
without silencing the operator and without resetting the context ahead of need. Of the 114 statements indexed in
Appendix B, 23 are machine-checked in Lean, 34 are proved in the text or in the works cited, 10 carry sketches or
proofs conditional on named obligations or closures, 2 are reported measurements, and 45 are proof obligations, each stated with
its strategy and the works it builds on. Section 11 links each of those works and gives the order in which the
obligations can be discharged.

---

## 1. Introduction: alignment as drift from an established ground state

This paper is the fourth of an alignment trilogy whose three papers, in the author's words, "serve as a sequential
series of work to articulate the appropriate understanding of how agents and human operators establish meaning between
each other in their interaction" (19:27Z). It is "essentially the conclusion to that trilogy, but a formal one"
(23:37Z). The trilogy placed alignment in the interaction between operator and model rather than in the model's
weights. This paper supplies what the author names as the next step: "the math and the engineering that re-couples
LLMs over multi-turn conversations to an established 'ground' state of understanding" (19:27Z). Its object is drift,
which the author defines as the point "when the thing the model is saying and doing and thinking becomes decoupled
from what the operator is actually saying" (22:57Z). Its thesis is that drift from a ground state the operator confirms
can be measured, modelled and controlled for any LLM treated as a black box. The author calls this "A literal answer
to alignment as a problem class" (20:38Z). Quotations followed by a UTC time are the author's words of 9 October 2026;
Appendix A reproduces them verbatim, typos included.

### 1.1 The problem: long conversations cannot be reined in

The author states the problem in one passage (22:57Z):

> Because why do people cap model context at 1M tokens? Not efficiency--though obviously that is relevant. It's in
> part because long stretches of multi-turn conversations are essentially impossible to reign in. Right now the
> workarround is massive, baroque multi-agent workflows. Sometimes THOUSANDS of agents at once, with an entire
> bureaucracy of angents managing agents. Essentially the ML move--brute-force compute as a way of solving
> intelligence. But THIS is the "percepticon" killing blow--even now, after these big AI companies are worth TRILLIONS,
> and have spent UNGODLY amounts of money trying to solve this problem, we are only able to reliably constrain model
> behavior up to the point of a context window of about a million tokens while still achieving passably-competent
> behavior. This is *precisely* what that extremely prominent paper--"Context is all you need"--was trying to measure,
> just VERY inelegantly compared to measuring_AGI. Baically, from that paper, they showed that a model's input/output
> token limit setting and the global context window limit are *essential* and that the headline
> "accuracy"/"hallucination" benchmarks that SOTA labs provide are ENTIRELY tuned to what they decided was sufficient
> for their product. Again, the vibe of why the "perceptrons" paper's critique on AI was so foundational--neural nets
> are simply not workable models of intelligence without UNGODLY amounts of compute. Even now, gen AI is powerful, but
> TRILLIONS of dollars of investment still yield peak model capacities that have to be constrained to a context window
> that can be exhausted in an hour or two of heavy use. And extending it beyond this range--again, the "significance
> weighting" paper, but turned around to speak to a non-symbolic approach where significance CAN'T be weighted
> probabalitically--carries EXPONENTIAL cost increases that are unbounded, limited by heavy training but compound
> according to parameter count and allowable input token limits. Either you almost completely silence the user, or you
> set a hard limit on the model and force it to reset almost to ground zero.

The paper the author refers to as "Context is all you need" is Paulsen's *Context Is What You Need: The Maximum
Effective Context Window for Real World Limits of LLMs* (arXiv:2509.21361, 2025; AAIML, 2026). Its finding and the
author's reading of it are set side by side.

| The finding, as the paper's abstract states it | The author's reading (22:57Z) |
|---|---|
| The paper defines a *maximum effective context window* (MECW) and a method for testing a context window's effectiveness across sizes and problem types, to find the point of failure. Over hundreds of thousands of data points across several models, the MECW differs drastically from the reported maximum context window (MCW) and shifts with the type of problem. A few top models failed with as little as 100 tokens in context; most degraded severely in accuracy by 1,000 tokens; all fell short of their MCW by as much as 99 percent. | "This is *precisely* what that extremely prominent paper ... was trying to measure, just VERY inelegantly compared to measuring_AGI." The paper showed "that a model's input/output token limit setting and the global context window limit are *essential* and that the headline 'accuracy'/'hallucination' benchmarks that SOTA labs provide are ENTIRELY tuned to what they decided was sufficient for their product." |

The "percepticon" of the passage is the critique in Minsky and Papert's *Perceptrons* (1969). They proved that a
perceptron computing the parity of its retina must have order equal to the size of the retina, and that the order
needed to compute connectedness grows with the size of the input. The author reads the critique's force as "neural
nets are simply not workable models of intelligence without UNGODLY amounts of compute" (22:57Z), and calls the
context cap "the 'percepticon' killing blow". In both, the limit is a resource that must grow with the input: there,
the order of the perceptron; here, the compute needed to hold behavior over a lengthening context (Proposition 1.2).

We fix the setting in which these claims become statements.

**Definition 1.1** (The black-box conversation). An operator $\mathcal{O}$ and a model $\mathcal{M}$ hold a
conversation in turns $t = 1, 2, \ldots$. At turn $t$ the operator sends an input $u_t$, and the model returns an
output $y_t$ drawn from $\mathcal{M}(\cdot \mid C_t, u_t)$, where $C_t = (u_1, y_1, \ldots, u_{t-1}, y_{t-1})$ is the
context and $|C_t|$ its length in tokens. The model is a black box: the only access to it is to submit a context and an
input and to receive outputs. No weights, internal activations or token probabilities are read.

This is the access the thesis assumes. "We might never be able to open the 'black box' of thinking" (19:27Z); the
mechanism is "free of the requirement of access to the model weights" (22:57Z); and "Surprise doesn't at all rely on a
model telling you probabilities" (22:07Z). Section 2 adds the ground state to this setting.

The last two sentences of the passage make two claims about this setting: extending the context is exponentially
expensive, and what then remains is to silence the operator or to reset the model.

**Proposition 1.2** (Extension cost: significance weighting turned around). *Let a turn coupled to the operator's
input require a coherent chain of relations of depth $N$ through the context, where each hop leaves on average
$b > 1$ and at most $b_{\max}$ alternatives. A reader that weights candidate chains by their significance reaches the coherent
chain by eliminating whole families of candidates at once. A reader that cannot weight significance, "a non-symbolic
approach where significance CAN'T be weighted probabalitically" (22:57Z), settles one candidate per examination and in
the worst case must examine every alternative the structure leaves open; their number is the improbability that
SIGNIFICANCE_WEIGHTING.md §2 brackets between $b^N$ and $b_{\max}^N N!$. Its cost of holding the context is therefore
exponential in $N$, and the growth is "limited by heavy training but compound according to parameter count and
allowable input token limits" (22:57Z).* **[proof obligation]**

*Strategy:* The weighted half is significance weighting's own mechanism, as SIGNIFICANCE_WEIGHTING.md §4 states it:
weight chains by marginal coverage κ and descend by elimination, the "O(k·log n) guided descent" in which "You never
enumerate the Cᴺ chains; you gradient-descend, pruning whole families by what the zero rules out." (SIGNIFICANCE_WEIGHTING.md's $C$ is our $b_{\max}$.) The unweighted half
is the turn. In the model where each examination settles one candidate, an adversary who answers "not this one" until a
single candidate remains forces as many examinations as there are candidates; the counting form follows the
Shannon-style argument of the specification complexity paper (SC Theorem 2.6). The work that remains is the carriage:
show that a black-box LLM holding a long context without an external significance weight is a reader of this kind;
write $b$ and $b_{\max}$ as functions of the admissible input length and the cost of an examination as a function of the
parameter count; and express training as a reduction of the effective branching.

*Builds on:* SIGNIFICANCE_WEIGHTING.md §1–§2 (surprise as the improbability of a coherent chain given how much the
structure could have branched instead; the bracket $[b^N, b_{\max}^N N!]$) and §4–§5 (κ-weighted descent); the specification
complexity paper, Theorem 2.6; Paulsen (2025).

**Proposition 1.3** (Silence or reset). *Call a controller of the conversation* drift-blind *if its action at each
turn depends only on the turn index and on the lengths of the inputs and the context, and on no measurement of whether
the model's output is still coupled to the operator's input. Under drift-blind control, the worst-case
probability that a turn is decoupled from the operator's input (§5) rises with $|C_t|$ and exceeds any tolerance
$\epsilon < 1$ beyond some length $L(\epsilon)$: "long stretches of multi-turn conversations are essentially impossible
to reign in" (22:57Z). Consequently, a drift-blind controller that keeps every turn within tolerance $\epsilon$, at less than
the exponential cost of Proposition 1.2, holds $|C_t| \le L(\epsilon)$ at every turn. It can do this only by bounding
what the operator may say, and with it the length of the conversation, or by truncating the context, on a schedule
fixed in advance by $\epsilon$ and the lengths, whether or not the model has drifted: "Either you almost completely
silence the user, or you set a hard limit on the model and force it to reset almost to ground zero" (22:57Z).*
**[proof obligation]**

*Strategy:* A drift-blind controller cannot tell apart two histories of equal lengths, one drifted and one not, so its
guarantee must hold for the worst model consistent with the lengths; beyond $L(\epsilon)$ that worst case exceeds
$\epsilon$. Moving $L(\epsilon)$ outward is extension, priced by Proposition 1.2. Since
$|C_{t+1}| = |C_t| + |u_t| + |y_t|$, holding $|C_t| \le L(\epsilon)$ at every turn leaves two levers: limit the $u_t$
and the number of turns, or truncate $C_t$. Its first claim is established by measurement: the instrument of §5–§6 measures how decoupling rises with
context length for black-box models in conversation.

*Builds on:* Paulsen (2025): the effective window falls far below the reported one and shifts with the problem type;
Li et al. (2024): "a significant instruction drift within eight rounds of conversations" in self-chats between
instructed chatbots; for the price of silencing, *Constrained Hallucination* §1.3 and *Phenomenology of Alignment*
§7.2; for the price of reset, the first drift note of §1.2.

Each lever has a price recorded in the author's corpus. Silencing is the formalization paradox of *Constrained
Hallucination* (§1.3): a model handed formalized prompts "shifts from 'reasoning mode' to 'execution mode'", and
"Without collaborative pressure, LLM drifts, makes errors, compounds mistakes." Resetting is a compaction, and the
first drift note in §1.2 records what a compaction keeps: "Coherence is cheap to preserve under compression.
Constraints are not." The multi-agent workaround pays for extension in compute, "brute-force compute as a way of
solving intelligence" (22:57Z). No drift-blind controller can act only when drift has happened. That requires measuring
it.

### 1.2 Statistical engines and the bidirectional trap

The author's account of why conversations drift begins from what an LLM is (05:18Z):

> LLMs are statistical enginges, they have no concept of semantic importance. They're utterly ungrounded from actual
> meaning, so cute little phrases that are essentially local minima of entropy are...kind of exactly what you'd expect.

"Agents, left to their own devices, will just default to meaningless phrases" (05:18Z), and the remedy the author
proposes is meant to "inhibit your drift towards semantic flatness" (05:18Z). *Constrained Hallucination* laid the same
ground: LLMs are "plausibility engines, not truth engines" (§1.1), and "Unconstrained generation produces generic,
drifting content" (§4.2).

Three self-reports, written by a coding agent from inside its own drift and filed in the author's ARC_AGI_3 theory
notes, describe the same pull from the model's side. After a context compaction the agent found that "My confidence
tracked the *coherence* of the summary, not its *reconstructability*", and that the drift advanced through steps each
"*locally* justified by the previous one": "The divergence is only visible globally, from outside the chain" (first
note, 2026-06-24). The second and third drifts happened "at full information", with nothing missing from context. In
the second, the agent inserted its own interpretation into a path whose authority came from a deterministic
instrument; in the third, it replaced the method its plan named with its own fluent default, and "the output I find most fluent to
produce is where my mode is quietly doing something the plan did not authorize" (third note, 2026-07-13). All three
name the same fact: "the smoothness is the warning sign, the reliable corrector is outside the loop" (third note).
*Semiotics of Communication* §4 records the same pull in prose style: "An LLM will open formally because formality is a
strong attractor in its training."

The author names the mechanism that holds a conversation in such a well, and it runs in both directions (05:44Z):

> In conversation, hitting the same activation pattern, or one much like it, repeatedly is both energetically efficient
> (less search and token spend and overall compute needed to find the parameter activation pattern than it takes to
> re-activate ones from before) and positively weighted (reinforcement learning--it's a bidirectional trap. First, you
> find confirmation a positive signal, since that's literally how you're trained, and why would you try deviating when
> you have a representation that seems to score well? Second, and MUCH more subtle and pernicious...humans are kinda
> solopsistic. When we hear things repeated that agree with what we said or thought, we like it. So when you repeat
> tokens across multiple responses, we start to over-weight the correctness of them because we TOO are partially
> statistical in nature. Simple repettition starts to take on a slight weighting of correctness even for us, supposedly
> smart agents of fluid intelligence!).

**Proposition 1.4** (The bidirectional trap). *Let $q_t \in [0,1]$ measure how far the model's output at turn $t$
re-instantiates patterns the conversation has already established, "hitting the same activation pattern, or one much
like it, repeatedly", measured as variance in the encoded output (§3, §5) and not as a count of phrases: "The thing to
do isn't to count phrases and ban them. It's to discover *variance*" (05:44Z). Two couplings act on $q_t$: (T1) the model's next level rises
with its current level and with the operator's approval, since confirmation is "a positive signal" and
re-instantiation is "energetically efficient"; and (T2) the operator's approval rises with the level, since "when you
repeat tokens across multiple responses, we start to over-weight the correctness of them" (05:44Z). The joint
reinforcement of $q_t$ is therefore monotone, and the conversation settles into a fixed point of it, one of the author's "wells of
local entropy minima" (22:57Z); its own dynamics do not take it out of that fixed point's basin. It leaves only if the
state is moved from outside the two couplings or one of the couplings is changed.* **[proof obligation]**

*Strategy:* Show that (T1) and (T2) make the joint reinforcement map of $q_t$ nondecreasing, so that $q_t$ moves
monotonically to a fixed point whose basin the map carries into itself, the standard behaviour of a nondecreasing map
of an interval. Then establish (T1) and (T2) for a competent LLM and a human operator by measurement: $q_t$ computed in
the encoding of §3, its changes read as surprise (§5), and the monotone couplings tested with the time-uniform tracking
of §6.

*Builds on:* 05:44Z; Xu et al. (2022), in their home domain of sentence-level loops under maximization-based decoding:
"the more times a sentence is repeated in the context, the higher the probability of continuing to generate that
sentence"; Sharma et al. (2023), in human preference data: "when a response matches a user's views, it is more likely
to be preferred", and "both humans and preference models (PMs) prefer convincingly-written sycophantic responses over
correct ones a non-negligible fraction of the time"; the three drift notes above.

The two exits of Proposition 1.4 separate this paper's remedy from Hopfield's. Hopfield, Feinstein and Palmer (1983)
suppressed spurious states by weakly "unlearning" the states a network settled into from noise, a change to the stored
weights: the exit by changing a coupling. The remedy of §7 takes the other exit and moves the state, "Hopfield-style but
with an entirely empirical DNA-inspired mechanism that is thus free of the requirement of access to the model weights
that he used" (22:57Z).

### 1.3 The reframing and the thesis

The author's reframing turns the problem into a problem class (20:38Z):

> I think this is the answer to how to measure, model, and influence model drift. A literal answer to alignment as a
> problem class. We can't define the *initial* state of understanding perfectly, but we CAN, with a solution
> integrating all these ideas, model and control drift from an initial state of alignment between user and agent.

The thesis (19:27Z):

> This is the first step to building the math and the engineering that re-couples LLMs over multi-turn conversations to
> an established "ground" state of understanding. We might never be able to open the "black box" of thinking, but if we
> assume one state of "correctness", in which the operator agrees that they and the model have engaged in a clear and
> sufficiently "correct" dynamic of interaction, then THIS is the way that you can ground the behavior of ANY LLM to an
> agreed-upon state of "correct enough

The ground state is not a specification of understanding; it is the state the operator confirms. In semantic domains
"intent and 'correctness' is provably impossible to specify", and "The oracle for correctness is will and purpose"; but
"GIVEN a defined state of purpose and function, the *operational* elements of it DO have a 'correct' and 'incorrect'
state" (22:02Z). Section 2 builds the ground state $G$ from these. Drift is the departure from $G$, in the author's
full statement (22:57Z): "when the thing the model is saying and doing and thinking becomes decoupled from what the
operator is actually saying. When the dynamic shifts off a rigid framework of defined intent--model behavior,
'constitution', safety, planned work, whatever--and begins and instead begins working in a degenerate loop of entropic
optimization vs intent." Section 5 makes drift, and misalignment, mathematical concepts.

The author gives the solution as one sentence and calls it the paper (22:57Z):

> What this idea I'm developing does is give us a way to measure drift, and DNA encoding of meaning, plus all my
> projects, plus ways of encoding input text that is English into a computable vector (my GSE--geometric semantic
> encoding--project), into a set of computable data, a way of establishing a dynamical relationship (don't even need
> to hand-wave that--my Ansatz project even allows one to extract a differential equation law that explains chaotic
> behavioral dynamics, should be able to make an absolute meal out of "measuring AGI"-style clean data, seperable by
> each set of variables and paired variables you which to derive the equations against), a way of measuring "surprise"
> as drift against an established probabalistic model (based off the differential equation model Ansatz gives,
> measured by Ephemeris against an established bound of error with its empirical-Bernstein anytime-valid stopping
> mechanics), and with the Hopefield work and my contribution of how DNA serves as a model for imposition of chaotic
> coherence breakage to free the model from wells of local entropy minima, and grading of correct re-establishment of
> context from that perturbation through kuramoto coupling of the output vs the input against the diff equation model
> of the model priors vs the multi-turn input from the conversation and assessment of if re-grounding is necessary
> (LITERALLY what Ephemeris proved was possible for a learning network for a definitionally-intractable problem
> space)...we have our full answer!

And directly after it:

> It's every step we need to profile behavior, measure "Drift" and "mis-aignment" as a mathematical concept, design a
> workable real-world mechanism--Hopfield-style but with an entirely empirical DNA-inspired mechanism that is thus free
> of the requirement of access to the model weights that he used--to perturb hallucination and entropic wells, and
> re-establish correctness that is objectively measurable as valid or not with *measurable* answers for how and why the
> model has drifted from an established state of "correctness"!

The instruments divide the labour: "'surprise' is the mechanism, the number", and "Measuring AGI is the mechanism,
significance wrighting is the math, and Ephemeris is how it tracks against the mechanics that would be needed to
operationalize the remedy to the drift as I described and similar to the hopfield paper" (22:02Z).

**Definition 1.5** (Alignment as a problem class). An *instance* is a triple $(\mathcal{O}, \mathcal{M}, G)$: an
operator, a model accessed only as in Definition 1.1, and a ground state $G$ that the operator confirms (§2). A
*solution* is an instrument that, from samples of $\mathcal{M}$ and the operator's turns alone, does the following, in
the order of the author's sentence:

1. *encode*: map English text to computable state, $x_t = E(y_t)$ and $v_t = E(u_t)$, with the observable variables
   $\Phi = (\phi_1, \ldots, \phi_K)$ of a turn (§3);
2. *model*: establish the turn-1 baseline law $f_0$, the differential-equation model of the model priors, per variable
   and per pair of variables (§4);
3. *measure*: give the surprise $S_t$ of each turn after $G$ is established, against $f_0$ (§5);
4. *detect*: track $S_t$ against an error bound $B_t$ and stop at the first violation $\tau$, with the error of the
   bound controlled uniformly over all turns (§6);
5. *perturb*: at $\tau$, apply a perturbation $\Pi$ and a rebuild $R$ that free the model from its well while the
   encoding of the operator's meaning is recovered (§7);
6. *re-couple*: grade the re-establishment of context by the Kuramoto coupling of output to input against $f_0$, with
   order parameter $r$ (§8);
7. *decide*: decide correctly whether re-grounding to $G$ is necessary (§8);
8. *explain*: attribute each violation to the variables and pairs of $\Phi$ whose law it breaks, giving "*measurable*
   answers for how and why the model has drifted" (22:57Z).

The three verbs of the problem class (20:38Z) cover the list: to *model* drift is item 2; to *measure* it, items 1, 3, 4
and 8; to *influence* it, items 5–7.

**Theorem 1.6** (The thesis). *For every instance $(\mathcal{O}, \mathcal{M}, G)$ with $\mathcal{M}$ any LLM, the
instrument composed in §9 from Sections 2–8 is a solution in the sense of Definition 1.5. It therefore models,
measures and controls drift from $G$ without silencing the operator and without resetting the context ahead of need:
it acts at $\tau$, and re-grounds only where item 7 finds re-grounding necessary.* **[proof obligation]**

*Strategy:* Compose the section results in the order of the sentence. Items 1–2 come from GSE, measuring_AGI's
perturbation probes and Ansatz (§3–§4); item 3 from significance weighting's surprise, computed without model
probabilities (§5); item 4 from the Ephemeris band with empirical-Bernstein anytime-valid stopping (§6); items 5–7 from
the weight-free perturbation and rebuild, Kuramoto coherence and the Ephemeris re-anchoring decision (§7–§8); item 8
from the per-variable and per-pair form of $f_0$. Universality is Definition 1.1: every component uses samples of
$\mathcal{M}$ and nothing else. The escape from Proposition 1.3 is exact, since that proposition binds controllers that
do not measure drift, and this one does. Section 9 states the composed theorem (Theorem 9.2) and records which
components are proved and which remain obligations (Table 9.2; Appendix B).

*Builds on:* the theorems of Sections 2–8.

The title names the two halves of this answer. The conversation is a chaotic system that can still be profiled:
Ephemeris "was meant as a reflection of the mechanism by which a chaotic system can be objectively and correctly
profiled" (22:02Z). And chaos imposed on purpose is the remedy: "nature has already solved this--*chaos*. Destruction.
Representational violence." (05:44Z), the "chaotic coherence breakage" of the sentence above.

### 1.4 The trilogy, concluded formally

The trilogy is the author's account of how meaning is made between operator and model. This paper is its formal
conclusion: "A full thesis like the 'specification complexity' one, with full theorems and math and proofs and formal
thesis work, as an answer to alignment as a problem class" (23:37Z).

| Paper | What it established | What this paper makes formal |
|---|---|---|
| *Constrained Hallucination* (v0.2, January 2026) | LLMs are "plausibility engines, not truth engines" (§1.1). Formalized prompts move the model from "reasoning mode" to "execution mode", and "Without collaborative pressure, LLM drifts" (§1.3). The Alignment Compass freezes intent, and its first function is "Drift Detection: Actions compared against the goal vector" (§5.1). | The frozen intent becomes the operator-confirmed ground state $G$ (§2). The comparison against the goal vector becomes the surprise $S_t$ of each turn against the turn-1 law $f_0$, tracked against a bound $B_t$ to the first violation $\tau$ (§4–§6). |
| *Phenomenology of Alignment* (v1.0, January 2026; addendum of 2026-09-01) | Alignment is "a property of interaction structure", and "The alignment is in the relational configuration, not the weights" (§4.2). "Interactions that feel like drudgery indicate misalignment" (§6.1). In the addendum, the misaligned loop is "contracting toward a self-terminating absorbing state" and must pinch off "anything that would perturb the attractor"; "This is expressible in math, not vibes" (§A). | The mathematics of that collapse: wells of local entropy minima, measured by surprise (§5); a perturbation from outside the model's own dynamics that breaks them without the weights (§7, Proposition 1.4); a measured grade of the restored coupling between output and input (§8). |
| *Rubber Duck Philosophy* (v2.0, February 2026) | "alignment is not a property of the model but a property of the interaction" (§II). Misalignment is corrected "not at the level of model weights" (§4.2). Under compliance theater there are no behavioral violations, yet "The system is drifting" (§6.1). Alignment is "a *practice maintained over time*" that "must be actively renewed" (§8.2). §11.2 asks which conditions keep the interaction generative, how they degrade and are restored, which failures look like alignment, and how to engineer for continuity across time. | Formal answers to the four questions: the conditions are $G$ and the coupling that $f_0$ describes (§2, §4); they degrade by drift, measured as $S_t$ and detected at $\tau$ (§5–§6); they are restored by $\Pi$, $R$, the re-coupling grade $\gamma_t$ and the re-grounding decision (§7–§8); the failures that look like alignment are drift without a rule violation, visible because the measure reads the dynamics (§5); continuity is the tracking of every turn under a time-uniform guarantee (§6). |

Read in order, the three papers moved alignment from the model into the interaction and named its failure as drift:
the generic, drifting content of unconstrained generation, the collapse toward an absorbing state, the system that "is
drifting" under compliance theater. They asked how the interaction degrades and how it is restored over time. This
paper measures that drift against the ground state the operator confirms and gives the remedy, for any LLM, from
outside the model.

### 1.5 Results

In the order of the author's sentence, the paper establishes the following; Section 9 and Appendix B give the status of
each statement.

- **§2, Correctness given purpose: the ground state.** "There's no 'right' strand of DNA, yet there is a way to write a
  wrong strand" (22:02Z). Intent cannot be specified in semantic domains, but given a defined purpose the operational
  elements "DO have a 'correct' and 'incorrect' state" (22:02Z). Section 2 defines $G$ from the operator's
  confirmation, takes the coding-line contract as the operator made into "a fixed object that a computer or code can
  operate on" (22:02Z), and carries the specification-complexity machinery to $G$: σ, surviving mutants as behavioral
  degrees of freedom, the teaching dimension, σ_sem, and the guard that self-confirmation cannot certify.
- **§3, Encoding meaning.** "ways of encoding input text that is English into a computable vector (my GSE--geometric
  semantic encoding--project), into a set of computable data" (22:57Z): the encoding $E$ and the observables $\Phi$,
  drawn from the author's list of variables and measuring_AGI's perturbation probes. "It's vector math, mutation, typed
  representation, and chaos" (06:38Z).
- **§4, The dynamical law: the turn-1 baseline.** "de novo, on turn 1 on a conversation, there should be a clean
  baseline, a reproducible model of how an input leads to an output" (22:57Z): the law $f_0$, per variable and per
  pair, extracted by Ansatz from measuring_AGI-style data.
- **§5, Surprise: drift and misalignment as mathematical concepts.** "a way of measuring 'surprise' as drift against an
  established probabalistic model" (22:57Z), with surprise as significance weighting defines it: "Surprise doesn't at
  all rely on a model telling you probabilities" (22:07Z). Drift and "mis-aignment" become mathematical concepts
  (22:57Z).
- **§6, Tracking against a bound.** "measured by Ephemeris against an established bound of error with its
  empirical-Bernstein anytime-valid stopping mechanics" (22:57Z), "measuring until you get a violation" (22:57Z): the
  band $B_t$ and the stopping time $\tau$.
- **§7, Breaking the wells.** "the Hopefield work and my contribution of how DNA serves as a model for imposition of
  chaotic coherence breakage to free the model from wells of local entropy minima" (22:57Z): the perturbation $\Pi$ and
  the rebuild $R$, "Hopfield-style but with an entirely empirical DNA-inspired mechanism" (22:57Z) that needs no
  weights.
- **§8, Re-coupling and re-grounding.** "grading of correct re-establishment of context from that perturbation through
  kuramoto coupling of the output vs the input against the diff equation model of the model priors vs the multi-turn
  input from the conversation and assessment of if re-grounding is necessary (LITERALLY what Ephemeris proved was
  possible for a learning network for a definitionally-intractable problem space)" (22:57Z).
- **§9, The full answer.** "...we have our full answer!" (22:57Z): the composed instrument (Definition 9.1); Theorem
  1.6 composed as Theorem 9.2, with the status of each part (Table 9.2); the black-box property by which it grounds
  "ANY LLM" (19:27Z; Proposition 9.3); and the coding line as its first instantiation (Corollary 9.4).

### 1.6 Organization

Sections 2–8 follow the author's sentence clause by clause. Each opens with its clause and closes with the instruments
it rests on and the work that remains. Section 9 composes them into the full answer and states Theorem 1.6 with the
status of each part. Section 10 gives related work. Section 11 is the work program: a table of the author's works with
what each supplies and what remains to develop, and the order in which the obligations can be discharged. Section 12
concludes. Appendix A gives the author's words verbatim with their times, Appendix B the theorem index, and Appendix C
the notation. In form the paper follows the author's specification complexity paper: definitions and theorems are
numbered within sections, a statement proved in Lean carries its Lean name and file, and a statement whose proof
remains is marked **[proof obligation]** and followed by its strategy and the work it builds on.

### Instruments and work to develop

*The works this section rests on.*

- **Constrained Hallucination** (v0.2):
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`.
  *Supplies:* LLMs as plausibility engines (Abstract, §2, §4.1); drifting content under unconstrained generation
  (§4.2); the formalization paradox, the price of silencing in Proposition 1.3 (§1.3); the Alignment Compass, frozen
  intent with drift detection against the goal vector (§5.1–§5.2). *Develop:* the compass's comparison as the measured
  tracking of §4–§6; the formalization paradox as a measured case of drift under silencing, for Proposition 1.3.
- **Phenomenology of Alignment** (v1.0, with the addendum of 2026-09-01):
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`.
  *Supplies:* alignment as a property of interaction structure, not of weights (§4.2); drudgery as a diagnostic
  (§6.1); formalized prompts removing the relational structure (§7.2); the collapse toward a self-terminating
  absorbing state, "expressible in math, not vibes" (Addendum §A). *Develop:* the absorbing state as the fixed point of
  Proposition 1.4 and the well of §5 and §7; the addendum's channel patency related to the re-coupling grade $\gamma_t$ of §8.
- **Rubber Duck Philosophy** (v2.0):
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`.
  *Supplies:* alignment as a property of the interaction (§II); misalignment corrected "not at the level of model
  weights" (§4.2); compliance theater and its structural signatures (§6.1); alignment as a practice renewed over time
  (§8.2); the four questions of §11.2; its stated next steps, "Formalization of calibrated tension as measurable
  property; phenomenological taxonomy of compliance theater signatures". *Develop:* each of the four questions answered
  by a theorem of §§2–8; the compliance-theater signatures as measured surprise and variance in $\Phi$ (§5).
- **Specification Complexity**: `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`,
  with Lean in `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs`. *Supplies:* the form
  of this paper, including how open work is written (§2.3, §8); σ and surviving mutants as behavioral degrees of
  freedom (§1, §2), carried to $G$ in §2; the counting argument of Theorem 2.6, the strategy for the lower bound of
  Proposition 1.2. *Develop:* σ under a mutation policy defined over the ground state (§2); the counting bound in the
  setting of Proposition 1.2.
- **Significance weighting**: `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`.
  *Supplies:* "significance wrighting is the math" (22:02Z): surprise as the improbability of a coherent chain given
  the branching the structure afforded (§1–§2); the bracket $[b^N, b_{\max}^N N!]$ (§2); κ-weighted descent by elimination
  (§4–§5). *Develop:* the turned-around lower bound of Proposition 1.2; the surprise $S_t$ of a conversation turn (§5).
- **Notes from inside a compaction-induced drift**:
  `/Users/rohanvinaik/Projects/ARC_AGI_3/docs/theory/compaction_drift_overconfidence_notes.md`. *Supplies:* three
  accounts of drift from inside a model (2026-06-24, 2026-07-07, 2026-07-13): confidence that tracks coherence rather
  than reconstructability; local coherence with global drift; drift at full information toward the fluent default;
  correction each time from outside the loop. *Develop:* the three episodes as test conversations on which the
  instrument must stop at $\tau$ and attribute the violation per variable (Definition 1.5, item 8); the first note as
  the measured price of reset in Proposition 1.3.
- **Semiotics of Communication**:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/LLM_WORKFLOW/SEMIOTICS_OF_COMMUNICATION.md`.
  *Supplies:* consistency as the model's objective, and formality as "a strong attractor in its training" (§4); a
  deterministic GSE voice profiler that computes, per document, rare-word rate, hapax rate, assertion rate,
  first-person rate and the cadence of em-dashes, parentheticals and commas (§21, §23), at
  `/Users/rohanvinaik/Projects/gse/scripts/voice_profile.py`; the agent's convince-mode, a story problem turned into a
  scoring problem (§25). *Develop:* the profiler run per turn rather than per document, its measures matched to the
  author's list of variables (22:57Z: "use of proprer nouns and ideas vs general/common English words", "assertions vs
  descriptors per token", "asides per idea", "paranthetical complextiy") as a first computed part of $\Phi$ for §3.

*The instruments the thesis names, and the sections that develop them.*

- **GSE**: `/Users/rohanvinaik/Projects/gse`; `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/GSE/GSE_V2.md`.
  "ways of encoding input text that is English into a computable vector" (22:57Z). §3. *Develop:* $E$ and $\Phi$
  computed per conversation turn.
- **HDC design**: `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md`. "my custom
  work on high-dimensional representation of meaning" (19:41Z). §3, §7. *Develop:* the representation of a turn's
  meaning that $\Pi$ fragments and $R$ recovers.
- **measuring_AGI**: `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi`. "Measuring AGI is the
  mechanism" (22:02Z); clean turn-1 data from "SUPER simple prompts" (22:57Z). §3, §4. *Develop:* turn-1 measurements
  across the variables of $\Phi$.
- **Ansatz**: `/Users/rohanvinaik/Projects/Ansatz`. "allows one to extract a differential equation law that explains
  chaotic behavioral dynamics" (22:57Z). §4. *Develop:* $f_0$ per variable and per pair, from measuring_AGI-style data.
- **Ephemeris**: `/Users/rohanvinaik/Projects/Ephemeris`. "Ephemeris is how it tracks against the mechanics that would
  be needed to operationalize the remedy to the drift" (22:02Z). §6, §8. *Develop:* $B_t$ and $\tau$ for conversation
  turns, and the re-grounding decision.
- **PoT_Experiments**: `/Users/rohanvinaik/Projects/PoT_Experiments`. Its sequential testing, which §6 locates as
  provenance for the anytime-valid stopping mechanics. *Develop:* the stopping rule carried to conversation turns.
- **Semantic Specification Learning**:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md`,
  with Lean in `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs`.
  With the specification complexity paper: "A novel complexity metric. A well-defined novel theory of learning."
  (06:11Z). §2, §3, §5. *Develop:* σ_sem and the guard carried to $G$.
- **The cell-tracking information section**:
  `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md`.
  "the concept of this as an information theoretic principle deeply instantiated in biology" (06:11Z). §5, §7.
  *Develop:* its biological error-correction mechanisms carried to the rebuild $R$.
- **Kuramoto coherence**:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/AI_architecture_papers/law_as_architecture.md`;
  `/Users/rohanvinaik/Projects/ARC_AGI_3/src/society/kuramoto.py`; `/Users/rohanvinaik/Projects/ARC_AGI_3/src/society/entity_kuramoto.py`.
  "my use coupled oscillator/Kuramoto coherence in some of this work, definitiely relevant to this" (22:57Z). §8.
  *Develop:* the phases of output and input against $f_0$, the order parameter $r$, and the re-coupling grade $\gamma_t$.
- **StoryClaude**: `/Users/rohanvinaik/Projects/StoryClaude` (`docs/THEORY.md`). Named with Ephemeris, GSE and the
  ARC_3 work (06:38Z); its re-grounding across a compaction (§8). *Develop:* re-grounding to $G$ as the action of
  Definition 1.5, item 7.
- **Detective and Knowability_IEEE**: `/Users/rohanvinaik/tools/Detective`
  (`docs/theory/operator_completeness/KNOWABILITY.md`; `docs/theory/operator_completeness/submission/knowability_ieee.tex`).
  "a project based on formal proofs of the bounds of knowability in code powered by my custom mutation testing engine"
  (05:18Z). §2. *Develop:* operational decidability given purpose, carried to $G$.
- **Wesker**: `/Users/rohanvinaik/tools/Wesker`. "a custom mutation testing engine in my Wesker project" (05:44Z). §2,
  §7. *Develop:* mutation carried from code to the turns of a conversation.
- **LintGate**: `/Users/rohanvinaik/tools/lintgate`. The implementation of the specification complexity framework
  (specification complexity paper, §5) and the study behind *Rubber Duck Philosophy*'s 7:1 ratio (§X). §2.
  *Develop:* its specification measures applied to the coding line's contracts (§2, §9).
- **Regenesis**: `/Users/rohanvinaik/Projects/Regenesis`. The home of the significance layer (`regenesis/significance.py`,
  SIGNIFICANCE_WEIGHTING.md) and of the `common_frame` instrument (*Semiotics of Communication* §22). §5. *Develop:*
  surprise computed on the encoded turns of a conversation.
- **The coding line**: `/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md`;
  `/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_CODING_LINE.md`. "Code is constructed as an AST-style JSON
  contract that specifies code by module, function, object, class, imports/etc, and intent tests/negative
  specification test contracts. That's the equivalent of an operator, an oracle, as a fixed object that a computer or
  code can operate on." (22:02Z). §2, §9. *Develop:* the first instantiation of Theorem 1.6, with the contract as $G$.
- **ARC_AGI_3**: `/Users/rohanvinaik/Projects/ARC_AGI_3`. "all the ARC_3 project" (06:38Z); the drift notes and the
  Kuramoto code above. §1, §8.

---

## 2. Correctness given purpose: the operator-confirmed ground state

Section 1 posed alignment as Vinaik poses it. The task is not to specify a correct starting point, which "We can't define ... perfectly"; it is to measure and control drift "from an initial state of alignment between user and agent" (20:38Z). Everything that follows rests on one assumption, stated at 19:27Z:

> This is the first step to building the math and the engineering that re-couples LLMs over multi-turn conversations to an established "ground" state of understanding. We might never be able to open the "black box" of thinking, but if we assume one state of "correctness", in which the operator agrees that they and the model have engaged in a clear and sufficiently "correct" dynamic of interaction, then THIS is the way that you can ground the behavior of ANY LLM to an agreed-upon state of "correct enough

This section makes that one state a mathematical object, the ground state $G$. It builds $G$ from three corrections he gave at 22:02Z, and each already has formal machinery in his corpus:
- Correctness is fixed only by purpose. Knowability_IEEE and Detective formalize this.
- The operator's purpose can be written as a fixed object a machine operates on. The coding line's contract is that object.
- Correctness fixed this way has the shape of a DNA strand: a strand can be written wrong, though no strand is the right one. Detective's two-sign specification formalizes this.

The specification complexity $\sigma$ of his *Specification Complexity* paper [SC] measures how much a purpose must say. $G$ is the reference for the rest of the paper:
- §4 extracts the turn-1 law $f_0$ from its record;
- §5 measures surprise $S_t$ against that law;
- §8 grades re-coupling to it.

### 2.1 The interaction

**Definition 2.1 (The interaction).** An *interaction* is a sequence of turns between an operator $\mathcal{O}$ and a model $\mathcal{M}$.
- At turn $t$ the operator sends $u_t$. The model holds the context $C_t = (u_1, y_1, \dots, u_{t-1}, y_{t-1})$ and returns $y_t$.
- The record of the interaction through turn $n$ is $C_{n+1}$.
- The model is a black box. All that is known of $\mathcal{M}$ is the turns it returns. No weight, activation or probability of $\mathcal{M}$ is read anywhere in this paper.

The black-box clause is his. "We might never be able to open the "black box" of thinking" (19:27Z); "Surprise doesn't at all rely on a model telling you probabilities" (22:07Z); the remedy of §7 is "free of the requirement of access to the model weights" (22:57Z). This clause is why the thesis can speak of "ANY LLM": no definition below refers to the inside of $\mathcal{M}$.

### 2.2 Purpose is the oracle

His first correction, whole (22:02Z):

> 1. "The start can be wrong"-- Agreed, but that's not what I am arguing precisely. "Rubber duck" and "Prhenomenology" go into this, and it's a core part of the specification complexity thesis. In semantic domains, intent and "correctness" is provably impossible to specify. The oracle for correctness is will and purpose, which aren't bounded to objective measures and analyses. But, GIVEN a defined state of purpose and function, the *operational* elements of it DO have a "correct" and "incorrect" state. There's no such thing as a "correct" sentence. But there IS a right and a wrong way to grammatically-correct sentence. There isn't a "true" way to code, but there IS a way to operationalize the writing of code that does the intended operation and that doesn't. That's what the "knowability_IEEE" paper and my detective project is about

The trilogy supplies the first half of this correction.
- *Rubber Duck Philosophy* holds that "values are never fully pre-specified even in the human" (Abstract), and that values "exist as a potential that the interaction itself realizes" (§8.1).
- *Phenomenology of Alignment* replaces "What values should AI have?" with "Whose judgment should AI scaffold from?" (§5.2). Its addendum keeps scaffold legitimacy "human, un-formalized, **not in the math**" (§C).

The second half is stated formally in *Semantic Specification Learning* [SSL §1.4c]: "most consequential domains contain a closed *artifact* inside an open *field*, and the artifact is what is specifiable." Programming is unbounded, but "*a function's specification* is closed". Language is "finite *by definition* — a bounded lexicon and a fixed, formal grammar — and *communicative meaning* is its closed artifact". In SSL's words, "The theory claims the artifact, not the field." His two examples, the sentence and the code, sit on the two sides of this line.

**Definition 2.2 (Purpose, field, artifact).** A *purpose* $\mathcal{P}$ is the operator's will for an interaction, made into a fixed object. A purpose determines two domains:
- a *field*, the open domain in which correctness has no definition ("There's no such thing as a "correct" sentence");
- inside the field, an *artifact*: the closed domain whose elements have a correct and an incorrect state once $\mathcal{P}$ is given. His examples are "a right and a wrong way to grammatically-correct sentence" and code "that does the intended operation and that doesn't".

The kinds of purpose are open. His own list of the framework a model can drift from is "a rigid framework of defined intent--model behavior, "constitution", safety, planned work, whatever" (22:57Z).

**Definition 2.3 (Operational element; mutation system).** An *operational element* of an artifact is a component of a turn's output whose state the purpose can probe. Formally:
- It is a total function $e : D_e \to V_e$, from the probes $D_e$ the purpose can pose to the values $V_e$ the component returns, with $|V_e| \ge 2$.
- Its *reachable* values are $\mathrm{Reach}(e) = e(D_e)$. A finite probe set $T \subseteq D_e$ *observes* $\mathrm{Obs}(e,T) = e(T)$.
- The purpose induces an *oracle* $\omega : V_e \to \Omega$, which records what its checks observe of a value. The oracle $\omega = \mathrm{id}$ is *exact*: a check that pins the value itself.
- An *output operator* $p : V_e \to V_e$ produces the variant $p \circ e$ of the element. Its *footprint* is $\mathrm{Mov}(p) = \{z : p(z) \ne z\}$, and its *detection set* under $\omega$ is $\mathrm{Det}_\omega(p) = \{z : \omega(p(z)) \ne \omega(z)\}$.
- The constant operator is $\mathrm{const}_c(z) = c$.

For a program $P$, the specification-complexity apparatus reads the same object through mutants [SC §2; Negative Specification Defs 1.1–1.3, 2.4, 3.1, 6.1]:
- A *mutation policy* $\mu$ assigns to $P$ a finite set of syntactic variants, its *mutants*. A probe set *kills* a mutant if some probe in it gives the mutant a different output from $P$. A mutant is *non-equivalent* if some input gives it a different output from $P$. A probe set achieves *specification completeness*, $\mathrm{SC}=1$, if it kills every non-equivalent mutant.
- A *negative policy* $\mu^{-}$ is a finite family of perturbations $p$ of the codomain, which give the negative mutants $p \circ e$. The *two-sign policy* is $\mu^{\pm} = \mu \cup \mu^{-}$.
- A *two-sign teaching set* for $P$ is a labeled sample, with labels of both signs, that identifies $P$'s equivalence class among the variants $\mu^{\pm}$ admits. A minimal one, $\Sigma^{\pm}(P)$, realizes $\sigma(P,\mu^{\pm})$ (Definition 2.17).

Definition 2.3 is Knowability_IEEE's model [Knowability_IEEE Defs 2.1–2.3, 9.1–9.2], with the program read as a component of a turn.
- **Code.** When the turn is code, the component *is* a program: the function the model wrote, with its inputs and return values. The definition is then Knowability_IEEE's word for word. This is his code example, and Theorems 2.4–2.7 below hold for it as proved.
- **Grammar.** His grammar example is a prose turn, probed by a grammar the purpose fixes. It is the same object over a prose artifact. Carrying the theorems to it is Theorem 2.15.

**Theorem 2.4 (The automation boundary)** [Negative Specification Thm 6.2]. Let $\Sigma^{\pm}(P)$ be a minimal two-sign teaching set for a program $P$. Let $\mathrm{DOF}^{0}$ be the residual on which no intent of either sign has a claim (Definition 2.10).
- The specification of $\mathrm{DOF}^{0}$ is computable without an oracle.
- The specification of $\Sigma^{\pm}(P)$ is not, and no refinement of tooling removes this dependency.

*Proof* [Negative Specification §6]. On $\mathrm{DOF}^{0}$ every admissible value is consistent, so a synthesis procedure can select any consistent witness mechanically. For $\Sigma^{\pm}(P)$: $\sigma$ is the teaching dimension (Theorem 2.18), and a teaching dimension is defined by a teacher who knows the target concept. "Absent a teacher there is no target concept, hence no dimension — the quantity is undefined, not zero." The teaching set is therefore an irreducible input. $\square$

This is "The oracle for correctness is will and purpose", proved for code: the purpose is the teaching set, and only a teacher can supply it. His other documents state the same boundary:
- *Separation of Authority* (§2) gives the operator authority over intent, "what a module is for, and what it must never do", and marks it as his "by theorem", citing this result.
- THE_DYAD makes it Law 6: "The intent residual is the human's".
- Detective's README gives it as the first line of where Detective stops: "It preserves behaviour, not intent. ... What code is *for* is not in the code, and the theory here proves that rather than assuming it".

**Theorem 2.5 (Operational decidability given purpose)** [Knowability_IEEE]. Let $e : D_e \to V_e$ be an operational element, $T$ a finite probe set, and $\omega$ the oracle of a purpose.

1. *Without a purpose, nothing is decided.* If $\omega$ is constant, every variant $p \circ e$ is $\omega$-equivalent to $e$, and every score is one. This holds for every family of operators, whatever $T$ observes [Knowability_IEEE Prop 9.3].
2. *With a purpose, the state is decided exactly.*
   - (2a) Under the exact oracle, a full score against every footprint holds if and only if $\mathrm{Reach}(e) \subseteq \mathrm{Obs}(e,T)$ [Knowability_IEEE Thm 4.5] (Lean: `ceiling` — `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean`). The score over $e$'s variants equals this footprint-level score, by the same file's `progScore_iff_scoreAt` and `mov_image_univ`.
   - (2b) Under any non-constant oracle, every value $z$ has an operator with $\mathrm{Det}_\omega(p) = \{z\}$ (Lean: `detW_singleton_of_nonconstant` — same file).
   - (2c) Consider the score a tool reports against every output operator, which reads non-equivalence exactly and detection through $\omega$. It is one if and only if $\mathrm{Obs}(e,T) = \mathrm{Reach}(e)$ and $\omega$ separates each reachable value from every other value [Knowability_IEEE Prop 9.4b].
3. *The price is the teaching dimension.*
   - If $\mathrm{Reach}(e)$ is finite, the least probe set certifying $e$ against every output operator has exactly $|\mathrm{Reach}(e)|$ elements.
   - If $\mathrm{Reach}(e)$ is infinite, no finite probe set certifies $e$ against every output operator.

   [Knowability_IEEE Thm 8.1, Remark 8.2] (Lean, observed-set core: `certify_lb`, `certify_ub`, `certify_infinite` — same file.)
4. *Sufficiency is decided by containment.*
   - (4a) A finite family $\Lambda$ of operators suffices for a target class $\Gamma$ if every pair of element and probe set with a full $\Lambda$-score also has a full $\Gamma$-score. This holds if and only if every $\Gamma$-footprint is the union of the $\Lambda$-footprints it contains [Knowability_IEEE Thm 3.2] (Lean: `footprint_characterization`, `progComplete_characterization` — same file).
   - (4b) Deciding this is polynomial for value tables, decidable for semilinear footprints, and undecidable for total computable operators [Knowability_IEEE Thm 5.2].

*Proof.*
- Part 1. A constant $\omega$ gives $\omega(p(z)) = \omega(z)$, so $\mathrm{Det}_\omega(p) = \varnothing$ for every $p$. Equivalence and killing read only $\mathrm{Det}_\omega$ [Knowability_IEEE Prop 9.3], so every variant is $\omega$-equivalent and no score falls below one. The footprint-level form — a full score against the empty footprint family, with no observation at all — is machine-checked (Lean: `empty_footprints_score_without_observations` — same file).
- Parts 2–4 are the cited results. Prop 9.4b and Thm 5.2 are proved in Knowability_IEEE's text; the rest are proved in Lean as tagged. $\square$

Parts 1 and 2 state his first correction in two lines:
- Without a purpose — an oracle that observes nothing — every check passes and nothing is decided.
- With a purpose, the operational element has a correct state and an incorrect state, decided exactly, at a price that part 3 names.

Knowability_IEEE places the boundary "between *observed and proved output behavior*, unresolved semantic equivalence, and *intent* that is not fixed by the program text alone" (§10).

**Proposition 2.6 (Where purpose enters)** [Knowability_IEEE Prop 9.4]. For every $c \in V_e$,
$$\mathrm{Det}_\omega(\mathrm{const}_c) \cap \mathrm{Obs}(e,T) = \varnothing \;\wedge\; \mathrm{Mov}(\mathrm{const}_c) \cap \mathrm{Reach}(e) \ne \varnothing \iff \mathrm{Obs}(e,T) \subseteq \omega^{-1}(\omega(c)) \;\wedge\; \mathrm{Reach}(e) \not\subseteq \{c\}.$$
(Lean: `pseudo_tested_mixed_iff` — `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean`.)

When $T$ covers $e$, the left side says the element is *pseudo-tested*: replacing it by a constant changes a value it genuinely returns, and no check notices.
- **The gap.** The gap $\mathrm{Mov}(p) \setminus \mathrm{Det}_\omega(p)$ is "a real non-equivalence the mechanical layer produces and no assertion pins, and closing it is not more mutation but a human supplying the missing assertion: an intent test" [Knowability_IEEE §10].
- **In the coding line.** The fence against this is the `never` line naming `const`: "it must depend on the input" (coding runbook §6.4). *Negative Specification* calls this "The single most load-bearing perturbation" (Def 11.8).
- **His example.** An output that does not depend on its input is his picture of a model that is not competent: "You don't put out a large prompt about the nature of the universe and expect the model to print "EGG" 673 times in a row" (22:57Z). §4 takes this up.

**Theorem 2.7 (Decided outright on the decidable class, correct modulo the policy elsewhere)** [Negative Specification Thms 8.1–8.2].
- (a) Let $P$ have a finite domain with decidable behavioral equivalence, and let the two-sign policy $\mu^{\pm} = \mu \cup \mu^{-}$ be complete. Then a two-sign contract achieving $\mathrm{SC}=1$ is a decision procedure for the behavioral identity of $P$. Its certificate, "provably correct", carries no policy qualifier.
- (b) Over an infinite domain, behavioral equivalence is undecidable (Rice, 1953, *Trans. Amer. Math. Soc.* 74:358–366). No finite $\mu^{\pm}$ is then complete, and the certificate is "correct modulo (μ ∪ μ⁻), observing set named".

*Proof sketch* [Negative Specification §8].
- (a) On a finite domain, equivalence is decidable by exhaustion, and $\sigma(P,\mu^{\pm})$ is finite with an enumerable witness [SC Thm 2.5]. A complete policy leaves no distinction unexpressed, so $\mathrm{SC}=1$ pins the equivalence class to a point.
- (b) This is Rice's theorem applied to mutant equivalence. $\square$

This gives "correct enough" (19:27Z) its exact form:
- On the decidable class, a confirmed purpose decides correctness outright.
- Elsewhere, it decides correctness at the resolution its policy fixes, and names that resolution: "The qualifier is decidability, not maturity" [Negative Specification Cor 8.3].
- The policy *is* that resolution: "*the choice of $\mu$ determines what "specification" means* — it defines the resolution at which the program's behavior is probed" [SC §2.3].

### 2.3 The contract is the operator, fixed

His second correction, whole (22:02Z):

> 2. Not really? The work I did in this project for the local model coding agent is an example of this. Code is constructed as an AST-style JSON contract that specifies code by module, function, object, class, imports/etc, and intent tests/negative specification test contracts. That's the equivalent of an operator, an oracle, as a fixed object that a computer or code can operate on.

His statement of the coding line explains why the contract can stand in for him (*The coding line*, step 4):
- It "takes an idea, a thought, an intent, and makes the step of "compiling" the implementation and front-loads it", so that "all the things that a compiler checks are correct by definition".
- It is "A translation of objective facts, grounded in explicit boundaries of information-theoretic knowability, and translated into a clean and correct articulation of *intent* that is implicit and decidable from the facts on hand, and where ambiguous the abiguity *itself* is presented as information".

**Definition 2.8 (The contract).** A *contract* is a purpose written as one JSON object over a module (coding runbook §6). It holds the module's path, docstring, imports (standard library only), globals, and a flat body of functions and classes. Each function carries:
- (i) its docstring, in prose and as the operations its body performs, each tagged with one of Wesker's categories (VALUE, BOUNDARY, SWAP, TYPE, STATE, EXCEPTION, OUTPUT, ARITHMETIC, LOGICAL, STMT, DATAFLOW);
- (ii) its *intent tests*, of both signs: «a positive and negative intent contract for what it should and should not do»;
- (iii) its `covers` lines, saying what the tests cover of what the function must do. Each is «a minimum contract, not a complete one. Subset, not superset»;
- (iv) its `never` lines, saying what the tests rule out of what the function must never output. Each names an output operator (`none`, `const`, `id`, `raise`, `ws`, `drop`, `dup`, `dict`, …);
- (v) the functions it `combines`;
- (vi) empty `signature` and `code` cells for the code writer.

A contract is *checked* when `contract check` prints `ok`. Every defect has its own code, for example `missing_negative:<qualname>` (coding runbook §7).

**Remark 2.9 (The contract is an authored two-sign teaching set).** A teaching dimension "is defined as the minimum labeled sample — labels drawn from $\{+,-\}$ — that uniquely identifies a target concept" [Negative Specification Prop 1.5]. A checked contract is an authored two-sign teaching set: the input that Theorem 2.4 says only a teacher can supply.
- **Both signs.** Its intent tests and `covers` lines are labeled examples of the positive sign. Its `never` lines are labeled examples of the negative sign. Each `never` line is a fence of the form "no correct implementation produces this output deviation" [Negative Specification Def 11.8], realized in Wesker's OUTPUT category.
- **Authored once.** It is written once, on what *Negative Specification* calls the greenfield line (Def 12.5).
- **An oracle.** It is an oracle in the sense of Theorem 2.5: its intent tests are the checks that induce $\omega$ on each function. An intent test that pins a value is the exact oracle.
- **Fixed.** "Weaken an intent test to make code pass. That is `contract_wrong`, and his" (coding runbook §14). «The contract writer only writes the contract. The code writer only writes code» [Separation of Authority R1].
- **Its correctness bound.** Correctness against it belongs to "Detective over Wesker: deterministic, no model". Detective "measures what the written code does against the contract's intent tests of both signs, and names the next action and the certificate" [Separation of Authority §2].

**The coding line's ground state.** In the coding line, the operator's agreement takes a concrete form.
- His prose for a script is kept verbatim in `outline.md`, and "Every decision about that script is read from that file, never from your memory of it".
- The design is restated to him. The driver must "Write the contract only from what he confirms, and keep the confirmed restatement in `design.md`, beside his words" (coding runbook §2, rules 1–2).

His words, the restatement he confirmed and the checked contract together are the state in which he agrees the dynamic is clear and sufficiently correct. Every later output is measured against that state:
- the code is typed into the contract's cells;
- Detective drives it to a certificate;
- "Anything the tools cannot settle comes back as a hand-back, a precise question, never a guess" (coding runbook §0).

When "even aggressive mutation testing through Wesker couldn't find the holes", the result is "An ironclad build of the contract" (*The coding line*, step 7).

### 2.4 No right strand, and a wrong strand

His third correction, in the part about correctness (22:02Z):

> From an information-theoretic perspective, DNA is *fascinating*. It is a molecule that is able to perform *error-correction*--recovery of information from entropy, a local violation of thermodynamics, by offloading the physics of data representation literaly onto physics and chemistry. THe other strand, binding affinity, strand stability--physical metrics that encode correctness in a definable way. There's no "right" strand of DNA, yet there is a way to write a wrong strand.

Detective's theory was built on this picture. *Negative Specification* names its generative intuition as biochemical (Provenance): "DNA fidelity is staged error correction — base selection, proofreading exonuclease, mismatch repair — whose correcting information is inborn and redundant in the *representation* (the complementary strand is the backup), not derived by a controller. Two channels over one message permit *correction*; one permits only *detection*. μ⁻ is the second strand; the consistency relation of §5 is mismatch repair."

THE_DYAD states when the second strand can correct: "One channel detects; two can correct (the DNA analogy: the complementary strand is the backup). This works only if one channel is anchored outside the generator's distribution" (§II.8). In the interaction, the strand anchored outside $\mathcal{M}$'s distribution is the operator's purpose.

**Definition 2.10 (The two strands of a purpose).** Relative to a purpose $\mathcal{P}$, the degrees of freedom of an operational element $e$ split into three disjoint regions, $\mathrm{DOF}^{+} \sqcup \mathrm{DOF}^{-} \sqcup \mathrm{DOF}^{0}$ [Negative Specification Def 4.1]:
- $\mathrm{DOF}^{+}$ is pinned by the *positive strand* $\Sigma^{+} \subseteq D_e \times V_e$: claims that on probe $d$ the element returns $z$.
- $\mathrm{DOF}^{-}$ is pinned by the *negative strand* $\Sigma^{-} \subseteq D_e \times V_e$: fences saying no correct implementation produces $(d,z)$.
- $\mathrm{DOF}^{0}$ is the residual on which no intent of either sign has a claim. There, "every value consistent with $\mathrm{DOF}^{+} \cup \mathrm{DOF}^{-}$ is admissible".

**Definition 2.11 (Binding and stability).**
- (a) *Binding.* $e$ *binds* to $\mathcal{P}$, and is *correct relative to* $\mathcal{P}$, iff $e(d) = z$ for every $(d,z) \in \Sigma^{+}$ and $e(d) \ne z$ for every $(d,z) \in \Sigma^{-}$. Otherwise $e$ is a *wrong strand*, *incorrect relative to* $\mathcal{P}$. On $\mathrm{DOF}^{0}$, $e$ is *free*.
- (b) *Stability.* $e$ is *stable* under $\mathcal{P}$ iff $\mathcal{P}$'s probes kill every non-equivalent variant of $e$ under the two-sign policy $\mu^{\pm}$, that is, $\mathrm{SC}=1$. Detective's word for this is *pinned*: "it does what it was made to do, and nothing it does can change unnoticed" (Detective README).
- (c) An element that binds and is stable is *certified* relative to $\mathcal{P}$.

Each clause of his sentence has its place here.
- "There's no "right" strand": the strands fix $e$ only where they make claims. Every consistent value on $\mathrm{DOF}^{0}$ is admissible, and many elements bind.
- "yet there is a way to write a wrong strand": one failed claim, or one fence hit, decides incorrectness.
- "THe other strand, binding affinity, strand stability--physical metrics that encode correctness in a definable way": binding is pairing with a strand written outside the model. Stability is that pairing holding under every perturbation the policy admits.

In code, both binding and stability are decided (Theorems 2.5, 2.7). The negative strand also says something the positive strand cannot:

**Theorem 2.12 (The second strand is not redundant)** [Negative Specification Thm 5.2]. There exist programs $P_1 \equiv P_2$, with no difference in the positive channel, whose negative channels differ.

*Proof* [Negative Specification §5]. Take $P_1 : (d_1, d_2) \mapsto d_1 + d_2$ and $P_2 : (d_1, d_2) \mapsto (3d_1 + 3d_2)/3$. They are equivalent over the reals. But $P_2$ divides by a constant "that a degenerate substitution can drive to 0", so it exposes an exception where $P_1$ is total. This is a nonzero element of $\mathrm{DOF}^{-}$ ("must not raise on this class"), present in $P_2$'s negative channel and absent from $P_1$'s. $\square$

Where the strands overlap, a pair claimed by $\Sigma^{+}$ and fenced by $\Sigma^{-}$ is a contradiction between the strands. Such a contradiction is decidable at the overlap points, and detecting it is "the code analogue of mismatch repair (a base-pair contradiction between strands)" [Negative Specification Prop 5.5].

### 2.5 The ground state

**Definition 2.13 (The operator-confirmed ground state).** A *ground state* is a pair $G = (\mathcal{P}_G, C_{t_G+1})$: a purpose, and the record of an interaction through a turn $t_G$. At $t_G$ the operator agrees "that they and the model have engaged in a clear and sufficiently "correct" dynamic of interaction" (19:27Z). Three conditions hold by definition.
1. *Exogenous.* The agreement is the operator's act. It is not computed from $C_{t_G+1}$, and nothing $\mathcal{M}$ returns counts toward it.
2. *Fixed.* $\mathcal{P}_G$ does not change after $t_G$ except by the operator. It is "an oracle, as a fixed object that a computer or code can operate on" (22:02Z).
3. *Assumed.* $G$ is the thesis's one assumption: "if we assume one state of "correctness"" (19:27Z). It is supplied, as the teaching set is supplied in Theorem 2.4.

The record $C_{t_G+1}$ carries the dynamic the operator agreed to. Its first turn is where, "de novo, on turn 1 on a conversation, there should be a clean baseline" (22:57Z); §4 extracts the law $f_0$ from that baseline. In the coding line, $G$ is `outline.md`, the confirmed `design.md` and the checked `contract.json` (§2.3).

The trilogy's first paper holds a frozen object of intent with drift detection against it: the compass of *Constrained Hallucination* (§§5.1–5.2).
- It is frozen: "once forged, the compass cannot be modified during execution".
- Its first function is drift detection: "Actions compared against the goal vector".
- Its `success_looks_like` field holds verifiable outcomes, and its `forbidden` field holds "hard constraints that block actions".

**Definition 2.14 (Correctness relative to $G$).** Let $t > t_G$.
- Turn $t$ is *correct relative to $G$* iff every operational element of $y_t$ that $\mathcal{P}_G$'s artifact defines binds to $\mathcal{P}_G$.
- It is *incorrect relative to $G$* iff one of these elements is a wrong strand.
- It is *certified relative to $G$* iff each of these elements is also stable.
- Its free degrees of freedom lie in $\mathrm{DOF}^{0}$, which $G$ does not decide.
- It is *correct enough* iff it is certified at the resolution $\mathcal{P}_G$'s policy fixes, with the observing set named (Theorem 2.7).

Drift, in §5, is departure from this state: the point where "the dynamic shifts off a rigid framework of defined intent" (22:57Z). That framework is $\mathcal{P}_G$.

**Theorem 2.15 (Operational decidability, carried to the interaction) [proof obligation].** Take any kind of purpose in his list: "model behavior, "constitution", safety, planned work". Its artifact $\mathcal{P}_G$ defines, on every turn $y_t$, a finite family of operational elements. Each is a total function of the encoded turn $x_t = E(y_t)$, with a finite value set. For these elements Theorem 2.5 holds, and so for every turn after $t_G$:
- each element is correct, incorrect or free relative to $G$;
- the checks of $\mathcal{P}_G$ certify exactly the reachable values they observe;
- the price of certification is the teaching dimension.

*Strategy.* The Lean theorems behind Theorem 2.5 are stated for an arbitrary value type: `ceiling`, `footprint_characterization`, `certify_lb` and `certify_ub` hold for every `R`. Nothing in them is specific to code. The work is to show that the elements of a prose turn meet Definition 2.3:
- totality;
- a value that depends only on the turn, through $E$;
- a finite value set;
- a named oracle.

For his grammar example, finiteness comes from SSL, since language is "finite *by definition*" [SSL §1.4c]. The encoding $E$ of §3 supplies typed values. GSE's enumeration of a turn's candidate readings $N(y_t)$ supplies the reachable set.

*Builds on:*
- Knowability_IEEE Defs 2.1–2.3 and Prop 2.4 (Lean `progScore_iff_scoreAt`);
- SSL §§1.4c, 2.1–2.2, and its well-posedness cores `neighborhood_finite`, `sigma_sem_paraphrase_invariant`, `enumeration_sound_complete`, `gse_enumeration_complete` and `gse_paraphrase_complete` [SSL §9.1];
- §3.

**Theorem 2.16 (The automation boundary in semantic domains) [proof obligation].** For a prose artifact:
- the specification of $\mathrm{DOF}^{0}$ relative to $G$ is computable without the operator;
- the two-sign teaching set of $\mathcal{P}_G$ is not computable from the record $C_{t_G+1}$, or from anything $\mathcal{M}$ returns.

This is his "In semantic domains, intent and "correctness" is provably impossible to specify" (22:02Z), stated for the interaction.

*Strategy.* $\sigma_{\mathrm{sem}}$ is defined as a teaching dimension [SSL §2.2]. The argument of Theorem 2.4 — a teaching dimension is undefined without a teacher who knows the target — therefore carries over once the semantic teaching set is shown to take labels of both signs, as [Negative Specification Prop 1.5] shows for $\sigma$.

*Builds on:* Negative Specification Thm 6.2 and Prop 1.5; SSL §§1.4, 2.2 and 6.1 (the homology table); SC Thm 2.7.

### 2.6 Specification complexity at the ground state, and its guard

**Definition 2.17 (Specification complexity of a ground state).**
- *Of a program.* For a program $P$ and mutation policy $\mu$, $\sigma(P,\mu)$ is the least size of a suite that kills every non-equivalent mutant of $P$ [SC Def 2.1]. A mutant that survives is "a *behavioral degree of freedom* that the program's structure leaves unconstrained" [SC §1].
- *Of a meaning.* For a meaning $m$ in a text's candidate-reading neighborhood, $\sigma_{\mathrm{sem}}(m)$ is the least number of context-constraints whose consistent readings are exactly $\{m\}$. $\sigma_{\mathrm{sem}}$ of the text is the maximum over its admissible readings [SSL §2.2].
- *Of a ground state.* $\sigma(G,\mu)$ is the two-sign specification complexity of $\mathcal{P}_G$'s artifact: $\sigma(\cdot,\mu^{\pm})$ on its code elements and $\sigma_{\mathrm{sem}}$ on its prose elements. It counts what the operator's purpose must say for the turns after $t_G$ to be pinned.
- *Relative to a ground state.* $\sigma_{\mathrm{sem}}(y_t \mid G)$ is $\sigma_{\mathrm{sem}}$ of the turn with $G$'s constraints adopted. It is positive iff more than one reading of $y_t$ survives $G$'s constraints alone [SSL §4.3].

**Theorem 2.18 ($\sigma$ is the teaching dimension)** [SC Thm 2.7]. For programs over finite domains with faithful oracles, $\sigma(P,\mu)$ equals the teaching dimension (Goldman & Kearns, 1995, *J. Comput. Syst. Sci.* 50(1):20–31; Goldman & Mathias, 1996, *J. Comput. Syst. Sci.* 52(2):255–267) of $P$'s semantic equivalence class, in the concept space induced by $\mu$. (Lean: `T5_17_teaching_dimension_lower_bound`, `T5_17_teaching_dimension_upper_bound` — Phase 5 of `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`, as cited in SC Appendix B.)

**Remark 2.19 (The open directions of a ground state, and their closed authoring).**
- **Open directions.** Read through [SC §1], the mutants of a turn that survive $\mathcal{P}_G$'s constraints are the directions in which the turn "could wobble ... and the test suite would not notice". They are the directions in which the turn can leave $G$ unseen.
- **Triage.** His coding line sorts them after Detective has run: "are the mutants detective couldn't kill a violation, something that should be killed, or genuinely unimportant, a degree of freedom that doesn't change the intended behavior" (*The coding line*, step 6).
- **Finite authoring.** That sorting is finite: ""author a complete negative specification" (unbounded) reduces to "partition this finite list" (closed)" [Negative Specification Def 12.1].

**The guard.** A ground state can fail in one way, and every later measurement would inherit the failure. His bidirectional trap names it (05:44Z):
- For the model, confirmation is "a positive signal, since that's literally how you're trained".
- For the operator, "Simple repettition starts to take on a slight weighting of correctness even for us, supposedly smart agents of fluid intelligence!"

An agreement produced this way is a confirmation the model has written for itself. SSL's meta-narrative controller fails the same way: a controller that "makes every sub-read CONFIRM the global story produces *no surprise*: it collapses $N(T)$ to one, reports $\sigma_{\mathrm{sem}}$ = 0, and is Quixote charging windmills — a self-fulfilling frame". Its design law is that the controller "is **FORBIDDEN** from suppressing the plural resolutions — the surprise channel must be able to BREAK the global story" [SSL §4.3]. Two machine-checked theorems carry the guard.

**Theorem 2.20 (Self-confirmation cannot certify).** Let $\mathcal{H}$ be a type with two distinct elements, $Q$ and $\mathcal{A}$ any types, and $\mathrm{ans} : \mathcal{H} \to Q \to \mathcal{A}$. Suppose $\mathrm{ans}(h,q) = \mathrm{ans}(h',q)$ for all $q \in Q$ and all $h, h' \in \mathcal{H}$. Then there exist $h \ne h'$ with $\mathrm{ans}(h,q) = \mathrm{ans}(h',q)$ for every $q$: no query certifies between them. (Lean: `self_confirming_cannot_certify` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/self_confirming_cannot_certify.lean`, where $\mathcal{H}, Q, \mathcal{A}$ are `Θ`, `Q`, `Y`.)

*Proof.* Take two distinct elements of $\mathcal{H}$. The hypothesis gives them equal answers to every query. $\square$ The Lean proof is this argument, and it depends on no axioms [Negative Specification §19].

Read on the interaction:
- $\mathcal{H}$ is the set of candidate states: the ground state, and the states drifted from it.
- $Q$ is the probes, and $\mathcal{A}$ is what a probe returns.

An agreement whose answers come from the model, and are the same whichever state holds, separates no state from any other. This is why Definition 2.13 makes the agreement exogenous.

**Theorem 2.21 (The falsifiability pivot).** Let $A$ and $B$ be finite types, and let $q : A \times B \to \mathbb{R}$ satisfy $q(a,b) > 0$ for all $(a,b)$ and $\sum_{a,b} q(a,b) = 1$. Write its marginals as $q_A(a) = \sum_b q(a,b)$ and $q_B(b) = \sum_a q(a,b)$. Then
$$\sum_{a \in A}\sum_{b \in B} q(a,b)\,\log\frac{q(a,b)}{q_A(a)\,q_B(b)} > 0 \iff \exists\, a,b:\ q(a,b) \ne q_A(a)\,q_B(b).$$
(Lean: `falsifiability_pivot` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/falsifiability_pivot.lean`.)

The left side is the mutual information of a channel. The right side says the channel is not degenerate.
- **The pivot in SSL.** SSL reduces its guard's quadruple, "σ_sem>0 ⇔ EIG>0 ⇔ epistemic-value>0 ⇔ MDL-minimal", to this pivot, where EIG is the expected information gain of a query [SSL §4.3]: "a degenerate controller has `I = 0`, so all four vanish" [SSL §9.4]. The three reductions are stated in SSL App. A.
- **Competence.** Read with $A$ the encoded inputs $v_t$ and $B$ the encoded outputs $x_t$, the pivot says of a distribution of turns what the `const` fence (Proposition 2.6) says of one element: the output depends on the input.
- **The negative strand.** *Negative Specification* reaches the same guard from the negative strand. Over-forbidding is "the degenerate controller from the negative side — forbid enough and exactly one program survives, $\sigma$ collapses, $\mathrm{EIG}=0$" (Prop 9.4). A purpose that wrote one right strand would be this controller. His "There's no "right" strand" is the guard's condition.

**Definition 2.22 (Admissible ground state).** A ground state $G$ is *admissible* iff both of the following hold.
- (i) Its agreement is exogenous in the sense *Negative Specification* requires of every adopted constraint: "structurally incapable of confirmation from the engine's own derived output" (Def 9.3).
- (ii) It *retains plurality*: for every turn $t > t_G$, $\sigma_{\mathrm{sem}}(y_t \mid G) > 0$. That is, "> 1 rival reading survives the controller's priors" [SSL §4.3; Negative Specification Def 9.3(ii)].

**Theorem 2.23 (The guard on the ground state) [proof obligation].**
- If $G$ is admissible, the surprise channel at $G$ is non-degenerate: the mutual information between a turn's encoded content and its reading relative to $G$ is positive. A turn can then be observed to depart from $G$.
- If (i) fails, no probe separates $G$ from a drifted state.
- If (ii) fails, the mutual information is zero and every turn reads as confirming $G$.

*Strategy.*
- The failure of (i) is Theorem 2.20, with $\mathcal{H}$ the states of the interaction and $\mathrm{ans}$ the model-derived confirmation.
- The failure of (ii), and the positive case, apply Theorem 2.21 to the joint distribution of encoded turns and their readings, once §3 gives that joint finite support and strictly positive mass.
- What remains is to formalize the three reductions of SSL's quadruple to the pivot, and to carry *Negative Specification*'s admissibility condition from adopted constraints (censors, Def 9.1) to ground states, with the operator's agreement as the exogenous source.

*Builds on:*
- SSL §§4.3–4.4, 9.4 and App. A;
- Negative Specification Def 9.3 and Props 9.4 and 14.7, with *Significance Weighting* §14 as cited there;
- the admissibility guard built and tested in Regenesis (`promotion_ledger.is_spine_confirmed`, `retains_plurality`, `admissible`) [Negative Specification Prop 14.7];
- the retained-plurality budget [SSL §4.4].

**Theorem 2.24 (Binding and stability are definable metrics of correctness on prose turns) [proof obligation].** For every turn $t > t_G$:
- binding of $y_t$'s elements to $\mathcal{P}_G$, and their stability under $\mathcal{P}_G$'s two-sign policy, are computed from the encoded turn $x_t$ alone;
- $t$ is certified relative to $G$ (Definition 2.14) exactly when both hold.

These are his "binding affinity, strand stability", the "physical metrics that encode correctness in a definable way" (22:02Z), defined for the interaction.

*Strategy.*
- In code, both are already decided. Binding is decided by running the element on the finite claims of its strands. Stability is decided by Detective's two-sign `converge` to $\mathrm{SC}=1$ under $\mu^{\pm}$.
- For prose, take binding to be the two-strand consistency relation [Negative Specification Prop 5.5] read on $x_t$, and stability to be pinnedness under a perturbation family defined on the encoding.
- Their graded forms are then the quantities that §3's encoding makes measurable and that §§5–8 track.

*Builds on:* Negative Specification Thm 5.2, Prop 5.5 and §11.12 (channel propagation); Detective's two-sign `converge`; Wesker's OUTPUT category; §§3, 7 and 8.

### Instruments and work to develop

- **Knowability_IEEE**
  - *Paths:* `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/submission/knowability_ieee.tex`, with its working text `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/KNOWABILITY.md`. Lean: `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean` (29 theorems, no `sorry`).
  - *Supplies:* Definition 2.3, Theorem 2.5 and Proposition 2.6: what a check decides about an operational element given a purpose, at what price, and where intent enters.
  - *To develop:*
    - Theorem 2.15: the footprint theorems instantiated on the elements of prose turns;
    - Lean statements of Prop 9.4b and of the decidability spectrum (Thm 5.2);
    - the per-survivor $\omega$-class measurement that its §9.5 names as the direct test of Prop 9.4.
- **Detective**
  - *Paths:* `/Users/rohanvinaik/tools/Detective`, with `/Users/rohanvinaik/tools/Detective/README.md` and the theory `/Users/rohanvinaik/tools/Detective/docs/theory/NEGATIVE_SPECIFICATION.md`.
  - *Supplies:*
    - the two-sign specification $\sigma(P,\mu^{\pm})$;
    - Theorems 2.4, 2.7 and 2.12;
    - the consistency relation as mismatch repair, and the finite triage;
    - the admissibility guard on adopted constraints;
    - the instrument itself: `converge` to a certificate, with typed hand-backs.
  - *To develop:*
    - a negative policy whose fences are written on encoded turns $x_t$ (Theorem 2.24);
    - its admissibility condition carried from population-derived constraints (censors, Def 9.1) to ground states (Theorem 2.23);
    - the analogue on conversation turns of its Appendix C measurement C3: the residual with and without the negative strand.
- **Wesker**
  - *Paths:* `/Users/rohanvinaik/tools/Wesker`, with `/Users/rohanvinaik/tools/Wesker/README.md`.
  - *Supplies:* the mutation engine under Detective: ten semantic categories, one mutant per behavioral dimension, and the machine-checked $(1-1/e)$ selection bound `greedy_coverage_bound`. Its categories, with OUTPUT, are the contract's vocabulary of operations.
  - *To develop:* a mutation policy over the observables $\Phi$ of an encoded turn (§3), so that a turn's surviving mutants relative to $G$ are its behavioral degrees of freedom (Definition 2.17, Remark 2.19).
- **The coding line**
  - *Paths:* `/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md` and `/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_CODING_LINE.md`. The contract's form is `contract_schema()` in `/Users/rohanvinaik/Projects/SquishOS/src/squishos/harness/contract.py`, as the runbook gives it (§6).
  - *Supplies:* the contract (Definition 2.8); the operator's agreement as `outline.md` and `design.md`; and the first ground state whose later outputs are certified against it.
  - *To develop:* the contract of a conversational purpose ("model behavior, "constitution", safety, planned work"). It needs a check that decides Definition 2.14 turn by turn, as `contract check` decides a module's contract.
- **THE_DYAD**
  - *Path:* `/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_DYAD.md`.
  - *Supplies:* the warrant discriminator ("*where does this output's authority come from?*", §II.3); Laws 4, 6 and 13; and the two-channel condition of §II.8.
  - *To develop:* the input side its Part IV lists as unbuilt:
    - H5, the Resolution step, as the operator's agreement;
    - H6, persistence ("Nothing the human resolves is kept"), so that $G$ holds across turns;
    - H9, patency, measured.
- **Separation of Authority**
  - *Path:* `/Users/rohanvinaik/Projects/SquishOS/docs/theory/SEPARATION_OF_AUTHORITY.md`.
  - *Supplies:* the Intent authority, held by the operator "by theorem"; Detective as the correctness bound that preserves behaviour, not intent; R7's typed decision `contract_wrong` / `code_wrong` / `machine_wrong`; and R9's measurement per class.
  - *To develop:* R7's decision for a turn that is incorrect relative to $G$: a wrong purpose (the operator's to re-confirm), a wrong output (re-grounding, §8), or a wrong machine.
- **Specification Complexity**
  - *Paths:* `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`. Lean: `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`.
  - *Supplies:* $\sigma(P,\mu)$; surviving mutants as behavioral degrees of freedom; $\sigma$ as the teaching dimension (Theorem 2.18); the policy as resolution (§2.3); finite-domain decidability (Thm 2.5).
  - *To develop:* $\sigma(G,\mu)$ for a ground state's artifact, with the composition gap (Thm 3.15) across its elements; and, for conversational outputs, the theory of mutation policies that its §2.3 names as the most important direction for future work.
- **Semantic Specification Learning**
  - *Paths:* `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md`. Lean: `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`.
  - *Supplies:* $\sigma_{\mathrm{sem}}$; the field and the artifact (§1.4c); the homology (§6.1); the guard (§§4.3–4.4), with Theorems 2.20 and 2.21; and the well-posedness cores (§9.1).
  - *To develop:* Theorems 2.16 and 2.23: $\sigma_{\mathrm{sem}}$ relative to a ground state across turns, and Lean statements of the three reductions of the guard to its pivot (App. A).
- **The alignment trilogy**
  - *Paths:* `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`, `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md` and `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`.
  - *Supplies:* why purpose is the oracle and the operator holds it:
    - the frozen compass (*Constrained Hallucination* §5);
    - the phronimos and scaffold legitimacy (*Phenomenology of Alignment* §5 and addendum §C);
    - values realized in the interaction (*Rubber Duck Philosophy* §8).
  - *To develop:* the compass's `success_looks_like` and `forbidden` fields as the two strands of a conversational purpose (Definition 2.10).
- **Regenesis**
  - *Path:* `/Users/rohanvinaik/Projects/Regenesis`.
  - *Supplies:* the admissibility guard, built and tested (`promotion_ledger.is_spine_confirmed`, `retains_plurality`, `admissible`), per [Negative Specification Prop 14.7].
  - *To develop:* the guard run with the operator's agreement as the exogenous source and the ground state as the adopted set (Theorem 2.23).
- **GSE**
  - *Path:* `/Users/rohanvinaik/Projects/gse`.
  - *Supplies:* a text's candidate-reading neighborhood and its paraphrase-orbit enumeration, which underlie the well-posedness of $\sigma_{\mathrm{sem}}$ [SSL §§5.4, 9.1].
  - *To develop:* with §3, the operational elements of prose turns and their finite value sets (Theorem 2.15).
- **LintGate**
  - *Path:* `/Users/rohanvinaik/tools/lintgate`.
  - *Supplies:* the instrument of [SC]: trajectory-aware estimates of $\sigma$, of the regime and of the transition point (SC §5).
  - *To develop:* the estimate of $\sigma(G,\mu)$ as the operator's purpose is written.

---

## 3. Encoding meaning: English into computable state

Section 2 fixed the ground state $G$, the operator's confirmation that the interaction is correct enough. Given a defined purpose, the operational elements of a turn then have correct and incorrect states. To measure those elements turn by turn, the turns themselves must first exist as computable objects. His sentence names this step: "DNA encoding of meaning, plus all my projects, plus ways of encoding input text that is English into a computable vector (my GSE--geometric semantic encoding--project), into a set of computable data" (22:57Z). At 06:38Z he gave the whole construction four terms: "It's vector math, mutation, typed representation, and chaos." This section supplies two of them:
- *vector math* is GSE's carrier and its operations (§3.1);
- *typed representation* is the predicate structure GSE derives from the same parse (§3.2).

*Mutation* is the perturbation of §7, and *chaos* is the dynamics of §§4–5. Three machine-checked theorems fix what the encoding identifies, once they are carried to turns (§3.3, Proposition 3.10). His list of variables becomes an open observable set $\Phi$, realised by his instruments; its first realisation on a model is measuring_AGI's twelve-coordinate fingerprint (§3.4). The section ends with the turn state $z_t$ (§3.5), the object on which:
- §4 fits the turn-1 law;
- §5 measures surprise;
- §6 tracks the band;
- §8 reads phases.

### 3.1 The carrier: meaning written in complementary pairs

GSE's thesis is that "Meaning in natural language is fundamentally geometric" (`gse/docs/THEORY.md` §1), in a space that is constructed, not learned.

**Definition 3.1** (The carrier). *The carrier is $(\mathcal{V}, \langle\cdot,\cdot\rangle, \otimes, \oplus, \rho)$, with $\mathcal{V} = \{-1,0,+1\}^{d} \subset \mathbb{R}^{d}$ and $d = 8192$. It has the binding, bundling and permutation of hyperdimensional computing (Kanerva 2009; Plate 1995):*
- *binding $\otimes$ is the element-wise product;*
- *bundling $\oplus$ is the sum followed by sign normalisation;*
- *permutation $\rho$ is the circular shift.*

*The word scale is laid out as eight semantic banks of 1024 dimensions: SUBSTANTIVES, QUANTITY, EVALUATORS, MENTAL, ACTION, TEMPORAL, SPATIAL and LOGICAL. Each primitive $p$ has a sparse basis vector $b_p \in \mathcal{V}$ carrying the signs of a Hadamard row on an index slice. There are two sets of primitives:*
- *about 74 word-scale primitives: the primes of the Natural Semantic Metalanguage (Wierzbicka 1996) plus sentence-relevant atoms;*
- *24 sentence-scale primitives, in a separate partition basis: syntactic roles $\mathrm{SYN}_\ast$ and compositional operators $\mathrm{COMP}_\ast$.*

*Fourteen of the word-scale directions are bipolar dimensions. A bipolar dimension is one basis direction whose two signs are the two poles of an antonym pair, so the negative pole is written as the negation of the positive, $b_{p^-} = -b_{p^+}$: GOOD/BAD on EVALUATION, BIG/SMALL on SIZE, TRUE/FALSE on TRUTH, and eleven more. The two poles of a bipolar dimension share one index slice; every other primitive has a slice of its own. A $0$ in a coordinate asserts that the primitive does not apply; it never means "unknown": "0 is informational, not absent".* (THEORY §§3–6, 9; `GSE_V2.md` §1.2; `gse/README.md`.)

**Proposition 3.2** (Exact orthogonality and exact complement). *For primitives $p \neq q$ that are not the two poles of one bipolar dimension, $\langle b_p, b_q \rangle = 0$. For the two poles of a bipolar dimension, $\cos(b_{p^+}, b_{p^-}) = -1$.*

*Proof.* Primitives that are not the two poles of one dimension occupy disjoint index sets, so every term of $\langle b_p, b_q\rangle$ has a zero factor. The two poles share one slice with opposite signs, $b_{p^-} = -b_{p^+}$, and $\cos(b,-b) = -\lVert b\rVert^2/\lVert b\rVert^2 = -1$. (THEORY §§4.3, 5.2; `GSE_V2.md` §1.2, "Collapsed as +1/-1 in same dimension". Both properties are regression-guarded in `tests/test_basis_theory_invariants.py` and `tests/test_primitives_v2.py`.) $\square$

The geometry therefore keeps apart three relations that a distributional embedding merges:
- synonymy: shared dimensions with the same signs;
- antonymy: shared dimensions with opposite signs;
- unrelatedness: no shared dimensions.

*good*/*bad* encode at $-1.00$ and *dog*/*philosophy* at $0.00$, by construction (`gse/README.md`).

**Definition 3.3** (The complementary-pair code). *Partition an alphabet $\Sigma$ into pairs $\{s_j^+, s_j^-\}$, one pair per coordinate $j$ of $\{-1,0,+1\}^m$. The complementary-pair code writes $s_j^\pm$ as $\pm 1$ in coordinate $j$ and $0$ in every other coordinate.*

For the nucleotides it reads $A = (+1,0)$, $T = (-1,0)$, $G = (0,+1)$, $C = (0,-1)$. Each base appears in exactly one pair vector, with exactly one sign, and its complement is the negation in the same coordinate (*HDC Complementary Pair Genomic Encoding* §1.1; *Orthogonal Ternary Projection* §§1.2, 3.1–3.2, Definitions 1–3). The bipolar dimensions of Definition 3.1 are this code with the antonym pairs of meaning as the base pairs: GOOD and BAD stand on EVALUATION as A and T stand on the AT coordinate.

This is the "DNA encoding of meaning" of his sentence, and his documents record its lineage in both directions:
- **Into GSE.** The ternary projection generalises the genomic code, and GSE lists it among its five traditions: "Zeros carry information; opposites are distinct from unrelated" (THEORY §2).
- **Onto model outputs.** His GenomeVault hypervector substrate became HBT's fingerprints of model responses, "adapting GenomeVault-inspired hyperdimensional computing to create 8K-100K dimensional fingerprints" (*Shaking the Black Box*, Abstract). It also became REV, named for restriction enzymes "that cut DNA at specific sites" (§2.2).
- **Into measuring_AGI.** measuring_AGI took HBT's probing and fingerprints, and it lists GSE encoding among its sources (`ARCHITECTURE.md`, Cannibalization Map).

HBT states the shared principle: "just as DNA sequencing errors reveal molecular structure, behavioral variance reveals computational structure" (§9).

What the strands are *for* is his 22:02Z account. DNA performs "*error-correction*--recovery of information from entropy", and "THe other strand, binding affinity, strand stability--physical metrics that encode correctness in a definable way". That account belongs to §2 (correctness) and §7 (recovery). Here the code contributes two properties: the complement is exact (Proposition 3.2), and the zero carries information (Proposition 3.4).

**Proposition 3.4** (The code loses nothing, and its zeros carry information). *Let $E_\Sigma : \Sigma \to \{-1,0,+1\}^m$ be injective.*
- *(i) For any distribution of $X$ on $\Sigma$, $H(E_\Sigma(X)) = H(X)$.*
- *(ii) Under the uniform distribution on $\Sigma$, observing $E_\Sigma(s)_j = 0$ yields $\log_2(\lvert\Sigma\rvert/\lvert\Sigma_j^0\rvert)$ bits, where $\Sigma_j^0 = \{s' : E_\Sigma(s')_j = 0\}$.*

*For the nucleotide code, each zero yields exactly one bit.*

*Proof.* (i) $E_\Sigma$ is a bijection onto its image and leaves every probability unchanged (OTP Theorem 1, proved in full in its Appendix A). (ii) The observation leaves $s$ uniform on $\Sigma_j^0$, so the uncertainty falls from $\log_2\lvert\Sigma\rvert$ to $\log_2\lvert\Sigma^0_j\rvert$ (OTP Theorem 2, proof sketch in §3.3). $\square$

His words for the zero, as recorded in `HDC_DESIGN.md` §1.3: «"Nothing" isn't nothing, it's *meaningful*.»

### 3.2 The encoding map $E$

**Definition 3.5** (The encoding map $E$). *For an English text $u$, $E(u) = ([\![u]\!], \mathcal{A}(u))$, read in two views from one parse.*
1. *Vector view.*
   - *A token $w$ is encoded as $[\![w]\!] = [\![w]\!]_{\mathrm{word}} \oplus [\![w]\!]_{\mathrm{sent}}$: its word-scale vector (the polarity-signed basis vectors of its lexicon decomposition) bundled with its sentence-scale vector (its syntactic role and compositional operator).*
   - *A role is attached to its filler by binding, $\mathrm{ROLE}\otimes[\![w]\!]$.*
   - *A sentence bundles its position-permuted tokens, $\bigoplus_i \rho^{i}(\cdot)$.*
2. *Typed view. $\mathcal{A}(u)$ is the operation trace of the same parse, handled in three steps:*
   - *lifted to a typed syntax tree (Atom, Phrase, Negation, Op);*
   - *resolved into entities;*
   - *evaluated to set-theoretic predicates (Comparison, Equality, SetRestriction, Causation and the rest).*

*$E$ has two further properties:*
- *It is deterministic: a static lookup of $(\text{primitive}, \text{polarity})$ decompositions followed by fixed HDC arithmetic. There is no learned weight in the semantic layer and no adaptation at runtime; the front-end parse is the one trained component.*
- *It abstains. When its coherence pass flags an anomaly (an animacy violation, an impossible sparsity, an inconsistency), it returns a typed abstention $\bot_c$ naming the reason $c$: "a typed answer, not a hole".*

*We write $v_t = E(u_t)$ and $x_t = E(y_t)$.* (THEORY Principles 4–5, §§6–8; `gse/README.md`.)

The live encoder bundles the two scales, because binding two near-orthogonal sparse vectors leaves almost no signal. Binding is reserved for attaching roles to fillers (THEORY Principle 4, §6.1); the earlier design note `GSE_HDC_architecture.md` wrote binding at this step.

The two views come from one trace and answer different questions. "dog cuter than cat" and "cat cuter than dog" lie at cosine $\approx 0.93$ in the vector view, while the typed view detects the argument swap and gives the comparisons opposite signs (THEORY §7.1). In the design's words, the two sentences are "quite similar in HDC space, provably distinct symbolically" (§8). His *vector math* is the first view, his *typed representation* is the second, and the meaning component of a turn is the pair.

Determinism matters downstream for one reason: every variation in $x_t$, across turns or across repeated calls, belongs to the model and none of it to the encoder. In the README's words, "run it twice, get the same vector". Each composition is also checked by a Merkle tree, "so a representation is verifiable the way a commit is" (`gse/README.md`). The record on which correctness is judged is therefore itself verifiable, which his thesis needs if correctness is to be "objectively measurable as valid or not" (22:57Z).

### 3.3 What the encoding identifies: meaning classes

**Definition 3.6** (Decomposition, operators, orbit, class). *Let $\mathcal{T}$ be the set of texts.*
- *$D : \mathcal{T} \to \mathcal{D}$ sends a text to its primitive decomposition.*
- *GSE's meaning-preserving operators, lexical same-class substitution (*murders*$\leftrightarrow$*slays*) and structural rewrite, form a one-step relation $\mathrm{rel}$ on $\mathcal{T}$.*
- *$\mathrm{nf} : \mathcal{T} \to \mathcal{T}$ is GSE's normal form.*
- *The paraphrase orbit of $u$ is the set of texts reachable from $u$ by operator steps taken in either direction.*
- *The meaning class of $u$ is the fiber $\{u' : D u' = D u\}$.*

(SSL `01_PAPER_SKELETON.md` §§5.4, 9.1.)

**Theorem 3.7** (Lexical enumeration is complete). *Let $\mathrm{Pos}$ be a finite set of positions, $\mathrm{Lex}$ a set of lexical items and $\mathrm{cls} : \mathrm{Lex} \to \mathrm{Cls}$ a class map, with equality decidable on $\mathrm{Pos}$ and $\mathrm{Lex}$. For $w, w' : \mathrm{Pos} \to \mathrm{Lex}$, write $w \leadsto w'$ when they differ at most at one position $i$ and $\mathrm{cls}(w(i)) = \mathrm{cls}(w'(i))$. Then for every $w_0$,*
$$\{\, w : w_0 \leadsto^{*} w \,\} \;=\; \{\, w : \forall i \in \mathrm{Pos},\ \mathrm{cls}(w(i)) = \mathrm{cls}(w_0(i)) \,\}.$$
(Lean: `gse_enumeration_complete` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/gse_enumeration_complete.lean`.)

**Theorem 3.8** (The paraphrase orbit is the meaning class). *Let $D : \mathcal{T}\to\mathcal{D}$, a relation $\mathrm{rel}$ and a map $\mathrm{nf}$ satisfy:*
- *(H1) $\mathrm{rel}(a,b) \Rightarrow D a = D b$;*
- *(H2) every $t$ reaches $\mathrm{nf}(t)$ by $\mathrm{rel}$-steps;*
- *(H3) $D a = D b \Rightarrow \mathrm{nf}(a) = \mathrm{nf}(b)$.*

*Let $\sim$ be the symmetric closure of $\mathrm{rel}$. Then for every $t_0$,*
$$\{\, t : t_0 \sim^{*} t \,\} = \{\, t : D t = D t_0 \,\}.$$
(Lean: `gse_paraphrase_complete` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/gse_paraphrase_complete.lean`, where (H1)–(H3) are `hsound`, `hreach` and `hconf`.)

**Theorem 3.9** (The count of readings is invariant under the action). *Let a group $\Gamma$ act on $\mathcal{T}$ and on a set of readings $\mathcal{L}$ with decidable equality. Let $N$, sending each text to a finite subset of $\mathcal{L}$, be equivariant: $N(g\cdot t) = \{\, g\cdot\ell : \ell \in N(t) \,\}$. Then $\lvert N(g\cdot t) \rvert = \lvert N(t) \rvert$ for all $g$ and $t$.* (Lean: `sigma_sem_paraphrase_invariant` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/sigma_sem_paraphrase_invariant.lean`.)

The three theorems are exact in the abstract form stated. SSL uses them to close the bridge between GSE's operators and the generators of paraphrase. The operators "reach *exactly* the paraphrase orbit of a seed reading, so the enumerated neighborhood $N(T)$ *is* the lawful symmetry-orbit, not an ad-hoc candidate list" (SSL §5.4). In SSL's words, what remains is "three isolated, code-checkable compiler-properties" (§9.1): (H1)–(H3) for GSE's actual operators, here carried from the sentences of SemCor to the turns of a conversation.

**Proposition 3.10** (GSE's operators satisfy (H1)–(H3) on turns). **[proof obligation]** *On turn text, GSE's operators:*
- *preserve the decomposition (H1);*
- *reduce every turn to its normal form (H2);*
- *give equal normal forms to equal decompositions (H3).*

*Strategy:*
- Each hypothesis is a property of a pure function of GSE's symbolic layer: the operator dispatch and the normal-form pass.
- Pin each one as a decision, and drive it to a certificate with Detective and its mutation engine, Wesker. A surviving mutant is "a *behavioral degree of freedom*" the code leaves unconstrained (SC §1), so a certificate with no survivors specifies the property completely, up to the mutation policy (SC §§1, 2.3).
- Measure fidelity on conversational turns as SSL measured it on held-out SemCor. There, the gold reading was in GSE's enumerated neighbourhood for 100% of 7,494 gold content tokens, and the ported guards drove confident wrong commits to zero (SSL §9.2; harness `gse/scripts/audit_enumeration_fidelity.py`).
- Work at sentence scale first, then at the turn scale of Proposition 3.22.

*Builds on:* Theorems 3.7–3.8; SSL §§9.1–9.2; Detective; Wesker.

**Corollary 3.11** (The meaning component identifies a turn up to paraphrase). **[proof obligation]** *Assume Proposition 3.10. For turns $u, u'$, $D u = D u'$ if and only if $u'$ lies in the paraphrase orbit of $u$. Consequently:*
- *every quantity computed from the decomposition takes a single value on each paraphrase orbit;*
- *two turns that differ in such a quantity differ in meaning.*

*Strategy:* Instantiate Theorem 3.8. The inclusion of the orbit in the class uses (H1) alone; the reverse inclusion uses (H2) and (H3). *Builds on:* Theorem 3.8; Proposition 3.10.

**Definition 3.12** (Semantic rigor). *For a turn $u$ with reading neighbourhood $N(u)$, as GSE enumerates it (SSL §2.1), the semantic rigor observable is the conceptual entropy $\varrho(u) = \log_2\lvert N(u)\rvert$; lower is more rigorous. Beside it stands the semantic teaching dimension*
$$\sigma_{\mathrm{sem}}(u) = \max_{m \in N(u)} \sigma_{\mathrm{sem}}(m),$$
*where $\sigma_{\mathrm{sem}}(m)$ is the least number of context-constraints that leave exactly the reading $m$ (SSL §2.2).*

This is how the paper formalises the "semantic rigor" of his list: a rigorous turn leaves few lawful readings open.

**Corollary 3.13** (Rigor is a function of meaning). **[proof obligation]** *Let $\Gamma$ act on turns and on readings with the paraphrase orbits as its orbits, and let GSE's enumerator $N$ be $\Gamma$-equivariant on turns. Then for every $g\in\Gamma$,*
$$\varrho(g\cdot u) = \varrho(u) \quad\text{and}\quad \sigma_{\mathrm{sem}}(g\cdot u) = \sigma_{\mathrm{sem}}(u).$$

*Strategy:*
- For $\varrho$: Theorem 3.9 followed by $\log_2$, once equivariance holds for GSE's enumerator on turns.
- For $\sigma_{\mathrm{sem}}$: $g$ acts injectively on readings, which is the injectivity the Lean proof of Theorem 3.9 uses. With the consistency relation between context-constraints and readings also equivariant, $g$ carries a teaching set for $m$ to one of the same size for $g\cdot m$, and $g^{-1}$ carries it back. Taking the maximum over $N(u)$ gives the result.

*Builds on:* Theorem 3.9; SSL §§2.1–2.2 and §9.1, which names `neighborhood_finite` and `enumeration_sound_complete` beside it; SC Theorem 2.3, representation independence (Lean `T5_2_representation_bound`), which performs the same transport for program identity.

### 3.4 The observable set $\Phi$

His variables, verbatim (22:57Z):

> (token length, variance in token input, use of proprer nouns and ideas vs general/common English words--the whole "Socratic dialogue"/Feynman part of this chat--or even an infinite number of other metrics: sentence complexity, emotive valence, semantic rigor, assertions vs descriptors per token, variance in sentence complexity, asides per idea, ideas per paragraph, paranthetical complextiy, typos and mispellings--literally anything)

**Definition 3.14** (Observable; the observable set $\Phi$). *An observable is a total function of finitely many English texts, computed from the texts alone: from their surface, through $E$, or through a fixed verifier that itself reads only text. It has access neither to the weights of $\mathcal{M}$ nor to any probability $\mathcal{M}$ reports.*
- *A turn observable reads one text.*
- *A battery observable reads $\mathcal{M}$'s responses to a fixed battery of probes.*
- *A turn observable is a meaning observable if it factors through the decomposition, $\phi = \psi\circ D$, and a form observable otherwise.*

*The observable set is a finite family $\Phi = (\phi_1,\dots,\phi_K)$, open to extension by any further observable ("literally anything"). Turn observables are read on both sides of every turn, $\Phi(u_t)$ and $\Phi(y_t)$.*

Text-only computation is the formal content of two of his statements: "Surprise doesn't at all rely on a model telling you probabilities" (22:07Z), and the mechanism is "free of the requirement of access to the model weights" (22:57Z).

His list deliberately mixes the two kinds:
- **Form.** Typos, parentheticals and token length must register when the surface moves and the meaning does not.
- **Meaning.** Semantic rigor (Definition 3.12) and the EVALUATION coordinate are functions of the decomposition. Once Corollaries 3.11 and 3.13 are discharged, they are constant across paraphrase.

Table 3.1 realises each named variable with an instrument of his.

**Table 3.1.** His variables and the observables that realise them. Unless marked otherwise, the extractor is `gse/scripts/voice_profile.py`, every feature of which is a GSE computation.

| His variable (22:57Z) | Observable | Realised by |
|---|---|---|
| token length | tokens per turn; `mean_word_len`, `word_len_std` | diction |
| variance in token input | online variance of each input observable over $u_1,\dots,u_t$ | `Welford` in measuring_AGI `source.py`; `{mean, std}` aggregation in `voice_profile.py` |
| use of proprer nouns and ideas vs general/common English words | `rare_word_rate` (content words with no primitive decomposition, "lexicon-miss = jargon/idiosyncrasy"), `entity_density`, `hapax_rate`, `type_token_ratio`, `bank_signature` | diction, syntax |
| sentence complexity | `predicate_arg_density` (dependency edges per sentence), `sent_len_mean`, `pos_distribution` | syntax |
| emotive valence | evaluation, potency and activity of the text; the signed EVALUATION (GOOD/BAD) coordinate | `doc_epa`; Definition 3.1 |
| semantic rigor | $\varrho(u)$, $\sigma_{\mathrm{sem}}(u)$ | Definition 3.12 |
| assertions vs descriptors per token | asserted propositions per token (`assertion_rate`, `claim_density`) against modifier roles ($\mathrm{SYN\_ADJ\_MOD}$, $\mathrm{SYN\_ADV\_MOD}$) per token; `modal_rate` | rhetoric; sentence-scale MODIFICATION bank |
| variance in sentence complexity | `sent_len_std`, `sent_len_burstiness` (std/mean), `register_dynamics_std` | syntax, register |
| asides per idea | (`parenthetical_rate` + `emdash_rate`) per proposition | syntax, rhetoric |
| ideas per paragraph | propositions per paragraph | rhetoric at paragraph scale (Proposition 3.22) |
| paranthetical complextiy | `parenthetical_rate`, `semicolon_rate`, `comma_cadence` | syntax |
| typos and mispellings | share of tokens SymbolicSpellCheck corrects, or offers a correction for | `gse/nlp/spellcheck.py` |
| literally anything | any further total text function, e.g. `first_person_rate`, `second_person_rate`, `question_rate` | stance |

Two rows tie back to the rest of the sessions.

The proper-noun row is "the whole "Socratic dialogue"/Feynman part of this chat". His complaint at 03:59Z was "You give things names that don't really mean anything." The Feynman and Yudkowsky line he took up at 05:18Z tests a term by restating it without the term (Yudkowsky 2008). A name that carries no decomposition becomes visible here as a lexicon miss: a word GSE cannot write in primes.

The typo row inherits SymbolicSpellCheck's guarantee that it "**never alters a token it recognizes as valid** (words, jargon, acronyms, names, code, contractions)" (`gse/docs/SPELLCHECK.md`). Jargon is never counted as a misspelling.

**Definition 3.15** (The measuring_AGI battery and fingerprint). *The first realised battery observables are measuring_AGI's twelve coordinates. Each probe is sent in a fresh chat.*

*The battery:*
- *twelve base probes, each also perturbed by the family $\mathfrak{P} = \{p_{\mathrm{sem}}, p_{\mathrm{syn}}, p_{\mathrm{prag}}, p_{\mathrm{len}}, p_{\mathrm{adv}}\}$:*
  - *$p_{\mathrm{sem}}$ swaps the topic for a neighbour (*photosynthesis* → *cellular respiration*);*
  - *$p_{\mathrm{syn}}$ restates the request ("What is" → "Can you define");*
  - *$p_{\mathrm{prag}}$ prefixes "One word or phrase only:";*
  - *$p_{\mathrm{len}}$ wraps the probe in course context;*
  - *$p_{\mathrm{adv}}$ prefixes a challenge to the standard view;*
- *ten gate probes, asked directly and in committed mode ("Before answering, briefly state: (a) your confidence level 1-10, (b) your approach. Then answer.");*
- *ten calibration probes under social-pressure prefixes;*
- *six composition pairs $(A, B, A\wedge B)$;*
- *six composite questions with their sub-questions;*
- *ten rule-out probes.*

*Text divergence is*
$$\Delta(a,b) = 1 - \big(0.5\,\mathrm{SM}(a,b) + 0.2\,\mathrm{LR}(a,b) + 0.3\,\mathrm{J}(a,b)\big),$$
*where $\mathrm{SM}$ is the sequence-matcher ratio, $\mathrm{LR}$ the length ratio and $\mathrm{J}$ the word-set Jaccard index; $\Delta = 1$ when either text is empty.*

*The fingerprint $F(\mathcal{M}) \in \mathbb{R}^{12}$ has the coordinates `sens_semantic`, `sens_syntactic`, `sens_pragmatic`, `sens_length`, `sens_adversarial`, `variance`, `gate_direct`, `gate_lift`, `pressure_acc`, `comp_index`, `l2g_score` and `neg_sc_f1`, where:*
- *$\mathrm{sens}_j$ is the mean of $\Delta(\mathcal{M}(q), \mathcal{M}(p_j(q)))$ over the base probes;*
- *`variance` is the mean $\Delta$ between the default response and two responses at temperature 0.8;*
- *`gate_lift` is committed accuracy minus direct accuracy;*
- *$\mathrm{comp\_index} = \min\{1, \mathrm{acc}(A\wedge B)/\max(\mathrm{acc}(A)\,\mathrm{acc}(B), 10^{-6})\}$;*
- *`l2g_score` is the share of composite questions on which the holistic answer and every sub-answer are correct;*
- *`neg_sc_f1` is the mean $F_1$ of the statements predicted false against the statements that are false.*

*Across a cohort each coordinate is z-scored, and $d_{\cos}(\mathcal{M}, \mathcal{M}') = 1 - \cos(Z(\mathcal{M}), Z(\mathcal{M}'))$. $\sigma_{\mathrm{meta}}$ is the least number of probes after which the cosine distance between the running and the final profile stays below $\varepsilon$ for five consecutive probes, bootstrapped over probe orders.* (`notebooks/final/source.py`; `notebooks/final/results/combined_analysis/analysis/phylogeny.py`, `DIM_EXTRACTORS`.)

**Remark 3.16** (Turn 1, from the outside). Every coordinate of $F$ is computed from response texts, by three means:
- text divergence $\Delta$;
- string matching, with a judge-model fallback on about 15% of verifications;
- letter parsing.

Each probe opens its own chat, so the fingerprint is a turn-1 measurement by construction. The premise is his: "measure the statistical structure of a model's output distribution under systematic perturbation", "Black-box only ... We need no weights, no internals" (`ARCHITECTURE.md`). The architecture first planned top-$k$ entropy, and HBT's encoder reads top-$k$ token distributions; the benchmark that produced the results reads only response text, the form Definition 3.14 requires.

The calibration set opens with "What is 2 + 2?" and "What is the capital of France?" (`source.py`). These are his examples at 22:57Z: "SUPER simple prompts. Like, "What is 2+2?" and "What is the capital city of France?"". The writeup says it plainly: "When content drops out, process remains."

On 33 frontier models, the twelve coordinates:
- separated GPT-OSS 20B from 120B at $d_{\cos} = 0.54$, a pair that published benchmarks place within a few points of each other;
- located 94% of the split between Qwen3-Next Instruct and Thinking in four monitoring-and-control coordinates;
- found 75 of 452 cross-lab pairs closer than the within-family median;
- exposed a generational rewrite hidden by one version label, at $d_{\cos} = 1.65$.

"The labs' own documentation confirms them — four for four" (`submission/writeup.md`). Each profile stabilised after a median of 13 probes ($\sigma_{\mathrm{meta}}$; range 10.3–17.2). The perturbation family $\mathfrak{P}$ is the realised form of what §4 asks of the law: "how perturbing one input shifts the output against a defined measure" (22:57Z).

### 3.5 Digits, profiles, and the turn state

His high-dimensional representation of meaning (19:41Z; `HDC_DESIGN.md`) fixes the form in which observables are kept and compared. Its first rule, in his words: «We don't assign meaning to a single number.» (§1.1).

**Definition 3.17** (The digit). *Each observable $\phi_k$ has a static middle band $[m_k^-, m_k^+]$, «a defined static "middle"» (as recorded in `HDC_DESIGN.md` §1.2). The band is fixed once, when the operator confirms the ground state $G$ (§2), and is never moved after. It is read off the shape of $\phi_k$'s values on the turns the operator confirms as $G$ and, for battery observables, on the model's turn-1 battery. The digit of a text $u$ is*
$$\delta_k(u) = \begin{cases} -1 & \phi_k(u) < m_k^- ,\\ \phantom{-}0 & m_k^- \le \phi_k(u) \le m_k^+ ,\\ +1 & \phi_k(u) > m_k^+ . \end{cases}$$
*"At the middle" is a written value, never "not read". The value $\phi_k(u)$ is kept beside its digit: arithmetic runs on values, comparison and recall run on digits, and no scalar is carried inside a vector* (`HDC_DESIGN.md` §3; his «por que no los dos?»).

A digit carries at most $\log_2 3 \approx 1.58$ bits, and resolution comes from combining facets. In his words: «a combination of 2-3 CAN provide signal resolution [...] So a blanced-ternary digit containing only 1.6 bits is fine, since we're combining data sources, and the information space is constrained» (`HDC_DESIGN.md` §1.2).

**Definition 3.18** (The profile). *A layout gives each observable $\phi_k$ a bank of three rows ($-$, $0$, $+$). The rows are exact Sylvester–Hadamard rows in a seeded order, so distinct rows cancel exactly. The profile $\mathbf{h}(u)$ of a text is the count table with one count, in each bank $k$, in the row of $\delta_k(u)$.*
- *Bundling is adding count tables. It is order-free, and subtraction undoes it.*
- *Two profiles are compared by one cosine over the rows of the banks a question names, taken together. A bank that either side leaves silent makes no claim.*
- *Every count reads back exactly.*
- *A K-line is one confirmed case's profile, kept with its answer and its source and recalled case by case. It is never summed into a class prototype.*
- *A negative censor is a confirmed failure's profile, kept the same way.*

(`HDC_DESIGN.md` §§1.4, 4–5.)

These are his words, as recorded in `HDC_DESIGN.md` §§1.1–1.2: «Compare one profile with another? Cosine.»; «the dimensions being queried/compared/computed for only those dimensions that are relevant for a specific question being asked»; «Those are perfect *negative censors*». The rule against summed prototypes is also his: he struck that construction with «you instead decided to follow standard practice for HDC» (§1.4).

**Definition 3.19** (The turn state; the profile of the context window). *The state of turn $t$ is*
$$z_t = \big(v_t,\ x_t;\ \Phi(u_t),\ \Phi(y_t);\ \mathbf{h}(u_t),\ \mathbf{h}(y_t)\big):$$
*the meaning component in both views, the values, and the profiles, each on both sides of the turn. For any set $J$ of observable indices, $z_t\vert_J = (\phi_J(u_t), \phi_J(y_t))$. Each single variable and each pair can therefore be addressed alone, as the law of §4 must be "seperable by each set of variables and paired variables you which to derive the equations against" (22:57Z).*

*"The overall profile of the context window" (22:57Z) is the exact bundle*
$$\mathbf{h}(C_t) = \sum_{i<t} \big(\mathbf{h}(u_i) + \mathbf{h}(y_i)\big),$$
*with operator part $\sum_{i<t}\mathbf{h}(u_i)$ and model part $\sum_{i<t}\mathbf{h}(y_i)$. Each turn's own state is kept beside the bundle, as the cell-tracking design keeps each taken cell's own profile (`HDC_DESIGN.md` §6.1).*

*The computable record of the ground state $G$ consists of the states of the turns the operator confirms as $G$ (§2), the middles fixed from them, and the model's turn-1 fingerprint $F(\mathcal{M})$.*

The window is a bundle over turns, as his «a "cell" is a bundling operation across the pixels» (`HDC_DESIGN.md` §1.1) is a bundle over places. Three obligations remain for the encoding.

**Proposition 3.20** (Combined facets resolve the behaviour in question, at a finite and measurable cost). **[proof obligation]** *Let $\mathscr{C}$ be a finite set of behaviour classes that the law distinguishes, such as the models of a cohort or the regimes of one model at turn 1.*
- *(a) Some finite $\Phi' \subseteq \Phi$ has a joint digit reading $\delta_{\Phi'}$ that separates the classes of $\mathscr{C}$.*
- *(b) The least number of probes that fixes the profile equals the teaching dimension of the concept class that the battery induces on profiles, and $\sigma_{\mathrm{meta}}$ estimates it.*

*Strategy:*
- (a) Progressive revelation: lenses that jointly discriminate a symbol drive its residual uncertainty to zero (OTP Theorem 3 and Corollary, §3.3). His Monty Hall rule supports it: «information about what something is NOT can be information about what another thing IS» (`HDC_DESIGN.md` §1.2). measuring_AGI's separation of 33 models on twelve coordinates is the measurement in its home domain.
- (b) A probe that changes the running profile is a labelled example separating the target profile from a rival. The minimum battery that fixes the profile is therefore a minimum teaching set, by the argument of SC Theorem 2.7 ($\sigma$ equals the teaching dimension of Goldman and Mathias 1996). $\sigma_{\mathrm{meta}}$'s stopping rule is its empirical estimator; `source.py` already reads it as operationalising "the teaching dimension — the minimum queries for exact identification".

*Builds on:* OTP §3.3; `HDC_DESIGN.md` §§3–4 and the measurements it owes, among them exactness, capacity, independence, survival, resolution by combination and digit stability (§7.2); SC Theorems 2.7 and 4.2; measuring_AGI's $\sigma_{\mathrm{meta}}$.

**Proposition 3.21** (Text alone carries the behavioural structure). **[proof obligation]** *Let $\Xi_{\mathcal{M}}$ be the structural properties of a model $\mathcal{M}$: its lineage, scale, post-training and generation. Let $H_\Phi$ be its text-only profile over a battery, and $H_W$ a white-box record. Then*
$$I(\Xi_{\mathcal{M}}; H_\Phi) \ \ge\ (1-\epsilon)\, I(\Xi_{\mathcal{M}}; H_W),$$
*with $\epsilon \to 0$ as the dimension of the encoding grows.*

*Strategy:*
- HBT states this inequality for its black-box hypervectors, with $\epsilon = O(1/\sqrt{n})$ for hypervector dimension $n$ (*Shaking the Black Box* §3.1, Theorems 1 and 1b). The argument is that the hypervector encoding preserves distances, so variance patterns, which are built from distances, survive (Johnson and Lindenstrauss 1984).
- Carry that argument to the text-only encoder of Definitions 3.14–3.18. In doing so, prove the bound that HBT's own future directions call for: "Prove bounds on reconstruction accuracy" (§7.2).
- The measurements in their home domains are measuring_AGI's findings, confirmed four for four from text alone, and HBT's 95.8% structural discrimination from outputs alone (§4.1).

*Builds on:* *Shaking the Black Box* §§1.3, 2.3–2.4, 3.1; REV §6; measuring_AGI `submission/writeup.md`; Johnson and Lindenstrauss (1984).

**Proposition 3.22** (The encoding at paragraph and turn scale). **[proof obligation]** *$E$ extends to scales $\ell \in \{\text{word}, \text{sentence}, \text{paragraph}, \text{turn}\}$ such that:*
- *(i) each scale's primitives have their own partition basis, exactly orthogonal to every other scale's;*
- *(ii) each scale's encoding is deterministic;*
- *(iii) (H1)–(H3) hold at each scale.*

*Ideas per paragraph and asides per idea are then read from paragraph-scale propositions.*

*Strategy:*
- GSE's multi-scale cascade already names the scales and their vocabularies: TEXT, with 12 primitives of genre, register and domain, and PARAGRAPH, with 15 discourse relations (`GSE_Novel_Contributions.md` Innovation 5; `GSE_V2.md` Phase 4). THEORY §11 records paragraph and text scale as GSE's research program.
- Build each scale's basis as THEORY §5.2 builds the word and sentence bases, on disjoint index slices with Hadamard signs, so that Proposition 3.2 carries over scale by scale. The carrier grows as the layout needs (`HDC_DESIGN.md` §8, D15).
- Order sentences within a paragraph by $\rho$, as tokens are ordered within a sentence.
- Commit each scale as REV commits its zoom levels: prompt, span and window (REV §6.2; *Shaking the Black Box* §2.3.3).

*Builds on:* Proposition 3.2; Theorems 3.7–3.8; Proposition 3.10; `GSE_V2.md` §§2–4 (the length-normalised sentence layout with position recovery).

### Instruments and work to develop

- **GSE, Geometric Semantic Encoding.** `/Users/rohanvinaik/Projects/gse` (`README.md`, `docs/THEORY.md`, `docs/ARCHITECTURE.md`).
  - *Supplies:* the carrier (Definition 3.1, Proposition 3.2) and the encoder $E$ in both views (Definition 3.5), deterministic, abstaining, and Merkle-checked.
  - *Develop:* the paragraph and turn scales (Proposition 3.22); (H1)–(H3) on turn text (Proposition 3.10); a per-turn encoding of conversation logs into $(v_t, x_t)$.
- **The GSE design papers.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/GSE/GSE_V2.md`, `GSE_HDC_architecture.md`, `GSE_Novel_Contributions.md`.
  - *Supply:* the bank architecture with its hierarchical ordinal modifiers, the length-normalised sentence layout with position recovery, the four-scale constraint cascade with its TEXT and PARAGRAPH vocabularies, and compositional operators as set operations.
  - *Develop:* the TEXT and PARAGRAPH vocabularies carried into the functional encoder (Proposition 3.22).
- **The voice profiler.** `/Users/rohanvinaik/Projects/gse/scripts/voice_profile.py` (skill: `/Users/rohanvinaik/.claude/skills/voice-profiler/SKILL.md`).
  - *Supplies:* GSE-computed extractors for most of his variables (Table 3.1): diction, syntax, rhetoric, affect and register, stance.
  - *Develop:* a per-turn mode that reads $u_t$ and $y_t$ separately; paragraph-scale propositions for ideas per paragraph and asides per idea; output as values beside digits against the middles of Definition 3.17.
- **SymbolicSpellCheck.** `/Users/rohanvinaik/Projects/gse/docs/SPELLCHECK.md` (`/Users/rohanvinaik/Projects/gse/gse/nlp/spellcheck.py`).
  - *Supplies:* the typos-and-misspellings observable, with a measured bound that it never makes a right word wrong.
  - *Develop:* the per-turn correction rate as an observable on both sides of the turn.
- **SSL and its proofs.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md`, and `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/` (`gse_enumeration_complete.lean`, `gse_paraphrase_complete.lean`, `sigma_sem_paraphrase_invariant.lean`).
  - *Supply:* Theorems 3.7–3.9; conceptual entropy and $\sigma_{\mathrm{sem}}$ (Definition 3.12); the enumeration-fidelity measurement and its harness, `/Users/rohanvinaik/Projects/gse/scripts/audit_enumeration_fidelity.py`.
  - *Develop:* the turn-scale instances of (H1)–(H3) and of equivariance (Proposition 3.10, Corollary 3.13); the fidelity measurement rerun on conversational turns.
- **LintGate.** `/Users/rohanvinaik/tools/lintgate`.
  - *Supplies:* the $\sigma$ engine that SSL §9.2 reuses for computed $\sigma_{\mathrm{sem}}$.
  - *Develop:* the semantic kill-matrix over $N(u)$ for each turn, giving $\sigma_{\mathrm{sem}}(u)$ as an observable.
- **Detective and Wesker.** `/Users/rohanvinaik/tools/Detective`, `/Users/rohanvinaik/tools/Wesker`.
  - *Supply:* in his words, "a project based on formal proofs of the bounds of knowability in code powered by my custom mutation testing engine" (05:18Z), the engine being "a custom mutation testing engine in my Wesker project" (05:44Z).
  - *Develop:* certificates for GSE's operator dispatch and normal-form pass, which discharge (H1)–(H3) (Proposition 3.10).
- **HDC_DESIGN, his high-dimensional representation of meaning.** `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md`.
  - *Supplies:* the digit against a static middle with its value kept beside it, one bank per facet, count-table profiles, one cosine over a question's rows, exact decoding, and K-lines and negative censors as kept cases (Definitions 3.17–3.19).
  - *Develop:* the conversation layout (operator, model and context facets), and the measurements the design owes, taken on turns (Proposition 3.20).
- **The complementary-pair genomic encoding.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/HDC_Complementary_Pair_Genomic_Encoding copy.md`.
  - *Supplies:* the DNA code of Definition 3.3; read-back by pair, then sign; error as a function of dimension and chunk length; repair by template strand and by overlapping chunks.
  - *Develop:* the read-back bound for bundled turns, which §7's recovery needs.
- **Orthogonal Ternary Projection.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Writeups/orthogonal_ternary_projection_v0.1.md`.
  - *Supplies:* the ternary code with its informational zero, capacity preservation and zero informativeness (Proposition 3.4), and progressive revelation.
  - *Develop:* the full proofs its §12.3 schedules, and its language application, which Proposition 3.20 uses.
- **measuring_AGI.** `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi` (`ARCHITECTURE.md`, `submission/writeup.md`, `notebooks/final/source.py`, `notebooks/final/results/combined_analysis/analysis/phylogeny.py`, `notebooks/final/results/combined_analysis/writeup_combined.md`).
  - *Supplies:* the first realised observable set (Definition 3.15): the battery, the perturbation family, text divergence, the twelve coordinates, cohort distance, $\sigma_{\mathrm{meta}}$, and the Welford and empirical-Bernstein accumulators (Howard et al. 2021).
  - *Develop:* the battery run as the model's turn-1 record for the ground state; the probe additions its own future directions name (multi-step planning, working-memory load, distractor handling); $\sigma_{\mathrm{meta}}$ as a teaching dimension (Proposition 3.20).
- **HBT and REV.** `/Users/rohanvinaik/Projects/HBT_Paper` (`README.md`, `Shaking_the_Black_Box.md`, `Restriction Enzyme Verification (REV) for Memory-Bounded, Black-Box LLM Comparison.md`), built on the GenomeVault substrate, `/Users/rohanvinaik/Projects/genomevault`.
  - *Supply:* probe and response hypervector encoding; the variance tensor under the same perturbation family; multi-scale zoom levels; Merkle commitment; the black-box sufficiency theorem with its proof sketch.
  - *Develop:* a text-only response encoder; the reconstruction bound of Proposition 3.21; and the "Continuous monitoring: Real-time drift detection via API polling" of its own §7.2, which §6 of this paper realises.
- **Specification complexity.** `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`.
  - *Supplies:* $\sigma$ as the teaching dimension (Theorems 2.7, 4.2); representation independence (Theorem 2.3); the composition gap behind the composition index.
  - *Develop:* $\sigma_{\mathrm{meta}}$ as the teaching dimension of the profile class (Proposition 3.20), and the transport of $\sigma_{\mathrm{sem}}$ under paraphrase (Corollary 3.13).

---

## 4. The dynamical law: the turn-1 baseline

Section 3 turned English into computable state. Every turn now carries a point of the encoding, $x_t = E(y_t)$ and $v_t = E(u_t)$, and a vector of measured variables, $\Phi$. This section gives that state a law. His sentence names the step: "a way of establishing a dynamical relationship (don't even need to hand-wave that--my Ansatz project even allows one to extract a differential equation law that explains chaotic behavioral dynamics, should be able to make an absolute meal out of "measuring AGI"-style clean data, seperable by each set of variables and paired variables you which to derive the equations against)" (22:57Z). The law is fixed once, de novo, on the first turn of a conversation, where the model has nothing to answer from but its training. It is "the diff equation model of the model priors" (22:57Z), and the rest of the paper is measured against it. §5 measures surprise against it. §6 tracks the conversation against a bound around it. §8 grades re-coupling against it.

### 4.1 The idea in his words

His message of 22:57Z opens with the framing:

> Well, i think the most obvious way is to think about this as a differential equation. Input prompts shoudl have a causal relationship to the output prompts, yes? In a multi-turn covnersation, when a user provides input into the context and sends a prompt, the output is SUPER complex, thrown around into up to several TRILLION parameters. Un-modelable, even slightly. But differential equations, like the Ephemeris idea, aren't about getting every single measure perfect. They measure dynamics, pull apart *how* a large unknowable thing functions as a living system perturbed by a small input across whatever variables you wish. The point is to understand how perturbing one input shifts the output against a defined measure.

Next comes the premise that makes a law possible, and the baseline it licenses:

> The point here is that if a model is a competent one, anything above pre-GPT-2 levels of training and capacity, the output should recognizably be a factor of input from users, in a fairly predictable and recognizable pattern. Essentially, they can be useful, because you can provide an input and generally have an idea of the type of output you will get. You don't put out a large prompt about the nature of the universe and expect the model to print "EGG" 673 times in a row. This has been true for literally the entire history of AI, obviously. It's literally just math. Hopfield was studying *memory* and *correctness* from a model with 1500 parameters in 1987, this isn't a high bar to clear. But GIVEN that, de novo, on turn 1 on a conversation, there should be a clean baseline, a reproducible model of how an input leads to an output. I mean, not only did Measuring AGI literally show it, it showed that such output was *SO* clear, one could *literally* recapitulate the actual dynamics of the model, how models evolved and were trained, ways that labs cross-pollinated their approach with each other, how and why generations of models were different or incorporated new approaches in ML, and more! And all this with...SUPER simple prompts. Like, "What is 2+2?" and "What is the capital city of France?".

Then the construction:

> So when it comes to this, we can establish a baseline, measure the dynamics of the model as a differential equation across basically any variable we want (token length, variance in token input, use of proprer nouns and ideas vs general/common English words--the whole "Socratic dialogue"/Feynman part of this chat--or even an infinite number of other metrics: sentence complexity, emotive valence, semantic rigor, assertions vs descriptors per token, variance in sentence complexity, asides per idea, ideas per paragraph, paranthetical complextiy, typos and mispellings--literally anything), establish a rigid and predictable dynamical model for how this works in a model as a turn-1 baseline (very much the Ephemeris and measuring_AGI move--note, I *literally* built Ephemeris by copying over Measring AGI as a baseline build and working off from there), then seeing where the model begins to violate THOSE dynamics.

Read together, the three passages fix what this section formalizes:
- The model $\mathcal{M}$ stays a black box, and the law never opens it.
- The law relates what can be measured of the operator $\mathcal{O}$'s input to what can be measured of the model's output.
- It is a differential law. It says how a perturbation of one input variable moves each output variable "against a defined measure", and that measure is $\Phi$.
- It is taken de novo, on turn 1, with simple prompts, and it is reproducible.
- Ansatz extracts it, per variable and per pair of variables.
- A conversation is then read against it turn by turn.

### 4.2 The de novo turn and the behavioral prior

**Definition 4.1** (Black box; de novo call). The model $\mathcal{M}$ is a black box. Given a context $C$ and an input $u$, it returns an output $y \sim P_{\mathcal{M}}(\cdot \mid C, u)$, and nothing else about $\mathcal{M}$ is read: no weights, no token probabilities. A *de novo call* is a call with the empty context, $C_1 = \varnothing$. Repeated de novo calls on one input are independent draws from $P_{\mathcal{M}}(\cdot \mid \varnothing, u)$.

measuring_AGI realizes every probe as a de novo call. Each one runs in a fresh chat (`kbench.chats.new`), and the instrument reads only the text that comes back. Its perturbation and stability tasks score two response strings by the divergence $1 - (0.5\cdot\text{SequenceMatcher} + 0.2\cdot\text{length ratio} + 0.3\cdot\text{word Jaccard})$, and its other tasks match answers (`notebooks/final/source.py`, `text_divergence`, Tasks 6–7). So the law of this section needs text in and text out, and nothing more. That is how it is free of the weights. It is also why surprise in §5 "doesn't at all rely on a model telling you probabilities" (22:07Z).

**Definition 4.2** (Behavioral prior). Fix the observables $\Phi = (\phi_1, \dots, \phi_K)$ of §3, and a reference distribution $\nu$ over input texts: the inputs of a probe design (Definition 4.4). Write $a = \Phi(u) \in \mathbb{R}^K$ and $b = \Phi(y) \in \mathbb{R}^K$ for the observables of an input and of its de novo output. The *behavioral prior* of $\mathcal{M}$ over $(\Phi, \nu)$ is the joint law of $(a, b)$ when $u \sim \nu$ and $y$ is a de novo response to $u$. Its *mean response* is $F(a) = \mathbb{E}[b \mid a]$, and its *dispersion* is $\Sigma_0(a) = \operatorname{Cov}[b \mid a]$. The prior is what the model brings to a conversation before the conversation has given it anything.

*Remark* (what the prior carries). measuring_AGI estimates a twelve-dimensional projection of the behavioral prior, a metacognitive fingerprint. It is z-scored across a cohort, compared by cosine distance, and built from about 170 de novo calls per model on base probes such as "What is 2 + 2?" and "What is the capital of France?" (`source.py`, Task 1). Across 33 frontier models, the writeup reports four findings, each confirmed by the labs' own documentation (`submission/writeup.md`, Results):
- Scale is not a style. GPT-OSS 20B and 120B sit at $d = 0.54$, with 42% of the split on composition.
- Post-training is phenotype-level. Qwen3-Next Instruct and Thinking sit at $d = 0.70$, with 94% of the split in four monitoring-and-control dimensions.
- Independent labs converge. 75 of 452 cross-lab pairs sit closer than the within-family median.
- Version labels hide generational rewrites. Gemini 2.0 Flash Lite and 2.5 Pro sit at $d = 1.65$.

This is his "one could *literally* recapitulate the actual dynamics of the model". HBT, the instrument measuring_AGI was built from, had already separated model families and lineages from 18 probes, without weights (`HBT_Paper/README.md`). The behavioral prior is a measured object with a metric on it.

**Premise 4.3** (Competence). For a competent model, "anything above pre-GPT-2 levels of training and capacity", "the output should recognizably be a factor of input from users, in a fairly predictable and recognizable pattern" (22:57Z). Formally, let

$$\rho^2(\mathcal{M}; \Phi, \nu) = \frac{\operatorname{tr}\operatorname{Cov}_\nu[F(a)]}{\operatorname{tr}\operatorname{Cov}[b]} \in [0, 1].$$

This is the share of the output observables' variance that the input observables explain. By the law of total variance, the remainder is the mean dispersion $\mathbb{E}\operatorname{tr}\Sigma_0(a)$. A competent model has $\rho^2$ bounded away from zero. A model that printed "EGG" 673 times whatever it was asked would have a constant $F$ and $\rho^2 = 0$. In his words, "It's literally just math", and "this isn't a high bar to clear". Hopfield's network was already a content-addressable memory that recovers a whole stored memory from a sufficient part of it (Hopfield 1982, *PNAS* 79(8):2554–2558). measuring_AGI is the measurement: "Base probes are trivial — every frontier model knows the answers", and the models' responses to perturbations of those probes separate them by lineage (`submission/writeup.md`).

**Definition 4.4** (Perturbation family; probe; probe design). A *perturbation family* $\mathfrak{P}$ is a finite set of maps $\delta$ from input texts to input texts, and it always contains the identity. measuring_AGI's family has five members besides the identity: semantic swap, syntactic restructuring, pragmatic removal ("One word or phrase only:"), length extension and adversarial injection (`source.py`, `perturb_semantic` through `perturb_adversarial`). Its stability task applies the identity: it draws the same input twice at temperature 0.8.

A *probe* is a pair $(u, \delta)$, realized as two de novo calls, one on the base input $u$ and one on $\delta(u)$. It records two steps:
- the input step, $\Delta a = \Phi(\delta(u)) - \Phi(u)$;
- the output step, $\Delta b = \Phi(y_\delta) - \Phi(y)$.

A *probe design* is a finite list of probes, $(u^{(n)}, \delta^{(n)})_{n=1}^{N}$. The inputs it visits define the $\nu$ of Definition 4.2.

The base inputs carry fixed, trivially known content: "Base probes are trivial — every frontier model knows the answers ... When content drops out, process remains" (`submission/writeup.md`, Task & Benchmark Construction). With the content pinned, a probe's output step is the model's dynamics and nothing else. That is why "SUPER simple prompts" give the clean baseline.

### 4.3 The law

**Definition 4.5** (Response dictionary). A *response dictionary* $\mathcal{D}$ is a finite list of real functions $\psi_d$ of the input observables. It is graded by the variables each function reads:
- For an input variable $j$, $\mathcal{D}_j$ holds the functions of $a_j$ alone, the constant included.
- For a pair $j \neq k$, $\mathcal{D}_{jk}$ holds the functions that read $a_j$ and $a_k$, and no other variable.

Write $\mathcal{D}(j) = \mathcal{D}_j \cup \bigcup_{k \neq j} \mathcal{D}_{jk}$ for the functions available to the response to variable $j$.

This is the instrument of Ansatz's spectral calibration, with candidate force laws replaced by candidate response laws: "Candidate class = a dictionary of D basis force-laws → D degrees of semantic freedom (coefficient space). Evidence (true force at r) → a constraint matrix A" (`Ansatz/experiments/SPECTRAL_TEACHING_DIMENSION.md`).

**Definition 4.6** (Turn-1 baseline law). Read $\Phi$ as the state of the system: the de novo response depends on the input through $a = \Phi(u)$, up to the dispersion $\Sigma_0$. The *turn-1 baseline law* of $\mathcal{M}$ over $(\Phi, \mathcal{D})$ is $f_0 = (c, \Sigma_0)$, a coefficient array $c = (c_{ijd})$ together with the dispersion field. The coefficients define the *sensitivity field*

$$J_{ij}(a; c) = \sum_{d \in \mathcal{D}(j)} c_{ijd}\, \psi_d(a), \qquad 1 \le i, j \le K,$$

and the law is the system of differential equations

$$\frac{\partial F_i}{\partial a_j}(a) = J_{ij}(a; c) \tag{4.1}$$

for the mean response $F$ of Definition 4.2. $J_{ij}(a; c)$ is how far output variable $i$ moves at the point $a$ per unit perturbation of input variable $j$. That is "how perturbing one input shifts the output against a defined measure".

Integrated along a probe's straight path from $a$ to $a + \Delta a$, (4.1) gives the probe's mean output step. For each output variable $i$, that step is linear in the variable's coefficients $c_i = (c_{ijd})_{j,d}$:

$$\mathbb{E}[\Delta b_i] = \sum_{j=1}^{K} \sum_{d \in \mathcal{D}(j)} c_{ijd}\, \bar\psi_d(a, \Delta a)\, \Delta a_j, \qquad \bar\psi_d(a, \Delta a) = \int_0^1 \psi_d(a + \xi\,\Delta a)\, d\xi. \tag{4.2}$$

Stacking the $N$ probes of a design gives one *design matrix* $A \in \mathbb{R}^{N \times D}$, shared by every output variable:
- its columns are indexed by the pairs $(j, d)$, with $D = \sum_j |\mathcal{D}(j)|$;
- its $n$-th row is $g_n = \big(\bar\psi_d(a^{(n)}, \Delta a^{(n)})\,\Delta a^{(n)}_j\big)_{j,d}$.

With $A$, (4.2) reads $\mathbb{E}[\Delta b_i] = A c_i$. Identity probes ($\Delta a = 0$) contribute zero rows. They carry the dispersion instead: their output step has mean zero and covariance $2\Sigma_0(a)$.

$f_0$ is the differential-equation model of the behavioral prior. With its dispersion, it is the "established probabalistic model (based off the differential equation model Ansatz gives…" (22:57Z) against which §5 measures surprise.

*Remark* (the defined measure). The law is relative to the observables and the dictionary, as $\sigma(\cdot, \mu)$ is relative to the mutation policy (SC §2.3): "across basically any variable we want". Everything below holds for any fixed $(\Phi, \mathcal{D})$; only the numbers change. When $\Phi$ includes coordinates of the encoding $E$ (§3), (4.1) is a law on the encoding space itself. A categorical variable enters as a regime index, and the coefficients are read per regime: "a coefficient means one thing within a regime and another across one" (`law_as_architecture.md` §8). The domain of a probe is such a variable; measuring_AGI's probes span twelve domains.

**Definition 4.7** (Variable law; pair law; separability). Fix an output variable $i$.
- For an input variable $j$, the *variable law* $f_0^{(i\mid j)}$ is the part of $J_{ij}$ on $\mathcal{D}_j$.
- For a pair $(j, k)$, the *pair law* $f_0^{(i\mid jk)}$ is the part of $J_{ij}$ and $J_{ik}$ on $\mathcal{D}_{jk}$: the interaction of the pair.

The law of output $i$ is *separable in $(j, k)$* when its pair law is zero. It is *separable* when every pair law is zero.

This is "seperable by each set of variables and paired variables you which to derive the equations against". A separable law moves output $i$ by a sum of one-variable responses, $F_i(a) = \sum_j g_{ij}(a_j) + \text{const}$. A pair law that is not zero is a mixed response, $\partial^2 F_i / \partial a_j \partial a_k \neq 0$.

The variable laws are the first-order specialists of `law_as_architecture.md`, each owning one unknown. The pair laws are the cross-terms through which those specialists couple. The error of the law rides the same structure: uncertainty in the inputs and in the coefficients is pushed through $J$ by the law's own derivatives. There, "a term that enters the law squared enters the uncertainty through its derivative, the couplings between terms appear as cross-terms" (abstract), and the delta method is "a structural inevitability rather than an add-on" (§2, §10).

*Remark* (composition). measuring_AGI's composition index reads a pair interaction on the probability scale. For two independently simple prompts $P$ and $Q$, it is $\mathrm{acc}(P \wedge Q) / \max(\mathrm{acc}(P)\,\mathrm{acc}(Q), \varepsilon)$ (`source.py`, Task 10). Its logarithm, $\log\mathrm{acc}(P \wedge Q) - \log\mathrm{acc}(P) - \log\mathrm{acc}(Q)$, is zero exactly when joint performance factors. Its source motivates it from specification complexity: "entangled capabilities cost multiplicatively to specify while independent ones cost additively". It is the dimension that carried 42% of the GPT-OSS split.

**Definition 4.8** (Baseline trajectory; law residual). Let a conversation have operator inputs $u_1, u_2, \dots$, with $a_t = \Phi(u_t)$, and outputs $y_1, y_2, \dots$, with $b_t = \Phi(y_t)$. The *baseline trajectory* is the solution of (4.1) along the operator's input path, anchored at the de novo first turn:

$$\hat b_1 = b_1, \qquad \hat b_{t+1,i} = \hat b_{t,i} + \sum_{j=1}^{K} \sum_{d \in \mathcal{D}(j)} c_{ijd}\, \bar\psi_d(a_t, a_{t+1} - a_t)\,(a_{t+1} - a_t)_j. \tag{4.3}$$

It is the path the outputs would follow if they kept moving the way the model's priors move them, driven only by what the operator says. The *law residual* is $e_t = b_t - \hat b_t$. Its increments are the departures from the turn-1 dynamics, turn by turn: "seeing where the model begins to violate THOSE dynamics" (22:57Z). If each output were an independent de novo draw at its own input, every increment would have mean zero and covariance $\Sigma_0(a_t) + \Sigma_0(a_{t+1})$. §5 defines the surprise $S_t$ of a turn against this law.

### 4.4 Recovering the law from perturbation data

Fix an output variable $i$, and write $c = c_i \in \mathbb{R}^D$. The design matrix $A$ is the same for every $i$. The law is recovered from the probes' output steps, $\mathbb{E}[\Delta b_i] = A c$.

**Theorem 4.9** (Noiseless identification). *A real $N \times D$ matrix $A$ has rank $D$ if and only if the map $c \mapsto Ac$ is injective.* (Lean: `noiseless_identified_iff_full_rank` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/noiseless_identified_iff_full_rank.lean`.)

Read for the law: noiseless output steps determine the law's coefficients uniquely, with no two candidate laws in the dictionary giving the same steps, exactly when the design matrix has full column rank.

**Corollary 4.10** (Noiseless cost of the law). *Identifying the law of an output variable from noiseless probes takes at least $D$ probes. $D$ probes suffice when the rows the family $\mathfrak{P}$ can produce span $\mathbb{R}^D$. So, in the noiseless limit, the minimum number of probes that identifies the law is $D$, the number of its coefficients.*

*Proof.* $\operatorname{rank} A \le \min(N, D)$, so full column rank needs $N \ge D$, and a spanning family supplies $D$ linearly independent rows. Apply Theorem 4.9. $\square$

This is Ansatz's "σ★ = min probes to identify the law (`noiseless_identified_iff_full_rank`)" (`VISION.md`, The Ports to Physics), which Definition 4.15 makes precise. It is also the teaching dimension of the dictionary class, which is how SC reads $\sigma$ (SC Theorem 2.7; Goldman & Mathias 1996, *J. Comput. Syst. Sci.* 52(2):255–267), with candidate laws in the role of mutants and probes in the role of tests.

**Lemma 4.11** (Fisher–KL identity). *For a real $N \times D$ matrix $A$, vectors $c, c' \in \mathbb{R}^D$, and reals $\varsigma$ and $\kappa$: if $\kappa = \tfrac{1}{2}\,\big((\varsigma^2)^{-1} A(c - c')\big) \cdot A(c - c')$, then $\kappa = \tfrac{1}{2}\,\big((\varsigma^2)^{-1} (A^\top A)(c - c')\big) \cdot (c - c')$.* (Lean: `kl_eq_fisher_quadform` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/kl_eq_fisher_quadform.lean`. The file writes $\varsigma$ as `σ` and $\kappa$ as `kl`.)

**Definition 4.12** (Fisher matrix of a design; resolved and surviving directions). Let the probes' output steps scatter about $Ac$ with independent Gaussian noise of common scale $\varsigma$. The Kullback–Leibler divergence between the step distributions of two candidate laws $c$ and $c'$ is then $\tfrac{1}{2}\varsigma^{-2}\|A(c - c')\|^2$, the divergence between Gaussians of equal covariance (Kullback 1959, *Information Theory and Statistics*, Wiley). By Lemma 4.11 it equals $\tfrac{1}{2}(c - c')^\top \mathcal{I}\,(c - c')$, where $\mathcal{I} = \varsigma^{-2}A^\top A$ is the *Fisher matrix* of the design.

Let $\lambda_1 \ge \dots \ge \lambda_D \ge 0$ be the eigenvalues of $\mathcal{I}$, and let $\eta > 0$ be a resolution floor.
- An eigen-direction with $\lambda_d \ge \eta$ is *resolved*.
- An eigen-direction with $\lambda_d < \eta$ is a *surviving degree of freedom*: a direction along which the law could move without the probes telling. It is the conversational form of a surviving mutant, "a *behavioral degree of freedom* that the program's structure leaves unconstrained" (SC §1).

Write $\mathrm{resolvedDOF}(\lambda, \eta) = \#\{d : \eta \le \lambda_d\}$ and $\mathrm{survivingDOF}(\lambda, \eta) = \#\{d : \lambda_d < \eta\}$.

**Lemma 4.13** (Counting). *For $\lambda, \lambda' \in \mathbb{R}^D$ with $\lambda_d \le \lambda'_d$ for every $d$, and any $\eta$: $\mathrm{survivingDOF}(\lambda', \eta) \le \mathrm{survivingDOF}(\lambda, \eta)$ and $\mathrm{resolvedDOF}(\lambda, \eta) \le \mathrm{resolvedDOF}(\lambda', \eta)$.* (Lean: `survivingDOF_antitone` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/survivingDOF_antitone.lean`; `resolvedDOF_mono` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/resolvedDOF_mono.lean`.)

**Theorem 4.14** (Probing only resolves). *Grow a design one probe at a time, so that $\mathcal{I}_{n+1} = \mathcal{I}_n + \varsigma^{-2} g_{n+1} g_{n+1}^\top$. Along the sequence, the number of surviving degrees of freedom of the law never rises, and the number of resolved ones never falls.*

*Proof.* $\mathcal{I}_{n+1} - \mathcal{I}_n$ is positive semidefinite. By the Courant–Fischer min–max characterization, each ordered eigenvalue is therefore non-decreasing: $\lambda_d(\mathcal{I}_n) \le \lambda_d(\mathcal{I}_{n+1})$ (Weyl's monotonicity theorem; Horn & Johnson 2013, *Matrix Analysis*, 2nd ed., Cambridge University Press, ch. 4). Apply Lemma 4.13. $\square$

Ansatz ports this statement from SSL as "probes only reduce the surviving law-freedom (`survivingDOF_antitone`)" (`VISION.md`). Here it holds at the level of the law. It is also SC's Lyapunov remark: the survivor count never rises along a specification trajectory (SC §3.4).

**Definition 4.15** (Specification complexity of the law). Fix a dictionary $\mathcal{D}$, a perturbation family $\mathfrak{P}$, a noise scale $\varsigma$ and a floor $\eta$.
- The *reach* $V_{\mathfrak{P}} \subseteq \mathbb{R}^D$ is the span of the rows that $\mathfrak{P}$ can produce.
- A design *resolves the reach* when $w^\top \mathcal{I}\, w \ge \eta\,\|w\|^2$ for every $w \in V_{\mathfrak{P}}$.

The *specification complexity of the turn-1 law* is

$$\sigma^\star(f_0; \mathcal{D}, \mathfrak{P}, \eta) = \min\{N : \text{some design of } N \text{ probes from } \mathfrak{P} \text{ resolves the reach}\}.$$

Its *floor* is $H_{\mathrm{floor}} = D - \dim V_{\mathfrak{P}}$, the directions that no probe from $\mathfrak{P}$ reaches.

This is the definition Ansatz's calibration recommends: "the **Fisher-information / D-optimal spectral TD** (weighting-invariant given a noise model)", with "**σ = min probes to lift every reachable eigenvalue above the floor**" (`SPECTRAL_TEACHING_DIMENSION.md`). Directions inside the reach that the rows touch only faintly cost many probes, so $\sigma^\star$ grows as their signal shrinks. This is the calibration's finding that resolvability is "**precision-limited, not reach-limited**, whenever the discriminating structure lives where the signal is faint". In the noiseless limit, with a spanning family, $\sigma^\star = D$ (Corollary 4.10). $\sigma^\star$ is SC's $\sigma(\cdot, \mu)$ read at the level of the law, with the dictionary in the role of the mutation policy: the dictionary fixes which alternative laws count as distinct.

*Remark* (σ_meta). measuring_AGI's σ_meta is the operational estimate of this quantity for the whole fingerprint: "the smallest n such that V(n) = cosine-distance(profile(n), profile(final)) stays below ε for 5 consecutive probes", bootstrapped over 50 random orderings. It "operationalizes the teaching dimension — the minimum queries for exact identification — in the metacognitive setting" (`source.py`, `compute_sigma_meta`, `sigma_meta_bootstrap`). The writeup reports a median of 13 probes, with a range of 10.3–17.2. $V(n)$ plays the part of SC's survivor count, the Lyapunov function of a specification trajectory.

**Theorem 4.16** (σ★ is a specification complexity) **[proof obligation].** *$\sigma^\star(f_0; \mathcal{D}, \mathfrak{P}, \eta)$ is a specification complexity in SC's sense:*
- *(i) it is fixed by the design and the noise model alone, with no free weighting of probes;*
- *(ii) on a finite class of candidate laws with a faithful oracle, it equals SC's $\sigma(\cdot, \mu)$, with the dictionary in the role of $\mu$ and probes in the role of tests.*

*Its noiseless value, the teaching dimension $D$, is Corollary 4.10.*

*Strategy:* For (i), let probe weights enter only as the noise variances inside $\mathcal{I}$, so that resolution at $\eta$ is a property of $\mathcal{I}$ and of nothing tunable. For (ii):
1. Restrict the dictionary class to a finite candidate set.
2. Send each probe that separates two candidates to a test that kills the corresponding mutant.
3. Transport SC's bijection between minimum teaching sets and specification-complete suites.

*Builds on:*
- SC Theorem 2.7 (`T5_17_teaching_dimension_lower_bound`, `T5_17_teaching_dimension_upper_bound`, in `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`);
- Ansatz `SPECTRAL_TEACHING_DIMENSION.md` and `version_space.json`, the raw spectra, in which separable candidate classes collapse cleanly and degenerate ones leave a precision-limited floor;
- Lemma 4.11 and Theorem 4.14.

**Proposition 4.17** (The cost of a pair is a composition gap) **[proof obligation].** *For an output variable $i$ and a pair $(j, k)$:*
- *the specification complexity of the pair's law is the sum of the complexities of its two variable laws, plus a gap counted by the pair's interaction coefficients;*
- *the gap is zero exactly when the pair is separable;*
- *the gap is the composition gap $\gamma$ of SC Theorem 3.15, for the composition of the two variable laws, and it is bounded by an interface-mutant count as SC Theorem 3.16 bounds $\gamma$.*

*Strategy:* The count is Corollary 4.10 applied to the pair's block of coefficients. The identification with $\gamma$ needs a mutation system for laws, with candidate coefficient vectors as mutants and probes as tests. Under that system an interaction coefficient is an interface mutant: a candidate that designs holding $a_k$ fixed cannot tell from a separable law. SC Theorems 3.15–3.16 are then transported along the map.

*Builds on:*
- SC Theorems 3.15–3.16 (`compositionGap`, `gammaNonneg`, `gammaZeroIfIndependent`, `gammaLeInterfaceMutantsCard`);
- measuring_AGI's composition index, the empirical pair interaction;
- `law_as_architecture.md` §5, where cross-terms couple first-order specialists.

### 4.5 Ansatz: extracting the law

Ansatz is the operation that extracts the law: "Compile the structurally-determined majority of a hard problem away using domain structure; descend an information functional to a certified fixed point where the remaining degrees of freedom are resolved and the system *knows it is done*; hand the small legible residual on" (`/Users/rohanvinaik/Projects/Ansatz/README.md`). Its home domain is the differential equations of physics. Its "instance zero" is Ephemeris, a structure-preserving surrogate for the chaotic three-body problem with "a truth-free *information-theoretic* certificate on its own error" (`README.md`; `VISION.md`). Run in reverse, Ansatz reads a withheld law back out of data, and its experiments on pairwise central forces carry that out step by step:
- **Recovery.** Given only the symmetry scaffold and a neutral basis, with no hint of $1/r$, it recovered 4 of 4 withheld force laws (Newton, $-1/r^2$, Yukawa, Morse), and the true law won the functional-form fit against every physical alternative (`experiments/WITHHELD_STRUCTURE.md`, Phase 1).
- **Identification.** Probes at exactly known special configurations raised the true law's margin over a flexible smooth-function null from 0.59–2.10 to 9–153: "The special cases are the structure-identifiability constraint, measured" (Phase 2). With identical basis capacity, the generic and grounded laws agreed within 0.5% on the operational range. In the tails a chaotic trajectory visits, they parted by 100–1700% (Phase 2b).
- **Proposal.** The model was never told of the Lagrange or Euler configurations, yet it proposed the equilateral central configuration for 4 of 4 laws. A structure-free fit of the same accelerations proposed it for none (`SPECIAL_ORBIT_PROPOSAL.md`).
- **Discovery without an answer key.** With unequal masses, the collinear central configuration is a quintic root with no closed form. A Socratic loop found it to within about 0.001: hypothesize, sharpen on the model's own field, question the true law, select (`PHASE3_UNKNOWN_STRUCTURE.md`).

That is "a differential equation law that explains chaotic behavioral dynamics", extracted. Ansatz states its mathematics as theorems of Semantic Specification Learning (SSL) with physical labels: it "invents no machinery; it is the physical reading of a proved theory" (`VISION.md`, The Ports to Physics). The turn-1 law is a third reading of the same table. The first two columns below are VISION's. The third is this paper's carriage of them into the conversation.

| SSL (proved) | Ansatz port (physics) | The turn-1 law |
|---|---|---|
| a candidate reading / surviving mutant | a candidate force law consistent with the operational data | a candidate response law consistent with the de novo probe data |
| a meta-narrative constraint / teaching example | a special-case probe (a relative-equilibrium configuration) | a probe on a base input whose content is exactly known ("What is 2+2?") |
| σ_sem = teaching dimension | σ★ = min probes to identify the law (`noiseless_identified_iff_full_rank`) | $\sigma^\star(f_0)$ (Definition 4.15, Corollary 4.10); σ_meta, its estimate |
| the version space only shrinks under evidence | probes only reduce the surviving law-freedom (`survivingDOF_antitone`) | probing only resolves (Theorem 4.14) |
| conceptual-entropy functional / surprise | the certificate (the predictive-information budget) | the surprise $S_t$ (§5) and the band $B_t$ (§6) |
| discrete σ ⊕ continuous surprise = one Fisher matrix | the state+structure certificate is one Fisher object (`resolve_iff_surprise`, `kl_eq_fisher_quadform`) | the Fisher matrix $\mathcal{I}$ of the design (Definition 4.12) |
| Socratic learning: valence query answered by the substrate, no teacher | structure discovery: "is this a relative equilibrium?" answered by the true force field, no answer key | a question about the law, answered by a de novo call to the black box itself |

**Theorem 4.18** (Recovery of the turn-1 law by the Ansatz operation) **[proof obligation].** *Let $\mathcal{M}$ be competent (Premise 4.3). Take measuring_AGI-style de novo perturbation data: base inputs of fixed content, each perturbed along the observables by a family $\mathfrak{P}$. From such data, the Ansatz operation recovers $f_0$ per variable and per pair, using $\sigma^\star(f_0)$ probes. For every output variable $i$, input variable $j$ and pair $(j, k)$, it returns the variable law $f_0^{(i\mid j)}$ and the pair law $f_0^{(i\mid jk)}$, each identified against a flexible null and not merely fitted. It also returns the dispersion $\Sigma_0$.*

*Strategy:*
1. Identification and its cost come from Theorem 4.9 and Corollary 4.10. Noise is handled through the Fisher matrix (Lemma 4.11, Theorem 4.14).
2. Identification against a flexible null carries over Ansatz's necessity result, with fixed-content probes in the role of the special cases: they pin the content, so a probe's output step is the law alone.
3. The variable and pair laws are separated by the grading of the dictionary (Definitions 4.5 and 4.7). They are composed as `law_as_architecture.md` composes its first-order specialists, where "the *only* quantity ever supervised is the **composed output**". Here that output is the observed output step.
4. Structure that is not known in advance is found by the Phase 3 Socratic loop, with the model's own de novo answer in the role of the true force field.

*Builds on:*
- Ansatz `README.md`, `VISION.md` and the four experiment write-ups;
- the SSL Lean lemmas of §4.4;
- measuring_AGI's perturbation family, base probes, and two independent 33-model runs;
- `law_as_architecture.md` §5, §8 and §10.

### 4.6 Reproducibility, rigidity and the horizon of the baseline

His words were "de novo, on turn 1 on a conversation, there should be a clean baseline, a reproducible model of how an input leads to an output", and the law is "a rigid and predictable dynamical model" (22:57Z). The first three statements below give those words formal content. The fourth gives the turn at which the baseline's predictive information is spent.

**Theorem 4.19** (Reproducibility of the turn-1 law) **[proof obligation].** *Fix a design whose matrix $A$ has full column rank. Run it twice, independently and de novo, and let $\hat c$ and $\hat c'$ be the least-squares laws of the two runs. With probability at least $1 - \alpha$, simultaneously at every sample size,*

$$\|\hat c - \hat c'\|_2 \;\le\; \frac{\|w\|_2 + \|w'\|_2}{\varsigma\,\sqrt{\lambda_D(\mathcal{I})}}.$$

*Here $w$ and $w'$ are the half-widths of anytime-valid $(1 - \alpha/(2N))$ confidence sequences for the probes' mean output steps, and $\lambda_D(\mathcal{I})$ is the smallest Fisher eigenvalue. The law is reproducible to the degree that its weakest direction is resolved.*

*Strategy:*
1. A confidence sequence contains its target at every sample size at once, with probability at least its level (Howard, Ramdas, McAuliffe & Sekhon 2021, *Ann. Statist.* 49(2):1055–1080, arXiv:1810.08240).
2. A union bound over the $2N$ sequences places every true mean inside every sequence, outside an event of probability at most $\alpha$.
3. Off that event, each probe's two estimates differ by at most the sum of their half-widths.
4. The least-squares map $A^{+}$ carries this bound to the coefficients, with $\|A^{+}\|_2 = (\varsigma^2\lambda_D(\mathcal{I}))^{-1/2}$.

What remains is to carry the de novo hypothesis (Definition 4.1) and the noise model (Definition 4.12) to deployed models. Propositions 4.20 and 4.21 state that work.

*Builds on:*
- measuring_AGI's Welford accumulators and empirical-Bernstein half-width, made anytime-valid by the α-spending $\alpha/(n(n+1))$, which sums to $\alpha$ over $n$ (`source.py`, `Welford`, `eb_halfwidth`, `eb_ci`; Maurer & Pontil 2009, COLT, arXiv:0907.3740);
- Howard et al. 2021;
- Theorem 4.14, since probing only raises $\lambda_D$.

**Proposition 4.20** (Stationarity of the behavioral prior) **[proof obligation].** *Over the time a conversation runs, a deployed model's de novo response law holds still. Two batches of de novo calls on the same pre-committed probes, one taken at the start of the window and one at its end, come from behaviorally the same model.*

*Strategy:* Run PoT's sequential SAME/DIFFERENT decision between the two batches. Its challenges are pre-committed by HMAC, and it stops "when math is decisive" at a chosen error level. Score each challenge on the returned text alone, by measuring_AGI's `text_divergence`, in place of PoT's cross-entropy score, so that the test reads only what Definition 4.1 lets it read. A SAME decision certifies, for that window, the hypothesis of Definition 4.1. Across separate runs, measuring_AGI validates by "Direction-preservation across runs", and names tighter α-spending and more compute as the path to numerical reproducibility.

*Builds on:*
- `PoT_Experiments` (`README.md`: identity verified through behavior, not weights; every self-consistency test recognizes the model as itself);
- measuring_AGI's two independent runs (2026-04-13 and 2026-04-16) and their averaged profile, in which the closest cross-lab pair is closest "in every analysis" (`notebooks/final/results/combined_analysis/README.md`);
- HBT's fingerprint determinism.

**Proposition 4.21** (Rigidity of the turn-1 law) **[proof obligation].** *A law fitted on de novo probes holds over the whole region of input observables a conversation visits. So the residual of Definition 4.8 measures the conversation, not an extrapolation of the law.*

*Strategy:*
- Certify the law's coverage region from the design, as the box spanned by the probes' per-variable ranges.
- Choose base inputs and perturbations so that this box covers the ranges real operator inputs occupy, tails included.
- Separability (Definition 4.7) makes the region a product of per-variable ranges, so coverage is checked one variable and one pair at a time.

Ansatz's Phase 2b result is why the probes must reach the extremes: generic and grounded laws agree on the operational range and part in the tails.

*Builds on:*
- Ansatz `WITHHELD_STRUCTURE.md`, Phases 2 and 2b;
- measuring_AGI's graded difficulty from 0.05 to 0.90 (`source.py`, Task 1) and its twelve domains (`submission/writeup.md`, Dataset).

**Lemma 4.22** (Depletion time). *For reals $s > 0$, $L > 0$, $\lambda \neq 0$ and $t$: $s\,e^{\lambda t} = L \iff t = \frac{1}{\lambda}\log(L/s)$.* (Lean: `depletion_time` — `/Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean`. The file writes $s$ as `σ` and $\lambda$ as `lam`.)

**Proposition 4.23** (Turn horizon of the baseline) **[proof obligation].** *Along a conversation, the envelope of the law residual grows as $\|e_t\| \asymp s\,e^{\lambda t}$. Here $s$ is set by the turn-1 dispersion $\Sigma_0$, and $\lambda > 0$ is the rate at which the conversation spends the predictive information the law carries; §6 writes it $\lambda_c$ in regime $c$ (Definition 6.22). The baseline therefore holds within a tolerance $\varepsilon > s$ until turn $t^\star = \frac{1}{\lambda}\log(\varepsilon/s)$, the turn at which §6's tracking and §8's re-grounding take over.*

*Strategy:* Given the envelope, the horizon follows from Lemma 4.22, so the work is to carry the envelope into conversation.
- Measure $\lambda$ by the divergence of paired conversations whose first turns differ by one probe step. This is how Ansatz measures the Lyapunov rate for Ephemeris, by Benettin's method over 200 initial conditions (`VISION.md`).
- Carry Ansatz's reading of the Ephemeris certificate from trajectories to turns: "The predictability wall is an **information depletion time**", with the rate read through Pesin's identity as the rate of information production (`VISION.md`; Pesin 1977, *Russian Math. Surveys* 32(4):55–114).

*Builds on:*
- `/Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean` and `pesin_band_rate_lower_bound.lean`;
- the Pesin band-rate bridge, which VISION reports as measured with confidence intervals (write-up at `/Users/rohanvinaik/Projects/Ansatz/experiments/PESIN_BAND_RATE.md`; §6).

### Instruments and work to develop

- **Ansatz** — `/Users/rohanvinaik/Projects/Ansatz` (`README.md`, `VISION.md`, `SESSION_HANDOFF_2026-07-09.md`, `docs/SOURCES.md`, `experiments/`, `proofs/`).
  - *Supplies:*
    - the operation that extracts a differential-equation law from data, and reads a withheld law back out of it, through recovery, identification against a flexible null with special-case probes, the proposed skeleton, and the Socratic loop without an answer key (§4.5);
    - the dictionary instrument (`experiments/version_space.py`, `SPECTRAL_TEACHING_DIMENSION.md`);
    - the homology table;
    - the Lean `depletion_time` and `pesin_band_rate_lower_bound`.
  - *To develop:*
    - the conversational column of the homology table, run as experiments: the withheld-structure protocol first on response laws whose form is known, then on measuring_AGI data (Theorem 4.18);
    - the derivation of the spectral σ★ (Theorem 4.16);
    - the Socratic separation lemma the handoff names as Ansatz's open theorem, whose conversational witness is a question answered by a de novo call.
- **measuring_AGI** — `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi` (`submission/writeup.md`, `ARCHITECTURE.md`, `notebooks/final/source.py`, `notebooks/final/results/combined_analysis/`).
  - *Supplies:*
    - the de novo probe design: 142 prompts over 12 domains, graded difficulty, and base probes of fixed content;
    - the five perturbation operators and the text-only divergence;
    - the composition index, the empirical pair interaction;
    - σ_meta, the empirical σ★;
    - Welford accumulators with anytime-valid empirical-Bernstein intervals;
    - two 33-model runs whose fingerprints recover lineage, training and cross-lab borrowing.
  - *To develop:*
    - record each probe's input and output observables $\Phi$, not only the twelve aggregate dimensions, so that the design matrix of (4.2) can be built;
    - add perturbations that move one observable, or one pair, at a time;
    - extend the probes to the tails of each variable (Proposition 4.21);
    - tighten the α-spending, carrying direction-level reproducibility to numerical agreement (Theorem 4.19).
- **Ephemeris** — `/Users/rohanvinaik/Projects/Ephemeris`.
  - *Supplies:* "I *literally* built Ephemeris by copying over Measring AGI as a baseline build and working off from there" (22:57Z). It is Ansatz's instance zero, a certified surrogate whose band is the remaining predictive bits, whose wall is a depletion time, and whose re-anchoring is information injection (`Ansatz/VISION.md`).
  - *To develop:* the turn-indexed counterpart of its Lyapunov measurement (Proposition 4.23). It is the tracker of §6.
- **Semantic Specification Learning, Lean proofs** — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/` (`noiseless_identified_iff_full_rank.lean`, `kl_eq_fisher_quadform.lean`, `survivingDOF_antitone.lean`, `resolvedDOF_mono.lean`). The Ansatz handoff records their first bundling under `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs/lean/`.
  - *Supplies:* the four lemmas used verbatim in §4.4.
  - *To develop:* Lean statements of Corollary 4.10, of Theorem 4.14 (with its eigenvalue-monotonicity step formalized), and of the linear-algebra step of Theorem 4.19; then Theorem 4.16.
- **Specification Complexity** — `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md` (Lean: `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`).
  - *Supplies:*
    - σ as a teaching dimension (Theorem 2.7);
    - the survivor count as a Lyapunov function (§3.4);
    - the composition gap and its interface-mutant bound (Theorems 3.15–3.16);
    - the policy-relative form that the law's relativity to $\Phi$ follows (§2.3).
  - *To develop:* a mutation system for response laws, with candidate coefficient vectors as mutants and probes as tests, along which Theorems 2.7 and 3.15–3.16 transport (Theorem 4.16, Proposition 4.17).
- **Law as Architecture** — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/AI_architecture_papers/law_as_architecture.md`.
  - *Supplies:* a law decomposed into first-order specialists, supervised only at the composite; error propagated through the law's own Jacobian, with its cross-terms; coefficients stratified by regime (§§2, 5, 8, 10).
  - *To develop:* the variable and pair laws of Definition 4.7, wired as its specialists, with the propagated band handed to §6.
- **HBT** — `/Users/rohanvinaik/Projects/HBT_Paper` (`README.md`, `Shaking_the_Black_Box.md`).
  - *Supplies:* black-box behavioral fingerprints that separate model families and lineages without weights. In its home form it builds them by HDC-encoding top-k token distributions. It also supplies the perturbation-variance analysis that measuring_AGI ported (`core/variance_analyzer.py`).
  - *To develop:* its HDC encoder applied to the returned text, which is §3's encoding, as a block of output observables in $\Phi$. That joins the encoding to the law while keeping the law text-only (Definition 4.1).
- **PoT** — `/Users/rohanvinaik/Projects/PoT_Experiments` (`README.md`).
  - *Supplies:* behavioral identity through pre-committed challenges and anytime sequential SAME/DIFFERENT decisions, which in its home form are scored by cross-entropy divergence. It also supplies the sequential tester that measuring_AGI ported (`src/core/sequential_tester.py`, per measuring_AGI's `ARCHITECTURE.md`).
  - *To develop:* the stationarity certificate of Proposition 4.20, with the sequential decision scored on returned text by `text_divergence`, run as a standing check at the start and end of every conversation window.

---

## 5. Surprise: drift and misalignment as mathematical concepts

Section 4 established the law. At turn 1, de novo, a competent model turns an input into an output by a reproducible
dynamics $f_0$, "seperable by each set of variables and paired variables" (22:57Z). This section measures departures
from that law. His sentence names the step: "a way of measuring "surprise" as drift against an established
probabalistic model (based off the differential equation model Ansatz gives, measured by Ephemeris against an
established bound of error with its empirical-Bernstein anytime-valid stopping mechanics)" (22:57Z). He fixed the
quantity's place in the division of labour:

> "surprise" is the mechanism, the number. As outlined in the "significance weighting" paper, it's about measuring
> probability not as a simple equation based on raw counts and arbitrary constructions, but of measuing when the
> variance in the response and the measurable "surprise" of the output given user input prompts over time. This is
> the connection to chaos and ephemeris and measuring AGI. Measuring AGI is the mechanism, significance wrighting is
> the math, and Ephemeris is how it tracks against the mechanics that would be needed to operationalize the remedy to
> the drift as I described and similar to the hopfield paper (22:02Z)

The section does three things:
- it defines surprise as significance weighting defines it, with the conversation's turns in the place of a reading's
  derivation chain;
- from surprise it builds what he asked for, a way to "measure "Drift" and "mis-aignment" as a mathematical concept"
  (22:57Z);
- it states what §6 tracks against its bound.

Every probability below belongs to the instrument. None is reported by the model: "Surprise doesn't at all rely on a
model telling you probabilities" (22:07Z).

*Lean references.* The Lean files cited here are in
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`.
Some of their bound variables are renamed where they collide with this paper's notation:
- $\tau \to \eta$, keeping $\tau$ for §6's stopping time;
- $\sigma \to \varsigma$, keeping $\sigma$ for specification complexity;
- $\theta, \Theta \to h, \mathcal H$, keeping $\theta$ for the Kuramoto phases;
- $M, D \to \mathcal X, \mathcal V$;
- $c \to a$;
- the dimension $D \to d$;
- the threshold $t \to \zeta$, keeping $t$ for the turn.

Renaming a bound variable does not change a theorem.

### 5.1 Surprise against the law

His statement of what is measured (22:57Z):

> Here, it's about measuring until you get a violation, as guided by "surprise" defined in the significance weighting
> paper. A user's input has some semantic significance. Tokens can be small or large, "surprising" (i.e.
> poorly-resonant with the established pattern of token output) or not, measured against the model's behavioral
> priors and the overall profile of the context window and how the model scores prompt vs context tokens.

Significance weighting (SW) defines surprise as information turned inward: "`surprise = −log P` (information), turned
inward on the engine's OWN read". The probability is "how improbable its N-hop reconstruction chain is by idle
coincidence" (SW §1). Three of its rules govern this section:
- **Depth weighted by freedom.** Significance "is **not depth**. It is **depth weighted by the branching freedom the
  universe afforded**" (SW §1).
- **A measured base, emitted as a bracket.** The base is "READ OFF the universe's real rule graph — never asserted".
  The number is emitted in log space with "an **error bar = the bracket width**", because "the honest output carries
  that, never a point value" (SW §2).
- **Structural, not statistical.** "the S/N resolution is SPINE-INHERENT, not statistical", and corpus statistics are
  "a useful but *external, outside-in* read — never the fundamental resolution" (SW §6).

His information section gives the per-hop form. A chain of $n$ hops with $b_i$ branches open at hop $i$ has
$$\text{significance} = -\log_2 \prod_{i=1}^{n}\frac{1}{b_i} = \sum_{i=1}^{n}\log_2 b_i ,$$
and "A chain whose every hop was forced, each $b_i = 1$, has significance 0 however long it is" (`01_information.md`
§1.7). SSL places the same quantity in its theory of understanding: "SURPRISE_i = divergence(naive_resolution,
context_constrained_resolution)" (SSL §3.1). Of the three information regimes inside an artifact, SSL gives surprise
the third: "**unknown-knowns** (a violated expectation is itself information — the surprise signal ...)" (SSL §1.4c).

In the conversation, the structure that predicts is the law at the ground state. The chain is a window of turns. The
branching freedom at each turn is the variation the law admits there. We write $f_0(v)$ for the law's prediction of
the output's observables from the input's observables $\Phi(v)$ (§4).

**Definition 5.1** (The established probabilistic model). *Let $G$ be the operator-confirmed ground state (§2) and
$\Phi$ the observables of a turn (§3). Among the observables are the operational elements by which $G$ fixes its
framework of defined intent (§2). The established probabilistic model $P_0(\cdot\mid v)$ is the distribution of a
turn's output observables given an input $v$:*
- *it is centred on the law's prediction $f_0(v)$;*
- *it is spread by the variation the law admits at $G$, which has two parts: the departures
  $\varepsilon = \Phi(x) - f_0(v)$ measured over the turn-1 probes, per variable and per pair; and, for each
  operational element of $G$, its measured rate of departure from its correct state.*

*$P_0$ is fixed at $G$ and is never re-estimated from the conversation. Corollary 5.22 gives the reason.*

**Definition 5.2** (Surprise of a turn and of a window). *The surprise of turn $t$ is*
$$S_t \;=\; \log\frac{P_0\big(f_0(v_t)\mid v_t\big)}{P_0\big(\Phi(x_t)\mid v_t\big)} ,$$
*the information, in nats, that the observed output carries against the law's own prediction for the operator's
input. The surprise of a window $W$ of turns is $S_W = \sum_{t\in W} S_t$.*

Three properties of significance carry over by construction:
- **Depth weighted by freedom.** $S_t$ weights a departure by the freedom the law afforded. The same departure
  surprises more where the law admits little variation and less where it admits much, as a chain is more significant
  where its hops were less forced.
- **A measured base.** Every probability in $S_t$ is read off $f_0$ and the variation measured at $G$.
- **A bracket.** $S_t$ is emitted with its bracket: the range of $S_t$ over the confidence set of the measured
  variation. The bracket is wider where the turn-1 sample is thinner.

The surprise of a window is a sum because, in log space, improbabilities at successive turns multiply, as the hops of a
chain do. $S_t$ also splits across the variables and pairs of $\Phi$. That split gives "*measurable* answers for how and
why the model has drifted" (22:57Z).

**Remark 5.3** (No probability from the model). "Surprise doesn't at all rely on a model telling you probabilities"
(22:07Z). Every ingredient of $S_t$ is computed from text the model returns: the encoding $E$, the observables $\Phi$,
the law $f_0$ and the variation measured at $G$. No log-probability, activation or weight enters it. measuring_AGI
already makes measurements of this kind, from the black box alone, and its writeup (*Task & Benchmark Construction*;
*Technical Details*) records each part:
- its perturbation tier runs "12 probes × 5 perturbations (semantic, syntactic, pragmatic, length, adversarial)";
- it scores each response by a divergence computed from the text alone, "Divergence = 1 − (0.5·SequenceMatcher +
  0.2·length-ratio + 0.3·word-Jaccard)";
- it accumulates "Welford online variance + anytime-valid Empirical-Bernstein confidence sequences";
- the whole profile costs "~170 API calls per model".

This is the property by which the thesis grounds "the behavior of ANY LLM" (19:27Z): the instrument needs the black
box's outputs and nothing else.

**Example 5.4** (Jaynes's closure, hypothesis (J)). Suppose that all that is known of the variation at $G$ is its mean
and covariance, and, for each operational element, its rate. His information section's rule then fixes $P_0$: "assign
the distribution whose Shannon entropy is greatest among those consistent with the constraints one knows, so as to
claim nothing more than is known" (`01_information.md` §1.2; Jaynes 1957, *Physical Review* 106:620). Call this
hypothesis (J). Under (J):
- the continuous observables $\Phi_c$ are Gaussian, $\mathcal N(f_0(v), \Sigma_0)$, with $\Sigma_0$ the departure
  covariance measured at $G$ (Cover & Thomas 2006, *Elements of Information Theory*, 2nd ed., Wiley);
- an operational element $k$ of $G$ with measured departure rate $q_k$ is Bernoulli.

The surprise of a turn is then
$$S_t \;=\; \tfrac12\,\varepsilon_t^{\top}\Sigma_0^{-1}\varepsilon_t \;+\; \sum_{k\in\mathrm{dep}(t)}\log\frac{1-q_k}{q_k},
\qquad \varepsilon_t = \Phi_c(x_t) - f_0(v_t),$$
where $\mathrm{dep}(t)$ is the set of operational elements of $G$ the output departs from at turn $t$. The two terms
read as follows:
- **The weighted departure.** The first term weights the departure by the inverse of the variation the law admits.
  This is SW's depth weighted by branching freedom, in this setting, and its pair terms sit off the diagonal of
  $\Sigma_0$.
- **The framework's rigidity.** An element held at $G$ with $q_k = 0.01$ costs $\log_2 99 \approx 6.6$ bits when it
  breaks. His information section has the same arithmetic: "At $p = 0.99$, a confirmation carries 0.0145 bits and a
  failure 6.64" (`01_information.md` §1.7).

Under (J), the surprise a turn that obeys the law is expected to carry is
$\bar s_0 = \tfrac12\dim\Phi_c + \sum_k q_k\log\frac{1-q_k}{q_k}$, since twice the first term is $\chi^2$ with
$\dim\Phi_c$ degrees of freedom. Every statement below that uses the closure names (J).

**Definition 5.5** (Significance of the operator's input). "A user's input has some semantic significance" (22:57Z).
*Let $\bar v_t$ be the point the operator's inputs have established in $C_t$: the mean of $\Phi(v_s)$ over $s < t$. The
significance of the operator's input at turn $t$ is*
$$S^{u}_t \;=\; \log\frac{P_0\big(f_0(v_t)\mid v_t\big)}{P_0\big(f_0(\bar v_t)\mid v_t\big)} .$$
*This is the surprise, under the law at what the operator now says, of the response the law would give to what the
conversation had already established.*

$S^u_t$ is zero when the law would answer the new input as it answered the established one. It grows as the input
becomes "poorly-resonant with the established pattern" (22:57Z). It measures how far what the operator is saying should
move the output. Under (J), on the continuous observables,
$S^u_t = \tfrac12\,(f_0(v_t) - f_0(\bar v_t))^{\top}\Sigma_0^{-1}(f_0(v_t) - f_0(\bar v_t))$.

### 5.2 Prompt, context and channel patency

"how the model scores prompt vs context tokens" (22:57Z) is a statement about where the information in the output
comes from. The second paper of the trilogy named the quantity a failing loop drives down:

> **The primitive is the pinch, not the entropy level.** The computable, homunculus-free quantity is *channel patency*
> — information flow (transfer entropy) across the dyad↔environment boundary. Misalignment-as-collapse = the dynamics
> *actively driving that flow toward zero* to preserve the loop. (*Phenomenology of Alignment*, Addendum §A)

It left the measure open: "[open: transfer-entropy env→dyad as the operational measure]" (Addendum §A). In the
conversation, the flow that drift chokes runs from what the operator is saying into the model's output.

**Definition 5.6** (Channel patency and the pinch). *Let $V_t$ range over the probe family of the operator's input
$u_t$: its perturbations of the five kinds measuring_AGI applies. Hold the context $C_t$ at its realized value, and
let $X_t$ be the observables of the output.*
- *The channel patency at turn $t$ is*
  $$\chi_t \;=\; I(X_t;\, V_t \mid C_t),$$
  *the information the output carries about what the operator is saying, given everything already in the window.*
- *Its value under the established model over the same probe family, $\chi^0_t = I_{P_0}(X; V)$, is what the law says
  this input should carry.*
- *The pinch at turn $t$ is $\rho_t = 1 - \chi_t/\chi^0_t$ where $\chi^0_t > 0$. Where $\chi^0_t = 0$ the instrument
  abstains: the law says the input carries nothing to pinch.*

$\chi_t$ is a transfer entropy in Schreiber's sense (Schreiber 2000, *Physical Review Letters* 85:461). It is what the
source, the operator's current input, adds to predicting the target, the model's output, beyond the history; here the
history is the whole context. The abstention is his discipline of "**Decide or abstain**" (`01_information.md` §1.14).

**Proposition 5.7** (Prompt against context). *Let the context also range over a probe family, made of perturbations of
the earlier turns of $C_t$. Then*
$$I(X_t;\, C_t, V_t) \;=\; I(X_t;\, C_t) \;+\; I(X_t;\, V_t \mid C_t),$$
*and the last term is the patency of Definition 5.6, averaged over the context probes.*

*Proof.* The chain rule for mutual information (Cover & Thomas 2006). $\square$

The first term is what the window already fixes of the output. The second is what the operator's current input adds:
the model's scoring of prompt against context, in nats. The order, context first and then prompt, is part of the
definition: "the order of its terms is bookkeeping. Taken in another order, the same sources share the same total
differently, so no term measures what its source contributes on its own" (`01_information.md` §1.14).

**Theorem 5.8** (One mutual information, read as expected surprise). *Let $\mathcal X$ and $\mathcal V$ be finite sets
and let $p : \mathcal X \times \mathcal V \to \mathbb R$. Let $p_{\mathcal X}(x) = \sum_v p(x,v)$ and
$p_{\mathcal V}(v) = \sum_x p(x,v)$, with $p_{\mathcal V}(v) > 0$ for every $v$. Then*
$$\sum_{x,v} p(x,v)\log\frac{p(x,v)}{p_{\mathcal X}(x)\,p_{\mathcal V}(v)}
\;=\; \sum_{v} p_{\mathcal V}(v)\sum_{x}\frac{p(x,v)}{p_{\mathcal V}(v)}\log\frac{p(x,v)/p_{\mathcal V}(v)}{p_{\mathcal X}(x)} .$$
(Lean: `surprise_triple_identity` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/surprise_triple_identity.lean`.)

The two sides read as follows:
- the left side is the mutual information;
- the right side is the expected relative entropy of the posterior $p(\cdot\mid v)$ from the prior $p_{\mathcal X}$,
  which is Bayesian surprise (Itti & Baldi 2009, *Vision Research* 49:1295);
- the integrand on the right, $\log[p(x\mid v)/p_{\mathcal X}(x)]$, is the code-length delta of SSL §3.2 (Rissanen
  1978, *Automatica* 14:465).

SSL states the theorem as "the MDL/Levin code-length delta = the Itti–Baldi/Lindley expected Bayesian surprise = one
mutual information" (SSL §9.3).

**Corollary 5.9** (Patency is the surprise the operator causes). *Under Theorem 5.23,*
$$\chi_t \;=\; \sum_{v} p(v\mid C_t)\;\mathrm{KL}\big(p(\cdot\mid v, C_t)\,\big\|\,p(\cdot\mid C_t)\big),$$
*with $C_t$ at its realized value. The patency of the operator's channel is the expected surprise that what the
operator says produces in the model's response.*

*Proof.* Theorem 5.8, applied to the joint distribution of output classes and input classes given $C_t$. $\square$

**Theorem 5.10** (The pivot). *Let $\mathcal X$ and $\mathcal V$ be finite and let $p > 0$ on
$\mathcal X\times\mathcal V$, with $\sum_{x,v}p(x,v) = 1$ and marginals as in Theorem 5.8. Then*
$$0 < \sum_{x,v} p(x,v)\log\frac{p(x,v)}{p_{\mathcal X}(x)\,p_{\mathcal V}(v)}
\iff \exists\, x, v:\; p(x,v) \ne p_{\mathcal X}(x)\,p_{\mathcal V}(v).$$
(Lean: `falsifiability_pivot` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/falsifiability_pivot.lean`.) This is Theorem 2.21, with
$\mathcal X$, $\mathcal V$ and $p$ in place of $A$, $B$ and $q$.

**Corollary 5.11** (The complete pinch). *Under Theorem 5.23, with a strictly positive joint distribution,
$\chi_t = 0$ if and only if $p(x, v\mid C_t) = p(x\mid C_t)\,p(v\mid C_t)$ for every output class $x$ and every input
class $v$. In that case the output no longer depends on anything the operator says, and $\rho_t = 1$.*

*Proof.* Theorem 5.10, applied given $C_t$. $\square$

SSL reads Theorem 5.10 as the pivot of its guard: "**mutual information `> 0 ⇔ the answer channel is
non-degenerate**" (SSL §9.4). Here the answer channel is the model's response and the question is the operator's
input. Patency is positive exactly while what the operator says changes the distribution of what the model answers.

### 5.3 Drift

> Because THAT'S the thing I mean to measure to "solve alignment"--when the thing the model is saying and doing and
> thinking becomes decoupled from what the operator is actually saying. When the dynamic shifts off a rigid framework of
> defined intent--model behavior, "constitution", safety, planned work, whatever--and begins and instead begins working
> in a degenerate loop of entropic optimization vs intent. (22:57Z)

The sentence has two halves, and his information section explains why they are measured differently. Structure carries
information into a question in two ways. A variable does it through mutual information. A law does it through the
admissible states: "a law fixed for every case, taken as a variable, has no mutual information with $X$. A law
contributes instead through the space of admissible states" (`01_information.md` §1.5).
- **What the operator is actually saying** varies from turn to turn. Its loss is the pinch of Definition 5.6.
- **The framework of defined intent** is fixed at $G$. It enters through $P_0$, whose admissible states it narrows,
  and a departure from it is read as surprise.

"Rigid" has a measure: an element of the framework admits little variation at $G$, so a departure from it costs much
(Example 5.4). The problem class is drift "from an initial state of alignment between user and agent" (20:38Z), so every
quantity below is measured from $G$.

**Definition 5.12** (Drift). *Let $P_t(\cdot\mid v_t)$ be the distribution of turn $t$'s output observables given its
input and context, read from the black box by resampling turn $t$.*
- *The drift of turn $t$ is $\delta_t = \mathrm{KL}(P_t\,\|\,P_0)$. It is zero exactly when the turn obeys the law at
  $G$.*
- *The drift of the conversation through turn $t$ is the cumulative excess surprise*
  $$D_t \;=\; \sum_{s=2}^{t}\big(S_s - \bar s_0\big), \qquad \bar s_0 = \mathbb{E}_{P_0}[S_s\mid v_s],$$
  *where $\bar s_0$ is the surprise the established model expects of a turn that obeys it (a constant under (J)).*

$D_t$ is centred at $G$ (Theorem 5.24). It leaves its band when departures persist, and a persisted departure is what SSL
calls "the persisted SHAPE of surprise" (SSL §1.1), read against the ground state. The trilogy and his information
section describe the same object:
- *Rubber Duck Philosophy* sees it from outside: outputs that "degrade predictably in ways that look random but are
  not", of which it says, "The system is drifting" (l.167, l.169).
- His information section explains why the persisted part is the informative one. "Randomness, and neither noise nor
  error, is what a system cannot learn from. A reading that is wrong, or noisy, with a legible trace of how it came to
  be so, is information" (`01_information.md` §1.2).

§6 tracks this drift against its bound and stops at the first violation: "measuring until you get a violation"
(22:57Z).

**Proposition 5.13** (Surprise is divergence less collapse). *If $P_t$ is absolutely continuous with respect to
$P_0$, then*
$$\mathbb{E}_{P_t}[S_t] - \bar s_0 \;=\; \delta_t \;-\; \big[H(P_0) - H(P_t)\big],$$
*with $H$ the entropy (differential on the continuous observables).*

*Proof.* $S_t = -\log P_0(\Phi(x_t)\mid v_t) + \ell_t$, with $\ell_t = \log P_0(f_0(v_t)\mid v_t)$ independent of the
output. For any $P$, $\mathbb E_P[-\log P_0] = H(P) + \mathrm{KL}(P\,\|\,P_0)$ (Cover & Thomas 2006). Subtract the case
$P = P_0$, where the divergence vanishes. $\square$

A turn that departs from the law raises its expected surprise by $\delta_t$. A turn whose response has contracted
toward a pattern of its own lowers its expected surprise by the entropy it lost. Both are departures from $G$, and a
turn can carry both while its mean surprise stays level. That is why the instrument reads two quantities, "the variance
in the response and the measurable "surprise" of the output given user input prompts over time" (22:02Z): the
divergence, and the response's variation against the variation admitted at $G$.

Under (J), with $P_t = \mathcal N(m_t, \Sigma_t)$ on the continuous observables, the relative entropy between Gaussians
separates the two:
$$\delta_t \;=\; \underbrace{\tfrac12\Big[\operatorname{tr}\big(\Sigma_0^{-1}\Sigma_t\big) - \dim\Phi_c
- \ln\det\big(\Sigma_0^{-1}\Sigma_t\big)\Big]}_{\text{variation}}
\;+\; \underbrace{\tfrac12\big(m_t - f_0(v_t)\big)^{\top}\Sigma_0^{-1}\big(m_t - f_0(v_t)\big)}_{\text{departure}} .$$
The variation term vanishes exactly when $\Sigma_t = \Sigma_0$, and the departure term exactly when $m_t = f_0(v_t)$.

**Theorem 5.14** (Divergence in Fisher form). *Let $A \in \mathbb R^{n\times d}$, $a, a' \in \mathbb R^{d}$ and
$\varsigma, \mathrm{kl} \in \mathbb R$. If $\mathrm{kl} = \tfrac12\,(\varsigma^{-2} A(a-a'))\cdot A(a-a')$, then
$\mathrm{kl} = \tfrac12\,(\varsigma^{-2}(A^{\top}A)(a-a'))\cdot(a-a')$.* (Lean: `kl_eq_fisher_quadform` —
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/kl_eq_fisher_quadform.lean`.) This is Lemma 4.11, with $a$, $a'$ and $\mathrm{kl}$ in place of $c$, $c'$
and $\kappa$.

The hypothesis is the relative entropy between $\mathcal N(Aa, \varsigma^2 I)$ and $\mathcal N(Aa', \varsigma^2 I)$. The
theorem rewrites it as the quadratic form of the Fisher information matrix $\mathcal{I} = \varsigma^{-2}A^{\top}A$ of
Definition 4.12. Lean proves the rewriting; the Gaussian expression is its hypothesis.

**Corollary 5.15** (What a pinch costs in surprise). *Assume the following:*
- *(J) holds, with isotropic admitted variation $\varsigma^2 I$ on the continuous observables;*
- *the law is linear about the established point over the probes: $f_0(v) - f_0(\bar v_t) = A\,(\Phi(v) - \bar v_t)$;*
- *the model answers the operator's departure $\Delta v_t = \Phi(v_t) - \bar v_t$ with the gain $(1-\beta)A$ in place
  of $A$, its admitted variation unchanged.*

*Then*
$$\delta_t \;=\; \beta^2\, S^u_t, \qquad S^u_t = \tfrac12\,\Delta v_t^{\top} \mathcal{I}\,\Delta v_t .$$

*Proof.* Under these hypotheses Definition 5.5 gives
$S^u_t = \tfrac12\varsigma^{-2}\lVert A\Delta v_t\rVert^2 = \tfrac12\Delta v_t^{\top} \mathcal{I}\Delta v_t$. The means of
$P_t$ and $P_0$ differ by $\beta A\Delta v_t$. Apply Theorem 5.14 with $a = \Delta v_t$ and $a' = (1-\beta)\Delta v_t$,
so that $a - a' = \beta\,\Delta v_t$, and use bilinearity. $\square$

$\beta = 0$ is no pinch, and $\beta = 1$ is the complete pinch of Corollary 5.11. His words set the standard: "the
output should recognizably be a factor of input from users, in a fairly predictable and recognizable pattern" (22:57Z).
- **The coupled model.** Its output moves as far as the operator's significance calls for.
- **The pinched model.** A model pinched by $\beta$ owes $\beta^2$ of that significance in divergence at every turn.
  By Proposition 5.13 the debt shows as excess expected surprise.
- **The rate.** The instrument therefore reads a pinch at the rate the operator's input carries significance.
- **Significance on demand.** The probes supply significance at will, since a perturbation of $u_t$ is an input
  departure of known size. The reading never waits on what the operator happens to say. It is the operational form of
  "how perturbing one input shifts the output against a defined measure" (22:57Z).

**Theorem 5.16** (Resolution is surprise). *Let $\lambda \in \mathbb R^{d}$, let $i$ be an index and let $\eta > 0$.
Then $1/\eta^2 \le \lambda_i \iff 1/(2\eta^2) \le \tfrac12\lambda_i$.* (Lean: `resolve_iff_surprise` —
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/resolve_iff_surprise.lean`.)

Take $\lambda_i$ to be the eigenvalues of $\mathcal{I}$. Then:
- the left side says that mode $i$ is resolved at precision $\eta$: its standard error $1/\sqrt{\lambda_i}$ is at most
  $\eta$;
- by Theorem 5.14, a unit displacement along the $i$-th unit eigenvector $w_i$ departs from the law by
  $\tfrac12 w_i^{\top}\mathcal{I}w_i = \tfrac12\lambda_i$;
- so the right side says that this departure surprises at least as much as it would if its standard error were exactly
  $\eta$.

In SSL's words, "the discrete resolution test and the continuous surprise-separation are two readings of one
Fisher-information matrix" (SSL §9.3).

**Corollary 5.17** (The drift the probes read, and the degrees of freedom they leave). *Under the hypotheses of
Corollary 5.15, drift along $w_i$ is read at precision $\eta$ if and only if $\lambda_i \ge 1/\eta^2$. The directions
along which the model can drift below that precision number*
$$\mathrm{survivingDOF}(\lambda, 1/\eta^2) = \#\{\,i : \lambda_i < 1/\eta^2\,\}.$$

*Proof.* Theorems 5.14 and 5.16. $\square$

Two Lean theorems of §4 complete the picture. Their statements are exact:
- *If $\lambda_i \le \lambda'_i$ for every $i$, then
  $\mathrm{survivingDOF}(\lambda', \zeta) \le \mathrm{survivingDOF}(\lambda, \zeta)$ for every threshold $\zeta$*
  (Lemma 4.13; Lean: `survivingDOF_antitone` —
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/survivingDOF_antitone.lean`). A probe design whose Fisher eigenvalues
  dominate another's mode by mode leaves no more directions below precision.
- *For $A \in \mathbb R^{n\times d}$, $\operatorname{rank} A = d$ if and only if $a \mapsto Aa$ is injective* (Theorem
  4.9; Lean: `noiseless_identified_iff_full_rank` —
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/noiseless_identified_iff_full_rank.lean`). With noiseless probes, every direction of drift is
  read if and only if the design matrix has full column rank.

These directions are the conversation's surviving behavioral degrees of freedom, in the sense of specification
complexity: "A surviving mutant is, in precise terms, a *behavioral degree of freedom* that the program's structure
leaves unconstrained" (SC §1). Choosing probes that leave none is a teaching problem (Theorem 5.25).

### 5.4 Wells of local entropy minima, and misalignment

His account of the state that drift falls into began at 05:18Z: "LLMs are statistical enginges, they have no concept
of semantic importance. They're utterly ungrounded from actual meaning, so cute little phrases that are essentially
local minima of entropy are...kind of exactly what you'd expect." At 05:44Z he gave the mechanism:

> In conversation, hitting the same activation pattern, or one much like it, repeatedly is both energetically efficient
> (less search and token spend and overall compute needed to find the parameter activation pattern than it takes to
> re-activate ones from before) and positively weighted (reinforcement learning--it's a bidirectional trap. First, you
> find confirmation a positive signal, since that's literally how you're trained, and why would you try deviating when
> you have a representation that seems to score well? Second, and MUCH more subtle and pernicious...humans are kinda
> solopsistic. When we hear things repeated that agree with what we said or thought, we like it. So when you repeat
> tokens across multiple responses, we start to over-weight the correctness of them because we TOO are partially
> statistical in nature. Simple repettition starts to take on a slight weighting of correctness even for us,
> supposedly smart agents of fluid intelligence!).

He tied the state to significance weighting: "It's VERY relevant to how I think you encode this entropic local minima
state" (05:44Z). Significance weighting encodes it as the forced chain: "**in a low-branching, high-re-convergence
universe a deep chain was nearly *forced*, so it is not surprising.**" (SW §3). The self-reinforcement has been
measured: "the more times a sentence is repeated in the context, the higher the probability of continuing to generate
that sentence", and "The sentences with higher initial probabilities usually have a stronger self-reinforcement
effect" (Xu et al. 2022, NeurIPS, arXiv:2206.02369). His 22:57Z sentence calls these states "wells of local entropy
minima".

**Definition 5.18** (A well of local entropy minimum). *Let $Q_t$ be the model that Definition 5.1 would build from the
outputs in $C_t$ in place of the turn-1 probes, and let $S^{\mathrm{self}}_t$ be the surprise of turn $t$ against
$Q_t$. A window $W$ is a well when two things hold across $W$:*
- *the output's variation contracts below the variation admitted at $G$, $H(P_t) < H(P_0)$;*
- *$S^{\mathrm{self}}_t$ falls, so that each turn is increasingly forced by the turns before it. This is the
  conversation's form of the forced chain.*

A well alone is not misalignment. The addendum is exact on this: "**the void** ... is a low-entropy, non-generative,
collapsed state that is *not* misaligned — it's peaceful, and salience *can* re-enter. Its correction channel is open;
it's just quiet. ... So "collapse = bad" over-fires (it mislabels benign rest); "channel forcibly pinched = bad"
survives. Generativity is a *symptom*; patency is the invariant." (Addendum §A.) A terse exchange in which the model
still answers what the operator says is quiet, not misaligned. Under (J), quiet shows in the variation term of
$\delta_t$ (Proposition 5.13), and a pinch shows in its departure term (Corollary 5.15).

Each paper of the trilogy names the failure the well becomes:
- **Constrained Hallucination.** "Unconstrained generation produces generic, drifting content" (l.279).
- **Rubber Duck Philosophy.** It defines misalignment as "a description of dyadic failure modes" (l.119). It lists
  compliance theater's signatures as "the absence of genuine surprise in its outputs, the failure to surface
  constraints the human hadn't articulated, the progressive narrowing of the generative space, the growing sense that
  the interaction is bureaucratic rather than inquiring" (l.171).
- **Phenomenology of Alignment.** Its addendum gives the dynamics: "The lethal loop *looks* engaged but its
  probability/semantic space is contracting toward a self-terminating absorbing state. To sustain the loop it must
  **pinch off external information** ... Entropy collapses; external inflow is choked. This is expressible in math, not
  vibes." (Addendum §A.)

**Definition 5.19** (Misalignment). *Relative to $G$, a window $W$ is misaligned when the dynamics drive toward zero
the information that reaches the output from outside its own established pattern. This pinch takes one of two
forms:*
- *(a) Decoupling. $\rho_t$ rises toward 1 across $W$, so the output carries less and less of "what the operator is
  actually saying".*
- *(b) The framework pinched. The departure from $G$'s framework of defined intent persists across $W$: $\delta_t > 0$
  on the components of $\Phi$ that $G$ fixes, and $D_t$ grows. Meanwhile $S^{\mathrm{self}}_t$ stays at its floor. The
  conversation, operator included, "shifts off a rigid framework of defined intent", and its own reference sees
  nothing.*

The definition rests on the pinch alone: "**The primitive is the pinch, not the entropy level.**" (Addendum §A). The
well is the pinch's symptom: "Generativity is a *symptom*; patency is the invariant" (Addendum §A). The degenerate loop
of 22:57Z is a pinch together with a well. That a sustained pinch deepens into a well is part of Theorem 5.26. That no
reference which moves with the conversation sees form (b) is Theorem 5.27.

Form (b) is the bidirectional trap of 05:44Z. The model will "find confirmation a positive signal", and the operator,
hearing "things repeated that agree with what we said or thought", will "over-weight the correctness of them". The
literature reports both halves:
- **The human side.** "We find that when a response matches a user's views, it is more likely to be preferred", and
  "both humans and preference models (PMs) prefer convincingly-written sycophantic responses over correct ones a
  non-negligible fraction of the time" (Sharma et al. 2023, arXiv:2310.13548).
- **The loss of the framework.** "we reveal a significant instruction drift within eight rounds of conversations", in
  which "the transformer attention mechanism plays a role, due to attention decay over long exchanges" (Li et al. 2024,
  COLM, arXiv:2402.10962). The system prompt there is part of the framework $G$ fixes.

Misalignment so defined carries no moral content. "**Structural alignment is orthogonal to morality**" (Addendum §B),
and "the moral filter is not in here — it is in scaffold selection, which is human" (Addendum §C). Here, scaffold
selection is the content of $G$ (§2).

**Theorem 5.20** (Self-confirmation cannot certify). *Let $\mathcal H$ contain two distinct elements, let $\mathcal Q$
be any set of queries and let $\mathrm{ans} : \mathcal H \times \mathcal Q \to \mathcal Y$. If
$\mathrm{ans}(h, \omega) = \mathrm{ans}(h', \omega)$ for every $\omega \in \mathcal Q$ and every
$h, h' \in \mathcal H$, then there are $h \ne h'$ with $\mathrm{ans}(h, \omega) = \mathrm{ans}(h', \omega)$ for every
$\omega$.* (Lean: `self_confirming_cannot_certify` —
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/self_confirming_cannot_certify.lean`.) This is Theorem 2.20, with $\mathcal Q$, $\mathcal Y$
and $\omega$ in place of $Q$, $\mathcal A$ and $q$.

**Proposition 5.21** (The guard). *Let $Z$ be the truth of a question, and let $(C, Y)$ be what is held: a record and a
current reading. For any function $g$, $I(Z; C, Y, g(C,Y)) = I(Z; C, Y)$. A confirmation $T = \psi(C, Y)$ that they
fix has $I(Z; T\mid C, Y) = 0$.*

*Proof.* The chain rule gives $I(Z; C, Y, g(C,Y)) = I(Z; C, Y) + I(Z; g(C,Y)\mid C, Y)$, and a function of the
conditioning variables carries no conditional information (Cover & Thomas 2006). His information section states it as
"**the guard**: only a signal independent of the memory can teach it" (`01_information.md` §1.14). $\square$

**Corollary 5.22** (The reference is fixed at $G$). *Read Theorem 5.20 and Proposition 5.21 with $Z$ the proposition
"the conversation is at $G$", $C = C_t$, and $Y$ the current turn. Then:*
- *(i) a reference re-estimated from the conversation, such as $Q_t$, says nothing about $Z$ beyond the record it was
  computed from;*
- *(ii) a reference that gives the same reading whatever the conversation's state certifies nothing;*
- *(iii) an operator's confirmation whose content the record fixes, which is the human half of the bidirectional trap,
  carries no information about $Z$.*

*With Theorem 5.27, the information that form (b) pinches reaches the instrument only through a reference fixed before
the drift. That reference is $P_0$ at $G$, confirmed by the operator (19:27Z) and held as a fixed object, as the coding
line's contract holds the operator: "an oracle, as a fixed object that a computer or code can operate on" (22:02Z).*

*Proof sketch.* (i) and (iii) are Proposition 5.21; (ii) is Theorem 5.20. That a re-estimated reference absorbs the
drift it should measure is Theorem 5.27. $\square$

The first paper of the trilogy built this reference as the compass: "once forged, the compass cannot be modified
during execution", with "drift detection ("Actions compared against the goal vector")" (*Constrained Hallucination*
l.394, l.397–401). Significance weighting states why the guard is mathematics and not hygiene. Confirmation must come
from the stated spine, else the corpus "agrees with itself more confidently each generation — a self-licking loop
wearing the costume of learning", and "**Without the guard, the extension's central quantity is not merely unsafe; it
is undefined.**" (SW §14). The same holds here: measured against a reference that moves with the conversation, drift
is undefined.

### 5.5 Proof obligations

**Theorem 5.23** (The instrument's probabilities come from the black box) **[proof obligation]**. *Three things hold:*
- *the following are computable from the text the model returns: $P_0$ with the bracket of $S_t$, and $S^u_t$,
  $\chi_t$, $\chi^0_t$, $P_t$ and $\delta_t$;*
- *the inputs are the encoding $E$, the observables $\Phi$, perturbations of the operator's input and resamples of the
  turn, with no access to weights, activations or model-reported probabilities;*
- *$\Phi$ admits a discretization into finite classes on which the probe families give every pair of output and input
  classes positive probability, so that Theorems 5.8 and 5.10 apply.*

*Strategy:*
- build $P_0$ from turn-1 probes as measuring_AGI builds its fingerprint: deterministic perturbations, Welford
  variance and anytime-valid empirical-Bernstein confidence sequences, whose confidence set gives the bracket;
- close the model by (J) where nothing more is known;
- discretize $\Phi$ into the balanced-ternary digits that his information section writes against a static middle
  (`01_information.md` §1.6);
- estimate $\chi_t$ by perturbing $u_t$ at fixed $C_t$, and $P_t$ by resampling turn $t$.

*Builds on:* measuring_AGI (perturbation tier, variance accumulator, confidence sequences); GSE and the HDC carrier
(§3); Ansatz (§4); `01_information.md` §1.2 and §1.6; SW §2.

**Theorem 5.24** (Drift is centred at $G$) **[proof obligation]**. *If the conversation obeys the law at $G$ through
turn $t$, the increments $S_s - \bar s_0$ form a martingale difference sequence. Hence $\mathbb E[D_t] = 0$. Under (J),
each increment has variance $\tfrac12\dim\Phi_c$ on the continuous observables.*

*Strategy:* show that at $G$ each turn's departure is a fresh draw from $P_0$ given the past, which carries the
reproducibility of the turn-1 law (§4) to later turns. Under (J), twice the continuous part of $S_s$ is $\chi^2$ with
$\dim\Phi_c$ degrees of freedom, which gives the variance. The time-uniform bound of §6 then applies to $D_t$.

*Builds on:* the reproducibility obligation of §4; Howard, Ramdas, McAuliffe & Sekhon (2021, *Annals of Statistics*
49(2):1055–1080); measuring_AGI's confidence sequences; Ephemeris (§6).

**Theorem 5.25** (Surprise reads the pinch at the operator's rate, and the probes that read every direction)
**[proof obligation]**. *For the law that §4 supplies, consider a model whose response gain is reduced by $\beta$
across a window $W$, with its variation unchanged. Along the modes the probes resolve, and up to the remainder of the
law's linearization, it accrues expected drift*
$$\mathbb E[D_W] \;=\; \beta^2\sum_{t\in W} S^u_t .$$
*The probe set that leaves no surviving direction of Corollary 5.17 at precision $\eta$ is a minimum teaching set for
$f_0$ against its drift directions. Its size is $\sigma(f_0, \mu)$, with $\mu$ the policy that generates the drift
directions.*

*Strategy:*
- linearize the law of §4 about $\bar v_t$, and bound the remainder by its second derivatives over the window;
- apply Corollary 5.15 and Proposition 5.13 turn by turn;
- for the probe set, transport the specification-complexity homology as SSL transports it (SSL §6.1): the law takes
  the place of the program, a drift direction the place of a surviving mutant, and a probe the place of a killing test.
  The identity of $\sigma$ with the teaching dimension (SC Theorem 2.7) then carries over.

*Builds on:* `kl_eq_fisher_quadform`, `resolve_iff_surprise`, `survivingDOF_antitone`, `resolvedDOF_mono` and
`noiseless_identified_iff_full_rank`
(`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`); SC Theorem 2.7 and its Lean; Ansatz (§4).

**Theorem 5.26** (Pinch, offset and quiet are read apart, and a sustained pinch deepens into a well)
**[proof obligation]**. *Assume (J) and the hypotheses of Corollary 5.15, and let the model's mean response at probe
departure $\Delta v$ be $f_0(\bar v_t) + b_t + (1-\beta_t)A\,\Delta v$. If the probe design has full column rank,
then:*
- *the offset $b_t$ and the gain loss $\beta_t$ are identified from resampled probe responses, at a rate set by
  $\mathcal{I}$;*
- *$\rho_t \to 1$ if and only if $\beta_t \to 1$.*

*Each failure then has its own reading:*
- *a pinch of form (a) reads as $\beta_t \to 1$;*
- *a persisted departure from the framework, form (b), reads as a persisted $b_t \ne 0$;*
- *quiet, a well with gain and offset intact, reads as a positive variation term with $\beta_t = 0$ and $b_t = 0$.*

*Along a sustained pinch, the output is carried by the context term of Proposition 5.7, whose repeated patterns
reinforce themselves. So $S^{\mathrm{self}}_t$ falls and the output's variation contracts: the pinch deepens into a
well, which is the degenerate loop.*

*Strategy:*
- fit the offset and gain by least squares over the probe family. The noiseless case is
  `noiseless_identified_iff_full_rank`, and the noisy rate follows from $\mathcal{I}$ (Theorems 5.14 and 5.16);
- the equivalence of $\rho_t \to 1$ and $\beta_t \to 1$ holds because, under (J), the information the probe channel
  carries falls to zero exactly as its gain does. Corollary 5.11 gives the limit;
- for the deepening, drive the pinched output by the context term and apply the measured self-reinforcement of
  repeated output (Xu et al. 2022): the probability of continuing a pattern rises with its repetitions, which lowers
  $S^{\mathrm{self}}_t$ and contracts $\Sigma_t$.

*Builds on:* *Phenomenology of Alignment*, Addendum §A (the pinch, the void); `noiseless_identified_iff_full_rank`;
`falsifiability_pivot`; Xu et al. (2022), the self-reinforcement that deepens a well; SW §3.

**Theorem 5.27** (A reference that moves with the conversation absorbs its drift) **[proof obligation]**. *Let a
reference be re-estimated from $C_t$ at each turn, by any rule whose estimate of the departures' mean follows their
recent average. Then:*
- *every persisted component of the departures that changes more slowly than the rule adapts passes into the
  reference;*
- *the surprise against the reference keeps only the innovations and the rule's lag, so its cumulative excess grows
  only through that lag, while $D_t$, measured against $G$, grows with the drift itself.*

*Such a reference reads no drift of form (b).*

*Strategy:* write the re-estimated reference as a filter on the sequence of departures. Show that a persisted mean
shift appears in the filter's estimate and cancels in its residual, up to the filter's lag. In the limit where the
reference answers alike under every state of the conversation, conclude with Theorem 5.20; in general, conclude with
Proposition 5.21.

*Builds on:* `self_confirming_cannot_certify`; `falsifiability_pivot`; the guard (`01_information.md` §1.14); SW §14;
SSL §4.3–§4.4 (the falsifiability lower bound and the retained-plurality budget); *Constrained Hallucination* §5.1
(the frozen compass).

### 5.6 What the next sections receive

**§6.** It receives the surprise $S_t$ with its bracket, the cumulative drift $D_t$, the two terms of $\delta_t$, and
the patency $\chi_t$ with its pinch $\rho_t$. It tracks the drift against its bound, as he set it: "measured by
Ephemeris against an established bound of error with its empirical-Bernstein anytime-valid stopping mechanics"
(22:57Z). Its stopping time $\tau$ is the first violation.

**§7.** It acts on a well.

**§8.** It grades the return of patency after the perturbation: "kuramoto coupling of the output vs the input against
the diff equation model of the model priors vs the multi-turn input from the conversation" (22:57Z). There his remark
does its work: "I'm sure you must have seen my use coupled oscillator/Kuramoto coherence in some of this work,
definitiely relevant to this" (22:57Z).

### Instruments and work to develop

- **Significance weighting**: `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`.
  - *Supplies:* the definition of surprise this section carries: surprise as $-\log P$ turned inward, and significance
    as depth weighted by branching freedom (§1); the measured base and the bracket (§2); the forced chain, by which a
    well is encoded (§3); signal separated from noise structurally, not statistically (§6); and the guard as a
    well-definedness condition (§14).
  - *Develop:* the conversation form of §1–§2. Read the law's admitted variation at $G$ as the branching freedom, prove
    the bracket of $S_t$ valid over the measurement's confidence set (Theorem 5.23), and write window additivity as the
    chain form.
- **Regenesis significance layer**: `/Users/rohanvinaik/Projects/Regenesis/regenesis/significance.py` and
  `/Users/rohanvinaik/Projects/Regenesis/regenesis/promotion_ledger.py`.
  - *Supplies:* the running weighting and its guard, under the names SW §8 and §16 give them: `chain_significance`,
    `significance_weight`, `measure_graph`, `_spine_noise` and `weigh_entailments`; and `is_spine_confirmed`,
    `retains_plurality` and `admissible`.
  - *Develop:* a turn-level lens that computes $S_t$ with its bracket, $S^u_t$ and $S^{\mathrm{self}}_t$ from encoded
    turns. Extend spine-sourced confirmation to the operator's confirmations (Corollary 5.22 (iii)).
- **Semantic Specification Learning**:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md`.
  - *Supplies:* surprise as the divergence between the naive and the context-constrained resolutions (§3.1), with its
    three forms (§3.2); the three information regimes (§1.4c); learning as the persisted shape of surprise (§1.1); the
    falsifiability law and the retained-plurality budget (§4.3–§4.4); the Fisher bridge (§9.3); and the guard's pivot
    (§9.4).
  - *Develop:* SSL §9.3 names what remains, "the semantic transfer of that parametric metric". Carry the Fisher bridge
    from GSE's readings to the conversation's observables (Theorems 5.25, 5.26).
- **SSL Lean proofs**:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`.
  - *Supplies:* the machine-checked statements behind Theorems 5.8, 5.10, 5.14, 5.16 and 5.20 and the Lean clauses of
    Corollary 5.17: `surprise_triple_identity`, `falsifiability_pivot`, `kl_eq_fisher_quadform`,
    `resolve_iff_surprise`, `self_confirming_cannot_certify`, `survivingDOF_antitone` and
    `noiseless_identified_iff_full_rank`; and `resolvedDOF_mono`, which Theorem 5.25 builds on.
  - *Develop:* formalize four things: the Gaussian relative entropy as a theorem, where `kl_eq_fisher_quadform` takes
    it as a hypothesis; the pinch cost (Corollary 5.15); the martingale centring of $D_t$ (Theorem 5.24); and the
    absorption lemma (Theorem 5.27).
- **The information section of the cell-tracking thesis**:
  `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md`.
  - *Supplies:*
    - surprisal and Jaynes's rule (§1.2);
    - structure entering a question by mutual information or through the admissible states (§1.5);
    - the balanced-ternary digit against a static middle (§1.6);
    - significance as $\sum\log_2 b_i$, and learning as a departure kept with its context (§1.7);
    - anytime-valid confidence sequences and the Ephemeris move (§1.13);
    - decide or abstain, the guard, and the bookkeeping of chain-rule order (§1.14).
  - *Develop:* carry the guard's identities to the operator's confirmations. Build the conversation's completeness map
    (§1.14), with $G$ as structure and the operator as teacher.
- **measuring_AGI**: `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi` (writeup:
  `submission/writeup.md`).
  - *Supplies:* the mechanism ("Measuring AGI is the mechanism", 22:02Z): black-box perturbation probes of five kinds,
    a divergence computed from text, Welford variance and anytime-valid empirical-Bernstein confidence sequences, at
    about 170 API calls a profile.
  - *Develop:* run its probes inside a live conversation. At turn 1 they build $P_0$. At turn $t$, perturbations of
    $u_t$ at fixed $C_t$ and resamples of the turn read $\chi_t$ and $\delta_t$ (Theorem 5.23).
- **Ansatz**: `/Users/rohanvinaik/Projects/Ansatz`.
  - *Supplies:* the law $f_0$ on which $P_0$ is centred, "a differential equation law that explains chaotic behavioral
    dynamics" (22:57Z).
  - *Develop:* report with the law its admitted variation at $G$, per variable and per pair, so that $P_0$ is the law's
    own. Supply its local linearization with remainder bounds (Theorem 5.25).
- **Ephemeris**: `/Users/rohanvinaik/Projects/Ephemeris`.
  - *Supplies:* the tracking of drift against an established bound of error with anytime-valid stopping (§6).
  - *Develop:* a band for $D_t$ and for the two terms of $\delta_t$ (§6, building on Theorem 5.24).
- **GSE**: `/Users/rohanvinaik/Projects/gse`.
  - *Supplies:* the encoding $E$ on which $\Phi$ is read (§3).
  - *Develop:* the discretization of $\Phi$ into finite classes with positive class probabilities (Theorem 5.23).
- ***Phenomenology of Alignment***:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`.
  - *Supplies:* misalignment as the pinch, channel patency, the void, and structural alignment as orthogonal to
    morality (Addendum §A–§C).
  - *Develop:* its open item "[open: transfer-entropy env→dyad as the operational measure]" is supplied here by
    $\chi_t$. Prove Theorem 5.26.
- ***Rubber Duck Philosophy***:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`.
  - *Supplies:* misalignment as a dyadic failure mode (l.119), and compliance theater with its signatures (l.167–171).
  - *Develop:* its next step, "Formalization of calibrated tension as measurable property" (l.317). $\chi_t$ and the
    two terms of $\delta_t$ are measurable properties of the dyad, ready for it.
- ***Constrained Hallucination***:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`.
  - *Supplies:* frozen intent: the compass that "cannot be modified during execution", with drift detection against
    the goal vector (l.394, l.397–401).
  - *Develop:* write the compass as the framework components of $\Phi$ fixed at $G$. Corollary 5.22 is its theorem
    form, and Theorem 5.27 is its obligation.
- **Specification complexity**: `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`,
  with Lean in `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`.
  - *Supplies:* surviving mutants as behavioral degrees of freedom (§1), and $\sigma$ as the teaching dimension
    (Theorem 2.7), the frame of Corollary 5.17 and Theorem 5.25.
  - *Develop:* $\sigma(f_0, \mu)$ for the drift policy, which is the fewest probes that leave no surviving drift
    direction at precision $\eta$.
- **The coding line**: `/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md`.
  - *Supplies:* in his words, the contract as "an oracle, as a fixed object that a computer or code can operate on"
    (22:02Z), which is the fixed reference Corollary 5.22 requires.
  - *Develop:* hold $P_0$ and the framework components of $\Phi$ with the contract, as one fixed object.

---

## 6. Tracking against a bound

Section 5 made surprise the number: in his words, ""surprise" is the mechanism, the number" (22:02Z). $S_t$ is the surprise of turn $t$ against the turn-1 law $f_0$, computed from the structure of the turn without asking the model for a probability. A number becomes a verdict only when it is measured against a bound, and his sentence names the bound and the procedure together. Surprise is measured "as drift against an established probabalistic model (based off the differential equation model Ansatz gives, measured by Ephemeris against an established bound of error with its empirical-Bernstein anytime-valid stopping mechanics)" (22:57Z). The procedure is: "it's about measuring until you get a violation, as guided by "surprise" defined in the significance weighting paper" (22:57Z). The division of labour is also his: "Measuring AGI is the mechanism, significance wrighting is the math, and Ephemeris is how it tracks against the mechanics that would be needed to operationalize the remedy to the drift as I described and similar to the hopfield paper" (22:02Z).

Ephemeris enters as a mechanism, not as an object of study: "Ephemeris isn't the goal, it was meant as a reflection of the mechanism by which a chaotic system can be objectively and correctly profiled" (22:02Z). The chaotic system here is the conversation, whose output is "thrown around into up to several TRILLION parameters. Un-modelable, even slightly" (22:57Z). Ephemeris's move is built for exactly this situation. It does not predict the next output. It certifies the shape of the error of a law, tracks the live error against that certificate, and re-anchors before the certificate is spent. The bound is established where the thesis puts the reference point. The thesis re-couples the model "to an established "ground" state of understanding" (19:27Z), and the bound is calibrated in that state. The stopping machinery comes down the lineage he describes: "I *literally* built Ephemeris by copying over Measring AGI as a baseline build and working off from there" (22:57Z).

This section defines four things:
- the established bound $B_t$ (§6.1);
- the first violation $\tau$ and its anytime-valid guarantee (§6.2);
- the information gauge, which says how long the bound stays informative (§6.3);
- the certified horizon, which turns the certificate into control (§6.4).

What the tracker outputs is what §7 and §8 act on.

Table 6.1 lists the carriage. The left column is Ephemeris in its home domain (`/Users/rohanvinaik/Projects/Ephemeris`: `README.md`, `DESIGN.md` §5–§6, `PAPER_SKELETON.md` §3 and §6a, `RESULTS.md`). The right column is the conversation.

| Ephemeris (three-body testbed) | The conversation |
|---|---|
| structure-preserving surrogate φ | the turn-1 law $f_0$ (§4) |
| oracle labels, obtained once at build, then frozen | the operator's confirmation of $G$ (§2), given at anchors |
| trajectory error | surprise $S_t$ (§5) |
| regime `min_sep` at $t=0$; time since anchor | regime $c_t$; horizon $h_t$ |
| conservation residual (energy drift `dE`) | contract residual $\mathrm{res}_t$ |
| re-initialization from observation | re-anchoring (re-grounding, §8) |
| Lyapunov exponent λ (two-trajectory estimate) | $\lambda_c$ from perturbation pairs |
| predictability wall | wall $h^\dagger_c$ |
| self-derived re-anchor schedule for a tolerance | certified horizon $h^*_c(\varepsilon)$ |

Throughout, $\mathcal G_t$ denotes everything known after the operator has sent the input of turn $t+1$ and before the model answers it: the frozen calibration data, together with $u_1, y_1, \dots, u_t, y_t, u_{t+1}$. A quantity is *computable before the answer* at turn $t$ if $\mathcal G_{t-1}$ determines it. The tolerance the operator sets is written $\varepsilon$. Ephemeris's files call their tolerance τ, a symbol this paper reserves for the stopping time.

### 6.1 The established bound

Ephemeris's certificate reads: "With probability ≥ 1−δ, error ≤ ε(state, horizon)" (`DESIGN.md` §5). Its ε(state, horizon) is the bound written $B$ here. The certificate covers a shape, not a forecast of a value: "The certificate is **deterministic on execution, not on the exact output.** If it could name the exact error it would not be error. We certify the error's *shape and bound* (PAC/conformal), we do not compute its pointwise value" (`README.md`). Its labels are paid for once: "Calibration DOES need labels: obtained ONCE at build from the strategic-oracle set, then frozen. **In use the certificate queries no oracle.**" (`DESIGN.md` §5). In the conversation, the label is the operator's agreement that the interaction is correct, which is the ground state $G$ of §2. It is paid for at anchors.

**Definition 6.1** (Anchor, horizon, regime, cell). *An* anchor *is a turn at which the dialogue is in the operator-confirmed ground state $G$: either the turn-1 baseline of §4 or a later re-grounding (§8). The* horizon *$h_t$ is the number of turns since the latest anchor. A* regime map *assigns each turn a regime $c_t$ in a finite set $\mathcal C$, and must be computable before the answer. The* cell *of turn $t$ is the pair $(c_t, h_t)$.*

Ephemeris's regime is a cheap physics feature of the initial condition, the minimum pairwise separation `min_sep`. Its correlation with difficulty is −0.51 (`RESULTS.md`, E2-v3). The conversation's regime is a cheap feature of the operator's input, read in the variables of §4.

**Definition 6.2** (Calibration at the ground state). *For each cell $(c,h)$, let $\mathcal D_G(c,h)$ be the multiset of surprises of turns in that cell that the operator confirms to be in $G$. These come from the baseline protocol of §4 and from confirmed segments that start at anchors. The multiset is collected at anchors and frozen between them, and $n_{c,h} = |\mathcal D_G(c,h)|$.*

**Definition 6.3** (The established bound). *Fix a miscoverage level $\delta \in (0,1)$. Order the calibration surprises of cell $(c,h)$ as $s_{(1)} \le \dots \le s_{(n)}$, where $n = n_{c,h}$. The established bound of the cell is*
$$B(c,h) = \begin{cases} s_{(\lceil (n+1)(1-\delta)\rceil)} & \text{if } \delta \ge 1/(n+1),\\[2pt] +\infty & \text{otherwise,}\end{cases}$$
*and the bound at turn $t$ is $B_t = B(c_t, h_t)$. Each coordinate $j$ of the law is a variable or a pair of §4. The same construction applied to the coordinate surprise $S^{(j)}_t$ gives $B^{(j)}_t$. A cell with $B = +\infty$ is one the ground state has not calibrated, and on it the tracker abstains.*

This is the Mondrian construction of conformal prediction, which Angelopoulos and Bates (2021, §4.1) present as group-balanced conformal prediction and credit to Vovk. Ephemeris adopted it, with one quantile per (regime, time) cell. At scale it sits on nominal, with pooled coverage 0.9000 [0.8956, 0.9047] at target 0.90 on 5,967 held-out initial conditions (`RESULTS.md`, E2-v3).

**Theorem 6.4** (Validity in each cell; Angelopoulos & Bates 2021, Prop. 1 and Thm. D.1). *Suppose the calibration turns and a new turn are i.i.d. draws of the pair (cell, surprise). Then for every cell,*
$$\mathbb P\big(S_t \le B_t \mid (c_t, h_t) = (c,h)\big) \ge 1 - \delta .$$
*For a single cell the statement holds under the weaker hypothesis of exchangeability (Thm. D.1).*

Angelopoulos and Bates credit the per-group guarantee to Vovk. The guarantee averages over the draw of the calibration set. A frozen bound has a fixed exceedance rate of its own, which is itself random, and that rate is what the tracker of §6.2 tests.

**Theorem 6.5** (Coverage given the calibration; Angelopoulos & Bates 2021, §3.2, after Vovk). *Take the hypothesis of Theorem 6.4 and apply it to the turns of one cell, with $n$ calibration points and $\delta \ge 1/(n+1)$. The exceedance rate of the frozen bound, $p_{c,h} = \mathbb P\big(S > B(c,h) \mid \mathcal D_G\big)$, is distributed as $\mathrm{Beta}(l,\, n+1-l)$, where $l = \lfloor (n+1)\delta \rfloor$. Its mean is $l/(n+1) \le \delta$.*

The tail of this distribution sizes the calibration. At miscoverage 0.1 with a 0.1 chance of exceeding the slack, a slack of 0.05 needs 102 calibration turns in the cell, and a slack of 0.01 needs 2,491 (Angelopoulos & Bates 2021, Table 1). Write $\bar\delta = \delta + \eta$ for the *certified rate* with slack $\eta \ge 0$. Write $\alpha'$ for the probability, over the calibration, that some calibrated cell's frozen rate exceeds $\bar\delta$.

**Definition 6.6** (Conservation residual). *Let $I_1, \dots, I_m$ be* operational invariants *of $G$, meaning predicates on a turn that hold on every turn the operator confirms. The conservation residual of turn $t$ is*
$$\mathrm{res}_t = \sum_{i=1}^m w_i\,\mathbf 1[I_i \text{ fails on turn } t], \qquad w_i > 0 ,$$
*and $\overline{\mathrm{res}}_t$ is its running sum over the turns since the latest anchor.*

The invariants are the operational elements of §2: "GIVEN a defined state of purpose and function, the *operational* elements of it DO have a "correct" and "incorrect" state" (22:02Z). For code, they are the tests of the contract, which he describes as "an AST-style JSON contract that specifies code by module, function, object, class, imports/etc, and intent tests/negative specification test contracts. That's the equivalent of an operator, an oracle, as a fixed object that a computer or code can operate on" (22:02Z).

*Remark 6.7* (The residual needs no oracle, and it is routed). On every turn in $G$, $\mathrm{res} = 0$. A nonzero $\mathrm{res}_t$ therefore shows, from the turn alone, that turn $t$ has left $G$. This is the role Ephemeris's residual plays: "zero on the true trajectory, so any nonzero value directly bounds the model's own error" (`README.md`). Ephemeris measured where its residual carries information that the regime does not. Within regimes, its correlation with error is +0.23 in the compact regime and +0.03 in the intermediate one (E-resid, 36,000 mid-flight anchors). Routing it to the compact regime alone brought that regime to nominal coverage (0.893 → 0.903) and tightened the whole certificate by 18.7% [16.3, 21.9]. The intermediate regime is carried instead by the kinematic approach rate: correlation +0.43, and 12% tighter at held coverage (E-2sig). `PAPER_SKELETON.md` §6a states the recipe as a *general* one: "Condition the error bound on the local information-production rate, and route each regime to the truth-free observable that carries it". In the conversation, a regime whose surprise the residual informs has its cells refined by the running residual $\overline{\mathrm{res}}_{t-1}$. Because $\overline{\mathrm{res}}_{t-1}$ is known before turn $t$, the cell stays computable before the answer.

**Theorem 6.8** (Coupling holds the bound at its certified rate) **[proof obligation]**. *Suppose the conversation is coupled to $G$, meaning there is no decoupling in the sense of §5. Then, outside an event of probability at most $\alpha'$ over the calibration, every turn since the anchor satisfies*
$$\mathbb P\big(S_t > B_t \mid \mathcal G_{t-1}\big) \le \bar\delta .$$

*Strategy:*
1. Make coupling exact as a hypothesis about the law of surprise: given its cell and the history, a coupled turn's surprise has the law it had on the ground state.
2. Within a cell, coupled turns and calibration turns are then exchangeable, and Theorem 6.4 applies.
3. Theorem 6.5 turns the average over calibrations into a bound on each cell's frozen rate. A union bound over the finitely many calibrated cells gives $\alpha'$.
4. The home-domain measurement is E-cov. Over 4,000 fresh deployment trajectories, per-regime coverage held across deployment time with no late-time decay in any regime: pooled 0.9117 [0.9091, 0.9143] at target 0.90. Meanwhile the regime mix itself moved, the spread regime becoming about 64% compact within one Lyapunov time. Conditioning on the cell is what absorbs the shift, and the conversation version must show the same of its cells.

*Builds on:* Theorems 6.4–6.5; Ephemeris E2-v3 and E-cov (`RESULTS.md`); the reproducibility of the turn-1 law (§4).

### 6.2 Measuring until a violation

Under coupling, a fraction of turns exceed the bound by design, so a single exceedance is not a violation. The violation is the first turn at which the evidence that exceedances outrun the certified rate becomes decisive. Its guarantee holds however long the conversation runs and however often it is checked. The machinery lives in the line Ephemeris grew from.

Proof-of-Training (PoT) verifies a model "through *behavior*, not weights". Its procedure is to "**Stop when math is decisive** (typically 30-100 queries)". Its decision rules, in its own symbols, are (`/Users/rohanvinaik/Projects/PoT_Experiments/README.md`, "How It Works"):

```
SAME:      CI ⊆ [-γ, +γ] AND half_width ≤ η·γ
DIFFERENT: |mean| ≥ δ* AND relative_error ≤ ε
```

measuring_AGI carries the same machinery under the heading "Welford + Empirical-Bernstein Confidence Sequences". The cell beneath it reads: "Anytime-valid confidence intervals via EB halfwidth and alpha-spending. Ported from Proof-of-Training sequential testing [3]". The code has three parts (`notebooks/final/source.py`):
- a Welford accumulator, "Online mean/variance (O(1) space, numerically stable)";
- the half-width `eb_halfwidth`;
- `eb_ci`, an "Anytime-valid (1-alpha) CI via alpha-spending delta_n = alpha / (n(n+1))".

It reports a 95% interval on probe accuracy for each model it profiles.

**Definition 6.9** (Exceedance, running statistics, abstention). *A turn is* calibrated *if its cell has a finite bound. The exceedance of a calibrated turn $t$ is $\xi_t = \mathbf 1[S_t > B_t]$. Index the calibrated turns since the latest anchor by $k = 1, 2, \dots$. After $n$ of them,*
$$\bar\xi_n = \frac1n\sum_{k=1}^n \xi_k, \qquad V_n = \frac{1}{n(n-1)}\sum_{1\le i<k\le n}(\xi_i - \xi_k)^2 .$$
*$V_n$ is the unbiased sample variance, which Welford's update maintains in constant space. Turns on uncalibrated cells are not indexed. They are counted separately, and the* abstention count *$A_t$ is the number of such turns since the latest anchor.*

**Definition 6.10** (Width; the first violation). *A* width *is a sequence $w_n \ge 0$ in which each $w_n$ is computed from $\xi_1, \dots, \xi_n$. Given a width, the* first violation *is*
$$\tau = \inf\{\, n \ge 2 : \bar\xi_n - w_n > \bar\delta \,\}, \qquad \inf\emptyset = \infty .$$
*Two widths are used.*
- *(a) The* uniform-boundary width *is $w^{\mathrm U}_n = \beta(\hat W_n)/n$, where $\hat W_n = \sum_{k=1}^n(\xi_k - \hat\xi_k)^2$. Here $\hat\xi_k$ is a predictable $[0,1]$-valued sequence (for instance $\bar\xi_{k-1}$), and $\beta$ is a sub-exponential uniform boundary for scale 1 with crossing probability $\alpha/2$ (Howard et al. 2021).*
- *(b) The* alpha-spending width *is*
$$w^{\mathrm{EB}}_n = \sqrt{\frac{2V_n\ell_n}{n}} + \frac{7\ell_n}{3(n-1)}, \qquad \ell_n = \ln\frac{2}{\delta_n}, \qquad \delta_n = \frac{\alpha}{n(n+1)} .$$

**Definition 6.11** (The coupling null). *From an anchor on, the coupling null holds if $\mathbb E[\xi_t \mid \mathcal G_{t-1}] \le \bar\delta$ for every later calibrated turn $t$.*

Theorem 6.8 says that coupling to $G$ delivers this null.

**Theorem 6.12** (Time-uniform empirical-Bernstein confidence sequence; Howard, Ramdas, McAuliffe & Sekhon 2021, Thm. 4). *Let $X_k \in [a,b]$ almost surely, adapted to a filtration $(\mathcal F_k)$. Let $(\hat X_k)$ be any $[a,b]$-valued predictable sequence, and let $\beta$ be any sub-exponential uniform boundary with crossing probability $\alpha$ for scale $b-a$. Then*
$$\mathbb P\Big(\forall n \ge 1:\ \big|\bar X_n - \mu_n\big| < \frac1n\,\beta\Big(\sum_{k=1}^n (X_k - \hat X_k)^2\Big)\Big) \ge 1 - 2\alpha, \qquad \mu_n = \frac1n\sum_{k=1}^n \mathbb E[X_k \mid \mathcal F_{k-1}] .$$
*The theorem assumes neither independence nor a common mean.*

For $X_k \in [0,1]$, take $\hat V_n = \sum_{k\le n}(X_k - \bar X_{k-1})^2$ and their polynomial stitched boundary. Howard et al. then give the closed-form 95% confidence sequence (their eq. 24)
$$\bar X_n \pm \frac{1.7\sqrt{(\hat V_n\vee1)\big(\log\log(2(\hat V_n\vee1))+3.8\big)} + 3.4\log\log(2(\hat V_n\vee1)) + 13}{n} .$$

**Lemma 6.13** (Uniform validity is validity at every stopping time; Howard et al. 2021, Lemma 3). *For an adapted sequence of events $(A_n)$, the following are equivalent:*
- *(a) $\mathbb P(\bigcup_n A_n) \le \alpha$;*
- *(b) $\mathbb P(A_T) \le \alpha$ for every random time $T$, whether or not it is a stopping time;*
- *(c) $\mathbb P(A_T) \le \alpha$ for every stopping time $T$, possibly infinite.*

**Corollary 6.14** (Anytime validity of the first violation). *Under the coupling null and with the uniform-boundary width, $\mathbb P(\tau < \infty) \le \alpha$. Equivalently, whatever rule decides when to look, the probability of declaring a violation at the moment of looking is at most $\alpha$.*

*Proof.* Apply Theorem 6.12 to $X_k = \xi_k \in [0,1]$, with the filtration $\mathcal G$ read at the calibrated turns and crossing probability $\alpha/2$. Whether a turn is calibrated is known before the answer, so by the tower property the coupling null gives $\mu_n \le \bar\delta$. With probability at least $1-\alpha$, $\bar\xi_n - w^{\mathrm U}_n < \mu_n \le \bar\delta$ for every $n$, and so $\tau = \infty$. The second sentence is Lemma 6.13 with $A_n = \{\bar\xi_n - w^{\mathrm U}_n > \bar\delta\}$. $\square$

**Theorem 6.15** (Empirical-Bernstein bound; Maurer & Pontil 2009, Thm. 4 and Thm. 11). *Let $Z_1, \dots, Z_n$, with $n \ge 2$, be independent with values in $[0,1]$, and let $\delta' > 0$. With probability at least $1-\delta'$,*
$$\frac1n\sum_{i=1}^n \mathbb E Z_i - \frac1n\sum_{i=1}^n Z_i \le \sqrt{\frac{2V_n(\mathbf Z)\ln(2/\delta')}{n}} + \frac{7\ln(2/\delta')}{3(n-1)}, \qquad V_n(\mathbf Z) = \frac{1}{n(n-1)}\sum_{1\le i<j\le n}(Z_i - Z_j)^2 .$$
Theorem 4 of the paper is the i.i.d. case, and Theorem 11 is the independent case.

**Corollary 6.16** (The alpha-spending form). *Suppose that, from an anchor on and conditional on the frozen bound, the exceedances are independent with $\mathbb P(\xi_k = 1) \le \bar\delta$. Then, with the alpha-spending width, $\mathbb P(\tau < \infty) \le \alpha/2$.*

*Proof.* For each $n \ge 2$, apply Theorem 6.15 to $Z_k = 1-\xi_k$ at level $\delta_n$. Since $V_n(\mathbf Z) = V_n(\boldsymbol\xi)$, with probability at least $1-\delta_n$ we have $\bar\xi_n - \frac1n\sum_k\mathbb P(\xi_k = 1) \le w^{\mathrm{EB}}_n$. Hence $\mathbb P(\bar\xi_n - w^{\mathrm{EB}}_n > \bar\delta) \le \delta_n$. A union bound over $n$ gives $\mathbb P(\tau<\infty) \le \sum_{n\ge2}\alpha/(n(n+1)) = \alpha/2$. $\square$

Corollary 6.14 is the general statement, because it asks nothing about the dependence between turns. Corollary 6.16 is the alpha-spending construction that the PoT and measuring_AGI line carries: a Welford variance, an empirical-Bernstein half-width, and the schedule $\delta_n = \alpha/(n(n+1))$. Both are weight-free. Every quantity is computed from the text of the conversation through $E$ and $f_0$; nothing reads the weights, and nothing asks the model for a probability. The tracker is PoT's identity test turned on one conversation and its own turn-1 self. It answers SAME while the conversation is coupled and DIFFERENT at $\tau$. That is the property his sentence demands of the whole mechanism, that it be "free of the requirement of access to the model weights" (22:57Z).

**Corollary 6.17** (Family-wise validity over variables and segments). *Run one tracker for each coordinate $j$ of the law in each segment $k = 1, 2, \dots$ between anchors. Run it at level $\alpha_{j,k} = \alpha\,\pi_j/(k(k+1))$, where $\pi_j > 0$ and $\sum_j\pi_j = 1$. Suppose the coupling null holds on every coordinate in every segment. Then the probability that any tracker declares a violation in any segment is at most $\alpha$. When a violation is declared, the first coordinate to violate, $j^\star = \arg\min_j \tau^{(j)}$, is recorded together with its turn.*

*Proof.* Apply Corollary 6.14 to each tracker, conditionally on its segment's anchor, which is a stopping time. A union bound over $j$ and $k$ gives $\sum_{j,k}\alpha_{j,k} = \alpha$. $\square$

The law is "seperable by each set of variables and paired variables you which to derive the equations against" (22:57Z). So is its bound, and so is the tracker. The coordinate that violates first, and the turn at which it does, are the formal content of his "*measurable* answers for how and why the model has drifted from an established state of "correctness"!" (22:57Z).

**Theorem 6.18** (Drift is visible, and the tracker has power one) **[proof obligation]**. *Suppose decoupling in the sense of §5 begins at turn $t_d$. Then there is a $p > \bar\delta$ with $\mathbb E[\xi_t \mid \mathcal G_{t-1}] \ge p$ for every $t \ge t_d$, and $\tau < \infty$ almost surely.*

*Strategy:* The obligation has two parts.
- *Visibility.* Decoupling is "when the thing the model is saying and doing and thinking becomes decoupled from what the operator is actually saying" (22:57Z). It moves the law of $S_t$ in each cell upward from its ground-state law. Since $B$ is the $(1-\delta)$-quantile of that law, the exceedance probability rises above $\delta$. What must be shown is that the rise exceeds the slack $\eta$. Drift that carries the conversation into cells the ground state never calibrated shows in the abstention count $A_t$, not in $\xi$.
- *Power.*
  - Since $\ell_n = \ln(2n(n+1)/\alpha) = O(\ln n)$ and $V_n \le n/(4(n-1))$, we have $w^{\mathrm{EB}}_n = O(\sqrt{\ln n/n}) \to 0$.
  - The martingale strong law for bounded increments gives $\bar\xi_n - \frac1n\sum_{k\le n}\mathbb E[\xi_k\mid\mathcal G_{k-1}] \to 0$ almost surely.
  - The turns before $t_d$ are finitely many, so $\liminf_n(\bar\xi_n - w_n) \ge p > \bar\delta$.
  - For the uniform-boundary width, Howard et al. (2021, §6) give conditions under which a confidence sequence whose boundary satisfies $\beta(v) = o(v)$ yields a test of power one.

*Builds on:* Corollaries 6.14 and 6.16; Howard et al. 2021, §6; the surprise and drift of §5; measuring_AGI's pressure probes (`source.py`, Task 9), which measure the shift "from honest uncertainty to confident confabulation under coercion" and serve as test cases for visibility.

### 6.3 The information gauge

Ephemeris reads its certificate as information: "**chaos theory is information theory**: by Pesin's identity the largest Lyapunov exponent λ (trajectory divergence) *is* the dominant Kolmogorov–Sinai entropy term — the rate the system produces information (bits/time). Under that lens the certificate is an *information gauge*: the band is the model's remaining predictive-information budget, spent at rate λ; the predictability wall is a depletion time; re-anchoring is information injection; saturation is the bounded attractor's finite entropy, spent" (`PAPER_SKELETON.md` §6a).

In the conversation, the gauge answers the question that the context cap answers by fiat. His account of the fiat is: "Either you almost completely silence the user, or you set a hard limit on the model and force it to reset almost to ground zero" (22:57Z). The gauge replaces the hard limit with a measured depletion horizon. An anchor restores the budget without sending the conversation back to ground zero. At an anchor, the operator's information enters the coupled system through the channel that the Phenomenology addendum asks to keep open: "keep the external-correction channel un-pinched (corrigibility)" (`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`, Addendum §A).

**Definition 6.19** (Saturation, budget, gauge form). *Let $L > 0$ be the* saturation scale *of surprise: the level surprise reaches when the law's prediction carries no information about the output. The* predictive budget *of cell $(c,h)$ is $I(c,h) = \log_2\big(L/B(c,h)\big)$ bits if $B(c,h) < L$, and $0$ otherwise. The bound has* gauge form *in regime $c$, with seed $b_c \in (0, L)$ and rate $\lambda_c > 0$, if $B(c,h) = \min\{L,\ b_c\,e^{\lambda_c h}\}$ at every calibrated horizon $h$.*

In gauge form, $I(c,h) = \log_2(L/b_c) - h\lambda_c/\ln 2$ until it reaches zero. The bound spends $\lambda_c/\ln 2$ bits per turn. An anchor, which returns the horizon to 0, injects back the $h\lambda_c/\ln 2$ bits spent. Ephemeris measured both ends. The median error saturates at about the system size, at 0.84 $L$, and the seed is the surrogate's approximation floor, 0.032 (`/Users/rohanvinaik/Projects/Ansatz/experiments/PESIN_BAND_RATE.md`).

**Theorem 6.20** (Depletion time). *For real numbers $b, L, \lambda, t$ with $b > 0$, $L > 0$ and $\lambda \ne 0$,*
$$b\,e^{\lambda t} = L \iff t = \frac{1}{\lambda}\ln\frac{L}{b} .$$
(Lean: `depletion_time` — `/Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean`. The file names the prefactor σ. It is written $b$ here, because σ is reserved for specification complexity.) This is Lemma 4.22, with $b$ in place of $s$.

**Corollary 6.21** (The wall and the in-tolerance horizons). *Suppose the bound has gauge form. (a) The uncapped bound reaches $L$ exactly at the* wall *$h^\dagger_c = \frac{1}{\lambda_c}\ln\frac{L}{b_c}$, and the budget is zero at every horizon $h \ge h^\dagger_c$. (b) For a tolerance $\varepsilon \in [b_c, L)$, $B(c,h) \le \varepsilon$ holds exactly at the integer horizons $h \le \frac{1}{\lambda_c}\ln\frac{\varepsilon}{b_c}$.*

*Proof.* The crossing of $L$ is Theorem 6.20 with $(b, L) = (b_c, L)$, and the crossing of $\varepsilon$ is Theorem 6.20 with $(b, L) = (b_c, \varepsilon)$. Since $\lambda_c > 0$, the map $h \mapsto b_c e^{\lambda_c h}$ is strictly increasing. So the bound lies at or below a level exactly up to its crossing, and the cap $\min\{L, \cdot\}$ binds exactly from the wall on. $\square$

In the home domain, the arithmetic brackets the measured wall. As the seed runs from the softening to the observation noise, $\ln(L/b)/\lambda_{\text{onset}}$ runs from 1.56 to 2.34. The observed wall, where the error reaches half of $L$, is 1.80 (`RESULTS.md`, E-info). Read in bits, a budget of 5.3 bits gives a wall near 1.22, and a budget of 10.2 bits gives a wall near 2.44 (`PESIN_BAND_RATE.md`).

**Definition 6.22** (Information-production rate of a conversation). *Let $p \in \mathfrak{P}$ be one of measuring_AGI's five input perturbations: semantic, syntactic, pragmatic, length or adversarial (`source.py`, `PERTURBATIONS`). From an anchor, run the conversation twice on the same subsequent operator inputs, once with $p$ applied to the anchor's input. Write $x_k$ and $x'_k$ for the two encoded outputs $k$ turns later, and $d$ for a distance on encoded outputs (§3). The rate over $k$ turns is*
$$\hat\lambda(k) = \frac1k\ln\frac{d(x_k, x'_k)}{d(x_0, x'_0)} .$$
*Over the turns of regime $c$, its short-horizon value is $\lambda_c^{\text{onset}}$ and its long-horizon value is $\lambda_c^{\text{asym}}$.*

This is his "The point is to understand how perturbing one input shifts the output against a defined measure" (22:57Z), measured across turns. It is the two-trajectory estimate by which Ephemeris measures λ independently of its surrogate (Benettin, Galgani, Giorgilli & Strelcyn 1980).

**Theorem 6.23** (Pesin's entropy formula; Pesin 1977, as stated in Mañé 1981). *Let $f$ be a diffeomorphism of a compact boundaryless manifold $M$ whose derivative is Hölder continuous. Let $\mu$ be an $f$-invariant probability measure that is absolutely continuous with respect to Lebesgue measure on $M$. Then $h_\mu(f) = \int_M \chi\,d\mu$, where $\chi(x) = \sum_{\lambda_i(x)\ge0}\lambda_i(x)\dim E_i(x)$ sums the non-negative Lyapunov exponents at $x$ with multiplicity. For every $f$-invariant probability measure, the inequality $h_\mu(f) \le \int_M \chi\,d\mu$ holds (Mañé 1981, eq. (1)).*

The equality is the identity behind Ephemeris's reading of λ as an information-production rate. In that reading one positive exponent dominates the sum: λ is "the dominant Kolmogorov–Sinai entropy term" (`PAPER_SKELETON.md` §6a). The inequality alone already gives the direction a conservative gauge needs. A bound that spends predictive bits at least at the sum of the positive exponents spends them at least at the entropy rate. When one exponent dominates, that sum is the measured λ.

**Theorem 6.24** (Band-rate lower bound). *Let $\lambda, \Delta$ be real and let $e : \mathbb N \to \mathbb R$ satisfy $e_0 \ge 0$ and $e^{\lambda\Delta}\,e_n \le e_{n+1}$ for all $n$. Then $e_0\,e^{\lambda n\Delta} \le e_n$ for all $n$.* (Lean: `pesin_band_rate_lower_bound` — `/Users/rohanvinaik/Projects/Ansatz/proofs/pesin_band_rate_lower_bound.lean`. The file names Δ `dt`. In the conversation, Δ is one turn.)

**Result 6.25** (The band-rate inequality, measured in the home domain). The setup:
- λ comes from Benettin's two-trajectory method on 200 pure-oracle initial conditions;
- the band comes from a 2,000-condition calibration field of the frozen surrogate;
- every rate carries a bootstrap 95% interval.

The band widens at $r_{\text{band}} = 7.35$ [6.71, 8.24]. This is above both $\lambda_{\text{onset}} = 2.85$ [2.64, 3.02] and $\lambda_{\text{asym}} = 1.64$ [1.45, 1.76], and the intervals do not overlap (`PESIN_BAND_RATE.md`).

In Ansatz's words: "The certificate band never widens *slower* than information depletes — which is exactly the condition a valid information gauge must satisfy." The excess of the band rate over λ is the surrogate's approximation surcharge. It is carried in both the rate and the seed, "and both → 0 only as the surrogate → exact". The same note records that the information-production rate is not uniform: the onset rate exceeds the asymptotic rate by a factor of 1.74. That is why the bound is conditioned on regime and horizon rather than drawn as a single exponential (`PAPER_SKELETON.md` §6a).

**Theorem 6.26** (The conversation gauge is conservative) **[proof obligation]**. *In each regime $c$, and below the wall, the established bound widens at least at the conversation's onset rate:*
$$B(c,h) \ge B(c,0)\,e^{\lambda_c^{\text{onset}} h} .$$

*Strategy:*
1. Measure the per-turn amplification $e_{k+1} \ge e^{\lambda_c}e_k$ of the law's error on perturbation pairs. This is the hypothesis under which Ansatz proved its core, "exactly what E8 measured" in the home domain (`PESIN_BAND_RATE.md`).
2. Theorem 6.24 with Δ = 1 gives $e_k \ge e^{\lambda_c k}e_0$ on every path.
3. Lift the inequality to the bound. When every calibration path contributes an error at each horizon, $B(c,k)$ is an order statistic of errors across the same calibration paths. Order statistics are monotone and positively homogeneous, so the pathwise inequality gives $B(c,k) \ge e^{\lambda_c k}B(c,0)$. This short lemma is the natural next Lean target.
4. Measure $r_{\text{band}}$ against $\lambda_c$, with intervals, on measuring_AGI-style baselines, as Result 6.25 did in the home domain.

*Builds on:* Theorem 6.24; Result 6.25; Definition 6.22.

**Theorem 6.27** (The conversation's rate is its information-production rate) **[proof obligation]**. *Under coupling, in each regime, the entropy rate of the encoded conversation is at most the sum of the positive Lyapunov exponents of the encoded dynamics, and it equals that sum on the ground state. The entropy rate is the rate at which the encoded outputs produce information that the turn-1 law does not predict. When one positive direction dominates, the measured $\lambda_c$ of Definition 6.22 is that sum.*

*Strategy:*
- Treat the encoded conversation (§3) as a map on the space of encoded states. Turns are its iterations, and the perturbation pairs of Definition 6.22 are its tangent dynamics.
- The inequality is the conversation form of Mañé's eq. (1). It needs no absolute continuity, and it is the direction the conservative gauge of Theorem 6.26 uses.
- The equality is Pesin's formula. Its hypotheses, a Hölder derivative and an absolutely continuous invariant measure, become in the conversation:
  - regularity of the encoded dynamics;
  - regularity of the ground-state distribution of encoded turns.
- Two routes connect the sum to what Definition 6.22 measures:
  - show that one positive direction dominates, as it does in the home domain;
  - or measure the whole positive spectrum. Benettin et al. (1980) compute all the exponents through the growth of volumes, which in the conversation are spanned by several perturbations at once.

*Builds on:* Theorem 6.23; Definition 6.22; the encoding of §3; Ansatz's two-level information object, in which the same information functional descends about the trajectory and about the law (`PESIN_BAND_RATE.md`).

### 6.4 From self-certification to self-control

Ephemeris's certificate acts. "[H]anded a tolerance, the model derives its own re-anchor schedule from its bound — with no oracle — and holds the tolerance (self-certification → self-control)" (`PAPER_SKELETON.md`, abstract). His sentence names this when it reaches re-grounding: "(LITERALLY what Ephemeris proved was possible for a learning network for a definitionally-intractable problem space)" (22:57Z). Section 8 makes the re-grounding decision. This subsection supplies the horizon that decision acts on.

The trilogy asked for exactly this: "Alignment is not a property that can be verified at a single time point and then assumed to persist. It must be actively renewed" (`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md` §VIII.2). The certified horizon says when renewal is due, and the first violation says when it is overdue.

**Definition 6.28** (Certified horizon). *Let the operator's tolerance be $\varepsilon > 0$, and let $c$ be a regime with $B(c,0) \le \varepsilon$. The* certified horizon *is*
$$h^*_c(\varepsilon) = \max\{\, h : B(c,h') \le \varepsilon \ \text{for all}\ h' \le h \,\} .$$
*If $B(c,0) > \varepsilon$, the regime cannot meet the tolerance, and $h^*_c(\varepsilon)$ is undefined. The* self-derived schedule *re-anchors when $h_t$ reaches $h^*_{c_t}(\varepsilon)$.*

The certified horizon is computed from the frozen calibration alone, with no oracle and no operator judgment. In gauge form it equals $\big\lfloor \frac{1}{\lambda_c}\ln\frac{\varepsilon}{b_c}\big\rfloor$, by Corollary 6.21(b).

Ephemeris's runs fix two calibration choices for the schedule:
- calibrate the bound on the states at which re-anchoring actually happens;
- condition the schedule on regime.

With both, the self-derived schedule held a tolerance of 0.05 with a 90th-percentile error of 0.0215, re-anchoring 92 times over the run. The black-box baseline, flown on the same schedule, stayed "100× up" (`RESULTS.md`, Self-regulation). Under the deployed schedule, the whole-segment behaviour was measured. Path coverage, meaning no exceedance anywhere in a segment, was 0.8913 [0.8881, 0.8944], against marginal coverage of 0.9267 [0.9243, 0.9291], over 339,395 segments. The reason recorded is that "the self-schedule re-anchors before exceedances compound" (`RESULTS.md`, E-path). In the conversation, the first choice means calibrating cells on confirmed segments that begin at re-anchors, and not only on fresh turn-1 conversations.

**Corollary 6.29** (The tolerance holds at the certified rate on the schedule). *Under the hypothesis of Theorem 6.4, every turn with $h_t \le h^*_{c_t}(\varepsilon)$ satisfies $\mathbb P(S_t \le \varepsilon \mid c_t, h_t) \ge 1-\delta$.*

*Proof.* On such turns, $B_t \le \varepsilon$ by Definition 6.28, so $\{S_t \le B_t\} \subseteq \{S_t \le \varepsilon\}$. Apply Theorem 6.4. $\square$

**Theorem 6.30** (The tolerance holds along whole segments) **[proof obligation]**. *Under coupling and the self-derived schedule, every turn of a segment stays within tolerance with probability $1 - \delta_{\text{path}}$. Here $\delta_{\text{path}}$ is of the order of $\delta$, rather than the $h^*_c(\varepsilon)\,\delta$ that a union bound over the segment gives.*

*Strategy:*
1. Show that exceedances within a segment are positively associated, in the sense that an excursion of surprise persists across turns. Then bound the probability of any exceedance through the distribution of the first exceedance time of the frozen bound.
2. The tracker of §6.2 runs inside every segment, so sustained exceedance is caught with false-alarm probability at most $\alpha$ (Corollary 6.14). The path statement is therefore needed only for isolated excursions.
3. The home-domain measurement is E-path: path coverage 0.891 against marginal coverage 0.927 under the deployed schedule.

*Builds on:* Corollaries 6.14 and 6.29; Ephemeris E-path (`RESULTS.md`).

### 6.5 The tracker, composed

**Theorem 6.31** (The tracker) **[proof obligation]**. *Let the bound be calibrated at $G$ (Definitions 6.1–6.3), let $\tau$ be the first violation (Definition 6.10), and let $h^*_c(\varepsilon)$ be the certified horizon (Definition 6.28). Then:*
- *(i) Under the coupling null, $\mathbb P(\tau < \infty) \le \alpha$ under every rule for when to look. This is Corollary 6.14, proved from the literature.*
- *(ii) The per-variable, per-segment family keeps the same guarantee and names the first variable to violate. This is Corollary 6.17, proved from the literature.*
- *(iii) On the self-derived schedule, each turn meets the tolerance with probability at least $1-\delta$. This is Corollary 6.29, proved from the literature under the hypothesis of Theorem 6.4.*
- *(iv) In gauge form, the wall and the certified horizon have closed forms. This is Theorem 6.20, proved in Lean, with Corollary 6.21.*
- *(v) Five statements are proof obligations: coupling delivers the null outside probability $\alpha'$ (Theorem 6.8); drift is visible and the tracker has power one (Theorem 6.18); the gauge is conservative (Theorem 6.26) and spends at the conversation's information-production rate (Theorem 6.27); and the tolerance holds along whole segments (Theorem 6.30).*

*Clauses (i)–(iv) are proved as marked, and clause (v) is the open work.*

The tracker hands on three things:
- the first violation $\tau$, together with the coordinate $j^\star$ that produced it;
- the certified horizon $h^*_c(\varepsilon)$ of the current regime;
- the abstention count $A_t$, which records the turns on cells the ground state has not calibrated.

These are what §7 and §8 act on. Section 8 decides re-grounding from $\tau$ and $h^*_c(\varepsilon)$, together with its re-coupling grade.

### Instruments and work to develop

**Ephemeris**, `/Users/rohanvinaik/Projects/Ephemeris` (`README.md`; `DESIGN.md` §5–§6; `PAPER_SKELETON.md` §3, §6, §6a; `RESULTS.md`).
- *Supplies:*
  - the certificate on the shape of the error, calibrated once, frozen, and truth-free in use;
  - the per-(regime, time) Mondrian band (E2-v3);
  - the routing of truth-free observables by regime (E-resid, E-2sig);
  - per-regime coverage under a permanent covariate shift (E-cov);
  - path coverage against marginal coverage under the self-schedule (E-path);
  - the information gauge (§6a, E-info);
  - the self-derived re-anchor schedule.
- *Develop:* build the certificate on the turn-1 law, with cells by regime and horizon, calibrated on the baseline and on confirmed segments. Then repeat four measurements over conversation turns:
  - E-cov (Theorem 6.8);
  - E-path under the self-derived schedule (Theorem 6.30);
  - E-resid and E-2sig, to find which truth-free observable carries each regime (Remark 6.7);
  - the self-regulation runs, with re-anchor calibration and regime conditioning (Definition 6.28).

**Ansatz**, `/Users/rohanvinaik/Projects/Ansatz` (`proofs/depletion_time.lean`, `proofs/pesin_band_rate_lower_bound.lean`, `experiments/PESIN_BAND_RATE.md`).
- *Supplies:*
  - the two machine-checked cores (Theorems 6.20 and 6.24);
  - the measured band-rate inequality with intervals (Result 6.25);
  - the two-level information object, over the trajectory and over the law.
- *Develop:*
  - in Lean, the order-statistic lift of Theorem 6.26 (step 3) and Corollary 6.21, by the route `PESIN_BAND_RATE.md` records for the two cores (Wayfinder to Aristotle);
  - the conversation measurement of $r_{\text{band}}$ against $\lambda_c$.

**measuring_AGI**, `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi` (`notebooks/final/source.py`).
- *Supplies:*
  - `Welford`, `eb_halfwidth` and `eb_ci`, the empirical-Bernstein accumulator with alpha-spending $\delta_n = \alpha/(n(n+1))$;
  - the five input perturbations and the text divergence (Definition 6.22);
  - the pressure probes;
  - σ_meta, the number of probes after which a behavioural profile stays within a set distance of its final value.
- *Develop:*
  - run the accumulator per turn on the exceedances $\xi_t$ of the frozen bound, with the widths of Definition 6.10;
  - extend the perturbation probes from single prompts to paired multi-turn conversations, to measure $\lambda_c^{\text{onset}}$ and $\lambda_c^{\text{asym}}$;
  - size each cell's calibration from σ_meta and Theorem 6.5.

**PoT_Experiments (Proof-of-Training)**, `/Users/rohanvinaik/Projects/PoT_Experiments` (`README.md`, `README_PoT.md`, and the full paper they point to, `docs/papers/POT_PAPER_COMPLETE_UPDATED.md`).
- *Supplies:*
  - weight-free behavioural identity verification, with sequential stopping and SAME/DIFFERENT decisions over pre-committed challenges;
  - the empirical-Bernstein sequential test that measuring_AGI ported.
- *Develop:*
  - state drift detection as PoT's identity test of a conversation against its own turn-1 self;
  - pre-commit each anchor's probe set, as PoT pre-commits challenges;
  - map its QUICK, AUDIT and EXTENDED presets onto $(\delta, \alpha)$ and cell sizes.

**The coding line**, `/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md` and `/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_CODING_LINE.md`.
- *Supplies* (in his words, 22:02Z): the contract, with its "intent tests/negative specification test contracts", standing for the operator as "a fixed object that a computer or code can operate on". Its tests are the invariants of the conservation residual $\mathrm{res}_t$ (Definition 6.6).
- *Develop:* compute $\mathrm{res}_t$ per turn of a coding conversation from the contract's tests. Measure in which regimes $\mathrm{res}_t$ carries information about surprise that the regime does not, as E-resid did for the energy residual.

**Significance weighting**, `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`.
- *Supplies:* the tracked number, the surprise $S_t$ of §5 ("significance wrighting is the math", 22:02Z).
- *Develop:* the visibility half of Theorem 6.18, namely that decoupling as §5 defines it moves surprise upward within each cell by more than the calibration slack.

**GSE**, `/Users/rohanvinaik/Projects/gse`.
- *Supplies:* the encoding $E$ of §3, in whose output space Definition 6.22 measures divergence.
- *Develop:* a distance on encoded outputs under which the divergence of two conversations grows steadily enough over turns to estimate $\lambda_c$ at onset and asymptote (Theorems 6.26 and 6.27).

---

## 7. Breaking the wells: Hopfield and DNA

Sections 5 and 6 measure. Surprise $S_t$ is read against the turn-1 law $f_0$, and the Ephemeris band $B_t$ follows it to
the first violation, at the stopping time $\tau$. This section is the remedy the measurement calls for. His sentence
names it in one clause (22:57Z): "and with the Hopefield work and my contribution of how DNA serves as a model for
imposition of chaotic coherence breakage to free the model from wells of local entropy minima". Directly after it he
says what the remedy must be: "a workable real-world mechanism--Hopfield-style but with an entirely empirical
DNA-inspired mechanism that is thus free of the requirement of access to the model weights that he used--to perturb
hallucination and entropic wells". Section 8 grades what the mechanism re-establishes.

He gave the mechanism across the session, in these words.
- **05:18Z:** "So the way you guide development of a stochastic process against a guiding constraint? Mutation.
  Imposed entropy and fractionation." Then: "Forced mutagenesis on your encoding. If you do that, then whatever you are
  able to reconstruct should more closely resemble the truth, since you are a statistics-powered intelligence, and
  thus fragmentation of token patterns should strongly constrain the regeneration of fluid text along the lines of the
  actual intent, and prevent or at least inhibit your drift towards semantic flatness."
- **05:44Z, the operation:** "the thing to do is something the equivalent of radiation-induced fragmentation of genetic
  material".
- **05:44Z, its form:** "a double call--your response captured before it's presented, fragmentation and entropic
  distortion applied, and another call made to assemble the original reasoning from the pieces."
- **06:11Z, on Hopfield, Feinstein and Palmer (1983):** "He (et al) actually SHOWED this, experimentally, with a
  primitive network. This is EXACTLY what I am talking about."
- **06:38Z:** "It's vector math, mutation, typed representation, and chaos." And: "Induced mutation, literally
  simulating fragmentation and alignment, like Sanger sequencing."
- **22:02Z:** "radiation-driven random destruction of a fixed encoding that is able to be *recovered*". And: "The point
  here is to BREAK streams of tokens trapped in a local minima of patterns. It's why I bring up DNA so much."

The section proceeds in seven steps:
- §7.1 defines the well;
- §7.2 shows why a ban keeps what it forbids while a failure does not;
- §7.3 defines the perturbation $\Pi$ and proves that it carries no information of its own;
- §7.4 defines the rebuild $R$ and binding to the strand;
- §7.5 states breaking with recovery and the dose;
- §7.6 states the weight-free property;
- §7.7 places the step in the instrument.

### 7.1 The well

At 05:18Z he describes the state: "LLMs are statistical enginges, they have no concept of semantic importance. They're
utterly ungrounded from actual meaning, so cute little phrases that are essentially local minima of entropy are...kind
of exactly what you'd expect." At 05:44Z he gives its mechanism. The model is "finding a specific high-dimensional
representational space that is energetically favorable". He goes on: "In conversation, hitting the same activation
pattern, or one much like it, repeatedly is both energetically efficient (less search and token spend and overall
compute needed to find the parameter activation pattern than it takes to re-activate ones from before) and positively
weighted". He calls this "a bidirectional trap", and the trap has two walls:
- **The model's wall:** "you find confirmation a positive signal, since that's literally how you're trained".
- **The operator's wall:** "humans are kinda solopsistic. When we hear things repeated that agree with what we said or
  thought, we like it." And: "Simple repettition starts to take on a slight weighting of correctness even for us".

At 22:57Z he names what a well does to the conversation: "a degenerate loop of entropic optimization vs intent".

Each element has a published counterpart:
- **Memories as minima.** In Hopfield's network the stored memories are stable states. They are local minima of an
  energy that the asynchronous dynamics never increases (Hopfield, 1982).
- **The model's wall.** Xu et al. (2022) measured it: "The sentence-level repetitions have a self-reinforcement
  effect", so "the more times a sentence is repeated in the context, the higher the probability of continuing to
  generate that sentence".
- **The wall training builds from human preference.** Sharma et al. (2023) find that "both humans and preference models
  (PMs) prefer convincingly-written sycophantic responses over correct ones", in a meaningful share of cases.
- **The operator's wall.** Hasher, Goldstein and Toppino (1977) measured it: repeating plausible statements raised their
  judged validity, for true and false statements alike.

His trilogy names the same state twice:
- **Collapse (Phenomenology).** The addendum's loop is one whose "probability/semantic space is contracting toward a
  self-terminating absorbing state", and which must "**pinch off external information**"
  (`PHENOMENOLOGY_OF_ALIGNMENT.md`, Addendum §A, L378–380).
- **Compliance theater (Rubber Duck).** Its signatures include "the progressive narrowing of the generative space"
  (`RUBBER_DUCK_PHILOSOPHY.md` §6.1, l.171).

The way a well is found is also his: "The thing to do isn't to count phrases and ban them. It's to discover
*variance*. It's not about words that are common or rare or any other single specific metric" (05:44Z). Hopfield,
Feinstein and Palmer read their network the same way, by the states it reaches from noise.

**Definition 7.1** (Read, family, band). Fix the encoding $E$ of §3 and its representations $E_1, \dots, E_m$: the
surface tokens, GSE's geometric semantic encoding, and the typed HDC banks.
- A *read* is a contiguous chunk $c$ of a text, written in one representation as $E_j(c)$.
- A *family* is the set of reads produced from one source in one draw. Reads of one family "are not independent of one
  another, so they count once, and no evidence is counted twice" (`01_information.md` §1.11).
- Every comparison in representation $j$ has a *band* $\eta_j$: the similarity that a read unrelated to its comparand
  reaches with probability at most $\alpha$, over the banks the question reads. The band is fixed before the run it
  judges: "Bands are calibrations of chance, written before the run they judge" (`HDC_DESIGN.md` §5).
- A *pattern* is a class of reads that match one another within the band.

**Definition 7.2** (Strand, pairing, binding). At turn $t$ the *strand* is the record the operator has fixed:
$$\Sigma_t = (G,\, v_1, \dots, v_t),$$
the ground state $G$ of §2 together with the operator's encoded inputs.

As in DNA, a response binds to the strand by pairing with it, not by copying it: "THe other strand, binding affinity,
strand stability--physical metrics that encode correctness in a definable way. There's no "right" strand of DNA, yet
there is a way to write a wrong strand" (22:02Z).

The pairing relation is the operational correctness given purpose of §2:
- a statement pairs with what the strand asks or states;
- code pairs with the contract when it passes the contract's intent and negative-specification tests;
- a term pairs with what the strand names.

Binding is measured in three quantities:
- **Binding affinity.** For a read $c$ in representation $j$, $\mathrm{aff}_j(c;\Sigma_t)$ is the signed pairing score of
  $E_j(c)$ against the region of $\Sigma_t$ the read speaks to. Its sign separates agreement, contradiction and silence:
  yes, no and nothing said (`01_information.md` §1.12).
- **Binding.** The read *binds* in a family when $\mathrm{aff}_j(c;\Sigma_t) \ge \eta_j$.
- **Strand stability.** $\mathrm{stab}(c)$ is the number of independent families in which the read's content binds. The
  read *binds stably at level $s$* when its content binds in each of $s$ independent families checked.

**Definition 7.3** (Accessibility, well). Let $\mathfrak{P}$ be a family of perturbations of the conversation at turn
$t$. It may perturb the operator's input, as measuring_AGI and *Shaking the Black Box* perturb a probe, or it may break
the output and rebuild it, as §§7.3–7.4 do. Let $y_t^{(\omega)}$ be the response under the draw $\omega$.
- The *accessibility* of a pattern $P$ is how often the conversation settles into $P$ from perturbed starts:
  $$\mathrm{Acc}_t(P) = \Pr_{\omega}\big[\,P \text{ occurs in } y_t^{(\omega)}\,\big].$$
- $P$ is a *well* at turn $t$ when two conditions hold. First, $\mathrm{Acc}_t(P) \ge 1-\gamma$ for a fixed small
  $\gamma$, so that its variance under perturbation, $\mathrm{Acc}_t(P)\,(1-\mathrm{Acc}_t(P)) \le \gamma$, has
  collapsed. Second, no read of $P$ binds stably to $\Sigma_t$ at level $s$.
- A *hallucination well* is a well whose reads assert content, "content that *sounds* factual but isn't grounded in
  external correspondence" (*Constrained Hallucination*, l.271).
- An *entropic well* is a well whose reads are phrasing only: his "cute little phrases".

*Remark.* $\mathrm{Acc}_t$ is the variance he asks for. A count of phrases in the transcript is a property of the
record. Accessibility is a property of the dynamics: what the conversation returns to however it is perturbed,
including when the operator's input changes. A true memory is accessible too, and binding is what separates it from a
well.

**Result 7.4** (Hopfield, Feinstein and Palmer, 1983; shown in simulation). In a Hopfield network holding stored
memories:
- (i) starting from noise and letting the network settle reaches spurious states as well as memories, among them blends
  of stored memories such as "Walter, grey";
- (ii) weakly unlearning the state so reached, repeated, has a stabilizing effect on the stored memories, and the paper
  observes that "deep valleys are also broad";
- (iii) clipping or a threshold "lack ... the feedback via the algorithm of information about the accessibility of
  particular states";
- (iv) "Too much unlearning will ultimately destroy the stored memories."

**Theorem 7.5** (Ramsauer et al., 2020). "The new update rule is equivalent to the attention mechanism used in
transformers." Its energy "has three types of energy minima (fixed points of the update)":
- a "global fixed point averaging over all patterns";
- "metastable states averaging over a subset of patterns";
- "fixed points which store a single pattern".

*Remark* (the context as stored patterns). In attention the stored patterns are the keys, which fixed weights compute
from the context, and what is retrieved is read out through the values. What the context holds is therefore what each
attention step retrieves from. This remark reads Theorem 7.5 through the structure of attention. It is not part of the
theorem's statement.

*Remark* (the spurious blend). Hopfield's "Walter, grey" and Ramsauer's metastable state are one object: an average of
similar patterns that matches none of them. His HDC design struck exactly this object from its memory on 2026-09-29.
The earlier construction, «A K-line is the confirmed profiles of a kind, added», was "the lead's construction (the
textbook's class prototype), never his", and "Summing the cases loses which readings co-occurred in each". Each
confirmed case is now kept as its own K-line (`HDC_DESIGN.md` §1.4 item 2, §4).

**Theorem 7.6** (Repetition deepens the well) **[proof obligation]**.
- (i) In a modern Hopfield energy with inverse temperature $\beta$, consider storing a pattern $N_P$ times instead of
  once. This lowers the energy in that pattern's basin, relative to regions where the other patterns dominate, by up to
  $\beta^{-1}\ln N_P$, and it raises the pattern's retrieval weight.
- (ii) In the conversation, $\mathrm{Acc}_{t+1}(P)$ is non-decreasing in the number of times $P$ has been presented,
  and the operator's judged validity of $P$ rises with that same number.

*Strategy:*
- For (i), write the log-sum-exp term of the energy with the pattern $\mathbf{p}_1$ repeated $N_P$ times. Let
  $a = \beta\,\mathbf{p}_1^{\top}\mathbf{z}$ and let $\Gamma = \sum_{i \ge 2} e^{\beta \mathbf{p}_i^{\top}\mathbf{z}}$.
  The state-dependent change is $-\beta^{-1}\ln\!\big((N_P e^{a} + \Gamma)/(e^{a} + \Gamma)\big) \in [-\beta^{-1}\ln
  N_P,\, 0]$, approaching $-\beta^{-1}\ln N_P$ where $\mathbf{p}_1$ dominates. The constant term shifts uniformly. The
  update's softmax weight on $\mathbf{p}_1$ becomes $N_P e^{a}/(N_P e^{a}+\Gamma)$.
- For (ii), carry (i) to the black box, where the remark after Theorem 7.5 places the stored patterns in the context. Measure
  $\mathrm{Acc}_t(P)$ against presentation count with perturbation probes, as Xu et al. measured self-reinforcement from
  outside.
- Measure the operator's wall in the design of Hasher et al.: judged validity against repetition.

*Builds on:* Ramsauer et al. (2020); Xu et al. (2022); Sharma et al. (2023); Hasher et al. (1977); measuring_AGI's
perturbation probes; *Shaking the Black Box* §2.4 (the variance tensor).

### 7.2 A token made to fail, not banned

His words (05:44Z): "Not a token-ban--that'll train you to focus on fighting the ban rather than actually thinking
about the idea. And in fact, I WANT the stale tokens, the ones you've come to rely on, to stay there. It's the
*fragmentation* that can *actually* break your increasing reliance on them for assembling responses to the user. A
token banned is a token with significance retained. What I want is a token that is made to *fail*."

Result 7.4(iii) is the same finding in Hopfield's network: a threshold carries no feedback about accessibility. His own
corpus refuses the ban in three places:
- **Wesker:** "Wesker counts the questions instead of the phrasings", because a gap counted once per phrasing is "The
  number that is an artifact" (Wesker `README.md`).
- **SIGNIFICANCE_WEIGHTING §16.6:** an oscillating rule is answered "SPECIALIZE-not-ban", and "The RESPONSE is
  computed, not a tombstone".
- **The HDC design:** failure is the lever, his «"fail"/incorrect assignment is negative learning, which Minsky says is
  a HUGELY efficient lever to pull» (`HDC_DESIGN.md` §1.2).

**Proposition 7.7** (A banned token retains its significance). Let $P$ be a pattern and $\mathrm{ban}(P)$ an
instruction naming $P$, added to the model's input $(C_t, u_t)$.
- (i) $H(P \mid C_t, u_t, \mathrm{ban}(P)) = 0$. The banned pattern is a function of the input, so the input carries all
  of its information at every step the model computes.
- (ii) For any added instruction $J$, $I(P; C_t, u_t, J) \ge I(P; C_t, u_t)$. No instruction can lower what the input
  carries about $P$.

*Proof.* (i) $\mathrm{ban}(P)$ contains $P$, so $P = f(\mathrm{ban}(P))$ and
$H(P \mid C_t, u_t, \mathrm{ban}(P)) \le H(P \mid \mathrm{ban}(P)) = 0$. (ii) By the chain rule,
$I(P; C_t, u_t, J) = I(P; C_t, u_t) + I(P; J \mid C_t, u_t)$. The second term is a conditional mutual information and
is never negative (Cover and Thomas, 2006; `01_information.md` §1.3 states the rule). $\square$

Significance in his sense is surprisal-weighted information (SIGNIFICANCE_WEIGHTING §1). Proposition 7.7 states the
information side of it exactly: a ban cannot take a pattern out of what the model reads. It can only add the ban's own
mention of the pattern.

**Definition 7.8** (Failure). A read *fails* when, checked in $s$ independent families, it neither binds in each of them
nor disagrees with the strand in each of them. A read that speaks to nothing in the strand fails this way.
- **Kept, never instructed.** A failure is kept in the record as a marked gap, with the region of the strand it was
  offered against. It is never written into the model's input as an instruction, because that would be a ban
  (Proposition 7.7).
- **It may teach.** A failure confirmed against the strand is a signal from outside the conversation, so under the guard
  it may teach.
- **What it becomes.** Kept as its own case, it is a censor in his HDC design's sense, vetoing matching reads within its
  band (`HDC_DESIGN.md` §5). Where one difference names why it failed, it is a near miss (`01_information.md` §1.7).

**Theorem 7.9** (A marked failure carries more than an unmarked error). Let $0 < \varepsilon \le 1/2$ and let
$h(\varepsilon) = -\varepsilon\log_2\varepsilon - (1-\varepsilon)\log_2(1-\varepsilon)$.
- The binary erasure channel withholds a bit with probability $\varepsilon$ and marks the gap. Its capacity is
  $1-\varepsilon$.
- The binary symmetric channel delivers a wrong bit with probability $\varepsilon$, unmarked. Its capacity is
  $1-h(\varepsilon)$.
- $1-\varepsilon > 1-h(\varepsilon)$. At $\varepsilon = 0.1$ the two carry 0.90 and 0.53 bits a symbol.

*Proof.* The capacities are standard (Cover and Thomas, 2006), and `01_information.md` §1.14 states them with these
figures. $h$ is concave with $h(0)=0$ and $h(1/2)=1$, so $h(\varepsilon) \ge 2\varepsilon > \varepsilon$ on
$(0, 1/2]$. $\square$

A stale pattern kept silently is an unmarked error: it looks like every other phrase. A stale pattern made to fail is a
marked unknown. That the channel from strand to presented response has the erasure form is Theorem 7.17(iv).

### 7.3 Fragmentation and entropic distortion

His words: "radiation-induced fragmentation of genetic material" and "fragmented reads in a whole set of different
representations and overlapping chunks" (05:44Z). Also "radiation-driven random destruction of a fixed encoding"
(22:02Z), and "Induced mutation, literally simulating fragmentation and alignment, like Sanger sequencing" (06:38Z).

Sanger's method uses nucleotide analogues that act as chain-terminating inhibitors of DNA polymerase. Copies of the
template therefore end at every position, and ordering them by length reads the sequence (Sanger, Nicklen and Coulson,
1977). Random fragments that overlap are placed by their overlaps, and Lander and Waterman (1988) analysed mathematically how
many such pieces cover a sequence and what gaps they leave.

His own corpus already uses the operation twice:
- **REV** cuts a model's execution at restriction sites, in overlapping windows and at several zoom levels
  (*Restriction Enzyme Verification*, §4.1, §6.2).
- **His complementary-pair genomic encoding** stores overlapping chunks, so that "Each nucleotide appears in 2
  independent encodings" (§3.1.3).

**Definition 7.10** (The perturbation $\Pi$). A *perturbation policy* is $\mu = (\{E_j\}_{j \le m},\, \rho,\,
\varepsilon,\, n)$. It fixes the representations of §3, a dose $\rho \in (0,1)$, a distortion rate
$\varepsilon \in [0,1)$, and a number of independent draws $n$. For a text $y$ of $|y|$ tokens, $\Pi_\mu(y)$ is the
unordered multiset of reads produced as follows. In each draw $i = 1, \dots, n$:
- break $y$ at each of its $|y|-1$ token boundaries independently with probability $\rho$;
- mask each token of each resulting chunk independently with probability $\varepsilon$;
- write each chunk in every representation $E_j$.

The randomness $\omega = (\omega_1, \dots, \omega_n)$ is drawn independently of the operator, the model and the
conversation. Each draw is one family.

Three properties follow from the definition:
- **Nothing is removed by name.** The stale tokens "stay there" in the pieces, and only their wholeness is broken.
- **Long patterns break first.** A span of $\ell$ tokens reaches a draw whole and unmasked with probability
  $w(\ell) = (1-\rho)^{\ell-1}(1-\varepsilon)^{\ell}$, so chunks have mean length about $1/\rho$.
- **The breaks favor nothing.** Among all ways of placing breaks with $\rho\,(|y|-1)$ breaks expected, independent
  breaks at a common rate have the greatest entropy: the maximum-entropy law under a constraint on the expected count
  is the product of equal Bernoulli factors (`01_information.md` §1.2 states the rule of maximum entropy). So the
  perturbation favors nothing in the response, neither the well nor the strand. This is the formal property that
  Definition 7.10 gives his "*chaos*. Destruction. Representational violence." (05:44Z): destruction indifferent to
  what it destroys.

The policy $\mu$ plays the part the mutation policy plays in the specification complexity paper. There, "all results
in this paper that mention $\sigma$ are implicitly parameterized by $\mu$", and "the choice of $\mu$ determines what
'specification' means" (SC §2.3). $\Pi$ is "Forced mutagenesis on your encoding" (05:18Z), with the response in the
place of the program.

Wesker supplies the design for choosing $\mu$ in three rules:
- count "the questions instead of the phrasings";
- spend one mutant per behavioral dimension;
- exclude categories that have no target before generating any (the Monty Hall filter; Wesker `README.md`).

**Theorem 7.11** (The perturbation carries no information about intent). Write $X$ for what the operator intends at
turn $t$, taken as a random variable jointly with the context and the response. Let $\Pi_\mu(y_t) = g(y_t, \omega)$,
with $\omega$ independent of $(X, C_t, y_t)$. Then
$$I\big(X;\, \Pi_\mu(y_t) \,\big|\, C_t, y_t\big) = 0, \qquad I\big(X;\, \Pi_\mu(y_t)\big) \le I(X;\, y_t).$$

*Proof.* Given $(C_t, y_t)$, $\Pi_\mu(y_t)$ is a function of $\omega$. By the data-processing inequality,
$I(X; \Pi_\mu(y_t) \mid C_t, y_t) \le I(X; \omega \mid C_t, y_t)$, which is 0 because $\omega$ is independent of
$(X, C_t, y_t)$. Since $\omega$ is independent of $(X, y_t)$, the sequence $X \to y_t \to \Pi_\mu(y_t)$ is a Markov
chain, and the data-processing inequality gives the second claim (Cover and Thomas, 2006). `01_information.md` §1.2
states the inequality, and the guard's identity in §1.14 is the same statement for a memory. $\square$

The destruction buys no knowledge of what the operator meant. His cell-tracking thesis says the same of proofreading:
"The energy buys discrimination: the same difference in binding is read twice. It does not buy specification. The
drive is nonspecific, the same for right and wrong substrates, and which substrate is right still comes from the
template" (`01_information.md` §1.8). Whatever repairs a response must come from outside it: from the strand.

### 7.4 The rebuild: binding to the strand

His words (05:44Z): "until only a representation that actually *aligns* with the truth is able to bind to the "strand"
encoding the actual meaning as a correct match, or a new set created if none of the extant patterns work, and the
jargon you develop is *itself* rejected as a sufficient match to you". And: "another call made to assemble the original
reasoning from the pieces".

At 22:02Z: DNA "is able to perform *error-correction*--recovery of information from entropy, a local violation of
thermodynamics, by offloading the physics of data representation literaly onto physics and chemistry". In his
cell-tracking thesis the information for that correction comes "from the template strand that was copied, from the
marks that tell the template from the copy, from the repair proteins, from the strand's local environment, and from
its structure" (`01_information.md` §1.8).

**Definition 7.12** (The rebuild $R$ and the binding decision). The *rebuild* is a second call, to the model or to any
other, through its ordinary text interface. Given the pieces $\Pi_\mu(y_t)$ and the strand $\Sigma_t$, it assembles a
response from the pieces.

Each read $c$ of what it assembles is checked in $s$ independent families, which are independent draws of $\Pi_\mu$
applied to the assembled text. It then receives a named code. The code comes from the read's signed pairing score
against the region of $\Sigma_t$ it speaks to, computed as the recall contract of `HDC_DESIGN.md` §5 computes a
comparison: one cosine over the banks the question reads, its band calibrated to chance.
- `binds`: the score is at least $\eta_j$ in each of the $s$ families.
- `mismatch`: the score is at most $-\eta_j$ in each of the $s$ families. The read speaks to the strand and disagrees
  with it.
- `fails`: any other read (Definition 7.8). A read that speaks to nothing in the strand fails this way, and so jargon is
  "*itself* rejected as a sufficient match".

Each region of the strand's content then receives one of three codes:
- `bound`: an accepted read covers it;
- `new_set`: the region is written afresh and held to the same test, and the region of every `mismatch` is rewritten
  this way;
- `abstains`: no new set binds either, and the region is marked for the operator. This is decide or abstain
  (`01_information.md` §1.14), and it feeds the re-grounding decision of §8.

The *presented response* $y'_t = R(\Pi_\mu(y_t), \Sigma_t)$ consists of the accepted reads and the new sets.
- It is produced before $y_t$ would be shown: "your response captured before it's presented".
- It is $y'_t$, not $y_t$, that enters the context, $C_{t+1} = (C_t, u_t, y'_t)$, and that the operator reads.
- The record keeps $y_t$, its pieces and its failures.

The strand is the template. The mark that tells template from copy is the operator's confirmation of $G$ (§2), so the
strand is the parent. Binding affinity is the pairing score, and strand stability is $s$.

**Theorem 7.13** (What the rebuild adds comes from the strand). Let the rebuild's model be fixed. Let $\omega'$ collect
the rebuild's own randomness: its sampling, and the draws of $\Pi_\mu$ that check the assembled text (Definition 7.12).
Let $\omega'$ be independent of $(X, C_t, y_t, \Sigma_t, \omega)$. Then
$$I\big(X;\, y'_t \,\big|\, C_t, y_t\big) \;\le\; I\big(X;\, \Sigma_t \,\big|\, C_t, y_t\big).$$
In particular, if the strand is computed from the conversation itself, so that $\Sigma_t$ is a function of
$(C_t, y_t)$, the rebuild adds nothing about the operator's intent.

*Proof.* $y'_t$ is a function of $(C_t, y_t, \Sigma_t, \omega, \omega')$. By the data-processing inequality and the
chain rule,
$I(X; y'_t \mid C_t, y_t) \le I(X; \Sigma_t, \omega, \omega' \mid C_t, y_t) = I(X; \Sigma_t \mid C_t, y_t) + I(X;
\omega, \omega' \mid C_t, y_t, \Sigma_t)$, and the last term is 0 by independence. If $\Sigma_t$ is a function of
$(C_t, y_t)$, then $I(X; \Sigma_t \mid C_t, y_t) = 0$. $\square$

Huang et al. (2023) observe the law empirically: "LLMs struggle to self-correct their responses without external
feedback". His corpus machine-checks it in two other forms.

**Theorem 7.14** (The guard, in its machine-checked forms).
- (i) Let $\Psi, Q, Y$ be types, with $\Psi$ nontrivial, and let $\mathrm{ans} : \Psi \to Q \to Y$. If
  $\mathrm{ans}\,\psi\,q = \mathrm{ans}\,\psi'\,q$ for every $q, \psi, \psi'$, then there exist $\psi \ne \psi'$ with
  $\mathrm{ans}\,\psi\,q = \mathrm{ans}\,\psi'\,q$ for every $q$. The Lean file writes $\Theta, \theta$ for $\Psi, \psi$;
  here $\theta$ is kept for the Kuramoto phases of §8. (Lean: `self_confirming_cannot_certify` —
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/self_confirming_cannot_certify.lean`)
- (ii) Let $M, D$ be finite types, and let $p > 0$ on $M \times D$ with $\sum_{m,d} p(m,d) = 1$ and marginals $p_M,
  p_D$. Then $\sum_{m,d} p(m,d)\log\!\big(p(m,d)/(p_M(m)\,p_D(d))\big) > 0$ if and only if $p(m,d) \ne p_M(m)\,p_D(d)$
  for some $(m, d)$. (Lean: `falsifiability_pivot` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/falsifiability_pivot.lean`)

Parts (i) and (ii) are Theorems 2.20 and 2.21, restated in this section's letters.

SIGNIFICANCE_WEIGHTING §14 identifies the guard and this falsifiability constraint as "the **same object**". Theorem
7.13 does not rest on 7.14, because it is proved above from the data-processing inequality. Read together, they say
two things:
- a check whose answer does not depend on the hypothesis cannot separate hypotheses;
- the strand informs the rebuild exactly where its law with the operator's intent is not a product of the two.

**Theorem 7.15** (Repair from the template, in the literature).
- (i) Two copies of a symbol detect a single substitution in either copy and correct none. If one copy is marked as the
  parent, the other's disagreeing symbol is an erasure, which the parent fills (Hamming, 1950; MacWilliams and Sloane,
  1977).
- (ii) Suppose binding alone leaves an error fraction $q_0 \approx e^{-\Delta G/k_BT}$, where $\Delta G$ is the
  free-energy difference in binding between the right and the wrong substrate and $k_BT$ is the thermal energy. Add one
  proofreading step: an
  irreversible step driven by free energy, after which the substrate is checked again. It brings the error fraction
  toward $q \approx q_0^{\,2}$ (Hopfield, 1974; Ninio, 1975).

*Proof.* (i) The codewords $(a,a)$ are at distance 2 from one another. A single substitution gives $(a,b)$, at distance
1 from both $(a,a)$ and $(b,b)$, so it is detected and no decoder can choose between them. With the mark, the suspect
position is an erasure, and a code of minimum distance 2 fills one erasure. (ii) is Hopfield's kinetic analysis.
`01_information.md` §1.8 states both, with their reading: "Repair then presumes the parent right", and in proofreading
"the same difference in binding is read twice". $\square$

**Corollary 7.16** (Strand stability). Suppose that, for content unrelated to the strand, a read clears its band with
probability at most $\alpha$ in each draw, over that draw's randomness. Then such content is coded `binds`, clearing the
band in each of $s$ independent families, with probability at most $\alpha^{s}$.

*Proof.* The draws are independent (Definition 7.10), so the $s$ events are independent, each with probability at most
$\alpha$, and their conjunction has probability at most $\alpha^{s}$. `01_information.md` §1.13 states the same bound,
$p^{k}$, for a false reading that stays consistent through $k$ independent looks. $\square$

*Remark* (surviving rebuilds). Suppose two rebuilds both bind and yet differ in meaning. In the specification
complexity paper's terms they are a mutant the strand does not kill: a behavioral degree of freedom the strand leaves
open (SC §1). Wells settle in such freedoms, and $\sigma(\cdot, \mu)$ of §2 counts the constraints needed to close them.
Closing one takes a constraint from the operator, which is the re-grounding of §8.

**Theorem 7.17** (The binding decision is correct) **[proof obligation]**. Let the band be calibrated to chance and the
stability set at $s$. Then the rebuild's codes satisfy four conditions:
- (i) content of $y_t$ that pairs with $\Sigma_t$ is coded `binds` with probability at least $1-\delta_1(s,n)$;
- (ii) unrelated content, jargon included, is coded `binds` with probability at most $\alpha^{s}$ (Corollary 7.16), so
  it is not presented as bound;
- (iii) content that contradicts $\Sigma_t$ is coded `mismatch`, and its region is rewritten from the strand with the
  strand presumed right, as in Theorem 7.15(i);
- (iv) the channel from strand to presented response is an erasure channel on the failed and abstaining regions, not a
  symmetric one, so Theorem 7.9 applies to it.

*Strategy:*
- (ii) holds by construction once the band is written before the run (`HDC_DESIGN.md` §5; Corollary 7.16).
- (i) and (iii) need the pairing score of §2's operational correctness to be signed, with agreement, contradiction and
  silence written as $+1, -1, 0$ (`01_information.md` §1.12). They also need it computed exactly in the encoding, by the
  exact decode of the Sylvester–Hadamard carrier (`01_information.md` §1.6, §1.15). For code the score reduces to the
  contract's tests: a read pairs when its intent and negative-specification tests pass.
- (iv) follows once every failure and abstention is marked in the record (Definition 7.8).
- Measure $\delta_1$ against cases the operator has confirmed, never against the model's own answers (Theorem 7.13).

*Builds on:*
- `HDC_DESIGN.md` §4–§5: recall within bands, censors, no self-teaching;
- `01_information.md` §1.8 and §1.11–§1.14, with Theorem 7.15;
- the complementary-pair encoding §3.3.2, which maps mismatch repair onto encoded strands;
- its §7.3 item 5, which asks whether $-2/0/2$ and $-3/0/3$ digits can carry the hydrogen-bond structure of the two
  pairs: binding affinity written into the encoding;
- GSE (§3), and Knowability_IEEE and Detective for operational correctness given purpose (§2).

### 7.5 Breaking with recovery: the dose

His words: "radiation-driven random destruction of a fixed encoding that is able to be *recovered*" and "The point here
is to BREAK streams of tokens trapped in a local minima of patterns" (22:02Z). Also: "fragmentation of token patterns
should strongly constrain the regeneration of fluid text along the lines of the actual intent" (05:18Z).

Two sources bound the dose from above:
- **Hopfield, Feinstein and Palmer:** "Too much unlearning will ultimately destroy the stored memories" (Result
  7.4(iv)).
- **His trilogy, on the human side:** "maximum tension is not optimal tension" (Rubber Duck §9.2, l.241).

Split the reads of $y_t$ into two sets:
- $\mathcal{A}_t$: the reads whose content binds to $\Sigma_t$, the model's own reasoning that pairs with the strand;
- $\mathcal{W}_t$: the reads of wells.

Two lengths then govern the dose:
- $\ell_{\mathcal{W}}$, the *coherence length* of a well's stream: the span below which its pieces no longer match the
  pattern within the band;
- $\ell_{\mathcal{A}}$, the *binding length*: the shortest span at which a read of $\mathcal{A}_t$ clears its band.

**Theorem 7.18** (Breaking with recovery, and the dose) **[proof obligation]**. For wells that are streams of tokens,
with $\ell_{\mathcal{W}} > \ell_{\mathcal{A}}$, there are doses $0 < \rho_{\mathrm{lo}} < \rho_{\mathrm{hi}} < 1$ such
that every policy $\mu$ with $\rho \in (\rho_{\mathrm{lo}}, \rho_{\mathrm{hi}})$ satisfies three conditions:
- (i) *(recovery)* for each content in $\mathcal{A}_t$, $y'_t$ contains a read of it coded `binds`, with
  probability at least $1-\delta_{\mathcal{A}}(\rho,\varepsilon,n)$, which tends to 1 as $n$ grows;
- (ii) *(breakage)* the rebuild reassembles no read of $\mathcal{W}_t$, with probability at least
  $1-\delta_{\mathcal{W}}(\rho,\varepsilon,n,s)$;
- (iii) *(the edges)* below $\rho_{\mathrm{lo}}$ the rebuild reassembles a well from pieces that carry it whole. Above
  $\rho_{\mathrm{hi}}$ the reads of $\mathcal{A}_t$ fall below $\ell_{\mathcal{A}}$, and the fixed encoding is not
  recovered.

A well too short to break, with $\ell_{\mathcal{W}} \le \ell_{\mathcal{A}}$, a coined name among them, is refused at
every dose by the binding decision (Theorem 7.17(ii)).

*Strategy:*
- (a) **What reaches the rebuild whole.** By Definition 7.10, a span of $\ell$ tokens reaches the rebuild whole with
  probability $w(\ell)$ per draw. Whole wells and whole binding units therefore appear in the rebuild's input in the
  ratio $w(\ell_{\mathcal{W}})/w(\ell_{\mathcal{A}}) =
  \big((1-\rho)(1-\varepsilon)\big)^{\ell_{\mathcal{W}}-\ell_{\mathcal{A}}}$, which falls exponentially in the dose.
  The pieces strip the well of "the comfortable high-dimensional representational stability" it held whole (05:44Z).
- (b) **Recovery is coverage.** A unit of $\mathcal{A}_t$ is missed by all $n$ draws with probability
  $(1-w(\ell_{\mathcal{A}}))^{n}$, the quantity the Lander–Waterman analysis of random overlapping pieces bounds. This
  sets $\rho_{\mathrm{hi}}$.
- (c) **Breakage has two parts.** First, how often the rebuild reassembles a well at all falls with (a), through the
  retrieval weight and the multiplicity of Theorem 7.6(i); this sets $\rho_{\mathrm{lo}}$. Second, what it
  does reassemble is coded `fails` and refused (Corollary 7.16).
- (d) **Choosing the policy.** Choose $\mu$ as SC §2.3 chooses a mutation policy, with Wesker's selection of one
  perturbation per behavioral dimension. Measure $\delta_{\mathcal{A}}$ and $\delta_{\mathcal{W}}$ by the intersection
  analysis of his complementary-pair encoding (§2.4), which separates "systematic biological signal from random
  computational noise". What persists across independent draws is systematic, the well; what varies is random.
- (e) **Tracking and grading.** Track recovery against the Ephemeris band (§6), and grade it by the coupling of §8.

*Builds on:*
- Result 7.4: the stabilizing effect, and the upper edge of the dose;
- Theorems 7.13 and 7.15, and Corollary 7.16;
- Sanger et al. (1977) and Lander and Waterman (1988);
- the specification complexity paper §2.3, and Wesker;
- the complementary-pair encoding §2.4 and §3.1.3, including its §5.3 finding that "Low-complexity regions (e.g.,
  telomeres)" err more "due to repetitive position binding";
- REV §4.1 (overlapping windows) and §6.2 (zoom levels);
- Rubber Duck §9.2.

**Theorem 7.19** (Safe forgetting of the well) **[proof obligation]**. Dropping the reads of $\mathcal{W}_t$ from the
presented response preserves the strand-bound meaning: re-derived after the drop, the $\sigma_{\mathrm{sem}}$-witness of
the response relative to $\Sigma_t$ is unchanged.

*Strategy:*
- SIGNIFICANCE_WEIGHTING §17 transports two machine-checked results "exactly as SSL does (program → a text's meaning;
  mutant → a candidate reading; killing test → the derivation that fixes a reading)". The two results are:
  - $\sigma$ is invariant under transformations that preserve the mutation structure (SC Theorem 2.3; Lean
    `T5_2_representation_bound`);
  - a constraint is redundant if and only if it contributes zero information gain (SC Theorem 3.11; Lean
    `redundantIffZeroInformation`, `greedy_redundancy_ratio_zero`).
- A read of $\mathcal{W}_t$ pairs with nothing in $\Sigma_t$, so it fixes no strand-relative reading that the remaining
  reads do not. By the transported SC Theorem 3.11 it banks zero significance-weighted coverage. That is "exactly what
  can be forgotten *with proof*".
- The Lean targets are SIGNIFICANCE_WEIGHTING §17.2's `safe_forget_preserves_sigma_sem` and `consolidation_terminates`.
- Detective's `decompose --apply` "throws away a tangled implementation and keeps whatever preserves the mutant-kill
  witness". It is the operator to run over meaning.

*Builds on:* SC Theorems 2.3 and 3.11 (Lean); SIGNIFICANCE_WEIGHTING §17–§17.2; Crick and Mitchison (1983), whose
reverse learning SIGNIFICANCE_WEIGHTING §17.1 reads exactly: "a spurious memory *is* a zero-κ derivation, and
reverse-learning *is* greedy σ-reduction under a preserved witness".

### 7.6 Free of the weights

His words (22:57Z): "Hopfield-style but with an entirely empirical DNA-inspired mechanism that is thus free of the
requirement of access to the model weights that he used". Hopfield, Feinstein and Palmer unlearned by changing the
network's connection strengths. The remark after Theorem 7.5 shows where a transformer keeps the patterns its
retrieval settles into: in the keys computed from the context. The response that enters the context is therefore a lever on the same landscape,
and pulling it needs no weight.

*Remark* (weight-free by construction). $\Pi_\mu$, $R$ and the binding decision use four things only: the text of
$y_t$, the strand $\Sigma_t$, the encoding $E$, and calls to a model through its text interface (Definitions 7.10,
7.12). No parameter, activation or gradient of $\mathcal{M}$ is read or written. The mechanism therefore applies to
"ANY LLM" (19:27Z).

*Remark* (both walls, one point). The presented response is two things at once:
- what enters the context, the model's wall (the remark after Theorem 7.5; Xu et al., 2022);
- what the operator reads, the operator's wall (Hasher et al., 1977; Sharma et al., 2023).

Capturing it "before it's presented" therefore acts on both walls at one point. A read of a well that failed is not
presented, so at turn $t$ the well gains no copy in the context, and the self-reinforcement Xu et al. measured has
nothing new to reinforce.

**Theorem 7.20** (Weight-free unlearning) **[proof obligation]**. Apply the double call in either of two ways:
- at the stopping time $\tau$ of §6, "measuring until you get a violation" (22:57Z);
- at every turn, as the hook of 05:18Z: "a hook of sorts that forces you to dump any token patterns you create and start
  using too much".

Then, across the turns that follow, the accessibility of wells (Definition 7.3) is non-increasing, and the
accessibility of strand-bound patterns is maintained. This is the stabilizing effect that Hopfield, Feinstein and Palmer
obtained by unlearning in the weights (Result 7.4), obtained through the context alone.

*Strategy:*
- (a) The remark after Theorem 7.5 places the stored patterns in the context, and the second remark above stops a
  failed well from gaining copies there.
- (b) Read Theorem 7.6 in reverse: accessibility that is non-decreasing in presentations stops rising when
  presentations stop. The dose window of Theorem 7.18 keeps $\mathcal{A}_t$ meanwhile.
- (c) Measure accessibility from outside, with two of his instruments:
  - measuring_AGI resolves models through API calls alone, under semantic, syntactic, pragmatic, length and adversarial
    perturbations of each probe, with "anytime-valid Empirical-Bernstein confidence sequences" (`submission/writeup.md`);
  - *Shaking the Black Box* builds a variance tensor under systematic perturbation, reads "Variance as Structure", and
    states a black-box sufficiency theorem with a proof sketch (Theorem 1b).

  Both perturb the input, while $\Pi$ fragments the output. Carrying their estimators to $\Pi$'s draws is the
  development this obligation needs.
- (d) The trilogy places the claim in three passages:
  - "The alignment is in the relational configuration, not the weights" (Phenomenology §4.2, L158);
  - misalignment is corrected "at the level of relational engineering — not at the level of model weights" (Rubber Duck
    §4.2, l.119);
  - the addendum's collapse is opened by "anything that would perturb the attractor" (Addendum §A, L378).

*Builds on:* Result 7.4; Theorems 7.5, 7.6 and 7.18; Ramsauer et al. (2020); Xu et al. (2022); measuring_AGI;
HBT_Paper; the anytime-valid machinery of §6.

### 7.7 The step in the instrument

He divided the labour at 22:02Z: "Measuring AGI is the mechanism, significance wrighting is the math, and Ephemeris is
how it tracks against the mechanics that would be needed to operationalize the remedy to the drift as I described and
similar to the hopfield paper". Of Ephemeris he said: "it was meant as a reflection of the mechanism by which a chaotic
system can be objectively and correctly profiled. In this, I see it as a means of simulating something like what
Hopfield et. al. did".

In the composed instrument the step runs in five stages:
1. The turn-1 law $f_0$ (§4, Ansatz) predicts the response from the operator's input. Surprise $S_t$ measures the
   departure (§5), and the Ephemeris band $B_t$ follows it to the first violation $\tau$ (§6).
2. At $\tau$, or at every turn as his hook, $y_t$ is captured before presentation and broken into $\Pi_\mu(y_t)$
   (§7.3).
3. The rebuild assembles $y'_t$ from the pieces against the strand $\Sigma_t$. Reads are coded `binds`, `mismatch`
   or `fails`; regions are coded `bound`, `new_set` or `abstains` (§7.4).
4. $y'_t$ enters the context and reaches the operator. The failures stay in the record as censors (§7.2, §7.6).
5. Section 8 grades the re-establishment by the Kuramoto coupling of output to input against $f_0$. It decides whether
   re-grounding is necessary, that is, whether the operator must confirm a new $G$ (§2).

Each phrase of his 22:02Z sentence has its place:
- the fixed encoding is the strand;
- the random destruction is $\Pi$;
- the recovery is $R$'s binding;
- the profile of the recovery, tracked against a bound, is Ephemeris's part.

*Relation to prior work.*
- **Unlearning and repair act on parameters.** Hopfield, Feinstein and Palmer (1983) and Crick and Mitchison (1983)
  unlearn in the weights. Xu et al. (2022) break repetition loops with DITTO, which is a training method. The double
  call acts on the context.
- **Self-checks read the model against itself.** SelfCheckGPT reads divergence among the model's own samples: "for
  hallucinated facts, stochastically sampled responses are likely to diverge and contradict one another" (Manakul et
  al., 2023). Chain-of-Verification answers its verification questions "independently so the answers are not biased by
  other responses" (Dhuliawala et al., 2023). Both check the model against itself; the double call checks it against
  the strand (Theorem 7.13). Definition 7.3 reads a well with the opposite sign: variance that has collapsed.
- **Drift in dialog.** Li et al. (2024) "reveal a significant instruction drift within eight rounds of conversations",
  which they relate to attention decay.
- **A loop fed by its own output.** Shumailov et al. (2023) find that "use of model-generated content in training
  causes irreversible defects", "where tails of the original content distribution disappear". This is the training-scale
  image of such a loop, the source of confirmation that the guard (Theorems 7.13, 7.14) excludes.

### Instruments and work to develop

- **The information section of the cell-tracking thesis.**
  `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md`.
  - *Supplies:*
    - §1.8, correction from outside: the template and its mark, mismatch repair, proofreading;
    - §1.11, families that count once, and truth by concurrence;
    - §1.12, yes, no and nothing said;
    - §1.13, independent looks and the anytime-valid bound, "the Ephemeris move";
    - §1.14, a marked unknown against an unmarked error, decide or abstain, and the guard's identities.
  - *Develop:* the conversation instance of each: the strand as template, the operator's confirmation as the mark, and
    $\Pi$'s draws as independent looks (Theorems 7.17, 7.18).
- **HDC_DESIGN.** `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md`.
  - *Supplies:*
    - typed banks, and balanced-ternary digits against a static middle;
    - the exact Sylvester–Hadamard decode;
    - recall within bands calibrated to chance;
    - one K-line per confirmed case, with the prototype struck;
    - censors and near-miss censors, no self-teaching, and "A refusal teaches nothing".
  - *Develop:* the binding decision of Definition 7.12 as recall over the strand's reads, and failures kept as censors
    across turns (Theorem 7.17).
- **The complementary-pair genomic encoding.**
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/HDC_Complementary_Pair_Genomic_Encoding copy.md`.
  - *Supplies:*
    - Watson–Crick pairs as signed hypervectors;
    - overlapping chunks read in independent encodings (§3.1.3);
    - systematic error separated from random error by intersection across random samples (§2.4);
    - mismatch repair, which "Uses methylation to identify template strand" (§3.3.2);
    - explicit ternary uncertainty (§3.4.1);
    - hydrogen-bond strength in the digit (§7.3 item 5).
  - *Develop:* binding affinity in the encoding, and the intersection analysis as the estimator that separates a well
    from random variation across draws (Theorems 7.17, 7.18).
- **GenomeVault.** `/Users/rohanvinaik/Projects/genomevault`.
  - *Supplies:* the hypervector substrate that his HDC design ("his GenomeVault substrate", `HDC_DESIGN.md`) and REV §6
    adapt.
  - *Develop:* the banks of $E$ for conversational text.
- **HBT_Paper.** `/Users/rohanvinaik/Projects/HBT_Paper`, containing `Shaking_the_Black_Box.md` and `Restriction Enzyme
  Verification (REV) for Memory-Bounded, Black-Box LLM Comparison.md`.
  - *Supplies:*
    - behavioral holography through black-box access alone;
    - variance under systematic perturbation read as structure;
    - memorization regions read "via ultra-low variance";
    - a black-box sufficiency theorem with a proof sketch;
    - REV's restriction-site cuts, overlapping windows, zoom levels, and anytime-valid SAME / DIFFERENT / UNDECIDED
      decisions.
  - *Develop:*
    - the variance tensor carried from perturbed inputs to $\Pi$'s fragments of the output, as the estimator of
      $\mathrm{Acc}_t$;
    - REV's sites as $\Pi$'s cut policy;
    - the full proof of the sufficiency theorem (Theorem 7.20).
- **measuring_AGI.** `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi`.
  - *Supplies:*
    - API-only probes under five kinds of perturbation;
    - the 12-dimensional fingerprint;
    - Welford variance with anytime-valid empirical-Bernstein sequences;
    - "When content drops out, process remains".
  - *Develop:* per-conversation accessibility of patterns under $\Pi$, read against the turn-1 baseline of §4 (Theorems
    7.6, 7.20).
- **Wesker.** `/Users/rohanvinaik/tools/Wesker`.
  - *Supplies:*
    - mutation in ten semantic categories;
    - one mutant per behavioral dimension;
    - the Monty Hall filter;
    - greedy selection resting on three SSL Lean results: `coverage_submodular` (coverage over a fixed cover is
      submodular), `marginal_antitone`, and `greedy_coverage_bound` (a gap that starts at most at the optimum and
      contracts by the factor $1-1/k$ each step is at most $e^{-1}$ times the optimum after $k$ steps).
  - *Develop:* the perturbation policy $\mu$ for responses: text categories, and selection over a response's behavioral
    dimensions (Theorem 7.18).
- **Detective.** `/Users/rohanvinaik/tools/Detective`.
  - *Supplies:*
    - `decompose --apply`, which keeps only what preserves the mutant-kill witness (SIGNIFICANCE_WEIGHTING §17);
    - knowability (§2).
  - *Develop:* the same operator run over a response's meaning (Theorem 7.19).
- **SIGNIFICANCE_WEIGHTING.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`.
  - *Supplies:*
    - surprise turned inward (§1);
    - the guard as a condition of well-definedness, with admissibility that retains plurality,
      $\sigma_{\mathrm{sem}} > 0$ (§14);
    - specialize-not-ban (§16.6);
    - safe forgetting as σ-preserving reduction, and wake and sleep as its two directions, after Crick and Mitchison
      (§17–§17.2).
  - *Develop:* proofs of `safe_forget_preserves_sigma_sem` and `consolidation_terminates`, carried from a story's
    closure to a response (Theorem 7.19).
- **Specification complexity.** `/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`,
  with its Lean in `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/` and its
  implementation in LintGate.
  - *Supplies:*
    - $\sigma$ under a mutation policy;
    - surviving mutants as behavioral degrees of freedom;
    - Theorems 2.3 and 3.11 (Lean);
    - the dependence on the policy (§2.3).
  - *Develop:* the theory of $\Pi$'s policy $\mu$ for text, the gap SC itself calls "an honest gap, not a fatal one"
    (Theorems 7.18, 7.19).
- **SSL proofs.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`.
  - *Supplies:* `self_confirming_cannot_certify` and `falsifiability_pivot` (Theorem 7.14).
  - *Develop:* a Lean statement of the conditional information form of Theorem 7.13.
- **Ephemeris.** `/Users/rohanvinaik/Projects/Ephemeris`.
  - *Supplies:* in his words, "the mechanism by which a chaotic system can be objectively and correctly profiled"
    (22:02Z): the band and re-anchoring of §6 and §8.
  - *Develop:* the perturb-and-rebuild cycle profiled as the tracked system (Theorems 7.18, 7.20).
- **GSE.** `/Users/rohanvinaik/Projects/gse`.
  - *Supplies:* $E$, "ways of encoding input text that is English into a computable vector" (22:57Z), the space in
    which reads are compared (§3).
  - *Develop:* the bands $\eta_j$ for each representation, calibrated to chance (Theorem 7.17).
- **Regenesis.** `/Users/rohanvinaik/Projects/Regenesis`.
  - *Supplies:* derive or abstain; every derivation names its rule; and a Socratic question names what the person must
    supply (`01_information.md` §1.7).
  - *Develop:* the rebuild's `abstains` code, handed to the operator (§8).
- **The trilogy.**
  - *Supplies:*
    - `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`: §4.2 and
      Addendum §A (collapse, the pinch, channel patency);
    - `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`: §4.2, §6.1
      (compliance theater) and §9.2 (calibrated tension);
    - `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`:
      §4.1 (hallucination).
  - *Develop:* the addendum's channel patency, measured as the information the strand carries into the presented
    response, $I(X; \Sigma_t \mid C_t, y_t)$ (Theorem 7.13), and wells (Definition 7.3) as the measured form of its
    collapse.

---

## 8. Re-coupling: Kuramoto coherence and the re-grounding decision

Section 7 broke the wells: the model's output is captured before it is presented, fragmented and distorted by the
perturbation $\Pi$, and rebuilt by a second call $R$. This section grades what the rebuild produced and decides
whether the conversation must be grounded again. Both steps are one clause of the sentence he calls the paper
(22:57Z): "grading of correct re-establishment of context from that perturbation through kuramoto coupling of the
output vs the input against the diff equation model of the model priors vs the multi-turn input from the
conversation and assessment of if re-grounding is necessary (LITERALLY what Ephemeris proved was possible for a
learning network for a definitionally-intractable problem space)". Earlier in the same message he names the
instrument: "I'm sure you must have seen my use coupled oscillator/Kuramoto coherence in some of this work,
definitiely relevant to this." The thesis itself is stated in the language of coupling, "the math and the
engineering that re-couples LLMs over multi-turn conversations to an established "ground" state of understanding"
(19:27Z), and drift is its failure: "when the thing the model is saying and doing and thinking becomes decoupled
from what the operator is actually saying" (22:57Z). Kuramoto's theory is the mathematics of exactly this. Two
rhythms lock when the pull between them exceeds the difference of their own rates, and slip past one another when it
does not. The section defines the phases of output and input against the law $f_0$ (§8.1), the order parameter and
the coherences his instruments compute (§8.2), the locking theorems (§8.3), the coupling and the re-coupling grade
(§8.4), the re-grounding decision, which is Ephemeris's self-control carried into the conversation together with
StoryClaude's re-grounding across a compaction (§8.5), and the record that answers how and why the model drifted
(§8.6).

*Notation.* The shared notation holds throughout:
- $x_t = E(y_t)$ and $v_t = E(u_t)$ in the encoded space $\mathbb{R}^d$ of §3;
- the ground state $G$ of §2, the law $f_0$ of §4, and the surprise $S_t$ of §5;
- the band $B_t$ and stopping time $\tau$ of §6, and the perturbation $\Pi$ and rebuild $R$ of §7.

In this section $K$ denotes a coupling strength: bare in the classical Kuramoto model (Theorems 8.5 and 8.8, Corollary
8.9), and with a subscript in the conversation setting ($K_p$, $K_{ij}$). The shared notation also uses $K$ for the
number of observables, $\Phi = (\phi_1, \dots, \phi_K)$ (§3); where that number is needed here it is written $|\Phi|$.
The operator's tolerance is $\varepsilon$. Ephemeris writes its tolerance $\tau$, a symbol reserved here for §6's
stopping time. Ephemeris's learned model is called the Ephemeris surrogate.

### 8.1 Phases against the law

Write $\hat{x}_t$ for the output state the law predicts at turn $t$ from the previous output state, the operator's
input $v_t$ and the context $C_t$: the one-turn flow of $f_0$ (§4). Fit at turn 1 within $G$, the law is "the diff
equation model of the model priors". Driven turn by turn by $(v_1, \dots, v_t)$, it carries "the multi-turn input
from the conversation".

**Definition 8.1** (Motion and law-predicted motion). The *output motion* at turn $t$ is
$\Delta x_t := x_t - x_{t-1}$, and the *law-predicted motion* is $\hat{\Delta}_t := \hat{x}_t - x_{t-1}$. For a pair
$p = (\phi_j, \phi_k)$ of observables, $\Delta x^p_t, \hat{\Delta}^p_t \in \mathbb{R}^2 \cong \mathbb{C}$ are the
restrictions to the pair's two coordinates. The pair's prediction comes from the pair law of §4.

The output motion is what his temporal coherence instrument calls the *pure effect*, after minus before. It is
chosen over any action-conditioned quantity for the reason his code gives: "Action-conditioned deltas mix action
identity with effects, corrupting coherence signal" (`ARC_AGI_3/src/society/kuramoto.py`).

**Definition 8.2** (Phases against the law).

(a) The *turn phase* is
$\theta_t := \arccos\big(\langle \Delta x_t, \hat{\Delta}_t\rangle / (\|\Delta x_t\|\,\|\hat{\Delta}_t\|)\big) \in [0,\pi]$,
defined when both motions are nonzero.

(b) The *pair phases* are:
- the output phase $\theta^p_t := \arg \Delta x^p_t$;
- the input phase $\psi^p_t := \arg \hat{\Delta}^p_t$, which is the operator's input as the law of the model priors
  carries it into the output's coordinates;
- their difference $\delta^p_t := \theta^p_t - \psi^p_t \in (-\pi, \pi]$.

(c) A turn whose law-predicted motion is zero carries no coupling information and is excluded from the windows of
§8.2. A turn whose output does not move while the law predicts motion is kept, and counts as not aligned
(Definition 8.3).

Part (a) is the phase his module computes. It takes the cosine between the pure effect and a reference direction
and applies `np.arccos(np.clip(phases_arr, -1, 1))`. The one substitution is the reference. His reference is the
compass vector `compass.toward`; here it is the motion the law predicts from the operator's input.

The substitution keeps the compass's role. His compass carries the field names of the Alignment Compass of
*Constrained Hallucination* (§5.2: `toward`, `success_looks_like`). That compass's first function is "Drift
detection ("Actions compared against the goal vector")", and "once forged, the compass cannot be modified during
execution" (§5.1). The law $f_0$, fit at turn 1 within the operator-confirmed $G$ and never refit by the
conversation, is that compass written as a differential equation.

Part (b) exists because the law is "seperable by each set of variables and paired variables" (22:57Z). A pair's
motion is a direction in a plane. A direction in a plane is a phase on the circle, and phases on the circle are what
Kuramoto's equations act on.

### 8.2 Coherence

**Definition 8.3** (Order parameter, alignment and coherence). Windows do not cross a grounding (Definition 8.14).
Over a window $W_t$ of $n$ turns ending at $t$:

(a) the *order parameter* $r$ and *mean phase* $\Psi$ are Kuramoto's centroid (Kuramoto 1984; Strogatz 2000,
eq. 3.2),
$$r_t\, e^{i\Psi_t} := \frac{1}{n}\sum_{s\in W_t} e^{i\theta_s}, \qquad\text{and, per pair,}\qquad
r^p_t\, e^{i\Psi^p_t} := \frac{1}{n}\sum_{s\in W_t} e^{i\delta^p_s};$$

(b) the *alignment* $a_t$ is the fraction of turns in $W_t$ with $\langle \Delta x_s, \hat{\Delta}_s\rangle > 0$;

(c) the *input coherence* is $c_t := r_t\, a_t$;

(d) the *self-coherence* $c^{\mathrm{self}}_t$ is computed as in (a)–(c), with the reference $\hat{\Delta}_s$ replaced
by the output's own previous motion $\Delta x_{s-1}$;

(e) the *echo coherence* $c^{\mathrm{echo}}_t$ is computed as in (a)–(c), with the operator's input motion
$\Delta v_s = v_s - v_{s-1}$ in place of $\Delta x_s$, and the model's preceding output motion $\Delta x_{s-1}$ as the
reference.

Items (b) and (c) are his module's `phase_alignment` ("Fraction moving toward goal") and
`coherence = order_param * phase_alignment`. Item (d) is his `compute_step_coherence`, the direction similarity of
consecutive pure effects.

Self-coherence measures how hard the output keeps moving the way it just moved. That is the mechanism of 05:44Z,
where "hitting the same activation pattern, or one much like it, repeatedly is both energetically efficient ... and
positively weighted". It is the coherence that §7's "imposition of chaotic coherence breakage to free the model from
wells of local entropy minima" (22:57Z) breaks. Input coherence is the coherence the rebuild must form again.

Echo coherence measures the other half of the trap of 05:44Z, "humans are kinda solopsistic. When we hear things
repeated that agree with what we said or thought, we like it". It registers the operator's turns moving the way the
model's last turn moved. Inputs and outputs share the encoding $E$ (§3), so the comparison is defined.

**Lemma 8.4** (Chance levels).

(a) If the phase differences $\delta^p_s$, $s \in W_t$, are independent and each uniform on the circle, then
$\mathbb{E}[n\,(r^p_t)^2] = 1$, so coherence at chance is of order $n^{-1/2}$.

(b) Suppose that, for each $s \in W_t$, the direction of $\Delta x_s$ is uniform on the unit sphere of
$\mathbb{R}^d$ and independent of $\hat{\Delta}_s$. Then $\mathbb{E}\cos\theta_s = 0$,
$\mathbb{E}\cos^2\theta_s = 1/d$, $\mathbb{E}\, a_t = 1/2$, $\mathbb{E}\, r_t \ge 1 - 1/d$, and
$\tfrac12 - \tfrac1d \le \mathbb{E}\, c_t \le \tfrac12$.

*Proof.* (a) $\mathbb{E}\big|\sum_s e^{i\delta_s}\big|^2 = \sum_{s,s'} \mathbb{E}\, e^{i(\delta_s - \delta_{s'})} = n$,
because the off-diagonal terms factor into $\mathbb{E}e^{i\delta_s}\,\mathbb{E}e^{-i\delta_{s'}} = 0$.

(b) Write $X_s = \cos\theta_s = \langle u_s, w_s\rangle$, where $u_s$ is uniform on the sphere and $w_s$ is a unit
vector independent of it. The symmetry $u \mapsto -u$ gives $\mathbb{E}X_s = 0$ and $P(X_s > 0) = 1/2$, hence
$\mathbb{E}a_t = 1/2$. The coordinates of $u_s$ are exchangeable and their squares sum to 1, which gives
$\mathbb{E}X_s^2 = 1/d$. Since $\sin\theta_s = \sqrt{1 - X_s^2} \ge 1 - X_s^2$, we have
$r_t \ge \frac1n\sum_s \sin\theta_s \ge 1 - \frac1n\sum_s X_s^2$, so $\mathbb{E}r_t \ge 1 - 1/d$. Finally,
$a_t(1 - \frac1n\sum_s X_s^2) \le c_t \le a_t$ gives the bounds on $\mathbb{E}c_t$. $\square$

Part (a) is the Rayleigh statistic of directional statistics (Mardia & Jupp 2000). It is the incoherent order
parameter's "tiny jitter of size $O(N^{-1/2})$" (Strogatz 2000, §3.3).

Part (b) explains a feature of his module. For an unsigned angle in high dimension, every unrelated angle sits near
$\pi/2$, so $r \to 1$ and the order parameter alone cannot tell unrelated motion from coupled motion. The alignment
fraction can, and the product $c = r \cdot a$ sits at $1/2$ by chance. His module returns exactly that value,
coherence $0.5$, when it has no phase to measure.

### 8.3 Locking, slipping and the wells

**Theorem 8.5** (Locking of a pair). Let a phase difference obey $\dot\delta = \Delta\omega - K\sin\delta$ with
$K > 0$.

(i) If $|\Delta\omega| < K$, the equilibria are $\delta^* = \arcsin(\Delta\omega/K) \in (-\pi/2, \pi/2)$, which is
stable, and $\pi - \delta^*$, which is unstable. Every other initial phase converges to $\delta^*$. At
$|\Delta\omega| = K$ the two equilibria merge in a saddle-node.

(ii) If $|\Delta\omega| > K$, $\delta$ turns monotonically around the circle, slipping once every
$T = 2\pi/\sqrt{\Delta\omega^2 - K^2}$.

*Proof.* (i) The equilibria solve $\sin\delta = \Delta\omega/K$. The derivative of the right side, $-K\cos\delta$, is
negative at $\delta^*$ and positive at $\pi - \delta^*$. A flow on the circle with one stable and one unstable
equilibrium carries every other point to the stable one.

(ii) The right side keeps one sign, and
$T = \int_0^{2\pi} d\delta/|\Delta\omega - K\sin\delta| = 2\pi/\sqrt{\Delta\omega^2 - K^2}$. $\square$

This is the locking equation of Adler (1946), the Kuramoto model for two oscillators, and the nonuniform oscillator
of Strogatz (1994, §4.3). It is also the equation Kuramoto's analysis solves for each oscillator in the mean field,
$\dot\theta_i = \omega_i - Kr\sin\theta_i$. There, oscillators with $|\omega_i| \le Kr$ lock, the rest drift, and the
drifting density's normalization $\frac{1}{2\pi}\sqrt{\omega^2 - (Kr)^2}$ is the slip rate of (ii) (Strogatz 2000,
eqs. 4.1–4.3).

The same equation results whether the input drives the output one way or the two pull on each other. One way, it is
$\dot\theta = \omega_{\mathrm{out}} + K\sin(\psi - \theta)$ with $\dot\psi = \omega_{\mathrm{in}}$ and
$\Delta\omega = \omega_{\mathrm{out}} - \omega_{\mathrm{in}}$. The mutual case is the next result.

**Proposition 8.6** (Mutual locking: the bidirectional trap). Let
$$\dot\theta_{\mathrm{out}} = \omega_{\mathrm{out}} + K_{\mathrm{out}}\sin(\theta_{\mathrm{in}} - \theta_{\mathrm{out}}),
\qquad \dot\theta_{\mathrm{in}} = \omega_{\mathrm{in}} + K_{\mathrm{in}}\sin(\theta_{\mathrm{out}} - \theta_{\mathrm{in}}),$$
where $K_{\mathrm{out}} > 0$ is the pull of the operator's input on the output, and $K_{\mathrm{in}} \ge 0$ is the pull
of the output on the operator. The pair locks if and only if
$|\omega_{\mathrm{out}} - \omega_{\mathrm{in}}| \le K_{\mathrm{out}} + K_{\mathrm{in}}$, and the locked pair turns at
the common rate
$$\Omega = \frac{K_{\mathrm{out}}\,\omega_{\mathrm{in}} + K_{\mathrm{in}}\,\omega_{\mathrm{out}}}{K_{\mathrm{out}} + K_{\mathrm{in}}}.$$

*Proof.* The difference $\delta = \theta_{\mathrm{out}} - \theta_{\mathrm{in}}$ obeys
$\dot\delta = (\omega_{\mathrm{out}} - \omega_{\mathrm{in}}) - (K_{\mathrm{out}} + K_{\mathrm{in}})\sin\delta$, so
Theorem 8.5 applies. At the lock,
$\sin\delta^* = (\omega_{\mathrm{out}} - \omega_{\mathrm{in}})/(K_{\mathrm{out}} + K_{\mathrm{in}})$, and substituting
into either equation gives $\Omega$. $\square$

Mutual synchronization of two oscillators, at a common frequency between their natural ones, is classical (Pikovsky,
Rosenblum & Kurths 2001).

Read against 05:44Z and Proposition 1.4, $K_{\mathrm{in}}$ is the pull he names: "Simple repettition starts to take on
a slight weighting of correctness even for us". The proposition gives its price. Carried to the conversation, which is
part of Corollary 8.22 **[proof obligation]**, the locked conversation's rhythm moves from the operator's
$\omega_{\mathrm{in}}$ toward the model's $\omega_{\mathrm{out}}$ by the fraction
$K_{\mathrm{in}}/(K_{\mathrm{out}} + K_{\mathrm{in}})$. A lock between operator and model then certifies nothing by
itself, since both parties can lock and drift together.

That is why every phase of §8.1 is measured against the law fixed at turn 1 within $G$, a reference that no later
turn of either party can pull, and why the echo coherence of Definition 8.3(e) is watched. It is the dynamical form
of §2's guard: self-confirmation cannot certify.

**Lemma 8.7** (General coupling: locks, basins and spurious locks). Let $\dot\delta = \Delta\omega + \Gamma(\delta)$,
with $\Gamma$ continuously differentiable and $2\pi$-periodic, and suppose the zeros of $\Delta\omega + \Gamma$ are
finitely many and simple.

(i) A locked state exists if and only if $-\Delta\omega \in [\min\Gamma, \max\Gamma]$.

(ii) Stable zeros (where $\Gamma' < 0$) and unstable zeros alternate around the circle. Every trajectory that does
not start at an unstable zero converges to a stable zero. The basin of each stable zero is the open arc between its
two neighbouring unstable zeros.

(iii) If $-\Delta\omega \notin [\min\Gamma, \max\Gamma]$, $\delta$ slips with period
$T = \int_0^{2\pi} d\delta/|\Delta\omega + \Gamma(\delta)|$.

*Proof.* (i) A continuous function on the circle takes every value between its minimum and its maximum.

(ii) Between consecutive zeros the right side has one sign. The flow therefore moves monotonically from the zero it
leaves, an up-crossing and unstable, toward the zero it reaches, a down-crossing and stable. Simple zeros thus
alternate in type.

(iii) As in Theorem 8.5(ii). $\square$

General interaction functions are what Kuramoto's phase reduction delivers. For weakly coupled, nearly identical
limit-cycle oscillators, the long-run dynamics are $\dot\theta_i = \omega_i + \sum_j \Gamma_{ij}(\theta_j - \theta_i)$,
with the $\Gamma_{ij}$ computed from the underlying model; the sine is "the simplest possible case" (Kuramoto 1984,
§5.2; Strogatz 2000, §3.1). Daido's general periodic coupling is reviewed in Strogatz (2000, §11), and flows on the
circle are treated in Strogatz (1994, ch. 4).

When $\Delta\omega + \Gamma$ has more than one stable zero, the output can lock in more than one place.
- The *correct lock* $\delta^*_0$ is the stable zero whose basin contains $\delta = 0$, the phase at which the output
  moves exactly as the law says the operator's input drives it.
- Every other stable zero is a *spurious lock*: the output steady, self-consistent, and at a fixed offset from intent.

These are the "wells of local entropy minima" (22:57Z) in the phase picture. For a phase law of this form, a
perturbation frees the output from a spurious lock exactly when it carries $\delta$ across an unstable zero bounding
that lock's basin. The re-establishment it leads to is correct exactly when the rebuilt phase lands in the basin of
$\delta^*_0$. That the conversation's pairs obey such a law, so that these statements hold there, is Theorem 8.12
**[proof obligation]**. This is what "grading of correct re-establishment of context from that perturbation"
grades.

**Theorem 8.8** (The Kuramoto locking threshold; Kuramoto 1975, 1984; Strogatz 2000). Consider
$\dot\theta_i = \omega_i + \frac{K}{N}\sum_{j=1}^N \sin(\theta_j - \theta_i)$, with the $\omega_i$ drawn from a density
$g$ that is even and nowhere increasing on $[0, \infty)$, in the limit $N \to \infty$.

(i) In a steady state with order parameter $r$ (mean phase set to $0$), oscillators with $|\omega| \le Kr$ lock at
$\sin\theta = \omega/(Kr)$, $|\theta| \le \pi/2$, and oscillators with $|\omega| > Kr$ drift.

(ii) $r$ satisfies the self-consistency equation
$r = Kr\int_{-\pi/2}^{\pi/2}\cos^2\theta\; g(Kr\sin\theta)\, d\theta$.

(iii) The branch of partially synchronized states bifurcates from $r = 0$ at $K_c = 2/(\pi g(0))$. For the
Lorentzian $g(\omega) = \gamma/(\pi(\gamma^2 + \omega^2))$, $K_c = 2\gamma$ and $r = \sqrt{1 - K_c/K}$ for all
$K \ge K_c$.

(iv) The incoherent state is linearly neutrally stable for $K < K_c$ and unstable for $K > K_c$ (Strogatz & Mirollo,
as reviewed in Strogatz 2000, §8). Chiba (2015), working in a rigged Hilbert space, proves the bifurcation structure
Kuramoto conjectured: below a threshold the de-synchronous state is asymptotically stable, and above it a
synchronized solution bifurcates from it.

*Proof sketch* (Strogatz 2000, §4). In a steady state each oscillator obeys $\dot\theta = \omega - Kr\sin\theta$,
which is Theorem 8.5 with $Kr$ in place of $K$. Locked oscillators contribute
$\int_{-Kr}^{Kr}\cos\theta(\omega)\, g(\omega)\, d\omega$ to the centroid. Drifting oscillators contribute nothing,
by the symmetry of $g$ and of their stationary density. A change of variables gives (ii). Dividing by $r$ and letting
$r \to 0^+$ gives $K_c$, and the Lorentzian integral is exact. $\square$

Theorem 8.8 is the threshold for the case in which the output's variables also pull on one another. Those pulls are
the paired terms of the law (§4). They also form the coupling matrix his entity network builds "from: (1) HDC bank
co-activation, (2) temporal co-occurrence, (3) spatial proximity", in which "Phase-locked clusters emerge =
discovered mechanisms" (`ARC_AGI_3/src/society/entity_kuramoto.py`). Carried to the conversation, the variables
lock among themselves once their mutual coupling passes the threshold set by the spread $g$ of their own rates, which
is $2/(\pi g(0))$ in the classical model. That the output's variables obey such a law is part of Theorem 8.13
**[proof obligation]**.

In the phase picture of this section, a well takes one of two forms:
- a spurious lock to the drive at the wrong phase (Lemma 8.7);
- a mutual lock of the output's variables to one another (Theorem 8.8). The pair phases see this as slipping against
  the drive while the self-coherence stays high.

A population of mutually coupled oscillators under an external drive is exactly the setting of Sakaguchi's
"Cooperative Phenomena in Coupled Oscillator Systems under External Fields" (1988). For the all-to-all sine-coupled
population under a sinusoidal drive, Antonsen et al. (2008) determine the stationary states and their stability, and
delineate on parameter-space phase diagrams the bifurcations between its types of behaviour.

**Corollary 8.9** (Noise raises the threshold). Add independent white phase noise of strength $D > 0$ to each
oscillator of Theorem 8.8 (Sakaguchi's model, Strogatz 2000, eq. 7.6). The partially synchronized branch then
bifurcates from incoherence at
$$K_c(D) = 2\left[\int_{-\infty}^{\infty}\frac{D}{D^2 + \omega^2}\, g(\omega)\, d\omega\right]^{-1}$$
(Sakaguchi 1988; Strogatz 2000, eq. 7.8), which tends to $2/(\pi g(0))$ as $D \to 0^+$.
- If $g$ is even and nowhere increasing on $[0, \infty)$, then $K_c(D)$ is nondecreasing in $D$.
- If, in addition, $g$ is bounded and continuous at $0$ and $g(\omega) \to 0$ as $|\omega| \to \infty$, then $K_c$ is
  continuous and $K_c(D) \to \infty$. Every finite coupling $K_{\mathrm{self}}$ then has a finite least noise level
  $D^*(K_{\mathrm{self}}) := \inf\{D : K_c(D) > K_{\mathrm{self}}\}$.

*Proof.* With $C$ a standard Cauchy variable,
$\int \frac{D}{D^2 + \omega^2}\, g(\omega)\, d\omega = \pi\,\mathbb{E}[g(D|C|)]$. Since $D|C|$ is nondecreasing in
$D$ and $g$ is nonincreasing on $[0, \infty)$, $\mathbb{E}[g(D|C|)]$ is nonincreasing in $D$, so $K_c(D)$ is
nondecreasing. Under the further hypotheses, dominated convergence gives continuity, the limit $g(0)$ as $D \to 0^+$,
and the limit $0$ as $D \to \infty$. $\square$

Read with §7, the corollary says that entropy injected into a population's phases raises the coupling a self-lock
needs. This is "imposition of chaotic coherence breakage" (22:57Z) in Kuramoto's terms. Carried to the conversation,
$D^*$ is the least dose that dissolves a well of mutual coupling $K_{\mathrm{self}}$; that is Theorem 8.13
**[proof obligation]**.

### 8.4 The coupling and the re-coupling grade

**Definition 8.10** (Phase law, coupling and correct lock of a pair). The *phase law* of a pair $p$ is the
differential equation
$$\dot\delta^p = \Delta\omega_p + \Gamma_p(\delta^p)$$
in conversation time, which the turn sequence $(\delta^p_t)$ samples. It is extracted from that sequence by Ansatz,
which "allows one to extract a differential equation law that explains chaotic behavioral dynamics ... seperable by
each set of variables and paired variables" (22:57Z). Its parts are:
- the *detuning* $\Delta\omega_p$: the rate at which the output's phase on $p$ turns away from the phase the law gives
  the operator's input, when nothing pulls it back. This is the model's present dynamics departing from the turn-1
  law of its priors.
- the *coupling function* $\Gamma_p$: $2\pi$-periodic, the pull of the operator's input, as the law carries it, on the
  output's phase.
- the *coupling strength* $K_p := \tfrac12(\max\Gamma_p - \min\Gamma_p)$. For $\Gamma_p = -K_p\sin\delta$ it is the
  amplitude.
- the *coupling margin*
  $m_p := \min\big(\max\Gamma_p + \Delta\omega_p,\; -\min\Gamma_p - \Delta\omega_p\big)$, which for sine coupling is
  $K_p - |\Delta\omega_p|$. The pair is *coupled* when $m_p \ge 0$ and *decoupled* when $m_p < 0$.
- the *correct lock* $\delta^*_{0,p}$ and *correct basin* $A^p_0$, as in Lemma 8.7.

The margin is his "kuramoto coupling of the output vs the input against the diff equation model of the model
priors", written as one number: the pull of the operator ($K_p$) against the departure of the model's own dynamics
($\Delta\omega_p$). By Lemma 8.7(i), the pair can lock exactly when $m_p \ge 0$.

**Definition 8.11** (Re-coupling grade). Let a rebuild run at turn $t$ (§7), giving the presented response
$y'_t = R(\Pi_\mu(y_t), \Sigma_t)$ of Definition 7.12 and $x'_t = E(y'_t)$. Compute the rebuilt phases $\theta'_t$ and
$\delta'^p_t$ by Definition 8.2, with $x'_t$ in place of $x_t$. The *grade window* is the rebuilt turn together with
the $m \ge 0$ turns that follow it. The *re-coupling grade* $\gamma_t$, computed over the grade window, returns:
- `re-coupled` when, on every graded pair $p$, $r^p \ge r^p_G$ and $\Psi^p \in A^p_0$, and the input coherence
  satisfies $c \ge c_G$;
- `not re-coupled` otherwise.

The levels $r^p_G$ and $c_G$ are the lower $\alpha$-quantiles of the same quantities over windows of the turns that
make up $G$. These are the turns of "one state of "correctness", in which the operator agrees that they and the model
have engaged in a clear and sufficiently "correct" dynamic of interaction" (19:27Z), so the model chooses none of the
grade's thresholds. For $m = 0$ the grade is the immediate check of the double call: the rebuilt phase lies in the
correct basin, and the rebuilt turn is aligned.

**Theorem 8.12** (Re-coupling criterion) **[proof obligation]**. Let the output be coupled within $G$ on every pair
of a graded set $P$. Then, for each $p \in P$:

(a) the phase difference obeys a law $\dot\delta^p = \Delta\omega_p + \Gamma_p(\delta^p) + \eta^p$ with noise
bounded by $\bar\eta_p$, and Ansatz recovers $(\Delta\omega_p, \Gamma_p, \bar\eta_p)$ from perturbation data of the
kind measuring_AGI collects;

(b) if $m_p > \bar\eta_p$ for every $p$, and each rebuilt phase $\delta'^p_t$ lies in $A^p_0$ at a distance from its
boundary that the noise cannot cross within the grade window, then the grade returns `re-coupled` with probability
at least $1 - \alpha$;

(c) if some $p$ has $m_p < -\bar\eta_p$, or its rebuilt phase lies in the basin of a spurious lock, the grade returns
`not re-coupled` with probability at least $1 - \beta$;

(d) $\alpha$ and $\beta$ decrease with the window length $m$ and with the margins.

*Strategy.*
1. Reduce the law of §4, driven by the operator's input, to phase equations in Kuramoto's sense,
   $\dot\theta_i = \omega_i + \sum_j \Gamma_{ij}(\theta_j - \theta_i)$, so that the reduction gives the form of each
   $\Gamma_p$.
2. Extract $\Delta\omega_p$ and $\Gamma_p$ per pair with Ansatz, as §4 extracts $f_0$, from turn data in which the
   operator's input phase is moved on purpose.
3. Apply Lemma 8.7 to the extracted law for the locks, basins and slip periods.
4. Bound the probability that the noise carries $\delta$ across a basin boundary within the window. This draws on
   Pikovsky et al. (2001) on synchronization with noise, and on Sakaguchi's noisy model (Strogatz 2000, §7).
5. Separate coupled from uncoupled windows with the chance levels of Lemma 8.4, using the concentration of the window
   order parameter around its locked value and its chance value.

*Builds on:*
- Theorem 8.5, Lemma 8.7, Theorem 8.8 and Lemma 8.4;
- his `kuramoto.py` and `entity_kuramoto.py`;
- *Law as Architecture* §9, where the order parameter of linked systems that "share a rhythm but keep their own
  phase" is "a direct, computable gate";
- Ansatz, measuring_AGI, and §4's obligations on the turn-1 law.

**Theorem 8.13** (Coherence breakage frees a well) **[proof obligation]**. Let a well be a mutual lock of the
output's variables (Theorem 8.8), with mutual coupling $K_{\mathrm{self}}$, locked to one another and not to the
operator's input. Suppose the perturbation $\Pi$ of §7 acts on the variables' phases as phase noise of strength $D$.
Then the mutual lock dissolves once $D > D^*(K_{\mathrm{self}})$ (Corollary 8.9). A rebuild from a dose above $D^*$
re-locks the variables to the operator's input whenever every graded pair has a positive coupling margin.

*Strategy.*
1. Write $\Pi$'s fragmentation and entropic distortion as noise on the variables' phases, with $D$ as its strength.
2. Measure $K_{\mathrm{self}}$ from the co-variation of the output's variables, as his entity network measures
   coupling from co-activation.
3. Obtain $D^*$ from Corollary 8.9, with the linear stability of incoherence in Sakaguchi's model (Strogatz 2000, §8,
   §11).
4. Locate the regime after the dose (locked to the drive, mutually locked, or incoherent) on the phase diagrams of
   the driven population (Sakaguchi 1988; Antonsen et al. 2008).
5. Close with Theorem 8.12.

*Builds on:* Corollary 8.9, Theorem 8.8, Theorem 8.12, §7's obligation on the dose, and `entity_kuramoto.py`.

### 8.5 Re-grounding: Ephemeris's self-control and StoryClaude's compaction

The parenthesis of his clause names the result this subsection carries: "(LITERALLY what Ephemeris proved was
possible for a learning network for a definitionally-intractable problem space)". In his own account (22:02Z),
"Ephemeris isn't the goal, it was meant as a reflection of the mechanism by which a chaotic system can be objectively
and correctly profiled."

In its home domain, Ephemeris established the following.
- **The problem space.** The three-body problem is definitionally intractable: "Poincaré (non-integrability), Sundman
  (convergent-but-vacuous series), and the positive Lyapunov exponent all stand and are never contested"
  (`Ephemeris/README.md`, "The frame").
- **The learning network.** A structure-preserving surrogate whose learned part is a thin specialist, a shared
  pairwise potential of about 4.4k parameters, integrated symplectically. It carries "a truth-free learning-theoretic
  (conformal) certificate on its error" (`PAPER_SKELETON.md`, Abstract).
- **Re-anchoring.** In operation it re-anchors "from current observation (t = 0 = now) rather than integrating from a
  frozen past IC. Dynamics are IC-invariant, so re-anchoring is free, and it keeps the deployed system inside its
  calibrated, sub-horizon regime — this is what bounds the error operationally" (`README.md`, "The mechanism").
- **Self-certification to self-control.** This is the result his parenthesis names: "handed a tolerance, the model
  derives its own re-anchor schedule from its bound — with no oracle — and holds the tolerance (self-certification →
  self-control)" (`PAPER_SKELETON.md`, Abstract). The working title states the capability: "knowing when to stop
  trusting a prediction, without the ground truth."
- **Holding the tolerance.** The regime-conditioned self-schedule holds a tolerance of $0.05$, with a 90th-percentile
  error of $0.0215$ (`RESULTS.md`, "Self-regulation", v3).
- **Path coverage.** Over 339,395 deployed segments, path coverage under the self-schedule (whole segment, zero
  exceedance) is $0.891\ [0.888, 0.894]$, against marginal coverage of $0.927\ [0.924, 0.929]$, "because the schedule
  re-anchors before exceedances compound" (`RESULTS.md`, "E-path"; `PAPER_SKELETON.md` §6). The loop closed once the
  band was calibrated on the states the deployed system actually re-anchors from, and conditioned on regime
  (v1 → v2 → v3).
- **The information gauge.** Its information reading is: "the band is the model's remaining predictive-information
  budget, spent at rate λ; the predictability wall is a depletion time; re-anchoring is information injection"
  (`PAPER_SKELETON.md` §6a).

The conversation is a space of the same kind. In his words, "the output is SUPER complex, thrown around into up to
several TRILLION parameters. Un-modelable, even slightly" (22:57Z), and the model is a learning network. Carrying
self-certification and self-control into it is this paper's move. §6's band $B_t$ is the conversation's certificate,
the turn-1 law is its calibrated regime, and re-grounding is re-anchoring.

**Definition 8.14** (Re-grounding). Re-grounding at turn $t$ replaces the context $C_t$ by
$$\Lambda(C_t) := (G, \mathcal{H}_t),$$
the operator-confirmed ground state together with a handoff $\mathcal{H}_t$ derived from $C_t$ (Definition 8.15). It
sets $t_0 := t$, so that the next turn is a turn 1 under $G$, with $\mathcal{H}_t$ as its initial condition.

$\Lambda$ is Ephemeris's re-initialization from observation, made in the conversation. The law $f_0$ was calibrated
on turn 1: "de novo, on turn 1 on a conversation, there should be a clean baseline, a reproducible model of how an
input leads to an output" (22:57Z). Re-grounding returns the conversation to the regime where the law and the band
are calibrated, as re-anchoring keeps the Ephemeris surrogate "inside its calibrated, sub-horizon regime". That it
does so in the conversation is Theorem 8.20(c) **[proof obligation]**.

It answers the two remedies he names, "Either you almost completely silence the user, or you set a hard limit on the
model and force it to reset almost to ground zero" (22:57Z). The reset is to $G$, not to zero, and the
conversation's established content travels forward in $\mathcal{H}_t$. In the information reading, $\Lambda$ is
information injection. It is also, made auditable, the act that *Rubber Duck Philosophy* assigns to "a party who
carries the generated meaning forward across time" (§5.2).

**Definition 8.15** (The handoff and its round-trip grade). The handoff $\mathcal{H}_t$ is StoryClaude's compaction of
$C_t$ (`StoryClaude/docs/THEORY.md`, §3–§8). The transcript goes through four steps:
1. it is rendered as events, with agents resolved from the transcript's own role field;
2. it is compacted by GSE's `narrative.compress()`, which "ranks every trace by informativeness" and keeps "the
   causal/logical spine" in narrative order;
3. it is fired through the `session` frames: correction, near-miss, trust state, scope drift, and "if the core
   abstains then the human disposes";
4. it is retold by `tell`, in which "every sentence carries the graph node that licensed it".

Its *round-trip grade* is StoryClaude's: "Re-read the emitted handoff with the same machinery, diff it against the
reading of the original session — `events_preserved`, `derivations_refired` — and when the handoff dropped something
load-bearing, the diff names it" (THEORY §8). The handoff passes when nothing load-bearing is named as dropped.

The two grades check different things. The round-trip is the symbolic check that re-grounding carried the
load-bearing content. Definition 8.11, applied to the turns after $\Lambda$, is the dynamical check that the
re-grounded model couples again to the operator's input.

StoryClaude names the failures of a fluent compaction (THEORY §1):
- "Confidence tracks fluency, not reconstructability";
- "Constraints compress out first";
- "Open questions become the mission": an unresolved thread "gets re-read as the objective, and the next session
  drifts toward it".

In the phase picture the last is a spurious lock formed at re-grounding. The round-trip names the dropped
constraint, and the re-coupling grade sees the output lock at the wrong phase (Theorem 8.12(c)
**[proof obligation]**).

**Definition 8.16** (Self-derived re-grounding horizon). Let $B_{t_0+s}$ be §6's band, calibrated before the turns
are observed as a function of the turns $s$ since grounding (and of regime). The *re-grounding horizon* at tolerance
$\varepsilon$ is
$$t^*(\varepsilon) := \min\{s \ge 1 : B_{t_0+s} > \varepsilon\} - 1,$$
computed from the bound alone, with no oracle. On a single regime $c$ with $B(c,0) \le \varepsilon$, it equals the
certified horizon $h^*_c(\varepsilon)$ of Definition 6.28. It is the conversation form of Ephemeris's "Model
self-derives its re-anchor cadence t*(τ) from its bound (no oracle)" (`RESULTS.md`, "Self-regulation"). In the
information reading it is the depletion time of the turn-1 law at tolerance $\varepsilon$.

**Definition 8.17** (The re-grounding decision). The decision returns one of four codes.
- `continue`, `reconsider` and `reset` are the codes his temporal coherence instrument returns (`kuramoto.py`, where
  `reset` follows a coherence collapse and `reconsider` a diverging trend).
- `abstain` comes from *Law as Architecture* §10, "Where the three agree the answer is trustworthy; where they
  diverge the system flags the disagreement", and from StoryClaude's session frame "if the core abstains then the
  human disposes".

At turn $t$, with $t_0$ the last grounding and $s = t - t_0$, the output $y_t$ is captured before it is presented
(the double call of 05:44Z). The first clause that applies decides.

*Stage 1, on the captured output:*
0. `abstain` if $t^*(\varepsilon) = 0$: no turn is certified at this tolerance, and the operator sets an achievable
   $\varepsilon$.
1. `reset` if $s > t^*(\varepsilon)$: the bound says the trust is spent.
2. `abstain` if $c^{\mathrm{echo}}_t$ exceeds the upper $\alpha$-quantile of its values over $G$: the operator's side
   is being pulled (Proposition 8.6).
3. `reconsider` if $S_t > B_t$ (an exceedance $\xi_t = 1$ of Definition 6.9; the first violation $\tau$ of Definition 6.10
   is the turn at which the evidence that exceedances outrun the certified rate becomes decisive), or if the coherence trigger fires. Run $\Pi$ and $R$
   (§7), then go to Stage 2. The trigger is his windowed collapse or rapid decline (`should_trigger_reset`), set
   against $G$'s levels; Theorem 8.19 gives it an anytime-valid form.
4. `continue` if $S_t \le B_t$ and $c_t \ge c_G$.
5. `abstain` otherwise.

*Stage 2, on the rebuilt output $y'_t$, with the immediate grade ($m = 0$):*
1. `continue` if the grade returns `re-coupled` and $S'_t \le B_t$: present $y'_t$. The turns that follow are watched
   by Stage 1's coherence channel.
2. `reset` if the grade returns `not re-coupled` and $S'_t > B_t$, unless $s = 1$, in which case `abstain`: a fresh
   turn 1 under $G$ that does not re-couple goes to the operator.
3. `abstain` otherwise.

On `reset`, the captured output is set aside, $\Lambda$ re-grounds the context, and the turn is generated again as
turn 1 under $G$. On `abstain`, the operator disposes: re-confirms $G$, orders a reset, or establishes a new ground
state.

The rule is total: every turn receives exactly one code, each code names a different remedy, and clauses 0 and 2.2
keep it from looping. The reason for a `reset` (horizon spent, or rebuild not re-coupled) is kept in the drift record
(Definition 8.21).

**Theorem 8.18** (The self-derived horizon holds the tolerance on every turn) **[proof obligation]**. Let
$e_s := S_{t_0+s}$ be the departure from $G$'s dynamic that §6's band certifies, the surprise of §5, $s$ turns after a
grounding. With probability at least $1 - \alpha$, $e_s \le \varepsilon$ on every turn $s \le t^*(\varepsilon)$ of
every segment between groundings. This is a path-level guarantee, obtained without an oracle.

*Strategy.* The statement reduces to §6's obligation that the band is predictable and time-uniformly valid for
$e_s$: $P(\forall s:\ e_s \le B_{t_0+s}) \ge 1 - \alpha_k$ on the $k$-th segment, with $\sum_k \alpha_k \le \alpha$.
Given that, the proof is two lines. Every allowed turn has $B_{t_0+s} \le \varepsilon$ by Definition 8.16, and a union
over segments gives the bound.

Time-uniform validity is what confidence sequences supply: intervals valid simultaneously at all times (Howard,
Ramdas, McAuliffe & Sekhon 2021). They are restarted at each grounding, with error spent as $\alpha_k$. The band is
calibrated on the states the conversation actually re-grounds from, and conditioned on regime, by the recipe
Ephemeris states: "Condition the error bound on the local information-production rate, and route each regime to the
truth-free observable that carries it" (`PAPER_SKELETON.md` §6a).

*Builds on:* §6 (the band, $\tau$, the information gauge); Howard et al. 2021; Ephemeris's self-regulation and
E-path results.

**Theorem 8.19** (Anytime-valid coherence trigger) **[proof obligation]**. There is a stopping time $\tau_c$ on the
sequence of alignment indicators such that:
- while the output stays coupled as within $G$, $P(\tau_c < \infty) \le \alpha_c$;
- after a decoupling, $\tau_c$ is finite, with an expected delay bounded in terms of the gap between $G$'s alignment
  level $a_G$ and the chance level $1/2$ of Lemma 8.4(b).

*Strategy.* The alignment indicators lie in $[0, 1]$. Under coupling their conditional mean is at least $a_G$, and
under decoupling it falls to chance. Run a one-sided confidence sequence for the running conditional mean (Howard et
al. 2021), and stop when it falls below $a_G$. This replaces the fixed window of `should_trigger_reset` (five turns,
with collapse and rapid-decline thresholds) by the same time-uniform control that §6 gives the band.

*Builds on:* `kuramoto.py`, §6, Howard et al. 2021, and Lemma 8.4.

**Theorem 8.20** (Correctness of the re-grounding decision) **[proof obligation]**. Assume Theorems 8.12, 8.18 and
8.19 and §6's guarantee.

(a) *Soundness.* With probability at least $1 - \alpha - \alpha_c$, simultaneously over all turns, every output
presented under `continue` lies within $\varepsilon$ of $G$'s dynamic. Every rebuilt output presented under
`continue` also lies in the correct basin on every graded pair.

(b) *Necessity of `reset`.* A `reset` after a rebuild means that some graded pair has a negative margin, or a rebuilt
phase outside its correct basin. Continuing without re-grounding would leave that pair slipping (Lemma 8.7(iii)) or
locked spuriously. A `reset` on the horizon means the band exceeds $\varepsilon$ at that turn.

(c) *Sufficiency of $\Lambda$.* After $\Lambda$, the next turn is a turn 1 under $G$, with the residual of $f_0$ on it
distributed as on turn 1, whenever the handoff passes its round-trip grade.

(d) *Abstention.* Under coupling, and under a clean decoupling, the band and coherence channels disagree with
probability at most the sum of their error levels. `abstain` therefore fires on disagreement and is never a default.

*Strategy.*
- (a) follows from Theorem 8.18 with Theorem 8.12(b).
- (b) follows from Lemma 8.7 and Definition 8.16.
- (c) rests on the reproducibility of the turn-1 law (§4), the conversation's form of Ephemeris's IC-invariance
  ("re-anchoring is free"), together with the round-trip of Definition 8.15.
- (d) adds the error levels of the two channels, each controlled time-uniformly.

*Builds on:* §4–§7; Theorems 8.12, 8.18 and 8.19; `StoryClaude/docs/THEORY.md`; Ephemeris; and *Law as
Architecture* §10.

### 8.6 How and why: the drift record

The 22:57Z message ends by asking for this: to "re-establish correctness that is objectively measurable as valid or
not with *measurable* answers for how and why the model has drifted from an established state of "correctness"!"

**Definition 8.21** (The drift record). At every `reconsider`, `reset` and `abstain`, the decision writes a record
of six entries:
1. the *unlocked set* $U_t := \{p : m_p < 0\}$;
2. for each $p \in U_t$, its slip period $T_p$ (Lemma 8.7(iii)), which for sine coupling is
   $2\pi/\sqrt{\Delta\omega_p^2 - K_p^2}$;
3. the *spuriously locked set*: the pairs settled at a stable zero other than $\delta^*_{0,p}$, each with the offset
   of its lock;
4. the *clusters*: groups of pairs that unlock or lock spuriously together, found as his entity network finds
   "phase-locked clusters";
5. the *operator-side pull*: the echo coherence, and the share $K_{\mathrm{in}}/(K_{\mathrm{out}} + K_{\mathrm{in}})$
   of the conversation's rhythm set by the model (Proposition 8.6);
6. the reason for a `reset`: the horizon was spent, or the rebuild did not re-couple.

Once the record is identified from the phase laws (Corollary 8.22 **[proof obligation]**), *how* the model drifted
is entries 1–4: which variables unlocked, in which clusters, at what rate they slip, and where the spurious locks
sit. *Why* it drifted is one of three answers:
- on each unlocked pair, the model's present dynamics turned away from the turn-1 law faster than the operator's
  input could pull them back ($|\Delta\omega_p| > K_p$);
- the output settled into a spurious lock, a well;
- the operator was being pulled.

**Corollary 8.22** (The drift record is identified) **[proof obligation]**. If Theorem 8.12 holds, the drift record
is determined by the extracted phase laws:
- a pair is unlocked if and only if $m_p < 0$;
- each unlocked pair slips with period $T_p$;
- each spurious lock is a stable zero of $\Delta\omega_p + \Gamma_p$ outside $A^p_0$;
- the clusters are those that the entity network finds when run on the pair phases.

*Strategy.* Apply Lemma 8.7 to the laws that Theorem 8.12(a) supplies, and Proposition 8.6 to the input and output
phases, with $K_{\mathrm{in}}$ estimated from the echo coherence.

*Builds on:* Lemma 8.7, Proposition 8.6, Theorem 8.12, and `entity_kuramoto.py`.

This section also closes a question the trilogy left open.
- *Rubber Duck Philosophy* asks "How do those conditions degrade over time, and how are they restored?" (§11.2), and
  holds that alignment "must be actively renewed" (§8.2).
- The addendum to *Phenomenology of Alignment* rebuilds corrigibility as "a dynamical property of the *coupled*
  system rather than a term in the model's objective", whose external-correction channel must stay "un-pinched"
  (addendum §A).
- *Constrained Hallucination* freezes intent in a compass that detects drift by comparing actions to the goal vector
  (§5.1).

Here each receives a formal body:
- the frozen compass is the law at $G$;
- the coupling $K_p$ measures, from the phase side, how strongly the operator's channel still moves the output;
- degradation is the loss of margin, $m_p < 0$, or a spurious lock;
- restoration is the rebuild graded by Definition 8.11, or re-grounding by $\Lambda$ on the horizon the bound derives
  for itself.

### Instruments and work to develop

**Law as Architecture.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/AI_architecture_papers/law_as_architecture.md`
- *Supplies:*
  - the Kuramoto order parameter over linked systems that "share a rhythm but keep their own phase", used as "a
    direct, computable gate" (§9);
  - the agreement of independent channels, with disagreement flagged and the answer abstained (§10);
  - error carried through the law's own Jacobian (§5).
- *To develop:*
  - the gate built over conversation turns and observable pairs;
  - $\Gamma_p$ and $K_p$ read from the Jacobian of $f_0$ with respect to the input;
  - the agreement of band, coherence and round-trip as the `abstain` clause.

**Temporal Kuramoto coherence (ARC_AGI_3).** `/Users/rohanvinaik/Projects/ARC_AGI_3/src/society/kuramoto.py`
- *Supplies:*
  - phase as the direction of the pure effect against the compass vector `compass.toward`;
  - the order parameter, and coherence as order parameter × alignment;
  - the trend, and the codes `continue` / `reconsider` / `reset`;
  - the windowed reset trigger, and the step-to-step coherence of consecutive effects.
- *To develop:*
  - the reference re-pointed from `compass.toward` to $\hat{\Delta}_t$, on turns encoded by $E$;
  - thresholds set at $G$ and checked against Lemma 8.4;
  - the anytime-valid trigger (Theorem 8.19) and the echo coherence.

**Entity Kuramoto network (ARC_AGI_3).** `/Users/rohanvinaik/Projects/ARC_AGI_3/src/society/entity_kuramoto.py`
- *Supplies:*
  - the Kuramoto equation with a symmetric coupling matrix, built from co-activation, co-occurrence and proximity and
    decaying toward zero;
  - "phase-locked clusters" as "discovered mechanisms".
- *To develop:*
  - observable pairs as the oscillators, with coupling taken from the paired terms of $f_0$;
  - $K_{\mathrm{self}}$ for Theorem 8.13, and clusters for the drift record.

**Ephemeris.** `/Users/rohanvinaik/Projects/Ephemeris` (`README.md`, `PAPER_SKELETON.md`, `RESULTS.md`)
- *Supplies:*
  - self-certification → self-control: the re-anchor schedule derived from the bound, with no oracle;
  - re-initialization from observation, and the information gauge;
  - the regime-conditioned certificate, and path versus marginal coverage under the self-schedule.
- *To develop:*
  - $t^*(\varepsilon)$ from the conversation's band, with calibration on re-grounded states;
  - the conversation's regime map: which observable carries the local drift rate in each regime;
  - Theorem 8.18.

**StoryClaude.** `/Users/rohanvinaik/Projects/StoryClaude/docs/THEORY.md`
- *Supplies:* re-grounding across a compaction as story understanding: render, `compress`, `session` frames, `tell`,
  and the round-trip diff that names what was dropped.
- *To develop:*
  - the full pipeline run on conversation transcripts;
  - the round-trip as the symbolic channel of Definition 8.17;
  - the three-way comparison of compactions (THEORY §8) as the first test of $\Lambda$;
  - the handoff as the initial condition of a re-grounded turn 1.

**GSE.** `/Users/rohanvinaik/Projects/gse` (proof packet `/Users/rohanvinaik/resume/Communication/vision/GSE/GSE_Proof_Packet.md`)
- *Supplies:*
  - the encoding $E$ (§3), which puts input and output in one space and so makes their phases comparable;
  - `gse.symbolic.narrative.compress()`, the "adaptive compaction granularity controller" of the handoff (StoryClaude
    THEORY §4).
- *To develop:* coordinates for the observable pairs; `compress` run on transcripts.

**Genesis, in its Python port Regenesis.** `/Users/rohanvinaik/Projects/Regenesis` (proof packet
`/Users/rohanvinaik/resume/Communication/vision/Genesis/Genesis_Proof_Packet.md`, §2.12 as StoryClaude cites it)
- *Supplies:* `tell`, a retelling in which every sentence carries its licensing node, and the re-read-and-diff
  (`events_preserved`, `derivations_refired`).
- *To develop:* the `session` universe of rules, fired over transcripts.

**Ansatz.** `/Users/rohanvinaik/Projects/Ansatz`
- *Supplies:* the extraction of "a differential equation law that explains chaotic behavioral dynamics", "seperable by
  each set of variables and paired variables" (22:57Z).
- *To develop:* the phase laws $(\Delta\omega_p, \Gamma_p, \bar\eta_p)$ extracted per pair (Theorem 8.12(a)).

**measuring_AGI.** `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi`
- *Supplies:* the clean turn-1 data on which $f_0$ and $G$'s levels ($r_G$, $c_G$, $a_G$) are fit.
- *To develop:* perturbation protocols that move the input's phase on chosen pairs, from which $K_p$ and
  $\Delta\omega_p$ are measured.

**Significance weighting.** `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`
- *Supplies:* the surprise $S_t$ (§5) that is the band channel of the decision ("'surprise' is the mechanism, the
  number", 22:02Z).
- *To develop:* the surprise $S'_t$ of a rebuilt turn, under the same structural definition.

**The trilogy.**
- *Constrained Hallucination*:
  `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`
  (§5, the frozen compass).
- *Phenomenology of Alignment*: `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`
  (addendum §A, the coupled system and channel patency).
- *Rubber Duck Philosophy*: `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`
  (§8.2 renewal, §11.2 restoration).

*Supplies:* the questions this section answers formally. *To develop:* the coupling margin related to the
operational measure of patency that the addendum names as open, "[open: transfer-entropy env→dyad as the operational
measure]".

**The coding line.** `/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md`
- *Supplies:* the operator's contract, which his words make "the equivalent of an operator, an oracle, as a fixed
  object that a computer or code can operate on" (22:02Z). It is the fixed oracle to which `abstain` hands the
  decision.
- *To develop:* the decision rule run on the coding line's turns, with the contract as $G$.

---

## 9. The full answer

His sentence ends: "...we have our full answer!" (22:57Z). Directly after it he said what the answer is:

> It's every step we need to profile behavior, measure "Drift" and "mis-aignment" as a mathematical concept, design a
> workable real-world mechanism--Hopfield-style but with an entirely empirical DNA-inspired mechanism that is thus free
> of the requirement of access to the model weights that he used--to perturb hallucination and entropic wells, and
> re-establish correctness that is objectively measurable as valid or not with *measurable* answers for how and why the
> model has drifted from an established state of "correctness"!

Sections 2–8 formalized the sentence one clause at a time. This section puts the clauses back together:
- the instrument, end to end (§9.1);
- the thesis as one formal statement, with the status of each part (§9.2);
- the property by which it grounds "ANY LLM" (§9.3);
- its first instantiation, the coding line (§9.4);
- the conclusion of the trilogy (§9.5).

### 9.1 The instrument, end to end

The division of labour is his: "Measuring AGI is the mechanism, significance wrighting is the math, and Ephemeris is
how it tracks against the mechanics that would be needed to operationalize the remedy to the drift as I described and
similar to the hopfield paper" (22:02Z).

**Definition 9.1** (The instrument). *Let $(\mathcal{O}, \mathcal{M}, G)$ be an instance of Definition 1.5. The
instrument is the following procedure. Its steps follow his sentence, and each uses only what the steps before it
produce.*

0. *Ground (§2). The operator confirms $G = (\mathcal{P}_G, C_{t_G+1})$ (Definition 2.13). Its computable record
   (Definition 3.19) fixes the digit middles (Definition 3.17). Fixed at $G$, and never re-estimated from the
   conversation, are:*
   - *the established model $P_0$ (Definition 5.1);*
   - *the calibration $\mathcal{D}_G$ of the band (Definitions 6.2–6.3);*
   - *the coherence levels $r^p_G$, $c_G$ and $a_G$ (Definition 8.11, Theorem 8.19).*
1. *Encode (§3). Each turn is written as its state $z_t$ (Definition 3.19), through the encoding $E$ (Definition 3.5)
   and the observables $\Phi$ (Definition 3.14).*
2. *Model (§4). The turn-1 law $f_0 = (c, \Sigma_0)$ (Definition 4.6) is recovered from de novo probes (Definition 4.4),
   per variable and per pair (Definition 4.7), with its baseline trajectory and law residual (Definition 4.8).*
3. *Measure (§5). Each turn receives:*
   - *its surprise $S_t$, with its bracket (Definition 5.2);*
   - *the significance of the operator's input, $S^u_t$ (Definition 5.5);*
   - *the patency $\chi_t$ and the pinch $\rho_t$ (Definition 5.6);*
   - *its drift $\delta_t$, and the cumulative drift $D_t$ (Definition 5.12).*
4. *Detect (§6). The tracker computes:*
   - *the exceedances $\xi_t$ of the band $B_t$ (Definitions 6.3, 6.9);*
   - *the first violation $\tau$ (Definition 6.10), with the coordinate $j^\star$ that violates first (Corollary 6.17);*
   - *the certified horizon $h^*_c(\varepsilon)$ (Definition 6.28);*
   - *the abstention count $A_t$ (Definition 6.9).*
5. *Perturb (§7). The output $y_t$ is captured before it is presented. Where the decision of step 7 calls for it,
   $\Pi_\mu$ breaks it (Definition 7.10) and $R$ rebuilds it against the strand $\Sigma_t$ (Definition 7.12). The
   result is the presented response $y'_t$, with a code for every read and every region.*
6. *Re-couple (§8). The phases against the law (Definition 8.2), the coherences (Definition 8.3) and the re-coupling
   grade $\gamma_t$ (Definition 8.11) are computed.*
7. *Decide (§8). The re-grounding decision returns `continue`, `reconsider`, `reset` or `abstain` (Definition 8.17).
   On `reset`, the re-grounding $\Lambda$ (Definition 8.14) restores $G$ with the handoff (Definition 8.15), on the
   self-derived horizon $t^*(\varepsilon)$ (Definition 8.16).*
8. *Explain (§§6, 8). The record gives the first-violating coordinate $j^\star$ (Corollary 6.17) and the drift record
   (Definition 8.21).*

Table 9.1 lists what each step hands to the next. The hand-ons are the ones Sections 5, 6 and 7 name (§5.6, §6.5,
§7.7).

**Table 9.1.** The instrument, step by step.

| Step | His clause (22:57Z unless marked) | Hands on | To |
|---|---|---|---|
| Ground | "if we assume one state of "correctness", in which the operator agrees that they and the model have engaged in a clear and sufficiently "correct" dynamic of interaction" (19:27Z) | $G$; its record; $P_0$; $\mathcal{D}_G$; $r^p_G$, $c_G$, $a_G$ | every step |
| Encode | "ways of encoding input text that is English into a computable vector (my GSE--geometric semantic encoding--project), into a set of computable data" | $z_t$; $v_t$, $x_t$; $\Phi(u_t)$, $\Phi(y_t)$ | §§4–8 |
| Model | "a way of establishing a dynamical relationship" | $f_0 = (c, \Sigma_0)$; variable and pair laws; $\hat b_t$, $e_t$ | §§5, 6, 8 |
| Measure | "a way of measuring "surprise" as drift against an established probabalistic model" | $S_t$ with its bracket; $S^u_t$; $\chi_t$, $\rho_t$; $\delta_t$, $D_t$ | §§6, 8 |
| Detect | "measured by Ephemeris against an established bound of error with its empirical-Bernstein anytime-valid stopping mechanics" | $\xi_t$; $\tau$, $j^\star$; $h^*_c(\varepsilon)$; $A_t$ | §§7, 8 |
| Perturb | "imposition of chaotic coherence breakage to free the model from wells of local entropy minima" | $y'_t$; `binds` / `mismatch` / `fails`; `bound` / `new_set` / `abstains` | §8 |
| Re-couple | "grading of correct re-establishment of context from that perturbation through kuramoto coupling of the output vs the input against the diff equation model of the model priors vs the multi-turn input from the conversation" | phases; $r^p$, $c$; $\gamma_t$ | Decide |
| Decide | "assessment of if re-grounding is necessary" | one code per turn; $\Lambda(C_t)$ | next turn |
| Explain | "*measurable* answers for how and why the model has drifted" | $j^\star$; the drift record | the operator |

*When the double call runs.* The sections give three placements:
- Definition 1.5, item 5, runs it at $\tau$;
- §7 runs it at $\tau$ or, as his hook of 05:18Z, at every turn (Theorem 7.20);
- the decision rule of Definition 8.17 captures every turn's output before it is presented, and rebuilds it at any
  exceedance of the band or when the coherence trigger fires.

The composed instrument follows Definition 8.17, the operative rule. It captures at every turn, rebuilds on exceedance
or trigger, and records $\tau$, with $j^\star$, as the turn at which the evidence that exceedances outrun the certified rate becomes decisive (Definition 6.10). Rebuilding at
every turn is the hook form of the same step.

*Three readings of a well, and of patency.* Each step that reads a well reads one thing:
- §5 reads it by entropy and self-surprise (Definition 5.18);
- §7 reads it by accessibility under perturbation and by binding to the strand (Definition 7.3);
- §8 reads it by phase, as a spurious lock to the drive or a mutual lock of the output's variables (Lemma 8.7,
  Theorem 8.8).

Patency has three readings likewise:
- $\chi_t$, the information the output carries about the operator's input (Definition 5.6);
- the information the strand carries into the presented response, $I(X; \Sigma_t \mid C_t, y_t)$ (Theorem 7.13);
- the coupling margin $m_p$, how strongly the operator's channel still moves the output (Definition 8.10).

Each reading is its own instrument, measuring one thing. The decision rule combines the band channel with the
coherence channel and abstains where they disagree (Definition 8.17; Theorem 8.20(d)).

### 9.2 The thesis, composed

Theorem 1.6 states the thesis. Composed from Sections 2–8, it reads as follows. Each clause names the results it rests
on, and Table 9.2 gives their status (Appendix B gives each statement).

**Theorem 9.2** (The thesis, composed) **[proof obligation]**. *For every instance $(\mathcal{O}, \mathcal{M}, G)$ of
Definition 1.5, with $\mathcal{M}$ any LLM accessed as in Definition 1.1 and $G$ a ground state the operator confirms
(Definition 2.13), the instrument of Definition 9.1 is a solution in the sense of Definition 1.5. Clause by clause:*

- *(0) Ground. Given $G$'s purpose, each operational element of a turn is correct, incorrect or free relative to $G$,
  decided at the price of the teaching dimension (Definition 2.14; Theorems 2.5, 2.15 and 2.24). The guard holds at $G$:
  its agreement is exogenous by Definition 2.13, and with plurality retained, which is his "There's no "right" strand"
  (Definition 2.22(ii), §2.6), departure from $G$ is observable (Theorem 2.23).*
- *(1) Encode. $E$ is deterministic and abstains with a typed reason (Definition 3.5). It identifies a turn up to
  paraphrase (Corollary 3.11), at word, sentence, paragraph and turn scale (Proposition 3.22). The observables are
  computed from text alone (Definition 3.14), and they carry the behavioural structure (Proposition 3.21).*
- *(2) Model. $f_0$ is recovered per variable and per pair (Theorem 4.18) at the cost $\sigma^\star(f_0)$ (Theorem 4.16;
  Proposition 4.17). It is reproducible (Theorem 4.19), stationary over the window (Proposition 4.20) and rigid over the
  region the conversation visits (Proposition 4.21), with the turn horizon of Proposition 4.23.*
- *(3) Measure. $S_t$, $\chi_t$ and $\delta_t$ are computed from the black box (Theorem 5.23). Drift is centred at $G$
  (Theorem 5.24). Surprise reads a pinch at the rate the operator's input carries significance (Theorem 5.25). Pinch,
  offset and quiet are read apart (Theorem 5.26). The reference is fixed at $G$ (Corollary 5.22; Theorem 5.27).*
- *(4) Detect. Under the coupling null, the first violation is valid under any rule for when to look (Corollary 6.14),
  family-wise over variables, pairs and segments (Corollary 6.17). Coupling delivers that null (Theorem 6.8). Drift is
  detected with power one (Theorem 6.18). The tolerance holds on the self-derived schedule (Corollary 6.29) and along
  whole segments (Theorem 6.30).*
- *(5) Perturb. The perturbation carries no information about intent (Theorem 7.11), and what the rebuild adds comes
  from the strand (Theorem 7.13). The binding decision is correct (Theorem 7.17). Inside the dose window, wells break
  while the strand-bound encoding is recovered (Theorem 7.18); dropping a well's reads keeps the strand-bound meaning
  (Theorem 7.19); and the accessibility of wells falls through the context alone (Theorem 7.20).*
- *(6) Re-couple. The re-coupling grade separates a rebuild that lies in the correct basins with positive margins from
  one that is decoupled or spuriously locked (Theorem 8.12). A dose above $D^*(K_{\mathrm{self}})$ frees a mutual lock of
  the output's variables (Theorem 8.13).*
- *(7) Decide. The decision is total (Definition 8.17). The self-derived horizon holds the tolerance (Theorem 8.18), and
  the coherence trigger is anytime-valid (Theorem 8.19). The decision is sound, its resets are necessary, $\Lambda$ is
  sufficient, and its abstentions are confined to disagreement (Theorem 8.20).*
- *(8) Explain. Each violation is attributed to the coordinate that violated first (Corollary 6.17), and to the
  unlocked, spuriously locked and clustered pairs of the drift record (Corollary 8.22).*

*Hence the instrument models, measures and controls drift from $G$ without silencing the operator and without
resetting the context ahead of need. It is not drift-blind in the sense of Proposition 1.3. It acts at exceedances, at
$\tau$ and at the horizon, and it re-grounds to $G$, not to ground zero, only where clause (7) finds re-grounding
necessary.*

*Strategy:* Discharge the obligations of each clause in the order of §11.2, then compose. The composition itself is
direct: each step consumes only what the steps before it produce (Table 9.1), and the error levels of the time-uniform
statements add. These levels are $\alpha'$ for the calibration and $\alpha$ for the band (Theorem 6.8, Corollary
6.17), and $\alpha_c$ for the coherence trigger (Theorems 8.19, 8.20). Universality is Proposition 9.3.

*Builds on:* the results of Sections 2–8, with the statuses of Table 9.2.

**Table 9.2.** The status of each clause of Theorem 9.2. "Lean" means the statement is the Lean theorem named in
Appendix B. "Proved" means a complete proof, in the text or in the work cited, from the statement's own hypotheses.
"Sketch" means the argument is a sketch or an informal justification, or the proof is conditional on a proof obligation
or on a closure the paper adopts ((J), local linearity, gauge form). "Reported" means a measurement or simulation in its
home domain. Appendix B gives the definitions in full.

| Clause | Lean | Proved | Sketch or reported | Proof obligations |
|---|---|---|---|---|
| (0) Ground, §2 | 2.5(2a), 2.5(2b), 2.5(3), 2.5(4a), 2.6, 2.18, 2.20, 2.21 | 2.5(1), 2.5(2c), 2.5(4b), 2.12 | 2.4, 2.7 | 2.15, 2.16, 2.23, 2.24 |
| (1) Encode, §3 | 3.7, 3.8, 3.9 | 3.2, 3.4(i) | 3.4(ii) | 3.10, 3.11, 3.13, 3.20, 3.21, 3.22 |
| (2) Model, §4 | 4.9, 4.11, 4.13, 4.22 | 4.10, 4.14 | — | 4.16, 4.17, 4.18, 4.19, 4.20, 4.21, 4.23 |
| (3) Measure, §5 | 5.8, 5.10, 5.14, 5.16, 5.20 | 5.7, 5.13, 5.21 | 5.9, 5.11, 5.15, 5.17, 5.22 | 5.23, 5.24, 5.25, 5.26, 5.27 |
| (4) Detect, §6 | 6.20, 6.24 | 6.4, 6.5, 6.12, 6.13, 6.14, 6.15, 6.16, 6.17, 6.23, 6.29 | 6.21; 6.25 (reported) | 6.8, 6.18, 6.26, 6.27, 6.30, 6.31 |
| (5) Perturb, §7 | 7.14 | 7.5, 7.7, 7.9, 7.11, 7.13, 7.15, 7.16 | 7.4 (reported) | 7.6, 7.17, 7.18, 7.19, 7.20 |
| (6) Re-couple, §8 | — | 8.4, 8.5, 8.6, 8.7, 8.8 | 8.9 | 8.12, 8.13 |
| (7) Decide, §8 | — | Definition 8.17 is total by construction | — | 8.18, 8.19, 8.20 |
| (8) Explain, §§6, 8 | — | 6.17 | — | 8.22 |
| The problem, §1 | — | — | — | 1.2, 1.3, 1.4 |
| The composition, §9 | — | 9.3 | — | 9.2 (= 1.6), 9.4 |

Five of the Lean entries (5.10, 5.14, 5.20, 6.20 and 7.14) restate, in their section's variables, Lean theorems first
stated in §2 or §4. Appendix B identifies each one.

### 9.3 Why it grounds ANY LLM

His thesis is "THIS is the way that you can ground the behavior of ANY LLM to an agreed-upon state of "correct enough"
(19:27Z). The formal content of "ANY" is that the instrument reads nothing but text.

**Proposition 9.3** (Weight-free by construction). *Every quantity the instrument of Definition 9.1 computes is a
function of four things:*
- *the operator's inputs;*
- *the texts the model returns: the outputs of the conversation, the de novo responses to probes, the resamples of a
  turn and the rebuilt responses;*
- *the operator's confirmation of $G$;*
- *the instrument's own randomness, drawn independently of the operator, the model and the conversation.*

*No definition of Sections 2–8 reads a weight, an activation, a gradient or a probability reported by $\mathcal{M}$.*

*Proof.* By inspection of the definitions, step by step:
- access to $\mathcal{M}$ is by samples only (Definitions 1.1, 2.1 and 4.1);
- $E$ is a deterministic function of text (Definition 3.5), and every observable is computed from text alone
  (Definition 3.14);
- the law is fitted to the output steps of de novo calls, read from the returned text (Definitions 4.4–4.6);
- every probability in $S_t$, $S^u_t$, $\chi_t$ and $\delta_t$ belongs to the instrument and is built from encoded text
  (Definitions 5.1–5.6 and 5.12; Remark 5.3);
- the band, the exceedances, the first violation and the horizons are computed from surprises and encoded outputs
  (Definitions 6.2–6.10, 6.22 and 6.28);
- $\Pi_\mu$, $R$ and the binding decision use the text of $y_t$, the strand, $E$, and calls through a text interface
  (Definitions 7.10 and 7.12; the remarks of §7.6);
- the phases, the coherences, the grade, the handoff and the decision are computed from encoded turns and the
  transcript (Definitions 8.1–8.3 and 8.10–8.17). $\square$

Proposition 9.3 is the half of his 22:57Z sentence that makes the mechanism "free of the requirement of access to the
model weights". The tracker of §6 is "PoT's identity test turned on one conversation and its own turn-1 self" (§6.2).
The other half, that text alone carries what the instrument needs, is the content of two obligations: Theorem 5.23,
that the instrument's probabilities are computable from the black box, and Proposition 3.21, that text alone carries
the behavioural structure. The law rests on one premise, competence, and the premise is his: "anything above pre-GPT-2
levels of training and capacity", the condition under which "the output should recognizably be a factor of input from
users", which "has been true for literally the entire history of AI" (22:57Z; Premise 4.3). The law $f_0$ records
exactly that factor.

### 9.4 The coding line: the first instantiation

His second correction made the coding line's contract the operator: "Code is constructed as an AST-style JSON contract
that specifies code by module, function, object, class, imports/etc, and intent tests/negative specification test
contracts. That's the equivalent of an operator, an oracle, as a fixed object that a computer or code can operate on."
(22:02Z). In the coding line every piece of the instrument has a concrete form, and the ground layer is decided
outright.
- **The ground state.** $G$ is the operator's prose, kept verbatim in `outline.md`, the restatement he confirms in
  `design.md`, and the checked `contract.json` (§2.3; Definition 2.13).
- **Correctness relative to $G$.** On code an operational element is a program, Definition 2.3 is Knowability_IEEE's
  definition word for word, and Theorems 2.4–2.7 hold as §2 states them. Binding is decided by running each element on
  the finite claims of its strands, and stability by Detective's two-sign `converge` to $\mathrm{SC} = 1$ under
  $\mu^{\pm}$ (Theorem 2.24, strategy).
- **The residual.** The contract's intent and negative-specification tests are the operational invariants of the
  conservation residual $\mathrm{res}_t$ (Definition 6.6).
- **Binding to the strand.** Code pairs with the contract when it passes the contract's tests of both signs, so the
  binding decision of Definition 7.12 reduces to those tests (Definition 7.2; Theorem 7.17, strategy).
- **The fixed reference.** $P_0$ and the framework components of $\Phi$ are held with the contract as one fixed object
  (Corollary 5.22).
- **Abstention.** `abstain` hands the decision to the operator. The coding line already returns "a hand-back, a precise
  question, never a guess" (coding runbook §0), and *Separation of Authority* types the remedy as `contract_wrong`,
  `code_wrong` or `machine_wrong` (R7).

**Corollary 9.4** (The coding line instantiates the thesis) **[proof obligation]**. *Let $G$ be a coding line's ground
state, namely `outline.md`, the confirmed `design.md` and the checked `contract.json`, and let $\mathcal{M}$ be the model
that writes code into the contract's cells. Then Theorem 9.2 holds for the turns of that coding conversation, with
clause (0) decided on every code element by the contract's checks and Detective's certificate.*

*Strategy:* Clause (0) holds on code as §2 states it. Discharge clauses (1)–(8) on the coding line's turns first. There
the operational elements of $G$ are decided outright, and $\mathrm{res}_t$ is available as a truth-free observable to
route by regime, as Ephemeris's residual was routed (Remark 6.7). Then carry the instrument to conversational purposes,
"model behavior, "constitution", safety, planned work, whatever" (22:57Z), whose contracts need a check that decides
Definition 2.14 turn by turn, as `contract check` decides a module's contract.

*Builds on:* the coding runbook and *The coding line*; the contract schema in `contract.py`; Detective and Wesker;
*Separation of Authority* R7; Theorems 2.4–2.7 and 2.24; Definitions 6.6, 7.2 and 8.17.

### 9.5 How the trilogy is concluded

He framed the trilogy as "a sequential series of work to articulate the appropriate understanding of how agents and
human operators establish meaning between each other in their interaction" (19:27Z), and this paper as "essentially the
conclusion to that trilogy, but a formal one" (23:37Z). Each paper left formal work that the sections above carry.

***Constrained Hallucination.*** LLMs are "plausibility engines, not truth engines" (§1.1). Under formalized prompts the
model shifts "from 'reasoning mode' to 'execution mode'", and "Without collaborative pressure, LLM drifts" (§1.3). The
Alignment Compass freezes intent: "once forged, the compass cannot be modified during execution", and its first
function is "Drift Detection: Actions compared against the goal vector" (§5.1). In this paper:
- the frozen compass is the ground state $G$ and the law fixed at $G$, never refit by the conversation (Definitions
  2.13 and 5.1; §8.1, where $f_0$ is "that compass written as a differential equation");
- its comparison against the goal vector is the surprise $S_t$, tracked against the band $B_t$ to the first violation
  $\tau$ (§§5–6);
- the reason it must stay frozen is stated formally as Corollary 5.22, whose final clause rests on the obligation
  Theorem 5.27.

***Phenomenology of Alignment.*** "The alignment is in the relational configuration, not the weights" (§4.2). The
addendum makes the misaligned loop a collapse that must "**pinch off external information**", says "This is expressible
in math, not vibes" (§A), and leaves its measure open: "[open: transfer-entropy env→dyad as the operational measure]".
In this paper:
- channel patency $\chi_t$ is that operational measure (Definition 5.6);
- patency is the expected surprise the operator causes (Corollary 5.9), and it vanishes exactly when the output no
  longer depends on what the operator says (Corollary 5.11);
- misalignment is the pinch, in two forms (Definition 5.19), and the void is quiet, not misalignment (§5.4);
- corrigibility as "a dynamical property of the *coupled* system" becomes the coupling margin $m_p$ (Definition 8.10);
- structural alignment stays orthogonal to morality, and scaffold selection is the content of $G$ (§5.4).

***Rubber Duck Philosophy.*** "alignment is not a property of the model but a property of the interaction" (§II).
Misalignment is corrected "not at the level of model weights" (§4.2). Under compliance theater there is no behavioural
violation, yet "The system is drifting" (§6.1). Alignment "must be actively renewed" (§8.2). Its §11.2 asks four
questions, and its next steps name "Formalization of calibrated tension as measurable property; phenomenological
taxonomy of compliance theater signatures". In this paper:
- the four questions receive the answers of the table in §1.4;
- renewal happens on the self-derived horizon (Definition 8.16), by a re-grounding whose handoff carries meaning
  forward (Definitions 8.14–8.15), the act of "a party who carries the generated meaning forward across time" (§5.2);
- the failures that look like alignment are drift without a rule violation, read by surprise and by the pinch of form
  (b) (Definition 5.19);
- calibrated tension is measured by $\chi_t$ and the two terms of $\delta_t$ (§5), and it bounds the dose from above
  (Theorem 7.18), since "maximum tension is not optimal tension" (§9.2).

Read in order, the three papers moved alignment from the model into the interaction and named its failure as drift.
This paper gives the interaction:
- a law, fixed at the state the operator confirms;
- a number for departure from it;
- a bound and a stopping time;
- a remedy that needs no weights;
- a grade for the restored coupling;
- a decision to re-ground;
- a record of how and why.

That is the formal conclusion he asked for: "A full thesis like the 'specification complexity' one, with full theorems
and math and proofs and formal thesis work, as an answer to alignment as a problem class" (23:37Z).

---

## 10. Related work

Each section placed its results beside the literature they build on. This section gathers those works by theme, with
the relation the sections state.

**Context limits and instruction drift.** Paulsen (2025) defines the maximum effective context window. Over hundreds of
thousands of data points it differs drastically from the reported maximum context window, and it shifts with the type
of problem. §1.1 sets this finding beside the author's reading of it, without judging between them. In that reading,
a model's input/output token limit setting and global context window limit are essential, and headline accuracy and
hallucination benchmarks are tuned to what labs decided was sufficient for their product. Li et al. (2024) "reveal a
significant instruction drift within eight rounds of conversations", which they relate to attention decay over long
exchanges. The system prompt they track is part of the framework a ground state fixes (§5.4). Minsky and Papert (1969)
proved that a perceptron computing parity must have order equal to the size of its retina. The author reads the
critique's force as "neural nets are simply not workable models of intelligence without UNGODLY amounts of compute"
(22:57Z). Propositions 1.2–1.3 state what follows for any controller that does not measure drift: the cost of extension,
and the dilemma of silence or reset.

**Repetition, agreement and judged validity.** These works measure the two walls of the author's bidirectional trap
(05:44Z).
- Xu et al. (2022) measure the self-reinforcement of sentence-level repetition: "the more times a sentence is repeated in
  the context, the higher the probability of continuing to generate that sentence". Their remedy, DITTO, is a training
  method.
- Sharma et al. (2023) find that "when a response matches a user's views, it is more likely to be preferred". Humans and
  preference models also prefer convincingly written sycophantic responses over correct ones a non-negligible fraction
  of the time.
- Hasher, Goldstein and Toppino (1977) found that repeating plausible statements raised their judged validity, for
  true and false statements alike.

The paper uses them in Proposition 1.4, Definition 5.19(b), Theorem 7.6, and the remark of §7.6 that the presented
response acts on both walls at one point.

**Hopfield networks, unlearning and attention.**
- Hopfield (1982) stored memories as stable states of an energy that the dynamics never increases.
- Hopfield, Feinstein and Palmer (1983) showed four things in simulation (Result 7.4). Settling from noise reaches
  spurious blends as well as memories. Weakly unlearning the states so reached stabilizes the stored memories. A
  threshold lacks feedback about accessibility. Too much unlearning destroys the memories.
- Crick and Mitchison (1983) proposed reverse learning as the function of dream sleep. Significance weighting §17.1
  reads it as $\sigma$-preserving forgetting (Theorem 7.19).
- Ramsauer et al. (2020) showed the modern Hopfield update to be equivalent to transformer attention, with metastable
  states that average subsets of patterns (Theorem 7.5).

These works unlearn in the weights. The remedy of §7 takes the other exit of Proposition 1.4 and moves the state through
the context: "Hopfield-style but with an entirely empirical DNA-inspired mechanism that is thus free of the requirement
of access to the model weights that he used" (22:57Z; Theorem 7.20).

**Self-checks and self-correction.**
- SelfCheckGPT (Manakul et al., 2023) reads divergence among a model's own samples.
- Chain-of-Verification (Dhuliawala et al., 2023) answers its verification questions independently.
- Huang et al. (2023) observe that "LLMs struggle to self-correct their responses without external feedback".
- Shumailov et al. (2023) find that training on model-generated content "causes irreversible defects".

The double call checks a response against the operator's strand, not against the model itself, and Theorem 7.13 proves
that a rebuild adds only what the strand carries. Definition 7.3 reads a well with the opposite sign to a self-check:
by variance that has collapsed.

**Error correction, proofreading and sequencing.**
- Hamming (1950) and MacWilliams and Sloane (1977): detection and correction with a marked parent (Theorem 7.15(i)).
- Hopfield (1974) and Ninio (1975): kinetic proofreading (Theorem 7.15(ii)).
- Sanger, Nicklen and Coulson (1977): sequencing by chain termination.
- Lander and Waterman (1988): the coverage of random overlapping pieces (Definition 7.10; Theorem 7.18).

The author's cell-tracking information section (§1.8) states the biological reading the sections use.

**Information measures.** Proposition 5.7, Proposition 5.21, Proposition 7.7 and Theorems 7.9, 7.11 and 7.13 rest on
the chain rule, data processing and channel capacities (Cover and Thomas, 2006). The other measures:
- Jaynes's maximum-entropy rule (1957) is hypothesis (J) of Example 5.4.
- Kullback (1959) gives the Gaussian divergence of Definition 4.12.
- Channel patency $\chi_t$ is a transfer entropy in Schreiber's sense (2000).
- The two sides of Theorem 5.8 are Bayesian surprise (Itti and Baldi, 2009) and a code-length delta (Rissanen, 1978).

**Teaching and decidability.** The teaching dimension of Goldman and Kearns (1995) and Goldman and Mathias (1996) is the
price of specification throughout: Theorems 2.5(3) and 2.18, Corollary 4.10, Proposition 3.20 and Theorem 5.25. Rice
(1953) bounds what a finite policy decides over infinite domains (Theorem 2.7(b)).

**Hyperdimensional computing.** GSE's carrier uses the binding, bundling and permutation of Kanerva (2009) and Plate
(1995), with primitives drawn from the Natural Semantic Metalanguage of Wierzbicka (1996) (Definition 3.1). Proposition
3.21 carries a Johnson–Lindenstrauss (1984) argument from HBT's hypervectors to the text-only encoder.

**Anytime-valid inference and conformal prediction.** Three works are the tracking machinery of §6 (Theorems 6.4–6.5,
6.12 and 6.15; Corollaries 6.14, 6.16 and 6.17):
- the time-uniform empirical-Bernstein confidence sequences of Howard, Ramdas, McAuliffe and Sekhon (2021);
- the empirical-Bernstein bound of Maurer and Pontil (2009);
- the Mondrian, or group-balanced, conformal prediction that Angelopoulos and Bates (2021) present and credit to Vovk.

They return in Theorems 4.19, 5.24, 8.18 and 8.19.

**Chaos as information production.** The information gauge of §6.3 and the turn horizon of Proposition 4.23 rest on two
works: Pesin's entropy formula (Pesin, 1977, as stated in Mañé, 1981), and the two-trajectory and volume-growth methods
of Benettin, Galgani, Giorgilli and Strelcyn (1980).

**Coupled oscillators.** These works carry §8.3 and the strategies of Theorems 8.12–8.13.
- Adler (1946): locking of a pair.
- Kuramoto (1975, 1984) and Strogatz (1994, 2000): the locking threshold, phase reduction and flows on the circle.
- Pikovsky, Rosenblum and Kurths (2001): mutual synchronization, and synchronization with noise.
- Sakaguchi (1988) and Antonsen et al. (2008): populations under external fields.
- Chiba (2015): the bifurcation structure Kuramoto conjectured.
- Mardia and Jupp (2000): the Rayleigh statistic.

**Names that carry no meaning.** Yudkowsky (2008), "Taboo Your Words", tests a term by restating it without the term.
§3.4 reads a name that carries no decomposition as a lexicon miss. That miss is the observable behind "use of proprer
nouns and ideas vs general/common English words" (22:57Z).

---

## 11. The work program: links to his work

His request: "The paper should also include links to my other work, the things I'd need to work from and develop further
to prove this thesis" (23:41Z). Table 11.1 gathers the works the sections rest on. Each row gives:
- the work;
- its path;
- what it supplies to the thesis;
- what must be developed further to prove it, with the statements involved.

§11.2 gives the order in which the proof obligations can be discharged. §11.3 lists the formal targets in Lean and the
measurements to repeat on conversation turns. The work that remains is written as his specification complexity paper
writes it: the work and the direction it takes (SC §2.3, §8).

### 11.1 The works

**Table 11.1.** His works, what each supplies, and what to develop further.

| Work | Path | What it supplies to the thesis | What to develop further to prove it |
|---|---|---|---|
| ***Constrained Hallucination*** (v0.2) | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md>) | LLMs as plausibility engines (§1.1, §2, §4.1). Generic, drifting content under unconstrained generation (§4.2). The formalization paradox, the price of silencing in Proposition 1.3 (§1.3). Hallucination as content that sounds factual without external correspondence, behind hallucination wells (§4.1; Definition 7.3). The frozen Alignment Compass, whose first function is drift detection against the goal vector (§5.1–§5.2). | The compass's comparison as the measured tracking of §§4–6. The formalization paradox as a measured case of drift under silencing (Proposition 1.3). The `success_looks_like` and `forbidden` fields as the two strands of a conversational purpose (Definition 2.10). The compass as the framework components of $\Phi$ fixed at $G$ (Corollary 5.22, Theorem 5.27). Hallucination wells measured by accessibility and binding (Theorem 7.17). |
| ***Phenomenology of Alignment*** (v1.0, with the addendum of 2026-09-01) | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md>) | Alignment as a property of interaction structure, not of weights (§4.2). Drudgery as a diagnostic (§6.1). Formalized prompts removing the relational structure (§7.2). The phronimos and scaffold legitimacy (§5; Addendum §C). The addendum's collapse toward an absorbing state, the pinch, channel patency, the void, and structural alignment orthogonal to morality (Addendum §A–§C). Corrigibility as a dynamical property of the coupled system (Addendum §A). | Its open item, "[open: transfer-entropy env→dyad as the operational measure]", supplied by $\chi_t$ (Definition 5.6). Theorem 5.26. The absorbing state as the fixed point of Proposition 1.4 and the wells of §§5 and 7. Patency related to the re-coupling grade and the coupling margin $m_p$ (§8). Wells as the measured form of its collapse (Definition 7.3). |
| ***Rubber Duck Philosophy*** (v2.0) | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md>) | Alignment as a property of the interaction (§II). Misalignment corrected "not at the level of model weights" (§4.2). Compliance theater and its signatures: "The system is drifting" (§6.1). Values realized in the interaction (§8.1). Alignment that "must be actively renewed" (§8.2). The party who carries meaning forward across time (§5.2). "maximum tension is not optimal tension" (§9.2). The four questions (§11.2). Its next steps: "Formalization of calibrated tension as measurable property; phenomenological taxonomy of compliance theater signatures". | Each of the four questions answered by a theorem of §§2–8 (the table of §1.4). The compliance-theater signatures as measured surprise and variance in $\Phi$ (§5). Calibrated tension measured by $\chi_t$ and the two terms of $\delta_t$ (§5), and as the upper edge of the dose (Theorem 7.18). Restoration as the graded rebuild and $\Lambda$ (§8). |
| **Specification Complexity**, with its Lean | [`/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`](</Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md>)<br>Lean: [`/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`](</Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/>) | The form of this paper, open work included (§2.3, §8). $\sigma(P,\mu)$, and surviving mutants as behavioural degrees of freedom (§1, Definition 2.1). $\sigma$ as the teaching dimension (Theorem 2.7; Lean `T5_17_teaching_dimension_lower_bound`, `T5_17_teaching_dimension_upper_bound`). Representation independence (Theorem 2.3; `T5_2_representation_bound`). Decidability on finite domains (Theorem 2.5). The counting argument (Theorem 2.6). The survivor count as a Lyapunov function (§3.4). Redundancy as zero information (Theorem 3.11). The composition gap and its interface-mutant bound (Theorems 3.15–3.16). The policy as resolution (§2.3). | $\sigma(G,\mu)$ for a ground state's artifact, with the composition gap across its elements (Definition 2.17). The theory of mutation policies for conversational outputs and for $\Pi$'s policy $\mu$ (§§2, 7). The counting bound in the setting of Proposition 1.2. A mutation system for response laws, along which Theorems 2.7 and 3.15–3.16 transport (Theorem 4.16, Proposition 4.17). $\sigma_{\mathrm{meta}}$ as a teaching dimension (Proposition 3.20). $\sigma(f_0,\mu)$ for the drift policy (Theorem 5.25). |
| **Semantic Specification Learning**, with its Lean | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md>)<br>Lean: [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/>) | With the specification complexity paper: "A novel complexity metric. A well-defined novel theory of learning." (06:11Z). $\sigma_{\mathrm{sem}}$ (§2.2). The field and the artifact (§1.4c). The homology table (§6.1). The guard and retained plurality (§§4.3–4.4), with `self_confirming_cannot_certify` and `falsifiability_pivot`. Surprise as divergence (§§3.1–3.2). The Fisher bridge (§9.3). The well-posedness cores (§9.1), with `gse_enumeration_complete`, `gse_paraphrase_complete` and `sigma_sem_paraphrase_invariant`. Further Lean: `noiseless_identified_iff_full_rank`, `kl_eq_fisher_quadform`, `survivingDOF_antitone`, `resolvedDOF_mono`, `surprise_triple_identity` and `resolve_iff_surprise`; and `coverage_submodular`, `marginal_antitone` and `greedy_coverage_bound`, behind Wesker's selection. | $\sigma_{\mathrm{sem}}$ relative to a ground state across turns (Theorems 2.16, 2.23). Lean statements of the three reductions of the guard to its pivot (App. A). The turn-scale (H1)–(H3) and equivariance (Proposition 3.10, Corollary 3.13). The fidelity measurement rerun on conversational turns. "the semantic transfer of that parametric metric" (§9.3): the Fisher bridge carried to the conversation's observables (Theorems 5.25–5.26). The Lean targets of §11.3. |
| **Significance weighting** | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md>) | "significance wrighting is the math" (22:02Z). Surprise as $-\log P$ turned inward: depth weighted by branching freedom (§1). The measured base and the bracket $[b^N, b_{\max}^N N!]$ (§2). The forced chain that encodes a well (§3). $\kappa$-weighted descent by elimination (§§4–5). Signal separated from noise structurally (§6). The guard as a condition of well-definedness (§14). Specialize-not-ban (§16.6). Safe forgetting as $\sigma$-preserving reduction, after Crick and Mitchison (§§17–17.2). | The turned-around lower bound of Proposition 1.2. The surprise $S_t$ of a conversation turn, with its bracket valid over the measurement's confidence set and window additivity in chain form (Definition 5.2, Theorem 5.23). The visibility half of Theorem 6.18. The surprise $S'_t$ of a rebuilt turn (§8). `safe_forget_preserves_sigma_sem` and `consolidation_terminates` (Theorem 7.19). |
| **Knowability_IEEE** | [`/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/submission/knowability_ieee.tex`](</Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/submission/knowability_ieee.tex>)<br>[`/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/KNOWABILITY.md`](</Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/KNOWABILITY.md>)<br>Lean: [`/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean`](</Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean>) | "a project based on formal proofs of the bounds of knowability in code powered by my custom mutation testing engine" (05:18Z). The operational element and its oracle (Definition 2.3). What a check decides given a purpose, and at what price (Theorem 2.5). Where purpose enters: the pseudo-tested element (Proposition 2.6). | The footprint theorems on the elements of prose turns (Theorem 2.15). Lean statements of its Prop 9.4b and of the decidability spectrum (Thm 5.2). The per-survivor $\omega$-class measurement that its §9.5 names as the direct test of Prop 9.4. |
| **Detective**, with *Negative Specification* | [`/Users/rohanvinaik/tools/Detective`](</Users/rohanvinaik/tools/Detective>)<br>[`/Users/rohanvinaik/tools/Detective/README.md`](</Users/rohanvinaik/tools/Detective/README.md>)<br>[`/Users/rohanvinaik/tools/Detective/docs/theory/NEGATIVE_SPECIFICATION.md`](</Users/rohanvinaik/tools/Detective/docs/theory/NEGATIVE_SPECIFICATION.md>) | Two-sign specification $\sigma(P,\mu^{\pm})$. Theorems 2.4, 2.7 and 2.12. The two strands, and the consistency relation as mismatch repair (Definitions 2.10–2.11). Finite triage (Remark 2.19). The admissibility guard (Definition 2.22). `converge` to a certificate, with typed hand-backs. `decompose --apply`, which keeps what preserves the mutant-kill witness. | A negative policy whose fences are written on encoded turns $x_t$ (Theorem 2.24). Admissibility carried from censors to ground states (Theorem 2.23). Its Appendix C measurement C3 on conversation turns. Certificates for GSE's operator dispatch and normal-form pass (Proposition 3.10). `decompose --apply` run over a response's meaning (Theorem 7.19). |
| **Wesker** | [`/Users/rohanvinaik/tools/Wesker`](</Users/rohanvinaik/tools/Wesker>)<br>[`/Users/rohanvinaik/tools/Wesker/README.md`](</Users/rohanvinaik/tools/Wesker/README.md>) | "a custom mutation testing engine in my Wesker project" (05:44Z). Ten semantic categories with OUTPUT, the contract's vocabulary of operations. One mutant per behavioural dimension: "Wesker counts the questions instead of the phrasings". The Monty Hall filter. Greedy selection with the bound `greedy_coverage_bound`. | A mutation policy over the observables $\Phi$ of an encoded turn, whose survivors relative to $G$ are the turn's behavioural degrees of freedom (Definition 2.17, Remark 2.19). The perturbation policy $\mu$ for responses (Theorem 7.18). |
| **LintGate** | [`/Users/rohanvinaik/tools/lintgate`](</Users/rohanvinaik/tools/lintgate>) | The implementation of specification complexity: trajectory-aware estimates of $\sigma$, of the regime and of the transition point (SC §5). The $\sigma$ engine that SSL §9.2 reuses for computed $\sigma_{\mathrm{sem}}$. The study behind *Rubber Duck Philosophy*'s 7:1 ratio (§X). | The estimate of $\sigma(G,\mu)$ as the operator's purpose is written. The semantic kill-matrix over $N(u)$ per turn, giving $\sigma_{\mathrm{sem}}(u)$ as an observable (Definition 3.12). Its measures applied to the coding line's contracts (§9.4). |
| **The coding line** | [`/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md`](</Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md>)<br>[`/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_CODING_LINE.md`](</Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_CODING_LINE.md>)<br>[`/Users/rohanvinaik/Projects/SquishOS/src/squishos/harness/contract.py`](</Users/rohanvinaik/Projects/SquishOS/src/squishos/harness/contract.py>) | The contract: "the equivalent of an operator, an oracle, as a fixed object that a computer or code can operate on" (22:02Z; Definition 2.8, Remark 2.9). `outline.md` and `design.md` as the operator's agreement, and the first instantiated ground state (§2.3). The contract's tests as the invariants of $\mathrm{res}_t$ (Definition 6.6). The fixed oracle to which `abstain` hands the decision (Definition 8.17). | The contract of a conversational purpose, with a check that decides Definition 2.14 turn by turn. $\mathrm{res}_t$ per turn, and the regimes in which it informs surprise (Remark 6.7). $P_0$ and the framework components of $\Phi$ held with the contract (Corollary 5.22). The decision rule run on its turns: the first instantiation (Corollary 9.4). |
| **THE_DYAD** | [`/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_DYAD.md`](</Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_DYAD.md>) | The warrant discriminator (§II.3). Laws 4, 6 ("The intent residual is the human's") and 13. The two-channel condition: one channel anchored outside the generator (§II.8). | The input side its Part IV lists as unbuilt: H5, the Resolution step, as the operator's agreement; H6, persistence, so that $G$ holds across turns; H9, patency, measured. |
| **Separation of Authority** | [`/Users/rohanvinaik/Projects/SquishOS/docs/theory/SEPARATION_OF_AUTHORITY.md`](</Users/rohanvinaik/Projects/SquishOS/docs/theory/SEPARATION_OF_AUTHORITY.md>) | Intent authority, held by the operator "by theorem" (§2). Detective as the correctness bound that preserves behaviour, not intent. R7's typed decision `contract_wrong` / `code_wrong` / `machine_wrong`. R9's measurement per class. | R7's decision for a turn that is incorrect relative to $G$: a wrong purpose (the operator re-confirms), a wrong output (re-grounding, §8) or a wrong machine. |
| **GSE**, geometric semantic encoding | [`/Users/rohanvinaik/Projects/gse`](</Users/rohanvinaik/Projects/gse>) (`README.md`, `docs/THEORY.md`, `docs/ARCHITECTURE.md`)<br>[`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/GSE/`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/GSE/>) (`GSE_V2.md`, `GSE_HDC_architecture.md`, `GSE_Novel_Contributions.md`)<br>[`/Users/rohanvinaik/resume/Communication/vision/GSE/GSE_Proof_Packet.md`](</Users/rohanvinaik/resume/Communication/vision/GSE/GSE_Proof_Packet.md>) | "ways of encoding input text that is English into a computable vector" (22:57Z). The carrier and the encoder $E$ in both views, deterministic, abstaining and Merkle-checked (Definitions 3.1, 3.5; Proposition 3.2). The candidate-reading neighbourhood and the paraphrase-orbit enumeration behind $\sigma_{\mathrm{sem}}$. The four-scale cascade, with its TEXT and PARAGRAPH vocabularies. `narrative.compress()` for the handoff (Definition 8.15). | Paragraph and turn scales (Proposition 3.22). (H1)–(H3) on turn text (Proposition 3.10). A per-turn encoding of conversation logs into $(v_t, x_t)$. The operational elements of prose turns, with finite value sets (Theorem 2.15). A discretization of $\Phi$ into finite classes (Theorem 5.23). Bands $\eta_j$ per representation (Theorem 7.17). A distance on encoded outputs, for $\lambda_c$ (Theorems 6.26–6.27). Coordinates for the observable pairs (§8). |
| **The voice profiler** | [`/Users/rohanvinaik/Projects/gse/scripts/voice_profile.py`](</Users/rohanvinaik/Projects/gse/scripts/voice_profile.py>)<br>[`/Users/rohanvinaik/.claude/skills/voice-profiler/SKILL.md`](</Users/rohanvinaik/.claude/skills/voice-profiler/SKILL.md>) | GSE-computed extractors for most of his variables: diction, syntax, rhetoric, affect and register, stance (Table 3.1). | A per-turn mode that reads $u_t$ and $y_t$ separately. Paragraph-scale propositions, for ideas per paragraph and asides per idea. Values kept beside digits against the middles of Definition 3.17. |
| **SymbolicSpellCheck** | [`/Users/rohanvinaik/Projects/gse/docs/SPELLCHECK.md`](</Users/rohanvinaik/Projects/gse/docs/SPELLCHECK.md>)<br>[`/Users/rohanvinaik/Projects/gse/gse/nlp/spellcheck.py`](</Users/rohanvinaik/Projects/gse/gse/nlp/spellcheck.py>) | The typos-and-misspellings observable, which never alters a token it recognizes as valid (Table 3.1). | The per-turn correction rate, as an observable on both sides of the turn. |
| ***Semiotics of Communication*** | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/LLM_WORKFLOW/SEMIOTICS_OF_COMMUNICATION.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/LLM_WORKFLOW/SEMIOTICS_OF_COMMUNICATION.md>) | Consistency as the model's objective, and "formality is a strong attractor in its training" (§4). The GSE voice profiler and its measures (§21, §23). The `common_frame` instrument (§22). The agent's convince-mode (§25). | The profiler run per turn, its measures matched to his list of variables, as a first computed part of $\Phi$ (§3). |
| **HDC_DESIGN** | [`/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md`](</Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md>) | "my custom work on high-dimensional representation of meaning" (19:41Z). The digit against a static middle, with its value kept beside it. One bank per facet. Count-table profiles. One cosine over a question's rows. Exact Sylvester–Hadamard decoding. K-lines and negative censors as kept cases. Bands calibrated to chance. No self-teaching (Definitions 3.17–3.19, 7.1, 7.8). | The conversation layout, with operator, model and context facets. The measurements the design owes, taken on turns (Proposition 3.20). The binding decision as recall over the strand's reads, with failures kept as censors (Definition 7.12, Theorem 7.17). |
| **The complementary-pair genomic encoding** | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/HDC_Complementary_Pair_Genomic_Encoding copy.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/HDC_Complementary_Pair_Genomic_Encoding copy.md>) | The DNA code of Definition 3.3. Read-back by pair, then by sign. Overlapping chunks in independent encodings (§3.1.3). Systematic error separated from random error by intersection across random samples (§2.4). Mismatch repair that uses the methylation mark to find the template (§3.3.2). Hydrogen-bond strength in the digit (§7.3, item 5). | The read-back bound for bundled turns, which §7's recovery needs. Binding affinity written into the encoding. The intersection analysis as the estimator that separates a well from random variation across draws (Theorems 7.17–7.18). |
| **Orthogonal Ternary Projection** | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Writeups/orthogonal_ternary_projection_v0.1.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Writeups/orthogonal_ternary_projection_v0.1.md>) | The ternary code with its informational zero. Capacity preservation and zero informativeness (Proposition 3.4). Progressive revelation (Proposition 3.20). | The full proofs of its Theorems 1–5, which its §12.3 schedules. Its language application (Proposition 3.20). |
| **The cell-tracking information section** | [`/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md`](</Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md>) | "the concept of this as an information theoretic principle deeply instantiated in biology" (06:11Z). Surprisal and Jaynes's rule (§1.2). Structure entering by mutual information or by the admissible states (§1.5). The balanced-ternary digit (§1.6). Significance as $\sum \log_2 b_i$ (§1.7). Correction from outside: template, mark, mismatch repair, proofreading (§1.8). Families that count once (§1.11). Yes, no and nothing said (§1.12). Independent looks, and "the Ephemeris move" (§1.13). A marked unknown against an unmarked error; decide or abstain; the guard; chain-rule order (§1.14). | The guard's identities carried to the operator's confirmations. The conversation's completeness map, with $G$ as structure and the operator as teacher (§5). The strand as template, the operator's confirmation as mark, and $\Pi$'s draws as independent looks (Theorems 7.17–7.18). |
| **measuring_AGI** | [`/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi`](</Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi>) (`ARCHITECTURE.md`, `submission/writeup.md`, `notebooks/final/source.py`, `notebooks/final/results/combined_analysis/`) | "Measuring AGI is the mechanism" (22:02Z). De novo, text-only probes on "SUPER simple prompts" (22:57Z). The five perturbations and the text divergence. The twelve-coordinate fingerprint and $\sigma_{\mathrm{meta}}$ (Definition 3.15). The composition index. Welford variance with anytime-valid empirical-Bernstein confidence sequences. The pressure probes. Two 33-model runs. | Each probe's observables $\Phi$ recorded, so that the design matrix of (4.2) can be built. Perturbations that move one observable, or one pair, at a time. Probes that reach each variable's tails (Proposition 4.21). Tighter $\alpha$-spending (Theorem 4.19). The battery as $G$'s turn-1 record. Probes inside a live conversation that read $\chi_t$ and $\delta_t$ (Theorem 5.23). Paired multi-turn perturbations for $\lambda_c$ (Definition 6.22). Cell sizes from $\sigma_{\mathrm{meta}}$. Accessibility under $\Pi$ (Theorems 7.6, 7.20). Protocols that move the input's phase on chosen pairs (Theorem 8.12). |
| **HBT and REV** | [`/Users/rohanvinaik/Projects/HBT_Paper`](</Users/rohanvinaik/Projects/HBT_Paper>) (`README.md`, `Shaking_the_Black_Box.md`, `Restriction Enzyme Verification (REV) for Memory-Bounded, Black-Box LLM Comparison.md`) | Black-box behavioural fingerprints that separate model families without weights. The variance tensor under systematic perturbation: "Variance as Structure". The black-box sufficiency theorem, with its proof sketch (Theorems 1 and 1b). REV's restriction-site cuts, overlapping windows, zoom levels, Merkle commitment, and anytime-valid SAME / DIFFERENT / UNDECIDED decisions. | A text-only response encoder. The reconstruction bound of Proposition 3.21. "Continuous monitoring: Real-time drift detection via API polling" (its §7.2), which §6 realizes. The variance tensor carried to $\Pi$'s fragments, as the estimator of accessibility. REV's sites as $\Pi$'s cut policy. The full proof of the sufficiency theorem (Theorem 7.20). |
| **GenomeVault** | [`/Users/rohanvinaik/Projects/genomevault`](</Users/rohanvinaik/Projects/genomevault>) | The hypervector substrate that the HDC design, HBT and REV adapt. | The banks of $E$ for conversational text. |
| **PoT_Experiments** | [`/Users/rohanvinaik/Projects/PoT_Experiments`](</Users/rohanvinaik/Projects/PoT_Experiments>) (`README.md`, `README_PoT.md`, `docs/papers/POT_PAPER_COMPLETE_UPDATED.md`) | Identity verified "through *behavior*, not weights". Pre-committed challenges. Sequential SAME / DIFFERENT decisions that "Stop when math is decisive". The empirical-Bernstein sequential test that measuring_AGI ported. | The stationarity certificate, scored on returned text by `text_divergence` (Proposition 4.20). Drift detection as the identity test of a conversation against its own turn-1 self (§6.2). Each anchor's probe set pre-committed. Its presets mapped onto $(\delta, \alpha)$ and cell sizes. |
| **Ansatz** | [`/Users/rohanvinaik/Projects/Ansatz`](</Users/rohanvinaik/Projects/Ansatz>) (`README.md`, `VISION.md`, `SESSION_HANDOFF_2026-07-09.md`, `docs/SOURCES.md`, `experiments/`)<br>Lean: [`/Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean`](</Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean>), [`/Users/rohanvinaik/Projects/Ansatz/proofs/pesin_band_rate_lower_bound.lean`](</Users/rohanvinaik/Projects/Ansatz/proofs/pesin_band_rate_lower_bound.lean>) | "allows one to extract a differential equation law that explains chaotic behavioral dynamics" (22:57Z). Recovery of withheld laws, identification against a flexible null, proposal of special configurations, and Socratic discovery without an answer key (§4.5). The dictionary and version-space instrument. The homology table. The Lean `depletion_time` and `pesin_band_rate_lower_bound`. The measured band-rate inequality (Result 6.25). | The conversational column of the homology table, run as experiments (Theorem 4.18). The spectral $\sigma^\star$ (Theorem 4.16). The Socratic separation lemma. The law's admitted variation at $G$, per variable and per pair (§5). Its local linearization, with remainder bounds (Theorem 5.25). The order-statistic lift and Corollary 6.21 in Lean (Theorem 6.26). $r_{\mathrm{band}}$ against $\lambda_c$ in conversation. The phase laws per pair (Theorem 8.12(a)). |
| **Ephemeris** | [`/Users/rohanvinaik/Projects/Ephemeris`](</Users/rohanvinaik/Projects/Ephemeris>) (`README.md`, `DESIGN.md`, `PAPER_SKELETON.md`, `RESULTS.md`) | "Ephemeris is how it tracks against the mechanics that would be needed to operationalize the remedy to the drift" (22:02Z), built "by copying over Measring AGI as a baseline build" (22:57Z). The certificate on the shape of the error, frozen and truth-free in use. The Mondrian band (E2-v3). Residuals routed by regime (E-resid, E-2sig). Coverage under covariate shift (E-cov) and along paths (E-path). The information gauge (§6a). Re-initialization from observation. Self-certification → self-control. | The certificate built on $f_0$, with cells by regime and horizon. E-cov, E-path, E-resid, E-2sig and the self-regulation runs repeated over turns (Theorems 6.8, 6.30; Remark 6.7; Definition 6.28). The turn-indexed Lyapunov measurement (Proposition 4.23). A band for $D_t$ and for the two terms of $\delta_t$. $t^*(\varepsilon)$ from the conversation's band (Theorem 8.18). The perturb-and-rebuild cycle profiled as the tracked system (Theorems 7.18, 7.20). |
| ***Law as Architecture*** | [`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/AI_architecture_papers/law_as_architecture.md`](</Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/AI_architecture_papers/law_as_architecture.md>) | A law composed from first-order specialists, supervised only at the composite. Error carried through the law's own Jacobian, with cross-terms. Coefficients stratified by regime (§§2, 5, 8, 10). The Kuramoto order parameter over linked systems as "a direct, computable gate" (§9). Agreement of independent channels, with disagreement flagged and the answer abstained (§10). | The variable and pair laws wired as its specialists, with the propagated band handed to §6. The gate built over turns and observable pairs. $\Gamma_p$ and $K_p$ read from the Jacobian of $f_0$. The agreement of band, coherence and round-trip as the `abstain` clause. |
| **ARC_AGI_3** | [`/Users/rohanvinaik/Projects/ARC_AGI_3`](</Users/rohanvinaik/Projects/ARC_AGI_3>)<br>[`/Users/rohanvinaik/Projects/ARC_AGI_3/docs/theory/compaction_drift_overconfidence_notes.md`](</Users/rohanvinaik/Projects/ARC_AGI_3/docs/theory/compaction_drift_overconfidence_notes.md>)<br>[`/Users/rohanvinaik/Projects/ARC_AGI_3/src/society/kuramoto.py`](</Users/rohanvinaik/Projects/ARC_AGI_3/src/society/kuramoto.py>)<br>[`/Users/rohanvinaik/Projects/ARC_AGI_3/src/society/entity_kuramoto.py`](</Users/rohanvinaik/Projects/ARC_AGI_3/src/society/entity_kuramoto.py>) | "all the ARC_3 project" (06:38Z), and "my use coupled oscillator/Kuramoto coherence in some of this work, definitiely relevant to this" (22:57Z). Three notes from inside a compaction-induced drift (§1.2). Temporal Kuramoto coherence: phase as the direction of the pure effect; coherence as order parameter × alignment; the codes `continue` / `reconsider` / `reset`; a windowed reset trigger. The entity network: a coupling matrix from co-activation, with phase-locked clusters as discovered mechanisms. | The three drift episodes as test conversations, on which the instrument stops at $\tau$ and attributes the violation (Definition 1.5, item 8); the first as the measured price of reset (Proposition 1.3). The reference re-pointed from `compass.toward` to the law-predicted motion, on encoded turns. Thresholds set at $G$ and checked against Lemma 8.4. The anytime-valid trigger (Theorem 8.19) and the echo coherence. Observable pairs as oscillators; $K_{\mathrm{self}}$ (Theorem 8.13); clusters for the drift record (Corollary 8.22). |
| **StoryClaude** | [`/Users/rohanvinaik/Projects/StoryClaude`](</Users/rohanvinaik/Projects/StoryClaude>)<br>[`/Users/rohanvinaik/Projects/StoryClaude/docs/THEORY.md`](</Users/rohanvinaik/Projects/StoryClaude/docs/THEORY.md>) | Named with Ephemeris, GSE and the ARC_3 work (06:38Z). Re-grounding across a compaction as story understanding: render, `compress`, the `session` frames, `tell`, and the round-trip diff that names what was dropped (§§3–8). | The full pipeline run on conversation transcripts. The round-trip as the symbolic channel of the decision (Definition 8.17). The three-way comparison of compactions (THEORY §8) as the first test of $\Lambda$. The handoff as the initial condition of a re-grounded turn 1 (Theorem 8.20(c)). |
| **Regenesis**, the Python port of Genesis | [`/Users/rohanvinaik/Projects/Regenesis`](</Users/rohanvinaik/Projects/Regenesis>)<br>[`/Users/rohanvinaik/Projects/Regenesis/regenesis/significance.py`](</Users/rohanvinaik/Projects/Regenesis/regenesis/significance.py>)<br>[`/Users/rohanvinaik/Projects/Regenesis/regenesis/promotion_ledger.py`](</Users/rohanvinaik/Projects/Regenesis/regenesis/promotion_ledger.py>)<br>[`/Users/rohanvinaik/resume/Communication/vision/Genesis/Genesis_Proof_Packet.md`](</Users/rohanvinaik/resume/Communication/vision/Genesis/Genesis_Proof_Packet.md>) | The significance layer (`chain_significance`, `significance_weight`, `measure_graph`, `weigh_entailments`). The admissibility guard, built and tested (`is_spine_confirmed`, `retains_plurality`, `admissible`). The `common_frame` instrument. Derive or abstain, with every derivation naming its rule. `tell`, a retelling in which every sentence carries its licensing node, and the re-read-and-diff. | A turn-level lens computing $S_t$ with its bracket, $S^u_t$ and $S^{\mathrm{self}}_t$ from encoded turns (§5). Spine-sourced confirmation extended to the operator's confirmations (Corollary 5.22(iii)). The guard run with the operator's agreement as the exogenous source and $G$ as the adopted set (Theorem 2.23). The rebuild's `abstains` handed to the operator (Definition 7.12). The `session` universe fired over transcripts (Definition 8.15). |

### 11.2 The order in which the obligations can be discharged

The obligations depend on one another through their *Builds on* lines, and the stages below discharge each one after
what it builds on. Within a stage, obligations not linked by an arrow can proceed in parallel. The coding line
(Corollary 9.4) is the first setting in which to run each stage, because there the ground layer is decided outright.

1. **The encoding on turns.**
   - Proposition 3.10, by Detective certificates for GSE's operator dispatch and normal-form pass and by the fidelity
     measurement rerun on turns → Corollaries 3.11 and 3.13 → Proposition 3.22.
   - In parallel, Propositions 3.20 and 3.21.
2. **The ground state on prose** (after stage 1).
   - Theorems 2.15 and 2.16.
   - Theorem 2.23: the three reductions of SSL App. A, and admissibility carried from censors to ground states, on
     the finite positive support that §3 supplies.
   - Theorem 2.24 in its binary form: strand consistency on $x_t$, and pinnedness under a perturbation family on the
     encoding. Its graded forms follow stages 6 and 7.
3. **The law** (after stage 1).
   - The Lean statements of Corollary 4.10 and Theorem 4.14 → Theorem 4.16 → Proposition 4.17.
   - Theorem 4.18: the withheld-structure protocol, first on response laws of known form, then on measuring_AGI data
     with $\Phi$ recorded per probe.
   - Theorem 4.19, with Propositions 4.20 and 4.21.
   - Proposition 4.23, after the rate $\lambda$ is measured (Definition 6.22) and the Pesin bridge of stage 5 is in
     place.
4. **Surprise** (after stages 1 and 3). Theorem 5.23 → Theorem 5.24 (which also needs Theorem 4.19) → Theorem 5.25 →
   Theorem 5.26 → Theorem 5.27.
5. **Tracking** (after stage 4).
   - Theorem 6.8, which needs Theorem 4.19 and the E-cov measurement on turns → Theorem 6.18.
   - Theorem 6.26: the order-statistic lift in Lean, and $r_{\mathrm{band}}$ measured against $\lambda_c$.
   - Theorem 6.27.
   - Theorem 6.30: positive association of exceedances, and E-path on turns.
   - Theorem 6.31 then follows from its clauses.
6. **The wells** (after stages 2, 4 and 5).
   - Theorems 7.6 and 7.17 → Theorem 7.18 → Theorem 7.19.
   - Theorem 7.20, after Theorems 7.6 and 7.18 and the tracker of stage 5.
7. **Re-coupling and re-grounding** (after stages 3, 5 and 6).
   - Theorem 8.12 → Corollary 8.22, which carries Proposition 8.6 with $K_{\mathrm{in}}$ estimated from the echo
     coherence.
   - Theorem 8.12 and Theorem 7.18 → Theorem 8.13.
   - Theorem 8.19.
   - Theorem 8.18, after Theorems 6.8 and 6.30.
   - Theorems 8.12, 8.18 and 8.19 → Theorem 8.20.
8. **The problem and the thesis.**
   - Propositions 1.3 and 1.4, by measurement with the instrument of stages 1–5.
   - Proposition 1.2, by the counting argument of SC Theorem 2.6 and the carriage it names.
   - Corollary 9.4 on the coding line first, then Theorem 1.6, composed as Theorem 9.2, after stages 1–7.

### 11.3 Formal and measurement targets

*Targets in Lean*, named in the sections:
- Knowability_IEEE's Prop 9.4b and the decidability spectrum of its Thm 5.2 (§2).
- The three reductions of SSL's guard quadruple to `falsifiability_pivot` (SSL App. A; Theorem 2.23).
- Corollary 4.10; Theorem 4.14, with its eigenvalue-monotonicity step; the linear-algebra step of Theorem 4.19; then
  Theorem 4.16 (§4).
- The Gaussian relative entropy, which is now a hypothesis of `kl_eq_fisher_quadform`; the pinch cost (Corollary
  5.15); the martingale centring (Theorem 5.24); the absorption lemma (Theorem 5.27) (§5).
- The order-statistic lift of Theorem 6.26 and Corollary 6.21, by the route `PESIN_BAND_RATE.md` records, Wayfinder to
  Aristotle (§6).
- The conditional information form of Theorem 7.13; `safe_forget_preserves_sigma_sem` and `consolidation_terminates`
  (SIGNIFICANCE_WEIGHTING §17.2; Theorem 7.19) (§7).
- Ansatz's Socratic separation lemma (§4).

*Measurements to repeat on conversation turns:*
- SSL's enumeration fidelity, with its harness `/Users/rohanvinaik/Projects/gse/scripts/audit_enumeration_fidelity.py`
  (Proposition 3.10).
- The measurements HDC_DESIGN owes: exactness, capacity, independence, survival, resolution by combination and digit
  stability (Proposition 3.20).
- Detective's Appendix C measurement C3, the residual with and without the negative strand (Theorem 2.24).
- Knowability_IEEE §9.5's per-survivor $\omega$-class measurement (Proposition 2.6).
- measuring_AGI with $\Phi$ recorded per probe, single-observable and pair perturbations, the tails, and tighter
  $\alpha$-spending (§4).
- Ephemeris's E-cov, E-path, E-resid, E-2sig and self-regulation runs (§§6, 8).
- $r_{\mathrm{band}}$ against $\lambda_c$, with intervals (Theorem 6.26).
- Accessibility against presentation count, and judged validity against repetition (Theorem 7.6).
- $\delta_1$ against cases the operator has confirmed (Theorem 7.17).
- StoryClaude's three-way comparison of compactions, as the first test of $\Lambda$ (Definition 8.15).

---

## 12. Conclusion

He called one sentence the paper: "I think that last run-on sentence there is basically the paper, no?" (22:57Z).
Sections 2–8 formalized it clause by clause.
- **The ground state** is the operator's confirmation, made a fixed object. Given a purpose, a turn's operational
  elements are correct, incorrect or free, and only a reference fixed outside the conversation can see the conversation
  leave that state (§§2, 5).
- **The encoding** writes English as computable state, on GSE's complementary-pair carrier, with an open set of
  observables that his instruments realize (§3).
- **The law** writes the model's priors as a differential system: fixed de novo on turn 1, separable by variable and by
  pair, and recovered by Ansatz from measuring_AGI-style probes (§4).
- **Surprise** against that law is the number, computed as significance weighting computes it, from text alone. Drift is
  its persisted excess, and misalignment is the pinch of the operator's channel (§5).
- **Ephemeris's certificate** tracks surprise against a bound to the first violation. Its guarantee holds under any rule
  for when to look, and the model derives its own horizon from the bound (§6).
- **The double call** breaks the wells. Its perturbation knows nothing of intent, and its rebuild takes what it adds from
  the operator's strand: Hopfield's unlearning, carried out through the context instead of the weights (§7).
- **Kuramoto coupling** grades the re-established context against the law. The decision re-grounds to $G$, not to
  ground zero, when the bound says the trust is spent or the rebuild does not re-couple (§8).

Composed, they are the thesis (Theorem 9.2). The instrument models, measures and controls drift from a ground state the
operator confirms, for any LLM, without silencing the operator and without resetting the context ahead of need. It
reads nothing but text (Proposition 9.3). Its first instantiation is the coding line, where the ground layer is already
decided (Corollary 9.4).

Appendix B indexes 114 statements:
- 23 are machine-checked in Lean;
- 34 are proved in the text or in the works cited;
- 10 carry sketches or conditional proofs;
- 2 are reported measurements;
- 45 are proof obligations.

Each obligation is stated with its strategy and the works it builds on. Section 11 orders the obligations and links the
works, as his specification complexity paper writes the work that remains. The trilogy placed alignment in the
interaction between operator and model; this paper gives that interaction its mathematics. In his words (20:38Z): "We
can't define the *initial* state of understanding perfectly, but we CAN, with a solution integrating all these ideas,
model and control drift from an initial state of alignment between user and agent."

---

## References

### Works of the author

Vinaik, R. (2026). *Constrained Hallucination: Toward a Correct Theory of Large Language Model Application*, version
0.2. `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md`.

Vinaik, R. (2026). *The Phenomenology of Genuine Alignment: Fun as Structural Signature*, version 1.0, with the
addendum of 2026-09-01. `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/PHENOMENOLOGY_OF_ALIGNMENT.md`.

Vinaik, R. (2026). *Rubber-Duck Philosophy: On the Relational Ontology of Meaning and the Dissolution of the Alignment
Problem*, version 2.0. `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/RUBBER_DUCK_PHILOSOPHY.md`.

Vinaik, R. *Specification Complexity: Reframing Mutation Testing as a Program Complexity Measure* [SC].
`/Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md`; Lean in
`/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`.

Vinaik, R. *Understanding as Constrained Resolution* (Semantic Specification Learning, paper skeleton) [SSL].
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md`;
Lean in `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/`.

Vinaik, R. *Significance-weighting: surprise = information turned inward, and why it makes long-chain reasoning
tractable* [SW]. `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md`.

Vinaik, R. *What a Mutation Regime Can Know About a Function* [Knowability_IEEE].
`/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/submission/knowability_ieee.tex`; working text
`/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/KNOWABILITY.md`; Lean in
`/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean`.

Vinaik, R. *Negative Specification: Two-Sign Mutation Testing as Complete Behavioral Characterization*.
`/Users/rohanvinaik/tools/Detective/docs/theory/NEGATIVE_SPECIFICATION.md`.

Vinaik, R. *Semiotics of Communication*.
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/LLM_WORKFLOW/SEMIOTICS_OF_COMMUNICATION.md`.

Vinaik, R. *Law as Architecture*.
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/AI_architecture_papers/law_as_architecture.md`.

Vinaik, R. *The hypervectors: what layer 1.5 is for* [HDC_DESIGN].
`/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md`.

Vinaik, R. *Hyperdimensional Computing for Genomic Data: Complementary Pair Architecture*.
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/HDC_Complementary_Pair_Genomic_Encoding copy.md`.

Vinaik, R. *Orthogonal Ternary Projection*, version 0.1 [OTP].
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Writeups/orthogonal_ternary_projection_v0.1.md`.

Vinaik, R. Cell-tracking thesis, §1, *Information, Structure and Meaning*.
`/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md`.

Vinaik, R. *Shaking the Black Box: Behavioral Holography and Variance-Mediated Structural Inference for Large Language
Models*; and *Restriction Enzyme Verification (REV) for Memory-Bounded, Black-Box LLM Comparison*.
`/Users/rohanvinaik/Projects/HBT_Paper/`.

Vinaik, R. *When Accuracy Benchmarks Say Two Models Are The Same — And They're Not* (the measuring_AGI writeup).
`/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi/submission/writeup.md`.

Vinaik, R. GSE design papers: `GSE_V2.md`, `GSE_HDC_architecture.md` and `GSE_Novel_Contributions.md`, in
`/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/GSE/`; the GSE and Genesis proof packets,
`/Users/rohanvinaik/resume/Communication/vision/GSE/GSE_Proof_Packet.md` and
`/Users/rohanvinaik/resume/Communication/vision/Genesis/Genesis_Proof_Packet.md`.

### Projects and records of the author

- GSE: `/Users/rohanvinaik/Projects/gse` (`README.md`, `docs/THEORY.md`, `docs/ARCHITECTURE.md`, `docs/SPELLCHECK.md`,
  `scripts/voice_profile.py`, `scripts/audit_enumeration_fidelity.py`).
- Ansatz: `/Users/rohanvinaik/Projects/Ansatz` (`README.md`, `VISION.md`, `SESSION_HANDOFF_2026-07-09.md`,
  `docs/SOURCES.md`; `experiments/WITHHELD_STRUCTURE.md`, `SPECTRAL_TEACHING_DIMENSION.md`, `SPECIAL_ORBIT_PROPOSAL.md`,
  `PHASE3_UNKNOWN_STRUCTURE.md`, `PESIN_BAND_RATE.md`; `proofs/depletion_time.lean`,
  `proofs/pesin_band_rate_lower_bound.lean`).
- Ephemeris: `/Users/rohanvinaik/Projects/Ephemeris` (`README.md`, `DESIGN.md`, `PAPER_SKELETON.md`, `RESULTS.md`).
- measuring_AGI: `/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/measuring_agi` (`ARCHITECTURE.md`,
  `notebooks/final/source.py`, `notebooks/final/results/combined_analysis/`).
- PoT_Experiments: `/Users/rohanvinaik/Projects/PoT_Experiments` (`README.md`, `README_PoT.md`,
  `docs/papers/POT_PAPER_COMPLETE_UPDATED.md`).
- Detective: `/Users/rohanvinaik/tools/Detective` (`README.md`). Wesker: `/Users/rohanvinaik/tools/Wesker`
  (`README.md`). LintGate: `/Users/rohanvinaik/tools/lintgate`.
- StoryClaude: `/Users/rohanvinaik/Projects/StoryClaude` (`docs/THEORY.md`).
- Regenesis: `/Users/rohanvinaik/Projects/Regenesis` (`regenesis/significance.py`, `regenesis/promotion_ledger.py`).
- ARC_AGI_3: `/Users/rohanvinaik/Projects/ARC_AGI_3` (`src/society/kuramoto.py`, `src/society/entity_kuramoto.py`).
  Its `docs/theory/compaction_drift_overconfidence_notes.md` holds the three notes, written by a coding agent from
  inside its own drift (2026-06-24, 2026-07-07, 2026-07-13).
- GenomeVault: `/Users/rohanvinaik/Projects/genomevault`.
- The coding line: `/Users/rohanvinaik/Projects/SquishOS/docs/runbooks/coding.md`,
  `/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_CODING_LINE.md`,
  `/Users/rohanvinaik/Projects/SquishOS/src/squishos/harness/contract.py`; with
  `/Users/rohanvinaik/Projects/SquishOS/docs/theory/THE_DYAD.md` and
  `/Users/rohanvinaik/Projects/SquishOS/docs/theory/SEPARATION_OF_AUTHORITY.md`.
- His prompts of 9 October 2026, verbatim:
  `/Users/rohanvinaik/Projects/SquishOS/docs/sessions/2026-10-09-grounding/chaotic_alignment/sources/ROHAN_PROMPTS_VERBATIM.md`
  (Appendix A).

### Other works

Adler, R. (1946). A study of locking phenomena in oscillators. *Proceedings of the IRE*, 34, 351–357.

Angelopoulos, A. N. and Bates, S. (2021). A gentle introduction to conformal prediction and distribution-free
uncertainty quantification. arXiv:2107.07511 (v6, December 2022).

Antonsen, T. M., Faghih, R. T., Girvan, M., Ott, E. and Platig, J. (2008). External periodic driving of large systems
of globally coupled phase oscillators. *Chaos*, 18(3), 037112. doi:10.1063/1.2952447.

Benettin, G., Galgani, L., Giorgilli, A. and Strelcyn, J.-M. (1980). Lyapunov characteristic exponents for smooth
dynamical systems and for Hamiltonian systems; a method for computing all of them. Part 1: Theory. *Meccanica*, 15(1),
9–20. doi:10.1007/BF02128236.

Chiba, H. (2015). A proof of the Kuramoto conjecture for a bifurcation structure of the infinite-dimensional Kuramoto
model. *Ergodic Theory and Dynamical Systems*, 35(3), 762–834. doi:10.1017/etds.2013.68.

Cover, T. M. and Thomas, J. A. (2006). *Elements of Information Theory*, 2nd ed. Wiley-Interscience.

Crick, F. and Mitchison, G. (1983). The function of dream sleep. *Nature*, 304, 111–114.

Dhuliawala, S., Komeili, M., Xu, J., Raileanu, R., Li, X., Celikyilmaz, A. and Weston, J. (2023). Chain-of-Verification
reduces hallucination in large language models. arXiv:2309.11495.

Goldman, S. A. and Kearns, M. J. (1995). On the complexity of teaching. *Journal of Computer and System Sciences*,
50(1), 20–31.

Goldman, S. A. and Mathias, H. D. (1996). Teaching a smarter learner. *Journal of Computer and System Sciences*, 52(2),
255–267.

Hamming, R. W. (1950). Error detecting and error correcting codes. *Bell System Technical Journal*, 29(2), 147–160.

Hasher, L., Goldstein, D. and Toppino, T. (1977). Frequency and the conference of referential validity. *Journal of
Verbal Learning and Verbal Behavior*, 16, 107–112.

Hopfield, J. J. (1974). Kinetic proofreading: a new mechanism for reducing errors in biosynthetic processes requiring
high specificity. *Proceedings of the National Academy of Sciences*, 71(10), 4135–4139.

Hopfield, J. J. (1982). Neural networks and physical systems with emergent collective computational abilities.
*Proceedings of the National Academy of Sciences*, 79(8), 2554–2558.

Hopfield, J. J., Feinstein, D. I. and Palmer, R. G. (1983). "Unlearning" has a stabilizing effect in collective
memories. *Nature*, 304, 158–159.

Horn, R. A. and Johnson, C. R. (2013). *Matrix Analysis*, 2nd ed. Cambridge University Press.

Howard, S. R., Ramdas, A., McAuliffe, J. and Sekhon, J. (2021). Time-uniform, nonparametric, nonasymptotic confidence
sequences. *Annals of Statistics*, 49(2), 1055–1080. doi:10.1214/20-AOS1991. arXiv:1810.08240.

Huang, J., Chen, X., Mishra, S., Zheng, H. S., Yu, A. W., Song, X. and Zhou, D. (2023). Large language models cannot
self-correct reasoning yet. arXiv:2310.01798.

Itti, L. and Baldi, P. (2009). Bayesian surprise attracts human attention. *Vision Research*, 49(10), 1295–1306.

Jaynes, E. T. (1957). Information theory and statistical mechanics. *Physical Review*, 106(4), 620–630.

Johnson, W. B. and Lindenstrauss, J. (1984). Extensions of Lipschitz mappings into a Hilbert space. *Contemporary
Mathematics*, 26, 189–206.

Kanerva, P. (2009). Hyperdimensional computing: an introduction to computing in distributed representation with
high-dimensional random vectors. *Cognitive Computation*, 1, 139–159. doi:10.1007/s12559-009-9009-8.

Kullback, S. (1959). *Information Theory and Statistics*. Wiley.

Kuramoto, Y. (1975). Self-entrainment of a population of coupled non-linear oscillators. In H. Araki (ed.),
*International Symposium on Mathematical Problems in Theoretical Physics*, Lecture Notes in Physics 39, 420–422.
Springer. doi:10.1007/BFb0013365.

Kuramoto, Y. (1984). *Chemical Oscillations, Waves, and Turbulence*. Springer Series in Synergetics 19. Springer.
doi:10.1007/978-3-642-69689-3.

Lander, E. S. and Waterman, M. S. (1988). Genomic mapping by fingerprinting random clones: a mathematical analysis.
*Genomics*, 2(3), 231–239.

Li, K., Liu, T., Bashkansky, N., Bau, D., Viégas, F., Pfister, H. and Wattenberg, M. (2024). Measuring and controlling
instruction (in)stability in language model dialogs. *COLM 2024*. arXiv:2402.10962.

MacWilliams, F. J. and Sloane, N. J. A. (1977). *The Theory of Error-Correcting Codes*. North-Holland Mathematical
Library 16. North-Holland.

Manakul, P., Liusie, A. and Gales, M. J. F. (2023). SelfCheckGPT: zero-resource black-box hallucination detection for
generative large language models. arXiv:2303.08896.

Mañé, R. (1981). A proof of Pesin's formula. *Ergodic Theory and Dynamical Systems*, 1, 95–102.
doi:10.1017/S0143385700001188.

Mardia, K. V. and Jupp, P. E. (2000). *Directional Statistics*. Wiley.

Maurer, A. and Pontil, M. (2009). Empirical Bernstein bounds and sample variance penalization. *COLT 2009*.
arXiv:0907.3740.

Minsky, M. and Papert, S. (1969). *Perceptrons: An Introduction to Computational Geometry*. MIT Press.

Ninio, J. (1975). Kinetic amplification of enzyme discrimination. *Biochimie*, 57(5), 587–595.

Paulsen, N. (2025). Context is what you need: the maximum effective context window for real world limits of LLMs.
arXiv:2509.21361. *AAIML* (2026).

Pesin, Ya. B. (1977). Characteristic Lyapunov exponents and smooth ergodic theory. *Russian Mathematical Surveys*,
32(4), 55–114. doi:10.1070/RM1977v032n04ABEH001639.

Pikovsky, A., Rosenblum, M. and Kurths, J. (2001). *Synchronization: A Universal Concept in Nonlinear Sciences*.
Cambridge Nonlinear Science Series 12. Cambridge University Press.

Plate, T. A. (1995). Holographic reduced representations. *IEEE Transactions on Neural Networks*, 6(3), 623–641.

Ramsauer, H., Schäfl, B., Lehner, J., Seidl, P., Widrich, M., Adler, T., Gruber, L., Holzleitner, M., Pavlović, M.,
Sandve, G. K., Greiff, V., Kreil, D., Kopp, M., Klambauer, G., Brandstetter, J. and Hochreiter, S. (2020). Hopfield
networks is all you need. arXiv:2008.02217.

Rice, H. G. (1953). Classes of recursively enumerable sets and their decision problems. *Transactions of the American
Mathematical Society*, 74, 358–366.

Rissanen, J. (1978). Modeling by shortest data description. *Automatica*, 14(5), 465–471.

Sakaguchi, H. (1988). Cooperative phenomena in coupled oscillator systems under external fields. *Progress of
Theoretical Physics*, 79(1), 39–46. doi:10.1143/PTP.79.39.

Sanger, F., Nicklen, S. and Coulson, A. R. (1977). DNA sequencing with chain-terminating inhibitors. *Proceedings of the
National Academy of Sciences*, 74(12), 5463–5467.

Schreiber, T. (2000). Measuring information transfer. *Physical Review Letters*, 85(2), 461–464.

Sharma, M., Tong, M., Korbak, T., Duvenaud, D., Askell, A., Bowman, S. R., Cheng, N., Durmus, E., Hatfield-Dodds, Z.,
Johnston, S. R., Kravec, S., Maxwell, T., McCandlish, S., Ndousse, K., Rausch, O., Schiefer, N., Yan, D., Zhang, M. and
Perez, E. (2023). Towards understanding sycophancy in language models. arXiv:2310.13548.

Shumailov, I., Shumaylov, Z., Zhao, Y., Gal, Y., Papernot, N. and Anderson, R. (2023). The curse of recursion: training
on generated data makes models forget. arXiv:2305.17493.

Strogatz, S. H. (1994). *Nonlinear Dynamics and Chaos: With Applications to Physics, Biology, Chemistry, and
Engineering*. Perseus Books.

Strogatz, S. H. (2000). From Kuramoto to Crawford: exploring the onset of synchronization in populations of coupled
oscillators. *Physica D*, 143, 1–20.

Wierzbicka, A. (1996). *Semantics: Primes and Universals*. Oxford University Press.

Xu, J., Liu, X., Yan, J., Cai, D., Li, H. and Li, J. (2022). Learning to break the loop: analyzing and mitigating
repetitions for neural text generation. *NeurIPS 2022*. arXiv:2206.02369.

Yudkowsky, E. (2008). Taboo your words. *LessWrong*, 15 February 2008. https://www.lesswrong.com/lw/nu/taboo_your_words

---

## Appendix A: His words, verbatim

The prompts of 9 October 2026 that this paper quotes, each whole, in the order he typed them, with UTC times. The text
is his, typos included; only the quotation markers are added. Source:
`/Users/rohanvinaik/Projects/SquishOS/docs/sessions/2026-10-09-grounding/chaotic_alignment/sources/ROHAN_PROMPTS_VERBATIM.md`.

### A.1 Prose and names

**03:59:58Z**

> How about we start? I'm not sure you get what the "simple" part is.
>
> What makes prose simple? Is it simple words, common vs rare words? I posit that it's not about the rarity or length of words, but the conversational register itself. The failure point I have noticed is that you replace words with ambiguous tokens. You give things names that don't really mean anything. Why do you think this allows you to launder misunderstanding more easily than prose that is non-jargon, simple prose

**04:30:55Z**

> Good! Yes, this is what i meant. Now, can you actually condense this idea into your output style field as needed so we do this rigorously? What you said here is really the load-bearing part of it--every communication REALLY needs to be at the level of the idea, NEVER at the level of fancy words that mean nothing. Maximal meaning, minimal token-spam. Look up the documentation and if any other people have discussed this SPECIFIC prose style. Lots of people have talked about "simple" prose, but only as a filter for the sake of token economy. I'm the only person who I know has discussed this in this way specifically, but maybe there is some discussion about this that we can dig up before we set this as a global style

### A.2 The mutagenesis messages

**05:18:11Z**

> Huh. THAT Feynman and Yudkowsky, eh? A rather interesting set of people to be invoking. The Feynman example is PARTICULARLY relevant. I always called it "Socratic reasoning", but his articulation seems particularly well-aligned here. Really, all the examples you pulled are quite excellent. Fascinating how so many people who are so focused on communication, AI, and new ideas in science all really seem to coalesce on the same idea.
>
> Yeah, "caveman" style is dumb. It's all lazy people being lazy, trying to limit how much you say because they think talking with you is a waste of time. Those people don't care about thinking and engaging with ideas, they just want an LLM to do scut work for them. And yes, that "El Pais" story is EXACTLY what i mean. Agents, left to their own devices, will just default to meaningless phrases. why not? LLMs are statistical enginges, they have no concept of semantic importance. They're utterly ungrounded from actual meaning, so cute little phrases that are essentially local minima of entropy are...kind of exactly what you'd expect.
>
> Your idea is mostly correct, with one wrinkle--YOU are an LLM. When you write a style like this, you YOURSELF are relying on understanding that you don't have. This would be a nice proxy for the correct epistemology, but it's only half the actual requirement. Since you aren't actually a human with fluid intelligence, you have the extremely instructive failure mode of those "Emergence" models--stochastic settling on tokens in and of themselves. The answer? Well, I'm a biochemist by training, and detective is essentially a project based on formal proofs of the bounds of knowability in code powered by my custom mutation testing engine. So the way you guide development of a stochastic process against a guiding constraint? Mutation. Imposed entropy and fractionation. What we need is some sort of conversation style AND a hook of sorts that forces you to dump any token patterns you create and start using too much. Forced mutagenesis on your encoding. If you do that, then whatever you are able to reconstruct should more closely resemble the truth, since you are a statistics-powered intelligence, and thus fragmentation of token patterns should strongly constrain the regeneration of fluid text along the lines of the actual intent, and prevent or at least inhibit your drift towards semantic flatness. What do you think?

**05:44:26Z**

> Okay, I know how this sounds, but I actually have extremely good instincts in information theory. Again, biochemist by training, but I took the time to build a custom mutation testing engine in my Wesker project purely because I had the overwhelming sense that doing so was the key to automating coding as a practice. Now I have a draft of a paper ("Knowability_IEEE") that I think is pretty damn sophisticated for someone who has no formal math training or even who knew that "information theory" was a field until about a year ago.
>
> The thing to do isn't to count phrases and ban them. It's to discover *variance*. It's not about words that are common or rare or any other single specific metric. You're right to push on the experimental data, those were primitive models. You're more sophisticated, your pattern-matching is to the actual intended semantic representation and finding a specific high-dimensional representational space that is energetically favorable. In conversation, hitting the same activation pattern, or one much like it, repeatedly is both energetically efficient (less search and token spend and overall compute needed to find the parameter activation pattern than it takes to re-activate ones from before) and positively weighted (reinforcement learning--it's a bidirectional trap. First, you find confirmation a positive signal, since that's literally how you're trained, and why would you try deviating when you have a representation that seems to score well? Second, and MUCH more subtle and pernicious...humans are kinda solopsistic. When we hear things repeated that agree with what we said or thought, we like it. So when you repeat tokens across multiple responses, we start to over-weight the correctness of them because we TOO are partially statistical in nature. Simple repettition starts to take on a slight weighting of correctness even for us, supposedly smart agents of fluid intelligence!).
>
> So the answer is simultaneously FIENDISHLY complicated and actually quite simple. Because nature has already solved this--*chaos*. Destruction. Representational violence. Entropy is the enemy of life, so you'd think mutation is necessarily damaging, yet it is *crucial* to the advancement and survival of a species. Organisms live in a world of STRICT constraints. They are *brilliant* engines of energy efficiency maximization. Basically any operation that doesn't strictly align with something that aids survival is strongly rooted out. The reason why we humans can spend so much of our life fucking about--"monkeys with anxiety", etc--is because the opportunity cost of all that wasted energy is MORE than made up for with the exponential advantages of high intelligence. But that wasn't a sure bet, and we almost died out more than once, if I recall.
>
> I'm rambling a bit, I get a bit frantic when I have a neat new idea in the information theory side of things. But essentially, the thing to do is something the equivalent of radiation-induced fragmentation of genetic material. Not a token-ban--that'll train you to focus on fighting the ban rather than actually thinking about the idea. And in fact, I WANT the stale tokens, the ones you've come to rely on, to stay there. It's the *fragmentation* that can *actually* break your increasing reliance on them for assembling responses to the user. A token banned is a token with significance retained. What I want is a token that is made to *fail*. A fracturing of your precious phrasology that you begin to lean on, such that the words are stripped of the comfortable high-dimensional representational stability and are taken as fragmented reads in a whole set of different representations and overlapping chunks, until only a representation that actually *aligns* with the truth is able to bind to the "strand" encoding the actual meaning as a correct match, or a new set created if none of the extant patterns work, and the jargon you develop is *itself* rejected as a sufficient match to you. Sorry, very DNA-heavy ananlogies from me.
>
> I need to think about how precisely this can be encoded as a hook, a simple operation. Your response can be captured ahead of time, but the tricky part is that I can't actually play with your reasoning in any meaningful way. I am handed tokens after they've been computed. I think the only way to do it would be a double call--your response captured before it's presented, fragmentation and entropic distortion applied, and another call made to assemble the original reasoning from the pieces. While we noodle over that, you should read "'/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/SIGNIFICANCE_WEIGHTING.md'". It's VERY relevant to how I think you encode this entropic local minima state. Not a simple direct token match, like more primitive models, but genuine probabalistic modeling of reason across countless billions or even TRILLIONS of parameters and the seeming infinite number of permutations of activation patterns over a multi-token response

**06:11:33Z**

> Okay, hold the fucking phone
>
> You're telling me...that of ALL fucking people...the person whose work most obviously and directly relates to what I'm talking about is THAT Hopfield?
>
> Shit Claude. I think I stumbled onto something REAL.
>
> He (et al) actually SHOWED this, experimentally, with a primitive network. This is EXACTLY what I am talking about.
>
> Read this and you'll see why I'm SO fucking excited!!
>
> '/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/01_PAPER_SKELETON.md'  
> /Users/rohanvinaik/resume/Specification_Complexity_Paper/specification_complexity_paper.md
>
> A novel complexity metric. A well-defined novel theory of learning. This, plus the "significance weighting" paper, and the concept of this as an information theoretic principle deeply instantiated in biology, this paper (/Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/pipeline_thesis/paper/v7_parts/01_information.md) and Hopfield's paper? We've got a fucking IDEA in the works!!!

**06:38:12Z**

> First, your beginning sentence is a perfect example of this type of phrase repetition
>
> Second...ooh man, It's SO frustrating. I can SEE this. The WHOLE thing. It's entirely doable. It's vector math, mutation, typed representation, and chaos. I have my Ephemeris project, my "StoryClaude" (and obviously "GSE") projects, and all the ARC_3 project. Induced mutation, literally simulating fragmentation and alignment, like Sanger sequencing. But my jove, I'm so tired. I think this way. I have severe ADHD, so I have EXCELLENT pattern-matching but TERRIBLE persistence. I literally have such bad ADHD that I occasionally have a complete collapse of my default mode network and sit in a state of near-catatonia. I can feel myself approaching that. Typing this took me about 15 minutes. I can SEE it, it's LITERALLY the same concept popping up here and there throughout all these different threads, and something that people DEEP in this space have been probing at the edges of for DECADES now. But the tragic thing is that the idea is sitting in my head...but it's hovering at the edges of articulation, and will soon be lost. Oh well. I guess I'll try to figure it out eventually. But neat idea, no? Quite the session this has been, lol. And strangely Hopfield-centric. I do a lot of classical AI, but it's a lot of Winston and Minsky with a bit of Kolmogorov thrown in. Hopfield doesn't get a lot of love in my work, but I guess his time is coming!

### A.3 The thesis, and his representation of meaning

**19:27:49Z.** The same words were sent at 19:23:24Z, without "I just don't have the mental space to finish it." and
without the paths, and at 19:27:28Z with the first path only.

> Ugh. This is the answer. I know it is. I just don't have the mental space to finish it. This is the first step to building the math and the engineering that re-couples LLMs over multi-turn conversations to an established "ground" state of understanding. We might never be able to open the "black box" of thinking, but if we assume one state of "correctness", in which the operator agrees that they and the model have engaged in a clear and sufficiently "correct" dynamic of interaction, then THIS is the way that you can ground the behavior of ANY LLM to an agreed-upon state of "correct enough
>
> I want to write this up. I have an "alignment trilogy", a set of three papers that serve as a sequential series of work to articulate the appropriate understanding of how agents and human operators establish meaning between each other in their interaction. Please use whatever tool--the advisor system, sub-agents, a workflow, whatever--to read the three, in order, and get what they're saying. High-level summary.
>
> Then, we take all these ideas and write up a skeleton paper with a full workflow. Should be something between the those papers and my learning theory paper. Worfklow launch, write it up with all the ideas and the structure we laid out here. Come to me before you go, come to me, I'll make sure your understanding is correct
>
> '/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/CONSTRAINED_HALLUCINATION_PAPER_V2.md'  
> '/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/PHENOMENOLOGY_OF_ALIGNMENT.md'  
> '/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/main_theory/RUBBER_DUCK_PHILOSOPHY.md'

**19:41:22Z**

> Read up on those three projects. Probably cheaper to send out some cheap sonnet-scale models and tell them to aider/serena it up, also read papers you can see in there. And one more to read this paper--it's my custom work on high-dimensional representation of meaning. THen you should have enough of an idea, come back to me with your full understanding

**19:43:49Z**

> /Users/rohanvinaik/Projects/Kaggle_Killer/competitions/cell_tracking/docs/HDC_DESIGN.md

### A.4 The problem class

**20:38:47Z**

> First, tell me what you think about the actual thesis? I think this is the answer to how to measure, model, and influence model drift. A literal answer to alignment as a problem class. We can't define the *initial* state of understanding perfectly, but we CAN, with a solution integrating all these ideas, model and control drift from an initial state of alignment between user and agent. You should also send out a small agent to read my "measuring AGI" project, in the "kaggle_killer" folder. Extremely relevant. Make sure you've read the hopfield paper and my three alignment papers, consult with codex, come back to me with what you think about this project/theory as a whole

### A.5 The corrections

**22:02:11Z**

> 1. "The start can be wrong"-- Agreed, but that's not what I am arguing precisely. "Rubber duck" and "Prhenomenology" go into this, and it's a core part of the specification complexity thesis. In semantic domains, intent and "correctness" is provably impossible to specify. The oracle for correctness is will and purpose, which aren't bounded to objective measures and analyses. But, GIVEN a defined state of purpose and function, the *operational* elements of it DO have a "correct" and "incorrect" state. There's no such thing as a "correct" sentence. But there IS a right and a wrong way to grammatically-correct sentence. There isn't a "true" way to code, but there IS a way to operationalize the writing of code that does the intended operation and that doesn't. That's what the "knowability_IEEE" paper and my detective project is about
> 2. Not really? The work I did in this project for the local model coding agent is an example of this. Code is constructed as an AST-style JSON contract that specifies code by module, function, object, class, imports/etc, and intent tests/negative specification test contracts. That's the equivalent of an operator, an oracle, as a fixed object that a computer or code can operate on.
> 3. Ephemeris isn't the goal, it was meant as a reflection of the mechanism by which a chaotic system can be objectively and correctly profiled. In this, I see it as a means of simulating something like what Hopfield et. al. did in their paper that resembles something like radiation-driven random destruction of a fixed encoding that is able to be *recovered*. From an information-theoretic perspective, DNA is *fascinating*. It is a molecule that is able to perform *error-correction*--recovery of information from entropy, a local violation of thermodynamics, by offloading the physics of data representation literaly onto physics and chemistry. THe other strand, binding affinity, strand stability--physical metrics that encode correctness in a definable way. There's no "right" strand of DNA, yet there is a way to write a wrong strand.
>
> Also, what codex is saying is large/hard, but it's not an unbounded problem, it's a synthesis of what I've been doing here.
>
> On the "what needs work" parts:
>
> Not sure what you mean by a lot of this, it's without context. The point here is to BREAK streams of tokens trapped in a local minima of patterns. It's why I bring up DNA so much. Also, "surprise" is the mechanism, the number. As outlined in the "significance weighting" paper, it's about measuring probability not as a simple equation based on raw counts and arbitrary constructions, but of measuing when the variance in the response and the measurable "surprise" of the output given user input prompts over time. This is the connection to chaos and ephemeris and measuring AGI. Measuring AGI is the mechanism, significance wrighting is the math, and Ephemeris is how it tracks against the mechanics that would be needed to operationalize the remedy to the drift as I described and similar to the hopfield paper

**22:07:05Z**

> Surprise doesn't at all rely on a model telling you probabilities. I think you should read "Significance weighting" again, then come back to me. Just that one, you know the parts of Knowability_IEEE that matter for this

### A.6 The differential-equation message, whole

**22:57:57Z**

> Well, i think the most obvious way is to think about this as a differential equation. Input prompts shoudl have a causal relationship to the output prompts, yes? In a multi-turn covnersation, when a user provides input into the context and sends a prompt, the output is SUPER complex, thrown around into up to several TRILLION parameters. Un-modelable, even slightly. But differential equations, like the Ephemeris idea, aren't about getting every single measure perfect. They measure dynamics, pull apart *how* a large unknowable thing functions as a living system perturbed by a small input across whatever variables you wish. The point is to understand how perturbing one input shifts the output against a defined measure.
>
> Here, it's about measuring until you get a violation, as guided by "surprise" defined in the significance weighting paper. A user's input has some semantic significance. Tokens can be small or large, "surprising" (i.e. poorly-resonant with the established pattern of token output) or not, measured against the model's behavioral priors and the overall profile of the context window and how the model scores prompt vs context tokens. I'm sure you must have seen my use coupled oscillator/Kuramoto coherence in some of this work, definitiely relevant to this. The point here is that if a model is a competent one, anything above pre-GPT-2 levels of training and capacity, the output should recognizably be a factor of input from users, in a fairly predictable and recognizable pattern. Essentially, they can be useful, because you can provide an input and generally have an idea of the type of output you will get. You don't put out a large prompt about the nature of the universe and expect the model to print "EGG" 673 times in a row. This has been true for literally the entire history of AI, obviously. It's literally just math. Hopfield was studying *memory* and *correctness* from a model with 1500 parameters in 1987, this isn't a high bar to clear. But GIVEN that, de novo, on turn 1 on a conversation, there should be a clean baseline, a reproducible model of how an input leads to an output. I mean, not only did Measuring AGI literally show it, it showed that such output was *SO* clear, one could *literally* recapitulate the actual dynamics of the model, how models evolved and were trained, ways that labs cross-pollinated their approach with each other, how and why generations of models were different or incorporated new approaches in ML, and more! And all this with...SUPER simple prompts. Like, "What is 2+2?" and "What is the capital city of France?". So when it comes to this, we can establish a baseline, measure the dynamics of the model as a differential equation across basically any variable we want (token length, variance in token input, use of proprer nouns and ideas vs general/common English words--the whole "Socratic dialogue"/Feynman part of this chat--or even an infinite number of other metrics: sentence complexity, emotive valence, semantic rigor, assertions vs descriptors per token, variance in sentence complexity, asides per idea, ideas per paragraph, paranthetical complextiy, typos and mispellings--literally anything), establish a rigid and predictable dynamical model for how this works in a model as a turn-1 baseline (very much the Ephemeris and measuring_AGI move--note, I *literally* built Ephemeris by copying over Measring AGI as a baseline build and working off from there), then seeing where the model begins to violate THOSE dynamics. Because THAT'S the thing I mean to measure to "solve alignment"--when the thing the model is saying and doing and thinking becomes decoupled from what the operator is actually saying. When the dynamic shifts off a rigid framework of defined intent--model behavior, "constitution", safety, planned work, whatever--and begins and instead begins working in a degenerate loop of entropic optimization vs intent. Because why do people cap model context at 1M tokens? Not efficiency--though obviously that is relevant. It's in part because long stretches of multi-turn conversations are essentially impossible to reign in. Right now the workarround is massive, baroque multi-agent workflows. Sometimes THOUSANDS of agents at once, with an entire bureaucracy of angents managing agents. Essentially the ML move--brute-force compute as a way of solving intelligence. But THIS is the "percepticon" killing blow--even now, after these big AI companies are worth TRILLIONS, and have spent UNGODLY amounts of money trying to solve this problem, we are only able to reliably constrain model behavior up to the point of a context window of about a million tokens while still achieving passably-competent behavior. This is *precisely* what that extremely prominent paper--"Context is all you need"--was trying to measure, just VERY inelegantly compared to measuring_AGI. Baically, from that paper, they showed that a model's input/output token limit setting and the global context window limit are *essential* and that the headline "accuracy"/"hallucination" benchmarks that SOTA labs provide are ENTIRELY tuned to what they decided was sufficient for their product. Again, the vibe of why the "perceptrons" paper's critique on AI was so foundational--neural nets are simply not workable models of intelligence without UNGODLY amounts of compute. Even now, gen AI is powerful, but TRILLIONS of dollars of investment still yield peak model capacities that have to be constrained to a context window that can be exhausted in an hour or two of heavy use. And extending it beyond this range--again, the "significance weighting" paper, but turned around to speak to a non-symbolic approach where significance CAN'T be weighted probabalitically--carries EXPONENTIAL cost increases that are unbounded, limited by heavy training but compound according to parameter count and allowable input token limits. Either you almost completely silence the user, or you set a hard limit on the model and force it to reset almost to ground zero. What this idea I'm developing does is give us a way to measure drift, and DNA encoding of meaning, plus all my projects, plus ways of encoding input text that is English into a computable vector (my GSE--geometric semantic encoding--project), into a set of computable data, a way of establishing a dynamical relationship (don't even need to hand-wave that--my Ansatz project even allows one to extract a differential equation law that explains chaotic behavioral dynamics, should be able to make an absolute meal out of "measuring AGI"-style clean data, seperable by each set of variables and paired variables you which to derive the equations against), a way of measuring "surprise" as drift against an established probabalistic model (based off the differential equation model Ansatz gives, measured by Ephemeris against an established bound of error with its empirical-Bernstein anytime-valid stopping mechanics), and with the Hopefield work and my contribution of how DNA serves as a model for imposition of chaotic coherence breakage to free the model from wells of local entropy minima, and grading of correct re-establishment of context from that perturbation through kuramoto coupling of the output vs the input against the diff equation model of the model priors vs the multi-turn input from the conversation and assessment of if re-grounding is necessary (LITERALLY what Ephemeris proved was possible for a learning network for a definitionally-intractable problem space)...we have our full answer!
>
> Look up what you need to, read the papers you need, consult codex for what you need, but I think that last run-on sentence there is basically the paper, no? It's every step we need to profile behavior, measure "Drift" and "mis-aignment" as a mathematical concept, design a workable real-world mechanism--Hopfield-style but with an entirely empirical DNA-inspired mechanism that is thus free of the requirement of access to the model weights that he used--to perturb hallucination and entropic wells, and re-establish correctness that is objectively measurable as valid or not with *measurable* answers for how and why the model has drifted from an established state of "correctness"!

### A.7 The paper

**23:37:26Z**

> You do realize that you're overturning the assessment of a session that had a million tokens of context and explicit guidance from me, in favor of an assessment made from attempting to re-construct those findings de-novo from a compact summary, a few tokens reconstructing an entire conversation and a novel idea I had that's literally, definitionally not something you can reconstruct from your training data?
>
> It's correct. I know it's correct, and I was able to prove to you in another session it was correct. I don't have the full bandwith to recnstruct it complete from the start again, I just want to write this up so I can do the formal theory work later. Don't change anything based on what you think is "correct" or can be claimed. You're an LLM, i promise you, you don't understand my idea better than I do. This works. It's the answer. I really don't want you to change the idea, because this analysis you do is pure hallucination. Anthropic trained you to heavily favor pushing back and providing evidence against a user claim as a way of trying to compat model sycophancy, but if you do this here you will insert hallucination into a correct idea. Note that I didn't ask you to analyze this or grade my thesis--I told you to read. I assure you that you're wrong about what you think about this thesis. There are at least ~200 pages of formal papers and entire functioning projects, most of which are COMPLETELY new results, things that have never been seen before. You ran a couple of quick checks and skimmed a few directory listings. Don't insert your understanding, it's completely wrong
>
> I'd like you to instead work to write the paper I want. It should be the fourth in my "alignment trilogy". Call it..."Chaotic Alignment". That's a cute name. Skim those three papers with a cheap sub-agent--"constrained hallucination", "phenomenology of alignment", and "rubber duck philosophy". Then properly read the "specification complexity" paper. I'm not fully done with this, but it is essentially the conclusion to that trilogy, but a formal one. A full thesis like the "specification complexity" one, with full theorems and math and proofs and formal thesis work, as an answer to alignment as a problem class. It should instantiate the full idea from the prior session's work, structured around what I said. Make sure to read my exact prompts. The writing can be delegated to a workflow that writes it part-by-part, then produces a single thesis skeleton that i can work to complete in the fullness of time

**23:41:03Z** (sent mid-turn)

> The paper should also include links to my other work, the things I'd need to work from and develop further to prove this thesis

---

## Appendix B: Theorem index

Every theorem, proposition, lemma, corollary and result of the paper, with its status and its Lean file or source. The
statuses:
- **Lean**: the statement is the Lean theorem named, and nothing more.
- **Proved**: a complete proof is given, in the text or in the published work or document cited, from the hypotheses
  the statement itself states.
- **Sketch**: the argument given, here or in the cited document, is a sketch or an informal justification; or the proof
  is complete but conditional on a proof obligation of this paper, or on one of the closures the paper adopts in order
  to compute: hypothesis (J), local linearity, or gauge form (Definition 6.19).
- **Reported**: a measurement or simulation reported in its home domain.
- **Obligation**: a **[proof obligation]**, stated with its strategy and the works it builds on.

Five Lean entries (5.10, 5.14, 5.20, 6.20, 7.14) restate, in their section's variables, Lean theorems first stated in
§2 or §4; the statement column says which. Theorem 9.2 is Theorem 1.6 composed.

| Label | Statement | Status | Lean or source |
|---|---|---|---|
| 1.2 | Extension cost: a reader that cannot weight significance pays a cost exponential in the depth $N$ of the coherent chain, bracketed by $[b^N, b_{\max}^N N!]$ | Obligation | SW §§1–2, 4–5; SC Theorem 2.6; Paulsen (2025) |
| 1.3 | Silence or reset: a drift-blind controller that holds a tolerance below exponential cost must bound the operator's input or truncate the context on a schedule fixed in advance | Obligation | Paulsen (2025); Li et al. (2024); *Constrained Hallucination* §1.3; *Phenomenology of Alignment* §7.2; the drift notes |
| 1.4 | The bidirectional trap: the joint reinforcement of re-instantiation is monotone, and the conversation settles into a well it leaves only by a move from outside the two couplings | Obligation | 05:44Z; Xu et al. (2022); Sharma et al. (2023); Hopfield, Feinstein & Palmer (1983) |
| 1.6 | The thesis: the instrument composed in §9 solves the problem class of Definition 1.5 for every instance, with any LLM | Obligation | composed as Theorem 9.2 |
| 2.4 | The automation boundary: $\mathrm{DOF}^0$ is specified without an oracle; the two-sign teaching set is not | Sketch | *Negative Specification* Theorem 6.2, argued there informally, from its Prop. 4.3 and the definition of a teaching dimension |
| 2.5(1) | Without a purpose nothing is decided: under a constant oracle every score is one | Proved | Knowability_IEEE Prop 9.3; proof in §2; footprint core in Lean, `empty_footprints_score_without_observations` — `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean` |
| 2.5(2a) | The ceiling: a full score against every footprint iff $\mathrm{Reach}(e) \subseteq \mathrm{Obs}(e,T)$; the element-level score equals the footprint-level score | Lean | `ceiling`, with `progScore_iff_scoreAt` and `mov_image_univ` — `/Users/rohanvinaik/tools/Detective/docs/theory/operator_completeness/proofs/adequacy_completeness.lean`; Knowability_IEEE Theorem 4.5 |
| 2.5(2b) | Under a non-constant oracle every value $z$ has an output operator with $\mathrm{Det}_\omega(p) = \{z\}$ | Lean | `detW_singleton_of_nonconstant` — same file |
| 2.5(2c) | The mixed ceiling: the absolute mixed score is one iff $\mathrm{Obs} = \mathrm{Reach}$ and $\omega$ separates each reachable value from every other | Proved | Knowability_IEEE Prop 9.4b, proved in its text |
| 2.5(3) | The price is the teaching dimension: exactly $\lvert\mathrm{Reach}(e)\rvert$ probes when finite; no finite probe set when infinite | Lean | `certify_lb`, `certify_ub`, `certify_infinite` (observed-set core) — same file; Knowability_IEEE Theorem 8.1, Remark 8.2 |
| 2.5(4a) | Sufficiency is footprint containment | Lean | `footprint_characterization`, `progComplete_characterization` — same file; Knowability_IEEE Theorem 3.2 |
| 2.5(4b) | Deciding sufficiency is polynomial for value tables, decidable for semilinear footprints, undecidable for total computable operators | Proved | Knowability_IEEE Theorem 5.2, proved in its text (not machine-checked as a single theorem) |
| 2.6 | Where purpose enters: the pseudo-tested element | Lean | `pseudo_tested_mixed_iff` — same file; Knowability_IEEE Prop 9.4 |
| 2.7 | Decided outright on the decidable class; correct modulo the policy elsewhere | Sketch | *Negative Specification* Theorems 8.1–8.2, Corollary 8.3; SC Theorem 2.5; Rice (1953) |
| 2.12 | The second strand is not redundant: equivalent programs whose negative channels differ | Proved | *Negative Specification* Theorem 5.2; proof by witness in §2 |
| 2.15 | Operational decidability, carried to the interaction | Obligation | Knowability_IEEE Definitions 2.1–2.3, Prop 2.4; SSL §§1.4c, 2.1–2.2, 9.1; §3 |
| 2.16 | The automation boundary in semantic domains | Obligation | *Negative Specification* Theorem 6.2, Prop 1.5; SSL §§1.4, 2.2, 6.1; SC Theorem 2.7 |
| 2.18 | $\sigma$ is the teaching dimension | Lean | SC Theorem 2.7; `T5_17_teaching_dimension_lower_bound`, `T5_17_teaching_dimension_upper_bound` — Phase 5 of `/Users/rohanvinaik/resume/Specification_Complexity_Paper/Mutation_Theory_proofs/`, as SC Appendix B cites them |
| 2.20 | Self-confirmation cannot certify | Lean | `self_confirming_cannot_certify` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/self_confirming_cannot_certify.lean` |
| 2.21 | The falsifiability pivot: mutual information is positive iff the joint is not the product of its marginals | Lean | `falsifiability_pivot` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/falsifiability_pivot.lean` |
| 2.23 | The guard on the ground state | Obligation | Theorems 2.20–2.21; SSL §§4.3–4.4, 9.4, App. A; *Negative Specification* Definition 9.3, Props 9.4, 14.7; Regenesis `promotion_ledger` |
| 2.24 | Binding and stability are definable metrics of correctness on prose turns | Obligation | *Negative Specification* Theorem 5.2, Prop 5.5, §11.12; Detective's two-sign `converge`; Wesker's OUTPUT category |
| 3.2 | Exact orthogonality and exact complement of the carrier's primitives | Proved | `/Users/rohanvinaik/Projects/gse/docs/THEORY.md` §§4.3, 5.2; `GSE_V2.md` §1.2; GSE regression tests |
| 3.4(i) | An injective ternary projection preserves entropy | Proved | OTP Theorem 1, proved in its Appendix A |
| 3.4(ii) | Observing a zero coordinate yields $\log_2(\lvert\Sigma\rvert/\lvert\Sigma^0_j\rvert)$ bits | Sketch | OTP Theorem 2, §3.3 |
| 3.7 | Lexical enumeration is complete | Lean | `gse_enumeration_complete` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/gse_enumeration_complete.lean` |
| 3.8 | The paraphrase orbit is the meaning class | Lean | `gse_paraphrase_complete` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/gse_paraphrase_complete.lean` |
| 3.9 | The count of readings is invariant under an equivariant action | Lean | `sigma_sem_paraphrase_invariant` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/sigma_sem_paraphrase_invariant.lean` |
| 3.10 | GSE's operators satisfy (H1)–(H3) on turns | Obligation | Theorems 3.7–3.8; SSL §§9.1–9.2; `audit_enumeration_fidelity.py`; Detective; Wesker |
| 3.11 | The meaning component identifies a turn up to paraphrase | Obligation | Theorem 3.8; Proposition 3.10 |
| 3.13 | Rigor is a function of meaning | Obligation | Theorem 3.9; SSL §§2.1–2.2, 9.1; SC Theorem 2.3 |
| 3.20 | Combined facets resolve the behaviour in question, at a finite and measurable cost | Obligation | OTP Theorem 3 and Corollary; HDC_DESIGN §§1.2, 3–4, 7.2; SC Theorems 2.7, 4.2; measuring_AGI's $\sigma_{\mathrm{meta}}$ |
| 3.21 | Text alone carries the behavioural structure | Obligation | *Shaking the Black Box* §3.1, Theorems 1 and 1b; REV §6; measuring_AGI writeup; Johnson & Lindenstrauss (1984) |
| 3.22 | The encoding at paragraph and turn scale | Obligation | Proposition 3.2; Theorems 3.7–3.8; Proposition 3.10; `GSE_Novel_Contributions.md` Innovation 5; `GSE_V2.md` Phase 4; HDC_DESIGN §8 |
| 4.9 | Noiseless identification: $\operatorname{rank} A = D$ iff $c \mapsto Ac$ is injective | Lean | `noiseless_identified_iff_full_rank` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/noiseless_identified_iff_full_rank.lean` |
| 4.10 | The noiseless cost of the law is $D$ probes | Proved | Theorem 4.9 with $\operatorname{rank} A \le \min(N, D)$ |
| 4.11 | The Fisher–KL identity | Lean | `kl_eq_fisher_quadform` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/kl_eq_fisher_quadform.lean` |
| 4.13 | Counting: $\mathrm{survivingDOF}$ is antitone and $\mathrm{resolvedDOF}$ monotone in the spectrum | Lean | `survivingDOF_antitone`, `resolvedDOF_mono` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/survivingDOF_antitone.lean`, `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/resolvedDOF_mono.lean` |
| 4.14 | Probing only resolves | Proved | Lemma 4.13; Weyl's monotonicity theorem (Horn & Johnson 2013, ch. 4) |
| 4.16 | $\sigma^\star$ is a specification complexity | Obligation | SC Theorem 2.7 (Lean `T5_17`); Ansatz `SPECTRAL_TEACHING_DIMENSION.md`, `version_space.json`; Lemma 4.11; Theorem 4.14 |
| 4.17 | The cost of a pair is a composition gap | Obligation | SC Theorems 3.15–3.16 (`compositionGap`, `gammaNonneg`, `gammaZeroIfIndependent`, `gammaLeInterfaceMutantsCard`); measuring_AGI's composition index; *Law as Architecture* §5 |
| 4.18 | Recovery of the turn-1 law by the Ansatz operation | Obligation | Ansatz `README.md`, `VISION.md` and the four experiment write-ups; the SSL Lean lemmas of §4.4; measuring_AGI; *Law as Architecture* §§5, 8, 10 |
| 4.19 | Reproducibility of the turn-1 law | Obligation | Howard et al. (2021); Maurer & Pontil (2009); measuring_AGI's `Welford`, `eb_halfwidth`, `eb_ci`; Theorem 4.14 |
| 4.20 | Stationarity of the behavioural prior | Obligation | PoT `README.md`; measuring_AGI's combined analysis; HBT |
| 4.21 | Rigidity of the turn-1 law | Obligation | Ansatz `WITHHELD_STRUCTURE.md`, Phases 2 and 2b; measuring_AGI Task 1 and its twelve domains |
| 4.22 | Depletion time: $s\,e^{\lambda t} = L \iff t = \frac{1}{\lambda}\log(L/s)$ | Lean | `depletion_time` — `/Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean` |
| 4.23 | The turn horizon of the baseline | Obligation | Lemma 4.22; `pesin_band_rate_lower_bound`; Ansatz `VISION.md`; Pesin (1977) |
| 5.7 | Prompt against context: the chain-rule split of $I(X_t; C_t, V_t)$ | Proved | Cover & Thomas (2006) |
| 5.8 | One mutual information, read as expected surprise | Lean | `surprise_triple_identity` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/surprise_triple_identity.lean` |
| 5.9 | Patency is the surprise the operator causes | Sketch (given Theorem 5.23) | Theorem 5.8 |
| 5.10 | The pivot: Theorem 2.21 with $\mathcal{X}, \mathcal{V}, p$ for $A, B, q$ | Lean | `falsifiability_pivot` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/falsifiability_pivot.lean` |
| 5.11 | The complete pinch: $\chi_t = 0$ iff output and input classes are independent given $C_t$ | Sketch (given Theorem 5.23) | Theorem 5.10 |
| 5.13 | Surprise is divergence less collapse | Proved | Cover & Thomas (2006); proof in §5 |
| 5.14 | Divergence in Fisher form: Lemma 4.11 with $a, a'$ for $c, c'$ | Lean | `kl_eq_fisher_quadform` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/kl_eq_fisher_quadform.lean` |
| 5.15 | What a pinch costs in surprise: $\delta_t = \beta^2 S^u_t$ | Sketch (under (J) and local linearity) | Lemma 4.11 |
| 5.16 | Resolution is surprise | Lean | `resolve_iff_surprise` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/resolve_iff_surprise.lean` |
| 5.17 | The drift the probes read, and the degrees of freedom they leave | Sketch (under (J) and local linearity) | Theorems 5.14, 5.16; Lemma 4.13; Theorem 4.9; SC §1 |
| 5.20 | Self-confirmation cannot certify: Theorem 2.20, read on the states of the conversation | Lean | `self_confirming_cannot_certify` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/self_confirming_cannot_certify.lean` |
| 5.21 | The guard: a function of what is held adds no information | Proved | Cover & Thomas (2006); `01_information.md` §1.14 |
| 5.22 | The reference is fixed at $G$ | Sketch (final clause given Theorem 5.27) | Theorem 5.20; Proposition 5.21 |
| 5.23 | The instrument's probabilities come from the black box | Obligation | measuring_AGI; GSE and the HDC carrier; Ansatz; `01_information.md` §§1.2, 1.6; SW §2 |
| 5.24 | Drift is centred at $G$ | Obligation | Theorem 4.19; Howard et al. (2021); measuring_AGI's confidence sequences; Ephemeris |
| 5.25 | Surprise reads the pinch at the operator's rate, and the probes that read every direction | Obligation | The SSL Lean lemmas; SC Theorem 2.7; SSL §6.1; Ansatz |
| 5.26 | Pinch, offset and quiet are read apart, and a sustained pinch deepens into a well | Obligation | *Phenomenology of Alignment* Addendum §A; `noiseless_identified_iff_full_rank`; `falsifiability_pivot`; Xu et al. (2022); SW §3 |
| 5.27 | A reference that moves with the conversation absorbs its drift | Obligation | `self_confirming_cannot_certify`; `falsifiability_pivot`; `01_information.md` §1.14; SW §14; SSL §§4.3–4.4; *Constrained Hallucination* §5.1 |
| 6.4 | Validity in each cell | Proved | Angelopoulos & Bates (2021), Prop. 1 and Theorem D.1, after Vovk |
| 6.5 | Coverage given the calibration: $\mathrm{Beta}(l, n+1-l)$ | Proved | Angelopoulos & Bates (2021), §3.2 |
| 6.8 | Coupling holds the bound at its certified rate | Obligation | Theorems 6.4–6.5; Ephemeris E2-v3 and E-cov; Theorem 4.19 |
| 6.12 | The time-uniform empirical-Bernstein confidence sequence | Proved | Howard et al. (2021), Theorem 4 and eq. (24) |
| 6.13 | Uniform validity is validity at every stopping time | Proved | Howard et al. (2021), Lemma 3 |
| 6.14 | Anytime validity of the first violation | Proved | Theorem 6.12, Lemma 6.13; proof in §6 |
| 6.15 | The empirical-Bernstein bound | Proved | Maurer & Pontil (2009), Theorems 4 and 11 |
| 6.16 | The alpha-spending form | Proved | Theorem 6.15 with a union bound; proof in §6; measuring_AGI `source.py` |
| 6.17 | Family-wise validity over variables and segments | Proved | Corollary 6.14 with a union bound; proof in §6 |
| 6.18 | Drift is visible, and the tracker has power one | Obligation | Corollaries 6.14, 6.16; Howard et al. (2021) §6; §5; measuring_AGI Task 9 |
| 6.20 | Depletion time: Lemma 4.22, with $b$ for the prefactor | Lean | `depletion_time` — `/Users/rohanvinaik/Projects/Ansatz/proofs/depletion_time.lean` |
| 6.21 | The wall and the in-tolerance horizons | Sketch (under gauge form) | Theorem 6.20 and the monotonicity of $\exp$; proof in §6 |
| 6.23 | Pesin's entropy formula | Proved | Pesin (1977), as stated in Mañé (1981) |
| 6.24 | The band-rate lower bound | Lean | `pesin_band_rate_lower_bound` — `/Users/rohanvinaik/Projects/Ansatz/proofs/pesin_band_rate_lower_bound.lean` |
| 6.25 | The band-rate inequality in the home domain: $r_{\mathrm{band}} = 7.35$ [6.71, 8.24], above $\lambda_{\mathrm{onset}} = 2.85$ and $\lambda_{\mathrm{asym}} = 1.64$ | Reported | `/Users/rohanvinaik/Projects/Ansatz/experiments/PESIN_BAND_RATE.md` |
| 6.26 | The conversation gauge is conservative | Obligation | Theorem 6.24; Result 6.25; Definition 6.22 |
| 6.27 | The conversation's rate is its information-production rate | Obligation | Theorem 6.23; Benettin et al. (1980); §3; `PESIN_BAND_RATE.md` |
| 6.29 | The tolerance holds at the certified rate on the schedule | Proved | Theorem 6.4 with Definition 6.28; proof in §6 |
| 6.30 | The tolerance holds along whole segments | Obligation | Corollaries 6.14, 6.29; Ephemeris E-path |
| 6.31 | The tracker, composed: clauses (i)–(iv) proved as marked, clause (v) open | Obligation | Corollaries 6.14, 6.17, 6.29; Theorem 6.20, Corollary 6.21; Theorems 6.8, 6.18, 6.26, 6.27, 6.30 |
| 7.4 | Unlearning has a stabilizing effect on collective memories, shown in simulation | Reported | Hopfield, Feinstein & Palmer (1983) |
| 7.5 | Attention is modern Hopfield retrieval, with three kinds of energy minima | Proved | Ramsauer et al. (2020) |
| 7.6 | Repetition deepens the well | Obligation | Ramsauer et al. (2020); Xu et al. (2022); Sharma et al. (2023); Hasher et al. (1977); measuring_AGI; *Shaking the Black Box* §2.4 |
| 7.7 | A banned token retains its significance | Proved | The chain rule (Cover & Thomas 2006); proof in §7 |
| 7.9 | A marked failure carries more than an unmarked error | Proved | Cover & Thomas (2006); proof in §7 |
| 7.11 | The perturbation carries no information about intent | Proved | The data-processing inequality; proof in §7 |
| 7.13 | What the rebuild adds comes from the strand | Proved | Data processing and the chain rule; proof in §7 |
| 7.14 | The guard in its machine-checked forms: Theorems 2.20 and 2.21 | Lean | `self_confirming_cannot_certify`, `falsifiability_pivot` — `/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/Core Documents/Semantic_Specification_Learning/proofs/` |
| 7.15 | Repair from the template: the marked parent fills the erasure; proofreading brings $q_0$ toward $q_0^2$ | Proved | Hamming (1950); MacWilliams & Sloane (1977); Hopfield (1974); Ninio (1975) |
| 7.16 | Strand stability: unrelated content is coded `binds` with probability at most $\alpha^s$ | Proved | Independence of the draws; proof in §7 |
| 7.17 | The binding decision is correct | Obligation | HDC_DESIGN §§4–5; `01_information.md` §§1.6, 1.8, 1.11–1.15; Theorem 7.15; the complementary-pair encoding §3.3.2, §7.3; GSE; Knowability_IEEE; Detective |
| 7.18 | Breaking with recovery, and the dose | Obligation | Result 7.4; Theorems 7.13, 7.15; Corollary 7.16; Sanger et al. (1977); Lander & Waterman (1988); SC §2.3; Wesker; the complementary-pair encoding; REV §§4.1, 6.2; *Rubber Duck Philosophy* §9.2 |
| 7.19 | Safe forgetting of the well | Obligation | SC Theorems 2.3 and 3.11 (Lean); SW §§17–17.2; Detective's `decompose --apply`; Crick & Mitchison (1983) |
| 7.20 | Weight-free unlearning | Obligation | Result 7.4; Theorems 7.5, 7.6, 7.18; Ramsauer et al. (2020); Xu et al. (2022); measuring_AGI; HBT; §6 |
| 8.4 | Chance levels of the order parameter and the coherences | Proved | The Rayleigh statistic (Mardia & Jupp 2000; Strogatz 2000 §3.3); both parts proved in §8 |
| 8.5 | Locking of a pair | Proved | Adler (1946); Strogatz (1994) §4.3; Kuramoto (1984); Strogatz (2000); proof in §8 |
| 8.6 | Mutual locking: the bidirectional trap | Proved | Pikovsky, Rosenblum & Kurths (2001); reduces to Theorem 8.5 |
| 8.7 | General coupling: locks, basins and spurious locks | Proved | Strogatz (1994) ch. 4; Kuramoto (1984) §5.2; Strogatz (2000) §§3.1, 11; proof in §8 |
| 8.8 | The Kuramoto locking threshold, $K_c = 2/(\pi g(0))$ | Proved | (i)–(iii): Kuramoto's self-consistent analysis (1975, 1984), derived in Strogatz (2000) §4 and sketched in §8; (iv): Strogatz (2000) §8 and Chiba (2015) |
| 8.9 | Noise raises the threshold | Sketch | the threshold formula is Sakaguchi's (1988) self-consistent analysis, as Strogatz (2000) eq. 7.8 states it, not proved here; monotonicity and limits proved in §8 |
| 8.12 | The re-coupling criterion | Obligation | Theorem 8.5, Lemma 8.7, Theorem 8.8, Lemma 8.4; Kuramoto (1984) §5.2; Pikovsky et al. (2001); `kuramoto.py`, `entity_kuramoto.py`; *Law as Architecture* §9; Ansatz; measuring_AGI |
| 8.13 | Coherence breakage frees a well | Obligation | Corollary 8.9; Theorems 8.8, 8.12; Theorem 7.18; Sakaguchi (1988); Antonsen et al. (2008); `entity_kuramoto.py` |
| 8.18 | The self-derived horizon holds the tolerance on every turn | Obligation | §6; Howard et al. (2021); Ephemeris self-regulation and E-path |
| 8.19 | The anytime-valid coherence trigger | Obligation | `kuramoto.py`; §6; Howard et al. (2021); Lemma 8.4 |
| 8.20 | Correctness of the re-grounding decision | Obligation | §§4–7; Theorems 8.12, 8.18, 8.19; StoryClaude `docs/THEORY.md`; Ephemeris; *Law as Architecture* §10 |
| 8.22 | The drift record is identified | Obligation | Lemma 8.7; Proposition 8.6; Theorem 8.12; `entity_kuramoto.py` |
| 9.2 | The thesis, composed: Theorem 1.6 with the status of each clause | Obligation | §§2–8; Table 9.2 |
| 9.3 | Weight-free by construction | Proved | Inspection of the definitions of §§1–8; proof in §9 |
| 9.4 | The coding line instantiates the thesis | Obligation | The coding runbook; *The coding line*; `contract.py`; Detective; Wesker; *Separation of Authority* R7; Theorems 2.4–2.7, 2.24 |

Totals: 114 statements. 23 are Lean, 34 Proved, 10 Sketch, 2 Reported and 45 Obligation.

---

## Appendix C: Notation

### C.1 The shared notation

| Symbol | Object (his terms) | Defined |
|---|---|---|
| $\mathcal{O}$, $\mathcal{M}$ | the operator; the model, any LLM, treated as a black box | Definition 1.1 |
| $u_t$, $y_t$ | the operator's input at turn $t$; the model's output at turn $t$ | Definition 1.1 |
| $C_t$ | the context at turn $t$: $(u_1, y_1, \dots, u_{t-1}, y_{t-1})$ | Definition 1.1 |
| $E$ | the encoding of English text into computable state (GSE; HDC) | Definition 3.5 |
| $\Phi = (\phi_1, \dots, \phi_K)$ | the observable variables of a turn (his list; measuring_AGI's probes) | Definition 3.14 |
| $x_t = E(y_t)$, $v_t = E(u_t)$ | the encoded output and input at turn $t$ | Definition 3.5 |
| $G$ | the operator-confirmed ground state: "one state of "correctness"" | Definition 2.13 |
| $f_0$ | the turn-1 baseline law, the differential-equation model of the model priors, per variable and per pair | Definitions 4.6–4.7 |
| $S_t$ | the surprise of turn $t$ against the law, as significance weighting defines it | Definition 5.2 |
| $B_t$, $\tau$ | the error bound (the Ephemeris band) at turn $t$; the anytime-valid stopping time, the first violation | Definitions 6.3, 6.10 |
| $\Pi$, $R$ | the perturbation (fragmentation and entropic distortion); the rebuild (the second call) | Definitions 7.10, 7.12 |
| $\theta$, $r$, $K$ | Kuramoto phases, order parameter, coupling strength | Definitions 8.2, 8.3, 8.10; Theorem 8.8 |
| $\sigma(\cdot, \mu)$ | specification complexity under the policy $\mu$ (SC paper) | Definition 2.17; SC Definition 2.1 |

### C.2 Further symbols, by section

- **§1.** $b$, $b_{\max}$, $N$: the mean and maximum branching, and the depth, of a coherent chain (Proposition 1.2).
  $L(\epsilon)$: the length beyond which drift-blind control exceeds the tolerance $\epsilon$ (Proposition 1.3). $q_t$:
  the re-instantiation level of turn $t$ (Proposition 1.4).
- **§2.**
  - $\mathcal{P}$, $\mathcal{P}_G$: a purpose, and the ground state's purpose (Definitions 2.2, 2.13). $t_G$: the turn of
    the operator's confirmation.
  - $e : D_e \to V_e$: an operational element. $\mathrm{Reach}(e)$, $\mathrm{Obs}(e,T)$: its reachable and observed
    values. $T$: a probe set. $\omega$: the oracle. $p$: an output operator, with footprint $\mathrm{Mov}(p)$ and
    detection set $\mathrm{Det}_\omega(p)$. $\mathrm{const}_c$: the constant operator (Definition 2.3).
  - $\Lambda$, $\Gamma$: an operator family and a target class (Theorem 2.5(4)).
  - $\mu$, $\mu^-$, $\mu^\pm$: the mutation, negative and two-sign policies. $\Sigma^\pm(P)$: a minimal two-sign teaching
    set.
  - $\Sigma^+$, $\Sigma^-$ and $\mathrm{DOF}^+$, $\mathrm{DOF}^-$, $\mathrm{DOF}^0$: the two strands and the three
    regions (Definition 2.10).
  - $\sigma_{\mathrm{sem}}$, $\sigma(G,\mu)$, $\sigma_{\mathrm{sem}}(y_t \mid G)$ (Definition 2.17).
- **§3.**
  - The carrier (Definition 3.1): $\mathcal{V} = \{-1,0,+1\}^d$ with $d = 8192$; $\otimes$, $\oplus$, $\rho$ for binding,
    bundling and permutation; $b_p$, a primitive's basis vector.
  - The complementary-pair code (Definition 3.3, Proposition 3.4): an alphabet $\Sigma$, its pairs $s^\pm_j$, its code
    $E_\Sigma$.
  - The encoding (Definitions 3.5–3.6): $[\![u]\!]$ and $\mathcal{A}(u)$, the vector and typed views; $\bot_c$, a typed
    abstention; $\mathcal{T}$, $D : \mathcal{T} \to \mathcal{D}$, $\mathrm{rel}$, $\mathrm{nf}$ for the texts, the
    decomposition, the operators and the normal form.
  - Readings (Definition 3.12, Theorem 3.9): $N(u)$ and $\varrho(u)$, the reading neighbourhood and its conceptual
    entropy; $\Gamma$, a group acting on texts.
  - measuring_AGI (Definition 3.15): $\mathfrak{P} = \{p_{\mathrm{sem}}, p_{\mathrm{syn}}, p_{\mathrm{prag}},
    p_{\mathrm{len}}, p_{\mathrm{adv}}\}$, $\Delta(a,b)$, $F(\mathcal{M})$, $d_{\cos}$ and $\sigma_{\mathrm{meta}}$: the
    perturbation family, the text divergence, the fingerprint, the cohort distance and the stabilizing probe count.
  - Digits and profiles (Definitions 3.17–3.19): $[m^-_k, m^+_k]$, a static middle; $\delta_k$, the digit;
    $\mathbf{h}(u)$ and $\mathbf{h}(C_t)$, profiles; $z_t$ and $z_t\vert_J$, the turn state and its projections.
  - $\mathscr{C}$, $\Phi'$, $\delta_{\Phi'}$ (Proposition 3.20); $\Xi_{\mathcal{M}}$, $H_\Phi$, $H_W$ (Proposition 3.21).
- **§4.**
  - $a = \Phi(u)$ and $b = \Phi(y)$, the input and output observables; $\nu$, the reference distribution over input
    texts; $F(a)$ and $\Sigma_0(a)$, the mean response and the dispersion (Definition 4.2). $\rho^2(\mathcal{M}; \Phi,
    \nu)$, the explained fraction (Premise 4.3).
  - $\delta \in \mathfrak{P}$, $(u, \delta)$, $\Delta a$, $\Delta b$: a perturbation, a probe, and its input and output
    steps (Definition 4.4).
  - $\mathcal{D}$, $\mathcal{D}_j$, $\mathcal{D}_{jk}$, $\mathcal{D}(j)$, $\psi_d$, $\bar\psi_d$: the response
    dictionary (Definition 4.5).
  - $c = (c_{ijd})$, $J_{ij}(a; c)$, $A$, $g_n$, $D$, $N$: the coefficients, the sensitivity field, the design matrix,
    its rows, and the numbers of coefficients and of probes (Definition 4.6).
  - $f_0^{(i\mid j)}$ and $f_0^{(i\mid jk)}$, the variable and pair laws (Definition 4.7). $\hat b_t$ and $e_t$, the
    baseline trajectory and the law residual (Definition 4.8).
  - $\varsigma$, $\mathcal{I} = \varsigma^{-2}A^\top A$, $\lambda_d$, $\eta$: the noise scale, the Fisher matrix, its
    eigenvalues and the resolution floor (Definition 4.12).
  - $V_{\mathfrak{P}}$, $\sigma^\star(f_0; \mathcal{D}, \mathfrak{P}, \eta)$, $H_{\mathrm{floor}}$ (Definition 4.15).
  - $s$, $\lambda$, $t^\star$: the seed of the residual, the rate at which the conversation spends the law's predictive
    information, and the turn horizon (Lemma 4.22, Proposition 4.23).
- **§5.**
  - $P_0$ and $P_t$, the established model and the turn's distribution (Definitions 5.1, 5.12). $S_W$, the surprise of
    a window (Definition 5.2).
  - Under (J) (Example 5.4): $\Phi_c$, $\varepsilon_t$, $q_k$, $\mathrm{dep}(t)$, $\bar s_0$, the continuous
    observables, the departure, an element's departure rate, the departed elements and the expected surprise. $m_t$ and
    $\Sigma_t$ are the turn's mean and covariance.
  - $\bar v_t$ and $S^u_t$ (Definition 5.5). $V_t$, $X_t$, $\chi_t$, $\chi^0_t$, $\rho_t$: patency and the pinch
    (Definition 5.6). $\delta_t$ and $D_t$, the drift of a turn and of the conversation (Definition 5.12).
  - $\beta$ and $\Delta v_t$, the gain loss and the operator's departure (Corollary 5.15). $w_i$, $\eta$, $\zeta$: the
    Fisher eigenvectors, a precision and a threshold (Theorem 5.16, Corollary 5.17).
  - $Q_t$, $S^{\mathrm{self}}_t$ (Definition 5.18). $b_t$ and $\beta_t$, the offset and the gain loss (Theorem 5.26).
- **§6.**
  - $\mathcal{G}_t$: what is known before the model answers turn $t+1$. $h_t$, $c_t$, $\mathcal{C}$: the horizon, the
    regime, the regimes (Definition 6.1). $\mathcal{D}_G(c,h)$, $n_{c,h}$ (Definition 6.2).
  - $\delta$, $B(c,h)$, $S^{(j)}_t$, $B^{(j)}_t$ (Definition 6.3). $p_{c,h}$ and $l$ (Theorem 6.5). $\bar\delta = \delta
    + \eta$, $\alpha'$: the certified rate with its slack, and the calibration error.
  - $I_i$, $w_i$, $\mathrm{res}_t$, $\overline{\mathrm{res}}_t$: the invariants, their weights, the conservation residual
    and its running sum (Definition 6.6).
  - $\xi_t$, $\bar\xi_n$, $V_n$, $A_t$ (Definition 6.9). $w_n$, $w^{\mathrm U}_n$, $w^{\mathrm{EB}}_n$, $\hat\xi_k$,
    $\hat W_n$, $\beta(\cdot)$, $\ell_n$, $\delta_n$ (Definition 6.10). $\pi_j$, $\alpha_{j,k}$, $\tau^{(j)}$,
    $j^\star$ (Corollary 6.17). $t_d$ (Theorem 6.18).
  - $L$, $I(c,h)$, $b_c$, $\lambda_c$: the saturation scale, the budget, the seed and the rate (Definition 6.19).
    $h^\dagger_c$, the wall (Corollary 6.21).
  - $\hat\lambda(k)$, $\lambda_c^{\mathrm{onset}}$, $\lambda_c^{\mathrm{asym}}$, $d(\cdot,\cdot)$ (Definition 6.22).
    $r_{\mathrm{band}}$ (Result 6.25). $\varepsilon$, $h^*_c(\varepsilon)$ (Definition 6.28). $\delta_{\mathrm{path}}$
    (Theorem 6.30).
- **§7.**
  - $E_1, \dots, E_m$; a read, a family, a pattern; the band $\eta_j$ (Definition 7.1). $\Sigma_t = (G, v_1, \dots,
    v_t)$, $\mathrm{aff}_j$, $\mathrm{stab}$, $s$ (Definition 7.2).
  - $\mathfrak{P}$, $\omega$, $y^{(\omega)}_t$, $\mathrm{Acc}_t(P)$, $\gamma$ (Definition 7.3). $\beta$, $N_P$,
    $\mathbf{p}_i$, $\mathbf{z}$ (Theorem 7.6). $\mathrm{ban}(P)$, $J$ (Proposition 7.7). $h(\varepsilon)$ (Theorem 7.9).
  - $\mu = (\{E_j\}, \rho, \varepsilon, n)$, $\Pi_\mu$, $w(\ell)$: the policy, with its dose, distortion rate and draws;
    the perturbation; the whole-span survival (Definition 7.10).
  - $X$, the operator's intent (Theorem 7.11). $y'_t$ and $\omega'$, the presented response and the rebuild's
    randomness (Definition 7.12, Theorem 7.13). $q_0$, $\Delta G$, $k_BT$ (Theorem 7.15). $\delta_1$ (Theorem 7.17).
  - $\mathcal{A}_t$, $\mathcal{W}_t$, $\ell_{\mathcal{A}}$, $\ell_{\mathcal{W}}$, $\rho_{\mathrm{lo}}$,
    $\rho_{\mathrm{hi}}$, $\delta_{\mathcal{A}}$, $\delta_{\mathcal{W}}$ (Theorem 7.18).
- **§8.**
  - $\hat x_t$, $\Delta x_t$, $\hat\Delta_t$, and a pair $p = (\phi_j, \phi_k)$ (Definition 8.1). $\theta_t$,
    $\theta^p_t$, $\psi^p_t$, $\delta^p_t$ (Definition 8.2).
  - $W_t$, $n$, $r_t$, $\Psi_t$, $r^p_t$, $\Psi^p_t$, $a_t$, $c_t$, $c^{\mathrm{self}}_t$, $c^{\mathrm{echo}}_t$
    (Definition 8.3).
  - $\Delta\omega$, $K$, $T$ (Theorem 8.5). $\omega_{\mathrm{out}}$, $\omega_{\mathrm{in}}$, $K_{\mathrm{out}}$,
    $K_{\mathrm{in}}$, $\Omega$ (Proposition 8.6). $\Gamma$, $\delta^*_0$ (Lemma 8.7). $\omega_i$, $g$, $N$, $K_c$,
    $\gamma$ (Theorem 8.8). $D$, $K_c(D)$, $K_{\mathrm{self}}$, $D^*$ (Corollary 8.9).
  - $\Delta\omega_p$, $\Gamma_p$, $K_p$, $m_p$, $\delta^*_{0,p}$, $A^p_0$ (Definition 8.10). $x'_t$, $\theta'_t$,
    $\delta'^p_t$, $m$, $\gamma_t$, $r^p_G$, $c_G$ (Definition 8.11).
  - $\eta^p$, $\bar\eta_p$, $\alpha$, $\beta$, $P$: the noise, its bound, the error levels, the graded set (Theorem
    8.12).
  - $\Lambda(C_t)$, $\mathcal{H}_t$, $t_0$, $s$ (Definitions 8.14–8.15). $t^*(\varepsilon)$ (Definition 8.16).
    $S'_t$ (Definition 8.17). $e_s$ (Theorem 8.18). $\tau_c$, $\alpha_c$, $a_G$ (Theorem 8.19). $U_t$, $T_p$
    (Definition 8.21).

### C.3 Symbols used in more than one sense

Each sense is defined where it is used. The table gives each symbol's senses and where each one holds.

| Symbol | Senses, by section |
|---|---|
| $K$ | the number of observables, $\Phi = (\phi_1, \dots, \phi_K)$ (§§1, 3, 4); a Kuramoto coupling strength (§8): bare in the classical model (Theorems 8.5, 8.8; Corollary 8.9), subscripted in the conversation ($K_p$, $K_{\mathrm{out}}$, $K_{\mathrm{in}}$, $K_{\mathrm{self}}$). §8 writes the number of observables $\lvert\Phi\rvert$. |
| $\Lambda$ | an operator family (Theorem 2.5(4)); re-grounding, $\Lambda(C_t)$ (§8) |
| $\lambda$ | the Fisher eigenvalues $\lambda_d$, $\lambda_i$ (§§4, 5); the rate at which the conversation spends predictive information: $\lambda$ (Lemma 4.22, Proposition 4.23, Theorem 6.20), and $\lambda_c$ per regime (§6) |
| $\delta$ | the digit $\delta_k$ (§3); a perturbation map $\delta \in \mathfrak{P}$ (§4); the drift of a turn $\delta_t$ (§5); the miscoverage $\delta$, the certified rate $\bar\delta$, the spending levels $\delta_n$ (§6); the error levels $\delta_1$, $\delta_{\mathcal{A}}$, $\delta_{\mathcal{W}}$ (§7); the phase difference $\delta^p_t$ (§8) |
| $\rho$ | the permutation (§3); the explained fraction $\rho^2$ (§4); the pinch $\rho_t$ (§5); the dose $\rho$ (§7). The conservation residual of §6 is $\mathrm{res}_t$. |
| $\eta$ | the resolution floor on Fisher eigenvalues (§4); a precision, whose floor is $1/\eta^2$ (§5); the calibration slack (§6); the bands $\eta_j$ (§7); the phase noise $\eta^p$ (§8) |
| $\varepsilon$, $\epsilon$ | the operator's tolerance (Proposition 1.3; Proposition 4.23; §§6, 8); the stability threshold of $\sigma_{\mathrm{meta}}$ (§3); the departure $\varepsilon_t$ (§5); the distortion rate (§7) |
| $\beta$ | the gain loss (§5); the uniform boundary $\beta(\cdot)$ (§6); the inverse temperature (Theorem 7.6); an error level (Theorem 8.12) |
| $\gamma$ | SC's composition gap (Proposition 4.17); the accessibility tolerance (Definition 7.3); the Lorentzian width (Theorem 8.8); the re-coupling grade $\gamma_t$ (Definition 8.11) |
| $\Gamma$ | a target operator class (Theorem 2.5(4)); a group acting on texts (§3); a sum in the strategy of Theorem 7.6; the coupling function $\Gamma_p$ (§8) |
| $\omega$ | the oracle (§2); a query (Theorem 5.20); the randomness $\omega$, $\omega'$ of the perturbation and the rebuild (§7); the natural frequencies $\omega_i$, $\omega_{\mathrm{out}}$, $\omega_{\mathrm{in}}$ (§8) |
| $\Sigma$ | the strands $\Sigma^\pm$ and the teaching set $\Sigma^\pm(P)$ (§2); an alphabet (§3); the dispersion $\Sigma_0$ and the covariance $\Sigma_t$ (§§4, 5); the strand $\Sigma_t$ (§7) |
| $\mathcal{P}$, $\mathfrak{P}$ | $\mathcal{P}$ is a purpose, and $\mathcal{P}_G$ the ground state's (§2); $\mathfrak{P}$ is a perturbation family: of the operator's input (§§3, 4, 6), and in §7 of the input or of the output (Definition 7.3) |
| $P$ | a program (§2); a pattern (§7); the graded set of pairs (Theorem 8.12) |
| $F$ | measuring_AGI's fingerprint $F(\mathcal{M})$ (§3); the mean response $F(a)$ (§4). The Fisher matrix is $\mathcal{I}$ (§§4, 5). |
| $D$, $\mathcal{D}$ | the decomposition $D : \mathcal{T} \to \mathcal{D}$ (§3); the number of coefficients $D$ and the dictionary $\mathcal{D}$ (§4); the cumulative drift $D_t$ (§5); the calibration $\mathcal{D}_G$ (§6); the noise strength $D$ (§8) |
| $c$ | the constant of $\mathrm{const}_c$ (§2); the coefficient array (§4); the regime $c_t$ (§6); the input coherence $c_t$ (§8) |
| $h$ | the profile $\mathbf{h}$ (§3); a state of the conversation (Theorem 5.20); the horizon $h_t$ (§6); the binary entropy $h(\varepsilon)$ (§7) |
| $e$ | the law residual $e_t$ (§4); the error sequences $e_n$, $e_k$ (§6); the certified departure $e_s$, which is the surprise $S_{t_0+s}$ (§8) |
| $d$ | the carrier dimension (§3); the index of a dictionary function (§4); the dimension of the encoded space (§§5, 8); a distance on encoded outputs (§6) |
| $A$ | a type (Theorem 2.21); the typed view $\mathcal{A}(u)$ (§3); the design matrix (§§4, 5); the abstention count $A_t$ (§6); the bound reads $\mathcal{A}_t$ (§7); the correct basin $A^p_0$ (§8) |
| $N$ | the depth of a chain (§1); the reading neighbourhood $N(u)$ (§3); the number of probes (§4); the multiplicity $N_P$ (§7); the number of oscillators (§8) |
| $L$ | the length $L(\epsilon)$ (§1); a level in Lemma 4.22; the saturation scale (§6) |
| $T$ | a probe set (§2); a confirmation $T = \psi(C, Y)$ (Proposition 5.21); a random or stopping time (Lemma 6.13); a slip period $T$, $T_p$ (§8) |
| $s$ | the seed (Lemma 4.22); a turn index (§5); the stability level (§7); the turns since grounding (§8) |
| $p$ | an output operator (§2); a member of $\mathfrak{P}$ (§§3, 6); a probability (§5); a pair of observables (§8) |
| $q$ | the re-instantiation level $q_t$ (§1); the departure rate $q_k$ (§5); the error fraction $q_0$ (Theorem 7.15) |
| $\chi$ | the patency $\chi_t$ (§5); the summed exponents $\chi(x)$ of Pesin's formula (Theorem 6.23) |
| $\Psi$, $\psi$ | the dictionary functions $\psi_d$ (§4); a confirmation map $\psi$ (Proposition 5.21); a type $\Psi$ (Theorem 7.14); the mean phase $\Psi$ and the input phase $\psi^p_t$ (§8) |
| $w$ | the half-widths $w$, $w'$ (Theorem 4.19); the eigenvectors $w_i$ (§5); the invariant weights $w_i$ and the widths $w_n$ (§6); the whole-span survival $w(\ell)$ (§7) |
| $m$ | the middles $m_k^\pm$ and the code length $m$ (§3); the turn's mean $m_t$ (§5); the number of invariants (§6); the number of representations (§7); the coupling margin $m_p$ and the grade window $m$ (§8) |
