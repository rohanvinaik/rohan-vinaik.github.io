#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path
from typing import Dict, List

ROOT = Path("/Users/rohanvinaik/Projects/rohan-vinaik.github.io/papers/COEC/proofs")
LEAN_DIR = ROOT / "lean"
SCAN_JSON = ROOT / "reports" / "infra_scan_20260303.json"

MECHANICAL_PATTERNS = [
    r"unexpected token",
    r"Invalid `end`",
    r"Unknown constant",
    r"Unknown identifier",
    r"already been declared",
    r"failed to synthesize",
    r"No goals to be solved",
]


def classify_error(line: str) -> str:
    for p in MECHANICAL_PATTERNS:
        if re.search(p, line, flags=re.IGNORECASE):
            return "mechanical"
    if "Type mismatch" in line or "Tactic" in line or "unsolved goals" in line or "linarith failed" in line:
        return "hard"
    return "hard"


def build_target(target: str) -> Dict:
    proc = subprocess.run(
        ["lake", "-d", str(LEAN_DIR), "build", target],
        capture_output=True,
        text=True,
    )
    text = (proc.stdout or "") + "\n" + (proc.stderr or "")
    errors = [ln for ln in text.splitlines() if "error:" in ln]

    mech, hard = [], []
    for err in errors:
        (mech if classify_error(err) == "mechanical" else hard).append(err)

    return {
        "target": target,
        "ok": proc.returncode == 0,
        "mechanical": mech[:8],
        "hard": hard[:8],
    }


def failing_targets_from_scan() -> List[str]:
    data = json.loads(SCAN_JSON.read_text(encoding="utf-8"))
    return [x["target"] for x in data.get("proofs", []) if not x.get("ok", False)]


def main() -> None:
    ap = argparse.ArgumentParser(description="Fast triage for COEC Lean proofs")
    ap.add_argument("--targets", type=str, default="", help="Comma-separated Lake targets")
    ap.add_argument("--failing-only", action="store_true", help="Use failing targets from latest infra scan")
    ap.add_argument("--write-md", action="store_true", help="Write markdown hard-blocker summary")
    args = ap.parse_args()

    targets: List[str]
    if args.targets:
        targets = [t.strip() for t in args.targets.split(",") if t.strip()]
    elif args.failing_only:
        targets = failing_targets_from_scan()
    else:
        targets = [f"proof_{i:02d}" for i in range(1, 26)]

    results = [build_target(t) for t in targets]

    out = {
        "timestamp": datetime.now().isoformat(timespec="seconds"),
        "targets": results,
        "ok": sum(1 for r in results if r["ok"]),
        "fail": sum(1 for r in results if not r["ok"]),
    }

    out_json = ROOT / "reports" / "fast_triage_latest.json"
    out_json.write_text(json.dumps(out, indent=2), encoding="utf-8")
    print(str(out_json))
    print("ok", out["ok"])
    print("fail", out["fail"])

    if args.write_md:
        lines = [
            "# Hard Blockers (Auto-Triage)",
            "",
            f"Generated: {out['timestamp']}",
            "",
            "## Hard / Non-trivial blockers",
        ]
        for r in results:
            if r["ok"]:
                continue
            if not r["hard"]:
                continue
            lines.append(f"- {r['target']}")
            for h in r["hard"][:4]:
                lines.append(f"  - {h}")

        lines.append("")
        lines.append("## Mechanical / fast-fix leftovers")
        for r in results:
            if r["ok"]:
                continue
            if not r["mechanical"]:
                continue
            lines.append(f"- {r['target']}")
            for m in r["mechanical"][:4]:
                lines.append(f"  - {m}")

        out_md = ROOT / "reports" / "hard_blockers_latest.md"
        out_md.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(str(out_md))


if __name__ == "__main__":
    main()
