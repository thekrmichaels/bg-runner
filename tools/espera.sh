#!/usr/bin/env bash
set -euo pipefail

SECONDS_TO_WAIT="$(jq -r '.segundos' <<<"$1")"

echo "Inicio: $(date +%T)"
sleep "$SECONDS_TO_WAIT"
echo "Finalización: $(date +%T)"
