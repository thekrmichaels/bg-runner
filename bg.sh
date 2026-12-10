#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

# Define constants for paths
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

CACTUS="$ROOT/runtime/cactus.exe"
MODEL="$ROOT/runtime/needle3.cact"
TOOLS="$ROOT/tools.json"
WORKER="$ROOT/worker.sh"

RESULTS_DIR="$ROOT/tmp/results"
JOBS_FILE="$ROOT/jobs.json"

# Create results directory if it doesn't exist
mkdir -p "$RESULTS_DIR"

source "$ROOT/lib/result"
source "$ROOT/lib/run_request"

# Handle command line arguments
case "${1:-}" in
report)
    report
    ;;
*)
    if [ "$#" -eq 0 ]; then
        echo "Usage: bg.sh \"your request\""
        echo "       bg.sh report"
        exit 1
    fi

    run_request "$@"
    ;;
esac
