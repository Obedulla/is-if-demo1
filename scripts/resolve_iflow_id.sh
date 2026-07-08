#!/usr/bin/env bash
set -euo pipefail

IFLOW_ID="${SCI_IFLOW_ID:-}"

if [ -z "$IFLOW_ID" ]; then
  echo "SCI_IFLOW_ID is not maintained."
  exit 1
fi

echo "$IFLOW_ID"
