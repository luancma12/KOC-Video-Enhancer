# KOC • Chỉnh một video trên Windows 10/11 x64

1. Cài [Open Video Enhancer 1.11.0](https://github.com/spydon/open_video_enhancer/releases/download/v1.11.0%2B17/Open-Video-Enhancer-1.11.0-windows-x64-setup.exe) vào thư mục mặc định. Nếu đã cài bản này, bỏ qua bước này.
2. Vào [Actions](https://github.com/luancma12/KOC-Video-Enhancer/actions/workflows/koc.yaml), chọn lần chạy thành công, tải **KOC-Windows** trong Artifacts và giải nén.
3. Mở KOC.exe rồi chọn một clip, hoặc kéo thả clip lên biểu tượng KOC.exe. Giữ cửa sổ mở đến khi thấy thông báo đã lưu.
4. Xem file có đuôi `_KOC.mp4` bên cạnh bản gốc. Nếu trùng tên, tiện ích thêm số thứ tự. Kiểm tra giọng nói, chữ trên nhãn và màu sản phẩm trước khi đăng.

Tiện ích dùng bộ lọc của Open Video Enhancer trên máy, không tải video lên mạng. Cấu hình [Natural](koc/Natural.json) chỉnh nhẹ cân bằng trắng và mức sáng, giảm nhiễu, tăng nét. Không dùng AI tạo chi tiết, không tăng độ phân giải, tắt lọc tiếng. Âm thanh có thể được mã hóa lại tùy định dạng. Ưu tiên H.264 phần cứng, tự chuyển sang CPU nếu ứng dụng không tìm thấy bộ mã hóa phù hợp.

Nếu không mở được hộp thoại, thử kéo clip vào KOC.exe. Chọn thư mục có quyền ghi và đủ dung lượng. Nếu màu bị lệch, mở bản gốc trong Open Video Enhancer và giảm White balance.
