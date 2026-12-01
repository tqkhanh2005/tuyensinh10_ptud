# Đối chiếu phân quyền trước sửa — 29/11/2026

## Cập nhật chuẩn theo yêu cầu bổ sung (trước sửa mã)

Ma trận dưới đây thay thế cột chuẩn trong bản kiểm kê ban đầu phía dưới; các mô tả hiện trạng vẫn giữ để đối chiếu.

| Actor chuẩn | Chức năng và route dự kiến sử dụng |
|---|---|
| Sở GD&ĐT | schools/*; chi-tieu/index.php; hoi-dong/* (cả bốn loại); ky-thi/allocate.php; cong-bo/* (xét tuyển nằm trong công bố); thong-ke/index.php; can-bo/* toàn hệ thống |
| Cán bộ tuyển sinh THCS | thi-sinh/index/create/edit/delete/import/template.php theo trường; dieu-chinh/index/review.php theo trường; can-bo/* theo trường |
| Cán bộ tuyển sinh THPT | giao-vien/admitted.php theo trường; can-bo/* theo trường |
| Học sinh | nguyen-vong/index.php; ky-thi/card.php; ket-qua/exam.php; tuyen-sinh/results.php; chi-tieu/public.php; dieu-chinh/create.php; phuc-khao/track.php; phuc-khao/register.php; nhap-hoc/confirm.php và receipt.php |
| Chủ tịch HĐ coi thi | ky-thi/rooms_assign.php, room_allocation.php; ky-thi/invigilators.php; phạm vi hội đồng |
| Cán bộ nhập phách | ky-thi/papers.php và attendance.php; phạm vi hội đồng chấm thi |
| Cán bộ nhập điểm | ky-thi/scores.php và scores_import.php; phạm vi hội đồng chấm thi |
| HĐ chấm phúc khảo | phuc-khao/update_result.php và import.php; phạm vi hội đồng phúc khảo |
| Tất cả tám actor | tai-khoan/login.php, change-password.php, logout.php; dashboard theo role |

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
| Thống kê | statistics.view; Sở/quan-tri/teacher; cổng giáo viên có báo cáo riêng | Sở GD | Bỏ quyền thống kê của actor khác |
| Quản lý thí sinh | candidate.*; Sở/admin; teacher có cổng đọc riêng | Cán bộ tuyển sinh THCS | Chuyển quyền CRUD/import; lọc trường ở cả đọc và ghi |
| Quản lý cán bộ giáo viên | staff.*; Sở/admin | Cán bộ tuyển sinh THCS | Chuyển quyền, xác nhận phạm vi cán bộ thuộc trường |
| Duyệt chỉnh sửa | adjustment.review; Sở/admin | Cán bộ tuyển sinh THCS | Lọc hồ sơ theo trường; bỏ nhánh bypass Sở |
| Danh sách trúng tuyển | admitted.view; Sở/quan-tri/teacher; toàn kỳ và theo trường | Cán bộ tuyển sinh THPT | Chỉ dữ liệu trường phụ trách, gồm xuất tệp |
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
- ky-thi/organization.php gom nhiều POST action; không thể chỉ ẩn menu hoặc đổi quyền của trang bọc.
- council_create() chỉ ghi hoi-dong/council_subjects/council_members; chưa cấp tài khoản hoặc user_roles.
- council_validate_members() kiểm tra trùng staff trong một yêu cầu, nhưng vai trò của hội đồng ngoài loại question chưa dùng danh sách cố định.
- auth_landing_url() chỉ phân biệt Sở/admin và giáo viên; còn lại về trang chủ.
- Bản SQL có bốn role so_gdtd/quan-tri/candidate/teacher; chưa có bốn role hội đồng của yêu cầu mới.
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
| [dieu-chinh/create.php](../dieu-chinh/create.php) | `require_permission('adjustment.submit')` | candidate, teacher |
| [dieu-chinh/index.php](../dieu-chinh/index.php) | `require_permission('adjustment.review')` | so_gdtd, admin |
| [dieu-chinh/review.php](../dieu-chinh/review.php) | `require_permission('adjustment.review')` | so_gdtd, admin |
| [quan-tri/audit.php](../quan-tri/audit.php) | `require_permission('admission.manage')`<br>`auth_is_admin()` | so_gdtd, admin |
| [quan-tri/index.php](../quan-tri/index.php) | `require_auth()`<br>`auth_is_admin()`<br>`auth_has_permission($step['permission'])` | so_gdtd, admin |
| [tuyen-sinh/calculate.php](../tuyen-sinh/calculate.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/create.php](../tuyen-sinh/create.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/export.php](../tuyen-sinh/export.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/index.php](../tuyen-sinh/index.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/manage.php](../tuyen-sinh/manage.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/period_deadlines.php](../tuyen-sinh/period_deadlines.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/period_history.php](../tuyen-sinh/period_history.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/period_sources.php](../tuyen-sinh/period_sources.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/period_status.php](../tuyen-sinh/period_status.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/results.php](../tuyen-sinh/results.php) | `require_permission('admission.view')` | candidate |
| [tuyen-sinh/rules.php](../tuyen-sinh/rules.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [tuyen-sinh/selection_bonus.php](../tuyen-sinh/selection_bonus.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/selection_preview.php](../tuyen-sinh/selection_preview.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [tuyen-sinh/selection_report.php](../tuyen-sinh/selection_report.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [tuyen-sinh/selection_review.php](../tuyen-sinh/selection_review.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [trung-tuyen/index.php](../trung-tuyen/index.php) | `require_permission('admitted.view')`<br>`auth_is_admin()` | so_gdtd, admin, teacher |
| [api/captcha.php](../api/captcha.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [phuc-khao/assignments.php](../phuc-khao/assignments.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [phuc-khao/import.php](../phuc-khao/import.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [phuc-khao/register.php](../phuc-khao/register.php) | `require_permission('appeal.submit')` | candidate |
| [phuc-khao/requests.php](../phuc-khao/requests.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [phuc-khao/track.php](../phuc-khao/track.php) | `require_role('candidate')` | candidate |
| [phuc-khao/update_result.php](../phuc-khao/update_result.php) | `require_auth()`<br>`auth_has_permission('appeal.manage')`<br>`require_teacher_access()`<br>`require_permission('council.manage')`<br>`auth_has_permission('council.manage')` | so_gdtd, admin, giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass |
| [nguyen-vong/index.php](../nguyen-vong/index.php) | `require_permission('aspiration.manage')` | candidate |
| [tai-khoan/change-password.php](../tai-khoan/change-password.php) | `require_auth()` | Đăng nhập hoặc kiểm tra gián tiếp |
| [tai-khoan/create_user.php](../tai-khoan/create_user.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [tai-khoan/login.php](../tai-khoan/login.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [tai-khoan/logout.php](../tai-khoan/logout.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [thi-sinh/create.php](../thi-sinh/create.php) | `require_permission('candidate.create')` | so_gdtd, admin |
| [thi-sinh/delete.php](../thi-sinh/delete.php) | `require_permission('candidate.delete')` | so_gdtd, admin |
| [thi-sinh/edit.php](../thi-sinh/edit.php) | `require_permission('candidate.update')` | so_gdtd, admin |
| [thi-sinh/import.php](../thi-sinh/import.php) | `require_permission('candidate.create')` | so_gdtd, admin |
| [thi-sinh/index.php](../thi-sinh/index.php) | `require_permission('candidate.manage')`<br>`auth_has_permission('candidate.create')`<br>`auth_has_permission('candidate.update')`<br>`auth_has_permission('candidate.delete')` | so_gdtd, admin |
| [thi-sinh/portal.php](../thi-sinh/portal.php) | `require_role('candidate')` | candidate |
| [thi-sinh/template.php](../thi-sinh/template.php) | `require_auth()`<br>`auth_has_permission('candidate.create')`<br>`auth_has_permission('candidate.manage')` | so_gdtd, admin |
| [hoi-dong/create.php](../hoi-dong/create.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [hoi-dong/create_appeal.php](../hoi-dong/create_appeal.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [hoi-dong/create_grading.php](../hoi-dong/create_grading.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [hoi-dong/create_invigilation.php](../hoi-dong/create_invigilation.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [hoi-dong/create_question.php](../hoi-dong/create_question.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [hoi-dong/index.php](../hoi-dong/index.php) | `require_permission('council.manage')` | so_gdtd, admin |
| [nhap-hoc/confirm.php](../nhap-hoc/confirm.php) | `require_permission('enrollment.confirm')` | candidate |
| [nhap-hoc/receipt.php](../nhap-hoc/receipt.php) | `require_permission('enrollment.confirm')` | candidate |
| [ky-thi/allocate.php](../ky-thi/allocate.php) | `require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/attendance.php](../ky-thi/attendance.php) | `require_permission('paper.manage')` | so_gdtd, admin |
| [ky-thi/card.php](../ky-thi/card.php) | `require_permission('exam_card.view')` | so_gdtd, admin, candidate |
| [ky-thi/grading.php](../ky-thi/grading.php) | `require_permission('exam.manage')`<br>`require_permission('council.manage')`<br>`require_permission('score.enter')`<br>`auth_has_permission('paper.manage')` | so_gdtd, admin |
| [ky-thi/grading_assignments.php](../ky-thi/grading_assignments.php) | `require_permission('exam.manage')`<br>`require_permission('council.manage')`<br>`require_permission('score.enter')`<br>`auth_has_permission('paper.manage')` | so_gdtd, admin |
| [ky-thi/grading_review.php](../ky-thi/grading_review.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [ky-thi/invigilators.php](../ky-thi/invigilators.php) | `require_permission('invigilation.assign')` | so_gdtd, admin |
| [ky-thi/organization.php](../ky-thi/organization.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/organization_allocate.php](../ky-thi/organization_allocate.php) | `require_permission('exam.allocate')`<br>`require_permission('exam.manage')` | so_gdtd, admin |
| [ky-thi/organization_invigilators.php](../ky-thi/organization_invigilators.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/organization_number.php](../ky-thi/organization_number.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/organization_release.php](../ky-thi/organization_release.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/organization_roster.php](../ky-thi/organization_roster.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/organization_schedule.php](../ky-thi/organization_schedule.php) | `require_permission('exam.manage')`<br>`require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/papers.php](../ky-thi/papers.php) | `require_permission('paper.manage')` | so_gdtd, admin |
| [ky-thi/room_allocation.php](../ky-thi/room_allocation.php) | `require_permission($roomDirectoryMode==='assign'?'exam.allocate':'exam.manage')` | Đăng nhập hoặc kiểm tra gián tiếp |
| [ky-thi/room_directory.php](../ky-thi/room_directory.php) | `require_permission($roomDirectoryMode==='assign'?'exam.allocate':'exam.manage')` | Đăng nhập hoặc kiểm tra gián tiếp |
| [ky-thi/rooms.php](../ky-thi/rooms.php) | `require_permission('exam.manage')` | so_gdtd, admin |
| [ky-thi/rooms_assign.php](../ky-thi/rooms_assign.php) | `require_permission('exam.allocate')` | so_gdtd, admin |
| [ky-thi/roster.php](../ky-thi/roster.php) | `require_permission('exam.manage')` | so_gdtd, admin |
| [ky-thi/scores.php](../ky-thi/scores.php) | `require_permission('score.enter')` | so_gdtd, admin |
| [ky-thi/scores_import.php](../ky-thi/scores_import.php) | `require_permission('score.enter')` | so_gdtd, admin |
| [ky-thi/sites.php](../ky-thi/sites.php) | `require_permission('exam.manage')` | so_gdtd, admin |
| [index.php](../index.php) | `auth_has_role('candidate')` | candidate |
| [ket-qua.php](../ket-qua.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [cong-bo/admission.php](../cong-bo/admission.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [cong-bo/exam.php](../cong-bo/exam.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [cong-bo/index.php](../cong-bo/index.php) | `require_permission('publication.manage')` | so_gdtd, admin |
| [chi-tieu/index.php](../chi-tieu/index.php) | `require_permission('admission.manage')` | so_gdtd, admin |
| [chi-tieu/public.php](../chi-tieu/public.php) | Không thấy guard trực tiếp; kiểm tra nội dung/redirect bên dưới | Công khai / wrapper / thành phần; không suy ra được role từ guard |
| [ket-qua/admission.php](../ket-qua/admission.php) | `require_role('candidate')` | candidate |
| [ket-qua/exam.php](../ket-qua/exam.php) | `require_role('candidate')`<br>`auth_has_permission('appeal.submit')` | candidate |
| [ket-qua/quotas.php](../ket-qua/quotas.php) | `require_permission('quota.view')` | so_gdtd, admin, teacher |
| [router.php](../router.php) | `auth_has_role('candidate')`<br>`require_auth()`<br>`require_permission('council.manage')` | candidate, so_gdtd, admin |
| [truong/them-truong.php](../truong/them-truong.php) | `require_permission('school.manage')` | so_gdtd |
| [truong/xoa-truong.php](../truong/xoa-truong.php) | `require_permission('school.manage')` | so_gdtd |
| [truong/sua-truong.php](../truong/sua-truong.php) | `require_permission('school.manage')` | so_gdtd |
| [truong/danh-sach.php](../truong/danh-sach.php) | `require_permission('school.manage')`<br>`auth_has_permission('school.manage')` | so_gdtd |
| [can-bo/create.php](../can-bo/create.php) | `require_permission('staff.create')` | so_gdtd, admin |
| [can-bo/delete.php](../can-bo/delete.php) | `require_permission('staff.delete')` | so_gdtd, admin |
| [can-bo/edit.php](../can-bo/edit.php) | `require_permission('staff.update')`<br>`auth_has_permission('staff.update')`<br>`auth_has_permission('staff.manage')` | so_gdtd, admin |
| [can-bo/import.php](../can-bo/import.php) | `require_permission('staff.create')` | so_gdtd, admin |
| [can-bo/index.php](../can-bo/index.php) | `require_permission('staff.manage')`<br>`auth_has_permission('staff.create')`<br>`auth_has_permission('staff.update')`<br>`auth_has_permission('staff.manage')`<br>`auth_has_permission('staff.delete')` | so_gdtd, admin |
| [can-bo/reset_password.php](../can-bo/reset_password.php) | `require_auth()`<br>`auth_has_permission('staff.update')`<br>`auth_has_permission('staff.manage')` | so_gdtd, admin |
| [can-bo/template.php](../can-bo/template.php) | `require_auth()`<br>`auth_has_permission('staff.create')`<br>`auth_has_permission('staff.manage')` | so_gdtd, admin |
| [thong-ke/index.php](../thong-ke/index.php) | `require_permission('statistics.view')`<br>`auth_is_admin()` | so_gdtd, admin, teacher |
| [giao-vien/adjustments.php](../giao-vien/adjustments.php) | `require_teacher_access()`<br>`auth_is_admin()`<br>`auth_teacher_level()`<br>`auth_has_role('candidate')` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, so_gdtd, admin, candidate |
| [giao-vien/admitted.php](../giao-vien/admitted.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/appeals.php](../giao-vien/appeals.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()`<br>`auth_has_permission('appeal.manage')` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/aspirations.php](../giao-vien/aspirations.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/index.php](../giao-vien/index.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/quotas.php](../giao-vien/quotas.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/scores.php](../giao-vien/scores.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()`<br>`auth_has_permission('score.enter')` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/statistics.php](../giao-vien/statistics.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
| [giao-vien/students.php](../giao-vien/students.php) | `require_teacher_access()`<br>`auth_has_role('candidate')`<br>`auth_is_admin()`<br>`auth_teacher_level()` | giao-vien/teacher_thcs/teacher_thpt/staff có trường, Sở/admin bypass, candidate, so_gdtd, admin |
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
- `/login`, `/login.php`, `/tai-khoan/login`, `/tai-khoan/login.php` → tai-khoan/login.php.
- Router còn có `/tai-khoan/change-password`, `/captcha/image`, `/councils`, `/hoi-dong/index`, `/hoi-dong/create`.
- Apache có rewrite cho đăng nhập, tra cứu kết quả, CAPTCHA và trang chủ; các tệp thật được phục vụ trực tiếp. Không mặc định rằng mọi alias của PHP router đều có trong Apache.
