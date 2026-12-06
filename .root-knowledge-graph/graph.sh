#!/usr/bin/env bash
# Knowledge Graph (Graphiti on Relate) store for this repo — role: component.
# Store: ../.knowledge-graph/graph.rl (local only). Committed: ./inputs (what sync reads)
# and ./graph.json (the extraction, frozen like a lockfile).
# Usage: .root-knowledge-graph/graph.sh [load|save|status|remove|inputs|sync|add|communities|
#        episodes|search|where|mcp] ...   (default: status)
# sync / add / communities call an LLM (ANTHROPIC_API_KEY): run them only on request.
# Every command is `knowledge-graph --repo <this repo> <command>`.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"         # the repo this folder belongs to

if ! command -v knowledge-graph >/dev/null; then
  echo "knowledge-graph helper not on PATH: see .agents/skills/repo-knowledge-graph/SKILL.md (Prerequisites)" >&2
  exit 1
fi

[ $# -eq 0 ] && set -- status
exec knowledge-graph --repo "$ROOT" "$@"
