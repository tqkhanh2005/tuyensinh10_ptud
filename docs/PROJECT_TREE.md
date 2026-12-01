# Cây dự án và phạm vi

Đồ án PHP/MySQL tuyển sinh lớp 10 thường THPT công lập tại TP.HCM. Mỗi trang là một
tệp PHP; các thư mục chức năng dùng tên tiếng Việt không dấu. Dữ liệu mô phỏng không phải kết quả tuyển sinh chính thức.
Cần Thơ chỉ là tham khảo thiết kế; không đổi nhãn lịch, chỉ tiêu, kết quả hay danh mục trường
Cần Thơ thành TP.HCM. Khi chưa có dữ liệu TP.HCM phù hợp hoặc chưa công bố, giữ trạng thái trống.

```text
/
├── index.php, ket-qua.php       Cổng thông tin và đầu mối tra cứu
├── router.php, .htaccess        Định tuyến máy chủ PHP/Apache và chặn mã nội bộ
├── tai-khoan/, api/                 Đăng nhập, đổi mật khẩu, đăng xuất và CAPTCHA
├── quan-tri/                      Bảng điều hành và nhật ký cho người có quyền
├── giao-vien/                    Giao diện giáo viên, giới hạn theo trường phụ trách
├── can-bo/                      Quản lý cán bộ, giáo viên; không phải cổng vai trò staff
├── truong/                    Thêm, sửa, xóa và tra cứu danh mục trường
├── thi-sinh/                 Hồ sơ, nhập danh sách và cổng thí sinh
├── dieu-chinh/                Gửi, xem, duyệt đề nghị điều chỉnh hồ sơ
├── nguyen-vong/                Đăng ký nguyện vọng của thí sinh
├── tuyen-sinh/                  Kế hoạch kỳ, quy tắc, xét tuyển và kết quả
├── chi-tieu/                     Thiết lập và xem chỉ tiêu được công bố
├── hoi-dong/                   Thành lập các loại hội đồng thi
├── ky-thi/                       Điểm/phòng thi, phân bố, phách, điểm và phiếu dự thi
├── phuc-khao/                    Đơn, phân công và kết quả phúc khảo
├── cong-bo/                Thao tác công bố điểm và kết quả tuyển sinh
├── ket-qua/                    Trang đọc thông tin được công bố
├── nhap-hoc/                 Xác nhận nhập học và biên nhận chính chủ
├── trung-tuyen/                   Theo dõi danh sách trúng tuyển và nhập học
├── thong-ke/                 Thống kê theo quyền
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

Database mới dùng tên bảng/cột tiếng Việt. Xem [DATABASE_COMPATIBILITY.md](DATABASE_COMPATIBILITY.md)
và `includes/core/database_schema_map.php` để đối chiếu với tên SQL trong source.

Các nhóm `tuyen-sinh`, `phuc-khao`, `thi-sinh`, `hoi-dong`, `nhap-hoc`, `ky-thi`,
`cong-bo`, `truong`, `can-bo` chứa trang giao diện ở cấp ngoài và mã nghiệp vụ
trong thư mục con `services/`. Ví dụ:

```text
truong/
├── danh-sach.php, them-truong.php, sua-truong.php, xoa-truong.php
└── services/
    ├── xu-ly-truong-tuyen-sinh.php
    ├── xu-ly-them-truong.php
    ├── xu-ly-sua-truong.php
    └── thiet-lap-truong-tphcm.php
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

Trang đăng nhập duy nhất là `tai-khoan/login.php`. Tệp `login.php` ở gốc đã được bỏ theo yêu cầu
tiếp theo; URL `/login` và `/login.php` vẫn được router/Apache ánh xạ nội bộ tới trang đăng nhập,
giữ cả phương thức POST và tham số. `ket-qua.php` là trang tra cứu công khai riêng, vẫn được giữ.

## Phạm vi chưa mở rộng

Không bổ sung tuyển sinh chuyên/tích hợp/tuyển thẳng, soạn đề, thi trực tuyến, thanh toán,
SMS/email hoặc kết nối dữ liệu ngành. Không thay thuật toán, phân quyền, quy trình xóa trường
hay cơ chế công bố. Giới hạn hiện thực được ghi tại [FR_MAP.md](FR_MAP.md).
