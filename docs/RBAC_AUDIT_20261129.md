# Đối chiếu phân quyền trước sửa — 29/11/2026

## Cập nhật chuẩn theo yêu cầu bổ sung (trước sửa mã)

Ma trận dưới đây thay thế cột chuẩn trong bản kiểm kê ban đầu phía dưới; các mô tả hiện trạng vẫn giữ để đối chiếu.

| Actor chuẩn | Chức năng và route dự kiến sử dụng |
|---|---|
| Sở GD&ĐT | schools/*; quotas/index.php; councils/* (cả bốn loại); exam/allocate.php; publication/* (xét tuyển nằm trong công bố); statistics/index.php; staff/* toàn hệ thống |
| Cán bộ tuyển sinh THCS | candidates/index/create/edit/delete/import/template.php theo trường; adjustments/index/review.php theo trường; staff/* theo trường |
| Cán bộ tuyển sinh THPT | teacher/admitted.php theo trường; staff/* theo trường |
| Học sinh | aspirations/index.php; exam/card.php; results/exam.php; admission/results.php; quotas/public.php; adjustments/create.php; appeals/track.php; appeals/register.php; enrollment/confirm.php và receipt.php |
| Chủ tịch HĐ coi thi | exam/rooms_assign.php, room_allocation.php; exam/invigilators.php; phạm vi hội đồng |
| Cán bộ nhập phách | exam/papers.php và attendance.php; phạm vi hội đồng chấm thi |
| Cán bộ nhập điểm | exam/scores.php và scores_import.php; phạm vi hội đồng chấm thi |
| HĐ chấm phúc khảo | appeals/update_result.php và import.php; phạm vi hội đồng phúc khảo |
| Tất cả tám actor | auth/login.php, change-password.php, logout.php; dashboard theo role |

Đã rõ: quản lý cán bộ của Sở là toàn bộ, THCS/THPT chỉ trong trường; xét tuyển là bước hệ thống
trong công bố tuyển sinh; đăng ký phúc khảo và nhập học thuộc học sinh; giữ cả bốn loại hội đồng.
Còn cần trả lời: thành viên hội đồng ra đề có cấp role riêng không; một cán bộ tham gia nhiều hội đồng
thì dùng tài khoản nào. Không tự bổ sung actor thứ chín.

Trạng thái: kiểm kê trước triển khai, chưa phải bảng nghiệm thu. Chưa sửa mã ứng dụng hoặc chạy migration.
Nguồn: toàn bộ trang PHP, router.php, .htaccess, includes/core/auth.php, includes/portal/portal_helper.php,
menu trong includes/layout, database/tuyen_sinh_lop10.sql và các migration liên quan.
CSDL trực tiếp chưa được đối chiếu: không thấy tiến trình mysqld đang chạy. Quyền từ bản SQL là dữ liệu
tham chiếu, không khẳng định trạng thái tài khoản đang triển khai. Các thay đổi tests/ có trước yêu cầu này được giữ nguyên.

## Hiện tại vs chuẩn

| Chức năng | Hiện tại trong mã / bản SQL | Actor chuẩn | Thay đổi cần thiết |
|---|---|---|---|
| Quản lý trường | school.manage; so_gdtd | Sở GD | Giữ, kiểm tra mọi endpoint |
| Đặt chỉ tiêu | admission.manage; Sở/admin; dùng chung quyền với kỳ và xét tuyển | Sở GD | Tách quyền chỉ tiêu khỏi quyền kỳ/xét tuyển |
| Thành lập hội đồng | council.manage; Sở/admin; role_name là văn bản | Sở GD | Danh sách vai trò cố định; cấp tài khoản, đổi mật khẩu lần đầu; ràng buộc hội đồng |
| Phân bổ điểm thi | exam.allocate; Sở/admin | Sở GD | Tách khỏi xếp phòng |
| Xếp phòng | exam.allocate; Sở/admin | Chủ tịch HĐ coi thi | Quyền riêng và phạm vi điểm thi của hội đồng |
| Phân công coi thi | invigilation.assign hoặc exam.manage qua trang tổ chức | Chủ tịch HĐ coi thi | Đồng bộ cả route trực tiếp và route bọc |
| Công bố điểm / tuyển sinh | publication.manage; Sở/admin | Sở GD | Giữ hai loại công bố, xử lý actor cho bước tiên quyết còn thiếu |
| Thống kê | statistics.view; Sở/admin/teacher; cổng giáo viên có báo cáo riêng | Sở GD | Bỏ quyền thống kê của actor khác |
| Quản lý thí sinh | candidate.*; Sở/admin; teacher có cổng đọc riêng | Cán bộ tuyển sinh THCS | Chuyển quyền CRUD/import; lọc trường ở cả đọc và ghi |
| Quản lý cán bộ giáo viên | staff.*; Sở/admin | Cán bộ tuyển sinh THCS | Chuyển quyền, xác nhận phạm vi cán bộ thuộc trường |
| Duyệt chỉnh sửa | adjustment.review; Sở/admin | Cán bộ tuyển sinh THCS | Lọc hồ sơ theo trường; bỏ nhánh bypass Sở |
| Danh sách trúng tuyển | admitted.view; Sở/admin/teacher; toàn kỳ và theo trường | Cán bộ tuyển sinh THPT | Chỉ dữ liệu trường phụ trách, gồm xuất tệp |
| Nguyện vọng | aspiration.manage; candidate; teacher có màn hình riêng | Học sinh | Chỉ hồ sơ chính chủ; xử lý màn hình giáo viên ngoài ma trận |
| Thư dự thi | exam_card.view; candidate/Sở/admin | Học sinh | Chỉ chính chủ |
| Xem điểm / kết quả tuyển sinh | candidate; teacher có màn hình điểm riêng | Học sinh | Chỉ chính chủ; cần chốt tra cứu công khai |
| Xem chỉ tiêu | Có route công khai và cổng teacher | Học sinh | Cần chốt quyền khách đọc chỉ tiêu |
| Gửi chỉnh sửa | adjustment.submit; candidate/teacher | Học sinh | Chỉ chính chủ |
| Theo dõi phúc khảo | candidate; teacher có danh sách riêng | Học sinh | Chỉ chính chủ |
| Quản lý phách | paper.manage; Sở/admin | Cán bộ nhập phách | Quyền và phạm vi hội đồng/môn/kỳ |
| Nhập điểm | score.enter; Sở/admin | Cán bộ nhập điểm | Quyền và phạm vi hội đồng/môn/kỳ, gồm import |
| Cập nhật phúc khảo | appeal.manage hoặc giáo viên được phân công | HĐ chấm phúc khảo | Role chuyên biệt, phạm vi hội đồng và phân công |
| Đăng nhập / đổi mật khẩu / đăng xuất | Đã có xác thực, chưa có bắt đổi mật khẩu đầu tiên | Mọi actor | Cập nhật điều hướng và bắt đổi mật khẩu tài khoản mới |
| Kỳ thi, xét tuyển, đăng ký phúc khảo, nhập học, nhật ký | Đang có trang và quyền hoạt động | Chưa được ma trận giao actor | Chờ xác nhận, không tự gán quyền |

## Phát hiện cần xử lý

- require_teacher_access() cho auth_is_admin() đi qua ngay; Sở/admin có thể truy cập cổng giáo viên.
- auth_is_admin() gộp Sở và admin; admin không có trong ma trận mới.
- Quyền chỉ tiêu dùng admission.manage; quyền phân bổ điểm thi và xếp phòng dùng chung exam.allocate.
- exam/organization.php gom nhiều POST action; không thể chỉ ẩn menu hoặc đổi quyền của trang bọc.
- council_create() chỉ ghi councils/council_subjects/council_members; chưa cấp tài khoản hoặc user_roles.
- council_validate_members() kiểm tra trùng staff trong một yêu cầu, nhưng vai trò của hội đồng ngoài loại question chưa dùng danh sách cố định.
- auth_landing_url() chỉ phân biệt Sở/admin và giáo viên; còn lại về trang chủ.
- Bản SQL có bốn role so_gdtd/admin/candidate/teacher; chưa có bốn role hội đồng của yêu cầu mới.
- Các route xuất tệp/import/template/reset password phải chịu cùng phạm vi dữ liệu với trang chính.

## Điểm cần người dùng xác nhận

1. Khóa chức năng ngoài ma trận hay giao actor cụ thể? Bao gồm quản lý kỳ, lịch/môn/điểm/phòng thi,
   cấp SBD/phát hành phiếu, xét tuyển, duyệt chấm thi, đăng ký phúc khảo, nhập học, nhật ký.
   Công bố hiện phụ thuộc các bước chuẩn bị/duyệt; không được tự bỏ điều kiện nghiệp vụ.
2. Một cán bộ có thể thuộc nhiều hội đồng hay chỉ một? Dùng lại tài khoản cũ hay cấp tài khoản riêng cho từng hội đồng?
3. Ai cấp tài khoản cán bộ tuyển sinh THCS/THPT và gán trường? Quản lý cán bộ THCS có giới hạn trong trường đó không?
4. Xử lý role admin cũ và tra cứu công khai (điểm/chỉ tiêu) như thế nào khi ma trận không liệt kê khách/admin?
5. Hội đồng ra đề hiện có nhưng bốn vai trò cố định không có vai trò ra đề. Giữ loại hội đồng này hay khóa tạo mới?

## Cách đọc kiểm kê route

Bảng dưới liệt kê mọi tệp PHP thuộc vùng HTTP, kể cả trang bọc và endpoint tải tệp.
Các kiểm tra là bằng chứng tĩnh trong trang và trang được nạp trực tiếp, không phải kết quả thử HTTP.
Các actor từ SQL là tập role có quyền tương ứng trước khi áp dụng điều kiện bổ sung trong trang/service;
không suy ra rằng tất cả actor này đều vượt qua kiểm tra chính chủ, trường hoặc hội đồng.
`require_auth` chỉ xác nhận đăng nhập; các nhánh kiểm tra role/permission tiếp theo vẫn phải được xét.
Vùng includes/data/docs/tests/database là nội bộ, bị chặn theo router/.htaccess; không phải chức năng độc lập.
views/ là các phần giao diện; cần rà đường truy cập trực tiếp khi áp dụng guard.



| Route / tệp | Kiểm tra hiện có (kể cả trang nạp) | Role tham chiếu từ SQL / điều kiện |
|---|---|---|
| [adjustments/create.php](../adjustments/create.php) | `require_permission('adjustment.submit')` | candidate, teacher |
| [adjustments/index.php](../adjustments/index.php) | `require_permission('adjustment.review')` | so_gdtd, admin |
| [adjustments/review.php](../adjustments/review.php) | `require_permission('adjustment.review')` | so_gdtd, admin |
| [admin/audit.php](../admin/audit.php) | `require_permission('admission.manage')`<br>`auth_is_admin()` | so_gdtd, admin |
| [admin/index.php](../admin/index.php) | `require_auth()`<br>`auth_is_admin()`<br>`auth_has_permission($step['permission'])` | so_gdtd, admin |
| [admission/calculate.php](../admission/calculate.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/create.php](../admission/create.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/export.php](../admission/export.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/index.php](../admission/index.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/manage.php](../admission/manage.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/period_deadlines.php](../admission/period_deadlines.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/period_history.php](../admission/period_history.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/period_sources.php](../admission/period_sources.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/period_status.php](../admission/period_status.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/results.php](../admission/results.php) | `require_permission('admission.view')` | candidate |
| [admission/rules.php](../admission/rules.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [admission/selection_bonus.php](../admission/selection_bonus.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/selection_preview.php](../admission/selection_preview.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [admission/selection_report.php](../admission/selection_report.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admission/selection_review.php](../admission/selection_review.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [admitted/index.php](../admitted/index.php) | `require_permission('admitted.view')`<br>`auth_is_admin()` | so_gdtd, admin, teacher |
| [api/captcha.php](../api/captcha.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [appeals/assignments.php](../appeals/assignments.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [appeals/import.php](../appeals/import.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [appeals/register.php](../appeals/register.php) | `require_permission('appeal.submit')` | candidate |
| [appeals/requests.php](../appeals/requests.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [appeals/track.php](../appeals/track.php) | `require_role('candidate')` | candidate |
| [appeals/update_result.php](../appeals/update_result.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [aspirations/index.php](../aspirations/index.php) | `require_permission('aspiration.manage')` | candidate |
| [auth/change-password.php](../auth/change-password.php) | `require_auth()` | Đăng nhập hoặc kiểm tra gián tiếp |
| [auth/create_user.php](../auth/create_user.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [auth/login.php](../auth/login.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [auth/logout.php](../auth/logout.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [candidates/create.php](../candidates/create.php) | `require_permission('candidate.create')` | so_gdtd, admin |
| [candidates/delete.php](../candidates/delete.php) | `require_permission('candidate.delete')` | so_gdtd, admin |
| [candidates/edit.php](../candidates/edit.php) | `require_permission('candidate.update')` | so_gdtd, admin |
| [candidates/import.php](../candidates/import.php) | `require_permission('candidate.create')` | so_gdtd, admin |
| [candidates/index.php](../candidates/index.php) | `require_permission('candidate.manage')`<br>`auth_has_permission('candidate.create')`<br>`auth_has_permission('candidate.update')`<br>`auth_has_permission('candidate.delete')` | so_gdtd, admin |
| [candidates/portal.php](../candidates/portal.php) | `require_role('candidate')` | candidate |
| [candidates/template.php](../candidates/template.php) | `require_auth()`<br>`auth_has_permission('candidate.create')`<br>`auth_has_permission('candidate.manage')` | so_gdtd, admin |
| [councils/create.php](../councils/create.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [councils/create_appeal.php](../councils/create_appeal.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [councils/create_grading.php](../councils/create_grading.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [councils/create_invigilation.php](../councils/create_invigilation.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [councils/create_question.php](../councils/create_question.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [councils/index.php](../councils/index.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [enrollment/confirm.php](../enrollment/confirm.php) | `require_permission('enrollment.confirm')` | candidate |
| [enrollment/receipt.php](../enrollment/receipt.php) | `require_permission('enrollment.confirm')` | candidate |
| [exam/allocate.php](../exam/allocate.php) | `require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/attendance.php](../exam/attendance.php) | `require_permission('paper.manage')` | so_gdtd, admin |
| [exam/card.php](../exam/card.php) | `require_permission('exam_card.view')` | so_gdtd, admin, candidate |
| [exam/grading.php](../exam/grading.php) | `require_permission('exam.manage')`<br>`require_permission('council.manage')`<br>`require_permission('score.enter')`<br>`auth_has_permission('paper.manage')` | so_gdtd, admin |
| [exam/grading_assignments.php](../exam/grading_assignments.php) | `require_permission('exam.manage')`<br>`require_permission('council.manage')`<br>`require_permission('score.enter')`<br>`auth_has_permission('paper.manage')` | so_gdtd, admin |
| [exam/grading_review.php](../exam/grading_review.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [exam/invigilators.php](../exam/invigilators.php) | `require_permission('invigilation.assign')` | so_gdtd, admin |
| [exam/organization.php](../exam/organization.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/organization_allocate.php](../exam/organization_allocate.php) | `require_permission('exam.allocate')`<br>`require_permission('exam.manage')` | so_gdtd, admin |
| [exam/organization_invigilators.php](../exam/organization_invigilators.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/organization_number.php](../exam/organization_number.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/organization_release.php](../exam/organization_release.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/organization_roster.php](../exam/organization_roster.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/organization_schedule.php](../exam/organization_schedule.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/papers.php](../exam/papers.php) | `require_permission('paper.manage')` | so_gdtd, admin |
| [exam/room_allocation.php](../exam/room_allocation.php) | `require_permission($roomDirectoryMode==='assign'?'exam.allocate':'exam.manage')` | Đăng nhập hoặc kiểm tra gián tiếp |
| [exam/room_directory.php](../exam/room_directory.php) | `require_permission($roomDirectoryMode==='assign'?'exam.allocate':'exam.manage')` | Đăng nhập hoặc kiểm tra gián tiếp |
| [exam/rooms.php](../exam/rooms.php) | `require_permission('exam.manage')` | so_gdtd, admin |
| [exam/rooms_assign.php](../exam/rooms_assign.php) | `require_permission('exam.allocate')` | so_gdtd, admin |
| [exam/roster.php](../exam/roster.php) | `require_permission('exam.manage')` | so_gdtd, admin |
| [exam/scores.php](../exam/scores.php) | `require_permission('score.enter')` | so_gdtd, admin |
| [exam/scores_import.php](../exam/scores_import.php) | `require_permission('score.enter')` | so_gdtd, admin |
| [exam/sites.php](../exam/sites.php) | `require_permission('exam.manage')` | so_gdtd, admin |
| [index.php](../index.php) | `auth_has_role('candidate')` | candidate |
| [ket-qua.php](../ket-qua.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [publication/admission.php](../publication/admission.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [publication/exam.php](../publication/exam.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [publication/index.php](../publication/index.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [quotas/index.php](../quotas/index.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [quotas/public.php](../quotas/public.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [results/admission.php](../results/admission.php) | `require_role('candidate')` | candidate |
| [results/exam.php](../results/exam.php) | `require_role('candidate')`<br>`auth_has_permission('appeal.submit')` | candidate |
| [results/quotas.php](../results/quotas.php) | `require_permission('quota.view')` | so_gdtd, admin, teacher |
| [router.php](../router.php) | `auth_has_role('candidate')`<br>`require_auth()`<br>`require_permission('council.manage')` | candidate, so_gdtd, admin |
| [schools/create.php](../schools/create.php) | `require_permission('school.manage')` | so_gdtd |
| [schools/delete.php](../schools/delete.php) | `require_permission('school.manage')` | so_gdtd |
| [schools/edit.php](../schools/edit.php) | `require_permission('school.manage')` | so_gdtd |
| [schools/index.php](../schools/index.php) | `require_permission('school.manage')`<br>`auth_has_permission('school.manage')` | so_gdtd |
| [staff/create.php](../staff/create.php) | `require_permission('staff.create')` | so_gdtd, admin |
| [staff/delete.php](../staff/delete.php) | `require_permission('staff.delete')` | so_gdtd, admin |
| [staff/edit.php](../staff/edit.php) | `require_permission('staff.update')`<br>`auth_has_permission('staff.update')`<br>`auth_has_permission('staff.manage')` | so_gdtd, admin |
| [staff/import.php](../staff/import.php) | `require_permission('staff.create')` | so_gdtd, admin |
| [staff/index.php](../staff/index.php) | `require_permission('staff.manage')`<br>`auth_has_permission('staff.create')`<br>`auth_has_permission('staff.update')`<br>`auth_has_permission('staff.manage')`<br>`auth_has_permission('staff.delete')` | so_gdtd, admin |
| [staff/reset_password.php](../staff/reset_password.php) | `require_auth()`<br>`auth_has_permission('staff.update')`<br>`auth_has_permission('staff.manage')` | so_gdtd, admin |
| [staff/template.php](../staff/template.php) | `require_auth()`<br>`auth_has_permission('staff.create')`<br>`auth_has_permission('staff.manage')` | so_gdtd, admin |
| [statistics/index.php](../statistics/index.php) | `require_permission('statistics.view')`<br>`auth_is_admin()` | so_gdtd, admin, teacher |
| [teacher/adjustments.php](../teacher/adjustments.php) | `require_teacher_access()`<br>`auth_is_admin()`<br>`auth_teacher_level()`<br>`auth_has_role('candidate')` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, so_gdtd, admin, candidate |
| [teacher/admitted.php](../teacher/admitted.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/appeals.php](../teacher/appeals.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()`<br>`auth_has_permission('appeal.manage')` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/aspirations.php](../teacher/aspirations.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/index.php](../teacher/index.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/quotas.php](../teacher/quotas.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/scores.php](../teacher/scores.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()`<br>`auth_has_permission('score.enter')` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/statistics.php](../teacher/statistics.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [teacher/students.php](../teacher/students.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | teacher/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [views/candidate/home_dashboard.php](../views/candidate/home_dashboard.php) | `auth_has_role('candidate')` | candidate |
| [views/candidate/portal.php](../views/candidate/portal.php) | `require_role('candidate')` | candidate |
| [views/exam/allocation_tree.php](../views/exam/allocation_tree.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/guides.php](../views/home/guides.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/hero.php](../views/home/hero.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/home_scripts.php](../views/home/home_scripts.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/lookup.php](../views/home/lookup.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/schools.php](../views/home/schools.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/targets.php](../views/home/targets.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/timeline.php](../views/home/timeline.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [views/home/video.php](../views/home/video.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |

Tổng số tệp PHP vùng HTTP đã liệt kê: 114.

## Alias URL

- Router: `/`, `/index.php`, `/index.html` → index.php; `/ket-qua`, `/ket-qua.php` → ket-qua.php.
- `/login`, `/login.php`, `/auth/login`, `/auth/login.php` → auth/login.php.
- Router còn có `/auth/change-password`, `/captcha/image`, `/councils`, `/councils/index`, `/councils/create`.
- Apache có rewrite cho đăng nhập, tra cứu kết quả, CAPTCHA và trang chủ; các tệp thật được phục vụ trực tiếp. Không mặc định rằng mọi alias của PHP router đều có trong Apache.
