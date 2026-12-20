# CapCut Editor Agent · Bản thử nghiệm Windows

Đây là dự án Python độc lập. Có thể chạy từ ZIP hoặc clone riêng nhánh capcut-editor-agent. Dự án không cần KOC Video Enhancer. Không lưu ảnh, phản hồi hay video vào Git.

## Cài đặt một lần

Dùng Windows 10 x64, Python 3.11 x64, CapCut Desktop bản Windows và [Ollama](https://ollama.com/download/windows). Mở PowerShell trong thư mục có agent.py và chạy

```powershell
py -m pip install -r requirements.txt
ollama pull qwen3-vl:2b-instruct
```

Nếu đã có model trên máy, bỏ qua lệnh pull. Mở Ollama. Không cần cài thêm FFmpeg để chụp giao diện.

## Kiểm tra trước khi giao chuột

1. Tạo bản sao dự án trong CapCut. Mở bản sao, phóng to cửa sổ, dừng phát ở cảnh quan trọng, chọn clip trong timeline và mở Adjust. Đóng hộp thoại phụ. Tránh đặt cửa sổ khác lên trên. Giữ CapCut và Python ở quyền người dùng thường.
2. Mở Plan.cmd. Trong 6 giây chuyển sang CapCut bằng Alt+Tab. Giữ nguyên bố cục. Xem local/<phiên>/screen.png và plan.txt. Nếu vùng xem trước đen, ảnh lệch, AI nhận sai nút hoặc mục tiêu, chỉ dùng lập kế hoạch. Nếu cửa sổ chưa phải CapCut.exe khi hết giờ, chương trình dừng.
3. Để đánh giá cả clip gốc, dùng lệnh dưới. Cần FFmpeg và FFprobe trong PATH hoặc đã cài Open Video Enhancer. Năm khung hình ở 8%, 32%, 55%, 78% và 92% bổ sung cho ảnh CapCut. Mốc video gốc có thể khác timeline đã dựng. Mô hình không nghe lời thoại hay đọc toàn bộ timeline. Nếu hết ngữ cảnh, bỏ --video hoặc dùng Codex.

```powershell
py -X utf8 agent.py --video "D:\Video\review.mp4" --goal "Giữ màu tai nghe, giảm đỏ áo nhẹ, không làm sáng quá da"
```

## Chế độ điều khiển thử nghiệm

Mỗi lần chạy mới đều phân tích lại dự án đang hiển thị. Mở bản sao, chạy lệnh sau rồi chuyển ngay sang CapCut. Bắt đầu với một thao tác.

```powershell
py -X utf8 agent.py --auto --steps 1 --goal "Chọn tab Adjust cho clip đang chọn, chưa thay đổi màu"
```

Edit.cmd cho tối đa 4 thao tác, CLI cho 1–20. Agent có thể bấm, kéo thanh trượt ngang ngắn và gửi Ctrl+B để chia clip theo phím tắt mặc định. Không tự xử lý đăng nhập, xuất bản, mua hàng, xóa clip hay thay đổi file draft. Giới hạn chức năng này không loại trừ việc nhấp nhầm. CapCut có thể tự lưu và không có hoàn tác tự động. Không chạy trên bản duy nhất. Không chạy hai agent đồng thời. Không dùng chuột hoặc chuyển sang dự án khác trong phiên.

Giữ Esc đến khi agent kiểm tra màn hình hoặc chuyển sang ứng dụng khác để ngăn thao tác tiếp theo. Lúc AI đang suy luận có thể phải đợi. Ctrl+C trong PowerShell kết thúc tiến trình. Kiểm tra timeline và dùng Undo trong CapCut nếu cần.

Mỗi bước gồm đề xuất, kiểm tra ảnh đánh dấu vị trí, thao tác, đánh giá trước và sau. Điểm tự tin do model tự báo, không phải xác suất chính xác. Ảnh đích có vòng tím ở điểm nhấp và vạch xanh cho đường kéo. Ảnh, kế hoạch, hành động và đánh giá nằm trong local/<phiên>. Nếu không xác nhận được thay đổi, tác nhân dừng. Kết quả dừng ở giới hạn bước không có nghĩa là hoàn tất kế hoạch.

## Ghi nhớ lỗi

```powershell
py agent.py --feedback "Không tăng saturation toàn cảnh. Ưu tiên giữ màu da, logo và sản phẩm."
```

Để chặn lại một thao tác dù AI từng duyệt, thay đường dẫn bằng file thực tế trong phiên vừa chạy.

```powershell
py agent.py --reject ".\local\TEN_PHIEN\01_action.json" --feedback "Điểm này là nút khác, không phải Adjust."
```

local/memory.json chứa ghi chú và danh sách chặn. 25 ghi chú mới nhất đi vào lời nhắc. Phần kiểm tra Python chặn toàn bộ các thao tác bị từ chối theo loại và tọa độ làm tròn theo 1% khung cửa sổ. Chặn split áp dụng cho mọi dự án. Hành động dở dang cũng bị chặn. Quy tắc có thể chặn nhầm nếu thay bố cục và không nhận ra lỗi tương tự ở vị trí khác. Khi agent đã dừng, có thể sao lưu và sửa danh sách blocked để mở lại một vị trí. Đây là bộ nhớ phản hồi, không huấn luyện lại model.

## Dùng Codex thay Ollama

Nếu đã cài Codex CLI và đăng nhập ChatGPT, có thể dùng lệnh sau. Nếu thiếu, cài Node.js LTS rồi chạy npm.cmd install -g @openai/codex@latest và codex.cmd login.

```powershell
py -X utf8 agent.py --engine codex --goal "Đề xuất kế hoạch tối ưu cảnh giới thiệu sản phẩm"
```

Thêm --auto --steps 1 để thử điều khiển. Chế độ này gửi ảnh cửa sổ CapCut có thể chứa tên dự án và dữ liệu cá nhân, ảnh mẫu nếu chỉ định, ghi chú, kế hoạch và lịch sử thao tác đến Codex, dùng hạn mức tài khoản. Một phiên tốn một lượt lập kế hoạch và tối đa ba lượt mỗi thao tác. Ollama là mặc định và gọi model tại 127.0.0.1. Không tự chuyển sang cloud.

## Kiểm thử

Chạy py -m unittest -v. Các bài kiểm thử mô phỏng cửa sổ và phản hồi AI. Phiên bản CapCut, DPI, ngôn ngữ, Qt, HDR và tăng tốc GPU có thể ảnh hưởng ảnh chụp và vị trí thao tác. Cần kiểm tra với bản CapCut đang dùng trước khi đánh giá độ chính xác.
