"""Offline sample -> ChatGPT review -> offline preview/render for SDR clips."""
import argparse
import hashlib
import io
import json
import math
from pathlib import Path
import subprocess
import tempfile
import zipfile

from PIL import Image, ImageChops, ImageStat
from editor import tool

LIMITS = dict(brightness=10, contrast=20, gamma=20, saturation=25,
              red_saturation=25, sharpen=70)


def probe(video):
    data = json.loads(subprocess.check_output([
        tool("ffprobe"), "-v", "error", "-show_streams", "-show_format",
        "-of", "json", str(video)]))
    streams = data["streams"]
    v = next(s for s in streams if s["codec_type"] == "video")
    if (v.get("color_transfer") in ("smpte2084", "arib-std-b67")
            or v.get("color_primaries") == "bt2020"
            or any("DOVI" in s["side_data_type"] for s in v.get("side_data_list", []))):
        raise ValueError("Hãy chuyển HDR sang SDR trước khi chỉnh màu.")
    if v["width"] % 2 or v["height"] % 2:
        raise ValueError("Kích thước video phải là số chẵn.")
    duration = float(v.get("duration") or data["format"]["duration"])
    if not math.isfinite(duration) or duration <= 0:
        raise ValueError("Không xác định được thời lượng.")
    return duration, [s["codec_name"] for s in streams if s["codec_type"] == "audio"]


def identify(video):
    digest = hashlib.sha256()
    with video.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()[:16]


def ff(video):
    return [tool("ffmpeg"), "-nostdin", "-v", "error", "-filter_threads", "2",
            "-threads", "2", "-i", str(video), "-map", "0:v:0"]


def moments(video, duration):
    # Stream tiny RGB thumbnails. Keep only the strongest changes per time bin.
    cmd = ff(video) + ["-vf", "fps=3,scale=96:96:flags=area", "-pix_fmt", "rgb24",
                       "-f", "rawvideo", "-"]
    best = {}
    last = None
    count = 0
    with subprocess.Popen(cmd, stdout=subprocess.PIPE) as proc:
        while True:
            raw = proc.stdout.read(96 * 96 * 3)
            if not raw:
                break
            current = Image.frombytes("RGB", (96, 96), raw)
            t = count / 3
            if last is not None and t < duration - .3:
                score = sum(ImageStat.Stat(ImageChops.difference(last, current)).mean) / 3
                key = int(12 * t / duration)
                if score > 16 and score > best.get(key, (0,))[0]:
                    best[key] = (score, t + .18)
            last = current
            count += 1
            if count % 90 == 0:
                print(f"Quét cảnh {t:.0f}/{duration:.0f} s", flush=True)
        if proc.wait():
            raise ValueError("Không đọc được video.")
    times = [duration * p for p in (.06, .27, .5, .73, .93)]
    for _, t in sorted(best.values(), reverse=True):
        if len(times) == 8:
            break
        if min(abs(x-t) for x in times) > min(.6, duration / 15):
            times.append(t)
    return sorted(set(round(min(t, max(0, duration-.1)), 3) for t in times))


def still(video, t, filters="null"):
    # Place seek before input. Segment conditions are resolved at t by preview().
    cmd = ff(video)
    cmd[cmd.index("-i"):cmd.index("-i")] = ["-ss", str(t)]
    raw = subprocess.check_output(cmd + ["-vf", filters, "-frames:v", "1",
                                         "-f", "image2pipe", "-c:v", "png", "-"])
    if not raw:
        raise ValueError(f"Không có ảnh tại {t} s.")
    return Image.open(io.BytesIO(raw)).convert("RGB")


def write_json(file, obj):
    file.write_text(json.dumps(obj, ensure_ascii=False, indent=2), encoding="utf-8")


def sample(video, folder, duration, clip):
    times = moments(video, duration)
    brief = {
        "instruction": "Review the original frames as a KOC product editor. Explain in Vietnamese. "
        "Return a downloadable grade.json matching template. Use subtle changes, protect skin and "
        "product colors. Use a single global grade unless a cut is confirmed. No extra keys. "
        "Values are percentage points relative to neutral 0. gamma positive lifts midtones. "
        "sharpen is nonnegative. red_saturation affects all reds. Optional segments replace "
        "individual global values from start inclusive to end exclusive in seconds.",
        "limits_plus_minus": LIMITS, "duration": duration, "frames": {},
        "template": {"clip": clip, "global": dict.fromkeys(LIMITS, 0), "segments": []},
        "segment_example": {"start": 0, "end": min(1, duration), "settings": {"gamma": 3}}
    }
    with zipfile.ZipFile(folder / "ChatGPT.zip", "w") as z:
        for i, t in enumerate(times, 1):
            print(f"Lấy mẫu {i}/{len(times)} ở {t} s", flush=True)
            pic = still(video, t)
            name = f"{i:02}_{t:.3f}s.png"
            brief["frames"][name] = {"seconds": t, "original_size": pic.size}
            pic.thumbnail((1920, 1920), Image.Resampling.LANCZOS)
            pic.save(folder / name)
            z.write(folder / name, name)
        write_json(folder / "brief.json", brief)
        z.write(folder / "brief.json", "brief.json")
    print("Gửi vào chat:", folder / "ChatGPT.zip")


def validate(plan, clip, duration):
    if not isinstance(plan, dict) or set(plan) != {"clip", "global", "segments"} or plan["clip"] != clip:
        raise ValueError("Sai cấu trúc hoặc cấu hình dành cho clip khác.")
    def check(settings):
        if not isinstance(settings, dict) or not settings:
            raise ValueError("Thiếu thông số chỉnh màu.")
        for k, v in settings.items():
            if (k not in LIMITS or type(v) not in (int, float)
                    or not (0 if k == "sharpen" else -LIMITS[k]) <= v <= LIMITS[k]):
                raise ValueError(f"Thông số không hợp lệ: {k}")
    check(plan["global"])
    prev = 0
    if not isinstance(plan["segments"], list) or len(plan["segments"]) > 12:
        raise ValueError("Tối đa 12 đoạn.")
    for s in plan["segments"]:
        if not isinstance(s, dict) or set(s) != {"start", "end", "settings"}:
            raise ValueError("Sai cấu trúc đoạn.")
        a, b = s["start"], s["end"]
        if type(a) not in (float, int) or type(b) not in (float, int) or not prev <= a < b <= duration:
            raise ValueError("Đoạn bị trùng hoặc vượt thời lượng.")
        check(s["settings"])
        prev = b


def ranges(plan, duration):
    base = plan["global"]
    start = 0
    for s in plan["segments"]:
        if start < s["start"]:
            yield start, s["start"], base
        yield s["start"], s["end"], {**base, **s["settings"]}
        start = s["end"]
    if start < duration:
        yield start, duration, base


def grade(values):
    b, c, g, s, r, sharp = [values.get(k, 0)/100 for k in LIMITS]
    if any((b, c, g, s)):
        yield f"eq=brightness={b}:contrast={1+c}:gamma={1+g}:saturation={1+s}"
    if r:
        yield f"huesaturation=colors=r:saturation={r}"
    if sharp:
        yield f"unsharp=5:5:{sharp}:5:5:0"


def graph(parts, duration):
    filters = []
    for a, b, values in parts:
        condition = "" if a == 0 and b == duration else f":enable='gte(t,{a})*lt(t,{b})'"
        filters.extend(f + condition for f in grade(values))
    return ",".join(filters) or "null"


def preview(video, folder, parts, duration):
    times = sorted(set(moments(video, duration) + [(a+b)/2 for a,b,_ in parts]))
    for i, t in enumerate(times, 1):
        values = next(v for a,b,v in parts if a <= t < b)
        before = still(video, t)
        after = still(video, t, ",".join(grade(values)) or "null")
        for pic in (before, after):
            pic.thumbnail((1280, 1600))
        w,h = before.size
        pair = Image.new("RGB", (2*w, h))
        pair.paste(before)
        pair.paste(after, (w, 0))
        pair.save(folder / f"{i:02}_{t:.3f}s.png")
        print(f"So sánh {i}/{len(times)}", flush=True)


def render(video, folder, parts, duration, audio):
    out = folder / "KOC.mp4"
    with tempfile.TemporaryDirectory(dir=folder) as tmp:
        part = Path(tmp) / "render.mp4"
        cmd = ff(video) + ["-map", "0:a?", "-vf", graph(parts, duration),
            "-c:v", "libx264", "-threads:v", "3", "-preset", "medium", "-crf", "16",
            "-pix_fmt", "yuv420p", "-fps_mode", "passthrough", "-movflags", "+faststart"]
        cmd += ["-c:a", "copy"] if all(x == "aac" for x in audio) else ["-c:a", "aac", "-b:a", "192k"]
        with subprocess.Popen(cmd + ["-progress", "pipe:1", str(part)],
                              stdout=subprocess.PIPE, text=True) as proc:
            for line in proc.stdout:
                if line.startswith("out_time_us=") and line[12:].strip().isdigit():
                    print(f"Xuất {min(99, int(line[12:])/duration/10000):.1f}%", end="\r", flush=True)
            if proc.wait():
                raise ValueError("Xuất video thất bại.")
        seconds, tracks = probe(part)
        if abs(seconds-duration) > .25 or len(tracks) != len(audio):
            raise ValueError("Sai thời lượng hoặc số kênh tiếng sau khi xuất.")
        part.rename(out)
    print("Hoàn tất 100%:", out)


def choose(title, pattern):
    from tkinter.filedialog import askopenfilename
    name = askopenfilename(title=title, filetypes=[(title, pattern), ("All", "*.*")])
    if not name:
        raise SystemExit()
    return Path(name)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=["sample", "preview", "render"])
    parser.add_argument("video", nargs="?", type=Path)
    parser.add_argument("--plan", type=Path)
    args = parser.parse_args()
    video = (args.video or choose("Chọn video gốc", "*.mp4 *.mov *.mkv *.m4v")).resolve()
    duration, audio = probe(video)
    print("Đang xác minh video...", flush=True)
    clip = identify(video)
    if args.mode != "sample":
        path = args.plan or choose("Chọn grade.json", "*.json")
        plan = json.loads(path.read_text(encoding="utf-8-sig"))
        validate(plan, clip, duration)
        parts = list(ranges(plan, duration))
    folder = Path(tempfile.mkdtemp(prefix=f"KOC_{args.mode}_", dir=video.parent))
    if args.mode == "sample":
        sample(video, folder, duration, clip)
    else:
        write_json(folder / "grade.json", plan)
        if args.mode == "preview":
            preview(video, folder, parts, duration)
        else:
            render(video, folder, parts, duration, audio)
    print("Thư mục kết quả:", folder)


if __name__ == "__main__":
    try:
        main()
    except (ValueError, OSError, subprocess.CalledProcessError) as exc:
        raise SystemExit(f"Lỗi: {exc}")
