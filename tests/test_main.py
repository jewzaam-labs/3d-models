import sys
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
import models  # noqa: E402


def run_main(*argv):
    """Run main() with patched argv; return its exit code."""
    with mock.patch("sys.argv", ["models.py", *argv]):
        with unittest.TestCase().assertRaises(SystemExit) as cm:
            models.main()
    return cm.exception.code


class Main(unittest.TestCase):
    def test_check_ok_exits_0(self):
        with mock.patch.object(models, "check", return_value=[]) as c:
            self.assertEqual(run_main("check"), 0)
        c.assert_called_once_with()

    def test_check_errors_exit_1(self):
        with mock.patch.object(models, "check", return_value=["x: bad"]):
            self.assertEqual(run_main("check"), 1)

    def test_render_maps_flags(self):
        with mock.patch.object(models, "render", return_value=[]) as r:
            self.assertEqual(run_main("render", "--check", "--openscad", "oscad", "--model", "a"), 0)
        r.assert_called_once_with("oscad", True, {"a"})

    def test_render_since_uses_changed_models(self):
        with mock.patch.object(models, "changed_models", return_value={"b"}) as cm, \
                mock.patch.object(models, "render", return_value=["e"]) as r:
            self.assertEqual(run_main("render", "--openscad", "oscad", "--since", "main"), 1)
        cm.assert_called_once_with("main")
        r.assert_called_once_with("oscad", False, {"b"})

    def test_missing_openscad_exits_2(self):
        with mock.patch("sys.stderr"):
            self.assertEqual(run_main("render"), 2)


if __name__ == "__main__":
    unittest.main()
