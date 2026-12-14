## 1. Phân biệt `git revert` và `git reset --hard`
- **`git revert`**: Tạo một commit mới đảo ngược thay đổi của commit cũ, giữ nguyên lịch sử commit phía trước nên an toàn khi nhánh đã đẩy lên remote hoặc chia sẻ với nhóm.
- **`git reset --hard`**: Đưa con trỏ nhánh lùi về commit mục tiêu và xóa bỏ các commit sau đó khỏi lịch sử nhánh hiện tại, đồng thời ghi đè cả staging area và working directory (dễ làm mất lịch sử và gây xung đột nếu nhánh đã push).
