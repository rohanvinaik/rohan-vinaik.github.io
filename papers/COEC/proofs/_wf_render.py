"""Context-file renderer — formats SorryBlock + profile + retrieval as Markdown."""

from __future__ import annotations

import json
import textwrap

from _wf_analyse import BankProfile, RetrievalResult, get_strategy  # type: ignore[import]
from _wf_parse import SorryBlock  # type: ignore[import]

# ---------------------------------------------------------------------------
# Domain natural-language labels
# ---------------------------------------------------------------------------

_DOMAIN_NL: dict[str, str] = {
    "functional_analysis": "functional analysis (Hilbert/Banach spaces)",
    "topology":            "topology (compactness, continuity, homotopy)",
    "measure_theory":      "measure theory (integration, probability)",
    "information_theory":  "information theory (entropy, KL divergence)",
    "computability":       "computability theory (Turing machines, decidability)",
    "optimization":        "optimization (gradient descent, Lyapunov stability)",
    "category_theory":     "category theory (functors, sheaves, adjoints)",
    "algebra":             "algebra (rings, modules, linear maps)",
    "complexity":          "complexity theory (NP, SAT, space complexity)",
    "thermodynamics":      "thermodynamics (Landauer bound, entropy production)",
    "quantum":             "quantum computing (Grover search, unitaries)",
    "hypervector":         "hypervector computing (JL lemma, Hamming codes)",
    "general":             "general mathematics",
}

_BADGE: dict[str, str] = {
    "PROOF":      "🔵 PROOF",
    "AXIOM":      "🟡 AXIOM",
    "DEFINITION": "🟣 DEFINITION",
    "FALSE":      "🔴 FALSE AS STATED",
}

# ---------------------------------------------------------------------------
# Formatting helpers
# ---------------------------------------------------------------------------


def _fmt_bank_table(profile: BankProfile) -> str:
    rows = [
        ("STRUCTURE",    profile.structure,
         "quantifier density, structural complexity"),
        ("DOMAIN",       profile.domain_score,
         _DOMAIN_NL.get(profile.domain, profile.domain)),
        ("DEPTH",        profile.depth,
         "multi-step reasoning / intermediate lemmas required"),
        ("AUTOMATION",   profile.automation,
         "likelihood hammer/decide can close without hints"),
        ("CONTEXT",      profile.context_richness,
         "richness of available named hypotheses"),
        ("DECOMPOSITION", profile.decomposition,
         "conjunction / quantifier nesting requiring split"),
    ]
    header = "| Bank | Score | Signal |\n|------|-------|--------|\n"
    body = "\n".join(f"| **{r[0]}** | {r[1]:.0%} | {r[2]} |" for r in rows)
    return header + body


def _fmt_tactics(profile: BankProfile, threshold: float = 0.25) -> str:
    active = sorted(
        ((k, v) for k, v in profile.tactic_families.items() if v >= threshold),
        key=lambda x: -x[1],
    )
    if not active:
        return "*No tactic families strongly activated — try `aesop` / `exact?`.*"
    return ", ".join(f"**{k}** ({v:.0%})" for k, v in active)


def _fmt_premises(result: RetrievalResult, top: int = 12) -> str:
    if not result.candidates:
        return "*No retrieval results — DB not loaded.*"
    lines = []
    for i, (name, tp, score) in enumerate(result.candidates[:top], 1):
        short_tp = tp[:120].replace("\n", " ") + ("…" if len(tp) > 120 else "")
        lines.append(f"{i}. `{name}` ({score:.3f})  \n   *{short_tp}*")
    return "\n".join(lines)


def _compress_signature(sig: str, max_chars: int = 600) -> str:
    lines = [ln for ln in sig.splitlines() if not ln.strip().startswith("/")]
    compressed = "\n".join(lines).strip()
    if len(compressed) > max_chars:
        compressed = compressed[:max_chars] + "\n  -- [signature truncated]"
    return compressed


def _nl_goal_summary(block: SorryBlock, profile: BankProfile) -> str:
    kind_str = {
        "PROOF":      "prove",
        "AXIOM":      "axiomatize (well-known undecidable/uncomputable result)",
        "DEFINITION": "provide a noncomputable implementation for",
        "FALSE": (
            "NOTE: this statement may be FALSE as stated — fix the definition or "
            "strengthen hypotheses before attempting to prove"
        ),
    }[block.classification]
    domain_nl = _DOMAIN_NL.get(profile.domain, profile.domain)
    return (
        f"Goal: {kind_str} `{block.block_name}` — a result in {domain_nl}. "
        f"File `{block.file.name}` line {block.line_no}. "
        f"Structure {profile.structure:.0%}, depth {profile.depth:.0%}, "
        f"automation likelihood {profile.automation:.0%}."
    )


# ---------------------------------------------------------------------------
# Section renderer
# ---------------------------------------------------------------------------


def render_sorry_section(
    idx: int,
    block: SorryBlock,
    profile: BankProfile,
    retrieval: RetrievalResult,
) -> str:
    strategy = get_strategy(profile, block.classification)
    sig = _compress_signature(block.signature)
    badge = _BADGE[block.classification]

    section = f"""
---

## Sorry {idx}: `{block.block_name}` — {badge}

> {_nl_goal_summary(block, profile)}

### Lean Signature

```lean
{sig}
```

### Wayfinder 6-Bank Profile

{_fmt_bank_table(profile)}

**Active tactic families:** {_fmt_tactics(profile)}

### Top Mathlib Premises (semantic retrieval, Mathlib v4.27.0)

{_fmt_premises(retrieval)}

> ⚠️ Lemma names are from Mathlib v4.27.0 — verify against pinned v4.24.0 if needed.

### Proof Strategy

{textwrap.fill(strategy, 100) if strategy else '*No domain-specific strategy — use `exact?` / `apply?`.*'}
"""

    if block.classification == "AXIOM":
        section += f"""
### Compressed Aristotle Instruction

Replace the `sorry` with:
```lean
axiom {block.block_name} : <copy type from signature above>
-- Source: [cite mathematical reference]
```
Downstream theorems that reference `{block.block_name}` then compile without sorry.
"""
    elif block.classification == "FALSE":
        section += """
### Compressed Aristotle Instruction

**Do not attempt to prove this as-is.** Fix the definition or add missing hypotheses
(see strategy above), then re-submit to Aristotle.
"""
    elif block.classification == "DEFINITION":
        section += f"""
### Compressed Aristotle Instruction

Provide a noncomputable implementation for `{block.block_name}`:
```lean
noncomputable def {block.block_name} ... :=
  Classical.choice ⟨..., ...⟩  -- or an explicit construction
```
"""
    return section


# ---------------------------------------------------------------------------
# File renderer
# ---------------------------------------------------------------------------


def render_proof_context_file(
    proof_num: int,
    file_path: "SorryBlock.file",  # type: ignore[type-arg]
    blocks: list[SorryBlock],
    profiles: list[BankProfile],
    retrievals: list[RetrievalResult],
) -> str:
    class_counts = {
        c: sum(1 for b in blocks if b.classification == c)
        for c in ("PROOF", "AXIOM", "DEFINITION", "FALSE")
        if any(b.classification == c for b in blocks)
    }
    header = f"""# Wayfinder Context: proof_{proof_num:02d} — `{file_path.name}`

**Generated by:** `wayfinder_residuals.py`
**Total sorries:** {len(blocks)}
**Classifications:** {json.dumps(class_counts)}

## How to use this file

Pass this document as context to Aristotle's natural-language interface.
- **PROOF** sorries: attempt the strategy + use the listed Mathlib premises as hints.
- **AXIOM** entries: replace sorry with the given `axiom` declaration.
- **DEFINITION** entries: provide an explicit noncomputable implementation.
- **FALSE** entries: fix the definition/hypotheses first, then re-run.
"""
    sections = [
        render_sorry_section(i + 1, b, p, r)
        for i, (b, p, r) in enumerate(zip(blocks, profiles, retrievals))
    ]
    return header + "\n".join(sections)
