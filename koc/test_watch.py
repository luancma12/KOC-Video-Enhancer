import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import watch as w


class Queue(unittest.TestCase):
    def test_workflow(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            w.init(root)
            video = root / "input" / "Thử nghiệm & tai nghe.mp4"
            subprocess.run([w.d.tool("ffmpeg"), "-v", "error", "-f", "lavfi", "-i",
                            "testsrc2=size=360x640:rate=25", "-f", "lavfi", "-i", "sine",
                            "-t", "2", "-c:v", "libx264", "-c:a", "aac", str(video)], check=True)
            clip = w.d.identify(video)
            proposal = {"settings": dict.fromkeys(w.d.LIMITS, 2), "reason": "test"}
            with patch.object(w.time, "sleep"), patch.object(w, "notify"), patch.object(w, "ask") as ask:
                ask.side_effect = [proposal, {"approved": False, "reason": "hold"}]
                w.watch(root, "fake", once=True)
                self.assertEqual(ask.call_count, 2)
                self.assertFalse(list((root / "output").iterdir()))
                w.watch(root, "fake", once=True)
                self.assertEqual(ask.call_count, 2)
                ask.side_effect = [proposal, {"approved": True, "reason": "ok"}]
                w.watch(root, "fake", once=True, retry=True)
                out, = (root / "output").iterdir()
                self.assertEqual(w.d.probe(out), (2, ["aac"]))
                w.watch(root, "fake", once=True, retry=True)
                self.assertEqual(ask.call_count, 4)
                self.assertEqual(clip, w.d.identify(video))
                proposal["settings"]["gamma"] = 999
                ask.side_effect = [proposal]
                with self.assertRaises(ValueError):
                    w.process(root, video, "fake", clip, w.stamp(video))
                self.assertEqual(ask.call_count, 5)

    def test_request(self):
        def simulate(args, cwd, env, input, **kwargs):
            self.assertNotIn("OPENAI_API_KEY", env)
            self.assertEqual(args.count("-i"), 1)
            self.assertIn("read-only", args)
            self.assertEqual((Path(cwd) / "frame0.png").read_bytes(), b"sample")
            self.assertEqual(json.loads((Path(cwd)/"schema.json").read_text()), w.CHECK)
            w.d.write_json(Path(cwd)/"answer.json", {"approved": True, "reason": "ok"})
            return subprocess.CompletedProcess(args, 0)
        with tempfile.TemporaryDirectory() as tmp, patch.object(w.subprocess, "run", simulate):
            image = Path(tmp) / "private.png"
            image.write_bytes(b"sample")
            self.assertTrue(w.ask("fake", [image], w.VERIFY, w.CHECK)["approved"])


if __name__ == "__main__":
    unittest.main()
