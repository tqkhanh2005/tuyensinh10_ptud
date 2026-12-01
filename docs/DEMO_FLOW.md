# Luồng demo theo nhóm nghiệp vụ

Thực hiện thao tác ghi trên CSDL demo riêng đã chuẩn bị. Không tự chạy fixture lên CSDL
đang dùng. Đăng nhập bằng tài khoản được bàn giao, không ghi mật khẩu vào tài liệu này.
Nếu thiếu kỳ, phân công, điểm hoặc kết quả, trình bày trạng thái trống và điều kiện cần có;
không lấy lịch/chỉ tiêu/kết quả Cần Thơ để lấp dữ liệu TP.HCM.

## Tài khoản — UC29, UC30, UC12

1. Mở `tai-khoan/login.php`, nhập thông tin và CAPTCHA bằng tài khoản demo.
2. Mở `tai-khoan/change-password.php`, dùng biểu mẫu đổi mật khẩu nếu kịch bản có yêu cầu.
3. Chọn đăng xuất; đối chiếu `includes/core/auth.php`: auth_login, auth_logout. Xử lý đổi mật khẩu còn trong trang.

## Trường và cán bộ — UC05–11, UC17–19

1. Đăng nhập tài khoản Sở có quyền tương ứng; mở `truong/danh-sach.php`.
2. Mở `truong/them-truong.php`, nhập trường TP.HCM dùng cho demo, xem lỗi kiểm tra hoặc chọn “Lưu tất cả”.
3. Mở `can-bo/create.php`, nhập hồ sơ cán bộ và liên kết trường theo biểu mẫu; đối chiếu `can-bo/services/staff_service.php`.
4. Mở `hoi-dong/create.php`, chọn kỳ, loại, môn/thành viên phù hợp rồi gửi biểu mẫu; dữ liệu ở các bảng hoi-dong/council_members/council_subjects.
5. Nếu trình bày sửa/xóa trường, giải thích UC19 còn xóa vật lý và FK; không gọi đó là luồng ngừng dùng có bảo toàn mọi lịch sử.

## Hồ sơ, điều chỉnh và nguyện vọng — UC13–15, UC31–33

1. Người có quyền quản lý mở `thi-sinh/index.php`; thêm/sửa bằng các trang tương ứng trên dữ liệu demo.
2. Giáo viên THCS mở `giao-vien/students.php`, kiểm tra chỉ thấy học sinh trường phụ trách.
3. Mở `giao-vien/adjustments.php`, chọn học sinh, nhập thông tin đề nghị và gửi.
4. Tài khoản có `adjustment.review` mở `dieu-chinh/index.php`, đối chiếu trước/sau và duyệt hoặc từ chối; xem adjustment_review trong `thi-sinh/services/candidate_service.php`.
5. Thí sinh mở `nguyen-vong/index.php`, chọn kỳ, sắp thứ tự trường và lưu; aspiration_save ghi bảng aspirations sau kiểm tra điều kiện.

## Kế hoạch kỳ và chỉ tiêu — FR kế hoạch, UC20, UC35

1. Người có `admission.manage` mở `tuyen-sinh/create.php`, nhập kế hoạch mô phỏng và chọn “Lưu bản nháp”.
2. Mở `tuyen-sinh/manage.php`, kiểm tra thời hạn, nguồn và cấu hình theo biểu mẫu; xem period_configuration_save.
3. Mở `chi-tieu/index.php`, chọn đúng kỳ, nhập và lưu chỉ tiêu; xem quota_save_all trong `truong/services/xu-ly-truong-tuyen-sinh.php`.
4. Thực hiện công bố theo điều kiện của kỳ/chỉ tiêu, rồi mở `chi-tieu/public.php`; trước công bố giữ trạng thái chưa có dữ liệu.

## Tổ chức thi — UC04, UC16, UC37–38

1. Người có quyền tổ chức thi mở `ky-thi/organization_schedule.php`, `ky-thi/sites.php`, `ky-thi/room_directory.php` để kiểm tra lịch, điểm và phòng.
2. Mở `ky-thi/allocate.php`, chọn kỳ, xem phân điểm và xác nhận theo biểu mẫu; xem save_allocations.
3. Mở `ky-thi/rooms_assign.php`, chọn điểm, xem xếp phòng và xác nhận; xem save_room_assignments.
4. Mở `ky-thi/organization_number.php`, cấp SBD và phát hành phiếu khi đủ điều kiện; phân công coi thi tại `ky-thi/organization_invigilators.php`.
5. Đăng nhập thí sinh, mở `ky-thi/card.php`; dữ liệu phiếu lấy qua exam_card_for_user và exam_organized_card trong `ky-thi/services/`.

## Chấm thi và công bố điểm — UC01, UC02, UC22, UC24

1. Người có quyền mở `ky-thi/papers.php`, chọn kỳ/phòng/môn, lập bài thi và nhập điểm danh theo biểu mẫu.
2. Xem trước phách và xác nhận lưu; đối chiếu save_codes trong `ky-thi/services/exam_service.php`.
3. Mở `ky-thi/scores.php`, nhập trực tiếp hoặc nhập tệp, kiểm tra trước khi lưu; save_scores kiểm tra lại khi ghi.
4. Rà soát tại `ky-thi/grading_review.php`, sau đó công bố ở `cong-bo/exam.php` nếu đủ điều kiện.
5. Thí sinh mở `ket-qua/exam.php`; public_exam_results chỉ trả dữ liệu trong phạm vi được công bố.

## Phúc khảo — UC03, UC27, UC28

1. Thí sinh có bài thi đã công bố mở `phuc-khao/register.php`, chọn đúng kỳ/môn, nhập lý do và gửi trong hạn.
2. Người có quyền phân công mở `phuc-khao/assignments.php`, giao cán bộ đủ điều kiện.
3. Cán bộ được phân công mở `phuc-khao/update_result.php`, nhập kết quả và lý do rồi xác nhận.
4. Thí sinh mở `phuc-khao/track.php`; đối chiếu create_appeal, complete_appeal, candidate_appeals trong `phuc-khao/services/appeal_service.php` và score_change_logs.

## Xét tuyển — UC21, UC23, UC25

1. Người có `admission.manage` mở `tuyen-sinh/calculate.php`, chọn kỳ mô phỏng đã có đủ đầu vào.
2. Xem điều kiện và kết quả xem trước; trường hợp đồng điểm tại ranh giới cần rà soát theo màn hình, không tự chọn theo mã học sinh.
3. Xác nhận lưu và duyệt theo biểu mẫu; đối chiếu selection_preview, selection_calculate và bản chụp admission_run_snapshots.
4. Người có `publication.manage` mở `cong-bo/admission.php`, công bố khi dữ liệu còn khớp lượt được duyệt.
5. Thí sinh mở `tuyen-sinh/results.php`; kết quả chưa công bố không được dùng làm kết quả công khai.

## Nhập học, danh sách và thống kê — UC26, UC34, UC36

1. Thí sinh trúng tuyển mở `nhap-hoc/confirm.php`, chọn đúng kỳ, kiểm tra hạn và xác nhận.
2. Mở `nhap-hoc/receipt.php`; enrollment_confirm_managed giữ cùng biên nhận khi gửi lặp hợp lệ.
3. Người có `admitted.view` mở `trung-tuyen/index.php`, lọc kỳ/trường/trạng thái và tải danh sách theo biểu mẫu.
4. Mở `thong-ke/index.php`; đăng nhập giáo viên và đối chiếu `giao-vien/statistics.php` để trình bày khác biệt phạm vi trường.

## Tour code 5 phút

1. `router.php` và `.htaccess`: URL đi tới trang, các vùng nội bộ bị chặn.
2. `includes/layout/admin_use_cases.php`: tìm menu theo nghiệp vụ.
3. `includes/core/auth.php` và `includes/portal/portal_helper.php`: quyền và phạm vi trường.
4. `tuyen-sinh/calculate.php` → `tuyen-sinh/services/admission_selection_service.php`: từ biểu mẫu tới nghiệp vụ.
5. `database/018_admission_selection.sql` → `tests/selection_preview_runtime.php`: nơi lưu kết quả và cách kiểm tra quy tắc.
