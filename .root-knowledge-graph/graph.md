# palus-refs — Knowledge Graph for this repo

| | |
|---|---|
| Role | component |
| Holds | concepts and their relations over time, from its `.refs/`, README, design docs and accepted decisions |
| Group | `palus-refs` |
| Store | `.knowledge-graph/graph.rl` (local only, ignores itself in git) |
| Inputs | `.root-knowledge-graph/inputs` (committed): globs + `decisions` (accepted 02 decisions) |
| Committed extraction | `.root-knowledge-graph/graph.json` (rebuilds the store with no LLM) |
| Script | `.root-knowledge-graph/graph.sh` |

Layer 04 of `.refs/.graph-stacks/.context-graphs/` in Aedilis-Project. An input lives in the store of
the repo that holds it. Code is never ingested (→ CodeGraph), decisions are owned by
Decision Memory (→ `.root-decision-memory/memory.md`); this store says how ideas connect.

## Load, save, check (free)

```sh
.root-knowledge-graph/graph.sh load      # graph.json → store (first use, new machine)
.root-knowledge-graph/graph.sh status    # counts, unsaved changes, inputs pending sync
.root-knowledge-graph/graph.sh inputs    # every input: ingested / pending / history
.root-knowledge-graph/graph.sh save      # store → graph.json
.root-knowledge-graph/graph.sh remove    # delete the local store (refuses if unsaved)
```

## Ingest (paid: LLM — only when the user asks)

```sh
.root-knowledge-graph/graph.sh sync --dry-run    # plan: inputs, chars, LLM calls
.root-knowledge-graph/graph.sh sync --yes        # ingest new / changed inputs, then save
.root-knowledge-graph/graph.sh add --file <doc> [--at <date>] --yes   # one episode by hand
```

Commit `graph.json` afterwards, with the inputs that changed it.

## Query (agents, free)

- **MCP** `knowledge-graph` (when the session starts in this repo): `search_memory_facts`
  (`at`, `include_history`, `up`), `search_nodes`, `get_episodes`, `get_episode_entities`,
  `get_status`.
- **CLI**, from anywhere:
  - `.root-knowledge-graph/graph.sh search "<how does A relate to B>" --up` (this store + every parent)
  - `… search "<q>" --nodes` (entities) · `--at 2026-06-01` (true then) · `--history` (all)

## Other stores from here

- Child repos: `.sub-repo-knowledge-graph/graph.md` (if this repo has children).
- Reference forks: `.reg-knowledge-graph/<name>.md`, `.tmp-ref-reg-knowledge-graph/<name>.md`.
- Every store covering a path: `knowledge-graph where <path>`.
