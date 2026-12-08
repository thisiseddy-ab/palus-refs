# palus-refs

## Context layers: what works today

| Layer | Agents reach it through | State |
|---|---|---|
| 01 Code graph | MCP `codegraph` | works where the repo is indexed (`.codegraph/`); indexing (`codegraph init`) is asked for first |
| 02 Decision memory | MCP `decision-memory` + hooks (Claude Code, Codex, OpenCode plugin) | works: the store loads from `memory.json` |
| 03 BDD graph | — | planned: `bddgraph` isn't built, so there is no MCP server; `graph.sh` only says so |
| 04 Knowledge graph | MCP `knowledge-graph` | works: search is free; stores stay empty until the first `sync` (LLM, asked for first) |
| 05 Docs wiki | — | planned: the `docs-wiki` helper isn't written, so there is no MCP server; `docs.sh` only says so |

MCP files: `.mcp.json` (Claude Code), `opencode.json`, `.gemini/settings.json`, `.qwen/settings.json`,
`.codex/config.toml` (+ `.codex/hooks.json`). Spec: `.refs/.graph-stacks/.context-graphs/.spec/06-agent-wiring.md`
in Aedilis-Project.

## Code graphs

This repo's own CodeGraph is described in `.root-code-graph/graph.md`.
Child repos' graphs: `.sub-repo-code-graph/graph.md`. Reference forks:
`.reg-code-graph/<name>.md`.

## Decision memory

This repo's decisions, dead ends and project state are in its OmniMem store:
`.root-decision-memory/memory.md`. Child repos: `.sub-repo-decision-memory/memory.md`.
Reference forks: `.reg-decision-memory/<name>.md`. How to use them: the
`decision-memory` skill. Save before committing: `.root-decision-memory/memory.sh save`.

## BDD graph

Which scenarios cover which code (and which roles), and which steps are undefined,
ambiguous or unused: `.root-bdd-graph/graph.md`. Child repos: `.sub-repo-bdd-graph/graph.md`.
How to use it: the `bdd-graph` skill; writing features and steps: `bdd-specs`.
Before committing: `.root-bdd-graph/graph.sh baseline check`.
Status: planned. `bddgraph` isn't built yet; read `.feature` files directly until then.

## Knowledge graph

How this repo's concepts relate, and how that changed over time, is in its Graphiti
store: `.root-knowledge-graph/graph.md`. Child repos: `.sub-repo-knowledge-graph/graph.md`.
Reference forks: `.reg-knowledge-graph/<name>.md`. How to use them: the
`knowledge-graph` skill. Search is free; `sync` costs LLM calls and runs only when asked.

## Docs wiki

Which page explains this code, and where to start: `.root-docs-wiki/docs.md` (hand-written
`docs/`, the `openwiki/` wiki, the API and the site). Child repos: `.sub-repo-docs-wiki/docs.md`.
How to use it: the `docs-wiki` skill. The wiki costs LLM calls: `docs.sh update` only when asked.
Status: planned. The `docs-wiki` helper isn't written yet; read `docs/` and `openwiki/` directly until then.
