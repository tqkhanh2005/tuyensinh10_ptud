# Tuyển sinh lớp 10 TP.HCM

Ứng dụng PHP/MySQL phục vụ đồ án tuyển sinh lớp 10 thường THPT công lập. Dữ liệu mô phỏng không phải kết quả tuyển sinh chính thức. Cần Thơ chỉ là tham khảo thiết kế; khi chưa có dữ liệu TP.HCM phù hợp thì hiển thị trạng thái trống.

## Tìm code theo chức năng

- [FR_MAP: 38 use case → trang → service/hàm → bảng CSDL → test](docs/FR_MAP.md)
- [Cây thư mục và phạm vi](docs/PROJECT_TREE.md)
- [Luồng demo và tour code 5 phút](docs/DEMO_FLOW.md)
- [Vai trò và giới hạn theo trường](docs/ROLE_FLOW.md)
- [Đường dẫn cũ → mới](docs/FILE_MOVES.md)
- [Chỉ mục test theo nghiệp vụ và cách chạy](tests/README.md)
- [Kết quả sắp xếp và giới hạn kiểm chứng](docs/project_cleanup.md)
- [Dữ liệu tham khảo còn giữ, cần quyết định riêng](docs/LEGACY_DATA.md)

## Chạy cục bộ

Với Apache/MySQL trong XAMPP ở máy hiện tại, mở http://localhost/tuyensinh10_ptud/ sau khi cấu hình CSDL.
URL cũ của các trang vẫn giữ nguyên; mã dùng chung đã chuyển vào includes theo chức năng.

Hoặc dùng PHP có sẵn trong PATH:

```powershell
php -S 127.0.0.1:4000 router.php
```

Mở http://127.0.0.1:4000/. Node không bắt buộc; server.js chỉ là cách khởi động PHP qua npm start.
Launcher có danh sách đường dẫn XAMPP ổ C: và phương án dùng PHP trong PATH. Với máy cài ở ổ D:, dùng trực tiếp đường dẫn PHP phù hợp hoặc cấu hình PATH; đợt dọn này không sửa launcher.

Mã có dùng kiểu trả về never (PHP 8.1 trở lên). PHP 8.0.30 trên máy hiện tại đã qua kiểm tra cú pháp và một số test, nhưng kết quả đó không chứng minh mọi luồng tương thích PHP 8.0.

Kết nối CSDL lấy DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASS từ môi trường; xem includes/core/db.php. Không lưu mật khẩu trong repo. Giữ SQL nền và migration 001–019; không chạy lại toàn bộ migration lên dữ liệu đang dùng chỉ để demo.

## Kiểm tra nhanh không ghi CSDL

```powershell
php tests/selection_preview_runtime.php
php tests/exam_publication_runtime.php
php tests/appeal_publication_guard_runtime.php
```

Ba test lần lượt kiểm tra xét tuyển, điều kiện công bố điểm và ranh giới phúc khảo/công bố. Chúng không thay thế bộ quy trình CSDL hoặc kiểm thử trình duyệt.

## Kiểm tra quy trình và bàn giao

1. Sao lưu vào thư mục riêng ngoài web bằng database/backup_database.php.
2. Xác minh khôi phục bằng database/verify_database_backup.php.
3. Dùng tests/run_isolated_workflows.php với --backup và --report-dir để chạy trên CSDL bản sao.
4. Kiểm tra HTTP bằng tests/test_post_import_portal.php với --base-url và --session-dir riêng.
5. Dùng database/check_handover.php đối chiếu báo cáo với đúng mã nguồn và dữ liệu.

Các công cụ sao lưu/khôi phục/runner hiện ghi cố định MySQL tại C:/xampp/mysql/bin; máy này có D:/xampp. Chưa chạy bộ CSDL cô lập trong đợt sắp xếp vì thiếu môi trường và bản sao lưu đã xác minh. Không chạy trực tiếp các batch có fixture trên CSDL đang dùng.

Tài liệu bàn giao cũ và outputs đã được người dùng xác nhận xóa ở commit 55cbee9. Tài liệu mới ở docs mô tả mã hiện tại; không lặp lại số kiểm tra lịch sử như kết quả của lần chạy này.
