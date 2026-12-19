#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/results/environment.txt"
{
  echo "Captured UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "Host: $(uname -a)"
  for tool in git bazel bazelisk python3 verilator fusesoc; do
    if command -v "$tool" >/dev/null 2>&1; then
      echo "--- $tool ---"
      "$tool" --version 2>&1 | head -n 3 || true
    fi
  done
  if [[ -d "$ROOT/upstream/.git" ]]; then
    echo "OpenTitan commit: $(git -C "$ROOT/upstream" rev-parse HEAD)"
  else
    echo "OpenTitan checkout: NOT PRESENT"
  fi
} | tee "$OUT"
