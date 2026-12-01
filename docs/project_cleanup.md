# Nhật ký sắp xếp dự án

## Phạm vi

Chỉ di chuyển tệp, cập nhật đường dẫn, chú thích và tài liệu. Giữ URL công khai,
logic nghiệp vụ, dữ liệu CSDL và migration 001–019. Dữ liệu mới thuộc TP.HCM.

## Giai đoạn 1 — dọn tệp

- Commit `55cbee9` ghi nhận 40 tệp tài liệu/đầu ra đã được người dùng xóa và xác nhận giữ việc xóa.
- Đổi keyword `cantho` thành `tphcm` trong package.json; giữ Node launcher và test trình duyệt.
- Giữ `data/timeline.php`, `data/quotas.php`: còn tham chiếu trong prompt lịch sử ở `.source/`.
  Chưa đạt điều kiện không còn tham chiếu mà người dùng đặt ra; không sửa nguồn lịch sử để ép đủ điều kiện xóa.
- Giữ `public/tuyensinh/`: thực tế chứa `dondangkyduthi10.pdf`, không phải thư mục rỗng.
- Giữ kiểm tra chặn URL outputs trong test và hai chính sách chặn truy cập.
- Hai CSV hiện có tại `data/import/` khớp nội dung bản Git cũ sau chuẩn hóa LF/CRLF;
  không khớp byte. XLSX tương ứng vẫn ở `data/import/`.

## Những mục chỉ đề xuất, chưa thực hiện

- `.source/`: chuyển ra kho bàn giao riêng ngoài repo khi có quyết định cho chính các tệp này.
- Hai danh mục `data/schools_thcs.php`, `data/schools_thpt.php` là dữ liệu tham khảo Cần Thơ,
  không phải danh mục TP.HCM. Ứng dụng dùng `data/schools.php` → `data/schools_hcm.php`.
- `import_school_setup.php`: chỉ test import gọi; có thể chuyển sang tests/support trong đợt riêng.
- Không gộp trang giáo viên với trang quản trị dù giao diện gần giống nhau.
- Không tách thêm logic trong trang, không đổi cơ chế xóa trường, không sửa quy tắc xét tuyển.

## Kiểm chứng

Trước thay đổi: 226/226 tệp PHP qua kiểm tra cú pháp với PHP 8.0.30.
Kết quả từng giai đoạn được ghi tiếp khi hoàn thành. Kiểm tra cú pháp không thay thế
kiểm thử nghiệp vụ hoặc chứng nhận tương thích đầy đủ với phiên bản PHP.

Runner CSDL cô lập cần backup kèm metadata đã xác minh và thư mục báo cáo ngoài web root.
Runner hiện gọi MySQL ở C:/xampp trong khi máy làm việc có D:/xampp; chưa thay hành vi runner.

Giai đoạn 1: không đổi PHP; test hiện có đạt 38 xét tuyển + 15 công bố điểm + 10 ranh giới phúc khảo (63 kiểm tra). Không chạy bộ CSDL cô lập vì thiếu điều kiện nêu trên.

## Giai đoạn 2 — nhóm includes theo nghiệp vụ

Đã chuyển 49 tệp; xem FILE_MOVES.md. Cập nhật caller PHP, router, test và chú thích SQL. Sửa độ sâu thư mục gốc của config/handover và đường dẫn JSON/SQL. Không tạo thư mục nội bộ mới ở cấp gốc; includes vẫn bị chặn ở cả hai chính sách.

Kiểm chứng: 226 PHP lint đạt; 632 tham chiếu tài nguyên tĩnh được đối chiếu; 226 tệp PHP có token thực thi giống trước khi đổi đường dẫn (bỏ qua chú thích/khoảng trắng, quy đổi đường dẫn ngược). Đã sửa ba chỗ ghép đường dẫn động bị mất dấu / trong quá trình di chuyển và kiểm tra lại. Ba test hiện có đạt 63 kiểm tra. Bộ CSDL cô lập chưa chạy vì điều kiện môi trường đã nêu.

## Giai đoạn 3 — vai trò

ROLE_FLOW.md ghi cửa vào, phạm vi trường, quyền và service dùng chung. Giữ can-bo/ và các trang giáo viên, không gộp xử lý. Không thay PHP nên không có tệp cần lint lại; ba test hiện có đạt 63 kiểm tra. Bộ CSDL cô lập vẫn chưa đủ điều kiện chạy.

## Giai đoạn 4 — chú thích

Đã thêm docblock tiếng Việt cho 164 trang, mẫu giao diện và tệp nội bộ; thêm 19 chú thích nghiệp vụ cho hàm quan trọng. 164 tệp sửa qua php -l; 226 tệp vẫn giữ nguyên token thực thi sau quy đổi đường dẫn, bỏ qua chú thích/khoảng trắng. Ba test hiện có đạt 63 kiểm tra. Không chạy CSDL cô lập vì thiếu điều kiện môi trường.

## Giai đoạn 5 — bản đồ và demo

Đã tạo FR_MAP.md (38 UC, service/hàm, migration, test và FR bổ trợ), PROJECT_TREE.md, DEMO_FLOW.md, LEGACY_DATA.md; cập nhật README và liên kết phạm vi trong AGENTS. Bảng legacy liệt kê đúng dòng của 292 địa chỉ ghi rõ Cần Thơ, không tự xóa hoặc đổi địa phương.

Kiểm chứng: 38 ánh xạ trang/service/hàm/test tồn tại; 517 liên kết Markdown cục bộ hợp lệ; không đổi PHP. Ba test hiện có đạt 63 kiểm tra. Bộ CSDL cô lập vẫn chưa đủ điều kiện chạy.

## Giai đoạn 6 — chỉ mục test và tài liệu

Đã thêm tests/README.md, nhóm các suite theo nghiệp vụ và đưa bảng 16 tên cũ → tên mới
đề xuất. Giữ các tên test thực tế vì runner ghép tên động, một số suite có phụ thuộc lẫn nhau
và bộ CSDL chưa chạy được để kiểm chứng di chuyển. Đây là phần chỉ đề xuất theo yêu cầu gốc.
Các tài liệu Batch J đã xóa trước đó; phân tích chồng lặp và cách đọc lịch sử ở LEGACY_DATA.md.

Đã rà lại liên kết và tiếng Việt, sửa mã hóa README/FILE_MOVES và đối chiếu test cán bộ
UC05–07 với batchF_runtime.php (batchI_runtime.php kiểm tra UC03).

Kiểm chứng cuối: 226 tệp PHP qua php -l; 63 kiểm tra nghiệp vụ hiện có đạt;
226 tệp giữ nguyên token thực thi sau quy đổi đường dẫn và bỏ qua chú thích/khoảng trắng;
632 tham chiếu tài nguyên tĩnh hợp lệ; 555 liên kết Markdown cục bộ hợp lệ.
11 kiểm tra HTTP đạt: trang đăng nhập, chuyển hướng khách chưa đăng nhập, chặn các vùng
nội bộ gồm includes mới, data, docs, tests, outputs, .source. Kiểm tra dùng PHP built-in server,
không thay thế kiểm thử Apache/.htaccess hoặc các trang sau đăng nhập.

Lần HTTP đầu gặp quyền ghi thư mục phiên mặc định D:/xampp/tmp của môi trường sandbox.
Đã chạy lại với thư mục phiên tạm riêng ngoài web bằng tham số PHP, không sửa cấu hình ứng dụng;
lần chạy cuối không có warning trong phản hồi hoặc log máy chủ. Máy chủ thử đã dừng.

## Tổng hợp kiểm tra theo giai đoạn

| Giai đoạn | PHP lint | Test hiện có không ghi CSDL | Kiểm tra khác |
|---|---|---|---|
| Trước thay đổi | 226 đạt | Chưa áp dụng | Git sạch sau 55cbee9 |
| 1 | Không sửa PHP | 63 đạt | Rà tham chiếu; giữ mục không đủ điều kiện xóa |
| 2 | 226 đạt | 63 đạt | 632 tham chiếu; 226 tệp tương đương token sau quy đổi đường dẫn |
| 3 | Không sửa PHP | 63 đạt | Tài liệu phạm vi vai trò |
| 4 | 164 tệp sửa đạt | 63 đạt | Chỉ chú thích, token thực thi không đổi |
| 5 | Không sửa PHP | 63 đạt | 38 ánh xạ; 517 liên kết ở thời điểm giai đoạn 5 |
| 6 / cuối | 226 đạt | 63 đạt | 555 liên kết; 11 HTTP; kiểm lại token và đường dẫn |

63 là số kiểm tra của cùng ba test được chạy lại, không cộng thành số yêu cầu độc lập qua các giai đoạn.
Bộ CSDL cô lập và test Playwright chưa chạy; không ghi PASS cho các phần này.

## Giới hạn và phần giữ lại

### Bổ sung theo yêu cầu bỏ tệp đăng nhập trùng

Đã bỏ `login.php` ở gốc vì chỉ nạp `tai-khoan/login.php`. Router đã hỗ trợ URL cũ;
bổ sung ánh xạ `/login.php` trong .htaccess, dùng rewrite nội bộ để giữ phương thức POST.
Giữ `ket-qua.php`: trang tra cứu công khai bằng SBD/CCCD và CAPTCHA, có liên kết từ trang chủ,
navbar, footer và các test HTTP; khác với trang kết quả của thí sinh đã đăng nhập.

Kiểm tra bổ sung: 10 GET/POST trên bốn URL đăng nhập và `/ket-qua.php` đạt với PHP built-in
server; POST không có thông tin đăng nhập nên không ghi CSDL. Ba tệp router/trang liên quan
qua php -l; ba test hiện có vẫn đạt 63 kiểm tra. Chưa kiểm tra rewrite bằng Apache thực tế.

- Không có bằng chứng mới cho toàn bộ quy trình CSDL hoặc giao diện sau đăng nhập. Cần PHP phù hợp,
  MySQL theo môi trường runner, backup đã xác minh và dữ liệu demo riêng để hoàn tất nghiệm thu đó.
- Dữ liệu Cần Thơ cũ, nguồn .source và PDF trong public/tuyensinh vẫn giữ vì các ràng buộc xóa/đề xuất.
  Không dùng chúng làm dữ liệu TP.HCM; xem LEGACY_DATA.md để có danh sách dòng cụ thể.
- Không khôi phục tài liệu cũ đã được xác nhận xóa. Tài liệu mới mô tả mã hiện tại, không tuyên bố
  đã nghiệm thu các khoảng trống nghiệp vụ trong quyết định Batch J.
- Chưa tách logic còn trong trang hoặc gộp trang giáo viên. Không thay quyền, URL, CSDL hoặc thuật toán.
- Không đổi tên test batch; bảng tên mới là kế hoạch có điều kiện, không phải manifest đã di chuyển.
- Danh sách tệp cũ → mới và 40 tệp đã xóa ở FILE_MOVES.md. Tour code 5 phút nằm cuối DEMO_FLOW.md.
