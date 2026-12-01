# Giai đoạn 0 — chuyển sang mỗi FR một trang độc lập

Ngày 28/11/2026. Nguồn đường chuẩn: `1ddf566e03a386a277e4a32fba69330cf35bc375`. Nhánh: `refactor/self-contained-fr`.

**Dừng trước Giai đoạn 1 do suite E của mã gốc có lỗi. Chưa tạo thư mục fr/, chưa đổi điều hướng, chưa xóa hoặc sửa mã ứng dụng.**
Yêu cầu làm liên tục đã thay thế các bước chờ duyệt; ràng buộc “có lỗi thì dừng và báo” vẫn được giữ.

## Đường chuẩn thực thi

| Nhóm | Kết quả |
|---|---|
| PHP lint | 225/225 tệp đạt |
| selection_preview_runtime.php | 38 đạt |
| exam_publication_runtime.php | 15 đạt |
| appeal_publication_guard_runtime.php | 10 đạt |
| Suite B | 14 đạt, 0 lỗi |
| Suite C | 21 đạt, 0 lỗi |
| Suite D | 34 đạt, 0 lỗi |
| Suite E | 9 đạt, 21 lỗi; runner trả mã 1 |
| Các suite sau E | Chưa chạy: dừng theo ràng buộc |
| Test CSDL/HTTP bổ sung | Chưa chạy sau lỗi E |
| Playwright | Chưa chạy; chưa có module trong môi trường dự án |

Đã sao lưu và khôi phục thử đầy đủ 51 bảng, đối chiếu mọi bản ghi. B/C/D/E chạy trên CSDL tạm qua runner hiện có.
Báo cáo của cả bốn suite xác nhận dữ liệu nguồn và mã nguồn không đổi; runner đã dọn CSDL tạm.
Backup và log đầy đủ ở thư mục riêng ngoài web, không đưa dữ liệu/tài khoản vào Git. [Kết quả tổng hợp JSON](FR_BASELINE_20261128.json) không chứa bản ghi người dùng.

Công cụ hiện ghi MySQL ở ổ C:; dùng launcher tạm ngoài repo để đổi đường dẫn executable sang ổ D: và giữ nguyên vị trí __DIR__/__FILE__ của nguồn gốc.
Không sửa SQL hoặc nghiệp vụ. Lần gọi thử adapter đầu tiên chưa truyền được tham số getopt; đã sửa launcher rồi mới chạy được các suite trên.

## Nguyên nhân đã xác định và giới hạn kết luận

- [batchE_runtime.php dòng 249](../tests/batchE_runtime.php#L249) gọi admission_calculate để tạo lượt xét.
- [admission_service.php dòng 141](../tuyen-sinh/services/admission_service.php#L141) hiện luôn từ chối hàm này, yêu cầu xem trước và xác nhận lưu tại trang Xét tuyển.
- Test công bố dùng dữ liệu chưa đáp ứng điều kiện hiện hành về xếp phòng, ba môn, phách, phân công và rà soát. Nhiều kiểm tra nhập học/phúc khảo phía sau tiếp tục lỗi vì không có kết quả đã công bố.
- Có dấu hiệu suite E chưa theo kịp luồng hiện tại. Chưa kết luận mọi lỗi đều do test lỗi thời; chưa sửa test, fixture, trigger hoặc quy tắc để ép đạt.
- Chưa đủ đường chuẩn để xác nhận việc gộp FR giữ nguyên hành vi. Các giai đoạn 1–6 chưa thực hiện.

## Chi tiết lỗi suite E

- FAIL TEST 8: UC21 admission run before publication — Cần chạy xem trước và xác nhận lưu tại trang Xét tuyển.
- FAIL TEST 9: UC22 empty/no-score state rejects publication — Unexpected rejection: Cần đủ học sinh xếp phòng và ba môn thi. Chưa có danh sách thí sinh và bài thi để công bố.
- FAIL TEST 10: UC22 valid publication path — Cần đủ học sinh xếp phòng và ba môn thi. Chưa đủ danh sách bài thi hoặc điểm danh. Bài thi có mặt phải đủ phách, người chấm, điểm và ghép phách. Có điểm/phách/giáo viên hoặc trạng thái vắng chưa hợp lệ. Chưa có danh sách thí sinh và bài thi để công bố.
- FAIL TEST 11: UC22 duplicate publication rejected — Unexpected rejection: Cần đủ học sinh xếp phòng và ba môn thi. Chưa đủ danh sách bài thi hoặc điểm danh. Bài thi có mặt phải đủ phách, người chấm, điểm và ghép phách. Có điểm/phách/giáo viên hoặc trạng thái vắng chưa hợp lệ. Chưa có danh sách thí sinh và bài thi để công bố.
- FAIL TEST 12: UC22 publication state is published — Exam publication state is not published.
- FAIL TEST 13: UC22 score INSERT remains locked by existing trigger — Expected rejection did not occur.
- FAIL TEST 14: UC22 score UPDATE remains locked by existing trigger — Expected rejection did not occur.
- FAIL TEST 15: UC22 score DELETE remains locked by existing trigger — Expected rejection did not occur.
- FAIL TEST 16: UC23 admission result publication — Kỳ chưa có cấu hình theo năm.
- FAIL TEST 17: UC23 direct admission rerun rejected after publication — Unexpected rejection: Cần chạy xem trước và xác nhận lưu tại trang Xét tuyển.
- FAIL TEST 18: UC26 admitted candidate inside enrollment window — Học sinh chưa có kết quả trúng tuyển.
- FAIL TEST 19: UC26 duplicate confirmation rejected — Unexpected rejection: Học sinh chưa có kết quả trúng tuyển.
- FAIL TEST 21: UC26 before enrollment window rejected — Unexpected rejection: Học sinh chưa có kết quả trúng tuyển.
- FAIL TEST 22: UC26 after enrollment window rejected — Unexpected rejection: Học sinh chưa có kết quả trúng tuyển.
- FAIL TEST 23: UC27 valid appeal persists as pending — Điểm thi chưa được công bố. Chỉ đăng ký phúc khảo sau khi Sở GD&ĐT công bố điểm.
- FAIL TEST 24: UC27 duplicate subject rejected — Unexpected rejection: Điểm thi chưa được công bố. Chỉ đăng ký phúc khảo sau khi Sở GD&ĐT công bố điểm.
- FAIL TEST 25: UC27 closed window rejected — Unexpected rejection: Điểm thi chưa được công bố. Chỉ đăng ký phúc khảo sau khi Sở GD&ĐT công bố điểm.
- FAIL TEST 26: UC27 outside window rejected — Unexpected rejection: Điểm thi chưa được công bố. Chỉ đăng ký phúc khảo sau khi Sở GD&ĐT công bố điểm.
- FAIL TEST 27: UC27 no-score subject rejected — Unexpected rejection: Điểm thi chưa được công bố. Chỉ đăng ký phúc khảo sau khi Sở GD&ĐT công bố điểm.
- FAIL TEST 28: UC27 wrong period rejected — Unexpected rejection: Điểm thi chưa được công bố. Chỉ đăng ký phúc khảo sau khi Sở GD&ĐT công bố điểm.
- FAIL TEST 30: SPEC_CONFLICT score publication vs appeal completion is preserved — Score changed despite publication lock.

## Ánh xạ hiện tại và tên đích đề xuất

Bảng dưới trích ánh xạ hiện tại từ FR_MAP.md; tên trong fr/ là **đề xuất, chưa phải tệp đã tạo**.
Các hàm phụ thuộc gián tiếp sẽ được lần theo khi triển khai; bảng không thay cho kết quả phân tích đầy đủ chuỗi gọi.

| UC / chức năng | Trang hiện tại | Service / hàm hiện tại | Bảng / migration | Quyền | Test liên quan | Tệp đích đề xuất / mode |
|---|---|---|---|---|---|---|
| UC29 — Đăng nhập | [`tai-khoan/login.php`](../tai-khoan/login.php) | [`core/auth.php`](../includes/core/auth.php) → `auth_login()` | users, roles, user_roles<br>[001](../database/001_foundation.sql), [009](../database/009_batchA_auth_rbac.sql) | Khách; tài khoản và vai trò còn hoạt động | [`batchH_runtime.php`](../tests/batchH_runtime.php) | `fr/UC29_dang_nhap.php` |
| UC30 — Đổi mật khẩu | [`tai-khoan/change-password.php`](../tai-khoan/change-password.php) | [`core/auth.php`](../includes/core/auth.php) → `require_auth()` | users; xử lý đổi mật khẩu còn trong trang<br>[001](../database/001_foundation.sql) | Người dùng đã đăng nhập | [`batchH_runtime.php`](../tests/batchH_runtime.php) | `fr/UC30_doi_mat_khau.php` |
| UC12 — Đăng xuất | [`tai-khoan/logout.php`](../tai-khoan/logout.php) | [`core/auth.php`](../includes/core/auth.php) → `auth_logout()` | Phiên đăng nhập; không ghi bảng nghiệp vụ<br>[001](../database/001_foundation.sql) | Người dùng đang có phiên | [`batchH_runtime.php`](../tests/batchH_runtime.php) | `fr/UC12_dang_xuat.php` |
| UC17 — Thêm trường | [`truong/them-truong.php`](../truong/them-truong.php) | [`truong/services/xu-ly-them-truong.php`](../truong/services/xu-ly-them-truong.php) → `school_batch_validate()`<br>[`truong/services/xu-ly-truong-tuyen-sinh.php`](../truong/services/xu-ly-truong-tuyen-sinh.php) → `school_create()` | schools<br>[003](../database/003_school_admission.sql), [009](../database/009_batchA_auth_rbac.sql) | school.manage; Sở theo migration 009 | [`school_batch_runtime.php`](../tests/school_batch_runtime.php) | `fr/UC17_them_truong.php` |
| UC18 — Cập nhật trường | [`truong/sua-truong.php`](../truong/sua-truong.php) | [`truong/services/xu-ly-sua-truong.php`](../truong/services/xu-ly-sua-truong.php) → `school_edit_save()` | schools<br>[003](../database/003_school_admission.sql) | school.manage | [`school_edit_runtime.php`](../tests/school_edit_runtime.php) | `fr/UC18_cap_nhat_truong.php` |
| UC19 — Xóa trường | [`truong/xoa-truong.php`](../truong/xoa-truong.php) | [`truong/services/xu-ly-truong-tuyen-sinh.php`](../truong/services/xu-ly-truong-tuyen-sinh.php) → `school_delete()` | schools và các bảng tham chiếu<br>[003](../database/003_school_admission.sql) | school.manage | [`school_delete_runtime.php`](../tests/school_delete_runtime.php) | `fr/UC19_xoa_truong.php` |
| UC05 — Thêm cán bộ | [`can-bo/create.php`](../can-bo/create.php) | [`can-bo/staff_service.php`](../can-bo/services/staff_service.php) → `staff_create_with_account()` | staff, users, user_roles<br>[001](../database/001_foundation.sql), [002](../database/002_staff_rbac.sql) | staff.create | [`batchF_runtime.php`](../tests/batchF_runtime.php) | `fr/UC05_them_can_bo.php` |
| UC06 — Sửa cán bộ | [`can-bo/edit.php`](../can-bo/edit.php) | [`can-bo/staff_service.php`](../can-bo/services/staff_service.php) → `staff_update()` | staff, users<br>[001](../database/001_foundation.sql), [002](../database/002_staff_rbac.sql) | staff.update | [`batchF_runtime.php`](../tests/batchF_runtime.php) | `fr/UC06_sua_can_bo.php` |
| UC07 — Ngừng hoạt động cán bộ | [`can-bo/delete.php`](../can-bo/delete.php) | [`can-bo/staff_service.php`](../can-bo/services/staff_service.php) → `staff_deactivate()` | staff, users, council_members<br>[001](../database/001_foundation.sql), [002](../database/002_staff_rbac.sql), [012](../database/012_batchD_councils.sql) | staff.delete | [`batchF_runtime.php`](../tests/batchF_runtime.php) | `fr/UC07_ngung_hoat_dong_can_bo.php` |
| UC31 — Thêm thí sinh | [`thi-sinh/create.php`](../thi-sinh/create.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `candidate_create()` | candidates, users, schools<br>[001](../database/001_foundation.sql), [003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | candidate.create | [`batchF_runtime.php`](../tests/batchF_runtime.php) | `fr/UC31_them_thi_sinh.php` |
| UC32 — Sửa thí sinh | [`thi-sinh/edit.php`](../thi-sinh/edit.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `candidate_update()` | candidates, schools<br>[003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | candidate.update | [`batchF_runtime.php`](../tests/batchF_runtime.php) | `fr/UC32_sua_thi_sinh.php` |
| UC33 — Ngừng hoạt động thí sinh | [`thi-sinh/delete.php`](../thi-sinh/delete.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `candidate_deactivate()` | candidates, users và các phụ thuộc<br>[001](../database/001_foundation.sql), [004](../database/004_candidates.sql) | candidate.delete | [`batchF_runtime.php`](../tests/batchF_runtime.php) | `fr/UC33_ngung_hoat_dong_thi_sinh.php` |
| UC14 — Gửi điều chỉnh hồ sơ | [`giao-vien/adjustments.php`](../giao-vien/adjustments.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `adjustment_submit()` | adjustment_requests, candidates, staff, schools<br>[002](../database/002_staff_rbac.sql), [003](../database/003_school_admission.sql), [004](../database/004_candidates.sql), [014](../database/014_teacher_rbac.sql) | Giáo viên THCS trong trường phụ trách; quản trị | [`batchSchool_runtime.php`](../tests/batchSchool_runtime.php) | `fr/UC14_gui_dieu_chinh_ho_so.php` |
| UC13 — Duyệt điều chỉnh hồ sơ | [`dieu-chinh/index.php`](../dieu-chinh/index.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `adjustment_review()` | adjustment_requests, candidates, schools<br>[003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | adjustment.review | [`batchSchool_runtime.php`](../tests/batchSchool_runtime.php) | `fr/UC13_duyet_dieu_chinh_ho_so.php` |
| UC15 — Đăng ký nguyện vọng | [`nguyen-vong/index.php`](../nguyen-vong/index.php) | [`thi-sinh/candidate_service.php`](../thi-sinh/services/candidate_service.php) → `aspiration_save()` | aspirations, admission_quotas, candidates<br>[003](../database/003_school_admission.sql), [004](../database/004_candidates.sql) | aspiration.manage; thí sinh chính chủ | [`batchSchool_runtime.php`](../tests/batchSchool_runtime.php) | `fr/UC15_dang_ky_nguyen_vong.php` |
| UC20 — Đặt chỉ tiêu | [`chi-tieu/index.php`](../chi-tieu/index.php) | [`truong/services/xu-ly-truong-tuyen-sinh.php`](../truong/services/xu-ly-truong-tuyen-sinh.php) → `quota_save_all()`<br>[`tuyen-sinh/quota_workflow_service.php`](../tuyen-sinh/services/quota_workflow_service.php) → `quota_prepare_changes()` | admission_quotas, admission_periods, schools<br>[003](../database/003_school_admission.sql) | admission.manage | [`quota_workflow_runtime.php`](../tests/quota_workflow_runtime.php) | `fr/UC20_dat_chi_tieu.php` |
| UC35 — Xem chỉ tiêu | [`chi-tieu/public.php`](../chi-tieu/public.php) | [`tuyen-sinh/quota_workflow_service.php`](../tuyen-sinh/services/quota_workflow_service.php) → `quota_public_rows()` | admission_quotas, schools, admission_periods<br>[003](../database/003_school_admission.sql) | Khách; giáo viên theo trang riêng | [`quota_workflow_runtime.php`](../tests/quota_workflow_runtime.php) | `fr/UC35_xem_chi_tieu.php` |
| UC08 — Thành lập hội đồng coi thi | [`hoi-dong/create_invigilation.php`](../hoi-dong/create_invigilation.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, exam_sites<br>[005](../database/005_exam.sql), [012](../database/012_batchD_councils.sql) | council.manage | [`batchD_runtime.php`](../tests/batchD_runtime.php) | `fr/UC08-11_thanh_lap_hoi_dong.php?mode=invigilation` |
| UC09 — Thành lập hội đồng chấm thi | [`hoi-dong/create_grading.php`](../hoi-dong/create_grading.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, council_subjects<br>[012](../database/012_batchD_councils.sql) | council.manage | [`batchD_runtime.php`](../tests/batchD_runtime.php) | `fr/UC08-11_thanh_lap_hoi_dong.php?mode=grading` |
| UC10 — Thành lập hội đồng phúc khảo | [`hoi-dong/create_appeal.php`](../hoi-dong/create_appeal.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, council_subjects<br>[012](../database/012_batchD_councils.sql) | council.manage | [`batchD_runtime.php`](../tests/batchD_runtime.php) | `fr/UC08-11_thanh_lap_hoi_dong.php?mode=appeal` |
| UC11 — Thành lập hội đồng ra đề | [`hoi-dong/create_question.php`](../hoi-dong/create_question.php) | [`hoi-dong/council_service.php`](../hoi-dong/services/council_service.php) → `council_create()` | councils, council_members, council_subjects<br>[012](../database/012_batchD_councils.sql) | council.manage | [`batchD_runtime.php`](../tests/batchD_runtime.php) | `fr/UC08-11_thanh_lap_hoi_dong.php?mode=question` |
| UC37 — Phân bố điểm thi | [`ky-thi/allocate.php`](../ky-thi/allocate.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_allocations()` | exam_allocations, exam_sites, aspirations<br>[004](../database/004_candidates.sql), [005](../database/005_exam.sql) | exam.allocate | [`batchB_runtime.php`](../tests/batchB_runtime.php) | `fr/UC37_phan_bo_diem_thi.php` |
| UC38 — Sắp xếp phòng thi | [`ky-thi/rooms_assign.php`](../ky-thi/rooms_assign.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_room_assignments()` | room_assignments, exam_rooms, exam_allocations<br>[005](../database/005_exam.sql) | exam.allocate | [`batchB_runtime.php`](../tests/batchB_runtime.php) | `fr/UC38_sap_xep_phong_thi.php` |
| UC04 — Phân công coi thi | [`ky-thi/invigilators.php`](../ky-thi/invigilators.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `invigilator_assign()` | exam_invigilator_assignments, council_members<br>[005](../database/005_exam.sql), [012](../database/012_batchD_councils.sql) | invigilation.assign | [`batchOrganization_runtime.php`](../tests/batchOrganization_runtime.php) | `fr/UC04_phan_cong_coi_thi.php` |
| UC16 — Xem phiếu dự thi | [`ky-thi/card.php`](../ky-thi/card.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `exam_card_for_user()` | room_assignments, exam_candidate_numbers, exam_organization_states<br>[005](../database/005_exam.sql), [016](../database/016_exam_organization.sql) | exam_card.view; đối chiếu hồ sơ | [`batchOrganization_runtime.php`](../tests/batchOrganization_runtime.php) | `fr/UC16_xem_phieu_du_thi.php` |
| UC01 — Quản lý phách | [`ky-thi/papers.php`](../ky-thi/papers.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_codes()` | exam_papers, scores<br>[005](../database/005_exam.sql), [017](../database/017_exam_grading.sql) | paper.manage | [`batchGrading_runtime.php`](../tests/batchGrading_runtime.php) | `fr/UC01_quan_ly_phach.php` |
| UC02 — Nhập điểm | [`ky-thi/scores.php`](../ky-thi/scores.php) | [`ky-thi/exam_service.php`](../ky-thi/services/exam_service.php) → `save_scores()` | scores, exam_score_import_batches, exam_score_import_rows<br>[005](../database/005_exam.sql), [011](../database/011_batchC_score_entry.sql) | score.enter | [`batchC_runtime.php`](../tests/batchC_runtime.php) | `fr/UC02_nhap_diem.php` |
| UC03 — Cập nhật phúc khảo | [`phuc-khao/update_result.php`](../phuc-khao/update_result.php) | [`phuc-khao/appeal_service.php`](../phuc-khao/services/appeal_service.php) → `complete_appeal()` | appeal_requests, appeal_results, score_change_logs, appeal_grader_assignments<br>[006](../database/006_appeals.sql), [013](../database/013_batchI_uc03.sql) | appeal.manage hoặc giáo viên được phân công | [`batchI_runtime.php`](../tests/batchI_runtime.php) | `fr/UC03_cap_nhat_phuc_khao.php` |
| UC27 — Đăng ký phúc khảo | [`phuc-khao/register.php`](../phuc-khao/register.php) | [`phuc-khao/appeal_service.php`](../phuc-khao/services/appeal_service.php) → `create_appeal()` | appeal_requests, appeal_windows, exam_papers<br>[005](../database/005_exam.sql), [006](../database/006_appeals.sql) | appeal.submit | [`batchD_runtime.php`](../tests/batchD_runtime.php) | `fr/UC27_dang_ky_phuc_khao.php` |
| UC28 — Theo dõi phúc khảo | [`phuc-khao/track.php`](../phuc-khao/track.php) | [`phuc-khao/appeal_service.php`](../phuc-khao/services/appeal_service.php) → `candidate_appeals()` | appeal_requests, appeal_results<br>[006](../database/006_appeals.sql) | candidate; chính chủ | [`batchG2_runtime.php`](../tests/batchG2_runtime.php) | `fr/UC28_theo_doi_phuc_khao.php` |
| UC22 — Công bố điểm thi | [`cong-bo/exam.php`](../cong-bo/exam.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `publish_exam_results()` | publication_events, scores, exam_grading_states<br>[005](../database/005_exam.sql), [008](../database/008_publication_reporting.sql), [017](../database/017_exam_grading.sql) | publication.manage | [`exam_publication_runtime.php`](../tests/exam_publication_runtime.php) | `fr/UC22_cong_bo_diem_thi.php` |
| UC24 — Xem điểm thi | [`ket-qua/exam.php`](../ket-qua/exam.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `public_exam_results()` | scores, publication_events, appeal_results<br>[005](../database/005_exam.sql), [006](../database/006_appeals.sql), [008](../database/008_publication_reporting.sql) | candidate; chính chủ | [`batchG2_runtime.php`](../tests/batchG2_runtime.php) | `fr/UC24_xem_diem_thi.php` |
| UC21 — Xét tuyển mô phỏng | [`tuyen-sinh/calculate.php`](../tuyen-sinh/calculate.php) | [`tuyen-sinh/admission_selection_service.php`](../tuyen-sinh/services/admission_selection_service.php) → `selection_preview()`<br>[`tuyen-sinh/admission_selection_service.php`](../tuyen-sinh/services/admission_selection_service.php) → `selection_calculate()` | admission_runs, admission_results, admission_run_snapshots, admission_tie_resolutions<br>[007](../database/007_admission.sql), [018](../database/018_admission_selection.sql) | admission.manage | [`selection_preview_runtime.php`](../tests/selection_preview_runtime.php) | `fr/UC21_xet_tuyen_mo_phong.php` |
| UC23 — Công bố kết quả tuyển sinh | [`cong-bo/admission.php`](../cong-bo/admission.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `publish_admission_results()` | publication_events, admission_runs, admission_run_snapshots<br>[007](../database/007_admission.sql), [008](../database/008_publication_reporting.sql), [018](../database/018_admission_selection.sql) | publication.manage | [`admission_publication_runtime.php`](../tests/admission_publication_runtime.php) | `fr/UC23_cong_bo_ket_qua_tuyen_sinh.php` |
| UC25 — Xem kết quả xét tuyển | [`tuyen-sinh/results.php`](../tuyen-sinh/results.php) | [`tuyen-sinh/admission_service.php`](../tuyen-sinh/services/admission_service.php) → `candidate_admission_result()` | admission_results, admission_runs, publication_events<br>[007](../database/007_admission.sql), [008](../database/008_publication_reporting.sql) | admission.view; chính chủ | [`batchSelection_runtime.php`](../tests/batchSelection_runtime.php) | `fr/UC25_xem_ket_qua_xet_tuyen.php` |
| UC26 — Xác nhận nhập học | [`nhap-hoc/confirm.php`](../nhap-hoc/confirm.php) | [`nhap-hoc/enrollment_service.php`](../nhap-hoc/services/enrollment_service.php) → `enrollment_confirm_managed()` | enrollment_confirmations, admission_results<br>[007](../database/007_admission.sql), [019](../database/019_enrollment_confirmation.sql) | enrollment.confirm; chính chủ | [`batchEnrollment_runtime.php`](../tests/batchEnrollment_runtime.php) | `fr/UC26_xac_nhan_nhap_hoc.php` |
| UC34 — Danh sách trúng tuyển và nhập học | [`trung-tuyen/index.php`](../trung-tuyen/index.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `admitted_list()`<br>[`nhap-hoc/enrollment_export.php`](../nhap-hoc/services/enrollment_export.php) → `enrollment_roster_download()` | admission_results, enrollment_confirmations<br>[007](../database/007_admission.sql), [019](../database/019_enrollment_confirmation.sql) | admitted.view; giáo viên theo trường | [`batchEnrollment_runtime.php`](../tests/batchEnrollment_runtime.php) | `fr/UC34_danh_sach_trung_tuyen_va_nhap_hoc.php` |
| UC36 — Xem thống kê | [`thong-ke/index.php`](../thong-ke/index.php) | [`cong-bo/publication_service.php`](../cong-bo/services/publication_service.php) → `statistics()`<br>[`portal/teacher_reporting_service.php`](../includes/portal/teacher_reporting_service.php) → `teacher_period_report()` | candidates, aspirations, admission_results, enrollment_confirmations<br>[004](../database/004_candidates.sql), [007](../database/007_admission.sql) | statistics.view; giáo viên theo trường | [`batchG2_runtime.php`](../tests/batchG2_runtime.php) | `fr/UC36_xem_thong_ke.php` |

## FR bổ trợ đề xuất

| Tệp | Trang/luồng cần gom | mode/step dự kiến |
|---|---|---|
| `fr/FR_cong_khai.php` | index.php, ket-qua.php, views/home | mode=home hoặc lookup; chỉ tiêu dẫn tới UC35 |
| `fr/FR_cong_giao_vien.php` | giao-vien/* | mode=dashboard, students, aspirations, adjustments, scores, appeals, quotas, admitted, statistics; giữ quyền và phạm vi trường từng chế độ |
| `fr/FR_cong_thi_sinh.php` | thi-sinh/portal.php, views/candidate | mode=dashboard hoặc profile |
| `fr/FR_quan_tri_nhat_ky.php` | quan-tri/index.php, quan-tri/audit.php | mode=dashboard hoặc audit |
| `fr/FR_ke_hoach_ky.php` | tuyen-sinh/index.php, create.php, manage.php, period_* và rules.php | mode=list, create, manage, status, history, rules; giữ action gốc |
| `fr/FR_to_chuc_thi.php` | ky-thi/sites.php, rooms.php, room_directory.php, organization_*.php và roster.php | mode=sites, rooms, schedule, allocate, number, release, invigilators, roster; đối chiếu các cửa vào UC04/37/38 khi triển khai |
| `fr/FR_phan_cong_cham_thi.php` | ky-thi/grading.php, grading_assignments.php, grading_review.php | step=assign hoặc review; giữ quyền riêng mỗi bước |
| `fr/FR_nhap_thi_sinh.php` | thi-sinh/import.php, template.php | mode=import hoặc template; giữ xem trước/xác nhận |
| `fr/FR_nhap_can_bo.php` | can-bo/import.php, template.php | mode=import hoặc template |
| `fr/FR_dat_lai_mat_khau_can_bo.php` | can-bo/reset_password.php | Giữ quyền staff.update/staff.manage theo mã gốc |

Các danh sách trường/cán bộ/thí sinh có thể nằm ở mode=list của UC17/UC05/UC31 tương ứng.
Không gộp UC13 và UC14 ở bước đầu: trang duyệt và trang giáo viên gửi đề nghị có phạm vi quyền khác nhau.
UC08–11 gộp vì dùng cùng hoi-dong/create.php và phân biệt rõ loại hội đồng. Các chế độ phụ xuất tệp, import,
biên nhận cần giữ đủ phương thức HTTP và kiểm tra quyền trong cùng FR tương ứng.

## Các phụ thuộc phải xử lý trước khi xóa service

- workflow_layout.php hiện nạp portal_helper và admission_period_configuration, có truy vấn cấu hình kỳ. Chỉ bỏ require trên trang FR chưa làm FR độc lập; cần đưa đúng phần nghiệp vụ này vào FR và giữ giao diện của layout.
- UC29 gọi auth_landing_url ở portal_helper.php; UC15 dùng điều kiện kỳ/nguyện vọng; UC27 dùng candidate_exam_periods và điều kiện công bố/phúc khảo. Phải lần theo chuỗi gọi, không chép toàn bộ includes vào mọi FR.
- Các hàm giữ tên gốc sẽ trùng giữa FR; test đang nạp nhiều service trong một tiến trình phải được chuyển có kiểm soát hoặc ghi rõ lý do đưa vào tests/legacy.
- Công cụ CLI và maintenance cần tiếp tục chạy dù trang/service cũ được thay thế; chưa có tệp nào được xác nhận đủ điều kiện xóa.
- Khi có đường chuẩn chấp nhận được: triển khai ba mẫu UC15/27/29, kiểm chứng từng hàm/SQL/giao diện; tiếp tục lô năm FR; sau đó điều hướng, xóa có đối chiếu, dữ liệu và tài liệu. Không có điểm chờ duyệt thủ công theo chỉ đạo mới nhất.
