# Database tiếng Việt

Source hỗ trợ cấu trúc `tuyen_sinh_lop10.sql` xuất ngày 01/12/2026: 47 bảng,
360 cột. Bảng vật lý giữ nguyên tên tiếng Việt như `taikhoan`, `thisinh`,
`truong`, `hoidong`, `chitieutuyensinh`. Không lưu bản SQL có dữ liệu cá nhân
vào repository.

## Cách kết nối

`DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASS` vẫn được đọc trong
`includes/core/db.php`. Sau khi import database tiếng Việt trên một máy khác:

```powershell
php database/configure_vietnamese_schema.php
php database/configure_vietnamese_schema.php --apply
```

Lệnh đầu chỉ kiểm tra; lệnh thứ hai tạo các view còn thiếu. Chạy lại không tạo
thêm dữ liệu. Công cụ kiểm tra đầy đủ bảng/cột trước khi tạo view và từ chối
ghi đè bảng hoặc view không khớp. Ứng dụng không tự chạy DDL khi mở trang web.

## Ánh xạ dữ liệu

[database_schema_map.php](../includes/core/database_schema_map.php) định nghĩa
từng bảng và cột; [database_schema.php](../includes/core/database_schema.php)
cung cấp cài đặt và kiểm tra cấu trúc. Ví dụ:

| Tên dùng trong SQL/array của source | Bảng/cột thực |
|---|---|
| `users.id`, `users.username` | `taikhoan.maTaiKhoan`, `taikhoan.tentaikhoan` |
| `users.must_change_password` | `taikhoan.batBuocDoiMatKhau` |
| `schools.id`, `schools.name` | `truong.maTruong`, `truong.tenTruong` |
| `candidates.id`, `candidates.national_id` | `thisinh.maThiSinh`, `thisinh.soDinhDanh_CCCD` |
| `admission_periods.id` | `kytuyensinh.maKy` |
| `scores.total_score` | `diembaithi.diemChinhThuc` |

Các view dùng `ALGORITHM=MERGE`, `SQL SECURITY INVOKER`, ánh xạ một bảng duy nhất.
Đọc/ghi, khóa hàng, giao dịch, mã tự tăng và trigger vẫn tác động lên bảng gốc.
Không có bản sao dữ liệu. Source giữ các tên SQL và khóa array hiện có để giữ
nhất quán với biểu mẫu, phiên đăng nhập và JSON đã lưu.

Database tiếng Anh cũ vẫn dùng các bảng cũ trực tiếp; không cài view tiếng Việt
vào database đó.

## Công cụ vận hành

- Không chạy trực tiếp migration SQL 001–020 cũ lên database tiếng Việt.
  Các công cụ `configure_admission_periods`, `configure_exam_organization`,
  `configure_exam_grading`, `configure_admission_selection` nhận diện cấu trúc
  mới và kiểm tra ánh xạ thay vì chạy lại DDL tiếng Anh.
- Kiểm tra khóa nhập học đọc index từ `phieuxacnhannhaphoc`.
- Snapshot bảo trì dùng khóa chính/khóa ngoại của bảng gốc và quy đổi tên cột
  theo ánh xạ. Mỗi bảng chỉ được tính một lần.
- Sao lưu bỏ qua các view ánh xạ. Công cụ khôi phục và runner kiểm thử tạo lại
  chúng trong database đích, tránh view trỏ về database nguồn.

## Kiểm chứng

```powershell
php tests/vietnamese_schema_runtime.php --dump=C:/Users/dangt/Desktop/tuyen_sinh_lop10.sql
php tests/service_structure_runtime.php
php tests/service_http_runtime.php
```

Runner đầu tạo một database riêng cho mỗi bộ kiểm thử và xóa database đó khi
xong. Nó kiểm tra tính lặp lại của cài đặt, dữ liệu bảng gốc trước/sau, khả năng
đọc/ghi view và chạy các bộ kiểm thử hiện hành về trường, hồ sơ/cán bộ, kỳ,
hội đồng, xét tuyển, thống kê, sao lưu/khôi phục. Kiểm thử chuyên biệt xác nhận
trigger gốc vẫn chặn thêm/sửa/xóa điểm đã công bố và giao dịch hoàn tác được.

Các bộ kiểm thử lịch sử sau chưa dùng làm tiêu chí nghiệm thu lần đổi schema:
`batchPeriod` còn đòi từ chối chế độ kỳ đã bỏ; `batchOrganization`, `batchGrading`,
`batchSelection`, `batchEnrollment` dùng vai trò hội đồng cũ; `role_matrix`
đòi cờ đổi mật khẩu khác với hành vi tạo tài khoản hiện tại; `quota_workflow`
đòi chặn theo thời gian khác cấu hình hiện tại. `test_candidate_staff_import`
còn phụ thuộc URL/máy chủ và đường dẫn phiên cố định `C:/xampp/tmp`.
Các lỗi này đã xuất hiện khi chạy trên bản sao database; không thay đổi quy tắc
nghiệp vụ chỉ để các kỳ vọng cũ vượt qua.
