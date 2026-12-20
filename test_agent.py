import argparse
import tempfile
import unittest
from pathlib import Path
from PIL import Image
import agent as a
import vision


class MockUI:
    def __init__(self, moves=True):
        self.edits = 0
        self.moves = moves

    def grab(self):
        return Image.new("RGB", (80,80), "red" if self.edits and self.moves else "blue")

    def act(self, step):
        self.edits += 1


class Tests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.folder = Path(tmp.name)
        self.db = self.folder/"memory.json"
        self.args = argparse.Namespace(video=None, goal="Tech", engine="ollama", auto=True, steps=1)
        self.plan = dict(project="Demo", observations="red", uncertainty="audio",
                         steps=[dict(time="intro",goal="view",operation="adjust",success="open")])
        self.action = dict(kind="click",target="adjust",expected="opens",confidence=96,
                           x=500,y=600,end_x=0,end_y=0)
        self.check = dict(status="pass",reason="open")

    def model(self,engine,images,request,schema):
        result = {id(a.PLAN):self.plan,id(a.ACTION):self.action,id(a.REVIEW):self.check}[id(schema)]
        if "Independently" in request and self.check["status"]=="uncertain":
            result=dict(status="pass",reason="correct target")
        vision.validate(result,schema)
        return result

    def run_ui(self,ui):
        a.run(ui,self.args,self.folder,self.db,self.model)

    def test_pass(self):
        ui = MockUI()
        self.run_ui(ui)
        self.assertEqual(ui.edits,1)
        self.assertEqual(a.memory(self.db)["blocked"],[])

    def test_plan_only(self):
        self.args.auto = False
        ui = MockUI()
        self.run_ui(ui)
        self.assertTrue((self.folder/"plan.txt").is_file())
        self.assertEqual(ui.edits,0)

    def test_no_change_blocked_next_time(self):
        ui = MockUI(False)
        for _ in range(2):
            with self.assertRaises(a.Halt):
                self.run_ui(ui)
        self.assertEqual(ui.edits,1)
        self.assertEqual(len(a.memory(self.db)["feedback"]),1)

    def test_uncertain(self):
        self.check["status"]="uncertain"
        with self.assertRaises(a.Halt):
            self.run_ui(MockUI())
        self.assertTrue(a.memory(self.db)["blocked"])

    def test_bad_target(self):
        self.check["status"]="fail"
        ui = MockUI()
        with self.assertRaises(a.Halt):
            self.run_ui(ui)
        self.assertEqual(ui.edits,0)
        self.assertTrue(a.memory(self.db)["blocked"])

    def test_wrong_focus_or_changed(self):
        ui = MockUI()
        images = iter([ui.grab(),Image.new("RGB",(80,80),"green")])
        ui.grab = lambda: next(images)
        with self.assertRaises(a.Halt):
            self.run_ui(ui)
        self.assertEqual(ui.edits,0)

    def test_reject(self):
        for override in (dict(x=1001),dict(confidence=60),dict(kind="drag",end_x=960),dict(y=4)):
            with self.assertRaises(a.Halt):
                a.allowed({**self.action,**override},[])
        with self.assertRaises(ValueError):
            vision.validate({**self.action,"kind":"shell"},a.ACTION)
