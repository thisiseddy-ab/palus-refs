#!/usr/bin/env bash
# Build / refresh / remove this repo's own CodeGraph index.
# What it covers is set by ../codegraph.json (role: component).
# Usage: .root-code-graph/graph.sh [build|sync|status|remove]   (default: build)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"         # the repo this folder belongs to
cd "$ROOT"

if [ ! -f codegraph.json ]; then
  echo "codegraph.json missing in $ROOT: refusing to index without excludes" >&2
  exit 1
fi

case "${1:-build}" in
  build)
    if [ -d .codegraph ]; then
      codegraph index --quiet .                  # rebuild with the current excludes
    else
      codegraph init --yes --local-only .        # .codegraph/ ignores itself in git
    fi
    codegraph status .
    ;;
  sync)   codegraph sync . ;;
  status) codegraph status . ;;
  remove) codegraph uninit --force . ;;
  *) echo "usage: $0 [build|sync|status|remove]" >&2; exit 1 ;;
esac
