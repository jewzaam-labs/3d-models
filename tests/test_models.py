import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
import models  # noqa: E402

README = """---
title: Thing
summary: A thing.
category: Tools
parametric: no
status: draft
tags: [clip, nina]
---

# Thing

![cover](images/cover.png)

## Constraints

None.

## Print

PETG.
"""


class Base(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        root = Path(self.tmp.name)
        (root / "models").mkdir()
        models.ROOT, models.MODELS = root, root / "models"
        self.root = root

    def tearDown(self):
        self.tmp.cleanup()

    def make(self, name="thing", readme=README):
        d = self.root / "models" / name
        for sub in ("images", "src", "stl"):
            (d / sub).mkdir(parents=True)
        (d / "README.md").write_text(readme)
        (d / "images" / "cover.png").write_bytes(b"x")
        (d / "src" / "thing.scad").write_text("cube(1);")
        (d / "stl" / "thing.stl").write_bytes(b"x")
        return d

    def errors(self):
        models.index(check_only=False, quiet=True)
        return models.check()


class Check(Base):
    def test_valid_model_passes(self):
        self.make()
        self.assertEqual(self.errors(), [])

    def test_empty_repo_passes(self):
        self.assertEqual(self.errors(), [])

    def test_missing_stl(self):
        (self.make() / "stl" / "thing.stl").unlink()
        self.assertTrue(any("no stl/thing.stl" in e for e in self.errors()))

    def test_orphan_stl(self):
        (self.make() / "stl" / "extra.stl").write_bytes(b"x")
        self.assertTrue(any("no src/extra.scad" in e for e in self.errors()))

    def test_banned_3mf_and_version_dir(self):
        d = self.make()
        (d / "stl" / "a.3mf").write_bytes(b"x")
        (d / "src" / "v2").mkdir()
        errs = self.errors()
        self.assertTrue(any("a.3mf" in e for e in errs))
        self.assertTrue(any("'src/v2'" in e for e in errs))

    def test_bad_front_matter(self):
        self.make(readme=README.replace("status: draft", "status: done"))
        self.assertTrue(any("'status'" in e for e in self.errors()))

    def test_missing_section(self):
        self.make(readme=README.replace("## Print", "## Printing"))
        self.assertTrue(any("## Print'" in e for e in self.errors()))

    def test_missing_cover_and_orphan_image(self):
        d = self.make()
        (d / "images" / "cover.png").unlink()
        (d / "images" / "other.png").write_bytes(b"x")
        errs = self.errors()
        self.assertTrue(any("cover" in e for e in errs))
        self.assertTrue(any("not referenced" in e for e in errs))

    def test_stale_index(self):
        self.make()
        self.errors()
        (self.root / "INDEX.md").write_text("old\n")
        self.assertTrue(any("stale" in e for e in models.check()))

    def test_parametric_needs_single_file(self):
        d = self.make(readme=README.replace("parametric: no", "parametric: yes"))
        self.assertEqual(self.errors(), [])
        (d / "src" / "thing.scad").write_text("use <lib/x.scad>;\ncube(1);")
        (d / "src" / "lib").mkdir()
        errs = self.errors()
        self.assertTrue(any("no src/lib" in e for e in errs))
        self.assertTrue(any("use/include" in e for e in errs))

    def test_h1_must_match_title(self):
        self.make(readme=README.replace("# Thing", "# Other"))
        self.assertTrue(any("H1 must equal" in e for e in self.errors()))

    def test_changed_models(self):
        import subprocess
        r = self.root
        git = lambda *a: subprocess.run(["git", "-c", "user.name=t", "-c", "user.email=t@t", *a], cwd=r, check=True, capture_output=True)  # noqa: E731
        git("init", "-q")
        self.make("a")
        self.make("b")
        git("add", "-A")
        git("commit", "-qm", "x")
        (r / "models" / "b" / "src" / "thing.scad").write_text("cube(2);")
        self.assertEqual(models.changed_models("HEAD"), {"b"})
        (r / "Makefile").write_text("x")
        git("add", "Makefile")
        self.assertIsNone(models.changed_models("HEAD"))
        self.assertIsNone(models.changed_models("nonexistent-ref"))

    def test_bad_slug(self):
        self.make(name="Bad_Name")
        self.assertTrue(any("kebab-case" in e for e in self.errors()))


class Render(Base):
    def stub(self, payload):
        script = self.root / "fake_openscad.py"
        log = self.root / "outputs.txt"
        script.write_text(
            f"import sys; a = sys.argv; o = a[a.index('-o') + 1]; open(o, 'wb').write({payload!r}); "
            f"open({str(log)!r}, 'a').write(o + ' ')"
        )
        return f'"{sys.executable}" "{script}"'

    def outputs(self):
        return (self.root / "outputs.txt").read_text().split()

    def test_render_writes_stl_next_to_model(self):
        d = self.make()
        (d / "stl" / "thing.stl").unlink()
        self.assertEqual(models.render(self.stub(b"abc"), check_only=False), [])
        self.assertEqual((d / "stl" / "thing.stl").read_bytes(), b"abc")
        self.assertFalse((d / "stl" / "thing").exists())

    def test_render_check_compares_committed_stl(self):
        d = self.make()
        (d / "stl" / "thing.stl").write_bytes(b"abc")
        self.assertEqual(models.render(self.stub(b"abc"), check_only=True), [])
        errs = models.render(self.stub(b"different"), check_only=True)
        self.assertTrue(any("stale" in e for e in errs))

    def test_check_uses_same_layout_with_a_prefix(self):
        self.make()
        models.render(self.stub(b"abc"), check_only=False)
        models.render(self.stub(b"abc"), check_only=True)
        normal, check = self.outputs()
        self.assertEqual(normal, "models/thing/stl/thing.stl")
        self.assertTrue(check.startswith(".tmp-render-") and check.endswith("/models/thing/stl/thing.stl"))


if __name__ == "__main__":
    unittest.main()
