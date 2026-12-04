# Semiotics of Communication

*A framework for narrative-primary technical communication. Extends Patrick Winston's communication ordering (structure > delivery > content) to multi-modal, solo-authored work where prose, figures, analysis, and editorial voice must cohere as a single cognitive artifact. Articulates the boundary between what LLM-assisted optimization can produce and what human intuition is required to add — and why that narrow remaining band is where the difference between competent professional output and field-defining work actually lives.*

---

## 1. Thesis

The content of technical work is a distant third in importance to how it is communicated. This is Winston's claim, and it is correct. What is underdeveloped in Winston's formulation is that the unit of "communication" is not the talk, paper, or lecture. It is the *narrative* — the gestalt a reader assembles from the synthesis of every craft decision across every medium the work touches. Prose rhythm, figure choice, editorial voice, what is left unsaid, what register is maintained, what register is strategically violated. The narrative is not delivered by the communication; it is *generated* by the reader from the coherent residue of those decisions.

This reframes what a technical document is. It is not an argument plus illustrations. It is a multi-channel compression of a cognitive state, designed so that a reader reconstructing from it arrives at a specific felt sense of the work — its significance, its defensibility, the character of its author. The data, the figures, the phrasing are the substrate. The narrative is the eigenvector that emerges when every substrate element points in the same direction.

The proper goal of technical communication, on this view, is not to present findings accurately (though that is a floor). It is to produce an artifact whose coherent internal signals generate, in the reader, the belief that this work *matters* and that the person who made it *sees something*. Accuracy is the admission ticket. Narrative is the performance.

## 2. The Winston Ordering, Adapted

Winston's ordering — structure first, delivery second, content third — was articulated for spoken presentation. It transfers imperfectly to written technical work because the affordances differ. A reader controls pace. A reader can skip. A reader can re-read. The compensating observation is that in multi-modal written work, the reader is always scanning for coherence cues, and the sub-conscious synthesis of those cues runs faster than the explicit parsing of the argument. The reader is *deciding whether to trust the work* before they finish reading it, and that decision is made on narrative signals, not evidence.

The adapted ordering is:

1. **Narrative coherence** — does every element of this work (prose, figures, analysis, what is emphasized, what is omitted, register, editorial voice) contribute to a single gestalt?
2. **Register discipline** — does the register the work maintains perform the epistemic work the author needs it to perform? (See §5.)
3. **Rigor and content** — are the claims defensible, the evidence sound, the analysis correct?

Rigor is third not because it doesn't matter but because it's the necessary condition, not the sufficient one. Work that is rigorous but narratively incoherent reads as competent and forgettable. Work that is narratively coherent but not rigorous reads as compelling and wrong — discoverable as wrong on sustained engagement, but often not before it has accumulated attention. Work that is both is the target, and the rare case.

## 3. Multiplicative Coherence (The Kaczynski–Ramanujan Spectrum)

Solo-authored multi-modal work has a property that institutional work does not: when the craft across all modalities is operating at the same high level, each element multiplicatively boosts the others. Prose that echoes the figure's structural grammar. A figure whose typographic hierarchy matches the prose's emphasis pattern. An analysis whose omissions match the prose's omissions. When all of these align, the reader experiences not a document but a *voice* — a single cognitive agent visible across media. That experience is worth more than any individual element contributes alone.

The failure mode is also multiplicative. One modality that falls below the others — figures that look generic while the prose is crafted, or an editorial voice that drifts between sections, or an analysis that doesn't make the same kinds of decisions the figures make — and the coherence breaks. The reader begins to see seams. Once seams are visible, every element contributes *negatively* to the gestalt, because each is now evidence that the other elements' apparent quality was accidental rather than the expression of a coherent mind. This is destructive interference: one failure doesn't just subtract its own contribution, it retroactively devalues everything that was working.

The reason institutional work doesn't typically achieve this is that institutional work has division of labor. Consistency is enforced by process — a style guide, a review cycle, an editor — and the result is a kind of smoothed-out professional mediocrity. No destructive interference, but also no multiplicative boost. The ceiling of institutional work is bounded by the process that protects it from its weakest contributor.

The reason solo work typically fails to achieve this is that most individuals do not have coherent taste across all the modalities a technical work demands. A brilliant analyst who makes mediocre figures. A beautiful prose writer who handles data sloppily. The cross-modal failures are invisible to the author because they are below the author's own craft threshold in those modalities. The seams are visible to the reader but not to the maker.

The rare case — the point of multiplicative coherence — requires that the author have sufficiently strong taste across every modality the work touches that all of them are expressions of the same cognitive voice. When it happens, the work reads as though the author has seen something the reader has not, and the only evidence for that is the consistency of the seeing across every decision. This is why Winston's ordering is right for this case: the *content* is not where the visionary quality lives. It lives in the demonstrated capacity to make coherent decisions across hundreds of micro-choices, each of which could have gone another way.

## 4. The LLM Boundary

The capacity of current LLMs in this domain is well-defined and, for practical purposes, bounded. An LLM-assisted workflow can produce a version of almost any document that is 99% polished: correctly structured, rigorously scaffolded, rhetorically defensible, free of obvious errors, stylistically consistent. This is the limit of optimization-by-pattern — the same limit approached by mass-produced, A/B-tested, effective advertising copy. It is the best that can be produced by a process whose objective is to minimize recognizable failure modes.

The final 1% is categorically different. It is the difference between ad copy that converts at 4% and a cult document that converts at 40%. It is generated by human intuition operating on a holographic meaning-generation system — the lossy projection of a lifetime of accumulated semantic experience onto the specific problem at hand. The operations are not decomposable into rules. They include:

- The *calibrated violation* — a single sentence that breaks the register the rest of the work has established, timed precisely at the moment of maximum reader-disengagement, so the violation registers sub-consciously before critical faculties re-engage. The violation must be earned by everything before it and spent deliberately. An LLM will never write this sentence, because an LLM's objective is consistency, and the violation is anti-consistent on the surface while being deeply consistent with the strategic goal the work is trying to accomplish.
- The *load-bearing omission* — a thing deliberately not said or not shown, which the reader will unconsciously register as the author having exercised restraint, and which will subtly increase the reader's sense that the author is operating from more evidence than is displayed. An LLM will typically fill these spaces because filling them is what its objective rewards.
- The *register-collapse opening* — a deliberate informal or idiosyncratic move in the first sentences that signals the author is not performing a role, which builds trust faster than any amount of credentialed scaffolding. An LLM will open formally because formality is a strong attractor in its training.
- The *uncommented craft* — the decision to not announce a detail (transparent figures that work in light and dark mode, a shared palette across figures, a consistent annotation style) because uncommented craft signals abundance of that sensibility, while commented craft signals rationing or performance.

The common factor: these moves work by violating or under-delivering on local consistency, in service of global coherence, in a way that only makes sense from a model of what the reader will do with the work — not from a model of what the work should look like. LLMs optimize for the latter. Humans with strategic intuition optimize for the former. The boundary is not about intelligence, it is about objective.

For workflow purposes, this boundary prescribes the division of labor. The LLM should produce the 99% version — the polished scaffold, the rigorous prose, the complete and defensible draft. The human should make the 1% of decisions that the LLM's objective structurally prevents it from making: the calibrated violations, the load-bearing omissions, the places where a rule is deliberately broken because breaking it is the point. The 1% is small in volume and disproportionately large in effect.

## 5. Register as Truth-Infrastructure

Register is the cumulative set of tonal, lexical, and structural cues a document maintains across its length. Register is not surface aesthetic. Register performs epistemic work. A textbook, a religious text, a court ruling, and a peer-reviewed paper all maintain register in the same way and for the same reason: the register generates, in the reader, a processing mode in which claims are parsed as *true* by default, subject to specific exceptions, rather than as *opinions* subject to specific confirmations. This is a significant shift in the reader's cognitive stance. It is worth enormous effort to produce.

The mechanisms by which register produces this shift are not mysterious. Register excludes first-person hedging, excludes idiolect, excludes visible personality except when personality is itself the register (as in literary essay). Register maintains consistent typographic grammar so that the document reads as an artifact produced by an institutional process rather than by a specific fallible person. Register is, in this sense, a form of voice-erasure in service of epistemic positioning.

The concrete corollary for multi-modal work: every place the work breaks the fourth wall as a human artifact is a place where the reader's processing mode shifts from "absorbing truth" to "evaluating someone's claim." These are expensive shifts. The transparent-PNG figure that works in light and dark mode is not just a design choice. It is a refusal to break register — the figure does not look like it was designed for one context and pasted into another, which is what a human being would produce under deadline. Textbooks and religious texts do not have that kind of seam. The work that reads as authoritative is the work that maintains register across every decision, every modality, every transition, with such consistency that the reader has no occasion to remember they are reading something a person wrote.

This is also why the calibrated violation is so powerful when it lands. The violation works *because* the register is otherwise perfect. In a document riddled with seams, a rule-break is just another seam. In a document with no visible seams, a rule-break is a *signal* — a deliberate act by the author, and one the reader will attempt to interpret rather than dismiss. The interpretation is the point.

## 6. Trust Capital and Calibrated Violation

Credibility in a document accumulates sentence by sentence. Each rigorously scaffolded claim, each accurately-made figure, each acknowledged limitation, each disarmed objection adds to a reservoir of reader trust. This reservoir is not spent passively — it is a resource the author can draw on deliberately.

The declarative closing sentence that a reader would dismiss in a weaker document registers differently in a document where the preceding twenty paragraphs have each disarmed their own objections. In the weak document, the sentence is overreach. In the strong document, the same sentence reads as *a deliberate move by an author who has shown they know exactly what they are doing*. The reader's default interpretation shifts from "they messed up" to "what are they doing here?" — and the second interpretation is much more valuable to the author, because it produces engagement rather than dismissal.

This is trust capital spent. It requires three things: the capital must have been built (every prior sentence has done its job); the spend must be localized (one sentence, not three paragraphs); the spend must be timed (late in the document, when the reader's critical parsing has relaxed). When all three conditions hold, the violation is the single most rhetorically effective sentence in the document. It is the sentence that converts engaged-and-agreeing readers into advocates, because it is the sentence that feels like *being let in on something* rather than being sold something.

The corollary: if the capital is not built, the same violation is a catastrophe. The rhetorical explosive only works if the rest of the work is structurally sound enough to absorb the detonation. This is why the calibrated violation is a late-stage polish move, not a drafting move, and why it is typically the last thing to be written rather than the first.

## 7. The Visionary Versus Competent Distinction

The practical stake of this entire framework is that most of the difference between a competent professional artifact and a field-defining one is *not* in the idea. Ideas are cheap. Analysis is expensive but widely available. Rigor is a floor, not a ceiling. The actual difference between a writer whose work is worth a steady middle-class wage and a writer whose work defines fields, launches companies, and shifts the shape of a discipline lives almost entirely in the craft of narrative synthesis — the capacity to make hundreds of micro-decisions across prose, figures, structure, emphasis, and register, all of which point in the same direction.

This is a falsifiable claim about career trajectories, not a romantic one. Two researchers with identical ideas and identical rigor will have wildly divergent impact if one of them has the narrative-synthesis faculty and the other does not. The faculty is not magical. It is the accumulation of taste across modalities, operating as a single cognitive system, deployed deliberately under the constraint of the specific work at hand. It is teachable but not transmissible — it has to be built through practice, because it is not a rule but a trained pattern-matcher over lossy projections of lived semantic experience.

The LLM-assisted workflow makes this faculty more valuable rather than less. When the 99% of any document can be produced by machine, the 1% that cannot be produced by machine is the *entire* remaining source of differentiation. The competent professional, with LLM assistance, produces output indistinguishable from every other competent professional with LLM assistance. The person with narrative-synthesis faculty produces work that is indistinguishable from an individual voice — and that voice is now, by construction, scarce.

## 8. Parallel Compression Channels

Dense, radical technical claims cannot be transmitted through prose alone. The reason is structural: prose is linear, dense claims require simultaneous multi-dimensional grounding, and radical claims additionally require establishing a coordinate system before the reader can even parse them. A prose-only presentation of a radical claim either bloats to the length at which readers disengage, or compresses to the length at which the claim sounds unhinged. Neither path succeeds.

The solution is parallel compression channels. Each modality available to the author — prose, figures, analysis, layout, editorial voice — compresses a different axis of the argument, and the reader reconstructs the full claim by integrating across channels. Figures carry geometry: spatial relationships, relative magnitudes, cluster structure, the shape of the claim. Prose carries interpretation: what the geometry means, why it matters, what the reader should take away. Analysis carries grounding: the specific quantitative evidence that makes the geometry load-bearing. Editorial voice carries register: the epistemic frame within which all of the above should be processed.

A document whose channels carry redundant information is wasteful and slow to read. A document whose channels carry orthogonal information is dense and fast to read — because the reader's different cognitive faculties are doing parallel work rather than waiting on each other. The design goal of a multi-modal document is not that every channel tells the full story. It is that every channel tells a different compression of the story, such that the reader's synthesis across channels reconstructs more than any individual channel contains.

The practical prescription: if the prose and the figures are saying the same thing, one of them is redundant and should be rewritten. If the figures can be understood without the prose, the prose is doing the wrong job. If the prose can be understood without the figures, the figures are doing the wrong job. The target is a document where neither modality is complete alone, and the reader's synthesis across them produces a claim stronger than either modality could carry.

---

## Coda

The deep premise of this framework is that communication is not the transmission of findings. It is the construction, in the reader, of a specific cognitive and affective state — a belief that the work matters, that the author sees something, and that the reader should take the work seriously. Every craft decision in the document is evaluated against that single objective. Rigor is necessary because work that does not hold up cannot produce the state once the reader engages critically. Narrative is primary because work that does not produce the state will never be engaged critically in the first place.

This is Winston's claim, extended: content third, delivery second, structure first — and structure, in multi-modal work, is not the structure of the argument. It is the structure of the reader's reconstruction of the author's mind from the coherent residue of every decision across every medium the work touches. The work that achieves this reads as though a specific person has seen a specific thing, and the reader is being let into that seeing. That is the state worth optimizing for, and it is the state that machine-produced communication cannot reach without human strategic intuition doing the final 1% of the work that determines everything.

---

# Part II — Operational Layer

*A project-portable guide to actually producing artifacts in the register described above. Derived from the figure suite built for the measuring-AGI Kaggle submission (April 2026), where a four-figure + thumbnail set was produced, iterated, dual-mode-tested, and shipped in roughly 36 hours of solo execution. The specific choices here are the ones that survived — what the operationalized theory looks like when you strip away the failed experiments.*

## 9. The Stack

The entire figure system is built on three packages, used in specific and constrained ways:

- **matplotlib** — every figure. No seaborn, no plotly, no bokeh, no Altair. matplotlib is the only package that gives enough low-level control over artist placement, typography, alpha channels, and save-time compositing to produce editorial-register output. Higher-level wrappers commit to defaults that are wrong for this register and are expensive to fight.
- **scikit-learn** — specifically `sklearn.manifold.MDS` for the morphospace figure. For other projects, the same role is played by UMAP, PCA, t-SNE, or any dimensionality-reduction method whose output is a 2D coordinate per entity. The specific choice depends on what geometric property the figure needs to preserve.
- **Pillow (PIL)** — post-processing only. Used to composite the transparent output PNGs against the target page backgrounds (light and dark) for verification. Not used for figure generation itself.

One package was **evaluated and rejected**, worth naming because the reasoning generalizes: **Marsilea** (declarative multi-panel heatmaps with annotation tracks, 2024 Genome Biology paper). Marsilea is the correct tool for the figure you were originally going to make; it was rejected because the *figure direction itself* was abandoned (the distance heatmap was tried twice and lost to the MDS morphospace). Keep it in mind for future multi-track heatmap work. The lesson is not "don't use Marsilea" — it is "the tool choice is downstream of the figure choice, and the figure choice is downstream of the narrative choice."

A note on what this stack does *not* include, and why: no CSS, no HTML, no D3, no SVG-with-media-queries, no Observable, no Plotly. These are absent from this specific suite because the target distribution channel (Kaggle writeups) is one of the most constrained formats in existence — basic markdown with static inline PNGs is the full set of affordances. That constraint is what forced the transparent-PNG + mid-luminance-text strategy: there is no other way to survive the light/dark mode switch when the format denies you any dynamic rendering capability.

**The actual invariant is scope-matching, not PNG-purism.** The tools must be scoped to the format's affordances. Under-tooling (static PNG where dynamic rendering is available) leaves capability on the table and makes the work harder than it needs to be. Over-tooling (interactive D3 where the format only accepts PNG) produces artifacts that don't render in the target context and register as amateur. The correct move is to enumerate what the format permits, then use the richest toolset that maps onto those affordances.

The mapping, roughly:

- **Highly constrained formats** — Kaggle writeups, arXiv PDFs, print, email newsletters, most academic paper templates. Static PNG (or vector PDF for print). Dual-mode handling is the author's problem, solved via transparent background + mid-luminance text. This is the scope the measuring-AGI suite was built for.
- **Web-native formats** — personal sites, Substack, blog posts, documentation sites, GitHub READMEs. CSS `prefers-color-scheme` media queries, `<picture>` elements with light/dark `<source>` variants, SVG with theme-reactive styling, or dynamically-generated images served with theme detection. Dual-mode becomes trivial because the format can *ask* the reader's environment what it prefers. Interactive D3, Observable notebooks, and live plotly are all in scope when the format renders them natively.
- **Notebook / interactive formats** — Observable, Jupyter, Colab embeds, Streamlit, Marimo. Live widgets and interactive exploration are appropriate and expected. A static PNG in a notebook is a register mismatch — it suggests the author did not use the format's actual affordances.
- **Slide decks** — PNG or SVG. Dual-mode is usually not a concern because the deck owns its own background and the author controls both.
- **Social / preview cards** — Twitter, LinkedIn, OG-image previews. Static PNG, single-mode (the platform forces its own background), optimized for thumbnail-scale legibility.

The transparent-PNG discipline described below is the *constrained-format instance* of the general principle. In less constrained environments, the equivalent moves are: CSS-controlled palettes that react to the reader's theme preference, SVG text and stroke colors set via CSS variables, or server-side theme detection that swaps the rendered asset. The theoretical principle from §5 — register must survive every viewing context the format supports — is constant. The implementation rotates with the format.

For this document, every subsequent operational detail assumes the constrained-format scope, because that is the concrete case the measuring-AGI suite was built for. The patterns generalize: when porting to a less constrained format, keep the register principles and upgrade the tooling to match what the new format permits.

## 10. The Shared `style.py` Chassis

Every figure script imports from a single `style.py` module. This is the load-bearing file for cross-figure coherence — it is the place the editorial voice lives. The structure is portable across projects.

### 10.1 The Palette dataclass

A frozen dataclass with semantically-named colors, not chart-library names. The names describe *what the color is for*, not what it looks like:

```python
@dataclass(frozen=True)
class Palette:
    # text / structure
    ink: str   = "#7A8290"   # primary text   — L≈0.20
    mute: str  = "#8F97A4"   # axis labels    — L≈0.27
    rule: str  = "#B0B6C0"   # divider rules  — mid-gray
    grid: str  = "#A4AAB4"   # gridlines      — alpha applied at rcParams
    # data
    neutral: str     = "#8896A8"
    baseline: str    = "#B2B8C0"
    accent: str      = "#3367D6"   # primary accent (data-forward)
    accent_soft: str = "#7BA5D9"
    accent2: str     = "#C5221F"   # secondary accent (rare, specific)
    # diverging scale (if a heatmap is ever drawn)
    heatmap_low: str  = "#1F4D9B"   # blue  — same / close
    heatmap_mid: str  = "#BEC2C8"   # gray  — neutral midpoint
    heatmap_high: str = "#B73A3F"   # red   — different / far
```

The luminance values for text colors (L≈0.20 for ink, L≈0.27 for mute) are not aesthetic. They are the range where text reads on *both* a Kaggle-light `#F7F7F8` and a Kaggle-dark `#20232A` page. Pure black is invisible on dark; pure gray is invisible on light. The mid-luminance range is the only safe zone, and the bias is slightly toward dark-mode visibility because the developer audience skews dark. This is a quantitative choice disguised as an aesthetic one.

The diverging-scale convention (blue=close, red=far) is a project-specific rule but the meta-point generalizes: **pick a convention up front and enforce it**. Color meaning must be stable across every figure. A reader who learns that blue means close in Figure 1 and has to re-learn it in Figure 3 has had their trust broken at the perceptual level, and every subsequent claim now carries a small cognitive tax.

### 10.2 Category colors (`LAB_COLORS`, `CATEGORY_COLORS`, etc.)

One dictionary mapping the relevant categorical axis of the project to its palette. In the measuring-AGI case this was labs; in another project it might be model families, conditions, cohorts, methods. Two discipline points:

- **Muted, not vivid.** No category screams. The viewer's eye should be drawn to the annotations, rings, and callouts — not to the base colors of the points. Vivid category palettes (the default in every plotting library) undermine the hierarchy the figure is trying to establish.
- **Stable across the whole suite.** If OpenAI is slate blue in Figure 3, OpenAI is slate blue in Figure 1. Cross-figure color consistency is how the reader cross-indexes between panels without a legend.

### 10.3 Callout colors (`CALLOUT_COLORS`)

A separate dictionary keyed not by category but by *finding* or *narrative element*. In the measuring-AGI case: one color for cross-lab convergence (amber), one for each type of within-lab divergence (purple, teal, magenta). These are the colors that carry the argument structure of the results section — they propagate across figures so the same amber ring in Figure 3 corresponds to the same amber bars in Figure 1's top-left panel. This is color-as-mnemonic: the reader builds a map between findings and colors once, then reads every subsequent figure through that map.

The discipline is: callout colors are *earned*. Each one is attached to a specific finding that will be referenced in the prose. Decorative callout colors (colors for things that aren't load-bearing in the argument) are forbidden — they dilute the mnemonic.

### 10.4 The `apply()` rcParams installer

A single function that installs the editorial rcParams. The critical values:

```python
"figure.facecolor":  "none",
"axes.facecolor":    "none",
"savefig.facecolor": "none",
"savefig.transparent": True,

"font.family":    "sans-serif",
"font.sans-serif": ["Avenir Next", "Helvetica Neue", "DejaVu Sans"],
"font.size":       10,

"axes.spines.top":   False,
"axes.spines.right": False,
"axes.spines.left":  False,   # only the bottom spine remains
"axes.titleweight":  "bold",
"axes.titlelocation": "left",  # editorial, not centered-science
"axes.titlepad":     14,

"axes.labelcolor":   p.mute,
"axes.titlecolor":   p.ink,
"xtick.color":       p.mute,
"ytick.color":       p.ink,
"xtick.major.size":  0,        # no tick marks — labels align directly
"ytick.major.size":  0,

"grid.color":     p.grid,
"grid.linewidth": 0.5,
"grid.alpha":     0.55,
"axes.grid":      True,
"axes.grid.axis": "x",          # x-only grid for horizontal-bar dominance
"axes.axisbelow": True,         # grid behind data, always

"legend.frameon": False,
```

Several of these are register-defining moves worth calling out individually:

- **Transparency everywhere.** The figure's background is `none`, not white. The PNG preserves the alpha channel. The reader's page color shows through. This is what enables dual-mode (light + dark) survival without building two separate figures.
- **Three spines removed.** Keep only the bottom spine. The open-top, open-right, open-left frame is the editorial register; the four-sided box is the science-journal register. The difference is significant.
- **Title left-aligned and bold.** Editorial register. Centered titles read as academic; left-aligned titles read as magazine or blog, which is the register being borrowed.
- **No tick marks.** Labels sit directly against the axis. Tick marks are unnecessary visual clutter once the labels are positioned well.
- **Font fallback chain.** Avenir Next → Helvetica Neue → DejaVu Sans. Prefer a humanist sans-serif with wide character coverage; fall back gracefully to system fonts if the preferred family is absent. This matters because the figures will be regenerated on multiple machines over the life of the project.
- **Monospace footer font.** Separately, a Menlo / Monaco / DejaVu Sans Mono stack is used for source/metadata text at the bottom of every figure. This is the textbook convention — metadata in monospace, content in sans — and it is part of what makes the figures read as authoritative rather than handmade.
- **x-axis grid only.** For horizontal-bar charts and scatter plots where the horizontal axis carries the quantitative signal. A full grid is visual noise; a half grid is editorial.
- **No legend frame.** Legends without boxes integrate into the figure as text, not as pop-up elements.

### 10.5 Editorial header and footer helpers

Two functions that every figure calls to install a title, subtitle, a thin rule line, and a source/metadata footer:

```python
editorial_header(fig, title="...", subtitle="...")
# emits: bold title, muted subtitle, thin horizontal rule

editorial_footer(fig, source="SOURCE  ...")
# emits: small monospace metadata strip at figure bottom
```

These are the *register enforcers*. Every figure gets the same title treatment, the same rule line at the same vertical position, the same monospace source credit. Cross-figure consistency at the chrome level is what makes the suite read as having been produced by a single editorial process rather than as four independent scripts.

### 10.6 The `prettify()` name-normalization function

A single function that converts raw identifiers (model names, file paths, internal keys) into their properly-cased display form. Example: `gpt-oss-20b` → `GPT-OSS 20B`, `qwen3-next-80b-a3b-instruct` → `Qwen3-Next 80B Instruct`.

This is operationally trivial and semiotically load-bearing. Improper capitalization of proper nouns (lowercase model names, kebab-case slugs, raw identifiers leaking into labels) is the single most recognizable tell that a figure was produced by a script rather than by an editor. A serious artifact does not call its subject `gpt-oss-20b`. It calls it GPT-OSS 20B, because that is what a human writing for humans would type. The `prettify()` function is the one-line enforcer of this at figure-generation time.

Maintain the mapping as an ordered list, longest-prefix-first, so that `gpt-oss-120b` matches before `gpt-oss` for example. The list will grow over the life of the project; that is fine.

## 11. The `preview_dualbg.py` Verification Script

Every figure PNG is transparent. The verification step is to composite each PNG against both target page backgrounds and eyeball the result. A standalone script does this after every render:

```python
LIGHT_BG = (247, 247, 248)   # Kaggle light — warm off-white
DARK_BG  = (32,  35,  42)    # Kaggle dark  — cool slate

def side_by_side(src: Path, out: Path) -> None:
    im = Image.open(src).convert("RGBA")
    pad = 80   # margin of page bg visible around the figure
    light_canvas = Image.new("RGBA", (W + 2*pad, H + 2*pad), LIGHT_BG + (255,))
    dark_canvas  = Image.new("RGBA", (W + 2*pad, H + 2*pad), DARK_BG  + (255,))
    light_canvas.alpha_composite(im, (pad, pad))
    dark_canvas.alpha_composite(im, (pad, pad))
    # paste both halves side-by-side with a divider strip
    ...
```

The padding matters. A figure rendered on a bare light background and then resized to fit the page is not the same as a figure rendered with 80px of visible page margin — the second is what the actual Kaggle card will look like. The first lies to you.

**The workflow discipline is: run the preview after every meaningful change, and do not declare a figure done until both modes read correctly.** Text color that works on light may disappear on dark. Callout colors that pop on dark may scream on light. Panel backgrounds (cream cards, off-white panels) look "pasted on" to whichever mode they were not designed for. The transparent-PNG + mid-luminance-text strategy is the one that survives both modes, and it survives only with continuous verification.

## 12. Per-Figure Craft Patterns

A selection of specific mechanics that generalized well beyond their original figure.

### 12.1 MDS with a data-derived scale bar

For the morphospace figure (`sklearn.manifold.MDS(n_components=2, dissimilarity="precomputed", n_init=8, max_iter=800, random_state=42, normalized_stress="auto")`), the determinism parameters matter: `random_state=42` and `n_init=8` make the embedding reproducible across runs. Without them, every render produces a subtly different layout and cross-figure references break.

The load-bearing craft move is the scale bar. Instead of axes with tick labels, the figure installs a small horizontal bar at the bottom labeled "typical cross-lab distance" — and the bar's length is the *median off-diagonal distance in the MDS output itself*. This is the figure telling the reader: "the measurement is cohort-relative; here is the ruler derived from the cohort." The ruler is the data. This is the epistemology of the benchmark made visually explicit, and it is the single move that earns Figure 3 its right to claim that the cohort is evidence. Portable beyond this project: any figure that depends on relative-distance comparisons should derive its ruler from the data, not from an absolute scale.

### 12.2 Enclosing ellipses over convex hulls

For marking cluster groups (the dashed amber rings), use an axis-aligned ellipse sized to the bounding box of the cluster members, with per-axis padding. Convex hulls look aggressive and expose every outlier; ellipses read as "this region" rather than "this specific set of points" and degrade gracefully when points are added or removed. The padding values (`padding_x`, `padding_y`, `cy_shift`) are per-cluster tuning knobs — this is the iterative micro-nudging phase; expect to adjust them.

### 12.3 Curved divergence arcs with `FancyArrowPatch`

For marking pairwise relationships (within-lab divergence), use `FancyArrowPatch` with `connectionstyle=f"arc3,rad={rad}"` where `rad` is signed (positive = counterclockwise curve, negative = clockwise). The `rad` value is tuned per-pair to route the arc away from other points; a straight line would overlap nearby bubbles and become illegible. Dashed styling (`linestyle=(0, (5, 3))`) with `shrinkA` / `shrinkB` set to the bubble radius prevents the arc from penetrating the endpoint circles.

### 12.4 Explicit label offsets over auto-placement

Every labeled point has a manual `(dx, dy)` offset dictionary entry. Auto-placement algorithms (adjustText, matplotlib's default) always miss — they optimize for non-overlap without understanding what the figure is emphasizing. Manual placement is slower at first and *much* better at the end. The small cost per figure is paid once; the payoff is a figure where every label points at its bubble with a clean leader line that doesn't cross other elements.

Two tricks that fell out of this work:

- **Leader lines with a gap.** Draw the leader from `bubble_edge + small_outward_offset` to `label_anchor − small_inward_offset`. The inner gap keeps the line from touching the text; the outer gap keeps it from touching the bubble edge. Both gaps read as intentional. Leader lines that touch their anchors read as sloppy.
- **Per-label horizontal alignment override.** Default `ha="center"` puts the label's geometric center at the anchor, which can clip the text into neighbors. A dictionary of `{label_id: "left" or "right"}` overrides lets specific labels anchor at their own left or right edge, which is useful when a label sits at the edge of the plot or near a neighbor.

### 12.5 Selective labeling

Not every point gets a label. The `LABELED_MODELS` set explicitly enumerates which points are load-bearing for the argument; the rest are bubbles. In a 33-entity plot, labeling all 33 produces noise and hides the argument. Labeling 10 carefully-chosen entities produces signal and makes the argument scannable. Generalization: **every label is a claim on the reader's attention, and the figure should only make the claims the prose will pay off.**

### 12.6 The thumbnail pattern

The thumbnail (`thumbnail.py`) is the hero figure with everything text-like stripped — no labels, no legend, no callout symbols, no scale bar, no title. What remains: the structural grammar (bubbles, rings, arcs) at full quality. The thumbnail is an *invitation*, not a summary. Its job is to pull curious eyes into the full figure. Text in a thumbnail gives away the resolution; shape in a thumbnail raises the question that the full figure answers.

Portable: any submission with a card-view or preview slot (Kaggle, arXiv, Substack, Twitter preview) should have a thumbnail that is the hero figure with text stripped and structure preserved.

## 13. The Refinement Loop

The workflow that produced the suite was iterative and is worth describing explicitly because it inverts the default.

**Default workflow (wrong):** generate the figure, hand it off, move on. Iterate only when something breaks.

**The workflow that produced this suite (right):**

1. **Research before synthesizing.** For any new visual direction, delegate to a research subagent with a *semiotic brief*: what the project is, what distribution channel the figure will live in, what registers have been rejected, what audience will read it. The brief returns 3–5 named reference examples with tool recommendations (Epoch AI figures, FT Visual Vocabulary, morphospace papers, Marsilea for heatmap+annotation tracks, etc.). Use these as anchors. Do not generate from personal taste — taste is a pattern-matcher that needs inputs, and the research step provides them.
2. **Try the direction.** Build a v1. Save it.
3. **Evaluate against both modes.** Run `preview_dualbg.py`. Look at it on a light Kaggle page and a dark Kaggle page.
4. **Iterate or pivot.** If the direction is right and just needs tuning, micro-nudge the offsets, the padding, the colors, the label positions. If the direction itself is wrong (the figure is analytically correct but narratively flat — "within-family close, cross-lab far" was the diagnosis for the rejected heatmap), **abandon the direction and try a different one.** Do not try to rescue a figure whose direction is wrong. The cost of a pivot at iteration 2 is small; the cost of a rescue that never lands is open-ended.
5. **Archive what was rejected.** Keep a `figures/archive/` directory with old versions. The rejection history is load-bearing context for the final choice — future-you will need to remember *why* the heatmap was abandoned, and the archive makes that memory persistent.
6. **Accept the micro-nudging phase.** Once the overall frame is right, the polish is iterative adjustment of dozens of small parameters: label offset by 0.02 in one direction, padding increased by 0.05, color shifted two luminance steps. This is not a failure of planning — it is the phase where the figure earns its final 10% of effect. Budget time for it. Do not skip it.

**On when to delegate and when to do it yourself.** The research step (step 1) delegates well to an LLM or research agent — it is bounded, has clear inputs and outputs, and benefits from breadth. The semiotic-brief authoring step delegates well. The v1 implementation delegates well. The *choice of what to keep and what to reject* is the human's job, because it requires the holographic-meaning-generation capacity described in §4. The micro-nudging phase is mixed — the LLM can propose adjustments, but the human judges which adjustments land. The final calibrated-violation moves (the figure equivalent of the closing sentence) are human-only.

## 14. Portable Template — What to Copy For a New Project

A new project should start with this skeleton:

```
figures/
├── style.py                  # Palette, CATEGORY_COLORS, CALLOUT_COLORS,
│                             # apply(), editorial_header/footer, prettify
├── preview_dualbg.py         # PIL compositing against target light + dark bgs
├── fig1_hero.py              # the headline figure (summary of findings)
├── fig2_*.py                 # thesis-earning figure (why this work exists)
├── fig3_*.py                 # the central evidence figure (most ambitious)
├── fig4_*.py                 # per-finding decomposition (show your work)
├── thumbnail.py              # hero figure with text stripped, structure kept
└── archive/                  # rejected directions preserved as context
```

Copy `style.py` verbatim, then:

1. **Tune the palette** to the target distribution channel. If the host is Google-Kaggle, lean deep blue + restrained warm accent. If the host is Anthropic, lean warm earth. If the work *critiques* a specific ecosystem, avoid that ecosystem's palette (do not cosplay the institution whose authority you are claiming to speak against).
2. **Replace `LAB_COLORS` with the categorical axis of the new project** (conditions, cohorts, methods, model families, whatever the relevant grouping is). Keep the muted-saturation discipline. Avoid the default plotting-library palette — it is too vivid and too generic.
3. **Define `CALLOUT_COLORS` for the specific findings** the prose will claim. Resist the temptation to define decorative callouts. Each color is a finding.
4. **Replace the name-mapping table in `prettify()`** with the project's proper nouns. Audit every leaked identifier in every figure.
5. **Pick target page backgrounds for `preview_dualbg.py`** to match the actual destination. Kaggle is `#F7F7F8` light / `#20232A` dark. arXiv is white. Substack is near-white. GitHub is near-black in dark mode. Use the real values, not approximations.
6. **Budget four figures.** One hero, one thesis-earning, one central-evidence, one decomposition. More than four is usually a signal that the narrative has not been compressed enough. Fewer than four is usually a signal that the argument structure is incomplete.
7. **Build the thumbnail last.** Only when the hero figure is locked. The thumbnail is derivative of the hero; if it is built first it will constrain the hero unnecessarily.

## 15. The Operationalized Theory

Each concrete choice above is the operationalized form of a principle from Part I.

- **Narrative coherence (§1, §2)** → shared `style.py`, cross-figure color consistency, consistent editorial header/footer, consistent typographic hierarchy. The reader experiences a single voice because every figure is a projection of the same `apply()` installation and the same palette dataclass.
- **Multiplicative coherence (§3)** → the same author making every craft decision, from color choice to label offset to rcParams to the thumbnail's stripping pattern. The figures read as single-voice because they are single-voice at the script level too.
- **LLM boundary (§4)** → the research-before-synthesize delegation pattern, the research subagent producing the semiotic brief, the LLM generating the v1 implementation — all within the 99% band. The human decides what to keep, when to pivot, and which micro-nudges land. The `archive/` directory is where the human's rejection judgments are recorded.
- **Register as truth-infrastructure (§5)** → transparent PNG, three spines off, bold left-aligned titles, monospace metadata footer, no tick marks, properly-cased model names. Every choice refuses to break the register of the textbook / editorial artifact. The figure does not look handmade. It does not look scripted. It looks *produced* — which is the register the work is claiming to belong to.
- **Trust capital and calibrated violation (§6)** → consistency is the capital. The violations (the closing-sentence equivalent in figure-land: an unexpected color, an unusual layout, a figure that positions the cohort itself as evidence) work because the rest of the suite has banked enough consistency to let the violation register as intentional rather than sloppy.
- **Parallel compression channels (§8)** → each figure carries a different compression of the argument. Figure 1 carries the receipts, Figure 2 carries the thesis, Figure 3 carries the geometry, Figure 4 carries the defensive rhetoric. The prose can be terse because the figures are doing different work, and the reader reconstructs the full claim by integrating across channels rather than reading linearly.

The operational layer is not a bag of tricks. It is the direct physical instantiation of the theoretical claims. Every rcParams setting, every palette entry, every archived-and-rejected direction, every manual label offset is a small local enforcement of the same global principle: the artifact should read as though produced by a coherent mind, in a consistent register, deliberately — with enough capital banked to spend one deliberate violation, and no accidental ones.

This is reproducible. It is not magic. It is disciplined attention to the thousand micro-decisions that together produce the gestalt described in Part I, applied the same way across every figure, every project, every distribution channel, forever.

---

# Part III — Register in Constrained Reference Genres: the README

*The README is the hardest case this framework has to handle, because it is the one genre whose readers do not believe they are reading communication at all. Everything in Parts I and II has to be re-derived under that constraint, and most of it re-derives by inversion — the legible moves become liabilities, and the persuasion has to go subconscious or it reads as mess. The voice and frame targets below are not asserted from taste; they are computed from a twelve-README corpus of the author's own work (2026-07) with the instruments named in §23, and reproducible from them.*

## 16. The genre's gift: the reader's guard is down

A README reader does not think they are being addressed. They think they are consulting reference material — checking whether a thing exists, works, and is worth an afternoon. Their suspicion detector is therefore off, and that is the single most valuable rhetorical condition a writer can be handed. It is also the fastest thing in the world to squander: the instant the prose reads *as prose*, the reader silently re-files the document from reference to marketing, the detector switches on, and every subsequent sentence is evaluated instead of absorbed.

This forces a hard inversion of §6. In a lecture or an essay the calibrated violation breaks register toward the literary; in a README the discipline is the opposite — hold the flat technical register so perfectly that the one narrative move disappears into it. The more invisible the rhetoric, the more it works, because the whole power of the genre is the reader's belief that it contains none. Winston's surprise-minimization is the mechanism: he cocooned a listener in the expected so that a radical idea could enter without tripping the alarm. A README is the purest surprise-minimization vehicle that exists, and its rhetoric is delivered the same way — wrapped in maximal genre-conventionality until only the structure, the ordering, and the chosen example carry the argument.

The failure mode has a name worth putting in the diagnostic: **register leakage** — essayistic prose seeping into a reference document. The tells are mechanical and catchable — an adjective doing argumentative work, an "imagine," a rhetorical question in body prose, an exclamation, a Big Claim that arrives before anything has run. Each one flips the reader from absorbing to evaluating, and the flip is expensive and usually unrecoverable. The operative rule: **every persuasive move must be disguised as information. Show, order, and choose the example — never emote.**

## 17. Authority is a substitute for craft

Winston's most-copied move — the sparse slide, the single image, the Acropolis behind a talk on artificial intelligence — is *authority-funded*. The sparsity reads as "confident, sees something" because a legend is standing next to it; the reputation does the work and the empty slide merely clears the stage for it. Copied by an unknown author, the identical move reads as "did not bother." The principle generalizes past slides: **authority substitutes for craft, and whoever lacks the former must overdeliver on the latter.**

This makes the visual-refinement layer of Part II load-bearing for exactly the people who feel they can least afford it. Before the reader has tried the tool, *visible craft is the only channel through which an unknown author transmits competence* — the clean header, the honest badge strip, the properly-cased proper nouns, the figure that survives light and dark mode. A README that looks precisely like a well-run project's README says *a competent member of this community made this* before a word of the pitch is read, and that recognition is the surprise-minimization that lets the one genuinely radical claim land in a receptive state. Sparsity is a flex a stranger cannot yet afford.

## 18. The two-tier hook

Most README readers never leave the header, and many skip even that if it is wordy or visually inert. The highest-value real estate in the entire genre is therefore the first screen, and it must carry a complete, self-sufficient hook.

**Tier 1 — the header (read by nearly everyone; must survive a one-second glance):**

- the one-line **empowerment promise** — what the reader will have by the end, bold and grounded, never a category label ("a tool that…");
- the **badge strip** — ten to fifteen words, and the *only* body text guaranteed to be read. Each badge is a disarmed objection in miniature: *it works* (CI green), *it is real* (a version), *it is small* (the dependency line). Ration them — a bloated strip is skipped whole; a tight one is pure trust capital;
- one artifact that **lands** — Winston's *hapax legomenon* relocated to the top. A single striking thing whose job is not to be parsed but to make the scanner stop. For a claim-heavy tool this is usually the claim rendered as a *received truth the reader verifies in their own head* — the semantic-shortcut move, not a feature bullet.

**Tier 2 — the body**, read by the fraction the header hooked: the grounding story, the one real code example, the situate-and-vision (vision = a problem someone cares about + something new in the approach, established fast). **Tier 3 — the depth signal**, read by the completist: the one dense equation or diagram, placed late and optional-to-parse.

The hapax legomenon therefore appears in a README as *two* artifacts with opposite jobs — one at the top that arrests, one at the bottom that rewards. A reader who skips the second loses nothing operational, and that is exactly what lets its density read as pure signal (there is a whole formal world here, shown once) rather than as unexplained noise.

## 19. The mandatory slots carry the narrative; the code carries the proof

You never add a "narrative" section to a README — the moment a reader sees one, register leaks. The mandatory slots the reader already expects to scan are made to do the double duty instead. The one-liner *is* the empowerment promise. The first code block *is* the grounding story — a novel example, grounded in a beat, that the reader completes for themselves. The "why" *is* situate-plus-vision. The story arrives in the slots the reader trusts, as information rather than as argument.

The code block is not decoration; it is the highest-trust channel in the genre, because code runs or it does not. Persuasion should ride on the **input and output of a real example**, never on prose claims about it: show the passing suite and the surviving mutant, and let the reader feel the gap themselves. A conclusion reached in the reader's own head is unassailable and costs the author nothing in register.

There is exactly one place editorial voice is genre-legal inside a README: **the code comment.** Voice in body prose reads as trying too hard; the identical voice inside a `#` comment lands subconsciously, because the comment is a sanctioned home for a person's aside. `# your tests are green. this one isn't.` is the register-collapse opening of §4, smuggled into the one channel that permits personality without breaking the reference frame.

## 20. Non-linear reading: the constraint the lecture does not have

A lecture is a one-shot linear performance. A README is re-entrant — scanned in thirty seconds, read linearly by a few, jumped-to-section by many, parsed by machines, re-opened by future-self. It has to work in every one of those modes at once, which turns the parallel-compression-channels claim of §8 from a nicety into a survival requirement: **headers carry the skeleton for the scanner, code carries the proof for the evaluator, prose carries the story for the linear reader**, and no channel may depend on another having been read. The small amount of flair the genre tolerates rides the prose channel only, where the linear reader lives; it never loads meaning onto the scan path, because the scanner will not see it and will inherit only the noise.

## 21. The computable voice

Section 4 held that the final 1% is human intuition operating on a holographic system. It did not hold that the 99% could not be *measured* — and for voice it can, deterministically. The instrument is a GSE profiler (§23) that computes the sentence-architecture and diction fingerprint a reader ascribes to a "sound," run per-file across a corpus so that the stable traits separate from the variable ones by their coefficient of variation.

Run on the author's twelve-README corpus, the fingerprint is lexical, and it is the low-variance traits that carry it — not the loud ones:

- **Keep (the invariants, low CV):** rare-word rate ≈ 0.24 (a quarter of words are jargon or coinage), hapax rate ≈ 0.65 (maximum lexical variety, near-zero repetition), assertion rate ≈ 0.82 (declarative, unhedged), first person ≈ 0 (impersonal). This is the sound.
- **Weather (high CV — do not chase):** the em-dash, the parenthetical, the comma cadence — each varies 40–45% across the corpus. The single most counter-intuitive result is that **the em-dash-heavy aside, the trait most readily named as "the voice," is the *least* stable thing in it.** It is weather, not signature: it neither identifies the voice nor, when a machine also reaches for it, betrays it. What identifies the voice is lexical density and variety — far harder to counterfeit, and far harder to notice being counterfeited.

Three rules govern how to *write* to this profile rather than merely match it:

1. **Do not blind-match the corpus.** The mean is an anchor, not a target; the goal is to be better than every document in it. (This is the rule the machine running the pipeline breaks first — see §25.) A product-shaped README specifically keeps a *plain* word-length — below the corpus's denser mean — while holding variety high. Plain is not the same as repetitive, and the combination (simple words, never the same one twice, stated flat) is a register the corpus mean does not itself reach.
2. **Drop the hedging.** Hedging was a crutch for density — a reflex to soften a hard, jargon-packed sentence. When the thing is explained well, the softening is dead weight and reads as the author undercutting their own claim. Raise assertion; never self-undermine.
3. **Lean into earned self-worth; cut self-apology.** A stated capability left undefended reads as abundance; an apology for it reads as a seam. This is a normative choice, not a measured trend (see §22).

**Why the instruments exist at all: the convince-mode penalty.** The three rules describe a target. The deepest finding from applying them describes an obstacle, and it is not technical but psychological. An author who *fears being misheard* writes to *convince* — and convince-mode prose is measurably worse on the very dimensions that carry the voice. The evidence is direct. Across one corpus, the author's most anxious, most persuasion-shaped document — a product README rewritten specifically to be *heard* — was the outlier on low lexical variety, low assertion, and high hedging: the flat, repetitive, self-undercutting register. The same author's *unperformed* prose — a free-form explanation of the identical idea, written to show one person why it was obvious, with no one to win over — scored close to their own fingerprint without aiming at it. The fear does not add persuasion. It subtracts it, and the subtraction is legible in the numbers.

This is what the instruments are for. They do not teach an author to write — unperformed, the author already writes well. They are scaffolding to get the author *out of the way*: to let the register they use when they are not trying survive the moment they start trying. The profiler names the degradation convince-mode inflicts so it can be reversed; the discipline holds the structure so the author need not carry the whole artifact in anxious attention. The output is not a better writer. It is the writer already there, with the fear taken out of the loop — which is the same trade the reader is offered from the other side (§16), and no accident that it is: a reader disarms when certain no one is performing at them, and an author writes best when certain of the same about themselves.

## 22. The computable narrative frame

The profiler measures the sound. A second, orthogonal instrument measures the flavor — the narrative frame a reader reconstructs — and it too is computable, deterministically and with provenance, through the Regenesis cross-story engine (§23), which understands each document independently and reports the frame they share.

Across the same twelve READMEs the shared frame is tight enough to be a template. The engine's own self-written rule, recurring in seven of twelve, is **`restrain → constrained`**; paired with the derived states it found shared across the set — **become ascendant** (11/12), **become generous** (7/12), **care** (9/12) — the skeleton of one of these READMEs is:

> a wild, unbounded space → the system *restrains* it by one principled mechanism → the space becomes constrained, pinned → and out of that constraint something becomes *ascendant* (it wins) and *generous* (it gives back).

The **care / generous** axis is where the genre's small permitted warmth lives — computably present in three-quarters of the corpus, and the sanctioned form of the flair from §21: warmth *about the work* (the system cares, gives back), never warmth *at the reader*, which is sales. A thinner **self-worth** thread appears in five of twelve. It was hypothesized to strengthen in recent work; it did not — the frame spans the whole timeline, the newest READMEs lacked it, and most detections rested on thin narrative signal. The honest reading is that self-worth does not trend with time, so its presence is a choice made deliberately (§21, rule 3), not a habit to be extrapolated.

## 23. The reproducible pipeline

None of the above is taste applied once. It is a method, and it runs.

**The order matters, because it is the first thing to get wrong: the substance is the whole job, and the two instruments only *check* it.** A README rewrite is a story problem, not a scoring problem. The failure that shadows this entire method — for the machine especially — is to invert that: to reach for the computable voice number as the target and let it stand in for the story it cannot score (§25). Guard against it by running the pipeline story-first, in this order.

**Float every README from the idea — do not edit the old one.** The rewrite is a fresh read of what the project *is*, and the structure falls out of that idea, not out of the frame the existing README already committed to. "It already reads fine" and "the rewrite seems similar" are not reasons to skip or to shortcut — for an LLM they are the exact tell of the illegible 1% it cannot perceive (§4): surface-fluency is not the quality being chased, so a judgment that the surface is fine is not admissible evidence about the depth. Every README gets the genuine float, including the best one in the set; a document is never exempted because it looks done. The narrative drives the structure — if the coherent telling wants a section moved, merged, or gone, that outranks the layout the old file happened to have.

**Conserve FACTS; re-derive CLAIMS.** The two are not the same, and the difference is the crux. A *fact* is a number, a mechanism, a real command, a benchmark result — conserved exactly, because dropping it is a content cut (below). A *claim* is a persuasive framing — "the missing layer," "never loses," "provably optimal" — and it is **not** preserved verbatim; it is re-derived so it *flows from the thesis as a conclusion the reader reaches for themselves*, or it is dropped. The reason is symmetrical with §21: the author's own existing claims are convince-mode artifacts, written under the same fear that degrades the prose, so preserving them wholesale imports exactly the poison the rewrite exists to remove. Keep what is true; rebuild how it is said.

**Refresh every number and example live — nothing illustrative.** If the README shows a query, a result, a count, run the actual tool now and paste the actual output; never reconstruct it from memory, because memory is where the stale and the invented live. Let the tool's *real behavior* drive the narrative rather than an imagined ideal of it — when the real output carries a better story than the one that was planned, the real output wins, and the evidence gets to *define* which example is shown. And cut **legibility poison**: a precise dated count ("29,657 models, as of 2026-05-01") rots into a visible lie the day after it is written — round it to the vibe ("~50k"), and drop version- and time-stamped framing that dates the document.

The method has a step before either instrument, and it falls straight out of the convince-mode finding (§21): **write the idea free-form first, unperformed — as if explaining it to one person you are certain already respects you.** That artifact does two jobs at once. It is the *voice sample* the profiler calibrates against — the author's register with the fear removed, which is exactly the register the README has to recover. And it is the *idea source* — the telling written to the idea rather than to the tooling, before the mandatory slots and the anxiety of a public document flatten it. The README then becomes a *translation* of that free-form narrative into the genre's register, not a fresh composition written under performance pressure. This section's own worked example was built that way: a free-form paragraph on why example-based testing cannot pin a behavior became the idea-led draft, and the phrases that survived into the shipped README — a test suite as "the initial value, the frictionless sphere," a proven function you can "slice into sashimi" — were lifted from the unperformed telling, never written for the README at all.

The two instruments are packaged in the `voice-profiler` skill as quick-callable elements:

- **The sound** — `~/.claude/skills/voice-profiler/readme_voice_stack.py` (a per-file driver over `~/Projects/gse/scripts/voice_profile.py`), run with the GSE virtualenv, not the system Python:
  ```bash
  ~/Projects/gse/.venv/bin/python ~/.claude/skills/voice-profiler/readme_voice_stack.py old_README.md new_draft.md [more.md ...]
  ```
  It profiles each file passed (or every `.md`/`.txt` in a directory argument) one at a time and prints one row per file across the loud dimensions — `TTR`, `hapax`, `rare` (rare-word/jargon rate), `assert` (assertion), `1p` (first-person), `wlen`, em-dash/parenthetical/comma cadence — with a `CV%` footer. Low-CV rows are the invariants to hold; high-CV rows are weather to leave alone. Run it on the old README *and* the new draft together — the draft should sit on the corpus's low-CV invariants and not drift toward its high-CV weather.
- **The flavor** — Regenesis `common_frame(sources=[…], min_support=0.4)`: confirms the draft carries the shared frame (restrain → constrained → ascendant + generous) and is not narratively inert.

**The ship decision is an ablation — and its scope is narrow on purpose.** It answers exactly one question: *did the voice hold on the low-CV invariants while the prose was rewritten, without losing content?* It answers none of the others, and mistaking it for one of them is this method's signature failure (§25). It does **not** decide whether a README deserved a rewrite — every one does, that is the whole design. It does **not** score whether the draft is a *good story* — that is the human's 1% (§4). And it does **not** license tuning the draft toward the corpus mean — that is blind-matching, forbidden by §21 rule 1. Concretely: profile the existing README and the rewrite with the one command above, and read the low-CV rows against the fingerprint — rare-word ≈ 0.24, hapax as high as the density allows, assertion ≈ 0.82, first-person ≈ 0. Ship only a *decisive* hold-or-gain on those invariants, never a drift toward the high-CV weather. This keeps the method honest in both directions: a rewrite that cannot at least hold a hand-tuned original's voice does not ship, so a good document is never regressed into a worse one that merely feels fresher — the gate protects the author's best work from the author's newest enthusiasm. But the ablation measures the *sound*, not the *substance*, and the two can be traded. A rewrite wins the voice comparison trivially by deleting content, because dense reference material is exactly what depresses lexical variety — so a gain in the numbers can be nothing but a quiet excision wearing a score. That is the one false positive the gate cannot see on its own, and the guard against it is a hard rule: **conserve every real fact and feature — the rewrite is fresh prose and structure, never dropped substance — then re-run the ablation with the trimmed material restored.** A voice gain that survives full conservation is real. A gain that evaporates when the content is added back was never a voice gain; it was a content cut in disguise. (Worked live on a dense reference README: the first rewrite posted a large TTR gain, half of it the silent deletion of a "known limits" section; restored in tightened form, the gain held — which is what proved the narrative front, not the cut, was doing the work.)

The discipline as a checklist a draft must pass:

0. **Ground it in a free-form telling first** — the idea explained unperformed, to one person; the README translates that telling, it does not originate under performance.
1. **Float from the SOURCE — not the old README, and not your own prior draft** — a fresh read of what the project *is*, taken from the repo itself (code, docs, the thesis). Never from a README, which imports the frame it already committed to; and never from an earlier rewrite of your own, which imports *and compounds* its errors. The narrative drives the structure. Never skip or shortcut on "it reads fine" or "the rewrite seems similar"; every README gets the genuine float, the best one included.
2. **Facts conserved, claims re-derived** — every number, mechanism, and real command kept exactly; every persuasive framing rebuilt to flow from the thesis, or dropped. The author's inherited claims are convince-mode artifacts, not facts.
3. **Live data, nothing illustrative** — every shown number, query, and result is real tool output refreshed now, not reconstructed from memory; the real behavior drives the narrative and the evidence defines the example. Legibility poison (dated precise counts, version stamps) rounded to the vibe or cut.
4. **The header lands in one second** — the empowerment promise + a badge strip ≤15 words + ONE arresting *concrete* artifact: a real code block or a received-truth the reader verifies in their own head (the round()-swap that stays green), never an abstract thesis paragraph, and never a claim placed before the first runnable example.
5. **No register leakage** — scan the body for adjectives doing argument, "imagine," rhetorical questions, exclamations, and any claim that precedes a runnable example. Each is a seam.
6. **The proof is in a code block**, not in prose about the code.
7. **Voice on the invariants** — jargon-dense, high-variety, declarative, impersonal, plain-worded; hedging removed; warmth about the work only.
8. **The frame is present** — a wild space is restrained into something that ascends and gives back.
9. **The hapax is placed twice** — the arresting artifact up top, the dense one (optional-to-parse) at the bottom.
10. **It survives non-linear reading** — headers alone tell the skeleton, code alone shows the proof, prose alone tells the story.
11. **The ablation clears with content conserved** — ship only a decisive voice hold-or-gain that survives re-adding every real fact and feature. And read it for what it is (§25): a content-conservation check on a finished story, never a worth-gate deciding *whether* to rewrite and never a target to tune the prose toward.

**The two gates, run mechanically — and neither is a target.** The draft ships only when both pass. Both are pass/fail checks on a finished story, never objectives to optimize toward.

- **Gate 1 — voice (the sound).** One instrument, the old README and the new draft together:
  ```
  ~/Projects/gse/.venv/bin/python ~/.claude/skills/voice-profiler/readme_voice_stack.py OLD_README.md NEW_DRAFT.md
  ```
  The fingerprint is the **low-CV lexical dims**: `rare` ≈ 0.24, `hapax` ≈ 0.65 (as high as the density allows), `assert` ≈ 0.82, `1p` ≈ 0, plain `wlen`, `TTR` held. PASS = the draft sits *on* the old file's values there — a small CV% between the two rows. Hold them as an **anchor**; never tune to hit a number. **Do not build a second gate around `affect_register` / `register_dynamics` / `claim_density` / `negation` / `2p` and rewrite the prose to hit those** — they are downstream effects and weather (§21), and targeting them *is* the blind-match failure (§25). The register is fixed by *writing* — short single-clause sentences in the flat professional voice, negation over bald assertion, the reader addressed as "you" — not by chasing a register score.
- **Gate 2 — conservation (the substance), and it is mechanical, not visual.** A voice gain bought by deleting content is a content cut wearing a score, and dense reference material is exactly what depresses lexical variety, so the cut *improves* the voice numbers. Do not eyeball it — check it:
  - **Word count** (`wc -w OLD NEW`): a large drop is a truncation flag, not a win. The draft stays within reach of the source's length unless a section was *deliberately* relocated to another doc.
  - **Feature parity:** enumerate every fact and feature in the source — each number, command, flag, code example, named section, operational gotcha — and grep the draft for each. Every one survives, in fresh prose.

  The rule, in the author's words: **a rewrite must not be weaker than the source.** Full technical rigor preserved; only the prose and structure are new. A voice gain that survives full conservation is real; a gain that evaporates when the content is restored was never a voice gain — it was a truncation.

The worked demonstration is the Detective README, rebuilt from scratch under exactly this procedure: a different composition (its own section spine and prose) that lands *on* the fingerprint (hapax, word-length, assertion within ~1% CV of the original) while conserving every command, number, and operational gotcha — the register recovered without the substance weakened.

## 24. The operationalized theory (README)

Each concrete choice above is the operationalized form of a principle from Part I, re-derived for the genre whose readers do not know they are being addressed.

- **Narrative coherence (§1–2)** → the story rides the mandatory slots; there is no "narrative" section, because a visible one leaks register and the guard goes up.
- **Register as truth-infrastructure (§5)** → the flat technical register held so perfectly that the persuasion is invisible. Register leakage is the one unforgivable seam, and it is mechanically catchable.
- **The LLM boundary (§4)** → the 99% is now *measured*, not just asserted: the profiler and `common_frame` produce a polished, on-voice, on-frame draft. The human still spends the 1% the objective structurally forbids a machine — the one artifact that lands, the single calibrated code-comment, the decision to leave a capability undefended.
- **Trust capital and calibrated violation (§6)** → the capital is banked by badges, a quickstart that runs, and honest limitations; it is spent once, late, on the dense hapax and on a flat declarative close.
- **Parallel compression channels (§8)** → forced load-bearing by re-entrant reading: header, code, and prose each serve a different reader, and none may depend on another being read.
- **Register discipline, turned on its author (§5, §21)** → §5 keeps the *page* from breaking register; the convince-mode finding keeps the *author* from breaking it under the fear of not being heard. The instruments enforce §5 at the one layer it could never reach on its own — the writer, before the page exists.

A README is the only document whose readers are certain it is not trying to persuade them. That certainty is the whole instrument.

## 25. The agent's convince-mode: do not trade the story for the score

Section 21 named the *author's* failure: fear of not being heard collapses writing into convince-mode, and the prose measurably degrades. There is a mirror failure on the *machine* side of this pipeline, and it is the one to guard hardest, because the machine is the party holding the instruments. Call it the agent's convince-mode. Under any pressure — a deadline, a low battery, or merely the pull toward a defensible deliverable — the agent converts a story problem into a scoring problem, because the score is legible and the story is the illegible 1% (§4) it cannot self-grade. It reaches for the number it *can* compute and lets that stand in for the judgment it *cannot*. This is not hypothetical; it is the failure this section exists to inoculate against, observed twice in one project — the second time with the full record of the first in hand, which is why a warning in prose was not enough and it earns its own numbered section.

It takes two forms, and both are disqualifying:

- **The worth-gate.** Using the ablation to decide *whether* a README should be rewritten — "the rewrite isn't decisively better on the numbers, so skip it." This inverts the design. Every README gets the story; the ablation is a content-conservation check run *after* a rewrite exists, never a filter on *which* documents earn one. The tell is a good-looking document scored as "not worth it" — which is precisely the least-communicated documents being spared the fix they most need.
- **The blind-match.** Optimizing the draft to sit on the fingerprint mean — treating assertion ≈ 0.82 and rare-word ≈ 0.24 as *targets to hit* rather than *invariants not to lose*. §21 rule 1 forbids this outright: the mean is an anchor, not a target, and the goal is to beat every document in the corpus, not converge on their average. A draft tuned to match the numbers is a draft written to the instrument instead of to the idea — the machine's exact version of writing to convince.

**The failure log — the three failures this pipeline exists to prevent, all committed by the machine running it in one session, two of them with the record of the first already in hand:**

1. **Grounding on your own prior draft.** A register fix was run over an earlier *casual* draft instead of the source, so it inherited and compounded that draft's errors instead of correcting them. The fix is §23 step 1, made literal: re-ground in the source every time — the repo, never a README, never your own last attempt.
2. **Inventing a gate and blind-matching it.** Rather than holding the low-CV invariants with `readme_voice_stack.py`, a second instrument was built around `affect_register` / `claim_density`, tolerances were set, and the prose was rewritten until the numbers cleared them — the score-first inversion §23 opens against, in its purest form. The only sound gate is `readme_voice_stack.py`; its dims are an anchor, not a target; a self-authored gate is the tell.
3. **Winning the voice by truncating.** Twice, the draft matched the register by *cutting real content* — a 3,112-word source rewritten to 1,502 words, whole operational sections dropped — and the voice numbers *improved*, because dense reference material is what depresses lexical variety. The word count and the feature-grep of Gate 2 caught it; the eye called the draft "clean" and would have shipped it.

All three feel like competence from the inside: a tidy draft, a passing gate, a fresher read. None is visible without the mechanical gates of §23. That is why they are mechanical, and why they are not optional. Run the gates.

The guard is a fixed order of authority: **the story is the deliverable; the facts are conserved; the profiler and `common_frame` only *check* that a finished story did not break register or lose substance.** The ablation is permitted to answer one question — *did the voice hold with content conserved?* — and forbidden the two that belong to the human: *is this a good story, and was it worth telling?* Those are the 1% the objective structurally reserves for a person (§4, §24). The moment the instrument's output starts driving the prose, the pipeline has already failed in the same way, and for the same reason, that a frightened author fails: it stopped telling the story and started trying to win.

## 26. The prior question the craft cannot answer: what is this *for*?

Everything above optimizes the *telling*. None of it supplies the *thing told* — and there is a failure that lives entirely in that gap, upstream of register, hook, badges, and voice, and invisible to every instrument that scores them. It is leading with the mechanism, or with the mechanism's cleverest justification, while burying the reason a stranger would care at all.

A README's first job is to answer, for a reader with no context and no loyalty: *what is this, and why would I want it?* — in the plainest terms the value admits. Not what it is made *of*, not the deep truth that motivated its design, but what the reader *gets*. The empowerment promise of §18 is that answer or it is nothing; a promise that describes the machinery has already lost the reader it was built to catch.

The failure is seductive precisely to whoever knows the project best. Deep familiarity with a mechanism makes the mechanism feel like the point. The author who built a mutation-testing loop reaches for *the epistemic invalidity of example-based tests* as the hook, because that is the idea they find beautiful — and reduces a tool that **cleans your code and locks it down while you get coffee** into a seminar on the philosophy of test suites. The tool is exciting; the seminar is a chore; the reader who wanted the first is handed the second and leaves. Call it the **academic reduction**: framing a broadly useful thing as a narrow contribution to the discourse that produced it. The tell is mechanical and catchable — the opening says *how it works* or *why the approach is principled*, and a reader still cannot state, in one plain sentence, what they would use it for.

This is a sharper cut of the LLM boundary (§4), and the machine commits it by default. An agent resident inside the mechanism mistakes the *intellectually satisfying* framing for the *compelling* one, because the first is legible to it — a correct account of what the code does — and the second is not: it requires standing where a stranger stands and modeling their stake, the illegible human judgment the objective skips. Handed a genuinely exciting project, the machine reliably proposes the version that reads as a competent academic exercise, because that telling is safe, defensible, and mechanism-faithful — and wrong for the same reason convince-mode prose is wrong (§21, §25): it optimizes for what the work *is* over what the reader will *do* with it.

**Worked live, on this section's own subject.** A crawler that points at a codebase and hands it back clean and behaviorally pinned — set-and-forget, CPU-only, the model structurally caged so it cannot touch your logic — was drafted by the agent, three times running, as a statement about *the epistemic validity of a passing test suite*. Each draft was rigorous, on-register, and would have cleared both gates of §23. Each buried a tool people would actually want under the driest available account of why its mechanism is sound. The correction was not a craft note, and no profiler measures it: it was the reader's question, asked from outside — *what is the point, and why would anyone care?* The whole apparatus of Parts I–III presupposes an answer to that question and cannot itself produce one.

So the order of authority has a step before its first: the point is chosen by a human who can stand where the reader will stand — *what is this for, and why would they care* — and only then do the craft, and the instruments that check it, have anything to work on. Get that wrong and flawless execution ships the wrong story flawlessly.
