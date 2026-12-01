# Rà soát tệp không còn sử dụng — 30/11/2026

## Đã loại bỏ

| Tệp | Căn cứ |
|---|---|
| `views/home/lookup.php` | Không còn được trang chủ hoặc mã PHP/JS nạp. Trang tra cứu hiện tại vẫn giữ nguyên. |
| `views/home/timeline.php` | Trang chủ đã bỏ phần lịch trình; không có nơi nạp khác. |
| `data/timeline_hcm.php` | Chỉ được view timeline đã bỏ sử dụng. |
| `data/timeline.php`, `data/quotas.php` | Dữ liệu thiết kế Cần Thơ cũ; không được mã chạy hoặc kiểm thử nạp. |
| `data/schools_thcs.php`, `data/schools_thpt.php` | Danh mục tham khảo Cần Thơ cũ; ứng dụng dùng `data/schools.php` → `data/schools_hcm.php`. |

Bốn tệp `tuyen-sinh/selection_preview.php`, `selection_review.php`, `selection_report.php`,
`selection_bonus.php` cũng đã được gom vào `tuyen-sinh/calculate.php` trong đợt thay đổi trước.
URL cũ được ánh xạ trong Apache và router PHP, giữ POST và tham số.

Đã bỏ truy vấn cấu hình kỳ thừa trong `workflow_layout_start()`: kết quả của truy vấn
chỉ phục vụ nhãn chế độ đã được gỡ.

Các đề cập đến dữ liệu Cần Thơ trong `.source/` và tài liệu audit cũ là tham khảo lịch sử,
không phải phụ thuộc khi chạy ứng dụng. Giữ nguyên các tài liệu đó; ghi nhận ở đây thay cho
kết luận giữ các tệp dữ liệu trong đợt sắp xếp trước.

## Giữ lại sau khi kiểm tra

- `admission_readiness_service.php`: được `tests/test_post_import_portal.php` gọi.
- Các service maintenance, thiết lập trường và cấu trúc nhập học: được công cụ CLI hoặc test gọi.
- Các trang `period_*`, `organization_*`: chọn bước nghiệp vụ, có đường dẫn/menu và kiểm tra quyền riêng.
- Các trang giáo viên: giữ phạm vi trường; không xóa chỉ vì giao diện giống trang quản trị.
- Migration SQL, bộ dữ liệu import TP.HCM, kiểm thử và thư viện: không suy ra là thừa từ việc không xuất hiện trên menu.
- Các trang chấm thi/phân công cũ còn được test và mã gọi: chưa xóa trong đợt này; cần đồng bộ luồng và kiểm thử trước.

Việc xóa `database/tuyen_sinh_lop10.sql` đã tồn tại trong workspace trước đợt rà soát này,
không phải thao tác dọn tệp của đợt này. Không thay đổi dữ liệu CSDL.

## Kiểm chứng

- Tìm tham chiếu tên tệp trong mã PHP, JS, CJS và JSON trước khi xóa.
- Kiểm tra cú pháp PHP trong cây mã nguồn.
- Kiểm tra HTTP trang chủ, thống kê, quyền truy cập và các URL xét tuyển sau gom.
- Kiểm tra dữ liệu/HTML biểu đồ và thuật toán xem trước xét tuyển.

Kết quả: 230 tệp PHP qua kiểm tra cú pháp; 13 kiểm tra HTTP trang chủ/thống kê,
13 kiểm tra dữ liệu và HTML biểu đồ, 26 kiểm tra HTTP xét tuyển và 38 kiểm tra
xem trước xét tuyển đều đạt (90 kiểm tra). Không có tham chiếu đến 7 tệp vừa xóa
trong các tệp PHP/JS/CJS/JSON của mã chạy và kiểm thử đã quét.
HTTP được kiểm tra bằng máy chủ PHP cục bộ; chưa kiểm tra hình ảnh giao diện bằng trình duyệt.

Đây không phải xác nhận toàn bộ bộ kiểm thử lịch sử đã đạt; các suite cũ còn có fixture
vai trò không phù hợp như đã ghi nhận trong các lượt kiểm thử trước.
