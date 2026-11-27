# Chấm thi, xem điểm và phúc khảo

Đối chiếu `BaoCaoGK_Nhóm 4.pdf` người dùng cung cấp ngày 28/10/2026:

- UC02 Nhập điểm: trang PDF 24–27, nhập theo phách, xem trước rồi xác nhận; tự ghép phách khi đủ điểm môn.
- UC22 Công bố điểm thi: trang PDF 79–80, Sở GD&ĐT công bố sau khi đã nhập và ghép phách; khóa điểm gốc.
- UC24 Xem điểm thi: trang PDF 82–83, thí sinh chỉ xem điểm từng môn của mình.
- UC27 Đăng ký phúc khảo: trang PDF 88–91, chọn môn, nhập lý do, xem lại và xác nhận gửi; một đơn/môn.
- UC28 Theo dõi trạng thái phúc khảo: từ trang PDF 91.

## Màn hình

`exam/grading.php` là trang tổng quan chấm thi và lối vào điểm danh/đánh phách theo phòng. Phân công người chấm chuyển sang `exam/grading_assignments.php`; rà soát và khóa điểm chuyển sang `exam/grading_review.php`. Mỗi màn hình giữ quyền và kiểm tra CSRF. Nhập điểm ở `exam/scores.php`, công bố ở `publication/exam.php`, xử lý phúc khảo ở `appeals/update_result.php`.

Thí sinh vào `results/exam.php`: chỉ đọc điểm đã công bố trong kỳ thuộc hồ sơ đăng nhập; có điểm gốc, điểm hiện tại, trạng thái và liên kết phúc khảo từng môn. Liên kết giữ kỳ/môn. Đơn đã gửi dẫn sang theo dõi, không cho đăng ký trùng.

`appeals/register.php` hiển thị bản kiểm tra trước khi ghi dữ liệu. Xác nhận dùng nội dung lưu trong phiên và token; kiểm tra lại điều kiện tại thời điểm gửi. Hủy không tạo đơn. Danh sách môn và thao tác gửi đều yêu cầu điểm đã công bố, có điểm và đã ghép phách, kể cả khi bật cờ bỏ giới hạn thời gian để test.

Phí được hiển thị nếu đã cấu hình; hệ thống chỉ ghi trạng thái chờ thanh toán khi có phí, chưa tích hợp cổng thu tiền. Điểm phúc khảo hoàn tất thay thế điểm dùng xét tuyển, giữ nguyên điểm gốc và lịch sử theo cơ chế hiện có. Dữ liệu mô phỏng vẫn phải có nhãn.

Các sửa đổi này không tự công bố điểm, tạo điểm, sửa lịch hay thay đổi dữ liệu tuyển sinh đang có. Các thay đổi xét tuyển bỏ qua hồ sơ lỗi theo yêu cầu trước vẫn được giữ.
