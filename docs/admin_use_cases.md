# Menu và màn hình use case của Sở GD&ĐT

## Điều chỉnh theo luồng đặc tả

Các bước của cùng một use case được thực hiện trên cùng trang; danh sách đường dẫn cũ bên dưới được giữ để tương thích:

- **Thiết lập kế hoạch** (`admission/manage.php`): thông tin, thời hạn và nguồn văn bản chung một biểu mẫu/lần lưu. Công bố/đóng kỳ vẫn là thao tác riêng.
- **Điểm danh và đánh phách — UC01** (`exam/papers.php`): chọn điểm/phòng/môn, lập danh sách, điểm danh/xử phạt, xem trước phách và xác nhận lưu trong một luồng. Lưu điểm danh chuyển sang bước đánh phách trên cùng trang.
- **Nhập điểm — UC02** (`exam/scores.php`): nhập trực tiếp hoặc nhập tệp, kiểm tra và xác nhận lưu ở cùng trang.
- **Cập nhật phúc khảo — UC03** (`appeals/update_result.php`): cập nhật trực tiếp hoặc từ tệp chung trang; phân công cán bộ vẫn riêng theo quyền.
- **Xét tuyển** (`admission/calculate.php`): kiểm tra điều kiện, xem trước, xác nhận lưu, xem kết quả và duyệt cùng trang. Công bố kết quả vẫn riêng.
- **Đối chiếu điểm cộng** đã bỏ khỏi menu và biểu mẫu; đường dẫn cũ chuyển về xét tuyển và từ chối POST. Điểm ưu tiên hợp lệ đã lưu trong hồ sơ được sử dụng, không bắt buộc đối chiếu riêng. Các bản đối chiếu cũ và kết quả đã lưu không bị xóa.
- **Tạo hội đồng**: chọn kỳ ngay trên trang; hội đồng chấm thi dùng checkbox chọn nhiều môn, ra đề/phúc khảo dùng radio chọn một môn. Môn lấy đúng từ kỳ được chọn; kỳ chưa thiết lập môn có thông báo và không cho tạo hội đồng cần môn. Không tự tạo lịch/môn giả.

Menu hiện tại chỉ hiện một mục cho mỗi luồng nói trên. Các URL tách cũ về thời hạn, nguồn, nhập tệp và kết quả vẫn mở nội dung đã gộp để không làm hỏng liên kết cũ.

Menu được khai báo tập trung trong `includes/admin_use_cases.php` và hiển thị bằng menu xổ xuống trong `includes/admin_sidebar.php`. Chỉ hiện chức năng có quyền; nhóm của màn hình hiện tại tự mở, mục con có `aria-current="page"`. Menu dùng `details/summary`, mở được bằng chuột và bàn phím, không phụ thuộc JavaScript. Các liên kết giữ kỳ/môn đang chọn.

## Các màn hình độc lập

| Nhóm | Chức năng / đường dẫn |
|---|---|
| Kế hoạch kỳ | Danh sách `admission/index.php`; tạo kỳ `admission/create.php`; thông tin `admission/manage.php`; thời hạn `admission/period_deadlines.php`; nguồn văn bản `admission/period_sources.php`; chỉ tiêu `quotas/index.php`; công bố/đóng `admission/period_status.php`; lịch sử `admission/period_history.php` |
| Tổ chức thi | Lịch thi `exam/organization_schedule.php`; điểm thi `exam/sites.php`; phòng thi `exam/room_directory.php`; phân điểm `exam/allocate.php`; chọn điểm để xếp phòng `exam/room_allocation.php`; cấp SBD và phát hành phiếu `exam/organization_number.php`; coi thi `exam/organization_invigilators.php`; danh sách phòng `exam/organization_roster.php`; URL phát hành cũ `exam/organization_release.php` mở chung trang cấp SBD |
| Hội đồng | Danh sách `councils/index.php`; bốn màn hình tạo `councils/create_question.php`, `create_invigilation.php`, `create_grading.php`, `create_appeal.php` cho ra đề, coi thi, chấm thi và phúc khảo |
| Chấm thi | Điểm danh/xử phạt `exam/attendance.php`; đánh phách `exam/papers.php`; phân công `exam/grading_assignments.php`; nhập trực tiếp `exam/scores.php`; nhập tệp `exam/scores_import.php`; khóa điểm `exam/grading_review.php`; công bố điểm `publication/exam.php` |
| Phúc khảo | Danh sách đơn `appeals/requests.php`; phân công `appeals/assignments.php`; kết quả trực tiếp `appeals/update_result.php`; kết quả từ tệp `appeals/import.php` |
| Xét tuyển | Quy tắc `admission/rules.php`; chạy/xem trước/xác nhận lưu/duyệt/danh sách kết quả `admission/calculate.php`; công bố `publication/admission.php` |
| Sau xét tuyển | Nhập học `admitted/index.php`; thống kê `statistics/index.php`; nhật ký `admin/audit.php` |

## Hành vi khi kiểm thử

- Mỗi mục menu mở một use case. Các phương thức nhập, xem trước và xác nhận lưu là các bước của cùng use case, cùng trang.
- Các màn hình tách mới dùng chung xử lý nghiệp vụ và mẫu giao diện để tránh sao chép logic. Máy chủ kiểm tra danh sách action của màn hình trước khi thực hiện ghi dữ liệu; quyền, CSRF và kiểm tra nghiệp vụ vẫn được áp dụng.
- Thông tin, thời hạn và nguồn văn bản lưu chung một bản nháp. Tạo kỳ luôn tạo bản nháp mới; công bố/đóng kỳ là màn hình riêng.
- Chức năng điểm danh có nút lập danh sách bài thi. Mở trang hoặc chọn phòng/môn không tự tạo bài thi. Lưu điểm danh chuyển sang bước đánh phách cùng luồng.
- Chức năng phúc khảo vẫn kiểm tra người chấm được phân công; tài khoản Sở phân công cán bộ, không tự nhận quyền chấm thay giáo viên.
- Cờ kiểm thử thời gian/công bố kỳ theo yêu cầu trước giữ nguyên trong `includes/testing.php`. Chưa có dữ liệu thì hiện trạng thái trống; không tạo dữ liệu tuyển sinh giả để lấp bảng.

## Kiểm tra

`tests/grading_pages_runtime.php`: dựng màn hình với tài khoản/kỳ hiện có, kiểm tra biểu mẫu không lẫn chức năng, nhóm menu hiện tại mở đúng và POST action ngoài chức năng bị từ chối. Chạy CLI; không ghi CSDL. Các bài kiểm tra quy trình có ghi dữ liệu phải chạy trong CSDL bản sao theo `tests/run_isolated_workflows.php`.

## Điều chỉnh luồng tổ chức thi

- Cấp SBD và phát hành phiếu cùng một trang, hai thao tác riêng. Nút phát hành kiểm tra lại dữ liệu ở máy chủ và báo điều kiện còn thiếu; sau phát hành hoặc đóng kỳ thì khóa.
- Xếp điểm và phòng tự động tại `exam/organization_allocate.php`: hiển thị toàn bộ điểm thi của kỳ, bấm điểm để mở phòng, bấm phòng để xem toàn bộ thí sinh. Hiển thị cả điểm/phòng trống; giữ các phân bố đã có, hoàn tác lần xếp mới nếu thiếu chỗ. Phân điểm và xếp phòng riêng vẫn có trong menu.
- Bỏ các dãy nút điều hướng chức năng trùng menu trong nội dung trang.
- Khi ADMISSION_BYPASS_TIME_LIMITS bật, tổ chức thi bỏ qua thời hạn và thứ tự các giai đoạn so với lịch thi, kể cả khi chưa nhập mốc kết thúc điều chỉnh. Vẫn kiểm tra đủ lịch môn, thời lượng, trùng lịch, hồ sơ, SBD và hội đồng coi thi.
