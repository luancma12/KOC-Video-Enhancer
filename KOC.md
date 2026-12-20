**Chế độ AI** · [Hướng dẫn cài đặt và chạy AI chọn màu](koc/AI.md)

# KOC cho Windows 10/11 x64

Cài [Open Video Enhancer 1.11.0](https://github.com/spydon/open_video_enhancer/releases/download/v1.11.0%2B17/Open-Video-Enhancer-1.11.0-windows-x64-setup.exe) vào thư mục mặc định một lần. Nếu đã cài, dùng luôn bản hiện có.

## Chạy trực tiếp

Giải nén toàn bộ gói. Mở thư mục koc chứa KOC.ps1 và Natural.json. Gõ powershell vào thanh địa chỉ của File Explorer rồi nhấn Enter. Chạy một trong hai lệnh sau để chọn video hoặc nhập đường dẫn trực tiếp.

```powershell
.\KOC.ps1
.\KOC.ps1 -Video "D:\Video\Mỹ phẩm.mp4"
```

Nếu Windows chặn script đã tải, kiểm tra mã trong Notepad trước. Nếu tin tưởng mã và máy cá nhân cho phép, dùng hai lệnh sau để gỡ đánh dấu tải xuống của riêng file này và chạy với chính sách RemoteSigned chỉ trong tiến trình mới.

```powershell
Unblock-File -LiteralPath .\KOC.ps1
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\KOC.ps1
```

Nếu cài ở nơi khác, thêm tham số `-App "D:\Open Video Enhancer\open_video_enhancer.exe"`. Kết quả nằm cạnh clip gốc với hậu tố _KOC.mp4, _KOC_2.mp4… Hãy kiểm tra màu sản phẩm và giọng nói trước khi đăng.

## Tùy chỉnh

Mở Natural.json trong Notepad, sửa số, giữ nguyên dấu phẩy và lưu. Mỗi lần chạy script đọc lại file. Để thử nhiều kiểu, sao chép thành Review.json rồi chạy `.\KOC.ps1 -Preset .\Review.json`.

| Thông số | Mặc định | Gợi ý |
|---|---:|---|
| sharpen | 20 | Thử 25 nếu chữ hơi mềm. Giảm nếu có viền sáng |
| autoWhiteBalance | 8 | Đặt 0 nếu màu sản phẩm bị lệch |
| autoLevels | 15 | Thử 20 nếu ánh sáng chưa cân bằng |
| saturation | 0 | Số dương làm màu đậm hơn, số âm làm nhạt hơn |
| denoise | 8 | Giảm nếu ảnh bị mất chi tiết |

Các mức trên từ 0 đến 100, riêng saturation từ -100 đến 100. Script không tải clip lên mạng. Bộ lọc và mã hóa chạy qua Open Video Enhancer. Cấu hình giữ kích thước, tắt lọc tiếng và ưu tiên H.264 phần cứng. Âm thanh có thể được mã hóa lại. Không cần Go, Flutter hoặc KOC.exe.
