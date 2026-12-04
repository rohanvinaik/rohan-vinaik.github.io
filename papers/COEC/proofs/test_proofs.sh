#!/bin/bash
# COEC Proof Validation Script
# Validates that Lean files compile before running Aristotle

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LEAN_DIR="$SCRIPT_DIR/lean"

echo "========================================"
echo "COEC Proof Validation"
echo "========================================"
echo ""

# Check if lake is available
if ! command -v lake &> /dev/null; then
    echo "ERROR: lake not found. Install Lean 4 toolchain."
    exit 1
fi

# Function to check if a lean file compiles
check_lean() {
    local file="$1"
    local name=$(basename "$file")

    echo -n "Checking $name... "

    # Try to parse/typecheck with lake
    if lake env lean --run "$file" 2>&1 | grep -q "error"; then
        echo "❌ ERRORS"
        lake env lean --run "$file" 2>&1 | head -20
        return 1
    else
        echo "✓ OK"
        return 0
    fi
}

# Check fixed proofs first
echo "=== Fixed Proofs ==="
FIXED_PROOFS=(
    "proof_01_fixed.lean"
    "proof_03_fixed.lean"
    "proof_04_fixed.lean"
    "proof_05_fixed.lean"
)

PASSED=0
FAILED=0

for proof in "${FIXED_PROOFS[@]}"; do
    if [ -f "$LEAN_DIR/$proof" ]; then
        if check_lean "$LEAN_DIR/$proof"; then
            ((PASSED++))
        else
            ((FAILED++))
        fi
    else
        echo "File not found: $proof"
        ((FAILED++))
    fi
done

echo ""
echo "=== Summary ==="
echo "Passed: $PASSED"
echo "Failed: $FAILED"
echo ""

if [ $FAILED -gt 0 ]; then
    echo "❌ Some proofs have errors. Fix before running Aristotle."
    exit 1
else
    echo "✓ All proofs valid. Ready for Aristotle."
    exit 0
fi
