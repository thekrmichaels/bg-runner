#!/usr/bin/env bash
set -uo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
RESULTS_DIR="$ROOT/tmp/results"

# Capture input parameters
ID="$1"
TOOL="$2"
ARGUMENTS="$3"
PROMPT="$4"
RESPONSE="$5"

# Define the script path
SCRIPT="$ROOT/tools/$TOOL.sh"

# Create results directory if it doesn't exist
mkdir -p "$RESULTS_DIR"

# Initialize variables for output and exit code
OUTPUT=""
EXIT_CODE=0

# Execute the tool script and capture output and exit code
OUTPUT="$(
    BG_JOB_ID="$ID" \
        BG_TOOL="$TOOL" \
        BG_ARGUMENTS="$ARGUMENTS" \
        BG_PROMPT="$PROMPT" \
        BG_RESPONSE="$RESPONSE" \
        bash "$SCRIPT" "$ARGUMENTS" 2>&1
)" || EXIT_CODE=$?

# Determine the status based on the exit code
STATUS="READY"
if ((EXIT_CODE != 0)); then
    STATUS="ATTENTION"
fi

# Create a JSON object with the results
jq -n \
    --arg id "$ID" \
    --arg tool "$TOOL" \
    --argjson arguments "$ARGUMENTS" \
    --arg status "$STATUS" \
    --arg prompt "$PROMPT" \
    --argjson response "$RESPONSE" \
    --arg output "$OUTPUT" \
    --argjson exit_code "$EXIT_CODE" \
    '{
        id: $id,
        tool: $tool,
        arguments: $arguments,
        context: {
            prompt: $prompt,
            response: $response
        },
        status: $status,
        output: $output,
        exit_code: $exit_code
    }' >"$RESULTS_DIR/$ID.json.tmp"

# Move the temporary JSON file to the final destination
mv "$RESULTS_DIR/$ID.json.tmp" "$RESULTS_DIR/$ID.json"

# Exit with the captured exit code
exit "$EXIT_CODE"
