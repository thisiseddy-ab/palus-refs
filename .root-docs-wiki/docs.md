# palus-refs — Docs Wiki for this repo

| | |
|---|---|
| Role | component |
| Has | own `docs/`, wiki, API reference (every language in it) and site, both editions |
| Hand-written | `docs/` (MyST Markdown, committed; create a folder with its first page) |
| Wiki | `openwiki/` (written by OpenWiki through `docs.sh write / update`, committed, never edited by hand) |
| Config | `.root-docs-wiki/docs.toml` (committed: site, sections, editions, API recipes, hub) |
| Local | `.docs-wiki/` (API output, feature pages, staged sites, HTML per edition, `graph.rl`; derived, ignores itself) |
| Script | `.root-docs-wiki/docs.sh` |

Layer 05 of `.refs/.graph-stacks/.context-graphs/` in Aedilis-Project: **which page explains this, and where do I
start?** Hand-written docs, the wiki and the generated pages (API, one page per `.feature` file)
render into one Sphinx site per edition; a docs graph says which section to read.
Code is CodeGraph's (`.root-code-graph/graph.md`), decisions are 02's, behaviour is 03's,
concepts over time are 04's. Status: planned (the `docs-wiki` helper is not written yet).

## Build and check (free, no LLM)

```sh
.root-docs-wiki/docs.sh status                    # wiki behind code? site and graph age?
.root-docs-wiki/docs.sh build                     # API → site → docs graph (internal edition)
.root-docs-wiki/docs.sh build --edition public    # the public site only
.root-docs-wiki/docs.sh check --edition public    # leak check: no internal page, no private API
.root-docs-wiki/docs.sh serve                     # live site on http://127.0.0.1:8000
.root-docs-wiki/docs.sh new <section> <page>      # a page from the section's template
```

## Wiki (LLM, only on request)

```sh
.root-docs-wiki/docs.sh write      # first wiki: guarded OpenWiki run in a throwaway clone
.root-docs-wiki/docs.sh update     # incremental; free when nothing changed since the last run
git diff openwiki/                 # review, then commit openwiki/ (the helper never commits)
```

Order: commit the code → `update` → review → commit `openwiki/`. Never run `openwiki` by hand
in this repo: it rewrites `AGENTS.md`. Steer the wiki with `openwiki/INSTRUCTIONS.md` and
`.openwikiignore`, never by editing its pages.

## Query (agents)

- **MCP** `docs-wiki` (when the session starts in this repo): `docs_start`, `docs_search`,
  `docs_read`, `docs_for_code`, `docs_api`, `docs_port`, `docs_related`, `docs_stale`, `docs_status`.
- **CLI**: `docs.sh search "<question>"`, `docs.sh stale`, `docs.sh status`.

Search first, then read one section; never the whole wiki.

## Other docs from here

- Child repos: `.sub-repo-docs-wiki/docs.md` (if this repo has children).
- Reference forks (their own wikis, internal only): `.reg-docs-wiki/<name>.md`, `.tmp-ref-reg-docs-wiki/<name>.md`.
- Libraries we import (`.dep` forks): `.dep-docs-wiki/<name>.md` (links to their docs at our version).
