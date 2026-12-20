import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
import zipfile

import director as d


class Workflow(unittest.TestCase):
    def test_limits(self):
        for invalid in ({"contrast": 99}, {"gamma": "3"}, {"filter": "null"},
                        {"sharpen": -1}, {"brightness": float("nan")}):
            with self.assertRaises(ValueError):
                d.validate({"clip": "id", "global": invalid, "segments": []}, "id", 3)

    def test_clip(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            video = root / "Mỹ phẩm.mp4"
            subprocess.run([d.tool("ffmpeg"), "-v", "error", "-f", "lavfi", "-i",
                "testsrc2=size=360x640:rate=25", "-f", "lavfi", "-i", "sine",
                "-t", "3", "-c:v", "libx264", "-c:a", "aac", str(video)], check=True)
            original = d.identify(video)
            def run(mode, *args):
                subprocess.run([sys.executable, d.__file__, mode, str(video), *args], check=True)
            run("sample")
            with zipfile.ZipFile(next(root.glob("KOC_sample_*/ChatGPT.zip"))) as z:
                info = json.loads(z.read("brief.json"))
                self.assertEqual(set(z.namelist()), set(info["frames"]) | {"brief.json"})
            grade = info["template"]
            grade["global"].update(gamma=5, sharpen=20, red_saturation=-7)
            grade["segments"] = [info["segment_example"]]
            with self.assertRaises(ValueError):
                d.validate(grade, "other", 3)
            plan = root / "grade.json"
            d.write_json(plan, grade)
            run("preview", "--plan", str(plan))
            self.assertTrue(list(root.glob("KOC_preview_*/*.png")))
            run("render", "--plan", str(plan))
            out = next(root.glob("KOC_render_*/KOC.mp4"))
            self.assertEqual(d.probe(out), (3, ["aac"]))
            self.assertEqual(d.identify(video), original)
            self.assertEqual(d.still(out, 1).size, (360, 640))


if __name__ == "__main__":
    unittest.main()
