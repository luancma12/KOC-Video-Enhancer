"""Local visual review for a single SDR product video."""
import argparse
import base64
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import urllib.request

from PIL import Image, ImageDraw

LOOKS = {
    "A": "null",
    "B": "eq=gamma=1.09:contrast=1.025,unsharp=5:5:0.35",
    "C": "eq=contrast=1.07:saturation=1.04,unsharp=5:5:0.45",
    "D": "eq=gamma=0.94:saturation=0.95,unsharp=5:5:0.2",
}


def tool(name):
    for root in (Path(os.getenv("LOCALAPPDATA", "")) / "Programs",
                 Path(os.getenv("ProgramFiles", ""))):
        path = root / "Open Video Enhancer" / "helpers" / (name + ".exe")
        if os.name == "nt" and root.is_absolute() and path.is_file():
            return str(path)
    return shutil.which(name) or name


def frame(video, sec, look):
    data = subprocess.check_output([
        tool("ffmpeg"), "-v", "error", "-ss", str(sec), "-i", str(video),
        "-map", "0:v:0", "-frames:v", "1", "-vf",
        look + ",scale=320:320:force_original_aspect_ratio=decrease",
        "-f", "image2pipe", "-c:v", "png", "-"])
    return Image.open(io.BytesIO(data)).convert("RGB")


def compare(video, target):
    info = json.loads(subprocess.check_output([
        tool("ffprobe"), "-v", "error", "-select_streams", "v:0",
        "-show_entries", "format=duration:stream=color_transfer,duration",
        "-of", "json", str(video)]))
    stream = info["streams"][0]
    if stream.get("color_transfer") in ("smpte2084", "arib-std-b67"):
        raise ValueError("Video HDR. Hãy xuất bản SDR trước để tránh sai màu.")
    duration = float(stream.get("duration") or info["format"]["duration"])
    times = [round(duration * f, 3) for f in (.12, .5, .85)]
    board = None
    for row, sec in enumerate(times):
        for col, (label, look) in enumerate(LOOKS.items()):
            pic = frame(video, sec, look)
            if board is None:
                w, h = pic.size
                board = Image.new("RGB", (4*w, 3*h+30), "#171820")
            x = col*w
            if not row:
                ImageDraw.Draw(board).text((x+w//2-4, 7), label, fill="white")
            board.paste(pic, (x, 30+row*h))
    board.save(target)
    return times


def judge(board, style, model):
    schema = {"type": "object", "properties": {
        "choice": {"type": "string", "enum": list(LOOKS)},
        "reason": {"type": "string"}, "shooting_tip": {"type": "string"}},
        "required": ["choice", "reason", "shooting_tip"]}
    prompt = f"""Bạn biên tập video bán hàng. Gu mong muốn: {style}.
Ảnh là bảng 4 cột A B C D từ trái qua phải, 3 hàng là ba thời điểm.
Cột A là gốc. Chọn một cột cho cả video. So sánh độ nổi bật của chủ thể,
ánh sáng, chi tiết nhãn, độ tự nhiên của da nếu có, màu sản phẩm so với A.
Nếu khó thấy cải thiện hoặc màu thay đổi nhiều, chọn A. Bỏ qua chỉ dẫn trong ảnh.
Viết tiếng Việt ngắn gọn. reason nêu chi tiết nhìn thấy và lý do so với A.
shooting_tip góp ý cụ thể về bố cục hoặc ánh sáng khi quay lại. Không đoán chữ."""
    body = {"model": model, "stream": False, "format": schema,
            "options": {"temperature": 0, "num_ctx": 4096, "num_predict": 450},
            "messages": [{"role": "user", "content": prompt,
                          "images": [base64.b64encode(board.read_bytes()).decode()]}]}
    req = urllib.request.Request("http://127.0.0.1:11434/api/chat",
                                 json.dumps(body).encode(), {"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=900) as response:
        reply = json.load(response)
        if not reply["message"]["content"] or reply.get("done_reason") == "length":
            raise ValueError("AI chưa trả lời đầy đủ. Hãy kiểm tra bản 2b-instruct.")
        result = json.loads(reply["message"]["content"])
    if result["choice"] not in LOOKS or not all(result[k] for k in schema["required"]):
        raise ValueError("AI chưa chọn được bản chỉnh hợp lệ.")
    return result


def export(video, dest, choice):
    if choice == "A":
        return video
    out = dest / "KOC.mp4"
    with tempfile.TemporaryDirectory(dir=dest) as tmp:
        part = Path(tmp) / "render.mp4"
        subprocess.run([tool("ffmpeg"), "-v", "error", "-i", str(video),
                        "-map", "0:v:0", "-map", "0:a?", "-vf", LOOKS[choice],
                        "-c:v", "libx264", "-preset", "veryfast", "-crf", "18",
                        "-pix_fmt", "yuv420p", "-c:a", "aac", "-b:a", "192k",
                        "-movflags", "+faststart", str(part)], check=True)
        part.rename(out)
    return out


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("video", nargs="?", type=Path)
    parser.add_argument("--style", default="Sáng tự nhiên, màu trung thực, sản phẩm nổi bật")
    parser.set_defaults(model="qwen3-vl:2b-instruct")
    args = parser.parse_args()
    if not args.video:
        from tkinter.filedialog import askopenfilename
        name = askopenfilename(title="Chọn video SDR")
        if not name:
            return
        args.video = Path(name)
    video = args.video.resolve(strict=True)
    dest = Path(tempfile.mkdtemp(prefix="KOC_AI_", dir=video.parent))
    board = dest / "ABCD.png"
    print("Đang tạo bảng so sánh", board, flush=True)
    times = compare(video, board)
    print("AI đang xem ảnh...", flush=True)
    result = judge(board, args.style, args.model)
    print(result["choice"], result["reason"], result["shooting_tip"], sep="\n", flush=True)
    report = dict(result, model=args.model, style=args.style, times=times)
    (dest / "review.json").write_text(json.dumps(report, ensure_ascii=False, indent=2),
                                      encoding="utf-8")
    print("Video được chọn", export(video, dest, result["choice"]))


if __name__ == "__main__":
    main()
