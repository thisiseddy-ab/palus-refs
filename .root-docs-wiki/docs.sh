#!/usr/bin/env bash
# Docs Wiki (docs-wiki: OpenWiki + Sphinx + Relate) for this repo — role: component.
# Committed: ./docs.toml, ../docs/, ../openwiki/, ../.openwikiignore. Local: ../.docs-wiki/ (derived, ignores itself).
# Usage: .root-docs-wiki/docs.sh [write|update|api|build|check|index|new|serve|search|stale|status|
#        doctor|remove|mcp] ...   (default: status)
# Every command is `docs-wiki --repo <this repo> <command>`. Only write / update call an LLM
# (the wiki), and only on request; everything else is free and offline.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"         # the repo this folder belongs to

if ! command -v docs-wiki >/dev/null; then
  echo "docs-wiki not on PATH (layer 05 is planned, the helper is not written yet): see .agents/skills/repo-docs-wiki/SKILL.md (Prerequisites)" >&2
  exit 1
fi

[ $# -eq 0 ] && set -- status
exec docs-wiki --repo "$ROOT" "$@"
