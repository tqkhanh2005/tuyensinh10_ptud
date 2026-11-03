# Quản lý giáo viên và hội đồng — bổ sung

## Tìm và lọc giáo viên

Quản lý giáo viên có tìm theo tên/đơn vị công tác, kết hợp bộ lọc môn hoặc Chưa cập nhật. Đặt lại xóa các bộ lọc. Danh sách hiển thị số kết quả; không có kết quả sẽ báo rõ.

## Kiểm soát đổi môn

Chỉ chặn đổi môn khi giáo viên đang thuộc hội đồng ra đề chưa hủy và môn mới không khớp môn hội đồng. Các chỉnh sửa khác hoặc đổi sang môn khớp hội đồng vẫn được phép. Hội đồng đã hủy không ngăn cập nhật môn. Lưu hồ sơ có khóa giáo viên; luồng thành lập hội đồng kiểm tra lại môn dưới cùng khóa, tránh gán giáo viên từ dữ liệu cũ.

## Chi tiết, lịch sử, xuất danh sách

Trong danh sách hội đồng, chọn Chi tiết / In:

- Xem kỳ, loại, môn phụ trách, trạng thái, thời gian, địa điểm, thành viên và môn đang giảng dạy.
- Lịch sử mới ghi người thao tác và giờ TP.HCM. Khi thành lập lưu bản chụp phân công, gồm môn giảng dạy tại thời điểm đó; khi hủy lưu lý do 10–1.000 ký tự.
- Hội đồng cũ không được tự gán lịch sử hoặc người thực hiện. Nếu chưa có sự kiện, trang ghi rõ giới hạn này.
- Nhật ký và thao tác tạo/hủy cùng một transaction; lỗi ghi nhật ký thì thao tác không được lưu.
- In / Lưu PDF mở hộp in của trình duyệt, có bố cục A4 ngang và ẩn thanh điều hướng. Đây là danh sách quản lý, không tự tạo số quyết định hoặc chữ ký.
- Xuất CSV có BOM UTF-8 để mở bằng Excel và bảo vệ ô có thể được hiểu là công thức. Xuất/in yêu cầu quyền council.manage. Kỳ mô phỏng giữ nhãn MÔ PHỎNG trên trang và trong CSV.

## Cập nhật máy khác

Sau migration 020, chạy `database/021_council_events.sql` một lần trên đúng database nếu chưa có bảng council_events. Local đã cập nhật. Không nhập đè toàn bộ SQL backup. Dữ liệu hội đồng, giáo viên và phân công cũ được giữ nguyên.

## Kiểm tra

Các kiểm tra chuyên biệt dùng bảng tạm theo kết nối, kể cả bảng council_events để không ghi nhật ký thật. Không chạy các batch lịch sử trên database đang dùng. Kiểm thử chức năng: staff_teaching_subject_runtime.php, council_question_runtime.php và council_cancel_runtime.php.
