#!/usr/bin/env bash
set -euo pipefail

IFLOW_ID="$1"

if [ ! -d "$IFLOW_ID" ]; then
  echo "ERROR: Folder $IFLOW_ID not found"
  exit 1
fi

if [ ! -f "$IFLOW_ID/META-INF/MANIFEST.MF" ]; then
  echo "ERROR: Manifest file missing at $IFLOW_ID/META-INF/MANIFEST.MF"
  find "$IFLOW_ID" -maxdepth 4 -type f | sort
  exit 1
fi

rm -f "${IFLOW_ID}.zip"

(
  cd "$IFLOW_ID"
  zip -r "../${IFLOW_ID}.zip" . >/dev/null
)

echo "Created ${IFLOW_ID}.zip"
unzip -l "${IFLOW_ID}.zip" | head -50
