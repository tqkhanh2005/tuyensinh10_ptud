<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/spreadsheet_archive.php';
$root=dirname(__DIR__);
$sample='C:/Users/dangt/.codex/attachments/24389ddb-756b-461e-b9c2-3fea58f1b9b3/Pasted text.txt';
$groups=[];$currentFunction='';$currentPre='';
foreach(file($sample,FILE_IGNORE_NEW_LINES) as $line){
    $cols=explode("\t",$line);
    if(!preg_match('/^UC(\d{2})-TC(\d{2})$/',$cols[0] ?? '',$match))continue;
    $uc=(int)$match[1];$cols=array_pad($cols,8,'');
    if($cols[1]!=='')$currentFunction=$cols[1];else $cols[1]=$currentFunction;
    if($cols[2]!=='')$currentPre=$cols[2];else $cols[2]=$currentPre;
    $cols[6]='Chưa thực thi đầu-cuối trên giao diện.';$cols[7]='Chưa chạy';
    $groups[$uc][]=$cols;
}
if(count($groups)!==38 || array_sum(array_map('count',$groups))!==76)throw new RuntimeException('Mẫu không đủ 76 ca/38 UC.');
$roles=[1=>'paper_officer',2=>'score_officer',3=>'appeal_officer',4=>'council_chair',5=>'so_gdtd hoặc giáo viên trong trường phụ trách',6=>'so_gdtd hoặc giáo viên trong trường phụ trách',7=>'so_gdtd hoặc giáo viên trong trường phụ trách',8=>'so_gdtd',9=>'so_gdtd',10=>'so_gdtd',11=>'so_gdtd',12=>'người dùng đã xác thực',13=>'teacher_thcs có quyền duyệt, đúng trường',14=>'candidate chính chủ; luồng giáo viên theo phạm vi',15=>'candidate chính chủ',16=>'candidate chính chủ',17=>'so_gdtd',18=>'so_gdtd',19=>'so_gdtd',20=>'so_gdtd',21=>'so_gdtd',22=>'so_gdtd',23=>'so_gdtd',24=>'candidate chính chủ',25=>'candidate chính chủ',26=>'candidate chính chủ',27=>'candidate chính chủ',28=>'candidate chính chủ',29=>'khách có tài khoản kiểm thử',30=>'người dùng đã xác thực',31=>'teacher_thcs đúng trường',32=>'teacher_thcs đúng trường',33=>'teacher_thcs đúng trường',34=>'teacher_thpt đúng trường',35=>'người dùng được phép theo trang công khai/cổng thí sinh',36=>'so_gdtd; giáo viên dùng trang báo cáo riêng theo trường',37=>'so_gdtd; phân điểm theo exam.allocate',38=>'council_chair đúng điểm thi; luồng tự động toàn kỳ do so_gdtd'];
$sourceMap=[];
foreach(file($root.'/docs/FR_MAP.md',FILE_IGNORE_NEW_LINES) as $line){
    if(!preg_match('/^\| UC(\d{2})\b/u',$line,$m))continue;
    preg_match_all('/\]\(([^)]+\.php)\)/',$line,$links);
    foreach($links[1] as $link){
        $path=realpath($root.'/docs/'.$link);
        if($path!==false && !str_contains(str_replace('\\','/',$path),'/tests/'))$sourceMap[(int)$m[1]][]=str_replace('\\','/',substr($path,strlen($root)+1));
    }
}
foreach([8,9,10,11] as $uc)$sourceMap[$uc][]='hoi-dong/create.php';
$sourceMap[37]=array_merge($sourceMap[37],['ky-thi/sites.php','ky-thi/services/exam_directory_import.php']);
$sourceMap[38]=array_merge($sourceMap[38],['ky-thi/rooms.php','ky-thi/services/exam_directory_import.php','ky-thi/services/exam_organization_service.php','ky-thi/organization.php']);
$sourceMap[14]=['dieu-chinh/create.php','giao-vien/adjustments.php','thi-sinh/services/candidate_service.php'];
$extraCount=0;
foreach(file(__DIR__.'/_test_cases.txt',FILE_IGNORE_NEW_LINES|FILE_SKIP_EMPTY_LINES) as $line){
    $c=explode('|',$line);if(count($c)<4)throw new RuntimeException('Dòng bổ sung sai cấu trúc: '.$line);
    $uc=(int)$c[0];$id=sprintf('UC%02d-TC%02d',$uc,count($groups[$uc])+1);
    $pre=$c[4] ?? ('Fixture riêng của UC; vai trò '.$roles[$uc].'. Chuẩn bị trạng thái nêu trong dữ liệu test; các điều kiện không được thay đổi vẫn hợp lệ.');
    $groups[$uc][]=[$id,$groups[$uc][0][1],$pre,$c[1],$c[2],$c[3],'Chưa thực thi đầu-cuối trên giao diện.','Chưa chạy'];
    $extraCount++;
}
$notes=[
 ['D01','Ca giới hạn thời gian; UC07, UC09, UC15, UC16, UC20, UC26, UC27','includes/core/testing.php mặc định bật cả ba cờ ADMISSION_BYPASS_TIME_LIMITS, ADMISSION_BYPASS_CARD_RELEASE_CHECKS, ADMISSION_BYPASS_PERIOD_PUBLICATION_CHECKS. Các ca ngoài hạn/phát hành thiếu điều kiện phải chạy thêm ở cấu hình false trên bản sao. Không thay các cờ của hệ thống hiện tại trong lần lập tài liệu này.'],
 ['D02','UC14-TC01, UC14-TC02','dieu-chinh/create.php truyền evidencePath=null và thông báo chưa hỗ trợ tải minh chứng. Giữ ca mẫu để truy vết yêu cầu, đánh dấu Blocked cho phần minh chứng; không ghi Pass/Fail thực thi giả.'],
 ['D03','UC12-TC01, UC12-TC02','tai-khoan/logout.php đăng xuất trực tiếp; các menu đã đối chiếu dùng liên kết tới endpoint. Chưa thấy bước xác nhận/hủy như mẫu. Ca hủy cần bổ sung chức năng hoặc thống nhất lại yêu cầu.'],
 ['D04','UC07-TC02','staff_deactivate kiểm tra trạng thái và phân công phụ thuộc; chưa thấy quy tắc thời gian độc lập như mẫu. Cần chốt đặc tả mốc thời gian trước khi kết luận nghiệm thu ca này.'],
 ['D05','UC09-TC02','council_create kiểm tra kỳ đóng và thời gian kết thúc không trước bắt đầu; chưa thấy hạn tuyệt đối thành lập hội đồng chấm thi như mẫu. Không coi kiểm tra thứ tự ngày là kiểm tra quá hạn.'],
 ['D06','UC10-TC02','Ràng buộc người chấm ban đầu được áp ở luồng phân công/chấm lại chính bài thi. Không thấy council_create cấm mọi người từng nằm trong hội đồng chấm thi ban đầu. Cần phân biệt thành viên hội đồng và người thực tế chấm bài.'],
 ['D07','UC38 và quyền truy cập','Trang rooms.php/rooms_assign.php dành cho council_chair; mẫu UC38 ghi cán bộ Sở. Sở dùng luồng tổ chức thi toàn kỳ. Quyền trang được đối chiếu trực tiếp role_policy.php, không chỉ dựa vào FR_MAP cũ.'],
 ['D08','UC24, UC25, UC34, UC35','Dữ liệu đã lưu chưa đồng nghĩa đã công bố. Điểm/kết quả/chỉ tiêu phải được kiểm tra trạng thái công bố và phạm vi người xem; thiếu dữ liệu TP.HCM phải có trạng thái rỗng.'],
 ['D09','UC33-TC01','candidate_deactivate chuyển hồ sơ inactive; nếu không có phụ thuộc, source còn xóa tài khoản liên kết. Đây không phải xóa cứng toàn bộ hồ sơ hoặc chỉ khóa tài khoản. Cần kiểm tra cả hai bảng.'],
 ['D10','UC21 và UC22','Điểm 0 có thể công bố nhưng làm thí sinh không đủ điều kiện xét tuyển. Thuật toán xét hiện tại loại riêng hồ sơ lỗi và xét các hồ sơ còn lại; không mặc định chặn toàn kỳ vì một hồ sơ thiếu điểm.'],
 ['D11','Các bộ test lịch sử','Nhiều bộ batch còn tham chiếu migration SQL đã bị xóa ở commit trước. Không tự import dữ liệu cũ hoặc chạy các batch ghi vào database dùng thật. Chỉ các lệnh ghi trong mục kết quả thực thi đã được chạy ở lần này.']
];
$caseNotes=[
 'UC14-TC01'=>['D02: Luồng nhập thông tin có, phần tải minh chứng chưa hiện thực; chưa chạy E2E.','Blocked'],
 'UC14-TC02'=>['D02: Không có giao diện/xử lý upload minh chứng để thực thi ca mẫu.','Blocked'],
 'UC12-TC01'=>['D03: Source đăng xuất trực tiếp; chưa thấy bước xác nhận như mẫu. Chưa chạy E2E.','Chưa chạy'],
 'UC12-TC02'=>['D03: Chưa có bước Hủy trong luồng đăng xuất đã đối chiếu.','Blocked'],
 'UC07-TC02'=>['D04: Chưa xác định quy tắc thời gian tương ứng trong service; cần chốt yêu cầu.','Chưa chạy'],
 'UC09-TC02'=>['D05: Source chưa có kiểm tra hạn tuyệt đối tương ứng; cần chốt yêu cầu.','Chưa chạy'],
 'UC10-TC02'=>['D06: Ràng buộc áp theo người chấm chính bài thi, không theo toàn hội đồng. Chưa chạy E2E.','Chưa chạy'],
 'UC38-TC01'=>['D07: Chuẩn bị đúng actor cho trang xếp phòng; đã có kiểm tra service R01 nhưng chưa chạy E2E ca mẫu.','Chưa chạy']
];
foreach($groups as &$cases)foreach($cases as &$row)if(isset($caseNotes[$row[0]])){[$row[6],$row[7]]=$caseNotes[$row[0]];}unset($cases,$row);
$total=array_sum(array_map('count',$groups));
function x(string $s): string {return htmlspecialchars($s,ENT_XML1|ENT_QUOTES,'UTF-8');}
function paragraph(string $text,string $style='',bool $break=false): string {
    $props=($style!==''?'<w:pStyle w:val="'.x($style).'"/>':'').($break?'<w:pageBreakBefore/>':'');
    $runs='';foreach(explode("\n",$text) as $i=>$line)$runs.=($i?'<w:r><w:br/></w:r>':'').'<w:r><w:t xml:space="preserve">'.x($line).'</w:t></w:r>';
    return '<w:p><w:pPr>'.$props.'</w:pPr>'.$runs.'</w:p>';
}
function table(array $headers,array $rows,array $widths): string {
    $sum=array_sum($widths);$xml='<w:tbl><w:tblPr><w:tblW w:w="'.$sum.'" w:type="dxa"/><w:tblLayout w:type="fixed"/><w:tblBorders>';
    foreach(['top','left','bottom','right','insideH','insideV'] as $side)$xml.='<w:'.$side.' w:val="single" w:sz="4" w:color="CDD6DF"/>';
    $xml.='</w:tblBorders><w:tblCellMar><w:top w:w="85" w:type="dxa"/><w:left w:w="85" w:type="dxa"/><w:bottom w:w="85" w:type="dxa"/><w:right w:w="85" w:type="dxa"/></w:tblCellMar></w:tblPr><w:tblGrid>';
    foreach($widths as $width)$xml.='<w:gridCol w:w="'.$width.'"/>';
    $xml.='</w:tblGrid>';
    foreach(array_merge([$headers],$rows) as $ri=>$cells){
        $xml.='<w:tr><w:trPr><w:cantSplit/>'.($ri===0?'<w:tblHeader/>':'').'</w:trPr>';
        foreach($cells as $ci=>$value){
            $fill=$ri===0?'193B58':($ri%2===0?'F2F6FA':'FFFFFF');
            $xml.='<w:tc><w:tcPr><w:tcW w:w="'.$widths[$ci].'" w:type="dxa"/><w:shd w:fill="'.$fill.'"/><w:vAlign w:val="top"/></w:tcPr>';
            $xml.='<w:p><w:pPr><w:spacing w:after="30" w:line="220" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="18"/><w:szCs w:val="18"/>'.($ri===0?'<w:b/><w:color w:val="FFFFFF"/>':'').'</w:rPr><w:t xml:space="preserve">'.x((string)$value).'</w:t></w:r></w:p></w:tc>';
        }
        $xml.='</w:tr>';
    }
    return $xml.'</w:tbl>'.paragraph('');
}
$body=paragraph('BỘ TRƯỜNG HỢP KIỂM THỬ','Title');
$body.=paragraph('HỆ THỐNG TUYỂN SINH LỚP 10 — TP.HCM','Subtitle');
$body.=paragraph('Mở rộng theo mẫu UC01–UC38 | Ngày lập: 06/12/2026 (Asia/Saigon)','Subtitle');
$body.=paragraph("Tổng số: $total trường hợp • 76 ca từ mẫu + $extraCount ca bổ sung\nMã nguồn đối chiếu: main — 53d8df96eac59e2dc6992193ea903c8c64b5159e\nĐịnh dạng: 8 cột đúng mẫu; tách bảng theo từng UC; tiêu đề cột lặp ở đầu trang.");
$body.=paragraph('1. Phạm vi và cách đọc','Heading1');
$body.=paragraph('Tài liệu giữ nguyên Test ID UCxx-TC01/TC02, mô tả, dữ liệu và kỳ vọng của 76 ca mẫu. Ô chức năng/điều kiện vốn để trống được điền lại để từng dòng đọc độc lập. Ca mới bắt đầu từ TC03 của từng UC. Những điểm mẫu khác source được chú thích, không âm thầm đổi yêu cầu gốc thành hành vi hiện tại.');
$body.=paragraph('Nguồn đối chiếu: mã PHP, cấu hình phân quyền/trạng thái, docs/PROJECT_TREE.md, docs/FR_MAP.md, docs/ROLE_FLOW.md và các test được nêu trong tài liệu. Mã nguồn có hiệu lực được ưu tiên khi mô tả hành vi hiện tại; bảng khác biệt là đầu việc cần thống nhất với yêu cầu. Đây là bộ ca kiểm thử mở rộng, không phải chứng nhận mọi đường đi đã được kiểm thử.');
$body.=paragraph('Kết quả thực thi lần này: 4 bộ kiểm thử PHP đạt 90 kiểm tra (27 + 15 + 10 + 38), cộng 1 bộ kiểm tra JavaScript chọn môn hội đồng. Không đồng nhất 90 kiểm tra tầng xử lý với 90 ca đầu-cuối trong bảng. Các dòng bảng chưa thao tác đầy đủ qua giao diện đều ghi Chưa chạy; Blocked là thiếu chức năng/tiền đề đã xác định qua đối chiếu mã, không phải một lần thực thi thất bại.');
$body.=paragraph('2. Chuẩn bị và quy tắc thực hiện','Heading1');
$body.=paragraph('Môi trường đã kiểm tra: Windows/XAMPP, PHP CLI 8.5.13, MariaDB 10.11.19. Đợt kiểm tra Excel chạy được khi không bật ZipArchive. Các kiểm tra database trong R01 dùng bảng TEMPORARY trong kết nối riêng để che các view; không sửa dữ liệu ứng dụng. R02/R04 tính toán trên fixture; R03 dùng PDO giả lập. Chưa thực hiện một đợt UAT thủ công đầy đủ trên trình duyệt.');
$body.=paragraph('Fixture đề nghị cho UAT: tạo bản sao CSDL riêng; kỳ K1 và K2; trường THCS/THPT kiểm thử A/B tại TP.HCM; điểm DT01/DT02; phòng P01/P02; ba môn Ngữ văn, Toán, Ngoại ngữ; học sinh A/B/C đủ điều kiện và một học sinh không đủ điều kiện. Tất cả tên, mã, địa chỉ phải là dữ liệu giả lập được gắn nhãn; không dùng kết quả/chỉ tiêu thật hoặc dữ liệu Cần Thơ thay cho TP.HCM.');
$body.=paragraph('Tài khoản: chuẩn bị đủ so_gdtd, teacher_thcs, teacher_thpt, candidate, council_chair, paper_officer, score_officer, appeal_officer; mỗi tài khoản có đúng một vai trò hoạt động. Giáo viên gắn trường; hội đồng gắn kỳ/môn/điểm. Dùng mật khẩu kiểm thử riêng, không ghi mật khẩu thật vào biên bản.');
$body.=paragraph('Trình tự cho mỗi ca: (1) phục hồi fixture ban đầu; (2) đăng nhập đúng actor; (3) chuẩn bị trạng thái và chụp số liệu trước; (4) thao tác như cột Mô tả, gửi cả POST trực tiếp đối với ca giả mạo; (5) kiểm tra thông báo, quyền và dữ liệu sau thao tác; (6) ghi kết quả, bằng chứng, thời điểm và người chạy. Mỗi biến thể ngăn cách bằng dấu chấm phẩy phải được chạy riêng trước khi đánh dấu cả dòng Pass.');
$body.=paragraph('Các ca ngoài hạn dùng T_bắt_đầu/T_kết_thúc lấy từ fixture, thử trước/đúng/sau mốc; tắt cờ bypass trên môi trường kiểm thử khi ca yêu cầu. Không thay cờ hoặc thời gian hệ thống hiện tại để chạy ca. Các ca đồng thời cần hai phiên/kết nối độc lập. Khi kỳ đã khóa phải thử cả đường giao diện và POST cũ.');
$body.=paragraph('Luồng chuẩn khi chạy tích hợp: UC29 → trường/cán bộ/hồ sơ (UC17–19, UC05–07, UC31–33) → chỉ tiêu và nguyện vọng (UC20, UC15) → điểm/hội đồng/phòng/SBD (UC37, UC08–11, UC38, UC04, UC16) → phách/điểm/công bố (UC01–02, UC22, UC24) → phúc khảo (UC27–28, UC03) → xét tuyển/công bố/nhập học (UC21, UC23, UC25–26) → báo cáo (UC34–36). Các bảng bên dưới vẫn trình bày UC01 đến UC38 đúng thứ tự mẫu.');
$body.=paragraph('3. Các khác biệt cần lưu ý so với mẫu','Heading1',true);
$body.=table(['Mã','Phạm vi','Kết quả đối chiếu mã nguồn'],$notes,[800,2500,12060]);
$body.=paragraph('4. Danh mục và số lượng trường hợp','Heading1',true);
$summary=[];foreach($groups as $uc=>$rows)$summary[]=[sprintf('UC%02d',$uc),$rows[0][1],count($rows),'TC01–TC02: mẫu; TC03 trở đi: bổ sung'];
$body.=table(['UC','Chức năng','Số ca','Nguồn ca'],$summary,[900,7000,900,6560]);
$headers=['Test ID','Chức năng','Điều kiện trước','Mô tả','Dữ liệu test','Kết quả mong muốn','Kết quả thực tế','Pass/ Fail'];
foreach($groups as $uc=>$rows){
    $body.=paragraph($rows[0][1],'Heading1',true);
    $body.=paragraph('Vai trò/phạm vi hiện tại: '.$roles[$uc].'.','Source');
    $sources=array_unique(array_merge($sourceMap[$uc] ?? [],['includes/core/role_policy.php']));
    foreach($sources as $source){if(!is_file($root.'/'.$source))throw new RuntimeException('Nguồn không tồn tại: '.$source);}
    $body.=paragraph('Mã nguồn: '.implode('; ',$sources),'Source');
    $body.=paragraph('TC01–TC02 giữ yêu cầu của mẫu. Ca bổ sung mô tả kiểm tra theo source và yêu cầu bảo toàn dữ liệu. Đọc các lưu ý D01–D11 trước khi thực thi.','Source');
    $body.=table($headers,$rows,[1100,1450,2250,2550,2150,3250,1650,960]);
}
$body.=paragraph('5. Kết quả thực thi tự động trong lần lập tài liệu','Heading1',true);
$body.=table(['Mã','Bộ kiểm thử / lệnh','Phạm vi và kết quả','Giới hạn'],[
 ['R01','php tests/exam_directory_import_runtime.php','27/27 kiểm tra đạt. XLSX/CSV, BOM/dấu phân cách, import điểm/phòng, rollback, sức chứa, khóa kỳ, SBD tự động và giữ số cũ, nhập thành viên hội đồng.','Service và fixture TEMPORARY. Không bao gồm thao tác upload HTTP, toàn bộ UI hoặc kiểm thử tranh chấp đồng thời.'],
 ['R02','php tests/exam_publication_runtime.php','15/15 kiểm tra đạt. Điều kiện dòng công bố, điểm 0/ngoài thang, bài vắng, ghép phách.','Hàm thuần; không thực hiện công bố điểm thật.'],
 ['R03','php tests/appeal_publication_guard_runtime.php','10/10 kiểm tra đạt. Chặn tra cứu/đăng ký phúc khảo trước công bố và giới hạn truy vấn trước guard.','PDO giả lập; không chứng nhận toàn bộ đăng ký/phân công/chấm phúc khảo.'],
 ['R04','php tests/selection_preview_runtime.php','38/38 kiểm tra đạt. Chỉ tiêu, vòng nguyện vọng, điểm ưu tiên/phúc khảo, loại hồ sơ lỗi, đồng điểm ranh giới.','Thuật toán trên fixture; không lưu/công bố kết quả thật.'],
 ['R05','node tests/council_subjects_frontend.cjs C:/xampp/php/php.exe','Đạt kiểm tra script: checkbox nhiều môn, select một môn, ẩn/khóa trường, mẫu đúng loại, trạng thái rỗng và escape.','Render PHP chỉ đọc + DOM giả lập; chưa kiểm tra bố cục/nhấp chuột bằng trình duyệt thật.']
],[700,4200,6500,3960]);
$body.=paragraph('Đối chiếu phạm vi: R01 hỗ trợ các ca bổ sung UC08–10, UC37–38; R02 hỗ trợ UC22; R03 hỗ trợ UC24/UC27; R04 hỗ trợ UC21; R05 hỗ trợ UC09–10. Các ca bảo mật, upload HTTP, nhập học, xác thực, thời gian và báo cáo vẫn cần chạy UAT riêng. Không chuyển tự động trạng thái toàn bộ các dòng đó sang Pass.');
$body.=paragraph('Lệnh thực thi dùng C:/xampp/php/php.exe thay cho php nếu PATH chưa cấu hình. Chạy từ thư mục gốc dự án. Bằng chứng CLI dưới đây là đầu ra quan sát được trong lần lập tài liệu, mã thoát của cả bốn lệnh là 0.');
foreach(explode("\n",str_replace("\r",'',file_get_contents(__DIR__.'/_test_evidence.txt'))) as $line)$body.=paragraph($line,'Code');
$body.=paragraph('R05: Council scripts parse; multiple/single subject selection, empty state and escaping checks passed. Exit code: 0.','Code');
$body.=paragraph('6. Ghi nhận khi thực hiện UAT','Heading1',true);
$body.=paragraph('Cách điền cột Kết quả thực tế: ghi dữ liệu/giá trị/trạng thái thực tế quan sát, không chép lại kỳ vọng. Ghi ID bằng chứng hoặc mã lỗi kèm thời điểm; nếu có nhiều biến thể phải chỉ rõ biến thể đạt/chưa đạt. Pass chỉ khi mọi kiểm tra của dòng đều đạt. Fail khi đã thực thi đủ điều kiện nhưng kết quả khác yêu cầu được thống nhất. Blocked khi thiếu chức năng/fixture/quyền/cấu hình cần thiết. Chưa chạy khi chưa thực hiện.');
$body.=table(['Mục','Thông tin cần ghi'],[
 ['Người thực hiện / ngày giờ','Điền người chạy, múi giờ Asia/Ho_Chi_Minh, phiên bản source và trình duyệt.'],
 ['Môi trường / cờ kiểm thử','Tên database bản sao; giá trị ba cờ bypass; phiên bản PHP/MariaDB; không ghi mật khẩu.'],
 ['Dữ liệu và bằng chứng','ID fixture, ảnh màn hình đã che dữ liệu riêng tư, phản hồi HTTP, số bản ghi trước/sau; không đưa dữ liệu cá nhân thật vào báo cáo.'],
 ['Xử lý lỗi','Ghi Test ID, bước tái hiện, mong muốn/thực tế, mức độ, liên kết issue và phiên bản sửa; chạy lại ca lỗi cùng các ca liên quan.'],
 ['Điều kiện nghiệm thu','Hoàn tất ca trọng yếu và quyền truy cập; xử lý D01–D11; kiểm thử với cờ nghiêm ngặt; không còn lỗi nghiêm trọng chưa giải quyết. Kết quả tự động hiện tại chưa đủ thay thế nghiệm thu này.']
],[3000,12360]);
$sect='<w:sectPr><w:headerReference w:type="default" r:id="rIdHeader"/><w:footerReference w:type="default" r:id="rIdFooter"/><w:pgSz w:w="16838" w:h="11906" w:orient="landscape"/><w:pgMar w:top="700" w:right="739" w:bottom="700" w:left="739" w:header="300" w:footer="300"/><w:cols w:space="720"/></w:sectPr>';
$document='<?xml version="1.0" encoding="UTF-8" standalone="yes"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><w:body>'.$body.$sect.'</w:body></w:document>';
$styles='<?xml version="1.0" encoding="UTF-8"?><w:styles xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:docDefaults><w:rPrDefault><w:rPr><w:rFonts w:ascii="Calibri" w:hAnsi="Calibri" w:eastAsia="Calibri"/><w:sz w:val="22"/><w:lang w:val="vi-VN"/></w:rPr></w:rPrDefault><w:pPrDefault><w:pPr><w:spacing w:after="120" w:line="250" w:lineRule="auto"/></w:pPr></w:pPrDefault></w:docDefaults><w:style w:type="paragraph" w:default="1" w:styleId="Normal"><w:name w:val="Normal"/></w:style><w:style w:type="paragraph" w:styleId="Title"><w:name w:val="Title"/><w:pPr><w:spacing w:before="800" w:after="250"/></w:pPr><w:rPr><w:b/><w:color w:val="193B58"/><w:sz w:val="48"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Subtitle"><w:name w:val="Subtitle"/><w:rPr><w:color w:val="52687A"/><w:sz w:val="28"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Heading1"><w:name w:val="heading 1"/><w:basedOn w:val="Normal"/><w:next w:val="Normal"/><w:pPr><w:keepNext/><w:spacing w:before="200" w:after="120"/><w:outlineLvl w:val="0"/></w:pPr><w:rPr><w:b/><w:color w:val="193B58"/><w:sz w:val="30"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Source"><w:name w:val="Source"/><w:rPr><w:color w:val="52687A"/><w:sz w:val="19"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Code"><w:name w:val="Code"/><w:pPr><w:spacing w:after="30"/></w:pPr><w:rPr><w:rFonts w:ascii="Consolas" w:hAnsi="Consolas"/><w:sz w:val="18"/></w:rPr></w:style></w:styles>';
$zip=new SpreadsheetArchive();
$zip->addFromString('[Content_Types].xml','<?xml version="1.0" encoding="UTF-8"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/><Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/><Override PartName="/word/header1.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.header+xml"/><Override PartName="/word/footer1.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.footer+xml"/><Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/></Types>');
$zip->addFromString('_rels/.rels','<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/><Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/></Relationships>');
$zip->addFromString('word/document.xml',$document);$zip->addFromString('word/styles.xml',$styles);
$zip->addFromString('word/_rels/document.xml.rels','<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rIdStyles" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/><Relationship Id="rIdHeader" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/header" Target="header1.xml"/><Relationship Id="rIdFooter" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/footer" Target="footer1.xml"/></Relationships>');
$zip->addFromString('word/header1.xml','<?xml version="1.0" encoding="UTF-8"?><w:hdr xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'.paragraph('TUYỂN SINH LỚP 10 • TP.HCM | BỘ CA KIỂM THỬ UC01–UC38','Source').'</w:hdr>');
$zip->addFromString('word/footer1.xml','<?xml version="1.0" encoding="UTF-8"?><w:ftr xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:p><w:pPr><w:jc w:val="right"/></w:pPr><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:t>06/12/2026 • Trang </w:t></w:r><w:fldSimple w:instr="PAGE"><w:r><w:t>1</w:t></w:r></w:fldSimple></w:p></w:ftr>');
$zip->addFromString('docProps/core.xml','<?xml version="1.0" encoding="UTF-8"?><cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:title>Bộ trường hợp kiểm thử tuyển sinh lớp 10 TP.HCM — UC01–UC38</dc:title><dc:creator>Nhóm dự án tuyển sinh lớp 10</dc:creator><dc:description>331 ca kiểm thử; 76 ca mẫu và 255 ca bổ sung; kèm phạm vi kết quả thực thi.</dc:description></cp:coreProperties>');
$target=__DIR__.'/Bo_test_case_tuyen_sinh_10_TPHCM_UC01_UC38.docx';
file_put_contents($target,$zip->bytes());unset($zip);
// Verify every XML part, original IDs, unique case IDs and exact case count before delivery.
$check=new SpreadsheetArchive($target);
foreach(['[Content_Types].xml','_rels/.rels','word/document.xml','word/styles.xml','word/_rels/document.xml.rels','word/header1.xml','word/footer1.xml','docProps/core.xml'] as $part){$dom=new DOMDocument();if(!$dom->loadXML($check->getFromName($part),LIBXML_NONET))throw new RuntimeException('XML lỗi: '.$part);}
$dom=new DOMDocument();$dom->loadXML($check->getFromName('word/document.xml'),LIBXML_NONET);$xp=new DOMXPath($dom);$xp->registerNamespace('w','http://schemas.openxmlformats.org/wordprocessingml/2006/main');
$ids=[];foreach($xp->query('//w:tr/w:tc[1]') as $cell)if(preg_match('/^UC\d{2}-TC\d{2}$/',$cell->textContent))$ids[]=$cell->textContent;
if(count($ids)!==$total || count(array_unique($ids))!==$total)throw new RuntimeException('Sai số lượng/ID ca.');
echo json_encode(['file'=>$target,'cases'=>$total,'original'=>76,'additional'=>$extraCount,'use_cases'=>count($groups),'xml_parts_valid'=>8,'tables'=>$xp->query('//w:tbl')->length,'bytes'=>filesize($target)],JSON_UNESCAPED_UNICODE|JSON_PRETTY_PRINT),PHP_EOL;
