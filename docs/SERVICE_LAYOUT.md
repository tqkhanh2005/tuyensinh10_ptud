# Gom service theo nhóm nghiệp vụ

27 tệp của 9 nhóm được chuyển từ `includes/<nhóm>/` sang `<nhóm>/services/`.
Các nhóm: admission, appeals, candidates, councils, enrollment, exam, publication, schools, staff.
Bảng đường dẫn cũ → mới nằm trong [SERVICE_FILE_MOVES.json](SERVICE_FILE_MOVES.json).

- Phần quản lý trường dùng tên và URL tiếng Việt không dấu; ví dụ `truong/them-truong.php`.
- Service cùng nhóm được nạp bằng `__DIR__ . '/services/...'` từ trang.
- Service gọi nhóm khác bằng đường dẫn tới `<nhóm>/services/`; core/tai-khoan/layout vẫn ở `includes`.
- Đã cập nhật trang, service, công cụ CLI, kiểm thử và các tài liệu có đường dẫn tệp.
- Không có bản sao hoặc tệp trung gian ở đường dẫn service cũ.
- `.htaccess` chặn mọi đoạn đường dẫn `services/` trước quy tắc phục vụ tệp.
- Router PHP chặn tương tự, kể cả chữ hoa, dấu phân cách và đường dẫn mã hóa.
- Không thay đổi thuật toán, quyền của trang, cấu trúc hoặc dữ liệu CSDL.

## Kiểm chứng

```powershell
D:/xampp/php/php.exe tests/service_structure_runtime.php
D:/xampp/php/php.exe tests/service_http_runtime.php
D:/xampp/php/php.exe tests/statistics_charts_runtime.php
D:/xampp/php/php.exe tests/selection_preview_runtime.php
D:/xampp/php/php.exe tests/exam_publication_runtime.php
D:/xampp/php/php.exe tests/appeal_publication_guard_runtime.php
```

Đã nạp cả 27 service trong cùng tiến trình PHP và kiểm tra cú pháp toàn bộ mã PHP.
Các bài kiểm tra HTTP có đăng nhập (`statistics_routes_runtime.php`, `selection_routes_runtime.php`)
chưa chạy lại thành công trong đợt di chuyển vì MySQL từ chối kết nối tại 127.0.0.1:3306.
Kiểm tra HTTP chặn service dùng máy chủ PHP riêng và không cần CSDL; cấu hình Apache được
kiểm tra bằng mã, chưa xác minh trên máy chủ Apache đang chạy.
