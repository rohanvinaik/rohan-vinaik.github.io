#!/usr/bin/env python3
"""
COEC Proof Runner - Single Proof Execution

Runs Aristotle on ONE proof at a time with ONLY:
- The lean file for that proof
- The context file for that specific proof (context/proof_XX_context.md)

This maximizes solution efficiency by keeping context minimal and focused.

Usage:
    python run_stage.py proof 2      # Run proof 02 only
    python run_stage.py proof 4      # Run proof 04 only
    python run_stage.py sequence     # Run proofs 02-08 in dependency order
    python run_stage.py status       # Show status of all proofs
    python run_stage.py 0            # (Legacy) Run stage 0
"""

import os
import re
import subprocess
import sys
import json
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Tuple, Set

# Directories
SCRIPT_DIR = Path(__file__).parent
LEAN_DIR = SCRIPT_DIR / "lean"
LOG_DIR = SCRIPT_DIR / "logs"
CONTEXT_DIR = SCRIPT_DIR / "context"  # Individual context files per proof
LOG_DIR.mkdir(exist_ok=True)

# Shared definitions file (used by all proofs)
SHARED_DEFS_FILE = LEAN_DIR / "COEC_Shared.lean"

# Proof execution sequence (dependency order)
# NOTE: 01, 04, 05 proven. 08 has 1 sorry (negated theorem - cannot fix).
# Running proofs that still have fixable sorries:
PROOF_SEQUENCE = [2, 3, 6, 7]

# Log file
LOG_FILE = LOG_DIR / f"coec_proofs_{datetime.now().strftime('%Y%m%d_%H%M%S')}.log"
LATEST_LOG = LOG_DIR / "latest.log"

# Stage definitions (stage -> proof_ids)
STAGES = {
    0: [1],
    1: [2, 4],
    2: [3, 5],
    3: [6, 7, 8],
    4: [9, 10, 11, 14, 15],
    5: [12, 13],
    6: [16, 17],
    7: [18, 19],
    8: [21, 22, 23],
    9: [20, 24, 25],
}

# Proof dependencies (proof_id -> list of required proof_ids)
DEPENDENCIES = {
    1: [],           # Foundation - no deps
    2: [1],          # Fixed-point depends on well-formedness
    3: [1],          # Lyapunov depends on well-formedness
    4: [1],          # Info gain depends on well-formedness
    5: [1, 3],       # Free energy depends on Lyapunov
    6: [1, 2],       # Turing universality
    7: [6],          # Busy Beaver depends on Turing universality
    8: [6],          # Catalytic space depends on Turing universality
    9: [1, 2],       # Sheaf cohomology
    10: [1],         # Persistent homology
    11: [1],         # Johnson-Lindenstrauss
    12: [2, 9],      # PoC ledger security
    13: [1, 4],      # Runtime drift
    14: [3],         # Polyak-Lojasiewicz depends on Lyapunov
    15: [6],         # Categorical product
    16: [6],         # COEC to SAT
    17: [2, 3],      # Convex COEC
    18: [6],         # Quantum COEC
    19: [4, 6],      # Landauer bound
    20: [5, 9],      # Sheafified Active Inference
    21: [9, 10],     # Homotopy lifting
    22: [11],        # Hypervector error correction
    23: [2, 9],      # Distributed consensus
    24: [2, 4, 6],   # Probabilistic completeness
    25: [3, 9, 10],  # Index theorem
}

PROOF_NAMES = {
    1: "Well-formedness of 7-tuple ontology",
    2: "Fixed-point guarantee for constraint operators",
    3: "Lyapunov convergence for COEC systems",
    4: "Information gain non-negativity under constraints",
    5: "Free energy equivalence to Active Inference",
    6: "Turing universality of COEC",
    7: "Busy Beaver uncomputability bound",
    8: "Catalytic space compression theorem",
    9: "Sheaf cohomology gluing for global consistency",
    10: "Persistent homology stability",
    11: "Johnson-Lindenstrauss hypervector bounds",
    12: "Proof-of-Constraint ledger security",
    13: "Runtime drift audit via concentration",
    14: "Polyak-Lojasiewicz convergence rate",
    15: "Categorical product preserves complexity",
    16: "COEC to SAT polynomial reduction",
    17: "Convex COEC tractability",
    18: "Quantum COEC Grover speedup",
    19: "Landauer bound for COEC transitions",
    20: "Sheafified Active Inference equivalence",
    21: "Homotopy lifting for constraint robustness",
    22: "Hypervector error-correcting capacity",
    23: "Distributed COEC fixed-point consensus",
    24: "Probabilistic completeness of COEC search",
    25: "Index theorem for COEC manifolds",
}

def log(msg: str, also_print: bool = True):
    """Log message to file and optionally print."""
    timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    line = f"[{timestamp}] {msg}"
    with open(LOG_FILE, "a") as f:
        f.write(line + "\n")
    with open(LATEST_LOG, "a") as f:
        f.write(line + "\n")
    if also_print:
        print(line)

def count_sorries(code: str) -> int:
    """Count sorry occurrences."""
    return len(re.findall(r'\bsorry\b', code))

def get_completed_proofs() -> List[Path]:
    """Get list of completed aristotle proof files (sorries = 0)."""
    completed = []
    for pid in range(1, 26):
        aristotle_file = LEAN_DIR / f"proof_{pid:02d}_aristotle.lean"
        if aristotle_file.exists():
            content = aristotle_file.read_text()
            if count_sorries(content) == 0:
                completed.append(aristotle_file)
    return completed

def get_dependency_context(proof_id: int) -> List[Path]:
    """Get completed proofs that this proof depends on."""
    deps = DEPENDENCIES.get(proof_id, [])
    context_files = []

    for dep_id in deps:
        # Check for completed aristotle version first
        aristotle_file = LEAN_DIR / f"proof_{dep_id:02d}_aristotle.lean"
        original_file = LEAN_DIR / f"proof_{dep_id:02d}.lean"

        if aristotle_file.exists():
            context_files.append(aristotle_file)
        elif original_file.exists():
            context_files.append(original_file)

    return context_files

def run_single_proof(proof_id: int) -> Tuple[str, str, int, int]:
    """
    Run Aristotle on a SINGLE proof with ONLY its specific context file.

    Context is MINIMAL:
    - ONLY context/proof_XX_context.md for that proof
    - NO other files

    Returns: (status, output, sorries_before, sorries_after)
    """
    lean_file = LEAN_DIR / f"proof_{proof_id:02d}.lean"
    output_file = LEAN_DIR / f"proof_{proof_id:02d}_aristotle.lean"
    context_file = CONTEXT_DIR / f"proof_{proof_id:02d}_context.md"

    if not lean_file.exists():
        return "missing", f"File not found: {lean_file}", 0, 0

    original = lean_file.read_text()
    sorries_before = count_sorries(original)

    log(f"Running Aristotle on proof_{proof_id:02d}.lean")
    log(f"  Sorries before: {sorries_before}")

    try:
        env = os.environ.copy()
        env["ARISTOTLE_API_KEY"] = "arstl_eQ0cUdetXvxZVDbisQhIZX1IHDC-Mj7ahWbveWzAYr8"

        cmd = [
            "aristotle",
            "prove-from-file",
            str(lean_file),
            "--no-validate-lean-project",
            "--no-auto-add-imports",
            "--output-file", str(output_file)
        ]

        # Add context files: shared definitions + proof-specific context
        context_files = []

        # 1. Add shared definitions file (COEC_Shared.lean) - contains common axioms and structures
        if SHARED_DEFS_FILE.exists():
            context_files.append(str(SHARED_DEFS_FILE))
            log(f"  Shared defs: {SHARED_DEFS_FILE.name}")
        else:
            log(f"  Warning: Shared definitions not found at {SHARED_DEFS_FILE}")

        # 2. Add proof-specific context file
        if context_file.exists():
            context_files.append(str(context_file))
            log(f"  Context: {context_file.name}")
        else:
            log(f"  Warning: No context file found at {context_file}")

        # Add all context files to command
        if context_files:
            cmd.append("--context-files")
            cmd.extend(context_files)

        log(f"  Starting Aristotle...")
        result = subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            cwd=LEAN_DIR,
            env=env
        )

        output = result.stdout + result.stderr

        # Read result
        if output_file.exists():
            filled = output_file.read_text()
            sorries_after = count_sorries(filled)
        else:
            filled = original
            sorries_after = sorries_before

        # Determine status
        if sorries_after == 0:
            status = "proven"
        elif sorries_after < sorries_before:
            status = "partial"
        elif "error" in output.lower() or "failed" in output.lower():
            status = "error"
        else:
            status = "unchanged"

        symbol = {"proven": "✓", "partial": "◐", "error": "✗", "unchanged": "○"}.get(status, "?")
        log(f"  {symbol} {status} (sorries: {sorries_before} → {sorries_after})")

        return status, output, sorries_before, sorries_after

    except FileNotFoundError:
        return "error", "Aristotle CLI not found", sorries_before, sorries_before
    except Exception as e:
        return "error", str(e), sorries_before, sorries_before


def run_proof_sequence(skip_completed: bool = True):
    """Run proofs 02-08 in dependency order, one at a time.

    Args:
        skip_completed: If True, skip proofs that are already fully proven (0 sorries)
    """
    # Determine which proofs to run
    proofs_to_run = []
    skipped = []

    for proof_id in PROOF_SEQUENCE:
        aristotle_file = LEAN_DIR / f"proof_{proof_id:02d}_aristotle.lean"
        if skip_completed and aristotle_file.exists():
            content = aristotle_file.read_text()
            if count_sorries(content) == 0:
                skipped.append(proof_id)
                continue
        proofs_to_run.append(proof_id)

    log(f"\n{'='*60}")
    if skipped:
        log(f"SKIPPING COMPLETED PROOFS: " + ", ".join(f"{p:02d}" for p in skipped))
    log("RUNNING PROOF SEQUENCE: " + " → ".join(f"{p:02d}" for p in proofs_to_run))
    log(f"{'='*60}\n")

    results = {}

    for proof_id in proofs_to_run:
        name = PROOF_NAMES.get(proof_id, "Unknown")
        log(f"\n{'='*40}")
        log(f"[{proof_id:02d}] {name}")
        log(f"{'='*40}")

        status, output, before, after = run_single_proof(proof_id)
        results[proof_id] = {
            "status": status,
            "name": name,
            "sorries_before": before,
            "sorries_after": after
        }

        # Save result for this proof
        result_file = LOG_DIR / f"proof_{proof_id:02d}_result.json"
        with open(result_file, "w") as f:
            json.dump(results[proof_id], f, indent=2)

        # If not proven, log the output preview
        if status != "proven" and output:
            log(f"  Output preview: {output[:300]}...")

    # Final summary
    log(f"\n{'='*60}")
    log("SEQUENCE COMPLETE")
    log(f"{'='*60}")

    proven = sum(1 for r in results.values() if r["status"] == "proven")
    partial = sum(1 for r in results.values() if r["status"] == "partial")
    unchanged = sum(1 for r in results.values() if r["status"] == "unchanged")

    log(f"Proven: {proven}/{len(PROOF_SEQUENCE)}, Partial: {partial}, Unchanged: {unchanged}")

    for pid in PROOF_SEQUENCE:
        r = results[pid]
        symbol = {"proven": "✓", "partial": "◐", "error": "✗", "unchanged": "○"}.get(r["status"], "?")
        log(f"  [{pid:02d}] {symbol} {r['status']}: {r['name'][:40]}")

    return results


# Legacy function for backward compatibility
def run_aristotle(proof_id: int) -> Tuple[str, str, int, int]:
    """Legacy wrapper - now calls run_single_proof."""
    return run_single_proof(proof_id)

def run_stage(stage: int, dry_run: bool = False) -> Dict:
    """Run all proofs in a stage."""
    if stage not in STAGES:
        log(f"Invalid stage: {stage}. Valid stages: 0-9")
        return {}

    proof_ids = STAGES[stage]
    log(f"\n{'='*60}")
    log(f"STAGE {stage}: Proofs {proof_ids}")
    log(f"{'='*60}")

    # Show what completed proofs are available as context
    completed = get_completed_proofs()
    if completed:
        log(f"Available as context: {[p.stem for p in completed]}")

    results = {}

    for pid in proof_ids:
        name = PROOF_NAMES.get(pid, "Unknown")
        deps = DEPENDENCIES.get(pid, [])
        log(f"\n[{pid:02d}] {name}")
        if deps:
            log(f"     Dependencies: {deps}")

        if dry_run:
            log(f"  [DRY RUN] Would run Aristotle on proof_{pid:02d}.lean")
            results[pid] = {"status": "dry_run", "name": name}
        else:
            status, output, before, after = run_aristotle(pid)

            symbol = {
                "proven": "✓",
                "partial": "◐",
                "error": "✗",
                "unchanged": "○",
                "missing": "?"
            }.get(status, "?")

            log(f"  {symbol} {status} (sorries: {before} → {after})")

            if status == "error" and output:
                error_lines = output.strip().split('\n')[:5]
                for line in error_lines:
                    log(f"    {line}")

            results[pid] = {
                "status": status,
                "name": name,
                "sorries_before": before,
                "sorries_after": after,
                "dependencies": deps,
                "output_preview": output[:500] if output else ""
            }

    # Summary
    log(f"\n--- Stage {stage} Summary ---")
    proven = sum(1 for r in results.values() if r.get("status") == "proven")
    partial = sum(1 for r in results.values() if r.get("status") == "partial")
    log(f"  Proven: {proven}, Partial: {partial}, Total: {len(results)}")
    for pid, res in results.items():
        log(f"  [{pid:02d}] {res['status']}: {res['name'][:40]}")

    return results

def run_all_stages(dry_run: bool = False):
    """Run all stages sequentially."""
    log("\n" + "="*60)
    log("RUNNING ALL STAGES (0-9)")
    log("="*60)

    all_results = {}
    for stage in range(10):
        results = run_stage(stage, dry_run)
        all_results[stage] = results

        # Save intermediate results
        results_file = LOG_DIR / f"stage_{stage}_results.json"
        with open(results_file, "w") as f:
            json.dump(results, f, indent=2)

    # Final summary
    log("\n" + "="*60)
    log("FINAL SUMMARY")
    log("="*60)

    total_proven = 0
    total_partial = 0
    total_unchanged = 0

    for stage, results in all_results.items():
        proven = sum(1 for r in results.values() if r.get("status") == "proven")
        partial = sum(1 for r in results.values() if r.get("status") == "partial")
        unchanged = sum(1 for r in results.values() if r.get("status") == "unchanged")
        total_proven += proven
        total_partial += partial
        total_unchanged += unchanged
        log(f"Stage {stage}: {proven} proven, {partial} partial, {unchanged} unchanged")

    log(f"\nTOTAL: {total_proven}/25 proven, {total_partial} partial, {total_unchanged} unchanged")

    return all_results

def show_status():
    """Show status of all proof files."""
    log("\n=== COEC Proof Status ===\n")

    for stage in sorted(STAGES.keys()):
        log(f"Stage {stage}:")
        for pid in STAGES[stage]:
            name = PROOF_NAMES.get(pid, "Unknown")
            deps = DEPENDENCIES.get(pid, [])
            lean_file = LEAN_DIR / f"proof_{pid:02d}.lean"
            aristotle_file = LEAN_DIR / f"proof_{pid:02d}_aristotle.lean"

            if not lean_file.exists():
                status = "MISSING"
            elif aristotle_file.exists():
                orig_sorries = count_sorries(lean_file.read_text())
                new_sorries = count_sorries(aristotle_file.read_text())
                if new_sorries == 0:
                    status = f"✓ PROVEN"
                elif new_sorries < orig_sorries:
                    status = f"◐ PARTIAL ({orig_sorries}→{new_sorries})"
                else:
                    status = f"○ ATTEMPTED ({orig_sorries}→{new_sorries})"
            else:
                sorries = count_sorries(lean_file.read_text())
                status = f"PENDING ({sorries} sorries)"

            dep_str = f" [deps: {deps}]" if deps else ""
            log(f"  [{pid:02d}] {status}: {name[:40]}{dep_str}")
        log("")

def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return

    cmd = sys.argv[1]

    # Initialize log
    log(f"COEC Proof Runner started")
    log(f"Log file: {LOG_FILE}")

    if cmd == "proof":
        # Run a single proof: python run_stage.py proof 2
        if len(sys.argv) < 3:
            print("Usage: python run_stage.py proof <proof_number>")
            print("Example: python run_stage.py proof 2")
            return
        proof_id = int(sys.argv[2])
        name = PROOF_NAMES.get(proof_id, "Unknown")
        log(f"\n{'='*60}")
        log(f"RUNNING SINGLE PROOF: [{proof_id:02d}] {name}")
        log(f"{'='*60}")

        status, output, before, after = run_single_proof(proof_id)

        # Save result
        result_file = LOG_DIR / f"proof_{proof_id:02d}_result.json"
        with open(result_file, "w") as f:
            json.dump({
                "status": status,
                "name": name,
                "sorries_before": before,
                "sorries_after": after
            }, f, indent=2)
        log(f"\nResult saved to: {result_file}")
        log(f"Full log: {LOG_FILE}")

    elif cmd == "sequence":
        # Run proofs 02-08 in dependency order
        results = run_proof_sequence()

        # Save all results
        results_file = LOG_DIR / "sequence_results.json"
        with open(results_file, "w") as f:
            json.dump(results, f, indent=2)
        log(f"\nResults saved to: {results_file}")
        log(f"Full log: {LOG_FILE}")

    elif cmd == "status":
        show_status()

    elif cmd == "all":
        # Legacy: run all stages
        dry_run = "--dry-run" in sys.argv
        all_results = run_all_stages(dry_run)

        # Save all results
        results_file = LOG_DIR / "all_stages_results.json"
        with open(results_file, "w") as f:
            json.dump(all_results, f, indent=2)
        log(f"\nAll results saved to: {results_file}")
        log(f"Full log: {LOG_FILE}")

    elif cmd.isdigit():
        # Legacy: run a stage
        stage = int(cmd)
        dry_run = "--dry-run" in sys.argv
        results = run_stage(stage, dry_run)

        # Save results
        results_file = LOG_DIR / f"stage_{stage}_results.json"
        with open(results_file, "w") as f:
            json.dump(results, f, indent=2)
        log(f"\nResults saved to: {results_file}")
        log(f"Full log: {LOG_FILE}")

    else:
        print(f"Unknown command: {cmd}")
        print(__doc__)

if __name__ == "__main__":
    main()
