# palus-refs — CodeGraph for this repo

| | |
|---|---|
| Role | component |
| Covers | own files only |
| Excludes | see `codegraph.json` |
| Graph | `.codegraph/` at this repo's root (local only, never committed) |
| Script | `.root-code-graph/graph.sh` |

## Build or refresh

```sh
.root-code-graph/graph.sh          # build (or rebuild with the current excludes)
.root-code-graph/graph.sh sync     # update after pulling
.root-code-graph/graph.sh status   # check the graph
.root-code-graph/graph.sh remove   # delete the graph
```

## Query it (agents)

- Working inside this repo: `codegraph_explore` uses this graph by default
  (nearest `.codegraph/` at or above the current folder).
- From elsewhere: `codegraph_explore` with `projectPath` set to this repo's
  absolute path, or `codegraph explore -p <path> "<symbols or question>"`.

## Other graphs from here

- Child repos: `.sub-repo-code-graph/graph.md` (if this repo has children).
- Reference forks (third-party, read-only): `.reg-code-graph/<name>.md`.
