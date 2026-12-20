"""Windows foreground-only CapCut adapter. No global hotkey listener or clipboard."""
import ctypes
import time
from pathlib import Path
from PIL import ImageGrab, ImageStat


class Halt(RuntimeError):
    pass


class Desktop:
    def __init__(self):
        import win32gui as gui
        import win32api as api
        import win32process as processes
        self.gui, self.api, self.processes = gui, api, processes
        ctypes.windll.user32.SetProcessDpiAwarenessContext(-4)
        print("Trong 6 giây, chuyển sang CapCut, dừng phát và chọn clip. Giữ Esc để dừng.")
        time.sleep(6)
        self.handle = gui.GetForegroundWindow()
        self.pid = processes.GetWindowThreadProcessId(self.handle)[1]
        proc = api.OpenProcess(0x410, False, self.pid)
        try:
            exe = processes.GetModuleFileNameEx(proc, 0)
        finally:
            proc.Close()
        if Path(exe).name.lower() != "capcut.exe":
            raise Halt("Cửa sổ đang mở không thuộc CapCut.exe.")
        self.rect = self.bounds()
        self.guard()

    def bounds(self):
        g, h = self.gui, self.handle
        _, _, w, height = g.GetClientRect(h)
        x, y = g.ClientToScreen(h, (0, 0))
        return x,y,x+w,y+height

    def guard(self, point=None):
        g, h = self.gui, self.handle
        if self.api.GetAsyncKeyState(27) & 0x8000:
            raise Halt("Đã dừng bằng Esc.")
        if (g.GetForegroundWindow() != h or self.bounds() != self.rect
                or self.processes.GetWindowThreadProcessId(h)[1] != self.pid
                or g.IsIconic(h) or not g.IsWindowEnabled(h)):
            raise Halt("CapCut mất tiêu điểm, đổi cửa sổ hoặc đổi kích thước.")
        if point and ctypes.windll.user32.GetAncestor(g.WindowFromPoint(point), 2) != h:
            raise Halt("Vị trí thao tác nằm ngoài cửa sổ CapCut.")

    def grab(self):
        self.guard()
        pic = ImageGrab.grab(window=self.handle).convert("RGB")
        self.guard()
        x,y,r,b = self.rect
        if pic.size != (r-x,b-y) or pic.width < 800 or ImageStat.Stat(pic.convert("L")).stddev[0] < 5:
            raise Halt("Không đọc được ảnh CapCut hoặc sai tỷ lệ DPI. Thử phóng to cửa sổ.")
        pic.thumbnail((1600,1000))
        return pic

    def point(self, x, y):
        l,t,r,b = self.rect
        return l+round(x*(r-l)/1000), t+round(y*(b-t)/1000)

    def act(self, step):
        self.guard()
        api = self.api
        if any(api.GetAsyncKeyState(k) & 0x8000 for k in (1,2,16,17,18,91,92)):
            raise Halt("Hãy thả chuột và các phím bổ trợ.")
        if step["kind"] == "split":
            self.guard()
            api.keybd_event(17, 0, 0, 0)
            try:
                api.keybd_event(66, 0, 0, 0)
                api.keybd_event(66, 0, 2, 0)
            finally:
                api.keybd_event(17, 0, 2, 0)
            return
        p = self.point(step["x"], step["y"])
        self.guard(p)
        api.SetCursorPos(p)
        time.sleep(.15)
        self.guard(p)
        if api.GetCursorPos() != p:
            raise Halt("Chuột đã di chuyển.")
        api.mouse_event(2, 0, 0, 0, 0)
        try:
            if step["kind"] == "drag":
                q = self.point(step["end_x"],step["end_y"])
                for n in range(1,21):
                    here = tuple(round(a+(b-a)*n/20) for a,b in zip(p,q))
                    self.guard(here)
                    api.SetCursorPos(here)
                    time.sleep(.02)
        finally:
            api.mouse_event(4, 0, 0, 0, 0)
