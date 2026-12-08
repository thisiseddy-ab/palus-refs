#!/usr/bin/env bash
# BDD Graph (bddgraph) for this repo — role: component.
# Store: ../.bdd-graph/graph.rl (local only, derived). Committed: ./baseline.json (accepted findings).
# Usage: .root-bdd-graph/graph.sh [index|sync|status|remove|findings|baseline|trace|impact|
#        coverage|search|runs|export|watch|where|mcp] ...   (default: status)
# Every command is `bddgraph --repo <this repo> <command>`. No LLM, no network.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"         # the repo this folder belongs to

if ! command -v bddgraph >/dev/null; then
  echo "bddgraph not on PATH (layer 03 is planned, not built yet): see .agents/skills/repo-bdd-graph/SKILL.md (Prerequisites)" >&2
  exit 1
fi

[ $# -eq 0 ] && set -- status
exec bddgraph --repo "$ROOT" "$@"
