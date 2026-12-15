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
docs/               structure.md (this file), workflows.md
INDEX.md           generated model table
scripts/models.py  structure check, index builder, renderer
```

Model directories hold exactly `README.md`, `images/`, `src/`, `stl/`. Nothing else.

## Naming

- `<slug>`: lowercase kebab-case, named for the thing, not the version (`eyepiece-tray`, not `eyepiece-tray-v3`).
- Files: lowercase `[a-z0-9]`, words joined with `_` or `-`. `src/<name>.scad` renders to `stl/<name>.stl` with the same stem.
- A model with several printed parts has several top-level `.scad` files (`tray.scad`, `arm.scad`). Shared code goes in `src/lib/` and is pulled in with `use <lib/x.scad>`.
- Models are self-contained: no shared code between model directories. Libraries inside a model are fine unless `parametric: yes`.

## README

Front matter, then the body. Template: [templates/model/README.md](../templates/model/README.md).

Front matter mirrors what MakerWorld asks for when posting a model (name, category, tags, description).

| Front matter | Rule |
| --- | --- |
| `title` | the model's name; must equal the H1 |
| `summary` | one line, max 120 chars; the description shown in the index |
| `category` | free text, one value (`Tools`, `Camera`, ...) |
| `tags` | `[a, b]`, non-empty; what it is and what it fits (`nina`, `telescope`, `bracket`) |
| `status` | `draft` (not printed or unproven) or `tested` (printed and fits) |
| `parametric` | `yes` if the intent is to post it online as a parametric model, else `no` |

`parametric: yes` means one self-contained `.scad`: exactly one top-level file, no `src/lib/`, no `use`/`include`, because hosting sites (MakerWorld) cannot resolve libraries. Models with `parametric: no` may split into several files and libraries.

Body: H1 title (same as `title`), cover image, one or two sentences of purpose, then H2 sections:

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

`INDEX.md` is a generated table (thumbnail from `images/cover.*`, title, summary, category, status, tags), linked from the root README. Edit a model's front matter, run `make index`, commit. CI fails when it is stale.

## Rendering

`make stl` renders the top-level `src/*.scad` of models changed since `origin/main` to binary STL with a pinned OpenSCAD container image (`OPENSCAD_IMAGE` in the Makefile). `make stl MODEL=<slug>` renders one model, `make stl SINCE=` renders all. CI renders only models changed in the PR (or merge queue entry) and fails if a committed STL differs. A change to the Makefile (for example the image pin) re-renders everything. Commit `.scad` and `.stl` together.

Local OpenSCAD works too (`make stl OPENSCAD=openscad`), but a different version may produce different bytes and fail CI.
