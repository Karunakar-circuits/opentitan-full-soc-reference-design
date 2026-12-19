#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/upstream"
if [[ -d "$DEST/.git" ]]; then
  echo "OpenTitan checkout already exists at $DEST"
  exit 0
fi
git clone https://github.com/lowRISC/opentitan.git "$DEST"
echo "Fetched OpenTitan. Record revision:"
git -C "$DEST" rev-parse HEAD
echo "Read upstream README and tool setup documentation before building."
