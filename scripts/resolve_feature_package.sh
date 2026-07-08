#!/usr/bin/env bash
set -euo pipefail

IFLOW_ID="${SCI_IFLOW_ID:-}"
DEFAULT_PACKAGE="${SCI_SANDBOX_PACKAGE_ID:-}"
BRANCH_NAME="${GITHUB_REF_NAME:-}"

if [ -n "$DEFAULT_PACKAGE" ]; then
  echo "$DEFAULT_PACKAGE"
  exit 0
fi

SHORT_BRANCH="${BRANCH_NAME#feature/}"
SHORT_BRANCH="${SHORT_BRANCH//\//-}"

echo "${IFLOW_ID}_${SHORT_BRANCH}"
