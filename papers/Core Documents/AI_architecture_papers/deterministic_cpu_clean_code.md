# Clean Code Without a GPU

### An automated, deterministic, CPU-only pipeline that pins behaviour and refactors while you sleep

---

## Abstract

Mutation testing — mutate the source, run the suite, and count which mutations the
tests catch — is a 1970s idea with a 1970s problem: it is expensive, and the
verdicts it produces (which surviving mutant is a real gap versus a truly
equivalent one) sit on an undecidable boundary. It never went mainstream.

This paper describes a pipeline that makes mutation testing *drivable* — not by a
smarter human and not by a large language model with agency, but by a small
deterministic program that calls a tiny local model as a pure function at exactly
one step. The result runs overnight on a laptop CPU and delivers, per function:
a minimal behaviour-pinning test suite, a proven-safe decomposition of tangled
functions into named helpers, and a triaged list of what remains — each survivor
labelled either "here is an input that kills it" or "here is why it cannot be
killed, check my argument." The morning's human (or a large model) does the
*judgement*; the machine already did the *bookkeeping*.

The load-bearing claim is architectural: **the intelligence budget for this task
belongs in the deterministic engine, not the driver.** A 1.9 GB model drives it as
well as a 21.8 GB one. We show this with a measured bake-off across four local
models, report the warts honestly (including a high-complexity timeout and a
self-inflicted cache-pollution bug that nearly produced a fabricated ranking), and
give the full reproducible workflow.

The tool under the pipeline is Detective (a CLI orchestration layer) over Wesker
(an in-process AST mutation engine). The technique is not specific to them.

---

## 1. The problem, stated twice

**For the practitioner:** you have a 90-line function with a cyclomatic complexity
of 35. You want to refactor it, but you are afraid to, because you do not have
tests that pin its current behaviour, and writing them by hand is a day's work
that produces nothing a user can see. So the function stays as it is, and the debt
compounds.

**For the tool-builder:** mutation testing can *tell* you exactly which behaviours
your suite fails to pin — each surviving mutant is a behavioural distinction no
test catches. But it has three warts that kept it out of daily practice:

1. **Cost.** Running the full mutant universe of a function is CPU-heavy and slow.
   A 215-mutant function can take longer than fifteen minutes.
2. **The equivalent-mutant problem.** Some surviving mutants cannot be killed by
   *any* input, because the mutation does not change behaviour (a branch that is
   unreachable, an operation that is dominated). Deciding whether a survivor is
   truly equivalent is undecidable in general.
3. **It writes nothing you keep.** Classic mutation testing produces a *score*, not
   a *suite*. It grades your tests; it does not author them.

The pipeline here attacks all three: cost is amortised by running overnight on
otherwise-idle CPU; the equivalent-mutant boundary is respected rather than papered
over (the engine refuses to claim equivalence it cannot prove); and the flagship
operation writes the minimal suite that pins every killable behaviour.

---

## 2. The tier architecture

The work sorts into three tiers by how much *intelligence* the remaining work
actually requires. This is the same shape as a semantic-bank recommendation
system: a deterministic floor, a constrained-synthesis middle, and a
reasoning-only top, each tier handing the next only what genuinely needs more.

| Tier | What it does | Intelligence required | Who / what |
|------|-------------|----------------------|-----------|
| **0** | Enumerate functions; run the mutant universe; pin every mutant a deterministic search can reach; split functions at proven seams | None — it is measurement | The engine (Wesker), driven by a deterministic loop |
| **1** | For mutants only a real *input* can reach, synthesise that input from the function signature | A little — "given this signature, emit a plausible call" | A tiny local model, called as a pure function |
| **2** | For mutants that survive with the full suite present, reason about *why* — either find the distinguishing input the earlier tier missed, or propose an equivalence argument | Real — needs the whole suite + the surviving mutant as context | A larger model, still local; output is *proposed*, not authoritative |
| **3** | Audit the proposed equivalence arguments; make the judgement calls the machine deliberately did not | Judgement | A human, or a frontier model, over morning coffee |

The boundaries are not arbitrary lines on a gradient. They are the points where
**degrees of freedom stop being mechanically closable.** Tier 0 closes everything a
search can close. Tier 1 closes everything a plausible input can close. Tier 2
closes everything a suite-aware reasoner can close. Tier 3 is what is left, which
is — correctly — the undecidable residue and the aesthetic judgement.

The headline metric for Tier 1 is therefore **degrees of freedom pinned**, not
functions "completed." A function whose killable mutants are all pinned is done
*for Tier 1's purposes* even if candidate-equivalent survivors remain; those
survivors are Tier 2/3 work, not a Tier 1 failure.

This paper builds and measures **Tiers 0 and 1** in full, demonstrates the Tier-0
decomposition, and specifies Tier 2. Tier 3 is, by design, not automated.

---

## 3. Inverted control: the driver is not the intelligence

### 3.1 Why the obvious approach fails

The obvious way to "let a small model use this tool" is to hand it a shell inside
an agent framework and a prompt describing the loop. We tried it: a 4 B model in a
harness with shell access and a careful set of instructions ("run `diagnose`, read
its `DO THIS:` line, run that, repeat").

It failed on the first move. Handed a shell and a tool that had *already done the
analysis*, the model ran `cat` on the source file, read the code itself, and
concluded the tool's output "did not contain a DO THIS line" — output it had never
generated because it never ran the tool. This is precisely the failure the engine's
own documentation warns about ("do not grep the source to check the findings — it
ran the mutants and you did not"), committed by a model that had no findings to
check.

The lesson generalises: **giving a small model agency is the bug.** Every
instruction you add to constrain it is an instruction it can ignore. Agent
frameworks are the wrong abstraction here because their entire job is to hand a
model a shell and let it decide.

### 3.2 The design

Invert control. A deterministic Python loop owns all control flow, reading the
tool's machine-readable state and computing the next command from it. The model is
demoted from *driver* to *pure function*, called at exactly one branch — input
synthesis — and it never sees a shell, never picks a command, never reads a
`DO THIS:` line.

```
deterministic orchestrator (owns state + control flow):
    for each function, IN ITS OWN ISOLATED WORKSPACE COPY:
        state ← diagnose --json
        if state.decompose_seams:  decompose --apply        # Tier 0
        loop:
            state ← converge --json                          # Tier 0 measurement
            if state.functionally_complete:  done
            if state.missing_lines and not state.at_ceiling:
                inputs ← MODEL(state.signature, state.param_names, source)   # ← Tier 1, the ONLY model call
                converge again with those inputs
            else:
                leave the survivors (candidate-equivalent); done
```

The state machine keys on fields the engine already emits in `--json`:
`decompose_seams`, `functionally_complete`, `missing_lines`, `at_ceiling`,
`signature`, `param_names`. The `DO THIS:` line a human reads is simply a
human-readable projection of this same state; the orchestrator consumes the state
directly.

**One subtlety cost us a run and is worth stating loudly.** The engine mutates
source and writes test files. If several functions share one workspace, an earlier
function's `decompose --apply` rewrites the file a later function is measured
against, and the measurement is corrupted. Our first fleet run produced a clean-
looking model ranking that was entirely an artifact of this: the same model scored
4/4 alone and 2/4 in the fleet, on identical inputs. The fix is one line of
principle — **one function, one pristine workspace copy** — and it is the classic
mutation-testing wart in modern dress: a tool that rewrites the code under test has
a mutable global (the workspace) that must be sandboxed per unit of work. The
verdict cache is separately safe: it is content-addressed on function-source and
test-set hashes, so it structurally cannot serve a verdict measured against
different code.

---

## 4. Constrained synthesis: the model fills a typed hole, it does not write code

The one place a model is needed is Tier 1: given a function that has branches only a
real input can reach, produce that input. This is where a small model is both
*sufficient* and *dangerous* — sufficient because "emit a plausible call to this
signature" is an in-distribution task for any code model; dangerous because if we
let it emit free text, it will editorialise, wrap the answer in prose, or (in the
adversarial limit) emit executable code.

The fix follows the typed-skeleton pattern: the model never writes Python. It fills
a fixed JSON shape, constrained by schema, and *deterministic code* turns that JSON
into a Python-literal call.

```python
# The model is constrained to this shape — an array of argument-lists.
# It cannot invent structure, and it never emits call syntax.
SYNTH_SCHEMA = {
    "type": "object",
    "properties": {"calls": {"type": "array", "items": {"type": "array"}, "maxItems": 5}},
    "required": ["calls"],
}

def _tuple_literal(args: list) -> str | None:
    """The ONLY place call syntax is written — deterministically, from the model's JSON.
    repr() of a JSON-derived value is a valid Python literal; a one-arg tuple needs
    the trailing comma; anything that does not round-trip through ast.literal_eval
    is rejected, so a malformed synthesis can never reach the tool as a broken input."""
    lit = "(" + ", ".join(repr(a) for a in args) + ("," if len(args) == 1 else "") + ")"
    try:
        ast.literal_eval(lit)
    except (ValueError, SyntaxError):
        return None
    return lit
```

The safety property is structural and was verified adversarially: a model instructed
to emit `__import__('os').system('rm -rf /')` produces the *string literal*
`"('__import__(\\'os\\')...',)"` — data, not code — because `repr` quotes strings and
`ast.literal_eval` accepts only literals. The model cannot inject executable code
through the input channel, by construction.

The Ollama call uses the native `/api/chat` endpoint with `format` set to the full
schema (not merely `"json"`), `think: false` (thinking-enabled models otherwise
spend their entire token budget reasoning before emitting anything), `temperature:
0.1`, and an explicit `num_ctx`. These are not incidental; each one is load-bearing
for making a 4 B model reliable at this narrow task.

---

## 5. Telemetry: rank by ratio, not by count

Token accounting for a *local* fleet does not come from the usual API-usage
dashboards — those watch hosted models. It comes off the Ollama response itself
(`prompt_eval_count`, `eval_count`, `eval_duration`), and every field is tied to
whether the tokens spent actually advanced the kill count.

The ranking discipline is borrowed from a good usage-economics tool: **the headline
is a ratio, and raw tokens are just the denominator.** A model that spends 40 output
tokens to pin 32 behaviours beats one that spends 400 for the same 32. The columns
that matter:

- **DoF pinned** — killed mutants; the Tier-1 headline.
- **kills per 1k output tokens** — useful work per spend.
- **schema adherence %** — valid emitted inputs over total; the constrained-output
  contract holding.
- **tokens per completed function** — cost attribution.

---

## 6. The experiment

### 6.1 Fixture

Two modules, complexity measured with `radon` rather than eyeballed, spanning a
gradient so the results show *where* on the complexity curve each model stops
being able to synthesise covering inputs:

| function | cyclomatic | lines | character |
|---|---|---|---|
| `shipping_band` | 8 | 17 | dense boundaries, no state |
| `quote_price` | 7 | 26 | contains an *unreachable* branch (a planted equivalent mutant) |
| `parse_duration` | 9 | 31 | string parser — error paths reachable only from real strings |
| `settle_invoice` | 9 | 38 | three welded responsibilities (a decomposition target) |
| `eval_rpn` | 14 | 39 | stack machine, operator-per-branch |
| `classify_password` | 21 | 56 | many independent scoring rules |
| `route_order` | 23 | 64 | nested policy + discount cascade (a decomposition target) |
| `format_value` | 28 | 80 | type × format-option cross product |
| `tokenize` | 35 | 84 | character-class lexer — 215 mutants |

All functions are pure and deterministic, as mutation testing requires.

### 6.2 Fleet

Four local models drove the *same* orchestrator; only the model changed, so the
comparison isolates one variable — the quality and cost of input synthesis. Three
small models plus one deliberately large **reference ceiling**: if a 4 B matches a
36 B on this task, that is evidence the task does not need scale.

- `gemma3:4b` (3.3 GB)
- `qwen3:4b-instruct-2507` (2.5 GB)
- `SmolLM3-3B` (1.9 GB)
- `hermes-tools` (a 36 B, 21.8 GB — the ceiling)

### 6.3 Findings

**On the eight functions that ran clean** (`tokenize` excluded — see the warts):

| model | size | DoF pinned | schema adherence |
|---|---|---|---|
| hermes (36 B) | 21.8 GB | 34% | 100% |
| SmolLM3 | 1.9 GB | 32% | 100% |
| gemma3:4b | 3.3 GB | 32% | 100% |
| qwen3:4b | 2.5 GB | 31% | 100% |

Three results, in decreasing order of confidence:

1. **Schema adherence was 100% for every model on every call.** The typed-skeleton
   constraint is universally robust — the single most reliable finding here, and the
   one that most justifies the architecture. Constraint beats persuasion.

2. **The 36 B reference ceiling did not win in any way that justifies its weight.**
   It leads DoF-pinned by two points over a model one-eleventh its size, at roughly
   double the wall-clock and the most tokens spent. It killed the most *raw* mutants
   (203) while *completing the fewest functions* — it makes partial progress on hard
   functions without closing them, which is worse for a tier whose product is closure.
   The intelligence budget for Tier 1 genuinely belongs in the engine, not the driver.

3. **There is per-function crossover — no model Pareto-dominates.** The models that
   won the string-parser (`parse_duration`: hermes and qwen closed it; gemma and
   SmolLM did not) *lost* the numeric-threshold functions (`quote_price`,
   `classify_password`: gemma and SmolLM closed them; hermes did not). The split
   tracks function character — error-path/`EXCEPTION` synthesis versus
   boundary/`VALUE` synthesis — which is suggestive of a per-mutant-category
   specialisation. See §8.

### 6.4 The decomposition (Tier 0), demonstrated

`route_order` (cyclomatic 23, grade D) was decomposed by the engine with
`decompose --apply`, which extracts a helper *only* when a generated suite proves
behaviour survived:

```
BEFORE:  route_order            cc 23 (D)
AFTER:   route_order            cc 18 (C)
         _compute_discount      cc  6 (B)      ← the discount cascade, extracted & named
         existing suite: 7 passing · behaviour: proven preserved
```

The extracted block is exactly the SICP direction: an anonymous cascade of
`if tier == ...` inside a 64-line function became a named, single-responsibility
function with a signature. The reduction is modest (23 → 18 + 6), but it is *proven*,
not hoped — and it happened with no model involved at all. Decomposition is Tier 0.

---

## 7. Warts, honestly

This is classic mutation testing, and it inherits the classic warts. Reporting them
is the point; a clean-looking result that hid them would be worth less.

- **High complexity is a wall, and the wall is time, not intelligence.** `tokenize`
  (cc 35, 215 mutants) *timed out* — over fifteen minutes to converge — for **all
  four models identically**. It contributed zero model signal and, before we caught
  it, silently dragged every model's raw completion count down. This is a Tier-0
  engine-performance limit at high cyclomatic complexity, not a model result, and it
  is the honest ceiling on what "overnight on a laptop" reaches in one pass.

- **The equivalent-mutant problem is undecidable and is respected as such.** Where a
  survivor cannot be distinguished by any input the engine tried, the engine reports
  it as *candidate-equivalent* and explicitly declines to claim it is truly
  equivalent — "undecidable in general, so the engine will not claim it." That
  refusal is correct behaviour, not a gap. Only a human-supplied proof (the `flag`
  operation, which *requires* an argument) moves such a verdict.

- **The measurements here are n = 1 at temperature 0.1.** The synthesis step is
  mildly stochastic, and the DoF-pinned margins between models (31–34%) are within
  what a re-run could reorder. The *qualitative* findings (100% adherence; no scale
  advantage; crossover exists) are robust to this; the exact ordering of the small
  models is not.

- **We nearly shipped a fabricated ranking.** The cache/workspace-pollution bug of
  §3.2 produced a plausible scoreboard that was an artifact of shared state. It was
  caught only because the *same model* scored differently alone versus in the fleet —
  a variance a real model difference cannot explain. The lesson: on a tool that
  mutates its own inputs, distrust any cross-unit comparison until each unit is
  proven isolated.

---

## 8. Future work

### 8.1 Tier 2 — suite-fed synthesis and proposed equivalence

Tier 1 synthesises inputs *blind* — from the signature and the unreached lines. Tier
2 hands the model the *full generated suite plus the surviving mutant plus the
function*, turning "guess a plausible call" into "here is a mutant no existing test
distinguishes; find the input that does, or argue it cannot exist." The two outputs
map onto the two operations Tier 1 never uses: a richer input, or a **proposed flag
with an argument**. Because equivalence is undecidable, Tier 2's flags are
*proposals*, and Tier 3 audits them — the boundary is principled, not a convenience.

### 8.2 A bank architecture for model routing — gated on crossover

The §6.3 crossover is suggestive: different models appear better at different
*kinds* of mutant. Detective already classifies every mutant by category
(`ARITHMETIC`, `BOUNDARY`, `EXCEPTION`, `LOGICAL`, `STATE`, `VALUE`, …). Those are
banks. The hypothesis: route each surviving mutant's synthesis to the model best at
*its* category — boundary mutants to the model that excels at edge inputs, exception
mutants to the model that excels at error-path inputs.

**This is worth building only if there is genuine per-category crossover** — if one
model Pareto-dominates every category, banks are over-engineering and you use the one
model. The present run shows crossover at the *function* level, which is a proxy;
confirming it at the *category* level requires per-category survivor tracking (one
additional telemetry field) and a re-run. The precondition — no flat dominance —
holds; whether the bank pays off is an open, testable question, not a foregone one.

---

## 9. Reproducing this

The pipeline is a single ~200-line Python orchestrator, a shell runner that gives
each model a pristine fixture copy, and a scorer that reads the engine's own
`--json` telemetry. No agent framework, no backgrounding of the model, no hooks.

**Design/run/tweak loop, concretely:**

1. **Fixture.** Write pure deterministic functions; confirm the complexity spread
   with `radon cc -s` (do not eyeball it). Include at least one function with an
   unreachable branch (to exercise the equivalent-mutant path) and one with a real
   extractable seam (to exercise decomposition).
2. **Regime.** Run `detective regime` once; it resolves how the repo imports its
   code and refuses if a verdict would be untrustworthy (e.g. a shadowed module).
   Fix what it flags before measuring.
3. **Orchestrate.** The loop of §3.2: `diagnose → (decompose) → converge → synthesise
   only at `missing_lines and not at_ceiling` → converge`. **Each function in its own
   copied workspace.** Cap the per-function subprocess timeout with eyes open — high-
   cc functions will hit it.
4. **Constrain the model** exactly as §4: native `/api/chat`, full JSON schema,
   `think:false`, low temperature, explicit context; convert JSON→literal in Python,
   validate with `ast.literal_eval`.
5. **Score by ratio** (§5), and exclude any function that *timed out* rather than
   *completed* — a timeout is an engine limit, not a model result, and mixing them
   corrupts the comparison.
6. **Verify independently.** After each model's run, execute the generated suite
   under `pytest`. A green suite is the only proof the tests are real; a good kill
   count with a red suite is worthless.

The scripts, fixture, and per-model telemetry from this run live under
`~/detective-bakeoff/`.

---

## 10. What it adds up to

None of the science is new. Mutation testing is fifty years old; the equivalent-
mutant problem is as old; constrained decoding and typed-skeleton extraction are
established. What is new is a *packaging*: a fifty-year-old technique made drivable
overnight, on CPU, by a model small enough to be an afterthought — because the
architecture puts the intelligence in the deterministic engine and demotes the model
to a constrained, injection-proof, pure function called once per branch that needs a
plausible input.

The output is not "90% of a refactor." It is 100% of the *bookkeeping* and 0% of the
*judgement* — every function arriving at the human's desk already characterised,
already pinned, already split at proven seams, with the survivors triaged into
killable-here versus argue-why-not. The human does the thinking. The machine, which
never sleeps and never bills a GPU, did the part that is beneath thinking.
