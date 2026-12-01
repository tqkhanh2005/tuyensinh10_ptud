# Kiểm thử theo nghiệp vụ

Giữ tên và đường dẫn test hiện có. `run_isolated_workflows.php` ghép tên động
`batch` + mã suite + `_runtime.php`; một số batch còn nạp batch trước và gọi lại chính tệp
bằng `__FILE__`. Chưa đổi tên khi bộ quy trình CSDL chưa đủ điều kiện kiểm chứng.

## Chạy nhanh, không cần CSDL

Từ gốc dự án, dùng PHP phù hợp:

```powershell
php tests/selection_preview_runtime.php
php tests/exam_publication_runtime.php
php tests/appeal_publication_guard_runtime.php
```

Kết quả đợt sắp xếp: 38 + 15 + 10 kiểm tra đạt. Test cuối dùng đối tượng PDO giả lập,
không kết nối CSDL. Không suy rộng kết quả này thành toàn bộ quy trình đã đạt.

## Suite trong runner và tên đề xuất

Cột cuối chỉ là đề xuất, **chưa có tệp ở đường dẫn mới**. Khi di chuyển phải cập nhật
runner bằng bảng ánh xạ mã suite → tệp, mọi require giữa batch, đường dẫn tương đối,
`__FILE__`/`dirname`, test trình duyệt, FR_MAP và hướng dẫn vận hành trong cùng commit.

| Mã | Tệp hiện có | Nghiệp vụ | Tên mới đề xuất |
|---|---|---|---|
| B | [batchB_runtime.php](batchB_runtime.php) | Phân điểm, phòng, phiếu | ky-thi/allocation_runtime.php |
| C | [batchC_runtime.php](batchC_runtime.php) | Phách và nhập điểm | ky-thi/score_entry_runtime.php |
| D | [batchD_runtime.php](batchD_runtime.php) | Hội đồng, coi thi, phúc khảo | hoi-dong/workflow_runtime.php |
| E | [batchE_runtime.php](batchE_runtime.php) | Xét tuyển, công bố, nhập học nền | tuyen-sinh/foundation_runtime.php |
| F | [batchF_runtime.php](batchF_runtime.php) | Cán bộ và hồ sơ thí sinh | thi-sinh/staff_candidate_runtime.php |
| G1 | [batchG1_runtime.php](batchG1_runtime.php) | Điều chỉnh, nguyện vọng, chỉ tiêu | thi-sinh/registration_runtime.php |
| G2 | [batchG2_runtime.php](batchG2_runtime.php) | Tra cứu, danh sách, thống kê | cong-bo/reporting_runtime.php |
| H | [batchH_runtime.php](batchH_runtime.php) | Đăng nhập, đổi mật khẩu, phiên | tai-khoan/account_runtime.php |
| I | [batchI_runtime.php](batchI_runtime.php) | Kết quả phúc khảo | phuc-khao/result_runtime.php |
| School | [batchSchool_runtime.php](batchSchool_runtime.php) | Trường và luồng giáo viên/học sinh | schools/workflow_runtime.php |
| Period | [batchPeriod_runtime.php](batchPeriod_runtime.php) | Cấu hình kỳ | tuyen-sinh/period_runtime.php |
| Organization | [batchOrganization_runtime.php](batchOrganization_runtime.php) | Tổ chức thi | ky-thi/organization_runtime.php |
| Grading | [batchGrading_runtime.php](batchGrading_runtime.php) | Chấm thi | ky-thi/grading_runtime.php |
| Selection | [batchSelection_runtime.php](batchSelection_runtime.php) | Xét tuyển | tuyen-sinh/selection_runtime.php |
| Enrollment | [batchEnrollment_runtime.php](batchEnrollment_runtime.php) | Xác nhận nhập học | nhap-hoc/confirmation_runtime.php |
| Handover | [batchHandover_runtime.php](batchHandover_runtime.php) | Bàn giao và toàn luồng | handover/workflow_runtime.php |

## Các bài kiểm tra bổ sung

- Trường: [school_batch_runtime.php](school_batch_runtime.php), [school_edit_runtime.php](school_edit_runtime.php), [school_delete_runtime.php](school_delete_runtime.php).
- Chỉ tiêu: [quota_workflow_runtime.php](quota_workflow_runtime.php), [quota_frontend_runtime.cjs](quota_frontend_runtime.cjs).
- Xét tuyển/công bố: [selection_preview_runtime.php](selection_preview_runtime.php), [exam_publication_runtime.php](exam_publication_runtime.php), [admission_publication_runtime.php](admission_publication_runtime.php), [appeal_publication_guard_runtime.php](appeal_publication_guard_runtime.php).
- Giao diện nghiệp vụ: [grading_pages_runtime.php](grading_pages_runtime.php), [exam_publication_frontend.cjs](exam_publication_frontend.cjs), [council_subjects_frontend.cjs](council_subjects_frontend.cjs).
- Nhập dữ liệu: [test_candidate_staff_import.php](test_candidate_staff_import.php), [test_hcm_import_workflow.php](test_hcm_import_workflow.php), [test_verify_import_data.php](test_verify_import_data.php).
- Cổng và phạm vi: [test_post_import_portal.php](test_post_import_portal.php), [test_teacher_portal.php](test_teacher_portal.php), [test_candidate_portal.php](test_candidate_portal.php), [test_portal_zoning.php](test_portal_zoning.php).

Ngoài ba test chạy nhanh nêu trên, đọc điều kiện đầu tệp trước khi chạy. Có bài chỉ đọc,
có bài tạo fixture hoặc bảng tạm, có bài cần tài khoản và máy chủ riêng. Không chạy hàng loạt
`tests/*.php` trên CSDL đang sử dụng.

## Chạy bộ cô lập khi môi trường đủ điều kiện

1. Tạo thư mục sao lưu và báo cáo riêng ngoài web root.
2. Chạy `database/backup_database.php <thư-mục-sao-lưu> before_workflow_checks` từ gốc dự án.
3. Chạy `database/verify_database_backup.php <tệp.sql>` để cập nhật metadata xác minh.
4. Chạy `tests/run_isolated_workflows.php --backup=<tệp.sql> --report-dir=<thư-mục-báo-cáo>`; dùng `--suite=Selection` nếu chỉ kiểm tra một suite.
5. Đọc báo cáo và đối chiếu fingerprint; runner tạo/xóa CSDL tạm, không dùng trực tiếp CSDL nguồn cho fixture.

Hiện công cụ gọi `C:/xampp/mysql/bin/mysql.exe` và `mysqldump.exe`, nhưng máy này có XAMPP
ở `D:`. Chưa sửa các công cụ đó trong đợt chỉ sắp xếp mã. Chưa có backup đã xác minh phù hợp
để chạy toàn bộ suite; không ghi PASS cho phần chưa chạy.

Các test `.cjs` cần Playwright và các điều kiện ghi trong từng tệp. package.json hiện chưa
khai báo dependency này; đợt sắp xếp không cài thêm thư viện hoặc thay môi trường của người dùng.

Xem [bản đồ UC](../docs/FR_MAP.md), [kết quả từng giai đoạn](../docs/project_cleanup.md).
