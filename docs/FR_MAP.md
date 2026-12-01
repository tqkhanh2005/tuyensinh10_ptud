# Tìm mã theo chức năng

Database tiếng Việt: tên bảng trong bản đồ này là tên SQL logic, được ánh xạ
qua view tới bảng vật lý. Xem [ánh xạ và cách cài đặt](DATABASE_COMPATIBILITY.md).

Đối chiếu 38 UC của tài liệu gốc với mã sau sắp xếp. Đây là bản đồ mã, không phải chứng nhận nghiệm thu.
Quyền ghi theo kiểm tra trong trang và migration; quyền được gán thực tế do CSDL quyết định.
Tên FR bổ trợ ở cuối do tài liệu này đặt để tra cứu, không thêm UC vào bộ 38 UC gốc.

Service có thể được nạp gián tiếp qua service khác. Bảng CSDL liệt kê phần chính; migration bổ sung cấu trúc,
không được chạy lại trên dữ liệu hiện có chỉ để demo. Test liên quan không đồng nghĩa đã chạy ở máy này; xem [kết quả](project_cleanup.md).

## Tài khoản

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC29 — Đăng nhập | Khách; tài khoản và vai trò còn hoạt động | [`tai-khoan/login.php`](../tai-khoan/login.php) | [`core/auth.php`](../includes/core/auth.php) → `auth_login()` | users, roles, user_roles<br>[001](../database/001_foundation.sql), [009](../database/009_batchA_auth_rbac.sql) | [`batchH_runtime.php`](../tests/batchH_runtime.php) |
| UC30 — Đổi mật khẩu | Người dùng đã đăng nhập | [`tai-khoan/change-password.php`](../tai-khoan/change-password.php) | [`core/auth.php`](../includes/core/auth.php) → `require_auth()` | users; xử lý đổi mật khẩu còn trong trang<br>[001](../database/001_foundation.sql) | [`batchH_runtime.php`](../tests/batchH_runtime.php) |
| UC12 — Đăng xuất | Người dùng đang có phiên | [`tai-khoan/logout.php`](../tai-khoan/logout.php) | [`core/auth.php`](../includes/core/auth.php) → `auth_logout()` | Phiên đăng nhập; không ghi bảng nghiệp vụ<br>[001](../database/001_foundation.sql) | [`batchH_runtime.php`](../tests/batchH_runtime.php) |

## Trường và cán bộ

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC17 — Thêm trường | school.manage; Sở theo migration 009 | [`truong/them-truong.php`](../truong/them-truong.php) | [`truong/services/xu-ly-them-truong.php`](../truong/services/xu-ly-them-truong.php) → `school_batch_validate()`<br>[`truong/services/xu-ly-truong-tuyen-sinh.php`](../truong/services/xu-ly-truong-tuyen-sinh.php) → `school_create()` | schools<br>[003](../database/003_school_admission.sql), [009](../database/009_batchA_auth_rbac.sql) | [`school_batch_runtime.php`](../tests/school_batch_runtime.php) |
| UC18 — Cập nhật trường | school.manage | [`truong/sua-truong.php`](../truong/sua-truong.php) | [`truong/services/xu-ly-sua-truong.php`](../truong/services/xu-ly-sua-truong.php) → `school_edit_save()` | schools<br>[003](../database/003_school_admission.sql) | [`school_edit_runtime.php`](../tests/school_edit_runtime.php) |
| UC19 — Xóa trường | school.manage | [`truong/xoa-truong.php`](../truong/xoa-truong.php) | [`truong/services/xu-ly-truong-tuyen-sinh.php`](../truong/services/xu-ly-truong-tuyen-sinh.php) → `school_delete()` | schools và các bảng tham chiếu<br>[003](../database/003_school_admission.sql) | [`school_delete_runtime.php`](../tests/school_delete_runtime.php) |
| UC05 — Thêm cán bộ | staff.create | [`can-bo/create.php`](../can-bo/create.php) | [`can-bo/staff_service.php`](../can-bo/services/staff_service.php) → `staff_create_with_account()` | staff, users, user_roles<br>[001](../database/001_foundation.sql), [002](../database/002_staff_rbac.sql) | [`batchF_runtime.php`](../tests/batchF_runtime.php) |
| UC06 — Sửa cán bộ | staff.update | [`can-bo/edit.php`](../can-bo/edit.php) | [`can-bo/staff_service.php`](../can-bo/services/staff_service.php) → `staff_update()` | staff, users<br>[001](../database/001_foundation.sql), [002](../database/002_staff_rbac.sql) | [`batchF_runtime.php`](../tests/batchF_runtime.php) |
| UC07 — Ngừng hoạt động cán bộ | staff.delete | [`can-bo/delete.php`](../can-bo/delete.php) | [`can-bo/staff_service.php`](../can-bo/services/staff_service.php) → `staff_deactivate()` | staff, users, council_members<br>[001](../database/001_foundation.sql), [002](../database/002_staff_rbac.sql), [012](../database/012_batchD_councils.sql) | [`batchF_runtime.php`](../tests/batchF_runtime.php) |

## Hồ sơ và nguyện vọng

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC31 — Thêm thí sinh | candidate.create | [`thi-sinh/create.php`](../thi-sinh/create.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `candidate_create()` | candidates, users, schools<br>[001](../database/001_foundation.sql), [003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | [`batchF_runtime.php`](../tests/batchF_runtime.php) |
| UC32 — Sửa thí sinh | candidate.update | [`thi-sinh/edit.php`](../thi-sinh/edit.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `candidate_update()` | candidates, schools<br>[003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | [`batchF_runtime.php`](../tests/batchF_runtime.php) |
| UC33 — Ngừng hoạt động thí sinh | candidate.delete | [`thi-sinh/delete.php`](../thi-sinh/delete.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `candidate_deactivate()` | candidates, users và các phụ thuộc<br>[001](../database/001_foundation.sql), [004](../database/004_candidates.sql) | [`batchF_runtime.php`](../tests/batchF_runtime.php) |
| UC14 — Gửi điều chỉnh hồ sơ | Giáo viên THCS trong trường phụ trách; quản trị | [`giao-vien/adjustments.php`](../giao-vien/adjustments.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `adjustment_submit()` | adjustment_requests, candidates, staff, schools<br>[002](../database/002_staff_rbac.sql), [003](../database/003_school_admission.sql), [004](../database/004_candidates.sql), [014](../database/014_teacher_rbac.sql) | [`batchSchool_runtime.php`](../tests/batchSchool_runtime.php) |
| UC13 — Duyệt điều chỉnh hồ sơ | adjustment.review | [`dieu-chinh/index.php`](../dieu-chinh/index.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `adjustment_review()` | adjustment_requests, candidates, schools<br>[003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | [`batchSchool_runtime.php`](../tests/batchSchool_runtime.php) |
| UC15 — Đăng ký nguyện vọng | aspiration.manage; thí sinh chính chủ | [`nguyen-vong/index.php`](../nguyen-vong/index.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `aspiration_save()` | aspirations, admission_quotas, candidates<br>[003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | [`batchSchool_runtime.php`](../tests/batchSchool_runtime.php) |

## Kỳ tuyển sinh và chỉ tiêu

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC20 — Đặt chỉ tiêu | admission.manage | [`chi-tieu/index.php`](../chi-tieu/index.php) | [`truong/services/xu-ly-truong-tuyen-sinh.php`](../truong/services/xu-ly-truong-tuyen-sinh.php) → `quota_save_all()`<br>[`tuyen-sinh/quota_workflow_service.php`](../tuyen-sinh/services/quota_workflow_service.php) → `quota_prepare_changes()` | admission_quotas, admission_periods, schools<br>[003](../database/003_school_admission.sql) | [`quota_workflow_runtime.php`](../tests/quota_workflow_runtime.php) |
| UC35 — Xem chỉ tiêu | Khách; giáo viên theo trang riêng | [`chi-tieu/public.php`](../chi-tieu/public.php) | [`tuyen-sinh/quota_workflow_service.php`](../tuyen-sinh/services/quota_workflow_service.php) → `quota_public_rows()` | admission_quotas, schools, admission_periods<br>[003](../database/003_school_admission.sql) | [`quota_workflow_runtime.php`](../tests/quota_workflow_runtime.php) |

## Hội đồng và tổ chức thi

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC08 — Thành lập hội đồng coi thi | council.manage | [`hoi-dong/create_invigilation.php`](../hoi-dong/create_invigilation.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, exam_sites<br>[005](../database/005_exam.sql), [012](../database/012_batchD_councils.sql) | [`batchD_runtime.php`](../tests/batchD_runtime.php) |
| UC09 — Thành lập hội đồng chấm thi | council.manage | [`hoi-dong/create_grading.php`](../hoi-dong/create_grading.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, council_subjects<br>[012](../database/012_batchD_councils.sql) | [`batchD_runtime.php`](../tests/batchD_runtime.php) |
| UC10 — Thành lập hội đồng phúc khảo | council.manage | [`hoi-dong/create_appeal.php`](../hoi-dong/create_appeal.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, council_subjects<br>[012](../database/012_batchD_councils.sql) | [`batchD_runtime.php`](../tests/batchD_runtime.php) |
| UC11 — Thành lập hội đồng ra đề | council.manage | [`hoi-dong/create_question.php`](../hoi-dong/create_question.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, council_subjects<br>[012](../database/012_batchD_councils.sql) | [`batchD_runtime.php`](../tests/batchD_runtime.php) |
| UC37 — Phân bố điểm thi | exam.allocate | [`ky-thi/allocate.php`](../ky-thi/allocate.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_allocations()` | exam_allocations, exam_sites, aspirations<br>[004](../database/004_candidates.sql), [005](../database/005_exam.sql) | [`batchB_runtime.php`](../tests/batchB_runtime.php) |
| UC38 — Sắp xếp phòng thi | exam.allocate | [`ky-thi/rooms_assign.php`](../ky-thi/rooms_assign.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_room_assignments()` | room_assignments, exam_rooms, exam_allocations<br>[005](../database/005_exam.sql) | [`batchB_runtime.php`](../tests/batchB_runtime.php) |
| UC04 — Phân công coi thi | invigilation.assign | [`ky-thi/invigilators.php`](../ky-thi/invigilators.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `invigilator_assign()` | exam_invigilator_assignments, council_members<br>[005](../database/005_exam.sql), [012](../database/012_batchD_councils.sql) | [`batchOrganization_runtime.php`](../tests/batchOrganization_runtime.php) |
| UC16 — Xem phiếu dự thi | exam_card.view; đối chiếu hồ sơ | [`ky-thi/card.php`](../ky-thi/card.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `exam_card_for_user()` | room_assignments, exam_candidate_numbers, exam_organization_states<br>[005](../database/005_exam.sql), [016](../database/016_exam_organization.sql) | [`batchOrganization_runtime.php`](../tests/batchOrganization_runtime.php) |

## Chấm thi và phúc khảo

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC01 — Quản lý phách | paper.manage | [`ky-thi/papers.php`](../ky-thi/papers.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_codes()` | exam_papers, scores<br>[005](../database/005_exam.sql), [017](../database/017_exam_grading.sql) | [`batchGrading_runtime.php`](../tests/batchGrading_runtime.php) |
| UC02 — Nhập điểm | score.enter | [`ky-thi/scores.php`](../ky-thi/scores.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_scores()` | scores, exam_score_import_batches, exam_score_import_rows<br>[005](../database/005_exam.sql), [011](../database/011_batchC_score_entry.sql) | [`batchC_runtime.php`](../tests/batchC_runtime.php) |
| UC03 — Cập nhật phúc khảo | appeal.manage hoặc giáo viên được phân công | [`phuc-khao/update_result.php`](../phuc-khao/update_result.php) | [`phuc-khao/appeal_service.php`](../phuc-khao/services/appeal_service.php) → `complete_appeal()` | appeal_requests, appeal_results, score_change_logs, appeal_grader_assignments<br>[006](../database/006_appeals.sql), [013](../database/013_batchI_uc03.sql) | [`batchI_runtime.php`](../tests/batchI_runtime.php) |
| UC27 — Đăng ký phúc khảo | appeal.submit | [`phuc-khao/register.php`](../phuc-khao/register.php) | [`phuc-khao/appeal_service.php`](../phuc-khao/services/appeal_service.php) → `create_appeal()` | appeal_requests, appeal_windows, exam_papers<br>[005](../database/005_exam.sql), [006](../database/006_appeals.sql) | [`batchD_runtime.php`](../tests/batchD_runtime.php) |
| UC28 — Theo dõi phúc khảo | candidate; chính chủ | [`phuc-khao/track.php`](../phuc-khao/track.php) | [`phuc-khao/appeal_service.php`](../phuc-khao/services/appeal_service.php) → `candidate_appeals()` | appeal_requests, appeal_results<br>[006](../database/006_appeals.sql) | [`batchG2_runtime.php`](../tests/batchG2_runtime.php) |
| UC22 — Công bố điểm thi | publication.manage | [`cong-bo/exam.php`](../cong-bo/exam.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `publish_exam_results()` | publication_events, scores, exam_grading_states<br>[005](../database/005_exam.sql), [008](../database/008_publication_reporting.sql), [017](../database/017_exam_grading.sql) | [`exam_publication_runtime.php`](../tests/exam_publication_runtime.php) |
| UC24 — Xem điểm thi | candidate; chính chủ | [`ket-qua/exam.php`](../ket-qua/exam.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `public_exam_results()` | scores, publication_events, appeal_results<br>[005](../database/005_exam.sql), [006](../database/006_appeals.sql), [008](../database/008_publication_reporting.sql) | [`batchG2_runtime.php`](../tests/batchG2_runtime.php) |

## Xét tuyển và công bố

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC21 — Xét tuyển | admission.manage | [`tuyen-sinh/calculate.php`](../tuyen-sinh/calculate.php) | [`tuyen-sinh/admission_selection_service.php`](../tuyen-sinh/services/admission_selection_service.php) → `selection_preview()`<br>[`tuyen-sinh/admission_selection_service.php`](../tuyen-sinh/services/admission_selection_service.php) → `selection_calculate()` | admission_runs, admission_results, admission_run_snapshots, admission_tie_resolutions<br>[007](../database/007_admission.sql), [018](../database/018_admission_selection.sql) | [`selection_preview_runtime.php`](../tests/selection_preview_runtime.php) |
| UC23 — Công bố kết quả tuyển sinh | publication.manage | [`cong-bo/admission.php`](../cong-bo/admission.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `publish_admission_results()` | publication_events, admission_runs, admission_run_snapshots<br>[007](../database/007_admission.sql), [008](../database/008_publication_reporting.sql), [018](../database/018_admission_selection.sql) | [`admission_publication_runtime.php`](../tests/admission_publication_runtime.php) |
| UC25 — Xem kết quả xét tuyển | admission.view; chính chủ | [`tuyen-sinh/results.php`](../tuyen-sinh/results.php) | [`tuyen-sinh/admission_service.php`](../tuyen-sinh/services/admission_service.php) → `candidate_admission_result()` | admission_results, admission_runs, publication_events<br>[007](../database/007_admission.sql), [008](../database/008_publication_reporting.sql) | [`batchSelection_runtime.php`](../tests/batchSelection_runtime.php) |

## Nhập học và thống kê

| UC / mô tả | Vai trò / quyền | Trang | Service và hàm chính | Bảng CSDL / migration | Test liên quan |
|---|---|---|---|---|---|
| UC26 — Xác nhận nhập học | enrollment.confirm; chính chủ | [`nhap-hoc/confirm.php`](../nhap-hoc/confirm.php) | [`nhap-hoc/enrollment_service.php`](../nhap-hoc/services/enrollment_service.php) → `enrollment_confirm_managed()` | enrollment_confirmations, admission_results<br>[007](../database/007_admission.sql), [019](../database/019_enrollment_confirmation.sql) | [`batchEnrollment_runtime.php`](../tests/batchEnrollment_runtime.php) |
| UC34 — Danh sách trúng tuyển và nhập học | admitted.view; giáo viên theo trường | [`trung-tuyen/index.php`](../trung-tuyen/index.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `admitted_list()`<br>[`nhap-hoc/enrollment_export.php`](../nhap-hoc/services/enrollment_export.php) → `enrollment_roster_download()` | admission_results, enrollment_confirmations<br>[007](../database/007_admission.sql), [019](../database/019_enrollment_confirmation.sql) | [`batchEnrollment_runtime.php`](../tests/batchEnrollment_runtime.php) |
| UC36 — Xem thống kê | statistics.view; giáo viên theo trường | [`thong-ke/index.php`](../thong-ke/index.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `statistics()`<br>[`portal/teacher_reporting_service.php`](../includes/portal/teacher_reporting_service.php) → `teacher_period_report()` | candidates, aspirations, admission_results, enrollment_confirmations<br>[004](../database/004_candidates.sql), [007](../database/007_admission.sql) | [`batchG2_runtime.php`](../tests/batchG2_runtime.php) |

## Chức năng bổ trợ ngoài danh sách 38 UC

| FR tra cứu | Trang / công cụ | Service / hàm | Dữ liệu | Test |
|---|---|---|---|---|
| Kế hoạch kỳ | [tuyen-sinh/manage.php](../tuyen-sinh/manage.php) | [admission_period_configuration.php](../tuyen-sinh/services/admission_period_configuration.php): period_configuration_save, period_configuration_transition | admission_periods, admission_period_configs, admission_period_events; SQL 015 | [batchPeriod_runtime.php](../tests/batchPeriod_runtime.php) |
| Nhập hồ sơ | [thi-sinh/import.php](../thi-sinh/import.php) | [candidate_import_service.php](../thi-sinh/services/candidate_import_service.php): candidate_import_parse_csv, candidate_import_validate_batch, candidate_import_execute | candidates, users, user_roles | [test_candidate_staff_import.php](../tests/test_candidate_staff_import.php) |
| Nhập cán bộ | [can-bo/import.php](../can-bo/import.php) | [staff_import_service.php](../can-bo/services/staff_import_service.php): staff_import_execute | staff, users, user_roles | [test_candidate_staff_import.php](../tests/test_candidate_staff_import.php) |
| Phát hành phiếu | [ky-thi/organization_number.php](../ky-thi/organization_number.php) | [exam_organization_service.php](../ky-thi/services/exam_organization_service.php): exam_number_generate, exam_cards_release | exam_candidate_numbers, exam_organization_states; SQL 016 | [batchOrganization_runtime.php](../tests/batchOrganization_runtime.php) |
| Nhật ký | [quan-tri/audit.php](../quan-tri/audit.php) | [audit_labels.php](../includes/core/audit_labels.php), truy vấn trong trang | Nhật ký nhập, điều chỉnh, thay điểm, kỳ và xét tuyển | [batchHandover_runtime.php](../tests/batchHandover_runtime.php) |
| Sao lưu / bàn giao | [database/backup_database.php](../database/backup_database.php), [check_handover.php](../database/check_handover.php) | [handover_service.php](../includes/maintenance/handover_service.php), [test_data_cleanup_service.php](../includes/maintenance/test_data_cleanup_service.php) | Bản sao và metadata ngoài web root | [run_isolated_workflows.php](../tests/run_isolated_workflows.php) |

## Giới hạn cần đọc trước khi demo

- UC02 nhập điểm tại ky-thi/scores.php; ky-thi/grading.php điều phối phân công/rà soát, không dùng đường dẫn tài liệu cũ để suy ra chức năng.
- UC19 còn xóa vật lý và ràng buộc FK; không mô tả là đã có đầy đủ quy trình ngừng dùng trường.
- UC18 chưa bổ sung quy trình chuyển dữ liệu khi đổi cấp trường.
- UC30 còn xử lý đổi mật khẩu trong trang; auth.php cung cấp xác thực, không phải service đổi mật khẩu riêng.
- giao-vien/aspirations.php và giao-vien/statistics.php giữ phạm vi trường, không phải bản trùng được phép xóa.
- Mô phỏng TP.HCM không đồng nghĩa kết quả chính thức. Không tự điền lịch, chỉ tiêu hoặc kết quả Cần Thơ.

Xem [vai trò](ROLE_FLOW.md), [luồng demo](DEMO_FLOW.md), [các tệp đã chuyển](FILE_MOVES.md).

## Gom giao diện xét tuyển

Trang tuyen-sinh/calculate.php xử lý chạy xem trước, xác nhận lưu, duyệt và xem báo cáo xét tuyển. Bốn tệp selection_preview.php, selection_review.php, selection_report.php và selection_bonus.php đã được bỏ; URL cũ được Apache và router PHP ánh xạ nội bộ về calculate.php, giữ phương thức POST và tham số. Các tệp quản lý kỳ, quy tắc, kết quả thí sinh và xuất CSV giữ chức năng riêng.

Kiểm tra đường dẫn: tests/selection_routes_runtime.php (HTTP, quyền truy cập và CSRF; chỉ đọc CSDL).
