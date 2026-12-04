#!/usr/bin/env python3
"""Wayfinder Residual Analysis — CLI entry point.

For each ``sorry`` in the COEC proof corpus this tool:
  1. Extracts the enclosing theorem / def context (``_wf_parse``).
  2. Profiles 6-bank activation and retrieves top-16 Mathlib premises (``_wf_analyse``).
  3. Renders Aristotle-ready Markdown context files (``_wf_render``).

Output lands in ``context/wayfinder_proof_NN.md``.

Usage::

    # From the proofs/ directory:
    ../.venv/bin/python wayfinder_residuals.py

    # With overrides:
    ../.venv/bin/python wayfinder_residuals.py \\
        --lean-dir lean/ \\
        --db /path/to/proof_network_v3.db \\
        --out-dir context/

    # Profile-only (skip DB retrieval):
    ../.venv/bin/python wayfinder_residuals.py --no-retrieval

Notes
-----
* Entity embeddings are cached to ``context/.entity_cache.npz`` after the first run
  (60 K × 384-d).  Subsequent runs reuse the cache automatically.
* The DB contains Mathlib v4.27.0 entries; COEC proofs target v4.24.0.  Lemma names
  are stable for most standard results but may need minor adjustment in a handful of
  recently-renamed modules.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

import numpy as np

# Sibling modules — resolved at runtime when running from the proofs/ directory.
from _wf_analyse import (  # type: ignore[import]
    BankProfile,
    RetrievalResult,
    load_encoder,
    load_entity_corpus,
    profile_banks,
    retrieve_premises,
)
from _wf_parse import SorryBlock, parse_lean_file  # type: ignore[import]
from _wf_render import render_proof_context_file  # type: ignore[import]

# ---------------------------------------------------------------------------
# Default paths
# ---------------------------------------------------------------------------

_HERE = Path(__file__).parent
_DEFAULT_LEAN_DIR = _HERE / "lean"
_DEFAULT_DB = (
    Path(__file__).parent.parent.parent.parent
    / "Projects/Wayfinder/data/proof_network_v3.db"
)
_DEFAULT_OUT = _HERE / "context"


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------


def _choose_lean_file(lean_dir: Path, proof_num: int) -> Path | None:
    """Prefer the Aristotle-edited version when it exists."""
    for name in (
        f"proof_{proof_num:02d}_aristotle.lean",
        f"proof_{proof_num:02d}.lean",
    ):
        p = lean_dir / name
        if p.exists():
            return p
    return None


def _build_retrievals(
    blocks: list[SorryBlock],
    encoder: Any,
    entity_names: list[str],
    entity_type_pps: list[str],
    entity_embs: np.ndarray,
) -> list[RetrievalResult]:
    results = []
    for block in blocks:
        goal_text = block.signature + " " + block.context_before
        results.append(
            retrieve_premises(
                goal_text, encoder, entity_names, entity_type_pps, entity_embs
            )
        )
    return results


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------


def main(argv: list[str] | None = None) -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean-dir", type=Path, default=_DEFAULT_LEAN_DIR)
    parser.add_argument("--db", type=Path, default=_DEFAULT_DB)
    parser.add_argument("--out-dir", type=Path, default=_DEFAULT_OUT)
    parser.add_argument(
        "--no-retrieval",
        action="store_true",
        help="Skip DB retrieval (profile-only mode, no Mathlib premises)",
    )
    parser.add_argument(
        "--proofs",
        nargs="+",
        type=int,
        default=list(range(1, 26)),
        metavar="N",
        help="Proof numbers to process (default: 1-25)",
    )
    args = parser.parse_args(argv)

    args.out_dir.mkdir(parents=True, exist_ok=True)

    # Load retrieval infrastructure once
    encoder: Any = None
    entity_names: list[str] = []
    entity_type_pps: list[str] = []
    entity_embs: np.ndarray = np.empty((0, 384))

    if not args.no_retrieval:
        if not args.db.exists():
            print(
                f"[warn] DB not found at {args.db} — running without retrieval",
                file=sys.stderr,
            )
            args.no_retrieval = True
        else:
            print("[init] loading encoder …", flush=True)
            encoder = load_encoder()
            cache = args.out_dir / ".entity_cache.npz"
            entity_names, entity_type_pps, entity_embs = load_entity_corpus(
                args.db, cache
            )

    total_sorries = 0
    files_written = 0

    for proof_num in args.proofs:
        lean_file = _choose_lean_file(args.lean_dir, proof_num)
        if lean_file is None:
            continue

        blocks = parse_lean_file(lean_file)
        if not blocks:
            continue

        total_sorries += len(blocks)
        print(
            f"  proof_{proof_num:02d} ({lean_file.name}): {len(blocks)} sorries …",
            flush=True,
        )

        profiles: list[BankProfile] = [profile_banks(b) for b in blocks]

        if args.no_retrieval or encoder is None:
            retrievals: list[RetrievalResult] = [RetrievalResult() for _ in blocks]
        else:
            retrievals = _build_retrievals(
                blocks, encoder, entity_names, entity_type_pps, entity_embs
            )

        content = render_proof_context_file(
            proof_num, lean_file, blocks, profiles, retrievals
        )
        out_path = args.out_dir / f"wayfinder_proof_{proof_num:02d}.md"
        out_path.write_text(content, encoding="utf-8")
        files_written += 1

    print(
        f"\n[done] {total_sorries} sorries across {files_written} files → {args.out_dir}/",
        flush=True,
    )


if __name__ == "__main__":
    main()
