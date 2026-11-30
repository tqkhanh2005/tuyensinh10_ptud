# Cây dự án và phạm vi

Đồ án PHP/MySQL tuyển sinh lớp 10 thường THPT công lập tại TP.HCM. Mỗi trang là một
tệp PHP; đường dẫn trang giữ nguyên. Dữ liệu mô phỏng không phải kết quả tuyển sinh chính thức.
Cần Thơ chỉ là tham khảo thiết kế; không đổi nhãn lịch, chỉ tiêu, kết quả hay danh mục trường
Cần Thơ thành TP.HCM. Khi chưa có dữ liệu TP.HCM phù hợp hoặc chưa công bố, giữ trạng thái trống.

```text
/
├── index.php, ket-qua.php       Cổng thông tin và đầu mối tra cứu
├── router.php, .htaccess        Định tuyến máy chủ PHP/Apache và chặn mã nội bộ
├── auth/, api/                 Đăng nhập, đổi mật khẩu, đăng xuất và CAPTCHA
├── admin/                      Bảng điều hành và nhật ký cho người có quyền
├── teacher/                    Giao diện giáo viên, giới hạn theo trường phụ trách
├── staff/                      Quản lý cán bộ, giáo viên; không phải cổng vai trò staff
├── schools/                    Thêm, sửa, xóa và tra cứu danh mục trường
├── candidates/                 Hồ sơ, nhập danh sách và cổng thí sinh
├── adjustments/                Gửi, xem, duyệt đề nghị điều chỉnh hồ sơ
├── aspirations/                Đăng ký nguyện vọng của thí sinh
├── admission/                  Kế hoạch kỳ, quy tắc, xét tuyển và kết quả
├── quotas/                     Thiết lập và xem chỉ tiêu được công bố
├── councils/                   Thành lập các loại hội đồng thi
├── exam/                       Điểm/phòng thi, phân bố, phách, điểm và phiếu dự thi
├── appeals/                    Đơn, phân công và kết quả phúc khảo
├── publication/                Thao tác công bố điểm và kết quả tuyển sinh
├── results/                    Trang đọc thông tin được công bố
├── enrollment/                 Xác nhận nhập học và biên nhận chính chủ
├── admitted/                   Theo dõi danh sách trúng tuyển và nhập học
├── statistics/                 Thống kê theo quyền
├── views/                      Các phần giao diện được trang khác nạp
├── includes/                   Mã dùng chung, không truy cập trực tiếp qua HTTP
│   ├── core/                   Cấu hình, CSDL, phân quyền, xuất tệp, phân trang
│   ├── layout/                 Bố cục và menu theo quyền
│   ├── portal/                 Hồ sơ chính chủ, trường phụ trách, báo cáo giáo viên
│   └── maintenance/            Chuẩn bị dữ liệu, kiểm tra và bàn giao
├── data/                       Dữ liệu cấu hình, nội dung và nguồn tham khảo nội bộ
│   └── import/                 Hai bộ học sinh TP.HCM giả lập cùng danh mục trường
├── database/                   SQL nền, migration 001–019 và công cụ vận hành
├── tests/                      Kiểm thử hiện có; giữ tên để runner động tiếp tục hoạt động
├── docs/                       Bản đồ chức năng, demo, di chuyển và giới hạn kiểm chứng
├── public/                     CSS, JS, ảnh, thư viện và tài liệu công khai
├── .source/                    Nguồn Word/prompt lịch sử; chưa di chuyển hay chỉnh sửa
└── package.json, server.js      Lựa chọn khởi động PHP bằng Node
```

## Cách đọc

Các nhóm `admission`, `appeals`, `candidates`, `councils`, `enrollment`, `exam`,
`publication`, `schools`, `staff` chứa trang giao diện ở cấp ngoài và mã nghiệp vụ
trong thư mục con `services/`. Ví dụ:

```text
schools/
├── index.php, create.php, edit.php, delete.php
└── services/
    ├── school_admission_service.php
    ├── school_batch_service.php
    ├── school_edit_service.php
    └── hcm_school_workflow_setup.php
```

Toàn bộ `services/` bị chặn HTTP bởi `.htaccess` và router PHP. Không đặt trang công khai
trong các thư mục này. Bảng ánh xạ 27 tệp: [SERVICE_FILE_MOVES.json](SERVICE_FILE_MOVES.json).
`includes/core`, `includes/layout`, `includes/portal` và `includes/maintenance` giữ mã dùng chung.

1. [FR_MAP.md](FR_MAP.md): tìm chức năng và trang.
2. [ROLE_FLOW.md](ROLE_FLOW.md): xác định quyền và phạm vi hồ sơ/trường.
3. Mở service được trang nạp, rồi đối chiếu migration và test trong bản đồ.
4. [FILE_MOVES.md](FILE_MOVES.md): đổi đường dẫn cũ sang mới khi đọc lịch sử Git.

Các thư mục nội bộ vẫn được chặn ở `.htaccess` và `includes/core/request_path_policy.php`.
Không tạo thêm thư mục nội bộ ở cấp gốc trong đợt sắp xếp. `outputs` vẫn nằm trong danh sách chặn.

Trang đăng nhập duy nhất là `auth/login.php`. Tệp `login.php` ở gốc đã được bỏ theo yêu cầu
tiếp theo; URL `/login` và `/login.php` vẫn được router/Apache ánh xạ nội bộ tới trang đăng nhập,
giữ cả phương thức POST và tham số. `ket-qua.php` là trang tra cứu công khai riêng, vẫn được giữ.

## Phạm vi chưa mở rộng

Không bổ sung tuyển sinh chuyên/tích hợp/tuyển thẳng, soạn đề, thi trực tuyến, thanh toán,
SMS/email hoặc kết nối dữ liệu ngành. Không thay thuật toán, phân quyền, quy trình xóa trường
hay cơ chế công bố. Giới hạn hiện thực được ghi tại [FR_MAP.md](FR_MAP.md).
