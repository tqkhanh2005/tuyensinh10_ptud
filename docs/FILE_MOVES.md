# Các đường dẫn đã đổi

Giai đoạn 2 chỉ chuyển mã nội bộ; URL trang công khai giữ nguyên.

Đợt đổi tên thư mục chức năng tiếp theo: xem [bảng tên cũ → tên mới](FUNCTION_DIRECTORY_MOVES.json).
Tên tệp bên trong giữ nguyên; menu, phân quyền, định tuyến, đường dẫn nạp mã và các
kiểm thử dùng thư mục mới. Các thư mục kỹ thuật không đổi tên. Các URL mang tên
thư mục tiếng Anh cũ không còn được sử dụng. `/login` vẫn mở trang đăng nhập;
`/ket-qua` và `/ket-qua/` vẫn mở trang tra cứu công khai `ket-qua.php`, còn
`ket-qua/*.php` là các trang kết quả theo quyền.

Đợt đổi tên phần quản lý trường sang tiếng Việt không dấu:

| Đường dẫn cũ | Đường dẫn mới |
|---|---|
| `schools/index.php` | `truong/danh-sach.php` |
| `schools/create.php` | `truong/them-truong.php` |
| `schools/edit.php` | `truong/sua-truong.php` |
| `schools/delete.php` | `truong/xoa-truong.php` |
| `schools/schools.css` | `truong/truong.css` |

Menu, phân quyền và các đường dẫn nạp mã đã cập nhật theo tên mới. Truy cập
`truong/` mở danh sách trường; các URL `schools/` cũ không còn được sử dụng.

Bổ sung sau sáu giai đoạn: đã xóa tệp trung gian `login.php` ở gốc theo yêu cầu riêng.
Giữ `tai-khoan/login.php`; URL `/login.php` được định tuyến nội bộ bằng router và .htaccess.
Không xóa `ket-qua.php` vì đây là trang tra cứu công khai đang sử dụng.

| Cũ | Mới |
|---|---|
| `includes/config.php` | `includes/core/config.php` |
| `includes/db.php` | `includes/core/db.php` |
| `includes/auth.php` | `includes/core/auth.php` |
| `includes/request_path_policy.php` | `includes/core/request_path_policy.php` |
| `includes/testing.php` | `includes/core/testing.php` |
| `includes/list_pagination.php` | `includes/core/list_pagination.php` |
| `includes/excel_service.php` | `includes/core/excel_service.php` |
| `includes/audit_labels.php` | `includes/core/audit_labels.php` |
| `includes/header.php` | `includes/layout/header.php` |
| `includes/footer.php` | `includes/layout/footer.php` |
| `includes/navbar.php` | `includes/layout/navbar.php` |
| `includes/scripts.php` | `includes/layout/scripts.php` |
| `includes/admin_layout.php` | `includes/layout/admin_layout.php` |
| `includes/admin_sidebar.php` | `includes/layout/admin_sidebar.php` |
| `includes/teacher_layout.php` | `includes/layout/teacher_layout.php` |
| `includes/teacher_sidebar.php` | `includes/layout/teacher_sidebar.php` |
| `includes/workflow_layout.php` | `includes/layout/workflow_layout.php` |
| `includes/admin_use_cases.php` | `includes/layout/admin_use_cases.php` |
| `includes/portal_helper.php` | `includes/portal/portal_helper.php` |
| `includes/candidate_portal_data.php` | `includes/portal/candidate_portal_data.php` |
| `includes/candidate_exam_periods.php` | `includes/portal/candidate_exam_periods.php` |
| `includes/teacher_reporting_service.php` | `includes/portal/teacher_reporting_service.php` |
| `includes/admission_service.php` | `tuyen-sinh/services/admission_service.php` |
| `includes/admission_selection_service.php` | `tuyen-sinh/services/admission_selection_service.php` |
| `includes/admission_readiness_service.php` | `tuyen-sinh/services/admission_readiness_service.php` |
| `includes/admission_period_configuration.php` | `tuyen-sinh/services/admission_period_configuration.php` |
| `includes/quota_workflow_service.php` | `tuyen-sinh/services/quota_workflow_service.php` |
| `includes/exam_service.php` | `ky-thi/services/exam_service.php` |
| `includes/exam_organization_service.php` | `ky-thi/services/exam_organization_service.php` |
| `includes/exam_grading_service.php` | `ky-thi/services/exam_grading_service.php` |
| `includes/grading_filters.php` | `ky-thi/services/grading_filters.php` |
| `includes/appeal_service.php` | `phuc-khao/services/appeal_service.php` |
| `includes/candidate_service.php` | `thi-sinh/services/candidate_service.php` |
| `includes/candidate_import_service.php` | `thi-sinh/services/candidate_import_service.php` |
| `includes/adjustment_presentation.php` | `thi-sinh/services/adjustment_presentation.php` |
| `includes/school_admission_service.php` | `truong/services/xu-ly-truong-tuyen-sinh.php` |
| `includes/school_batch_service.php` | `truong/services/xu-ly-them-truong.php` |
| `includes/school_edit_service.php` | `truong/services/xu-ly-sua-truong.php` |
| `includes/hcm_school_workflow_setup.php` | `truong/services/thiet-lap-truong-tphcm.php` |
| `includes/staff_service.php` | `can-bo/services/staff_service.php` |
| `includes/staff_import_service.php` | `can-bo/services/staff_import_service.php` |
| `includes/council_service.php` | `hoi-dong/services/council_service.php` |
| `includes/enrollment_service.php` | `nhap-hoc/services/enrollment_service.php` |
| `includes/enrollment_schema_setup.php` | `nhap-hoc/services/enrollment_schema_setup.php` |
| `includes/enrollment_export.php` | `nhap-hoc/services/enrollment_export.php` |
| `includes/publication_service.php` | `cong-bo/services/publication_service.php` |
| `includes/handover_service.php` | `includes/maintenance/handover_service.php` |
| `includes/test_data_cleanup_service.php` | `includes/maintenance/test_data_cleanup_service.php` |
| `includes/import_school_setup.php` | `includes/maintenance/import_school_setup.php` |

## Các tệp đã xóa trước đợt sắp xếp

Người dùng xác nhận giữ việc xóa; commit 55cbee9 lưu đúng 40 tệp. Không xóa thêm tệp dữ liệu trong các giai đoạn sau.

- `docs/BATCH_J_DECISION_LOG.md`
- `docs/BATCH_J_DOCUMENTATION_UPDATE_REPORT.md`
- `docs/BATCH_J_IMPACT_TRACE.md`
- `docs/BATCH_J_SYNCHRONIZED_USE_CASE_SPEC.md`
- `docs/admin_use_cases.md`
- `docs/admission_period_configuration.md`
- `docs/admission_publication_workflow.md`
- `docs/admission_selection.md`
- `docs/batchJ.md`
- `docs/demo_environment.md`
- `docs/diagrams/admission_data.mmd`
- `docs/diagrams/admission_data.svg`
- `docs/diagrams/architecture.mmd`
- `docs/diagrams/architecture.svg`
- `docs/diagrams/enrollment_sequence.mmd`
- `docs/diagrams/enrollment_sequence.svg`
- `docs/diagrams/states.mmd`
- `docs/diagrams/states.svg`
- `docs/diagrams/usecase_overview.mmd`
- `docs/diagrams/usecase_overview.svg`
- `docs/enrollment_confirmation.md`
- `docs/exam_grading.md`
- `docs/exam_organization.md`
- `docs/exam_publication_workflow.md`
- `docs/grading_spec_alignment.md`
- `docs/handover_guide.md`
- `docs/installation_and_recovery.md`
- `docs/operating_workflow.md`
- `docs/project_cleanup.md`
- `docs/project_context.md`
- `docs/quota_workflow.md`
- `docs/report/bao_cao_pham_vi_hien_thuc_TPHCM.pdf`
- `docs/scope_and_implementation.md`
- `docs/selection_preview_workflow.md`
- `docs/teacher_student_workflow.md`
- `outputs/01a13af4/huong_dan_import.md`
- `outputs/01a13af4/thcs_le_quy_don_360_hoc_sinh.csv`
- `outputs/01a13af4/thcs_le_quy_don_360_hoc_sinh.xlsx`
- `outputs/01a13af4/thcs_nguyen_du_360_hoc_sinh.csv`
- `outputs/01a13af4/thcs_nguyen_du_360_hoc_sinh.xlsx`
