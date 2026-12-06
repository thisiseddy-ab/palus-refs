#!/usr/bin/env bash
# Decision Memory (OmniMem) store for this repo — role: component.
# Store: ../.decision-memory/omnimem.db (local only). Source of truth: ./memory.json (committed).
# Usage: .root-decision-memory/memory.sh [load|save|status|remove|serve|mcp|note|search|where] ...
#        (default: status). Every command is `decision-memory --repo <this repo> <command>`.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"         # the repo this folder belongs to

if ! command -v decision-memory >/dev/null; then
  echo "decision-memory helper not on PATH: see .agents/skills/repo-decision-memory/SKILL.md (Prerequisites)" >&2
  exit 1
fi

[ $# -eq 0 ] && set -- status
exec decision-memory --repo "$ROOT" "$@"
