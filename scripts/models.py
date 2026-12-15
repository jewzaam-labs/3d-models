#!/usr/bin/env python3
"""Validate repo structure, build the README model index, render STLs.

Stdlib only. Commands: check, index [--check], render [--check] --openscad CMD [--model SLUG | --since REF].
Rules are documented in docs/structure.md.
"""
import argparse
import re
import shlex
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MODELS = ROOT / "models"
SLUG = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
FILE = re.compile(r"^[a-z0-9]+([_-][a-z0-9]+)*$")
STATUSES = ("draft", "tested")
YESNO = ("yes", "no")
IMAGE_EXT = {".png", ".jpg", ".jpeg", ".webp"}
MAX_IMAGE = 1_000_000
BANNED_EXT = {".3mf", ".mp4", ".mov", ".avi", ".mkv", ".webm", ".gif", ".step", ".stp"}
BANNED_DIR = re.compile(r"^(v\d+|old|archive|legacy|backup|history|wip)$", re.I)
REQUIRED_H2 = ("Constraints", "Print")
INDEX_FILE = "INDEX.md"


def front_matter(text):
    """Return (dict, body) for a minimal `key: value` front matter block."""
    m = re.match(r"---\r?\n(.*?)\r?\n---\r?\n", text, re.S)
    if not m:
        return None, text
    meta = {}
    for line in m.group(1).splitlines():
        k, sep, v = line.partition(":")
        if sep:
            meta[k.strip()] = v.strip()
    return meta, text[m.end():]


def tags_of(meta):
    raw = meta.get("tags", "")
    if not (raw.startswith("[") and raw.endswith("]")):
        return None
    return [t.strip() for t in raw[1:-1].split(",") if t.strip()]


def model_dirs():
    return sorted(p for p in MODELS.iterdir() if p.is_dir()) if MODELS.is_dir() else []


def check_model(d):
    errs = []
    e = lambda msg: errs.append(f"{d.name}: {msg}")  # noqa: E731
    if not SLUG.match(d.name):
        e("directory name must be lowercase kebab-case")
    for child in d.iterdir():
        if child.name not in ("README.md", "images", "src", "stl"):
            e(f"unexpected entry '{child.name}' (allowed: README.md, images/, src/, stl/)")
    for p in d.rglob("*"):
        rel = p.relative_to(d).as_posix()
        if p.is_dir() and BANNED_DIR.match(p.name):
            e(f"history/archive directory '{rel}' not allowed; only current state")
        if p.is_file() and p.suffix.lower() in BANNED_EXT:
            e(f"file type not allowed: {rel}")

    readme = d / "README.md"
    body, meta = "", None
    if not readme.is_file():
        e("README.md missing")
    else:
        meta, body = front_matter(readme.read_text(encoding="utf-8"))
        if meta is None:
            e("README.md needs front matter (summary, status, tags)")
        else:
            if not meta.get("title"):
                e("front matter 'title' required (the name shown to people)")
            if not meta.get("category"):
                e("front matter 'category' required")
            s = meta.get("summary", "")
            if not s or len(s) > 120:
                e("front matter 'summary' required, one line, max 120 chars")
            if meta.get("parametric") not in YESNO:
                e(f"front matter 'parametric' must be one of {YESNO}")
            if meta.get("status") not in STATUSES:
                e(f"front matter 'status' must be one of {STATUSES}")
            if not tags_of(meta):
                e("front matter 'tags' must be a non-empty list: [a, b]")
        h1 = re.search(r"^# (.+?)\s*$", body, re.M)
        if not h1:
            e("README.md needs an H1 title")
        elif meta and h1.group(1) != meta.get("title"):
            e("README.md H1 must equal front matter 'title'")
        for h in REQUIRED_H2:
            if not re.search(rf"^## {h}\s*$", body, re.M):
                e(f"README.md missing '## {h}' section")

    src, stl, img = d / "src", d / "stl", d / "images"
    scads = {p.stem for p in src.glob("*.scad")} if src.is_dir() else set()
    stls = {p.stem for p in stl.glob("*.stl")} if stl.is_dir() else set()
    if not scads:
        e("src/ needs at least one top-level .scad (render target)")
    if meta and meta.get("parametric") == "yes":
        # Online parametric hosts need one self-contained file.
        if len(scads) != 1 or (src / "lib").exists():
            e("parametric: yes needs exactly one src/*.scad and no src/lib/")
        for p in src.glob("*.scad"):
            if re.search(r"^\s*(use|include)\s*<", p.read_text(encoding="utf-8"), re.M):
                e(f"parametric: yes but {p.name} uses use/include; inline it")
    for n in sorted(scads | stls):
        if not FILE.match(n):
            e(f"file name '{n}' must be lowercase, [a-z0-9], words joined by _ or -")
    for n in sorted(scads - stls):
        e(f"src/{n}.scad has no stl/{n}.stl (run make stl)")
    for n in sorted(stls - scads):
        e(f"stl/{n}.stl has no src/{n}.scad")
    if stl.is_dir():
        for p in stl.iterdir():
            if p.suffix != ".stl":
                e(f"stl/ holds only .stl files: {p.name}")

    images = sorted(img.iterdir()) if img.is_dir() else []
    if not any(p.stem == "cover" for p in images):
        e("images/cover.(png|jpg|webp) required: it is the index thumbnail")
    for p in images:
        if p.suffix.lower() not in IMAGE_EXT:
            e(f"images/ allows png, jpg, webp only: {p.name}")
        elif p.stat().st_size > MAX_IMAGE:
            e(f"images/{p.name} over {MAX_IMAGE // 1000} KB; downscale it")
        elif f"images/{p.name}" not in body:
            e(f"images/{p.name} not referenced in README.md")
    for ref in re.findall(r"\]\((images/[^)\s]+)\)", body):
        if not (d / ref).is_file():
            e(f"README.md links missing file {ref}")
    return errs


def check():
    errs = []
    if MODELS.is_dir():
        for p in MODELS.iterdir():
            if p.is_file() and p.name != ".gitkeep":
                errs.append(f"models/{p.name}: only model directories belong in models/")
    for d in model_dirs():
        errs += check_model(d)
    errs += index(check_only=True, quiet=True)
    return errs


def index_text():
    rows = [
        "# Models",
        "",
        "Generated by `make index` from each model's README front matter. Do not edit.",
        "",
        "| Model | Summary | Category | Status | Tags |",
        "| --- | --- | --- | --- | --- |",
    ]
    n = len(rows)
    for d in model_dirs():
        readme = d / "README.md"
        if not readme.is_file():
            continue
        meta, _ = front_matter(readme.read_text(encoding="utf-8"))
        meta = meta or {}
        cover = next(iter(sorted((d / "images").glob("cover.*"))), None)
        thumb = f'<img src="models/{d.name}/images/{cover.name}" width="96"><br>' if cover else ""
        tags = ", ".join(tags_of(meta) or [])
        rows.append(
            f"| {thumb}[{meta.get('title', d.name)}](models/{d.name}/) | {meta.get('summary', '')} "
            f"| {meta.get('category', '')} | {meta.get('status', '')} | {tags} |"
        )
    if len(rows) == n:
        rows.append("| _no models yet_ | | | | |")
    return "\n".join(rows) + "\n"


def index(check_only, quiet=False):
    path = ROOT / INDEX_FILE
    new = index_text()
    if path.is_file() and path.read_text(encoding="utf-8") == new:
        return []
    if check_only:
        return [f"{INDEX_FILE}: model index is stale (run make index)"]
    path.write_text(new, encoding="utf-8", newline="\n")
    if not quiet:
        print(f"{INDEX_FILE} updated")
    return []


def changed_models(since):
    """Slugs touched since git ref `since` (plus working tree). None means all."""
    def git(*a):
        r = subprocess.run(["git", *a], cwd=ROOT, capture_output=True, text=True)
        return r.stdout.splitlines() if r.returncode == 0 else None
    diff = git("diff", "--name-only", since)
    new = git("ls-files", "-o", "--exclude-standard")
    if diff is None or new is None:
        return None
    files = diff + new
    if "Makefile" in files:  # pinned renderer may have changed
        return None
    return {f.split("/")[1] for f in files if f.startswith("models/") and f.count("/") >= 2}


def render(openscad, check_only, only=None):
    cmd = shlex.split(openscad)
    errs = []
    tmp = Path(tempfile.mkdtemp(prefix=".tmp-render-", dir=ROOT))
    try:
        for d in model_dirs():
            if only is not None and d.name not in only:
                continue
            for scad in sorted((d / "src").glob("*.scad")):
                # same models/<slug>/stl/<name>.stl layout everywhere; --check only adds the temp prefix
                out = (tmp / d.relative_to(ROOT) if check_only else d) / "stl" / f"{scad.stem}.stl"
                out.parent.mkdir(parents=True, exist_ok=True)
                rel = lambda p: p.relative_to(ROOT).as_posix()  # noqa: E731
                r = subprocess.run(
                    cmd + ["--export-format", "binstl", "-o", rel(out), rel(scad)],
                    cwd=ROOT, timeout=900,
                )
                if r.returncode != 0 or not out.is_file() or out.stat().st_size == 0:
                    errs.append(f"{rel(scad)}: render failed")
                elif check_only:
                    committed = d / "stl" / f"{scad.stem}.stl"
                    if not committed.is_file() or committed.read_bytes() != out.read_bytes():
                        errs.append(f"{rel(committed)}: stale, re-render with make stl")
    finally:
        for p in sorted(tmp.rglob("*"), reverse=True):
            p.rmdir() if p.is_dir() else p.unlink()
        tmp.rmdir()
    return errs


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("check")
    s = sub.add_parser("index")
    s.add_argument("--check", action="store_true")
    s = sub.add_parser("render")
    s.add_argument("--check", action="store_true")
    s.add_argument("--openscad", required=True)
    s.add_argument("--model", action="append", default=[], help="render only this slug")
    s.add_argument("--since", help="render only models changed since this git ref")
    a = ap.parse_args()
    if a.cmd == "check":
        errs = check()
    elif a.cmd == "index":
        errs = index(a.check)
    else:
        only = set(a.model) or (changed_models(a.since) if a.since else None)
        errs = render(a.openscad, a.check, only)
    for m in errs:
        print(f"ERROR {m}", file=sys.stderr)
    sys.exit(1 if errs else 0)


if __name__ == "__main__":
    main()
