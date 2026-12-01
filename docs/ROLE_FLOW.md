# Vai trò và luồng gọi mã

URL giữ nguyên. Các trang nhận request, kiểm tra quyền, gọi hàm nghiệp vụ và hiển thị.
Một số trang vẫn chứa truy vấn/điều phối dài; đợt sắp xếp này không viết lại chúng.

| Người dùng / khu vực | Cửa vào | Kiểm tra quyền và phạm vi | Nghiệp vụ dùng chung |
|---|---|---|---|
| Sở, quản trị | quan-tri/index.php; các trang admission, exam, councils, appeals | includes/core/auth.php: require_permission; quyền từ CSDL | includes/admission, exam, councils, appeals |
| Giáo viên THCS | giao-vien/students.php, aspirations.php, adjustments.php | includes/portal/portal_helper.php: require_teacher_access; trường liên kết đang hoạt động; lọc school_id | includes/candidates, schools, portal |
| Giáo viên THPT | giao-vien/admitted.php, statistics.php | Cấp trường và school_id, kỳ tuyển sinh; không suy ra quyền từ URL | includes/publication, enrollment, portal |
| Thí sinh | thi-sinh/portal.php, ket-qua/exam.php, tuyen-sinh/results.php, nhap-hoc/confirm.php | Vai trò/quyền cùng hồ sơ thuộc tài khoản; kiểm tra kỳ và công bố | includes/candidates, admission, enrollment, publication |
| Khách | index.php, chi-tieu/public.php | Chỉ dữ liệu được phép công khai; không tự tạo dữ liệu khi trống | data/timeline_hcm.php, data/quotas_published.php, includes/admission |
| Quản lý nhân sự | can-bo/index.php, create.php, edit.php, delete.php | staff.create/update/delete và các quyền hiện có | includes/staff |

## Những khác biệt phải giữ

- can-bo/ là quản lý cán bộ, không phải cổng riêng của vai trò staff. Tên nghiệp vụ đề xuất
  là “Quản lý cán bộ, giáo viên”; giữ thư mục để không đổi URL.
- giao-vien/aspirations.php và nguyen-vong/index.php không thay thế nhau: phạm vi giáo viên
  và thí sinh khác nhau. Chỉ đề xuất tách xử lý dùng chung trong đợt thay đổi nghiệp vụ riêng.
- giao-vien/statistics.php và thong-ke/index.php có phạm vi dữ liệu khác nhau; không gộp trang.
- ket-qua/ đọc kết quả; cong-bo/ thực hiện công bố. Giữ cả hai.
- auth_has_permission đọc các bảng phân quyền; admin không mặc nhiên bỏ qua mọi kiểm tra.
- Giáo viên không tự có quyền chấm/phúc khảo; vẫn cần quyền và phân công phù hợp.

## Phần còn nằm trong trang

giao-vien/adjustments.php điều phối gửi yêu cầu; tai-khoan/change-password.php kiểm tra và đổi mật khẩu;
nguyen-vong/index.php và giao-vien/aspirations.php xử lý biểu mẫu theo phạm vi riêng.
Đây là các ứng viên tách service sau này, không phải lỗi được sửa trong đợt dọn mã.

## Cách lần theo một thao tác

Mở includes/layout/admin_use_cases.php để tìm trang → đọc điều kiện quyền đầu trang →
tìm hàm được gọi trong includes/<nghiệp vụ>/ → đối chiếu CREATE TABLE/migration trong database/ →
đọc test tương ứng trong FR_MAP.md. Với giáo viên, đọc thêm portal_helper.php trước khi suy luận phạm vi.
