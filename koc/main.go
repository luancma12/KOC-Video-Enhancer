// KOC is a single-clip launcher for the Windows Open Video Enhancer CLI.
package main

import (
	_ "embed"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

//go:embed Natural.json
var preset []byte

func choose() (string, error) {
	if len(os.Args) > 2 {
		return "", fmt.Errorf("Chỉ chọn một video mỗi lần")
	}
	if len(os.Args) == 2 {
		return filepath.Abs(os.Args[1])
	}
	script := `[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Windows.Forms
$d=New-Object System.Windows.Forms.OpenFileDialog
$d.Title='KOC - Chon video'
$d.Filter='Video|*.mp4;*.mov;*.m4v;*.mkv;*.avi;*.webm|All|*.*'
if ($d.ShowDialog() -eq 'OK'){[Console]::Write($d.FileName)}`
	b, err := exec.Command(filepath.Join(os.Getenv("SystemRoot"), "System32", "WindowsPowerShell", "v1.0", "powershell.exe"), "-NoProfile", "-STA", "-Command", script).Output()
	return string(b), err
}
func process(app, input string) (string, error) {
	if s, e := os.Stat(input); e != nil || !s.Mode().IsRegular() {
		return "", fmt.Errorf("Không mở được video %s", input)
	}
	dir, e := os.MkdirTemp(filepath.Dir(input), ".koc-")
	if e != nil {
		return "", e
	}
	defer os.RemoveAll(dir)
	settings := filepath.Join(dir, "Natural.json")
	if e = os.WriteFile(settings, preset, 0600); e != nil {
		return "", e
	}
	tmp := filepath.Join(dir, "output.mp4")
	cmd := exec.Command(app, "-s", settings, "-o", tmp, input)
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr
	if e = cmd.Run(); e != nil {
		return "", e
	}
	if s, err := os.Stat(tmp); err != nil || s.Size() == 0 {
		return "", fmt.Errorf("Chưa tạo được video")
	}
	base := strings.TrimSuffix(input, filepath.Ext(input)) + "_KOC"
	for n := 1; ; n++ {
		out := base + ".mp4"
		if n > 1 {
			out = fmt.Sprintf("%s_%d.mp4", base, n)
		}
		f, err := os.OpenFile(out, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
		if os.IsExist(err) {
			continue
		}
		if err != nil {
			return "", err
		}
		f.Close()
		if err = os.Rename(tmp, out); err != nil {
			os.Remove(out)
			return "", err
		}
		return out, nil
	}
}
func run() error {
	for _, dir := range []string{filepath.Join(os.Getenv("LOCALAPPDATA"), "Programs", "Open Video Enhancer"), filepath.Join(os.Getenv("ProgramFiles"), "Open Video Enhancer")} {
		app := filepath.Join(dir, "open_video_enhancer.exe")
		if _, err := os.Stat(app); err != nil {
			continue
		}
		input, err := choose()
		if err != nil || input == "" {
			return err
		}
		fmt.Println("Đang chỉnh sáng, màu và độ nét. Vui lòng giữ cửa sổ này mở.")
		out, err := process(app, input)
		if err == nil {
			fmt.Println("Đã lưu:", out)
		}
		return err
	}
	return fmt.Errorf("Hãy cài Open Video Enhancer vào thư mục mặc định")
}
func main() {
	exec.Command(filepath.Join(os.Getenv("SystemRoot"), "System32", "chcp.com"), "65001").Run()
	fmt.Println("KOC   /   Tự nhiên   •   H.264")
	err := run()
	if err != nil {
		fmt.Println("Lỗi:", err)
	}
	if len(os.Args) == 1 {
		fmt.Println("Nhấn Enter để đóng.")
		fmt.Scanln()
	}
	if err != nil {
		os.Exit(1)
	}
}
