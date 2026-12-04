# What an \<Object> Is

*Classical-AI computer vision from the laws of what we see, shown on four-dimensional fluorescence
microscopy of cells*

Rohan Vinaik and Claude (Anthropic)

October 1, 2026

## Abstract

What must a computer know before it can see? We propose that it must know what an \<object> is: a thing with
physical presence, contiguous and closed, persistent through time, moved by physics and made visible by laws
the instrument obeys. A computer with that concept can build descriptions of the things in a picture and
reason about their relations and what they can do. That is vision in the sense of Minsky and Papert. The
thesis begins with a theory of information: the structure of a problem can bring information into a local
question from outside it. We develop that idea as four successive hypotheses.

First, the laws tell us how to read most of a picture cheaply. Views that can afford to lose detail expose
the data's topology, from which the system draws borders and labels them using a catalog the laws supply.
Once it removes an \<object> and the signal that \<object> spreads, it can read the same kind of problem with
added context. Second, one exact language writes measurements at every scale in orthogonal banks of
balanced-ternary digits (−1, 0 or +1), so that the system can compare them by one exact cosine.

Third, the bundles used in those comparisons supply the substrate of Minsky's K-lines and censors. When an
expert confirms a case, its bundle can cue the interpretation it confirmed and the procedure it routes to. A
few hours of teaching and a few dozen examples per kind of image can move the borders the structure draws.
Fourth, agencies taught by their own independent signals take up only the questions still open. Concurrence
warrants a judgment and the system abstains where it lacks warrant. Learning keeps a departure from the
expected together with its context.

We lay out the pipeline and show how it pulls a cell out of a picture on real data. The task on
four-dimensional fluorescence movies of cells on a plate is to find and follow every nucleus. In magnetic
resonance studies of the knee, recognition alone is the task. We give the conditions for carrying the design
to X-rays, histology, MRI, faces and logic puzzles, and state what would show the thesis wrong.

## 1. Information, Structure and Meaning

A thermometer held under the tongue gives us a temperature. Whether that reading warrants the word "fever",
or tells us that an infection is hidden somewhere in the body, depends on what else we know about the body.
A reading is a fact. What it can tell us is a further question (§1.10).

The same question arises whenever we see by an instrument. Light leaves a source by the laws of optics, an
X-ray is absorbed by what it crosses, and the shading of a face follows the light that falls on it. A
computer receives measurements of these signals. A theory of seeing needs to explain how those measurements
become information about things.

Shannon gave information its measure and set meaning aside on purpose. He observed that messages frequently
have meaning, and wrote: "These semantic aspects of communication are irrelevant to the engineering problem.
The significant aspect is that the actual message is one selected from a set of possible messages" (Shannon,
1948). Weaver distinguished three problems of communication. How accurately can we transmit the symbols? How
precisely do they convey the intended meaning? How effectively does the meaning affect conduct? Shannon's
theory answers the first, and Weaver warned that in it "information must not be confused with meaning"
(Weaver, 1949). We borrow the distinction by analogy. An instrument answers a question of the first kind.
The problem's structure answers the second.

We use Shannon's measure whenever we count what a signal can say. To understand a picture, a computer must
also know what a reading means, what is still unknown and why, and when it may say that it knows. That is
why our question about seeing is a question about what an \<object> is. The angle brackets mark the kind of
thing a general computer vision must recapitulate (§2.2). To know the kind is to know the relations that
constrain what a thing in a picture can be. A measurement supplies a fact. Structure determines what follows
from it. Memory keeps the cases that were confirmed and the exceptions that taught it something.

One idea connects the three. A problem's structure carries information into any local question from outside
it. The laws that tie a domain's parts together make each part informative about the others. What holds
elsewhere can help answer a question about one place, one door or one moment (§2.5).

What has been acquired? The first operation takes the fact before its interpretation, counts what remains
unknown and of which kind, chooses the views a question needs, and follows change (§1.1 to §1.4).

What follows from it? The second brings the rest of the problem to bear on what we have acquired. It makes
the consequences usable, remembers what was confirmed and what failed, corrects an error by what surrounds
it, and reads again what a removal leaves (§1.5 to §1.9). This is the work of classical inference. It is
also the work of story understanding as Winston framed it (Winston, 2011), drawing out what the story
implies but never states (§1.7).

What may be asserted? The third operation asks which readings may decide, what a digit claims, how a warrant
holds over time, and when to stop (§1.10 to §1.14). When the reasoning must abstain, it can name the missing
observation to seek or the call a teacher must make. That sends it back to acquisition.

The three operations meet in one language, on the machinery of classical intelligence (§1.15). We state each
principle with the conditions that make it exact, then show how it works in the system drawn in Figure 8
(§2.8). Figure 1 gives the route through this section.

```
 ACQUIRING INFORMATION: What has been acquired?
   1.1  A Fact Before an Interpretation         1.2  Randomness, and What Remains Unprocessed
   1.3  Choosing What to See                    1.4  Acquiring a Change
    |
    |   The readings are acquired; their consequences are not yet available
    v
 DERIVING CONSEQUENCES: What follows?
   1.5  What the Rest of the Problem Tells Us   1.6  Making Consequences Usable
   1.7  Remembering and Understanding           1.8  Correction From Outside
   1.9  The Residual
    |
    |   A consequence follows under stated relations; whether it answers still needs a warrant
    v
 AUTHORIZING ASSERTIONS: What may be asserted?
   1.10 What a Reading May Say                  1.11 Authority, Agreement and Dissent
   1.12 Yes, No and Nothing Said                1.13 Warrant Over Time
   1.14 Knowing When to Stop
    |
    |   An abstention names the next acquisition, or the next call a teacher must make
    +-----> Back to acquiring

 1.15 Classical Intelligence and Its Substrate: The machinery and the language the three share
```

*Figure 1.* The section's three operations, each answering one question about a reading. Each band asks its
question, and the arrow beneath it says what it hands on; the arrow back is an abstention.

### 1.1 A Fact Before an Interpretation

Start with what the thermometer touched. In the mouth it reads the mouth's temperature, in the ear the
ear's, and in the rectum the rectum's. These can differ. The reading establishes a fact about that place.
Core temperature and fever are interpretations of the fact, each requiring something the thermometer did not
measure.

A **lens**, in our usage, is an instrument of this kind: an artifact of observation that measures one specific,
objective fact of the problem's space and says nothing of what that fact means. It reports that the intensity here
is $x$, or that the variance of the signal here is rising along a given direction. It never says what anything is
for. A lens knows no question. No answer is built into it, and only the step that reads it takes its value as
evidence for or against anything.

A properly designed lens is never wrong about what it measures. This holds by definition, since the fact it reports
is the fact its definition names, and for that specific true thing the lens is lossless. If it reports anything
else, the fault is in its code: a bug to fix, not a wrong observation. A measurement is therefore different from a
statement of truth, an assertion of what something is. Meaning is constructed on top of measurements, and where a
meaning is definable from a measurement, it is encoded as such. A camera gives a reading even where no light falls,
and that reading is its dark. A reading at or below the dark therefore means that the place holds no light above the
dark (Figure 12), a meaning the camera's physics defines and the reading can carry (§5.2). What makes a set of
instruments a vision system is the interpretation it assigns to what they measure (§2.1).

Measurement theory makes the measurement side of this exact. A measurement, in that theory, maps an empirical
structure, objects and the relations among them, into numbers in a way that preserves those relations. What a number
represents is fixed by that mapping and by nothing else (Stevens, 1946; Krantz, Luce, Suppes and Tversky, 1971).
Stevens's own example of an interval scale is temperature on the centigrade (Celsius) and Fahrenheit scales, on
which equal differences of reading are equal differences of temperature, while to say that one reading is twice
another means nothing. The mapping represents temperature, and nothing in it is a fever.

**The structure** that supplies interpretations is inherent in the domain. The constraints of biology, the optics of
an instrument and the anatomy behind a thermometer's reading held before anyone wrote them down. A person with fluid
intelligence does not build or invent that structure. Such a person resolves it, by understanding the domain, and
defines it so that a system can use it. The laws of this paper's running instance are set down in this way (§3).
That is the work of meaning-making, of the kind by which people understand stories (§1.7), and not of analysis on
data. The system the paper builds from such laws is also called the structure (§2.4, §5): the domain's structure,
defined and put to work.

Each lens of the running instance measures one thing and knows no question. Where lenses meet, brightness
alone gives a reading no authority (§1.11; at work in §4.2, §5.4). We can count how much the measurements
say and how much they leave unknown before deciding what any of them means.

### 1.2 Randomness, and What Remains Unprocessed

The decimal digits of π look random. In as many of them as have been computed, each digit turns up about one time in
ten, and none hints at the next. Treated as independent draws from ten equally likely digits, each holds
$\log_2 10 \approx 3.32$ bits of uncertainty. Yet a short program prints as many of them as anyone likes, so to a
reader who knows their source, the next digit holds no uncertainty at all. A camera's photon count is different. The
number of photons a pixel catches in a fixed time scatters around its mean by about the square root of that mean,
and nothing known before the count is taken says which way it will fall. Both look random. Only the scatter of the
second is. That scatter is the camera's flicker, its variation around the true light.

Shannon's measure makes the difference exact (Shannon, 1948). For a source whose outcomes $x$ occur with
probabilities $p(x)$, given by a model of the source, the Shannon entropy is
$$H(X) = -\sum_{x} p(x)\,\log_2 p(x),$$
the average over outcomes of each one's surprisal, $-\log_2 p(x)$, the information that outcome carries (§1.6). Its
unit is the bit, a word Shannon credits to Tukey: the uncertainty of a choice between two equally likely outcomes.
Uncertainty is greatest when every outcome is equally likely, and it is then $\log_2$ of their number: 1 bit for a
fair coin, 2 bits for a base of DNA drawn from four, and $\log_2 3 \approx 1.585$ bits for a digit that can be −1, 0
or +1, the most a balanced-ternary digit can carry. A digit carries exactly that much when its three values are
equally likely (§1.6).

Two more quantities follow. The conditional entropy $H(X \mid Y)$ is the uncertainty left in $X$ once $Y$ is known,
averaged over the values $Y$ can take, and the mutual information is what knowing $Y$ removes:
$$I(X;Y) = H(X) - H(X \mid Y) \;\ge\; 0.$$
Mutual information is never negative, so conditioning never raises uncertainty on average (Cover and Thomas, 2006).
One observation can surprise, and leave a reader less sure than before. Averaged over everything that might be
observed, learning more never leaves one knowing less.

Each of these quantities is computed under a model of the source. Shannon entropy measures uncertainty relative to
that model: under one model the digits of π hold 3.32 bits each, and under another none. We therefore divide the
uncertainty $H$ measures into two parts, and name them. **Unprocessed information** is the part that more structure,
or a measurement not yet taken, would remove: uncertainty that remains because reasoning has not been done or a
reading not made. **Randomness** is the part that nothing removes.

The two sources of unprocessed information are counted differently, and every count is relative to the model, as $H$
is. A reading not made is counted by conditioning: what the reading would tell about $X$ under the model, a Shannon
quantity. Reasoning not done takes two forms, and conditioning counts neither. One is a law that holds in every
case. Such a law is no variable to condition on: it is part of the model itself, the space of states the problem
admits, and what it removes is a comparison of two models, one that uses it and one that does not (§1.5). The other
is a consequence not yet drawn from what is held, and that is not a Shannon quantity at all. Shannon's measure
counts for an ideal reader, one that has every consequence of what it holds at once, so where what is held already
fixes $X$, nothing remains for the measure to remove. A real reader must still compute $X$, and what that takes is
counted in computation, not in bits (§1.6). Even a consequence that leaves no uncertainty needs a warrant before it
may be asserted (§1.10).

Write $S$ for what the rest of the problem would say about $X$ through its laws, not yet read: a variable, which
tells about $X$ because the laws tie the two. Write $M$ for the measurements of $X$ not yet taken. With the pair
$(S, M)$ in place of $Y$, the identity above splits the uncertainty exactly:
$$H(X) \;=\; \underbrace{I(X;S,M)}_{\text{unprocessed information}} \;+\; \underbrace{H(X \mid S,M)}_{\text{randomness}}.$$
Its first term counts the readings not made, of $X$ and around it. The second term is randomness once the model
holds every law that bears on $X$, and $S$ and $M$ include every other source that bears on it.

The digits of π make the distinctions plain. What separates the model under which each digit holds 3.32 bits from
the one under which it holds none is their source, a definition that holds in every case. All 3.32 bits are
unprocessed information, and none of them awaits a measurement: the definition removes them all, as a comparison of
two models. A reader who holds the program lacks no bit. It lacks the digit itself, which computation alone supplies
(§1.6). The flicker is randomness. With the light, the camera and every law of the optics known, the count still
scatters. From here on, "entropy" unqualified means randomness. Where the field's results are stated, we write them
with $H$ and call $H$ Shannon entropy or uncertainty, so that the field's results stay exact and the paper's usage
stays intact.

Two results from the field mark where the line falls. Algorithmic information theory gives the closest formal notion
of what no structure removes. A string is random when no description of it is much shorter than the string itself, a
notion free of any one probability model, though not of the language descriptions are written in (Solomonoff, 1964;
Kolmogorov, 1965; Chaitin, 1966). The digits of π, which a short program prints, are not random in this sense,
however random they look. Jaynes marked the line from the other side, with a rule of inference: assign the
distribution whose Shannon entropy is greatest among those consistent with the constraints one knows, so as to claim
nothing more than is known. A constraint added can then never raise the uncertainty that remains (Jaynes, 1957). A
law the reasoning uses is such a constraint.

In a closed, lawful domain, nothing measured is noise. We call this principle **there is no noise**. "Noise" names
the limit of a model, not a property of the world. Where the laws are known, what a cruder model calls noise has a
cause, such as another object's light, the haze between objects or the camera's own dark. To resolve a reading
confidently to its cause is itself information, so information is reconstructed from apparent noise, never thrown
away. A reading that belongs to no object of interest, such as the light the running instance's expert calls noise
(§5.2), is a finding of this kind: to resolve it so, with confidence, is to know something about it, and nothing is
set aside unexplained.

Even the flicker obeys a law, so a reading counted in units of the flicker says how many of those units the light
stands above the dark (§3.1, §7.1). No reading in such a domain is equally likely to take any value, and nothing in
it breaks the domain's physics, so every reading says something above pure randomness. A disagreement between
correct readings is information too. Each is right about what it measures, so their disagreement says something
about what they measured (§1.11). And one identified thing can matter to two questions at once. In an image of a
bone, the edema around a fresh break is evidence for one question, whether a line that looks like a fracture is an
active one. For another, where exactly the fracture runs, it is signal to take out of view. Evidence for one
question and signal to take out of another's view are two relevances of the same thing, and to take a thing out of
one question's view is not to count it as evidence against anything.

Processing can lose information about a source, and never gain it. If $T(Y)$ is any processing of a reading $Y$ of
$X$, then
$$I(X;T(Y)) \;\le\; I(X;Y),$$
the data-processing inequality (Cover and Thomas, 2006), with equality when $T(Y)$ keeps everything $Y$ says about
$X$, that is, when $T$ is sufficient for $X$ (§1.3). A reduction can therefore keep everything one question needs.
What it drops is gone from it, and can be had again only from somewhere that still holds it. This is the formal
reason the record is never discarded. Every view is a reduction made for a question, and the record it was made from
stays whole for every other question and every later step.

Information is also physical. Erasing a bit in a logically irreversible step dissipates at least $k_B T \ln 2$ of
heat, with $k_B$ Boltzmann's constant and $T$ here the temperature: about $2.9 \times 10^{-21}$ joules at 300 K
(Landauer, 1961). Computation that erases nothing can in principle avoid even that (Bennett, 1982). Physics itself
is indifferent to outcome. Its laws say what happens, and prefer nothing. Living matter is not indifferent. An
organism holds its order against randomness only, in Schrödinger's phrase, by "continually drawing from its
environment negative entropy" (Schrödinger, 1944). Entropy there has its thermodynamic sense, and what is drawn is
order: the order held in food, or, for a plant, in sunlight. Every process of life spends energy, so energy is the
deciding constraint on what a living thing does. A process that does not serve life needs a strong reason to have
been kept, and that is why a cell spends its energy only where survival and propagation need it (§3.2). In our
terms, life extracts meaning from the thermodynamic entropy around it in order to go on living, and so biology,
though it looks random, is the most structured domain there is.

Randomness, and neither noise nor error, is what a system cannot learn from. A reading that is wrong, or noisy, with
a legible trace of how it came to be so, is information: the trace says what went wrong and where, and a system can
learn from it, in the classical sense of a departure from what was expected kept with its context (§1.7).
Randomness, the part no structure explains, leaves no such trace.

In the running instance, each moment of a movie is read as flat pictures. At stage 1 the structure removes
from each picture what it can resolve as other than signal (Figure 12), keeping the record whole. That is
how there is no noise works at this step (§5.2). Loss belongs to a view or to the way a reading is written
(§4.6). The findings stay whole (§5.8). A reading never made leaves a question open, as unprocessed
information. A reading made at its static middle, the fixed reference against which we write a digit, is a
measurement (§1.6, §1.12, §7.3). Since later processing cannot restore what an earlier view silenced, the
system keeps the readings behind each removal (§7.7). Taking a reading can remove some of what remains
unknown, and how much it removes depends on the view we choose.

### 1.3 Choosing What to See

A figure stands at the far edge of a field at dusk: a person, or a post? Most people squint, and often the shape
resolves. Two things happen. Narrowing the eyes narrows the aperture the light comes through, which deepens the
depth of field, so what the eye cannot quite bring into focus blurs less, as a camera stopped down sharpens what
lies off its plane of focus. And detail gives way to the whole: the fine variation of texture and edge that competes
with the outline fades, and the large masses of light and dark stand clear. Less reaches the eye, and the question
is answered better.

We call this move **the squint**: a view's fidelity reduced on purpose, so that the dimension a question reads
stands clear of the variation it does not read. That less can answer better is literally true, and it is
mathematics. Let a reading spread over $N$ dimensions, with a signal $s$ lying in the $k$ of them that a question
reads, and independent variation of power $\sigma^2$ in every dimension. Projecting the reading onto those $k$
dimensions keeps all of the signal and only $k$ of the $N$ shares of variation:
$$\underbrace{\frac{\lVert s\rVert^2}{k\,\sigma^2}}_{\text{after}} \;=\; \frac{N}{k}\cdot\underbrace{\frac{\lVert s\rVert^2}{N\,\sigma^2}}_{\text{before}},$$
so the ratio of signal to variation rises by a factor of $N/k$. Removing from a view the components orthogonal to
the query removes the variation that lies in them.

Pooling is the commonest case, with $k = 1$. If $n$ places share one level $s$, each with independent variation
$\varepsilon_i$ of standard deviation $\sigma$, their mean is
$$\bar{y} = s + \frac{1}{n}\sum_{i=1}^{n}\varepsilon_i, \qquad \operatorname{sd}(\bar{y}) = \frac{\sigma}{\sqrt{n}},$$
so the signal-to-noise ratio of the amplitude rises by $\sqrt{n}$, and that of the power by $n$. Blur is pooling in
space. What a question does not read is noise only for that question: for another it may be the signal, and the
record keeps it whole for that one (§1.2).

A squinted view is lossless for what it measures. A tile's median is exactly that tile's median, with no error in
it. The view is lossy only against the full-fidelity signal it was made from, since many different tiles share one
median. This principle is separate from that of §1.1. There a lens is lossless for the specific true thing it
measures, while the squint is the choice to read, for a categorical question, a view of lower fidelity. Nothing is
thrown away in either. A view is a reading of the record, never a replacement for it, and the record stays whole.

Nor does the squint add information, since by the data-processing inequality no view can. What it changes is where
the information sits. Gathered into fewer readings, each with a higher signal-to-noise ratio, the information can be
read by a simple categorical test, and so the squint answers more cleanly and with less work at once. At its best a
reduction keeps everything the data say about the question: a sufficient statistic, relative to a model of the data
(Fisher, 1922), for which the data-processing inequality holds with equality.

Rate–distortion theory makes the squint's economy exact (Shannon, 1959). For a source of independent symbols $X$,
described in long blocks by a reproduction $\hat{X}$ held within an average distortion $D$, the fewest bits the
description needs for each symbol are
$$R(D) = \min_{p(\hat{x}\mid x)\,:\;\mathbb{E}\,d(X,\hat{X}) \le D} I(X;\hat{X}),$$
and the distortion measure $d$ is set by what the description is for (Cover and Thomas, 2006). A categorical
question accepts any distortion that leaves its answer unchanged. If $d$ is 0 when $x$ and $\hat{x}$ give the same
answer $A$ and 1 when they do not, an exact answer needs $R(0) = H(A)$ bits, at most $\log_2$ of the number of
answers. A question with three answers needs at most $\log_2 3 \approx 1.585$ bits, which is what one
balanced-ternary digit can carry (§1.2).

The study of vision has long read coarsely in order to see. A signal smoothed by Gaussians of growing width shows
its large structures at coarse scales and its fine ones at fine scales, and each can be followed across the scales
(Witkin, 1983). Koenderink showed that if coarsening is to invent no detail, and to treat every place and direction
alike, the family of blurred images must obey the diffusion equation, which is to say Gaussian blur (Koenderink,
1984). Scale space became a theory of how structure lives across scales (Lindeberg, 1994). Marr and Hildreth blurred
before they looked for edges, and found edges where the Laplacian of the blurred image crosses zero (Marr and
Hildreth, 1980). What the squint brings out is the gestalt: parts seen as one whole by their nearness, their
likeness and their closure (Wertheimer, 1923).

A squinted view answers one question. An \<object> is read through many views, each exact about what it reads. A face
is often recorded in two photographs, one from the front and one in profile: two views at right angles. The front
view shows how far apart the eyes are and how wide the mouth is. The profile shows how far the nose stands out and
how the jaw is set, which no front view can show. Neither photograph is the face, and neither is wrong about it.
Each is a projection of the head onto one plane, exact about what it shows and silent about the rest, and what the
face is, is what the two recover together. Since each recovers what the other cannot, neither is judged by how
much of the face it shows alone.

So it is with lenses. A properly designed lens measures one fact of the problem and is never wrong about it (§1.1).
It is a projection of the \<object> onto the one dimension it reads. No view is the truth alone, and what an \<object>
is, is what the views recover together. Information theory says exactly what a further view adds. However the
views depend on one another, a second view never lowers what is known (Cover and Thomas, 2006):
$$I(X; Y_1, Y_2) = I(X; Y_1) + I(X; Y_2 \mid Y_1) \;\ge\; I(X; Y_1).$$
This is the chain rule for mutual information, and it needs no assumption of independence. Its second term is a
conditional mutual information, never negative, and zero only when the second view says nothing about $X$ that the
first has not already said. Where views read independent parts, the second adds the whole of its part. Let $X$ be a
pair of independent parts $X_1$ and $X_2$, one view reading $X_1$ and the other $X_2$. The first view gives
$I(X; X_1) = H(X_1)$, the second adds $H(X_2)$, and the two together give $H(X_1) + H(X_2) = H(X)$: all of it. Each
view is incomplete by construction, and the pair is complete.

The squint runs through the design. Its first instance is the collapse, which reads a four-dimensional movie as flat
stills and resolves a few moments in full (§4, §4.5). Figure 12 shows a crowded field squinted to a grid of
medians. A coarse reading of the whole field is another instance (§5.1). Between the moments resolved in full, each
step compares cheap views of like with like: the squint over time (§12.3). Each measured quantity is written as a
digit of about 1.58 bits, itself a squint, its loss taken in how the reading is written (§4.6, §7.2), and every
coarser rung of precision is measured before it is used (§13.4). The four lenses of the running instance are read in
the spirit of the chain rule. Each measures how sharply each slice of the volume is in focus, and its picture is the
recorded light at the slice it finds sharpest (§4.2). Two are classical measures of focus and two are ours, and each
often sees what the others miss (Figure 14). A lens alone at its depth therefore keeps every body it draws, every
region that stands out in its picture (§5.4). So far each view has read one moment. Read across moments, what a view
acquires is a change.

### 1.4 Acquiring a Change

A camera watching an empty corridor records nearly the same picture many times a second. A video coder sends that
picture once in full, and then only what changed, which for an empty corridor is almost nothing. Living things allow
the same economy, for a deeper reason.

We call that reason **memento mori**: in living things, the arrow of time and the economy of energy collapse the
space of what can happen. Energy is the deciding constraint (§1.2). A living thing lasts only by spending its energy
where survival and propagation need it, so it does little it does not need to. A cell sits, jiggles, and divides
when the time is right. It moves with its surroundings, when pushed, or by chance. Time runs one way, so
irreversibility is an absolute censor, a law that forbids outright (§1.7): no division is undone, and nothing merges
(§1.13).

In Shannon's terms, knowing the present state never raises the uncertainty about the next, on average (§1.2). The
laws can lower it much further, since uncertainty is at most the logarithm of the number of states that remain
possible (§1.5 sets out how a law carries information):
$$H(X_{t+1} \mid X_t) \le H(X_{t+1}), \qquad H(X_{t+1} \mid X_t = x) \le \log_2 \lvert A(x) \rvert,$$
where $A(x)$ is the set of next states the laws allow from the state $x$. A law that forbids a transition removes it
from $A(x)$ before anything is measured. A point anywhere on a grid of a million places takes about 20 bits to
state. A point known to lie within two places of where it was, in each direction, is one of 25 places, and takes at
most $\log_2 25 \approx 4.6$ bits. In a slow, lawful domain the change is the smaller number. So the design gets
each \<object>'s state once, and then measures the change.

Engineering found the principle in signals. Differential pulse-code modulation sends the difference between each
sample and its prediction from the samples before it, a smaller number in a narrower range (Cutler, 1952). The same
principle has been proposed for the retina, whose inhibition subtracts from the signal at each point a prediction
made from its neighbors and, extended to time, from its recent past (Srinivasan, Laughlin and Dubs, 1982). Video
coding carries it furthest (Le Gall, 1991). Some frames are coded in full. A predicted frame is formed from the
anchor frame before it, with the motion between them taken into account, and only the difference is coded. A
bidirectional frame, lying between two anchors, is predicted from both, and is never itself an anchor. Where
prediction fails, as it does at a change of scene, a block is coded afresh, with no reference to any other frame.
Figure 2 sets these frames beside the anchors of the running instance. A bound decides when a carried time
point must be resolved in full again, and §1.13 takes it up.

```
 VIDEO CODING, one group of pictures

    I     B     B     P     B     B     P     B     B     I

    I  Coded in full
    P  Predicted from the anchor frame before it; only the difference is coded
    B  Predicted from the anchor frames on both sides
    Where prediction fails, a block is coded afresh, with no reference to another frame

 THE ANCHOR TIME POINTS OF THE RUNNING INSTANCE (§4.4, §12)

    .  .  .  .  .  .  .  .  #  .  .  .  #  .  .  .  #  .  .  .  .  .  .  .
                           t/3         t/2         2t/3
    |------ One side -------|------ Both sides -----|----- One side -----|
                            |- A sixth -|- A sixth -|
                            |------ A third --------|  Twice a sixth: drift ×2, wander ×√2

    #  An anchor, resolved in full, as an I frame is coded in full
    .  A time point carried from the nearer anchor alone, as a P frame is predicted from one,
       or, between t/3 and 2t/3, from the anchors on both sides, as a B frame is
    Where the bound on the mean error of carried places nears the tolerance, the time point
    is resolved in full and becomes a new anchor
```

*Figure 2.* Video coding's frames beside the anchor time points. An anchor answers to a frame coded in full,
a time point in the tails to a frame predicted from one anchor, a time point between the anchors to one predicted
from both, and a time point resolved in full again to a block coded afresh. Beneath the anchors are the spans
between them, of two lengths.

Prediction corrected by observation is older still. An ephemeris tabulates where a planet will be, and each sighting
re-grounds the table. Kalman's filter makes the idea a recursion: the state is carried forward by its model and
corrected at each step by the difference between what is observed and what was predicted (Kalman, 1960). The design
carries each \<object> by its laws, with a steady part and a random one, and takes a cheap look at every step
(Figure 41) to correct the carried place (§12.1, §12.2).

The steady part and the random part are told apart by how they grow. A steady drift at velocity $v$ grows in
proportion to the span, $v\,\Delta t$, and a random wander, whose spread over a unit of time is $\sigma$, grows as
the span's square root, $\sigma\sqrt{\Delta t}$, so doubling a span doubles the one and multiplies the other by only
$\sqrt{2}$. That is why the anchors are spaced so that their pairings span two lengths, a sixth of the movie and a
third, as Figure 2 marks beneath them (§4.4).

Time is not a privileged dimension. It is one more lens on the field, read by the same principles as depth: where
the laws hold it nearly constant it is collapsed, a few moments resolved in full (Figure 39) and the rest
followed from them (§4.4). What changes along time, read in order, is the story of the field (§1.7). The arithmetic
keeps the same economy, redoing work only where something it read has changed (§13.6). Memento mori is set down for
the running instance in §3.2.

We now have readings of places and changes. A reading speaks of what it touched. To find out what it implies
about another place or another \<object>, we need what ties the two together. That is where derivation
begins.

### 1.5 What the Rest of the Problem Tells Us

Taken alone, an empty square of a Sudoku could hold any of nine digits: $\log_2 9 \approx 3.17$ bits of uncertainty.
It is never taken alone. Every digit in its row, its column or its box is a digit it cannot hold, and when those hold
eight different digits between them, the square holds the ninth. No uncertainty is left, though nothing in the square
itself was read. Its answer came from outside it, carried by the rules that tie the squares together.

The rule that a row, a column or a box cannot hold a digit twice does two jobs. It limits which states we admit in the first
place. It also lets the digits already present in a square's row, column and box tell us about that square $X$. To count
what structure tells us about a part $X$, we compare a model that reads $X$ through the structure with one
that does not. The rule itself and the readings it lets us use enter that comparison differently.

Take the second first, and write $S$ for it. In §1.2, which counted what remains unprocessed, $S$ stood only for the
part not yet read. Here it stands for all of what the rest of the problem says about $X$, read or not. It varies from
case to case, as the digits around an empty square vary from one puzzle to the next, and a model that reads it
conditions on it. On average over what $S$ might say, conditioning never raises the uncertainty:
$$H(X \mid S) \;\le\; H(X),$$
with equality exactly when $X$ and $S$ are independent, that is, when no law ties them (Cover and Thomas, 2006). The
gap, $I(X;S)$, is information that reaches the question about $X$ from outside it. It exists only because the
structure ties $X$ to the rest. Take the laws away, and it is zero.

The laws themselves do not vary, and conditioning on what never varies changes nothing: a law fixed for every case,
taken as a variable, has no mutual information with $X$. A law contributes instead through the space of admissible
states. Write $H_0(X)$ for the uncertainty of a model that admits every state alike, $\log_2$ of their number. A
model that holds the law admits for $X$ only the states the law allows, a set $A$. The uncertainty $H(X)$ it leaves
is then at most $\log_2 \lvert A \rvert$, as the laws of §1.4 bounded the uncertainty of a next state, and never more
than $H_0(X)$. Where each model assigns, by Jaynes's rule (§1.2), the most uncertain distribution its constraints
allow, a constraint added never raises the uncertainty that remains. The two parts together give all that the
structure tells about $X$, and neither is ever negative:
$$H_0(X) - H(X \mid S) \;=\; \big[H_0(X) - H(X)\big] + I(X;S).$$
The first term is what the laws remove by narrowing the admissible states, and the second is what the rest of the
problem says through them. In the Sudoku both are at work at once. The rules admit for the empty square only the
digits its row, column and box leave open, and they are also what make those squares speak to it at all. This is the
sense in which a problem's structure is information.

What a receiver already holds counts, even though it never travels with the message. Slepian and Wolf showed that a
source $X$ can be described, in long blocks and with vanishing error, in $H(X \mid Y)$ bits a symbol when a
correlated $Y$ is held only by the decoder and the encoder never sees it (Slepian and Wolf, 1973). The rates that
suffice are those with
$$R_X \;\ge\; H(X \mid Y),$$
the same bound as if the encoder held $Y$ too. Wyner and Ziv carried the question to descriptions that tolerate a
stated distortion. There a $Y$ held only by the decoder can still lower the rate, though in general not as far as one
the encoder shares (Wyner and Ziv, 1976). This is side information: what the decoder already knows, the channel need
not carry. Known drift is side information of this kind. When a whole scene moves together and its motion is known,
the motion predicts where each thing has gone, and only each thing's departure from the prediction remains uncertain.
Shared drift is information already held, not uncertainty.

Once a law makes the parts depend on each other, we can use a decision at one part to reduce the
alternatives at the next. Strike a possibility that no remaining possibility at its neighbor can accompany.
Each strike can force another beyond it. From the junctions at each line's ends, Waltz's filter left a
single label on every line of his first scenes, with work that grew linearly in the number of lines (Waltz,
1972). Mackworth called the general condition arc consistency. A variable keeps a value only while every
neighbor has a value consistent with it (Mackworth, 1977). A map of $n$ regions has $4^n$ assignments of
four colors, $2n$ bits of possibility before any constraint. For the contiguous United States, Winston
estimated that depth-first search in a bad order would take longer than the age of the universe. Reduce the
choices left to the neighbors each time a region is colored, propagate the reductions, and it takes seconds
(Winston, 2010). Both cases return in §3.5. Waltz's labels return in §6.7.

What something is not tells what another thing is. In Doyle's story, the curious incident is that "the dog did
nothing in the night-time": a stranger would have set it barking, so its silence excluded a stranger and pointed to
someone it knew well (Doyle, 1892). Carnap and Bar-Hillel made exclusion the measure of what a statement says. In
their theory of semantic information, the content of a statement is the set of possible states of affairs it
excludes, within a space that a language lays out in advance (Carnap and Bar-Hillel, 1952). An exclusion's warrant
(§1.10) comes from that space. A rejection, "not X", is warranted by the structure of the problem, not by a reading
that happens to line up with the truth on one path through it.

The Monty Hall problem shows how much a structure can carry (Selvin, 1975; vos Savant, 1990). Three doors hide one
car and two goats. You choose a door. Then one of the two doors you did not choose is opened, and it shows a goat; in
this game it always does. Should you keep your door, or switch to the other closed one? Taken naively, it is a choice
between two doors, and the chance is even. The structure says otherwise. There were only ever three doors and one
car, and the two doors that are not yours hold the car two times in three between them, before anything is opened and
after. The door opened among them hides a goat, so opening it leaves the pair's two chances in three where they were.
It says only which of the two the car is not behind. The two closed doors, identical to look at, therefore carry
different lineages and inferential traces. Yours was chosen from three, and holds the car one time in three. The
other is the survivor of the two that were never yours, and holds what they held between them, two times in three.
Figure 3 sets out the whole space, the three placements of the car, each as likely as the others. The
structure recapitulates that true, limited probability space deterministically, and reads the answer off it without
judging the two closed doors by how alike they look. Intuition judges them that way: treating the choice as a fresh
one between two doors, it says 50–50.

```
 You choose Door 1. The car is behind each door one time in three. Then a door that is
 not yours, with a goat behind it, is opened.

   The car is behind              Door 1              Door 2              Door 3
   The door opened                Door 2 or Door 3    Door 3              Door 2
   Behind your door               The car             A goat              A goat
   Behind the other closed door   A goat              The car             The car

   Your door        Chosen from three                     The car 1 time in 3
   The other door   The survivor of the two not yours     The car 2 times in 3: whenever
                                                          the two not yours held it
```

*Figure 3.* Monty Hall by lineage. In every column the other closed door holds the car exactly when the two
doors not yours held it.

The same can be counted in bits. Before anything is opened, where the car is holds $\log_2 3 \approx 1.585$ bits of
uncertainty. Once a goat is shown, the question is which of the two closed doors hides the car. Over the plays of the
game, a reader who takes the two doors as alike holds 1 bit of uncertainty about it, and a reader who keeps their
lineages holds the Shannon entropy of a choice weighted one to two. Write $H(p) = -p\log_2 p - (1-p)\log_2(1-p)$ for
the uncertainty of a choice between two outcomes with probabilities $p$ and $1-p$. That entropy is then
$$H\!\left(\tfrac{1}{3}\right) = -\tfrac{1}{3}\log_2\tfrac{1}{3} - \tfrac{2}{3}\log_2\tfrac{2}{3} \approx 0.918 \text{ bits}.$$
The difference, about 0.082 bits, is the relative entropy of the true split from the even one,
$D\big((\tfrac{1}{3}, \tfrac{2}{3}) \,\big\|\, (\tfrac{1}{2}, \tfrac{1}{2})\big) = 1 - H(\tfrac{1}{3})$: what the
lineages say about two doors that look alike. It is a small quantity of information, and it is the whole difference
between finding the car one time in three and two times in three.

A reader who sets the lineages aside treats the opened door as if it said nothing to tell the two doors still shut
apart. This is also why, in a closed and lawful domain, nothing measured is noise (§1.2). What a reading reveals
about one part it reveals, through the laws, about the rest, so a reading of another object bears on this one. To set
that reading aside as noise is to say that opening one door tells nothing about the others. Two identical
observations mean different things because of how each came to be there, and so anything that comes out of a
structured process must carry its trace (§1.9).

What can be predicted, or kept and used again, is structure. A value that can be taken from a cache in place of a new
computation holds nothing the computation would add, so the fact that it can be reused is itself evidence that
something lawful is there. Rissanen made the general point a principle of inference: of the descriptions of a body of
data, prefer the one that makes the whole description shortest, the description of the model included (Rissanen,
1978). A regularity that shortens the description is structure. Data that no description shortens are random in the
sense of §1.2.

Each case of this subsection, from the Sudoku square to the opened door, shows the one idea under the whole design: a
problem's structure carries information into any local question from outside it (§2.5). The laws of the running
instance turn seeing into a constraint problem (§3.5). A cell is carried from the anchors, the moments resolved in
full, by information the system already holds: the plate's drift and the line through the cell's own full positions.
So only its departure from the prediction is looked for (§12.1). Figure 40 shows one such step: the prediction,
and the light found a short way from it. A lawful removal changes what the rest of a picture means, as opening a door
does (the Monty Hall move), so each object the system takes out of a picture carries how it came out (§5.6, §6.6).
Each case in the memory, an example an expert has confirmed, keeps its source, its own lineage (§9.4). Where an
expert's call, made independently of the memory, confirms what the memory recalled for a new candidate, an object
taken out of a picture and not yet called, the reuse is evidence of structure in what the memory holds. The memory's
own answers confirm nothing (§1.14). A domain's laws also say along which dimensions an \<object> barely changes, and
so where the squint of §1.3 may read coarsely (§2.4). What the structure fixes, a reader must still work out.

### 1.6 Making Consequences Usable

The map and the rule that neighboring regions differ fix which four-color assignments are valid (§1.5). A
search that outlasts the universe and a propagation that takes seconds begin with the same premises and can
reach the same valid colorings. The difference is the work of getting there. The clues and rules of a Sudoku
likewise fix each square before a pencil touches the grid. The solver still has to find it.

Information theory says exactly what working it out adds. In Shannon's measure, it adds nothing. Let a reader hold
$S$ and $M$ of §1.2, now read, under a model that holds the laws, and let a quantity $X$ be fixed by them,
$X = f(S, M)$ for some function $f$. Then, for any question $Q$,
$$H(X \mid S, M) = 0, \qquad I(Q;\, S, M, X) = I(Q;\, S, M).$$
The first says that, given what the reader holds, nothing about $X$ is uncertain. The second says that having $X$ as
well tells nothing new about any question at all, since what is fixed by what the reader holds can add nothing to it.
The data-processing inequality of §1.2 says the same of any processing. To the ideal reader of §1.2, derivation adds
no Shannon information.

A real reader must still compute $X$, and until it has, $X$ is unavailable to it: it cannot be compared, combined or
acted on, or asked what follows from it in turn. The digits of π are the clean case (§1.2). A short program and a
digit's place fix the digit, so to a reader who holds the program the millionth digit holds no uncertainty at all.
Yet that reader does not have the millionth digit until the program has run as far as it. Nothing the digit says was
missing from the program. Running it makes the digit usable. The gap between possessing premises and having their
consequences in hand is where classical inference works, and story understanding with it (§1.7). It is the
computational form of unprocessed information (§1.2), counted in computation, not in bits.

The identity also marks what a derivation cannot do. A consequence holds nothing its premises do not, so it is never
new evidence for them: to count it as confirmation is to count the same information twice. What a consequence can do
is say which reading to take next, and a reading taken independently can then bear it out or not. Read as a rule for
memory, the same identity says that nothing computed from a memory's own answers can teach it (§1.14). Reading its
confirmed cases together can make usable what they hold, and can never add to it.

Two formal notions stand near this gap, as neighbors of it rather than names for it. Bennett defined an object's
logical depth as the time a standard universal computer needs to produce it from an input that is algorithmically
random (§1.2). He counted the digits of π, with the human body, among the objects that "contain internal evidence of
a nontrivial causal history" (Bennett, 1988). Resource-bounded Kolmogorov complexity asks for the shortest
description from which a device limited in time or space can produce an object. It can be far larger than the
unbounded measure, since a description that fixes an object need not be one from which a bounded reader recovers it
(Li and Vitányi, 2019). Both bring into account the work of derivation, which Shannon's measure leaves aside by
design: depth counts it as time, and resource-bounded complexity bounds it. Bennett offered depth as a measure of a
message's value, the work its receiver is spared. His example is an ephemeris, the table of §1.4, which holds no more
information than the equations of motion and the initial conditions it was computed from, yet saves its owner
computing them again (Bennett, 1988). Value in that sense is not significance as §1.7 uses the word: a long
computation is not thereby a significant one.

A design that hands its work to structure therefore needs a format in which consequences can be computed cheaply and
exactly. This paper's format begins with a digit.

A two-pan balance answers every weighing in one of three ways: the left pan sinks, the pans stay level, or the right
pan sinks. Written −1, 0 and +1, these are the digits of balanced ternary, in which every integer, negative or not,
has exactly one representation and needs no sign:
$$m = \sum_{k \ge 0} d_k \, 3^k, \qquad d_k \in \{-1, 0, +1\}.$$
A number's negative is written by swapping every +1 and −1, and a number is rounded to the nearest integer by
dropping the digits after the point. Knuth, who called it "perhaps the prettiest number system of all", found it
implicit in the old puzzle known as Bachet's problem of weights (Knuth, 1997). Weights of 1, 3, 9 and 27 units, each
set on either pan or left off, weigh every whole amount from 1 to 40. Shannon set out what such symmetrical
notations, in any odd base, offer a calculating machine: the digits carry the sign, rounding is truncation, and in
arithmetic "signs take care of themselves" (Shannon, 1950). The Setun, built at Moscow State University in 1958, did
its arithmetic in balanced ternary (Brusentsov and Ramil Alvarez, 2011).

The balance's three outcomes are the shape of every measured quantity in this paper. Each is written as one digit
against its static middle: below it, at it or above it. The middle is the metric's reference, read once for each
movie, cheaply, off the movie at its start, and held through the run (§7.2). A 0 at the middle is a reading made. The
reading's value is kept beside its digit, so the digit is a squint of the value (§1.3), and the record stays whole.
What the three values claim, and how a 0 that is a reading differs from a 0 that says nothing, §1.12 sets out. The
digits are written in banks of long vectors, and arithmetic on those vectors can do the work of a truth table.

Hypervectors are long vectors, thousands of dimensions wide, combined by a few simple operations (Kanerva, 2009). The
design cuts each into banks, one block for each kind of reading, in which each value a reading can take has a row of
its own (§7.1). A digit lights one of three rows. A word, a reading with named values such as the route by which an
\<object> came out, lights the row of its value. Read plainly, a place's vector is a ledger with an entry for every
answer any measurement can give. Each measurement ticks one entry, and an \<object>'s profile is the tally of its
places' ticks (§7.5). Two kinds of rows can serve. Random vectors of ±1 in $D$ dimensions are nearly orthogonal: the
cosine of two of them has mean 0 and standard deviation $1/\sqrt{D}$, about 0.044 at $D = 512$. Sylvester's rows are
exactly orthogonal, and his doubling builds them:
$$H_1 = \begin{pmatrix} 1 \end{pmatrix}, \qquad H_{2m} = \begin{pmatrix} H_m & H_m \\ H_m & -H_m \end{pmatrix}.$$
Any two distinct rows of $H_m$ agree in exactly half their places, so $H_m H_m^{\top} = m I_m$ (Sylvester, 1867).
Hadamard showed that a matrix of order $m$ with entries between −1 and 1 has a determinant no larger in size than
$m^{m/2}$, and reaches that bound exactly when its entries are ±1 and its rows orthogonal (Hadamard, 1893). Such
matrices bear his name. The carrier, the arithmetic object the vectors are written in, writes every bank in
Sylvester-Hadamard rows, 512 dimensions wide (§13.1).

A staircase light has a switch at the foot of the stairs and another at the head, and flipping either one changes the
lamp. Its rule is a truth table of four rows: the lamp is on when exactly one switch is up. Either switch alone tells
nothing about the lamp. The two together tell everything. A truth table is a function from a finite set of input
combinations to answers, so, written out, it is a vector with one entry for each combination. Multiplied by a
Hadamard matrix, the kind whose rows the carrier writes, the same vector gives the coefficients of a sum over the
inputs and their products. The table and that arithmetic are two views of one object.

In general, list the $2^n$ combinations of $n$ inputs, each ±1, and the table is a vector $f$ with one entry per
combination. Give each combination an exactly orthogonal code, and the table can be stored as the sum of its answers,
each written at its combination's code. Any entry is then read back by one dot product, the combination's code
against the store, which returns the entry times the code's length. Several paths to one answer are several
combinations with the same entry. The Walsh–Hadamard expansion reads the same vector another way. Every real function
of inputs in $\{-1, +1\}^n$ is one polynomial in them, multilinear and unique (O'Donnell, 2014):
$$f(x) = \sum_{J \subseteq \{1, \dots, n\}} \hat{f}(J) \prod_{i \in J} x_i, \qquad \hat{f} = 2^{-n} H_{2^n} f.$$
Each coefficient averages the table against one product of inputs. Read over the combinations in binary order (+1 for
0, −1 for 1), each product is a row of Sylvester's matrix $H_{2^n}$, of order $2^n$: hence
$\hat{f} = 2^{-n} H_{2^n} f$. Since $H_{2^n} H_{2^n} = 2^n I_{2^n}$, the same matrix turns the coefficients back into
the table. The table and its expansion are thus two views of one object, each recovered from the other with nothing
lost. The table says what the answer is at each combination. The expansion says how the answer depends on the inputs,
alone and together, and its products carry the interactions.

Figure 4 works the expansion for two inputs, with +1 for a switch up and for the lamp on. The staircase
light is XOR, and its expansion has a single term, $-x_1 x_2$: all interaction, nothing from either switch alone. AND
has all four terms. XOR's coefficients on each switch alone are 0 because their terms cancel in pairs, and those
zeros say as arithmetic what information theory says of uncertainty. With the switches set up or down at random,
either switch alone tells nothing about the lamp $F$, and the two together tell everything: $I(X_1; F) = 0$ and
$I(X_1, X_2; F) = 1$ bit. The match is exact for a two-valued table of independent inputs, each equally likely to be
+1 or −1. For such a table, an input's own coefficient is 0 exactly when that input alone says nothing about the
answer.

```
 Inputs (x1, x2), +1 for a switch up         (+1,+1)    (+1,-1)    (-1,+1)    (-1,-1)

 The rows of H_4, in Sylvester's order
    1                                             +1         +1         +1         +1
    x2                                            +1         -1         +1         -1
    x1                                            +1         +1         -1         -1
    x1 x2                                         +1         -1         -1         +1

 Two truth tables f, +1 for on or true
    The staircase light (XOR)                     -1         +1         +1         -1
    AND                                           +1         -1         -1         -1

 Their coefficients, (1/4) H_4 f                On 1      On x2      On x1   On x1 x2
    The staircase light (XOR)                      0          0          0         -1
    AND                                         -1/2       +1/2       +1/2       +1/2

 XOR on x1 alone: (1/4)[(-1)(+1) + (+1)(+1) + (+1)(-1) + (-1)(-1)] = (1/4)(-1 + 1 - 1 + 1) = 0

 XOR(x1, x2) = -x1 x2              AND(x1, x2) = -1/2 + x1/2 + x2/2 + x1 x2/2
```

*Figure 4.* A truth table and its Walsh–Hadamard expansion, for two inputs. Above, the rows of
Sylvester's $H_4$, each a product of inputs, read at the four combinations; in the middle, two truth tables as
vectors; below, their coefficients, a quarter of $H_4$ times each table. The staircase light's one coefficient
is on the product of the switches.

The expansion is computed from the table, so by the identity at the head of this subsection it holds nothing the
table does not. What it adds is access. Read entry by entry, the table gives the lamp at each setting of the
switches, and only a comparison across the entries shows that neither switch alone decides it. The expansion says so
in two coefficients of 0. To make a consequence usable is often no more than this: to write what is held in the form
in which the answer to the question asked of it stands in one place.

Over ternary inputs the expansion runs on other functions. A table whose inputs are digits in {−1, 0, +1} is a
function on $\mathbb{Z}_3^n$, the digit −1 read as 2. Its expansion runs on the characters of that group,
$x \mapsto \omega^{s \cdot x}$ with $\omega = e^{2\pi i/3}$, a complex cube root of unity (Vilenkin, 1947;
Chrestenson, 1955). The digits are the inputs, not the characters: the transform's entries are complex, though the
table's answers are real.

Vector-symbolic architectures compose codes with two operations (Plate, 1995; Kanerva, 2009). Bundling adds vectors,
and each member stays recognizable in the sum, much as a member of a set. Binding combines two vectors into a third,
unlike either, from which either can be recovered given the other, exactly in some architectures and approximately in
others. A table written as a disjunction of conjunctions can therefore be encoded as a bundle of bound terms, one for
each combination that gives the answer, and read by a decoder that compares a query with the bundle. That is an
encoding with a decoder, not an identity: a bundle is not an OR, and a binding is not an AND. Codes kept per bank
evaluate what adds over the banks, since a dot product over several banks is the sum of the banks' own dot products,
and the one cosine over the banks a question reads is built from such sums (§13.2). An interaction between banks, a
product term of the expansion, needs a code for the combination itself. One part of a place's vector, the facet
called the lenses' conversation, is such a code. In banks of its own it writes what several lenses say together at
one place, such as whether they count it as one cell or disagree (§7.1).

Not every ruling has to be written. Equal and opposite contributions sum to 0 by arithmetic alone. Shannon noted it
of the symmetrical notation: in adding a column, "any digit cancels its negative and these may be struck out from a
column without affecting the sum" (Shannon, 1950). Light does the same under destructive interference, where two
beams of equal amplitude and opposite phase leave a dark fringe. XOR's coefficient on one switch is 0 by the same
arithmetic. The 0 reads as no signal, with no rule written for it. What it means is the structure's to say (§1.10).
The dark fringe holds two beams, not none, and the switch whose coefficient is 0 still turns the lamp on and off.

The digit is also a unit of information. It carries at most $\log_2 3 \approx 1.585$ bits (§1.2), and exactly that
when its three values are equally likely. A digit of under 1.6 bits is enough, for four reasons drawn from this
section. The question is small: a categorical question with three answers needs at most $\log_2 3$ bits (§1.3). It is
asked as a change from a prediction, so a digit need carry only the uncertainty the prediction leaves, which
conditioning never raises on average (§1.2, §1.4). Readings combine. An \<object> is read at many places and in many
views, and by the chain rule of §1.3 what they say together is never less than what any one says. The limit is how
far the views are independent, not what one digit holds. And exclusion narrows the question, since what the structure
rules out need not be described at all (§1.5).

What one outcome says is its surprisal (§1.2),
$$s(x) = -\log_2 p(x),$$
and Shannon entropy is its average, $H(X) = \mathbb{E}[s(X)]$ (Shannon, 1948): the rarer an outcome, the more it
says. Between two views that agree nineteen times in twenty, an agreement carries $-\log_2 0.95 \approx 0.074$ bits
and a disagreement $-\log_2 0.05 \approx 4.32$ bits, nearly sixty times as much. That is the arithmetic behind the
attention §1.11 gives to dissent. Retrieval found the same law for words. A term found in $n$ of a collection's $N$
documents says more about the documents it is found in the rarer it is, and the weight Spärck Jones gave it, now
called its inverse document frequency, grows as $\log(N/n)$ (Spärck Jones, 1972): the surprisal of finding the term
in a document drawn at random. So a signal rare across a set of like \<objects> says more about the member that
carries it. Where such a set is quiet in some bank and one member holds a solitary signal there, that signal counts
twice over. It is rare, so it says much, and it stands alone in a quiet bank, so it is read cleanly, as the capacity
of a bundle makes exact.

Superposed codes interfere unless they are exactly orthogonal. Bundle $n$ random vectors of ±1 by adding them, and
read a member back by its dot product with the bundle. The member contributes $D$, and each of the other $n - 1$
contributes cross-talk with mean 0 and variance $D$, so the signal-to-noise ratio of the read is
$$\frac{D}{\sqrt{(n-1)D}} = \sqrt{\frac{D}{n-1}}.$$
It falls as $1/\sqrt{n}$ (Plate, 2003). In 512 dimensions, a member of a bundle of 9 random vectors stands 8 standard
deviations clear of its cross-talk; of a bundle of 33, 4; of 129, 2. A quiet bank is a cleaner bank, and a solitary
signal in it stands clearest. Earlier work on encoding DNA by one of us (Vinaik) found exactly this. There A-T and
G-C base pairs were written as an orthogonal pair of hypervectors, and a stretch of A-T pairs crowded the A-T vector,
while the G-C vector, holding less, stayed cleaner (§14.4). Joined to the rarity above, this is why a solitary signal
in a quiet bank identifies twice over.

The carrier meets this law by construction. Each kind of reading has a bank of its own, so no reading crowds
another's (§7.1). Within a bank, exact rows remove the cross-talk itself. Every cross term between Sylvester-Hadamard
rows is exactly 0, so a bundle's dot product with a row returns $D$ times that row's count, whatever else the bundle
holds, and every count reads back exactly (§13.1). A solitary signal in a quiet bank therefore reads back exactly,
whatever the rest of the vector holds, and what it says is set by its rarity. Exact rows limit a bank to at most $D$
values, and a bank needs only as many as its reading has: three for a digit, a handful for a word. Exact
orthogonality sorts each reading into a row of its own, the value is kept beside the digit (§7.2), and nothing is
carried through approximate arithmetic. The substrate is therefore an efficiency layer: a cheap, exact filter, not a
store of values.

Last, the vectors give measurement and reasoning one format. Every reading has an exact address in the carrier
(Figure 43), so writings can be added together and each read back exactly (§13.1). A measurement so written
is already a symbol that a reasoner can compare and combine, and §1.15 takes up what this gives classical
intelligence. The language is set out in §7, and Figure 25 writes one nucleus in it. A consequence worked out once
need not be worked out again if it is kept, and a reader that keeps what was confirmed, and what failed, reads each
new case through what it kept.

### 1.7 Remembering and Understanding

A baker expects a dough to double in an hour, and on a cold morning finds it barely risen. What the baker keeps is
the departure: the dough rose far less than expected, and the kitchen was cold. On the next cold morning the baker
gives the dough longer, and the mistake is pre-empted. Nothing about particular loaves is kept. What is kept is how a
typed object, a dough, departed from what was expected of it, in one of a few contexts. This is learning in the
classical sense: a departure from the expected, kept with how it was off and in what context, so that when the
context recurs the mistake is pre-empted (Minsky, 1986; Winston, 1970). What such learning keeps concerns roles
assigned to typed objects in a finite space of valid contexts, never positions or data points (§8.1).

Learning so defined goes where the information is. An expectation that holds with probability $p$ is confirmed with
surprisal $-\log_2 p$ and fails with surprisal $-\log_2 (1 - p)$ (§1.6). At $p = 0.99$, a confirmation carries 0.0145
bits and a failure 6.64. A memory's first cases carry much, since before them nothing was expected. Once its
expectations hold, a confirmation carries little and a departure much, and the departures are where the learning is.
A context is structure in the sense of §1.5. The memory holds each expectation under its context, so what is left to
learn is only what the context does not already settle.

Minsky's K-lines are memories of success. A K-line is attached to the agents active when a problem was solved.
Activated later, it re-creates a partial state like the one that solved it, and so remembers methods rather than
answers (Minsky, 1979). In the design, an expert's call, written as one digit on each question it speaks to (§1.12),
is kept whole as a case, with its source, and the cases of one answer form that answer's K-line. Each case's bundle,
every reading present over its places at every scale, is a cue of that K-line, and recall returns the interpretation
the case confirmed, with the procedure that interpretation calls for (§8.1, §8.2). Cases are compared one at a time,
since a sum alone would lose which readings occurred together in each case (§8.1).

Censors are memories, or laws, that prevent an interpretation. Much of what an expert knows is negative, knowledge of
what not to do, and it can shape a search before the search begins (Minsky, 1994). In information terms a censor is
knowledge by exclusion (§1.5). Of $N$ equally likely interpretations, a censor that rules out all but $N'$ supplies
$\log_2 (N/N')$ bits: one that rules out half supplies a bit, and one that leaves one in eight supplies three. A
law-given censor forbids outright, as the law that no two cells merge does. A remembered censor is a confirmed case
whose −1 digit pushes against an interpretation.

Winston's program learned the arch from drawings of blocks: two standing posts that hold up a lintel. A drawing whose
posts touch taught it that the posts must not touch, and one whose lintel the posts did not hold up taught it that
they must support it. Each was a near miss, in Winston's sense: a failure that differs from the concept being taught
in only a small number of significant points. His learner could learn from one example when a single difference
localized the correction (Winston, 1970), and that case is this paper's definition: a confirmed failure that differs
from a right answer in one significant, nameable way (§8.6). The information argument is exact. Suppose a failure
differs from a concept's description in $m$ of its relations, and one of them is why it failed. With the $m$ equally
likely, the failure leaves $\log_2 m$ bits unresolved about which one, and with $m = 1$ it leaves none and names the
relation. A failure that differs in several ways leaves that question open, and teaches nothing until failures like
it share one consistent difference (§8.6).

Fitting Winston's learner into K-lines, Minsky found two pieces wanting: a way to point to prevention, for which he
saw no easy way, and a way to detect differences, which he only sketched (Minsky, 1979). The design's exact substrate
supplies both. The exact decode of two profiles names where they differ, bank by bank and metric by metric (§7.6). A
near miss so named writes, as its cases decide, a censor of the answer that failed, a split K-line that claims only
what its successes share, or nothing, while the failures wait (§8.6). The censor, stored with the failure's bundle as
its key, is the pointer to prevention (§8.2, §8.6).

Where the memory draws a line on a candidate, as the clean-up does, the line divides the places the candidate keeps
as cell from those it gives up as noise. Each remembered case acts on it by the digit its call wrote (§8.3). A
positive case is an attractor that draws the line toward what resembles it, a remembered censor is a repulsor that
pushes it back, and a case whose digit is 0 does neither (Figure 33). The memory moves the line by adding cases,
while the rules stay fixed (§10.4). In a drawing, a remembered censor weighs and never vetoes, while in recall that
assigns an answer, a censor written from a near miss vetoes its one answer within its trust radius, the level above
which a resemblance is no accident (§8.4, §8.5). The bundle itself decides nothing. It holds what was present.
Recognition against confirmed cases and near misses decides (Figure 30): resemblance to confirmed cases that is no
accident, under the censors written from near misses, with the answer assigned by concurrence (§11.2).

An expert teaches the memory once, from a few dozen cases (§9), and information says where the calls should go. A
call on a candidate the memory already reads plainly confirms an expectation and carries little, while a call where
its cases nearly tie settles what the memory leaves most open, and carries the most. So the structure proposes,
resemblance takes the easy half, and the expert calls the hardest candidates (§9.2). Few cases suffice for two
reasons: the space is constrained, and each case is kept whole, its surroundings with it, so that one call writes a
digit on every question it bears on (§9.2). The expert's teaching instantiates the memory. A mature memory goes on
learning with no one annotating each object that fails to match a case exactly, and a new case joins it only when
something independent of the memory's own answer confirms it: the guard of §1.14. This is the memory that §8 to §11
build.

A memory lets us use a case that was confirmed before. In a story, the reader also has to work out what the
events imply. Winston's strong story hypothesis holds that the mechanisms by which people tell, understand
and recombine stories distinguish human intelligence from that of other primates (Winston, 2011). We take
from that hypothesis about people the machinery built to explore it. Genesis reads short stories in simple
English, a summary of *Macbeth* among them. It can derive consequences the story never states because it
brings commonsense rules to the reading, as a decoder brings side information (§1.5). Those rules differ in
what they license, which is to say in the warrant they carry (§1.10).

A deduction rule asserts its consequent whenever its antecedents appear: if one person kills another, the other
becomes dead. An explanation rule asserts nothing new. It connects an effect already in the story to a cause already
there, when nothing else explains the effect, as anger may explain a killing. An abduction rule supplies a cause
whenever its effect appears, as a reader who takes murder to bespeak insanity reads every murder so. A presumption
rule supplies a cause only in default of any other, and an enablement rule supplies what an act requires, as a
stabbing requires a knife. A censor rule forbids what another rule would infer: one who has become dead cannot become
unhappy, though harm otherwise makes the harmed unhappy (Winston, 2011; Winston and Holmes, 2017).

Genesis searches the elaboration graph these connections form for concept patterns, such as revenge, a harm leading
through a chain of causes of any length to a harm in return. A pattern compresses an event chain into one named
concept, found where the story never uses the name. Genesis also revises. Asked how its reading would change had an
event been added or taken away, it reads the story again and reports what changed. And a question can change what it
reads: asked one, it can recall a belief its reader holds, place the belief in the story and connect it, where its
first reading made no such connection (Winston and Holmes, 2017).

Regenesis, a deterministic port of Genesis by one of us (Vinaik), checked unit by unit against Winston's engine,
holds the reading to two disciplines. Every derivation names the rule that produced it and the stated facts it rests
on, so that it can be read back and checked. And where nothing follows, the engine abstains: it says that the story
does not say, and leaves the gap unfilled. It recovers what the events imply and imports nothing they do not. Where a
role in a reading cannot be filled, it does not guess. It asks the person using it, and folds the answer back in with
where it came from: a Socratic question that names what a teacher must supply.

Regenesis also ranks what it derives by significance, a weighting set out in an account of its own (Vinaik):
surprisal (§1.6) turned inward on its own reasoning. A derived fact is reached by a chain of $n$ hops through the
rule graph. Its significance is the surprisal that chain would have if each hop were taken by chance among the
branches the graph allowed:
$$\text{significance} \;=\; -\log_2 \prod_{i=1}^{n} \frac{1}{b_i} \;=\; \sum_{i=1}^{n} \log_2 b_i,$$
with $b_i$ the number of branches open at the $i$-th hop. A chain whose every hop was forced, each $b_i = 1$, has
significance 0 however long it is. Significance is depth weighted by the freedom the graph afforded, never depth
alone. The ranking is read off the finished derivation and suppresses nothing. It licenses nothing either: what a
reading may assert is set by the warrant of the rules it used (§1.10), however surprising its chain.

The same account weighs a rule by how much more becomes derivable once it is added to the rule graph, and the largest
gain comes from a rule that joins two parts of the graph that were apart. A second part of that account, which it
presents as design and conjecture, follows the engine as it teaches itself rules across many stories. It argues that
the inferences worth having are of this kind: such a rule and the rule that leads into it are complementary, and with
both in the graph, more becomes derivable than the sum of what each adds alone. The staircase light is the extreme
case of this synergy (§1.6), where neither switch alone says anything about the lamp and the two together say
everything. Here the synergy is in what becomes derivable rather than in bits.

Some domains are stories in a literal sense, and the running instance is one. A cell's life is a narrative with
gates. It grows, checks that it is ready, copies its DNA, checks the copy, and divides only when each checkpoint has
passed. A division is the turn of that story, and it is read along the cell's track, from its light over time,
against the two stories of division and continuation (§12.6). One chapter of the cell's story, the copying of its DNA
and the repair of the copy, shows where a correction's information comes from: from outside what is corrected.

### 1.8 Correction From Outside

Read as a string of letters and nothing more, the misspelled word *recieve* does not say what was meant. A reader
corrects it at once. The reader uses information the string does not hold: the dictionary, the sentence around the
word, the subject of the page. The correction seems to create information only if the string is taken to be the whole
world. A correction is a consequence drawn from what surrounds an error, never from the error alone.

DNA does the same at the scale of molecules. It is a key inspiration of this design, and of its vectors above all,
and its repair is a large part of why the design looks as it does. A cell copies its DNA before it divides, and it
corrects the mistakes the copying makes. Restricted to the primary strand, the sequence of bases alone, that
correction would be impossible. A strand that has suffered a substitution holds no trace of which base was meant, and
repair would seem to gain information from nowhere. The information comes from outside the strand: from the template
strand that was copied, from the marks that tell the template from the copy, from the repair proteins, from the
strand's local environment, and from its structure, secondary to quaternary.

Mismatch repair shows where the information comes from (Kunkel and Erie, 2005). After a strand is copied, repair
proteins find a place where the two strands fail to pair, such as a G across from a T (Figure 5). A mismatch
is a measurement of disagreement. It says that the strands differ here, and nothing about which base is wrong. It is
a measurement in the sense of §1.1, true of what it touches, while which base to change is a meaning (§1.10), and the
structure must supply it. In the language of codes, a base and its partner carry one message twice, once directly and
once as its complement. That is a repetition code of length two, whose codewords differ from one another in both
places, and such a code detects any single substitution and corrects none (Hamming, 1950). What turns detection into
correction is a mark that tells the parent strand from the new one. In *E. coli*, the parent's GATC sites carry a
methyl group that the new strand has not yet received. In eukaryotes, the breaks in the new strand and the
replication machinery mark it (Kunkel and Erie, 2005). Repair then presumes the parent right, removes a stretch of
the new strand around the mismatch, and copies it again. The mark is side information (§1.5). It turns an error, a
wrong copy that nothing identifies, into an erasure, a copy known to be suspect, and two copies can fill one erasure
(§1.14).

```
                 m
 Parent    5'-G--A--T--C--A--G--T--C-3'       m  The parent's mark: in E. coli, a methyl group on
              |  |  |  |  |  :  |  |             the A of GATC, not yet added to the new strand
 New       3'-C--T--A--G--T--T--A--G-5'       :  A mismatch: G across from T

 The pair alone:  Two copies disagree, and neither says which is wrong: detected, not corrected
 With the mark:   The new strand's T is the suspect. A stretch of the new strand around it is
                  removed and copied again from the parent, which puts C across from G
```

*Figure 5.* Mismatch repair, error correction from outside the strand.

The energy comes from outside the strand as well. Drawn wide enough to hold the template, its marks, the repair
proteins and the strand's surroundings, the system violates nothing. As §1.2 noted, living matter keeps its order by
drawing order from its surroundings (Schrödinger, 1944), and the thermodynamics of open systems makes this exact
(Nicolis and Prigogine, 1977). A system's thermodynamic entropy $S_{\text{th}}$ changes by what it exchanges with its
surroundings and by what it produces within, $dS_{\text{th}} = d_eS_{\text{th}} + d_iS_{\text{th}}$, and only the
production is bound to be nonnegative, $d_iS_{\text{th}} \ge 0$. The exchange may be negative. Order can therefore
grow inside a system while the thermodynamic entropy of the system and its surroundings together never falls.
Thermodynamic entropy, a physical quantity measured in joules per kelvin, is not what this paper means by entropy
unqualified (§1.2), and its symbol carries a subscript to keep it apart from the $S$ of §1.2. The two meet here all
the same, because information is physical. A correction maps a wrong state and the right one to the same right state,
a logically irreversible step, so it must give off heat: at least $k_BT\ln 2$ for each bit it erases (Landauer,
1961). That energy, too, is drawn from outside the strand.

A second mechanism shows where the energy enters. A polymerase or a ribosome tells a right substrate from a wrong one
by the difference $\Delta G$ in how strongly they bind. At equilibrium that difference alone leaves an error fraction
set by the Boltzmann factor. Hopfield and Ninio showed that a proofreading step, an irreversible step driven by free
energy after which the substrate is checked again, can bring the error fraction toward its square (Hopfield, 1974;
Ninio, 1975):
$$f_0 \approx e^{-\Delta G/k_BT}, \qquad f \approx f_0^{\,2},$$
with $k_BT$ the thermal energy. If binding alone leaves one error in a hundred, one proofreading step can leave one
in ten thousand. The energy buys discrimination: the same difference in binding is read twice. It does not buy
specification. The drive is nonspecific, the same for right and wrong substrates, and which substrate is right still
comes from the template.

Once an \<object> is known, its laws predict what it does to its surroundings, and the prediction can be subtracted:
deterministic error correction by a model. Light is the plainest case. A source that emits power $P$ sends all of it
across every sphere around it, so at distance $d$ its intensity is $P/4\pi d^2$: the inverse-square law. A
fluorescent source seen through a microscope's objective obeys the same law out of focus. The cone of light the
objective collects from it crosses a plane at distance $d$ from the source as a disc whose radius grows with $d$, so
its light per unit area falls as $1/d^2$. A bright source's halo is that light, and the law lets it be computed. Let
a source of radius $r$ have peak light $L_0$ above the camera's dark, and let $\sigma$ be the camera's flicker
(§1.2). The halo, and the distance at which it sinks into the flicker, are
$$L(d) = L_0\left(\frac{r}{d}\right)^{2}, \qquad d^{\ast} = r\sqrt{L_0/\sigma}.$$
A source a hundred times brighter than the flicker reaches ten times its radius. A model exact enough to subtract a
source's halo is a model of the source: of where it is, how large and how bright. The correction and the description
are one computation.

The same move serves a whole description. Two human genomes are more than 99% identical, so a genome can be written
as its differences from a reference. James Watson's genome, about three gigabytes as a sequence, took about four
megabytes when stored as its differences from a reference genome and from a map of common variants (Christley, Lu, Li
and Xie, 2009). The references are side information the reader already holds (§1.5), and the difference is the
signal. A reference made from many genomes has positions at which they differ. The standard ambiguity codes write
such a position as the set of bases found there (Cornish-Bowden, 1985). Earlier work by one of us on encoding DNA
(Vinaik) wrote it instead as a statistical superposition of those bases, so that subtracting the reference left only
what was particular to the genome at hand (§14.4).

The thesis puts each of these to work. The structure takes each cell out of the volume together with its halo,
computed in depth by the inverse-square law (§5.5, §6.5), so the light a known cell spreads is explained by its
source and never read as signal of its own (Figure 22). Figure 23 draws the halo removal in a side view of one
cell. Every place's vector carries every scale it belongs to, because the structure around a place, like the template
of a strand, holds the information its own reading lacks (§7.1). Every digit of the language is a departure from its
static middle: a reference and its difference (§7.2). And the carrier in which every vector is written began in the
earlier work on DNA (§14.4). A known source, taken out with everything its laws say it caused, leaves behind a
problem of its own.

### 1.9 The Residual

A faint star beside a bright one is hard to see. The bright star's light does not stop at its edge: the telescope
spreads every point of light into a small disc with rings around it, and the faint star sits inside that spread. An
astronomer who knows the bright star's brightness and the telescope's response to a point can compute the bright
star's whole image, spread and all, and subtract it. What remains is a picture of the same sky, with one source
fewer, in which the faint star stands clear.

**The Wayfinder thesis**, named after earlier work by one of us (Vinaik), states the general move. In a structured
domain, remove the plain part of the problem, classified structurally, together with everything its laws say it
caused. What remains is the same kind of problem with added context: fewer and more ambiguous \<objects>, with the
strong signal that masked them gone, and more structured than before, because what was taken is now known. It is not
random noise. Read it again by the same means. The removal discards nothing. What is taken out is kept, with its
light and with how it came out, as a finding (§6.6): it leaves the problem, and never the record (§1.2).

There are finitely many \<objects> in a picture. Each is counted once and no two occupy one space (§3.3).
Once the system resolves one, its places are held and its spread light is explained. This rules out
alternatives for every later decision that concerns those places or that light. The laws admit strictly
fewer states after the removal. We have a smaller problem, and the finding we kept changes how we can read
it.

For signals that add, information theory states the move exactly. Let a received signal $Y$ carry two sources, a
strong $X_1$ and a weak $X_2$. The chain rule of §1.3 divides what $Y$ says about both into what it says about the
strong one, and what it says about the weak one once the strong one is known (Cover and Thomas, 2006):
$$I(X_1, X_2; Y) = I(X_1; Y) + I(X_2; Y \mid X_1).$$
Nothing is lost by peeling. Taking the strong source first, then the weak one with the strong one removed, recovers
all that $Y$ says about both. The second term is the residual problem, and its added context is the conditioning, the
knowledge of what was removed. When the two sources are independent, that context can only help,
$I(X_2; Y \mid X_1) \ge I(X_2; Y)$: the weak source says at least as much in the residual as it says beside the
strong one.

On a channel with Gaussian noise of power $N$ the difference can be large. Let the strong source arrive with power
$100N$ and the weak one with $3N$. A decoder that has not yet resolved the strong source can only count it as noise,
the limit of its model (§1.2). Read beside it so, the weak source carries, for each use of the channel,
$$\tfrac{1}{2}\log_2\!\Big(1 + \frac{3N}{100N + N}\Big) \approx 0.02 \text{ bits}.$$
Read once the strong source has been decoded and subtracted, it carries $\tfrac{1}{2}\log_2(1 + 3) = 1$ bit, nearly
fifty times as much. The two together, the strong source decoded first beside the weak one and the weak one after it,
reach $\tfrac{1}{2}\log_2(1 + 103) \approx 3.35$ bits, the most the channel can carry for both (Cover and Thomas,
2006).

This is superposition coding with successive decoding, introduced for broadcast channels (Cover, 1972). In practice
it is successive interference cancellation: decode the strongest signal, rebuild it, subtract it, and decode the next
(Verdú, 1998). Radio astronomy found the same loop for pictures. Högbom's CLEAN finds the brightest point of a map,
subtracts there the instrument's response to a point source, scaled to a fraction of the peak, records what it took,
and searches the residual again (Högbom, 1974). That is nearly step for step how the structure takes out a cell with
its halo (§5.5, §6.5). Figure 15 shows the residual it leaves: the same kind of picture, with fewer and fainter
cells.

Peeling decoders resolve a code's erasures one symbol at a time. Each symbol found is substituted into every check it
enters, which can leave another check with a single unknown, and the decoding runs on (Luby, Mitzenmacher,
Shokrollahi and Spielman, 2001). Where no check is left with a single unknown, the peeling stops. What resists it is
a smaller, harder problem that needs a structure of its own. The design meets the same point, and answers it the same
way. Its rounds take out what the structure resolves and read again what is left (§5), and Figure 17 follows one
slice of a crowded plate through them. The questions they leave open, each typed by how it arose, go to agencies of
their own, each a learner with one question, taught against its own clean signal, its oracle (§11). Where an agency's
learning does not settle, the answer is more structure, not more memory: the Wayfinder move, made once more (§11.4).

The removal also changes what the rest means, by the Monty Hall move of §1.5. Two closed doors that look identical
mean different things because they carry different lineages, and so it is with \<objects> in a residual. Two that look
alike may have come out differently (Figure 24). One may have been resolved plainly in a first pass, another found
only beneath an \<object> already taken, or only by a search the structure aimed at a place where light was left
(§5.6). What each means depends on that trace, so each carries it (§6.6). The clean-up of §10 reads each candidate in
the residual, where a neighbor's light no longer reads as the candidate's own (§10.2). An X-ray shows the same move.
A nodule seen through a rib stands clear once the rib is taken out together with the shadow its law says it casts
(§14.2).

A faint object can stand clear because of the removals around it, and we can say why it now stands clear.
Whether we may call it a cell is still a question of warrant (§1.10). The consequences we have derived
follow from the laws, rules, references and lineages we hold. To authorize an assertion we need to know how
far those grounds reach.

### 1.10 What a Reading May Say

The thermometer of §1.1 measured the temperature of what it touched, and we left open what its reading means. What a
reading may assert turns on exactly that. Core temperature is an inference, from where the thermometer was and from
how that place relates to the body's core. Fever is a meaning: a temperature read against what is normal for this
person, at this hour, by this route. Neither is in the instrument. Both belong to the structure of the problem, which
must be laid out and reasoned over: the anatomy that relates the mouth to the core, and the physiology that relates a
raised temperature to an infection. Placed by that structure, the simplest instrument there is can settle a question
it cannot see: whether an infection is hidden somewhere in the body. It settles that only as far as the structure
allows. A high reading taken just after a hot drink says nothing about infection. What the reading means is a
question of Weaver's second kind, the kind this section opened with, and the structure answers it, not the
thermometer.

A smaller case draws the line between a measurement and a claim. Suppose a lens reads a set and reports that it holds
the integers 3, 5 and 7. Then "this set holds only odd primes" is true of the set as measured. It is one reading
under one possible interpretation, since the same three are also three consecutive odd numbers. It says nothing about
the process that made the set, about which interpretation is right, or about whether the set is complete. "This set
will always hold only odd primes" is a claim of another kind, about the process, and no single reading can make it.
One more iteration can refute it, and not only by adding a member. Run on other inputs, the process may return 2, 4
and 6, nothing added and every member changed, and the same lens that read 3, 5 and 7 reads the refutation. That lens
could make the claim only by a run over every possible input. A second lens offers another route. It measures whether
the set is complete as it stands, and the claim then follows from the two readings together, under the interpretation
the problem's structure supplies. That conjunction is one route to the claim among others. On any route, the step
from what was read to what the process will do is taken by the structure, never by a reading alone.

What a lens may assert is fixed by where the structure places it. We call this its **warrant**: what the structure,
read together with a measurement, licenses the measurement to assert, and nothing beyond it. Warrant is not
certainty. No real domain's laws are inviolate, so a warranted assignment can meet a case that violates them. A case
that defeats the assignment in one nameable respect is a near miss (§1.7), kept and learned from. Conclusions
licensed by default and withdrawn when an exception appears are the subject of nonmonotonic reasoning, in which
adding a premise can take a conclusion away (McCarthy, 1980; Reiter, 1980). Warrant follows that logic: a near miss
can overturn it.

Information is not warrant. A reading carries information about a question, in Shannon's sense, when it lowers that
question's uncertainty on average over everything that might be read. Whether it may answer the question in the case
at hand is another matter, which the structure decides. High readings in general carry information about infection in
that sense, and the one taken after a hot drink is an exact measurement of the mouth. Still it may assert nothing
about infection. Warrants also differ in what they license. A strict warrant licenses an assignment or a rejection. A
directional warrant licenses only evidence, which other readings must join before anything is assigned (§1.12). The
kinds of rule in the story understanding of §1.7 differ in the same way, by the warrant each carries.

Dretske's account of knowledge is the nearest philosophical neighbor (Dretske, 1981). For Dretske, a signal carries
the information that something is so when, given what the receiver already knows, the signal makes it certain, though
what the receiver knew alone did not. Warrant rests, as there, on what is already known, which here is the structure.
It differs in staying open to the near miss.

Meaning, kept apart from measurement in this way, runs through the paper. Seeing is describing, and a description
says what objects are, which no measurement says alone (§2.1). No single number means anything (§7.7). Each question
the system asks has its own agency, whose oracle establishes that question's answers (§11). Along a track, a strong
but imprecise sign of division only leans, and commits nothing alone (§12.6). Where several readings bear on one
question, the structure must also say which of them may decide it.

### 1.11 Authority, Agreement and Dissent

Many views of one \<object> recover together what none recovers alone (§1.3), yet not every view may decide every
question. Clinical epidemiology names the two kinds of authority a test can have, with two mnemonics (Sackett,
Haynes, Guyatt and Tugwell, 1991). SnNout: a highly sensitive test, when negative, rules a condition out. SpPin: a
highly specific test, when positive, rules it in. Bayes's rule shows why. Write $\mathrm{sens}$ for the chance of a
positive result when a condition $D$ holds, and $\mathrm{spec}$ for the chance of a negative result when it does not.
A positive result then leaves
$$\Pr(D \mid +) = \frac{\mathrm{sens} \cdot \Pr(D)}{\mathrm{sens} \cdot \Pr(D) + (1 - \mathrm{spec}) \cdot \Pr(\bar{D})}.$$
A test that never fires without the condition, with $\mathrm{spec} = 1$, leaves no false alarm in the denominator, so
its positive settles presence however many cases it misses. Bayes's rule for a negative result gives the mirror
image: a test that never misses, with $\mathrm{sens} = 1$, leaves no case among its negatives, so its negative
settles absence however often it fires on nothing. Clinical tests seldom reach either limit, and the clinic keeps the
mnemonics as rules of thumb. A lens takes the same standing only where the structure gives it: where a law of the
domain, not a run of past successes, says on which side the lens cannot err. Even then the standing is a warrant in
the sense of §1.10, open to a near miss (§1.7).

The two kinds of authority belong to two kinds of lens, which Figure 6 draws as sets. A wide lens holds every
candidate a question is about, and extras. What it holds settles nothing, since the extras are among what it holds.
What it does not hold can be cleared outright, by a decision kept as a record, never a discard (§1.2, §5.2). This is
reading by exclusion, by which a reading poor at finding a signal can be reliable at saying where the signal is not
(§4.6). A narrow lens speaks rarely, and is knowably correct where it speaks, so there it settles. Its silence
settles nothing, since most true instances pass it by unremarked, and so its silence is never used to reject. We call
such a lens **first among equals**: no stronger than the other views, but entitled to assign meaning where it speaks,
even while the others are uncertain. The senior filter of stage 1 is a narrow reading of this kind, on whether a
place is black. It fires only where a place holds no light above the camera's dark, a meaning the camera's physics
defines (§1.1). There it is right, and it decides alone: the place is black, and so knowably not signal (§5.2). Along
a track read for division, a rare and precise sign of the split, named with the expert, is another narrow reading:
where it shows, it fixes which chapter of the cell's story that moment belongs to (§12.6). Because a narrow reading's
silence settles nothing, the step that commits a cell counts such a reading for and never against (§5.5).

```
 +-----------------------------------------------------------------------------------+
 | The field                                                                         |
 |   +---------------------------------------------------------------------------+   |
 |   | What the wide lens holds: Every true one, and extras                      |   |
 |   |   . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   |   |
 |   |   :  The true ones, which no one view sees whole                      :   |   |
 |   |   :   +-----------------------------------------------------------+   :   |   |
 |   |   :   | Where the narrow lens speaks: Never on a false one        |   :   |   |
 |   |   :   +-----------------------------------------------------------+   :   |   |
 |   |   . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   |   |
 |   +---------------------------------------------------------------------------+   |
 +-----------------------------------------------------------------------------------+

   Outside the wide lens    Cleared: The wide lens misses no true one (SnNout)
   Inside the narrow lens   Settled: The narrow lens never speaks on a false one (SpPin)
   Between the two          Open: Neither what the wide lens holds nor where the narrow
                            lens is silent settles anything; the other views must speak
```

*Figure 6.* Two kinds of authority, drawn as sets. The dotted line, the true ones, is what the views recover
together.

Seniority orders two lenses that read one question in turn. The senior, weak but knowably correct where it speaks,
has full authority there. The junior, the stronger reading, refines only where the senior abstains, and never
overrules it. Stage 1 orders its two filters so, the camera's dark before the local haze (§5.2). The order is one of
authority, not of strength: where the senior speaks, a law has already settled the place, and a stronger reading has
nothing to add there.

Suppose two readings disagree, one with strict warrant and one with directional warrant. The strictly
warranted finding stands whichever reading came first, even when the directional reading is finer. Its
disagreement still tells us something. We keep it with the circumstances in which it arose, a departure from
the expected in the form a correction can use (§1.7, §8.6).

Correct views can disagree, and then the disagreement is information. Anglican theology traces three sources of
authority to Richard Hooker, who set them in order: scripture, reason and tradition (Hooker, 1597). A later image
makes them the three legs of one stool, each a true authority and none the whole. When two disagree, neither is
thereby wrong, and the disagreement is what the reasoning must take up. Instruments show the same thing plainly. A
navigator who reads north from a magnetic compass and from the pole star may find the two several degrees apart.
Neither instrument is wrong. The compass reads the earth's magnetic field, and the star marks, within a degree, the
axis the earth turns on, so the gap between them, the magnetic declination, is a fact about where the ship is. A
disagreement says most between views that usually agree, since the rarer an event, the more it says (§1.6).

Between such views a disagreement works as a failed check: it flags that something about the object is not as their
usual agreement assumes. One check flags, and several together can place. A single parity bit over a block detects
that one bit has changed, but not which one. In Hamming's code of seven bits, three parity checks each read four of
the positions, chosen so that each position is read by its own set of checks. When one bit has changed, the pattern
of failed checks spells its position in binary (Hamming, 1950).

A committee of views decides positively, negatively, ambiguously, or by a majority with its dissent recorded, and for
each ruling it needs a contract, written before it sits. A majority can be such a contract: a rule for when to rule,
never what makes a ruling correct. The contract looks downward. It asks which violations, of what strength, would
bring an assignment down, never how many signals add up to one. A ruling that stands is warranted and open to defeat
(§1.10), and a violation that defeats it in one nameable respect, kept with how the ruling was off, is a near miss
(§1.7).

Three of the design's contracts have this shape. Each names what defeats an assignment, and in none does a weight of
agreement outvote a dissent. At the commit, the step at which the structure takes a cell out of a picture, a cell is
taken where the readings that can speak, each read apart, concur, and it stays for the next round where they disagree
or abstain (Figure 16 shows the abstentions). Truth is assigned by concurrence, and refused on disagreement (§5.4,
§5.5). The structure's word "one cell" for a candidate needs at least two families of readings for it and none
against, so one family against defeats it (§9.1). A family is the readings of one source. They are not independent of
one another, so they count once, and no evidence is counted twice (§1.6). In recall, one answer standing is recalled,
two or more are a disagreement, which is kept, and none is an abstention (§11.2). A view that may decide must be able
to say no as plainly as yes, and to say nothing at all.

### 1.12 Yes, No and Nothing Said

Yes, no and nothing are three claims on one question: evidence for, evidence against, and nothing said. A binary
symbol has room for two of them. It must pass the third off as one of the others, silence as a no or a no as silence.
A ternary digit keeps the three apart, and reasoning built on it can therefore settle a question or say that it
cannot (§1.14). We choose the balanced-ternary digit for what it can say, and for its arithmetic. Written in the
banks of §1.6, with one kind of reading to a bank and one exactly orthogonal row to each value, the digits make a
typed, orthogonal code, and each digit's sign gives it a direction. Simple operations run through the encoding
itself. A value is negated, and a claim inverted, by swapping every +1 and −1. In a dot product two different rows
cancel exactly, so values written in one bank never blur into each other (§7.1), while in a bundle a +1 and a −1
light two rows, and each is counted (§7.2). What the three values claim depends on the warrant behind them (§1.10).
Where a reading has a strict warrant for a question, its digit assigns (+1), rejects (−1) or abstains (0). Where the
question lies beyond the reach of any one reading, a digit only points, as evidence for, evidence against or
abstention, and the answer comes from several readings together (§1.11).

In a constrained domain, an answer also has more than one kind of alternative. Binary logic offers A or B. A
constrained domain offers A, its inversion, or something else entirely. The inversion turns every +1 that A writes
into −1 and every −1 into +1. The third is a claim orthogonal to the question A answers. We call this **constructed
orthogonality**. The arithmetic of the digits does not supply the third option. It is constructed, by keeping
questions apart, so that one claim can speak to one question and stay silent on another. It is a property of the
claims (§8.3), distinct from the exact orthogonality of the rows that carry them. A call, an expert's word on a
candidate, writes one digit on each question it speaks to, and across two questions the calls of a domain take a
region of the three-by-three table of digit pairs. The running instance asks two such questions of a candidate or a
region: whether it is noise, light resolved to belong to no cell (§1.2), and whether it is a cell. On these the calls
take four of the nine places (§8.3):

| Digit on noise | −1 on cell | 0 on cell | +1 on cell |
|---|---|---|---|
| +1 | Noise | Not used | Not used |
| 0 | Not used | An abstention | Not used |
| −1 | Not used | Not-cell-not-noise | A cell |

A cell and noise are each other's inversion, which swaps +1 and −1 and leaves the abstention fixed. In the table they
lie on one diagonal, on either side of the abstention. Not-cell-not-noise lies off that diagonal, in the column of 0
on cell. It writes −1 on noise and nothing on cell: a claim against noise that is silent on cell. An expert says it,
for one, of a region holding several cells: certainly not noise, and not one clean cell either (§8.3 gives the
others). Its name says not-cell, yet its digit on cell is 0, not −1, since a region that is not one clean cell is no
evidence against cell. No single binary symbol per question can say "not noise, and silent on cell". A binary digit
on cell must turn the silence into a yes or a no, and either passes one claim off as another.

The negative is a fact of its own, given or confirmed, never inferred because a positive is missing (§8.3). The
closed-world assumption of databases makes exactly that inference: what is not known to be true is taken to be false,
so an airline's database that lists no flight between two cities is read as saying there is none (Reiter, 1978). The
assumption is sound where a database holds every true fact of its kind. The 0 forbids the move. A question no reading
has answered stays unanswered, and a missing positive is silence, not a no. A domain closed in its laws is not
thereby closed in what has been read of it.

The notation 0 serves three facts, and the two-pan balance of §1.6 tells them apart. A level balance has weighed
something, and an unused balance has not. Declining to say which pan sank is a third thing again. The design keeps
the same three apart. A reading at its static middle is a reading made (§7.2). A silent bank, a block of the vector
in which nothing was written (§1.6), is the informational zero: it says that nothing was read there (Figure 27),
and it enters no comparison (§7.3). An abstention is a question left unanswered (§8.3).

Logic has built the third value more than once. Łukasiewicz published the first explicit three-valued logic
(Łukasiewicz, 1920). Kleene built his strong tables for predicates that may be undefined, and read the third value as
"unknown". In them a conjunction with a false part is false whatever its unknown part, while a conjunction of a true
part and an unknown part stays unknown (Kleene, 1938; Kleene, 1952). The 0 of an abstention plays the part of
Kleene's third value. Belnap asked how a computer fed by several sources should reason, and used four values: told
only true, told only false, told both and told neither (Belnap, 1977). His "neither" plays the part of an abstention.
His "both" plays that of a disagreement between correct views, which the design keeps as a finding (§1.11, §11.2).

The design keeps a reading never made apart from one made at its middle (§7.3). Figure 25 draws the difference in
its panel B, gray at the middle and blank where silent. The expert's calls are written in ternary (§8.3), and the
clean-up, which draws the line between noise and cell on each candidate, reads the calls' digits on noise as its
buckets, the stores of confirmed cases it draws with (§10.3). Each decision of the design returns an answer or an
abstention as a named word, never a bare true or false, so that two conditions that mean different things never
collapse into one (§13.7). Every claim so far has been made at one moment. Over time, what may be claimed has a
structure of its own.

### 1.13 Warrant Over Time

In §1.4 time made acquisition cheap: get each \<object>'s state once, then measure the change. Time also gives warrant
a structure that a single picture lacks. Objects bound by physics move continuously, so an \<object> present at $t$
and at $t + \Delta t$ is present at every moment between. A finite force changes a velocity only gradually, and so
over a short step an \<object>'s position changes, to first order, by its velocity times the step:
$x(t+\Delta t) = x(t) + \dot{x}(t)\,\Delta t + O(\Delta t^2)$. When the steps between recorded moments are small
against how fast things change, $\Delta t$ stands in for $dt$, and the calculus of continuous motion applies to the
record.

We call the structural prior that follows **the sandwich**: held between two sightings by the continuity of its path,
an \<object> is there at every moment between. One that goes missing between them, or appears, is an inconsistency to
resolve, never to leave (§12.5). To accept the gap as it stands, as though nothing needed explaining, is to assert
that the \<object> teleported. The inconsistency has an answer the laws allow, and for a cell there are four: it was
missed, it divided, it died, or it crossed the edge of the field (Figure 42). That answer must be found. It
is stated only when it is shown, and until then it is kept open as work still to do, never closed by assumption
(§1.14). The sandwich is a prior, not a sighting. It says that an \<object> is there between two sightings, never that
it was seen there, and so a look is still taken at every step (§12.2).

Consistency over a small step, both ways, makes a lawful domain exponentially easier to resolve. A flare in the
optics can appear for a moment, and an errant signal can come and go, but an \<object> must be explained by one
continuous path through every step around it. Suppose a false reading recurs at any one look with probability $p$,
and the looks are independent, as they are for a reading whose cause does not last, and as the design measures (§7.2,
§12.5). A false reading then stays consistent through $k$ looks with probability
$$p^{\,k}.$$
At $p = 0.1$, three looks on each side leave one chance in a million. So every anchor has time on both sides, and
between two anchors every \<object> is carried from both (§4.4, §12.5). Where the two carries disagree on a place, the
sandwich, an early filter of common sense, decides nothing. Either what was measured is not the \<object> in question,
or an analysis erred, and the question goes on to the reasoning that follows, which may still abstain (§12.5).

Carried places are modeled, never measured. What may be asserted of them rests on a bound on their error, and the
design knows when that bound no longer suffices and it must look in full again. A confidence interval holds at one
sample size fixed in advance. Checked again and again as evidence accrues, it misses the truth more often than its
stated confidence allows. A bound consulted at every step must hold at every step at once, and an anytime-valid
confidence sequence does. For the mean $\mu$ of what is observed,
$$\Pr\big(\forall t:\ \mu \in C_t\big) \ge 1 - \alpha,$$
for intervals $C_t$ built from the observations up to $t$, however often they are read (Waudby-Smith and Ramdas,
2024). In a run the design follows the evidence of its carried places with such a sequence. Where that evidence
leaves the range measured in teaching, or where the bound on the mean error of carried places nears the tolerance,
the time point is resolved in full and becomes a new anchor. §12.4 calls that bound the guarantee, and the resolution
in full the Ephemeris move. The tolerance is the distance within which a place counts as right.

One law of time needs no bound at all. Memento mori makes irreversibility an absolute censor (§1.4), and its no-merge
law strikes every merge before it is considered (§3.3, §12.6). Its warrant is the law's own, as a law-given censor's
is (§1.7). No reading is needed to strike a merge, and none can license one. Where two \<objects> seem to become one,
the case is never read as a merge: it goes to the agency that asks whether a taken object is one real cell. One that
becomes two is read for division first, the turn of a cell's story (§1.7, §12.6).

Following puts each of these to work: anchors with time on both sides (§4.4), a bound that says when to resolve in
full again (§12.4), the sandwich across the anchors (§12.5), and the no-merge law along every track (§12.6). Each
says when an answer over time is warranted. Where none is, the design keeps an abstention.

### 1.14 Knowing When to Stop

A doctor who writes "pneumonia" on a chart does two things at once. The doctor decides, and states that the decision
is known: from the X-ray, the fever and the sound of the chest, read by what medicine knows of them. A guess written
in the same word does only the first. If the guess is right, the patient is no worse off, but the chart now claims a
knowledge no one had.

**Decide or abstain** is the discipline that follows. Every reading, step or agency either settles its question,
under the warrant of what was measured and the structure that reads it, or says that it cannot. It never guesses. To
assign a category is both to decide and to state that the decision is known. An inference from plausibility can make
the decision, but it cannot make the statement, so it is no assignment, whether or not it happens to be right. Where
it is right, it is right by luck, and the record it leaves is false about how it was reached.

Seeming is not knowing. Write $A \ncong B$ for "A seems not to be B", which some readings imply and none can warrant,
and $A \neq C$ for "A is not C", an exclusion the structure warrants. Three photographs show the difference. A and C
were taken at the same moment, one in Boston and one in Paris. One person is in one place at a time, so they show two
people, and $A \neq C$. B, taken years earlier, looks unlike either, so $A \ncong B$ and $B \ncong C$. Light, age and
angle change a face, so the face in B may be the one in A, or the one in C, or someone else's. The three statements
are not a contradiction, and they are not a complete state of knowledge: to conclude that there are three people is
to promote two seemings into warrants. They are a finding. One exclusion is warranted, two questions are open, and on
those the reasoning abstains. Knowing what is known, and knowing what is not, are each a complete and correct
assertion of the reasoning. The finding claims nothing beyond its warrant and leaves nothing warranted unsaid. It
does not say who is in the photographs. It says exactly what is warranted and what is open, and both parts of it are
correct.

When nothing useful can be said, the system abstains, and that is why it can act on cheap signals. A cheap reading
that decides only where its warrant reaches, and abstains elsewhere, is right wherever it speaks. Its silence
elsewhere takes nothing from what other readings supply (§1.11). So when the system does resolve, the answer is
correct. It is correct even when it is only a negative, since the finding that a signal is not the one sought is an
answer, warranted like any other by the structure of the problem (§1.5, §1.12). Correct here means warranted, and
warrant stays open, as §1.10 set out. A warranted answer can meet a case its structure did not foresee, and that case
is a near miss, kept, its difference named, and learned from (§1.7).

Information theory shows why a marked unknown should be kept. Take two channels, each of which spoils a fraction of
the bits it carries. The binary symmetric channel delivers a wrong bit with probability $p$ and says nothing, while
the binary erasure channel withholds the bit with probability $\varepsilon$ and marks the gap (Elias, 1956). Their
capacities are
$$C_{\text{wrong}} = 1 - H(p), \qquad C_{\text{withheld}} = 1 - \varepsilon,$$
where $H(p)$, as in §1.5, is the uncertainty of a coin that comes up heads with probability $p$ (Cover and Thomas,
2006). At $p = \varepsilon = 0.1$, the first carries 0.53 bits a symbol and the second 0.90, as Figure 7
draws. Unmarked, a wrong answer makes every answer suspect, since none says which it is. Marked, an unknown is one
gap among answers that can all be trusted.

```
 WRONG ANSWERS, UNMARKED                          UNKNOWNS, MARKED
 The binary symmetric channel                     The binary erasure channel

 Sent                    Received                 Sent                    Received
  0 ---------------------> 0                       0 ---------------------> 0
     \                 /                              \
       \             /                                  \
         \         /                                      \
           \     /                                          '-------------> ?
             \ /           Each crosses with                /       Each withheld with
             / \           probability p                  /         probability ε
           /     \                                      /
         /         \                                  /
       /             \                              /
  1 ---------------------> 1                       1 ---------------------> 1

 Capacity 1 − H(p): at p = 0.1, 0.53 bits         Capacity 1 − ε: at ε = 0.1, 0.90 bits
```

*Figure 7.* A wrong answer against a marked unknown. Left, each bit arrives wrong with probability $p$,
and nothing says which; right, each bit is withheld with probability $\varepsilon$, and the gap is marked.

The same holds inside a code. Two copies of a message cannot correct a wrong copy, since nothing says which one is
wrong, but they can restore a copy marked as suspect from the other (MacWilliams and Sloane, 1977). That is why the
strand mark of §1.8 lets two strands repair a mismatch. Decoders that may answer "unknown" have been studied in their
own right. Forney's decoder decides for a message only when its likelihood exceeds the summed likelihoods of all the
others by a factor $e^{n\tau}$, and otherwise declares an erasure. Here $n$ is the length of the block, and $\tau$ is
a threshold set in advance. His bounds show the probability of an undetected error falling exponentially with $n$, at
an exponent larger by exactly $\tau$ than that of any failure to decode correctly (Forney, 1968). In recognition,
Chow's reject option withholds a label when no class is probable enough, and errors fall as rejections rise (Chow,
1970). These are the formal neighbors of decide or abstain, and they differ from it in one respect: they abstain by a
threshold on likelihood or probability. Here an abstention marks where the structure gives no warrant, however
probable an answer may seem, since plausibility is not evidence.

A task may ask for a number even where the system must abstain. If the evidence warrants an assignment, the
number is exactly 1. If it warrants rejection, it is exactly 0. An open question stays open, with a graded
value between the two if the directional evidence warrants saying how far it leans (§1.10). We mark that
value as a lean. No threshold on it settles the question, and the lean cannot overrule a warranted answer.

The design keeps both kinds of knowledge, what is known and what is not. Each step of the structure answers only
under warrant and abstains where it has none, and its abstention is kept, with the reason none was warranted and its
light left for the next round (§5.8, §13.7). Figure 16 shows such abstentions at four sites of the site search,
which asks the lenses again wherever light is left that none of them has drawn (§5.6): three lenses speak, then two,
then one, then none. An expert's abstention is kept among the calls and teaches nothing (§8.3). The sandwich states
which of its answers holds only when that answer is shown, and never infers that a cell died by ruling out the
others. A failure to show is not a showing of the contrary, and to treat it as one is the closed-world move that the
0 of §1.12 forbids (§12.5). A law check, a test of a law on the output alone (§3.3), keeps both kinds too. On whether
an answer is right, it is a wide lens (§1.11): an answer that breaks a law is wrong, and one that breaks none is
still open. A law check therefore supports a judgment, and only an independent signal establishes one (§11.5).

Abstention is held to account as well. An agency is read by what it identified, what it abstained on and what it got
wrong, each apart, and turning a wrong answer into an abstention is progress (§11.4). But an agency whose wrong
answers fall only because its abstentions rise by as much is storing instances, not forming rules. In a domain where
no further structure makes its learning settle, that finding would show the thesis wrong there (§14.3).

The same discipline decides what may teach a memory, and we call the principle **the guard**: only a signal
independent of the memory can teach it. Let $X$ be the truth about a candidate, $Y$ its bundle, $K$ the memory, and
$R = g(K, Y)$ the answer the memory routes it to. Since $R$ is computed from $K$ and $Y$, it adds nothing they do not
hold. This is the identity of §1.6, read as a rule for memory:
$$I(X; K, Y, R) = I(X; K, Y).$$
By the data-processing inequality of §1.2, nothing computed from the memory and the candidate says more about the
truth than they do, while a call made without the memory can add what it lacks. A case the memory settled itself
therefore tells nothing about the truth that the memory, read on that candidate, did not already say, and no agency
is taught by the cases it settled (§9.4, §11.3).

The same holds of a call, and what decides it is the call's provenance, never its label. Take a call $T$ computed
from the memory and the candidate: an answer copied from the memory's own routing, for instance, or a call that is
already one of the memory's cases. Then
$$I(X; T \mid K, Y) = 0,$$
since what $K$ and $Y$ fix leaves nothing for $T$ to add. A call that the memory and the candidate fix teaches
nothing, so the design asks more. It counts a call as teaching only if its provenance is independent of the memory's
own answers. A call already folded into the memory is not counted again, and a call that echoes the system's own
answers teaches nothing, whatever its label. This is why every case keeps its source, and why a candidate is never
compared with a case made from itself (§9.4). Nor does a refusal teach. A refusal says that a question was not
resolved, never that nothing is there, and a censor written from it would make the closed-world move of §1.12,
reading silence as a no (§11.3). The truth that teaches a memory comes from outside it, as the information that
repairs a strand of DNA does (§1.8).

With the guard in place, the sources this section has named can be set in one account of what a question still needs.
We call it **the completeness map**, after a map of the same shape that earlier work by one of us proposes, as design
and conjecture, for an engine that reads many stories (Vinaik). Fix a candidate and the readings already made, of it
and of everything around it. Every quantity below is taken given those readings. Write $X$ for the truth about the
candidate, $K$ for the memory, the corpus of its confirmed cases, and $T$, as in the guard, for a teacher's calls.
The memory and the calls are each taken, like $X$, as random under the model, the corpus as one draw of confirmed
cases from the domain. Write $H_0(X)$ and $H(X)$ as in §1.5, now given the readings. Here $H_0(X)$ is the uncertainty
of a model that admits alike every state the readings leave possible, $\log_2$ of their number, and $H(X)$ is that of
the model that admits only those the domain's laws allow, under which every other quantity here is computed. Then
$$H_0(X) \;=\; \underbrace{H_0(X) - H(X)}_{\text{structure}} \;+\; \underbrace{I(X;K)}_{\text{the corpus}} \;+\; \underbrace{I(X;T \mid K)}_{\text{a teacher}} \;+\; \underbrace{H(X \mid K, T)}_{\text{what remains}},$$
an identity, since the last three terms sum to $H(X)$ by the identity of §1.2, applied twice, the second time given
$K$.

The first term is what the structure removes: the laws, together with what they let the readings around the candidate
say of it, for a reader who has derived all they imply (§1.6). It is structure's information, stated as §1.5 states
it, as a comparison of two models. It is never negative, since no model of the admissible states is more uncertain
than $\log_2$ of their number, and they are among the states $H_0$ counts. The second term is what the corpus itself
says. It is what the corpus's confirmed cases, recalled on this candidate and read together, settle beyond the
readings and the laws, as a censor written from failures that share one difference settles what no one failure does
(§1.7). It counts what the corpus teaches only under the guard. A memory that counted its own answers as cases would
grow, and would seem to settle more, while saying nothing about a new candidate that its confirmed cases and the
readings it routed did not already say. The third term is what a teacher's calls add beyond all of these, again under
the guard. The fourth is what remains.

Three conditions keep the account exact. First, the order of its terms is bookkeeping. Taken in another order, the
same sources share the same total differently, so no term measures what its source contributes on its own, nor its
cost. Second, laws that hold in every case enter through the space of states they admit, as the first term's
comparison of models, and never as a mutual information with a variable held constant, which is zero (§1.5). Third,
what remains is randomness only when every source that bears on $X$ is among those conditioned on. Until then, what a
measurement not yet taken, or a call not yet made, would still remove lies within it, as unprocessed information
(§1.2).

The map counts uncertainty, and authorizes nothing. Where what remains falls to zero, the map says that the model
leaves nothing to remove, never that an answer may be asserted, which is a question of warrant (§1.10). Knowing when
to stop is knowing what the remainder is: randomness, which no further source removes, or unprocessed information,
which an abstention marks.

An abstention is where the reasoning turns back. It names what would supply an answer: the next acquisition, a
measurement not yet taken, which returns the reasoning to its first operation, or the next call a teacher must make.
The doctor who cannot yet write "pneumonia" on the chart orders another film or asks a specialist. The design does
the same. What a step abstains on stays for the next round, which reads it from scratch (§5.5). An inconsistency the
sandwich finds sends the system to find which of the lawful answers holds (§12.5), and a time point whose bound on
carried places nears the tolerance is resolved in full again (§12.4). What closer reading does not settle goes to the
expert (§9.1). So the three operations close into one loop: where no answer is warranted, the reasoning seeks the
missing observation or asks a teacher, and the first operation begins again.

### 1.15 Classical Intelligence and Its Substrate

There are two ways to say where a thrown ball will land. One records many throws and finds the pattern that carries
each release to its landing. The other knows Newton's laws and computes the arc from one release. The first needs its
examples because it does not hold the law. What it finds is held in the form the throws gave it, never in the terms
of a law, since it was given none. The second needs one release and the law, and every step of it can be read. In the
terms of this section, it acquires one fact, derives its consequence, and can show the warrant for its answer.

Two paradigms of artificial intelligence divide along this line, by what they assume about structure. Where the
structure that drives a problem is unknown or unknowable, a method must find its patterns in examples, and its inner
workings are opaque by necessity: they are shaped by the examples, never stated in the domain's terms. Where the
structure is known, however complex the problem and however noisy its data, the work is to propagate the structure.
The known structure is information the system already holds, which no example has to supply (§1.5). The two are not
rivals for one territory. Our claim is about where the line between them falls: far more problems than it seems have
structure that can be stated, and there classical intelligence does the work. The plainest mark of such a problem is
a true state: at every moment a discrete, countable state with one true answer, and from each moment to the next a
causally one-way story that explains it (§2.3, §3.3). That is what classical intelligence is for. Such structure is
not invented. It is inherent in the domain, and a person who understands the domain resolves it and defines it
(§1.1).

Classical intelligence has machinery for this work, built over decades. Minsky and Papert framed seeing as building
and reasoning with descriptions of objects, their relations and what they can do (Minsky and Papert, 1971). Winston's
learner, which draws a concept from examples and near misses (Winston, 1970), also reasons from precedent by analogy
(Winston, 1980). The rest of the machinery has been met already. Waltz's filter propagated constraints in §1.5
(Waltz, 1972). Minsky's K-lines and censors came with memory in §1.7 (Minsky, 1979; Minsky, 1994), and so did
Winston's story understanding, with the strong story hypothesis behind it, beside the story of a cell's life
(Winston, 2011). In §1.9, Minsky's agencies took up the questions the rounds leave open (Minsky, 1986).

The machinery needs a substrate: one language in which graded measurements and discrete symbols meet. A measurement
is a number with units, while a K-line, a censor or a story is made of symbols. Hypervectors are that language here,
and the three operations of this section meet in it. What is acquired is written in it: every measured quantity, at
every scale, is a digit against its static middle in a bank of its own, and a word, such as the route by which an
\<object> came out, lights a row of its own (§1.6). What follows is derived in it, since arithmetic on the vectors
does the work of a truth table and makes a consequence usable (§1.6). What may be asserted is decided in it too. A
digit's three values keep yes, no and nothing said apart, so the reasoning can settle a question or say that it
cannot (§1.14). Each decision returns its answer, or its abstention, as a named word (§1.12).

A profile, a case, a K-line's cue and a censor's key are all bundles of those rows (§7.1, §8.1, §8.6). Figure 26
draws one nucleus's profile so: no single entry of it means nucleus, and the profile is all of them together. The
classical operations become arithmetic on one format. Resemblance is one cosine over the banks a question reads. A
difference is named by an exact decode, and Figure 28 shows one named for a cell and an object called noise.
Recall brings back an interpretation and the procedure it routes to (§8.7). Measurements reach the memory already
resolved by the structure and placed in their context, in the form the memory itself reasons in. The vectors are in
this sense a common format for reasoning. As a shared interchange format lets programs written apart read each
other's data, the vectors let the structure and the classical intelligence read each other. They also supply the two
pieces Minsky found wanting (§1.7, §8.6).

The substrate belongs to a family with a history of its own. Fodor and Pylyshyn argued that connectionist
representations lack the compositional structure thought needs: a mind that can think that John loves the girl can
think, by the same means, that the girl loves John (Fodor and Pylyshyn, 1988). Vector-symbolic architectures answer
with structure held inside high-dimensional vectors. Roles are bound to fillers by tensor products (Smolensky, 1990),
by circular convolution (Plate, 1995) or by elementwise products of random vectors (Gayler, 2003). The bound pairs
are superposed in one vector, from which each filler can be read back, approximately where the codes are random, and
such vectors are stored in memories that recall them by similarity (Kanerva, 1988; Kanerva, 2009; Kleyko,
Rachkovskij, Osipov and Rahimi, 2023). The carrier (§1.6, §13.1) is an exact member of the family. In it a bank plays
the part of a role, and the row a reading lights plays the part of its filler. A place's record reads back without
error:
$$v = \sum_{b} h^{(b)}_{i_b}, \qquad \big\langle v,\, h^{(b)}_{j} \big\rangle = D\,\delta_{j\,i_b},$$
where $h^{(b)}_j$ is row $j$ of bank $b$, laid in that bank's own block of the vector and zero elsewhere, $i_b$ is
the row the reading lights, $D = 512$ is the width of a bank, and $\delta_{j\,i_b}$ is 1 when its two indices agree
and 0 otherwise. Since nothing is approximate, a difference between two records is named, and not merely measured.
McCarthy and Hayes called a representation epistemologically adequate when it can be used, in practice, to express
the facts one actually has, and heuristically adequate when the reasoning that solves a problem can be expressed in
it (McCarthy and Hayes, 1969). For measurements, this substrate is our answer to the first.

Sutton's bitter lesson reads seventy years of the field as showing that general methods that use more computation win
in the end, and draws the moral that "building in how we think we think does not work in the long run" (Sutton,
2019). We read the lesson through the line drawn above. Where scale beat structure, the structure was not yet right.
A structure that is the domain's own, a law of optics or of time, is no guess about how we think. It is information
that no quantity of examples adds to, and that examples can only recover, needing many to do so. Vision as Minsky and
Papert conceived it is the frame of this paper (§2.1), and §2.7 sets out the tradition it continues. The memory is
Minsky's and Winston's (§8), the society of agencies is Minsky's (§11), and §14 states what carries to other domains.

Asked of the thermometer's reading, each of the three questions now has its answer. The reasoning acquired a fact
before any interpretation of it: the temperature of what the thermometer touched. A properly designed instrument is
never wrong about that fact, and the fact alone says nothing about fever. The reasoning then derived what follows.
The laws that tie a problem together, here the anatomy and physiology of the body, carry a reading to questions it
cannot see, and computation, memory and correction from outside make those consequences usable. And the reasoning
decided the thermometer's warrant: whether its reading could say fever, or settle that an infection is hidden
somewhere in the body, or, taken just after a hot drink, had to wait and be read again.

Each of these operations uses information outside the question at hand. The structure places a lens so that
its reading can mean something. The template and its mark tell us which copy to repair. The moments on
either side give an \<object> a history. The record of a removal tells us how to read the residual. In each
case the design answers a local question with little work, or corrects a local error, by using what the
problem holds around it.

Its spirit is economy, and information theory is a mathematics of economy. Shannon's $H(X)$ is the fewest bits a
symbol, on average and in the limit of long blocks, to which a source of independent symbols can be compressed
without loss (Shannon, 1948). Every structure this section has named lowers what remains to be said, and never raises
it: a law that ties parts together, a reference already held, a prediction that leaves only the change, a removal
that leaves a weak signal clear. It does so by admitting fewer states, $H(X) \le H_0(X)$, or, on average, by what it
lets the rest of the problem say, $H(X \mid S) \le H(X)$ (§1.5). What no structure lowers is randomness, and that
alone is entropy in the sense of this paper. Everything else is information, processed or waiting to be. It waits on
a measurement not yet taken or a law not yet brought to bear, which would remove uncertainty, or on a derivation not
yet done, which would make usable what is already held (§1.2, §1.6). The table maps each principle of the section to
its operation, to where the rest of the paper puts it to work, and to the figures that show it at work.

| Principle | Operation | Stated in | At work in | Shown in |
|---|---|---|---|---|
| A lens measures one fact and is never wrong about what it measures; the structure that interprets it is inherent in the domain, resolved by a person | Acquiring information | §1.1 | §2.1, §3, §4.2, §5.2, §5.4 | Figure 12 |
| Uncertainty is unprocessed information, removed by a reading or a law or made usable by a derivation, or randomness; in a closed, lawful domain there is no noise, and the record is never discarded | Acquiring information | §1.2 | §3.1, §3.2, §4.6, §5.2, §5.8, §7.1, §7.3, §7.7 | Figure 12 |
| The squint: fidelity reduced on purpose raises the signal-to-noise of the question asked; views at right angles recover what none recovers alone | Acquiring information | §1.3 | §4, §4.2, §4.5, §5.1, §5.4, §7.2, §12.3, §13.4 | Figure 12; Figure 14, panel A |
| Time: memento mori and the smaller number, the state got once and the change measured; prediction corrected by observation; time as one more lens | Acquiring information | §1.4 | §3.2, §4.4, §12.1, §12.2, §13.6 | Figures 39 and 41 |
| Structure is information from outside the local question, a comparison of models: side information, constraint propagation, exclusion, the Monty Hall move | Deriving consequences | §1.5 | §2.4, §2.5, §3.5, §5.6, §6.6, §6.7, §9.4, §12.1 | Figure 40 |
| Derivation adds no Shannon information and makes a consequence usable; the balanced-ternary digit; a truth table and Hadamard arithmetic are two views of one object; a solitary signal in a quiet bank is stronger | Deriving consequences | §1.6 | §7.1, §7.2, §7.5, §7.6, §13.1, §13.2, §14.4 | Figures 25, 26 and 43 |
| Memory as information: learning as a departure kept with its context; K-lines, censors and near misses; a story read for what it implies and never states | Deriving consequences | §1.7 | §7.6, §8, §9, §10.4, §11.2, §11.3, §12.6 | Figures 30 and 33 |
| Correction from outside: the template and its mark, the halo of a known source computed by the inverse-square law, a reference and its difference | Deriving consequences | §1.8 | §5.5, §6.5, §7.1, §7.2, §14.4 | Figures 22 and 23 |
| The residual is the same problem with added context, the Wayfinder thesis; each \<object> carries how it came out | Deriving consequences | §1.9 | §5.5, §5.6, §6.5, §6.6, §10.2, §11, §11.4, §14.2 | Figures 15, 17 and 24 |
| A reading's meaning, and what it may assert, come from the structure that places it; information is not warrant, and warrant stays open to the near miss | Authorizing assertions | §1.10 | §2.1, §7.7, §11, §12.6 | — |
| Each view has authority only where it can speak: first among equals, seniority, reading by exclusion; truth by concurrence; dissent kept as information | Authorizing assertions | §1.11 | §4.6, §5.2, §5.4, §5.5, §9.1, §11.2, §12.6 | Figure 16 |
| Three claims on one question, yes, no and nothing said; orthogonality constructed; the negative a fact of its own | Authorizing assertions | §1.12 | §7.2, §7.3, §8.3, §10.3, §11.2, §13.7 | Figure 25, panel B; Figure 27 |
| Consistency over a small step, both ways; anchors with time on both sides; the sandwich; a bound that says when to resolve in full again; no merge | Authorizing assertions | §1.13 | §3.3, §4.4, §7.2, §12.2, §12.4, §12.5, §12.6 | Figure 42 |
| Decide or abstain: an assignment states that it is known; a seeming is no warrant; a marked unknown is kept; the guard, under which only a signal independent of the memory teaches it, and a call teaches only if its provenance is independent; the completeness map counts what a question still needs, and an abstention names the next acquisition or call | Authorizing assertions | §1.14 | §2.3, §5.5, §5.8, §8.3, §9.1, §9.4, §11.3, §11.4, §11.5, §12.4, §12.5, §13.7, §14.3 | Figure 16 |
| Classical intelligence on one exact substrate: descriptions, K-lines, censors, near misses and stories in one language | All three | §1.15 | §2.1, §2.3, §2.7, §3.3, §7.1, §8, §11, §13.1, §14 | Figure 26, panel C; Figure 28 |

## 2. Vision: What an \<Object> Is

We want a computer to understand what a picture shows. First we need to say what it means for a computer to
see. Then we can ask what the computer must know to do it. We take the first answer from Minsky and Papert.
The second is in our title. The computer must know what an \<object> is.

### 2.1 Seeing Is Describing

For Minsky and Papert, a computer sees by building descriptions of objects, then reasoning about their
parts, their relations and what they can do (Minsky and Papert, 1971). A fitted mapping from pixels to
labels gives a label. We are after a description that says what the measurements mean (§1.1, §1.10). Because
it makes claims about objects, we can check those claims against what the objects must be and correct the
description where it is wrong.

Descriptions are possible because visual data is not raw data. Raw data lives in pure mathematics. Fill an
array with random numbers and nothing constrains it but arithmetic: any array is as possible as any other. A
picture is different, because what it shows has physical presence, and the human visual system is built
around that presence. Things in a picture are contiguous and closed, the gestalt by which we see a shape as
one thing. They persist through time. They move and fall by Newton's laws, and no two of them occupy one
space. The signal that shows them obeys the physics of the instrument: light obeys optics, and X-rays are
absorbed by what they cross. So most of the arrays a camera could record are pictures of nothing that could
exist (§1.5), and a computer that knows the laws can rule them out before it looks.

### 2.2 The \<Object>

In a programmer's notation, the angle brackets of `List<Cell>` name a kind of thing rather than any one
thing: whatever the list holds must be a `Cell`. The angle brackets of our title are the same type notation,
and they carry the thesis. An **\<object>** is not a thing in the world. It is the kind of thing a general
computer vision must recapitulate: what the human visual system recognizes as a thing, with physical
presence, contiguous and closed, persistent, moved by physics and signaling by known laws. Humans reason on
objects; computer vision reasons on \<objects>.

Each domain has its own \<object>. Under a microscope it is a nucleus, in a chest X-ray a nodule, in a
photograph a face, in a puzzle's grid a shape. Each is a persistent thing whose appearance follows known
laws. A system built on the thesis holds its domain's concept of the \<object> and reasons from that concept
about what each candidate in a picture is and is not. An expert teaches it once, and cheaply: a few hours,
and a few dozen examples of what the target looks like and of what is noise or wrong. Then the system
understands the picture, reasons on it and proposes interpretations, by the explanatory steps a person uses:
objects, constraints, examples, interpretation. That correspondence explains the design. It claims nothing
about the mechanism of a brain.

An expert and the laws of the domain also tell us the \<object>'s canonical form, what it is when nothing has
happened to it. Between divisions a nucleus is one roundish body around one bright center. An intact bone is
one filled body with a closed boundary. A broken bone is still a bone, less than intact. Swollen tissue is
the same tissue and more. Each variant is a signed departure from the canonical form, and the ternary digit
has just this shape: less, as expected, or more (§7.2). To recognize a variant is to say what the thing is
and how it departs. A large enough departure can give us two \<objects> where the canonical form has one
(§6.7).

### 2.3 The Thesis, and Where It Holds

A nucleus can light up a place it does not occupy. Once we have found a nucleus, we can use the optics of the microscope to work out how much light from that nucleus should appear in a bright patch nearby. If the nucleus accounts for the light, the patch gives the computer no reason to put another nucleus there.

> **The thesis**
>
> Where a picture shows persistent physical objects whose appearance follows known laws, a computer can understand it by reasoning from what the objects are and how the instrument makes them visible. It propagates those laws through deliberately lossy views, writing everything it measures in one exact language. Its memory of an expert's confirmed examples takes the form of K-lines and censors, which act back on what it does. It learns only the residue, in the classical sense of keeping each departure from what was expected with its context so that the mistake is pre-empted when the context recurs. Nothing is a fitted weight.

Recognition comes first. We ask which kind each \<object> belongs to. Because the domain fixes a typed list of kinds in advance, this is a bounded problem of categorical assignment, enough for a task that asks only what is present and in what state (§2.6).

A task that scores position asks us to locate the nucleus within a given tolerance, while one that scores the border brings up the coastline's question of resolution, since the line depends on how finely we draw it (§6.1). Both are questions of precision. Our running instance needs recognition as well as precision because the computer must find, outline and follow every nucleus.

For the claim to hold, the domain must meet the precondition stated in *Structured Symbolic AI* (Vinaik, 2026).

- The domain's laws can be stated.
- Its state is discrete, with one true answer at each moment.
- Each lossy view of its instrument, a cheap reading that drops detail on purpose (§4), can be read against one law.
- Each learner has a signal clean for what it learns, independent of what it is learning (§11.1).
- The laws can be checked on the output.

What the system knows comes from the laws, its lossy views and the cases an expert has confirmed. Its learning has the classical sense given by Minsky and Winston (Minsky, 1986; Winston, 1970), as described in §1.7. It learns no features, minimizes no loss and adjusts no weights to make outputs match examples. Nor does it guess. It decides or abstains (§1.14).

We show in §3 how the running instance (§2.6) meets the precondition and give a recipe in §14 for any domain that meets it. How much of a picture can the laws settle?

### 2.4 Four Hypotheses

How far the laws take us is the first of four questions. The other three concern
what must be written, what memory can do with it, and what remains for the agencies. The four hypotheses
rest on one another in that order. Each needs a further claim to carry it, which we give as its bridge.

**H1. Vision built from the laws.** A structure built from the domain's laws resolves most of what a
picture shows, cheaply, by three moves.
- *The collapse* (§4). The laws say along which dimensions an \<object> barely changes, and along those the
  data is read coarsely on purpose. A few cheap views, each answering one question about the whole, are read
  in place of the full record, and the record stays whole. A few moments are resolved in full, and the rest
  are followed from them. A signal reduced on purpose answers a categorical question more cleanly and more
  cheaply at once, as squinting resolves a shape at dusk. This is the squint (§1.3).
- *Borders in the data's topology* (§6). An \<object> is a region the structure can enclose: contiguous, of a sane
  shape, around a center its signal rises to. Its outline is pulled taut, and two \<objects> never occupy one space.
  Each border carries a label from the domain's catalog, and the labels constrain one another (§6.7).
- *Elimination under law* (§5). What is knowably not an \<object> is removed, and each \<object> found is taken
  out of the data whole, together with the signal it spreads around it. What is left is the same structured
  problem with added context, not noise. It is read again until nothing \<object>-shaped remains: the
  Wayfinder thesis (§1.9).

*Bridge:* the laws license exactly these losses and these removals. What the structure leaves is a typed
**residue**, not noise: the questions it leaves open, each typed by how it arose (§11). The residual its
rounds read is data (§5.6); the residue is questions.

**H2. One exact language.** Every measurement at every scale is written in one language, so that any two
readings can be compared and any difference named (§7).
- Each measured quantity is written as one balanced-ternary digit, −1, 0 or +1: below, at or above its static
  middle, a reference fixed for each movie (§7.2). A reading that is a word, such as the route by which an
  \<object> came out, is written as that word.
- The digits are written in banks, blocks of the vector whose rows are exactly orthogonal, so that no two
  values blur. A silent bank, the informational zero, says that nothing was read there.
- An \<object>'s profile is the bundle of its places (positions of the picture's grid, §4), kept as
  whole-number counts.
- Comparison is one exact cosine over only the banks a question reads, and a difference decodes to named
  banks. No single number means anything by itself: meaning is a profile in context (§1.10).

*Bridge:* the profiles keep the distinctions each question needs. That is measured for each domain, never
assumed, since an exact code does not make an observation lossless (§1.2).

**H3. The bundles are K-lines: taught once, fed back into seeing.** The bundles the language needs to
compare \<objects> are exactly the substrate of Minsky's K-lines, memories that re-create what was active in
a past success, and of his censors, memories that prevent an interpretation (§8).
- An expert's call on a candidate becomes a case, kept whole with its source, and the cases of one answer
  form that answer's K-line. Each case's bundle is a cue of its answer's K-line: recall brings back the
  interpretation the case confirmed and the procedure it routes to. The call's digits against an
  interpretation are remembered censors.
- The expert teaches the memory once, for one kind of image (§9).
- The memory then moves the line the structure draws between noise and \<object> (§10).

*Bridge:* similar situations generally lead to similar results, Winston's precondition for reasoning by
precedent (Winston, 1980). The memory moves the borders geometrically, and the expert's calls establish that
they are right.

**H4. A society learns only the residue.** What the structure leaves is taken up by a society of agencies,
each with its own question, its own cases and its own oracle, a teaching signal clean for that question (§11).
- Each agency asks one of the questions a domain puts to its \<objects>: is this candidate one \<object>, was
  any \<object> missed, where is each, and what becomes of it. The agencies meet in the one language and the
  kept record of findings. Truth among them is assigned by concurrence and refused on disagreement, and each
  agency decides or abstains.
- Where the record runs through time, identity comes first, and position is then cheap (§12). A few moments,
  the **anchors**, are resolved in full. They are spread through the record, none at its border, with spans
  of two lengths that tell a steady drift from a random wander (§4.4).
- Between the anchors each \<object> is carried by what its laws let it do. The small wander those laws allow
  bounds where to look, and a cheap look is taken at every step.

*Bridge:* a law check, such as that nothing overlaps or that nothing \<object>-shaped is left, supports a
judgment, and an independent signal establishes it (§11.5).

### 2.5 Why the Design Looks as It Does

Under every element of the design lies the one idea that §1 develops as a theory of information: a problem's
structure carries information into any local question from outside it. The design hands its computation to
that structure: the physics of the domain and its instrument, what its \<objects> can and cannot do, and a
world in which every \<object> is accounted for by law. A local question is then answered cheaply, and a local
error is corrected by what surrounds it. Each element of the design is an instance:
- The signal an \<object> spreads goes out with it, because once the \<object> is known, the physics explains
  that signal (§1.8, §5.5);
- A lawful removal changes the meaning of what remains, as opening a door does in the Monty Hall problem,
  where two closed doors that look alike carry different lineages (§1.5, §5.6);
- Every place's vector holds every scale it belongs to, as a strand of DNA is repaired with information the
  strand alone does not hold (§1.8, §7.1);
- Where \<objects> barely change, the system gets each one's state once and measures the change, the smaller
  number (memento mori, §1.4, §3.2);
- Each anchor has time on both sides, so what it resolves must stay consistent over a small step either way
  (§1.13, §4.4);
- An \<object> that goes missing or appears is an inconsistency to resolve, and its answer is stated only when
  it is shown (the sandwich, §1.13, §12.5);
- What something is not tells what another thing is (§1.5), so the design reads by exclusion (§4.6) and uses
  censors (§8.5).

The design's spirit is economy. A domain's laws are its economy as well as its structure. Physical things
change only as their laws let them, and living things spend energy only where they must, so most of a scene,
most of the time, does nothing new. The system keeps the same economy: it does the least computation that
answers. It measures only the change (§1.4), computes nothing where a law already answers, and resolves a
moment in full only at its anchors, or where a bound on the error of what it carried says it must.

### 2.6 The Running Instance

We show the thesis on four-dimensional fluorescence microscopy of cells on a plate. The cells are grown on a
plate for microscopy, each nucleus carries a fluorescent label, and the microscope records them as a movie
of volumes through time. The task is to find every nucleus at every time point and to follow each one through
the movie. The hosts who released the movies marked a random sparse sample of the nuclei by hand. We use
that annotation only while building and teaching, never in a run. The expert who taught this instance is one
of us (Vinaik).

The paper lays out the full pipeline piece by piece, and its figures show the system at work on real data,
pulling a cell out of a picture. The claims are about what each element computes and why. The examples are
chosen for clarity, and the deliberately hard cells of the teaching appear where the paper treats the clean-up
and robustness (§10).

What carries to another domain is the recipe (§14), not this instance's lenses, laws and teaching. The
bridges of §2.4 name what each domain must supply for itself, and §14.3 names the measurements that would
show the thesis wrong.

Magnetic resonance studies of the knee let us ask the recognition question by itself. A study images the
same knee several times, in three planes and with and without fat suppression. Each series is a lossy view
from its own perspective, as the lenses of §4 are. Since they all show one leg, an \<object> found in one is
that same \<object> in every other. The domain gives us bones, cartilage, ligaments, menisci, tendons, fluid
and fat, related by an anatomy much more constraining than that of a plate of nuclei. For a fixed list of
conditions we ask whether each is present, reading it as a part departed from its canonical form (§2.2). We
return to the knee when a relationship can do work the cells cannot show (§6.7, §14.2). The figures and the
running instance remain the cells.

### 2.7 Lineage

We continue Minsky and Papert's conception of vision (§2.1). The tradition it belongs to includes Roberts's
machine perception of three-dimensional solids (Roberts, 1963), the summer vision project (Papert, 1966) and
Guzman's decomposition of scenes into bodies (Guzman, 1968). It includes Winston's learning of structural
concepts from scenes of blocks (Winston, 1970), and Waltz's line labeling (Waltz, 1972), which builds on the
labeling schemes of Huffman and Clowes (Huffman, 1971; Clowes, 1971). These works form a tradition, not a
chain. Vision was a formative arena of classical AI, and this paper returns classical AI to it with a new
substrate (§1.15). The learning machinery is Minsky's and Winston's (Minsky, 1979; Winston, 1970). The
substrate and the composition are new. Parts of the design began in earlier work by one of us (Vinaik), on
abstract-reasoning puzzles and on encoding DNA (§14.4).

### 2.8 Road Map

Figure 8 draws the loop. The structure first sees what the laws let it see. The language writes the
result so a memory can keep it, learn from a teacher and help the structure see more clearly on the next
pass. A society takes up the questions that remain, including those that arise over time.

The information theory of §1 gives the principles for this loop. Its closing table puts each principle
beside the part that uses it. We start with the world under the microscope and show how its laws meet the
precondition (§3). From §4 to §12 we follow the four hypotheses in order. §4 to §6 show how the
laws shape the first reading (H1). §7 gives its readings a common language (H2). From §8 to §10 the language
becomes a memory that acts on what the structure draws (H3). §11 and §12 organize the remaining questions
and follow the cells through time (H4).

The exactness and cost of the language and the memory rest on the mechanics of §13. §14 uses the same recipe
on a second instance and states what generalizes and what would show the thesis wrong. §15 brings the claims
together.

```
 A MOVIE: 64 slices × 256 × 256 voxels (about 104 µm a side), at each of about 100 time points
                         |
                         v
 THE COLLAPSE (the squint)
   In depth:  Four lenses (Gradient, Contrast, Split Quality, Dark Share), each standing
              at its own sharpest depth, read the volume as flat stills; the composite,
              a fifth flat picture, keeps each place's depth as a number
   In time:   Three anchor time points (t/3, t/2, 2t/3), dividing the movie into a third,
              a sixth, a sixth and a third, are resolved in full; every other time point is
              followed
                         |
                         |  At each anchor time point
                         v
 +------------------------------------------------+
 | THE LOOP, round by round (Figure 19)           |
 | Stage 0  Each lens's flat picture of its own   |
 |          depth, the composite, and the cheap   |
 |          readings                              |
 | Stage 1  The black                             |
 | Stage 2  The bodies                            |
 | Stage 3  The lenses speak; every cell counted  |
 |          once                                  |
 | Stage 4  Commit, and pull-out of each cell     |
 |          through its band, with its halo       |
 | Then the residual is read again (the site      |
 | search; reaching down), and the next round     |
 | runs on the residual, until a round takes      |
 | nothing; then the last look                    |
 +------------------------------------------------+
                         |
                         v
 THE EMPTIED BOX: Only black and scattered speckle, no cell-shaped signal
 THE CANDIDATES: Every <object> pulled out, each with its footprint, its band and how it came out
                         |
                         v
 THE VECTORS (§7): Every place written in one language, digits in banks; full vectors
 at the anchors; an <object>'s profile is the bundle of its places
                         |
                         v
 +------------------------------------------------+                  +----------------------------+
 | THE CLEAN-UP, on the residual                  |<=================| THE MEMORY AND ITS BUCKETS |
 | On each candidate, the line between noise and  | Remembered noise | (§8, §9)                   |
 | cell: Each place goes with the remembered case | draws the line in| Cases: Each a bundle, its  |
 | it resembles most, and each piece it marks is  | A remembered cell| call, what was expected of |
 | judged against confirmed regions               | pushes it back   | it, and its source         |
 | [Agency: One real cell each]                   |                  | The clean-up's buckets:    |
 +------------------------------------------------+                  |  Noise; cell;              |
                         |                                           |  not-cell-not-noise        |
                         v                                           | The identity buckets:      |
 +------------------------------------------------+                  |  One cell; several; noise  |
 | THE CELL ASSIGNMENT                            |<---- Recall -----|                            |
 | Recall routes each <object>:                   |                  +----------------------------+
 |   One cell    -> Admitted                      |                                ^
 |   Several, N  -> The Scissors, under a         |                                | Calls
 |                  contract of N cells           |                                | become cases
 |   Noise       -> Out of focus                  |                  +----------------------------+
 | [Agency: One real cell each]                   |                  | THE EXPERT, once, for one  |
 +------------------------------------------------+                  | kind of image: Calls the   |
                         |                                           | hardest candidates the     |
                         v                                           | structure proposes, by     |
 +------------------------------------------------+                  | eye, in plain words;       |
 | EVERY CELL                                     |                  | cosine takes the easy half |
 | Finds the cells the rounds did not take, where |                  +----------------------------+
 | the analyses half-saw something; each cell it  |
 | accepts is checked as one real cell            |
 | (In teaching, the count says: Keep trying;     |
 | never a cut)                                   |
 | [Agency: Every cell]                           |
 +------------------------------------------------+
                         |
                         v
 THE ANCHOR RESOLVED: Its cells, each with its full and its cheap profiles
                         |
                         |  Between and beyond the anchors
                         v
 +------------------------------------------------------------------------------------------------+
 | FOLLOWING THROUGH TIME: Identity first, then position (§12)                                    |
 |   Each cell is carried from an anchor, forward and backward, by the static model (between      |
 |   two anchors, the line through its two full positions; beyond them, the plate's drift),       |
 |   and by the jiggle, whose draws by Monte Carlo give its envelope                              |
 |   A look at every step: The cell's cheap profile against the next picture's cheap vector       |
 |   The guarantee bounds the mean error of a context's carried places at a span; as that bound   |
 |   nears the tolerance, the Ephemeris move resolves the time point in full again, starting      |
 |   from the prediction                                                                          |
 |   Between t/3 and 2t/3 each cell is carried from both sides; a cell missing or appearing is    |
 |   an inconsistency to resolve, its answer stated only when it is shown (the sandwich)          |
 |   [Agency: Position]                                                                           |
 | DIVISION: The dean reads the story of each cell's light along its track; where it divides, the |
 |   mother's track ends and two daughters begin, linked; no two cells merge (the no-merge law)   |
 |   [Agency: Division]                                                                           |
 +------------------------------------------------------------------------------------------------+
                         |
                         v
 THE OUTPUT: Every cell at every time point, each linked to itself at the next time point,
             and each mother linked to her two daughters

 [Agency: ...] marks where each of the four agencies acts (§11); they meet in the one language
 and the kept record of findings.
```

*Figure 8.* The whole system, from a movie to its output. The clean-up and the cell assignment both
read the memory the expert taught once, and the double arrow, into the clean-up, is the feedback into
seeing. The figure's terms are defined where the paper takes them up: the halo in §3.1, the jiggle in
§3.2, the count in §3.4, the bodies in §4.2, the composite in §4.3, the cheap readings in §5.1, the
black in §5.2, the footprint in §5.4, the band in §5.5, the site search and reaching down in §5.6, the
last look and the emptied box in §5.7, a context in §7.1, the Scissors and what out of focus does in
§8.2, the buckets in §8.1 and §9, the clean-up in §10, the static model in §12.1, the guarantee and the
Ephemeris move in §12.4, and the dean in §12.6.

## 3. The World Under the Microscope, and Its Laws

Look first at the light between two nuclei. Some comes from their own spread, some is haze, and some of the
variation comes from the camera. The microscope sees the superposition through a lossy instrument. Where the
laws tell us what produced it, what looked like noise is unprocessed information (§1.2). We use **law** for
a physical or biological regularity the computer can reason from. Four govern this instance: the optics of
the light, biology's economy of energy with time's arrow inside it, the drift of the plate, and one cell to
one place.

### 3.1 The Movies, and How a Nucleus Shows Itself

A **movie** is one four-dimensional recording of **cells on a plate**: cells grown on a plate for
microscopy, which crowd and touch where they are dense. A movie has about 100 **time points**, and at each
the microscope records one volume: 64 slices 1.625 µm apart in depth, each a grid of 256 × 256 voxels
0.406 µm on a side. The volume is 104 µm a side. Each cell carries a fluorescent label in its **nucleus**,
so here "cell" and "nucleus" name the same \<object>. A nucleus is 4 to 13 µm across.

A nucleus shows itself by its own light, which obeys known laws. A model of the light is therefore a model
of where the nuclei are. A voxel's value counts the photons the camera caught there, and light from
different nuclei adds. Each nucleus spreads its light around itself, in the plane and, out of focus, over
neighboring slices. This **halo** fades with distance by the inverse-square law, and a bright nucleus's halo
reaches farther. Where cells crowd, a diffuse light, the **haze**, fills the gaps between them. Where there
is no light at all, the camera still gives a reading, the dark, which varies with time point and depth. And
the camera's **flicker**, its variation around the true light, grows as the square root of the light.

Figure 9 shows the three plates this paper reads, seen from above: a crowded plate, cells beside open
field and a sparse plate. On the crowded plate nuclei touch, and haze fills every gap. Where two nuclei
touch, brightness alone does not say where one ends. The laws narrow it: each nucleus is one closed region of
its own light, its halo falls away by the inverse-square law, and two nuclei cannot occupy one space.

![Three Plates, Seen From Above](figures/F01.png)

*Figure 9.* The three plates this paper reads, each at the middle of its movie (t/2), seen from
above: at every place, the brightest value down the volume's 64 slices. Each panel is the whole
field, about 104 µm a side, on its own brightness scale. (A) A crowded plate: nuclei packed across
the whole field, brightest at the lower right. (B) Cells beside open field: a band of packed nuclei
from the top left to the bottom, open dark field to its right. (C) A sparse plate: fewer nuclei,
spaced apart along a curved band at the right, a few larger, blurred lights beside it, the left half
dark. White crosses edged in black mark the annotated nuclei (§3.4).

### 3.2 A Rigidly Structured World: Memento Mori

Biology looks random, and it is the most structured domain there is. The reason is memento mori (§1.4). Energy
is the deciding constraint on what a living thing does (§1.2), so a cell spends its energy only where survival
and propagation need it, and does little else. The space of what it might do collapses: under the microscope
cells sit, jiggle, and divide when the time is right. The movies narrow the space further: one cell type, on a
plate, with one signal.

A cell moves, in general, for one of three reasons. Its surroundings move, and it goes along rather than
spend energy holding on, so cells mostly move together and slowly: their shared motion is the plate's drift.
It divides, or its neighbors push it. Two objects cannot hold one space, and yielding costs less than
resisting, so a pushed cell yields and moves by Newton's second law. Or chance moves it a little, since
holding still would itself cost energy. This small random walk is **the jiggle**.

Cells do not stray from the mass or push back against it: their own steps are small against the spacing
between neighbors (§3.4). In depth, cells barely move. They are fixed to the plate, and cells floating free are
washed off when it is prepared. A division is a one-time cost that doubles the chance of persisting and
clears the maintenance debt built up in one cell. One cell becomes exactly two.

The system mirrors the biology. Where the cells are still, it treats them as still: it gets each cell's
position once and then measures only the change, the smaller number (§1.4).

### 3.3 Time's Arrow, One Cell to One Place, and One True State

A daughter was there before, as part of her parent. Memento mori holds that cells are born, live, divide and die in that order.
Neither a merge nor a reversal of division is possible, and a cell has a cause for appearing or vanishing.
If a cell goes missing at a time point, or a new one seems to appear, the system has found an inconsistency
to investigate from the anchors on either side (the sandwich, §1.13, §12.5).

One cell to one place is the law that two \<objects> never occupy one space. Two at one place and depth are
therefore one \<object> to settle, and two at different depths are different cells.

The state a movie records is discrete. At every moment there is a true, countable set of nuclei at true
places, and from one moment to the next a true answer to which nucleus is which. So every **law check**, a
test of a law on the output alone, passes or fails, and a failure names a mistake.

### 3.4 What Comes With the Movies, and What Is Measured

Two things come with the movies from the hosts, and neither is used in a run.

**The annotation** follows a few cells through each movie. Each is marked by hand as a point at its
nucleus's center on one slice, and linked from one time point to the next, divisions included. The hosts
describe it as a random sparse sample of the cells, not a census: on the crowded plate of Figure 9, a
single white cross marks the nucleus it follows there. **The hosts' check** matches a reported position to
an annotated nucleus within 7 µm. The nuclei it checks are drawn at random, so the task is every cell. In
building and teaching, the annotation has four uses:
1. A check: every annotated cell lies inside a taken cell (§5.8);
2. In teaching, a reading: N annotated nuclei in one candidate mean at least N cells;
3. The yardstick a carried position's error is measured against;
4. In teaching, its divisions confirm divisions for the division agency.

**The count** is the hosts' estimate of the cells in a movie, one number totaled over its time points.
Shared evenly, it says roughly how many cells a time point holds. It is used only in teaching, as the
every-cell agency's oracle for how many cells remain to find (§11.1).

Four facts, measured on the annotation of the movies we worked with, make the laws usable:

| Law | Measured on the annotation | What it licenses |
|---|---|---|
| Cells barely move | A nucleus moves 1.82 µm from one time point to the next at the median, 4.14 µm at the 90th percentile, 8.38 µm at the 99th | Following cells by small shifts (§4, §12) |
| Depth barely changes | No change in depth at the median; 3.25 µm (two slices) at the 90th percentile | The collapse into flat stills (§4) |
| Division is rare | 0.12 divisions for every hundred links between time points | Following ordinary cells as the rule, with every track read for division |
| Nothing merges | No marked nucleus has two predecessors | A merge in the output is always an error |

Most steps are small against the spacing: measured at a few time points, a nucleus's nearest neighbor lies
7.1 to 7.8 µm away at the median, center to center. Because the annotation follows only a few cells, it
cannot say whether division is rare on the plate or only among those cells. So no step depends on that
rate, and every cell's track is read for division (§12.6).

### 3.5 Why the Laws Matter: Seeing as a Constraint Problem

A law applied at one place changes the alternatives open at another. That is what makes seeing a constraint
problem (§2.5). Propagation took Winston's map of the contiguous United States from a search longer than the
age of the universe to seconds. In Waltz's first scenes it left one label on each line, with work growing
linearly (§1.5). Our borders likewise carry labels that constrain one another (§6.7).

The space a known nucleus occupies is closed to every other nucleus. Drift and jiggle bound where that
nucleus can go next, so the system carries its identity forward. The no-merge law removes a whole class of
transitions before the system considers them. Once the system knows a nucleus, the optics explains the light
it spreads. Taking the nucleus and its halo out together leaves the same problem with added context (§5.5).

### 3.6 The Precondition, Met

This domain meets each clause of the precondition.

- *Its laws can be stated:* the four set down above, and the camera's dark and flicker.
- *Its state is discrete, with one true answer at each moment* (§3.3).
- *Each of its instrument's lossy views can be read against one law:* the laws hold depth, and short spans of
  time, nearly constant, so each can be flattened without losing the answer (§4).
- *Each learner has a signal clean for what it learns.* Each agency is taught from its own: the count, an
  expert's calls, full resolutions, and the divisions the annotation marks (§11.1).
- *The laws can be checked on the output.* A law check fails where the output holds two nuclei in one space, a
  merge, or a nucleus that is not one contiguous region of a sane shape (§6.1). It also fails where a cell
  appears or vanishes unexplained, where one cell carried from the anchors on either side lands in two places
  (§12.5), or where cell-shaped light still stands when the work is done. Each check supports a judgment, and
  only an independent signal, such as an expert's call or a full resolution, establishes one (§11.5).

## 4. Collapse: Reading a Four-Dimensional Movie as Two-Dimensional Stills

Each of about 100 time points in a movie holds a volume of 64 slices. How much of that must the computer
read in full? The laws of §3 say that a cell nearly keeps its depth and moves little over a short span. The
first move of **H1** uses those facts. It reads flat two-dimensional stills, each lens at its own depth, and
follows time by small shifts from three moments resolved in full. This is **the collapse**, the first
instance of the squint (§1.3, §4.5). A **place** is a position on the 256 × 256 grid of a flat picture, and
at a slice it is a voxel.

### 4.1 The Warrant: Cells Keep Their Depth and Barely Move

The warrant is the motion §3.4 measured: a nucleus's depth barely changes from one time point to the next, most of
its steps are small against the spacing to its neighbors, and when cells move, they mostly move together and slowly,
with the drift of the plate or of a region.

What is nearly invariant is each cell's own depth, since each cell is fixed to the plate. That invariance does not
put the cells in one plane. Within one time point, the annotated nuclei spread over a median of 18 of the 64 slices
in some of the movies we worked with, and over 46 in others. So the collapse makes several flat pictures, each at its
own depth.

### 4.2 Four Lenses, Each at Its Own Depth

Focus gives us the first useful loss. A microscope set at one depth shows nuclei there sharp and those above
and below blurred. At a nucleus's own sharpest depth, a flat picture can therefore show the nucleus whole.
We need a way to choose the depths worth reading. Here a lens (§1.1) is a measure of how well a slice is in
focus. We use four, partly orthogonal:

1. Gradient: the mean squared brightness gradient across the slice (Sobel's, down and across, never through depth);
2. Contrast: the variance of the slice's brightness over its mean;
3. Split Quality: how cleanly the slice's brightness falls into two groups, bright objects and background (the best
   between-group variance, as a share of the whole; Otsu, 1979);
4. Dark Share: the share of the slice's places at or below the camera's dark.

Blur softens steps, merges the two groups and smears light into the gaps between cells, so each lens reads highest
where a slice is sharpest. Gradient and Contrast are the classical autofocus measures (Groen, Young and Ligthart,
1985; Sun, Duthaler and Nelson, 2004), and Split Quality and Dark Share are ours. The four are co-equal, and each
often sees what the others miss (Figure 14, panel A; Figure 10, panel B). Their agreement and their disagreement
are both information (§1.2).

Each lens stands at its own sharpest slice, and its picture is the recorded light at that slice. There it draws the
**bodies** it sees: contiguous regions that stand out in its picture. A body can be wider than a nucleus, where
several nuclei pressed together stand out as one region, and no body is parted until after the take (§5.3). A lens
with nothing clear to say abstains. Nothing is averaged or merged.

Figure 10 works this through on one crowded plate at t/2. Gradient and Contrast stand at slices 61 and 63, and they
draw much the same bodies. Split Quality and Dark Share stand near each other at slices 33 and 27, farther from the
first pair than any nucleus is wide, and they draw another layer of the volume. Two lenses at about one depth read
one plane two ways, and each corrects the other's borders. Lenses at different depths are the three-dimensional
structure itself.

Each lens finds its own depth on every plate. Beside open field the classical pair stand far apart, Gradient at slice
55 and Contrast at 11, while Split Quality and Dark Share stand at 34 and 42 (Figure 13). On a sparse plate the
classical pair stand together again, at 54 and 53, and Split Quality and Dark Share at 6 and 4 (Figure 25). So
which lenses share a plane changes from plate to plate.

The figure's first row marks where each picture is domed: where the light at a place outshines its surround at a
nucleus's scale, a bright center over a darker surround, as over a nucleus. The commit reads that shape one way only,
for a cell (§5.5). The dome of §6.2 is a different thing: the territory of places that one bright center holds.

![The Four Lenses and the Composite, Each at Its Own Depth](figures/E2.png)

*Figure 10.* The four lenses and the composite on a crowded plate at t/2, in the first round
(§5.6), each lens at the slice it scores sharpest, named above its panel. The classical autofocus
measures are in violet: Gradient, at slice 61, and Contrast, at slice 63. Ours are in gold: Split
Quality, at slice 33, and Dark Share, at slice 27. (A) Where each picture is domed, among the places
stage 1 keeps (§5.2), with specks narrower than 2 µm removed (§5.3). (B) The bodies each lens draws
there, each outline pulled taut (§6.1) as the lenses read each other (§5.4). The two pairs stand at
two depths and draw different layers of the volume. (C) The composite, every place shown at the
sharpest slice of its nearest bright spot: left, where it is domed; right, the borders of its spots'
territories. The white cross marks an annotated nucleus, drawn for the reader.

### 4.3 The Composite: Depth Kept as a Number

What of a nucleus whose depth none of the four lenses chose? In their pictures it will be blurred. **The
composite** finds bright spots through the whole volume at the scale of a nucleus. Near each spot it looks
for the slice with the brightest light over a nucleus-sized disc, then gives every place on the grid the
slice of its nearest spot (Figure 10, panel C). Because a nucleus keeps its depth, we can keep that slice
as one number at each place. Where stage 1 keeps a place, the border between territories is the composite's
wire.

The composite finds signal across depth that the four lenses miss. It is also the least clean of the five pictures,
so it never pulls a cell and never decides alone: it points. Where it holds light that the lenses' pictures do not,
at what §5.6 defines as a site, the lenses that can speak there are asked (the site search). Figure 13 draws the
composite with its wire (panel B), and its sites, the places where only it holds light (panel C).

The lenses' four pictures and the composite, each with its depth recorded, are **stage 0** of each round of a full
resolution (§5). Depth is peeled, never reconstructed. Each cell taken leaves the volume through its band, the slices
it occupies, together with its halo, and the next round reads again what is left.

### 4.4 Time Collapses as Depth Does

Depth is nearly fixed for a nucleus. In time a cell on a plate moves so little (§3.2) that a few fully
resolved moments can stand for the movie, provided we carry each cell and check it between them. We resolve
three anchors (§2.4), t/3, t/2 and 2t/3. At every step between anchors the static model (§12.1) carries the
cell, allows its jiggle and takes a cheap look (Figure 11).

```
DEPTH, one crowded time point at t/2 (64 slices of 256 × 256 voxels)

  Slice  0 -+
  Slice 27  |-- Dark Share        \
  Slice 33  |-- Split Quality      |  Four flat pictures, each lens at
  Slice 61  |-- Gradient           |  the slice where it reads sharpest
  Slice 63 -+-- Contrast          /
            + The composite: One flat picture, each place's slice kept as a number

TIME, across the movie (about 100 time points)

  0 ....................#.........#.........#................... End
                       t/3       t/2       2t/3
    |----- A third -----|-A sixth-|-A sixth-|---- A third -----|
  #  An anchor time point, resolved in full
  .  A time point followed: Carried by the static model, looked at every step
```

*Figure 11.* The collapse, in depth and in time. Above, depth, at the slices of Figure 10; below, time.

The anchors divide the movie unevenly: a third of it before the first, a sixth between each pair, and a third after
the last. That one choice does three things at once. It spreads the anchors through the movie. It keeps each anchor
off a border, so each has time on both sides. And its pairings span two lengths: a sixth, from t/3 to t/2 and from
t/2 to 2t/3, and a third, from t/3 to 2t/3. With two lengths, a steady, time-based drift can be told from a random
wander, the jiggle: over the longer span the drift doubles, while the wander grows by only about √2 (§1.4).

Time on both sides is a test of what an anchor resolves. An object bound by physics needs a path continuous in time
to explain it (§1.13), so whatever an anchor resolves must stay consistent over a small step either way. A false
cell, one whose cause does not last, is unlikely to survive the steps around it, and less likely with each further
step. So a falsehood bounded in time is exponentially unlikely. An anchor at the first or the last time point would
have time on one side only, and would assert a base truth that nothing could warrant.

Between t/3 and 2t/3 every cell has an anchor on each side, a two-sided oracle: a cell missing at a step, or
appearing, is an inconsistency to resolve (the sandwich, §1.13, §12.5). Before t/3 and after 2t/3 a cell is carried
from the nearer anchor alone, so the tails are fuzzier, never gaps.

### 4.5 The Squint

Is there a shape here or only blur? Does a region hold one cell or two? To answer a categorical question the
reading only has to fall on the correct side of a line. For these questions, setting detail aside can
improve the signal-to-noise ratio while reducing work, as §1.3 shows. The companion paper gives the
principle for any domain (Vinaik, 2026). A safe reduction flattens a dimension the laws hold nearly
constant, which is the third clause of the precondition (§2.3, §3.6).

Figure 12 makes the squint literal. Reduced to the median light of each 16 × 16 square, a crowded plate still shows
where its cells mass and where its ground is dark, as a squinting eye loses the detail and keeps the gestalt, the
contiguous, closed whole. The squares of that grid are the neighborhood that every place's vector carries, read there
in each lens's picture (§7.1).

![Stage 1 Clears the Black, and the Grid Shows the Squint](figures/E1.png)

*Figure 12.* Stage 1 clears the black, and the grid's medians are the squint made visible. Two
plates at the middle of their movies (t/2): above, a crowded plate; below, cells beside open field.
Left: the time point from above, at each place the brightest light down its slices. Middle, for §4.6
and §5.2: each place at its brightest slice, colored by which of stage 1's two readings (§5.2) calls
it black. The camera's dark is here read for the whole time point from its own counts, and both
readings are drawn at every place, though in a run the haze is read only where the camera's dark
keeps the place. Dark red: black by both. Red: black by the camera's dark alone. Light red: black by
the haze alone. Gray, the light itself: kept by both. Right, for §4.5 and §7.1: the plate as a 16 ×
16 grid of tiles, each drawn at its median light over all 64 slices, the blur at which the vectors
write a place's neighborhood. Tiles whose median lies below the camera's dark are bordered in red,
though a place in them may stand above the dark at its brightest slice. Crosses mark annotated
nuclei, drawn for the reader.

Waltz found that precise distinctions produced his unique labels (Waltz, 1972), and the lenses keep that precision
jointly. Each lens is coarse, but the lenses' joint description is precise: separate readings, each bound to what it
measures, with every disagreement kept and none pooled into one score.

### 4.6 What One Step Removes, and What Is Kept

The savings compound, and nothing needed is lost. In a round each lens draws the whole field from one slice of the
64, and full resolution runs at three time points of about 100. Stage 1 (§5.2) clears what any eye would call
background before anything is drawn, and beside open field that is most of the plate (Figure 12, middle). Each
later step works only on what the earlier steps left.

Every loss is taken in a view or in how a reading is written, never in what is kept or in the exact arithmetic on it
(§1.2). Stage 1 deletes nothing: what it clears from one lens's picture stays in the volume for every other lens and
every later round. How coarse a view may be is measured (§13.4). What a view misses, a later round reads again, and
between anchors every step looks again at the raw picture. When a bound on the mean error of a context's carried
places says they can no longer be trusted, the time point is resolved in full (§12.4).

The views can afford to be cheap because of **reading by exclusion**: a reading that is poor at finding a signal can
be reliable at saying where the signal is not. What something is not tells what another thing is (§1.5, §1.11), so
what the lenses set aside is defined away, not lost. In one pass on cells beside open field, the lenses' bodies
outline the cells poorly, but they lie on the cells, and over the open field no lens draws at all (Figure 13, panel
A).

![The Wire Diagram: The Lenses in One Pass, and What Only the Composite Holds](figures/E4.png)

*Figure 13.* The wire diagram, on cells beside open field at t/2, in one pass. (A) The four
lenses' bodies, each lens at its own depth (its slice named in the panel's note), outlined in violet
for the classical pair and gold for ours, over the brightest light down the slices. (B) The
composite, every place at the sharpest slice of its nearest bright spot, with its wire (§4.3) in
cyan. (C) What only the composite holds: the places any lens drew are darkened, and the composite's
sites (§5.6) are filled in cyan. White crosses mark annotated nuclei, drawn for the reader.

We now have flat pictures that can answer categorical questions about a volume. Each lens stands where it
has grounds to speak, and the composite points to light the lenses missed. In §5 the system uses these
readings to decide what it can take out of one time point and what needs another round.

## 5. The Structure: Stages 0 to 4, and the Loop That Empties the Box

The flat pictures give the system a place to start. It has to say, for every place in the volume, whether
there is a cell there, what shape it has, and whether it is one cell rather than noise. Most of this it
settles by elimination under law, the third move of **H1**. Each stage clears what a law excludes or takes
out whole what the laws support as a cell. The same operations read what is left. A time point is resolved
when **the box**, its whole three-dimensional volume, holds nothing cell-shaped.

One pass of stages 0 to 4 over what is left, with two targeted searches at its close, is a **round**. We
follow one crowded plate at t/2 from its first round to its emptied box. The loop runs at each anchor, and
§12 follows the cells through every other time point. H1's second move lies inside these operations: the
bodies, footprints and bands all have borders, whose geometry §6 explains. What the structure takes out
stays a candidate until the question of one cell or noise is settled (§8 to §10).

### 5.1 Stage 0 and the Natural Philosopher's Toolkit

Stage 0 sets out what every later stage reads: the four lenses' flat pictures, each at the depth its lens chose, and
the composite. Beside them stand cheap readings, which we call **the natural philosopher's toolkit**. Each is made
once, in milliseconds, where its input first exists, and is kept for any stage to consult. These readings point, and
never decide alone. A coarse view of the whole field is itself a squint: it settles whether a plate is dense or
sparse, still or moving, more cleanly and more cheaply than a fine one. It narrows where the expensive work runs, and
its reading of the drift routes how the cells are followed.

The readings of the whole field, taken once for the movie, are the **priors**: its density, its distribution (even,
spiky or one-sided), its profile down the depth, and whether and how the plate drifts. Their words form the **regime
key** under which a case from this field is kept. Each round takes the same readings again over each lens's picture,
and over a 16 × 16 grid of squares laid on it, and keeps them. The vectors can then write each place's surroundings
as they stood when its cell came out.

### 5.2 Stage 1: The Black, by Seniority

Black is local. In the movies we worked with, the darkest thousandth of a movie's voxels reads anywhere from
2 to about 500 camera counts. **Stage 1, the black**, uses the camera's dark and the haze (§3.1) to remove
what we can identify as something other than signal in each lens's picture.

Two filters act in order of seniority, a rule of authority (§1.11). The senior filter removes every place with no
light above the camera's dark, calibrated for each time point and depth. It is narrow and knowably correct. It passes
over much faint light, but where it fires it is right, and there it decides alone. Where it keeps a place, the junior
filter removes what does not stand above the local haze. The haze is read before any body is drawn, over the nearby
hollows within a fixed radius of the place: the places where the lens's picture dips between brighter regions. Inside
busy regions, where the senior cannot cut, the junior is the stronger reading, and still it defers: it refines only
what the senior keeps. In the middle panels of Figure 12, each place is colored by which of the two filters calls
it black.

Stage 1 deletes nothing. Its removals shape the bodies that one lens draws on one slice, and the voxels stay for
every other lens and every later round. That is what the principle that there is no noise means here (§1.2): a
removal is a decision by a reading entitled to make it, kept as a record, never a discard. The same holds of light
that belongs to no cell, which an expert calls noise: to resolve light so, with confidence, is itself a finding
(§1.2).

### 5.3 Stage 2: The Bodies

Once the black is out, **stage 2, the bodies**, looks for the gestalt of an \<object>: contiguous, closed and
within a nucleus's range of sizes. A place belongs to a body when its light stands above the mean of the
kept places around it. We join contiguous places, remove specks narrower than 2 µm, since nothing that small
is a nucleus, and stitch back fragments of one cell. We call the black and this clearing together "stage
1/2."

No body is parted here, even one with two bright centers. Every parting waits until the take has set the object's own
light apart from the volume, so that the cut reads that light alone. The Scissors then part the object under a
contract of N, the number of cells that a call or a recall gives it (§8.2).

### 5.4 Stage 3: The Lenses Speak

In **stage 3, the lenses speak**, and truth is assigned by **concurrence**: assigned where separate readings agree,
refused where they disagree, never by one tuned pipeline or one voice. The readings are separate in that each lens
measures one thing and knows no question, so no reading wins by being brighter (§1.1, §1.11). The lenses meet by
depth alone. Each body's outline is first pulled taut (§6.1), and two lenses at about one slice then read one plane
two ways:
1. Where their bodies agree, each corrects the other's border;
2. Where a partner draws two bodies where a lens holds one, that parting is carried forward to after the take;
3. A lens alone at its depth keeps every body, since each lens often sees what the others miss;
4. Where two disagree, neither overrules the other.

The result is a cleaner set of each lens's own bodies, never a merged picture: cells are pulled from the lenses.

One cell may be drawn by more than one lens, so every cell the round's lenses hold is then counted once, by the law
that two \<objects> never occupy one space. A cell's **footprint** is the places it covers in the plane, and its
**column** is that footprint followed straight down through every slice. A **hump** is one rise and fall of light
down a column. Two lenses' bodies that lie mostly over one another are one cell where one hump holds both lenses'
depths, and one cell over another where none does.

Figure 14 shows the counting on cells beside open field, in the first round. Its panel A bears out the third rule.
Much there is drawn by one lens alone, since the lenses stand at different depths and each holds cells the others do
not, as the two pairs of lenses draw different layers of the volume in panel B of Figure 10.

![How Many Lenses Draw Each Place, the Cells Counted Once, and the Residual](figures/E3.png)

*Figure 14.* How many lenses draw each place, the cells counted once, and the composite's
residual, on cells beside open field at t/2, in the first round. (A) At each place, how many of the
four lenses' bodies hold it, each lens at its own depth, drawn over the composite from darkest green
(one lens) to lightest (all four). (B) The cells, each counted once (orange outlines); one outline
can hold more than one nucleus, taken whole and parted after the take (§5.3). (C) The composite's
residual, the composite made again from what the first pass leaves, its sites outlined in cyan:
where it still shows light that no lens holds, which the site search asks the lenses about (§5.6,
Figure 16). White crosses mark annotated nuclei, drawn for the reader.

### 5.5 Stage 4: Commit by Concurrence, and the Pull-Out

In **stage 4, commit and pull-out**, the computer first asks whether the views give it grounds to take a
cell. If they concur, the computer takes the cell together with the light it spreads. This is the inference
of §2.3 at work. Faint light beside a bright cell can look like a dim cell. Once the bright cell is known,
its optics explains its contribution to that light (§1.8, §3.1). The take corrects the picture for what a
known cell did to its surroundings.

The commit is the take's first check. It consults each reading of one counted cell that can speak, apart from the
others, and pools none of them into one score. Of the loop's stages, only the commit reads a reading as for or
against. Where the readings concur, the cell is taken, and the concurring readings are recorded. Where they disagree
or abstain, the cell stays for the next round, which reads it from scratch. A narrow reading may count one way only
(§1.11). The commit reads whether the light at a place is domed, a bright center over a darker surround (§4.2), as
for a cell and never against one, so that no blurred nucleus is rejected on its word.

The **pull-out** takes a committed cell out in three dimensions, never as a flat cutout with its depth left floating.
Its **band** is the slices it occupies down its column: the hump that its own slice sits on. The cell leaves through
its band together with its halo. In the plane the halo is its drop-off, and in depth it is the light the
inverse-square law says the cell spreads, out to its reach (§6.5). This taking is **the halo removal**. The voxels
taken are set to black, which here means their slice's haze, so that no false edge appears. A cell stacked beneath
keeps its own light, and survives for reaching down to find.

The optics give the take a second check, which needs no annotation: once a cell is out, its place should look like
its surroundings. A ring left behind means too little came out, a hole means too much, and a lobe means a second
cell. A patch darker than the camera reads with no light at all is impossible. Every object taken is a **candidate**
until it is called.

### 5.6 The Loop: The Residual, the Site Search and Reaching Down

Suppose a dim cell stood next to the cell we took. With the brighter cell and its halo gone, the dim one can
stand out in the **residual**, the rest of the volume after the cells found so far and their halos have been
removed. We have gained context about how the light got there, and the next round gets a better
signal-to-noise ratio. The Wayfinder thesis asks us to use the same reading on that residual (§1.9).

Figure 15 shows this on the crowded plate at t/2. In panel C the first round has taken its cells and left dark
holes, while cells at depths that no lens of that round read still shine through. Seen on its own brightness scale,
in panel D, the residual is a plate again, of fewer, fainter cells, the flashy signal of the obvious ones gone. The
second round takes them.

![The Pull-Out, in Color](figures/E5b.png)

*Figure 15.* The pull-out in color, on a crowded plate at t/2, seen from above: at every place,
the brightest light down the slices. (A) The time point as recorded. (B) Every cell the first round
takes (the pull-out, §5.5), each filled in its own color, the colors only separating neighbors: the
cells the lenses drew and counted once, those the site search found, and those found by reaching
down. (C) What the first round leaves, on A's brightness scale. (D) The same residual on its own
brightness scale, and the cells the second round takes from it. White crosses mark annotated nuclei,
drawn for the reader.

Taking out the first round's cells also changes what the rest of this plate means, by the Monty Hall move (§1.5). The
residual inherits the principle, not the game's numbers. Its removal is lawful: cells known to be cells, taken with
their light. So objects in the residual that look alike mean different things, given what was removed around them.
The system keeps that meaning. Each candidate carries how it came out (§6.6), and the clean-up reads it in the
residual (§10.2).

Two targeted searches on the residual close each round. **The site search** follows the composite, which points and
never pulls. A **site** is a bounded patch where the composite of the residual still shows light that no lens holds:
stage 1 keeps its places, no lens drew a body there, its light stands above its local base, and it is wider than a
speck (Figure 13, panel C). The search asks there, in a small block of the volume through every slice, and only the
lenses that can say something speak. A lens speaks only at a local peak of its own focus that reaches a set height,
and there it draws its bodies at its clearest slice. A lens with no such peak abstains. Figure 16 shows four sites
on the same plate, where three lenses speak, then two, one and none. Where none speaks, nothing is taken. A site's
cells are counted once and taken like any other. Where one lens speaks, as at the third site, its body is one reading
of the counted cell, and the commit reads it beside every other reading of that cell that can speak (§5.5).

![The Site Search, With Its Abstentions](figures/E6.png)

*Figure 16.* The site search, with its abstentions, on a crowded plate at t/2, in the first round.
Each row is one site; rows A to D show, in turn, a site where three lenses speak, two, one and none.
First column: the composite of what is left around the site, the site outlined in cyan. The round
reads a block of the volume 11 µm from the site's center each way, through every slice. Middle
columns, one lens each. Above: the lens's reading of each slice of the block, depth running left to
right, with the height a peak must reach to speak, dashed, and the slices where the lens speaks
named over it. Below: the bodies a lens that speaks draws on the block at its clearest slice,
outlined in its color. Last column: the site's cells (orange), counted once across the lenses that
spoke, each taken whole.

**Reaching down** reads the column of each cell just taken, on what is left, for a second hump at another depth. Two
cells stacked in depth make a dumbbell standing on its end, which no flat picture shows as two. The taken cell's halo
has already gone with it, in the plane and in depth, so a hump that remains is not its spread light. The lenses that
can speak there are run there, and each object found is taken through its own band, its column read in turn.

The next round runs stage 0 again on the residual, with every lens recomputed. Each lens stands at the sharpest slice
of the residual it has not used, so a later round reads depths that the first round's cells hid. A lens with nothing
left to say abstains.

### 5.7 How the Loop Ends: The Last Look and the Emptied Box

The loop ends when a round takes nothing. A cap on the number of rounds is a reported safety, never the stopping
rule. By eye, what the rounds leave is clean (Figure 17). Read object by object, it still holds a few nuclei among
the blur, the pieces of taken cells and the haze.

**The last look** finds them by structure, never by one brightness number, since a bright signal need not be
cell-shaped. What is left goes through stage 1/2 at each slice's own dark. Each object still standing is read once,
at its highest point, on the untouched light: by its hump down the column, its dome (§6.2), its outline pulled taut,
and its source, the taken cell it may have come from. From these readings it takes one word:
1. Part of a taken cell: blur above or below it, or a piece of it at its depth;
2. Narrower than a cell: the bright but tiny;
3. Not a sane shape;
4. No dome of its own: haze;
5. A nucleus of its own, taken as a candidate like every other cell.

These words are **the last look's clearing**, and each is kept as a finding. What remains is **the emptied box**: the
volume holding only black and scattered speckle, with no cell-shaped signal. Figure 17 follows one slice of the
crowded plate round by round, to the emptied box after the last look. Seen on its own brightness scale, in panel A,
each round leaves the same kind of picture, with fewer and fainter cells standing out each time. On the first round's
scale, in panel B, the slice empties. Figure 18 marks each object the last look read on that slice by its word.
Around each taken cell a faint trace of light remains: the faintest outer light of its halo, which the take leaves to
the haze (§6.5). That trace looks like its surroundings, which is all the check of §5.5 asks of the place a cell
left. An object can also look like a nucleus at this slice and still be part of a taken cell. Its highest point sits
on that cell's hump down the column.

![A Time Point Round by Round: The Wayfinder Thesis](figures/E7.png)

*Figure 17.* One slice of a crowded plate at t/2, round by round, to the emptied box. Each
picture is the same slice as a round leaves it, cleared as the last look clears what is left, by
stage 1/2 at the slice's own dark, so what is plainly black, the specks and the places taken are
black. (A) Each picture on its own brightness scale. (B) Every picture on the first round's scale.
The pictures show the first four rounds and, last, the emptied box after the last look: on the first
round's scale, black with scattered specks; on its own, faint scattered light and specks.

![The Emptied Box, Each Object by the Last Look's Word](figures/E7W.png)

*Figure 18.* The emptied box, each object marked by the last look's word: the slice of a crowded
plate at t/2 that Figure 17 follows, after the last look, on its own brightness scale. Every
object the last look read that holds this slice is outlined in the color of its word. The last look
reads an object once, at its highest point, and the object holds the slices from there through its
band, so an outline can enclose places that are black at this slice. Light outside the outlines lies
in no object the last look read. Orange: part of a taken cell; green: narrower than a cell; magenta:
a nucleus of its own, taken as a candidate. Black where stage 1/2 at the slice's own dark clears a
place, or a cell was taken. Scale bar 10 µm.

Figure 19 draws the round and how the loop ends.

```
 (A) ONE TIME POINT SEEN FROM THE SIDE, x across and depth down; each lens stands at its own depth

           x ->
          +----------------------------------------------------------------------+
  Top     |                                                                      |
          |                       ##  <- No lens stands at its depth:            |
          |                       ##     The composite points to a site          |
          |                       ##                                             |
          |         ##                                          ##               |
          |- - - - -## - - - - - - - - - - - - - - - - - - - - -## - - - - - - - |  Dark Share
          |         ##                            ##            ##               |
  Depth   |- - - - - - - - - - - - - - - - - - - -## - - - - - - - - - - - - - - |  Split Quality
    |     |                                       ##                             |
    v     |                                                     ##               |
          |                     Reaching down: A second hump -> ##               |
          |                ##                                   ##               |
          |                ##                                                    |
          |================##====================================================|  Gradient
 Bottom   |================##====================================================|  Contrast
          +----------------------------------------------------------------------+
           ##  A cell, through its band        - - -  and  ===  The plane where a lens stands


 (B) ONE ROUND, on what is left, every lens recomputed

 +-> STAGE 0  The flat pictures, each lens at the sharpest depth it has not used; the composite;
 |            the cheap readings
 |   STAGE 1  The black: The senior filter (the camera's dark), then the junior (the local haze)
 |   STAGE 2  The bodies: Specks removed, fragments of one cell stitched
 |   STAGE 3  The lenses speak: A cleaner view for each lens; every cell counted once
 |   STAGE 4  Commit and pull-out: Each agreed cell taken through its band, with its halo
 |   THE RESIDUAL, READ AGAIN: The site search, where the composite points; reaching down
 |                |
 +------ Yes -- Did this round take anything?
                  | No
                  v
     THE LAST LOOK: Each object still standing, read once at its highest point, takes one word
                  |
                  v
     THE EMPTIED BOX: Only black and scattered speckle, no cell-shaped signal


 (C) A PULL-OUT, seen from the side (x across, depth down)

                  .     .     .     .     .     .     .     .
           .                                                       .
  {    .                       ################                        .
  {  .                  ##############################                   .
  { .                 ##################################                  .
  {  .                  ##############################                   .
  {    .                       ################                        .
           .                                                       .
                  .     .     .     .     .     .     .     .

   ###   The cell, taken out of the volume as a 3-D object through its band
    {    Its band: The slices it occupies
   . .   Its halo: The light it spreads, falling off by the inverse-square law, taken out with it,
         in the plane its drop-off, the hole set to the slice's haze, and in depth its light out
         to its reach; what stays is the residual


 (D) REACHING DOWN: The light down one taken cell's column, from the top slice to the bottom

   Light
     ^         .''''.
     |       .'      '.       <- The taken cell's hump, taken out with its halo
     |      .          .
     |     .            .                   ____
     |    .              .                 /    \        <- A second hump at another depth:
     |   .                .               /      \          Another cell in the same column;
     |  .                  .             /        \         the lenses that can speak there
     |_.                    .___________/          \___     are run there
     +------------------------------------------------------------> Depth (slices)
     The dotted hump is gone: It went out with the pull-out, so the second hump stands out
```

*Figure 19.* The loop at an anchor time point, in summary. (A) A time point from the side, each lens drawing the
bodies its plane cuts. The lenses stand in the order of depth Figure 10 shows for a crowded plate, Gradient and
Contrast deepest and two slices apart, so those two read each other's bodies in stage 3; the spacing is drawn
loosely. (B) One round, stage by stage, and the last look that ends the loop. (C) A pull-out, seen from the side
(Figure 23 draws the halo removal). (D) Reaching down: the light down one taken cell's column.

### 5.8 What Supports, What Establishes, and What Is Handed On

The loop's checks support its judgments, and only an independent signal establishes them (§11.5). The emptied box is
a law check (§3.6). By the laws, a resolved time point holds no cell-shaped signal, no two cells in one space and no
taken cell's light left behind, and the loop checks each of these on its own output. The laws cannot say that each
object taken is one real cell, or that no cell was missed. An expert's calls on the candidates establish what each
one is, and teach the memory.

The annotation serves only while building and teaching, and the count only in teaching (§3.4). The annotation shows,
on the cells it samples, that none was missed: every annotated cell must lie inside a taken cell. The count is a
reason to keep trying, never a cut. A time point whose taken cells fall well short of it still holds cells for the
every-cell agency to find (§11.1). Nothing taken is removed to meet the count, and no threshold moves until it fits.

Under its own contract, each step decides or abstains (§1.14). An abstention stays in the record with its
light left for the next round. What the time point hands on is therefore a record of findings, with every
taken cell's footprint, band, depth and route, every candidate, every decision with what was known before
it, and the residual. Before we can write that record in the language of §7, we need to know what its
borders mean. Then the clean-up and the agencies can take up the questions the structure leaves.

## 6. Borders: The Data Topology of an \<Object>

A take had to say where a cell stopped before it could lift the cell out with its light. The loop draws
borders for several such purposes. Stage 2 encloses bodies. Lenses read each other's outlines. A take uses a
footprint and a band, and the halo leaves with the cell that spread it. These are the geometries beneath the
operations we just followed. They make up the second move of **H1**. In each case the structure uses the
data's shape to enclose a region and writes a law as a border.

A nucleus shows itself by a gestalt. It is contiguous and closed, roughly round, brightest at its center, several
slices deep, and it holds a space of its own. Each of those words comes from a law, and so does the halo a nucleus
spreads: contiguity and closure are the gestalt, roundness and a sane size are biology's, and the bright center and
the halo are the optics of a fluorescent source. The band is a nucleus's depth, one space is physics, and the
camera's flicker sets how finely any border is known. Read as a relief of light, a nucleus is a peak. Its border is
where the peak falls to its surroundings, and a valley is where one \<object> ends and the next begins.

### 6.1 Bodies and Outlines: The Coastline Answered

How long is a nucleus's border? Traced place by place, it is ragged with the camera's flicker, and, as in the
coastline paradox (Mandelbrot, 1967), the finer the ruler, the longer the border, until its length measures the
flicker rather than the nucleus. An oval laid over the body would give a border of sane length, but it would erase a
dumbbell's waist, and the waist is how two touching nuclei are told from one.

A body's **outline** answers the paradox. It is the body's border pulled taut: the trace made as short as it can be
while the body's area and topology are kept. Three constraints meet in the pull. Of all loops enclosing one area, the
circle's is the shortest, so shortening the trace at a fixed area rounds the shape as far as the data allow. The
knowledge that a nucleus is roundish is thus applied as a pull, never imposed. No border is known more finely than
the flicker, so none is moved farther than its flicker. And topology is kept: a dumbbell whose waist is deeper than
the flicker keeps its waist and its two centers, and reaches the Scissors whole.

Each border point gets a **leeway**: how far the flicker could have displaced it. The leeway is the flicker at the
light there divided by how steeply the light falls across the border, held between half a place and half a speck (1
µm). Then, pull after pull until nothing moves:

1. Each point moves halfway onto the chord between its two neighbors, which shortens the loop most for the least
   motion;
2. Each point moves halfway toward an oval around two centers that the loop's own area and second moments set on its
   long axis, farther apart the longer it is than wide (one center, for a round loop);
3. The loop is eased along its normal to hold the area it was traced with, and each point is held within its leeway
   of where it was traced.

Figure 20 shows the pull on one lens's bodies: each trace shortens, and each shape is kept.

![An Outline Pulled Taut](figures/F08.png)

*Figure 20.* An outline pulled taut: four bodies the Dark Share lens draws at slice 7 on a sparse
plate, in the first round. (A) Each border as traced, ragged with the flicker of single places. (B)
The same borders pulled taut, no point moved farther than its leeway; the dim fill is the places the
pull shed. Scale bar 10 µm.

A shape is sane when its outline is one closed loop and its width, the diameter of a circle of its area, lies between
4 µm, the narrowest nucleus, and 15 µm, the ceiling the structure keeps for one cell. A wider shape is taken whole,
and parted after the take (§5.3). Each body is pulled taut on its own as the lenses begin to read each other, so
neighbors never join across the lane between them. What a body drew outside its outline is kept as a finding, never
discarded. The outlines the last look reads, and the shape the clean-up keeps, are pulled taut the same way.

### 6.2 The Dome and Its Territories

Light from a fluorescent nucleus peaks at its center. To use that fact, we look for peaks of the negative
Laplacian of a Gaussian blur at the scale of a nucleus (Marr and Hildreth, 1980). The response is positive
exactly where a place outshines its surround. Each place on the slice goes to its nearest peak, so a dim
nucleus can hold a territory beside a bright one without having to match its strength. That territory is the
center's **dome**, and the **dome link** points from a place toward its center.

The dome link says which places belong together. It is a cheap prior, drawn by distance alone, and it never decides
alone: where it errs is information (§1.2). Figure 21 works through one example, on a sparse plate. Its first
panels mark a slice's bright centers, faint ones included, and give every place to its nearest center. The last two
show bodies the structure enclosed, each holding two centers. The expert called the first two cells and the second
one cell. Two centers alone do not make two cells, nor does one center make one cell. Where the dome link and a call
disagree, the disagreement is evidence, kept beside the call. Whether a candidate is one nucleus, and where to part
it, is read in part from whether its places point to one center or two. The vectors also write a dome link (§7.1).

![A Slice's Domes, and Two Bodies That Each Hold Two Centers](figures/S5.png)

*Figure 21.* A slice's domes, on a sparse plate. (A) The untouched light of one slice, every
bright center marked in cyan, faint ones included: a place brighter than its surroundings at a
nucleus's scale. (B) Every place given to its nearest center: each territory tinted over the light,
black where territories meet, each center a black dot; the box frames the body drawn in (C). (C) A
body that holds two centers, its places tinted by the territory each lies in, with an arrow at every
second place toward its own center; the expert called it two cells. (D) Another body, drawn the same
way at its own slice, also holds two centers; the expert called it one cell.

### 6.3 One \<Object>, One Space

Two \<objects> never occupy one space, and two at different depths are different \<objects> (§3.3). The law is applied
twice.

Among the lenses' bodies in a round, those at one depth are joined, and the cell is counted once. Bodies that lie one
over the other are recorded on each other and never merged. A body at a middle depth may overlap two partners that
lie one over the other, and no join is forced through it: the column decides, and a lens standing where the column
holds no hump abstains. A cell's footprint is the union of its bodies, pulled taut once more.

Among the candidates, the law is **one space**: the settling of objects that share voxels, each counted as its
footprint through its band. Two candidates that share voxels are one object to settle, never two cells by rule. They
are two cells not yet parted, or one cell taken twice, as the expert's call and the memory decide. Two whose outlines
overlap but whose bands share no slice lie one over the other: different \<objects>, never merged. Who keeps a region
that two candidates share is settled in the clean-up, by its ownership map (§10.5).

### 6.4 The Column and the Band

A nucleus spans several slices. Down its column the light rises and falls once, giving the hump of its band
(§5.5). Where the light dips and rises again, the dip is the valley before the next cell.

The column holds one number a slice. Each place under the footprint is put through stage 1's two filters. A place
both filters keep gives its light above that slice's haze, counted in flickers of the camera, and a place either
filter removes gives 0. The slice's number is their mean. From the cell's own slice, the structure climbs to the top
of the hump, the middle of the band, and then walks down each side while the light stands above one flicker. Where
the light rises again by more than one flicker past a dip, the band ends at the dip. At the top or bottom of the
recorded stack, a cell may have only part of its hump in the record. The climb and the walk both stop at the stack's
edge, so the edge slice can be the hump's top, and the band ends there. The cell's depth is the median, over its
footprint, of each place's own brightest slice within the band, so light from a brighter cell at another depth lends
it nothing. The hump's top and that median are the cell's two depth readings, and whether they agree is kept with the
cell.

### 6.5 The Halo Goes With Its Cell

To remove a halo we need the cell as a source of light. Its optics tell us what it contributed both in the
plane and in depth, so the correction takes that light out of the volume with the cell (§5.5). Modeling the
correction is modeling the cell (§1.8).

In the plane, at each slice of the band, the take follows the cell's drop-off without assuming its curve. It grows
outward from the footprint, ring by ring, and takes each neighboring place whose light is at most one flicker above
the lowest light on the way to it: light still falling away from the cell. It stops where the light turns up toward
another source or sinks into the haze, and it never enters another cell's footprint or a voxel already taken. What it
leaves, the faintest outer light of the halo, belongs to the haze, which is read again each round. Figure 22 shows
the take on a crowded plate: with every other taken cell pulled out around them, three nuclei keep their own light.

![Nuclei Called One Cell, With Every Other Taken Cell Pulled Out](figures/F09.png)

*Figure 22.* Three nuclei the expert called one cell, on a crowded plate, one to a column. (A)
The cell's slice, untouched. (B) The same slice with every other taken cell pulled out through its
band, with its drop-off in the plane, its places given the haze. Magenta outline: the cell's
footprint. The clean-up's layers (§10.4, §10.5): magenta laid over the light, the shape its clean-up
keeps; olive, material it takes off as noise; green and teal, other candidates holding part of it
(right column). Orange: every other taken cell at that slice. Each column names the cell's slice,
each row the view.

In depth, the law is computed outright. Take a cell whose peak light stands L₀ above its slice's dark, and whose
radius is r. Its light falls with distance d from its center as L₀(r/d)², and meets the dark's flicker σ at d =
r√(L₀/σ). That distance in whole slices, rounded up, is the cell's **reach**. A brighter cell reaches farther, and
any cell reaches farther over a quieter dark. Above and below its band, the take subtracts from the cell's column the
light that the inverse-square law says the cell spreads, out to its reach. What remains is the slice's haze, or
another cell's own light. So a cell stacked beneath survives, for reaching down to find. Figure 23 draws both
directions in a side view of one cell.

```
 A side view through one cell's center: x across, depth down

                       Before the take                After the take
                    .......................        .......................
 Above the band,    .........:::::.........        .........~~~~~.........
 within its reach   .........:::::.........        .........~~~~~.........
                    .......oo@@@@@oo.......        .......~~~~~~~~~.......
 The band           .....oooo@@@@@oooo.....        .....~~~~~~~~~~~~~.....
                    .......oo@@@@@oo.......        .......~~~~~~~~~.......
 Below the band,    .........:::::.........        .........~~~~~.........
 within its reach   .........:::::.........        .........~~~~~.........
 Beyond its reach   .......................        .......................

 @  The cell: Its footprint through its band       .  The slice's haze
 o  Its drop-off in the plane                      ~  What the take leaves: The slice's haze
 :  Its light in depth, L₀(r/d)², out to its reach
```

*Figure 23.* The halo removal, in a side view of one cell.

The same law gives the depth check, a law check of one space. It asks whether a brighter taken cell lies above or
below a candidate's brightest place, within the reach of the time point's brightest sane cell, and covers much of the
candidate's footprint. If one does, the two may be one cell counted twice.

### 6.6 The Candidate Pool

Every take yields a candidate, an \<object> pulled out and not yet called. It carries what the structure knows of it:

1. Its footprint, its band, and its column before the take;
2. Its own light before the take, kept apart from the volume, and the voxels taken at each slice;
3. How it came out: its route (the first pass, the site search, reaching down or the last look), its round, the
   lenses that held it, the bodies over or under it, and whether its two depth readings agree.

How it came out is a physical fact: a nucleus resolved cleanly in a first pass and one found only beneath another are
different objects, each with its own lineage (§1.9). The vectors write it as a facet of the candidate's places
(§7.1). The pool is generous by design. The structure offers every region it can enclose, and the expert's calls and
the memory settle which are cells (§8 to §10). Figure 24 shows the first candidates of a sparse plate, in the
order taken.

![The Candidate Pool: How and When Each Came Out](figures/F10L.png)

*Figure 24.* The candidate pool on a sparse plate, with how and when each candidate came out: the
first candidates taken, in order, left to right and row by row, each drawn at its band's middle, the
top of its hump, on one brightness scale for the whole time point. Each label gives the slice the
candidate is drawn at and the round that took it, then its route. All of them came out in the first
round, the first pass's candidates and then those the site search found. Magenta: the candidate's
outline; orange: the other taken cells whose band holds that slice; white crosses edged in black:
annotated nuclei within two slices, drawn for the reader.

### 6.7 Labels on Borders, and the Crack

A border can tell us how the things on either side are related. Consider a line in a drawing of blocks
stacked on a table. It might be the convex edge between two faces of a block, the concave fold where a block
stands on the table, or the edge of a block that hides what lies behind it. A **crack** is another
possibility. It is the seam where two separate blocks abut, face to face. Waltz called these alternatives
**labels** and used the physics of solids and light to say which combinations a real scene could produce at
a junction (Waltz, 1972). If none of a neighboring line's labels could accompany a label, he struck it. That
strike could force others (§1.5). Finer labels distinguished the light on either side and whether the line
bounded a separate body. This increased the number of labels available and sharply reduced the share a
junction could admit (§4.5).

Our borders carry labels for the same reason. The domain's **catalog** is a finite list of border labels,
region labels and junction rules, all drawn from its laws. For each border label a **side table** says what kinds
of region may lie on either side. Waltz required the sides of a crack to be lit alike, since the abutting
faces lie in one plane and catch the same light. A relation between \<objects> constrains both ways, though
its warrant can differ by direction. Where fluid is defined by its place between two bones, finding the
bones locates the fluid (§2.6). For the bones, whose identity is established on other grounds, the fluid
supplies a directional prior (§1.10, §1.11). The same relation can generate an \<object> from its neighbors
and check an \<object> proposed by another route.

A line inside a body presents a question to the catalog. Is it a mark on one \<object>, or a crack between
two? We read the line against the canonical form (§2.2). A hairline across a bone leaves one bone with a
specific departure. A piece a fifth of the length of a bone lying against a piece four-fifths as long gives
two \<objects> joined by a crack. Cooper pointed out a related property of manufactured shapes. A right angle
is common, while an angle of 85 degrees is no more common than one of 65. A discrete label can therefore
mark the departure from the canonical shape, with the canonical reading preferred until the drawing forces
another (Cooper, 2008).

Whether the body is one or several is decided before the take. We read the outline's waist and the places
that point to two centers against the canonical nucleus, one roundish body around one bright center (§6.1,
§6.2). The decision enters the assignment. The cut itself is drawn after the take (§5.3). Division is a separate event. The nucleus polarizes and is
pulled apart along an axis, a mechanical process the structure reads along the track (§12.6).

Labels that agree at every junction can still describe nothing that could exist. Lamb and Bandopadhay found drawings
of solids whose labelings were legal line by line and junction by junction, and which no arrangement of planes could
produce (Lamb and Bandopadhay, 1993). Local consistency is necessary and not sufficient. The checks over whole
regions and over the domain's geometry are the law checks of §3.6, which support a judgment and never establish one
(§11.5).

Labels propagate within a round, before the take, and the residual is read again across rounds (§5). The role of the
catalog is the same in every domain. Its contents are the domain's, authored by its expert from its laws, as its
lenses are (§14.1).

Some questions are still open after the catalog and the geometry have spoken. Dome links may point to two
centers in one body, two candidates may claim one space, or a cell may have been counted twice. Each question carries the reading
that raised it. We need a way to write these readings together before memory can use them to move a border,
as it does in §10 with peaks and valleys of resemblance to confirmed cases.

## 7. One Language: The Hypervectors

The record of a resolved time point keeps the findings of §5.8. For each candidate it carries the footprint,
band and route described in §6.6. It also carries measurements in their own units, such as a focus score, a
depth in slices, a round and a median. A teacher's case and a candidate have to be compared. So do a carried
cell and the next picture. To make either comparison we need a common way to write those different readings.
**H2** proposes one exact language, in which every place can carry every scale it belongs to, any two
readings can be compared by one operation, and a difference can be named.

The structure writes the vectors. Once written, the same records are available to memory and to every later
reader.

### 7.1 What One Place's Vector Holds

Suppose one measurement at a place can give any of several answers. Its reading ticks the entry for the
answer it gave. Give every measurement its own entries, and the vector at a place is the ledger of §1.6.
Tally those entries over an \<object>'s places to obtain its profile (Figures 25 and 26). We give the
arithmetic that makes the tally exact and cheap below.

A **hypervector**, or **vector**, is a long array cut into blocks. Each block is a **bank**, which holds one kind of
reading, and every value a bank can hold has a row of its own, an entry of the ledger. The rows are exact
Sylvester-Hadamard rows. Any two different rows cancel exactly, so the values written in one bank never blur into
each other, and banks, being separate blocks, never touch (the carrier, §13.1). A reading is written by lighting a
row, either as a **digit**, −1, 0 or +1 against a middle fixed for the movie (§7.2), or as a word. Writings add, and
each still reads back exactly, so a vector is fully described by how often each row was written. A **bundle** is
such a sum, kept as whole-number row counts, and an \<object>'s **profile** is the bundle of its places. What the
vector adds over its counts is one kind of object for every table in the system, so that no table needs a schema of
its own to meet another (§13.1).

There is one vector for each place of the flat picture, and the lenses share it. Each lens writes its own facets
there, in banks of its own, as the composite does in the full vector. A **facet** is the part of a place's vector
written at one scale. The table gives each facet and says whether it is written only in the **full vector**, which
holds every facet at the three anchors, or also in the **cheap vector**, which is read from the raw picture alone at
any time point.

| Facet | What it holds | Written in |
|---|---|---|
| The voxel, in each lens | Its light above the camera's dark, counted in the camera's flicker; the depth in slices it shows; whether the lens holds a body there | Full, cheap |
| The dome link and the ring | The place's light and depth, written into the bank of its direction to its center (one of eight), and into the ring's bank under its distance from that center (one of four rings) | Full |
| The 16 × 16 neighborhood, in each lens | The grid square holding the place, as it stood at the start of the round its cell came out in: median, variance, share not black, frequency (how often the light's digit rises and falls across it), its spread of digits, its share with no signal | Full, cheap |
| The lens | Its whole picture at the same moment: median, variance, share not black, light, how one-sided the light lies; the camera's dark at its depth; how clearly the lens stands there | Full, cheap |
| The plate | Whether it moves; the share stage 1 leaves not black; its light; read once, at the start of the movie | Full, cheap |
| The lenses' conversation | How many lenses at near depths hold the place; whether they count it as one cell, disagree, or hold it alone; a body over or under it at another depth; the gap in slices | Full |
| How its cell came out | The route (the first pass, the site search, reaching down, the last look); the round; the lenses; the bodies over or under it; whether its depth readings agree; the humps down its column | Full |

A place's ledger thus holds every scale the place belongs to, from its own voxel to the whole plate, for the reason
a strand of DNA can be repaired (§1.8). The structure around a place supplies what the place's own reading lacks,
and each scale is checked by the others. The vector makes that information available, but the reasoning of each
question must still use it. Any question may read any scale. Each scale's evidence stays in its own banks, readable
apart, and a disagreement between scales is kept, never pooled into one score that picks a winner (concurrence,
§5.4).

Each surrounding facet brings in what the place alone cannot know. The lens and the plate give the place its scene.
They point, and never decide alone. The dome link carries the dome's territories into the vector: every place of one
dome points at one center, so which places belong together is kept without being stored. The ring is the place's
light and depth written under its distance from that center, which falls in one of four rings of distance (Figure
25, panel D). The ring keeps a nucleus's bright center in its profile. And no error in finding cells can corrupt
the neighborhood, since a square of the grid is where it is by definition, not where a cell was guessed to be.

Together, these facets place a cell in its **context**, the class it falls in by what its vector says of its
surroundings and of how it was found. Its classes are a sparse or crowded plate, moving or still, light or dark
signal, its route out of the rounds, and the direction to its center. The priors' regime key (§5.1) is the field's
part of a context. The vector holds what is known before a question is asked. The answer, such as how well a
context's cells resolve, is measured in teaching and kept beside the vector, per context (§12).

Figures 25 and 26 write one nucleus this way. It lies on a sparse plate at t/2, and the expert called it one
cell. The two lenses that stand within its depths keep every one of its places and read them above their middle. The
other two stand far from its band. Their stage 1/2 throws out most of its places, and there each writes only its
cheap reading (§7.3). The composite of the residual (§5.6), made once the round's first pass had taken the nucleus,
holds over half of its places black, and it is silent there.

The dome link and the ring are read in another composite, the one made in stage 0 at the start of the round the
nucleus came out in, and they are written only where that composite keeps the place. That composite gives each place
to its nearest bright spot in the plane, at any depth (§4.3). Spots above the nucleus's band own most of its
footprint, so the link is written at just under half of its places. Most of those point to the nucleus's own center.
Along its upper edge they point up, to two bright spots beyond it. Summed, its places' rows are its profile. No
entry of that count table means nucleus; the profile is all of them together.

![One Nucleus Written at Every Scale](figures/H2a.png)

*Figure 25.* One nucleus written at every scale, on a sparse plate at t/2; the expert called it
one cell. (A) Its light at the slice of the lens that drew it, its outline magenta, a white ring at
the bright center most of its places belong to. (B) The voxel: each place's light as one digit in
each lens's picture and in the composite, blue below the static middle, gray at it, red above; a
place written by its cheap reading alone is pale, and a silent one blank. (C) Its own voxels: each
voxel's digit along its footprint's middle row through its band, depth running down, the band's
thirds marked. (D) The dome link and the ring: an arrow at each place that writes a link points to
the center that place belongs to (a black dot), over the four green rings of distance from it; a
place that writes none is blank. (E) The 16 × 16 neighborhood: the Gradient lens's picture cut into
its squares, each tinted by the digit of its median. (F) The lens: its whole picture, and the digits
of its readings. (G) The plate, read once at the start of the movie: still or moving, its share not
black, its light.

![The Lenses' Conversation, How Its Cell Came Out, and Its Profile](figures/H2a2.png)

*Figure 26.* The nucleus of Figure 25, its readings across the lenses and its profile. (A)
The lenses' conversation: how many lenses near its depth hold each place, what they counted it as,
and whether a body lies over or under it. (B) How its cell came out: its route, whether its depth
readings agree, and the digits of its round, its lenses, the bodies over or under it and its humps. (C)
Its profile, written in full where a lens keeps a place and by its cheap readings where the place is
black (§7.3): every place's rows summed into one count table, one line a bank and one entry a row, an
entry's color deepening with the share of the nucleus's places that write that row.

### 7.2 The Digit, Against a Static Middle

Each measured quantity is written as one digit: below its middle, at it or above it, the three answers a balance
gives to a weighing (§1.6). One digit serves because the questions asked of a reading are categorical. A reading
need only fall on the right side of a line. Within a movie the middle never moves, so every digit of the movie is
written against one reference and compares with every other, across its places and its time points. The digit thus
has the shape of learning in the classical sense (§1.7): a departure from the expected, written with the way it was
off.

Every metric and lens gets one **static middle**, a pair of low and high edges shared by every place and
time point of its movie. Below the low edge the digit is −1, above the high edge it is +1, and between them
it is 0. We read the edges cheaply, in real time, once at the start from the movie the system is handed, and
use them throughout the run. Where a metric has many readings, the edges are their terciles, so the digits
are equally likely within that movie. Each digit says where the reading stands among those of its own movie.
That is what lets us compare a candidate from one movie with a case taught on another (§9.4). We choose no
middle to separate confirmed cases.

A digit's middle, the camera's dark and the \<object>'s canonical form (§2.2) answer different questions. The
middle places a reading among those in its record. The dark gives the black its baseline. What the reading
ought to be when nothing has happened to the \<object> is held by its confirmed cases (§8.1).

A digit lights one of three rows, so a bundle keeps how its places spread over the three. An object half above and
half below its middle stays distinct from one that lies entirely at it. The value itself is kept beside the digit. A
quantity enters computation at its value, and comparison and recall by its digit.

A digit holds about 1.58 bits. It is a squint, one rung of the precision ladder (§13.4), and its loss is taken in
the view and in how the reading is written, never in the record (§4.6). Bundling, decoding and comparing are
whole-number arithmetic, and they lose nothing. Few bits suffice because the space is constrained, for the four
reasons of §1.6, and each is met here:
- The question is small. Cells barely move, so between anchors it asks only where a known cell went, among the
  places its motion allows.
- It is asked as a change. The prediction carries the known motion, so a digit need only say whether the light is
  still there, moved a little aside, or not there (the look, §12.2).
- Sources combine. A cell covers hundreds of places, each written in several facets. The limit is how far the views
  are independent, not what one digit holds, so their independence is measured (§1.3) before their agreement counts.
- Exclusion narrows the question. Two cells never occupy one space, nothing merges, and time runs one way. A lawful
  exclusion also changes the meaning of what remains (the Monty Hall move, §1.5, §5.6).

### 7.3 Silence and Black

If we read a value at its middle, we tick the row for the digit 0. If we never made the reading, the bank is
silent. Silence is the **informational zero**, "no reading here," which makes no claim (§1.12). A comparison
therefore leaves that bank out of both the dot product and the norms.

Black is silence in the full analysis. Where a lens's stage 1/2 clears a place, that lens spends no full analysis
there, and where stage 0's composite holds a place black, no dome link or ring is written. Yet a black place still
writes something. At an anchor it writes its **sparse** vector in place of the full one: its cheap readings and,
where the last look read something there, the last look's. Between anchors every place gets the sparse treatment,
its cheap readings alone (§7.4). And because nothing can resolve a cell it is never shown, the whole box at an
anchor is also written cheaply from the raw stack. A cell that every lens's stage 1/2 cleared can still be found by
the search for missed cells (§11.1).

The absence is kept as well. The square, the picture and the plate count the place in their shares not black. Each
picture's black decides only for that picture.

### 7.4 Full, Sparse and Cheap

The heavy analysis runs at three time points, and the vectors follow it. The full vector is written where that
analysis ran, and the cheap vector wherever a raw picture exists. Like is compared only with like.

| Vector | When it is written | What it holds |
|---|---|---|
| Full vector | t/3, t/2 and 2t/3, once the box is emptied; where a lens's stage 1/2 keeps the place | Every facet |
| Sparse | At the anchors, where a lens's stage 1/2 throws the place out; between them, every time point | Its cheap readings, and at an anchor the last look's |
| Cheap vector | Any time point, from the raw picture alone | The voxel, neighborhood, lens and plate facets; the expensive banks silent |

The full vector is written from values the rounds already computed, so writing it is only counting. Between the
anchors no full analysis runs. Each time point gets the sparse treatment of its raw picture, its cheap vector alone,
written at the carried cells' bands for the look and wherever the search for missed cells looks.

Full and cheap vectors share bank names but read different sources. A full vector's cheap-named banks hold the
processed state: a taken cell's light as it was taken, black where stage 1 set it, and the square and the picture of
its round. A cheap vector's banks hold the raw picture. At an anchor each cell has both profiles, the cheap one read
from the raw picture over its own footprint through its band. Set side by side, per context, they are **the
calibration**: the relation, recorded at the anchor, between cells' full readings and their cheap ones. The looks
between anchors compare cheap with cheap, and the calibration is the scale on which they judge "the same". It is
also the scale on which the look's fourth check reads how far a cell's cheap readings at a step lie from those at
its anchor (§12.2, §12.3).

Figure 27 sets the nucleus's two profiles side by side. Where both read, they read the same rows, except in three
readings, and each difference has a reason. No lens draws a body in the raw picture, so whether a lens draws one
there differs. The whole picture's variance is lower in the processed picture, where the cells taken before this one
are out. And the lens's standing is not read in the raw picture at all. The banks that only the whole pipeline
writes are silent in the cheap profile.

![A Cell's Full Profile Beside Its Cheap Profile](figures/H2b.png)

*Figure 27.* The nucleus of Figure 25: its full profile beside its cheap profile, bank by
bank. (A) What each profile reads. The processed state is the Gradient lens's picture in the round
the cell came out in, where the cell taken before it (orange) is out and its hole set to the haze.
The raw picture is the untouched slice, every cell's light still in it. (B) The two count tables on
shared lines, one line a bank, colored as in Figure 25. The full profile is written at the anchor
as in Figure 26, its dome link and ring read in the composite made at the start of the round the
cell came out in; the cheap profile is read from the raw picture alone, under the same bank names.
Between them, a bar shows how each bank's places are written: by the full analysis (dark), by their
cheap readings alone (pale), or not at all (dashed). At right, each bank's two lines compared. The
dashed frames are the cheap profile's silent banks: those only the whole pipeline writes, those of
the lenses that stand outside the cell's band, and, in this profile, the composite's.

### 7.5 A Profile Is a Bundle

An \<object>'s profile bundles the vectors of its places. The same arithmetic bundles what several analyses
said at a candidate's place, because a bundle of bundles is still a bundle. Neither the order of bundling
nor the scale of the object changes the operation. It is exact, and subtraction undoes it.

For every metric of every facet, a profile holds how many of the \<object>'s places lie below the middle, at it and
above it, and for every word, how many places say it. A cell's full profile also bundles its own voxels through its
band, keeping how its light falls through depth as the ring keeps how it falls from the center. Where each place
lies is kept beside the profile: the footprint, with each place's digits and values. A confirmed case is kept whole,
as a bundle of its own (§8.1).

### 7.6 One Comparison, and a Difference Named

When two analyses have written their readings into banks, a question can read both banks in the same
comparison. The common encoding is what lets us do this without setting one lens's units against another's.

The **cosine** is that comparison: the cosine of two profiles' row counts, taken over only the banks a question
reads. For tallies like these it is 1 when two profiles hold the same proportions, and 0 when they share no row.
Since the rows are exactly orthogonal, it is exactly the cosine of the two vectors, taken in whole numbers under one
contract (§13.2). It serves recognition, the search for missed cells, the look, and recall from every memory.

A question reads the banks of the readings it is about, at any scale. Which banks those are is named before the run
it judges, in the **layout**, the versioned arrangement of banks, metrics and rows. The question of Figure 28,
about an object's appearance, reads its own voxels, its dome link and its ring. The look, which asks where a carried
cell's light now is, reads every scale the cell's cheap profile carries. No bank carries a weight, and none is
chosen because it separates confirmed cases.

The writing has an exact inverse, so where two profiles differ can be named: in this bank, on this metric, so many
more places below the middle. A difference so decoded is a statement about named readings, never one number, and it
names what may be a near miss's one difference. Whether that difference marks the failure is settled over the cases
(§8.6).

Figure 28 sets the nucleus beside an object the expert called noise. Their cosine says how near they lie, and the
decode says what differs. The cell's own voxels lie mostly above their static middle, and the noise's mostly below.
Of the places that write a dome link, most of the noise's point north-east, to a bright spot beyond it. The cell's
point every way, most of them to a center inside it. And the cell is bright through the middle and bottom thirds of
its band, the noise dim in every third.

![A Difference Decoded Into Named Readings](figures/H2c.png)

*Figure 28.* A difference decoded into named readings, on a sparse plate. (A) Two objects the
expert called, one cell (the nucleus of Figure 25) and noise, each in its light at the slice its
outline was drawn at. Beside each, its dome link, drawn where the composite made at the start of its
round keeps the place and blank where that composite holds it black: an arrow at every second such
place of the cell, and at every such place of the noise, points toward the center it belongs to
(black dots), over the green rings. (B) Their full profiles, written as in Figure 26, over one
question's banks, those of their own appearance (their own voxels, the dome link, the ring), colored
as in Figure 25, a dashed frame a bank a profile does not write. At right, how far apart the two
lie in each bank; below, their one cosine over these banks. (C) The difference, named bank by bank
from the exact decode of the row counts.

### 7.7 No Single Number Means Anything

The camera's dark, a brightness, a size and a focus score each say something exact about what they measure.
What we want to say is "cell". That word depends on how the light falls from a center, which lenses hold it
and what lies above and below it. Even the cosine gets its meaning from what it compares (§1.10). The
language puts a profile and the memory's cases in the same form so we can read them together over the banks
the question uses. The agency decides or abstains.

The bridge under H2 is measured, never assumed: that the profiles keep the distinctions each question needs (§2.4).
Beside it, and measured the same way, is how far the views' errors are independent. A view's agreement counts for
what it says beyond the others, so their errors must be independent enough for their agreement to be evidence (§1.3,
§7.2). An exact code does not make an observation lossless. What an earlier black silenced, no profile brings back,
and that is why the readings behind each such decision are kept (§1.2).

## 8. The Unmasking: Bundles Are K-Lines and Censors

A bundle from §7 already records the readings that occurred together over an \<object>'s places. Suppose an
expert confirms what the object is. The bundle can then recall the interpretation that worked and the
procedure that went with it. That is the operation Minsky wanted of a **K-line**, a memory that re-creates
what was active in a past success (§1.7; Minsky, 1979).

This is the correspondence at the center of **H3**. The very bundles used to compare \<objects> give us the
substrate for K-lines and for censors that prevent an interpretation. A confirmed candidate's bundle becomes
a cue of the K-line for its answer. The call's −1 digits become remembered censors. The design's
representation already has the form its memory needs. What it learns in the classical sense must come from
confirmation outside that memory.

### 8.1 Bundling as Memory, and What Is Learned

A bundle is already a memory. The bundle of an \<object>, or of a region of one, records which readings were present
together over its places, at every scale they belong to, its surroundings included. Once an expert confirms the
candidate, the bundle records what was present in a success, which is what a K-line keeps.

A **case** is one remembered example of a typed object in a context. It keeps four things: its bundle; the role
confirmed for it, its call; what was expected of it and, where that was off, how it was off; and its source, what
confirmed it. The cases of one answer are kept together in a **bucket**, the store of confirmed cases for that
answer, and they form that answer's K-line, each case's bundle a cue to it. They are compared one by one, each kept
whole, since a sum alone would lose which readings occurred together in each case.

This is learning in the classical sense (§1.7). The memory holds the expectations that held, its K-lines, and the
ways expectations failed, its censors written from near misses. It is never a store of positions or data points, and
never fitted weights. What it learns concerns roles assigned to typed objects in a finite space of valid contexts,
within a fixed representation of the objects that matter physically and visually.

Recall works by nearness, and what it finds is a precedent in Winston's sense, not a sample to generalize over: one
confirmed expectation, or one confirmed departure, in its context. A case is recalled by its bundle, never by its
place, and it keeps where it was taken only as its source.

The memory measures nothing itself. It reads the bundles the structure writes. The store described here belongs to
the one-real-cell agency (§11). The clean-up reads it on each candidate in the residual, to draw the line between
noise and cell (§10), and so does **the cell assignment**, which sorts what the clean-up keeps as one cell; several,
N; or noise.

The store is first taught by the expert's calls, each kept whole as a case with its source. Afterward a case joins
it only under the guard (§1.7, §1.14).

### 8.2 The Unmasking, Stated Operationally

What does a recalled interpretation do? It gives the candidate a route to a tool the structure already has.
This is the sense in which a K-line remembers a method. Minsky illustrates it with an image from Kenneth
Haase. Red paint smeared on the hands before a repair marks every tool the repair uses. A wrench that did
not fit should carry no mark (Minsky, 1986). The table matches those roles to the K-line here (Minsky,
1979).

| Minsky's K-line | Its counterpart here |
|---|---|
| Made when an idea or a solution is to be remembered | A case, made when an expert's call confirms a candidate or corrects what was expected of it, and kept in the K-line of its answer |
| Connected to the agents active at that moment | The case's bundle: every reading present over its places, at every scale |
| Activated by a situation that calls for it | The cosine of a present bundle with the case's, over only the banks the question reads |
| Induces a partial state resembling the one that made it | Reactivates the interpretation the case confirmed |
| Remembers methods, not answers | Routes the candidate to the procedure that interpretation calls for |
| The painted tools, and the wrench that did not fit | +1 digits, a positive memory; −1 digits, remembered censors of an interpretation |
| Prevention pointers, for which he saw "no easy way"; the detection of differences, crucial to Winston's learner, only sketched | The censor, stored with a confirmed bundle as its key; the exact decode, which names a difference |

**Recall** is the return of an interpretation by resemblance to a case. With the interpretation comes the procedure
it calls for:
- "One cell" admits the \<object> as one cell;
- "Several, N" sends it to **the Scissors**, the tool that parts a candidate into N cells at the most obvious
  places, the valleys between its centers, read in part from its waist and its dome links (§6.1, §6.2). The contract
  of N is never a quota: the Scissors make no part the light will not give;
- "Noise" takes the whole candidate out of focus. It is not admitted as a cell, and the decision, kept beside the
  case it rests on, is itself a finding (§5.2);
- In the clean-up, a remembered cell weighs against the noise interpretation of a place, and remembered noise draws
  the line between noise and cell in.

### 8.3 The Calls in Ternary

An expert can call a candidate or a region one cell, several (with a count N), noise or not-cell-not-noise.
The expert can also abstain. The memory keeps the word as a **ternary call**: one balanced-ternary digit on
each question the call addresses. The digit says that the call gives evidence for (+1), evidence against (−1) or no evidence (0). The clean-up and the cell assignment ask about noise and cell. Here is what each
call writes on those questions:

| Call | Noise | Cell |
|---|---|---|
| A cell | −1 | +1 |
| Noise | +1 | −1 |
| Not-cell-not-noise | −1 | 0 |
| An abstention | 0 | 0 |

The logic of the table is §1.12's. A cell and noise are each other's inversion, and not-cell-not-noise is the third
claim that constructed orthogonality allows. An expert makes that claim of the artifact of a cut in the wrong place,
of a region holding several cells, and of a piece of one cell that cuts into another: each is certainly not noise,
and not one clean cell either. A whole candidate called several, N, writes no digit on these two questions, since
several, N, answers another question, what the whole candidate is. Its call is kept in the identity bucket for
several, beside the clean-up's buckets for regions (§9), and in the clean-up it stands with the cells (§10.3).

Every −1 a call writes is a fact of its own, given or confirmed by the expert, never inferred because a positive
match is missing. A call's 0 is silence. A reading at its static middle writes the same digit, but that reading was
made. An abstention is kept among the calls, yet it never becomes a case, and it teaches nothing.

### 8.4 Fuzzy Identification

**Fuzzy identification** is recognition by graded resemblance to confirmed cases, never by a threshold on one
number. It computes one cosine, over only the banks the question reads, between a present bundle and each case. It
rests on the bridge under H3, Winston's precondition for reasoning by precedent, which he called historical
continuity: a situation similar to a past one generally leads to similar results (Winston, 1980). The expert's calls
establish that a resemblance is right. Figure 29 shows recall on a crowded plate, on candidates the expert had
not called, and §9.2 gives the expert's verdict on them.

![Recall on Candidates the Expert Had Not Called](figures/F12.png)

*Figure 29.* Recall on candidates the expert had not called, on a crowded plate. (A) Kept shapes
the memory reads most clearly as cells. (B) Pieces it reads most clearly as noise. Each is drawn,
and its bundle written, on the slice where its outline was drawn, every cell's light still in it.
Each label gives the shape's or the piece's size in places and two cosines of its bundle against the
stored cases of other objects: Noise, to the nearest stored noise case, and Cell, to the nearest
stored case on the cell side. The cosines, taken between bundles squinted to 8 bits (§13.4), chose
what is shown and decided nothing. Magenta outline: the candidate; magenta laid over the light: the
shape kept; olive: a piece taken off as noise; orange: the other taken cells at that slice.

In a drawing, each case acts by its digit on the question drawn. A +1 case is an **attractor** (§1.7): a place that
resembles it is a valley the line takes in. A −1 case is a **repulsor**: a place that resembles it is a peak the
line avoids. A 0 does nothing. How the clean-up draws its line on that relief, and why the drawing needs no level,
is set out in §10.4.

Where recall assigns an answer, whether a case speaks at all is set against chance. Its **trust radius**, the level
a resemblance must clear, lies where the resemblances that chance alone produces end, and it is set on real data. It
says when a resemblance is not an accident, never what a cell is. Every case within its trust radius speaks. At the
cell assignment, cell cases speak for "cell" and noise cases against it. Cases of several, N, which write no digit
on cell, speak for their own answer, several, N. Not-cell-not-noise cases, 0 on cell, do not speak there at all. The
answer is assigned by concurrence (§11.2).

### 8.5 Censors: Negative Expertise

A **censor** (§1.7) is a memory or a law that prevents an interpretation. A *remembered censor* is a confirmed case
whose −1 digit pushes against an interpretation. Minsky called such knowledge negative expertise (Minsky, 1994):
knowledge of what not to do, which can shape a search before it starts, more cheaply than generating and testing. In
a constrained domain, what something is not tells what another thing is (§1.5, §4.6). So a remembered cell censors
"noise", remembered noise censors "cell", and not-cell-not-noise censors "noise" alone.

A *law-given censor* is a law that forbids outright, and it is absolute. The law that no two cells merge, one
consequence of memento mori (§3.3), forbids a merge.

Remembered censors act in two operations, which are kept apart. In a drawing, a remembered censor is a repulsor,
weighed against the nearest attractor, and never an absolute veto. In recall that assigns an answer, a censor
written from a near miss vetoes its one answer within its trust radius, and nothing else. Every remembered censor
rests on a call, or on a failure its agency's own oracle has confirmed. A refusal never writes one, whether it is a
take the structure refused or a place the clean-up leaves unresolved or unassigned (§11.3).

### 8.6 Near Misses, and the Difference Named

A **near miss** (§1.7) teaches when we can name the one significant respect in which a confirmed failure
differs from a right answer. That respect is the exception a warranted conclusion stays open to (§1.10). A
failure with several differences teaches only when cases like it share one consistent difference. A refusal
supplies no failed expectation.

A near miss comes from an agency's own failure, confirmed by a signal independent of the memory, and which signal
that is depends on the agency. For the one-real-cell agency, it is a call that corrects the memory's proposal. For
the every-cell agency, it is a call of noise where the agency accepted a cell, and such calls are the source of its
censors. The near miss is read against the K-line it recalled, and its one difference is named. What it writes
sharpens the memory and is decided against chance, in one of three forms:
1. Where the difference marks the failures, it becomes a censor of the answer that failed;
2. Where the successes of that K-line are the side that varies, a new K-line is written, claiming only the readings
   on which those successes agree: a **split K-line**. The original is kept and read through it, and the split
   changes what is claimed, never which banks a question reads;
3. Where neither holds, nothing is written, and the failures wait.

Take a candidate that the memory recalls as one cell and the expert calls noise. The decode names one difference:
most of its places that write a dome link point to a bright spot beyond it, as those of the noise in Figure 28
do. If failures like it share that difference beyond chance, and the K-line's cells do not, the near miss writes a
censor. But a cell's edge places can point beyond it too. If the K-line's cells vary in it, a split K-line claims
only what they share.

The naming is what the exact substrate buys, and with it the substrate supplies both pieces Minsky found wanting
(§1.7). The exact decode names the difference between a failure and the K-line it recalled: which reading differs,
and what each says of it. The censor is stored with the failure's bundle as its key, a pointer to prevention. A code
whose banks interfere, even slightly, says how far apart two cases are, never exactly in what respect.

### 8.7 One Case and Its Recall

The correspondence is a reading of the representation, not an addition to it, and one case shows it whole (Figure
30). Take the remembered region at left in row A. The clean-up drew it as noise on its candidate, and the expert
confirmed it: an expectation that held. The case keeps the region's bundle, its digits (+1 on noise, −1 on cell),
what the drawing expected, and its source. Later the clean-up draws a region of another candidate, one the expert
has not called, and compares it with the remembered regions. This case is the region's nearest noise case, and the
nearest confirmed cell lies farther away, so the region comes off.

In row B the comparison runs the other way. On a third candidate a remembered cell is the nearer case, and the shape
the clean-up drew stays. The remembered noise at right in that row is itself a departure, since the clean-up had
kept that region. Resemblance decided both, and the expert's call, independent of the memory, establishes whether it
decided rightly. Shown both afterward, the expert agreed with each.

![One Case Beside What It Recalls](figures/H3.png)

*Figure 30.* One case beside what it recalls, on a crowded plate. Each row: in the middle, a
region of a candidate the expert had not called, which the clean-up decided; at left, the remembered
region it stands nearest, a case the expert confirmed; at right, the nearest remembered region on
the other side. Each tile shows its object's light at the slice its outline was drawn at, and each
bundle was written on that slice, every cell's light still in it. Olive: a region called noise;
magenta laid over the light: a region called a cell; a magenta outline: the whole candidate. Each
line carries the cosine of the region's bundle with the case's, over the banks of their own
appearance (their own voxels, the dome link, the ring), never with a region of its own object; the
heavier line is the nearer. The cosines are shown at 8 bits; the clean-up decides by the same
nearer-case rule in whole numbers. (A) A noise piece, which comes off. (B) A kept shape, which stays.

Each part of the correspondence is an operation the language already performs. The cue is a bundle. The recalled
interpretation, with the procedure it routes to, comes from a cosine over a question's banks. The censor is a
digit's sign, and the named difference is an exact decode. Memory adds only what the language cannot supply itself:
the call, what was expected of the case and how that was off, and its source. With them, what an expert confirmed of
other objects bears on this one where their contexts resemble. Classical AI is the natural reading of the
representation (§1.15).

## 9. Teaching Once: The Buckets

Recall can give back an interpretation and its route once it has a confirmed case. How does the first case
get confirmed? Figure 24 shows what the structure can give an expert on a sparse plate: candidate regions
with the readings that brought them out. The laws let the structure draw these regions. The expert supplies
the call, saying which candidate is a nucleus, which is several nuclei pressed together, and which is light
belonging to no cell. The call confirms or corrects what the structure expected (§8, §8.2). It is a judgment
of meaning (§1.10), and here the oracle is the expert's visual reasoning.

The expert supplies a correspondence between the readings the system holds and the kind they describe. A few
correspondences can do more than identify the cases used to teach them. A reader taught the sounds of
letters can pronounce a word never met because the sounds apply wherever those letters occur. Here a call
ties a kind to the readings that compose it, and recall carries that tie to new candidates that resemble a
confirmed case (§8.4). What the teaching has to show is that a correspondence given once can hold across
images of its kind.

An expert therefore teaches the memory once for each kind of image, and the memory keeps the expert's calls as cases.
The teaching is cheap: a few hours of calls suffice, on a few dozen examples of what a cell looks like and of what is
noise or wrong. This is what **H3** means by "taught once", and we call the teaching **the buckets**, after the
stores it fills.

Those stores, which §8.1 placed with the one-real-cell agency (§11), come in two sets that differ in what they are
read on. The identity buckets hold one cell, several and noise, and the cell assignment reads them on whole
candidates. The clean-up's buckets hold cell, noise and not-cell-not-noise, and the clean-up reads them on regions of
candidates (§10).

### 9.1 The Structure Proposes; the Expert Calls

For each candidate the structure proposes a word, and the expert's call confirms it or corrects it. The proposed word
is what the structure expected, and a call that corrects it records how the expectation was off: the departure that
learning in the classical sense keeps (§1.7).

The structure cannot settle the word by itself, since its readings carry numbers and no number means anything alone
(§7.7). Saying what a candidate is takes reasoning over the picture by the same laws the structure was built from,
and that reasoning goes far enough to propose a word. A hump down the column, a peak of light with a valley above and
below, signals a cell. Light that a brighter cell above or below explains by the inverse-square law is that cell's
halo. A candidate made of such light was taken before that cell or with it, and the depth check of one space flags it
(§6.5). Readings like these support a word, and the expert's call, an independent signal, establishes it.

Teaching starts from a sparse time point and a crowded one, each with its emptied box checked by eye. The emptied box
comes first because a memory can be taught only about what it is shown: where the box is empty, every cell-shaped
signal is among the candidates. Both plates are taught because their candidates pose different questions. On a
crowded plate a clump comes out whole, since nothing is parted before the take (§5.3), and one cell can be taken
twice. On a sparse plate one large cell can pass for a clump. Every case keeps its plate's kind as its context.

Each candidate is read in several ways, each measuring one thing, and the readings fall into four families by their
source. Its own light gives how many bright centers it holds, the humps down its column, and its resemblance to
confirmed cases. Its outline gives its area and its shape. The other lenses say whether one at a near depth drew it
as several bodies. And while teaching, the annotated nuclei it holds mean at least as many cells. Readings of one
light are not independent: to take each as evidence would count the same information twice (§1.6). So the readings
count by family, and the families are the units treated as independent. A word needs the families' concurrence, as a
take needs its readings' concurrence at the commit (§5.5), and a reading that cannot read abstains and never counts
against. The words need:

1. One cell: at least two families for it, and none against;
2. Several, N: at least two families agreeing on N;
3. Noise, on a whole candidate: a structural reading (no bright center standing above its valley, narrower than a
   cell, or bright but tiny) together with resemblance to confirmed noise, never resemblance alone.

Where the families agree, the word is plain. Where they disagree, the candidate is hard, and what closer reading does
not settle goes to the expert.

The expert sees the candidates on a **teaching sheet**, one for each proposed word and one for the hard ones, and
answers in three words: one cell; several, N, which gives the Scissors its contract; or noise. An abstention is kept,
and teaches nothing. Every other call becomes a case, kept whole in its context: the candidate's bundle; the call;
the word proposed and, where the call corrected it, how it was off; and the source. The cases of one answer form that
answer's K-line (§8.1).

Figure 31 shows two teaching sheets of a sparse plate. In panel A the readings word each candidate one cell, and
the picture shows why: a closed outline of a sane shape around one bright center, and in the side view a single hump
of light down the column. In panel B they word each candidate noise: a small, ragged outline with no bright center of
its own, and no hump. Some sit alone on a dark ground, and others lie in the gaps between taken cells. The expert
confirmed both sheets.

![Teaching Sheets of a Sparse Plate](figures/F11.png)

*Figure 31.* Teaching sheets of a sparse plate. (A) Candidates the structure's readings word one
cell. (B) Candidates they word noise. Each candidate is drawn at the slice of its brightest place
(left) beside the side view through that place, depth running down (right). Magenta: the candidate,
through its band in the side view; orange: every other taken cell crossing the view; green cross:
its brightest place; white cross edged in black: an annotated nucleus. Each tile is labeled with the
slice it is drawn at, and each side view with the slices it spans.

### 9.2 Cosine Takes the Easy Half

We choose the first cases for certainty because resemblance will carry their answers forward. Once each
bucket holds clean cases, we can use Winston's precondition, that similar situations generally lead to
similar results (§8.4), to reserve the expert's time for the hardest candidates. The system compares each
uncalled candidate to every case, one by one, by cosine over the banks its question reads. The nearest case
gives it a teaching sheet, where the closest matches come first.

The same teaching fills the clean-up's buckets. There is a sheet for the clearest of each answer, and one for the
messiest, where resemblance to confirmed noise and to confirmed cases against noise nearly ties. On the sheets of the
clearest noise and the clearest cells (Figure 29), the expert confirmed nearly all that resemblance proposed and
left the rest unconfirmed. So resemblance takes the easy half, and the expert checks it at a glance.

The expert's hours go to the hard half because the hardest calls carry the most information (§1.7). Easy cases are
typical of their answer, and the memory already reaches them. A messy case lies where two answers meet, and it fixes
where the line between them runs: a very weak cell, for instance, or blur where the light of two cells adds up. A
call that corrects a proposal is a confirmed failure of the memory. It becomes a case of the right answer and, where
its one difference from the K-line it recalled can be named, a near miss that sharpens the memory (§8.6).

A few dozen cases suffice because the space is constrained (§1.7). The cells of one kind of image resemble each
other, most of all on a crowded plate, where they are pressed into similar shapes with a tail of odd ones on either
side. A case is also a whole profile, whose places carry every scale they belong to (§7.1), so the cell's
surroundings come with it. And one call writes a digit on every question it bears on.

Every value a reading is tested against is written down before the run it judges. Nothing is tuned to agree with the
expert, so agreement between a proposal and a call is a consistency check, never a score to raise.

### 9.3 A Call Follows Its Object by Place

The expert called what was at a place on the plate. That can stay the same while the outline around it
changes. When the clean-up redraws a candidate on the residual, the call follows its object into the cell
assignment by place.

A cleaned candidate is a candidate's kept shape, what the clean-up keeps of it. For each called candidate, the
cleaned candidate that holds most of its voxels is the call's **successor**: the candidate itself, or another that
took its material. The call goes to its successor, whose bundle is written again over what it now keeps, since the
old bundle describes a candidate that no longer exists. A region's call follows its place the same way. The
clean-up's cases are written in the residual, since that is where it reads the candidates. Three kinds of call carry
by rules of their own:

1. A call of several carries its N only where those cells still are;
2. A call with no clear successor goes back to the expert, who rules on it from pictures and may leave the number of
   cells open;
3. A call that confirms only part of an outline, such as half of a dumbbell, waits until that part is drawn.

Every call is accounted for, and the old shapes, bundles and calls are kept. Calls made before the clean-up also
bring cases a cleaned set alone would never raise, and so make a corpus more robust to variation.

### 9.4 Provenance, and a Memory That Routes Itself

The memory never confirms itself. A case joins it only when a signal independent of the memory confirms it, and in
teaching that signal is the expert's call. A case the memory settled itself would add nothing it does not already
hold, by the guard of §1.14. For the same reason a candidate is never compared with a case made from itself: a case's
cosine with itself is one, and the match would say only that the candidate resembles itself. What the memory routes,
or the clean-up draws by itself, is kept under a source of its own. It confirms neither itself nor the cases that
routed or drew it.

Every case keeps its source. The source records where the case was taken (the movie, the time point, the run, its
footprint and band), who called it and on what evidence, the expert's words verbatim, and the teaching step that
wrote it. Calls are never overwritten. Where two differ, the later stands beside the earlier.

Once the expert, looking at what the buckets propose, judges them discriminative, the memory routes candidates by
itself, by recall at the cell assignment. The baseline, the cases confirmed on the sparse and the crowded time point,
is used at scale only when the expert says it stands. It then sorts the candidates of the other movies it is taught
on, the teaching movies. What it cannot settle is proposed and called the same way, and each cycle enlarges the set
of cases the next proposes from.

Once the memory is mature, it can keep a new presentation of a kind without an expert calling every
instance. Recall must assign the candidate by concurrence, the laws of its picture must support the
assignment, and nothing known may contradict it. Recall by itself leaves a proposal. When the candidate
joins its bucket, it keeps its source, the recognition and the lineage of cases that recalled it. It can
speak in later recall. It takes no part in the round that admitted it, supplies no confirmation of its
ancestors, and contributes no peak to the clean-up, where only a confirmed cell can do so (§11.3).

What grows is the variety of presentations the memory can recall, at a scale beyond what an expert can call
by hand. The new bundle adds a presentation the memory had not held. The memory's own answer adds no
confirmation (§1.14). This variety is what keeps recall steady across the images of a domain.

Both sets share the cell bucket. A cell the expert confirms therefore enters the memory that redraws borders
(§10.6). The same rules about what counts as teaching apply to every agency (§11.3).

## 10. Seeing Better With Memory: The Clean-Up on the Residual

Teaching supplies the cases. We can now see what the cases change in a picture. The structure draws most
\<objects> correctly from the laws alone. A candidate can still carry light from another cell inside its
footprint, where the other cell's take never enters (§6.5). It may hold a fragment from an earlier take,
light from a cell above or below, or noise along its edge. The structure leaves these questions open place
by place, though an expert can often see the answer at a glance.

**The clean-up** gives the expert's confirmed cases a place to act. It compares each candidate with them to
draw the line between cell and noise. The expert's calls establish whether that line is right. As the memory
gains confirmed cells, it changes what the structure keeps. That is what **H3** means by "fed back into
seeing".

### 10.1 Where the Clean-Up Sits

The clean-up is the cell-and-noise part of the one-real-cell agency's work (§11): a candidate that holds a cell and
some noise leaves it as the cell alone. The cell assignment that follows asks the rest of that agency's question,
whether what remains is one cell; several, N, sent to the Scissors; or noise. Noise therefore has two senses here. In
the clean-up it is material taken off a candidate. At the cell assignment it is a whole candidate, taken out of focus
(§8.2).

The clean-up runs once the rounds and the last look have emptied the box of a time point resolved in full, and it
receives every candidate there. Each comes with its footprint, its band, its own light and how it came out, and with
its **drawing slice**, the slice at which its outline was drawn. The clean-up also receives the memory and, on a time
point being taught, the expert's calls on the candidates' regions, among them who owns a region two candidates share.
For each candidate it returns its **kept shape**, the places it keeps, and beside it what came off as noise, what
another candidate owns, what no candidate owns, and the cases that decided each part. The kept shapes go on to the
cell assignment.

The halo removal and the last look's clearing clear the volume. The clean-up is neither of them: it redraws each
candidate.

### 10.2 On the Residual

A candidate's raw picture shows its neighbors' light. To see what remains to explain, the clean-up takes
each other cell already found through its band with its halo, fills the hole with the drawing slice's haze
and preserves the candidate's own light. The resulting picture is the residual for this candidate. The
lawful removal changes the meaning of what is left (§1.5), so this is the Wayfinder thesis (§1.9) at the
scale of one candidate.

Figure 32 shows two hard candidates, each called one cell, raw and in the residual. On the left, at slice 61, a
green region, drawn to a neighboring candidate and called noise by the expert, is erased by the pull-out. The cell
there is the whole magenta outline, its kept fill and its hatched part together. On the right, at slice 47, with its
neighbors' light removed, the cell stands out against a flat ground. With less light overall the view is cleaner, as
the faint star of §1.9 stands clear once the bright star's image is subtracted. Figure 22 (§6.5) shows three more
nuclei in the residual, drawn in the same layers.

![Two Candidates, Raw and in the Residual](figures/F14.png)

*Figure 32.* Two candidates the expert called one cell, on a crowded plate, each raw and in the
residual. Each column: (A) its slice untouched, (B) the same slice with every other taken cell
pulled out through its band, with its drop-off in the plane, its places given the haze. Magenta
outline: the candidate; magenta laid over the light: what its clean-up keeps; green, then teal: the
cleaned candidates holding most of it; a gray hatch: its material left to no one; olive: its
material taken off as noise; orange: every other taken cell. Each column names the candidate's
slice, each row the view.

### 10.3 Three Buckets, Read as Two Sides

The clean-up reads memory at two scales, one for each step of its drawing (§10.4). When it compares a single place,
its cases are whole candidates the expert called, and they are of three kinds. Any call that is not noise makes a
case of a cell. A call of noise makes a case of noise, or a case of another cell's light where the candidate was
called noise because its light was another cell's. When it compares a region, its cases are regions of earlier
drawings the expert called, each bundled over its places in the residual. These are the clean-up's own buckets.

Each region call is a ternary call (§8.3), one digit on noise and one on cell. Because the clean-up draws the line
that encloses noise, the **noise line**, each case acts on it by its digit on noise:

| Call | Digits (noise, cell) | In the noise line | Beyond the clean-up |
|---|---|---|---|
| Noise | (+1, −1) | Attractor: draws the line in | Repels cell at the cell assignment |
| A cell | (−1, +1) | Repulsor: pushes the line back | Shared with the identity buckets |
| Not-cell-not-noise | (−1, 0) | Repulsor: pushes the line back | 0 on cell: no part in the cell assignment |
| An abstention | (0, 0) | Silent: never a case | Kept with the calls |

Read off the table, the three buckets meet the clean-up as two sides: noise, and **non-noise**, every bucket whose
digit on noise is −1. When single places are compared, a whole candidate called several, N, which writes no digit on
these two questions, stands on the cells' side. The clean-up records its cell material and its not-cell-not-noise
material apart, and both stay in the kept shape.

### 10.4 The Drawing: Each Place Against Memory

In the first reading, each place goes with the remembered case it most resembles. In the second, the regions
this drawing proposed are judged against confirmed regions. Both are fuzzy identification, under Winston's
precondition (§8.4).

Each place has its vector on the drawing slice, in the residual. It is compared with every case by the cosine over
the banks the question reads, never with a case made from the candidate itself. Every bundle is first squinted to 8
bits (§13.4), so that its counts are kept no finer than the readings behind them support.

A case of another cell's light works by exclusion (§1.11, §4.6). It was called noise only because its light belonged
to a cell other than its candidate's. It is still a cell's light, so on another candidate it is poor at finding noise
and good at finding that candidate's cell. Cases of a cell stand on one side, and cases of noise and of another
cell's light on the other. The nearer case decides by its kind:

1. Nearer a case of noise, a place is drawn as noise;
2. Nearer a case of another cell's light, it is drawn as cell light, and such places form this candidate's cell, the
   cell the drawing found;
3. Nearer a case of a cell, it is the candidate's own.

A tie leaves the place unresolved. So does a side where no case speaks: the side holds no case, or none of its cases
is written in a bank the place is written in, so that every comparison is silent (§7.3, §13.2). The drawing needs no
level, such as the trust radius recall needs before a case may assign an answer (§8.4), because the drawing assigns
none. It only proposes, on a candidate the structure has already taken, so a place goes to its nearer case as a
proposal, never as an answer.

The cell the drawing finds is kept unless the regions say otherwise, and it settles which of two candidates keeps a
region both claim. Then each connected piece of the noise drawn and of the cell found is bundled and compared once
with the expert's confirmed regions of other candidates, its nearest case of noise against its nearest of non-noise.
Nearer noise, the piece comes off. Otherwise it is kept: as cell where a cell is nearer, recorded apart where
not-cell-not-noise is nearer, and shown where the comparison leaves it unresolved. The expert's calls on the
candidate's own regions stand over the comparison. This nearer-region rule settles only the clean-up's own question,
noise or not, on one candidate. What the candidate is, one cell, several or noise, is assigned at the cell
assignment, by concurrence (§11.2). Each call that goes against the drawing is a confirmed failure of what the
drawing expected, and it teaches.

The two steps raise a second relief over the candidate's places, beside the relief of light that drew its border. A
place that resembles remembered cells more than remembered noise is a peak the noise line avoids, and one that
resembles remembered noise more is a valley the line takes in. Figure 33 draws the line along one row of the
picture's grid. A remembered cell thus weighs against the noise reading of each place and vetoes nothing, as a
remembered censor in a drawing does (§8.5).

```
 THE LINE, along one row of places across a candidate, as the clean-up draws it

   Like remembered    |                      *********                         *****
   cells: A peak      |                   ***         ***                    **     **
                      |                ***               ***               **         **
   The even point    -+-----------*****---------------------**-----------**-------------**-------
                      |         **                            **       **                 **
   Like remembered    |**     **                                **   **                     *   *
   noise: A valley    |  *****                                    ***                        ***

   Each place:         .............#########################.............###############........
                                    ^                        ^            ^              ^
                       The line: Where the nearer remembered case changes side

   #  Kept: Its nearest remembered case is a cell (or not-cell-not-noise), so it stands on a
      peak the noise line avoids; a remembered cell here is a censor of "noise"
   .  Noise: Its nearest remembered case is noise, so it lies in a valley the line takes in
   The even point is where the nearest of each is equally near. The rules stay fixed; each
   confirmed case adds a peak or a valley, and the line moves with the memory.
```

*Figure 33.* The noise line along one row of places across a candidate, drawn schematically: each place goes to
the side of its nearer remembered case, so the set of places kept is the line.

### 10.5 Shared Places: The Ownership Map and the Kept Shape

If two candidates share a region and each is drawn on its own, each could discard the region as the other's
light. The law gives one space to one \<object> (§6.3), so we use one **ownership map** for both candidates.
Another taken candidate has a **claim** on the places its footprint covers where its band includes the
drawing slice. The map gives the shared region, in order, to:

1. The owner the expert's call names, where there is one;
2. Else noise, where both sides that hold the region find it nearer noise;
3. Else no one, where the sides disagree, one finding it noise and the other not: a disagreement leaves the region
   **unassigned** unless the expert calls it;
4. Else the larger claim of a cell: the side whose drawing found a cell that meets the region and is larger than it;
5. Else no one: the region is unassigned.

The owner keeps the region, and it comes off the other candidate as another cell's material: a cell's, not noise. A
region given to noise, by both sides' finding, comes off both. Unassigned material is kept apart and shown, never
made noise. The law forbids two owners without naming one, and what it leaves open is information about an unsettled
boundary.

The kept shape is the candidate's places less the noise, what another owns and what is unassigned. It is tidied as
any body is. Its specks are cut and recorded apart, and never taught as noise, since a speck is too small to argue
over. Its outline is pulled taut (§6.1). Both steps stay inside the footprint, and neither takes a region another
candidate holds. The set of places kept is the line: a set bounded in space is enclosed by a line and described as
well by it. Bundled, the kept shape is a case the expert can confirm or reject.

Figure 34 shows the drawing at work on a crowded plate, on the untouched light of each candidate's drawing slice.
Take the second candidate in the top row of panel A, 240 places as taken. A neighbor the structure also took,
outlined in orange, crosses its lower right. Cases of another cell's light, called noise on other candidates, find
this candidate's cell: a round region covering most of it, laid over the light in magenta. Where the neighbor's
footprint crosses it, the cell found is the larger claim, so the candidate keeps that part, which is hatched. Three
places come off as noise, in olive, and the kept shape in the third tile is nearly the whole candidate. Most of the
clean single cells of panel B lose little or nothing.

![The Clean-Up's Line](figures/F13.png)

*Figure 34.* The clean-up's line on a crowded plate, drawn on each candidate's drawing slice;
each tile shows the slice's untouched light. (A) Hard candidates, whose calls say they hold another
cell's light or share a part with another. (B) Clean single cells. Each candidate in three tiles: as
taken (its magenta outline); the drawing; and what is kept (magenta laid over the light). In the drawing, orange laid over the light is another cell's material, which
another candidate owns; magenta laid over the light, the cell found, kept, hatched where it is its
own material held against a neighbor; olive, noise taken off; a gray hatch, material left to no one.
Orange outlines: the other taken cells at that slice. Each candidate's labels give its places as
taken and the places kept, then the places its drawing takes off as noise and as another cell's.

### 10.6 A Loop That Cleans Itself

Once the expert judges the rules of a drawing sound, they are fixed. After that, it is the memory that moves
the line. The clean-up proposes regions, the expert calls them, and each call writes its digits and source
into a bucket. The next drawing reads the enlarged memory. A law check can support the drawing by showing
that no place has two owners. The calls establish it.

While its noise bucket is built, the clean-up runs in rounds of its own, the kept shapes of one round the candidates
of the next. When the ownership map gives a shared region to another candidate, what remains may be ragged, and the
next round cleans it. Each round reads one fixed snapshot of the memory, so no round's proposal teaches that round.
The rounds end when the places stop changing or start to repeat, and a cap on their number reports unfinished work,
never a success.

The memory needs plain cells before it can protect them. With a cell bucket made mostly of pieces of messy
candidates, it raises no peaks where plain cells are. The line then cuts into a dull single cell and breaks an
obvious one into fragments. So the teaching begins with plain cells the expert validates.

A confirmed cell is a remembered censor of noise. The cell bucket is shared with the identity buckets, so every cell
the expert confirms, hard ones among them (Figure 36), becomes one more peak the noise line avoids
(Figure 35). The denser the library of cells, the more censors against noise the clean-up holds, and the cleaner
its line.

```
 The residual ─► Candidates ─► The clean-up ─► Kept shapes ─► The cell assignment
                                    ▲                          │ One cell: Admitted
                                    │                          │ Several, N: The Scissors
                                    │  A peak the noise line   │ Noise: Out of focus
                                    │  avoids                  │
                                    └───── The cell bucket ◄───┘ Every confirmed cell
```

*Figure 35.* The clean-up's loop: each confirmed cell returns to it as a peak.

![A Teaching Sheet of a Crowded Plate](figures/F11c.png)

*Figure 36.* A teaching sheet of a crowded plate: candidates the expert called one cell, hard
ones among them, each at the slice of its brightest place beside the side view through that place,
depth running down. Colors and labels as in Figure 31.

## 11. The Society of Agencies

At each anchor, the structure has already drawn borders around most of the cells. Four questions can remain.
Did it miss a cell? Does one of its objects hold one cell, several, or none? Where did a particular cell go
between anchors? Did it divide? Each is a residue of a different operation, and what would settle one would
scarcely help with the others. An expert can say that an object holds two cells without saying where either
one goes next.

We already have a learner for the second question. The memory of §8 to §10 belongs to the one-real-cell
agency, and the clean-up it guides is that agency's work. Three other agencies take up the remaining
questions. This is **H4**: the structure leaves questions of known kinds, and each kind has a learner judged
by an answer proper to it. A single sense of good or bad would tell us little about the work of such a
society (Minsky, 1986).

### 11.1 Four Agencies

An **agency** has a question, an oracle, cases and a measure. We use the word in Minsky's sense of a group
of parts considered for what they accomplish together (Minsky, 1986). An **oracle** supplies an answer
independently of the agency's memory, so a mistake by the learner cannot pass for a teaching signal (§1.14).
We can count the cells without extracting them. The expert can call an object without consulting the memory.
A full resolution is independent of following, and the annotation records divisions independently of the
division reader. One check against one clean signal bounds each agency. The structure supplies the skills.
The agency learns when to use them.

| Agency, and its question | Its oracle | Its stores | Where it acts | Its measure |
|---|---|---|---|---|
| Every cell: could a cell be here? | The count, in teaching only, with calls of noise for its censors | Combinations accepted as cells; censors from those calls | After the rounds at each anchor; where a cell goes missing or appears between anchors (§12.5) | The number of cells found against the count; every annotated cell inside a taken cell |
| One real cell each: one cell; several, N; or noise? | The expert's calls | Its identity buckets and the clean-up's | At taking; in the clean-up; at the cell assignment and the Scissors' parting | Identified, abstained and wrong, per kind of object |
| Position: where did this cell go, and how will such a cell err here? | Full resolutions of the teaching movies' time points, for the cells they resolve cleanly; in a run, the three anchors | Records of the jiggle and of carried places' errors; the guarantee's table; for identity across steps (which cell is which), K-lines and censors | At every step of the movie | Within 7 µm or not, as the hosts' check (§3.4) asks, per context and span; the compute spent |
| Division: did it divide? | The divisions the annotation marks, with the expert's calls on what only looks like one | Chapter evidence and its arbiters (§12.6); division cases; censors from those calls | Along every cell's track | The trace from mother to daughters |

The every-cell agency starts from what the structure's own tools half-saw. Those tools already see most cells, and
what they half-see is where the rest are. So the agency's candidate places are those the analyses half-saw and none
ruled out, such as a faint body or a hump nothing took. Each is written as its **combination**, one digit per
analysis: +1 where the analysis saw a cell, −1 where it saw nothing, and 0 where it half-saw one. That 0 is a reading
at its middle, not silence (§7.3). Figure 14 shows such evidence, how many lenses hold each place.

Beside the combinations runs the search for missed cells. It matches each taken cell's cheap profile against the
cheap vector, written wherever the search looks, and proposes the places that resemble one. Exclusion strikes first,
at a place a taken cell holds, at light its optics explains and at a place a censor vetoes. What survives is taken
and checked as any take is, then passed to the one-real-cell agency. Resemblance to taken cells chooses where to try,
and the one-real-cell agency settles what a cell is.

The count is the every-cell agency's oracle for how many cells remain to find, and it is used only in teaching. Among
the candidate places that pass, the best, ordered by recall against confirmed combinations, are accepted while the
count asks for more, and each keeps "accepted by the count" as its kind. This is the one order by resemblance that
decides what is taken, and like the count it acts only in teaching. The count establishes how many, never which, so
it supports a judgment about any one object and never establishes one. It adds and never trims: nothing taken is
removed to meet it. Nor does it confirm a failure, so a candidate place it leaves untaken is unconfirmed, not noise.
In a run, remembered combinations, their censors and the search for missed cells choose what to try.

Figure 37 shows the one-real-cell agency, the memory the buckets teach, at work. This candidate was taken whole,
as every take is, and its readings proposed several, N. The expert called it two cells, so the expectation held, and
it is kept as a case of several, N, the interpretation recall routes to the Scissors. The call answers this agency's
question and no other: whether the two are sisters, newly divided, is the division agency's question, read along
their tracks.

![A Candidate in the Bucket for Several](figures/F17.png)

*Figure 37.* A candidate in the bucket for several, N, on a sparse plate: at the slice of its
brightest place (left), beside the side view through that place, depth running down (right).
Magenta: the candidate; orange: other taken cells; green cross: its brightest place. The tile is
labeled with its slice, and the side view with the slices it spans.

The position agency learns where the drift and the jiggle break. It keeps mostly **records**, measurements kept under
a profile or a context, such as how a context's cells jiggle and how their carried places err. For identity across
steps, which cell is which, it holds K-lines and censors (§12.2).

The division agency's oracle is an expert's too, since the annotation's divisions are the hosts' record of their
nuclei's lineages. So here, as for any machine intelligence, the oracle behind every teaching signal is in the end a
human expert: the expert's calls, the hosts' annotation and their estimate of the count. Even a full resolution
answers to them. Agencies they taught make it, and the annotation measures it.

### 11.2 One Language, and Recall by Concurrence

Four agencies can read a single cell's profile because every case, censor and finding is keyed in the same
vectors. Each reads only the banks for its question. Whether an object is a cell, whether it is one cell and
whether it divides require distinct judgments. The agencies meet in the common language and the kept record
of findings, where concurrence has the same role it has among the lenses (§5.4, §1.11).

In recall the voices are the cases within their trust radii, and the censors from near misses, each of which vetoes
its one answer within its radius. Recall then ends in one of three ways:

1. One answer standing is recalled;
2. Two or more are a disagreement, kept, and never broken by order, averaging or the strongest voice;
3. None is an abstention.

Either of the last two returns the question to the structure's own path, the word its families of readings give
(§9.1). That path is the less ambiguous viewpoint that the principle of noncompromise, first formulated by Papert,
seeks in place of a compromise (Minsky, 1979; Minsky, 1986). Where the families do not concur either, the candidate
stays unresolved, kept whole with its readings. Each agency decides or abstains, answering only under warrant
(§1.14). No agency is the pipeline, and no one score grades the society. Figure 38 draws it.

```
 The structure (§4 to §6) leaves a typed residue
                                  │
  ┌────────────────────┬──────────┴─────────┬───────────────────┐
  ▼                    ▼                    ▼                   ▼
  One real cell each ► Every cell ────────► Position ─────────► Division
  One cell; several,   Could a cell         Where did it go,    Did it divide?
  N; or noise?         be here?             how will it err?
  ▲ The expert's       ▲ The count, in      ▲ Full resolutions  ▲ The divisions the
    calls                teaching; calls      (anchors, in a run) annotation marks;
                         of noise                                 calls
  │                    │                    │                   │
  └────────────────────┴──────────┬─────────┴───────────────────┘
                                  ▼
 They meet in the one language (§7), where every store is keyed, and the kept record of findings
                                  │
 Truth by concurrence: One answer, recalled; two or more, a disagreement kept; none, an abstention

 ▲ The oracle each agency is taught against; behind every one, in the end, a human expert
 ► The order of teaching
```

*Figure 38.* The society of agencies, in the order they are taught.

Knowing when to use which skill is itself kept in the one language. An open question may have several looks that
could settle it, and which is tried first is read from what teaching recorded: for each kind of question, in each
context, which look settled it and which did not. That record gives the society a baseline, how far each voice has
earned trust on each question. The baseline orders the looks an open question takes, and it sets how far an open
question leans (§1.14). It never adds a look the structure lacks, never drops one a question requires, and never
overrules a warranted answer. A baseline is set once from what was seen, as a static middle is read (§7.2) and as the
chapter reader's weights are counted (§12.6). That is not fitting. A fitted model is trained widely, its values
revised again and again until its outputs match examples, and nothing in the society is made that way (§2.3).

### 11.3 The Rules of Teaching

An agency learns only from what its own oracle confirms. What it learns is a departure from the expected, in the
classical sense of §1.7, and only a signal independent of the memory can say that an expectation was off (§1.14).
Four rules follow:

- *Each agency is taught from its own oracle,* in a **curriculum** of its own: only the cases its own check judges.
  A pooled set would blend contexts that answer differently, and every failure in it would differ in many
  respects, so no censor would form.
- *A confirmed failure teaches.* When a store answers wrongly and its agency's oracle confirms the error, as a call
  of noise does for the every-cell agency, the right answer becomes a case. The failure is read as a near miss
  (§8.6) and writes a censor, a split K-line, or nothing.
- *A refusal teaches nothing.* A refused take, an unresolved object or an unsettled step says that the question was
  not resolved there, not that nothing is there. To read it as saying nothing is there would be the closed-world
  assumption (§1.12). So a refusal is kept as an unconfirmed finding and writes no censor, since a censor would stop the
  memory looking where the every-cell agency must.
- *No agency is taught by the cases it settled itself.* What a memory routes keeps a source of its own and
  confirms nothing. So every confirmed cell is a peak in the clean-up, and no routed one is.

The order of teaching follows what each agency consumes. The one-real-cell agency comes first, so that objects are
settled before the count asks for more. Until the candidate of Figure 37 is known to hold two cells, the count
asks for a cell that is already there. The every-cell agency follows. Position comes next, taught on the teaching
movies' time points resolved in full with those two agencies acting, and division comes last, on the tracks position
makes.

### 11.4 Judged by the Course of Its Learning

We judge an agency by its **trajectory**, the course of its learning. After each teaching step, we take
movies it has never seen in teaching, some dense and some sparse, and count separately, for each kind of
answer, what it identified, what it left open and what it got wrong. An agency that withdraws a wrong answer
has learned something about where its reasoning stops (§1.14). Whether it can go on to answer correctly is
visible in the next steps. We also read the change in its memory bank by bank, as we read a cell's profile.
If the change never settles, the agency is collecting instances. It needs a distinction the structure can
make.

A plateau calls for a decision with the expert: to accept it, to teach further, or to resolve the missing structure
and define it for the system. The last is the move of the Wayfinder thesis made again on what stays hard (§1.9). A
moving number never chooses the next change by itself. Nor is an agency admitted by beating the run without it, for
that run is kept to show what the structure does alone.

### 11.5 What Supports, and What Establishes

A law check can discover that two objects occupy one place. A clean pass could still leave a cell assigned
to the wrong neighbor. That is H4's bridge: checks of the output support a judgment and an independent
signal establishes it, each within the question it can answer (§1.14). We run the checks of §3.6 on each
agency's output. The count establishes how many cells remain, an expert's call what an object is, a full
resolution where a cleanly resolved cell is, and an annotated division that a cell divided.

We can measure what the society gains in the work it saves. A remembered combination saves a round. The
position agency can save a full resolution, which is the Ephemeris move (§12.4). To see when it earns that
saving, we now follow a cell from one anchor to the next.

## 12. Following: Identity First, Then Position

A movie has about 100 time points. The structure resolves identity in full at three. Once it has a
particular cell, it can carry that cell through the movie because the cell persists and barely moves
(memento mori, §3.2). We pay to establish its position at the anchors and spend the intervening steps
measuring change (§1.4).

Two questions remain for each cell: where it is at the time points between and beyond the anchors, and whether it
divides. Both are residue, and in time two agencies of the society of **H4** take them up, position and division.
Laws carry each cell, the anchors on both sides check it, a cheap look at every step corrects it, and a bound says
when to measure again.

### 12.1 Three Anchors, and the Laws Between Them

A cell drifts steadily with its surroundings or under their push, and wanders a little by chance (§3.2). We
use the steady part to carry it and the random part to bound the search around that prediction. The three
anchors sit inside the movie. Because their pairings span two lengths, they can tell steady drift from
random wander (§4.4).

Each cell taken at an anchor hands on its outline, its full and cheap profiles, and its context (§7). It is first
matched across the anchors. Carried from one anchor by the plate's drift and looked at every step, it lands in an
outline at the next, and that outline names it there (§12.5). Its two full positions then give the line between
them.

The steady part is **the static model**. It carries each cell forward from an anchor, and backward with its
shifts reversed. Between two anchors, a cell's predicted place lies on the line through its two full positions,
corrected by the shared motion. Outside them, the cell moves by the plate's drift from the nearer anchor alone, so
the tails are fuzzier, never gaps. What counts as shared motion is read from the plate: a still plate reads no
motion, a moving plate reads its drift, and a region moving apart reads its own.

Figure 39 shows why the line is needed. On a still plate the annotated nuclei move a little at every time
point, but steadily, so each nucleus's path between the anchors is long, while the whole field's measured shift
between them is short. The plate is still, and its drift alone would leave the nuclei behind.

![The Three Anchors on a Still Plate, and the Annotated Nuclei's Paths](figures/F16.png)

*Figure 39.* The three anchors on a still plate, drawn for the reader from the annotation, in
teaching: the annotation's paths, never the system's tracks. Over the plate at t/2, seen from above,
each annotated nucleus is followed time point by time point from t/3 (lightest green dot) through
t/2 (middle green) to 2t/3 (darkest green); the thin line is its path, its color only telling the
nuclei apart. The arrows from the picture's middle are the whole field's measured shift between the
anchors: from t/2 to 2t/3 in the darkest green, and from t/3 to t/2, shorter, in the middle green,
beneath it.

The random part is the jiggle. It is kept per context as a record of the moves cells made between consecutive
time points resolved in full in teaching. Moves drawn from it by Monte Carlo, compounded since the anchor, give the
cell's **envelope**, the region where it can be. The envelope decides nothing. It sizes the look. A carry from one
side also adds the line's own error, which grows with the span, while the jiggle grows only with the span's square
root (§1.4).

### 12.2 The Look, at Every Step

**The look** follows the light of one known cell. At each step in either direction it asks which of a few
permitted places the light went to. The prediction has already accounted for the motion the system knows
(§1.5), leaving a question a cheap reading can answer.

The look reads the next time point's cheap vector at the carried cells' bands, since a cell keeps its depth. How
far it looks depends on the plate. On a sparse plate it looks far. On a crowded one it looks near, because looking
far there would find another cell. It never searches a place another cell holds, since two cells cannot occupy one
space. Within those limits, the cell's cheap profile is compared with each **window**, by the one cosine over every
scale it carries. A window is the cell's own footprint, through its band, moved to one candidate place inside its
envelope. Running sums give each window's counts cheaply (§13.3). The shift is the offset where the profile
matches best, and the look answers in one of three ways: the cell is still there, it has moved a little aside, or
it is not there.

Figure 40 shows one look's geometry on a sparse plate, a step after the anchor at t/3. The prediction falls on
the cell's light, a little off its center, and the light is found a short step aside, where the annotated nucleus
lies.

![One Look](figures/F15.png)

*Figure 40.* One look, on a sparse plate, one time point after the anchor at t/3, at slice 61. A
cell resolved at the anchor is carried one time point forward by its region's drift (§12.1). (A) The slice
around its predicted place (ring), and the square the look searches, 16 places (6.5 µm) to each side
(dashed). The look finds the cell's light 4.4 µm from the prediction (small circle); the annotated
nucleus there (cross), drawn for the reader, lies 1.1 µm from where the light is found and 5.3 µm
from the prediction. (B) The cell as resolved at the anchor, slice 61, outlined in magenta: the
light the look searches for. The picture shows the look's geometry (prediction, search and the place
found), not the comparison of windows.

Two cells that look alike are told apart by the structure around them. For identity across steps, which cell is
which, the position agency learns, context by context, which cheap readings tell such cells apart. It holds them as
remembered, named differences, never as weights. Its K-lines are matches that held, and its censors come from near
misses, each naming the readings in which a failed match differed from a right one (§8.6). What it learns of
identity changes what a match may claim, never which banks the look reads (§7.6).

The place found is corrected at once by the position agency's error record, which keeps how such places erred in
teaching, in the cell's context. Four checks then read the corrected place:
1. Its shift stays within the jiggle of its neighbors' shared motion;
2. Its light, moved by the shift, nearly coincides with the light at t + 1;
3. A place two cells contest is narrowed by exclusion, then by each look's own evidence, then by recall of the
   position agency's confirmed cases, never by which cell it resembles more; a contest these leave open settles
   neither;
4. Its cheap readings are not very far off those at its anchor, on the scale the calibration gives (§12.3).

A step that passes settles the cell's place: the prediction plus the corrected shift, a modeled position and never
a measurement. A step that does not pass leaves the place unsettled. It keeps the cell's identity at its
prediction, since a cell does not vanish, and hands that place to the every-cell and one-real-cell agencies. The
rule holds at every step, so an object an anchor resolved goes the same way if the steps around it never bear it
out. Whether it is one real cell at all is then the one-real-cell agency's question (§4.4). An unsettled step is a
refusal, and it teaches nothing. In teaching, a settled step whose answer a full resolution shows wrong does teach:
it is a confirmed failure, read as a near miss (§11.3).

### 12.3 The Squint Over Time

Between anchors we ask whether this is still the same cell a little aside. A reduced signal can answer that
categorical question more cleanly and cheaply, which gives the squint (§1.3) its use in time. Each step
compares the same cheap, sparse dimensions on both sides. The full profile supplies the cell's context and
informs the calibration (§7.4).

Three quantities are kept apart, each with its own consumer:
- The physical shift, the best-matching offset. A cosine says how alike two profiles are, and the best-matching
  offset says how far the cell moved, so the place kept is built from the offset;
- The change in the cell's readings against those at its anchor. The look's fourth check reads it, and so does the
  division agency, along the cell's **track**, its profiles in order;
- The calibration: at each anchor, per context, the relation between cells' full and cheap profiles, which Figure
  27 draws for one cell. It is the scale on which the looks judge "the same", and on which the fourth check
  reads the change in a cell's readings as very far off or not.

So the full vector, which holds every scale, is the deep oracle. Its heavy analysis, made three times, is grounded
at every step in what is cheaply seen. Figure 41 draws this on a short track between anchors.

```
Time ->   t/3                           t/2                           2t/3
          |                             |                             |
Vector:   Full + cheap  c   c   c   c   Full + cheap  c   c   c   c   Full + cheap
Carry:    |-- Forward: Predict, look -->|-- Forward: Predict, look -->|
          |<-- Backward: Predict, look -|<-- Backward: Predict, look -|
Anchor:   The calibration, per context: Full profiles beside cheap = the scale of "the same"
Step:     Cheap profile at t  vs  cheap vector at t+1  ->  The shift (where it matches best)
                                                       ->  The change in its readings
          The full profile informs each look through context and calibration
          c = A cheap vector from the raw picture; for the look, at the carried cells' bands
```

*Figure 41.* The squint over time, on a short track between anchors: full and cheap vectors at each
anchor, cheap ones between, and each step comparing cheap with cheap.

### 12.4 The Guarantee, and the Ephemeris Move

A place carried from an anchor is a prediction. **The guarantee** adds two errors to bound the mean distance
between those predictions and the cells in a given context over a given span. A single cell can be farther
off than that mean. Where the bound fails, we measure again.

The two errors are G and T. G is the resolution's own error, measured in teaching against the annotation and kept
per context as a bound on its mean. T is the error time adds after the last anchor. It is measured on teaching
movies resolved in full at many time points, where each carried place's distance from the full resolution of its
moment is kept by context and span. Each entry is a measured mean with its empirical-Bernstein bound, a bound on a
mean computed from the observed values and their spread (Waudby-Smith and Ramdas, 2024). A carried place takes its
G from its context, and its T from its context and the span it has been carried over.

In a run, the movie's own evidence is followed by an anytime empirical-Bernstein sequence, which bounds the mean of
what it observes with a stated confidence however often it is read (§1.13). That evidence is of three kinds: where
two determinations of a place meet, the steps left unsettled, and the shifts the jiggle does not explain. A time
point is resolved in full on any of three signs: teaching has no entry for its span, the run's evidence leaves the
range the same evidence took in teaching, or G + T approaches 7 µm, the tolerance of §1.13. The 7 µm is the
distance within which the hosts' check (§3.4) matches a position to an annotated nucleus. It covers both errors,
and it is not how far a look searches.

That resolution is **the Ephemeris move**, after the astronomer's ephemeris, a table of predicted positions that
each observation re-grounds. It starts from the prediction. Each carried cell is looked for first where its
prediction puts it, with its difference kept, and the rounds resolve the rest. The time point then becomes a new
anchor, as a video coder codes a frame in full where prediction can no longer be trusted (§1.4). The design
expects the three anchors to suffice.

### 12.5 Identity Across the Anchors, and the Sandwich

Between t/3 and 2t/3 we carry each cell from both sides. Each side supplies a place and a bound. If the
places land far apart, their distance, a lower bound on the sum of their errors, can show that a bound has
failed. If they land together, they could still have found the same wrong neighbor. This is the sandwich
(§1.13). When the two carries have measured independence, persisting error becomes exponentially unlikely.
Agreement is a law check (§3.6). To establish the place, we need a full resolution.

Where the two sides disagree on a place, the sandwich, the early filter of common sense, decides nothing: either
what was measured is not the cell in question, or an analysis erred. The question goes on to the reasoning beyond
the filter, to the memory's recall and the agencies (§11, §12.2), which may still abstain.

At an anchor, a carried cell is the same nucleus when its carried place falls inside a taken cell's outline. Where
it falls inside none, or inside two, the match ends in an abstention, itself a finding.

Physics and biology act as compilers that reject inconsistent logic: nothing appears from nowhere or vanishes
without a cause (§3.3), and a cell's path in time is continuous. So a cell seen at both anchors is there at every
step between. The sandwich says only that much: it is neither a statement of identity nor a rule for admitting a
cell. A cell missing at a step, or appearing, is an inconsistency, and to stop there is a violation. The system
must find which of four answers holds (Figure 42):
- It was missed: the every-cell agency looks harder, with the cell's own cheap profile from where it was plain, and
  checks again anything cell-shaped nearby that was called noise;
- It divided: the parent is found, and the lineage traced;
- It died;
- It crossed the field's edge: a cell that reaches the edge left; it did not die.

The system states an answer only when that answer is shown. It never infers "it died" by ruling out the others,
since failing to show an answer does not show that it is false (§1.12). Where no answer is shown, it abstains, and
the inconsistency stays open and recorded. The law still says the answer is one of the four, so what stays open is
unprocessed information, never randomness (§1.2).

```
t/3, an anchor                  t/2, an anchor
    |                               |
    o---o---o---o---o---o---o---o---o   At both: At every step
    o---o---o---o   .   .   .   .   .   Missing    } An inconsistency,
    .   .   .   .   o---o---o---o---o   Appearing  } never left so
The compiler accepts only an answer that is shown:
  Missed    Look harder; check again what is cell-shaped nearby and was called noise
  Divided   Find the parent; trace the lineage: Her track ends, two daughters' begin
  Died
  Crossed   The field's edge: It entered, or it left
  None shown: Abstain; the inconsistency stays open and recorded
o Seen    . Not seen
```

*Figure 42.* The sandwich, a compiler of logic: a cell missing or appearing, its four answers, each stated
only when shown, and the abstention where none is.

### 12.6 Division Along a Track, and the No-Merge Law

A dividing nucleus condenses, pinches and becomes two daughters. The nucleus polarizes along one axis and
its halves are drawn apart along it. The daughters' mirrored paths therefore follow from the mechanics,
which give the structure a prior on where to look. One frame may show only one of the small signs. Division
is a turn in the cell's story (§1.7), so the reader follows it along every track. At an anchor the full
profile can show a second center. At each step the cheap profile shows the light, its spread and any gap at
the center.

At each read, a chapter reader weighs the evidence for four chapters. They are named for stages of division but
set by time around the split: prophase, a few time points before the mother's last; anaphase, her last two;
telophase, the daughters' first two; and interphase, a continuing cell. For each row of the cell's readings and
each chapter, the reader consults two counts kept in teaching from divisions the annotation confirms: how often the
row is lit at that chapter's time points, and how often at the same offsets in continuing cells. The logarithm of
their ratio is the weight of evidence of Turing and Good (Good, 1950): a measure of what was seen, never a setting.
Nothing in the reader is searched. No row, offset or count is chosen or changed by how well divisions are then
read, which would make the reader a fitted combiner. Read together per chapter, the counts give the story its lean.

**The dean**, the reader that decides whether a cell divides, aligns the track against two stories, division and
continuation, allowing gaps (Gotoh, 1982). It scores each alignment by the chapter reader's weights at each read,
and reads which story fits and by what margin. A moment not read is silent, and a track too sparse abstains. Signs
differ in warrant (§1.10). A strong but imprecise sign carries only a directional warrant, so it leans: however
wide its margin, it commits nothing alone. A weak but precise sign, an arbiter named with the expert, is rare and
clean, first among equals (§1.11). Where it shows, it fixes that moment's chapter, and where it does not, it weighs
nothing. Beside the story, the relation reader reads a mother and a candidate pair of daughters by their mirror
symmetry, separation and balance of mass, and keeps or strikes each pairing on its own. A division is written only
by concurrence, where the dean reads one and exactly one pairing survives.

Over all of these readers stands the no-merge law of §1.13, one consequence of memento mori and a law-given censor
(§8.5): no cell has two pasts. One object at an anchor and two at the next is read for division first. Two
becoming one never is, and goes to the one-real-cell agency. A confirmed division ends the mother's track and
begins her daughters' tracks, each from its birth and each linked to her. The division agency's memory stands
beside these readers, with its cases and its censors from calls on what only looks like a division, such as
touching nuclei that are not sisters. It never decides alone.

## 13. Methods: The Mechanics

The look makes a cheap reading at every step, sometimes on the same cell from two directions. Those readings
must compare exactly even when they are sparse, because a signed difference can change a position or the
answer of a memory. We choose where to lose detail, in a view or a digit, and preserve the record (§4.6).
After encoding, the vector arithmetic is exact. This section accounts for the representation, comparison and
storage of the readings, and for the cost of keeping them through a run. It supplies the machinery from the
language of §7 to the looks of §12, on which H2 to H4 rely.

### 13.1 The Carrier

A memory that keeps how a case was off must be able to read its codes back exactly (§1.6). The **carrier**
is the arithmetic object that makes that possible. We give its departures from textbook hyperdimensional
computing (Kanerva, 2009) in the table.

| | Textbook hyperdimensional computing | The carrier |
|---|---|---|
| Codes | Dense random ±1 vectors, orthogonal only on average | Sylvester-Hadamard rows in a seeded order, orthogonal exactly |
| A value | A scalar carried in the vector | A digit lighting one row; the value kept beside it |
| A zero | No information | A silent bank: a fact that makes no claim and costs no arithmetic |
| Reading back | An approximate similarity | An exact decode of every count |
| Precision | Floating-point cosines | Whole numbers throughout |

Each bank is 512 dimensions wide. Its rows are those of the Sylvester-Hadamard matrix
H[i, j] = (−1)^popcount(i AND j), in an order permuted by a generator seeded with the bank's number. Two
different rows agree in exactly half their dimensions, as Figure 43 shows for eight, so H Hᵀ = 512 I.
Because the rows cancel exactly, values written in one bank do not blur, and because banks occupy separate
dimensions, one bank cannot interfere with another.

```
   Row 0   ++++++++     H[i, j] = (-1)^popcount(i AND j), j from 0 to 7
   Row 1   +-+-+-+-
   Row 2   ++--++--     Any two rows agree in 4 places and differ in 4: Their product sums to 0
   Row 3   +--++--+
   Row 4   ++++----
   Row 5   +-+--+-+
   Row 6   ++----++
   Row 7   +--+-++-
```

*Figure 43.* One bank's rows, drawn 8 wide.

The carrier holds as many banks as its layout needs, so every place can carry every scale it belongs to, for the
reason DNA's repair gives (§1.8).

A bundle has two exact forms. Its **count table** holds how many times each row of each bank was written. Its
vector is the sum of those rows, in whole numbers stored in 32 bits and summed in 64. The **exact decode** turns
the vector back into the table: a bank's vector times the bank's rows is 512 times each row's count. Counts add
in any order and are undone exactly by subtraction.

Within a bank, hᵢ · hⱼ is 512 when i = j and 0 otherwise. So for v = Σ cᵢhᵢ and w = Σ dᵢhᵢ,
v · w = 512 Σ cᵢdᵢ and ‖v‖² = 512 Σ cᵢ². The cosine of two vectors is therefore the cosine of their count tables,
over one bank or many.

For one comparison the vector adds nothing a count table lacks. What it adds is one kind of object for every table
in the system, as a truth table's expansion adds access and nothing else (§1.6). Every reading, at every scale and
from every analysis, has an exact orthogonal address. Any number of writings superpose and read back exactly, and
a bundle of bundles is a bundle. So no table needs a schema of its own to meet another.

The vector's **packed signs** give every store a small fixed-width signature to hold and ship. They are kept in
two bit planes a bank and compared by exclusive-or and a count of set bits. They are the counts' squint: they may
order a scan, but they never drop a case, since agreement of signs puts no bound on the cosine of counts. Take two
rows h₁ and h₂ of a bank. The bundles u = 3h₁ + 2h₂ and v = 2h₁ + 3h₂ have a count cosine of 12/13, yet u takes
h₁'s sign in every dimension and v takes h₂'s, so their signs' cosine is 0.

The carrier's construction and comparison carry a versioned name, so a stored memory says which carrier wrote it.
The layout is versioned too, and profiles of different layouts are never compared.

### 13.2 Whole Numbers, and the One Comparison

Every comparison is a cosine of count tables. We do the arithmetic in whole numbers so the decision is the
same on every machine, in any order of summation. Sometimes we want to know whether a cosine meets a
**level**, a ratio of whole numbers set before the run it judges. Sometimes two cosines are compared
directly to see which pair is nearer.

One contract serves every comparison: one cosine over every row of every bank that the question names (§7.6) and
both sides speak in. A bank either side leaves silent is out of the dot product and out of both norms, and a bank
the question does not name is neither read nor paid for. The contract is never a cosine per bank, averaged. An
average would give each bank one vote whatever it holds, and its answers would change with how the rows are grouped
into banks.

Both tests are made in whole numbers:
1. Counts are never negative, so a cosine reaches the level a/b exactly when b² · dot² ≥ a² · ‖u‖² · ‖v‖². Every
   term is a whole number, widened wherever it could leave 64 bits.
2. Of two pairs, the first is nearer when dot₁² · ‖u₂‖² · ‖v₂‖² > dot₂² · ‖u₁‖² · ‖v₁‖², and equality is a tie.

A comparison answers in words, "reaches", "short" or "silent", so a pair with nothing to compare abstains instead
of failing. Comparing nearness this way lets each place of an object find its nearest case in a store, and each
look find its best window. A scan may drop a case only where an exact bound proves that the case cannot reach the
level.

### 13.3 Windows by Running Sums

To try a new place for a carried cell, the look moves the cell's own footprint through its band to that
place inside the envelope. That is the window. At the cell's own place the window is exactly the cheap
profile (§7.4). A square would include neighbors in its corners and compare a different object. The search
for missed cells moves the footprints of taken cells in the same way.

Running sums make a window cheap. A footprint is kept as its runs, each a maximal stretch of places along a row of
the slice, the same at every slice of its band. Each slice keeps, for each carrier row a question reads, a table Q
of running sums along the slice's rows. A run's count is then the difference of two entries of Q.

Figure 44 works one window through. Its footprint (A) is four runs, moved to each place of its envelope that
no other cell holds (B). At one slice, for one carrier row (C), Q[2, x + 1] counts the places of row 2 from 0 to x
that write the row. The run (1, 1, 4), moved by (+1, +1), covers places 2 to 5, and its count is
Q[2, 6] − Q[2, 2] = 4 − 1 = 3: two look-ups, however long the run.

```
 (A) A footprint as its runs (y, x0, x1)      (B) The footprint moved inside the envelope

         x  012345                                .ooo.     P  The predicted place
       y 0  ..##..   (0, 2, 3)                    oooox     o  A window
       y 1  .####.   (1, 1, 4)                    ooPox     x  Held by another cell: Struck
       y 2  .####.   (2, 1, 4)                    oooxx     .  Outside the envelope
       y 3  ..##..   (3, 2, 3)                    .ooo.

 (C) A moved run's count, at one slice, for one carrier row

          x       0  1  2  3  4  5  6  7
      Row 2       0  1  1  0  1  1  1  0     1: The place writes the row
                        └────────┘           Run (1, 1, 4) moved by (+1, +1)
      Q[2, ·]  0  0  1  2  2  3  4  5  5     Q[2, x + 1]: The 1s from 0 to x
                     ^           ^
                  Q[2, 2]     Q[2, 6]        Count = Q[2, 6] − Q[2, 2] = 4 − 1 = 3
```

*Figure 44.* Windows by running sums: a footprint as its runs (A), moved inside its envelope (B),
and one moved run's count read in two look-ups (C).

The search is narrowed exactly, since a window dropped by a guess would decide, unseen, where a cell went. It is
narrowed in three steps:
1. With the cell's cheap profile P fixed for a step, P · W sums, over the window's voxels, each voxel's g: P's
   counts on the rows that voxel writes. One running-sum table of g a slice gives every window's dot product at two
   look-ups a run, however many rows are read.
2. Where each voxel reading a metric writes exactly one of its three rows, and the question reads all three,
   ‖W‖² ≥ Σ_m N_m²/3, with N_m the window's voxels that read metric m. Three counts summing to N have squares
   summing to at least N²/3.
3. A window with 3b² · dot² < a² · ‖P‖² · Σ_m N_m² cannot reach the level a/b, and is dropped. So is one whose
   bound falls below the best cosine already found, since the look asks for the best.

Only the windows left pay for their full counts. The look searches inside the envelope, and no farther than the
plate's crowding allows. So its cost grows with the cells, windows and rows it reads, and not with voxels times
time points.

### 13.4 The Precision Ladder

A reading can give a less correct decision when it draws distinctions finer than its data can support. We
therefore choose the rung that answers a question such as whether a cell is present, and pay for fine
arithmetic at a place already marked as significant, such as a peak or a missed cell at another depth. This
is how we measure the squint (§1.3, §4.5). The table names who reads each rung and what was measured before
it was used.

| Rung | What it holds | Who reads it | Size, and what was measured |
|---|---|---|---|
| Camera counts, 16-bit | The camera's own numbers | The camera's readings: its dark and its flicker | Never above 6,239 (under 13 bits); a voxel spans 40 to 115 steps of the camera's flicker (5.3 to 6.8 bits) |
| The 8-bit cache | Each voxel as round(scale × √count), the scale set by the time point's brightest voxel | Every stage | Half the memory of the counts; 8 bits changed a movie's run less than a random ±1-count nudge did, 6 bits lost an annotated cell, 4 bits broke the composite |
| The digit | One balanced-ternary digit a metric, against its static middle | The vectors, the cosine, recall | About 1.58 bits (§7.2) |
| Packed signs | A bundle's signs, two bit planes a bank | Storing and shipping a store | 128 bytes a bank |

The cache takes the square root because the camera's flicker grows as the square root of the light, so the
flicker spans about the same number of the code's steps at every brightness. The camera's dark and flicker are
read from the raw counts kept beside the 8-bit code, since read from the code they move by up to 14%. Arithmetic on
light decodes first and runs at full precision.

The clean-up's bundles are squinted to 8 bits by one factor, which brings the largest count to at most 127
(§10.4). With one factor for the whole table, a cosine moves only by its rounding. Each coarser rung is a new
version of its encoding, measured before use as the 8-bit cache was, never a silent change of type.

### 13.5 Contracts and Compiled Twins

A speed-up changes how an answer is computed, never the answer, so every compiled body answers to a plain
specification.

Every function carries a contract, kept as data that tests read. It names the kind of work, the body's language
and the measurement that chose it, the encodings read and written, what is allocated and kept, and the unit it can
run beside others in.

Every compiled body has a **reference twin**: a plain Python or NumPy function behind the same contract, and a test
that the two agree exactly. The reference is the specification. The compiled twin (Numba, for tight loops over
small arrays) sums in the reference's order, with strict floating-point arithmetic. It is kept only where it gives
the reference's answers in both environments the system runs in.

Environments differ. Two SciPy versions' Fourier transforms differ in a disc sum's last digits, by at most
1.5 × 10⁻¹⁴ of its value, so we claim the same answer within an environment, never across two. Whole numbers remove
the question. Counts, popcounts and running sums have no order of summation to differ in, so twins of the
representation's operations are exact by construction.

### 13.6 Work in Proportion to Change

The system computes a value once, and from then on measures only the change, the smaller number (§1.4). Cells
mostly sit, and the system mirrors them (memento mori, §3.2). Four mechanisms carry this:
- Compute once, keep, consult. A value is made once where it becomes known, and handed to every consumer. A **kept
  value** is keyed by its producer, scope, camera reading and encoding, each versioned, and by the state in which
  each slice it read last changed. It stays valid while none of those slices changes. Each reuse enters the kept
  record of findings as the fact that nothing changed there, which is itself information (§1.5), and each drop
  names its cause.
- Diffs. Between adjacent time points a place's digits change only where a reading crosses an edge of its static
  middle (§7.2). A time point's cheap vector is therefore updated only at the places whose digits changed. The
  share that changes is measured, never assumed.
- Physics and abstention prune. Two cells cannot occupy one space, so neither the look nor the search for missed
  cells computes anything at a place a cell already holds. A lens that cannot speak at a depth is not computed
  there.
- Recall, not teaching, at run time. The memories ship as small tables of cases, each a bundle kept with its
  confirmed role, what was expected of it and how that was off, and its source (§8.1). A recall is a few cosines
  over a question's banks.

### 13.7 Organization

To explain a decision after a run, we need to know where a value was computed, who received it and what they
used it for. We organize the computation so the run itself keeps that account.

Functions are of three kinds, kept apart. A measurement returns a number or a field, with its scope and
provenance. A decision returns an answer or an abstention, with the evidence it rested on, as a named word and
never a bare true or false (§1.12). An orchestration only moves values between stages. Each function is small and
pure, and does one thing a biologist could name, such as reading the haze of a slice.

Every categorical finding is kept as data where it is made: who made it, from which state and inputs, whether it
answered, abstained or found a disagreement, and why. Each use is kept beside it with its consumer, so a finding
never used shows itself, and the graph of what is used where can be drawn from the record. An abstention is kept
like an answer, with the reason none was warranted (§5.8).

Positions carry their provenance. A position is either measured in full at an anchor or modeled: the static
model's prediction plus, where a look settled the step, the signed shift it measured, corrected by the error
record. Neither is mistaken for the other.

The impure edge is thin: reading a movie, writing the output, drawing pictures. A picture is a pure function from
the run's values to an image array. The run asks for no picture and imports no drawing code, so pictures are a
layer that can be switched off. Tools trace the run, time it and draw the graph of what is used where, and so they
check this organization without making it.

The carrier lets us read back a code and name its difference (§13.1). Whole numbers let two machines give
the same answer (§13.2). The look pays for the cells, windows and rows it actually reads (§13.3), and a kept
value is computed again only when something it read changes (§13.6). All four properties follow from the
machinery. To take it to another domain, we need to know which of its readings that domain can supply.

## 14. Beyond Cells: What Generalizes

To move from nuclei to another kind of \<object>, ask where the design used a fact about a nucleus. It needed
the laws governing what a nucleus does and how it appears, lenses that could read those laws in the image,
and teaching for the questions that remained. Everything else worked with readings and findings in a common
language. A new domain must supply its own laws, lenses and teaching under the precondition (§2.3). Whether
it supplies enough is a matter of measurement.

### 14.1 The Recipe

The companion paper (Vinaik, 2026) gives nine steps for a domain that meets the precondition. Begin with
what the domain gives us: laws, views that can afford to lose detail, clean teaching signals and law checks.
Each step below uses only what earlier ones supply.

1. *State the laws:* the regularities that make the picture, not regularities found in its pixels. Every later
   step reasons from them.
2. *Name one lens per term of the law.* Each lens keeps what one law makes readable and sets aside what the laws hold
   constant. It leaves open one quantity of its own, chosen from a few physically sane values (for cells, the
   nucleus's size at which bright centers are found, §6.2, and the radius over which the haze is read, §5.2).
3. *Read the priors as regime keys.* The priors, cheap readings of the whole field taken once, point and never
   decide alone. Their words key every case, since a quantity means one thing within a regime and another across
   regimes. They are the field's part of a case's context.
4. *Name each clean signal and the agency it is clean for.* A signal is clean for an agency when it does not
   depend on what that agency learns (a full measurement, for where a carried \<object> is). For cells, §11.1 names
   the four.
5. *Write the law checks,* in families any domain can fill. Nothing counted vanishes or appears unexplained, no two
   \<objects> occupy one space, and each \<object> is well formed. Nothing \<object>-like is left when the work is
   done, one \<object> carried two ways lands in one place, and events keep the domain's rules. Each check supports
   a judgment and never establishes one (§11.5). For cells, §3.6 gives the checks.
6. *Define the agencies by their checks.* An agency is its question, the check that judges its answers and the
   oracle that teaches it. Agencies are taught and judged apart, and truth among them is assigned by concurrence.
7. *Measure the substrate* on the domain's own data before anything is taught: whether the profiles keep the
   distinctions each question needs, which is H2's bridge, and how far the views' errors are independent (§7.7).
8. *Teach each agency from its own curriculum,* the cases its own check judges, never from one pile for all.
9. *Judge each agency by its trajectory,* the course of its learning, never by one final number.

A domain's task says how far the recipe runs. A task that asks what is present, and in what state, is complete at
recognition, and one that scores positions or borders adds precision to it (§2.3). The laws of step 1 include each
\<object>'s canonical form (§2.2) and the catalog of labels its borders can carry (§6.7). Beyond the domain's laws,
lenses and teaching, the architecture carries over as it is: the loop that empties the box, the one language, the
K-lines and censors, decide or abstain, and the society. Where the domain has time, the anchors, the sandwich and the
Ephemeris move carry over too. The Wayfinder thesis holds in any structured domain (§1.9). The structure removes the
plain part of the problem, each \<object> together with what its laws say it leaves on the picture, as a cell goes
with its halo. What remains is the same kind of problem with added context, its meaning changed by the lawful removal
(the Monty Hall move, §1.5), and the same approach reads it again.

### 14.2 Five Domains by the Recipe

Keep the same questions as we move from cells to X-rays, histology, MRI, faces and logic puzzles. What is
the \<object>, what laws make it visible, what can the lenses read and what can an expert teach? Each row
gives the domain's own answers.

| Domain | \<Object> | Laws | Lenses | Teaching |
|---|---|---|---|---|
| Cells on a plate (this paper) | A nucleus | The optics of its light; memento mori; the plate's drift; one cell to one place | Four measures of focus, each at its own depth | An expert's calls: one cell; several, N; noise |
| X-ray | A bone; a nodule | Each ray is dimmed by all it crosses, so shadows add along the ray | Edges where the dimming changes; density; shape | A radiologist's calls |
| Histology | A nucleus; a gland | Each stain binds one kind of structure, so a color marks a kind; the section is one thin plane | One per stain; edges; shape | A pathologist's calls |
| MRI of the knee (the second instance, §2.6) | A part of the knee: a bone, a ligament, a meniscus, the joint's fluid | A tissue's brightness is set by its magnetic relaxation under the sequence; anatomy is contiguous from slice to slice; every part stands in a fixed relation to every other | One per sequence and plane | A radiologist's calls, and each study's recorded conditions |
| Faces | A face and its parts | Parts in fixed relations (eyes above nose above mouth); shading follows shape; a person persists through a video | One per part; one for their relations | Calls by someone who knows the people |
| Logic puzzles | A connected shape on a grid | Shapes are contiguous; the rule acts on shapes and their roles; the background is what no role claims | Color, shape, topology and gestalt, at scales from one square to the grid | The worked input and output pairs |

Suppose the recipe is worked for the second row, a chest radiograph. Its law is attenuation: each ray is dimmed by
all it crosses, so shadows add along the ray. The instrument has already flattened depth, and here no invariance
licenses that loss, as one licenses the collapse of a movie of cells. But the law says what was lost. One shadow
can be two \<objects> on one ray, such as a nodule seen through a rib. Since shadows add, a rib taken out with the
shadow its law says it casts leaves the nodule's own shadow behind (§1.9). That residual is the same problem with
added context, and the lenses read it again.

The knee is worked through as a second instance (§2.6). Its laws are the sequence's contrast and the knee's anatomy.
A cheap, coarse reading of every series comes first. In it the two deepest bodies that low signal encloses, one above
the other along the leg, are the femur and the tibia. The scan's known direction says which is which, and resemblance
is not asked to, since both are bones. Every other part is then proposed where its relation to the parts already
found puts it, and the joint's fluid is read between the two bones, where its definition places it (§6.7). One map of
the knee's relative positions, written from anatomy, serves every plane, and a study's own measurements move a part
off the map only where they show the map wrong. A condition is read as a part's departure from its canonical form
(§2.2), by recall against confirmed normal and diagnosed cases, and a finer reading is taken only for a question
still open. The answer for each condition is exact where it is warranted and graded where it is not (§1.14).

A logic puzzle has no optics and still meets the precondition: its state is discrete, its \<objects> are contiguous,
and its worked pairs give a clean check. In every row but the last, the recipe expects the expert's part to take the
form it takes for cells: calls in plain words on the hardest candidates, written as ternary digits, in the same few
hours and on a few dozen examples.

### 14.3 What Would Show the Thesis Wrong

The recipe can fail at any of the four bridges. The lenses may be too weak, the representation may miss a
distinction, resemblance may be a poor guide, or there may be no independent teacher. The six findings below
specify what would show the thesis wrong on the domain being measured.

1. *Lenses that cannot resolve most of the problem.* If step 2's lenses, one per term of the domain's laws, do not
   resolve most of the problem in concurrence and over rounds, H1 fails there. The structure then leaves the whole
   problem, not a typed residue.
2. *No clean signal for an agency.* Every case keeps its source, what confirmed it. Without a clean signal, an
   agency's cases have no source outside it, and its memory confirms itself. H4's bridge, that an independent
   signal establishes a judgment, then fails.
3. *A substrate that loses what a question needs.* If the profiles of \<objects> an expert calls apart do not
   differ, recall has nothing to recall by, and H2 fails. For cells, objects called one cell and objects called
   several must show apart in their profiles.
4. *Similar situations that do not lead to similar results.* Recall by precedent rests on Winston's precondition,
   the bridge of H3 (§8.4). Where resemblance does not predict the interpretation that holds, a K-line brings back
   the wrong one, and H3 fails.
5. *Learning that does not settle.* Learning in the classical sense pre-empts a mistake when its context recurs.
   If the change in an agency's memory from one step of teaching to the next never settles, or the agency's wrong
   answers fall only because its abstentions rise by as much, the memory is storing instances instead of forming rules
   (§1.14, §11.4). Where more structure makes the learning settle, the structure was incomplete. Where none does, H4
   fails in that domain.
6. *Cost that does not fall.* As the agencies learn, full measurements should grow fewer and looks cheaper, toward
   no full re-measure beyond the anchors. If teaching made the system right only by making it expensive, the claim
   that understanding is cheap (§2.5, §11.5) would fail.

### 14.4 Where Parts of the Design Began

Parts of the design began in earlier work by one of us (Vinaik), on abstract-reasoning puzzles drawn as grids and
on encoding DNA. From the puzzles came two things: a background found by exclusion, which returns here as reading
by exclusion and in the censors, and a structural profile written into banks, which H2 keeps. From the work on DNA
came the carrier, the exact, whole-numbered object every vector is written in. That work also showed a bank's
capacity in practice: a run of A-T pairs crowded the A-T vector while the G-C vector stayed clean (§1.6). It
described a genome as its difference from a reference whose ambiguous positions were written as superpositions
(§1.8). And the repair of DNA gave the design one thing more, the reason every place's vector carries every scale
it belongs to (§1.8).

## 15. Conclusion

We began with a question: what must a computer know before it can see? Consider the cell we pulled out of a
fluorescence movie. Its boundary enclosed one physical thing, and the light beyond the boundary had a source
in that thing. To follow it, the computer needs to know that the cell persists and how the laws of its
motion allow it to move. Those are facts it can use to describe the cell, its relations and what it can do,
which is what Minsky and Papert asked of vision.

In a picture of physical things, the hypotheses give most of that work to reasoning and a little to memory.
Both are cheap because the laws constrain what can happen.

Under H1 the laws license three operations. We read coarsely along dimensions in which the \<object> barely
changes, keeping the record (§1.3). Thus a movie becomes a set of flat stills at different depths and three
time points resolved in full. We draw borders from topology and read their labels together, so a variant can
be understood as a departure from its canonical form (§2.2, §6.7). When a cell is found, we take it and the
signal it spreads. We can then read the same problem with the context that removal supplies, until nothing
\<object>-shaped is left. The questions that survive have known kinds.

H2 says that everything the reasoning measures can be written in one exact language, so that any two readings can be
compared, any difference has a name, and every place carries every scale it belongs to. H3 says that the bundles this
language needs are exactly the substrate of K-lines and censors. The bundle of a case an expert confirmed is a cue of
its answer's K-line, and recall brings back the interpretation the case confirmed and the procedure it routes to. A
few dozen such cases make a memory that bends the borders the structure draws, since every confirmed \<object> is one
more peak the noise line avoids.

H4 says that the residue, the questions the structure leaves open, is taken up by a society of agencies, each taught
by its own clean signal. Each agency decides or abstains, and truth among them is assigned by concurrence and refused
on disagreement. In time, identity comes first, and position is then cheap.

The four hypotheses close a loop. The structure makes a reading, the language keeps it, and a case the
expert confirms can help the structure make the next reading. The society handles the questions that remain,
including those that appear over time. Each turn depends on a bridge the domain can be asked to supply. The
laws must license the losses and removals. The profiles must keep the distinctions the questions require.
Similar situations must generally lead to similar results. An independent signal must establish a judgment,
with the law checks supplying support.

A learned departure is kept with how it was off and the context in which it occurred. An answer can
therefore be traced to a law, a reading or a case an expert confirmed. The same record can explain why a
question remains open (§1.14).

The nucleus enters through its laws, its lenses and its teaching. The loop that empties the box, the common
language, the K-lines and censors, and the society all work on what those three supply. In a domain with
time, the anchors, the sandwich and the Ephemeris move carry over too. The domain must meet the precondition
(§2.3). In §14 we apply the recipe to X-rays, histology, MRI, faces and logic puzzles drawn as grids, and
work through recognition in MRI of the knee as a second instance. A task that scores positions or borders
builds precision on recognition (§2.3).

The claim can fail in any particular domain. §14.3 names six measurements that would show it wrong there.
The design preserves what those measurements need: the source of each case, each agency's course of learning
and every finding the system makes.

The source of the saving is the principle of §1, that a local question can draw information from outside it.
We can now name what does that work in the instances listed in §2.5. The plate's drift and the line through
a cell's full positions tell the look where to search for its light (§12.2). Once a known source and its
halo are out of a picture, what remains can be read again in the context of what was removed (§5.6). A
place's own reading gains the scales it belongs to from the surrounding structure (§7.1). That surrounding
structure can also correct a local error. In each case the information must be worked out into an answer
(§1.6). The carrier gives us a way to do that work cheaply and exactly (§13.1).

The memory is small for the same reason. A few dozen cases suffice because the space they must cover is constrained,
and because each case is kept whole, its surroundings with it, so that one call writes a digit on every question it
bears on (§1.7).

We can account for the cost of the computation from what the cell does. It sits, jiggles and divides as the
laws allow. After reading its state once, the system follows change (§13.6). Each stage of a round pays only
for what the earlier ones left, so the savings compound (§4.6). The system takes a cheap look at each step
and resolves a whole moment at an anchor or when the bound requires it (§12.2, §12.4). The look itself pays
for a window's full counts only when an exact bound lets the window through (§13.3). A proposed merge is
already answered by the no-merge law (§12.6). Where the question is categorical, a reading reduced on
purpose can answer it more cleanly as well as more cheaply (§1.3).

The cell the system took from the picture is at once a region the structure encloses, a source of light the
optics explain, a profile the language can keep, a case an expert can confirm, and a track the laws can
carry through time. When the computer reasons from one of those descriptions to another, it is reasoning
about the cell. That is what it means, in the sense of Minsky and Papert, for a computer to see.

## References

- Belnap, N. D. (1977). A useful four-valued logic. In J. M. Dunn and G. Epstein (Eds.), *Modern
  Uses of Multiple-Valued Logic* (pp. 5–37). Dordrecht: D. Reidel. doi:10.1007/978-94-010-1161-7_2.
- Bennett, C. H. (1982). The thermodynamics of computation—a review. *International Journal of
  Theoretical Physics*, 21(12), 905–940. doi:10.1007/BF02084158.
- Bennett, C. H. (1988). Logical depth and physical complexity. In R. Herken (Ed.), *The Universal Turing
  Machine: A Half-Century Survey* (pp. 227–257). Oxford: Oxford University Press.
- Brusentsov, N. P., and Ramil Alvarez, J. (2011). Ternary computers: The Setun and the Setun 70. In
  J. Impagliazzo and E. Proydakov (Eds.), *Perspectives on Soviet and Russian Computing* (pp.
  74–80). IFIP Advances in Information and Communication Technology, vol. 357. Berlin, Heidelberg:
  Springer. doi:10.1007/978-3-642-22816-2_10.
- Carnap, R., and Bar-Hillel, Y. (1952). *An Outline of a Theory of Semantic Information.* Technical
  Report No. 247, Research Laboratory of Electronics, Massachusetts Institute of Technology, October
  27, 1952.
- Chaitin, G. J. (1966). On the length of programs for computing finite binary sequences. *Journal
  of the ACM*, 13(4), 547–569. doi:10.1145/321356.321363.
- Chow, C. K. (1970). On optimum recognition error and reject tradeoff. *IEEE Transactions on
  Information Theory*, 16(1), 41–46. doi:10.1109/TIT.1970.1054406.
- Chrestenson, H. E. (1955). A class of generalized Walsh functions. *Pacific Journal of
  Mathematics*, 5(1), 17–31. doi:10.2140/pjm.1955.5.17.
- Christley, S., Lu, Y., Li, C., and Xie, X. (2009). Human genomes as email attachments.
  *Bioinformatics*, 25(2), 274–275. doi:10.1093/bioinformatics/btn582.
- Clowes, M. B. (1971). On seeing things. *Artificial Intelligence*, 2(1), 79–116.
  doi:10.1016/0004-3702(71)90005-1.
- Cooper, M. C. (2008). A rich discrete labeling scheme for line drawings of curved objects. *IEEE Transactions on
  Pattern Analysis and Machine Intelligence*, 30(4), 741–745. doi:10.1109/TPAMI.2007.70835.
- Cornish-Bowden, A. (1985). Nomenclature for incompletely specified bases in nucleic acid
  sequences: Recommendations 1984. *Nucleic Acids Research*, 13(9), 3021–3030.
  doi:10.1093/nar/13.9.3021.
- Cover, T. M. (1972). Broadcast channels. *IEEE Transactions on Information Theory*, 18(1), 2–14.
  doi:10.1109/TIT.1972.1054727.
- Cover, T. M., and Thomas, J. A. (2006). *Elements of Information Theory* (2nd ed.). Hoboken, NJ:
  Wiley-Interscience. doi:10.1002/047174882X.
- Cutler, C. C. (1952). *Differential Quantization of Communication Signals.* U.S. Patent 2,605,361,
  filed June 29, 1950, issued July 29, 1952.
- Doyle, A. C. (1892). The adventure of Silver Blaze. *The Strand Magazine*, 4(24), 645–660.
- Dretske, F. I. (1981). *Knowledge and the Flow of Information.* MIT Press.
- Elias, P. (1956). Coding for two noisy channels. In C. Cherry (Ed.), *Information Theory: Papers
  Read at a Symposium on Information Theory Held at the Royal Institution, London, September 12th to
  16th 1955* (pp. 61–74). London: Butterworths Scientific Publications.
- Fisher, R. A. (1922). On the mathematical foundations of theoretical statistics. *Philosophical
  Transactions of the Royal Society of London, Series A*, 222, 309–368. doi:10.1098/rsta.1922.0009.
- Fodor, J. A., and Pylyshyn, Z. W. (1988). Connectionism and cognitive architecture: A critical
  analysis. *Cognition*, 28(1–2), 3–71. doi:10.1016/0010-0277(88)90031-5.
- Forney, G. D., Jr. (1968). Exponential error bounds for erasure, list, and decision feedback
  schemes. *IEEE Transactions on Information Theory*, 14(2), 206–220. doi:10.1109/TIT.1968.1054129.
- Gayler, R. W. (2003). Vector symbolic architectures answer Jackendoff's challenges for cognitive
  neuroscience. In P. Slezak (Ed.), *ICCS/ASCS International Conference on Cognitive Science* (pp.
  133–138). Sydney: University of New South Wales.
- Good, I. J. (1950). *Probability and the Weighing of Evidence.* London: Charles Griffin.
- Gotoh, O. (1982). An improved algorithm for matching biological sequences. *Journal of Molecular
  Biology*, 162(3), 705–708. doi:10.1016/0022-2836(82)90398-9.
- Groen, F. C. A., Young, I. T., and Ligthart, G. (1985). A comparison of different focus functions
  for use in autofocus algorithms. *Cytometry*, 6(2), 81–91. doi:10.1002/cyto.990060202.
- Guzman, A. (1968). *Computer Recognition of Three-Dimensional Objects in a Visual Scene.*
  Technical Report AI-TR-228, MIT Artificial Intelligence Laboratory, December 1968 (cataloged under
  Guzman-Arenas, Adolfo).
- Hadamard, J. (1893). Résolution d'une question relative aux déterminants. *Bulletin des Sciences
  Mathématiques*, 17, 240–246.
- Hamming, R. W. (1950). Error detecting and error correcting codes. *Bell System Technical
  Journal*, 29(2), 147–160. doi:10.1002/j.1538-7305.1950.tb00463.x.
- Högbom, J. A. (1974). Aperture synthesis with a non-regular distribution of interferometer
  baselines. *Astronomy and Astrophysics Supplement Series*, 15, 417–426.
- Hooker, R. (1597). *Of the Laws of Ecclesiastical Polity*, Book V. London: John Windet.
  (Scripture, reason and the voice of the Church are set in order in chapter 8, section 2.)
- Hopfield, J. J. (1974). Kinetic proofreading: A new mechanism for reducing errors in biosynthetic
  processes requiring high specificity. *Proceedings of the National Academy of Sciences of the
  United States of America*, 71(10), 4135–4139. doi:10.1073/pnas.71.10.4135.
- Huffman, D. A. (1971). Impossible objects as nonsense sentences. In B. Meltzer and D. Michie
  (Eds.), *Machine Intelligence 6* (pp. 295–323). Edinburgh University Press.
- Jaynes, E. T. (1957). Information theory and statistical mechanics. *Physical Review*, 106(4),
  620–630. doi:10.1103/PhysRev.106.620.
- Kalman, R. E. (1960). A new approach to linear filtering and prediction problems. *Journal of
  Basic Engineering*, 82(1), 35–45. doi:10.1115/1.3662552.
- Kanerva, P. (1988). *Sparse Distributed Memory.* Cambridge, MA: MIT Press.
- Kanerva, P. (2009). Hyperdimensional computing: An introduction to computing in distributed
  representation with high-dimensional random vectors. *Cognitive Computation*, 1(2), 139–159.
  doi:10.1007/s12559-009-9009-8.
- Kleene, S. C. (1938). On notation for ordinal numbers. *Journal of Symbolic Logic*, 3(4), 150–155.
  doi:10.2307/2267778.
- Kleene, S. C. (1952). *Introduction to Metamathematics.* Amsterdam: North-Holland; Groningen: P.
  Noordhoff; New York: D. Van Nostrand.
- Kleyko, D., Rachkovskij, D. A., Osipov, E., and Rahimi, A. (2023). A survey on hyperdimensional
  computing aka vector symbolic architectures, Part I: Models and data transformations. *ACM
  Computing Surveys*, 55(6), Article 130, 1–40. doi:10.1145/3538531.
- Knuth, D. E. (1997). *The Art of Computer Programming, Volume 2: Seminumerical Algorithms* (3rd
  ed.). Reading, MA: Addison-Wesley. (Balanced ternary is treated in Section 4.1.)
- Koenderink, J. J. (1984). The structure of images. *Biological Cybernetics*, 50(5), 363–370.
  doi:10.1007/BF00336961.
- Kolmogorov, A. N. (1965). Three approaches to the quantitative definition of information.
  *Problems of Information Transmission*, 1(1), 1–7 (translated from *Problemy Peredachi
  Informatsii*, 1(1), 3–11); reprinted in *International Journal of Computer Mathematics*, 2(1–4),
  157–168, 1968, doi:10.1080/00207166808803030.
- Krantz, D. H., Luce, R. D., Suppes, P., and Tversky, A. (1971). *Foundations of Measurement, Vol.
  I: Additive and Polynomial Representations.* Academic Press.
- Kunkel, T. A., and Erie, D. A. (2005). DNA mismatch repair. *Annual Review of Biochemistry*, 74,
  681–710. doi:10.1146/annurev.biochem.74.082803.133243.
- Landauer, R. (1961). Irreversibility and heat generation in the computing process. *IBM Journal of
  Research and Development*, 5(3), 183–191. doi:10.1147/rd.53.0183.
- Le Gall, D. (1991). MPEG: A video compression standard for multimedia applications.
  *Communications of the ACM*, 34(4), 46–58. doi:10.1145/103085.103090.
- Li, M., and Vitányi, P. (2019). *An Introduction to Kolmogorov Complexity and Its Applications* (4th ed.).
  Texts in Computer Science. Cham: Springer. doi:10.1007/978-3-030-11298-1.
- Lindeberg, T. (1994). *Scale-Space Theory in Computer Vision.* Kluwer Academic Publishers.
  doi:10.1007/978-1-4757-6465-9.
- Lamb, D., and Bandopadhay, A. (1993). Shape from line drawings: Beyond Huffman–Clowes labeling. *Pattern
  Recognition Letters*, 14(3), 213–219.
- Luby, M. G., Mitzenmacher, M., Shokrollahi, M. A., and Spielman, D. A. (2001). Efficient erasure
  correcting codes. *IEEE Transactions on Information Theory*, 47(2), 569–584.
  doi:10.1109/18.910575.
- Łukasiewicz, J. (1920). O logice trójwartościowej [On three-valued logic]. *Ruch Filozoficzny*, 5,
  170–171.
- Mackworth, A. K. (1977). Consistency in networks of relations. *Artificial Intelligence*, 8(1),
  99–118. doi:10.1016/0004-3702(77)90007-8.
- MacWilliams, F. J., and Sloane, N. J. A. (1977). *The Theory of Error-Correcting Codes.*
  North-Holland Mathematical Library, vol. 16. Amsterdam: North-Holland.
- Mandelbrot, B. (1967). How long is the coast of Britain? Statistical self-similarity and
  fractional dimension. *Science*, 156(3775), 636–638. doi:10.1126/science.156.3775.636.
- Marr, D., and Hildreth, E. (1980). Theory of edge detection. *Proceedings of the Royal Society of
  London, Series B*, 207(1167), 187–217. doi:10.1098/rspb.1980.0020.
- McCarthy, J. (1980). Circumscription—A form of non-monotonic reasoning. *Artificial Intelligence*,
  13(1–2), 27–39. doi:10.1016/0004-3702(80)90011-9.
- McCarthy, J., and Hayes, P. J. (1969). Some philosophical problems from the standpoint of
  artificial intelligence. In B. Meltzer and D. Michie (Eds.), *Machine Intelligence 4* (pp.
  463–502). Edinburgh: Edinburgh University Press.
- Minsky, M. (1979). *K-Lines: A Theory of Memory.* MIT AI Memo 516, June 1979; revised in
  *Cognitive Science*, 4(2), 117–133, 1980, doi:10.1207/s15516709cog0402_1.
- Minsky, M. (1986). *The Society of Mind.* Simon & Schuster.
- Minsky, M. (1994). Negative expertise. *International Journal of Expert Systems*, 7(1), 13–19.
- Minsky, M., and Papert, S. (1971). *Progress Report on Artificial Intelligence.* MIT Artificial
  Intelligence Memo 252, December 11, 1971 (cataloged by MIT as *Artificial Intelligence Progress
  Report*, January 1, 1972).
- Nicolis, G., and Prigogine, I. (1977). *Self-Organization in Nonequilibrium Systems: From
  Dissipative Structures to Order Through Fluctuations.* New York: Wiley-Interscience.
- Ninio, J. (1975). Kinetic amplification of enzyme discrimination. *Biochimie*, 57(5), 587–595.
  doi:10.1016/S0300-9084(75)80139-8.
- O'Donnell, R. (2014). *Analysis of Boolean Functions.* Cambridge: Cambridge University Press.
  doi:10.1017/CBO9781139814782.
- Otsu, N. (1979). A threshold selection method from gray-level histograms. *IEEE Transactions on
  Systems, Man, and Cybernetics*, 9(1), 62–66. doi:10.1109/TSMC.1979.4310076.
- Papert, S. A. (1966). *The Summer Vision Project.* MIT Project MAC, Artificial Intelligence Group,
  Vision Memo No. 100 (AI Memo 100), July 7, 1966.
- Plate, T. A. (1995). Holographic reduced representations. *IEEE Transactions on Neural Networks*,
  6(3), 623–641. doi:10.1109/72.377968.
- Plate, T. A. (2003). *Holographic Reduced Representation: Distributed Representation for Cognitive
  Structures.* CSLI Lecture Notes 150. Stanford, CA: CSLI Publications.
- Reiter, R. (1978). On closed world data bases. In H. Gallaire and J. Minker (Eds.), *Logic and
  Data Bases* (pp. 55–76). New York: Plenum Press. doi:10.1007/978-1-4684-3384-5_3.
- Reiter, R. (1980). A logic for default reasoning. *Artificial Intelligence*, 13(1–2), 81–132.
  doi:10.1016/0004-3702(80)90014-4.
- Rissanen, J. (1978). Modeling by shortest data description. *Automatica*, 14(5), 465–471.
  doi:10.1016/0005-1098(78)90005-5.
- Roberts, L. G. (1963). *Machine Perception of Three-Dimensional Solids.* Ph.D. thesis, Department
  of Electrical Engineering, Massachusetts Institute of Technology.
- Sackett, D. L., Haynes, R. B., Guyatt, G. H., and Tugwell, P. (1991). *Clinical Epidemiology: A
  Basic Science for Clinical Medicine* (2nd ed.). Boston: Little, Brown and Company.
- Schrödinger, E. (1944). *What Is Life? The Physical Aspect of the Living Cell.* Cambridge:
  Cambridge University Press.
- Selvin, S. (1975). A problem in probability [letter]. *The American Statistician*, 29(1), 67.
- Shannon, C. E. (1948). A mathematical theory of communication. *Bell System Technical Journal*,
  27(3), 379–423, and 27(4), 623–656. doi:10.1002/j.1538-7305.1948.tb01338.x and
  doi:10.1002/j.1538-7305.1948.tb00917.x.
- Shannon, C. E. (1950). A symmetrical notation for numbers. *The American Mathematical Monthly*,
  57(2), 90–93. doi:10.1080/00029890.1950.11999490.
- Shannon, C. E. (1959). Coding theorems for a discrete source with a fidelity criterion. *IRE
  National Convention Record*, 7, Part 4, 142–163.
- Slepian, D., and Wolf, J. K. (1973). Noiseless coding of correlated information sources. *IEEE
  Transactions on Information Theory*, 19(4), 471–480. doi:10.1109/TIT.1973.1055037.
- Smolensky, P. (1990). Tensor product variable binding and the representation of symbolic
  structures in connectionist systems. *Artificial Intelligence*, 46(1–2), 159–216.
  doi:10.1016/0004-3702(90)90007-M.
- Solomonoff, R. J. (1964). A formal theory of inductive inference, Parts I and II. *Information and
  Control*, 7(1), 1–22, and 7(2), 224–254. doi:10.1016/S0019-9958(64)90223-2 and
  doi:10.1016/S0019-9958(64)90131-7.
- Spärck Jones, K. (1972). A statistical interpretation of term specificity and its application in
  retrieval. *Journal of Documentation*, 28(1), 11–21. doi:10.1108/eb026526.
- Srinivasan, M. V., Laughlin, S. B., and Dubs, A. (1982). Predictive coding: A fresh view of
  inhibition in the retina. *Proceedings of the Royal Society of London, Series B*, 216(1205),
  427–459. doi:10.1098/rspb.1982.0085.
- Stevens, S. S. (1946). On the theory of scales of measurement. *Science*, 103(2684), 677–680.
  doi:10.1126/science.103.2684.677.
- Sun, Y., Duthaler, S., and Nelson, B. J. (2004). Autofocusing in computer microscopy: Selecting
  the optimal focus algorithm. *Microscopy Research and Technique*, 65(3), 139–149.
  doi:10.1002/jemt.20118.
- Sutton, R. S. (2019). *The Bitter Lesson.* Essay, March 13, 2019.
  http://www.incompleteideas.net/IncIdeas/BitterLesson.html.
- Sylvester, J. J. (1867). Thoughts on inverse orthogonal matrices, simultaneous sign-successions,
  and tessellated pavements in two or more colours, with applications to Newton's rule, ornamental
  tile-work, and the theory of numbers. *The London, Edinburgh, and Dublin Philosophical Magazine
  and Journal of Science*, 4th series, 34(232), 461–475. doi:10.1080/14786446708639914.
- Verdú, S. (1998). *Multiuser Detection.* Cambridge: Cambridge University Press.
- Vilenkin, N. Ya. (1947). On a class of complete orthonormal systems [in Russian]. *Izvestiya
  Akademii Nauk SSSR, Seriya Matematicheskaya*, 11(4), 363–400. English translation in *American
  Mathematical Society Translations*, Series 2, 28 (1963), 1–35.
- Vinaik, R. (2026). *Structured Symbolic AI: How a Domain Thought Random Becomes a Solvable
  System.* Companion paper, manuscript.
- vos Savant, M. (1990). Ask Marilyn. *Parade Magazine*, September 9, 1990, p. 16.
- Waltz, D. L. (1972). *Generating Semantic Descriptions from Drawings of Scenes with Shadows.*
  Ph.D. thesis, MIT, September 1972; issued as MIT AI-TR-271, November 1972.
- Waudby-Smith, I., and Ramdas, A. (2024). Estimating means of bounded random variables by betting
  (with discussion). *Journal of the Royal Statistical Society Series B: Statistical Methodology*,
  86(1), 1–27. doi:10.1093/jrsssb/qkad009.
- Weaver, W. (1949). Recent contributions to the mathematical theory of communication. In C. E.
  Shannon and W. Weaver, *The Mathematical Theory of Communication* (pp. 95–117). University of
  Illinois Press.
- Wertheimer, M. (1923). Untersuchungen zur Lehre von der Gestalt. II. *Psychologische Forschung*,
  4, 301–350. doi:10.1007/BF00410640.
- Winston, P. H. (1970). *Learning Structural Descriptions from Examples.* Ph.D. thesis,
  Massachusetts Institute of Technology, January 1970; issued as MIT Project MAC TR-76 and MIT
  AI-TR-231, September 1970.
- Winston, P. H. (1980). *Learning and Reasoning by Analogy: The Details.* MIT AI Memo 520, April
  1979, revised June 1979, January 1980 and May 1980; a shorter form appeared as "Learning and
  reasoning by analogy", *Communications of the ACM*, 23(12), 689–703, 1980.
- Winston, P. H. (2010). *6.034 Artificial Intelligence*, Fall 2010. MIT OpenCourseWare lecture
  transcripts: Lecture 7, "Constraints: Interpreting Line Drawings"; Lecture 8, "Constraints:
  Search, Domain Reduction".
- Winston, P. H. (2011). The strong story hypothesis and the directed perception hypothesis. In P.
  Langley (Ed.), *Advances in Cognitive Systems: Papers from the 2011 AAAI Fall Symposium*
  (Technical Report FS-11-01, pp. 345–352). Menlo Park, CA: AAAI Press.
- Winston, P. H., and Holmes, D. (2017). *The Genesis Manifesto: Story Understanding and Human Intelligence.*
  Unpublished draft (beta draft 4), May 4, 2017. MIT Center for Brains, Minds and Machines.
  https://cbmm.mit.edu/sites/default/files/documents/manifesto.pdf.
- Witkin, A. P. (1983). Scale-space filtering. In *Proceedings of the Eighth International Joint
  Conference on Artificial Intelligence*, Vol. 2 (pp. 1019–1022). Karlsruhe.
- Wyner, A. D., and Ziv, J. (1976). The rate-distortion function for source coding with side
  information at the decoder. *IEEE Transactions on Information Theory*, 22(1), 1–10.
  doi:10.1109/TIT.1976.1055508.
