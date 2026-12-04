# COEC Proof Generation Pipeline

Staged formal verification for all 25 theorems in the COEC mathematical foundations.

## Directory Structure

```
proofs/
├── coec_proof_generator.py   # Main execution script
├── README.md                  # This file
├── PROOF_PLAN.md             # Dependency analysis and staging
├── lean/                      # Formal Lean proof files
├── markdown/                  # Human-readable proof documentation
├── latex/                     # Publication-ready LaTeX proofs
├── combined/                  # Aggregated outputs
│   ├── COEC_Foundations.lean # All Lean proofs in one file
│   └── COEC_Foundations.tex  # Complete LaTeX document
└── reports/                   # Execution reports
    ├── summary.json          # Machine-readable status
    └── summary.md            # Human-readable report
```

## Execution Stages

The 25 proofs are organized into 10 stages based on dependencies:

```
Stage 0: [1] Well-formedness (foundation)
    ↓
Stage 1: [2,4] Fixed-point + Entropy
    ↓
Stage 2: [3,5] Lyapunov + Free Energy
    ↓
Stage 3: [6,7,8] Turing Universality → BB, Catalytic
    ↓
Stage 4: [9,10,11,14,15] Sheaf, TDA, HDC, PL, Category
    ↓
Stage 5: [12,13] Security + Monitoring
    ↓
Stage 6: [16,17] SAT Reduction + Convex
    ↓
Stage 7: [18,19] Quantum + Landauer
    ↓
Stage 8: [21,22,23] Homotopy, Error-Correction, Distributed
    ↓
Stage 9: [20,24,25] Novel Contributions
```

## Usage

```bash
# Show execution plan
python coec_proof_generator.py --dry-run

# Run all proofs
python coec_proof_generator.py --stage all

# Run specific stage
python coec_proof_generator.py --stage 0

# Run single proof
python coec_proof_generator.py --proof 6

# Use mock client for testing
python coec_proof_generator.py --mock --stage all
```

## API Configuration

The script uses the Aristotle API from `/Users/rohanvinaik/semantic_probing/.env`:

```
ARISTOTLE_API_KEY=arstl_...
ARISTOTLE_BASE_URL=https://aristotle.harmonic.fun/api
ARISTOTLE_RATE_LIMIT_RPM=30
```

## Output Formats

Each proof generates:

1. **Lean** (`.lean`) - Formal proof code with Mathlib imports
2. **Markdown** (`.md`) - Human-readable with status, statement, proof
3. **LaTeX** (`.tex`) - Publication-ready formatting
4. **JSON** (`.json`) - Programmatic access to results

## Proof Status Values

| Status | Symbol | Meaning |
|--------|--------|---------|
| proven | ✅ | Valid Lean proof found |
| falsified | ❌ | Counterexample found |
| timeout | ⏱️ | Proof search exceeded limit |
| unverifiable | ❓ | Cannot translate to Lean |
| error | ⚠️ | API or network error |
| skipped | ⊘ | Dependencies not satisfied |

## Related Documents

- `../coec-mathematical-foundations.md` - Source theorems
- `../coec-proofs-roadmap.md` - Research roadmap
- `PROOF_PLAN.md` - Detailed dependency analysis
