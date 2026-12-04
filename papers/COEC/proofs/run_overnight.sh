#!/bin/bash
#
# COEC Proof Runner - Overnight Script
#
# This script runs all remaining proofs through Aristotle with:
# - caffeinate: Prevents Mac from sleeping during execution
# - nohup: Keeps process running if terminal disconnects
# - Logging: All output captured to timestamped log file
#
# Usage:
#   ./run_overnight.sh           # Run in foreground with caffeinate
#   ./run_overnight.sh background  # Run in background with nohup + caffeinate
#
# The script will:
# 1. Skip proofs that are already completed (0 sorries)
# 2. Run remaining proofs in dependency order: 02 → 04 → 03 → 05 → 06 → 07 → 08
# 3. Save results to logs/overnight_run_<timestamp>.log
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
LOG_FILE="$LOG_DIR/overnight_run_${TIMESTAMP}.log"

mkdir -p "$LOG_DIR"

echo "=============================================="
echo "COEC Overnight Proof Runner"
echo "=============================================="
echo "Script directory: $SCRIPT_DIR"
echo "Log file: $LOG_FILE"
echo "Started at: $(date)"
echo ""

# Check if Aristotle is available
if ! command -v aristotle &> /dev/null; then
    echo "ERROR: aristotle CLI not found. Install with: pip install aristotle-ai"
    exit 1
fi

# Check if Python is available
if ! command -v python &> /dev/null && ! command -v python3 &> /dev/null; then
    echo "ERROR: Python not found."
    exit 1
fi

PYTHON_CMD="python3"
if ! command -v python3 &> /dev/null; then
    PYTHON_CMD="python"
fi

# Main execution
if [ "${1:-}" = "background" ]; then
    echo "Running in BACKGROUND mode with nohup + caffeinate"
    echo "Process will continue even if terminal disconnects"
    echo ""
    echo "To monitor progress:"
    echo "  tail -f $LOG_FILE"
    echo ""
    echo "Starting in 3 seconds..."
    sleep 3

    # Run with nohup and caffeinate (prevent sleep)
    # -i: prevent idle sleep
    # -s: prevent system sleep
    nohup caffeinate -is $PYTHON_CMD "$SCRIPT_DIR/run_stage.py" sequence >> "$LOG_FILE" 2>&1 &

    BGPID=$!
    echo "Background process started with PID: $BGPID"
    echo "$BGPID" > "$LOG_DIR/overnight_pid.txt"
    echo ""
    echo "To check status:"
    echo "  ps aux | grep $BGPID"
    echo "  tail -f $LOG_FILE"
    echo ""
    echo "To stop:"
    echo "  kill $BGPID"

else
    echo "Running in FOREGROUND mode with caffeinate"
    echo "Mac will stay awake until completion"
    echo ""

    # Run with caffeinate to prevent sleep
    caffeinate -is $PYTHON_CMD "$SCRIPT_DIR/run_stage.py" sequence 2>&1 | tee "$LOG_FILE"
fi
