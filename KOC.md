# KOC Director · Lấy mẫu và xuất tại máy, nhận tư vấn trong chat

Dùng Python 3.11/3.12, Pillow, FFmpeg và FFprobe 6 trở lên (trong PATH hoặc thư mục cài Open Video Enhancer). Nếu đã chạy được editor.py, dùng luôn môi trường đó. Không cần chạy Ollama. Từ thư mục koc, dùng PowerShell.

## 1. Lấy mẫu

```powershell
py -m pip install --upgrade Pillow
py director.py sample
```

Chỉ cài Pillow một lần. Chọn video gốc SDR. Chương trình quét ảnh nhỏ 96 × 96 ở 3 hình/giây, lấy 5 mốc và tối đa 3 mốc thay đổi mạnh. Mỗi ảnh PNG có cạnh dài tối đa 1920 px. Các thư mục kết quả nằm ngay cạnh video, mỗi lần chạy tạo một thư mục mới.

Mở KOC_sample_… và kiểm tra ảnh trước khi chia sẻ. Kéo ChatGPT.zip vào cuộc trò chuyện, kèm mục tiêu, ví dụ “Review tai nghe, giữ đen tự nhiên, áo đỏ bớt nổi, giữ màu da. Hãy đọc brief.json rồi trả file grade.json cho KOC Director.” ZIP chỉ chứa ảnh và brief.json, không có video, âm thanh hay đường dẫn gốc. Nếu không gửi được ZIP, gửi brief.json và các ảnh PNG. Việc gửi ảnh vào chat sẽ chia sẻ nội dung nhìn thấy trong ảnh. Script không tự tải gì lên mạng.

## 2. Kiểm tra đề xuất

Lưu grade.json do ChatGPT trả về. Chạy lệnh sau rồi chọn chính video ban đầu và file JSON vừa lưu.

```powershell
py director.py preview
```

Trong KOC_preview_…, bên trái là gốc, bên phải là bản dự kiến trước khi nén. Nếu chưa hài lòng, gửi lại ảnh so sánh cùng grade.json để tinh chỉnh. Có thể bỏ qua xem thử nếu đã chắc chắn.

## 3. Xuất bản mới

```powershell
py director.py render
```

Chọn lại video gốc và grade.json. Đợi thông báo 100%, mở KOC_render_…/KOC.mp4. Có thể truyền đường dẫn trực tiếp, ví dụ:

```powershell
py director.py render "D:\Video\Example1.mp4" --plan "D:\Video\grade.json"
```

Mã clip được tính từ nội dung tệp. Khi thay đổi hoặc xuất lại bản gốc cần lấy mẫu mới. Mỗi bản xuất lưu kèm cấu hình. Chương trình kiểm tra thời lượng và số luồng âm thanh. Giữ các luồng AAC nếu tất cả là AAC, nếu không sẽ chuyển sang AAC. Không xuất phụ đề rời hay tệp đính kèm. Tắt Ollama khi không dùng để dành RAM.

## Phạm vi chỉnh sửa

Thông số gồm brightness, contrast, gamma, saturation, red_saturation và sharpen. Mức 0 là trung tính. Mỗi đoạn trong segments có thể thay một số giá trị chung theo giây. Chỉ đặt ranh giới ở điểm cắt đã xác nhận để tránh đổi màu đột ngột. Mẫu rời có thể bỏ sót cảnh ngắn. Giảm đỏ có thể ảnh hưởng cả da, bao bì hoặc chữ. Chưa có mặt nạ bám theo vật thể.

Ưu tiên chất lượng H.264 x264 CRF 16 với 3 luồng mã hóa CPU, giới hạn 2 luồng lọc và 2 luồng giải mã. Không dùng GPU để suy luận. Đây là cấu hình khởi điểm cho máy 16 GB, chưa đo hiệu năng trên máy cá nhân. Dùng clip SDR kích thước chẵn, tránh HDR và video có thông tin màu không rõ.

---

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
