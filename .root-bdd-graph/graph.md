# palus-refs — BDD Graph for this repo

| | |
|---|---|
| Role | component |
| Covers | its own features, steps and the code they reach |
| Store | `.bdd-graph/graph.rl` (local only, derived, ignores itself in git) |
| Runs | `.bdd-graph/runs/*.ndjson` (Cucumber Messages from bddrunners, local only) |
| Committed | `.root-bdd-graph/baseline.json` — accepted findings, shrink-only |
| Discovery config | `formula.toml` (feature globs, step modules, roles), once the repo has features |
| Script | `.root-bdd-graph/graph.sh` |

Layer 03 of `.refs/.graph-stacks/.context-graphs/` in Aedilis-Project: features → scenarios → steps →
step definitions → code, with DDD / Clean Architecture roles and run results.
Code structure is CodeGraph's (`.root-code-graph/graph.md`); this graph says **what the
specs require and what covers what**. Status: planned (`bddgraph` not built yet).

## Build and check (free, no LLM)

```sh
.root-bdd-graph/graph.sh index             # full rebuild from the files
.root-bdd-graph/graph.sh sync              # changed files + new runs only
.root-bdd-graph/graph.sh status            # counts, freshness, last run
.root-bdd-graph/graph.sh remove            # delete the local store (rebuilt by index)
```

## Query (agents)

- **MCP** `bdd-graph` (when the session starts in this repo): `bdd_impact`, `bdd_trace`,
  `bdd_findings`, `bdd_coverage`, `bdd_search`, `bdd_runs`, `bdd_status`.
- **CLI**, from anywhere:
  - `graph.sh impact "<repo>:<path>#<qualname>"` — scenarios a code change affects
  - `graph.sh trace "<feature path>#<Scenario title>"` — scenario down to code
  - `graph.sh findings [--kind undefined|ambiguous|unused_step_def|layer_bypass|…]`
  - `graph.sh coverage --by role|layer|tag|rule`

## Findings gate (before committing)

```sh
.root-bdd-graph/graph.sh baseline check                         # fails on new findings
.root-bdd-graph/graph.sh baseline accept <finding> --note "…"   # only with the user's OK
```

## Other graphs from here

- Child repos: `.sub-repo-bdd-graph/graph.md` (if this repo has children).
- Reference forks with features: `.reg-bdd-graph/<name>.md`, `.tmp-ref-reg-bdd-graph/<name>.md`.
- Every graph covering a path: `bddgraph where <path>`.
