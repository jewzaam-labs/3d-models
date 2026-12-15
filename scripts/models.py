#!/usr/bin/env python3
"""Validate repo structure, build the README model index, render STLs.

Stdlib only. Commands: check, index [--check], render [--check] --openscad CMD.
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
IMAGE_EXT = {".png", ".jpg", ".jpeg", ".webp"}
MAX_IMAGE = 1_000_000
BANNED_EXT = {".3mf", ".mp4", ".mov", ".avi", ".mkv", ".webm", ".gif", ".step", ".stp"}
BANNED_DIR = re.compile(r"^(v\d+|old|archive|legacy|backup|history|wip)$", re.I)
REQUIRED_H2 = ("Constraints", "Print")
START, END = "<!-- models:start -->", "<!-- models:end -->"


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
    body = ""
    if not readme.is_file():
        e("README.md missing")
    else:
        meta, body = front_matter(readme.read_text(encoding="utf-8"))
        if meta is None:
            e("README.md needs front matter (summary, status, tags)")
        else:
            s = meta.get("summary", "")
            if not s or len(s) > 120:
                e("front matter 'summary' required, one line, max 120 chars")
            if meta.get("status") not in STATUSES:
                e(f"front matter 'status' must be one of {STATUSES}")
            if not tags_of(meta):
                e("front matter 'tags' must be a non-empty list: [a, b]")
        if not re.search(r"^# \S", body, re.M):
            e("README.md needs an H1 title")
        for h in REQUIRED_H2:
            if not re.search(rf"^## {h}\s*$", body, re.M):
                e(f"README.md missing '## {h}' section")

    src, stl, img = d / "src", d / "stl", d / "images"
    scads = {p.stem for p in src.glob("*.scad")} if src.is_dir() else set()
    stls = {p.stem for p in stl.glob("*.stl")} if stl.is_dir() else set()
    if not scads:
        e("src/ needs at least one top-level .scad (render target)")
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


def index_block():
    rows = ["| Model | Summary | Status | Tags |", "| --- | --- | --- | --- |"]
    for d in model_dirs():
        readme = d / "README.md"
        if not readme.is_file():
            continue
        meta, _ = front_matter(readme.read_text(encoding="utf-8"))
        meta = meta or {}
        cover = next((p for p in sorted((d / "images").glob("cover.*"))), None)
        thumb = f'<img src="models/{d.name}/images/{cover.name}" width="96">' if cover else ""
        tags = ", ".join(tags_of(meta) or [])
        rows.append(
            f"| {thumb}<br>[{d.name}](models/{d.name}/) | {meta.get('summary', '')} "
            f"| {meta.get('status', '')} | {tags} |"
        )
    if len(rows) == 2:
        rows.append("| _no models yet_ | | | |")
    return "\n".join([START, *rows, END])


def index(check_only, quiet=False):
    readme = ROOT / "README.md"
    text = readme.read_text(encoding="utf-8")
    pat = re.compile(re.escape(START) + r".*?" + re.escape(END), re.S)
    if not pat.search(text):
        return [f"README.md: missing {START} ... {END} markers"]
    new = pat.sub(lambda _: index_block(), text)
    if new == text:
        return []
    if check_only:
        return ["README.md: model index is stale (run make index)"]
    readme.write_text(new, encoding="utf-8", newline="\n")
    if not quiet:
        print("README.md index updated")
    return []


def render(openscad, check_only):
    cmd = shlex.split(openscad)
    errs = []
    tmp = Path(tempfile.mkdtemp(prefix=".tmp-render-", dir=ROOT))
    try:
        for d in model_dirs():
            for scad in sorted((d / "src").glob("*.scad")):
                out = (tmp if check_only else d / "stl") / d.name / f"{scad.stem}.stl"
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
    a = ap.parse_args()
    if a.cmd == "check":
        errs = check()
    elif a.cmd == "index":
        errs = index(a.check)
    else:
        errs = render(a.openscad, a.check)
    for m in errs:
        print(f"ERROR {m}", file=sys.stderr)
    sys.exit(1 if errs else 0)


if __name__ == "__main__":
    main()
