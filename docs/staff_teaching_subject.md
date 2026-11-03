# Môn giảng dạy và hội đồng ra đề

## Sử dụng

1. Vào Quản lý giáo viên, chọn Sửa ở từng giáo viên cũ và chọn Môn giảng dạy. Mỗi người có đúng một môn: Ngữ văn, Toán hoặc Ngoại ngữ.
2. Thêm mới hoặc sửa hồ sơ yêu cầu chọn môn. Danh sách có cột Môn giảng dạy; hồ sơ cũ chưa phân loại hiển thị Chưa cập nhật.
3. Thành lập hội đồng ra đề: chọn môn thi của đúng kỳ trước. Danh sách thành viên chỉ có giáo viên đang hoạt động và dạy đúng môn đó. Nếu đổi môn, lựa chọn không phù hợp được bỏ và có thông báo. Không có giáo viên phù hợp thì chặn lưu, hướng dẫn cập nhật hồ sơ.
4. Các loại hội đồng khác vẫn dùng danh sách cán bộ đang hoạt động, không tự áp thêm quy tắc chuyên môn.
5. Máy chủ kiểm tra lại mã môn từ database trong transaction, không tin mã giáo viên từ biểu mẫu hoặc bộ lọc JavaScript. Môn được liên kết bằng mã ổn định qua nhiều kỳ, không dùng ID môn của riêng một kỳ.

## Nhập bằng Excel/CSV

Chức năng hiện tại dùng CSV UTF-8 (có thể mở/chỉnh bằng Excel), không phải file .xlsx. Tải lại mẫu mới từ trang Nhập cán bộ - giáo viên. Có đúng 7 cột:

`full_name, workplace, phone, email, staff_role, teaching_subject_code, active`

Cột teaching_subject_code bắt buộc là một trong VAN, TOAN, NN. Không điền nhiều mã trong cùng ô. File 6 cột cũ cần thêm cột môn; bản xem trước và xác nhận đều kiểm tra môn. File sai bị từ chối, không nhập một phần.

## Cập nhật database trên máy khác / host

Đã áp dụng trên database local đang cấu hình. Khi dùng backup cũ chưa có cột teaching_subject_code, chọn đúng database trong phpMyAdmin và nhập riêng `database/020_staff_teaching_subject.sql` một lần sau cấu trúc 001–019. Không nhập đè toàn bộ database và không chạy lại migration nếu cột đã tồn tại.

Migration chỉ thêm một cột nullable và ràng buộc mã môn; không tự cập nhật môn cho giáo viên cũ. Xuất backup mới sau khi hoàn tất cập nhật hồ sơ nếu cần chuyển máy.

## Kiểm chứng

- `tests/staff_teaching_subject_runtime.php`: 32 kiểm tra thêm/sửa, tạo tài khoản kèm môn, CSV và rollback khi xác nhận nhập sai.
- `tests/council_question_runtime.php`: 51 kiểm tra hội đồng, có trường hợp sai môn và chưa cập nhật môn.
- `tests/council_cancel_runtime.php`: 19 kiểm tra hồi quy hủy hội đồng.
- Ba bộ trên chỉ ghi bảng tạm theo kết nối, không thay bản ghi thật.
- Đã kiểm tra biểu mẫu mô phỏng với CSS/JS thật: chỉ có giáo viên Văn khi chọn Văn; đổi sang Toán bỏ người đã chọn và hiện giáo viên Toán; Ngoại ngữ chưa có người thì chặn lưu; người chưa có môn/ngừng hoạt động không xuất hiện. Biểu mẫu thêm giáo viên có ô Môn/Vai trò thẳng hàng cùng chiều cao 46px; không tràn ngang ở chiều rộng 390px.
- Không tự gán môn cho ba hồ sơ giáo viên hiện có. Không tạo hội đồng thật trong quá trình kiểm thử.

Các chức năng lọc, kiểm soát đổi môn, lịch sử và xuất/in: xem [quản lý hội đồng](council_management.md). Máy nhận cần cập nhật migration 021 để ghi nhật ký.
