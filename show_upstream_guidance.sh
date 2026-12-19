#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ ! -d "$ROOT/upstream/.git" ]]; then
  echo "Run scripts/get_opentitan.sh first." >&2
  exit 2
fi
cd "$ROOT/upstream"
echo "Revision: $(git rev-parse HEAD)"
echo "Read README.md and doc/ before running targets."
echo "Discover supported Bazel targets using the commands documented by this revision."
echo "Do not assume target names, build flags, or tool versions remain stable."
