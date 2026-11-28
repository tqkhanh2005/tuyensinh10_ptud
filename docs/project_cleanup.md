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

ROLE_FLOW.md ghi cửa vào, phạm vi trường, quyền và service dùng chung. Giữ staff/ và các trang giáo viên, không gộp xử lý. Không thay PHP nên không có tệp cần lint lại; ba test hiện có đạt 63 kiểm tra. Bộ CSDL cô lập vẫn chưa đủ điều kiện chạy.

## Giai đoạn 4 — chú thích

Đã thêm docblock tiếng Việt cho 164 trang, mẫu giao diện và tệp nội bộ; thêm 19 chú thích nghiệp vụ cho hàm quan trọng. 164 tệp sửa qua php -l; 226 tệp vẫn giữ nguyên token thực thi sau quy đổi đường dẫn, bỏ qua chú thích/khoảng trắng. Ba test hiện có đạt 63 kiểm tra. Không chạy CSDL cô lập vì thiếu điều kiện môi trường.

## Giai đoạn 5 — bản đồ và demo

Đã tạo FR_MAP.md (38 UC, service/hàm, migration, test và FR bổ trợ), PROJECT_TREE.md, DEMO_FLOW.md, LEGACY_DATA.md; cập nhật README và liên kết phạm vi trong AGENTS. Bảng legacy liệt kê đúng dòng của 292 địa chỉ ghi rõ Cần Thơ, không tự xóa hoặc đổi địa phương.

Kiểm chứng: 38 ánh xạ trang/service/hàm/test tồn tại; 517 liên kết Markdown cục bộ hợp lệ; không đổi PHP. Ba test hiện có đạt 63 kiểm tra. Bộ CSDL cô lập vẫn chưa đủ điều kiện chạy.
