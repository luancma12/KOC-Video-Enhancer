# Chọn màu theo nhận xét của AI

Cài [Python 3.11 hoặc 3.12](https://www.python.org/downloads/windows/) có Python Launcher và [Ollama](https://ollama.com/download/windows). Dùng FFmpeg và FFprobe đã có trong Open Video Enhancer hoặc cài hai công cụ qua PATH. Chạy trong PowerShell tại thư mục koc.

```powershell
py -m pip install Pillow
ollama pull qwen3-vl:2b-instruct
py editor.py
```

Hai lệnh đầu chỉ cần chạy lần đầu. Giữ Ollama chạy. Nếu gặp lỗi kết nối, mở ứng dụng Ollama. Để đổi gu, chạy ví dụ sau.

```powershell
py editor.py --style "Mỹ phẩm tối giản, nền sáng dịu, không làm lệch màu son"
```

Chọn một clip SDR. Trong thư mục KOC_AI_… bên cạnh clip, xem bảng ABCD.png và nhận xét review.json. Mỗi hàng là một thời điểm, mỗi cột là một cách xử lý. A giữ nguyên bản gốc và không tạo bản sao. B nâng sáng, C tăng tương phản, D hạ sáng và giảm bão hòa. B, C, D đều tăng nét nhẹ và xuất KOC.mp4 bằng CPU H.264 và AAC. Thay đổi LOOKS trong editor.py để chỉnh các lựa chọn. Natural.json chỉ áp dụng cho bản PowerShell.

AI xem ba ảnh lấy ở 12%, 50% và 85% thời lượng. AI có thể bỏ sót cảnh cắt nhanh, đọc nhầm nhãn hoặc chọn màu chưa phù hợp. Xem lại clip trước khi đăng. Chưa đánh giá nhịp dựng, chuyển động hay âm thanh. Chỉ dùng clip SDR thông thường, kích thước chẵn. Mô hình mặc định chạy cục bộ qua Ollama, không yêu cầu API trả phí.
