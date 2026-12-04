"""Lean 4 sorry extraction — parses source files into ``SorryBlock`` records."""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

# ---------------------------------------------------------------------------
# Data structure
# ---------------------------------------------------------------------------


@dataclass
class SorryBlock:
    """A single ``sorry`` extracted from a Lean source file."""

    file: Path
    line_no: int          # 1-based
    block_kind: str       # "theorem" | "lemma" | "def" | "noncomputable def" | "unknown"
    block_name: str
    signature: str        # full type signature (name + params + return type)
    context_before: str   # lines inside the proof preceding this sorry
    surrounding_comment: str  # doc-comment / block comment just above the block
    classification: str = "PROOF"   # PROOF | AXIOM | DEFINITION | FALSE


# ---------------------------------------------------------------------------
# Classification keyword tables
# ---------------------------------------------------------------------------

_AXIOM_SIGNALS = frozenset({
    "undecidable",
    "not_computable",
    "turing 1936",
    "rado 1962",
    "requires axiom",
    "axiom-dependent",
    "axiom dependency",
    "well-established",
    "halting problem",
})

_FALSE_SIGNALS = frozenset({
    "negated by aristotle",
    "false as stated",
    "aristotle proved the negation",
    "this theorem is false",
    "note: this theorem is false",
    "aristotle found this block to be false",
})

# ---------------------------------------------------------------------------
# Block-comment mask
# ---------------------------------------------------------------------------

_BLOCK_START_RE = re.compile(
    r"^(noncomputable\s+def|def\s|lemma\s|theorem\s|abbrev\s|structure\s|instance\s)",
    re.MULTILINE,
)
_NAME_RE = re.compile(
    r"^(?:noncomputable\s+)?(?:private\s+)?(?:protected\s+)?"
    r"(?:theorem|lemma|def|abbrev)\s+(\w[\w.']*)"
)


def _build_block_comment_mask(lines: list[str]) -> list[bool]:
    """Return a per-line bool: True when a line is inside a ``/- … -/`` block."""
    in_block = False
    mask: list[bool] = []
    for line in lines:
        if in_block:
            mask.append(True)
            if "-/" in line:
                in_block = False
        else:
            open_pos = line.find("/-")
            close_pos = line.find("-/")
            if open_pos != -1 and (close_pos == -1 or close_pos < open_pos):
                in_block = True
                mask.append(True)
            else:
                mask.append(False)
    return mask


# ---------------------------------------------------------------------------
# Block extraction helpers
# ---------------------------------------------------------------------------


def _extract_block_containing_line(lines: list[str], sorry_idx: int) -> tuple[int, int]:
    start = sorry_idx
    for i in range(sorry_idx, -1, -1):
        if _BLOCK_START_RE.match(lines[i]):
            start = i
            break
    end = len(lines)
    for i in range(start + 1, len(lines)):
        stripped = lines[i].strip()
        if not stripped or stripped.startswith("--") or stripped.startswith("/-"):
            continue
        if _BLOCK_START_RE.match(lines[i]) and i > start + 2:
            end = i
            break
    return start, end


def _extract_doc_comment(lines: list[str], block_start: int) -> str:
    fragments: list[str] = []
    i = block_start - 1
    while i >= 0:
        stripped = lines[i].strip()
        if stripped.startswith("/--") or stripped.startswith("/-!"):
            fragments.insert(0, stripped)
            break
        if stripped.startswith("--") or stripped.startswith("-/") or stripped == "":
            fragments.insert(0, stripped)
            i -= 1
            continue
        break
    return "\n".join(fragments).strip()


def _classify_sorry(block_kind: str, block_lines: list[str], doc_comment: str) -> str:
    if block_kind in ("def", "noncomputable def"):
        return "DEFINITION"
    combined = ("\n".join(block_lines) + "\n" + doc_comment).lower()
    for sig in _FALSE_SIGNALS:
        if sig in combined:
            return "FALSE"
    for sig in _AXIOM_SIGNALS:
        if sig in combined:
            return "AXIOM"
    return "PROOF"


# ---------------------------------------------------------------------------
# Public API
# ---------------------------------------------------------------------------


def parse_lean_file(path: Path) -> list[SorryBlock]:
    """Extract all ``sorry`` blocks from a Lean 4 source file."""
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    block_comment = _build_block_comment_mask(lines)
    results: list[SorryBlock] = []

    for idx, line in enumerate(lines):
        stripped = line.strip()
        if "sorry" not in stripped:
            continue
        if block_comment[idx] or stripped.startswith("--"):
            continue
        if re.search(r"\bsorry\b", stripped) is None:
            continue

        start, end = _extract_block_containing_line(lines, idx)
        block_lines = lines[start:end]
        block_text = "\n".join(block_lines)
        doc_comment = _extract_doc_comment(lines, start)

        first = lines[start].strip()
        kind_match = re.match(
            r"^(noncomputable\s+def|private\s+def|def|lemma|theorem|abbrev|structure|instance)",
            first,
        )
        block_kind = kind_match.group(1).strip() if kind_match else "unknown"

        name_match = _NAME_RE.match(lines[start])
        block_name = name_match.group(1) if name_match else "<anonymous>"

        sig_end_re = re.compile(r":=\s*(by|do)?\s*$", re.MULTILINE)
        sig_match = sig_end_re.search(block_text)
        signature = (
            block_text[: sig_match.start()].strip() if sig_match
            else block_text[:300].strip()
        )

        sorry_in_block = idx - start
        context_slice = block_lines[max(0, sorry_in_block - 20) : sorry_in_block]
        context_before = "\n".join(context_slice).strip()

        classification = _classify_sorry(block_kind, block_lines, doc_comment)

        results.append(SorryBlock(
            file=path,
            line_no=idx + 1,
            block_kind=block_kind,
            block_name=block_name,
            signature=signature,
            context_before=context_before,
            surrounding_comment=doc_comment,
            classification=classification,
        ))

    return results
