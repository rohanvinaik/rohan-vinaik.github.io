# Professional Coding and Performance Engineering

**Status:** Process contract · 2026-10-23  
**Purpose:** Give an agent a reproducible way to establish a usable project setup, organize code and tests into a coherent whole, audit behavior and resource use, make authorized changes, and explain exactly what the evidence establishes. Each project supplies its own theory, output contract, workload, and release gate.

## The cardinal rule

> Establish a reproducible path from intent to a running project and from input to output; secure its intended behavior; locate the work it performs; change one cause; then verify the answer, the code shape, and the resource cost through those paths.

An attractive local benchmark is not an improvement if production does not call the optimized code. A green generated test suite can characterize an existing mistake. A cleaner function can be slower. A faster function can move work into an unmeasured native library. Every claim below therefore carries its observing boundary.

The agent keeps four questions distinct:

| Question | Evidence | Who decides |
|---|---|---|
| **Can this project be built, run, and checked from its declared setup?** | Manifest, lock, environment, entry commands, services, local gate, CI, actual run | The project declares the setup; direct checks establish its current state |
| **Does the behavior meet the project's intent?** | Theory, authored tests, end-to-end outputs, contracts, Detective's mutation witnesses and named residuals | The project owner defines intent; Detective is the authority on code correctness within its stated function, operator universe, and valid testing regime |
| **What work does the implementation perform?** | Static references, runtime traces, profiles, allocations, production-derived recordings | Measurements locate the work; the engineer interprets it |
| **Is the form worth changing?** | Cohesion, interface, seams, duplication, conservative computation-shape recognition | An advisory read and the engineer; a behavior gate licenses any rewrite |

These questions must not be folded into one score. A finding may be behaviorally sound, costly, and stylistically cohesive while the setup cannot reproduce it. The report retains each fact.

**Quick route:** establish the project contract → check the setup from declaration to execution → design the code's shape and place in the whole → trace the real path → record a representative baseline and suite census → name candidate mechanisms → secure the relevant behavior → make one change → run the real entry point and paired measurement → report the gate, payoff, and residual. A refusal or missing observation returns to the phase that can repair it; it never becomes a silent pass.

## 0. Scope and authority

Before any profiling or edit, read the project's agent instructions and its theory or design contract as complete units. Establish what the user asked this pass to do: audit only, implement improvements, or prepare a reviewable change. The project's theory and requested output outrank a generic optimization pattern. A project may use symbolic, geometric, statistical, or learned components; do not replace its stated method with a different architecture because a familiar benchmark or library suggests one.

Write a short **pass brief**:

| Field | Required content |
|---|---|
| Objective | What task the project performs and what “more efficient” would mean here |
| Protected behavior | Observable answers, formats, ordering, side effects, and error behavior that must remain fixed |
| Permitted change | The user's scope, including whether semantics may change |
| Workload | Real input classes, sizes, frequency, and the important hard cases |
| Entry point | The command, API, job, or UI path that actually produces the output |
| Environment | Revision, interpreter/runtime, dependencies, hardware when relevant |
| Gate | The project's real local/CI command and any required external quality gate |
| Unknowns | Facts that could not yet be established, each with a next observation |

**Two change classes require different verification.** A same-answer optimization preserves the protected output contract and can be checked against an incumbent receipt. A deliberate scope or algorithm change has a new intended answer; the owner must state the new contract, and the agent must not call it behavior-preserving merely because a few outputs agree.

## 1. Establish the engineering substrate

Setup is part of the program's architecture. It determines which code is imported, which data and services are available, which command actually runs, and which checks can be trusted. A clean module graph and a strong test suite cannot compensate for a project that only runs in a remembered shell state. At the start of a new build, a rehabilitation, or a performance pass, establish the setup through the project's own declared entry points.

The SetupAtlas–Prism–LintGate trilogy supplies a useful set of **independent questions**, applicable even where none of those tools is installed:

| View | Engineering question | Evidence to seek |
|---|---|---|
| **Capability and intent** | What capabilities does the objective require? Which tools, packages, services, and credentials are actually available to this project and this agent session? | Project theory, declared requirements, machine inventory, runtime probes, access boundaries; SetupAtlas can orient where available |
| **Operation and setup** | Can another session take this repository from checkout to a real run and a real gate? Is the work process accumulating stale assumptions or repeating failed steps? | Bootstrap and entry commands, environment and lock, git hygiene, hooks, CI, observed tool/session record; Prism may supply observations where applicable |
| **Artifact** | Do imports, interfaces, module boundaries, tests, and specifications support the intended behavior? | Source graph, static checks, collected tests, mutation or contract evidence, entry-point output; LintGate may supply artifact signals for supported code |

The views have different failure boundaries. A missing tool can masquerade as a code defect; a green artifact check can miss a bypassed component; a healthy setup score can coexist with a broken output. Report agreement and disagreement with the source and freshness of each signal. An instrument's score is a lead to examine, not authority to rewrite the project's theory or silently apply a fix. The trilogy vision also proposes a shared project fingerprint. If one is present, inspect which layers actually contributed and when; a partial or stale composite remains partial evidence. Build the orientation from current declarations and checks when no composite exists.

Use **one authoritative owner per setup fact**. A manifest declares dependencies, a lock records resolution, an entry point declares how work starts, and a local gate states how it is checked. CI should invoke those same operations or state exactly why it differs. Generated agent or tool configuration should point back to its source. Record required environment variables and services by name and purpose, without copying credentials into code or reports. Check whether the setup files are tracked: a workflow that exists only in one working tree cannot establish what a fresh checkout or remote CI will do. The project may have its own layout and tooling; the requirement is that its declared setup matches what actually runs.

Create a short **setup receipt** before making a performance or readiness claim:

1. Source revision and working-tree state; project theory and setup files used; which of those files are tracked in the revision being assessed.
2. Runtime and environment actually selected, manifest and lock relationship, and the resolution command that succeeded or failed.
3. Exact bootstrap, entry, and local-gate commands; which tests CI collects; one real entry-point result.
4. Required data, services, credentials, and connected tools, each marked available, unavailable, or unverified for this session. Report only shapes and access status for sensitive material.
5. Current setup findings with direct checks and remedy codes: **READY**, **MISSING**, **STALE**, **CONFLICT**, or **UNVERIFIED**. Name the affected operation, not merely a project-wide score.

Verify surprising findings at the source that owns them. A report that a file is committed should be checked against Git's index; lock freshness should be checked by the package manager's own validation; a documented command should be run in the declared environment. If the setup cannot execute the real path, repair the authorized prerequisite or mark the downstream behavior and performance claims **UNMEASURED**. Recheck the receipt after dependency, packaging, hook, CI, or entry-point changes. Do not promote a machine-wide installation into a claimed session capability without observing that this session can use it.

**Phase output:** a reproducible setup receipt, the canonical bootstrap/entry/gate path, and a short list of missing, stale, conflicting, or unverified prerequisites.

## 2. Give the code a deliberate shape

Translate the owner's intent into a small, reviewable decomposition before a wide coding pass. This is an engineering judgment about **what each part means and how the parts compose**. SquishOS's hand-built AST-like contract illustrates the precision of thought: functions, objects, imports, users, and combinations were all named on purpose. Its particular JSON format, seating process, and coding line are project-specific work in progress, not requirements for another repository.

Use the SICP progression as the design test:

1. **Primitives:** identify the smallest *coherent* decisions and transformations. A function has one intelligible responsibility and a clear input/output contract. Atomicity does not mean one line per function; choose atoms wide enough to keep the program readable and the call graph shallow.
2. **Combination:** higher functions assemble lower operations in a legible order. Make data passed between them explicit. A call to a peer or a distant layer needs a reason; repeated re-derivation of the same value needs an owner. Keep side effects at a clear boundary so the decisions inside can be tested independently where appropriate.
3. **Abstraction:** a module owns one capability and exposes a small public interface. A class owns a real state or invariant when one exists. Imports state the dependency direction; shared objects have an owner, lifetime, and known readers. Abstraction should make the actual flow easier to understand, not merely add another layer of names.

Before adding or moving code, make a brief **code-shape sketch** for the affected area. It may be a diagram, a table, or a few precise paragraphs; use a machine-readable form when generation or mechanical checking calls for one. It answers:

| Scope | Questions to settle |
|---|---|
| Module | What single job does it own? What is its public interface? Which modules may it import? |
| Function | What one operation does it perform? Who calls it, what does it call, and what happens at its boundaries? |
| Data | Where is each important value created, transformed, stored, and consumed? Who owns shared state? |
| Project | Which real entry point reaches this work, and how does its result reach the intended output? Is another path doing the same job? |
| Verification | Which distinct behaviors and prohibitions require tests, and which end-to-end observation proves the parts work together? |

Review the sketch against the current source, rather than treating it as proof. Use AST or symbolic references to check declarations, imports, and callers; use an actual entry-point run to check the path that executes. A function may be clean and thoroughly tested yet unused by the application. A module may have a production caller while its result is discarded. Record deliberate work awaiting integration as such, with its intended consumer and joining step; do not count it as a completed project path.

When the project changes, find the current owner and downstream users first. Update the decomposition where the design actually changes, move the callers and behavior obligations with the code, and reconcile the sketch with the implemented path. Keep intent and architectural constraints as authored statements; derive volatile inventories of actual symbols, imports, and call sites from the code. This prevents a hand-maintained sketch from becoming a stale duplicate implementation.

**Phase output:** a concise code-shape sketch for changed areas, the actual input-to-output path, and named gaps such as duplicate owners, disconnected functions, misplaced imports, or unfinished integration.

## 3. Find the actual computation

Build a path map from input acquisition through each decision and transformation to serialization or user-visible output. Trace both directions: who consumes each proposed target, and which upstream signal it consumes. Before editing a symbol, find its production callers and ask whether a second path performs the same job. Defined, imported, and tested does not mean used.

Use symbolic references for the static map. For a transformation-shaped project, derive the graph of named values where useful; a value computed without a consumer and a consumer fed from the wrong producer are first-class findings. Check the static map against a run through the real entry point. Runtime tracing answers which path ran, how often, and from where. A trace with a duration filter cannot establish that an absent short call never ran. A profiler that changes the program's verdict is invalid evidence.

Record each path as one of:

- **Observed:** reached by the representative run, with producer and consumer identified.
- **Reachable, unobserved:** a real code path whose workload was not exercised.
- **Orphaned:** no production consumer found after reference and entry-point checks.
- **Ambiguous:** dynamic routing, reflection, plugin loading, or missing evidence prevents a safe claim.

An orphan is a candidate for review, not an automatic deletion. An unobserved path is not a clean path. Trace every diagnostic signal to the decision that consumes it; a correct value computed upstream but ignored or re-derived incorrectly downstream is a system defect.

**Phase output:** a path map, the workload that observed it, and a short list of work whose production relevance is established.

## 4. Establish the baseline and its receipt

Measure before choosing a rewrite. Use the project's normal interpreter and dependencies for any tool that imports or executes the target. Prove that the instrument resolves the target's imports in that environment. An attach-by-PID profiler is a different case. Keep dev instruments out of production imports and deployment artifacts.

Some instruments run the target inside their own process, under their own interpreter: VizTracer, Scalene, memray, pyinstrument, line_profiler and CrossHair. Do not install these as one global copy. A `uv tool` or `uvx` install gives each its own isolated environment, and that environment cannot import the target's dependencies. Measured: a uv-tool VizTracer run on a two-line script that imports numpy fails with `ModuleNotFoundError`. The same file run under `uv run --with viztracer` traces to completion. Install these instruments per project instead, either as a dev-only extra or through `uv run --with <tool> <tool> …`. py-spy attaches to a running process by PID and reads it from outside, so a global install of py-spy works.

Use representative inputs from the real path. If an expensive component needs a small benchmark harness, record calls or data at the production boundary and replay those recordings. Include a small case, a typical case, a scale case, and an adversarial or boundary case when applicable. Name the source and date of each recording. A synthetic microbenchmark can explain a mechanism; it cannot by itself establish an end-to-end payoff.

The **baseline receipt** contains:

1. Source revision and environment, including relevant numeric or native backends.
2. Exact entry command and input identities; seeds or declared environmental capabilities if used.
3. Output identity or a semantic comparison rule grounded in the project's contract.
4. End-to-end time and resource observations appropriate to the task: latency, throughput, peak/allocated memory, I/O, startup cost, or another named resource.
5. A call or allocation attribution that says where the cost arises.
6. Repetition method and spread for timing claims; cold and warm paths separated where they differ.
7. Measurement limitations: work hidden inside native code, unobserved threads, trace truncation, contention, or nonrepresentative inputs.

Use a paired timing harness such as pyperf for a timing claim and asv when history-to-history comparison matters. Use VizTracer or cProfile to establish call order and frequency, Scalene to separate Python/native/system time where it works on the target, memray for allocations, py-spy for a long-running process, and pyinstrument or line_profiler for a narrowed hot path. Select the instrument for the question. Do not run every profiler by habit or treat every installed tool as usable in the target environment. The current machine's roles and measured blind spots are in the SquishOS performance reference.

Detective's opcode budget is an additional deterministic read for supported Python-level rewrites. It counts Python instructions on a fixed size ladder; native library work is outside that counter. Report its unit as **opcodes**, and use wall-clock and memory measurements where those are the resource the user actually pays for.

**Phase output:** a reproducible baseline receipt and an attribution. If no representative run can be made, report **UNMEASURED** with the missing prerequisite. Do not invent a speedup estimate.

## 5. Build an opportunity ledger

Prefer changing the amount or placement of work before accelerating an individual instruction. Classify each candidate by its mechanism:

| Mechanism | Question to answer | Typical evidence |
|---|---|---|
| Eliminate | Is this work required for the output at all? | Dead producer, redundant pass, duplicate calculation |
| Narrow | Can a cheap constraint or coarse observation reduce the expensive search space? | Input partition, anatomical/geometric prior, categorical filter |
| Share | Is the same value recomputed for several consumers? | Trace repetition, divergent sibling implementations |
| Reorder | Can a cheap, decisive test run before expensive work? | Selectivity and cost by stage; unchanged output contract |
| Represent | Would a different data shape remove conversion, copying, or lookup work? | Allocation profile, layout and access pattern |
| Schedule | Is serial work independent, or is concurrency adding contention or transfer cost? | Critical path, worker and I/O trace |
| Kernel | Is a specific measured operation worth a specialized implementation? | Hot line/call, Python/native split, paired benchmark |

For each candidate, write an **opportunity card**: production path, observed cost, proposed mechanism, affected consumers, protected behavior, likely resource tradeoff, proof route, measurement route, and the uncertainty that could defeat it. Prioritize using production relevance, measured burden, breadth of consumers, and change risk. A static style plan's mutant-universe size is a price for investigating a function, not an estimate of runtime savings.

RSNA_Knee illustrates the distinction. Its efficiency work uses anatomical priors and inexpensive squints to focus later compute, then records production-derived calls to test kernels. The lesson to carry forward is the narrowing mechanism and the receipt discipline, not the knee-specific anatomy or a claim that the same percentage gain will recur elsewhere.

**Phase output:** a ranked set of opportunity cards. A card based only on code appearance is labelled **HYPOTHESIS** until a runtime or workload observation supports it.

## 6. Secure behavior before changing form

Use the project's real test and CI entry point. Add authored tests from intent for the cases that matter: ordinary use, null/empty, malformed input, exact boundaries, and forbidden outcomes. A positive test says what must happen. A negative test says what must never happen. An output schema tied to a gold/reference format is tested in its serialized form, not only as an internal object.

**Correctness authority.** Detective is the core system and the single authority on mechanized code-correctness claims in this process. Its information-theoretic contract states what a function's computation is knowable against: a declared operator universe, an observed testing regime, and explicit validity conditions. It may reach COMPLETE or return a typed residual, refusal, or invalid measurement. A correct account can be incomplete: Detective names what it cannot establish and never converts that absence into a guessed answer. The agent follows Detective's printed protocol and reports its verdict and boundary. Neither an LLM's reading of the code nor another tool's score, coverage overlap, green suite, or attractive rewrite may overrule that verdict. The owner still supplies **intent**: a characterization can pin the wrong intended behavior, and Detective says so rather than inventing the owner's purpose.

For a suitable Python pure decision, drive Detective through its own protocol: begin with its help and regime check on an unfamiliar repository; read the complete command output; follow the exact next action it names. Its proof unit is **one function, its operators, and its relevant tests**. Detective's generated tests characterize what the implementation already does; pair them with authored intent tests. If the function accepts an inexpressible domain object, extract a literal-typed pure decision with named outcome codes when that is a genuine design seam; otherwise use ordinary integration tests and state the boundary.

The behavior record keeps separate:

- Assertion kills, crash/timeout-only differences, surviving killable mutants, candidate equivalents, and unclassified measurements.
- Mutation completeness and line coverage, which answer different questions.
- Intent tests and unedited generated characterization.
- Positive obligations and the negative sign: Detective's optional return-value perturbations and authored MUST-NOT fences. A fence records an unenforced prohibition; an executable test that kills the mutant is stronger.

Detective audit assesses an **existing** suite. Its normal CI check fails on actionable specification gaps; strict mode can separately fail on incomplete measurement. Neither an unclassified result nor a candidate equivalent should be silently reported as a proven gap or a proven equivalent. Do not prune a test merely because it is redundant for one target: it may be the only test protecting a different function it executes. Test deletion needs the suite editor's exact-identity and reached-function checks, then a post-removal run.

For laws of an abstraction, use a property or a small reference implementation. Where explicit contracts exist, symbolic counterexample search can complement mutation testing. A clean result from a tool that checked no contract is not a pass.

### Map the whole suite without outsourcing correctness

Detective's proof unit remains one function and its relevant tests. A growing repository poses an additional **inventory and cost** question: where do tests overlap, which fixtures consume time, which tests depend on order, and what does the ordinary gate collect? Answer it with a suite-wide **advisory census**. This census prioritizes inspection and estimates the payoff of cleanup; it does not certify that any test can be removed. Keep its evidence separate from Detective's function basis and authored intent.

| Instrument | Use in the census | Boundary |
|---|---|---|
| Pytest collection and built-in `--durations`; `pytest-durations` when fixture-level timing is needed | Record collected test IDs and the setup, call, teardown, and fixture costs behind slow areas | Collection shows what the runner includes; timing shows burden. Neither establishes a test's behavior or value |
| `pytest-cov --cov-context=test` with Coverage.py contexts | Map each pytest item, including parametrized cases, to observed source lines; retain setup/run/teardown context | A common line or branch does not mean common inputs, assertions, side effects, or intent |
| `pytest_deduplicate` | Report identical or contained **observed branch coverage**, test IDs, durations, and shared/unique arcs; optional stability checks can expose order dependence | Its findings are candidates. Confirm the available release and runtime compatibility; its current source documentation and older published package may differ. Its experimental fault sampler never replaces Detective's mutation contract |
| `pytest-unused-fixtures` or `pytest-deadfixtures` | Find fixtures unused in an executed run or apparently unused at collection; inspect possible duplicate fixture setup | Dynamically requested, skipped, or externally consumed fixtures need direct review; fixture equality is not behavioral equivalence |
| jscpd, PyNose, or TestIQ used for inspection | Locate copied test scaffolding, empty/repeated assertions, and high-overlap clusters for human inspection | Static smells and aggregate quality scores have no correctness authority. Do not gate deletion on a similarity threshold or TestIQ grade |
| `pytest-testmon` or a CI test-impact system | Shorten selected development or CI cycles by re-running tests affected by a change | Selection saves execution time; it does not shrink the permanent suite or establish that an unselected test is unnecessary |

Use the target project's declared interpreter and test environment. Check the baseline collection and outcome before trusting an added plugin, and record any change in collection, import resolution, tracing, or test behavior. Run coverage, duplicate analysis, and Detective as separately identified observations when their instrumentation may interact; never combine their results as if one run had measured all axes. Use optional stability reruns with awareness that tests may repeat ordinary side effects. Record incomplete collection, unobserved tests, and unsupported runtimes as **UNMEASURED**, not as zero overlap or zero cost.

Create a **suite candidate record** for each proposed consolidation or removal: exact test IDs and origin (authored intent, generated characterization, or unattributed); the named behavior or prohibition each asserts; the full reached-function set; observed coverage and any unique arcs; fixture and runtime cost; Detective audit/certificate status for suitable affected functions; and integration or end-to-end obligations beyond a single function. A shared coverage set is a pointer to inspect assertions and inputs. A slow test with a unique obligation is a performance target, not bloat. A fast duplicate may merit code consolidation for readability even when its runtime cost is negligible.

For a proposed removal, use Detective's current audit and suite-editing checks wherever its function-level contract applies. Preserve every affected function's required distinctions and every authored intent or MUST-NOT obligation; trace the test's other consumers before concluding it is dispensable. Where Detective declines or does not cover an integration boundary, retain that boundary explicitly and verify it through the project's authored tests and real entry point. After an authorized edit, compare the collected inventory, run the full project gate, and rerun the relevant Detective checks. Label the outcome **KEPT**, **CONSOLIDATED**, **REMOVED WITH VERIFIED OBLIGATIONS**, or **UNRESOLVED** with the observation that supports it. No advisory tool's automatic deletion or repository-wide minimum-cover score is a correctness gate.

### Keep the test suite tied to obligations

Treat a test as a witness for a **named obligation**, not as a permanent byproduct of every implementation step. Keep an obligation record for a changing subsystem: required behavior or prohibition, the test or property that witnesses it, its reached functions, whether it is authored intent or generated characterization, and its cost in the fast and deep gates. Reuse a boundary or end-to-end test when it protects several functions; add a new test when it distinguishes a new obligation or an unprotected failure mode. Mutation survivors and changed requirements are evidence for additions. Raw test count, line coverage, and mutation percentage are different measurements, and none alone decides how many tests to keep.

When a function moves or a contract changes, migrate its obligations and reassess the tests that reached the old path. Generated characterization must retain its provenance and be regenerated or revalidated against the current function. Before retiring a duplicate test, establish that its **full reached-function set** remains protected, that no authored intent or negative prohibition disappears, and that the real gate still collects the remaining witnesses. A minimum killing set for one mutation target is evidence about that target, not a minimum whole-project suite. Obey the target project's ownership rules for authored and generated tests. Where a test is bound to an explicit contract, revise that contract through its own process before changing its witnesses. Use a fast gate for the common change cycle and a deeper mutation/performance read on the appropriate schedule; do not hide a deep-gate failure behind a fast green result.

**Phase output:** Detective's scoped behavior basis and obligation record; a separate suite census with candidate decisions, cost, coverage, and unresolved degrees of freedom. Green pytest alone is the floor, not a preservation certificate.

## 7. Make one reviewable change

Choose the smallest change that addresses a measured cause. Keep named intermediate values at the stage where they become known and pass them to consumers; do not recompute or discard a result merely because an interface makes that convenient. Preserve one canonical implementation for a computation unless two paths intentionally serve distinct contracts.

For structural refactoring, Detective's AST seam finder can propose a contiguous, single-exit block with a bounded def-use interface and worthwhile complexity reduction. A proposal is not a proof. Its application path converges the target, trials the extraction, checks the interface obligations, reruns the proof suite, and restores rejected or interrupted trials. Where the proof basis is incomplete, the result remains a proposal.

For an arbitrary same-answer rewrite, take a Detective receipt **before** changing the source, then use verify-rewrite afterward. A valid preservation claim needs the old proof suite on the new source, a check of newly exposed behavior, and differential observations. Treat **PRESERVED**, **CHANGED**, and **INVALID MEASUREMENT** as distinct. A cross-language or native port needs its own toolchain and codec boundary; preservation over a stated input family is not universal equivalence.

Detective's style path is advisory. Its current per-function lenses read behavioral overload, cohesion, regime, seam, seam interface, complexity, interface width, and purity; the static plan cannot measure every live lens. It combines independent signals by agreement, reports **SILENT / CONSTRUCTIVE / AMBIGUOUS / DESTRUCTIVE**, recognizes a limited library of computation shapes, and records a driver's LEAVE or PROCEED judgment separately from behavioral equivalence flags. Style follows a current behavior certificate. A recognized template and an available gate are conditions for a move, not authorization to write. The current static plan holds form censors at zero, so do not present its silence or absent DESTRUCTIVE findings as a complete style clearance.

The style route is: measured lens with provenance → ternary vote → attributed verdict → recognized template or named library gap → current behavior status → available proof gate → stated investigation price → funded move or named exclusion. **Pinned** is the only behavior status that admits a style move. **Pinned incomplete**, **refused**, **pinned stale**, **pinned unverified**, and **unpinned** each name a different reason to return to behavior work. An AMBIGUOUS verdict is a driver judgment; a recorded LEAVE or PROCEED is reopened when the definition or reading changes. The static plan writes a report, not source.

Generated code must fit the target repository's imports, formatting, collection, and gate. Detective's generated pytest files carry ownership and function digests; edited files have different evidentiary standing. An AST transform must also preserve comments, annotations, generic parameters, lexical state, and side-effect order or name the dimension it cannot establish.

**Phase output:** a small diff or a concrete recommendation, tied to one opportunity card and one preservation route.

## 8. Verify the answer and measure the payoff

Run the old and new implementation on the same recorded and adversarial inputs, under comparable conditions. First decide whether the protected answer remains the same. Then measure the resource payoff. A failed preservation gate makes the payoff **INADMISSIBLE**, regardless of an attractive timing.

Report the two outcomes independently:

| Behavior disposition | Meaning |
|---|---|
| **PRESERVED** | The specified observing set agrees and the applicable gate completed |
| **CHANGED** | A concrete input or assertion distinguishes old and new |
| **UNRESOLVED** | The intent or proof basis leaves a material behavior question open |
| **INVALID MEASUREMENT** | The run was cut, stale, malformed, or used the wrong environment |

| Resource disposition | Meaning |
|---|---|
| **REFUND** | A reproducible reduction in the named resource on the stated workload |
| **PARITY** | The measured difference is too small or inconsistent to call a gain |
| **REGRESSION** | The named resource increases materially |
| **UNMEASURABLE** | The instrument or workload cannot support the proposed claim |
| **INADMISSIBLE** | Behavior did not pass its required preservation gate |

Show absolute numbers, units, spread, workload sizes, and the version of both arms. A speed ratio without those fields is not a reusable result. Report by input class when a change helps one class and hurts another. Check peak memory and allocation churn for speed improvements that trade time for space. Run the real entry point again: a kernel gain may disappear behind I/O, serialization, caching, or an unchanged competing path.

If the work intentionally changes the answer or scope, replace the preservation comparison with tests of the newly authorized contract and describe the old/new behavior difference explicitly.

**Phase output:** an old/new behavior verdict, a paired resource verdict, and the exact boundary of each claim.

## 9. Make the result durable

Use the repository's own local gate if it mirrors CI; run it before presenting a change as ready. Keep a fast correctness gate separate from slower or noisier performance readers. Ruff and the real test suite can gate an ordinary Python change; type, profiler, style, and benchmark findings may be advisory unless the project has a calibrated, reproducible policy for gating them. SonarCloud and coverage configuration must describe what CI actually runs, including collection of generated tests. A dashboard badge is not proof that the relevant test was executed.

When dependencies, packaging, or workflows change, also run the project's supply-chain and repository-hygiene checks. This is a separate project-level question from whether a function is fast or mutation-pinned. Record exemptions and tool limits in versioned configuration, with a reason, rather than silently clearing a finding each session.

For a setup change, test the declared bootstrap and installed entry point as well as the source-tree test command. Check that the lock, package metadata, local scripts, CI collection, and documented command agree. A CI file's existence in the working tree establishes only a local declaration; its presence in the revision, actual execution, and the path it checks require their own evidence. Recompute the setup receipt after the change and keep absent or stale instruments explicit.

If a performance threshold is used as a gate, specify its hardware, workload, repetitions, tolerance, and response to an unavailable instrument. A noisy benchmark that fails ordinary commits without an actionable regression will be removed and take its useful signal with it. Preserve heavy benchmarks as visible advisories until their variance and ownership justify a gate.

The RSNA_Knee implementation shows this split concretely: scripts/ci_local.sh is the local gate entry point; scripts/push_checks.py and scripts/sonar_local.py support pre-push and local quality checks; .github/workflows/gate.yml runs the CI gate; .github/workflows/codspeed.yml reads performance separately. The benchmark recordings and receipt comparisons provide reviewable performance evidence without turning every variable timing into a correctness failure. A new project should copy the separation of responsibilities, then choose its own commands and thresholds.

**Phase output:** the commands and results that actually ran, plus any CI or artifact change needed to keep the improvement observable later.

## 10. The final engineering packet

Produce one packet per project, with an overview followed by one row per candidate. Never hide an unexamined area inside “no issues found.”

| Field | Required content |
|---|---|
| Finding | The observed work or correctness issue, stated without a guessed cause |
| Setup | Bootstrap, runtime, dependencies, entry, gate, and any missing or conflicting prerequisite, with current checks |
| Path | Entry point → producer → decision → consumer → output |
| Code shape | Module ownership, function/data flow, permitted dependencies, disconnected parts, and design/implementation drift |
| Evidence | Source locations, trace/profile/recording, workload, and environment |
| Proposal or change | What computation was removed, narrowed, shared, reordered, represented differently, scheduled differently, or accelerated |
| Behavior | Authored intent, generated characterization, gate outcome, and unresolved cases |
| Test suite | Collected inventory, advisory overlap and cost findings, obligations retained or changed, Detective evidence for affected functions, and unresolved candidates |
| Payoff | Paired old/new measurements with units and spread, or UNMEASURED with reason |
| Status | Implemented and verified; proposed and gated; hypothesis; rejected; or abstained |
| Residual | What remains unexamined or cannot yet be decided |
| Next action | One concrete observation, gate, or owner decision |

The overview groups results by **setup and integration gaps**, **implemented gains**, **reviewable opportunities**, and **measurement limits**, with each count derived from the rows. State which project paths and input classes the pass covered. A comprehensive pass can conclude that there is no obvious efficiency opportunity in its observed scope; it cannot conclude that unobserved work is efficient.

## Tool boundaries and source references

This contract specifies the process; the source documents own the changing tool details:

- SquishOS agent references: **performance.md**, **code-verification.md**, **project-composition.md**, **detective-protocol.md**, **verification-gates.md**, and **repo-hygiene.md** under ~/Projects/SquishOS/ops/agents/reference/. The current inventory and environment ownership live in ~/Projects/SquishOS/docs/home/TOOLKIT.md.
- SquishOS inspiration for deliberate code structure: ~/Projects/SquishOS/docs/theory/THE_CODING_LINE.md, docs/runbooks/coding.md, and src/squishos/harness/contract.py. These articulate a project-specific SICP-style ideal; the runbook marks parts of its automation live, pending, or on ice. SquishOS's AGENTS.md and tests/test_entry_docs.py separately illustrate a checked layer map.
- Trilogy inspiration for setup as an engineering discipline: ~/resume/Communication/vision/Trilogy_vision.md; ~/tools/Databases/SetupAtlas/README.md and pyproject.toml; ~/tools/Prism/README.md and docs/THEORY_OF_THE_CASE.md; ~/tools/LintGate/README.md, AGENTS.md, and pyproject.toml. The vision is dated and Prism's theory supersedes its older framing. Inspect current tool availability, source, and output before describing an integration as live.
- Detective: ~/tools/Detective/AGENTS.md, ARCHITECTURE.md, docs/PARSIMONY_ADVISORY.md, and docs/theory/deterministic_sicp/DETERMINISTIC_SICP.md. The current CLI output governs an actual Detective run; historical design notes can describe an earlier state.
- Suite census: Detective's ~/tools/Detective/docs/TEST_BASIS.md owns its function-basis limits. For external instrument behavior, consult the current [pytest collection and timing documentation](https://docs.pytest.org/en/stable/how-to/usage.html), [pytest-cov contexts](https://pytest-cov.readthedocs.io/en/latest/contexts.html), [Coverage.py contexts](https://coverage.readthedocs.io/en/latest/contexts.html), and the upstream documentation for [pytest_deduplicate](https://github.com/xor2003/pytest_deduplicate), [pytest-durations](https://pypi.org/project/pytest-durations/), [pytest-unused-fixtures](https://pypi.org/project/pytest-unused-fixtures/), [pytest-deadfixtures](https://pypi.org/project/pytest-deadfixtures/), [jscpd](https://jscpd.dev/), [PyNose](https://github.com/JetBrains-Research/PyNose), [TestIQ](https://github.com/pydevtools/TestIQ), and [pytest-testmon](https://www.testmon.org/). These packages supply observations or selection, never a competing correctness verdict.
- RSNA_Knee worked example: ~/Projects/Kaggle_Killer/competitions/RSNA_Knee/docs/EFFICIENCY_RETROFIT_PLAN.md and TARGETED_ANATOMICAL_COMPUTE.md; benchmarks/record_calls.py and benchmarks/test_kernels.py; scripts/ci_local.sh, scripts/push_checks.py, scripts/sonar_local.py, and .github/workflows/gate.yml and codspeed.yml.

Read the relevant source in full at the point of use. This document does not declare that a tool is available, correctly configured, or measured in a new project simply because it appears in the machine's toolkit.

## Completion test for the process

The pass is complete when the setup receipt names a reproducible bootstrap, entry, and gate or an explicit prerequisite gap; the code-shape sketch for changed areas has been reconciled with current code; the actual input-to-output path has been traced; representative work and suite cost have been measured or explicitly marked unmeasurable; the significant candidate mechanisms have cards; suite cleanup decisions preserve named obligations and carry Detective evidence where applicable; every implemented change has a behavior and resource disposition; the real entry point and gate have been run where available; and the packet states both its findings and its unexamined residual. The agent then hands the user evidence and decisions they can review, rather than an undifferentiated claim that the project was “optimized.”
