# CLAUDE.md

Parametric OpenSCAD models for 3D printing (Bambu Lab X1 Carbon, enclosed: PLA, PETG, ASA, PC). Full rules: [docs/structure.md](docs/structure.md), OpenSCAD source: [docs/standards/openscad.md](docs/standards/openscad.md); CI: [docs/workflows.md](docs/workflows.md). Read it before adding or changing a model.

## Rules

- One directory per model: `models/<slug>/{README.md,images/,src/,stl/}`. Nothing else in it.
- Current state only. No `.3mf`, video, old versions, version suffixes in names. Git is the history.
- `src/*.scad` (top level) are render targets; helpers go in `src/lib/` (not with `parametric: yes`: one self-contained file). Each has a committed `stl/<same-name>.stl`.
- Never hand-edit an STL or the `INDEX.md`. Run `make stl`, `make index`.
- README starts from [templates/model/README.md](templates/model/README.md): front matter (`title`, `summary`, `category`, `tags`, `status`, `parametric`), `## Constraints`, optional `## Decisions`, `## Print`. Needs `images/cover.png`.
- Document parameters in the `.scad` header, not the README.
- Run `make test` before pushing; it is what CI runs.

## Workflow

- Work from a fork (`thelenorith/3d-models`), branch `claude/<topic>`, PR to `main`. Conventional Commits, closed type list, no `chore`.
- Every workflow triggered by `pull_request` also triggers on `merge_group` (merge queue).
- Cross-project standards live in `jewzaam/standards`; this repo's 3D conventions live here (domain repo outranks the generic standards, per `common/doc-authority.md`).
