# Repository structure

One rule behind everything: **the repo holds the current state of each model, nothing else.** History is git. A reader (human or agent) opens a model directory and sees what to print and why it is shaped that way.

`make test` enforces the mechanical rules below (`scripts/models.py`). Prose rules are reviewed in the PR.

## Layout

```text
models/
  <slug>/
    README.md      write-up with front matter (required)
    images/        cover.png (required) + any README images
    src/           OpenSCAD source
      <name>.scad  each top-level file is a render target
      lib/         helper files only, never rendered
    stl/
      <name>.stl   one per top-level src file, generated
templates/model/   copy to start a model
docs/structure.md  this file
scripts/models.py  structure check, index builder, renderer
```

Model directories hold exactly `README.md`, `images/`, `src/`, `stl/`. Nothing else.

## Naming

- `<slug>`: lowercase kebab-case, named for the thing, not the version (`eyepiece-tray`, not `eyepiece-tray-v3`).
- Files: lowercase `[a-z0-9]`, words joined with `_` or `-`. `src/<name>.scad` renders to `stl/<name>.stl` with the same stem.
- A model with several printed parts has several top-level `.scad` files (`tray.scad`, `arm.scad`). Shared code goes in `src/lib/` and is pulled in with `use <lib/x.scad>`.
- Models are self-contained. No shared library at repo root until two models actually need the same code.

## README

Front matter, then the body. Template: [templates/model/README.md](../templates/model/README.md).

| Front matter | Rule |
| --- | --- |
| `summary` | one line, max 120 chars, shown in the index |
| `status` | `draft` (not printed or unproven) or `tested` (printed and fits) |
| `tags` | `[a, b]`, non-empty; category and what it fits (`nina`, `telescope`, `bracket`) |

Body: H1 title, cover image, one or two sentences of purpose, then H2 sections:

- `## Constraints` (required): what the design must satisfy.
- `## Decisions` (optional): non-obvious choices and what was rejected. Only if any exist.
- `## Print` (required): material, orientation, layer/walls/infill, supports, tuning notes.

Parametric variables are documented in the `.scad` header comment, not the README.

## What is not committed

- `.3mf`, `.step`, slicer projects, G-code
- video, GIF
- old versions: no `v1/`, `old/`, `archive/`, `wip/`. Git history and tags are the archive. A retired model is deleted.
- screenshots larger than 1 MB, or unreferenced images

## Index

The root README has a model table (thumbnail from `images/cover.*`, summary, status, tags). It is generated: edit a model's front matter, run `make index`, commit. CI fails when it is stale. Humans find models by browsing the table or searching tags.

## Rendering

`make stl` renders every top-level `src/*.scad` to binary STL with a pinned OpenSCAD container image (`OPENSCAD_IMAGE` in the Makefile). The `render` workflow re-renders and fails if a committed STL differs. Change a `.scad`, run `make stl`, commit both together. Bump the image tag in its own PR, since it can change every STL.

Local OpenSCAD works too (`make stl OPENSCAD=openscad`), but a different version may produce different bytes and fail CI.

## Workflows and merge queue

Both workflows follow [standards/build/github-workflows.md](https://github.com/jewzaam/standards/blob/main/build/github-workflows.md): triggers `push` to main, `pull_request`, and `merge_group`; concurrency cancel; read-only token.

| Workflow | Runs | Required check |
| --- | --- | --- |
| `structure` | `make test-tools test-structure` | yes |
| `render` | `make test-render` | yes |

Every workflow that runs on `pull_request` must also run on `merge_group`, or a queued PR never gets its required check and cannot merge. The org ruleset `main-branch-protection` enables the merge queue only when this holds.

## Adding a model

1. Branch in your fork. Copy `templates/model/` to `models/<slug>/` and fill it in.
2. Add `src/*.scad`, run `make stl`, add `images/cover.png`.
3. `make index`, then `make test`.
4. PR to `main`.
