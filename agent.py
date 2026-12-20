import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile
import time
from PIL import Image, ImageChops, ImageStat, ImageDraw
from desktop import Desktop, Halt
from vision import ask, PLAN, ACTION, REVIEW

HOME = Path(__file__).resolve().parent / "local"
DEFAULT = "Review sản phẩm, chủ thể rõ, giảm phần thừa, giữ lời nói, màu da và màu sản phẩm."


def save(path, data):
    tmp = path.with_suffix(".tmp")
    tmp.write_text(json.dumps(data,ensure_ascii=False,indent=2), encoding="utf8")
    tmp.replace(path)


def memory(path):
    if path.exists():
        return json.loads(path.read_text(encoding="utf8"))
    return {"feedback":[], "blocked":[]}


def fingerprint(step):
    keys = {"click":["x","y"], "drag":["x","y","end_x","end_y"], "split":[]}
    return [step["kind"]] + [round(step[k]/10) for k in keys[step["kind"]]]


def allowed(step, blocked):
    kind = step["kind"]
    if kind not in ("click","drag","split") or not 90 <= step["confidence"] <= 100:
        raise Halt("Không đủ chắc chắn để thao tác.")
    if not step["target"].strip() or not step["expected"].strip():
        raise Halt("Thiếu mục tiêu kiểm chứng.")
    if kind != "split":
        def inside(x,y):
            return 10 <= x <= 990 and 105 <= y <= 980
        if not inside(step["x"],step["y"]):
            raise Halt("Vị trí ngoài vùng cho phép.")
        if kind == "drag":
            if (not inside(step["end_x"],step["end_y"]) or
                    abs(step["end_x"]-step["x"]) > 120 or abs(step["end_y"]-step["y"]) > 15):
                raise Halt("Chỉ kéo ngang trong phạm vi nhỏ.")
    if fingerprint(step) in blocked:
        raise Halt("Hành động này đã bị chặn do lần trước không thành công.")


def changed(a,b):
    if a.size != b.size:
        return True
    diff = ImageChops.difference(a,b).convert("L")
    return ImageStat.Stat(diff).mean[0] > 0.8 or sum(diff.histogram()[45:]) > 240


def mark(frame, step):
    pic = frame.copy()
    draw = ImageDraw.Draw(pic)
    if step["kind"] != "split":
        x = round(step["x"] * pic.width / 1000)
        y = round(step["y"] * pic.height / 1000)
        if step["kind"] == "drag":
            end = round(step["end_x"]*pic.width/1000), round(step["end_y"]*pic.height/1000)
            draw.line((x,y,*end), fill="cyan", width=2)
        draw.ellipse((x-12,y-12,x+12,y+12), outline="magenta", width=3)
    return pic


def samples(video):
    if not video:
        return [], []
    import io
    def tool(name):
        for folder in (Path(os.getenv("LOCALAPPDATA",""))/"Programs",Path(os.getenv("ProgramFiles",""))):
            file = folder/"Open Video Enhancer"/"helpers"/(name+".exe")
            if file.is_absolute() and file.is_file():
                return str(file)
        return name
    video = str(video.resolve(strict=True))
    duration = float(subprocess.check_output([tool("ffprobe"),"-v","error","-show_entries",
                     "format=duration","-of","csv=p=0",video]))
    times = [round(duration*p,3) for p in (.08,.32,.55,.78,.92)]
    pics = []
    for t in times:
        data = subprocess.check_output([tool("ffmpeg"),"-v","error","-ss",str(t),"-i",video,
            "-frames:v","1","-vf","scale=768:768:force_original_aspect_ratio=decrease",
            "-c:v","png","-f","image2pipe","-"])
        pics.append(Image.open(io.BytesIO(data)).convert("RGB"))
    return pics,times


def run(ui, args, folder, db, model=ask):
    mem = memory(db)
    frame = ui.grab()
    frame.save(folder/"screen.png")
    extras,times = samples(args.video)
    context = json.dumps({"brief":args.goal, "feedback":mem["feedback"][-25:],
                          "blacklist_kind_and_coordinates_divided_by_10":mem["blocked"][-30:]},
                         ensure_ascii=False)
    prompt = ("Image 1 is the open CapCut project. Confirm if the editor and timeline are visible. "
              "Optional remaining images are source samples in seconds at "+str(times)+
              ". Source times are NOT timeline times. Make a prioritized, concrete editing plan, "
              "with location or visible landmark, exact conservative settings, purpose and check for "
              "each step. State uncertainty and what needs manual review. "+context)
    plan = model(args.engine,[frame]+extras,prompt,PLAN)
    save(folder/"plan.json",plan)
    lines = [plan["project"],plan["observations"]]
    for i,s in enumerate(plan["steps"],1):
        lines.append(f"{i}. {s['time']} • {s['goal']}\n{s['operation']}\nKiểm tra: {s['success']}")
    lines.append("Cần kiểm tra: "+plan["uncertainty"])
    text = "\n\n".join(lines)
    (folder/"plan.txt").write_text(text,encoding="utf-8-sig")
    print(text,flush=True)
    if not args.auto:
        return
    if changed(frame,ui.grab()):
        raise Halt("Giao diện đã đổi trong lúc lập kế hoạch.")
    history = []
    for n in range(1,args.steps+1):
        prompt = """From this current CapCut screenshot choose ONE next action towards the plan.
If timeline, selected clip or exact control is unclear, use stop. Use done when completed.
Only click editing tabs, a timeline clip, time ruler or adjustment controls. Drag only an
existing horizontal slider knob by a small delta, or split using Ctrl+B only at verified playhead.
Never delete or use menus, text fields, account, external, publishing or payment controls.
Coordinates integer 0..1000 normalized over entire screenshot from top left. Avoid top 10.5%.
Set unused coordinates to zero. Confidence 0..100. Describe expected visible change.
""" + context + "\nPlan: " + text + "\nCompleted: " + json.dumps(history,ensure_ascii=False)
        step = model(args.engine,[frame],prompt,ACTION)
        save(folder/f"{n:02}_action.json",step)
        print(n,step["kind"],step["target"],step["expected"],flush=True)
        if step["kind"] in ("stop","done"):
            return
        allowed(step,mem["blocked"])
        marked = mark(frame,step)
        marked.save(folder/f"{n:02}_target.png")
        preflight = model(args.engine,[marked],
            "Independently check this proposed CapCut edit. For click or drag the center of the "
            "magenta ring MUST be on the named control, cyan is drag path. Only allow edit tabs, "
            "clip selection, ruler, adjustment sliders. For split check selected clip and playhead. "
            "Reject any ambiguity, dialogs, unrelated controls, deletion or publishing. Action: "
            +json.dumps(step,ensure_ascii=False),REVIEW)
        save(folder/f"{n:02}_check.json",preflight)
        if preflight["status"] != "pass":
            mem["blocked"].append(fingerprint(step))
            mem["feedback"].append("Sai vị trí: "+step["target"]+" — "+preflight["reason"])
            save(db,mem)
            raise Halt("Không xác nhận được vị trí. "+preflight["reason"])
        if changed(frame,ui.grab()):
            raise Halt("Hình ảnh thay đổi trước khi thao tác.")
        key = fingerprint(step)
        if any(item["key"]==key for item in history):
            raise Halt("Dừng do lặp thao tác trong cùng phiên.")
        # Fail closed if the process crashes or the review service is unavailable.
        mem["blocked"].append(key)
        save(db,mem)
        ui.act(step)
        time.sleep(.8)
        after = ui.grab()
        after.save(folder/f"{n:02}_after.png")
        review = {"status":"fail","reason":"Không thấy giao diện thay đổi."}
        if changed(frame,after):
            review = model(args.engine,[frame,after],
                "Compare BEFORE and AFTER. Only pass if the expected CapCut change is clearly visible "
                "and no other unintended edit is apparent. Expected: "+step["expected"],REVIEW)
        save(folder/f"{n:02}_review.json",review)
        print(review["status"],review["reason"],flush=True)
        if review["status"] != "pass":
            mem["feedback"].append("Tránh lặp lại: "+step["target"]+" — "+review["reason"])
            save(db,mem)
            raise Halt("Chưa xác nhận được kết quả. Đã chặn thao tác. Kiểm tra bản sao trước khi tiếp tục.")
        mem["blocked"].remove(key)
        save(db,mem)
        history.append({"key":key,"result":review["reason"]})
        frame = after
    print("Đã hết số thao tác của phiên. Hãy kiểm tra timeline.")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--engine",choices=["ollama","codex"],default="ollama")
    parser.add_argument("--goal",default=DEFAULT)
    parser.add_argument("--video",type=Path)
    parser.add_argument("--steps",type=int,choices=range(1,21),default=4)
    parser.add_argument("--auto",action="store_true")
    parser.add_argument("--feedback")
    parser.add_argument("--reject",type=Path,help="File NN_action.json của hành động cần chặn")
    args = parser.parse_args()
    HOME.mkdir(exist_ok=True)
    db = HOME/"memory.json"
    if args.feedback or args.reject:
        mem = memory(db)
        if args.feedback:
            mem["feedback"].append(args.feedback)
        if args.reject:
            step = json.loads(args.reject.read_text(encoding="utf8"))
            key = fingerprint(step)
            if key not in mem["blocked"]:
                mem["blocked"].append(key)
        save(db,mem)
        print("Đã cập nhật bộ nhớ trên máy.")
        return
    if os.name != "nt":
        raise Halt("Cần Windows và CapCut Desktop.")
    folder = Path(tempfile.mkdtemp(prefix=time.strftime("%Y%m%d-%H%M%S_"),dir=HOME))
    print("Kết quả:",folder,flush=True)
    if args.engine=="codex":
        print("Codex sẽ nhận ảnh cửa sổ, ảnh mẫu nếu có, kế hoạch và phản hồi.")
    ui = Desktop()
    run(ui,args,folder,db)


if __name__ == "__main__":
    try:
        main()
    except (RuntimeError, ValueError, OSError, subprocess.SubprocessError) as e:
        raise SystemExit(f"Dừng: {e}")
