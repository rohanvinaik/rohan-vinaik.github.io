# MCP Setup Protocol

Canonical MCP (Model Context Protocol) server configuration for this machine.
**Read this before touching any MCP config file.**

Last verified: 2026-04-06

---

## Critical rule (read this first)

> **MCP server definitions live in ONE file. Never edit any client's MCP config directly.**

Every LLM client on this machine (Claude Desktop, Claude Code, Cursor, Gemini CLI, Antigravity, Goose) gets its MCP server list from a single canonical source. A sync script pushes that canonical list to every client. Editing a client config by hand — even "just this once" — is how the setup drifted into chaos in the first place.

If you need to add, remove, rename, or reconfigure an MCP server: edit the canonical file and run the sync script. That's the only supported workflow.

---

## Source of truth

| Thing | Path |
|---|---|
| Canonical server definitions | `~/.config/mcp/servers.json` |
| Sync script | `~/.config/mcp/sync.py` |
| Project `.mcp.json` backups (from the consolidation sweep) | `~/.config/mcp/project-mcp-backup/` |

---

## Workflow

**Any change to an MCP server:**

```bash
# 1. Edit the canonical file
$EDITOR ~/.config/mcp/servers.json

# 2. Preview what will change (no writes)
python3 ~/.config/mcp/sync.py --dry-run

# 3. Apply
python3 ~/.config/mcp/sync.py

# 4. Restart running clients so they re-read their config
#    (Claude Desktop: Cmd+Q then reopen; Cursor: Cmd+Q; same for Antigravity/Goose)
```

The sync script writes a timestamped `.bak.YYYYMMDD-HHMMSS` next to every file it modifies, so any mistake is recoverable by restoring from the backup.

---

## Naming rule

**User-built tools use PascalCase exactly as branded.** This is non-negotiable and is the #1 source of historical drift.

| Category | Examples |
|---|---|
| User-built (PascalCase) | `LintGate`, `MentalAtlas`, `ModelAtlas`, `MathLinter`, `SetupAtlas`, `Mneme`, `ShortcutForge`, `IphoneRecovery`, `Continuity` |
| External / third-party (canonical form) | `Kaggle`, `GoogleDrive`, `ColabMCP`, `XcodeBuildMCP`, `Filesystem` |

**Never use:** `lintgate`, `mental-atlas`, `model-atlas`, `setup-atlas`, `math-linter`, `mathlinter`, or any other kebab-case / lowercase variant.

The user's project directories on disk may be kebab-case (`~/tools/lintgate`, `~/tools/personal-wiki`) — that's fine, **disk paths are not the same as server identifiers**. The server identifier is the PascalCase label; the disk path stays whatever it is on disk.

---

## Clients synced by `sync.py`

Every run of `sync.py` writes to these 8 files. All other MCP config files on the machine are either ignored (per-project, out of scope) or unknown.

| Client | Path | Schema strategy |
|---|---|---|
| Claude Desktop | `~/Library/Application Support/Claude/claude_desktop_config.json` | JSON, `mcpServers` key embedded; preserves `preferences` and other fields |
| Claude Code user | `~/.mcp.json` | JSON, `mcpServers` at top |
| Claude Code alt | `~/.claude.json` | JSON, `mcpServers` embedded; preserves all other keys (large file with telemetry, project registry, etc.) |
| Cursor | `~/.cursor/mcp.json` | JSON, `mcpServers` at top |
| Gemini CLI | `~/.gemini/settings.json` | JSON, `mcpServers` embedded; preserves security/general/ui sections |
| Antigravity | `~/.gemini/antigravity/mcp.json` | JSON, `mcpServers` at top |
| Antigravity (alt) | `~/.gemini/antigravity/mcp_config.json` | JSON, `mcpServers` at top (Antigravity reads both; write both) |
| Goose | `~/.config/goose/config.yaml` | YAML, `extensions` dict. Sync translates the canonical JSON format into Goose's stdio extension schema and **preserves platform extensions** (developer, todo, analyze, summon, apps, extensionmanager, tom, chatrecall, summarize, code_execution) |

---

## Canonical file format

```json
{
  "_comment": "Canonical MCP server definitions. SOURCE OF TRUTH. ...",
  "servers": {
    "ServerName": {
      "command": "/absolute/path/to/binary",
      "args": ["--flag", "value"],
      "env": {
        "KEY": "value"
      },
      "cwd": "/optional/working/dir",
      "description": "Human description used for Goose display_name and description",
      "enabled": true,
      "disabled_reason": "optional: why this server is enabled=false"
    }
  }
}
```

**Field rules:**
- `command` — **must** be an absolute path. Claude Desktop spawns with a minimal PATH (`/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin`) and relative binaries like `uv`, `python3`, or `uvx` from pyenv/conda will not be found. Use `/Users/rohanvinaik/.local/bin/uv`, `/Users/rohanvinaik/miniconda3/bin/python3`, `/opt/homebrew/bin/npx`, etc.
- `args` — required (use `[]` for no args).
- `env` — optional, top-level object of env vars.
- `cwd` — optional, working directory for the server process.
- `description` — optional; used by Goose's `display_name` and `description` fields; stripped from other clients by sync.
- `enabled` — optional, defaults to true. `enabled: false` keeps the server in canonical (for name consistency) but excludes it from every client write. Use this to park a broken server while you fix it.
- `disabled_reason` — optional, free-text reason for the disabled flag. Stripped from all client outputs.

**Fields stripped by sync before writing to clients:** `description`, `enabled`, `disabled_reason`.

---

## Current canonical inventory

As of 2026-04-06, canonical contains **16 servers** (16 active, 0 disabled):

**Active (16):**
- `LintGate` — code quality: mutation, decomposition, prescriptive specs
- `MentalAtlas` — personal-wiki: ingestion, anchors, narratives
- `ModelAtlas` — HuggingFace model search
- `MathLinter` — Lean 4 theorem tooling
- `SetupAtlas` — personal computing setup database
- `Mneme` — cognitive events, EPA, weather, hypotheses
- `ShortcutForge` — Apple Shortcuts creation
- `IphoneRecovery` — iPhone backup/forensics
- `Continuity` — session continuity, learning database
- `LensDB` — photography lens database
- `Prism` — holographic Claude Code usage analytics (token economics, tool choreography, behavioral signals, trends, session forensics)
- `XcodeBuildMCP` — Xcode build integration (third-party)
- `Kaggle` — Kaggle competitions (remote via `mcp-remote` shim, requires bearer token)
- `GoogleDrive` — Drive/Docs/Sheets/Slides/Calendar
- `ColabMCP` — Google Colab notebooks
- `Filesystem` — standard MCP filesystem server (home, tools, Projects)

**Disabled (0):**
None currently disabled.

---

## Out of scope for sync

**Not touched by the sync script, and generally should not be created without a reason:**

### 1. Per-project `.mcp.json` files

On 2026-04-05, every per-project `.mcp.json` on this machine was deleted (backed up to `~/.config/mcp/project-mcp-backup/`). The default policy is: **no per-project MCP files exist**. Every project inherits the global canonical list.

Only create a per-project `.mcp.json` if a project genuinely needs a local-only server that should not be globally broadcast. If you do, put a comment in the file explaining why — otherwise it will look like drift and be deleted on the next sweep.

### 2. Permission allowlists

Files: `~/.claude/settings.json`, `~/.claude.json` (toolUsage section), any project `settings.local.json`.

These contain entries like `mcp__LintGate__lint_status` that grant permission for specific MCP tools. When a server is renamed, the permission entries need a matching rename — this is a **one-time migration**, not part of the sync loop.

If you rename a server in canonical, also update the matching `mcp__<OldName>__*` entries in:
- `~/.claude/settings.json`
- `~/.claude.json` (`toolUsage` section)
- Any `.claude/settings.local.json` you find in project directories

Otherwise the user will be re-prompted for permissions on first use of the renamed tool (annoying but not dangerous).

### 3. `claude.ai` web connectors

Tools that appear as `mcp__claude_ai_*` (Gmail, Google Calendar, Hugging Face, Cloudflare, PDF Viewer, PubMed, bioRxiv, Indeed, Scholar Gateway, Vibe Prospecting, etc.) are **server-side connectors on claude.ai**, tied to the user's claude.ai account. They are enabled/disabled on the account itself via the claude.ai web UI. The canonical file and sync.py do not touch the account-level state.

**But Claude Code can filter them locally.** Claude Code has a per-project `disabledMcpServers` list inside `~/.claude.json` (at `projects["<project path>"].disabledMcpServers`). An entry of the form `"claude.ai <ConnectorDisplayName>"` hides that connector from Claude Code when working in that project. Claude Desktop does NOT read `~/.claude.json` — Desktop gets its connectors straight from the claude.ai account — so filtering in Claude Code does not affect Desktop.

**Helper script:** `~/.config/mcp/disable-claudeai-in-code.py`

This script adds a fixed blocklist of unwanted claude.ai connectors to every project in `~/.claude.json`. It is idempotent (existing disable entries are preserved; duplicates are never added). Run it after any new project is created in Claude Code, since new project entries start with empty disable lists.

```bash
python3 ~/.config/mcp/disable-claudeai-in-code.py --dry-run   # preview
python3 ~/.config/mcp/disable-claudeai-in-code.py             # apply
```

**Current Claude Code blocklist** (disabled in Code, still available in Desktop):
- `claude.ai Ahrefs`
- `claude.ai BioRender`
- `claude.ai BioRxiv` and `claude.ai bioRxiv` (both casings — duplicate connectors)
- `claude.ai Cloudflare Developer Platform (2)` (the unsuffixed `Cloudflare Developer Platform` is kept)
- `claude.ai HealthEx`
- `claude.ai Indeed`
- `claude.ai PubMed`
- `claude.ai Scholar Gateway`
- `claude.ai Synapse.org`
- `claude.ai Vibe Prospecting`

**Current Claude Code allowlist** (NOT in the blocklist; visible in both Code and Desktop):
- `claude.ai Gmail`
- `claude.ai Google Calendar`
- `claude.ai Cloudflare Developer Platform`
- `claude.ai Hugging Face`
- `claude.ai PDF Viewer`

To change the blocklist, edit the `BLOCKLIST` list at the top of `disable-claudeai-in-code.py` and re-run it. Name format matches Claude Code's internal representation exactly: `"claude.ai <DisplayName>"` — case and spacing must match or the disable will not take effect.

**To remove a connector from the account entirely** (removing it from both Desktop AND Code): use the claude.ai web UI under Settings → Connectors. The script in `~/.config/mcp/` cannot reach account-level state.

---

## Troubleshooting

**Sync fails with `JSONDecodeError`**
A client file was manually corrupted. Read the file, fix the JSON (usually a trailing comma or unbalanced brace), re-run sync.

**Server works in Claude Code but not in Claude Desktop**
Almost always a PATH issue. Claude Code inherits your shell PATH (pyenv, conda, `~/.local/bin`); Claude Desktop spawns with a minimal PATH. Fix: use an absolute path in the canonical `command` field.

Log location for Claude Desktop MCP failures: `~/Library/Logs/Claude/mcp-server-<ServerName>.log`.

**Server fails with `Failed to spawn process: No such file or directory`**
The `command` in canonical points at a binary that isn't on the client's PATH. Switch to an absolute path.

**Server fails with `ModuleNotFoundError`**
The `command` points at a Python interpreter that doesn't have the package installed. Either (a) use a different Python interpreter that has the package, or (b) use the package's venv entry point directly (e.g., `/Users/rohanvinaik/tools/ModelAtlas/.venv/bin/model-atlas`) instead of going through `uv run` or `python -m`.

Example of fix: `MentalAtlas` uses `/Users/rohanvinaik/miniconda3/bin/python3 -m personal_wiki.mcp.server` because the `personal_wiki` package is installed editable in the miniconda environment, not in the venv at `/Users/rohanvinaik/tools/personal-wiki/.venv/`.

**Kaggle fails OAuth / token issues**
The bearer token is hardcoded in the canonical `args` array. Rotate by editing canonical and re-syncing. The `mcp-remote` shim may also prompt for OAuth in a browser tab on first launch even with the token present — that's normal.

**Goose lost its built-in extensions (developer, todo, analyze, …)**
The sync script preserves every extension where `type != "stdio"`. If a platform extension disappeared, its `type` field was wrong. Check `~/.config/goose/config.yaml` and restore the correct `type`.

**A new client appeared on the machine and isn't getting synced**
Add it to the `CLIENTS` list in `~/.config/mcp/sync.py` with an appropriate adapter (`json_top_mcp_servers`, `json_embedded_mcp_servers`, or `goose_yaml` for YAML with platform extensions). If it needs a new schema, write a new adapter function and register it in `ADAPTERS`.

---

## MCP Tool Design Principles

**This section is a standalone guide for designing token-efficient MCP servers.** Every principle below has been validated empirically on a system with 16 MCP servers, 130+ tools on the largest server, and month-over-month usage analytics (Prism). These are overhead reductions with little to no impact on tool behavior.

### The cost model LLM developers don't see

MCP tools have three token costs. Most developers only think about (3):

1. **Ambient name cost**: Every registered tool's name appears in the LLM's system prompt on *every turn* of *every session* where the server is connected — even if the tool is never called. With deferred loading (Claude Code's `ToolSearch`), full schemas aren't sent, but the name list is always present. 130 tool names ≈ 1,300 tokens/turn. Across 100 turns × 99 sessions/month = ~13M tokens just for names to exist.

2. **Schema fetch cost**: When a tool is actually selected, its full JSON schema (name, description, parameter types, docstring) enters context and stays for the rest of the session. A 1,500-char docstring ≈ 375 tokens, permanently occupying the context window from that point forward.

3. **Response cost**: The tokens in the tool's return value. This is what most developers optimize. It is the *least* important of the three, because it happens once per call, not once per turn.

**The hierarchy: ambient > schema > response.** Reducing tool count from 130 to 8 saves more tokens than any response optimization ever could.

### Principle 1: Minimize tool count

Every tool you register taxes every turn of every session. The question is not "does this tool do something useful?" but "does it do something useful *often enough to justify its ambient cost across all sessions*?"

**Target: ≤15 tools per server.** Beyond that, consolidate related tools behind a single entry point with an `action` parameter or chain them internally.

Bad (9 separate tools):
```
mutation_run_sampling, mutation_run_full, mutation_decompose,
mutation_prescribe, mutation_prescribe_tests, mutation_validate_tests,
mutation_get_state, mutation_clear_state, mutation_refactor_loop
```

Good (1 tool):
```python
@mcp.tool()
def mutation(action: str, path: str, file: str = "", ...) -> str:
    """Run mutation analysis. Actions: sample, full, decompose, prescribe, validate, state, clear."""
```

Better (1 high-level tool that chains internally):
```python
@mcp.tool()
def improve_tests(path: str, file: str) -> str:
    """Analyze test quality and prescribe improvements."""
    sampling = _run_sampling(path, file)
    if sampling.has_survivors:
        return _prescribe(path, file)
    return _summary(sampling)
```

The "better" pattern is strictly superior: same CPU work, same output, one round-trip instead of two, no choreography knowledge required from the LLM.

### Principle 2: Trim docstrings to routing signals

The LLM uses tool descriptions for *routing* — deciding which tool to call. It does not need tutorials, examples, or detailed explanations. Tool names already carry most of the routing signal (`lint_files`, `mutation_decompose`, `controlplane_run` are self-describing).

A docstring needs exactly three things:
1. What the tool does (1 line)
2. When to call it, if not obvious from the name (1 line)
3. Parameter semantics, if not obvious from names and types (1 line per non-obvious param)

Bad (375 tokens):
```python
def controlplane_run(path: str, channels: list[str] | None = None, ...) -> str:
    """Run a comprehensive project health check across multiple dimensions.

    WHEN TO USE: At the start of a session to understand project state, or after
    significant changes. This is the most thorough single analysis available.

    Runs lint, test, dependency, git, and structure analysis in parallel channels.
    Each channel produces findings at info/warning/blocking severity. Results are
    persisted and queryable via controlplane_get_details.

    The compact output includes: channel summaries, top blockers, recommended
    next actions (sorted by ROI), and a work queue for systematic fixing.

    Args:
        path: Absolute path to the project root directory.
        channels: Which analysis channels to run. Default runs all.
            Available: lint, test, deps, git, structure, secrets, types.
        strictness: Threshold tuning. "relaxed" for exploration, "strict" for CI.
        scope: The scope of files to analyze. Defaults to "changed".
            Use "full_sweep" for project-wide refactoring (no 50-file cap).
        files: Explicit list of files to analyze when scope="files".
    """
```

Good (60 tokens):
```python
def controlplane_run(path: str, channels: list[str] | None = None, ...) -> str:
    """Full project health check (lint, tests, deps, git, structure).

    Args:
        channels: Analysis channels to run (default: all).
        scope: "changed" (default), "staged", "files", or "full_sweep".
    """
```

The LLM will call `controlplane_run` at session start because the *name* says "run" and the *server instructions* say to start with it — not because of a 15-line docstring.

### Principle 3: Disk-first responses

Heavy analysis results should be written to disk. The tool response returned to the LLM should be a slim pointer (~100 tokens) with:
- A summary (1-3 lines of the most important findings)
- An ID or file path for drill-down
- Available sections/actions for follow-up

```python
def tool_response(data, tool_name, project_root, summary, *, run_id=""):
    """Save full results to disk, return slim pointer to the LLM."""
    filepath = save_analysis(data, tool_name, project_root, run_id=run_id)
    return json.dumps({
        "analysis_id": run_id,
        "summary": summary,
        "file": filepath,
        "queryable_sections": list(classify_sections(data).keys()),
    }, separators=(",", ":"))
```

The drill-down pattern (Prism's design): every tool returns a `snapshot_id`. A single `details(snapshot_id, section)` tool lets the LLM navigate into the full data without re-running analysis. This replaces N detail-fetching tools with 1.

**Summary cap**: Hard-limit summary strings to ~1,500 chars (~375 tokens). Truncate with a note, never blow the budget.

**Auto-save guard**: If `json.dumps(result)` exceeds ~2KB, automatically save to disk and return a pointer instead. This catches tools that accidentally return large payloads.

### Principle 4: Chain workflows on CPU, not in the LLM

Every multi-tool workflow the LLM orchestrates costs:
- N tool calls × schema tokens (fetched once, occupying context forever)
- N round-trips of growing context (each turn re-sends full history)
- N opportunities for the LLM to make a choreography mistake

If a workflow is deterministic — "always run A, then if condition X run B, then return summary of both" — it should be a single tool that runs A→B on CPU and returns one response.

This is the core insight from the LintGate vision doc: **trade tokens for CPU compute.** The LLM is a narrow gap-filler that fires when symbolic paths fail. Everything deterministic runs on the CPU.

Pattern — the lite server approach:
```python
# Instead of exposing mutation_run_sampling + mutation_prescribe as separate tools:
@mcp.tool()
def improve_tests(path: str, file: str) -> str:
    """Analyze test quality and prescribe improvements."""
    sampling = _impl_mutation_run_sampling(path, file)
    if has_survivors(sampling):
        return _impl_mutation_prescribe(path, file)
    return format_clean_result(sampling)
```

The LLM doesn't need to know the two-step choreography. Same CPU work, same output, fewer tokens.

### Principle 5: Tiered tool surfaces

Not every consumer of your MCP server needs the same tools. Design for at least two tiers:

| Tier | Audience | Tools | Schema budget |
|------|----------|-------|---------------|
| **Lite** | Most sessions, local models, other projects | 6-10 high-level tools | ~800 tokens |
| **Full** | Working *on* the project itself, power users | All tools | ~21K tokens |

The lite server is the **default**. It exposes task-oriented tools (`check_project`, `improve_tests`, `simplify`) that internally chain the full machinery. The full server is opt-in for sessions where granular control is needed.

Implementation: two entry points in `pyproject.toml`:
```toml
[project.scripts]
my-tool-mcp = "my_tool.mcp_server:run_server"
my-tool-mcp-lite = "my_tool.mcp_server_lite:run_server"
```

The canonical MCP config (`~/.config/mcp/servers.json`) points at the lite entry point. Switch to full only when needed.

### Principle 6: Server instructions are per-turn overhead

The `instructions` string passed to `FastMCP()` appears in every turn's system prompt. It is the *most expensive text you control* because it cannot be deferred.

Budget: ~200 tokens max. Include only:
- Server identity (1 line)
- The 2-3 most important routing rules (when to call which tool)
- Nothing else

Bad (~500 tokens):
```python
mcp = FastMCP("LintGate", instructions=(
    "LintGate: code quality analysis for Python projects. "
    "Start with getting_started(path) for project-specific guidance...\n"
    "Essential workflow (6 core tools):\n"
    "  1. lint_files — lint files you just edited\n"
    "  2. lint_project — full project lint scan\n"
    # ... 20 more lines of workflow documentation
))
```

Good (~80 tokens):
```python
mcp = FastMCP("LintGate", instructions=(
    "Code quality for Python. Start: check_project(path). "
    "After edits: after_edit(path). Before commit: before_commit(path). "
    "Improve tests: improve_tests(path, file)."
))
```

### Principle 7: Compress response wire format

Use compact JSON separators everywhere:
```python
json.dumps(data, separators=(",", ":"), default=str)
```

This removes all whitespace from JSON output. On a 2KB response, this saves ~200-400 bytes (~50-100 tokens). Small per-call, but it compounds across thousands of calls.

### Principle 8: Use self-describing names, not documented names

If a tool needs a long description to explain what it does, rename it.

| Needs docs | Self-describing |
|---|---|
| `run` (run what?) | `check_project` |
| `analyze` (analyze what?) | `spec_file_analyze` |
| `execute` (execute what?) | `controlplane_execute` |
| `process` | Never use this name |

When the name carries the routing signal, the docstring can be minimal or empty. This is the cheapest possible token optimization — renaming costs zero runtime tokens.

### Principle 9: Use `.claudeignore` to exclude dead weight

99.4% of tokens in Claude Code sessions are input — the LLM reads 166x more than it writes. A `.claudeignore` file (`.gitignore` syntax) prevents Claude from ever reading specified files, keeping build artifacts, lock files, generated code, and vendored dependencies out of context entirely.

```gitignore
# .claudeignore
node_modules/
dist/
build/
*.lock
*.min.js
coverage/
.next/
__pycache__/
*.pyc
```

This is the single fastest win with zero behavioral tradeoff. A single rule (e.g., excluding `node_modules/`) can cut 30-40% of context in JS projects.

### Principle 10: Prompt caching prefix stability

Claude's API caches repeated content at the start of each request (system prompts, tool definitions, conversation prefix). Cache reads cost 10% of normal input price. But any change anywhere in the cached prefix invalidates everything after it.

**Design rule:** Place static content at the beginning of system prompts, varying content at the end. MCP server instructions should be stable across sessions — no timestamps, no dynamic counts, no "as of today" phrasing. If the instructions string changes every session, the cache breaks and you pay full price every turn.

Bad (cache-breaking):
```python
mcp = FastMCP("MyTool", instructions=(
    f"MyTool v{__version__} — last updated {date.today()}. "
    "15 tools available. ..."
))
```

Good (cache-stable):
```python
mcp = FastMCP("MyTool", instructions=(
    "MyTool: does X. Start with foo(path). After edits: bar(path)."
))
```

The version and date change every release/day, invalidating the cache for every session. The stable version caches once and stays cached.

### Quick audit checklist

Run this against any MCP server before deploying:

- [ ] **Tool count**: ≤15 tools? If not, consolidate.
- [ ] **Docstring budget**: Average docstring ≤200 chars? If not, trim.
- [ ] **Server instructions**: ≤200 tokens? If not, cut.
- [ ] **Response sizes**: Any tool returning >2KB? If so, save to disk.
- [ ] **Multi-step choreography**: Any workflow requiring 2+ sequential tool calls? If so, chain on CPU.
- [ ] **Lite surface**: Does a lite entry point exist for sessions that don't need full control? If not, build one.
- [ ] **Names**: Can you understand every tool's purpose from its name alone? If not, rename.
- [ ] **`.claudeignore`**: Are build artifacts, lock files, and generated code excluded? If not, add one.
- [ ] **Cache stability**: Do server instructions contain timestamps, versions, or dynamic counts? If so, remove them.

### Real-world impact (measured)

On a system with 16 MCP servers running for one month (99 sessions, 23.3B API tokens):

- **LintGate at 130 tools**: ~21K tokens of schema, ~1,300 tokens/turn of ambient name cost. Per-session average on LintGate project: 258M tokens.
- **LintGate lite at 8 tools**: ~800 tokens of schema, ~80 tokens/turn ambient. Projected savings: ~96% reduction in ambient overhead, ~85% reduction in schema cost when tools are fetched.
- **Prism at 7 tools with drill-down pattern**: Efficient, focused, 41M tokens for a comparable analytical session.

The difference is not in what the tools *do* — it's in what they cost to *exist*.

---

## Session-Level Token Efficiency

MCP tool design handles the *server-side* waste. This section handles the *client-side* waste — how the LLM behaves during sessions. These guidelines belong in the global `CLAUDE.md` (read once, cached at 1/10th price for every subsequent turn). They cost ~100 tokens to store and prevent thousands of wasted round-trips per month.

### The guidelines

```markdown
## Token efficiency
- Bash: chain dependent commands with `&&`. Parallelize independent commands as multiple tool calls in one message. Never sequential Bash>Bash when avoidable.
- Agent: try Grep/Glob first. Only spawn for genuinely multi-step work (>3 tool calls). Keep prompts to 3-5 sentences: task, context, output format. Don't repeat conversation history.
- Read: parallelize independent file reads. Use offset/limit for large files. Grep to locate, then Read the section.
- Sessions: compact or restart around 150 prompts. Use Continuity save_state for handoff.
```

### Why these specific rules

**Bash>Bash chains** are the single most common tool transition (13,724 occurrences/month, 71% of all Bash calls). Each sequential Bash call re-sends the entire context including the previous command's output. Chaining with `&&` or parallelizing as multiple tool calls in one message eliminates the round-trip.

**Agent spawns** account for 97% of monthly token volume (22.6B of 23.3B tokens). Each subagent gets its own context window with all MCP tool names, system prompts, and instructions. Many spawns are for tasks a direct Grep or Glob could handle in one call. The 3-5 sentence prompt rule prevents the model from dumping conversation history into agent prompts — the agent starts fresh and doesn't need it.

**Read>Read chains** (4,116/month) are sequential file reads that could be parallelized. Multiple Read calls in a single message run concurrently; sequential reads each pay the full context re-send cost.

**Session length** is the compound interest of waste. Every turn re-sends the full (possibly compressed) context. A 400-prompt session's later turns each carry hundreds of thousands of tokens of history. Splitting at ~150 prompts with explicit state handoff keeps per-turn cost manageable.

### Implementation: CLAUDE.md only, not hooks

These are behavioral guidelines, not enforcement rules. Hooks are the wrong mechanism because:

1. **Hooks cost tokens too.** A PreToolUse hook that returns "remember to chain bash commands" adds ~20 tokens × every tool call × every session. That's more than the CLAUDE.md section costs once (cached).
2. **The model follows CLAUDE.md instructions.** They are high-priority. A well-phrased guideline reliably changes behavior without per-call overhead.
3. **Hooks can't inspect intent.** A hook can see that the current tool is Bash and the previous was Bash, but it can't know whether the commands are actually chainable (they might depend on the output of the first).

The one exception: a **session length watchdog** is worth implementing as a hook because it fires once (at the threshold), not on every call.

Claude Code hooks don't expose a prompt counter. The workaround: register a `PreToolUse` hook that increments a per-session counter file. Tool calls outnumber user prompts (~3:1 average), so set the threshold proportionally:

```bash
# PreToolUse hook — counts tool invocations as a prompt proxy
# ~3 tool calls/prompt average -> threshold 450 ≈ 150 prompts
COUNTER="/tmp/.claude_tool_count_${CLAUDE_SESSION_ID}"
N=$(($(cat "$COUNTER" 2>/dev/null || echo 0) + 1))
echo "$N" > "$COUNTER"
if [ "$N" -eq 450 ]; then
    echo '{"message": "~150+ prompts — consider /compact or restart with save_state"}'
fi
```

In `settings.json`:
```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "",
        "command": "bash /path/to/session_watchdog.sh"
      }
    ]
  }
}
```

Cost: ~5 tokens/tool-call (counter I/O produces no output for 449 calls), ~20 tokens once at the threshold. Files in `/tmp/` are cleaned on reboot.

### Measured waste patterns (April 2026, 99 sessions)

| Pattern | Occurrences/month | Token impact | Fix |
|---------|-------------------|--------------|-----|
| Bash>Bash chains | 13,724 | ~686M (context re-sends) | `&&` chaining, parallel calls |
| Agent spawns | 1,108 (22.6B tokens) | 97% of monthly volume | Grep/Glob first, lean prompts |
| ToolSearch fetches | 1,116 | Schema loading overhead | Fewer MCP tools (Principle 1) |
| Read>Read chains | 4,116 | ~206M (context re-sends) | Parallel reads |
| Monster sessions (>200 prompts) | ~15 | ~12B of 23.3B monthly | Compact at 150, restart with state |

---

## History and rationale

Before this system existed, MCP server definitions lived in 8+ different config files scattered across the filesystem — one per client, plus per-project files, plus permission allowlists with their own tool-name entries. Each file drifted independently: different naming (kebab-case in some, PascalCase in others, mixed in the same file), different server lists, different command paths. Adding a new MCP server required remembering which files to update and in what order. Forgetting any file meant the server worked in some clients and not others.

The consolidation on 2026-04-05 unified all 8 client configs to a single canonical file, fixed the kebab-case / PascalCase inconsistency (the naming rule above), and deleted the 5 per-project `.mcp.json` files that were duplicating canonical servers under kebab-case names. The `sync.py` script is the enforcement mechanism: as long as every change flows through it, drift is impossible.

**The single most important rule for future models working on this system: if you find yourself about to edit `~/Library/Application Support/Claude/claude_desktop_config.json`, `~/.mcp.json`, `~/.cursor/mcp.json`, or any other client MCP config file directly — stop. That is drift. Edit `~/.config/mcp/servers.json` and run the sync script instead.**
