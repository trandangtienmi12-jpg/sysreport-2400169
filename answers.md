## 1. Phân biệt `git revert` và `git reset --hard`
- **`git revert`**: Tạo một commit mới đảo ngược thay đổi của commit cũ, giữ nguyên lịch sử commit phía trước nên an toàn khi nhánh đã đẩy lên remote hoặc chia sẻ với nhóm.
- **`git reset --hard`**: Đưa con trỏ nhánh lùi về commit mục tiêu và xóa bỏ các commit sau đó khỏi lịch sử nhánh hiện tại, đồng thời ghi đè cả staging area và working directory (dễ làm mất lịch sử và gây xung đột nếu nhánh đã push).

## 2. Giấy phép mã nguồn mở
- **(a) Loại giấy phép:** MIT License là giấy phép **permissive** (cho phép tự do).
- **(b) Điểm khác biệt chính giữa MIT và GPL-3.0:** MIT cho phép sử dụng, sửa đổi và phân phối lại mã nguồn (kể cả trong phần mềm đóng mã/thương mại) chỉ cần giữ nguyên thông báo bản quyền và giấy phép MIT; trong khi GPL-3.0 là copyleft mạnh, yêu cầu các bản phái sinh hoặc tác phẩm kết hợp phân phối ra bên ngoài cũng phải giữ giấy phép GPL-3.0 và cung cấp mã nguồn tương ứng.
- **(c) 3 phần mềm mã nguồn mở đã dùng trong bài và giấy phép:**
  1. **GNU Bash**: giấy phép **GPL-3.0-or-later**.
  2. **Git**: giấy phép **GPL-2.0** (một số tệp/thành phần đi kèm có giấy phép riêng theo từng tệp).
  3. **GNU Coreutils** (`ls`, `cp`, `mv`, `rm`, `cat`, `head`, `wc`, `date`, `uname`...): giấy phép **GPL-3.0-or-later**.
