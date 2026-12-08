# palus-refs — Decision Memory for this repo

| | |
|---|---|
| Role | component |
| Holds | its own decisions, dead ends, project state |
| Project | `palus-refs` |
| Store | `.decision-memory/omnimem.db` (local only, ignores itself in git) |
| Source of truth | `.root-decision-memory/memory.json` (committed) |
| Script | `.root-decision-memory/memory.sh` |

Layer 02 of `.refs/.graph-stacks/.context-graphs/` in Aedilis-Project. A memory lives in the
**smallest** store that covers every repo it is about.

## Load, save, check

```sh
.root-decision-memory/memory.sh load      # memory.json → store (first use, new machine)
.root-decision-memory/memory.sh save      # store → memory.json (session end, before commit)
.root-decision-memory/memory.sh status    # loaded? unsaved changes?
.root-decision-memory/memory.sh remove    # delete the local store (refuses if unsaved)
```

## Query and write (agents)

- **Hooks** (automatic): session start briefs from this store; edits are checked against
  dead ends in this store and every store above it; session end records and saves.
- **MCP** `decision-memory` (when the session starts in this repo): `recall`, `remember`,
  `log_abandoned`, `warn_if_abandoned`, `set_project_context`, …
- **CLI**, from anywhere:
  - `.root-decision-memory/memory.sh search "<question>" --up` (this store + every parent)
  - `.root-decision-memory/memory.sh note "<Decision / Why / Refs>" --tags decision,<stack>`

## Other stores from here

- Child repos: `.sub-repo-decision-memory/memory.md` (if this repo has children).
- Reference forks: `.reg-decision-memory/<name>.md`, `.tmp-ref-reg-decision-memory/<name>.md`.
- Every store covering a path: `decision-memory where <path>`.
