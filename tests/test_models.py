import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
import models  # noqa: E402

README = """---
summary: A thing.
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
        (root / "README.md").write_text(f"x\n{models.START}\n{models.END}\n")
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
        (self.root / "README.md").write_text(f"{models.START}\nold\n{models.END}\n")
        self.assertTrue(any("stale" in e for e in models.check()))

    def test_bad_slug(self):
        self.make(name="Bad_Name")
        self.assertTrue(any("kebab-case" in e for e in self.errors()))


if __name__ == "__main__":
    unittest.main()
