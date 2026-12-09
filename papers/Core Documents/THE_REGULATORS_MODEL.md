# The Regulator's Model: Cybernetics, Specification and Structural Intelligence

## Abstract

A workstation that runs at a load above three hundred and works well is a counterexample to a controller that reads
load as a count of cores. The controller held a model of the wrong object, and no amount of care in the rest of its
design would have shown it. This chapter takes that case as its question: what must a regulator know of the thing it
regulates, how does it know when it knows enough, and how can it learn more about itself without fooling itself?

Cybernetics is the field that asks the question, and it supplies the first part of an answer. Feedback corrects a
deviation, a second loop changes the first loop's parameters when a variable that must stay in bounds leaves them, and
a regulator that is good must be a model of what it regulates. The field does not say how much observation pins that
model, or how a regulator tells that its model is complete. Specification complexity is a measure of exactly this: the
least number of distinguishing observations that fix a target among its lawful rivals. We state it in its own setting,
programs and a mutation policy, and carry it to a regulator whose decisions are pure functions. Second-order
regulation, taken as the system observing and regulating its own regulation, is then the same measure turned on the
regulator, with one rule that joins the two senses of the phrase: a controller cannot teach itself. Significance
weighting says which of the regulator's own observations are worth keeping, and a family of coherence operators says
what may be concluded from them. The account is built, in part, as the control system of a small fleet of computers,
and each part carries the status its source gives it: proved, stated, measured, conjectured, designed or built.

The result is a view of intelligence that is distributed, structural, observable and deterministic. It does not depend
on which engine generates a proposal. It depends on where the check sits and on whether the model a regulator holds
can be inspected, pinned and corrected from outside.

## The Question

A workstation is asked to take a share of a fleet's work. It is the most powerful machine in a set of five, and it is
the one at which the fleet's operator sits. A controller written for the fleet judges each node's occupancy by its
load average against its core count, which is the habit of a Linux server, and by that rule the workstation is
overloaded whenever the load passes the number of its cores. Yet the machine works well at a load over 300. The
controller would have pushed work off a machine that was not strained, and kept the machine from doing the work it
does best. The load a machine reports should be normalized: its assessed occupancy should reflect what actually
affects its performance.

Nothing in the controller was wrong as a controller. It sensed, compared with a setpoint, and acted, and it did so
consistently. What was wrong was the model it held of the thing it regulated. It took a count of runnable tasks to be
a measure of strain, and on this machine the two come apart. A reader who knows only that the controller was well made
cannot tell. A reader who knows what the controller took the workstation to be can.

We make that observation the question of the chapter, in three parts. What must a regulator know of the thing it
regulates? How does it know when it knows enough? And how can it learn more about itself, when what it knows is wrong,
without fooling itself? The first part is the old question of what a controller's model must hold. The second asks for
a measure of how far a model is pinned, and the third asks what may teach a regulator that regulates its own
regulation. The last section answers all three together.

The case was settled from outside. The correction came from beyond the loop, from a party that held a fact the
controller did not, and the controller could not have found it by consulting its own readings of load. In the terms of
§4 that is a teacher's call, made independently of the thing it teaches. The fleet's control system now measures in
place of a core-count rule: a node's strain as the slowdown of its own work against its unloaded baseline, its memory
pressure, and whether it is thermally limited. It also keeps a residual that costs nothing to obtain, the work its
model predicted would remain against the work the nodes report remaining at the next round, an observation the model
did not produce. Each of these is built, as §2.3 sets out, and the live controller has been observed on the real
nodes, with parts of the live checks not yet observed (§2). The account does not rest on that case being closed. It
rests on the case showing what the question is about.

Cybernetics is the field that studies regulation. §1 states what it holds and what it leaves open. Two developments
bear on the question. Ashby's law of requisite variety says how much variety a regulator must have, and Conant and
Ashby's theorem says that a good regulator must be a model of its system. Neither says how much observation fixes the
model, or how the regulator learns that it is complete. We read that gap as a problem of measurement, and, as §2 sets
out, a problem of constraint.

The chapter takes the problem in the order in which it presents itself. §1 states the field and what it lacks. §2
states how the account applies it: constraint as the generative element, regulation that is developmental and not only
homeostatic, and a worked instance in the control system of the fleet, the clearinghouse. §3 states the measure that
is missing, specification complexity, in the setting of the paper that defines it. §4 takes second-order regulation in
both of its senses and shows the measure at work inside it, with the rule that a controller cannot teach itself as the
join. §5 and §6 state how that regulation is measured and run: significance weighting, which says which observations
to learn from, and the coherence operators, which say what may be concluded. §7 states what the account offers a field
now dominated by learned models. §8 states the view of information that underlies it and answers the question.

The formal works it draws on are cited by title. They are *Specification Complexity: Reframing Mutation Testing as a
Program Complexity Measure* (SC), *Understanding as Constrained Resolution: Specification Complexity in Conceptual
Space* (SSL), its companion documents (the conceptual framing and the exact-specification-learning paper among them),
*Significance-Weighting* (SW) and *What an \<Object> Is* (OBJ). *The Story of Stories* is the previous chapter of this
series. The account draws also on the *COEC Thesis* and its *Mathematical Foundations*, and on *Ephemeris*. The built
systems it describes are Detective, Wesker, Homeostat, TrialLedger, Regenesis, Kami, TriageGeist and the SquishOS
fleet with its clearinghouse. They are described as systems, and the clearinghouse is cited to its specification.

SC exists in two manuscripts under one title, the March 2026 manuscript and the LintGate manuscript of July 2026, and
they number some results differently. The chapter follows the July manuscript, and every SC number below is that
manuscript's. SW cites SC by the March numbers where it speaks of redundancy and of the free energy, as "SC Thm 3.11"
and "SC Thm 3.10." Where the chapter reports what SW cites, it gives its citation and says so. Theorem 2.3,
representation independence, and Theorem 3.4, the bulk-to-tail transition, carry the same number in both.

We state each principle with the conditions that make it exact, and give it the label its source gives it. **Proved**
means a theorem checked in Lean. **Stated** means a definition, an axiom or a result the source gives without proof.
**Asserted** means a move the source makes and argues and does not prove. **Measured** means a quantity found on data.
**Conjectured** means a claim the source marks as open. **Designed** means a mechanism the source specifies and has
not built, **built** means one that runs, and **built and tested** means one that runs under a test suite. Build
statuses are as of SquishOS commit c8ad1a4c, 2026-12-09, and the build was in progress. Where the build record says
that a live run was observed, or was not observed, we say that. The account's own readings are introduced by the
phrase "the account here reads", and a status label means what it says in its source. Figure 1 gives the route.

```
 WHAT MUST A REGULATOR KNOW, AND HOW DOES IT KNOW IT KNOWS ENOUGH?
   1  Cybernetics, the Field
    |
    |   A regulator must be a model of its plant; how far the model is pinned is not yet measured
    v
 HOW IS THE FIELD APPLIED?
   2  How the Account Applies It
    |
    |   The controller works only if each regulator knows what it holds; where is that measured?
    v
 THE MEASURE THAT IS MISSING
   3  Specification Complexity
    |
    |   The measure says how far a model is pinned; second-order regulation turns it on the regulator itself
    v
 REGULATION THAT REGULATES ITSELF
   4  Second-Order Regulation: The Observer, the Second Loop and the Guard
    |
    |   What tells the regulator which of its own observations matter?
    v
 HOW IT IS MEASURED AND RUN
   5  Significance Weighting                   6  Coherence
    |
    |   Together they make a regulator whose every decision is a derivation
    v
 WHAT IT OFFERS NOW
   7  Distributed, Structural Intelligence
    |
    |   One view of information underlies all of it
    v
 THE ANSWER
   8  Information, Machine Intelligence and the Answer
```

*Figure 1.* The chapter's questions in the order they arise. Each band asks its question, and the arrow beneath it
says what it hands on.

## 1. Cybernetics, the Field

A room's thermostat compares the temperature it reads with the temperature it was set to, and starts the furnace when
the first falls below the second. It holds no idea of winter, of walls or of heat. It holds a number to be matched, a
sensor that reads a number of the same kind, and a rule that turns the difference into an action. The action changes
what the sensor reads, so the difference shrinks, and the action stops. The loop reduces the deviation it reads. It
does not remove whatever outside the loop produced the deviation.

Wiener gave the field its name and its subject in 1948: *Cybernetics, or Control and Communication in the Animal and
the Machine*. The subject is the one the thermostat shows. A system's output is fed back and compared with a goal, and
the difference drives an action that reduces itself. Write $r$ for the goal, $y$ for the output that a sensor reads,
and $e = r - y$ for the deviation. A regulator in this sense is a rule $u = g(e)$ that sets the action $u$ from the
deviation, and the plant, the thing regulated, answers the action with a new output. Negative feedback is the case
where the action opposes the deviation. The thermostat is its limiting case: one variable, one goal, a rule with two
outputs, on and off.

Two conditions make the loop work, and Wiener's treatment is largely about what happens when they fail. The sensor
must read what the goal is stated in, and the rule must act on the plant in a direction and at a speed the plant can
follow. A rule that acts after the deviation has already reversed overshoots, and one that acts too strongly
oscillates. The same structure serves an animal and a machine because it names no material. It names a variable, a
goal and a link from one to the other. Wiener does not claim that the regulator understands the plant. The thermostat
does not, and its rule works for as long as the plant answers the action in the direction the rule assumes.

That last condition is the one the chapter is about. Every regulator carries an assumption about how its plant
answers. The thermostat assumes that heat raises the reading. The controller of the fleet assumed that a count of
runnable tasks measures strain. Where the assumption holds, the loop is stable and the assumption goes unseen, and
where it fails the loop is consistent and wrong. The field's next two steps make the assumption explicit.

### 1.1 Ashby: Essential Variables, the Second Loop and Requisite Variety

Ashby built a machine in 1948 to show what a regulator does when its assumption fails. The Homeostat has four units,
each a magnet whose deflection stands for a variable, coupled to the others by wires with adjustable resistances
(Ashby, 1952). The deflection of a unit is its essential variable in Ashby's term: a variable that must stay within
limits for the system to continue. While every deflection stays within its limits, the coupled units settle by
negative feedback. When a deflection leaves its limits, a relay steps a switch, a uniselector, to a new setting of the
resistances, a value taken in effect at random, and the units settle again under the new setting. The search for a
setting goes on until every essential variable is back within bounds, and then it stops. The machine does not know in
advance which setting works. It changes its own parameters until one does.

Ashby called this ultrastability, and it is the first place the field has two loops (Figure 2). The first loop
corrects the output against the goal. The second loop watches the essential variables, and when the first loop cannot
keep them within bounds, it changes the parameters of the first. Ultrastability does not say why one setting works and
another fails. It says that a system whose first loop fails can have a second loop that finds a first loop that does
not, and the criterion for success is that the essential variables are back within bounds. The Homeostat's second loop
is homeostatic in origin: it acts until the system returns to bounds, and then it rests.

```
 THE FIRST LOOP                                     THE SECOND LOOP
   goal r --> [ rule g ] --> action u --> plant      essential variables, watched against their bounds
     ^                                      |           |
     |                                      v           |  a variable has left its bounds
     +-------- sensor reads output y <------+           v
                                                     [ change the parameters of rule g ]
                                                          |
   The first loop reduces a deviation.                    +--> the first loop now runs with new parameters
   The second loop changes the first loop
   when the deviation does not reduce.
```

*Figure 2.* Ashby's two loops. The first loop corrects an output against a goal. The second loop acts on the
parameters of the first when an essential variable leaves its bounds.

The second result is the law of requisite variety (Ashby, 1956). Variety here is the number of distinguishable states,
counted as its logarithm $V = \log_2 n$. Let a set of disturbances $D$ act on a plant, let the regulator choose a
response $r$ from a set $R$, and let each pair $(d, r)$ yield an outcome. Suppose that for each fixed response,
distinct disturbances yield distinct outcomes. Then the number of distinct outcomes cannot fall below $\lvert D \rvert
/ \lvert R \rvert$, and in logarithms
$$V_E \;\ge\; V_D - V_R,$$
where $V_E$ is the variety of the outcomes, $V_D$ that of the disturbances and $V_R$ that of the regulator's
responses. A regulator that is to hold the outcomes to a single acceptable state, so that $V_E = 0$, must have at
least as much variety of response as the disturbances have of states, $V_R \ge V_D$. The law is a counting argument,
and Shannon's measure of information, which Ashby cites, is its natural form. It claims nothing about how the
regulator is to obtain its variety. It sets how much is needed. A regulator with fewer responses than disturbances
cannot hold the outcome, whatever its rule, and a thermostat cannot hold a room's temperature against a disturbance it
has no response to, such as a window opened wide on a winter night.

Requisite variety has a consequence that we use in §2. Variety in the regulator can be spent, and it can be saved. A
constraint that removes disturbances from the plant, or removes responses from the regulator's menu before any choice
is made, changes the counts on both sides of the inequality. A walled room has fewer disturbances than an open field,
and the thermostat is adequate to the room because the wall has already removed most of what the field would do.

### 1.2 Conant and Ashby: the Regulator Is a Model

Conant and Ashby sharpened the first of Ashby's questions into a theorem in 1970, under a title that states it: "Every
good regulator of a system must be a model of that system." The theorem is about regulators that are good in a stated
sense. A regulator is good when it brings the outcomes to the smallest entropy that regulation can reach, and it is
simple when it carries no randomness beyond what that requires. The theorem says that a regulator that is both has an
action that is a function of the state of the regulated system. The map runs from the system's states to the
regulator's: the regulator's states are a homomorphic image of the system's states, and that is the sense in which it
is a model. The proof is a short entropy argument over the joint distribution of the system's states, the regulator's
actions and the outcomes.

The theorem has limits. It does not say that the model is a good one, that it was built correctly, or how much of the
system it must represent. It says that a regulator that works well cannot be indifferent to the structure of its
plant: where its actions do not track the plant's states, the outcomes carry the difference, and the entropy of the
outcomes cannot reach its floor. The thermostat is a model of its room in the narrow sense that its action is a
function of the room's temperature, and nothing more is required of it as long as temperature is the only state of the
room that matters.

The load-300 case sits under this theorem. The controller's action was a function of a count of runnable tasks, and
that count was not a function of the workstation's strain. The regulator's states did not track the plant's states,
and the outcomes carried the difference as work sent off a machine that had no need to send it. Ashby's law says how
much variety the regulator needs, and Conant and Ashby say that what it needs is a model. Neither says how a regulator
finds out that its model is the wrong one.

### 1.3 Second-Order Cybernetics

The first-order field studies observed systems: a plant, a regulator and a goal that an observer describes from
outside. Von Foerster named a second order, the cybernetics of observing systems, in which the observer is among the
things described (von Foerster, 2003). A description of a regulator is made by a regulator of a kind, and the act of
describing is part of what is described. Two consequences follow, and the field has argued both. A system that
observes itself is part of its own plant, and what it reads includes what its own reading does. And no observation is
independent of the observer who makes it.

We take second-order regulation as the system observing and regulating its own regulation: the observer inside the
loop, made workable by a second loop, joined by the guard that a controller cannot teach itself. The definition joins
two senses of the phrase. In the first, the observer is part of the plant it describes, as above. In the second, a
loop regulates the regulator: it changes the parameters of the first loop, as Ashby's second loop does (§1.1), and in
the developmental reading it acts on the way the deviation grows (§1.4). The guard is the rule that a controller
cannot teach itself. §4 takes each sense and shows how the guard joins them.

### 1.4 Two Readings of the Loop

Cybernetics took a different course in the Soviet Union. It was attacked in the early 1950s and then taken up, and its
later work was a program of building. Kitov and Glushkov proposed large networks of computers for economic management,
of which the best known is the OGAS project of the 1960s. Pospelov and others developed situational control for
systems whose models cannot be written in full. Glushkov's macroconveyor, of the same period, is a design for
computation pipelined across heterogeneous machines with no single control bottleneck. That is general knowledge of
the field, and the account does not rest on it. It takes one design rule from it, stated in §7.5.

The account distinguishes two readings of a feedback loop. In the homeostatic reading, a system maintains equilibrium
against perturbation, and the loop is a correction mechanism. Wiener's treatment is of this kind, and so is Ashby's
second loop: the Homeostat acts until its essential variables return to bounds, and then it rests. In the
developmental reading, a system evolves its control structure through contradiction and resolution, and the loop is a
driver of structural change as well as a stabilizer. The distinction is the chapter's own. We do not claim that any
historical school held it.

The developmental reading asks more of the second loop. It acts on a change in the way the deviation grows, a point
that §2.2 states as an axiom and §4.3 builds. What it changes is the control structure itself, and not only a
parameter that is searched until a bound is met. We keep the two apart. The first is Ashby's ultrastability (§1.1),
and the second rests on Axiom 3 of the COEC Thesis.

### 1.5 What the Field Leaves Open

Three results stand in the field as we have stated them. A loop corrects a deviation (Wiener, 1948). A regulator needs
at least as much variety as the disturbances it must hold (Ashby, 1956), and a second loop can change the first when
an essential variable leaves its bounds (Ashby, 1952). A regulator that is good must be a model of what it regulates
(Conant and Ashby, 1970). An observer is among the things it describes (von Foerster, 2003), and in the developmental
reading of §1.4 regulation is a driver of structural change.

These results leave one question open. Requisite variety says how much variety a regulator needs, and the
good-regulator theorem says it must hold a model. Neither says how much observation pins that model down, or how the
regulator knows that its model is complete. A regulator that has seen a thousand disturbances and answered them all
well has not thereby shown that its model is the right one. The load-300 controller had seen a great many loads on
Linux servers. The question is a question of measurement: how many distinguishing observations fix a model among the
lawful models that could stand in its place, and which of those models remain. It is also a question of constraint,
since what makes a rival lawful or not is a condition on the plant, and a condition on the plant is what a constraint
is.

A measure of the first half exists, and it was built for programs. §2 shows the regulator it will be applied to, and
§3 states the measure.

## 2. How the Account Applies It

A room's wall removes most of what an open field would do to its thermostat (§1.1). The thermostat is adequate to the
room because the wall has narrowed the set of disturbances before any regulation starts, and a regulator that tried to
hold a field would need far more variety than the thermostat has. The account takes this ordinary fact as its first
principle of application. A constraint on a system is the generative element in its regulation, since what the
constraint removes need not be corrected afterward.

The account states the principle in general form. Constraints are not limitations on a system. They are the generative
mechanism by which the system does anything at all. An old lens whose field curvature gives a swirling blur around a
subject illustrates it. The curvature is not a defect that escaped correction, and it is a lawful consequence of the
glass and of its design. A photographer who works with it takes what the lens does and builds on it. The principle
runs against treating constraints as costs to be minimized and not as resources to be structured.

### 2.1 Constraint, and Computation as the Trajectory of a Constrained Substrate

The *COEC Thesis* gives the principle a formal frame. COEC, Constraint-Oriented Emergent Computation, describes
computation as "the trajectory of physical or biological systems through constrained state spaces." Write $S$ for the
substrate with its configuration space $\Omega_S$, $C$ for a set of constraints, $E$ for an energy-information
landscape, $\Phi$ for an evolution operator, $R$ for a residual function that maps the trajectory to an output. Write
$I$ for an information structure and $P$ for a precision weighting of the constraints and the evidence. A COEC system
is the tuple $(S, C, E, \Phi, R, I, P)$, and its computation is $R = \Phi(S \,\Vert\, C, E, I, P)$. The thesis states
this as a formalism and states its first axiom: computation is the evolution of a constrained substrate toward a
residual function, guided by entropy minimization and information preservation. These are definitions and axioms, and
the thesis gives them that status. The Foundations also state a Computational Noether theorem (Theorem 11.1): for a
differentiable symmetry transformation $T$ that leaves the constraints invariant, $c_i(T(\omega)) = c_i(\omega)$,
there exists a conserved computational quantity $Q_T$ with $dQ_T/dt = 0$. The Foundations give no proof text for it.
The COEC Thesis states the invariance condition as a definition and announces a worked example in a morphogen
gradient, which the section does not contain. We give each source's status in its own setting.

A constraint $c_i : \Omega_S \to [0,1]$ gives the degree to which a state satisfies it, and the effective state space
under a threshold $\theta_i$ for each constraint is
$$\Omega_{S\mid C} = \{\omega \in \Omega_S \mid \forall c_i \in C,\; c_i(\omega) > \theta_i\}.$$
The information the constraints supply is $\Delta I(S, C) = H(S) - H(S \mid C)$, which the *Mathematical Foundations*
states as a theorem, with a proof by Jensen's inequality, and which is nonnegative with equality only when the
constraints remove no measure. OBJ states a different quantity for the information a structure carries into a local
question from outside it, a comparison of two models, $H_0(X) - H(X \mid S)$ (OBJ, §1.5). The account here reads the
two as the same idea, that what a constraint removes need not be read, and keeps each in its own setting. The COEC
proof roadmap records a Lean-checked non-negativity of information gain (its Proof 4), under its own definition of
conditional entropy, and the Foundations statement is kept here as stated.

The move that follows is elimination: it is easier to eliminate impossibilities with confidence than to identify
solutions directly. The answer space is collapsed by progressive elimination and not searched. Its standard case is
Monty Hall, where the opened door says which of the two others the car is not behind and the pair's two chances in
three rest on the one door left (OBJ, §1.5). The account takes elimination as how constraint does its work in each of
its domains. In Ashby's terms the move is variety attenuation. A constraint that removes a set of admissible states
before a choice is made lowers the variety that the regulator must match. The clearinghouse's specification names a
declared role variety attenuation.

### 2.2 Developmental, Not Only Homeostatic

The COEC Thesis states a third axiom. The thesis writes $S$ both for the substrate in its tuple and, here, for
entropy, and we keep its notation in this section only. Stable computation, the axiom says, "is characterized by
regulated entropy reduction, where $dS/dt < 0$ and $d^2S/dt^2 \approx 0$." Entropy falls, and falls at a steady rate.
When a system meets destabilizing conditions, which the thesis reads as the second derivative becoming large, "entropy
reduction is rapidly slowing or reversing", it triggers adaptive responses:
$$\text{if } \frac{d^2S}{dt^2} > \theta \text{ then } C_{t+1} = f\!\left(C_t,\, \frac{dS}{dt},\, \frac{d^2S}{dt^2}\right),$$
where $\theta$ is a threshold specific to the system and $f$ an adaptation function. The responses the thesis lists
are a reconfiguration of the constraint network, the birth and death of constraints, and a reweighting of their
precision. The thesis states the axiom as given. It offers no derivation and no measurement in the sections that state
it, and the Writeup on constraint-oriented emergent computation, which gives a linear model of the same trigger, lists
the trigger among the hypotheses to validate. A related class, AP-COEC, states that an adaptive-plastic system
modifies its own constraints: $dC/dt = g(S, C, E)$.

Here the account reads Axiom 3 developmentally. The threshold is not taken to detect a deviation from equilibrium. It
is taken to detect the acceleration of deviation: the system responds to its own displacement rate changing, a
regulator listening to the second derivative and not the first. The Writeup on constraint-oriented emergent
computation phrases the axiom differently: it states the goal of the response as a return of $d^2S/dt^2$ to zero,
which it calls cognitive equilibrium, and it describes its linear model of the response as negative feedback, in which
"increasing disorder triggers constraint strengthening." We state Axiom 3 as the thesis states it and the
developmental reading as the account's own, and we do not reconcile them.

Another sense of "second" is kept apart from the one this section uses: the second order of von Foerster (§1.3). The
sense here is the second derivative of the quantity regulated, which the developmental loop of §4 acts on.

### 2.3 The Worked Instance: the Cybernetic Brain

The account has one worked instance, built in a personal operating system for physical space, SquishOS, whose parts
are five computers of different ages and strengths and which treats the set of them as one computer that exists only
while it computes. The control system that decides who does what is the clearinghouse, and we call the whole of it the
cybernetic brain. It is cited here to its specification. The design is a constraint and logic propagation control
system, of the kind found in a water treatment plant or a reactor, with information in place of water or heat. It
follows Homeostat, an engine that reads the single coupled mechanism beneath a set of symptoms and offers hypotheses
to interrogate and not diagnoses. Homeostat is named for Ashby's machine because the thing under study is regulation,
and we meet it again in §6. We take the design's requirements first and then the equations.

The design fixes where the decisions sit. Central means a central clearinghouse: all compute decisions come to it, and
the controller loop is the central system, not a central controller. The decision logic stays with the most powerful
node, the Captain, on the principle that there must always be a Captain, and today the Captain is the laptop at which
the operator works. A second machine, the Mac Pro, is the lieutenant and takes the decision seat while the Captain is
not active. The Captain counts as not active only when it cannot be activated at all, and if it is usable in any way
it is active.

What the controller is to achieve is stated as a whole. Work should go to the other computers when using them can make
the work faster in totality, and not every specific task faster, which would never let the older computers factor in,
or when it takes load off the Captain. The problem is a multi-parametric optimization, which is why a control system
is the right form for encoding its logic. The rule on the Captain's load is a disjoint function: free use at low cost,
and offloading priority that rises with urgency as computational load increases, as a pressure-release valve on the
Captain, with the overload allowed to flow gracefully over the soft limit. Short work adds up in the same way. Short
one-offs often stay on the Captain, but the integral of all of them staying there eventually bogs it down. The
integral is meant literally. It is not a fixed and fitted parameter but a dynamical equation.

The specification of the clearinghouse writes these requirements as a small set of equations, and we give them as it
writes them. The requirements fix three things the equations carry: a balance that accumulates, a price with three
regimes that stays finite at overload, and a quantity that is carried and never reset.

For each node and class of work, the work balance moves as
$$W' = W + A - S_{\mathrm{done}} - X + \Delta E,$$
where $A$ is newly admitted work, $S_{\mathrm{done}}$ the useful work delivered (the specification's own $S$, renamed
here to keep COEC's substrate apart), $X$ unserved work withdrawn and $\Delta E$ a revision of the estimate of
outstanding work. The revision is recorded as its own event, so that it is never mistaken for service. The Captain's
reserve is the capacity it is to keep for unbounded future work, and the shortfall of its headroom against that
reserve accumulates in a deficit. Write $h_*$ for the reserve, the rate of sampled reference work the workstation must
be able to accept, and $h_C$ for its headroom, the additional rate it can accept under its current commitments while
meeting the response tolerance. With $e = h_* - h_C$ the shortfall, the deficit moves as
$$D' = \max\bigl(0,\; D + \Delta t\,(h_* - h_C)\bigr),$$
over a segment of constant rates. This is a reflected integral. A shortfall adds to $D$, a surplus takes from it, and
the reflection discards surplus when the deficit is already zero, so a machine cannot bank idleness against a later
overload. The specification carries the state from round to round and never resets it, since a reset would erase the
effect the controller is meant to see. This is the integral of the requirements. One brief burst and a long shortfall
may show the same instantaneous strain and leave very different deficits, and the controller acts on the deficit.

The price of the deficit has the three parts that the disjoint rule names. With breakpoints $a < b$ and a small
constant price $\varepsilon$ below $a$ and a top marginal price $p_{\mathrm{top}}$ above $b$ (the specification writes
it $\mu$, which we keep for SC's mutation policy),
$$\phi'(D) = \begin{cases} \varepsilon & D \le a,\\ \varepsilon + (p_{\mathrm{top}} - \varepsilon)\,\dfrac{D - a}{b - a} & a < D < b,\\ p_{\mathrm{top}} & D \ge b,\end{cases} \qquad \phi(0) = 0,$$
with $0 < \varepsilon \le p_{\mathrm{top}}$ and $0 \le a < b$, the rule the code checks of its parameters. The
function $\phi$ is continuous, convex, finite for every finite deficit and linear in the overflow, and a necessary
overload stays feasible at a finite price. The price below $a$ is small and not zero, since the rule is free use at
low cost and not free use at no cost. A plan for a job set is then compared with a rival by the priority-weighted
total flow time, which reads faster work in totality, plus the exposure of the reserve. Write $\mathcal{J}$ for the
job set, $w_j$ for the priority weight of job $j$ (1 for normal, a larger provisional weight for high), $r_j$ for its
release time, $C_j(\omega)$ for its completion time in a scenario $\omega$, and $T$ for the horizon. Then $J(P;
\omega) = \sum_{j \in \mathcal{J}} w_j\,(C_j(\omega) - r_j) + \int_0^T \phi\bigl(D_C(t; \omega)\bigr)\,dt$. A plan
replaces the incumbent $Q$ only if the largest difference $J(P; \omega) - J(Q; \omega)$ over a set of scenarios is
below zero. The incumbent stays if the smallest is above zero. If the range includes zero, the comparison is undecided
and the declared fallback dispatches. The controller never holds a job. The breakpoints, the prices and the weight on
high priority are provisional values to be set from measured traces, and they are not constants of the account.

The one-off stream shows how the integral does its work. A local one-off of duration $\tau$ draws on the reserve at
rate $\delta$, and a gap $g$ of surplus headroom $\rho$ follows. The deficit becomes $D' = \max(0,\; D + \delta\tau -
\rho g)$. Each task is quicker run locally, and so a rule that compares tasks one at a time keeps every one of them
there. If $\delta\tau$ exceeds $\rho g$, the deficit grows with each, and the stream as a whole costs the reserve what
no single task shows. The specification offloads the stream when the reserve benefit of offloading it exceeds the
remote completion cost plus the one-time cost of starting a remote instance, and keeps it on while the benefit exceeds
the remote cost alone. The difference between these two crossings is a hysteresis, and it is the start-up cost, which
vanishes when the cost does.

```
 EACH ROUND OF THE CLEARINGHOUSE
   declared roles and physical guards
        |   closure: removes whole sets of nodes before any cost is computed
        v
   the nodes that remain, and the plans over them
        |   comparison: each plan against the incumbent, over the range of scenarios
        v
   dispatch the first batch; an undecided comparison dispatches the declared fallback
        |
        +--> carried to the next round: W re-anchored from what the nodes report; D advanced by its own law
```

*Figure 3.* One round of the clearinghouse's loop. The closure uses constraints to remove nodes. The comparison uses
the carried state to price what remains.

The status is as stated in the introduction, and the build was in progress. The state laws, the three-part price and
the plan comparison are **built and tested**. The first controller, with its load share, its soft-limit gate and its
slot reserve, has been removed from the source, once the new controller had passed its acceptance. The Captain's
headroom is now taken from measured strain against its tolerance, and a sentinel probe reads each node's slowdown
whatever the source of its load (tasks 12.7 and 12.8, built). The controller's round and its failures are recorded
(12.9), the round feeds its trace, its policy and its reserve (12.10), and the developmental loop runs live in the
service once per status round of the acting seat, with the headroom's lower end measured (12.11). The deficit's carry
across a seat transfer is built (12.15, hash pending), and the live copy check is not observed. The certified band is
built in `dynamics/bands.py` through `squishos.observe` (13.9), with the forecast horizon and the re-decision cadence
(13.10), the residual's proxy routing (13.11) and the anchor spacing (13.12). The live controller was observed on the
real nodes (10.6, hash pending). Before a bounded synthetic load, the workstation's headroom was measured as a strain
interval. The load took its slowdown to between 1.4 and 40 and its headroom to zero. The deficit rose, and it drained
to zero within one round of the load's end. Not observed were the stream-only rise of the deficit and the offload by
the stream-switching law, whose function `switch_verdict` has no caller in the source, and the headroom while an
admission was held. A seat transfer through the test switch was run twice. The first had a deficit of zero on both
sides. The second did not carry the deficit, and the task was reopened. The live profiling of the five nodes (10.1)
was run, and the sweep for the swap knee failed on all five. The later run (10.1b, pending) recorded a knee on the Air
only. The live observation of the developmental loop, task 10.7, is open, and so is task 12.16, which would have the
stream-switching law route one-off streams. Wear is read as unknown: for every node but the laptop by the
specification's own rule, and for the laptop because no matched pair of settled measurements exists to read it from.

### 2.4 Laws, Not Lookups: Ephemeris and Kami

An ephemeris is a table of where a planet will be, and each sighting of the planet re-grounds the table (OBJ, §1.4).
Ephemeris, the project, is a surrogate for chaotic conservative dynamical systems whose output carries a certificate
on the shape of its error. Its testbed is the three-body problem, and it claims no solution of that problem. It claims
an answer to a practical question, how much computation buys a useful, bounded-error answer. Its substrate is a
symplectic architecture with the law wired in and a thin learned part over a physics-native representation: a single
shared pairwise potential of about 4.4 thousand parameters, so that representation is done by the law and the model
stays small. It operates by re-anchoring. "In use, re-anchor from current observation (t = 0 = now) rather than
integrating from a frozen past IC," that is, from a past initial condition, which keeps the deployed model inside the
regime where it was calibrated.

What makes Ephemeris a regulator's instrument is its certificate. Conformal calibration needs labels, and it gets them
once, at build, from a strategic set of oracle queries, then freezes them. In use "it queries no oracle": a conserved
quantity of the system, the conservation residual, is zero on the true trajectory, so any nonzero value bounds the
model's own error. That is a free, per-step, oracle-free self-measurement. The model then derives, from its own bound
and a tolerance it is handed, the schedule on which it must re-anchor, which the project writes as "self-certification
→ self-control." Where the law itself is about to fail, at an impending close approach of two bodies, a regime gate
takes over. The gate is a rule that forbids a state outright and so acts as a veto, a censor in the sense OBJ takes
from Minsky. It hands those stretches to the oracle or to a regularized integrator and returns control to the
surrogate on the smooth drift between encounters. The gate is a hard veto and not a soft penalty, and the project
measures what it buys on the three-body testbed. The results are measured on the three-body problem alone, and the
project states what it does not claim, including transfer to dissipative chaos. Its certificate is conformal: a band
calibrated on labelled cases, stated to cover the true value in at least a stated fraction of cases on average, which
is marginal coverage. That is not a guarantee over a path: the measured chance that the error stays under tolerance
until the next re-anchor is lower than the marginal coverage, and the project says so.

The clearinghouse takes the pattern and leaves the learning. In its specification nothing is trained and nothing is
fitted. The balance laws are wired in, and the one measured part is a table of each node's response by task, batch
size, concurrency, residency and regime, held with ranges. Its free residual is the one named in The Question: the
predicted remaining work against the worker-reported remaining work at the next round. Such a residual is not a bound
on error, since distinct trajectories can share an invariant, and the specification keeps Ephemeris's claim for
Ephemeris's own system and does not make it its own position. A built counterpart of Ephemeris's self-control exists
in the clearinghouse, without claiming Ephemeris's certificate. The certified band is built (13.9). `forecast_horizon`
is the longest lead before the first lead whose band width exceeds the margin, and `redecide_after_s` is the horizon
less the lead reached, never below zero (13.10). The residual's proxy routing uses Ephemeris's bar of 0.2 through
`observe.proxy_verdict` (13.11).

Kami extends the pattern to the machine itself. Its principle is that wear is physics and not noise: a computer is to
be modeled as a physical representation of the laws of physics and thermodynamics, as Ephemeris models its system, and
where it degrades, that shows up as a computable element and not as noise. Dust in the fins and drying paste are slow
variables with their own dynamics, the user's work is a forcing term, and an instrument has dynamics of its own.
Kami's claim map gives each principle its standing, and for wear it is the lowest. Wear as a state is designed and not
yet measured, and no law has yet been identified from real data. The reading carries over to the controller as a state
that is kept and a number that is refused where the record cannot support it.

The brain works only if each regulator in it knows what it holds, and the measure of that is not in the field of §1,
nor in the equations above. The account takes it from a paper written for another purpose.

## 3. The Missing Element: Specification Complexity

A test suite passes. It says that the program does what the tests ask, and it says nothing of what else the program
might do and still pass. Detective, a tool that pins the behavior of one function at a time, makes the second question
concrete. It changes the function in small lawful ways, each change a mutant, and it runs the tests against each. A
test that fails on a mutant kills it. A mutant that no test kills survives, and a survivor is a different program that
the suite cannot tell from the original. Apart from the few that are genuinely equivalent to the original, every other
survivor is a live mechanism by which a bug enters the code. The Specification Complexity paper states the same thing
in its own terms. A surviving mutant "is, in precise terms, a *behavioral degree of freedom* that the program's
structure leaves unconstrained," and the set of all survivors is "a map of exactly those dimensions along which the
program's behavior is unspecified."

We call the number of tests needed to leave no survivor the **specification complexity** of the program, and SC
defines it. The thesis of this chapter is that this quantity is the missing element of cybernetics. The articulation
is the chapter's, and §3.4 states the conditions under which the measure carries to a regulator. This section first
states the quantity in the setting of its own paper, and §3.5 then says why.

### 3.1 The Definition and Its Setting

Fix a mutation system. It has a type $D$ of inputs, a type $R$ of outputs, a semantic function $\mathrm{sem}$ that
gives the output of a program on an input, and a mutation operator $\mu$ that generates for each program $P$ a finite
set $\mathrm{Mut}_\mu(P)$ of syntactic variants. A test $t$ kills a mutant $m$ with respect to $P$ if $\mathrm{sem}(P,
t.\mathrm{input}) \neq \mathrm{sem}(m, t.\mathrm{input})$. Two programs are truly equivalent, written $P_1 \equiv
P_2$, if they agree on every input. The non-equivalent mutants of $P$ are those that are not equivalent to it,
$\mathrm{Mut}_\mu^{\neq}(P)$. A suite $T$ achieves specification completeness, $\mathrm{SC} = 1$, if it kills every
one of them. The specification complexity is then
$$\sigma(P, \mu) = \min\{\,|T| : T \text{ achieves SC} = 1 \text{ for } P \text{ under } \mu\,\} \qquad \text{(SC, Definition 2.1).}$$
A test is a labeled example that separates the target from a rival, and the quantity counts the fewest separations
that leave no rival standing.

The setting carries the conditions. Throughout, $\mu$ is a fixed mutation policy, and every equivalence is with
respect to the class that $\mu$ induces and to an oracle that returns exact outputs. For finite domains with decidable
equality, $\sigma(P, \mu) \le \lvert \mathrm{Mut}_\mu^{\neq}(P) \rvert$, since one test per non-equivalent mutant
always suffices (SC, Theorem 2.2). The paper stresses what the quantity is a property of. The mutation score belongs
to a test suite. $\sigma$ belongs to the program under the policy, and "measures how many independent constraints are
needed to pin down the program's computational identity — how hard the program is to specify, not how good a
particular test suite is."

It does not claim that $\mu$ is canonical. A coarser policy gives a lower $\sigma$ and a finer policy a higher one, as
circuit complexity depends on the gate basis, and the paper provides no canonical choice. It states that no robustness
theorem across policies exists and names proving or disproving one as "the central open problem of the framework." The
quantity is relative to the rivals admitted, and the account's use of it inherits that relativity.

The paper states that all its results are formalized in about ten thousand lines of Lean 4, that an AI theorem prover
translated the author's informal proofs into Lean, and that the checker, and not the translation, is what is trusted.
Where the chapter writes "proved" for an SC result it means formalized in that sense. A small case, constructed here
and built to show the counting, carries the definition into the account's own territory. Suppose a regulator sheds
work from a node when the node's strain, the slowdown of its work against its unloaded baseline measured in percent,
in steps of ten, reaches 50, so that the function is "shed if and only if the strain is at least 50." Let the strain
take the eleven values $0, 10, \dots, 100$. Let the mutation policy move the threshold to any of the twelve values $0,
10, \dots, 110$, the last meaning never to shed. That gives eleven rivals besides the program, every one of them a
different function on the eleven inputs. A test is an input, and it kills a rival exactly when the rival and the
program answer differently there. The input 40 is answered "keep" by the program and "shed" by every rival with a
threshold of 40 or less, so it kills five rivals. The input 50 is answered "shed" by the program and "keep" by every
rival with a threshold above 50, so it kills six. No single input kills all eleven, since an input below 50 separates
the program only from thresholds at or below it and an input at or above 50 only from thresholds above it. So $\sigma
= 2$, and the two tests that settle it are the inputs on either side of the boundary.

The same case shows what a survivor is. After the single test at 50, six rivals are dead and five survive: the
thresholds from 0 to 40. They name what the suite leaves open, which is whether the regulator should shed at a strain
of 30 or of 40. A regulator whose behavior had been checked only at 50 would pass, and the five survivors would be the
unexamined behaviors that it passes with. The count is exact for this policy, and the policy does not name the error
of the load case in The Question. A rival that read load in place of strain is not a threshold move, and no test on
strain separates it. The error of the load-300 controller lies outside any $\mu$ that only moves thresholds, and a
policy that is to catch it has to include mutants that change which observable the function reads. This is the
relativity to $\mu$ of the previous paragraph, seen from the regulator.

### 3.2 What Sets It Apart

The paper separates $\sigma$ from the two measures it might be mistaken for. Kolmogorov complexity measures how short
a description of the program can be, and computational complexity how costly it is to run. The two do not fix $\sigma$
and are not fixed by it. There exist programs with $K(P) = O(\log n)$ and $\sigma(P, \mu) = \Omega(2^n/n)$, short to
write and expensive to distinguish from their mutants, as a pseudorandom function is. Other programs have $K(P) =
\Omega(2^n)$ and $\sigma(P, \mu) \le 1$, long to write and identified by one test, as a lookup table with a single
distinguishing input is (SC, Theorem 2.4, proved in Lean). A program can be easy to compute and hard to specify, or
the reverse. The paper gives the two witnesses in a sentence each, and we state them as it does. The paper's gloss is
that what $\sigma$ counts is how much of a program's information is externally observable through testing.

The paper places $\sigma$ among the complexity measures of Blum's axioms. They require that the measure be defined on
every input and that it be decidable whether it exceeds a given bound. For mutation systems over finite domains both
hold (SC, Theorem 2.5, proved in Lean), and the paper says plainly that the finite case is easy: "any function from
finite sets to $\mathbb{N}$ with a decidable graph trivially satisfies weak versions of Blum's axioms." The
substantive case extends $\sigma$ to partial programs over infinite domains. There, the decidability proof needs an
obstruction package, a finite certificate that no suite of a given size achieves $\mathrm{SC} = 1$, which "isolates
the combinatorial content of the undecidability barrier." The paper reports that construction as formalized in Lean
and does not display its statement among its numbered theorems. What the placement buys, in the paper's words, is that
"how hard is this program to specify?" becomes a well-posed complexity question in the sense of "how long does this
program take to run?"

Representation independence is the third result. If two programs are equivalent and there is a map from the mutants of
the first to equivalent mutants of the second, then $\sigma(P_1, \mu) \le \sigma(P_2, \mu)$ (SC, Theorem 2.3, proved
in Lean). The number is the same in both manuscripts, and it is the one SW cites. The paper reads this as saying that
$\sigma$ is a property of the computation and not of its syntax, up to the structure of the mutation operator. It then
adds in §4.5 that $\sigma$ depends on the codeword and not only on the message: two programs that compute the same
function can differ in $\sigma$, because the mutation operator acts on syntax. We state the theorem as an inequality
in one direction, as the paper states it.

### 3.3 The Five-Field Identification

The result the paper calls central is that $\sigma$ is one quantity seen in several fields. For programs over finite
domains with faithful oracles, $\sigma(P, \mu)$ equals the teaching dimension of the program's equivalence class in
the concept space that $\mu$ induces (SC, Theorem 4.2, which is Theorem 2.7). The teaching dimension is the size of a
smallest set of labeled examples that identifies a target among the concepts of its class (Goldman and Mathias, 1996).
A test that kills a mutant is a labeled example that separates the target from it, and a smallest suite achieving
$\mathrm{SC} = 1$ is a smallest teaching set. The paper reads the other edges in the same way. Greedy mutation testing
is an Angluin-style exact learner whose query complexity equals $\sigma$ "up to the set cover logarithmic factor"
(Theorem 4.3), so this edge is not an exact equality. $\sigma$ is the query complexity of identity testing under the
mutation-induced distance (Theorem 4.4). It is the local testability parameter when programs are codewords and
mutations are errors (Theorem 4.5). It is also the parameter of membership in a class SpecP of programs whose $\sigma$
is polynomial in the size of the domain, a class defined by a verification condition and not a computational one
(Theorem 4.6).

The paper's own claim is stated with its condition: "These identifications are equalities, not analogies... (We
emphasize: this transfer is exact for finite-domain programs with faithful oracles. Whether it extends to broader
settings is an open question.)" The abstract and the section list the five slightly differently, certificate size in
one and exact-learning query complexity in the other, and the theorems of §4 are those named above. The paper also
asserts that $\sigma$ is "a formal measure of exactly that gap" between statistical and exact learning. Whether this
extends to a formal reduction to exact learning in the sense of György and colleagues is the conjecture the paper says
it does not claim to have established. The account keeps both statuses.

Two further results govern how a specification settles, and §4 uses both. Under the greedy choice of tests, the
survivor count satisfies $\lvert S_i \rvert \le \lvert S_0 \rvert\,(1 - 1/\sigma)^i$ (Theorem 3.2, proved in Lean),
and the greedy suite has at most $\sigma \cdot H(\lvert S_0 \rvert)$ tests, with $H$ the harmonic number (Theorem 3.3,
proved). The bulk-to-tail transition says that there is a critical step $i^*$ before which every test kills at least
two survivors. It also says that $i^* \le \lvert S_0 \rvert - \sigma(P,\mu)$ provided $\lvert S_0 \rvert \ge
2\sigma(P, \mu)$ (Theorem 3.4, proved in Lean; the same number in both manuscripts). The paper's reading of it is
labelled as a reading. In the bulk, tests kill correlated clusters of mutants, which the paper reads as statistical
learning. In the tail, each survivor needs a test of its own, which is exact identification. The last mutants are
expensive "not because the tester lacks ingenuity, but because the problem has changed character." The chapter *The
Story of Stories* gave this reading as an interpretation, and we do the same. In the constructed case above the
transition never occurs: with one test killing six rivals and one killing five, both steps are bulk.

The paper also names the survivor count a Lyapunov function of the specification process: it is nonnegative,
nonincreasing along a trajectory of tests, and zero if and only if the specification is complete. It states this "as a
remark rather than a theorem because it follows directly from the definitions; its value is terminological." We use it
only in that form: the survivor count falls as tests are added, and reaches zero when nothing is left to separate.

Wesker, the tool that spends a test budget on behavioral dimensions and not on phrasings of mutants, uses a bound that
the SC paper does not contain: a greedy choice of mutants by marginal coverage retains $1 - 1/e$ of the best possible
coverage. Wesker reports that bound as machine-checked in Lean. It is Wesker's statement, and the SC paper uses
neither this bound nor any word of control, regulation or feedback.

### 3.4 Carrying the Measure to a Regulator

The account here reads the regulator's model as a set of programs, and its use of $\sigma$ there is a transport, whose
conditions we state before the thesis it serves. The project's invariant is that every decision in the clearinghouse
is a pure function over strings, booleans, integers, lists and dictionaries, returning a named string code and never a
bare boolean where two outcomes mean different things. Each is also to be pinned by Detective: run against its mutants
until no killable survivor is left. The invariant requires the pinning. At present one function, `adopt_plan`, is
certified, and the remaining Detective pins are deferred to a catch-up run. A decision with fixed inputs and outputs
can be identified by tests, which is the reason for the invariant. The model is then, in the sense that matters here,
the decision functions with the table of measured responses they read. A decision function is a program in SC's
setting once its inputs are finite or a mutation policy fixes them, as the constructed case of §3.1 fixes eleven
strain values. The inputs of these functions are not finite in general. Where the domain is finite or a policy is
fixed, SC's finite-domain results apply. The paper's infinite-domain construction, the obstruction package, gives a
finite certificate that no suite of a given size achieves SC = 1. It does not give $\sigma$ for a continuous plant,
and we do not claim that $\sigma$ measures one. For such a plant the regulator holds decision functions and measured
tables, and $\sigma$ counts how far the functions are pinned. What the pinned functions say of the plant is carried by
the measured tables and the free residual of §2.4.

### 3.5 The Thesis

The thesis of the chapter is that specification complexity is a core missing element that makes cybernetics a more
effective and workable system. The articulation below is this chapter's, with the conditions of §3.1 and §3.4.

A good regulator must be a model of what it regulates (Conant and Ashby, 1970), and requisite variety says how much
variety the model must be able to meet (Ashby, 1956). Neither says how many distinguishing observations pin the model
against the lawful models that could stand in its place. $\sigma$ says it, for a model that is a set of programs under
a policy that names the rivals. A survivor of the regulator's suite is a lawful rival that its observations have not
excluded. Where a survivor remains, the regulator cannot say whether its model or the rival is the right one, and the
survivors name exactly what the regulator does not yet know of itself. Where none remains, no observation within the
policy separates the regulator's model from a rival it cares about. Requisite variety fixes how much variety the
regulator must be able to meet. $\sigma$ fixes how many observations pin its model among the rivals, and which rivals
are left.

### 3.6 Detective's Discipline Is Regulation-Shaped

The discipline Detective keeps in running this measure is one a regulator needs, and it is built. A survivor that no
input distinguishes is not called equivalent. It is left, labelled unproven-equivalent, because whether it is truly
equivalent is undecidable, and the engine does not claim what it cannot establish. A failed search proves nothing, and
an undistinguished survivor stays unproven until a later input separates it. A mutant detected by a crash proves that
the code ran differently and says nothing of what it computes, so it never counts toward the specification. A function
that reads the wall clock is refused outright. When the run cannot be trusted, the numbers are withheld. Every verdict
is measured against a versioned universe of operators, and "complete" means complete in that universe and nothing
wider. The exit codes are epistemic: 0 for clean, 1 for a measured gap or a refusal, 2 for a world that is wrong, 3
for a measurement that cannot be trusted. And the tool prints the command to run next.

Each of these is a way of keeping a third answer beside yes and no on the regulator's own sentences (OBJ, §1.12): that
a thing is known, that it is known not to be so, and that it is not yet known. A regulator that reported "complete"
for a model it had pinned against thresholds only would have made the mistake of §3.1. A regulator that reports the
universe in which it is complete has stated what it holds.

$\sigma$ measures how far a model is pinned. Second-order regulation turns that measure on the regulator itself.

## 4. Second-Order Regulation: the Observer, the Second Loop and the Guard

One of the fleet's five machines, the Air, a MacBook Air laptop, stayed awake for about ten hours with its lid closed.
It was very likely held up by the fleet's own probes over ssh. A probe is a reading, and the reading may have been an
action on the thing it read. The design therefore requires that probing let an idle node fall asleep, provided it can
be woken as needed. The regulator had been part of its own plant without a place for itself in its model.

We take second-order regulation in the sense defined in §1.3, the system observing and regulating its own regulation.
This section states the measure that applies at this order, the observer that is inside the loop, the second loop, and
the guard that joins them. §5 and §6 state how the regulation is carried out.

### 4.1 The Measure at Second Order

The measure of §3 applies to the regulator's own model, and there it does what §3.5 said. The survivors of the
regulator's suite name what it does not know of itself. The learning theory of SSL states the same thing for the
readings of a text, in a form the account uses here.

SSL's setting is the readings of a text. For a text $T$, the reader enumerates a neighborhood $N(T)$ of candidate
readings and writes $H(N) = \log_2 \lvert \text{surviving candidate readings} \rvert$ for the uncertainty that remains
among those consistent with what has been fixed. The semantic teaching dimension of a reading $m$,
$\sigma_{\mathrm{sem}}(m)$, is the least number of context constraints $S$ such that the readings consistent with $S$
are exactly $\{m\}$. The semantic teaching dimension of the text, $\sigma_{\mathrm{sem}}(T)$, is the largest of these
over the readings of $T$: the worst-case least evidence to resolve any admissible reading. SSL ports the nouns of SC
to this setting, program identity to a text's meaning, a surviving mutant to a candidate reading that the naive read
leaves open, a killing test to the constraint that fixes a reading, and it labels the port as asserted. It says that
the homology is argued and not re-proved in conceptual space.

SSL also states a controller. Understanding, in its design, runs in two directions, and the top-down direction is a
controller that sets priors on sub-readings. The design risk it names is that a controller can make every sub-read
confirm its own story. The design law is a falsifiability constraint: $\sigma_{\mathrm{sem}}(T \mid \text{controller})
> 0$, so that the controller leaves a reading that its own frame does not already settle. A degenerate controller
reveals nothing and cannot certify identification. The formal core is proved in Lean as
`self_confirming_cannot_certify`. It is strengthened by `falsifiability_pivot`, which says that for a strictly
positive joint distribution $p$ on a finite product $M \times D$, the mutual information $\sum_{m,d}
p(m,d)\log\frac{p(m,d)}{p_M(m)\,p_D(d)}$ is greater than zero if and only if some $m, d$ have $p(m,d) \ne
p_M(m)\,p_D(d)$. SSL reads this as the answer channel being non-degenerate. SSL reports three reductions of the guard
to this pivot, among them that $\sigma_{\mathrm{sem}} > 0$ coincides with positive expected information gain, and it
states those reductions without formalizing them separately. A small test found the prediction to hold. Four
narratives driven by agents resolved with $\sigma_{\mathrm{sem}} > 0$, and three impersonal processes collapsed to
zero, and the paper marks the sample as small.

The account here reads the constraint, carried to the regulator, in this way. A controller whose every observation
confirms the model it already holds has $\sigma$ of the model against its rivals unchanged by those observations, and
cannot certify its model. For the fleet it means that an estimate formed from what the controller itself did cannot
separate its model from a rival. The measure must also balance, and the account here reads the balance as two
quantities kept apart. The survivors of $\sigma$ are rival models of the plant, and the regulator drives them toward
zero. The retained-plurality floor is over other sets, the lawful readings of a text in SSL and the shares of nodes in
the fleet, and the controller keeps it above one: SSL asks that more than one rival reading survive. Pinning the model
and retaining plurality are different pressures on different sets, and §5 and §6 show the two at work. Significance
decides which observations may teach, and coherence decides what may be concluded from them. The fleet builds the
floor as a law named A-PLURAL. The loop that revises caps for a node's slots works on the cap of one size class and is
never allowed to remove a node's share. A node that a finding would ban is specialized, and its share survives.

The measure therefore does two jobs at second order. It counts what the regulator has not pinned, and it names what
the regulator must not prune to pin it faster.

### 4.2 The Observer Inside the Loop

The Air's wakefulness is a small instance of a general condition. An observer inside a system changes it, and a
regulator that ignores the change has a model that is wrong in a systematic way. There are two things to do about
this, and the account does both.

The first is to model the observer as a part of the plant. Kami, the project that treats a machine as a physical
object with its own dynamics, holds that every sensor is a node: an instrument is part of the system and has dynamics
of its own. Its self-checks are conservation-style identities, each of which reads *holds*, *violated* or *unknown*,
and a violated identity means an instrument that is lying. It carries an observer instrument that records the kernel
log's refusal rate and kami's own cost. The reading is made inside the loop, and what it costs is read with it. The
principle for the machine is the one of §2.4, that wear is a state and the user's work a forcing term, and it extends
to the instruments that watch.

The second is to refuse the contaminated estimate. Two faults found in another build's read pool bear on the fleet's
control loops. One was a learned estimate that included the controller's own poll lag, which inflated the next poll,
so that remote reads done in 23 to 120 seconds were noticed at 442 to 768. The other was a load guard on swap in use,
a stock, where paging, a flow, was meant, which cut an idle node and made its slots oscillate. An audit read the code
of the fleet without running anything. It found the second fault absent from the fleet's built code, and the magnitude
of the lag in the fleet unknown. It derived the first algebraically. With $W$ the expected work of a batch, $O$ the
controller's estimate of its overhead, $L$ the true launch time and $F$ the fetch cost, the estimate updates as $O' =
0.7\,O + F - 0.3\,W$. This amplifies the fetch cost about three times where batches are short and results large. The
result is a derivation, not a measurement. The audit also found a trap in the specification as written, in which a
loop would regulate the fleet against itself, and a confirmation by per-slot seconds per unit, which fall by
construction when a cap is cut. The design treats the operator's own work like any other computing task, with no
special priority. The fixes to the faults it found are items of the clearinghouse's change on feedback-loop faults,
built and tested; no live run of them is recorded.

A controller that includes itself in its estimates, without a place for itself in the model, reads its own effect as a
fact about the plant. A controller that models the cost of its observing, and that confirms only from signals its
actions did not make, can use what it observes, which is the guard of §4.4.

### 4.3 The Second Loop

Ashby's second loop searches. When an essential variable leaves its bounds, the Homeostat steps to a new setting, in
effect at random, and acts until the variable returns (§1.1). In the developmental reading the second loop acts on the
control structure, and the clearinghouse was first specified without it. The specified dynamics of §2.3 were a
homeostatic loop: they admitted work against observed queues and headroom, and nothing in them changed the way they
admitted. The controller as specified was homeostatic where the design calls for a developmental loop. The source of
the missing loop is the third axiom of §2.2 and the idea of ultrastability. A second loop must therefore change the
controller's own parameters on the acceleration of the deficit.

The loop that results realizes the axiom for a deficit that is measured. The acceleration of a quantity $x$ over three
anchors at times $t_0 < t_1 < t_2$ is the three-point second difference
$$\mathcal{A}[x] = \frac{2}{t_2 - t_0}\left[\frac{x_2 - x_1}{t_2 - t_1} - \frac{x_1 - x_0}{t_1 - t_0}\right],$$
which equals $(x_2 - 2x_1 + x_0)/L^2$ at equal spacing $L$. It is applied to the deficit $D_C$ of §2.3 and separately
to each independent progress residual. The axiom named a threshold, and the specification replaces it with a
measurement: the loop fires only when the lower bound of the acceleration range exceeds the nuisance band, the
ordinary curvature seen in matched repeat runs at the same spacing. It also requires that the latest deficit rate be
reliably positive. There is no fixed $\theta$. Where three comparable anchors do not exist, the loop has no input and
abstains. The spacing is the shortest that covers the telemetry refresh and the reporting delay and that follows a
placement change long enough to have affected measured service, with three anchors in one comparable regime. The same
requirement states a further rule, that the anchors' pairings span two lengths, because a steady drift grows with the
span and a random wander with its square root, and that rule is built (13.12): `anchor_pairing_code` is
`pairing_two_lengths` when the span to the third anchor is at least twice the span to the second, and
`read_acceleration` reads the most recent triple whose pairing is `pairing_two_lengths`, so that a trace of one-length
pairings abstains. OBJ separates drift from wander by the same arithmetic in its running instance (§1.4). The account
here notes the correspondence and claims for the specification only what its text says.

What the loop changes is a finite menu, one causal part at a time: the breakpoints and prices of the reserve cost, a
default share, the response tolerance, or a relation that the closure uses. A change is a trial, run on new admissions
only, through the measured delay between placement and service plus three anchors. It is compared with the incumbent
on a common witness set under the same disturbances, with acceptance observables that are fixed and independent of the
candidate's own price curve. The specification states the rule in a sentence: a policy never wins by changing the
score that judges it. A failed trial is quarantined for the same evidence, and the loop dwells through the observed
response delay before it tries again. Its stability claim is conditional and finite: it rules out one source of
controller-induced oscillation, and it does not prove that delayed placements stabilise every workload.

The loop's write power is classified. It may write prices, breakpoints, the tolerance, shares, forecast relations and
routes. It may not promote a role to an active default, declare a role or a resident, or change the seats or the trust
edges, and those need the operator. It may not write the reserve $h_*$, the interlocks, the exclusions or the no-wake
rule. The reason for the first of these is the one the specification states: the loop cannot resolve a contradiction
by lowering the reference against which it detected it. The reason for the role and seat classes is a commitment of
the design. The shape of the setup, who sits in which seat and what trust edges exist, is the operator's to set once
the operator has established what the universe is, and the loop takes over within it. That the loop may not write the
interlocks, the exclusions or the no-wake rule follows from the same commitment.

Two second loops exist in the clearinghouse, and we name them apart. One revises the caps on a node's slots from
measured findings, and writes only those caps. The other revises the policy of §2.3 on the acceleration of the
deficit. Both are built and tested. The second runs live in the service, once per status round of the acting seat
(12.11), and the task for its live observation, 10.7, is open.

### 4.4 The Guard, the Join

The guard states what a second loop may learn from. It is stated in OBJ in the form of a memory that is taught by a
teacher's calls, and it applies unchanged to a controller taught by its own measurements. Let $X$ be the truth about a
candidate, $Y$ the reading of it, $K$ the memory, and $R = g(K, Y)$ the answer the memory routes the candidate to.
Since $R$ is computed from $K$ and $Y$,
$$I(X;\, K, Y, R) = I(X;\, K, Y),$$
and nothing computed from the memory and the candidate says more about the truth than they already do. The same holds
of a call $T$ that is itself computed from the memory and the candidate:
$$I(X;\, T \mid K, Y) = 0.$$
What decides whether a call teaches is its provenance and never its label. A call already folded into the memory is
not counted again, and a call that echoes the system's own answers teaches nothing. We call the principle **the
guard**: only a signal independent of the memory can teach it (OBJ, §1.14). It is the data-processing inequality read
as a rule for learning, and the reader may take it as an application of the argument of §1.2 of OBJ, that processing
can lose information about a source and never gain it.

SW states a stronger form of the same rule and places it in the mathematics of the account. In its extension from a
single read to a corpus, the guard is "load-bearing on the MATH, not only on the ethics." A rule confirmed by the
engine's own derivations reduces the quantity being measured by construction while carrying no information, "the
descent would look fast and mean nothing." Without the guard, "the extension's central quantity is not merely unsafe;
it is undefined." That extension is labelled design and conjecture in SW. Its guard is built in code: a derived fact
counts as anticipated only when its corroboration key lies among the keys of the stated spine of the original reads,
so that the engine cannot confirm from its own output. SW states that the memory's guard and SSL's falsifiability
constraint are the same object, and the machine-checked half of that identification is SSL's
`self_confirming_cannot_certify`.

The guard is the join of the two senses of second order. The observer in the loop gives the regulator readings that
its own actions may have made. The second loop acts on the regulator from those readings. If the second loop learned
from a reading that the first loop's action produced, it would confirm itself: the Air's wakefulness would be read as
an idle node that is busy, and the poll lag would be read as a slow node. The guard says what the second loop may take
as evidence, which is a signal independent of what it is correcting. Second-order regulation is workable when the
observer's readings are admitted under the guard.

The clearinghouse builds the guard in its own forms. A confirmation by measurement never counts the controller's own
prediction, and per-slot seconds never confirm a cut, since they fall by construction when a cap is cut and the audit
named that. The free residual of §2.4, the predicted remaining work against the worker-reported remaining work at the
next round, is an independent observation, and a residual recomputed from the same events is only a bookkeeping check.
The clearinghouse also has a built counterpart of Ephemeris's self-control, the forecast horizon and the re-decision
cadence taken from the certified band (13.10), which does not claim Ephemeris's certificate. The reserve is never
lowered by the loop. A trial is judged by observables fixed before it is run. These are built and tested, as every
rule cited in this section is; the live observation of the controller (10.6) is described in §2.3.

The guard fixes what may teach. It leaves open which of the admitted observations are worth learning from, and
significance answers that.

## 5. Significance Weighting

Regenesis is a Python port of Winston's Genesis, an engine that reads a story and derives what it implies. It is
deterministic, and every fact it derives names the rule that produced it. Read a long story and it derives a great
many facts, each by a chain of hops through its rules, and the engine's first scoring counted them flat. A clean doom
reached in three hops and a deep, composed reading of a villain's character counted the same. Yet a chain in which
every hop had only one possible next step is long and unremarkable, and a chain in which each hop was one of many that
the rules allowed, and that came out coherent, is the one worth keeping. SW states what that second kind of chain is
worth: "how improbable its N-hop reconstruction chain is by idle coincidence — because *improbable-AND-coherent is the
interesting story*."

We call this quantity **significance**. It is surprise, the information $-\log_2 p$ of an outcome under a model,
turned inward on the engine's own derivations. The clearinghouse takes its method from it, as it takes its treatment
of the machine from kami. This section states the quantity in its own paper's setting, then the three things that
govern it, then what the clearinghouse builds under the name.

### 5.1 Depth Weighted by Branching Freedom

SW states that significance "is **not depth**. It is **depth weighted by the branching freedom the universe
afforded**." Information content depends on the alphabet. A long string from a source of little entropy carries
little, and the same length from a source of high entropy carries much. For a chain of $N$ hops through a rule graph,
the improbability of the chain by idle coincidence has a ceiling and a floor, and SW states them as a bracket. The
ceiling is the improbability of a chain whose every hop is free and every path distinct,
$$\prod_{i=1}^{N} (i \cdot C) = C^N N! \approx (N C)^N,$$
where the last form is SW's own, written there "by Stirling," and $C$ is the maximum out-degree per hop, taken hop by
hop and never as an average, "or the ceiling leaks." The floor is $b^N$, with $b$ the mean out-degree, and the true
improbability lives in $[\,b^N,\; C^N N!\,]$. Which it is, the paper says, is read off the real rule graph and never
asserted. Correlation in the graph can only shrink the effective independent choices, walking the ceiling down toward
the floor as depth grows. The number is emitted in log space, with an error bar equal to the bracket's width, "which
grows with N": the estimate is worst exactly where it is load-bearing, and the honest output carries that and never a
point value.

The ranking that SW delivers is not the bracket. It is `chain_significance`, a path-local weight, $\sum
\log(\text{out-degree})$ over the branching that a fact's chain actually navigated, which localizes the universe's
$b$, so that $b < 1$ globally does not flatten a real chain rooted at a high-branching hub. OBJ states a chain's
significance in its own setting, for a chain whose hops are each taken by chance among the branches the graph allows:
$-\log_2 \prod_i 1/b_i = \sum_i \log_2 b_i$, with $b_i$ the number of branches open at the $i$-th hop. A chain every
hop of which was forced, each $b_i = 1$, has significance zero however long it is. The account here reads OBJ's sum as
of the kind SW's path-local weight computes, and keeps the bracket and the sum as two quantities. Significance is a
ranking, read off the finished derivation, and it suppresses nothing. SW says that it is "a post-pass LENS on the
finished closure, never a firing gate." It also licenses nothing: what a reading may assert is set by the warrant of
the rules it used, however surprising its chain (OBJ, §1.7 and §1.10).

SW reports a measurement that shows what the bracket says of a particular library. On five pulls of Regenesis's rule
library the mean out-degree was $b \approx 0.46$ to $0.56$ against a maximum of $C = 9$ to $12$. That means that most
derivable states are terminal, states such as dead or doomed that do not chain further, so that $b^N$ shrinks with
depth and a deeper chain scored as less significant. This is SW's depth paradox, which $\kappa$ resolves (§5.2). "This
is correct — in a low-branching, high-re-convergence universe a deep chain was nearly *forced*, so it is not
surprising." The weight is a joint diagnostic of the read and of the library's compositional richness, "and it
correctly abstains from manufacturing significance a shallow library does not have." That is measured, and it holds
only while the rule set is closed. Where the engine induces rules as it reads, the set is open, and SW says that
opening it turns the layer from a passive ranking into a selection pressure toward long chains.

### 5.2 $\kappa$, and the Chain That Is a Compression

A deep chain can be significant because it is improbable or because it is a rule in disguise, and SW separates them
with a second quantity. The depth paradox, as SW states it, is that with $b < 1$ a deeper chain scores as less
significant (§5.1). The resolution takes the measured discount to be $\kappa$, the marginal coverage of the chain,
which SSL defines in its own setting. For a set $S$ of told facts, SSL writes $\kappa(v \mid S) = \lvert
\mathrm{cover}(v) \setminus \mathrm{cover}(S) \rvert$, the number of readings a further fact resolves beyond those the
told facts already resolve, read through the IS-A neighborhood of the encoding that enumerates readings. Since the
coverage $f(S) = \lvert \bigcup_{v \in S} \mathrm{cover}(v) \rvert$ is monotone and submodular, $\kappa$ is antitone
as facts accrue, and a greedy choice of the highest $\kappa$ is within $1 - 1/e$ of the best choice (Nemhauser, Wolsey
and Fisher, 1978). SSL states `coverage_submodular`, `marginal_antitone` and `greedy_coverage_bound` as
machine-checked. SW notes that they rest on coverage over a fixed ground structure. The account here reads the Lean
file of the last as taking the greedy contraction as a hypothesis, which SSL does not state. Submodularity is
diminishing returns: a fact adds less coverage the more has already been told. The IS-A neighborhood is the graph of
what is a kind of what.

SW's use is the following. A deep chain of high $\kappa$ is a compression of the graph, a bulk of readings resolved by
one rule, so it has high significance and is proposed as a rule. A deep chain of low $\kappa$, whose hops are
independent, is in the tail, and it is abstained on and left to be taught. The per-fact fan-in discount is the crude
first form of $\kappa$. What the weight asks of a long chain is whether it is a compression, and the stop for the
induction that proposes rules follows from the same quantity: "Stop when $\kappa \to 0$," which SW calls the natural
halting condition. SW adds that the signal-to-noise of reading is "SPINE-INHERENT, not statistical," where the spine
is the stated facts of a story, as against what the engine derived. Parse junk and generic subjects look like signal
at the level of the chain, so no composition of chains separates them. The noise floor that does is built into the
reading itself, in two tiers: one of closed-class words that are leaked into subject position, and one of open-class
groundedness applied as a pre-pass at the boundary. A measurement of 2026-07-27 shows that the groundedness
prescription holds for narrative and inverts on a software corpus, where it is anti-correlated with agenthood.

SW then states a loop. A significant chain proposes a rule that compresses it, the rule adds an edge to the graph and
$\kappa$ is recomputed, so that the new $\kappa$ re-weights the next read. SW calls this the Socratic loop, and the
account reads it as a second loop in the sense of §4: it changes the structure that the first loop reads from.

### 5.3 Where the Guarantee Breaks

SW's Part II is labelled design and conjecture, and its most careful result is negative. It states what it calls the
honest crux: the guarantee everyone assumes transfers does not, and it breaks at the place where interesting reasoning
lives. SSL's results rest on coverage over a fixed ground structure, with the cover of each node static. In the corpus
loop, promoting a rule adds an edge to the graph from which $\kappa$ is read, so the ground structure is a function of
the chosen set, and submodularity can fail. A rule that bridges two previously separate clusters is the largest jump
in $\kappa$, and it is exactly the behavior that breaks the guarantee. SW constructs a counterexample, and the witness
is then measured on real rule graphs: the graph is fragmented, the borrowed guarantee needs one component, and "It is
not close." The paper says not to ship the promotion ledger citing the greedy bound.

What survives, it says, is monotonicity, and submodularity away from bridges. The conjecture it states in place of the
borrowed bound is a quantitative one: greedy selection of the highest $\kappa$ retains an approximation guarantee that
degrades with the supermodular degree $d$, the number of bridges, and recovers $1 - 1/e$ when $d = 0$. SW states that
greedy guarantee as a conjecture. The Lean bound `bridge_curvature_bound` is proved: the core thesis of the GSE
project records it as proved in Lean, closed on 2026-08-24 and audited on 2026-08-26. SW still lists it as an asserted
target, which is the older label. The Lean statement, in a file of that name in the folder of SSL's proofs, takes the
contraction as a hypothesis and has $d$ as a parameter. The supermodular degree $d$, which counts how far a structure
departs from diminishing returns, is here essentially the number of bridges.

One more result of Part III follows from the same quantity, and it is the reverse of the loop. SW's Part III, designed
in July 2026, runs $\sigma$ in reverse: given the accumulated structure, prune it so that what remains is more
legible. A spine edit is safe to forget exactly when it preserves the significance-weighted closure. The warrant is
borrowed from SC. $\sigma$ is invariant under transformations that preserve the mutation structure (SC, Theorem 2.3,
proved). A constraint is redundant if and only if it contributes zero information gain, which SW cites as "SC Thm
3.11," the March numbering, and which is Theorem 3.12 in the July manuscript. What banks no coverage is what can be
forgotten with proof. SW labels the two theorems proved and inherited, the two Lean targets for forgetting and for
termination asserted, and the claim that consolidation minimizes a specification free energy conjectured, at a tier it
names as not built. The labels are SW's. The code is further along than the labels. Regenesis builds safe forgetting
in its consolidation module, where safe forgetting is a $\sigma$-preserving reduction. The derived facts are split
into signal, which is spine-clean and significance-ranked, and noise, the spine floor. A noise fact is safe to forget
if and only if no signal fact depends on it, that is, if it is not an ancestor of any signal fact in the derivation
DAG. Noise that a signal does depend on is retained. The module only ranks and selects: the forward chain and the
closure are never mutated, and the undo, when a caller applies the forgetting, is `retraction.recompute_retraction`.
The functions `safe_to_forget` and `consolidate` are built and tested, with tests that no signal or ancestor of one is
ever forgotten and that leaked function-word fragments are forgotten on the Stalingrad read.

### 5.4 What the Clearinghouse Builds Under the Name

The clearinghouse takes the mechanics of Regenesis's significance module, and not the paper's quantities, and defines
its own. We state each with its own definition.

The first is the salience of a finding about the fleet's status. Its module defines surprise against the branching the
system had, with a floor: a finding is shown only when a lower bound on its concentration, in bits, passes $\log_2
20$, one chance in twenty. An illustration, constructed here: if a late batch were equally likely to fall at any of
four sizes, six late batches falling at the largest would happen by chance once in $4^6 = 4096$ times, which is twelve
bits. That would pass the floor easily. Two late batches at the largest would be one in sixteen, four bits, and would
not. The code's own definition is its own, and returns a pair of bounds, and the illustration shows only what kind of
quantity it is.

The second is the second loop of the clearinghouse that revises a node's slot caps. A finding proposes a cap change
only above the floor. It is also required that the finding explain at least two readings, which the code calls
`kappa_positive` and which rejects a single reading. This $\kappa$ is a count of readings a finding explains, and it
is not SW's reachable-node coverage. A late batch is one whose seconds per size unit exceed a fitted line by more than
a stated multiple of the median absolute deviation. A cap is confirmed by measurement only when the mean throughput
after the change exceeds the mean before it by at least the expected gain, and per-slot seconds are never an input, by
the audit of §4.2. The clearinghouse's `forget` is a different rule from Regenesis's safe forgetting, and the two are
not merged. It drops a parameter whose finding has not recurred in a set number of runs, `FORGET_AFTER_RUNS`. It is
the clearinghouse's own mapping of the idea and does not check that a closure is preserved, as Regenesis's criterion
does. The loop narrows a node's size-class cap when batches confirmed above a size and were contradicted below it. It
specializes and does not ban, and it keeps a plurality of nodes. These are built and tested; no live run of them is
recorded.

Significance says what to learn from. It does not say what may be concluded, and the next section does.

## 6. Coherence

Five machines, and a job to place. The job needs a capability that two of the machines lack, so they are out. One of
the remaining three is for small batches only by a role that the operator has declared, and the job is large, so it is
out. Another is asleep and cannot be woken, so it is out. What remains is what every one of these facts allows
together, and it is the same set whichever fact is applied first. If a further fact removed the last machine, the
placement would have no admissible node, and the controller would say so and name the facts that removed each one. It
would not pick the least bad.

This is the coherence of the clearinghouse. It is taken from TrialLedger's use of the word, and the controller's
integral, a dynamical equation and not a fitted parameter, is its other root. The word does not name one operator. It
names several, each defined in its own project, and no source defines a single coherence that they share.

The account here reads them as sharing a shape, which is not a theorem of any paper. Each operator licenses a
conclusion only where independent constraints agree, and each names the case where they do not. Agreement is not
counted. It is checked against what each constraint removes. A conclusion that is licensed carries the weakest
standing of the premises it rests on, and a conflict or an absence of support is a named result and never a guess. OBJ
does not use the word. Its operator is concurrence under warrant, with abstention, and it states the same shape. We
take each operator in its own project's terms and do not merge them.

### 6.1 Typed Closure

TrialLedger is a project for reasoning over a clinical case with typed premises, and its second layer is a module
named for coherence. The module defines coherence as the narrowing of coordinate domains by explicitly supplied typed
premises and declared relations. A coordinate's domain begins as every value it can take. A premise narrows it only
where its typed content states the coordinate's value, and silence never narrows. A relation has one of three kinds,
and the kinds are ranked: *strict*, entailed by positive premises and explicit definitions; *default*, assumed until
overruled; and *proposal*, shown separately and never built on. A conclusion has one of three statuses, *known*,
*interpolated* and *proposed*, strongest first. Known is a source fact or a strict conclusion from known premises.
Interpolated rests on a default. A proposal is a candidate to weigh and never a premise.

Closure intersects domains to a fixed point independently of the order of the relations. An empty domain is a named
conflict with the causes that removed its values, and nothing is selected by agreement or vote. Duplicate
representations do not establish independent support. A function `weakest` returns the lowest-ranked of the statuses a
conclusion rests on, so that every conclusion retains its premises, its source and rule versions, and its weakest
support. The code is built, and the layer is fully designed and only partly implemented. The order-independence holds
because intersection is monotone, and the project tests it over a declared set of orderings, not over every order. The
clearinghouse's specification records that TrialLedger's guard, under which a relation applies only while another
domain is non-empty, can make removals order-dependent in a conflicting case.

The clearinghouse takes the form of the module and reads it onto nodes. A premise is a typed record with a coordinate,
which for a job is a node, the values it removes, a relation kind, the facts it needs, an identity, a source, a scope
and a time. It applies when and only when every fact it needs is in the frozen snapshot of the round, and closure
removes values monotonically, so the result is the same for every ordering. Its codes are `coh_resolved`,
`coh_unresolved`, `coh_unnarrowed` and `coh_conflict`, and a placement with a conflict is `certified_none` with its
causes named. Closure removes whole sets of valid nodes outright. The specification states the rule between closure
and dynamics. Closure supplies the feasible action set, and the dynamical loop forecasts those actions and chooses
among them, and a forecast, however good, never reinstates a node the closure removed. The specification does not take
TrialLedger's guard, on that finding, and defines conflict propagation so that order cannot matter. `close_nodes` and
`weakest_status` are built and tested, with all 720 orderings of six premises giving one answer, as task 3.5 records.
The route now puts the role on the job, and the decision line carries, for each removed node, its causes with code,
kind and evidence, and its role and standing (3.2, built). The remainder of 3.2, each admitted node's status, is under
a pending commit. At commit c8ad1a4c a search of the source finds no caller of `close_nodes`.

The five machines above give a case to count, constructed here and stated at the interpolated level, where strict and
default premises are closed together. Each premise names one node, so the capability removes two nodes by two
premises. There are four premises: the capability twice (strict), the large job against the small-batch node
(default), and the sleeping node (strict). They leave one node, and every one of the $4! = 24$ orders gives it. The
node rests on a default, through the removal of the small-batch node, so its status is interpolated and not known: at
the known level, with strict premises only, two nodes remain. A fifth premise, an exclusion of that node (strict),
empties the interpolated domain, and every one of the $5! = 120$ orders gives the same named conflict, which names the
five premises as the causes of the five removals. At the known level the same exclusion leaves one node, known, and no
conflict. The counts are the counts of the premises, checked by listing.

Two limits are in the specification as in the module. Agreement alone assigns nothing, and an unresolved binding or
disagreement stays unresolved and is never filled by a majority. And a premise that a declared relation names as a
default is not made strict by an approval: approval is not logical strictness.

### 6.2 Two-Sign Elimination to a Certified Nothing

Homeostat is a project for reading the coupled mechanism beneath a set of symptoms from the shadow it casts on a prior
web of couplings, and it is named for Ashby's machine because the thing under study is regulation. Its theory defines
coherence in its own terms: a mechanism is coherent when a small, structured set of constraints pins it uniquely, and
that is a property of the mechanism and not of any cohort's frequency table. That is $\sigma$ of §3, applied to a
candidate set, and the theory identifies it as such. The engine does not compute a number called minimum $\sigma$. It
reports the number of steps of its elimination.

Its operator is built. `eliminate_two_sign` takes candidates, positive constraints and negative censors, and drives
the survivor set to one of three ends: a unique survivor, a stuck plurality, or a **certified ⊥**. A positive
constraint may never empty the set. A censor that rules out every remaining survivor is not a failure but a proof of
non-membership. The check for it precedes the check for a resolved answer, so that a censor that rules out the sole
remaining candidate is a ⊥ and never a false resolution. A unique survivor is accepted only if it covers the shadow.
The verdict function adds the distinction of §4: a resolved answer from a controller that is not falsifiable is
DEGENERATE, the case in which $\sigma_{\mathrm{sem}} = 0$. A plural residue gives ASK, if a probe discriminates, and
ABSTAIN otherwise. The project names four honest endings: a ranked set of candidate mechanisms, the next question, a
certified nothing, and an abstention.

The certified nothing is the clearinghouse's `certified_none`, which the specification's `close_nodes` returns as the
placement where no node is left, with its causes. In shape it is an empty set of placements together with the
constraint that killed the last one. It is distinct from an abstention, which is a case of not enough known. A verdict
is certified only when it is a value-kill, a resolved answer or a ⊥, and every observed position is of the verified
tier. A reported datum is a run-kill. It constrains the read and banks nothing toward certification, a distinction
that Detective's survivors keep (§3.6).

Homeostat's convergent-edges operator tallies the distinct networks that witness a coupling, never the event rows, and
gives one of four verdicts: killed, where support and a censor both stand, censor, coupling, or abstain. Its meter is
the coherence the account has met in *The Story of Stories*: $(c - x)/(n + m/2)$, with $c$ the confirmed outcomes, $x$
the contradicted, $n = c + x + s$ the total with the outcomes still standing $s$, and $m = 3$ outcomes. It is the net
confirmation of the Krichevsky and Trofimov predictor. Standing outcomes, the informational zero, dilute the meter
toward zero and never subtract from it. The meter is built, and the optimality core of its regret bound is proved in
Lean, as SSL records it. The meter counts outcomes equally and does not weigh a confirmation by the significance of
the chain that made it, and the previous chapter states that it is not wired to the demotion of a promoted rule. We
state both as limits.

### 6.3 Convergence of Readings, and the Honest Ablation

A second family reads coherence as the convergence of independent estimates. The TriageGeist project, which triages
emergency patients, fused the estimates of several banks of features. Its module gave a confidence boost when the
banks agreed and a penalty when they did not. The adjustment was a step function of the weighted standard deviation of
the banks' estimates, from a boost of 0.25 when the spread was small to a penalty of 0.15 when it was large. The
project drew an analogy to coupled oscillators that synchronize. What happened is plainer. Per-bank phase-deviation
features, built on a Kuramoto-style phase, were benchmarked and removed from the ensemble, and on the regime-split
cross-validation they were inert or negative. The variance-based confidence adjustment stayed. The project has two
objects, and we name both. One is the variance-banded boost in `coherence.py`, which is the adjustment above. The
other is a confidence-weighted order parameter in `feature_engine.py`, stored as `bank_r_total`, and the cases routed
to the language model concentrate at low values of it. Homeostat treats this layer as a confidence-weighted variance
and not a true order parameter, since assuming that coherence carries signal is the same error as assuming that a
statistic does. Homeostat's own quest operator therefore builds the order parameter on phasors, with opposing phases
subtracting and informational zeros diluting, and its ranker's trust in it must be measured and not assumed. These are
built. They show how the account keeps the operator: as a thing to be measured against the metric it serves, and
removed where it does not carry signal.

A third family reads coherence over a trajectory: compute the similarity of a candidate at increasing depths of
decomposition, where correct matches converge and wrong ones diverge. The same operator can be read in time. In a
game-playing system the right plan is not where signals agree now but where their agreement converges across
consecutive moves, and a plan where coherence decreases is diverging, so that the system should replan. The operator
can also be applied in reverse: a reversal of increasing coherence can serve as a signal that a structure is real, as
in the decoding of genomic positions. The coherence trajectory is then deployed in two opposite directions to infer
two opposite facts, and the operator is prior to its applications. We state this as a pattern and do not test it here.

The clearinghouse's deficit has this shape. It is a quantity read over time, and the developmental loop of §4.3 acts
on the trajectory of the deficit and not on its value. What is acted on is whether the deficit's growth is itself
growing.

### 6.4 Global Consistency of Local Constraints

The most general statement sits in the COEC Mathematical Foundations, which states as a theorem (Theorem 10.2) that a
distributed constraint system has a globally consistent solution if and only if the first cohomology $H^1(\mathcal{U},
\mathcal{F}) = 0$. Here $\mathcal{F}$ is the sheaf of local constraint solutions: an assignment, to each local patch
of constraints, of its local solutions, together with how they restrict on overlaps. The proof it gives is one
sentence, that vanishing of the first cohomology is equivalent to the existence of global sections compatible with the
local constraints. The COEC Thesis words the point more cautiously, as a nonzero first cohomology that "could signal"
computational deadlocks or conflicts. The COEC proof roadmap records "Proof 9, Sheaf-cohomology gluing," as fully
proven in Lean by Wayfinder with zero sorry. The status of the global-consistency statement is stated, with proof:
Theorem 10.2 and its one-sentence proof, which is not machine-checked. The Thesis's "could signal" and the roadmap's
Lean proof are context. The Lean proof is of a different statement, the gluing lemma.

OBJ states the operator in its own terms, and it does not use the word. A committee of readings decides by
concurrence: a candidate is taken where the readings that can speak, each read apart, concur, and it stays for the
next round where they disagree or abstain. For the structure's word "one cell" it needs at least two families of
readings and none against, and a family counts once, since the readings of one source are not independent (OBJ,
§1.11). A contract of this kind "looks downward. It asks which violations, of what strength, would bring an assignment
down, never how many signals add up to one."

Closure runs at second order too. The account here reads the developmental loop's write classes as a closure of the
same kind over its own menu: a change that the loop may make, a change that needs the operator and a change that is
refused are typed premises. An attempted change that a refusal forbids is a named result and not a compromise.
`close_nodes` is the first-order instance. These operators together make a regulator whose every decision is a
derivation: removal by named premises, a certified nothing where the removals meet, a verdict that carries its weakest
standing, and a trajectory read for whether it converges. What a regulator of that kind offers is the subject of the
next section.

## 7. Distributed, Structural Intelligence Now

A project ported an engine and checked the port with a suite of its own devising. The suite passed fifty-one of
fifty-one. A mutation tool, which did not choose its cases, read fifty-eight percent and pointed at a function that
the suite tested at zero. The hand-rolled check had picked its own cases, and so was grading its own homework. It had
the guard's fault of §4.4 on a small scale, and the repair was the guard's: put the check outside the thing that
generates.

The current field is dominated by learned models, language models and neural networks that generate fluent output at a
scale no hand-built system matches. The chapter does not argue about that. What the account offers is a way of
building a regulator that is distributed, structural, observable and deterministic, and this section states what each
of those words comes to, and from the built system. The state of the field enters only as the place where the guard of
§4.4 does its work.

### 7.1 The Position

The account is classical AI and not machine learning, and it keeps four things apart: AI is the genus, machine
learning is one narrow and avoidable species of it, classical AI is the architecture used here, and
story-understanding intelligence, which Regenesis builds, is a further thing again. Where a model appears in the
designs, it is a rare, bounded tail utility, placed explicitly as a last resort for an irreducible open-vocabulary
tail, and never the architecture, the default or the win path. The absence of a trained model in the clearinghouse is
therefore the design. Its specification uses no model, no learned parameter and no new dependency, and nothing in it
is trained or fitted.

Classical AI, on this view, was complete and starved. The learning theory of SSL puts it so: classical symbolic AI,
the work of Winston, Mitchell, Minsky and Schank, "was never falsified. It was *starved*." The account gives it a
substrate to read and a measure of when it has read enough. The corollary is a structure thesis: handling work
deterministically through domain-appropriate decomposition beats monolithic generation, and structure does the work
that scale gets credit for. Structure is a harness on scale and not a war against it. OBJ states the same line at the
level of problems. Where the structure that drives a problem is unknown or unknowable, a method must find its patterns
in examples and is opaque by necessity. Where the structure is known, "however complex the problem and however noisy
its data, the work is to propagate the structure," and "far more problems than it seems have structure that can be
stated." OBJ's reading of Sutton's bitter lesson follows from that line: "Where scale beat structure, the structure
was not yet right."

### 7.2 The Guard Is Engine-Neutral

The guard of §4.4 is a statement about information, and it holds for any engine. The identity $I(X; T \mid K, Y) = 0$
makes no assumption about how $K$, the memory, or $T$, the call, was produced. A signal computed from what the
regulator already holds adds nothing to it, and the argument is the data-processing inequality, which is indifferent
to the substrate. A neural network that confirms its own outputs teaches itself nothing, and so does a rule engine
that confirms its own derivations. The guard prices self-confirmation at zero for either. What it asks of an engine is
where its check sits.

The point therefore concerns where the check is and whether the model a regulator holds can be inspected and pinned.
It does not concern which substrate generates. Regenesis is built on this rule: do not trust the thing that generates,
put the check outside it, keep it where the generator cannot talk its way around it, and make it something that can be
measured. For reasoning the check is the derivation, and the engine abstains where nothing follows. For building, it
is the golden oracle, the original engine's outputs against which each unit of the port was checked, mutant by mutant.
Fluency adds no authority. A model answers in the same confident way whether it read the paragraph or guessed, and
that confidence is not evidence: a grounded answer and an invented one read exactly alike.

A bounded generator checked from outside is therefore a seat that the designs allow. In the account of the Dyad, a
coupled operator and model, the seats are two, by the kind of content. For a generative task, engagement and free
association, hallucination included, is a virtue, and the model sits as a collaborator. For a task that is
correctness-shaped, facts, world-grounding, typed and deterministic reasoning, the output is strictly constrained. The
model sits in a typed hole: a pure function that selects into a closed schema, in a loop it does not drive, answerable
to a warrant it does not supply. In the second seat the model picks among validated candidates and never decides on
confidence alone, and a generative output is a proposal that gates nothing until it has provenance. Authority is
separated: the contract writer writes the contract, and the code writer writes code under Detective as a strict bound.
A measurement supports the economy of this: a model of 1.9 gigabytes drove a bake-off as well as one of 21.8, which we
read as the generator ceasing to matter once the intelligence lives in the deterministic engine. A second measurement
marks the other side. A small model handed a shell and the mandate to run the check read the source and reported that
the tool's output did not contain a DO THIS line, which it had never generated. That is the line a tool prints to name
the next command to run. Each is a single measurement.

In the clearinghouse the point holds in a practical form. A proposal from a generator enters the specification only as
a proposal, tagged as an addition with its reason recorded, and the stated requirements outrank every addition. The
checks, the closure, the pinned decisions and the acceptance checks that a proposal must pass are not the generator's.

### 7.3 One Decision, Read

A worked decision shows what these words come to. The case is constructed from the specification's own codes and
fields, and the numbers are those of the constructed placement of §6.1. A job is to be placed. The record of the
decision is one line. It holds the hashes of its inputs, so that the decision can be replayed. It holds the outcome
code, here `coh_resolved`, meaning that one node remains. And it holds the removals with their causes: two nodes by
the capability premise, each a record with its premise id, its relation kind and its source; the small-batch node by a
default; the sleeping node by a strict premise. A reader can ask of each removal who removed it and on what standing,
and the line answers. The line also names the weakest status the result rests on, here interpolated, because one
removal was by a default. If the premises had emptied the domain the code would be `coh_conflict`, and the placement
`certified_none`, with the causes that emptied it.

Where more than one plan survives the closure, the comparison of §2.3 supplies the rest of the line: the range of the
paired difference of the two plans' objectives over the scenarios, and the code that range yields. The code is
`plan_adopt` where its largest value is below zero, `plan_keep` where its smallest is above zero, and `plan_fallback`
where it straddles zero. The deficit $D$ that priced the reserve is carried in the state, and the record says which
observations it was advanced from. A reader can take the decision apart in this way, step by step, and can say which
step to doubt.

A generator's proposal of the same placement offers the node and a fluent reason. The reason does not list the
removals, their kinds or their sources, and it carries no range. A grounded answer and an invented one read exactly
alike (§7.2), and so the proposal can be checked only by doing again what the decision line already records. The guard
of §4.4 holds either way: whichever engine produced the placement, a confirmation computed from the placement itself
adds nothing to it, and only an observation independent of it, the nodes' report of remaining work at the next round,
can teach. What differs is the record the reader has to work from. The account's position is that a model that
regulates should be inspectable in this way and pinned in the sense of §3, and that a generator may take a seat in it
only where the check sits outside.

### 7.4 Observable and Deterministic

Observable here means that every decision leaves a record that can be read back. In the clearinghouse each decision is
one line of a log, with the hashes of its inputs, its outcome code, the censors that applied with their evidence, and
the decider and the epoch. The dynamics record carries twenty-two fields and a map of reasons. A trial of the
developmental loop records its evidence, the old and new parameters, the predicted effect and a version to roll back
to. Regenesis's rule is the same: every line it derives names the rule behind it, so that its word is never taken on
trust, and where the story supports nothing it gives back nothing. A zero is an answer, not a blank to fill.

Deterministic means that a decision is a pure function of its recorded inputs, and that each is pinned. Every decision
in the clearinghouse is a function over plain values that returns a named string code, with the parameters positional
and the shell around them thin. The invariant requires each such decision to be pinned by Detective, and at present
one clearinghouse function is certified (§3.4). The code is a word and not a boolean because two outcomes that mean
different things must not collapse into one. The design has the same restraint: a task instantiates the smallest set
of parts that suffices, and a value that is not known is `null`, never guessed.

Abstention is what makes the first two usable. OBJ gives the information-theoretic reason in a comparison of two
channels with the same rate of spoiled symbols. The binary symmetric channel delivers a wrong bit with probability $p$
and says nothing, and the binary erasure channel withholds the bit with probability $\varepsilon$ and marks the gap
(Elias, 1956). Their capacities are $1 - H(p)$ and $1 - \varepsilon$, and at $p = \varepsilon = 0.1$ they are 0.53 and
0.90 bits a symbol. "Unmarked, a wrong answer makes every answer suspect, since none says which it is. Marked, an
unknown is one gap among answers that can all be trusted." A regulator that abstains where its model is not pinned is
the second channel.

Determinism does not buy correctness. Deterministic errors are invisible to the coherence layer, so the infrastructure
is tested as a compiler is tested and not as a model is. An audit of one system found three signal bugs in 8,100 lines
that still produced no losses in 628 games. A tool may also measure correctly and still cause a false belief in the
reader of its output. The map from an epistemic state to the sign a tool emits should therefore be injective: two
states whose remedies differ must not share a sign. The exit codes of §3.6 are an example, in the distinction between
a measured gap and a measurement that cannot be trusted. The account holds the same standard for its own claims, which
is the reason this chapter carries a status on each.

### 7.5 Distributed

Glushkov's macroconveyor gives the design rule for distribution that the account takes: computation is pipelined
across heterogeneous nodes with no single control bottleneck, and coordination emerges from local information
exchange. The clearinghouse's version is that the controller loop is the central system and not a central controller.
The decision logic is held by the Captain, with the lieutenant ready to take the seat, so the place of deciding is not
distributed. What is distributed is the plant, the information that reaches the decision, the parts that fill each
seat, and the decision seats themselves. A Captain decides. A lieutenant holds the same decision logic and takes the
seat while the Captain is not active. Homebridge is the witness, a built vantage that probes the Captain from a second
place, so that takeover does not rest on one observer. Each decision line records its decider and its epoch. The
developmental loop is distributed in another way, since one policy that it revises governs placements across all the
nodes. What is central is the loop and not a central controller. The architecture of SquishOS puts it as the statement
that the whole exists only as the description of its parts, the means of reaching them and the procedure that
assembles them. It adds that a seat is filled at call time by whichever part fills it best at the moment.

COEC states the same thing at a smaller scale. A distributed-modular system has a residual that is not factorizable by
a central variable: information flows across the boundaries of subsystems. The immune response is the Thesis's
example, a behavior "that cannot be attributed to any single component," and in swarm robotics or an ant colony "there
is no commander." The corresponding design builds intelligence from many small specialists on well-posed sub-problems,
in preference to one model with one set of weights on the coupled whole. Minsky's *The Society of Mind* (1986) is the
pattern: no central self.

### 7.6 Method: Constraint, Elimination and Openness

Three working principles run through the account, and it uses each as a method. Constraints are generative, and the
object is designed to be opened. An object built to be taken apart makes its user part of the system, and the repair
that follows is the same stance as the guard's: the system is built to be read and corrected from outside. Elimination
is the universal move: holographic reconstruction, the apoha of Indian logic that defines by exclusion, and Monty Hall
are cases of it. And an apparent opposition is dissolved by showing that both poles are jointly constitutive of the
phenomenon, as in Gánti's chemoton, whose three cycles each produce what another needs.

The method does not decide between a learned system and a built one on the grounds of performance. It states where the
check lives, what the model a regulator holds can be made to say about itself, and what the regulator may learn from.
Each rests on information read as a constraint on possible states, which the last section states and uses to answer
the question.

## 8. Information, Machine Intelligence and the Answer

The account has so far kept to regulation, and it rests on a view of information that the earlier chapters of this
series state and that this chapter has used throughout. The view is stated here so that it can be read once, in its
place.

### 8.1 Machine Intelligence as the Account Frames It

SSL states the thesis in a sentence that the account takes as its definition of understanding: "Understanding is the
resolution of conceptual degrees of freedom under constraint." A text has a set of valid zero-entropy resolutions,
each fixed by a different constraint frame, and "surprise," the divergence between the naive resolution and the
context-constrained one, "is the information signal of a resolved or newly-opened degree of freedom." Learning is the
persisted shape of surprise across sub-readings. This is specification complexity in conceptual space, and SSL says
that it is realized not by new machinery but by pointing classical AI, long starved of grounding, at a substrate. The
same account of intelligence has been given for a regulator. A regulator understands its plant to the degree that its
model has been resolved under the plant's constraints, and it learns where its model was surprised.

Machine intelligence on this frame is regulation that can be read. The aim is modest on purpose: most applications
need situated, modest, interpretable intelligence, and not a general-purpose oracle. The system that results is the
clearinghouse and its relatives. Each part of the account answers a question about a model that regulates, and the
answers are checks that sit outside what they check.

### 8.2 Information as Constraint

Information is not a substance but a constraint on possible states at a receiver, or, in Bateson's phrase, a
difference that makes a difference (Bateson, 1972). OBJ builds on this view. A problem's structure carries information
into any local question from outside it, and a reading of the question is a fact, whose meaning and warrant are a
further matter of the structure that places it. The account's measure for what a question still needs is the
completeness map of OBJ. Fix a candidate and the readings already made, every quantity below being taken given those
readings, as OBJ states. Write $X$ for the truth about the candidate, $K$ for the memory of confirmed cases and $T$
for a teacher's calls, and the uncertainty of a model that admits every state alike divides as
$$H_0(X) = \underbrace{H_0(X) - H(X)}_{\text{structure}} + \underbrace{I(X;K)}_{\text{the corpus}} + \underbrace{I(X;T \mid K)}_{\text{a teacher}} + \underbrace{H(X \mid K, T)}_{\text{what remains}},$$
an identity, under the conditions OBJ states: the order of its terms is bookkeeping, laws enter through the space of
states they admit, and the memory and the calls are counted only under the guard. What remains is randomness only when
every source that bears on $X$ is among those conditioned on. The map counts uncertainty and authorizes nothing. What
no structure removes is randomness, and that alone is entropy in the sense of the account. Everything else is
information, processed or waiting to be.

SW extends the map to a corpus by splitting what remains to be told into what the corpus can supply by induction and
what a teacher must supply, $I_{\mathrm{solve}} = I_{\mathrm{ind}} + I_{\mathrm{ext}}$, and it labels that split
conjectured. It also states the condition that makes the split defined, which is the guard of §4.4. The regulator's
version of the map is the one the load-300 case calls for. What the controller needed to know of the workstation was
in part structure, as the fact that strain is a slowdown of the machine's own work, in part a corpus of measured
responses, and in part a teacher's call, which came as a correction from outside. What remained was the part that no
source of the fleet's own would remove.

### 8.3 The Answer

The question was in three parts. What must a regulator know of the thing it regulates? How does it know when it knows
enough? And how can it learn more about itself without fooling itself? The account's answers are three, and each rests
on a different part of the chapter.

A regulator must hold a model of its plant, as Conant and Ashby say, and a model that is a set of programs under a
policy that names its lawful rivals is pinned to the extent that $\sigma$ counts. Requisite variety says how much
variety the model must be able to meet, and $\sigma$ says how many distinguishing observations fix the model among its
rivals, and which rivals survive. What the regulator must know of its plant is therefore that model, pinned to a
stated $\sigma$ under a stated policy, with its survivors named. The model is made of decisions that are pure
functions, and of tables of measured response with their ranges. $\sigma$ pins the decision code. It does not pin the
choice of observable. A regulator whose model holds the wrong observable, as the load-300 controller's did, shows it
only against a policy that includes mutants of what the function reads, and that policy is not the regulator's to set.

It knows when it knows enough when no survivor separates its model from a rival it cares about, within the policy, and
a model is complete in the universe of the policy and in no wider one. Where it is not complete, it abstains, with a
named code that says which of the cases it is: not enough known, or a certified nothing, or a conflict among the
constraints with their causes named. A marked unknown costs the regulator one gap and leaves every answer it does give
trustworthy. And the regulator has a signal of its own model error that it did not produce, the free residual: the
work it predicted would remain against the work the nodes report. The residual signals disagreement. It does not
certify that the model suffices, since distinct trajectories can share an invariant.

It learns more about itself only from signals that are independent of itself. That is the guard, and it holds for any
engine. The learning has two parts, kept apart. A second loop revises parameters inside a declared universe, its
prices, its breakpoints, its tolerance, its shares and its relations, when the deficit it regulates is accelerating
beyond what the nuisance band explains, and it cannot lower the reference against which it detected the fault. It
weights what it learns by surprise against the branching it had, through significance, and abstains when the chain is
a coincidence of free hops. It concludes only by coherent closure, in which each premise narrows what it states,
nothing is chosen by agreement, and the result carries its weakest standing. The teacher outside the loop revises what
the loop cannot: the observables it reads, and the universe itself, the roles, seats and trust edges, which the
system's operator sets. Once the operator has established what the universe is, the loop takes over within it. The
plant is distributed, a fleet of machines of different ages, and the central thing is the loop, with a Captain and a
lieutenant for the decision seat.

The load-300 workstation can now be read again. The wrong observable was caught from outside, by a teacher's call. The
account here reads this as the division of labor just stated: a second loop inside the old universe could have
re-priced a core-count rule without changing what it read, and changing the observable was a teacher's call. It is now
a measured and normalized response, a node's strain as the slowdown of its own work against its own baseline, with a
residual that costs nothing against it. If the regulator's model of the workstation is wrong again, the account says
where the evidence will come from, and what the regulator must not accept as evidence.

The status of the whole is as the sources give it. SC is proved for finite domains with faithful oracles. SSL's
apparatus is partly proved, partly measured and partly asserted, and its homology with SC is argued. Significance
weighting is built and measured per read, and its corpus layer is designed and conjectured. The clearinghouse's
dynamics, closure and loops are built and tested. The live controller was observed on the real nodes (10.6, hash
pending), with the offload by the stream-switching law not observed and the carry of the deficit across a seat
transfer failing in the second live transfer. Ephemeris's results are measured on the three-body problem alone. The
link between specification complexity and the regulator is this chapter's thesis, stated under the conditions of §3.4.
Four statements are open in the sources. One is that $\sigma$ is robust across policies. Another is that it is a
formal measure of the gap between statistical and exact learning. A third is that the bounded-bridge guarantee holds.
The last is that the transport of $\sigma$ from programs to a regulator's decisions preserves what SC proves. What the
account claims within those limits is a route. A regulator that is a model, pinned and with its survivors named, that
learns only from what is independent of itself, and that is made of decisions each of which can be read, can be built
from classical parts and observed from outside. Table 1 maps each principle of the chapter to the part of the question
it serves, to where the chapter states it and puts it to work, and to its status in its source. The Operation column
reads: what a regulator knows, the first part of the question; knowing enough, the second; learning without
self-deception, the third. Concluding is the part of the third that coherence answers, since a regulator that learns
must also say what may be concluded from what it learned.

| Principle | Operation | Stated in | At work in | Status |
|---|---|---|---|---|
| A deviation fed back reduces itself; the thermostat is the limiting case | What a regulator knows | §1 | §2.3 | Standard (Wiener, 1948) |
| Requisite variety: $V_E \ge V_D - V_R$ when, for each fixed response, distinct disturbances give distinct outcomes; a second loop changes the first when an essential variable leaves its bounds | What a regulator knows | §1.1 | §2.1, §3.5, §4.3 | Standard (Ashby, 1952; 1956) |
| A good regulator must be a model of its system; it says nothing of how the model is pinned | What a regulator knows | §1.2 | §3.5, §8.3 | Standard (Conant and Ashby, 1970) |
| Second order: the observer is inside what it describes; here, the system observing and regulating its own regulation, joined by the guard | Learning without self-deception | §1.3, §4 | §4.2 to §4.4 | Field (von Foerster, 2003); the chapter's definition |
| Constraint is generative; computation is a trajectory of a constrained substrate; elimination is the universal move | What a regulator knows | §2.1 | §2.3, §6.1 | COEC definitions and axioms **stated**; elimination as the universal move **asserted** |
| Regulation is developmental: acceleration of deviation, not only deviation, changes the structure | Learning without self-deception | §2.2 | §4.3 | Axiom 3 **stated**; developmental reading the chapter's own, after Ashby's ultrastability; loop **built and tested** and run live in the service (12.11); its live observation, task 10.7, open |
| The clearinghouse: a reflected integral of the reserve deficit, a three-part finite price, plans compared over a range of scenarios, a declared fallback | What a regulator knows | §2.3 | §4.3, §8.3 | Shape from the requirements of §2.3; equations as the clearinghouse's specification states them; **built and tested**; live controller observed on the real nodes (10.6, hash pending), the offload by the stream-switching law not observed |
| Laws wired in, a thin learned part, a free residual, re-anchoring; wear as a slow state | Knowing enough | §2.4 | §4.4, §8.3 | Ephemeris **measured**, three-body problem only; clearinghouse residual **built and tested**; certified band **built** (13.9 to 13.11); wear **designed** |
| $\sigma(P, \mu)$, the fewest tests that kill every non-equivalent mutant, and its survivors | Knowing enough | §3.1 | §3.4, §8.3 | Definition; properties **proved** for finite domains with faithful oracles; robustness across policies **open** |
| Five-field identification, bulk and tail, and greedy decay | Knowing enough | §3.3 | §3.5, §4.1 | **Proved**, with the set-cover factor; reading as statistical then exact an **interpretation**; reduction to exact learning **conjectured** |
| $\sigma$ of a regulator's decision functions measures how far its model is pinned and names what it does not know | Knowing enough | §3.4, §3.5 | §8.3 | This chapter's thesis; Detective's discipline **built** |
| $\sigma_{\mathrm{sem}}(T \mid \text{controller}) > 0$: a controller may not make every read confirm its story; retained plurality | Learning without self-deception | §4.1 | §4.3, §5.4 | Pivot **proved**; reductions stated; small test **measured**; homology **asserted**; A-PLURAL **built and tested** |
| The observer is modeled as part of the plant; a contaminated estimate and a guard on a stock are refused | Learning without self-deception | §4.2 | §4.4 | Kami's instruments **built**, wear **designed**; audit fixes **built and tested**; the lag algebra a derivation, not a measurement |
| The guard: only a signal independent of the memory can teach it | Learning without self-deception | §4.4 | §5.4, §7.2 | Stated as an identity in OBJ; `self_confirming_cannot_certify` **proved**; its role in making SW's quantities defined **asserted**; built forms **built and tested** |
| Significance: depth weighted by branching freedom, as a bracket; $\kappa$ separates compression from coincidence | Learning without self-deception | §5.1, §5.2 | §5.4 | SW Part I **built** and **measured**; $\kappa$'s properties **proved** over a fixed ground structure |
| Bridges break submodularity; the bounded-bridge guarantee; consolidation as $\sigma$ in reverse | Learning without self-deception | §5.3 | §5.4 | Counterexample constructive and **measured**; `bridge_curvature_bound` **proved** in Lean (closed 2026-08-24, audited 2026-08-26), which SW still lists as an asserted target, the older label, and whose statement takes the contraction as a hypothesis with $d$ as a parameter; SW's bounded-bridge guarantee **conjectured**; safe forgetting **built and tested** in Regenesis, with SW's Part III Lean targets **asserted**, its free-energy claim **conjectured** and two inherited theorems **proved** |
| Coherence: typed closure to a fixed point, a named conflict, a weakest standing | Concluding | §6.1 | §2.3, §8.3 | TrialLedger **built**, order-independence stated with its reason and tested over a declared set of orders; clearinghouse closure **built and tested** |
| Two-sign elimination to a certified nothing; the meter | Concluding | §6.2 | §2.3 | Homeostat **built**; the regret core **proved**; the meter not weighted by significance |
| Convergence of readings and of trajectories, and the ablation that tests them | Concluding | §6.3 | §4.3 | TriageGeist **built** and **measured**, its phase features removed; trajectory patterns **stated** |
| Global consistency of local constraints, $H^1 = 0$ | Concluding | §6.4 | §6.1 | **Stated, with proof**: Theorem 10.2 of the COEC foundations and its one-sentence proof, not machine-checked; the Thesis's "could signal" and the Lean gluing lemma are context, a different statement |
| The check sits outside the generator; the guard is engine-neutral; a bounded model is a seat | All three | §7.2 | §4.4, §8.3 | The account's position, **stated**; two bake-off measurements, each single |
| A decision is a pinned pure function returning a named code; every decision leaves a record; an abstention is a marked unknown | All three | §7.3 | §2.3, §8.3 | **Built and tested**; Detective pinning required by the invariant, one function certified so far; the erasure-channel capacities are standard |
| Information is a constraint on possible states; the completeness map counts what a question still needs | All three | §8.2 | §8.3 | Identity under OBJ's conditions; the corpus split of SW **conjectured** |

*Table 1.* The chapter's principles, with the operation each serves, where the chapter states and uses it, and the
status it carries in its source.
