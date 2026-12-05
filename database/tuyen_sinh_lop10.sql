-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 09:04 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tuyen_sinh_lop10`
--

-- --------------------------------------------------------

--
-- Table structure for table `baithi`
--

CREATE TABLE `baithi` (
  `maBaiThi` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `mamonthi` int(10) UNSIGNED NOT NULL,
  `maPhongThi` int(10) UNSIGNED NOT NULL,
  `trangThaiDuThi` enum('present','present_penalty','absent') DEFAULT NULL,
  `tyLeTruDiem` tinyint(3) UNSIGNED DEFAULT NULL,
  `soPhach` varchar(50) DEFAULT NULL,
  `trangThaiBaiThi` enum('waiting','coded','scored','matched') NOT NULL DEFAULT 'waiting',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `baithi`
--

INSERT INTO `baithi` (`maBaiThi`, `maKy`, `maThiSinh`, `mamonthi`, `maPhongThi`, `trangThaiDuThi`, `tyLeTruDiem`, `soPhach`, `trangThaiBaiThi`, `ngayTao`, `ngayCapNhat`) VALUES
(2509, 377, 1235, 399, 349, 'present', NULL, '682161', 'matched', '2026-10-29 10:38:04', '2026-10-29 10:43:03'),
(2510, 377, 1235, 398, 349, 'present', NULL, '323497', 'matched', '2026-10-29 10:38:24', '2026-10-29 10:44:02'),
(2511, 377, 1235, 400, 349, 'present', NULL, '410048', 'matched', '2026-10-29 10:39:03', '2026-10-29 10:44:07'),
(2512, 378, 1235, 401, 350, 'present', NULL, '314976', 'matched', '2026-10-29 14:53:49', '2026-10-29 14:55:16'),
(2513, 378, 1958, 401, 350, 'present', NULL, '836363', 'matched', '2026-10-29 14:53:49', '2026-10-29 14:55:16'),
(2514, 378, 1235, 402, 350, 'present', NULL, '559445', 'matched', '2026-10-29 14:54:11', '2026-10-29 14:55:25'),
(2515, 378, 1958, 402, 350, 'present', NULL, '766871', 'matched', '2026-10-29 14:54:11', '2026-10-29 14:55:25'),
(2516, 378, 1235, 403, 350, 'present', NULL, '641091', 'matched', '2026-10-29 14:54:29', '2026-10-29 14:55:11'),
(2517, 378, 1958, 403, 350, 'present', NULL, '891156', 'matched', '2026-10-29 14:54:29', '2026-10-29 14:55:11'),
(2518, 379, 1877, 404, 352, 'present', NULL, '966338', 'matched', '2026-10-29 15:47:51', '2026-10-29 15:49:44'),
(2519, 379, 1877, 405, 352, 'present', NULL, '765252', 'matched', '2026-10-29 15:50:18', '2026-10-29 15:51:10'),
(2520, 379, 1877, 406, 352, 'present', NULL, '177899', 'matched', '2026-10-29 15:50:39', '2026-10-29 15:51:18'),
(2521, 380, 1235, 407, 353, 'present', NULL, '910378', 'matched', '2026-11-29 22:54:04', '2026-11-29 22:55:57');

-- --------------------------------------------------------

--
-- Table structure for table `bangphancongcoithi`
--

CREATE TABLE `bangphancongcoithi` (
  `maPhanCong` bigint(20) UNSIGNED NOT NULL,
  `maPhongThi` int(10) UNSIGNED NOT NULL,
  `mamon` int(10) UNSIGNED NOT NULL,
  `maCanBo` bigint(20) UNSIGNED NOT NULL,
  `viTri` enum('invigilator_1','invigilator_2') NOT NULL,
  `trangthai` enum('assigned','replaced','cancelled') NOT NULL DEFAULT 'assigned',
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bangphancongcoithi`
--

INSERT INTO `bangphancongcoithi` (`maPhanCong`, `maPhongThi`, `mamon`, `maCanBo`, `viTri`, `trangthai`, `ngayPhanCong`) VALUES
(121, 349, 399, 445, 'invigilator_1', 'assigned', '2026-10-29 09:43:58'),
(122, 349, 399, 439, 'invigilator_2', 'assigned', '2026-10-29 09:43:58'),
(123, 349, 398, 444, 'invigilator_1', 'assigned', '2026-10-29 09:44:15'),
(124, 349, 398, 440, 'invigilator_2', 'assigned', '2026-10-29 09:44:15'),
(125, 349, 400, 439, 'invigilator_1', 'assigned', '2026-10-29 09:44:23'),
(126, 349, 400, 438, 'invigilator_2', 'assigned', '2026-10-29 09:44:23'),
(127, 353, 407, 446, 'invigilator_1', 'assigned', '2026-11-29 22:45:42'),
(128, 353, 407, 437, 'invigilator_2', 'assigned', '2026-11-29 22:45:42');

-- --------------------------------------------------------

--
-- Table structure for table `banluudotxettuyen`
--

CREATE TABLE `banluudotxettuyen` (
  `maDotXetTuyen` bigint(20) UNSIGNED NOT NULL,
  `maBamDuLieu` char(64) NOT NULL,
  `duLieuDauVao` longtext NOT NULL,
  `baoCao` longtext NOT NULL,
  `nguoiDuyet` bigint(20) UNSIGNED DEFAULT NULL,
  `ngayDuyet` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banluudotxettuyen`
--

INSERT INTO `banluudotxettuyen` (`maDotXetTuyen`, `maBamDuLieu`, `duLieuDauVao`, `baoCao`, `nguoiDuyet`, `ngayDuyet`) VALUES
(76, 'cb18e274b1cbe57787dc418a775854e18790af6436bcdd70b70d0258e824b4fe', '{\"policy\":{\"id\":\"hcm_regular_2026_v1\",\"academic_year\":\"2026-2027\",\"locality\":\"TP.HCM\",\"scope\":\"Lớp 10 thường THPT công lập, thi tuyển; không gồm chuyên, tích hợp, tuyển thẳng và xét tuyển đặc thù\",\"max_aspirations\":3,\"min_aspirations\":1,\"subjects\":{\"Ngữ văn\":{\"weight\":1,\"max_score\":10},\"Toán\":{\"weight\":1,\"max_score\":10},\"Ngoại ngữ\":{\"weight\":1,\"max_score\":10}},\"score_increment\":0.25,\"required_all_subjects\":true,\"minimum_subject_score_exclusive\":0,\"priority_groups\":{\"none\":0,\"group_1\":2,\"group_2\":1.5,\"group_3\":1},\"encouragement_awards\":{\"none\":0,\"gold_first\":1.5,\"silver_second\":1,\"bronze_third\":0.5},\"bonus_cap\":3.5,\"multiple_benefits\":\"Chọn mức cao nhất trong từng loại ưu tiên và khuyến khích; hồ sơ phải được đối chiếu minh chứng\",\"formula\":\"Ngữ văn + Toán + Ngoại ngữ + điểm ưu tiên + điểm khuyến khích\",\"priority_order\":\"NV1 cao nhất; điểm chuẩn NV1 ≤ NV2 ≤ NV3 của cùng trường\",\"tie_policy\":\"manual_review_at_quota_boundary\",\"tie_note\":\"Các nguồn đã đối chiếu chưa nêu quy tắc phân xử đồng điểm tại ranh giới chỉ tiêu. Dừng xét tuyển để cơ quan có thẩm quyền xác nhận; không dùng mã học sinh để quyết định.\",\"eligibility_review\":\"Hoàn thành THCS tại TP.HCM năm học 2025-2026; tuổi theo quy định và ngoại lệ phải được kiểm tra hồ sơ, không tự loại chỉ theo năm sinh\",\"source_urls\":[\"https://storage-edu.vnpt.vn/edu-vtu/503/2025/2026/TUYENSINH2026/2027/1700-Ke_hoach_tuyen_sinh_ban_hanh.pdf\",\"https://gdnn-gdtxcuchi.hcm.edu.vn/cong-van-van-ban/huong-dan-tuyen-sinh-lop-10-cong-lap-nam-hoc-2026-2027/ctfull/42818/563252\"],\"guidance_pdf\":\"https://filethpt.hcm.shieldix.app/data/doc/2026/gdnn-gdtxcuchi/2026_4/28/151-cv-so-3663-ts10-thuong2026_284202618.pdf\",\"verified_on\":\"2026-10-20\",\"historical_registration_dates\":[\"2026-04-22\",\"2026-04-28\"],\"historical_adjustment_dates\":[\"2026-05-04\",\"2026-05-08\"],\"historical_dates_note\":\"Mốc lịch sử của 2026-2027, không tự dời sang năm khác hoặc giờ hiện tại. Thời hạn phúc khảo, nhập học và chỉ tiêu cần nguồn riêng.\"},\"configuration\":{\"name\":\"Test1\",\"academic_year\":\"2026-2027\",\"plan_content\":\"dsfghjsfgh\",\"mode\":\"official\",\"source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false},\"grading\":{\"admission_period_id\":377,\"reviewed_at\":\"2026-10-29 10:44:27\",\"reviewed_by\":2},\"candidates\":[{\"id\":1235,\"candidate_code\":null,\"full_name\":\"Trần Văn An\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null}],\"aspirations\":[{\"id\":2440,\"candidate_id\":1235,\"school_id\":294,\"priority_order\":1},{\"id\":2441,\"candidate_id\":1235,\"school_id\":292,\"priority_order\":2},{\"id\":2442,\"candidate_id\":1235,\"school_id\":293,\"priority_order\":3}],\"quotas\":[{\"school_id\":292,\"quota\":200,\"status\":\"set\",\"name\":\"Trường THPT Nguyễn Thị Minh Khai\",\"school_code\":\"THPT_NGUYEN_THI_MINH_KHAI\",\"level\":\"THPT\",\"active\":1},{\"school_id\":293,\"quota\":300,\"status\":\"set\",\"name\":\"Trường THPT Trần Phú\",\"school_code\":\"THPT_TRAN_PHU\",\"level\":\"THPT\",\"active\":1},{\"school_id\":294,\"quota\":100,\"status\":\"set\",\"name\":\"Trường THPT Marie Curie\",\"school_code\":\"THPT_MARIE_CURIE\",\"level\":\"THPT\",\"active\":1}],\"subjects\":[{\"id\":398,\"name\":\"Ngữ văn\",\"subject_code\":\"VAN\",\"max_score\":\"10.00\",\"component_count\":1},{\"id\":399,\"name\":\"Toán\",\"subject_code\":\"TOAN\",\"max_score\":\"10.00\",\"component_count\":1},{\"id\":400,\"name\":\"Ngoại ngữ\",\"subject_code\":\"NN\",\"max_score\":\"10.00\",\"component_count\":1}],\"papers\":[{\"id\":2510,\"candidate_id\":1235,\"exam_subject_id\":398,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"323497\",\"original_score\":\"5.00\",\"appeal_score\":\"7.00\",\"appeal_status\":\"completed\"},{\"id\":2509,\"candidate_id\":1235,\"exam_subject_id\":399,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"682161\",\"original_score\":\"8.25\",\"appeal_score\":null,\"appeal_status\":null},{\"id\":2511,\"candidate_id\":1235,\"exam_subject_id\":400,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"410048\",\"original_score\":\"4.00\",\"appeal_score\":null,\"appeal_status\":null}],\"bonus_reviews\":[]}', '{\"candidates\":{\"1235\":{\"id\":1235,\"candidate_code\":null,\"full_name\":\"Trần Văn An\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null,\"reasons\":[],\"subject_scores\":{\"Ngữ văn\":7,\"Toán\":8.25,\"Ngoại ngữ\":4},\"score_total\":19.25,\"priority_points\":0,\"admission_score\":19.25,\"eligible_selection\":true}},\"assigned\":{\"1235\":2440},\"ranks\":{\"2440\":1},\"used\":{\"292\":0,\"293\":0,\"294\":1},\"quotas\":{\"292\":200,\"293\":300,\"294\":100},\"cutoffs\":{\"294\":{\"NV1\":19.25,\"minimum\":19.25}},\"tie\":null,\"hash\":\"cb18e274b1cbe57787dc418a775854e18790af6436bcdd70b70d0258e824b4fe\",\"errors\":[]}', 2, '2026-10-29 11:25:31'),
(77, '88e14da024e1f980479328e50d7eee0cf518ee133835ff5119d96d71ada4ebc0', '{\"policy\":{\"id\":\"hcm_regular_2026_v1\",\"academic_year\":\"2026-2027\",\"locality\":\"TP.HCM\",\"scope\":\"Lớp 10 thường THPT công lập, thi tuyển; không gồm chuyên, tích hợp, tuyển thẳng và xét tuyển đặc thù\",\"max_aspirations\":3,\"min_aspirations\":1,\"subjects\":{\"Ngữ văn\":{\"weight\":1,\"max_score\":10},\"Toán\":{\"weight\":1,\"max_score\":10},\"Ngoại ngữ\":{\"weight\":1,\"max_score\":10}},\"score_increment\":0.25,\"required_all_subjects\":true,\"minimum_subject_score_exclusive\":0,\"priority_groups\":{\"none\":0,\"group_1\":2,\"group_2\":1.5,\"group_3\":1},\"encouragement_awards\":{\"none\":0,\"gold_first\":1.5,\"silver_second\":1,\"bronze_third\":0.5},\"bonus_cap\":3.5,\"multiple_benefits\":\"Chọn mức cao nhất trong từng loại ưu tiên và khuyến khích; hồ sơ phải được đối chiếu minh chứng\",\"formula\":\"Ngữ văn + Toán + Ngoại ngữ + điểm ưu tiên + điểm khuyến khích\",\"priority_order\":\"NV1 cao nhất; điểm chuẩn NV1 ≤ NV2 ≤ NV3 của cùng trường\",\"tie_policy\":\"manual_review_at_quota_boundary\",\"tie_note\":\"Các nguồn đã đối chiếu chưa nêu quy tắc phân xử đồng điểm tại ranh giới chỉ tiêu. Dừng xét tuyển để cơ quan có thẩm quyền xác nhận; không dùng mã học sinh để quyết định.\",\"eligibility_review\":\"Hoàn thành THCS tại TP.HCM năm học 2025-2026; tuổi theo quy định và ngoại lệ phải được kiểm tra hồ sơ, không tự loại chỉ theo năm sinh\",\"source_urls\":[\"https://storage-edu.vnpt.vn/edu-vtu/503/2025/2026/TUYENSINH2026/2027/1700-Ke_hoach_tuyen_sinh_ban_hanh.pdf\",\"https://gdnn-gdtxcuchi.hcm.edu.vn/cong-van-van-ban/huong-dan-tuyen-sinh-lop-10-cong-lap-nam-hoc-2026-2027/ctfull/42818/563252\"],\"guidance_pdf\":\"https://filethpt.hcm.shieldix.app/data/doc/2026/gdnn-gdtxcuchi/2026_4/28/151-cv-so-3663-ts10-thuong2026_284202618.pdf\",\"verified_on\":\"2026-10-20\",\"historical_registration_dates\":[\"2026-04-22\",\"2026-04-28\"],\"historical_adjustment_dates\":[\"2026-05-04\",\"2026-05-08\"],\"historical_dates_note\":\"Mốc lịch sử của 2026-2027, không tự dời sang năm khác hoặc giờ hiện tại. Thời hạn phúc khảo, nhập học và chỉ tiêu cần nguồn riêng.\"},\"configuration\":{\"name\":\"ThucHanh29/10\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"official\",\"source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true},\"grading\":{\"admission_period_id\":378,\"reviewed_at\":\"2026-10-29 14:56:02\",\"reviewed_by\":2},\"candidates\":[{\"id\":1235,\"candidate_code\":null,\"full_name\":\"Trần Văn An\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000002\",\"legacy_bonus\":null},{\"id\":1958,\"candidate_code\":null,\"full_name\":\"Nguywn Van A\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null}],\"aspirations\":[{\"id\":2443,\"candidate_id\":1235,\"school_id\":294,\"priority_order\":1},{\"id\":2444,\"candidate_id\":1235,\"school_id\":292,\"priority_order\":2},{\"id\":2445,\"candidate_id\":1235,\"school_id\":293,\"priority_order\":3},{\"id\":2446,\"candidate_id\":1958,\"school_id\":294,\"priority_order\":1},{\"id\":2447,\"candidate_id\":1958,\"school_id\":292,\"priority_order\":2},{\"id\":2448,\"candidate_id\":1958,\"school_id\":293,\"priority_order\":3}],\"quotas\":[{\"school_id\":292,\"quota\":200,\"status\":\"set\",\"name\":\"Trường THPT Nguyễn Thị Minh Khai\",\"school_code\":\"THPT_NGUYEN_THI_MINH_KHAI\",\"level\":\"THPT\",\"active\":1},{\"school_id\":293,\"quota\":300,\"status\":\"set\",\"name\":\"Trường THPT Trần Phú\",\"school_code\":\"THPT_TRAN_PHU\",\"level\":\"THPT\",\"active\":1},{\"school_id\":294,\"quota\":100,\"status\":\"set\",\"name\":\"Trường THPT Marie Curie\",\"school_code\":\"THPT_MARIE_CURIE\",\"level\":\"THPT\",\"active\":1}],\"subjects\":[{\"id\":401,\"name\":\"Ngữ văn\",\"subject_code\":\"VAN\",\"max_score\":\"10.00\",\"component_count\":1},{\"id\":402,\"name\":\"Toán\",\"subject_code\":\"TOAN\",\"max_score\":\"10.00\",\"component_count\":1},{\"id\":403,\"name\":\"Ngoại ngữ\",\"subject_code\":\"NN\",\"max_score\":\"10.00\",\"component_count\":1}],\"papers\":[{\"id\":2512,\"candidate_id\":1235,\"exam_subject_id\":401,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"314976\",\"original_score\":\"1.00\",\"appeal_score\":null,\"appeal_status\":null},{\"id\":2514,\"candidate_id\":1235,\"exam_subject_id\":402,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"559445\",\"original_score\":\"0.00\",\"appeal_score\":null,\"appeal_status\":null},{\"id\":2516,\"candidate_id\":1235,\"exam_subject_id\":403,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"641091\",\"original_score\":\"10.00\",\"appeal_score\":null,\"appeal_status\":null},{\"id\":2513,\"candidate_id\":1958,\"exam_subject_id\":401,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"836363\",\"original_score\":\"2.00\",\"appeal_score\":null,\"appeal_status\":null},{\"id\":2515,\"candidate_id\":1958,\"exam_subject_id\":402,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"766871\",\"original_score\":\"0.50\",\"appeal_score\":\"10.00\",\"appeal_status\":\"completed\"},{\"id\":2517,\"candidate_id\":1958,\"exam_subject_id\":403,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"891156\",\"original_score\":\"10.00\",\"appeal_score\":null,\"appeal_status\":null}],\"bonus_reviews\":[]}', '{\"candidates\":{\"1235\":{\"id\":1235,\"candidate_code\":null,\"full_name\":\"Trần Văn An\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000002\",\"legacy_bonus\":null,\"reasons\":[\"Môn Toán có điểm 0 sau xử lý điểm.\"],\"subject_scores\":{\"Ngữ văn\":1,\"Toán\":0,\"Ngoại ngữ\":10},\"score_total\":11,\"priority_points\":0,\"admission_score\":11,\"eligible_selection\":false},\"1958\":{\"id\":1958,\"candidate_code\":null,\"full_name\":\"Nguywn Van A\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null,\"reasons\":[],\"subject_scores\":{\"Ngữ văn\":2,\"Toán\":10,\"Ngoại ngữ\":10},\"score_total\":22,\"priority_points\":0,\"admission_score\":22,\"eligible_selection\":true}},\"assigned\":{\"1958\":2446},\"ranks\":{\"2446\":1},\"used\":{\"292\":0,\"293\":0,\"294\":1},\"quotas\":{\"292\":200,\"293\":300,\"294\":100},\"cutoffs\":{\"294\":{\"NV1\":22,\"minimum\":22}},\"tie\":null,\"hash\":\"88e14da024e1f980479328e50d7eee0cf518ee133835ff5119d96d71ada4ebc0\",\"errors\":[]}', 2, '2026-10-29 15:07:10'),
(78, '011617a3794b653b605a8c0da9f52cbb7cd5a04ff2f50ac2f8fc99f4b2e8c512', '{\"policy\":{\"id\":\"hcm_regular_2026_v1\",\"academic_year\":\"2026-2027\",\"locality\":\"TP.HCM\",\"scope\":\"Lớp 10 thường THPT công lập, thi tuyển; không gồm chuyên, tích hợp, tuyển thẳng và xét tuyển đặc thù\",\"max_aspirations\":3,\"min_aspirations\":1,\"subjects\":{\"Ngữ văn\":{\"weight\":1,\"max_score\":10},\"Toán\":{\"weight\":1,\"max_score\":10},\"Ngoại ngữ\":{\"weight\":1,\"max_score\":10}},\"score_increment\":0.25,\"required_all_subjects\":true,\"minimum_subject_score_exclusive\":0,\"priority_groups\":{\"none\":0,\"group_1\":2,\"group_2\":1.5,\"group_3\":1},\"encouragement_awards\":{\"none\":0,\"gold_first\":1.5,\"silver_second\":1,\"bronze_third\":0.5},\"bonus_cap\":3.5,\"multiple_benefits\":\"Chọn mức cao nhất trong từng loại ưu tiên và khuyến khích; hồ sơ phải được đối chiếu minh chứng\",\"formula\":\"Ngữ văn + Toán + Ngoại ngữ + điểm ưu tiên + điểm khuyến khích\",\"priority_order\":\"NV1 cao nhất; điểm chuẩn NV1 ≤ NV2 ≤ NV3 của cùng trường\",\"tie_policy\":\"manual_review_at_quota_boundary\",\"tie_note\":\"Các nguồn đã đối chiếu chưa nêu quy tắc phân xử đồng điểm tại ranh giới chỉ tiêu. Dừng xét tuyển để cơ quan có thẩm quyền xác nhận; không dùng mã học sinh để quyết định.\",\"eligibility_review\":\"Hoàn thành THCS tại TP.HCM năm học 2025-2026; tuổi theo quy định và ngoại lệ phải được kiểm tra hồ sơ, không tự loại chỉ theo năm sinh\",\"source_urls\":[\"https://storage-edu.vnpt.vn/edu-vtu/503/2025/2026/TUYENSINH2026/2027/1700-Ke_hoach_tuyen_sinh_ban_hanh.pdf\",\"https://gdnn-gdtxcuchi.hcm.edu.vn/cong-van-van-ban/huong-dan-tuyen-sinh-lop-10-cong-lap-nam-hoc-2026-2027/ctfull/42818/563252\"],\"guidance_pdf\":\"https://filethpt.hcm.shieldix.app/data/doc/2026/gdnn-gdtxcuchi/2026_4/28/151-cv-so-3663-ts10-thuong2026_284202618.pdf\",\"verified_on\":\"2026-10-20\",\"historical_registration_dates\":[\"2026-04-22\",\"2026-04-28\"],\"historical_adjustment_dates\":[\"2026-05-04\",\"2026-05-08\"],\"historical_dates_note\":\"Mốc lịch sử của 2026-2027, không tự dời sang năm khác hoặc giờ hiện tại. Thời hạn phúc khảo, nhập học và chỉ tiêu cần nguồn riêng.\"},\"configuration\":{\"name\":\"ThucHanh29/10_TH3\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"simulation\",\"source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https://chatgpt.com/g/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10/c/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true},\"grading\":{\"admission_period_id\":379,\"reviewed_at\":\"2026-10-29 15:51:27\",\"reviewed_by\":2},\"candidates\":[{\"id\":1877,\"candidate_code\":null,\"full_name\":\"Bùi Bảo Bình\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null}],\"aspirations\":[{\"id\":2452,\"candidate_id\":1877,\"school_id\":292,\"priority_order\":1},{\"id\":2453,\"candidate_id\":1877,\"school_id\":294,\"priority_order\":2},{\"id\":2454,\"candidate_id\":1877,\"school_id\":293,\"priority_order\":3}],\"quotas\":[{\"school_id\":292,\"quota\":200,\"status\":\"set\",\"name\":\"Trường THPT Nguyễn Thị Minh Khai\",\"school_code\":\"THPT_NGUYEN_THI_MINH_KHAI\",\"level\":\"THPT\",\"active\":1},{\"school_id\":293,\"quota\":300,\"status\":\"set\",\"name\":\"Trường THPT Trần Phú\",\"school_code\":\"THPT_TRAN_PHU\",\"level\":\"THPT\",\"active\":1},{\"school_id\":294,\"quota\":100,\"status\":\"set\",\"name\":\"Trường THPT Marie Curie\",\"school_code\":\"THPT_MARIE_CURIE\",\"level\":\"THPT\",\"active\":1}],\"subjects\":[{\"id\":404,\"name\":\"Ngữ văn\",\"subject_code\":\"VAN\",\"max_score\":\"10.00\",\"component_count\":1},{\"id\":405,\"name\":\"Toán\",\"subject_code\":\"TOAN\",\"max_score\":\"10.00\",\"component_count\":1},{\"id\":406,\"name\":\"Ngoại ngữ\",\"subject_code\":\"NN\",\"max_score\":\"10.00\",\"component_count\":1}],\"papers\":[{\"id\":2518,\"candidate_id\":1877,\"exam_subject_id\":404,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"966338\",\"original_score\":\"5.00\",\"appeal_score\":null,\"appeal_status\":\"pending\"},{\"id\":2519,\"candidate_id\":1877,\"exam_subject_id\":405,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"765252\",\"original_score\":\"10.00\",\"appeal_score\":null,\"appeal_status\":null},{\"id\":2520,\"candidate_id\":1877,\"exam_subject_id\":406,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"177899\",\"original_score\":\"10.00\",\"appeal_score\":null,\"appeal_status\":\"pending\"}],\"bonus_reviews\":[]}', '{\"candidates\":{\"1877\":{\"id\":1877,\"candidate_code\":null,\"full_name\":\"Bùi Bảo Bình\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null,\"reasons\":[\"Môn Ngữ văn còn phúc khảo chưa có kết quả.\",\"Môn Ngoại ngữ còn phúc khảo chưa có kết quả.\"],\"subject_scores\":{\"Toán\":10},\"score_total\":10,\"priority_points\":0,\"admission_score\":10,\"eligible_selection\":false}},\"assigned\":[],\"ranks\":[],\"used\":{\"292\":0,\"293\":0,\"294\":0},\"quotas\":{\"292\":200,\"293\":300,\"294\":100},\"cutoffs\":[],\"tie\":null,\"hash\":\"011617a3794b653b605a8c0da9f52cbb7cd5a04ff2f50ac2f8fc99f4b2e8c512\",\"errors\":[]}', 2, '2026-11-29 13:20:42'),
(79, '4117dc75a7ace5166fa4a1e317171b3432df903dc713875b381f8d0c041f767b', '{\"policy\":{\"id\":\"hcm_regular_2026_v1\",\"academic_year\":\"2026-2027\",\"locality\":\"TP.HCM\",\"scope\":\"Lớp 10 thường THPT công lập, thi tuyển; không gồm chuyên, tích hợp, tuyển thẳng và xét tuyển đặc thù\",\"max_aspirations\":3,\"min_aspirations\":1,\"subjects\":{\"Ngữ văn\":{\"weight\":1,\"max_score\":10},\"Toán\":{\"weight\":1,\"max_score\":10},\"Ngoại ngữ\":{\"weight\":1,\"max_score\":10}},\"score_increment\":0.25,\"required_all_subjects\":true,\"minimum_subject_score_exclusive\":0,\"priority_groups\":{\"none\":0,\"group_1\":2,\"group_2\":1.5,\"group_3\":1},\"encouragement_awards\":{\"none\":0,\"gold_first\":1.5,\"silver_second\":1,\"bronze_third\":0.5},\"bonus_cap\":3.5,\"multiple_benefits\":\"Chọn mức cao nhất trong từng loại ưu tiên và khuyến khích; hồ sơ phải được đối chiếu minh chứng\",\"formula\":\"Ngữ văn + Toán + Ngoại ngữ + điểm ưu tiên + điểm khuyến khích\",\"priority_order\":\"NV1 cao nhất; điểm chuẩn NV1 ≤ NV2 ≤ NV3 của cùng trường\",\"tie_policy\":\"manual_review_at_quota_boundary\",\"tie_note\":\"Các nguồn đã đối chiếu chưa nêu quy tắc phân xử đồng điểm tại ranh giới chỉ tiêu. Dừng xét tuyển để cơ quan có thẩm quyền xác nhận; không dùng mã học sinh để quyết định.\",\"eligibility_review\":\"Hoàn thành THCS tại TP.HCM năm học 2025-2026; tuổi theo quy định và ngoại lệ phải được kiểm tra hồ sơ, không tự loại chỉ theo năm sinh\",\"source_urls\":[\"https://storage-edu.vnpt.vn/edu-vtu/503/2025/2026/TUYENSINH2026/2027/1700-Ke_hoach_tuyen_sinh_ban_hanh.pdf\",\"https://gdnn-gdtxcuchi.hcm.edu.vn/cong-van-van-ban/huong-dan-tuyen-sinh-lop-10-cong-lap-nam-hoc-2026-2027/ctfull/42818/563252\"],\"guidance_pdf\":\"https://filethpt.hcm.shieldix.app/data/doc/2026/gdnn-gdtxcuchi/2026_4/28/151-cv-so-3663-ts10-thuong2026_284202618.pdf\",\"verified_on\":\"2026-10-20\",\"historical_registration_dates\":[\"2026-04-22\",\"2026-04-28\"],\"historical_adjustment_dates\":[\"2026-05-04\",\"2026-05-08\"],\"historical_dates_note\":\"Mốc lịch sử của 2026-2027, không tự dời sang năm khác hoặc giờ hiện tại. Thời hạn phúc khảo, nhập học và chỉ tiêu cần nguồn riêng.\"},\"configuration\":{\"name\":\"Trường THCS Nguyễn Du\",\"academic_year\":\"2026-2027\",\"plan_content\":\"ẻt\",\"mode\":\"simulation\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":\"2026-11-15 13:44:00\",\"registration_end\":\"2026-11-27 13:44:00\",\"adjustment_start\":\"2026-11-28 13:44:00\",\"adjustment_end\":\"2026-12-03 13:45:00\",\"appeal_start\":\"2026-12-13 13:45:00\",\"appeal_end\":\"2026-12-14 13:45:00\",\"enrollment_start\":\"2026-12-20 13:45:00\",\"enrollment_end\":\"2026-12-28 13:45:00\",\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true},\"grading\":{\"admission_period_id\":380,\"reviewed_at\":\"2026-11-29 22:59:23\",\"reviewed_by\":2},\"candidates\":[{\"id\":1235,\"candidate_code\":null,\"full_name\":\"Trần Văn An\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null}],\"aspirations\":[{\"id\":2455,\"candidate_id\":1235,\"school_id\":294,\"priority_order\":1},{\"id\":2456,\"candidate_id\":1235,\"school_id\":292,\"priority_order\":2},{\"id\":2457,\"candidate_id\":1235,\"school_id\":293,\"priority_order\":3}],\"quotas\":[{\"school_id\":292,\"quota\":50,\"status\":\"set\",\"name\":\"Trường THPT Nguyễn Thị Minh Khai\",\"school_code\":\"THPT_NGUYEN_THI_MINH_KHAI\",\"level\":\"THPT\",\"active\":1},{\"school_id\":293,\"quota\":299,\"status\":\"set\",\"name\":\"Trường THPT Trần Phú\",\"school_code\":\"THPT_TRAN_PHU\",\"level\":\"THPT\",\"active\":1},{\"school_id\":294,\"quota\":100,\"status\":\"set\",\"name\":\"Trường THPT Marie Curie\",\"school_code\":\"THPT_MARIE_CURIE\",\"level\":\"THPT\",\"active\":1}],\"subjects\":[{\"id\":407,\"name\":\"Ngữ văn\",\"subject_code\":\"VAN\",\"max_score\":\"10.00\",\"component_count\":1}],\"papers\":[{\"id\":2521,\"candidate_id\":1235,\"exam_subject_id\":407,\"attendance_status\":\"present\",\"penalty_percent\":null,\"paper_status\":\"matched\",\"anonymous_code\":\"910378\",\"original_score\":\"1.25\",\"appeal_score\":\"10.00\",\"appeal_status\":\"completed\"}],\"bonus_reviews\":[]}', '{\"candidates\":{\"1235\":{\"id\":1235,\"candidate_code\":null,\"full_name\":\"Trần Văn An\",\"eligible\":1,\"status\":\"active\",\"user_active\":1,\"exam_number\":\"HCM26000001\",\"legacy_bonus\":null,\"reasons\":[],\"subject_scores\":{\"Ngữ văn\":10},\"score_total\":10,\"priority_points\":0,\"admission_score\":10,\"eligible_selection\":true}},\"assigned\":{\"1235\":2455},\"ranks\":{\"2455\":1},\"used\":{\"292\":0,\"293\":0,\"294\":1},\"quotas\":{\"292\":50,\"293\":299,\"294\":100},\"cutoffs\":{\"294\":{\"NV1\":10,\"minimum\":10}},\"tie\":null,\"hash\":\"4117dc75a7ace5166fa4a1e317171b3432df903dc713875b381f8d0c041f767b\",\"errors\":[]}', 2, '2026-11-29 23:15:04');

-- --------------------------------------------------------

--
-- Table structure for table `canbogiaovien`
--

CREATE TABLE `canbogiaovien` (
  `maCanBo` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoan` bigint(20) UNSIGNED DEFAULT NULL,
  `maTruong` int(10) UNSIGNED DEFAULT NULL,
  `hoTen` varchar(150) NOT NULL,
  `donViCongTac` varchar(200) NOT NULL,
  `soDienThoai` varchar(30) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `vaitro` varchar(150) NOT NULL,
  `trangthai` tinyint(1) NOT NULL DEFAULT 1,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `canbogiaovien`
--

INSERT INTO `canbogiaovien` (`maCanBo`, `maTaiKhoan`, `maTruong`, `hoTen`, `donViCongTac`, `soDienThoai`, `email`, `vaitro`, `trangthai`, `ngayTao`, `ngayCapNhat`) VALUES
(436, 2032, 290, 'Nguyễn Minh Tuấn', 'Trường THCS Nguyễn Du', NULL, NULL, 'Giáo viên phụ trách lớp 9 (mô phỏng)', 1, '2026-10-18 00:40:30', '2026-10-18 00:40:30'),
(437, 2033, 291, 'Trần Thị Thanh Mai', 'Trường THCS Lê Quý Đôn', NULL, NULL, 'Giáo viên phụ trách lớp 9 (mô phỏng)', 1, '2026-10-18 00:40:30', '2026-10-18 00:40:30'),
(438, 2034, 293, 'Nguyễn Thị Hồng Nhung', 'Trường THPT Trần Phú', '0971000001', 'gvpk.van01@example.com', 'Giáo viên chấm phúc khảo môn Ngữ văn', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(439, 2035, 293, 'Lê Văn Phúc', 'Trường THPT Trần Phú', '0971000002', 'gvpk.van02@example.com', 'Giáo viên chấm phúc khảo môn Ngữ văn', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(440, 2036, 293, 'Trần Thị Kim Ngân', 'Trường THPT Trần Phú', '0971000003', 'gvpk.van03@example.com', 'Giáo viên chấm phúc khảo môn Ngữ văn', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(441, 2037, 294, 'Phạm Quốc Bảo', 'Trường THPT Marie Curie', '0971000004', 'gvpk.toan01@example.com', 'Giáo viên chấm phúc khảo môn Toán', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(442, 2038, 294, 'Võ Thị Thanh Hà', 'Trường THPT Marie Curie', '0971000005', 'gvpk.toan02@example.com', 'Giáo viên chấm phúc khảo môn Toán', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(443, 2039, 294, 'Đặng Minh Khoa', 'Trường THPT Marie Curie', '0971000006', 'gvpk.toan03@example.com', 'Giáo viên chấm phúc khảo môn Toán', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(444, 2040, 292, 'Hoàng Thị Mỹ Linh', 'Trường THPT Nguyễn Thị Minh Khai', '0971000007', 'gvpk.anh01@example.com', 'Giáo viên chấm phúc khảo môn Tiếng Anh', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(445, 2041, 292, 'Bùi Quang Huy', 'Trường THPT Nguyễn Thị Minh Khai', '0971000008', 'gvpk.anh02@example.com', 'Giáo viên chấm phúc khảo môn Tiếng Anh', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56'),
(446, 2042, 292, 'Ngô Thị Phương Anh', 'Trường THPT Nguyễn Thị Minh Khai', '0971000009', 'gvpk.anh03@example.com', 'Giáo viên chấm phúc khảo môn Tiếng Anh', 1, '2026-10-27 18:34:56', '2026-10-27 18:34:56');

-- --------------------------------------------------------

--
-- Table structure for table `cauhinhkytuyensinh`
--

CREATE TABLE `cauhinhkytuyensinh` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `thietLap` longtext NOT NULL,
  `phienBan` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `nguoiCapNhat` bigint(20) UNSIGNED DEFAULT NULL,
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cauhinhkytuyensinh`
--

INSERT INTO `cauhinhkytuyensinh` (`maKy`, `thietLap`, `phienBan`, `nguoiCapNhat`, `ngayCapNhat`) VALUES
(375, '{\"name\":\"[MÔ PHỎNG] Tuyển sinh lớp 10 thường TP.HCM 2026-2027\",\"academic_year\":\"2026-2027\",\"plan_content\":\"Bản nháp phục vụ dự án với 720 học sinh giả lập. Thời hạn và chỉ tiêu chưa thiết lập; không phải kỳ tuyển sinh chính thức.\",\"mode\":\"simulation\",\"source_url\":\"https:\\/\\/storage-edu.vnpt.vn\\/edu-vtu\\/503\\/2025\\/2026\\/TUYENSINH2026\\/2027\\/1700-Ke_hoach_tuyen_sinh_ban_hanh.pdf\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}', 2, 2, '2026-10-28 23:06:05'),
(377, '{\"name\":\"Test1\",\"academic_year\":\"2026-2027\",\"plan_content\":\"dsfghjsfgh\",\"mode\":\"official\",\"source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}', 5, 2, '2026-10-29 14:33:17'),
(378, '{\"name\":\"ThucHanh29\\/10\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"official\",\"source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}', 4, 2, '2026-10-29 15:25:08'),
(379, '{\"name\":\"ThucHanh29\\/10_TH3\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"simulation\",\"source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}', 4, 2, '2026-11-29 14:00:49'),
(380, '{\"name\":\"Trường THCS Nguyễn Du\",\"academic_year\":\"2026-2027\",\"plan_content\":\"ẻt\",\"mode\":\"simulation\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":\"2026-11-15 13:44:00\",\"registration_end\":\"2026-11-27 13:44:00\",\"adjustment_start\":\"2026-11-28 13:44:00\",\"adjustment_end\":\"2026-12-03 13:45:00\",\"appeal_start\":\"2026-12-13 13:45:00\",\"appeal_end\":\"2026-12-14 13:45:00\",\"enrollment_start\":\"2026-12-20 13:45:00\",\"enrollment_end\":\"2026-12-28 13:45:00\",\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}', 7, 2, '2026-11-30 15:26:16'),
(381, '{\"name\":\"Tuyển sinh 10\",\"academic_year\":\"2026-2027\",\"plan_content\":\"c\",\"mode\":\"official\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}', 3, 2, '2026-11-30 15:28:03');

-- --------------------------------------------------------

--
-- Table structure for table `chitieutuyensinh`
--

CREATE TABLE `chitieutuyensinh` (
  `maChiTieu` int(10) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maTruong` int(10) UNSIGNED NOT NULL,
  `chitieu` int(10) UNSIGNED NOT NULL,
  `trangThai` enum('not_set','set') NOT NULL DEFAULT 'not_set',
  `ngayCongBo` datetime DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chitieutuyensinh`
--

INSERT INTO `chitieutuyensinh` (`maChiTieu`, `maKy`, `maTruong`, `chitieu`, `trangThai`, `ngayCongBo`, `ngayTao`, `ngayCapNhat`) VALUES
(225, 377, 294, 100, 'set', '2026-10-28 23:15:08', '2026-10-28 23:03:51', '2026-10-28 23:15:08'),
(226, 377, 292, 200, 'set', '2026-10-28 23:15:08', '2026-10-28 23:03:51', '2026-10-28 23:15:08'),
(227, 377, 293, 300, 'set', '2026-10-28 23:15:08', '2026-10-28 23:03:51', '2026-10-28 23:15:08'),
(228, 378, 294, 100, 'set', NULL, '2026-10-29 14:34:18', '2026-10-29 14:34:18'),
(229, 378, 292, 200, 'set', NULL, '2026-10-29 14:34:18', '2026-10-29 14:34:18'),
(230, 378, 293, 300, 'set', NULL, '2026-10-29 14:34:18', '2026-10-29 14:34:18'),
(231, 379, 294, 100, 'set', NULL, '2026-10-29 15:27:46', '2026-10-29 15:27:46'),
(232, 379, 292, 200, 'set', NULL, '2026-10-29 15:27:46', '2026-10-29 15:27:46'),
(233, 379, 293, 300, 'set', NULL, '2026-10-29 15:27:46', '2026-10-29 15:27:46'),
(234, 380, 294, 100, 'set', NULL, '2026-11-29 14:00:32', '2026-11-29 14:00:32'),
(235, 380, 292, 50, 'set', NULL, '2026-11-29 14:00:32', '2026-11-29 14:00:32'),
(236, 380, 293, 299, 'set', NULL, '2026-11-29 14:00:32', '2026-11-29 14:00:32'),
(237, 381, 294, 100, 'set', NULL, '2026-11-30 15:26:50', '2026-11-30 15:26:50'),
(238, 381, 292, 50, 'set', NULL, '2026-11-30 15:26:50', '2026-11-30 15:26:50'),
(239, 381, 293, 299, 'set', NULL, '2026-11-30 15:26:50', '2026-11-30 15:26:50');

-- --------------------------------------------------------

--
-- Table structure for table `diadiemthi`
--

CREATE TABLE `diadiemthi` (
  `maDiaDiemThi` int(10) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maTruong` int(10) UNSIGNED DEFAULT NULL,
  `maSoDiaDiem` varchar(30) NOT NULL,
  `tenDiaDiemThi` varchar(150) NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `sucChua` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `trangthaiPhanCong` enum('draft','ready','assigned','completed') NOT NULL DEFAULT 'draft',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diadiemthi`
--

INSERT INTO `diadiemthi` (`maDiaDiemThi`, `maKy`, `maTruong`, `maSoDiaDiem`, `tenDiaDiemThi`, `diaChi`, `sucChua`, `trangthaiPhanCong`, `ngayTao`, `ngayCapNhat`) VALUES
(298, 377, NULL, 'DT01', 'Phụ Kiện Túi Sách', '4 Nguyễn Văn Bảo', 600, 'assigned', '2026-10-28 23:16:48', '2026-10-29 09:43:58'),
(299, 378, NULL, 'DT01', 'THPT ABC', '4 Nguyễn Văn Bảo', 100, 'ready', '2026-10-29 14:39:07', '2026-10-29 14:39:07'),
(300, 379, NULL, 'DT01', 'THPT ABC', '4 Nguyễn Văn Bảo', 600, 'ready', '2026-10-29 15:28:50', '2026-10-29 15:28:50'),
(301, 380, NULL, 'DT1', 'Trường THCS Nguyễn Du', '139 Nguyễn Du, phường Bến Thành, TP.HCM', 100, 'assigned', '2026-11-29 14:01:26', '2026-11-29 22:45:42'),
(302, 380, NULL, 'DT02', 'THPT ABC', 'a nguyen van bao', 600, 'ready', '2026-11-29 22:47:03', '2026-11-29 22:47:03'),
(303, 381, NULL, 'DT1', 'Trường THCS Nguyễn Du', '139 Nguyễn Du, phường Bến Thành, TP.HCM', 10, 'ready', '2026-11-30 15:30:01', '2026-11-30 15:30:01');

-- --------------------------------------------------------

--
-- Table structure for table `diembaithi`
--

CREATE TABLE `diembaithi` (
  `maDiem` bigint(20) UNSIGNED NOT NULL,
  `maBaiThi` bigint(20) UNSIGNED NOT NULL,
  `soPhach` varchar(50) NOT NULL,
  `diemThanhPhan1` decimal(5,2) DEFAULT NULL,
  `diemThanhPhan2` decimal(5,2) DEFAULT NULL,
  `diemChinhThuc` decimal(5,2) NOT NULL,
  `nguoiNhap` bigint(20) UNSIGNED NOT NULL,
  `ngayNhap` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diembaithi`
--

INSERT INTO `diembaithi` (`maDiem`, `maBaiThi`, `soPhach`, `diemThanhPhan1`, `diemThanhPhan2`, `diemChinhThuc`, `nguoiNhap`, `ngayNhap`) VALUES
(2389, 2509, '682161', 8.25, NULL, 8.25, 2, '2026-10-29 10:43:03'),
(2390, 2510, '323497', 5.00, NULL, 5.00, 2, '2026-10-29 10:44:02'),
(2391, 2511, '410048', 4.00, NULL, 4.00, 2, '2026-10-29 10:44:07'),
(2392, 2516, '641091', 10.00, NULL, 10.00, 2, '2026-10-29 14:55:11'),
(2393, 2517, '891156', 10.00, NULL, 10.00, 2, '2026-10-29 14:55:11'),
(2394, 2512, '314976', 1.00, NULL, 1.00, 2, '2026-10-29 14:55:16'),
(2395, 2513, '836363', 2.00, NULL, 2.00, 2, '2026-10-29 14:55:16'),
(2396, 2514, '559445', 0.00, NULL, 0.00, 2, '2026-10-29 14:55:25'),
(2397, 2515, '766871', 0.50, NULL, 0.50, 2, '2026-10-29 14:55:25'),
(2398, 2518, '966338', 5.00, NULL, 5.00, 2, '2026-10-29 15:49:44'),
(2399, 2519, '765252', 10.00, NULL, 10.00, 2, '2026-10-29 15:51:10'),
(2400, 2520, '177899', 10.00, NULL, 10.00, 2, '2026-10-29 15:51:18'),
(2401, 2521, '910378', 1.25, NULL, 1.25, 2051, '2026-11-29 22:55:57');

--
-- Triggers `diembaithi`
--
DELIMITER $$
CREATE TRIGGER `trg_DiemBaiThi_khoaSua` BEFORE UPDATE ON `diembaithi` FOR EACH ROW BEGIN
  DECLARE v_period_id INT UNSIGNED;
  DECLARE v_published INT DEFAULT 0;
  SELECT ep.maKy INTO v_period_id FROM BaiThi ep WHERE ep.maBaiThi=OLD.maBaiThi LIMIT 1;
  SELECT COUNT(*) INTO v_published FROM SuKienCongBo pe
    WHERE pe.maKy=v_period_id AND pe.loaiCongBo='exam_results' AND pe.trangThai='published';
  IF v_published > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Điểm thi đã công bố và bị khóa.'; END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_DiemBaiThi_khoaThem` BEFORE INSERT ON `diembaithi` FOR EACH ROW BEGIN
  DECLARE v_period_id INT UNSIGNED;
  DECLARE v_published INT DEFAULT 0;
  SELECT ep.maKy INTO v_period_id FROM BaiThi ep WHERE ep.maBaiThi=NEW.maBaiThi LIMIT 1;
  SELECT COUNT(*) INTO v_published FROM SuKienCongBo pe
    WHERE pe.maKy=v_period_id AND pe.loaiCongBo='exam_results' AND pe.trangThai='published';
  IF v_published > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Điểm thi đã công bố và bị khóa.'; END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_DiemBaiThi_khoaXoa` BEFORE DELETE ON `diembaithi` FOR EACH ROW BEGIN
  DECLARE v_period_id INT UNSIGNED;
  DECLARE v_published INT DEFAULT 0;
  SELECT ep.maKy INTO v_period_id FROM BaiThi ep WHERE ep.maBaiThi=OLD.maBaiThi LIMIT 1;
  SELECT COUNT(*) INTO v_published FROM SuKienCongBo pe
    WHERE pe.maKy=v_period_id AND pe.loaiCongBo='exam_results' AND pe.trangThai='published';
  IF v_published > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Điểm thi đã công bố và bị khóa.'; END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `dongnhapdiem`
--

CREATE TABLE `dongnhapdiem` (
  `maDong` bigint(20) UNSIGNED NOT NULL,
  `maDotNhap` bigint(20) UNSIGNED NOT NULL,
  `soDong` int(10) UNSIGNED NOT NULL,
  `soPhach` varchar(50) DEFAULT NULL,
  `diemThanhPhan1` decimal(5,2) DEFAULT NULL,
  `diemThanhPhan2` decimal(5,2) DEFAULT NULL,
  `tongDiem` decimal(5,2) DEFAULT NULL,
  `thongBaoLoi` text DEFAULT NULL,
  `hopLe` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dotnhapdiem`
--

CREATE TABLE `dotnhapdiem` (
  `maDotNhap` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoan` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `mamonthi` int(10) UNSIGNED NOT NULL,
  `tenTep` varchar(255) NOT NULL,
  `soDongHopLe` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `soDongKhongHopLe` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `trangThai` enum('previewed','saved','failed') NOT NULL DEFAULT 'previewed',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dotxettuyen`
--

CREATE TABLE `dotxettuyen` (
  `maDotXetTuyen` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `trangThai` enum('draft','calculated','blocked','finalized') NOT NULL DEFAULT 'draft',
  `maTaiKhoanThucHien` bigint(20) UNSIGNED NOT NULL,
  `ngayTinhDiem` datetime DEFAULT NULL,
  `ngayChotKetQua` datetime DEFAULT NULL,
  `lyDoBiChan` text DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dotxettuyen`
--

INSERT INTO `dotxettuyen` (`maDotXetTuyen`, `maKy`, `trangThai`, `maTaiKhoanThucHien`, `ngayTinhDiem`, `ngayChotKetQua`, `lyDoBiChan`, `ngayTao`, `ngayCapNhat`) VALUES
(76, 377, 'finalized', 2, '2026-10-29 11:24:33', '2026-10-29 11:25:36', NULL, '2026-10-29 11:24:33', '2026-10-29 11:25:36'),
(77, 378, 'finalized', 2, '2026-10-29 15:06:58', '2026-10-29 15:07:13', NULL, '2026-10-29 15:06:58', '2026-10-29 15:07:13'),
(78, 379, 'finalized', 2, '2026-11-29 13:20:42', '2026-11-29 13:20:42', NULL, '2026-11-29 13:20:42', '2026-11-29 13:20:42'),
(79, 380, 'finalized', 2, '2026-11-29 23:13:39', '2026-11-29 23:15:04', NULL, '2026-11-29 23:13:39', '2026-11-29 23:15:04');

-- --------------------------------------------------------

--
-- Table structure for table `hoidong`
--

CREATE TABLE `hoidong` (
  `maHoiDong` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `loaiHoiDong` enum('invigilation','grading','appeal','question') NOT NULL,
  `tenHoiDong` varchar(200) NOT NULL,
  `maDiaDiemThi` int(10) UNSIGNED DEFAULT NULL,
  `thoigianBatDau` datetime DEFAULT NULL,
  `thoigianKetThuc` datetime DEFAULT NULL,
  `diaDiem` varchar(255) DEFAULT NULL,
  `trangThai` enum('draft','established','cancelled') NOT NULL DEFAULT 'established',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hoidong`
--

INSERT INTO `hoidong` (`maHoiDong`, `maKy`, `loaiHoiDong`, `tenHoiDong`, `maDiaDiemThi`, `thoigianBatDau`, `thoigianKetThuc`, `diaDiem`, `trangThai`, `ngayTao`, `ngayCapNhat`) VALUES
(355, 377, 'invigilation', 'Phụ Kiện Túi Sách', 298, '2026-10-28 23:17:00', '2026-10-31 23:17:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-28 23:17:34', '2026-10-28 23:17:34'),
(356, 377, 'grading', 'Cham Thi', NULL, '2026-10-29 09:46:00', '2026-11-20 09:20:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 09:46:55', '2026-10-29 09:46:55'),
(357, 377, 'question', 'Ra đề Toán', NULL, '2026-10-30 09:47:00', '2026-10-31 09:47:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 09:52:46', '2026-10-29 09:52:46'),
(358, 377, 'question', 'Ra đề Văn', NULL, '2026-10-31 09:53:00', '2026-11-07 09:53:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 09:53:56', '2026-10-29 09:53:56'),
(359, 377, 'question', 'Ra đề Anh', NULL, '2026-10-30 09:54:00', '2026-10-31 09:54:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 09:54:32', '2026-10-29 09:54:32'),
(360, 377, 'appeal', 'Phúc Khảo Van', NULL, '2026-10-30 10:55:00', '2026-11-06 10:55:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 10:55:21', '2026-10-29 10:55:21'),
(361, 378, 'question', 'Ra đề Toán', NULL, '2026-10-29 14:50:00', '2026-11-01 14:50:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 14:50:11', '2026-10-29 14:50:11'),
(362, 378, 'grading', 'Cham Thi', NULL, '2026-10-29 14:53:00', '2026-10-30 14:53:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 14:53:23', '2026-10-29 14:53:23'),
(363, 378, 'appeal', 'Phúc Khảo Toán', NULL, '2026-10-29 14:57:00', '2026-10-30 14:57:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 14:57:28', '2026-10-29 14:57:28'),
(364, 379, 'invigilation', 'Coi Thi DT1', 300, '2026-10-29 15:29:00', '2026-10-29 15:35:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 15:29:39', '2026-10-29 15:29:39'),
(365, 379, 'question', 'hoi dong ra de tphcm 01', NULL, '2026-10-16 15:35:00', '2026-10-23 15:36:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 15:36:34', '2026-10-29 15:36:34'),
(366, 379, 'grading', 'Cham Thi', NULL, '2026-10-29 15:36:00', '2026-10-31 15:37:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 15:37:12', '2026-10-29 15:37:12'),
(367, 379, 'appeal', 'Phuvcs Khao', NULL, '2026-10-23 15:37:00', '2026-10-30 15:37:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 15:37:37', '2026-10-29 15:37:37'),
(368, 379, 'question', 'hoi dong ra de tphcm 02', NULL, '2026-10-21 03:46:00', '2026-10-30 15:46:00', '4 Nguyễn Văn Bảo', 'established', '2026-10-29 15:47:18', '2026-10-29 15:47:18'),
(375, 380, 'invigilation', 'Coi Thi DT1', 301, '2026-11-29 22:44:00', '2026-11-30 22:44:00', '4 Nguyễn Văn Bảo', 'established', '2026-11-29 22:44:47', '2026-11-29 22:44:47'),
(376, 380, 'grading', 'Cham Thi Van', NULL, '2026-11-29 22:48:00', '2026-12-06 22:48:00', '4 Nguyễn Văn Bảo', 'established', '2026-11-29 22:49:35', '2026-11-29 22:49:35'),
(377, 380, 'appeal', 'Phúc Khảo Văn', NULL, '2026-11-29 23:02:00', '2026-11-30 23:02:00', '4 Nguyễn Văn Bảo', 'established', '2026-11-29 23:02:35', '2026-11-29 23:02:35'),
(378, 381, 'invigilation', 'Trường THCS Nguyễn Du', 303, NULL, NULL, NULL, 'established', '2026-11-30 15:31:19', '2026-11-30 15:31:19'),
(382, 381, 'grading', 'Trường THCS Nguyễn Du', NULL, NULL, NULL, NULL, 'established', '2026-11-30 15:51:50', '2026-11-30 15:51:50');

-- --------------------------------------------------------

--
-- Table structure for table `ketquaphuckhao`
--

CREATE TABLE `ketquaphuckhao` (
  `maKetQuaPhucKhao` bigint(20) UNSIGNED NOT NULL,
  `maPhieuPhucKhao` bigint(20) UNSIGNED NOT NULL,
  `diemCu` decimal(5,2) NOT NULL,
  `diemMoi` decimal(5,2) NOT NULL,
  `maTaiKhoanCham` bigint(20) UNSIGNED DEFAULT NULL,
  `lyDo` text NOT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ketquaphuckhao`
--

INSERT INTO `ketquaphuckhao` (`maKetQuaPhucKhao`, `maPhieuPhucKhao`, `diemCu`, `diemMoi`, `maTaiKhoanCham`, `lyDo`, `ngayTao`) VALUES
(104, 245, 5.00, 7.00, 2033, 'abc', '2026-10-29 11:07:24'),
(105, 246, 0.50, 10.00, 2037, 'NÂNG', '2026-10-29 15:04:19'),
(106, 249, 1.25, 10.00, 2052, 'tày nâng', '2026-11-29 23:04:37');

-- --------------------------------------------------------

--
-- Table structure for table `ketquaxettuyensinh`
--

CREATE TABLE `ketquaxettuyensinh` (
  `maKetQua` bigint(20) UNSIGNED NOT NULL,
  `maDotXetTuyen` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maNguyenVong` bigint(20) UNSIGNED DEFAULT NULL,
  `matruong` int(10) UNSIGNED DEFAULT NULL,
  `nguyenVongTrungTuyen` int(10) UNSIGNED DEFAULT NULL,
  `tongDiemThi` decimal(8,2) NOT NULL,
  `diemUuTien` decimal(6,2) NOT NULL DEFAULT 0.00,
  `tongDiemXetTuyen` decimal(8,2) NOT NULL,
  `thuHang` int(10) UNSIGNED DEFAULT NULL,
  `trangthai` enum('admitted','not_admitted','unprocessed') NOT NULL DEFAULT 'unprocessed',
  `trangThaiNhapHoc` enum('pending','confirmed') NOT NULL DEFAULT 'pending',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ketquaxettuyensinh`
--

INSERT INTO `ketquaxettuyensinh` (`maKetQua`, `maDotXetTuyen`, `maKy`, `maThiSinh`, `maNguyenVong`, `matruong`, `nguyenVongTrungTuyen`, `tongDiemThi`, `diemUuTien`, `tongDiemXetTuyen`, `thuHang`, `trangthai`, `trangThaiNhapHoc`, `ngayTao`, `ngayCapNhat`) VALUES
(126, 76, 377, 1235, 2440, 294, 1, 19.25, 0.00, 19.25, 1, 'admitted', 'pending', '2026-10-29 11:24:33', '2026-10-29 11:24:33'),
(127, 76, 377, 1235, 2441, 292, 2, 19.25, 0.00, 19.25, NULL, 'not_admitted', 'pending', '2026-10-29 11:24:33', '2026-10-29 11:24:33'),
(128, 76, 377, 1235, 2442, 293, 3, 19.25, 0.00, 19.25, NULL, 'not_admitted', 'pending', '2026-10-29 11:24:33', '2026-10-29 11:24:33'),
(129, 77, 378, 1235, 2443, 294, 1, 11.00, 0.00, 11.00, NULL, 'unprocessed', 'pending', '2026-10-29 15:06:58', '2026-10-29 15:06:58'),
(130, 77, 378, 1235, 2444, 292, 2, 11.00, 0.00, 11.00, NULL, 'unprocessed', 'pending', '2026-10-29 15:06:58', '2026-10-29 15:06:58'),
(131, 77, 378, 1235, 2445, 293, 3, 11.00, 0.00, 11.00, NULL, 'unprocessed', 'pending', '2026-10-29 15:06:58', '2026-10-29 15:06:58'),
(132, 77, 378, 1958, 2446, 294, 1, 22.00, 0.00, 22.00, 1, 'admitted', 'pending', '2026-10-29 15:06:58', '2026-10-29 15:06:58'),
(133, 77, 378, 1958, 2447, 292, 2, 22.00, 0.00, 22.00, NULL, 'not_admitted', 'pending', '2026-10-29 15:06:58', '2026-10-29 15:06:58'),
(134, 77, 378, 1958, 2448, 293, 3, 22.00, 0.00, 22.00, NULL, 'not_admitted', 'pending', '2026-10-29 15:06:58', '2026-10-29 15:06:58'),
(135, 78, 379, 1877, 2452, 292, 1, 10.00, 0.00, 10.00, NULL, 'unprocessed', 'pending', '2026-11-29 13:20:42', '2026-11-29 13:20:42'),
(136, 78, 379, 1877, 2453, 294, 2, 10.00, 0.00, 10.00, NULL, 'unprocessed', 'pending', '2026-11-29 13:20:42', '2026-11-29 13:20:42'),
(137, 78, 379, 1877, 2454, 293, 3, 10.00, 0.00, 10.00, NULL, 'unprocessed', 'pending', '2026-11-29 13:20:42', '2026-11-29 13:20:42'),
(138, 79, 380, 1235, 2455, 294, 1, 10.00, 0.00, 10.00, 1, 'admitted', 'confirmed', '2026-11-29 23:13:39', '2026-11-29 23:22:20'),
(139, 79, 380, 1235, 2456, 292, 2, 10.00, 0.00, 10.00, NULL, 'not_admitted', 'pending', '2026-11-29 23:13:39', '2026-11-29 23:13:39'),
(140, 79, 380, 1235, 2457, 293, 3, 10.00, 0.00, 10.00, NULL, 'not_admitted', 'pending', '2026-11-29 23:13:39', '2026-11-29 23:13:39');

-- --------------------------------------------------------

--
-- Table structure for table `kytuyensinh`
--

CREATE TABLE `kytuyensinh` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `tenKy` varchar(150) NOT NULL,
  `namHoc` varchar(20) NOT NULL,
  `phuongThucTuyenSinh` varchar(100) DEFAULT NULL,
  `noiDungKeHoach` text DEFAULT NULL,
  `thoigianMoDangKy` datetime DEFAULT NULL,
  `thoigianDongDangKy` datetime DEFAULT NULL,
  `giaidoan` enum('draft','published','closed') NOT NULL DEFAULT 'draft',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `thoigianBatDauNhapHoc` datetime DEFAULT NULL,
  `hanXanNhanNhapHoc` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kytuyensinh`
--

INSERT INTO `kytuyensinh` (`maKy`, `tenKy`, `namHoc`, `phuongThucTuyenSinh`, `noiDungKeHoach`, `thoigianMoDangKy`, `thoigianDongDangKy`, `giaidoan`, `ngayTao`, `ngayCapNhat`, `thoigianBatDauNhapHoc`, `hanXanNhanNhapHoc`) VALUES
(375, '[MÔ PHỎNG] Tuyển sinh lớp 10 thường TP.HCM 2026-2027', '2026-2027', 'Thi tuyển lớp 10 thường', 'Kỳ tuyển sinh mô phỏng với 720 học sinh giả lập, đã công bố để đăng ký nguyện vọng.', '2026-10-25 08:00:00', '2026-11-15 17:00:00', 'closed', '2026-10-20 23:54:10', '2026-10-28 23:06:05', NULL, NULL),
(377, 'Test1', '2026-2027', 'Thi tuyển lớp 10 thường', 'dsfghjsfgh', NULL, NULL, 'closed', '2026-10-28 23:02:21', '2026-10-29 14:33:17', NULL, NULL),
(378, 'ThucHanh29/10', '2026-2027', 'Thi tuyển lớp 10 thường', '', NULL, NULL, 'closed', '2026-10-29 14:33:53', '2026-10-29 15:25:08', NULL, NULL),
(379, 'ThucHanh29/10_TH3', '2026-2027', 'Thi tuyển lớp 10 thường', '', NULL, NULL, 'closed', '2026-10-29 15:25:36', '2026-11-29 14:00:49', NULL, NULL),
(380, 'Trường THCS Nguyễn Du', '2026-2027', 'Thi tuyển lớp 10 thường', 'ẻt', '2026-11-15 13:44:00', '2026-11-27 13:44:00', 'closed', '2026-11-29 13:46:34', '2026-11-30 15:26:16', '2026-12-20 13:45:00', '2026-12-28 13:45:00'),
(381, 'Tuyển sinh 10', '2026-2027', 'Thi tuyển lớp 10 thường', 'c', NULL, NULL, 'published', '2026-11-30 15:26:35', '2026-11-30 15:28:03', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lichsuphancongcoithi`
--

CREATE TABLE `lichsuphancongcoithi` (
  `maLichSu` bigint(20) UNSIGNED NOT NULL,
  `maPhanCong` bigint(20) UNSIGNED NOT NULL,
  `maPhongThi` int(10) UNSIGNED NOT NULL,
  `mamon` int(10) UNSIGNED NOT NULL,
  `maCanBo` bigint(20) UNSIGNED NOT NULL,
  `viTri` enum('invigilator_1','invigilator_2') NOT NULL,
  `loaiSuKien` enum('assigned','replaced') NOT NULL,
  `ngayGhiNhan` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `monthi`
--

CREATE TABLE `monthi` (
  `mamonthi` int(10) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maSoMon` varchar(30) NOT NULL,
  `tenmonthi` varchar(100) NOT NULL,
  `lichthi` date DEFAULT NULL,
  `gioBatDau` time DEFAULT NULL,
  `gioKetThuc` time DEFAULT NULL,
  `diemToiDa` decimal(5,2) DEFAULT NULL,
  `soThanhPhanDiem` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `trangThai` enum('draft','scheduled','completed') NOT NULL DEFAULT 'draft'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `monthi`
--

INSERT INTO `monthi` (`mamonthi`, `maKy`, `maSoMon`, `tenmonthi`, `lichthi`, `gioBatDau`, `gioKetThuc`, `diemToiDa`, `soThanhPhanDiem`, `trangThai`) VALUES
(398, 377, 'VAN', 'Ngữ văn', '2026-10-15', '09:43:00', '11:43:00', 10.00, 1, 'scheduled'),
(399, 377, 'TOAN', 'Toán', '2026-10-12', '09:44:00', '11:44:00', 10.00, 1, 'scheduled'),
(400, 377, 'NN', 'Ngoại ngữ', '2026-10-31', '09:47:00', '11:17:00', 10.00, 1, 'scheduled'),
(401, 378, 'VAN', 'Ngữ văn', '2026-10-08', '14:40:00', '16:40:00', 10.00, 1, 'scheduled'),
(402, 378, 'TOAN', 'Toán', '2026-10-16', '14:41:00', '16:41:00', 10.00, 1, 'scheduled'),
(403, 378, 'NN', 'Ngoại ngữ', '2026-10-25', '14:42:00', '16:12:00', 10.00, 1, 'scheduled'),
(404, 379, 'VAN', 'Ngữ văn', '2026-10-09', '15:37:00', '17:37:00', 10.00, 1, 'scheduled'),
(405, 379, 'TOAN', 'Toán', '2026-10-24', '15:37:00', '17:37:00', 10.00, 1, 'scheduled'),
(406, 379, 'NN', 'Ngoại ngữ', '2026-10-30', '15:36:00', '17:06:00', 10.00, 1, 'scheduled'),
(407, 380, 'VAN', 'Ngữ văn', '2026-11-29', '17:01:00', '19:01:00', 10.00, 1, 'scheduled'),
(408, 381, 'VAN', 'Ngữ văn', '2026-11-25', '15:34:00', '17:34:00', 10.00, 1, 'scheduled');

-- --------------------------------------------------------

--
-- Table structure for table `monthihoidong`
--

CREATE TABLE `monthihoidong` (
  `maHoiDong` bigint(20) UNSIGNED NOT NULL,
  `mamonthi` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `monthihoidong`
--

INSERT INTO `monthihoidong` (`maHoiDong`, `mamonthi`) VALUES
(352, 395),
(352, 396),
(352, 397),
(353, 395),
(353, 396),
(353, 397),
(354, 395),
(354, 396),
(354, 397),
(356, 398),
(356, 399),
(356, 400),
(357, 399),
(358, 398),
(359, 400),
(360, 398),
(361, 401),
(362, 401),
(362, 402),
(362, 403),
(363, 402),
(365, 406),
(366, 404),
(366, 405),
(366, 406),
(367, 404),
(368, 406),
(370, 407),
(374, 407),
(376, 407),
(377, 407),
(379, 408),
(382, 408);

-- --------------------------------------------------------

--
-- Table structure for table `nguyenvong`
--

CREATE TABLE `nguyenvong` (
  `maNguyenVong` bigint(20) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maTruong` int(10) UNSIGNED NOT NULL,
  `thutuUuTien` int(10) UNSIGNED NOT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nguyenvong`
--

INSERT INTO `nguyenvong` (`maNguyenVong`, `maThiSinh`, `maKy`, `maTruong`, `thutuUuTien`, `ngayTao`, `ngayCapNhat`) VALUES
(2440, 1235, 377, 294, 1, '2026-10-29 10:27:44', '2026-10-29 10:27:44'),
(2441, 1235, 377, 292, 2, '2026-10-29 10:27:44', '2026-10-29 10:27:44'),
(2442, 1235, 377, 293, 3, '2026-10-29 10:27:44', '2026-10-29 10:27:44'),
(2443, 1235, 378, 294, 1, '2026-10-29 14:35:28', '2026-10-29 14:35:28'),
(2444, 1235, 378, 292, 2, '2026-10-29 14:35:28', '2026-10-29 14:35:28'),
(2445, 1235, 378, 293, 3, '2026-10-29 14:35:28', '2026-10-29 14:35:28'),
(2446, 1958, 378, 294, 1, '2026-10-29 14:37:23', '2026-10-29 14:37:23'),
(2447, 1958, 378, 292, 2, '2026-10-29 14:37:23', '2026-10-29 14:37:23'),
(2448, 1958, 378, 293, 3, '2026-10-29 14:37:23', '2026-10-29 14:37:23'),
(2452, 1877, 379, 292, 1, '2026-10-29 15:44:37', '2026-10-29 15:44:37'),
(2453, 1877, 379, 294, 2, '2026-10-29 15:44:37', '2026-10-29 15:44:37'),
(2454, 1877, 379, 293, 3, '2026-10-29 15:44:37', '2026-10-29 15:44:37'),
(2455, 1235, 380, 294, 1, '2026-11-29 22:25:03', '2026-11-29 22:25:03'),
(2456, 1235, 380, 292, 2, '2026-11-29 22:25:03', '2026-11-29 22:25:03'),
(2457, 1235, 380, 293, 3, '2026-11-29 22:25:03', '2026-11-29 22:25:03');

-- --------------------------------------------------------

--
-- Table structure for table `nhatkykytuyensinh`
--

CREATE TABLE `nhatkykytuyensinh` (
  `maSuKien` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maTaiKhoanThucHien` bigint(20) UNSIGNED DEFAULT NULL,
  `hanhDong` varchar(30) NOT NULL,
  `chiTiet` longtext NOT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nhatkykytuyensinh`
--

INSERT INTO `nhatkykytuyensinh` (`maSuKien`, `maKy`, `maTaiKhoanThucHien`, `hanhDong`, `chiTiet`, `ngayTao`) VALUES
(1, 375, 2, 'save_draft', '{\"settings\":{\"name\":\"[MÔ PHỎNG] Tuyển sinh lớp 10 thường TP.HCM 2026-2027\",\"academic_year\":\"2026-2027\",\"plan_content\":\"Bản nháp phục vụ dự án với 720 học sinh giả lập. Thời hạn và chỉ tiêu chưa thiết lập; không phải kỳ tuyển sinh chính thức.\",\"mode\":\"simulation\",\"source_url\":\"https:\\/\\/storage-edu.vnpt.vn\\/edu-vtu\\/503\\/2025\\/2026\\/TUYENSINH2026\\/2027\\/1700-Ke_hoach_tuyen_sinh_ban_hanh.pdf\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}}', '2026-10-20 23:54:10'),
(2, 375, 2, 'quota_saved', '{\"quotas\":{\"294\":100,\"293\":299}}', '2026-10-23 14:32:13'),
(10, 377, 2, 'save_draft', '{\"settings\":{\"name\":\"Test1\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"official\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}}', '2026-10-28 23:02:21'),
(11, 377, 2, 'save_draft', '{\"settings\":{\"name\":\"Test1\",\"academic_year\":\"2026-2027\",\"plan_content\":\"dsfghjsfgh\",\"mode\":\"official\",\"source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}}', '2026-10-28 23:03:11'),
(12, 377, 2, 'quota_saved', '{\"quotas\":{\"294\":100,\"292\":200,\"293\":300}}', '2026-10-28 23:03:51'),
(13, 375, 2, 'closed', '{\"previous\":\"published\"}', '2026-10-28 23:06:05'),
(14, 377, 2, 'published', '{\"previous\":\"draft\"}', '2026-10-28 23:06:14'),
(15, 377, 2, 'quota_published', '[]', '2026-10-28 23:14:06'),
(16, 377, 2, 'quota_published', '[]', '2026-10-28 23:15:06'),
(17, 377, 2, 'quota_published', '[]', '2026-10-28 23:15:08'),
(18, 377, 2, 'exam_schedule', '{\"subject\":\"VAN\",\"start\":\"2026-10-15 09:43:00\",\"end\":\"2026-10-15 11:43:00\"}', '2026-10-29 09:41:22'),
(19, 377, 2, 'exam_schedule', '{\"subject\":\"TOAN\",\"start\":\"2026-10-12 09:44:00\",\"end\":\"2026-10-12 11:44:00\"}', '2026-10-29 09:41:41'),
(20, 377, 2, 'exam_schedule', '{\"subject\":\"NN\",\"start\":\"2026-10-31 09:47:00\",\"end\":\"2026-10-31 11:17:00\"}', '2026-10-29 09:41:56'),
(21, 377, 2, 'exam_released', '{\"students\":1}', '2026-10-29 10:13:50'),
(22, 377, 2, 'grading_assign', '{\"subject\":399,\"papers\":1}', '2026-10-29 10:39:34'),
(23, 377, 2, 'grading_assign', '{\"subject\":398,\"papers\":1}', '2026-10-29 10:43:48'),
(24, 377, 2, 'grading_assign', '{\"subject\":400,\"papers\":1}', '2026-10-29 10:43:52'),
(25, 377, 2, 'grading_review', '{\"students\":1}', '2026-10-29 10:44:27'),
(26, 377, 2, 'selection_calculated', '{\"run\":76,\"status\":\"calculated\",\"admitted\":1}', '2026-10-29 11:24:33'),
(27, 377, 2, 'selection_review', '{\"run\":76}', '2026-10-29 11:25:31'),
(28, 377, 2, 'closed', '{\"previous\":\"published\"}', '2026-10-29 14:33:17'),
(29, 378, 2, 'save_draft', '{\"settings\":{\"name\":\"ThucHanh29\\/10\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"official\",\"source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}}', '2026-10-29 14:33:53'),
(30, 378, 2, 'quota_saved', '{\"quotas\":{\"294\":100,\"292\":200,\"293\":300}}', '2026-10-29 14:34:18'),
(31, 378, 2, 'published', '{\"previous\":\"draft\"}', '2026-10-29 14:35:15'),
(32, 378, 2, 'exam_schedule', '{\"subject\":\"VAN\",\"start\":\"2026-10-08 14:40:00\",\"end\":\"2026-10-08 16:40:00\"}', '2026-10-29 14:38:19'),
(33, 378, 2, 'exam_schedule', '{\"subject\":\"TOAN\",\"start\":\"2026-10-16 14:41:00\",\"end\":\"2026-10-16 16:41:00\"}', '2026-10-29 14:38:28'),
(34, 378, 2, 'exam_schedule', '{\"subject\":\"NN\",\"start\":\"2026-10-25 14:42:00\",\"end\":\"2026-10-25 16:12:00\"}', '2026-10-29 14:38:39'),
(35, 378, 2, 'exam_released', '{\"students\":2}', '2026-10-29 14:40:27'),
(36, 378, 2, 'grading_assign', '{\"subject\":401,\"papers\":2}', '2026-10-29 14:54:52'),
(37, 378, 2, 'grading_assign', '{\"subject\":402,\"papers\":2}', '2026-10-29 14:54:56'),
(38, 378, 2, 'grading_assign', '{\"subject\":403,\"papers\":2}', '2026-10-29 14:55:00'),
(39, 378, 2, 'selection_calculated', '{\"run\":77,\"status\":\"calculated\",\"admitted\":1}', '2026-10-29 15:06:58'),
(40, 378, 2, 'selection_review', '{\"run\":77}', '2026-10-29 15:07:10'),
(41, 378, 2, 'closed', '{\"previous\":\"published\"}', '2026-10-29 15:25:08'),
(42, 379, 2, 'save_draft', '{\"settings\":{\"name\":\"ThucHanh29\\/10_TH3\",\"academic_year\":\"2026-2027\",\"plan_content\":\"\",\"mode\":\"simulation\",\"source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"schedule_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"quota_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"appeal_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"enrollment_source_url\":\"https:\\/\\/chatgpt.com\\/g\\/g-p-6ad8882a10a081918bcd7edf093b61ee-tuyen-sinh-10\\/c\\/6adafe87-2fbc-83ec-9b32-ff6c26847734\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}}', '2026-10-29 15:25:36'),
(43, 379, 2, 'quota_saved', '{\"quotas\":{\"294\":100,\"292\":200,\"293\":300}}', '2026-10-29 15:27:46'),
(44, 379, 2, 'published', '{\"previous\":\"draft\"}', '2026-10-29 15:28:13'),
(45, 379, 2, 'exam_schedule', '{\"subject\":\"VAN\",\"start\":\"2026-10-09 15:37:00\",\"end\":\"2026-10-09 17:37:00\"}', '2026-10-29 15:34:27'),
(46, 379, 2, 'exam_schedule', '{\"subject\":\"TOAN\",\"start\":\"2026-10-24 15:37:00\",\"end\":\"2026-10-24 17:37:00\"}', '2026-10-29 15:34:37'),
(47, 379, 2, 'exam_schedule', '{\"subject\":\"NN\",\"start\":\"2026-10-30 15:36:00\",\"end\":\"2026-10-30 17:06:00\"}', '2026-10-29 15:34:43'),
(48, 379, 2, 'exam_released', '{\"students\":1}', '2026-10-29 15:38:05'),
(49, 379, 2, 'grading_assign', '{\"subject\":404,\"papers\":1}', '2026-10-29 15:49:33'),
(50, 379, 2, 'grading_assign', '{\"subject\":405,\"papers\":1}', '2026-10-29 15:50:54'),
(51, 379, 2, 'grading_assign', '{\"subject\":406,\"papers\":1}', '2026-10-29 15:50:58'),
(52, 379, 2, 'selection_calculated', '{\"run\":78,\"status\":\"calculated\",\"admitted\":0}', '2026-11-29 13:20:42'),
(53, 379, 2, 'selection_review', '{\"run\":78}', '2026-11-29 13:20:42'),
(54, 380, 2, 'save_draft', '{\"settings\":{\"name\":\"Trường THCS Nguyễn Du\",\"academic_year\":\"2026-2027\",\"plan_content\":\"ẻt\",\"mode\":\"official\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":\"2026-11-15 13:44:00\",\"registration_end\":\"2026-11-27 13:44:00\",\"adjustment_start\":\"2026-11-28 13:44:00\",\"adjustment_end\":\"2026-12-03 13:45:00\",\"appeal_start\":\"2026-12-13 13:45:00\",\"appeal_end\":\"2026-12-14 13:45:00\",\"enrollment_start\":\"2026-12-20 13:45:00\",\"enrollment_end\":\"2026-12-28 13:45:00\",\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}}', '2026-11-29 13:46:34'),
(55, 380, 2, 'save_draft', '{\"settings\":{\"name\":\"Trường THCS Nguyễn Du\",\"academic_year\":\"2026-2027\",\"plan_content\":\"ẻt\",\"mode\":\"official\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":\"2026-11-15 13:44:00\",\"registration_end\":\"2026-11-27 13:44:00\",\"adjustment_start\":\"2026-11-28 13:44:00\",\"adjustment_end\":\"2026-12-03 13:45:00\",\"appeal_start\":\"2026-12-13 13:45:00\",\"appeal_end\":\"2026-12-14 13:45:00\",\"enrollment_start\":\"2026-12-20 13:45:00\",\"enrollment_end\":\"2026-12-28 13:45:00\",\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":false}}', '2026-11-29 13:46:51'),
(56, 380, 2, 'save_draft', '{\"settings\":{\"name\":\"Trường THCS Nguyễn Du\",\"academic_year\":\"2026-2027\",\"plan_content\":\"ẻt\",\"mode\":\"official\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":\"2026-11-15 13:44:00\",\"registration_end\":\"2026-11-27 13:44:00\",\"adjustment_start\":\"2026-11-28 13:44:00\",\"adjustment_end\":\"2026-12-03 13:45:00\",\"appeal_start\":\"2026-12-13 13:45:00\",\"appeal_end\":\"2026-12-14 13:45:00\",\"enrollment_start\":\"2026-12-20 13:45:00\",\"enrollment_end\":\"2026-12-28 13:45:00\",\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}}', '2026-11-29 13:46:55'),
(57, 380, 2, 'save_draft', '{\"settings\":{\"name\":\"Trường THCS Nguyễn Du\",\"academic_year\":\"2026-2027\",\"plan_content\":\"ẻt\",\"mode\":\"simulation\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":\"2026-11-15 13:44:00\",\"registration_end\":\"2026-11-27 13:44:00\",\"adjustment_start\":\"2026-11-28 13:44:00\",\"adjustment_end\":\"2026-12-03 13:45:00\",\"appeal_start\":\"2026-12-13 13:45:00\",\"appeal_end\":\"2026-12-14 13:45:00\",\"enrollment_start\":\"2026-12-20 13:45:00\",\"enrollment_end\":\"2026-12-28 13:45:00\",\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}}', '2026-11-29 13:47:33'),
(58, 380, 2, 'quota_saved', '{\"quotas\":{\"294\":100,\"292\":50,\"293\":299}}', '2026-11-29 14:00:32'),
(59, 379, 2, 'closed', '{\"previous\":\"published\"}', '2026-11-29 14:00:49'),
(60, 380, 2, 'published', '{\"previous\":\"draft\"}', '2026-11-29 14:00:53'),
(61, 380, 2, 'exam_schedule', '{\"subject\":\"VAN\",\"start\":\"2026-11-29 17:01:00\",\"end\":\"2026-11-29 19:01:00\"}', '2026-11-29 14:01:10'),
(62, 380, 2, 'exam_released', '{\"students\":1}', '2026-11-29 22:53:56'),
(63, 380, 2, 'selection_calculated', '{\"run\":79,\"status\":\"calculated\",\"admitted\":1}', '2026-11-29 23:13:39'),
(64, 380, 2, 'selection_review', '{\"run\":79}', '2026-11-29 23:15:04'),
(65, 380, 1311, 'enrollment_confirmed', '{\"candidate\":1235,\"result\":138,\"school\":294,\"receipt\":\"F56BFA015532412C0F0FC7F2A6F71351\"}', '2026-11-29 23:22:20'),
(66, 380, 2, 'closed', '{\"previous\":\"published\"}', '2026-11-30 15:26:16'),
(67, 381, 2, 'save_draft', '{\"settings\":{\"name\":\"Tuyển sinh 10\",\"academic_year\":\"2026-2027\",\"plan_content\":\"c\",\"mode\":\"official\",\"source_url\":\"\",\"schedule_source_url\":\"\",\"quota_source_url\":\"\",\"appeal_source_url\":\"\",\"enrollment_source_url\":\"\",\"registration_start\":null,\"registration_end\":null,\"adjustment_start\":null,\"adjustment_end\":null,\"appeal_start\":null,\"appeal_end\":null,\"enrollment_start\":null,\"enrollment_end\":null,\"policy_id\":\"hcm_regular_2026_v1\",\"reviewed\":true}}', '2026-11-30 15:26:35'),
(68, 381, 2, 'quota_saved', '{\"quotas\":{\"294\":100,\"292\":50,\"293\":299}}', '2026-11-30 15:26:50'),
(69, 381, 2, 'published', '{\"previous\":\"draft\"}', '2026-11-30 15:28:03'),
(70, 381, 2, 'exam_schedule', '{\"subject\":\"VAN\",\"start\":\"2026-11-25 15:34:00\",\"end\":\"2026-11-25 17:34:00\"}', '2026-11-30 15:28:17');

-- --------------------------------------------------------

--
-- Table structure for table `nhatkysuadiem`
--

CREATE TABLE `nhatkysuadiem` (
  `maNhatKy` bigint(20) UNSIGNED NOT NULL,
  `maBaiThi` bigint(20) UNSIGNED NOT NULL,
  `maPhieuPhucKhao` bigint(20) UNSIGNED NOT NULL,
  `diemCu` decimal(5,2) NOT NULL,
  `diemMoi` decimal(5,2) NOT NULL,
  `maTaiKhoanSua` bigint(20) UNSIGNED NOT NULL,
  `lyDo` text NOT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `nhatkysuadiem`
--

INSERT INTO `nhatkysuadiem` (`maNhatKy`, `maBaiThi`, `maPhieuPhucKhao`, `diemCu`, `diemMoi`, `maTaiKhoanSua`, `lyDo`, `ngayTao`) VALUES
(21, 2510, 245, 5.00, 7.00, 2033, 'abc', '2026-10-29 11:07:24'),
(22, 2515, 246, 0.50, 10.00, 2037, 'NÂNG', '2026-10-29 15:04:19'),
(23, 2521, 249, 1.25, 10.00, 2052, 'tày nâng', '2026-11-29 23:04:37');

-- --------------------------------------------------------

--
-- Table structure for table `nhomdoituonguutien`
--

CREATE TABLE `nhomdoituonguutien` (
  `maNhom` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `tenNhom` varchar(100) DEFAULT NULL,
  `diemUuTien` decimal(6,2) NOT NULL DEFAULT 0.00,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `phanbodiadiemthi`
--

CREATE TABLE `phanbodiadiemthi` (
  `maPhanBo` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maDiaDiemThi` int(10) UNSIGNED NOT NULL,
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phanbodiadiemthi`
--

INSERT INTO `phanbodiadiemthi` (`maPhanBo`, `maKy`, `maThiSinh`, `maDiaDiemThi`, `ngayPhanCong`) VALUES
(728, 377, 1235, 298, '2026-10-29 00:52:13'),
(729, 378, 1235, 299, '2026-10-29 14:39:46'),
(730, 378, 1958, 299, '2026-10-29 14:39:46'),
(731, 379, 1877, 300, '2026-10-29 15:37:53'),
(732, 380, 1235, 301, '2026-11-29 22:25:22');

-- --------------------------------------------------------

--
-- Table structure for table `phancongchamphuckhao`
--

CREATE TABLE `phancongchamphuckhao` (
  `maPhanCong` bigint(20) UNSIGNED NOT NULL,
  `maPhieuPhucKhao` bigint(20) UNSIGNED NOT NULL,
  `maThanhVien` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoanPhanCong` bigint(20) UNSIGNED NOT NULL,
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phancongchamphuckhao`
--

INSERT INTO `phancongchamphuckhao` (`maPhanCong`, `maPhieuPhucKhao`, `maThanhVien`, `maTaiKhoanPhanCong`, `ngayPhanCong`) VALUES
(124, 245, 428, 2, '2026-10-29 10:55:44'),
(125, 246, 432, 2, '2026-10-29 14:57:43'),
(126, 249, 452, 2052, '2026-11-29 23:04:01');

-- --------------------------------------------------------

--
-- Table structure for table `phancongchamthi`
--

CREATE TABLE `phancongchamthi` (
  `maPhanCong` bigint(20) UNSIGNED NOT NULL,
  `maBaiThi` bigint(20) UNSIGNED NOT NULL,
  `maThanhVien` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoanPhanCong` bigint(20) UNSIGNED NOT NULL,
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phancongchamthi`
--

INSERT INTO `phancongchamthi` (`maPhanCong`, `maBaiThi`, `maThanhVien`, `maTaiKhoanPhanCong`, `ngayPhanCong`) VALUES
(62, 2509, 421, 2, '2026-10-29 10:39:34'),
(63, 2510, 421, 2, '2026-10-29 10:43:48'),
(64, 2511, 420, 2, '2026-10-29 10:43:52'),
(65, 2512, 431, 2, '2026-10-29 14:54:52'),
(66, 2513, 431, 2, '2026-10-29 14:54:52'),
(67, 2514, 431, 2, '2026-10-29 14:54:56'),
(68, 2515, 431, 2, '2026-10-29 14:54:56'),
(69, 2516, 431, 2, '2026-10-29 14:55:00'),
(70, 2517, 431, 2, '2026-10-29 14:55:00'),
(71, 2518, 438, 2, '2026-10-29 15:49:33'),
(72, 2519, 438, 2, '2026-10-29 15:50:54'),
(73, 2520, 438, 2, '2026-10-29 15:50:58'),
(74, 2521, 451, 2051, '2026-11-29 22:55:57');

-- --------------------------------------------------------

--
-- Table structure for table `phanphongthi`
--

CREATE TABLE `phanphongthi` (
  `maPhanPhong` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maDiaDiemThi` int(10) UNSIGNED NOT NULL,
  `maPhongThi` int(10) UNSIGNED NOT NULL,
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phanphongthi`
--

INSERT INTO `phanphongthi` (`maPhanPhong`, `maKy`, `maThiSinh`, `maDiaDiemThi`, `maPhongThi`, `ngayPhanCong`) VALUES
(846, 377, 1235, 298, 349, '2026-10-29 09:42:50'),
(847, 378, 1235, 299, 350, '2026-10-29 14:40:01'),
(848, 378, 1958, 299, 350, '2026-10-29 14:40:01'),
(849, 379, 1877, 300, 352, '2026-10-29 15:37:53'),
(850, 380, 1235, 301, 353, '2026-11-29 22:27:29');

-- --------------------------------------------------------

--
-- Table structure for table `phieuphuckhao`
--

CREATE TABLE `phieuphuckhao` (
  `maPhieu` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maBaiThi` bigint(20) UNSIGNED NOT NULL,
  `mamonthi` int(10) UNSIGNED NOT NULL,
  `diemGoc` decimal(5,2) NOT NULL,
  `lydo` text NOT NULL,
  `tongLePhi` decimal(12,2) DEFAULT NULL,
  `trangThaiThanhToan` enum('not_required','pending','paid','failed') NOT NULL DEFAULT 'not_required',
  `trangThaiXuLy` enum('pending','grading','completed','cancelled') NOT NULL DEFAULT 'pending',
  `ngayDangKy` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayHoanThanh` datetime DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phieuphuckhao`
--

INSERT INTO `phieuphuckhao` (`maPhieu`, `maKy`, `maThiSinh`, `maBaiThi`, `mamonthi`, `diemGoc`, `lydo`, `tongLePhi`, `trangThaiThanhToan`, `trangThaiXuLy`, `ngayDangKy`, `ngayHoanThanh`, `ngayTao`, `ngayCapNhat`) VALUES
(245, 377, 1235, 2510, 398, 5.00, 'sdfghjcvbn', NULL, 'not_required', 'completed', '2026-10-29 10:52:52', '2026-10-29 11:07:24', '2026-10-29 10:52:52', '2026-10-29 11:07:24'),
(246, 378, 1958, 2515, 402, 0.50, 'không biết', NULL, 'not_required', 'completed', '2026-10-29 14:56:25', '2026-10-29 15:04:19', '2026-10-29 14:56:25', '2026-10-29 15:04:19'),
(247, 379, 1877, 2518, 404, 5.00, 'em thấy điểm thi chấm chưa chính xác', NULL, 'not_required', 'pending', '2026-10-29 15:53:05', NULL, '2026-10-29 15:53:05', '2026-10-29 15:53:05'),
(248, 379, 1877, 2520, 406, 10.00, 'em thấy điểm chưa đúng theo', NULL, 'not_required', 'pending', '2026-10-29 15:53:30', NULL, '2026-10-29 15:53:30', '2026-10-29 15:53:30'),
(249, 380, 1235, 2521, 407, 1.25, '123', NULL, 'not_required', 'completed', '2026-11-29 23:01:24', '2026-11-29 23:04:37', '2026-11-29 23:01:24', '2026-11-29 23:04:37');

-- --------------------------------------------------------

--
-- Table structure for table `phieuxacnhannhaphoc`
--

CREATE TABLE `phieuxacnhannhaphoc` (
  `maPhieu` bigint(20) UNSIGNED NOT NULL,
  `maKetQua` bigint(20) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `matruong` int(10) UNSIGNED NOT NULL,
  `ngayxacnhan` datetime NOT NULL DEFAULT current_timestamp(),
  `maKy` int(10) UNSIGNED DEFAULT NULL,
  `maTaiKhoanThucHien` bigint(20) UNSIGNED DEFAULT NULL,
  `maBienNhan` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phieuxacnhannhaphoc`
--

INSERT INTO `phieuxacnhannhaphoc` (`maPhieu`, `maKetQua`, `maThiSinh`, `matruong`, `ngayxacnhan`, `maKy`, `maTaiKhoanThucHien`, `maBienNhan`) VALUES
(21, 138, 1235, 294, '2026-11-29 23:22:20', 380, 1311, 'F56BFA015532412C0F0FC7F2A6F71351');

-- --------------------------------------------------------

--
-- Table structure for table `phieuyeucaudieuchinhhoso`
--

CREATE TABLE `phieuyeucaudieuchinhhoso` (
  `maYeuCau` bigint(20) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoanGui` bigint(20) UNSIGNED NOT NULL,
  `giatricu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`giatricu`)),
  `giatrimoi` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`giatrimoi`)),
  `lyDoYeuCau` text NOT NULL,
  `fileminhchung` varchar(500) DEFAULT NULL,
  `trangthai` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `maTaiKhoanDuyet` bigint(20) UNSIGNED DEFAULT NULL,
  `lydotuchoi` text DEFAULT NULL,
  `ngayduyet` datetime DEFAULT NULL,
  `ngaygui` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `phongthi`
--

CREATE TABLE `phongthi` (
  `maPhongThi` int(10) UNSIGNED NOT NULL,
  `maDiaDiemThi` int(10) UNSIGNED NOT NULL,
  `maSoPhong` varchar(30) NOT NULL,
  `tenPhongThi` varchar(100) NOT NULL,
  `succhua` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `trangthai` enum('draft','ready','assigned','completed') NOT NULL DEFAULT 'draft'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phongthi`
--

INSERT INTO `phongthi` (`maPhongThi`, `maDiaDiemThi`, `maSoPhong`, `tenPhongThi`, `succhua`, `trangthai`) VALUES
(349, 298, 'P02', 'Phụ Kiện Túi Sách', 24, 'ready'),
(350, 299, 'P01', 'Phong Thi SO 1', 10, 'ready'),
(351, 299, 'P02', 'Phong Thi SO 2', 10, 'ready'),
(352, 300, 'P01', 'Phong Thi 1', 10, 'ready'),
(353, 301, 'P01', 'Phòng 1', 24, 'ready');

-- --------------------------------------------------------

--
-- Table structure for table `quyenhan`
--

CREATE TABLE `quyenhan` (
  `maQuyen` bigint(20) UNSIGNED NOT NULL,
  `maSoQuyen` varchar(150) NOT NULL,
  `tenQuyen` varchar(200) NOT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quyenhan`
--

INSERT INTO `quyenhan` (`maQuyen`, `maSoQuyen`, `tenQuyen`, `ngayTao`) VALUES
(1, 'staff.manage', 'Quản lý danh sách cán bộ - giáo viên', '2026-09-18 23:45:51'),
(2, 'staff.create', 'Thêm thông tin cán bộ - giáo viên', '2026-09-18 23:45:51'),
(3, 'staff.update', 'Sửa thông tin cán bộ - giáo viên', '2026-09-18 23:45:51'),
(4, 'staff.delete', 'Xóa thông tin cán bộ - giáo viên', '2026-09-18 23:45:51'),
(5, 'candidate.manage', 'Quản lý danh sách thí sinh/học sinh', '2026-09-18 23:56:34'),
(6, 'candidate.create', 'Thêm thí sinh/học sinh', '2026-09-18 23:56:34'),
(7, 'candidate.update', 'Sửa thí sinh/học sinh', '2026-09-18 23:56:34'),
(8, 'candidate.delete', 'Xóa thí sinh/học sinh', '2026-09-18 23:56:34'),
(9, 'adjustment.submit', 'Gửi yêu cầu điều chỉnh hồ sơ', '2026-09-18 23:56:34'),
(10, 'adjustment.review', 'Duyệt yêu cầu điều chỉnh hồ sơ', '2026-09-18 23:56:34'),
(11, 'aspiration.manage', 'Đăng ký nguyện vọng', '2026-09-18 23:56:34'),
(12, 'exam_card.view', 'Xem thẻ dự thi', '2026-09-18 23:56:34'),
(13, 'exam.manage', 'Quản lý điểm thi/phòng thi/môn thi', '2026-09-19 21:12:52'),
(14, 'exam.allocate', 'Phân bố và sắp xếp thí sinh', '2026-09-19 21:12:52'),
(15, 'invigilation.assign', 'Phân công cán bộ coi thi', '2026-09-19 21:12:52'),
(16, 'paper.manage', 'Quản lý phách', '2026-09-19 21:12:52'),
(17, 'score.enter', 'Nhập điểm', '2026-09-19 21:12:52'),
(18, 'appeal.submit', 'Đăng ký phúc khảo', '2026-09-19 21:41:57'),
(19, 'appeal.view', 'Theo dõi trạng thái phúc khảo', '2026-09-19 21:41:57'),
(20, 'appeal.manage', 'Cập nhật kết quả phúc khảo', '2026-09-19 21:41:57'),
(21, 'admission.manage', 'Xét tuyển thí sinh', '2026-09-19 22:07:40'),
(22, 'admission.view', 'Xem kết quả xét tuyển', '2026-09-19 22:07:40'),
(23, 'enrollment.confirm', 'Xác nhận nhập học', '2026-09-19 22:07:40'),
(24, 'publication.manage', 'Công bố điểm thi và kết quả tuyển sinh', '2026-09-19 22:17:34'),
(25, 'results.view', 'Xem điểm thi và kết quả xét tuyển', '2026-09-19 22:17:34'),
(26, 'quota.view', 'Xem chỉ tiêu tuyển sinh', '2026-09-19 22:17:34'),
(27, 'statistics.view', 'Xem thống kê tuyển sinh', '2026-09-19 22:17:34'),
(28, 'admitted.view', 'Xem/Tải danh sách học sinh trúng tuyển', '2026-09-19 22:17:34'),
(29, 'school.manage', 'Quản lý trường THCS, THPT', '2026-09-19 23:56:04'),
(30, 'council.manage', 'Thành lập và quản lý các hội đồng kỳ thi', '2026-09-20 02:00:48'),
(32, 'quota.manage', 'Đặt chỉ tiêu tuyển sinh', '2026-11-29 13:16:10'),
(33, 'room.assign', 'Sắp xếp thí sinh vào phòng thi', '2026-11-29 13:16:10');

-- --------------------------------------------------------

--
-- Table structure for table `sobaodanhduthi`
--

CREATE TABLE `sobaodanhduthi` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `soThuTu` int(10) UNSIGNED NOT NULL,
  `soBaoDanh` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sobaodanhduthi`
--

INSERT INTO `sobaodanhduthi` (`maKy`, `maThiSinh`, `soThuTu`, `soBaoDanh`) VALUES
(377, 1235, 1, 'HCM26000001'),
(378, 1235, 2, 'HCM26000002'),
(378, 1958, 1, 'HCM26000001'),
(379, 1877, 1, 'HCM26000001'),
(380, 1235, 1, 'HCM26000001');

-- --------------------------------------------------------

--
-- Table structure for table `sukiencongbo`
--

CREATE TABLE `sukiencongbo` (
  `maSuKien` bigint(20) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `loaiCongBo` enum('exam_results','admission_results') NOT NULL,
  `trangThai` enum('published','cancelled') NOT NULL DEFAULT 'published',
  `maTaiKhoanCongBo` bigint(20) UNSIGNED NOT NULL,
  `ngayCongBo` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sukiencongbo`
--

INSERT INTO `sukiencongbo` (`maSuKien`, `maKy`, `loaiCongBo`, `trangThai`, `maTaiKhoanCongBo`, `ngayCongBo`, `ngayTao`) VALUES
(169, 377, 'exam_results', 'published', 2, '2026-10-29 10:45:43', '2026-10-29 10:45:43'),
(170, 377, 'admission_results', 'published', 2, '2026-10-29 11:25:36', '2026-10-29 11:25:36'),
(171, 378, 'exam_results', 'published', 2, '2026-10-29 14:56:02', '2026-10-29 14:56:02'),
(172, 378, 'admission_results', 'published', 2, '2026-10-29 15:07:13', '2026-10-29 15:07:13'),
(173, 379, 'exam_results', 'published', 2, '2026-10-29 15:51:27', '2026-10-29 15:51:27'),
(174, 379, 'admission_results', 'published', 2, '2026-11-29 13:20:42', '2026-11-29 13:20:42'),
(175, 380, 'exam_results', 'published', 2, '2026-11-29 22:59:23', '2026-11-29 22:59:23'),
(176, 380, 'admission_results', 'published', 2, '2026-11-29 23:15:04', '2026-11-29 23:15:04');

-- --------------------------------------------------------

--
-- Table structure for table `taikhoan`
--

CREATE TABLE `taikhoan` (
  `maTaiKhoan` bigint(20) UNSIGNED NOT NULL,
  `tentaikhoan` varchar(100) NOT NULL,
  `matKhau` varchar(255) NOT NULL,
  `hoTen` varchar(150) DEFAULT NULL,
  `vaitro` varchar(100) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `soDienThoai` varchar(30) DEFAULT NULL,
  `trangThai` tinyint(1) NOT NULL DEFAULT 1,
  `lanDangNhapCuoi` datetime DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `batBuocDoiMatKhau` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `taikhoan`
--

INSERT INTO `taikhoan` (`maTaiKhoan`, `tentaikhoan`, `matKhau`, `hoTen`, `vaitro`, `email`, `soDienThoai`, `trangThai`, `lanDangNhapCuoi`, `ngayTao`, `ngayCapNhat`, `batBuocDoiMatKhau`) VALUES
(2, 'test_so_gdtd', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', NULL, 'so_gdtd', NULL, NULL, 1, '2026-11-30 16:06:01', '2026-09-20 00:13:48', '2026-11-30 16:06:01', 0),
(1311, '079211700001', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Văn An', 'candidate', 'thcs_nguyen_du.9a1.01@example.com', '0960000001', 1, '2026-11-29 22:56:29', '2026-10-18 00:00:12', '2026-11-29 22:56:29', 0),
(1312, '079311700002', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Thị Ánh', 'candidate', 'thcs_nguyen_du.9a1.02@example.com', '0960000002', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1313, '079211700003', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Văn Bình', 'candidate', 'thcs_nguyen_du.9a1.03@example.com', '0960000003', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1314, '079311700004', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Thị Bích', 'candidate', 'thcs_nguyen_du.9a1.04@example.com', '0960000004', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1315, '079211700005', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Văn Cường', 'candidate', 'thcs_nguyen_du.9a1.05@example.com', '0960000005', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1316, '079311700006', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Thị Chi', 'candidate', 'thcs_nguyen_du.9a1.06@example.com', '0960000006', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1317, '079211700007', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Văn Dũng', 'candidate', 'thcs_nguyen_du.9a1.07@example.com', '0960000007', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1318, '079311700008', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Thị Dung', 'candidate', 'thcs_nguyen_du.9a1.08@example.com', '0960000008', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1319, '079211700009', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Văn Đạt', 'candidate', 'thcs_nguyen_du.9a1.09@example.com', '0960000009', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1320, '079311700010', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Thị Duyên', 'candidate', 'thcs_nguyen_du.9a1.10@example.com', '0960000010', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1321, '079211700011', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Văn Duy', 'candidate', 'thcs_nguyen_du.9a1.11@example.com', '0960000011', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1322, '079311700012', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Thị Giang', 'candidate', 'thcs_nguyen_du.9a1.12@example.com', '0960000012', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1323, '079211700013', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Văn Giang', 'candidate', 'thcs_nguyen_du.9a1.13@example.com', '0960000013', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1324, '079311700014', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Thị Hà', 'candidate', 'thcs_nguyen_du.9a1.14@example.com', '0960000014', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1325, '079211700015', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Văn Hải', 'candidate', 'thcs_nguyen_du.9a1.15@example.com', '0960000015', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1326, '079311700016', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Thị Hân', 'candidate', 'thcs_nguyen_du.9a1.16@example.com', '0960000016', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1327, '079211700017', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Văn Hiếu', 'candidate', 'thcs_nguyen_du.9a1.17@example.com', '0960000017', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1328, '079311700018', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Thị Hằng', 'candidate', 'thcs_nguyen_du.9a1.18@example.com', '0960000018', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1329, '079211700019', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Văn Hoàng', 'candidate', 'thcs_nguyen_du.9a1.19@example.com', '0960000019', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1330, '079311700020', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Thị Hạnh', 'candidate', 'thcs_nguyen_du.9a1.20@example.com', '0960000020', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1331, '079211700021', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Văn Huy', 'candidate', 'thcs_nguyen_du.9a1.21@example.com', '0960000021', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1332, '079311700022', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Thị Hoa', 'candidate', 'thcs_nguyen_du.9a1.22@example.com', '0960000022', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1333, '079211700023', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Văn Hùng', 'candidate', 'thcs_nguyen_du.9a1.23@example.com', '0960000023', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1334, '079311700024', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Thị Hương', 'candidate', 'thcs_nguyen_du.9a1.24@example.com', '0960000024', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1335, '079211700025', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Văn Hưng', 'candidate', 'thcs_nguyen_du.9a1.25@example.com', '0960000025', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1336, '079311700026', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Thị Huyền', 'candidate', 'thcs_nguyen_du.9a1.26@example.com', '0960000026', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1337, '079211700027', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Văn Khoa', 'candidate', 'thcs_nguyen_du.9a1.27@example.com', '0960000027', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1338, '079311700028', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Thị Lan', 'candidate', 'thcs_nguyen_du.9a1.28@example.com', '0960000028', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1339, '079211700029', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Văn Khang', 'candidate', 'thcs_nguyen_du.9a1.29@example.com', '0960000029', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1340, '079311700030', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Thị Linh', 'candidate', 'thcs_nguyen_du.9a1.30@example.com', '0960000030', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1341, '079211700031', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Văn Khôi', 'candidate', 'thcs_nguyen_du.9a1.31@example.com', '0960000031', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1342, '079311700032', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Thị Mai', 'candidate', 'thcs_nguyen_du.9a1.32@example.com', '0960000032', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1343, '079211700033', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Văn Lâm', 'candidate', 'thcs_nguyen_du.9a1.33@example.com', '0960000033', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1344, '079311700034', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Thị My', 'candidate', 'thcs_nguyen_du.9a1.34@example.com', '0960000034', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1345, '079211700035', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Văn Long', 'candidate', 'thcs_nguyen_du.9a1.35@example.com', '0960000035', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1346, '079311700036', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Thị Ngân', 'candidate', 'thcs_nguyen_du.9a1.36@example.com', '0960000036', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1347, '079211700037', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Văn Minh', 'candidate', 'thcs_nguyen_du.9a1.37@example.com', '0960000037', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1348, '079311700038', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Thị Nhung', 'candidate', 'thcs_nguyen_du.9a1.38@example.com', '0960000038', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1349, '079211700039', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Văn Nam', 'candidate', 'thcs_nguyen_du.9a1.39@example.com', '0960000039', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1350, '079311700040', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Thị Trang', 'candidate', 'thcs_nguyen_du.9a1.40@example.com', '0960000040', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1351, '079211700041', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Hữu An', 'candidate', 'thcs_nguyen_du.9a2.01@example.com', '0960000041', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1352, '079311700042', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Ngọc Ánh', 'candidate', 'thcs_nguyen_du.9a2.02@example.com', '0960000042', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1353, '079211700043', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Hữu Bình', 'candidate', 'thcs_nguyen_du.9a2.03@example.com', '0960000043', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1354, '079311700044', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Ngọc Bích', 'candidate', 'thcs_nguyen_du.9a2.04@example.com', '0960000044', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1355, '079211700045', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Hữu Cường', 'candidate', 'thcs_nguyen_du.9a2.05@example.com', '0960000045', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1356, '079311700046', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Ngọc Chi', 'candidate', 'thcs_nguyen_du.9a2.06@example.com', '0960000046', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1357, '079211700047', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Hữu Dũng', 'candidate', 'thcs_nguyen_du.9a2.07@example.com', '0960000047', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1358, '079311700048', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Ngọc Dung', 'candidate', 'thcs_nguyen_du.9a2.08@example.com', '0960000048', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1359, '079211700049', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Hữu Đạt', 'candidate', 'thcs_nguyen_du.9a2.09@example.com', '0960000049', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1360, '079311700050', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Ngọc Duyên', 'candidate', 'thcs_nguyen_du.9a2.10@example.com', '0960000050', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1361, '079211700051', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Hữu Duy', 'candidate', 'thcs_nguyen_du.9a2.11@example.com', '0960000051', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1362, '079311700052', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Ngọc Giang', 'candidate', 'thcs_nguyen_du.9a2.12@example.com', '0960000052', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1363, '079211700053', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Hữu Giang', 'candidate', 'thcs_nguyen_du.9a2.13@example.com', '0960000053', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1364, '079311700054', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Ngọc Hà', 'candidate', 'thcs_nguyen_du.9a2.14@example.com', '0960000054', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1365, '079211700055', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Hữu Hải', 'candidate', 'thcs_nguyen_du.9a2.15@example.com', '0960000055', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1366, '079311700056', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Ngọc Hân', 'candidate', 'thcs_nguyen_du.9a2.16@example.com', '0960000056', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1367, '079211700057', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Hữu Hiếu', 'candidate', 'thcs_nguyen_du.9a2.17@example.com', '0960000057', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1368, '079311700058', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Ngọc Hằng', 'candidate', 'thcs_nguyen_du.9a2.18@example.com', '0960000058', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1369, '079211700059', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Hữu Hoàng', 'candidate', 'thcs_nguyen_du.9a2.19@example.com', '0960000059', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1370, '079311700060', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Ngọc Hạnh', 'candidate', 'thcs_nguyen_du.9a2.20@example.com', '0960000060', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1371, '079211700061', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Hữu Huy', 'candidate', 'thcs_nguyen_du.9a2.21@example.com', '0960000061', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1372, '079311700062', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Ngọc Hoa', 'candidate', 'thcs_nguyen_du.9a2.22@example.com', '0960000062', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1373, '079211700063', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Hữu Hùng', 'candidate', 'thcs_nguyen_du.9a2.23@example.com', '0960000063', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1374, '079311700064', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Ngọc Hương', 'candidate', 'thcs_nguyen_du.9a2.24@example.com', '0960000064', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1375, '079211700065', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Hữu Hưng', 'candidate', 'thcs_nguyen_du.9a2.25@example.com', '0960000065', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1376, '079311700066', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Ngọc Huyền', 'candidate', 'thcs_nguyen_du.9a2.26@example.com', '0960000066', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1377, '079211700067', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Hữu Khoa', 'candidate', 'thcs_nguyen_du.9a2.27@example.com', '0960000067', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1378, '079311700068', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Ngọc Lan', 'candidate', 'thcs_nguyen_du.9a2.28@example.com', '0960000068', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1379, '079211700069', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Hữu Khang', 'candidate', 'thcs_nguyen_du.9a2.29@example.com', '0960000069', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1380, '079311700070', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Ngọc Linh', 'candidate', 'thcs_nguyen_du.9a2.30@example.com', '0960000070', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1381, '079211700071', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Hữu Khôi', 'candidate', 'thcs_nguyen_du.9a2.31@example.com', '0960000071', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1382, '079311700072', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Ngọc Mai', 'candidate', 'thcs_nguyen_du.9a2.32@example.com', '0960000072', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1383, '079211700073', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Hữu Lâm', 'candidate', 'thcs_nguyen_du.9a2.33@example.com', '0960000073', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1384, '079311700074', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Ngọc My', 'candidate', 'thcs_nguyen_du.9a2.34@example.com', '0960000074', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1385, '079211700075', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Hữu Long', 'candidate', 'thcs_nguyen_du.9a2.35@example.com', '0960000075', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1386, '079311700076', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Ngọc Ngân', 'candidate', 'thcs_nguyen_du.9a2.36@example.com', '0960000076', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1387, '079211700077', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Hữu Minh', 'candidate', 'thcs_nguyen_du.9a2.37@example.com', '0960000077', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1388, '079311700078', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Ngọc Nhung', 'candidate', 'thcs_nguyen_du.9a2.38@example.com', '0960000078', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1389, '079211700079', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Hữu Nam', 'candidate', 'thcs_nguyen_du.9a2.39@example.com', '0960000079', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1390, '079311700080', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Ngọc Trang', 'candidate', 'thcs_nguyen_du.9a2.40@example.com', '0960000080', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1391, '079211700081', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Đức An', 'candidate', 'thcs_nguyen_du.9a3.01@example.com', '0960000081', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1392, '079311700082', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Kim Ánh', 'candidate', 'thcs_nguyen_du.9a3.02@example.com', '0960000082', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1393, '079211700083', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Đức Bình', 'candidate', 'thcs_nguyen_du.9a3.03@example.com', '0960000083', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1394, '079311700084', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Kim Bích', 'candidate', 'thcs_nguyen_du.9a3.04@example.com', '0960000084', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1395, '079211700085', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Đức Cường', 'candidate', 'thcs_nguyen_du.9a3.05@example.com', '0960000085', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1396, '079311700086', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Kim Chi', 'candidate', 'thcs_nguyen_du.9a3.06@example.com', '0960000086', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1397, '079211700087', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Đức Dũng', 'candidate', 'thcs_nguyen_du.9a3.07@example.com', '0960000087', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1398, '079311700088', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Kim Dung', 'candidate', 'thcs_nguyen_du.9a3.08@example.com', '0960000088', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1399, '079211700089', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Đức Đạt', 'candidate', 'thcs_nguyen_du.9a3.09@example.com', '0960000089', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1400, '079311700090', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Kim Duyên', 'candidate', 'thcs_nguyen_du.9a3.10@example.com', '0960000090', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1401, '079211700091', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Đức Duy', 'candidate', 'thcs_nguyen_du.9a3.11@example.com', '0960000091', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1402, '079311700092', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Kim Giang', 'candidate', 'thcs_nguyen_du.9a3.12@example.com', '0960000092', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1403, '079211700093', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Đức Giang', 'candidate', 'thcs_nguyen_du.9a3.13@example.com', '0960000093', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1404, '079311700094', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Kim Hà', 'candidate', 'thcs_nguyen_du.9a3.14@example.com', '0960000094', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1405, '079211700095', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Đức Hải', 'candidate', 'thcs_nguyen_du.9a3.15@example.com', '0960000095', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1406, '079311700096', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Kim Hân', 'candidate', 'thcs_nguyen_du.9a3.16@example.com', '0960000096', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1407, '079211700097', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Đức Hiếu', 'candidate', 'thcs_nguyen_du.9a3.17@example.com', '0960000097', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1408, '079311700098', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Kim Hằng', 'candidate', 'thcs_nguyen_du.9a3.18@example.com', '0960000098', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1409, '079211700099', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Đức Hoàng', 'candidate', 'thcs_nguyen_du.9a3.19@example.com', '0960000099', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1410, '079311700100', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Kim Hạnh', 'candidate', 'thcs_nguyen_du.9a3.20@example.com', '0960000100', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1411, '079211700101', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Đức Huy', 'candidate', 'thcs_nguyen_du.9a3.21@example.com', '0960000101', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1412, '079311700102', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Kim Hoa', 'candidate', 'thcs_nguyen_du.9a3.22@example.com', '0960000102', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1413, '079211700103', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Đức Hùng', 'candidate', 'thcs_nguyen_du.9a3.23@example.com', '0960000103', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1414, '079311700104', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Kim Hương', 'candidate', 'thcs_nguyen_du.9a3.24@example.com', '0960000104', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1415, '079211700105', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Đức Hưng', 'candidate', 'thcs_nguyen_du.9a3.25@example.com', '0960000105', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1416, '079311700106', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Kim Huyền', 'candidate', 'thcs_nguyen_du.9a3.26@example.com', '0960000106', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1417, '079211700107', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Đức Khoa', 'candidate', 'thcs_nguyen_du.9a3.27@example.com', '0960000107', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1418, '079311700108', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Kim Lan', 'candidate', 'thcs_nguyen_du.9a3.28@example.com', '0960000108', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1419, '079211700109', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Đức Khang', 'candidate', 'thcs_nguyen_du.9a3.29@example.com', '0960000109', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1420, '079311700110', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Kim Linh', 'candidate', 'thcs_nguyen_du.9a3.30@example.com', '0960000110', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1421, '079211700111', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Đức Khôi', 'candidate', 'thcs_nguyen_du.9a3.31@example.com', '0960000111', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1422, '079311700112', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Kim Mai', 'candidate', 'thcs_nguyen_du.9a3.32@example.com', '0960000112', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1423, '079211700113', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Đức Lâm', 'candidate', 'thcs_nguyen_du.9a3.33@example.com', '0960000113', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1424, '079311700114', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Kim My', 'candidate', 'thcs_nguyen_du.9a3.34@example.com', '0960000114', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1425, '079211700115', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Đức Long', 'candidate', 'thcs_nguyen_du.9a3.35@example.com', '0960000115', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1426, '079311700116', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Kim Ngân', 'candidate', 'thcs_nguyen_du.9a3.36@example.com', '0960000116', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1427, '079211700117', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Đức Minh', 'candidate', 'thcs_nguyen_du.9a3.37@example.com', '0960000117', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1428, '079311700118', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Kim Nhung', 'candidate', 'thcs_nguyen_du.9a3.38@example.com', '0960000118', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1429, '079211700119', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Đức Nam', 'candidate', 'thcs_nguyen_du.9a3.39@example.com', '0960000119', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1430, '079311700120', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Kim Trang', 'candidate', 'thcs_nguyen_du.9a3.40@example.com', '0960000120', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1431, '079211700121', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Đình An', 'candidate', 'thcs_nguyen_du.9a4.01@example.com', '0960000121', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1432, '079311700122', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Mai Ánh', 'candidate', 'thcs_nguyen_du.9a4.02@example.com', '0960000122', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1433, '079211700123', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Đình Bình', 'candidate', 'thcs_nguyen_du.9a4.03@example.com', '0960000123', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1434, '079311700124', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Mai Bích', 'candidate', 'thcs_nguyen_du.9a4.04@example.com', '0960000124', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1435, '079211700125', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Đình Cường', 'candidate', 'thcs_nguyen_du.9a4.05@example.com', '0960000125', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1436, '079311700126', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Mai Chi', 'candidate', 'thcs_nguyen_du.9a4.06@example.com', '0960000126', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1437, '079211700127', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Đình Dũng', 'candidate', 'thcs_nguyen_du.9a4.07@example.com', '0960000127', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1438, '079311700128', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Mai Dung', 'candidate', 'thcs_nguyen_du.9a4.08@example.com', '0960000128', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1439, '079211700129', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Đình Đạt', 'candidate', 'thcs_nguyen_du.9a4.09@example.com', '0960000129', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1440, '079311700130', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Mai Duyên', 'candidate', 'thcs_nguyen_du.9a4.10@example.com', '0960000130', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1441, '079211700131', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Đình Duy', 'candidate', 'thcs_nguyen_du.9a4.11@example.com', '0960000131', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1442, '079311700132', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Mai Giang', 'candidate', 'thcs_nguyen_du.9a4.12@example.com', '0960000132', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1443, '079211700133', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Đình Giang', 'candidate', 'thcs_nguyen_du.9a4.13@example.com', '0960000133', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1444, '079311700134', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Mai Hà', 'candidate', 'thcs_nguyen_du.9a4.14@example.com', '0960000134', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1445, '079211700135', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Đình Hải', 'candidate', 'thcs_nguyen_du.9a4.15@example.com', '0960000135', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1446, '079311700136', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Mai Hân', 'candidate', 'thcs_nguyen_du.9a4.16@example.com', '0960000136', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1447, '079211700137', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Đình Hiếu', 'candidate', 'thcs_nguyen_du.9a4.17@example.com', '0960000137', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1448, '079311700138', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Mai Hằng', 'candidate', 'thcs_nguyen_du.9a4.18@example.com', '0960000138', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1449, '079211700139', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Đình Hoàng', 'candidate', 'thcs_nguyen_du.9a4.19@example.com', '0960000139', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1450, '079311700140', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Mai Hạnh', 'candidate', 'thcs_nguyen_du.9a4.20@example.com', '0960000140', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1451, '079211700141', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Đình Huy', 'candidate', 'thcs_nguyen_du.9a4.21@example.com', '0960000141', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1452, '079311700142', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Mai Hoa', 'candidate', 'thcs_nguyen_du.9a4.22@example.com', '0960000142', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1453, '079211700143', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Đình Hùng', 'candidate', 'thcs_nguyen_du.9a4.23@example.com', '0960000143', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1454, '079311700144', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Mai Hương', 'candidate', 'thcs_nguyen_du.9a4.24@example.com', '0960000144', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1455, '079211700145', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Đình Hưng', 'candidate', 'thcs_nguyen_du.9a4.25@example.com', '0960000145', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1456, '079311700146', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Mai Huyền', 'candidate', 'thcs_nguyen_du.9a4.26@example.com', '0960000146', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1457, '079211700147', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Đình Khoa', 'candidate', 'thcs_nguyen_du.9a4.27@example.com', '0960000147', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1458, '079311700148', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Mai Lan', 'candidate', 'thcs_nguyen_du.9a4.28@example.com', '0960000148', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1459, '079211700149', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Đình Khang', 'candidate', 'thcs_nguyen_du.9a4.29@example.com', '0960000149', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1460, '079311700150', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Mai Linh', 'candidate', 'thcs_nguyen_du.9a4.30@example.com', '0960000150', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1461, '079211700151', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Đình Khôi', 'candidate', 'thcs_nguyen_du.9a4.31@example.com', '0960000151', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1462, '079311700152', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Mai Mai', 'candidate', 'thcs_nguyen_du.9a4.32@example.com', '0960000152', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1463, '079211700153', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Đình Lâm', 'candidate', 'thcs_nguyen_du.9a4.33@example.com', '0960000153', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1464, '079311700154', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Mai My', 'candidate', 'thcs_nguyen_du.9a4.34@example.com', '0960000154', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1465, '079211700155', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Đình Long', 'candidate', 'thcs_nguyen_du.9a4.35@example.com', '0960000155', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1466, '079311700156', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Mai Ngân', 'candidate', 'thcs_nguyen_du.9a4.36@example.com', '0960000156', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1467, '079211700157', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Đình Minh', 'candidate', 'thcs_nguyen_du.9a4.37@example.com', '0960000157', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1468, '079311700158', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Mai Nhung', 'candidate', 'thcs_nguyen_du.9a4.38@example.com', '0960000158', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1469, '079211700159', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Đình Nam', 'candidate', 'thcs_nguyen_du.9a4.39@example.com', '0960000159', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1470, '079311700160', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Mai Trang', 'candidate', 'thcs_nguyen_du.9a4.40@example.com', '0960000160', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1471, '079211700161', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Quang An', 'candidate', 'thcs_nguyen_du.9a5.01@example.com', '0960000161', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1472, '079311700162', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Phương Ánh', 'candidate', 'thcs_nguyen_du.9a5.02@example.com', '0960000162', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1473, '079211700163', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Quang Bình', 'candidate', 'thcs_nguyen_du.9a5.03@example.com', '0960000163', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1474, '079311700164', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Phương Bích', 'candidate', 'thcs_nguyen_du.9a5.04@example.com', '0960000164', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1475, '079211700165', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Quang Cường', 'candidate', 'thcs_nguyen_du.9a5.05@example.com', '0960000165', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1476, '079311700166', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Phương Chi', 'candidate', 'thcs_nguyen_du.9a5.06@example.com', '0960000166', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1477, '079211700167', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Quang Dũng', 'candidate', 'thcs_nguyen_du.9a5.07@example.com', '0960000167', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1478, '079311700168', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Phương Dung', 'candidate', 'thcs_nguyen_du.9a5.08@example.com', '0960000168', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1479, '079211700169', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Quang Đạt', 'candidate', 'thcs_nguyen_du.9a5.09@example.com', '0960000169', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1480, '079311700170', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Phương Duyên', 'candidate', 'thcs_nguyen_du.9a5.10@example.com', '0960000170', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1481, '079211700171', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Quang Duy', 'candidate', 'thcs_nguyen_du.9a5.11@example.com', '0960000171', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1482, '079311700172', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Phương Giang', 'candidate', 'thcs_nguyen_du.9a5.12@example.com', '0960000172', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1483, '079211700173', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Quang Giang', 'candidate', 'thcs_nguyen_du.9a5.13@example.com', '0960000173', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1484, '079311700174', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Phương Hà', 'candidate', 'thcs_nguyen_du.9a5.14@example.com', '0960000174', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1485, '079211700175', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Quang Hải', 'candidate', 'thcs_nguyen_du.9a5.15@example.com', '0960000175', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1486, '079311700176', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Phương Hân', 'candidate', 'thcs_nguyen_du.9a5.16@example.com', '0960000176', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1487, '079211700177', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Quang Hiếu', 'candidate', 'thcs_nguyen_du.9a5.17@example.com', '0960000177', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1488, '079311700178', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Phương Hằng', 'candidate', 'thcs_nguyen_du.9a5.18@example.com', '0960000178', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1489, '079211700179', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Quang Hoàng', 'candidate', 'thcs_nguyen_du.9a5.19@example.com', '0960000179', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1490, '079311700180', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Phương Hạnh', 'candidate', 'thcs_nguyen_du.9a5.20@example.com', '0960000180', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1491, '079211700181', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Quang Huy', 'candidate', 'thcs_nguyen_du.9a5.21@example.com', '0960000181', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1492, '079311700182', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Phương Hoa', 'candidate', 'thcs_nguyen_du.9a5.22@example.com', '0960000182', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1493, '079211700183', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Quang Hùng', 'candidate', 'thcs_nguyen_du.9a5.23@example.com', '0960000183', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1494, '079311700184', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Phương Hương', 'candidate', 'thcs_nguyen_du.9a5.24@example.com', '0960000184', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1495, '079211700185', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Quang Hưng', 'candidate', 'thcs_nguyen_du.9a5.25@example.com', '0960000185', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1496, '079311700186', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Phương Huyền', 'candidate', 'thcs_nguyen_du.9a5.26@example.com', '0960000186', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1497, '079211700187', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Quang Khoa', 'candidate', 'thcs_nguyen_du.9a5.27@example.com', '0960000187', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1498, '079311700188', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Phương Lan', 'candidate', 'thcs_nguyen_du.9a5.28@example.com', '0960000188', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1499, '079211700189', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Quang Khang', 'candidate', 'thcs_nguyen_du.9a5.29@example.com', '0960000189', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1500, '079311700190', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Phương Linh', 'candidate', 'thcs_nguyen_du.9a5.30@example.com', '0960000190', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1501, '079211700191', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Quang Khôi', 'candidate', 'thcs_nguyen_du.9a5.31@example.com', '0960000191', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1502, '079311700192', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Phương Mai', 'candidate', 'thcs_nguyen_du.9a5.32@example.com', '0960000192', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1503, '079211700193', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Quang Lâm', 'candidate', 'thcs_nguyen_du.9a5.33@example.com', '0960000193', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1504, '079311700194', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Phương My', 'candidate', 'thcs_nguyen_du.9a5.34@example.com', '0960000194', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1505, '079211700195', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Quang Long', 'candidate', 'thcs_nguyen_du.9a5.35@example.com', '0960000195', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1506, '079311700196', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Phương Ngân', 'candidate', 'thcs_nguyen_du.9a5.36@example.com', '0960000196', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1507, '079211700197', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Quang Minh', 'candidate', 'thcs_nguyen_du.9a5.37@example.com', '0960000197', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1508, '079311700198', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Phương Nhung', 'candidate', 'thcs_nguyen_du.9a5.38@example.com', '0960000198', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1509, '079211700199', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Quang Nam', 'candidate', 'thcs_nguyen_du.9a5.39@example.com', '0960000199', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1510, '079311700200', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Phương Trang', 'candidate', 'thcs_nguyen_du.9a5.40@example.com', '0960000200', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1511, '079211700201', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Minh An', 'candidate', 'thcs_nguyen_du.9a6.01@example.com', '0960000201', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1512, '079311700202', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Thảo Ánh', 'candidate', 'thcs_nguyen_du.9a6.02@example.com', '0960000202', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1513, '079211700203', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Minh Bình', 'candidate', 'thcs_nguyen_du.9a6.03@example.com', '0960000203', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1514, '079311700204', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Thảo Bích', 'candidate', 'thcs_nguyen_du.9a6.04@example.com', '0960000204', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1515, '079211700205', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Minh Cường', 'candidate', 'thcs_nguyen_du.9a6.05@example.com', '0960000205', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1516, '079311700206', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Thảo Chi', 'candidate', 'thcs_nguyen_du.9a6.06@example.com', '0960000206', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1517, '079211700207', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Minh Dũng', 'candidate', 'thcs_nguyen_du.9a6.07@example.com', '0960000207', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1518, '079311700208', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Thảo Dung', 'candidate', 'thcs_nguyen_du.9a6.08@example.com', '0960000208', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1519, '079211700209', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Minh Đạt', 'candidate', 'thcs_nguyen_du.9a6.09@example.com', '0960000209', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1520, '079311700210', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Thảo Duyên', 'candidate', 'thcs_nguyen_du.9a6.10@example.com', '0960000210', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1521, '079211700211', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Minh Duy', 'candidate', 'thcs_nguyen_du.9a6.11@example.com', '0960000211', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1522, '079311700212', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Thảo Giang', 'candidate', 'thcs_nguyen_du.9a6.12@example.com', '0960000212', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1523, '079211700213', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Minh Giang', 'candidate', 'thcs_nguyen_du.9a6.13@example.com', '0960000213', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1524, '079311700214', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Thảo Hà', 'candidate', 'thcs_nguyen_du.9a6.14@example.com', '0960000214', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1525, '079211700215', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Minh Hải', 'candidate', 'thcs_nguyen_du.9a6.15@example.com', '0960000215', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1526, '079311700216', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Thảo Hân', 'candidate', 'thcs_nguyen_du.9a6.16@example.com', '0960000216', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1527, '079211700217', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Minh Hiếu', 'candidate', 'thcs_nguyen_du.9a6.17@example.com', '0960000217', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1528, '079311700218', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Thảo Hằng', 'candidate', 'thcs_nguyen_du.9a6.18@example.com', '0960000218', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1529, '079211700219', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Minh Hoàng', 'candidate', 'thcs_nguyen_du.9a6.19@example.com', '0960000219', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1530, '079311700220', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Thảo Hạnh', 'candidate', 'thcs_nguyen_du.9a6.20@example.com', '0960000220', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0);
INSERT INTO `taikhoan` (`maTaiKhoan`, `tentaikhoan`, `matKhau`, `hoTen`, `vaitro`, `email`, `soDienThoai`, `trangThai`, `lanDangNhapCuoi`, `ngayTao`, `ngayCapNhat`, `batBuocDoiMatKhau`) VALUES
(1531, '079211700221', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Minh Huy', 'candidate', 'thcs_nguyen_du.9a6.21@example.com', '0960000221', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1532, '079311700222', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Thảo Hoa', 'candidate', 'thcs_nguyen_du.9a6.22@example.com', '0960000222', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1533, '079211700223', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Minh Hùng', 'candidate', 'thcs_nguyen_du.9a6.23@example.com', '0960000223', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1534, '079311700224', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Thảo Hương', 'candidate', 'thcs_nguyen_du.9a6.24@example.com', '0960000224', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1535, '079211700225', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Minh Hưng', 'candidate', 'thcs_nguyen_du.9a6.25@example.com', '0960000225', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1536, '079311700226', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Thảo Huyền', 'candidate', 'thcs_nguyen_du.9a6.26@example.com', '0960000226', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1537, '079211700227', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Minh Khoa', 'candidate', 'thcs_nguyen_du.9a6.27@example.com', '0960000227', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1538, '079311700228', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Thảo Lan', 'candidate', 'thcs_nguyen_du.9a6.28@example.com', '0960000228', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1539, '079211700229', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Minh Khang', 'candidate', 'thcs_nguyen_du.9a6.29@example.com', '0960000229', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1540, '079311700230', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Thảo Linh', 'candidate', 'thcs_nguyen_du.9a6.30@example.com', '0960000230', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1541, '079211700231', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Minh Khôi', 'candidate', 'thcs_nguyen_du.9a6.31@example.com', '0960000231', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1542, '079311700232', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Thảo Mai', 'candidate', 'thcs_nguyen_du.9a6.32@example.com', '0960000232', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1543, '079211700233', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Minh Lâm', 'candidate', 'thcs_nguyen_du.9a6.33@example.com', '0960000233', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1544, '079311700234', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Thảo My', 'candidate', 'thcs_nguyen_du.9a6.34@example.com', '0960000234', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1545, '079211700235', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Minh Long', 'candidate', 'thcs_nguyen_du.9a6.35@example.com', '0960000235', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1546, '079311700236', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Thảo Ngân', 'candidate', 'thcs_nguyen_du.9a6.36@example.com', '0960000236', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1547, '079211700237', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Minh Minh', 'candidate', 'thcs_nguyen_du.9a6.37@example.com', '0960000237', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1548, '079311700238', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Thảo Nhung', 'candidate', 'thcs_nguyen_du.9a6.38@example.com', '0960000238', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1549, '079211700239', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Minh Nam', 'candidate', 'thcs_nguyen_du.9a6.39@example.com', '0960000239', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1550, '079311700240', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Thảo Trang', 'candidate', 'thcs_nguyen_du.9a6.40@example.com', '0960000240', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1551, '079211700241', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Tuấn An', 'candidate', 'thcs_nguyen_du.9a7.01@example.com', '0960000241', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1552, '079311700242', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Khánh Ánh', 'candidate', 'thcs_nguyen_du.9a7.02@example.com', '0960000242', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1553, '079211700243', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Tuấn Bình', 'candidate', 'thcs_nguyen_du.9a7.03@example.com', '0960000243', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1554, '079311700244', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Khánh Bích', 'candidate', 'thcs_nguyen_du.9a7.04@example.com', '0960000244', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1555, '079211700245', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Tuấn Cường', 'candidate', 'thcs_nguyen_du.9a7.05@example.com', '0960000245', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1556, '079311700246', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Khánh Chi', 'candidate', 'thcs_nguyen_du.9a7.06@example.com', '0960000246', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1557, '079211700247', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Tuấn Dũng', 'candidate', 'thcs_nguyen_du.9a7.07@example.com', '0960000247', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1558, '079311700248', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Khánh Dung', 'candidate', 'thcs_nguyen_du.9a7.08@example.com', '0960000248', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1559, '079211700249', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Tuấn Đạt', 'candidate', 'thcs_nguyen_du.9a7.09@example.com', '0960000249', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1560, '079311700250', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Khánh Duyên', 'candidate', 'thcs_nguyen_du.9a7.10@example.com', '0960000250', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1561, '079211700251', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Tuấn Duy', 'candidate', 'thcs_nguyen_du.9a7.11@example.com', '0960000251', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1562, '079311700252', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Khánh Giang', 'candidate', 'thcs_nguyen_du.9a7.12@example.com', '0960000252', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1563, '079211700253', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Tuấn Giang', 'candidate', 'thcs_nguyen_du.9a7.13@example.com', '0960000253', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1564, '079311700254', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Khánh Hà', 'candidate', 'thcs_nguyen_du.9a7.14@example.com', '0960000254', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1565, '079211700255', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Tuấn Hải', 'candidate', 'thcs_nguyen_du.9a7.15@example.com', '0960000255', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1566, '079311700256', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Khánh Hân', 'candidate', 'thcs_nguyen_du.9a7.16@example.com', '0960000256', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1567, '079211700257', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Tuấn Hiếu', 'candidate', 'thcs_nguyen_du.9a7.17@example.com', '0960000257', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1568, '079311700258', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Khánh Hằng', 'candidate', 'thcs_nguyen_du.9a7.18@example.com', '0960000258', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1569, '079211700259', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Tuấn Hoàng', 'candidate', 'thcs_nguyen_du.9a7.19@example.com', '0960000259', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1570, '079311700260', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Khánh Hạnh', 'candidate', 'thcs_nguyen_du.9a7.20@example.com', '0960000260', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1571, '079211700261', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Tuấn Huy', 'candidate', 'thcs_nguyen_du.9a7.21@example.com', '0960000261', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1572, '079311700262', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Khánh Hoa', 'candidate', 'thcs_nguyen_du.9a7.22@example.com', '0960000262', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1573, '079211700263', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Tuấn Hùng', 'candidate', 'thcs_nguyen_du.9a7.23@example.com', '0960000263', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1574, '079311700264', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Khánh Hương', 'candidate', 'thcs_nguyen_du.9a7.24@example.com', '0960000264', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1575, '079211700265', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Tuấn Hưng', 'candidate', 'thcs_nguyen_du.9a7.25@example.com', '0960000265', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1576, '079311700266', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Khánh Huyền', 'candidate', 'thcs_nguyen_du.9a7.26@example.com', '0960000266', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1577, '079211700267', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Tuấn Khoa', 'candidate', 'thcs_nguyen_du.9a7.27@example.com', '0960000267', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1578, '079311700268', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Khánh Lan', 'candidate', 'thcs_nguyen_du.9a7.28@example.com', '0960000268', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1579, '079211700269', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Tuấn Khang', 'candidate', 'thcs_nguyen_du.9a7.29@example.com', '0960000269', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1580, '079311700270', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Khánh Linh', 'candidate', 'thcs_nguyen_du.9a7.30@example.com', '0960000270', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1581, '079211700271', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Tuấn Khôi', 'candidate', 'thcs_nguyen_du.9a7.31@example.com', '0960000271', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1582, '079311700272', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Khánh Mai', 'candidate', 'thcs_nguyen_du.9a7.32@example.com', '0960000272', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1583, '079211700273', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Tuấn Lâm', 'candidate', 'thcs_nguyen_du.9a7.33@example.com', '0960000273', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1584, '079311700274', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Khánh My', 'candidate', 'thcs_nguyen_du.9a7.34@example.com', '0960000274', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1585, '079211700275', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Tuấn Long', 'candidate', 'thcs_nguyen_du.9a7.35@example.com', '0960000275', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1586, '079311700276', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Khánh Ngân', 'candidate', 'thcs_nguyen_du.9a7.36@example.com', '0960000276', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1587, '079211700277', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Tuấn Minh', 'candidate', 'thcs_nguyen_du.9a7.37@example.com', '0960000277', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1588, '079311700278', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Khánh Nhung', 'candidate', 'thcs_nguyen_du.9a7.38@example.com', '0960000278', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1589, '079211700279', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Tuấn Nam', 'candidate', 'thcs_nguyen_du.9a7.39@example.com', '0960000279', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1590, '079311700280', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Khánh Trang', 'candidate', 'thcs_nguyen_du.9a7.40@example.com', '0960000280', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1591, '079211700281', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Gia An', 'candidate', 'thcs_nguyen_du.9a8.01@example.com', '0960000281', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1592, '079311700282', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Quỳnh Ánh', 'candidate', 'thcs_nguyen_du.9a8.02@example.com', '0960000282', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1593, '079211700283', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Gia Bình', 'candidate', 'thcs_nguyen_du.9a8.03@example.com', '0960000283', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1594, '079311700284', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Quỳnh Bích', 'candidate', 'thcs_nguyen_du.9a8.04@example.com', '0960000284', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1595, '079211700285', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Gia Cường', 'candidate', 'thcs_nguyen_du.9a8.05@example.com', '0960000285', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1596, '079311700286', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Quỳnh Chi', 'candidate', 'thcs_nguyen_du.9a8.06@example.com', '0960000286', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1597, '079211700287', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Gia Dũng', 'candidate', 'thcs_nguyen_du.9a8.07@example.com', '0960000287', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1598, '079311700288', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Quỳnh Dung', 'candidate', 'thcs_nguyen_du.9a8.08@example.com', '0960000288', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1599, '079211700289', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Gia Đạt', 'candidate', 'thcs_nguyen_du.9a8.09@example.com', '0960000289', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1600, '079311700290', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Quỳnh Duyên', 'candidate', 'thcs_nguyen_du.9a8.10@example.com', '0960000290', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1601, '079211700291', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Gia Duy', 'candidate', 'thcs_nguyen_du.9a8.11@example.com', '0960000291', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1602, '079311700292', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Quỳnh Giang', 'candidate', 'thcs_nguyen_du.9a8.12@example.com', '0960000292', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1603, '079211700293', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Gia Giang', 'candidate', 'thcs_nguyen_du.9a8.13@example.com', '0960000293', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1604, '079311700294', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Quỳnh Hà', 'candidate', 'thcs_nguyen_du.9a8.14@example.com', '0960000294', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1605, '079211700295', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Gia Hải', 'candidate', 'thcs_nguyen_du.9a8.15@example.com', '0960000295', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1606, '079311700296', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Quỳnh Hân', 'candidate', 'thcs_nguyen_du.9a8.16@example.com', '0960000296', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1607, '079211700297', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Gia Hiếu', 'candidate', 'thcs_nguyen_du.9a8.17@example.com', '0960000297', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1608, '079311700298', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Quỳnh Hằng', 'candidate', 'thcs_nguyen_du.9a8.18@example.com', '0960000298', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1609, '079211700299', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Gia Hoàng', 'candidate', 'thcs_nguyen_du.9a8.19@example.com', '0960000299', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1610, '079311700300', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Quỳnh Hạnh', 'candidate', 'thcs_nguyen_du.9a8.20@example.com', '0960000300', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1611, '079211700301', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Gia Huy', 'candidate', 'thcs_nguyen_du.9a8.21@example.com', '0960000301', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1612, '079311700302', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Quỳnh Hoa', 'candidate', 'thcs_nguyen_du.9a8.22@example.com', '0960000302', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1613, '079211700303', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Gia Hùng', 'candidate', 'thcs_nguyen_du.9a8.23@example.com', '0960000303', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1614, '079311700304', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Quỳnh Hương', 'candidate', 'thcs_nguyen_du.9a8.24@example.com', '0960000304', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1615, '079211700305', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Gia Hưng', 'candidate', 'thcs_nguyen_du.9a8.25@example.com', '0960000305', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1616, '079311700306', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Quỳnh Huyền', 'candidate', 'thcs_nguyen_du.9a8.26@example.com', '0960000306', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1617, '079211700307', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Gia Khoa', 'candidate', 'thcs_nguyen_du.9a8.27@example.com', '0960000307', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1618, '079311700308', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Quỳnh Lan', 'candidate', 'thcs_nguyen_du.9a8.28@example.com', '0960000308', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1619, '079211700309', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Gia Khang', 'candidate', 'thcs_nguyen_du.9a8.29@example.com', '0960000309', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1620, '079311700310', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Quỳnh Linh', 'candidate', 'thcs_nguyen_du.9a8.30@example.com', '0960000310', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1621, '079211700311', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Gia Khôi', 'candidate', 'thcs_nguyen_du.9a8.31@example.com', '0960000311', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1622, '079311700312', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Quỳnh Mai', 'candidate', 'thcs_nguyen_du.9a8.32@example.com', '0960000312', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1623, '079211700313', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Gia Lâm', 'candidate', 'thcs_nguyen_du.9a8.33@example.com', '0960000313', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1624, '079311700314', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Quỳnh My', 'candidate', 'thcs_nguyen_du.9a8.34@example.com', '0960000314', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1625, '079211700315', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Gia Long', 'candidate', 'thcs_nguyen_du.9a8.35@example.com', '0960000315', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1626, '079311700316', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Quỳnh Ngân', 'candidate', 'thcs_nguyen_du.9a8.36@example.com', '0960000316', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1627, '079211700317', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Gia Minh', 'candidate', 'thcs_nguyen_du.9a8.37@example.com', '0960000317', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1628, '079311700318', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Quỳnh Nhung', 'candidate', 'thcs_nguyen_du.9a8.38@example.com', '0960000318', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1629, '079211700319', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Gia Nam', 'candidate', 'thcs_nguyen_du.9a8.39@example.com', '0960000319', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1630, '079311700320', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Quỳnh Trang', 'candidate', 'thcs_nguyen_du.9a8.40@example.com', '0960000320', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1631, '079211700321', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Bảo An', 'candidate', 'thcs_nguyen_du.9a9.01@example.com', '0960000321', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1632, '079311700322', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Thanh Ánh', 'candidate', 'thcs_nguyen_du.9a9.02@example.com', '0960000322', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1633, '079211700323', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Bảo Bình', 'candidate', 'thcs_nguyen_du.9a9.03@example.com', '0960000323', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1634, '079311700324', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Thanh Bích', 'candidate', 'thcs_nguyen_du.9a9.04@example.com', '0960000324', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1635, '079211700325', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Bảo Cường', 'candidate', 'thcs_nguyen_du.9a9.05@example.com', '0960000325', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1636, '079311700326', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Thanh Chi', 'candidate', 'thcs_nguyen_du.9a9.06@example.com', '0960000326', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1637, '079211700327', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Bảo Dũng', 'candidate', 'thcs_nguyen_du.9a9.07@example.com', '0960000327', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1638, '079311700328', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Thanh Dung', 'candidate', 'thcs_nguyen_du.9a9.08@example.com', '0960000328', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1639, '079211700329', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Bảo Đạt', 'candidate', 'thcs_nguyen_du.9a9.09@example.com', '0960000329', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1640, '079311700330', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Thanh Duyên', 'candidate', 'thcs_nguyen_du.9a9.10@example.com', '0960000330', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1641, '079211700331', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Bảo Duy', 'candidate', 'thcs_nguyen_du.9a9.11@example.com', '0960000331', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1642, '079311700332', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Thanh Giang', 'candidate', 'thcs_nguyen_du.9a9.12@example.com', '0960000332', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1643, '079211700333', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Bảo Giang', 'candidate', 'thcs_nguyen_du.9a9.13@example.com', '0960000333', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1644, '079311700334', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Thanh Hà', 'candidate', 'thcs_nguyen_du.9a9.14@example.com', '0960000334', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1645, '079211700335', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Bảo Hải', 'candidate', 'thcs_nguyen_du.9a9.15@example.com', '0960000335', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1646, '079311700336', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Thanh Hân', 'candidate', 'thcs_nguyen_du.9a9.16@example.com', '0960000336', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1647, '079211700337', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Bảo Hiếu', 'candidate', 'thcs_nguyen_du.9a9.17@example.com', '0960000337', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1648, '079311700338', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Thanh Hằng', 'candidate', 'thcs_nguyen_du.9a9.18@example.com', '0960000338', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1649, '079211700339', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Bảo Hoàng', 'candidate', 'thcs_nguyen_du.9a9.19@example.com', '0960000339', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1650, '079311700340', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Thanh Hạnh', 'candidate', 'thcs_nguyen_du.9a9.20@example.com', '0960000340', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1651, '079211700341', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trần Bảo Huy', 'candidate', 'thcs_nguyen_du.9a9.21@example.com', '0960000341', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1652, '079311700342', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lê Thanh Hoa', 'candidate', 'thcs_nguyen_du.9a9.22@example.com', '0960000342', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1653, '079211700343', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phạm Bảo Hùng', 'candidate', 'thcs_nguyen_du.9a9.23@example.com', '0960000343', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1654, '079311700344', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hoàng Thanh Hương', 'candidate', 'thcs_nguyen_du.9a9.24@example.com', '0960000344', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1655, '079211700345', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Huỳnh Bảo Hưng', 'candidate', 'thcs_nguyen_du.9a9.25@example.com', '0960000345', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1656, '079311700346', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Phan Thanh Huyền', 'candidate', 'thcs_nguyen_du.9a9.26@example.com', '0960000346', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1657, '079211700347', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Vũ Bảo Khoa', 'candidate', 'thcs_nguyen_du.9a9.27@example.com', '0960000347', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1658, '079311700348', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Võ Thanh Lan', 'candidate', 'thcs_nguyen_du.9a9.28@example.com', '0960000348', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1659, '079211700349', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đặng Bảo Khang', 'candidate', 'thcs_nguyen_du.9a9.29@example.com', '0960000349', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1660, '079311700350', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Bùi Thanh Linh', 'candidate', 'thcs_nguyen_du.9a9.30@example.com', '0960000350', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1661, '079211700351', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đỗ Bảo Khôi', 'candidate', 'thcs_nguyen_du.9a9.31@example.com', '0960000351', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1662, '079311700352', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Hồ Thanh Mai', 'candidate', 'thcs_nguyen_du.9a9.32@example.com', '0960000352', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1663, '079211700353', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Ngô Bảo Lâm', 'candidate', 'thcs_nguyen_du.9a9.33@example.com', '0960000353', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1664, '079311700354', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Dương Thanh My', 'candidate', 'thcs_nguyen_du.9a9.34@example.com', '0960000354', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1665, '079211700355', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lý Bảo Long', 'candidate', 'thcs_nguyen_du.9a9.35@example.com', '0960000355', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1666, '079311700356', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đinh Thanh Ngân', 'candidate', 'thcs_nguyen_du.9a9.36@example.com', '0960000356', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1667, '079211700357', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Đoàn Bảo Minh', 'candidate', 'thcs_nguyen_du.9a9.37@example.com', '0960000357', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1668, '079311700358', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Lâm Thanh Nhung', 'candidate', 'thcs_nguyen_du.9a9.38@example.com', '0960000358', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1669, '079211700359', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Trịnh Bảo Nam', 'candidate', 'thcs_nguyen_du.9a9.39@example.com', '0960000359', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1670, '079311700360', '$2y$10$OBppds3AegA.N5D/i6ovs.ZAX/584WH6U4Mh.UoOAS6xYhmt8COAe', 'Nguyễn Thanh Trang', 'candidate', 'thcs_nguyen_du.9a9.40@example.com', '0960000360', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1671, '079211700361', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Hữu An', 'candidate', 'thcs_le_quy_don.9a1.01@example.com', '0960000361', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1672, '079311700362', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Ngọc Ánh', 'candidate', 'thcs_le_quy_don.9a1.02@example.com', '0960000362', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1673, '079211700363', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Hữu Bình', 'candidate', 'thcs_le_quy_don.9a1.03@example.com', '0960000363', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1674, '079311700364', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Ngọc Bích', 'candidate', 'thcs_le_quy_don.9a1.04@example.com', '0960000364', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1675, '079211700365', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Hữu Cường', 'candidate', 'thcs_le_quy_don.9a1.05@example.com', '0960000365', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1676, '079311700366', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Ngọc Chi', 'candidate', 'thcs_le_quy_don.9a1.06@example.com', '0960000366', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1677, '079211700367', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Hữu Dũng', 'candidate', 'thcs_le_quy_don.9a1.07@example.com', '0960000367', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1678, '079311700368', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Ngọc Dung', 'candidate', 'thcs_le_quy_don.9a1.08@example.com', '0960000368', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1679, '079211700369', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Hữu Đạt', 'candidate', 'thcs_le_quy_don.9a1.09@example.com', '0960000369', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1680, '079311700370', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Ngọc Duyên', 'candidate', 'thcs_le_quy_don.9a1.10@example.com', '0960000370', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1681, '079211700371', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Hữu Duy', 'candidate', 'thcs_le_quy_don.9a1.11@example.com', '0960000371', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1682, '079311700372', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Ngọc Giang', 'candidate', 'thcs_le_quy_don.9a1.12@example.com', '0960000372', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1683, '079211700373', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Hữu Giang', 'candidate', 'thcs_le_quy_don.9a1.13@example.com', '0960000373', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1684, '079311700374', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Ngọc Hà', 'candidate', 'thcs_le_quy_don.9a1.14@example.com', '0960000374', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1685, '079211700375', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Hữu Hải', 'candidate', 'thcs_le_quy_don.9a1.15@example.com', '0960000375', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1686, '079311700376', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Ngọc Hân', 'candidate', 'thcs_le_quy_don.9a1.16@example.com', '0960000376', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1687, '079211700377', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Hữu Hiếu', 'candidate', 'thcs_le_quy_don.9a1.17@example.com', '0960000377', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1688, '079311700378', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Ngọc Hằng', 'candidate', 'thcs_le_quy_don.9a1.18@example.com', '0960000378', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1689, '079211700379', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Hữu Hoàng', 'candidate', 'thcs_le_quy_don.9a1.19@example.com', '0960000379', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1690, '079311700380', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Ngọc Hạnh', 'candidate', 'thcs_le_quy_don.9a1.20@example.com', '0960000380', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1691, '079211700381', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Hữu Huy', 'candidate', 'thcs_le_quy_don.9a1.21@example.com', '0960000381', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1692, '079311700382', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Ngọc Hoa', 'candidate', 'thcs_le_quy_don.9a1.22@example.com', '0960000382', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1693, '079211700383', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Hữu Hùng', 'candidate', 'thcs_le_quy_don.9a1.23@example.com', '0960000383', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1694, '079311700384', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Ngọc Hương', 'candidate', 'thcs_le_quy_don.9a1.24@example.com', '0960000384', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1695, '079211700385', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Hữu Hưng', 'candidate', 'thcs_le_quy_don.9a1.25@example.com', '0960000385', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1696, '079311700386', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Ngọc Huyền', 'candidate', 'thcs_le_quy_don.9a1.26@example.com', '0960000386', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1697, '079211700387', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Hữu Khoa', 'candidate', 'thcs_le_quy_don.9a1.27@example.com', '0960000387', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1698, '079311700388', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Ngọc Lan', 'candidate', 'thcs_le_quy_don.9a1.28@example.com', '0960000388', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1699, '079211700389', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Hữu Khang', 'candidate', 'thcs_le_quy_don.9a1.29@example.com', '0960000389', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1700, '079311700390', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Ngọc Linh', 'candidate', 'thcs_le_quy_don.9a1.30@example.com', '0960000390', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1701, '079211700391', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Hữu Khôi', 'candidate', 'thcs_le_quy_don.9a1.31@example.com', '0960000391', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1702, '079311700392', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Ngọc Mai', 'candidate', 'thcs_le_quy_don.9a1.32@example.com', '0960000392', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1703, '079211700393', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Hữu Lâm', 'candidate', 'thcs_le_quy_don.9a1.33@example.com', '0960000393', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1704, '079311700394', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Ngọc My', 'candidate', 'thcs_le_quy_don.9a1.34@example.com', '0960000394', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1705, '079211700395', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Hữu Long', 'candidate', 'thcs_le_quy_don.9a1.35@example.com', '0960000395', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1706, '079311700396', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Ngọc Ngân', 'candidate', 'thcs_le_quy_don.9a1.36@example.com', '0960000396', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1707, '079211700397', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Hữu Minh', 'candidate', 'thcs_le_quy_don.9a1.37@example.com', '0960000397', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1708, '079311700398', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Ngọc Nhung', 'candidate', 'thcs_le_quy_don.9a1.38@example.com', '0960000398', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1709, '079211700399', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Hữu Nam', 'candidate', 'thcs_le_quy_don.9a1.39@example.com', '0960000399', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1710, '079311700400', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Ngọc Trang', 'candidate', 'thcs_le_quy_don.9a1.40@example.com', '0960000400', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1711, '079211700401', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Đức An', 'candidate', 'thcs_le_quy_don.9a2.01@example.com', '0960000401', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1712, '079311700402', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Kim Ánh', 'candidate', 'thcs_le_quy_don.9a2.02@example.com', '0960000402', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1713, '079211700403', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Đức Bình', 'candidate', 'thcs_le_quy_don.9a2.03@example.com', '0960000403', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1714, '079311700404', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Kim Bích', 'candidate', 'thcs_le_quy_don.9a2.04@example.com', '0960000404', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1715, '079211700405', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Đức Cường', 'candidate', 'thcs_le_quy_don.9a2.05@example.com', '0960000405', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1716, '079311700406', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Kim Chi', 'candidate', 'thcs_le_quy_don.9a2.06@example.com', '0960000406', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1717, '079211700407', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Đức Dũng', 'candidate', 'thcs_le_quy_don.9a2.07@example.com', '0960000407', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1718, '079311700408', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Kim Dung', 'candidate', 'thcs_le_quy_don.9a2.08@example.com', '0960000408', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1719, '079211700409', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Đức Đạt', 'candidate', 'thcs_le_quy_don.9a2.09@example.com', '0960000409', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1720, '079311700410', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Kim Duyên', 'candidate', 'thcs_le_quy_don.9a2.10@example.com', '0960000410', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1721, '079211700411', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Đức Duy', 'candidate', 'thcs_le_quy_don.9a2.11@example.com', '0960000411', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1722, '079311700412', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Kim Giang', 'candidate', 'thcs_le_quy_don.9a2.12@example.com', '0960000412', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1723, '079211700413', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Đức Giang', 'candidate', 'thcs_le_quy_don.9a2.13@example.com', '0960000413', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1724, '079311700414', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Kim Hà', 'candidate', 'thcs_le_quy_don.9a2.14@example.com', '0960000414', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1725, '079211700415', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Đức Hải', 'candidate', 'thcs_le_quy_don.9a2.15@example.com', '0960000415', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1726, '079311700416', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Kim Hân', 'candidate', 'thcs_le_quy_don.9a2.16@example.com', '0960000416', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1727, '079211700417', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Đức Hiếu', 'candidate', 'thcs_le_quy_don.9a2.17@example.com', '0960000417', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1728, '079311700418', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Kim Hằng', 'candidate', 'thcs_le_quy_don.9a2.18@example.com', '0960000418', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1729, '079211700419', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Đức Hoàng', 'candidate', 'thcs_le_quy_don.9a2.19@example.com', '0960000419', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1730, '079311700420', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Kim Hạnh', 'candidate', 'thcs_le_quy_don.9a2.20@example.com', '0960000420', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1731, '079211700421', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Đức Huy', 'candidate', 'thcs_le_quy_don.9a2.21@example.com', '0960000421', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1732, '079311700422', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Kim Hoa', 'candidate', 'thcs_le_quy_don.9a2.22@example.com', '0960000422', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1733, '079211700423', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Đức Hùng', 'candidate', 'thcs_le_quy_don.9a2.23@example.com', '0960000423', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1734, '079311700424', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Kim Hương', 'candidate', 'thcs_le_quy_don.9a2.24@example.com', '0960000424', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1735, '079211700425', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Đức Hưng', 'candidate', 'thcs_le_quy_don.9a2.25@example.com', '0960000425', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1736, '079311700426', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Kim Huyền', 'candidate', 'thcs_le_quy_don.9a2.26@example.com', '0960000426', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1737, '079211700427', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Đức Khoa', 'candidate', 'thcs_le_quy_don.9a2.27@example.com', '0960000427', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1738, '079311700428', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Kim Lan', 'candidate', 'thcs_le_quy_don.9a2.28@example.com', '0960000428', 1, NULL, '2026-10-18 00:00:12', '2026-10-18 00:00:12', 0),
(1739, '079211700429', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Đức Khang', 'candidate', 'thcs_le_quy_don.9a2.29@example.com', '0960000429', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1740, '079311700430', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Kim Linh', 'candidate', 'thcs_le_quy_don.9a2.30@example.com', '0960000430', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1741, '079211700431', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Đức Khôi', 'candidate', 'thcs_le_quy_don.9a2.31@example.com', '0960000431', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1742, '079311700432', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Kim Mai', 'candidate', 'thcs_le_quy_don.9a2.32@example.com', '0960000432', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1743, '079211700433', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Đức Lâm', 'candidate', 'thcs_le_quy_don.9a2.33@example.com', '0960000433', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1744, '079311700434', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Kim My', 'candidate', 'thcs_le_quy_don.9a2.34@example.com', '0960000434', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1745, '079211700435', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Đức Long', 'candidate', 'thcs_le_quy_don.9a2.35@example.com', '0960000435', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1746, '079311700436', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Kim Ngân', 'candidate', 'thcs_le_quy_don.9a2.36@example.com', '0960000436', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1747, '079211700437', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Đức Minh', 'candidate', 'thcs_le_quy_don.9a2.37@example.com', '0960000437', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1748, '079311700438', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Kim Nhung', 'candidate', 'thcs_le_quy_don.9a2.38@example.com', '0960000438', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1749, '079211700439', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Đức Nam', 'candidate', 'thcs_le_quy_don.9a2.39@example.com', '0960000439', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1750, '079311700440', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Kim Trang', 'candidate', 'thcs_le_quy_don.9a2.40@example.com', '0960000440', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0);
INSERT INTO `taikhoan` (`maTaiKhoan`, `tentaikhoan`, `matKhau`, `hoTen`, `vaitro`, `email`, `soDienThoai`, `trangThai`, `lanDangNhapCuoi`, `ngayTao`, `ngayCapNhat`, `batBuocDoiMatKhau`) VALUES
(1751, '079211700441', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Đình An', 'candidate', 'thcs_le_quy_don.9a3.01@example.com', '0960000441', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1752, '079311700442', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Mai Ánh', 'candidate', 'thcs_le_quy_don.9a3.02@example.com', '0960000442', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1753, '079211700443', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Đình Bình', 'candidate', 'thcs_le_quy_don.9a3.03@example.com', '0960000443', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1754, '079311700444', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Mai Bích', 'candidate', 'thcs_le_quy_don.9a3.04@example.com', '0960000444', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1755, '079211700445', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Đình Cường', 'candidate', 'thcs_le_quy_don.9a3.05@example.com', '0960000445', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1756, '079311700446', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Mai Chi', 'candidate', 'thcs_le_quy_don.9a3.06@example.com', '0960000446', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1757, '079211700447', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Đình Dũng', 'candidate', 'thcs_le_quy_don.9a3.07@example.com', '0960000447', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1758, '079311700448', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Mai Dung', 'candidate', 'thcs_le_quy_don.9a3.08@example.com', '0960000448', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1759, '079211700449', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Đình Đạt', 'candidate', 'thcs_le_quy_don.9a3.09@example.com', '0960000449', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1760, '079311700450', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Mai Duyên', 'candidate', 'thcs_le_quy_don.9a3.10@example.com', '0960000450', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1761, '079211700451', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Đình Duy', 'candidate', 'thcs_le_quy_don.9a3.11@example.com', '0960000451', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1762, '079311700452', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Mai Giang', 'candidate', 'thcs_le_quy_don.9a3.12@example.com', '0960000452', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1763, '079211700453', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Đình Giang', 'candidate', 'thcs_le_quy_don.9a3.13@example.com', '0960000453', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1764, '079311700454', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Mai Hà', 'candidate', 'thcs_le_quy_don.9a3.14@example.com', '0960000454', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1765, '079211700455', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Đình Hải', 'candidate', 'thcs_le_quy_don.9a3.15@example.com', '0960000455', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1766, '079311700456', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Mai Hân', 'candidate', 'thcs_le_quy_don.9a3.16@example.com', '0960000456', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1767, '079211700457', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Đình Hiếu', 'candidate', 'thcs_le_quy_don.9a3.17@example.com', '0960000457', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1768, '079311700458', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Mai Hằng', 'candidate', 'thcs_le_quy_don.9a3.18@example.com', '0960000458', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1769, '079211700459', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Đình Hoàng', 'candidate', 'thcs_le_quy_don.9a3.19@example.com', '0960000459', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1770, '079311700460', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Mai Hạnh', 'candidate', 'thcs_le_quy_don.9a3.20@example.com', '0960000460', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1771, '079211700461', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Đình Huy', 'candidate', 'thcs_le_quy_don.9a3.21@example.com', '0960000461', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1772, '079311700462', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Mai Hoa', 'candidate', 'thcs_le_quy_don.9a3.22@example.com', '0960000462', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1773, '079211700463', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Đình Hùng', 'candidate', 'thcs_le_quy_don.9a3.23@example.com', '0960000463', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1774, '079311700464', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Mai Hương', 'candidate', 'thcs_le_quy_don.9a3.24@example.com', '0960000464', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1775, '079211700465', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Đình Hưng', 'candidate', 'thcs_le_quy_don.9a3.25@example.com', '0960000465', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1776, '079311700466', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Mai Huyền', 'candidate', 'thcs_le_quy_don.9a3.26@example.com', '0960000466', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1777, '079211700467', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Đình Khoa', 'candidate', 'thcs_le_quy_don.9a3.27@example.com', '0960000467', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1778, '079311700468', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Mai Lan', 'candidate', 'thcs_le_quy_don.9a3.28@example.com', '0960000468', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1779, '079211700469', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Đình Khang', 'candidate', 'thcs_le_quy_don.9a3.29@example.com', '0960000469', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1780, '079311700470', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Mai Linh', 'candidate', 'thcs_le_quy_don.9a3.30@example.com', '0960000470', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1781, '079211700471', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Đình Khôi', 'candidate', 'thcs_le_quy_don.9a3.31@example.com', '0960000471', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1782, '079311700472', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Mai Mai', 'candidate', 'thcs_le_quy_don.9a3.32@example.com', '0960000472', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1783, '079211700473', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Đình Lâm', 'candidate', 'thcs_le_quy_don.9a3.33@example.com', '0960000473', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1784, '079311700474', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Mai My', 'candidate', 'thcs_le_quy_don.9a3.34@example.com', '0960000474', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1785, '079211700475', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Đình Long', 'candidate', 'thcs_le_quy_don.9a3.35@example.com', '0960000475', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1786, '079311700476', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Mai Ngân', 'candidate', 'thcs_le_quy_don.9a3.36@example.com', '0960000476', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1787, '079211700477', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Đình Minh', 'candidate', 'thcs_le_quy_don.9a3.37@example.com', '0960000477', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1788, '079311700478', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Mai Nhung', 'candidate', 'thcs_le_quy_don.9a3.38@example.com', '0960000478', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1789, '079211700479', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Đình Nam', 'candidate', 'thcs_le_quy_don.9a3.39@example.com', '0960000479', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1790, '079311700480', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Mai Trang', 'candidate', 'thcs_le_quy_don.9a3.40@example.com', '0960000480', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1791, '079211700481', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Quang An', 'candidate', 'thcs_le_quy_don.9a4.01@example.com', '0960000481', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1792, '079311700482', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Phương Ánh', 'candidate', 'thcs_le_quy_don.9a4.02@example.com', '0960000482', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1793, '079211700483', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Quang Bình', 'candidate', 'thcs_le_quy_don.9a4.03@example.com', '0960000483', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1794, '079311700484', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Phương Bích', 'candidate', 'thcs_le_quy_don.9a4.04@example.com', '0960000484', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1795, '079211700485', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Quang Cường', 'candidate', 'thcs_le_quy_don.9a4.05@example.com', '0960000485', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1796, '079311700486', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Phương Chi', 'candidate', 'thcs_le_quy_don.9a4.06@example.com', '0960000486', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1797, '079211700487', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Quang Dũng', 'candidate', 'thcs_le_quy_don.9a4.07@example.com', '0960000487', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1798, '079311700488', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Phương Dung', 'candidate', 'thcs_le_quy_don.9a4.08@example.com', '0960000488', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1799, '079211700489', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Quang Đạt', 'candidate', 'thcs_le_quy_don.9a4.09@example.com', '0960000489', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1800, '079311700490', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Phương Duyên', 'candidate', 'thcs_le_quy_don.9a4.10@example.com', '0960000490', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1801, '079211700491', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Quang Duy', 'candidate', 'thcs_le_quy_don.9a4.11@example.com', '0960000491', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1802, '079311700492', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Phương Giang', 'candidate', 'thcs_le_quy_don.9a4.12@example.com', '0960000492', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1803, '079211700493', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Quang Giang', 'candidate', 'thcs_le_quy_don.9a4.13@example.com', '0960000493', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1804, '079311700494', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Phương Hà', 'candidate', 'thcs_le_quy_don.9a4.14@example.com', '0960000494', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1805, '079211700495', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Quang Hải', 'candidate', 'thcs_le_quy_don.9a4.15@example.com', '0960000495', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1806, '079311700496', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Phương Hân', 'candidate', 'thcs_le_quy_don.9a4.16@example.com', '0960000496', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1807, '079211700497', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Quang Hiếu', 'candidate', 'thcs_le_quy_don.9a4.17@example.com', '0960000497', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1808, '079311700498', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Phương Hằng', 'candidate', 'thcs_le_quy_don.9a4.18@example.com', '0960000498', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1809, '079211700499', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Quang Hoàng', 'candidate', 'thcs_le_quy_don.9a4.19@example.com', '0960000499', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1810, '079311700500', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Phương Hạnh', 'candidate', 'thcs_le_quy_don.9a4.20@example.com', '0960000500', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1811, '079211700501', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Quang Huy', 'candidate', 'thcs_le_quy_don.9a4.21@example.com', '0960000501', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1812, '079311700502', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Phương Hoa', 'candidate', 'thcs_le_quy_don.9a4.22@example.com', '0960000502', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1813, '079211700503', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Quang Hùng', 'candidate', 'thcs_le_quy_don.9a4.23@example.com', '0960000503', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1814, '079311700504', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Phương Hương', 'candidate', 'thcs_le_quy_don.9a4.24@example.com', '0960000504', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1815, '079211700505', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Quang Hưng', 'candidate', 'thcs_le_quy_don.9a4.25@example.com', '0960000505', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1816, '079311700506', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Phương Huyền', 'candidate', 'thcs_le_quy_don.9a4.26@example.com', '0960000506', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1817, '079211700507', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Quang Khoa', 'candidate', 'thcs_le_quy_don.9a4.27@example.com', '0960000507', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1818, '079311700508', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Phương Lan', 'candidate', 'thcs_le_quy_don.9a4.28@example.com', '0960000508', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1819, '079211700509', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Quang Khang', 'candidate', 'thcs_le_quy_don.9a4.29@example.com', '0960000509', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1820, '079311700510', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Phương Linh', 'candidate', 'thcs_le_quy_don.9a4.30@example.com', '0960000510', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1821, '079211700511', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Quang Khôi', 'candidate', 'thcs_le_quy_don.9a4.31@example.com', '0960000511', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1822, '079311700512', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Phương Mai', 'candidate', 'thcs_le_quy_don.9a4.32@example.com', '0960000512', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1823, '079211700513', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Quang Lâm', 'candidate', 'thcs_le_quy_don.9a4.33@example.com', '0960000513', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1824, '079311700514', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Phương My', 'candidate', 'thcs_le_quy_don.9a4.34@example.com', '0960000514', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1825, '079211700515', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Quang Long', 'candidate', 'thcs_le_quy_don.9a4.35@example.com', '0960000515', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1826, '079311700516', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Phương Ngân', 'candidate', 'thcs_le_quy_don.9a4.36@example.com', '0960000516', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1827, '079211700517', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Quang Minh', 'candidate', 'thcs_le_quy_don.9a4.37@example.com', '0960000517', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1828, '079311700518', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Phương Nhung', 'candidate', 'thcs_le_quy_don.9a4.38@example.com', '0960000518', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1829, '079211700519', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Quang Nam', 'candidate', 'thcs_le_quy_don.9a4.39@example.com', '0960000519', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1830, '079311700520', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Phương Trang', 'candidate', 'thcs_le_quy_don.9a4.40@example.com', '0960000520', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1831, '079211700521', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Minh An', 'candidate', 'thcs_le_quy_don.9a5.01@example.com', '0960000521', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1832, '079311700522', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Thảo Ánh', 'candidate', 'thcs_le_quy_don.9a5.02@example.com', '0960000522', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1833, '079211700523', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Minh Bình', 'candidate', 'thcs_le_quy_don.9a5.03@example.com', '0960000523', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1834, '079311700524', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Thảo Bích', 'candidate', 'thcs_le_quy_don.9a5.04@example.com', '0960000524', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1835, '079211700525', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Minh Cường', 'candidate', 'thcs_le_quy_don.9a5.05@example.com', '0960000525', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1836, '079311700526', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Thảo Chi', 'candidate', 'thcs_le_quy_don.9a5.06@example.com', '0960000526', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1837, '079211700527', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Minh Dũng', 'candidate', 'thcs_le_quy_don.9a5.07@example.com', '0960000527', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1838, '079311700528', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Thảo Dung', 'candidate', 'thcs_le_quy_don.9a5.08@example.com', '0960000528', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1839, '079211700529', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Minh Đạt', 'candidate', 'thcs_le_quy_don.9a5.09@example.com', '0960000529', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1840, '079311700530', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Thảo Duyên', 'candidate', 'thcs_le_quy_don.9a5.10@example.com', '0960000530', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1841, '079211700531', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Minh Duy', 'candidate', 'thcs_le_quy_don.9a5.11@example.com', '0960000531', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1842, '079311700532', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Thảo Giang', 'candidate', 'thcs_le_quy_don.9a5.12@example.com', '0960000532', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1843, '079211700533', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Minh Giang', 'candidate', 'thcs_le_quy_don.9a5.13@example.com', '0960000533', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1844, '079311700534', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Thảo Hà', 'candidate', 'thcs_le_quy_don.9a5.14@example.com', '0960000534', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1845, '079211700535', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Minh Hải', 'candidate', 'thcs_le_quy_don.9a5.15@example.com', '0960000535', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1846, '079311700536', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Thảo Hân', 'candidate', 'thcs_le_quy_don.9a5.16@example.com', '0960000536', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1847, '079211700537', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Minh Hiếu', 'candidate', 'thcs_le_quy_don.9a5.17@example.com', '0960000537', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1848, '079311700538', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Thảo Hằng', 'candidate', 'thcs_le_quy_don.9a5.18@example.com', '0960000538', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1849, '079211700539', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Minh Hoàng', 'candidate', 'thcs_le_quy_don.9a5.19@example.com', '0960000539', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1850, '079311700540', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Thảo Hạnh', 'candidate', 'thcs_le_quy_don.9a5.20@example.com', '0960000540', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1851, '079211700541', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Minh Huy', 'candidate', 'thcs_le_quy_don.9a5.21@example.com', '0960000541', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1852, '079311700542', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Thảo Hoa', 'candidate', 'thcs_le_quy_don.9a5.22@example.com', '0960000542', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1853, '079211700543', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Minh Hùng', 'candidate', 'thcs_le_quy_don.9a5.23@example.com', '0960000543', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1854, '079311700544', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Thảo Hương', 'candidate', 'thcs_le_quy_don.9a5.24@example.com', '0960000544', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1855, '079211700545', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Minh Hưng', 'candidate', 'thcs_le_quy_don.9a5.25@example.com', '0960000545', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1856, '079311700546', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Thảo Huyền', 'candidate', 'thcs_le_quy_don.9a5.26@example.com', '0960000546', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1857, '079211700547', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Minh Khoa', 'candidate', 'thcs_le_quy_don.9a5.27@example.com', '0960000547', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1858, '079311700548', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Thảo Lan', 'candidate', 'thcs_le_quy_don.9a5.28@example.com', '0960000548', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1859, '079211700549', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Minh Khang', 'candidate', 'thcs_le_quy_don.9a5.29@example.com', '0960000549', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1860, '079311700550', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Thảo Linh', 'candidate', 'thcs_le_quy_don.9a5.30@example.com', '0960000550', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1861, '079211700551', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Minh Khôi', 'candidate', 'thcs_le_quy_don.9a5.31@example.com', '0960000551', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1862, '079311700552', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Thảo Mai', 'candidate', 'thcs_le_quy_don.9a5.32@example.com', '0960000552', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1863, '079211700553', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Minh Lâm', 'candidate', 'thcs_le_quy_don.9a5.33@example.com', '0960000553', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1864, '079311700554', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Thảo My', 'candidate', 'thcs_le_quy_don.9a5.34@example.com', '0960000554', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1865, '079211700555', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Minh Long', 'candidate', 'thcs_le_quy_don.9a5.35@example.com', '0960000555', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1866, '079311700556', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Thảo Ngân', 'candidate', 'thcs_le_quy_don.9a5.36@example.com', '0960000556', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1867, '079211700557', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Minh Minh', 'candidate', 'thcs_le_quy_don.9a5.37@example.com', '0960000557', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1868, '079311700558', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Thảo Nhung', 'candidate', 'thcs_le_quy_don.9a5.38@example.com', '0960000558', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1869, '079211700559', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Minh Nam', 'candidate', 'thcs_le_quy_don.9a5.39@example.com', '0960000559', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1870, '079311700560', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Thảo Trang', 'candidate', 'thcs_le_quy_don.9a5.40@example.com', '0960000560', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1871, '079211700561', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Tuấn An', 'candidate', 'thcs_le_quy_don.9a6.01@example.com', '0960000561', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1872, '079311700562', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Khánh Ánh', 'candidate', 'thcs_le_quy_don.9a6.02@example.com', '0960000562', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1873, '079211700563', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Tuấn Bình', 'candidate', 'thcs_le_quy_don.9a6.03@example.com', '0960000563', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1874, '079311700564', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Khánh Bích', 'candidate', 'thcs_le_quy_don.9a6.04@example.com', '0960000564', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1875, '079211700565', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Tuấn Cường', 'candidate', 'thcs_le_quy_don.9a6.05@example.com', '0960000565', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1876, '079311700566', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Khánh Chi', 'candidate', 'thcs_le_quy_don.9a6.06@example.com', '0960000566', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1877, '079211700567', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Tuấn Dũng', 'candidate', 'thcs_le_quy_don.9a6.07@example.com', '0960000567', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1878, '079311700568', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Khánh Dung', 'candidate', 'thcs_le_quy_don.9a6.08@example.com', '0960000568', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1879, '079211700569', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Tuấn Đạt', 'candidate', 'thcs_le_quy_don.9a6.09@example.com', '0960000569', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1880, '079311700570', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Khánh Duyên', 'candidate', 'thcs_le_quy_don.9a6.10@example.com', '0960000570', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1881, '079211700571', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Tuấn Duy', 'candidate', 'thcs_le_quy_don.9a6.11@example.com', '0960000571', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1882, '079311700572', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Khánh Giang', 'candidate', 'thcs_le_quy_don.9a6.12@example.com', '0960000572', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1883, '079211700573', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Tuấn Giang', 'candidate', 'thcs_le_quy_don.9a6.13@example.com', '0960000573', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1884, '079311700574', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Khánh Hà', 'candidate', 'thcs_le_quy_don.9a6.14@example.com', '0960000574', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1885, '079211700575', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Tuấn Hải', 'candidate', 'thcs_le_quy_don.9a6.15@example.com', '0960000575', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1886, '079311700576', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Khánh Hân', 'candidate', 'thcs_le_quy_don.9a6.16@example.com', '0960000576', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1887, '079211700577', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Tuấn Hiếu', 'candidate', 'thcs_le_quy_don.9a6.17@example.com', '0960000577', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1888, '079311700578', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Khánh Hằng', 'candidate', 'thcs_le_quy_don.9a6.18@example.com', '0960000578', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1889, '079211700579', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Tuấn Hoàng', 'candidate', 'thcs_le_quy_don.9a6.19@example.com', '0960000579', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1890, '079311700580', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Khánh Hạnh', 'candidate', 'thcs_le_quy_don.9a6.20@example.com', '0960000580', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1891, '079211700581', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Tuấn Huy', 'candidate', 'thcs_le_quy_don.9a6.21@example.com', '0960000581', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1892, '079311700582', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Khánh Hoa', 'candidate', 'thcs_le_quy_don.9a6.22@example.com', '0960000582', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1893, '079211700583', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Tuấn Hùng', 'candidate', 'thcs_le_quy_don.9a6.23@example.com', '0960000583', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1894, '079311700584', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Khánh Hương', 'candidate', 'thcs_le_quy_don.9a6.24@example.com', '0960000584', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1895, '079211700585', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Tuấn Hưng', 'candidate', 'thcs_le_quy_don.9a6.25@example.com', '0960000585', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1896, '079311700586', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Khánh Huyền', 'candidate', 'thcs_le_quy_don.9a6.26@example.com', '0960000586', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1897, '079211700587', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Tuấn Khoa', 'candidate', 'thcs_le_quy_don.9a6.27@example.com', '0960000587', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1898, '079311700588', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Khánh Lan', 'candidate', 'thcs_le_quy_don.9a6.28@example.com', '0960000588', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1899, '079211700589', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Tuấn Khang', 'candidate', 'thcs_le_quy_don.9a6.29@example.com', '0960000589', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1900, '079311700590', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Khánh Linh', 'candidate', 'thcs_le_quy_don.9a6.30@example.com', '0960000590', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1901, '079211700591', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Tuấn Khôi', 'candidate', 'thcs_le_quy_don.9a6.31@example.com', '0960000591', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1902, '079311700592', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Khánh Mai', 'candidate', 'thcs_le_quy_don.9a6.32@example.com', '0960000592', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1903, '079211700593', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Tuấn Lâm', 'candidate', 'thcs_le_quy_don.9a6.33@example.com', '0960000593', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1904, '079311700594', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Khánh My', 'candidate', 'thcs_le_quy_don.9a6.34@example.com', '0960000594', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1905, '079211700595', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Tuấn Long', 'candidate', 'thcs_le_quy_don.9a6.35@example.com', '0960000595', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1906, '079311700596', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Khánh Ngân', 'candidate', 'thcs_le_quy_don.9a6.36@example.com', '0960000596', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1907, '079211700597', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Tuấn Minh', 'candidate', 'thcs_le_quy_don.9a6.37@example.com', '0960000597', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1908, '079311700598', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Khánh Nhung', 'candidate', 'thcs_le_quy_don.9a6.38@example.com', '0960000598', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1909, '079211700599', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Tuấn Nam', 'candidate', 'thcs_le_quy_don.9a6.39@example.com', '0960000599', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1910, '079311700600', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Khánh Trang', 'candidate', 'thcs_le_quy_don.9a6.40@example.com', '0960000600', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1911, '079211700601', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Gia An', 'candidate', 'thcs_le_quy_don.9a7.01@example.com', '0960000601', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1912, '079311700602', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Quỳnh Ánh', 'candidate', 'thcs_le_quy_don.9a7.02@example.com', '0960000602', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1913, '079211700603', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Gia Bình', 'candidate', 'thcs_le_quy_don.9a7.03@example.com', '0960000603', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1914, '079311700604', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Quỳnh Bích', 'candidate', 'thcs_le_quy_don.9a7.04@example.com', '0960000604', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1915, '079211700605', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Gia Cường', 'candidate', 'thcs_le_quy_don.9a7.05@example.com', '0960000605', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1916, '079311700606', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Quỳnh Chi', 'candidate', 'thcs_le_quy_don.9a7.06@example.com', '0960000606', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1917, '079211700607', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Gia Dũng', 'candidate', 'thcs_le_quy_don.9a7.07@example.com', '0960000607', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1918, '079311700608', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Quỳnh Dung', 'candidate', 'thcs_le_quy_don.9a7.08@example.com', '0960000608', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1919, '079211700609', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Gia Đạt', 'candidate', 'thcs_le_quy_don.9a7.09@example.com', '0960000609', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1920, '079311700610', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Quỳnh Duyên', 'candidate', 'thcs_le_quy_don.9a7.10@example.com', '0960000610', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1921, '079211700611', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Gia Duy', 'candidate', 'thcs_le_quy_don.9a7.11@example.com', '0960000611', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1922, '079311700612', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Quỳnh Giang', 'candidate', 'thcs_le_quy_don.9a7.12@example.com', '0960000612', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1923, '079211700613', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Gia Giang', 'candidate', 'thcs_le_quy_don.9a7.13@example.com', '0960000613', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1924, '079311700614', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Quỳnh Hà', 'candidate', 'thcs_le_quy_don.9a7.14@example.com', '0960000614', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1925, '079211700615', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Gia Hải', 'candidate', 'thcs_le_quy_don.9a7.15@example.com', '0960000615', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1926, '079311700616', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Quỳnh Hân', 'candidate', 'thcs_le_quy_don.9a7.16@example.com', '0960000616', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1927, '079211700617', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Gia Hiếu', 'candidate', 'thcs_le_quy_don.9a7.17@example.com', '0960000617', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1928, '079311700618', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Quỳnh Hằng', 'candidate', 'thcs_le_quy_don.9a7.18@example.com', '0960000618', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1929, '079211700619', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Gia Hoàng', 'candidate', 'thcs_le_quy_don.9a7.19@example.com', '0960000619', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1930, '079311700620', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Quỳnh Hạnh', 'candidate', 'thcs_le_quy_don.9a7.20@example.com', '0960000620', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1931, '079211700621', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Gia Huy', 'candidate', 'thcs_le_quy_don.9a7.21@example.com', '0960000621', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1932, '079311700622', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Quỳnh Hoa', 'candidate', 'thcs_le_quy_don.9a7.22@example.com', '0960000622', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1933, '079211700623', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Gia Hùng', 'candidate', 'thcs_le_quy_don.9a7.23@example.com', '0960000623', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1934, '079311700624', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Quỳnh Hương', 'candidate', 'thcs_le_quy_don.9a7.24@example.com', '0960000624', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1935, '079211700625', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Gia Hưng', 'candidate', 'thcs_le_quy_don.9a7.25@example.com', '0960000625', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1936, '079311700626', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Quỳnh Huyền', 'candidate', 'thcs_le_quy_don.9a7.26@example.com', '0960000626', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1937, '079211700627', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Gia Khoa', 'candidate', 'thcs_le_quy_don.9a7.27@example.com', '0960000627', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1938, '079311700628', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Quỳnh Lan', 'candidate', 'thcs_le_quy_don.9a7.28@example.com', '0960000628', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1939, '079211700629', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Gia Khang', 'candidate', 'thcs_le_quy_don.9a7.29@example.com', '0960000629', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1940, '079311700630', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Quỳnh Linh', 'candidate', 'thcs_le_quy_don.9a7.30@example.com', '0960000630', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1941, '079211700631', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Gia Khôi', 'candidate', 'thcs_le_quy_don.9a7.31@example.com', '0960000631', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1942, '079311700632', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Quỳnh Mai', 'candidate', 'thcs_le_quy_don.9a7.32@example.com', '0960000632', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1943, '079211700633', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Gia Lâm', 'candidate', 'thcs_le_quy_don.9a7.33@example.com', '0960000633', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1944, '079311700634', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Quỳnh My', 'candidate', 'thcs_le_quy_don.9a7.34@example.com', '0960000634', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1945, '079211700635', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Gia Long', 'candidate', 'thcs_le_quy_don.9a7.35@example.com', '0960000635', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1946, '079311700636', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Quỳnh Ngân', 'candidate', 'thcs_le_quy_don.9a7.36@example.com', '0960000636', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1947, '079211700637', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Gia Minh', 'candidate', 'thcs_le_quy_don.9a7.37@example.com', '0960000637', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1948, '079311700638', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Quỳnh Nhung', 'candidate', 'thcs_le_quy_don.9a7.38@example.com', '0960000638', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1949, '079211700639', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Gia Nam', 'candidate', 'thcs_le_quy_don.9a7.39@example.com', '0960000639', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1950, '079311700640', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Quỳnh Trang', 'candidate', 'thcs_le_quy_don.9a7.40@example.com', '0960000640', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1951, '079211700641', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Bảo An', 'candidate', 'thcs_le_quy_don.9a8.01@example.com', '0960000641', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1952, '079311700642', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Thanh Ánh', 'candidate', 'thcs_le_quy_don.9a8.02@example.com', '0960000642', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1953, '079211700643', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Bảo Bình', 'candidate', 'thcs_le_quy_don.9a8.03@example.com', '0960000643', 1, '2026-10-29 15:42:38', '2026-10-18 00:00:13', '2026-10-29 15:42:38', 0),
(1954, '079311700644', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Thanh Bích', 'candidate', 'thcs_le_quy_don.9a8.04@example.com', '0960000644', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1955, '079211700645', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Bảo Cường', 'candidate', 'thcs_le_quy_don.9a8.05@example.com', '0960000645', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1956, '079311700646', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Thanh Chi', 'candidate', 'thcs_le_quy_don.9a8.06@example.com', '0960000646', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1957, '079211700647', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Bảo Dũng', 'candidate', 'thcs_le_quy_don.9a8.07@example.com', '0960000647', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1958, '079311700648', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Thanh Dung', 'candidate', 'thcs_le_quy_don.9a8.08@example.com', '0960000648', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1959, '079211700649', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Bảo Đạt', 'candidate', 'thcs_le_quy_don.9a8.09@example.com', '0960000649', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1960, '079311700650', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Thanh Duyên', 'candidate', 'thcs_le_quy_don.9a8.10@example.com', '0960000650', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1961, '079211700651', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Bảo Duy', 'candidate', 'thcs_le_quy_don.9a8.11@example.com', '0960000651', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1962, '079311700652', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Thanh Giang', 'candidate', 'thcs_le_quy_don.9a8.12@example.com', '0960000652', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1963, '079211700653', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Bảo Giang', 'candidate', 'thcs_le_quy_don.9a8.13@example.com', '0960000653', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1964, '079311700654', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Thanh Hà', 'candidate', 'thcs_le_quy_don.9a8.14@example.com', '0960000654', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1965, '079211700655', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Bảo Hải', 'candidate', 'thcs_le_quy_don.9a8.15@example.com', '0960000655', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1966, '079311700656', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Thanh Hân', 'candidate', 'thcs_le_quy_don.9a8.16@example.com', '0960000656', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1967, '079211700657', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Bảo Hiếu', 'candidate', 'thcs_le_quy_don.9a8.17@example.com', '0960000657', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1968, '079311700658', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Thanh Hằng', 'candidate', 'thcs_le_quy_don.9a8.18@example.com', '0960000658', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1969, '079211700659', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Bảo Hoàng', 'candidate', 'thcs_le_quy_don.9a8.19@example.com', '0960000659', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0);
INSERT INTO `taikhoan` (`maTaiKhoan`, `tentaikhoan`, `matKhau`, `hoTen`, `vaitro`, `email`, `soDienThoai`, `trangThai`, `lanDangNhapCuoi`, `ngayTao`, `ngayCapNhat`, `batBuocDoiMatKhau`) VALUES
(1970, '079311700660', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Thanh Hạnh', 'candidate', 'thcs_le_quy_don.9a8.20@example.com', '0960000660', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1971, '079211700661', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Bảo Huy', 'candidate', 'thcs_le_quy_don.9a8.21@example.com', '0960000661', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1972, '079311700662', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Thanh Hoa', 'candidate', 'thcs_le_quy_don.9a8.22@example.com', '0960000662', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1973, '079211700663', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Bảo Hùng', 'candidate', 'thcs_le_quy_don.9a8.23@example.com', '0960000663', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1974, '079311700664', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Thanh Hương', 'candidate', 'thcs_le_quy_don.9a8.24@example.com', '0960000664', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1975, '079211700665', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Bảo Hưng', 'candidate', 'thcs_le_quy_don.9a8.25@example.com', '0960000665', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1976, '079311700666', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Thanh Huyền', 'candidate', 'thcs_le_quy_don.9a8.26@example.com', '0960000666', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1977, '079211700667', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Bảo Khoa', 'candidate', 'thcs_le_quy_don.9a8.27@example.com', '0960000667', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1978, '079311700668', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Thanh Lan', 'candidate', 'thcs_le_quy_don.9a8.28@example.com', '0960000668', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1979, '079211700669', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Bảo Khang', 'candidate', 'thcs_le_quy_don.9a8.29@example.com', '0960000669', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1980, '079311700670', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Thanh Linh', 'candidate', 'thcs_le_quy_don.9a8.30@example.com', '0960000670', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1981, '079211700671', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Bảo Khôi', 'candidate', 'thcs_le_quy_don.9a8.31@example.com', '0960000671', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1982, '079311700672', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Thanh Mai', 'candidate', 'thcs_le_quy_don.9a8.32@example.com', '0960000672', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1983, '079211700673', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Bảo Lâm', 'candidate', 'thcs_le_quy_don.9a8.33@example.com', '0960000673', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1984, '079311700674', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Thanh My', 'candidate', 'thcs_le_quy_don.9a8.34@example.com', '0960000674', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1985, '079211700675', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Bảo Long', 'candidate', 'thcs_le_quy_don.9a8.35@example.com', '0960000675', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1986, '079311700676', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Thanh Ngân', 'candidate', 'thcs_le_quy_don.9a8.36@example.com', '0960000676', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1987, '079211700677', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Bảo Minh', 'candidate', 'thcs_le_quy_don.9a8.37@example.com', '0960000677', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1988, '079311700678', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Thanh Nhung', 'candidate', 'thcs_le_quy_don.9a8.38@example.com', '0960000678', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1989, '079211700679', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Bảo Nam', 'candidate', 'thcs_le_quy_don.9a8.39@example.com', '0960000679', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1990, '079311700680', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Thanh Trang', 'candidate', 'thcs_le_quy_don.9a8.40@example.com', '0960000680', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1991, '079211700681', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Văn An', 'candidate', 'thcs_le_quy_don.9a9.01@example.com', '0960000681', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1992, '079311700682', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Thị Ánh', 'candidate', 'thcs_le_quy_don.9a9.02@example.com', '0960000682', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1993, '079211700683', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Văn Bình', 'candidate', 'thcs_le_quy_don.9a9.03@example.com', '0960000683', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1994, '079311700684', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Thị Bích', 'candidate', 'thcs_le_quy_don.9a9.04@example.com', '0960000684', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1995, '079211700685', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Văn Cường', 'candidate', 'thcs_le_quy_don.9a9.05@example.com', '0960000685', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1996, '079311700686', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Thị Chi', 'candidate', 'thcs_le_quy_don.9a9.06@example.com', '0960000686', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1997, '079211700687', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Văn Dũng', 'candidate', 'thcs_le_quy_don.9a9.07@example.com', '0960000687', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1998, '079311700688', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Thị Dung', 'candidate', 'thcs_le_quy_don.9a9.08@example.com', '0960000688', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(1999, '079211700689', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Văn Đạt', 'candidate', 'thcs_le_quy_don.9a9.09@example.com', '0960000689', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2000, '079311700690', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Thị Duyên', 'candidate', 'thcs_le_quy_don.9a9.10@example.com', '0960000690', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2001, '079211700691', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Văn Duy', 'candidate', 'thcs_le_quy_don.9a9.11@example.com', '0960000691', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2002, '079311700692', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Thị Giang', 'candidate', 'thcs_le_quy_don.9a9.12@example.com', '0960000692', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2003, '079211700693', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Văn Giang', 'candidate', 'thcs_le_quy_don.9a9.13@example.com', '0960000693', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2004, '079311700694', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Thị Hà', 'candidate', 'thcs_le_quy_don.9a9.14@example.com', '0960000694', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2005, '079211700695', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Văn Hải', 'candidate', 'thcs_le_quy_don.9a9.15@example.com', '0960000695', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2006, '079311700696', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Thị Hân', 'candidate', 'thcs_le_quy_don.9a9.16@example.com', '0960000696', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2007, '079211700697', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Văn Hiếu', 'candidate', 'thcs_le_quy_don.9a9.17@example.com', '0960000697', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2008, '079311700698', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Thị Hằng', 'candidate', 'thcs_le_quy_don.9a9.18@example.com', '0960000698', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2009, '079211700699', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Văn Hoàng', 'candidate', 'thcs_le_quy_don.9a9.19@example.com', '0960000699', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2010, '079311700700', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Thị Hạnh', 'candidate', 'thcs_le_quy_don.9a9.20@example.com', '0960000700', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2011, '079211700701', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Võ Văn Huy', 'candidate', 'thcs_le_quy_don.9a9.21@example.com', '0960000701', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2012, '079311700702', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đặng Thị Hoa', 'candidate', 'thcs_le_quy_don.9a9.22@example.com', '0960000702', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2013, '079211700703', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Bùi Văn Hùng', 'candidate', 'thcs_le_quy_don.9a9.23@example.com', '0960000703', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2014, '079311700704', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đỗ Thị Hương', 'candidate', 'thcs_le_quy_don.9a9.24@example.com', '0960000704', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2015, '079211700705', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hồ Văn Hưng', 'candidate', 'thcs_le_quy_don.9a9.25@example.com', '0960000705', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2016, '079311700706', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Ngô Thị Huyền', 'candidate', 'thcs_le_quy_don.9a9.26@example.com', '0960000706', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2017, '079211700707', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Dương Văn Khoa', 'candidate', 'thcs_le_quy_don.9a9.27@example.com', '0960000707', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2018, '079311700708', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lý Thị Lan', 'candidate', 'thcs_le_quy_don.9a9.28@example.com', '0960000708', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2019, '079211700709', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đinh Văn Khang', 'candidate', 'thcs_le_quy_don.9a9.29@example.com', '0960000709', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2020, '079311700710', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Đoàn Thị Linh', 'candidate', 'thcs_le_quy_don.9a9.30@example.com', '0960000710', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2021, '079211700711', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lâm Văn Khôi', 'candidate', 'thcs_le_quy_don.9a9.31@example.com', '0960000711', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2022, '079311700712', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trịnh Thị Mai', 'candidate', 'thcs_le_quy_don.9a9.32@example.com', '0960000712', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2023, '079211700713', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Nguyễn Văn Lâm', 'candidate', 'thcs_le_quy_don.9a9.33@example.com', '0960000713', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2024, '079311700714', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Trần Thị My', 'candidate', 'thcs_le_quy_don.9a9.34@example.com', '0960000714', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2025, '079211700715', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Lê Văn Long', 'candidate', 'thcs_le_quy_don.9a9.35@example.com', '0960000715', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2026, '079311700716', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phạm Thị Ngân', 'candidate', 'thcs_le_quy_don.9a9.36@example.com', '0960000716', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2027, '079211700717', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Hoàng Văn Minh', 'candidate', 'thcs_le_quy_don.9a9.37@example.com', '0960000717', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2028, '079311700718', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Huỳnh Thị Nhung', 'candidate', 'thcs_le_quy_don.9a9.38@example.com', '0960000718', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2029, '079211700719', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Phan Văn Nam', 'candidate', 'thcs_le_quy_don.9a9.39@example.com', '0960000719', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2030, '079311700720', '$2y$10$K4xH4PtUEm1n502obRKg8u1yC3Tud9DxCIwl8/Mc1hyW6OMs9UycK', 'Vũ Thị Trang', 'candidate', 'thcs_le_quy_don.9a9.40@example.com', '0960000720', 1, NULL, '2026-10-18 00:00:13', '2026-10-18 00:00:13', 0),
(2032, 'gv.thcs.nguyendu', '$2y$10$oWk2js21T1GtWnsO9Ruac.mPK4SCLMDP1HWR714ZGGGilSeCb7Bym', 'Nguyễn Minh Tuấn', 'teacher', NULL, NULL, 1, '2026-11-30 15:54:40', '2026-10-18 00:40:30', '2026-11-30 15:54:40', 0),
(2033, 'gv.thcs.lequydon', '$2y$10$8tvuJ5RbLAxy3eu8wXHB9eiKKw8Xo9U32vvI2/QtwyCKaGgbcXwEG', 'Trần Thị Thanh Mai', 'teacher', NULL, NULL, 1, '2026-10-29 14:18:14', '2026-10-18 00:40:30', '2026-10-29 14:18:14', 0),
(2034, 'gvpk.van01', '$2y$10$guoPppSNJ3nOJGtR8FF0Qu8m6pB.dZUF1lYQQh/9U/iqhQkOb.YZ2', 'Nguyễn Thị Hồng Nhung', 'teacher', 'gvpk.van01@example.com', '0971000001', 1, NULL, '2026-10-27 18:34:56', '2026-10-29 15:01:22', 0),
(2035, 'gvpk.van02', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Lê Văn Phúc', 'teacher', 'gvpk.van02@example.com', '0971000002', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2036, 'gvpk.van03', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Trần Thị Kim Ngân', 'teacher', 'gvpk.van03@example.com', '0971000003', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2037, 'gvpk.toan01', '$2y$10$d1h1ZP0kjl2rTTXX41FM7euldhXHcCbzMObc5PpySU8yyCWQTXbCC', 'Phạm Quốc Bảo', 'teacher', 'gvpk.toan01@example.com', '0971000004', 1, '2026-10-29 15:03:21', '2026-10-27 18:34:56', '2026-10-29 15:03:21', 0),
(2038, 'gvpk.toan02', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Võ Thị Thanh Hà', 'teacher', 'gvpk.toan02@example.com', '0971000005', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2039, 'gvpk.toan03', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Đặng Minh Khoa', 'teacher', 'gvpk.toan03@example.com', '0971000006', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2040, 'gvpk.anh01', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Hoàng Thị Mỹ Linh', 'teacher', 'gvpk.anh01@example.com', '0971000007', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2041, 'gvpk.anh02', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Bùi Quang Huy', 'teacher', 'gvpk.anh02@example.com', '0971000008', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2042, 'gvpk.anh03', '$2y$10$Z3oV6jUjDJJAIe/Z9/fw0u8FPjoNra80qVrVZkKNotV3IRfFccCJS', 'Ngô Thị Phương Anh', 'teacher', 'gvpk.anh03@example.com', '0971000009', 1, NULL, '2026-10-27 18:34:56', '2026-10-27 18:34:56', 0),
(2043, '079211700018', '$2y$10$LJGrM09MNNuxclyizQZLWeqCa7HgjOh.xO4561UVPn8EjND4OthY6', 'Nguywn Van A', 'candidate', 'a@gmail.com', '0123657894', 1, '2026-10-29 10:47:04', '2026-10-28 23:09:49', '2026-10-29 10:47:04', 0),
(2044, '0792117822419', '$2y$10$Dn4ELiL.XWdkQZhmTksg.OYSQpCltmR3wq.4r5wBUnk2aqRiTlLJy', 'Nguywn Van A', 'candidate', 'a@gmail.com', '0123657894', 1, '2026-10-29 14:37:12', '2026-10-29 14:36:46', '2026-10-29 14:37:12', 0),
(2049, 'CT_BuiQuangHuy', '$2y$10$Mr7ex26gOVRF7F.gTBvMs.Bef3r8MCj8aCtYSV/JObi6/P.HfWMTC', 'Bùi Quang Huy', 'council_chair', NULL, NULL, 1, '2026-11-30 15:50:57', '2026-11-29 22:44:47', '2026-11-30 15:50:57', 0),
(2050, 'CT_LeVanPhuc', '$2y$10$6J8kKAs.V6HDe06kH6U97eaMtGryug58/o6hqv0GsZTv2vSH9mKY6', 'Lê Văn Phúc', 'paper_officer', NULL, NULL, 1, '2026-11-29 22:50:02', '2026-11-29 22:49:35', '2026-11-29 22:50:02', 0),
(2051, 'CT_PhamQuocBao', '$2y$10$m9DCnhNK8qTIIDC952MJ0eurS.53sMD09pryWTOAcZUXAJMwmdbWu', 'Phạm Quốc Bảo', 'score_officer', NULL, NULL, 1, '2026-11-29 22:55:29', '2026-11-29 22:49:35', '2026-11-29 22:55:29', 0),
(2052, 'PK_HoangThiMyLinh', '$2y$10$CP9.yKq.VJRT8KRmEUTyoehuGFtOm33g4hMxkaeaoolnb6CAbDMSu', 'Hoàng Thị Mỹ Linh', 'appeal_officer', NULL, NULL, 1, '2026-11-29 23:03:48', '2026-11-29 23:02:35', '2026-11-29 23:03:48', 0),
(2053, 'CT_BuiQuangHuy2', '$2y$10$UIV.cLlPpeeZpw88yrniMOUhCAfE7mxC.qnvzUymIxWhrUuekRztK', 'Bùi Quang Huy', 'council_chair', NULL, NULL, 1, NULL, '2026-11-30 15:31:19', '2026-11-30 15:31:19', 0),
(2056, 'CHT_BuiQuangHuy', '$2y$10$AV4dxdB.gbvkTLtR1JUNNeXZdemWk/tG51g8XUMB4Pgc6C1tFOeuW', 'Bùi Quang Huy', 'paper_officer', NULL, NULL, 1, NULL, '2026-11-30 15:51:50', '2026-11-30 15:51:50', 0),
(2057, 'CHT_HoangThiMyLinh', '$2y$10$gG6fhcAXEjIyjsfxr5rhI.M66SZXppGpCYA4cUkEUDp8Q6o..lpSq', 'Hoàng Thị Mỹ Linh', 'score_officer', NULL, NULL, 1, NULL, '2026-11-30 15:51:50', '2026-11-30 15:51:50', 0);

-- --------------------------------------------------------

--
-- Table structure for table `taikhoanthanhvienhoidong`
--

CREATE TABLE `taikhoanthanhvienhoidong` (
  `maThanhVien` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoan` bigint(20) UNSIGNED NOT NULL,
  `maVaiTro` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `taikhoanthanhvienhoidong`
--

INSERT INTO `taikhoanthanhvienhoidong` (`maThanhVien`, `maTaiKhoan`, `maVaiTro`) VALUES
(447, 2049, 'council_chair'),
(450, 2050, 'paper_officer'),
(451, 2051, 'score_officer'),
(452, 2052, 'appeal_officer'),
(453, 2053, 'council_chair'),
(458, 2056, 'paper_officer'),
(459, 2057, 'score_officer');

-- --------------------------------------------------------

--
-- Table structure for table `taikhoanvaitro`
--

CREATE TABLE `taikhoanvaitro` (
  `maTaiKhoan` bigint(20) UNSIGNED NOT NULL,
  `maVaiTro` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `taikhoanvaitro`
--

INSERT INTO `taikhoanvaitro` (`maTaiKhoan`, `maVaiTro`) VALUES
(2, 1),
(1311, 3),
(1312, 3),
(1313, 3),
(1314, 3),
(1315, 3),
(1316, 3),
(1317, 3),
(1318, 3),
(1319, 3),
(1320, 3),
(1321, 3),
(1322, 3),
(1323, 3),
(1324, 3),
(1325, 3),
(1326, 3),
(1327, 3),
(1328, 3),
(1329, 3),
(1330, 3),
(1331, 3),
(1332, 3),
(1333, 3),
(1334, 3),
(1335, 3),
(1336, 3),
(1337, 3),
(1338, 3),
(1339, 3),
(1340, 3),
(1341, 3),
(1342, 3),
(1343, 3),
(1344, 3),
(1345, 3),
(1346, 3),
(1347, 3),
(1348, 3),
(1349, 3),
(1350, 3),
(1351, 3),
(1352, 3),
(1353, 3),
(1354, 3),
(1355, 3),
(1356, 3),
(1357, 3),
(1358, 3),
(1359, 3),
(1360, 3),
(1361, 3),
(1362, 3),
(1363, 3),
(1364, 3),
(1365, 3),
(1366, 3),
(1367, 3),
(1368, 3),
(1369, 3),
(1370, 3),
(1371, 3),
(1372, 3),
(1373, 3),
(1374, 3),
(1375, 3),
(1376, 3),
(1377, 3),
(1378, 3),
(1379, 3),
(1380, 3),
(1381, 3),
(1382, 3),
(1383, 3),
(1384, 3),
(1385, 3),
(1386, 3),
(1387, 3),
(1388, 3),
(1389, 3),
(1390, 3),
(1391, 3),
(1392, 3),
(1393, 3),
(1394, 3),
(1395, 3),
(1396, 3),
(1397, 3),
(1398, 3),
(1399, 3),
(1400, 3),
(1401, 3),
(1402, 3),
(1403, 3),
(1404, 3),
(1405, 3),
(1406, 3),
(1407, 3),
(1408, 3),
(1409, 3),
(1410, 3),
(1411, 3),
(1412, 3),
(1413, 3),
(1414, 3),
(1415, 3),
(1416, 3),
(1417, 3),
(1418, 3),
(1419, 3),
(1420, 3),
(1421, 3),
(1422, 3),
(1423, 3),
(1424, 3),
(1425, 3),
(1426, 3),
(1427, 3),
(1428, 3),
(1429, 3),
(1430, 3),
(1431, 3),
(1432, 3),
(1433, 3),
(1434, 3),
(1435, 3),
(1436, 3),
(1437, 3),
(1438, 3),
(1439, 3),
(1440, 3),
(1441, 3),
(1442, 3),
(1443, 3),
(1444, 3),
(1445, 3),
(1446, 3),
(1447, 3),
(1448, 3),
(1449, 3),
(1450, 3),
(1451, 3),
(1452, 3),
(1453, 3),
(1454, 3),
(1455, 3),
(1456, 3),
(1457, 3),
(1458, 3),
(1459, 3),
(1460, 3),
(1461, 3),
(1462, 3),
(1463, 3),
(1464, 3),
(1465, 3),
(1466, 3),
(1467, 3),
(1468, 3),
(1469, 3),
(1470, 3),
(1471, 3),
(1472, 3),
(1473, 3),
(1474, 3),
(1475, 3),
(1476, 3),
(1477, 3),
(1478, 3),
(1479, 3),
(1480, 3),
(1481, 3),
(1482, 3),
(1483, 3),
(1484, 3),
(1485, 3),
(1486, 3),
(1487, 3),
(1488, 3),
(1489, 3),
(1490, 3),
(1491, 3),
(1492, 3),
(1493, 3),
(1494, 3),
(1495, 3),
(1496, 3),
(1497, 3),
(1498, 3),
(1499, 3),
(1500, 3),
(1501, 3),
(1502, 3),
(1503, 3),
(1504, 3),
(1505, 3),
(1506, 3),
(1507, 3),
(1508, 3),
(1509, 3),
(1510, 3),
(1511, 3),
(1512, 3),
(1513, 3),
(1514, 3),
(1515, 3),
(1516, 3),
(1517, 3),
(1518, 3),
(1519, 3),
(1520, 3),
(1521, 3),
(1522, 3),
(1523, 3),
(1524, 3),
(1525, 3),
(1526, 3),
(1527, 3),
(1528, 3),
(1529, 3),
(1530, 3),
(1531, 3),
(1532, 3),
(1533, 3),
(1534, 3),
(1535, 3),
(1536, 3),
(1537, 3),
(1538, 3),
(1539, 3),
(1540, 3),
(1541, 3),
(1542, 3),
(1543, 3),
(1544, 3),
(1545, 3),
(1546, 3),
(1547, 3),
(1548, 3),
(1549, 3),
(1550, 3),
(1551, 3),
(1552, 3),
(1553, 3),
(1554, 3),
(1555, 3),
(1556, 3),
(1557, 3),
(1558, 3),
(1559, 3),
(1560, 3),
(1561, 3),
(1562, 3),
(1563, 3),
(1564, 3),
(1565, 3),
(1566, 3),
(1567, 3),
(1568, 3),
(1569, 3),
(1570, 3),
(1571, 3),
(1572, 3),
(1573, 3),
(1574, 3),
(1575, 3),
(1576, 3),
(1577, 3),
(1578, 3),
(1579, 3),
(1580, 3),
(1581, 3),
(1582, 3),
(1583, 3),
(1584, 3),
(1585, 3),
(1586, 3),
(1587, 3),
(1588, 3),
(1589, 3),
(1590, 3),
(1591, 3),
(1592, 3),
(1593, 3),
(1594, 3),
(1595, 3),
(1596, 3),
(1597, 3),
(1598, 3),
(1599, 3),
(1600, 3),
(1601, 3),
(1602, 3),
(1603, 3),
(1604, 3),
(1605, 3),
(1606, 3),
(1607, 3),
(1608, 3),
(1609, 3),
(1610, 3),
(1611, 3),
(1612, 3),
(1613, 3),
(1614, 3),
(1615, 3),
(1616, 3),
(1617, 3),
(1618, 3),
(1619, 3),
(1620, 3),
(1621, 3),
(1622, 3),
(1623, 3),
(1624, 3),
(1625, 3),
(1626, 3),
(1627, 3),
(1628, 3),
(1629, 3),
(1630, 3),
(1631, 3),
(1632, 3),
(1633, 3),
(1634, 3),
(1635, 3),
(1636, 3),
(1637, 3),
(1638, 3),
(1639, 3),
(1640, 3),
(1641, 3),
(1642, 3),
(1643, 3),
(1644, 3),
(1645, 3),
(1646, 3),
(1647, 3),
(1648, 3),
(1649, 3),
(1650, 3),
(1651, 3),
(1652, 3),
(1653, 3),
(1654, 3),
(1655, 3),
(1656, 3),
(1657, 3),
(1658, 3),
(1659, 3),
(1660, 3),
(1661, 3),
(1662, 3),
(1663, 3),
(1664, 3),
(1665, 3),
(1666, 3),
(1667, 3),
(1668, 3),
(1669, 3),
(1670, 3),
(1671, 3),
(1672, 3),
(1673, 3),
(1674, 3),
(1675, 3),
(1676, 3),
(1677, 3),
(1678, 3),
(1679, 3),
(1680, 3),
(1681, 3),
(1682, 3),
(1683, 3),
(1684, 3),
(1685, 3),
(1686, 3),
(1687, 3),
(1688, 3),
(1689, 3),
(1690, 3),
(1691, 3),
(1692, 3),
(1693, 3),
(1694, 3),
(1695, 3),
(1696, 3),
(1697, 3),
(1698, 3),
(1699, 3),
(1700, 3),
(1701, 3),
(1702, 3),
(1703, 3),
(1704, 3),
(1705, 3),
(1706, 3),
(1707, 3),
(1708, 3),
(1709, 3),
(1710, 3),
(1711, 3),
(1712, 3),
(1713, 3),
(1714, 3),
(1715, 3),
(1716, 3),
(1717, 3),
(1718, 3),
(1719, 3),
(1720, 3),
(1721, 3),
(1722, 3),
(1723, 3),
(1724, 3),
(1725, 3),
(1726, 3),
(1727, 3),
(1728, 3),
(1729, 3),
(1730, 3),
(1731, 3),
(1732, 3),
(1733, 3),
(1734, 3),
(1735, 3),
(1736, 3),
(1737, 3),
(1738, 3),
(1739, 3),
(1740, 3),
(1741, 3),
(1742, 3),
(1743, 3),
(1744, 3),
(1745, 3),
(1746, 3),
(1747, 3),
(1748, 3),
(1749, 3),
(1750, 3),
(1751, 3),
(1752, 3),
(1753, 3),
(1754, 3),
(1755, 3),
(1756, 3),
(1757, 3),
(1758, 3),
(1759, 3),
(1760, 3),
(1761, 3),
(1762, 3),
(1763, 3),
(1764, 3),
(1765, 3),
(1766, 3),
(1767, 3),
(1768, 3),
(1769, 3),
(1770, 3),
(1771, 3),
(1772, 3),
(1773, 3),
(1774, 3),
(1775, 3),
(1776, 3),
(1777, 3),
(1778, 3),
(1779, 3),
(1780, 3),
(1781, 3),
(1782, 3),
(1783, 3),
(1784, 3),
(1785, 3),
(1786, 3),
(1787, 3),
(1788, 3),
(1789, 3),
(1790, 3),
(1791, 3),
(1792, 3),
(1793, 3),
(1794, 3),
(1795, 3),
(1796, 3),
(1797, 3),
(1798, 3),
(1799, 3),
(1800, 3),
(1801, 3),
(1802, 3),
(1803, 3),
(1804, 3),
(1805, 3),
(1806, 3),
(1807, 3),
(1808, 3),
(1809, 3),
(1810, 3),
(1811, 3),
(1812, 3),
(1813, 3),
(1814, 3),
(1815, 3),
(1816, 3),
(1817, 3),
(1818, 3),
(1819, 3),
(1820, 3),
(1821, 3),
(1822, 3),
(1823, 3),
(1824, 3),
(1825, 3),
(1826, 3),
(1827, 3),
(1828, 3),
(1829, 3),
(1830, 3),
(1831, 3),
(1832, 3),
(1833, 3),
(1834, 3),
(1835, 3),
(1836, 3),
(1837, 3),
(1838, 3),
(1839, 3),
(1840, 3),
(1841, 3),
(1842, 3),
(1843, 3),
(1844, 3),
(1845, 3),
(1846, 3),
(1847, 3),
(1848, 3),
(1849, 3),
(1850, 3),
(1851, 3),
(1852, 3),
(1853, 3),
(1854, 3),
(1855, 3),
(1856, 3),
(1857, 3),
(1858, 3),
(1859, 3),
(1860, 3),
(1861, 3),
(1862, 3),
(1863, 3),
(1864, 3),
(1865, 3),
(1866, 3),
(1867, 3),
(1868, 3),
(1869, 3),
(1870, 3),
(1871, 3),
(1872, 3),
(1873, 3),
(1874, 3),
(1875, 3),
(1876, 3),
(1877, 3),
(1878, 3),
(1879, 3),
(1880, 3),
(1881, 3),
(1882, 3),
(1883, 3),
(1884, 3),
(1885, 3),
(1886, 3),
(1887, 3),
(1888, 3),
(1889, 3),
(1890, 3),
(1891, 3),
(1892, 3),
(1893, 3),
(1894, 3),
(1895, 3),
(1896, 3),
(1897, 3),
(1898, 3),
(1899, 3),
(1900, 3),
(1901, 3),
(1902, 3),
(1903, 3),
(1904, 3),
(1905, 3),
(1906, 3),
(1907, 3),
(1908, 3),
(1909, 3),
(1910, 3),
(1911, 3),
(1912, 3),
(1913, 3),
(1914, 3),
(1915, 3),
(1916, 3),
(1917, 3),
(1918, 3),
(1919, 3),
(1920, 3),
(1921, 3),
(1922, 3),
(1923, 3),
(1924, 3),
(1925, 3),
(1926, 3),
(1927, 3),
(1928, 3),
(1929, 3),
(1930, 3),
(1931, 3),
(1932, 3),
(1933, 3),
(1934, 3),
(1935, 3),
(1936, 3),
(1937, 3),
(1938, 3),
(1939, 3),
(1940, 3),
(1941, 3),
(1942, 3),
(1943, 3),
(1944, 3),
(1945, 3),
(1946, 3),
(1947, 3),
(1948, 3),
(1949, 3),
(1950, 3),
(1951, 3),
(1952, 3),
(1953, 3),
(1954, 3),
(1955, 3),
(1956, 3),
(1957, 3),
(1958, 3),
(1959, 3),
(1960, 3),
(1961, 3),
(1962, 3),
(1963, 3),
(1964, 3),
(1965, 3),
(1966, 3),
(1967, 3),
(1968, 3),
(1969, 3),
(1970, 3),
(1971, 3),
(1972, 3),
(1973, 3),
(1974, 3),
(1975, 3),
(1976, 3),
(1977, 3),
(1978, 3),
(1979, 3),
(1980, 3),
(1981, 3),
(1982, 3),
(1983, 3),
(1984, 3),
(1985, 3),
(1986, 3),
(1987, 3),
(1988, 3),
(1989, 3),
(1990, 3),
(1991, 3),
(1992, 3),
(1993, 3),
(1994, 3),
(1995, 3),
(1996, 3),
(1997, 3),
(1998, 3),
(1999, 3),
(2000, 3),
(2001, 3),
(2002, 3),
(2003, 3),
(2004, 3),
(2005, 3),
(2006, 3),
(2007, 3),
(2008, 3),
(2009, 3),
(2010, 3),
(2011, 3),
(2012, 3),
(2013, 3),
(2014, 3),
(2015, 3),
(2016, 3),
(2017, 3),
(2018, 3),
(2019, 3),
(2020, 3),
(2021, 3),
(2022, 3),
(2023, 3),
(2024, 3),
(2025, 3),
(2026, 3),
(2027, 3),
(2028, 3),
(2029, 3),
(2030, 3),
(2032, 7),
(2033, 7),
(2034, 8),
(2035, 8),
(2036, 8),
(2037, 8),
(2038, 8),
(2039, 8),
(2040, 8),
(2041, 8),
(2042, 8),
(2043, 3),
(2044, 3),
(2045, 10),
(2046, 11),
(2047, 11),
(2048, 12),
(2049, 10),
(2050, 11),
(2051, 12),
(2052, 13),
(2053, 10),
(2054, 12),
(2055, 11),
(2056, 11),
(2057, 12);

-- --------------------------------------------------------

--
-- Table structure for table `thanhvienhoidong`
--

CREATE TABLE `thanhvienhoidong` (
  `maThanhVien` bigint(20) UNSIGNED NOT NULL,
  `maHoiDong` bigint(20) UNSIGNED NOT NULL,
  `maCanBo` bigint(20) UNSIGNED NOT NULL,
  `vaitro` varchar(100) DEFAULT NULL,
  `nhiemVu` varchar(255) DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thanhvienhoidong`
--

INSERT INTO `thanhvienhoidong` (`maThanhVien`, `maHoiDong`, `maCanBo`, `vaitro`, `nhiemVu`, `ngayTao`) VALUES
(378, 352, 438, 'Tổ trưởng', 'Chấm phúc khảo môn Ngữ văn', '2026-10-27 18:34:56'),
(379, 352, 439, 'Thành viên', 'Chấm phúc khảo môn Ngữ văn', '2026-10-27 18:34:56'),
(380, 352, 440, 'Thành viên', 'Chấm phúc khảo môn Ngữ văn', '2026-10-27 18:34:56'),
(381, 353, 441, 'Tổ trưởng', 'Chấm phúc khảo môn Toán', '2026-10-27 18:34:56'),
(382, 353, 442, 'Thành viên', 'Chấm phúc khảo môn Toán', '2026-10-27 18:34:56'),
(383, 353, 443, 'Thành viên', 'Chấm phúc khảo môn Toán', '2026-10-27 18:34:56'),
(384, 354, 444, 'Tổ trưởng', 'Chấm phúc khảo môn Tiếng Anh', '2026-10-27 18:34:56'),
(385, 354, 445, 'Thành viên', 'Chấm phúc khảo môn Tiếng Anh', '2026-10-27 18:34:56'),
(386, 354, 446, 'Thành viên', 'Chấm phúc khảo môn Tiếng Anh', '2026-10-27 18:34:56'),
(387, 352, 436, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(388, 353, 436, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(389, 354, 436, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(390, 352, 437, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(391, 353, 437, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(392, 354, 437, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(393, 353, 438, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(394, 354, 438, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(395, 353, 439, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(396, 354, 439, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(397, 353, 440, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(398, 354, 440, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(399, 352, 441, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(400, 354, 441, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(401, 352, 442, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(402, 354, 442, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(403, 352, 443, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(404, 354, 443, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(405, 352, 444, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(406, 353, 444, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(407, 352, 445, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(408, 353, 445, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(409, 352, 446, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(410, 353, 446, 'Cán bộ chấm phúc khảo', 'Chấm phúc khảo bài thi', '2026-10-28 15:52:31'),
(418, 355, 442, NULL, NULL, '2026-10-28 23:17:34'),
(419, 355, 441, NULL, NULL, '2026-10-28 23:17:34'),
(420, 356, 442, NULL, NULL, '2026-10-29 09:46:55'),
(421, 356, 438, NULL, NULL, '2026-10-29 09:46:55'),
(422, 357, 443, 'phản biện', NULL, '2026-10-29 09:52:46'),
(423, 357, 442, 'thẩm định', NULL, '2026-10-29 09:52:46'),
(424, 358, 436, 'ra đề', NULL, '2026-10-29 09:53:56'),
(425, 358, 441, 'thẩm định', NULL, '2026-10-29 09:53:56'),
(426, 359, 440, 'ra đề', NULL, '2026-10-29 09:54:32'),
(427, 359, 439, 'thẩm định', NULL, '2026-10-29 09:54:32'),
(428, 360, 437, 'Cán bộ chấm phúc khảo', NULL, '2026-10-29 10:55:21'),
(429, 361, 442, 'ra đề', NULL, '2026-10-29 14:50:11'),
(430, 362, 442, 'Cán bộ chấm thi', NULL, '2026-10-29 14:53:23'),
(431, 362, 440, 'Cán bộ chấm thi', NULL, '2026-10-29 14:53:23'),
(432, 363, 441, 'Cán bộ chấm phúc khảo', NULL, '2026-10-29 14:57:28'),
(433, 364, 442, 'Giám sát', NULL, '2026-10-29 15:29:39'),
(434, 365, 439, 'ra đề', NULL, '2026-10-29 15:36:34'),
(435, 365, 442, 'phản biện', NULL, '2026-10-29 15:36:34'),
(436, 365, 443, 'thẩm định', NULL, '2026-10-29 15:36:34'),
(437, 366, 442, 'Cán bộ chấm thi', NULL, '2026-10-29 15:37:12'),
(438, 366, 441, 'Cán bộ chấm thi', NULL, '2026-10-29 15:37:12'),
(439, 367, 440, 'Cán bộ chấm phúc khảo', NULL, '2026-10-29 15:37:37'),
(440, 368, 445, 'ra đề', NULL, '2026-10-29 15:47:18'),
(441, 368, 443, 'phản biện', NULL, '2026-10-29 15:47:18'),
(442, 368, 442, 'thẩm định', NULL, '2026-10-29 15:47:18'),
(443, 369, 445, 'council_chair', NULL, '2026-11-29 14:12:50'),
(444, 370, 444, 'paper_officer', NULL, '2026-11-29 22:12:44'),
(445, 374, 440, 'paper_officer', NULL, '2026-11-29 22:23:33'),
(446, 374, 443, 'score_officer', NULL, '2026-11-29 22:23:33'),
(447, 375, 445, 'council_chair', NULL, '2026-11-29 22:44:47'),
(448, 375, 437, 'invigilator', NULL, '2026-11-29 22:44:47'),
(449, 375, 446, 'invigilator', NULL, '2026-11-29 22:44:47'),
(450, 376, 439, 'paper_officer', NULL, '2026-11-29 22:49:35'),
(451, 376, 441, 'score_officer', NULL, '2026-11-29 22:49:35'),
(452, 377, 444, 'appeal_officer', NULL, '2026-11-29 23:02:35'),
(453, 378, 445, 'council_chair', NULL, '2026-11-30 15:31:19'),
(454, 378, 442, 'invigilator', NULL, '2026-11-30 15:31:19'),
(455, 378, 436, 'invigilator', NULL, '2026-11-30 15:31:19'),
(456, 379, 445, 'score_officer', NULL, '2026-11-30 15:31:53'),
(457, 379, 439, 'paper_officer', NULL, '2026-11-30 15:31:53'),
(458, 382, 445, 'paper_officer', NULL, '2026-11-30 15:51:50'),
(459, 382, 444, 'score_officer', NULL, '2026-11-30 15:51:50');

-- --------------------------------------------------------

--
-- Table structure for table `thisinh`
--

CREATE TABLE `thisinh` (
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoan` bigint(20) UNSIGNED DEFAULT NULL,
  `maHoSoThiSinh` varchar(30) DEFAULT NULL,
  `soDinhDanh_CCCD` varchar(30) NOT NULL,
  `hoTen` varchar(150) NOT NULL,
  `ngaySinh` date DEFAULT NULL,
  `gioiTinh` varchar(30) DEFAULT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(30) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `matruong` int(10) UNSIGNED DEFAULT NULL,
  `duDieuKien` tinyint(1) NOT NULL DEFAULT 1,
  `trangthai` enum('active','inactive') NOT NULL DEFAULT 'active',
  `soBaoDanh` varchar(30) DEFAULT NULL,
  `tenDiaDiemThi` varchar(150) DEFAULT NULL,
  `phongthi` varchar(100) DEFAULT NULL,
  `lichThi` varchar(150) DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `trangThaiTrungTuyen` enum('not_processed','admitted','enrolled') NOT NULL DEFAULT 'not_processed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thisinh`
--

INSERT INTO `thisinh` (`maThiSinh`, `maTaiKhoan`, `maHoSoThiSinh`, `soDinhDanh_CCCD`, `hoTen`, `ngaySinh`, `gioiTinh`, `diaChi`, `soDienThoai`, `email`, `matruong`, `duDieuKien`, `trangthai`, `soBaoDanh`, `tenDiaDiemThi`, `phongthi`, `lichThi`, `ngayTao`, `ngayCapNhat`, `trangThaiTrungTuyen`) VALUES
(1235, 1311, NULL, '079211700001', 'Trần Văn An', '2011-09-13', 'Nam', 'Lớp 9A1, số 11 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000001', 'thcs_nguyen_du.9a1.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1236, 1312, NULL, '079311700002', 'Lê Thị Ánh', '2011-04-24', 'Nữ', 'Lớp 9A1, số 12 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000002', 'thcs_nguyen_du.9a1.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1237, 1313, NULL, '079211700003', 'Phạm Văn Bình', '2011-11-07', 'Nam', 'Lớp 9A1, số 13 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000003', 'thcs_nguyen_du.9a1.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1238, 1314, NULL, '079311700004', 'Hoàng Thị Bích', '2011-06-18', 'Nữ', 'Lớp 9A1, số 14 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000004', 'thcs_nguyen_du.9a1.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1239, 1315, NULL, '079211700005', 'Huỳnh Văn Cường', '2011-01-01', 'Nam', 'Lớp 9A1, số 15 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000005', 'thcs_nguyen_du.9a1.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1240, 1316, NULL, '079311700006', 'Phan Thị Chi', '2011-08-12', 'Nữ', 'Lớp 9A1, số 16 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000006', 'thcs_nguyen_du.9a1.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1241, 1317, NULL, '079211700007', 'Vũ Văn Dũng', '2011-03-23', 'Nam', 'Lớp 9A1, số 17 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000007', 'thcs_nguyen_du.9a1.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1242, 1318, NULL, '079311700008', 'Võ Thị Dung', '2011-10-06', 'Nữ', 'Lớp 9A1, số 18 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000008', 'thcs_nguyen_du.9a1.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1243, 1319, NULL, '079211700009', 'Đặng Văn Đạt', '2011-05-17', 'Nam', 'Lớp 9A1, số 19 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000009', 'thcs_nguyen_du.9a1.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1244, 1320, NULL, '079311700010', 'Bùi Thị Duyên', '2011-12-28', 'Nữ', 'Lớp 9A1, số 20 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000010', 'thcs_nguyen_du.9a1.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1245, 1321, NULL, '079211700011', 'Đỗ Văn Duy', '2011-07-11', 'Nam', 'Lớp 9A1, số 21 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000011', 'thcs_nguyen_du.9a1.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1246, 1322, NULL, '079311700012', 'Hồ Thị Giang', '2011-02-22', 'Nữ', 'Lớp 9A1, số 22 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000012', 'thcs_nguyen_du.9a1.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1247, 1323, NULL, '079211700013', 'Ngô Văn Giang', '2011-09-05', 'Nam', 'Lớp 9A1, số 23 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000013', 'thcs_nguyen_du.9a1.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1248, 1324, NULL, '079311700014', 'Dương Thị Hà', '2011-04-16', 'Nữ', 'Lớp 9A1, số 24 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000014', 'thcs_nguyen_du.9a1.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1249, 1325, NULL, '079211700015', 'Lý Văn Hải', '2011-11-27', 'Nam', 'Lớp 9A1, số 25 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000015', 'thcs_nguyen_du.9a1.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1250, 1326, NULL, '079311700016', 'Đinh Thị Hân', '2011-06-10', 'Nữ', 'Lớp 9A1, số 26 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000016', 'thcs_nguyen_du.9a1.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1251, 1327, NULL, '079211700017', 'Đoàn Văn Hiếu', '2011-01-21', 'Nam', 'Lớp 9A1, số 27 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000017', 'thcs_nguyen_du.9a1.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1252, 1328, NULL, '079311700018', 'Lâm Thị Hằng', '2011-08-04', 'Nữ', 'Lớp 9A1, số 28 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000018', 'thcs_nguyen_du.9a1.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1253, 1329, NULL, '079211700019', 'Trịnh Văn Hoàng', '2011-03-15', 'Nam', 'Lớp 9A1, số 29 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000019', 'thcs_nguyen_du.9a1.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1254, 1330, NULL, '079311700020', 'Nguyễn Thị Hạnh', '2011-10-26', 'Nữ', 'Lớp 9A1, số 30 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000020', 'thcs_nguyen_du.9a1.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1255, 1331, NULL, '079211700021', 'Trần Văn Huy', '2011-05-09', 'Nam', 'Lớp 9A1, số 31 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000021', 'thcs_nguyen_du.9a1.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1256, 1332, NULL, '079311700022', 'Lê Thị Hoa', '2011-12-20', 'Nữ', 'Lớp 9A1, số 32 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000022', 'thcs_nguyen_du.9a1.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1257, 1333, NULL, '079211700023', 'Phạm Văn Hùng', '2011-07-03', 'Nam', 'Lớp 9A1, số 33 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000023', 'thcs_nguyen_du.9a1.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1258, 1334, NULL, '079311700024', 'Hoàng Thị Hương', '2011-02-14', 'Nữ', 'Lớp 9A1, số 34 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000024', 'thcs_nguyen_du.9a1.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1259, 1335, NULL, '079211700025', 'Huỳnh Văn Hưng', '2011-09-25', 'Nam', 'Lớp 9A1, số 35 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000025', 'thcs_nguyen_du.9a1.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1260, 1336, NULL, '079311700026', 'Phan Thị Huyền', '2011-04-08', 'Nữ', 'Lớp 9A1, số 36 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000026', 'thcs_nguyen_du.9a1.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1261, 1337, NULL, '079211700027', 'Vũ Văn Khoa', '2011-11-19', 'Nam', 'Lớp 9A1, số 37 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000027', 'thcs_nguyen_du.9a1.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1262, 1338, NULL, '079311700028', 'Võ Thị Lan', '2011-06-02', 'Nữ', 'Lớp 9A1, số 38 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000028', 'thcs_nguyen_du.9a1.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1263, 1339, NULL, '079211700029', 'Đặng Văn Khang', '2011-01-13', 'Nam', 'Lớp 9A1, số 39 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000029', 'thcs_nguyen_du.9a1.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1264, 1340, NULL, '079311700030', 'Bùi Thị Linh', '2011-08-24', 'Nữ', 'Lớp 9A1, số 40 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000030', 'thcs_nguyen_du.9a1.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1265, 1341, NULL, '079211700031', 'Đỗ Văn Khôi', '2011-03-07', 'Nam', 'Lớp 9A1, số 41 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000031', 'thcs_nguyen_du.9a1.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1266, 1342, NULL, '079311700032', 'Hồ Thị Mai', '2011-10-18', 'Nữ', 'Lớp 9A1, số 42 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000032', 'thcs_nguyen_du.9a1.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1267, 1343, NULL, '079211700033', 'Ngô Văn Lâm', '2011-05-01', 'Nam', 'Lớp 9A1, số 43 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000033', 'thcs_nguyen_du.9a1.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1268, 1344, NULL, '079311700034', 'Dương Thị My', '2011-12-12', 'Nữ', 'Lớp 9A1, số 44 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000034', 'thcs_nguyen_du.9a1.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1269, 1345, NULL, '079211700035', 'Lý Văn Long', '2011-07-23', 'Nam', 'Lớp 9A1, số 45 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000035', 'thcs_nguyen_du.9a1.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1270, 1346, NULL, '079311700036', 'Đinh Thị Ngân', '2011-02-06', 'Nữ', 'Lớp 9A1, số 46 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000036', 'thcs_nguyen_du.9a1.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1271, 1347, NULL, '079211700037', 'Đoàn Văn Minh', '2011-09-17', 'Nam', 'Lớp 9A1, số 47 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000037', 'thcs_nguyen_du.9a1.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1272, 1348, NULL, '079311700038', 'Lâm Thị Nhung', '2011-04-28', 'Nữ', 'Lớp 9A1, số 48 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000038', 'thcs_nguyen_du.9a1.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1273, 1349, NULL, '079211700039', 'Trịnh Văn Nam', '2011-11-11', 'Nam', 'Lớp 9A1, số 49 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000039', 'thcs_nguyen_du.9a1.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1274, 1350, NULL, '079311700040', 'Nguyễn Thị Trang', '2011-06-22', 'Nữ', 'Lớp 9A1, số 50 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000040', 'thcs_nguyen_du.9a1.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1275, 1351, NULL, '079211700041', 'Trần Hữu An', '2011-02-06', 'Nam', 'Lớp 9A2, số 51 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000041', 'thcs_nguyen_du.9a2.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1276, 1352, NULL, '079311700042', 'Lê Ngọc Ánh', '2011-09-17', 'Nữ', 'Lớp 9A2, số 52 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000042', 'thcs_nguyen_du.9a2.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1277, 1353, NULL, '079211700043', 'Phạm Hữu Bình', '2011-04-28', 'Nam', 'Lớp 9A2, số 53 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000043', 'thcs_nguyen_du.9a2.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1278, 1354, NULL, '079311700044', 'Hoàng Ngọc Bích', '2011-11-11', 'Nữ', 'Lớp 9A2, số 54 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000044', 'thcs_nguyen_du.9a2.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1279, 1355, NULL, '079211700045', 'Huỳnh Hữu Cường', '2011-06-22', 'Nam', 'Lớp 9A2, số 55 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000045', 'thcs_nguyen_du.9a2.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1280, 1356, NULL, '079311700046', 'Phan Ngọc Chi', '2011-01-05', 'Nữ', 'Lớp 9A2, số 56 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000046', 'thcs_nguyen_du.9a2.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1281, 1357, NULL, '079211700047', 'Vũ Hữu Dũng', '2011-08-16', 'Nam', 'Lớp 9A2, số 57 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000047', 'thcs_nguyen_du.9a2.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1282, 1358, NULL, '079311700048', 'Võ Ngọc Dung', '2011-03-27', 'Nữ', 'Lớp 9A2, số 58 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000048', 'thcs_nguyen_du.9a2.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1283, 1359, NULL, '079211700049', 'Đặng Hữu Đạt', '2011-10-10', 'Nam', 'Lớp 9A2, số 59 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000049', 'thcs_nguyen_du.9a2.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1284, 1360, NULL, '079311700050', 'Bùi Ngọc Duyên', '2011-05-21', 'Nữ', 'Lớp 9A2, số 60 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000050', 'thcs_nguyen_du.9a2.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1285, 1361, NULL, '079211700051', 'Đỗ Hữu Duy', '2011-12-04', 'Nam', 'Lớp 9A2, số 61 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000051', 'thcs_nguyen_du.9a2.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1286, 1362, NULL, '079311700052', 'Hồ Ngọc Giang', '2011-07-15', 'Nữ', 'Lớp 9A2, số 62 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000052', 'thcs_nguyen_du.9a2.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1287, 1363, NULL, '079211700053', 'Ngô Hữu Giang', '2011-02-26', 'Nam', 'Lớp 9A2, số 63 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000053', 'thcs_nguyen_du.9a2.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1288, 1364, NULL, '079311700054', 'Dương Ngọc Hà', '2011-09-09', 'Nữ', 'Lớp 9A2, số 64 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000054', 'thcs_nguyen_du.9a2.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1289, 1365, NULL, '079211700055', 'Lý Hữu Hải', '2011-04-20', 'Nam', 'Lớp 9A2, số 65 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000055', 'thcs_nguyen_du.9a2.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1290, 1366, NULL, '079311700056', 'Đinh Ngọc Hân', '2011-11-03', 'Nữ', 'Lớp 9A2, số 66 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000056', 'thcs_nguyen_du.9a2.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1291, 1367, NULL, '079211700057', 'Đoàn Hữu Hiếu', '2011-06-14', 'Nam', 'Lớp 9A2, số 67 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000057', 'thcs_nguyen_du.9a2.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1292, 1368, NULL, '079311700058', 'Lâm Ngọc Hằng', '2011-01-25', 'Nữ', 'Lớp 9A2, số 68 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000058', 'thcs_nguyen_du.9a2.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1293, 1369, NULL, '079211700059', 'Trịnh Hữu Hoàng', '2011-08-08', 'Nam', 'Lớp 9A2, số 69 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000059', 'thcs_nguyen_du.9a2.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1294, 1370, NULL, '079311700060', 'Nguyễn Ngọc Hạnh', '2011-03-19', 'Nữ', 'Lớp 9A2, số 70 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000060', 'thcs_nguyen_du.9a2.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1295, 1371, NULL, '079211700061', 'Trần Hữu Huy', '2011-10-02', 'Nam', 'Lớp 9A2, số 71 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000061', 'thcs_nguyen_du.9a2.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1296, 1372, NULL, '079311700062', 'Lê Ngọc Hoa', '2011-05-13', 'Nữ', 'Lớp 9A2, số 72 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000062', 'thcs_nguyen_du.9a2.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1297, 1373, NULL, '079211700063', 'Phạm Hữu Hùng', '2011-12-24', 'Nam', 'Lớp 9A2, số 73 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000063', 'thcs_nguyen_du.9a2.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1298, 1374, NULL, '079311700064', 'Hoàng Ngọc Hương', '2011-07-07', 'Nữ', 'Lớp 9A2, số 74 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000064', 'thcs_nguyen_du.9a2.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1299, 1375, NULL, '079211700065', 'Huỳnh Hữu Hưng', '2011-02-18', 'Nam', 'Lớp 9A2, số 75 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000065', 'thcs_nguyen_du.9a2.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1300, 1376, NULL, '079311700066', 'Phan Ngọc Huyền', '2011-09-01', 'Nữ', 'Lớp 9A2, số 76 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000066', 'thcs_nguyen_du.9a2.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1301, 1377, NULL, '079211700067', 'Vũ Hữu Khoa', '2011-04-12', 'Nam', 'Lớp 9A2, số 77 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000067', 'thcs_nguyen_du.9a2.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1302, 1378, NULL, '079311700068', 'Võ Ngọc Lan', '2011-11-23', 'Nữ', 'Lớp 9A2, số 78 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000068', 'thcs_nguyen_du.9a2.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1303, 1379, NULL, '079211700069', 'Đặng Hữu Khang', '2011-06-06', 'Nam', 'Lớp 9A2, số 79 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000069', 'thcs_nguyen_du.9a2.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1304, 1380, NULL, '079311700070', 'Bùi Ngọc Linh', '2011-01-17', 'Nữ', 'Lớp 9A2, số 80 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000070', 'thcs_nguyen_du.9a2.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1305, 1381, NULL, '079211700071', 'Đỗ Hữu Khôi', '2011-08-28', 'Nam', 'Lớp 9A2, số 81 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000071', 'thcs_nguyen_du.9a2.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1306, 1382, NULL, '079311700072', 'Hồ Ngọc Mai', '2011-03-11', 'Nữ', 'Lớp 9A2, số 82 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000072', 'thcs_nguyen_du.9a2.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1307, 1383, NULL, '079211700073', 'Ngô Hữu Lâm', '2011-10-22', 'Nam', 'Lớp 9A2, số 83 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000073', 'thcs_nguyen_du.9a2.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1308, 1384, NULL, '079311700074', 'Dương Ngọc My', '2011-05-05', 'Nữ', 'Lớp 9A2, số 84 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000074', 'thcs_nguyen_du.9a2.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1309, 1385, NULL, '079211700075', 'Lý Hữu Long', '2011-12-16', 'Nam', 'Lớp 9A2, số 85 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000075', 'thcs_nguyen_du.9a2.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1310, 1386, NULL, '079311700076', 'Đinh Ngọc Ngân', '2011-07-27', 'Nữ', 'Lớp 9A2, số 86 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000076', 'thcs_nguyen_du.9a2.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1311, 1387, NULL, '079211700077', 'Đoàn Hữu Minh', '2011-02-10', 'Nam', 'Lớp 9A2, số 87 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000077', 'thcs_nguyen_du.9a2.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1312, 1388, NULL, '079311700078', 'Lâm Ngọc Nhung', '2011-09-21', 'Nữ', 'Lớp 9A2, số 88 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000078', 'thcs_nguyen_du.9a2.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1313, 1389, NULL, '079211700079', 'Trịnh Hữu Nam', '2011-04-04', 'Nam', 'Lớp 9A2, số 89 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000079', 'thcs_nguyen_du.9a2.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1314, 1390, NULL, '079311700080', 'Nguyễn Ngọc Trang', '2011-11-15', 'Nữ', 'Lớp 9A2, số 90 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000080', 'thcs_nguyen_du.9a2.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1315, 1391, NULL, '079211700081', 'Trần Đức An', '2011-07-27', 'Nam', 'Lớp 9A3, số 91 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000081', 'thcs_nguyen_du.9a3.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1316, 1392, NULL, '079311700082', 'Lê Kim Ánh', '2011-02-10', 'Nữ', 'Lớp 9A3, số 92 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000082', 'thcs_nguyen_du.9a3.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1317, 1393, NULL, '079211700083', 'Phạm Đức Bình', '2011-09-21', 'Nam', 'Lớp 9A3, số 93 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000083', 'thcs_nguyen_du.9a3.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1318, 1394, NULL, '079311700084', 'Hoàng Kim Bích', '2011-04-04', 'Nữ', 'Lớp 9A3, số 94 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000084', 'thcs_nguyen_du.9a3.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1319, 1395, NULL, '079211700085', 'Huỳnh Đức Cường', '2011-11-15', 'Nam', 'Lớp 9A3, số 95 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000085', 'thcs_nguyen_du.9a3.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1320, 1396, NULL, '079311700086', 'Phan Kim Chi', '2011-06-26', 'Nữ', 'Lớp 9A3, số 96 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000086', 'thcs_nguyen_du.9a3.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1321, 1397, NULL, '079211700087', 'Vũ Đức Dũng', '2011-01-09', 'Nam', 'Lớp 9A3, số 97 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000087', 'thcs_nguyen_du.9a3.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1322, 1398, NULL, '079311700088', 'Võ Kim Dung', '2011-08-20', 'Nữ', 'Lớp 9A3, số 98 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000088', 'thcs_nguyen_du.9a3.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1323, 1399, NULL, '079211700089', 'Đặng Đức Đạt', '2011-03-03', 'Nam', 'Lớp 9A3, số 99 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000089', 'thcs_nguyen_du.9a3.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1324, 1400, NULL, '079311700090', 'Bùi Kim Duyên', '2011-10-14', 'Nữ', 'Lớp 9A3, số 100 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000090', 'thcs_nguyen_du.9a3.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1325, 1401, NULL, '079211700091', 'Đỗ Đức Duy', '2011-05-25', 'Nam', 'Lớp 9A3, số 101 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000091', 'thcs_nguyen_du.9a3.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1326, 1402, NULL, '079311700092', 'Hồ Kim Giang', '2011-12-08', 'Nữ', 'Lớp 9A3, số 102 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000092', 'thcs_nguyen_du.9a3.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1327, 1403, NULL, '079211700093', 'Ngô Đức Giang', '2011-07-19', 'Nam', 'Lớp 9A3, số 103 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000093', 'thcs_nguyen_du.9a3.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1328, 1404, NULL, '079311700094', 'Dương Kim Hà', '2011-02-02', 'Nữ', 'Lớp 9A3, số 104 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000094', 'thcs_nguyen_du.9a3.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1329, 1405, NULL, '079211700095', 'Lý Đức Hải', '2011-09-13', 'Nam', 'Lớp 9A3, số 105 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000095', 'thcs_nguyen_du.9a3.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1330, 1406, NULL, '079311700096', 'Đinh Kim Hân', '2011-04-24', 'Nữ', 'Lớp 9A3, số 106 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000096', 'thcs_nguyen_du.9a3.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1331, 1407, NULL, '079211700097', 'Đoàn Đức Hiếu', '2011-11-07', 'Nam', 'Lớp 9A3, số 107 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000097', 'thcs_nguyen_du.9a3.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1332, 1408, NULL, '079311700098', 'Lâm Kim Hằng', '2011-06-18', 'Nữ', 'Lớp 9A3, số 108 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000098', 'thcs_nguyen_du.9a3.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1333, 1409, NULL, '079211700099', 'Trịnh Đức Hoàng', '2011-01-01', 'Nam', 'Lớp 9A3, số 109 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000099', 'thcs_nguyen_du.9a3.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1334, 1410, NULL, '079311700100', 'Nguyễn Kim Hạnh', '2011-08-12', 'Nữ', 'Lớp 9A3, số 110 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000100', 'thcs_nguyen_du.9a3.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1335, 1411, NULL, '079211700101', 'Trần Đức Huy', '2011-03-23', 'Nam', 'Lớp 9A3, số 111 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000101', 'thcs_nguyen_du.9a3.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1336, 1412, NULL, '079311700102', 'Lê Kim Hoa', '2011-10-06', 'Nữ', 'Lớp 9A3, số 112 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000102', 'thcs_nguyen_du.9a3.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1337, 1413, NULL, '079211700103', 'Phạm Đức Hùng', '2011-05-17', 'Nam', 'Lớp 9A3, số 113 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000103', 'thcs_nguyen_du.9a3.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1338, 1414, NULL, '079311700104', 'Hoàng Kim Hương', '2011-12-28', 'Nữ', 'Lớp 9A3, số 114 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000104', 'thcs_nguyen_du.9a3.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1339, 1415, NULL, '079211700105', 'Huỳnh Đức Hưng', '2011-07-11', 'Nam', 'Lớp 9A3, số 115 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000105', 'thcs_nguyen_du.9a3.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1340, 1416, NULL, '079311700106', 'Phan Kim Huyền', '2011-02-22', 'Nữ', 'Lớp 9A3, số 116 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000106', 'thcs_nguyen_du.9a3.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1341, 1417, NULL, '079211700107', 'Vũ Đức Khoa', '2011-09-05', 'Nam', 'Lớp 9A3, số 117 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000107', 'thcs_nguyen_du.9a3.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1342, 1418, NULL, '079311700108', 'Võ Kim Lan', '2011-04-16', 'Nữ', 'Lớp 9A3, số 118 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000108', 'thcs_nguyen_du.9a3.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1343, 1419, NULL, '079211700109', 'Đặng Đức Khang', '2011-11-27', 'Nam', 'Lớp 9A3, số 119 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000109', 'thcs_nguyen_du.9a3.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1344, 1420, NULL, '079311700110', 'Bùi Kim Linh', '2011-06-10', 'Nữ', 'Lớp 9A3, số 120 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000110', 'thcs_nguyen_du.9a3.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1345, 1421, NULL, '079211700111', 'Đỗ Đức Khôi', '2011-01-21', 'Nam', 'Lớp 9A3, số 121 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000111', 'thcs_nguyen_du.9a3.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1346, 1422, NULL, '079311700112', 'Hồ Kim Mai', '2011-08-04', 'Nữ', 'Lớp 9A3, số 122 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000112', 'thcs_nguyen_du.9a3.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1347, 1423, NULL, '079211700113', 'Ngô Đức Lâm', '2011-03-15', 'Nam', 'Lớp 9A3, số 123 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000113', 'thcs_nguyen_du.9a3.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1348, 1424, NULL, '079311700114', 'Dương Kim My', '2011-10-26', 'Nữ', 'Lớp 9A3, số 124 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000114', 'thcs_nguyen_du.9a3.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1349, 1425, NULL, '079211700115', 'Lý Đức Long', '2011-05-09', 'Nam', 'Lớp 9A3, số 125 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000115', 'thcs_nguyen_du.9a3.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1350, 1426, NULL, '079311700116', 'Đinh Kim Ngân', '2011-12-20', 'Nữ', 'Lớp 9A3, số 126 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000116', 'thcs_nguyen_du.9a3.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1351, 1427, NULL, '079211700117', 'Đoàn Đức Minh', '2011-07-03', 'Nam', 'Lớp 9A3, số 127 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000117', 'thcs_nguyen_du.9a3.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1352, 1428, NULL, '079311700118', 'Lâm Kim Nhung', '2011-02-14', 'Nữ', 'Lớp 9A3, số 128 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000118', 'thcs_nguyen_du.9a3.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1353, 1429, NULL, '079211700119', 'Trịnh Đức Nam', '2011-09-25', 'Nam', 'Lớp 9A3, số 129 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000119', 'thcs_nguyen_du.9a3.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1354, 1430, NULL, '079311700120', 'Nguyễn Kim Trang', '2011-04-08', 'Nữ', 'Lớp 9A3, số 130 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000120', 'thcs_nguyen_du.9a3.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1355, 1431, NULL, '079211700121', 'Trần Đình An', '2011-12-20', 'Nam', 'Lớp 9A4, số 131 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000121', 'thcs_nguyen_du.9a4.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1356, 1432, NULL, '079311700122', 'Lê Mai Ánh', '2011-07-03', 'Nữ', 'Lớp 9A4, số 132 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000122', 'thcs_nguyen_du.9a4.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1357, 1433, NULL, '079211700123', 'Phạm Đình Bình', '2011-02-14', 'Nam', 'Lớp 9A4, số 133 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000123', 'thcs_nguyen_du.9a4.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1358, 1434, NULL, '079311700124', 'Hoàng Mai Bích', '2011-09-25', 'Nữ', 'Lớp 9A4, số 134 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000124', 'thcs_nguyen_du.9a4.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1359, 1435, NULL, '079211700125', 'Huỳnh Đình Cường', '2011-04-08', 'Nam', 'Lớp 9A4, số 135 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000125', 'thcs_nguyen_du.9a4.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1360, 1436, NULL, '079311700126', 'Phan Mai Chi', '2011-11-19', 'Nữ', 'Lớp 9A4, số 136 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000126', 'thcs_nguyen_du.9a4.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1361, 1437, NULL, '079211700127', 'Vũ Đình Dũng', '2011-06-02', 'Nam', 'Lớp 9A4, số 137 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000127', 'thcs_nguyen_du.9a4.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1362, 1438, NULL, '079311700128', 'Võ Mai Dung', '2011-01-13', 'Nữ', 'Lớp 9A4, số 138 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000128', 'thcs_nguyen_du.9a4.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1363, 1439, NULL, '079211700129', 'Đặng Đình Đạt', '2011-08-24', 'Nam', 'Lớp 9A4, số 139 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000129', 'thcs_nguyen_du.9a4.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1364, 1440, NULL, '079311700130', 'Bùi Mai Duyên', '2011-03-07', 'Nữ', 'Lớp 9A4, số 140 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000130', 'thcs_nguyen_du.9a4.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1365, 1441, NULL, '079211700131', 'Đỗ Đình Duy', '2011-10-18', 'Nam', 'Lớp 9A4, số 141 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000131', 'thcs_nguyen_du.9a4.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1366, 1442, NULL, '079311700132', 'Hồ Mai Giang', '2011-05-01', 'Nữ', 'Lớp 9A4, số 142 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000132', 'thcs_nguyen_du.9a4.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1367, 1443, NULL, '079211700133', 'Ngô Đình Giang', '2011-12-12', 'Nam', 'Lớp 9A4, số 143 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000133', 'thcs_nguyen_du.9a4.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1368, 1444, NULL, '079311700134', 'Dương Mai Hà', '2011-07-23', 'Nữ', 'Lớp 9A4, số 144 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000134', 'thcs_nguyen_du.9a4.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1369, 1445, NULL, '079211700135', 'Lý Đình Hải', '2011-02-06', 'Nam', 'Lớp 9A4, số 145 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000135', 'thcs_nguyen_du.9a4.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1370, 1446, NULL, '079311700136', 'Đinh Mai Hân', '2011-09-17', 'Nữ', 'Lớp 9A4, số 146 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000136', 'thcs_nguyen_du.9a4.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1371, 1447, NULL, '079211700137', 'Đoàn Đình Hiếu', '2011-04-28', 'Nam', 'Lớp 9A4, số 147 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000137', 'thcs_nguyen_du.9a4.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1372, 1448, NULL, '079311700138', 'Lâm Mai Hằng', '2011-11-11', 'Nữ', 'Lớp 9A4, số 148 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000138', 'thcs_nguyen_du.9a4.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1373, 1449, NULL, '079211700139', 'Trịnh Đình Hoàng', '2011-06-22', 'Nam', 'Lớp 9A4, số 149 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000139', 'thcs_nguyen_du.9a4.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1374, 1450, NULL, '079311700140', 'Nguyễn Mai Hạnh', '2011-01-05', 'Nữ', 'Lớp 9A4, số 150 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000140', 'thcs_nguyen_du.9a4.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1375, 1451, NULL, '079211700141', 'Trần Đình Huy', '2011-08-16', 'Nam', 'Lớp 9A4, số 151 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000141', 'thcs_nguyen_du.9a4.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1376, 1452, NULL, '079311700142', 'Lê Mai Hoa', '2011-03-27', 'Nữ', 'Lớp 9A4, số 152 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000142', 'thcs_nguyen_du.9a4.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1377, 1453, NULL, '079211700143', 'Phạm Đình Hùng', '2011-10-10', 'Nam', 'Lớp 9A4, số 153 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000143', 'thcs_nguyen_du.9a4.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1378, 1454, NULL, '079311700144', 'Hoàng Mai Hương', '2011-05-21', 'Nữ', 'Lớp 9A4, số 154 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000144', 'thcs_nguyen_du.9a4.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1379, 1455, NULL, '079211700145', 'Huỳnh Đình Hưng', '2011-12-04', 'Nam', 'Lớp 9A4, số 155 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000145', 'thcs_nguyen_du.9a4.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1380, 1456, NULL, '079311700146', 'Phan Mai Huyền', '2011-07-15', 'Nữ', 'Lớp 9A4, số 156 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000146', 'thcs_nguyen_du.9a4.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1381, 1457, NULL, '079211700147', 'Vũ Đình Khoa', '2011-02-26', 'Nam', 'Lớp 9A4, số 157 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000147', 'thcs_nguyen_du.9a4.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1382, 1458, NULL, '079311700148', 'Võ Mai Lan', '2011-09-09', 'Nữ', 'Lớp 9A4, số 158 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000148', 'thcs_nguyen_du.9a4.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1383, 1459, NULL, '079211700149', 'Đặng Đình Khang', '2011-04-20', 'Nam', 'Lớp 9A4, số 159 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000149', 'thcs_nguyen_du.9a4.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1384, 1460, NULL, '079311700150', 'Bùi Mai Linh', '2011-11-03', 'Nữ', 'Lớp 9A4, số 160 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000150', 'thcs_nguyen_du.9a4.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1385, 1461, NULL, '079211700151', 'Đỗ Đình Khôi', '2011-06-14', 'Nam', 'Lớp 9A4, số 161 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000151', 'thcs_nguyen_du.9a4.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1386, 1462, NULL, '079311700152', 'Hồ Mai Mai', '2011-01-25', 'Nữ', 'Lớp 9A4, số 162 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000152', 'thcs_nguyen_du.9a4.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1387, 1463, NULL, '079211700153', 'Ngô Đình Lâm', '2011-08-08', 'Nam', 'Lớp 9A4, số 163 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000153', 'thcs_nguyen_du.9a4.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1388, 1464, NULL, '079311700154', 'Dương Mai My', '2011-03-19', 'Nữ', 'Lớp 9A4, số 164 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000154', 'thcs_nguyen_du.9a4.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1389, 1465, NULL, '079211700155', 'Lý Đình Long', '2011-10-02', 'Nam', 'Lớp 9A4, số 165 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000155', 'thcs_nguyen_du.9a4.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1390, 1466, NULL, '079311700156', 'Đinh Mai Ngân', '2011-05-13', 'Nữ', 'Lớp 9A4, số 166 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000156', 'thcs_nguyen_du.9a4.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1391, 1467, NULL, '079211700157', 'Đoàn Đình Minh', '2011-12-24', 'Nam', 'Lớp 9A4, số 167 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000157', 'thcs_nguyen_du.9a4.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1392, 1468, NULL, '079311700158', 'Lâm Mai Nhung', '2011-07-07', 'Nữ', 'Lớp 9A4, số 168 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000158', 'thcs_nguyen_du.9a4.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1393, 1469, NULL, '079211700159', 'Trịnh Đình Nam', '2011-02-18', 'Nam', 'Lớp 9A4, số 169 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000159', 'thcs_nguyen_du.9a4.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1394, 1470, NULL, '079311700160', 'Nguyễn Mai Trang', '2011-09-01', 'Nữ', 'Lớp 9A4, số 170 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000160', 'thcs_nguyen_du.9a4.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1395, 1471, NULL, '079211700161', 'Trần Quang An', '2011-05-13', 'Nam', 'Lớp 9A5, số 171 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000161', 'thcs_nguyen_du.9a5.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1396, 1472, NULL, '079311700162', 'Lê Phương Ánh', '2011-12-24', 'Nữ', 'Lớp 9A5, số 172 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000162', 'thcs_nguyen_du.9a5.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1397, 1473, NULL, '079211700163', 'Phạm Quang Bình', '2011-07-07', 'Nam', 'Lớp 9A5, số 173 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000163', 'thcs_nguyen_du.9a5.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1398, 1474, NULL, '079311700164', 'Hoàng Phương Bích', '2011-02-18', 'Nữ', 'Lớp 9A5, số 174 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000164', 'thcs_nguyen_du.9a5.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1399, 1475, NULL, '079211700165', 'Huỳnh Quang Cường', '2011-09-01', 'Nam', 'Lớp 9A5, số 175 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000165', 'thcs_nguyen_du.9a5.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1400, 1476, NULL, '079311700166', 'Phan Phương Chi', '2011-04-12', 'Nữ', 'Lớp 9A5, số 176 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000166', 'thcs_nguyen_du.9a5.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1401, 1477, NULL, '079211700167', 'Vũ Quang Dũng', '2011-11-23', 'Nam', 'Lớp 9A5, số 177 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000167', 'thcs_nguyen_du.9a5.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1402, 1478, NULL, '079311700168', 'Võ Phương Dung', '2011-06-06', 'Nữ', 'Lớp 9A5, số 178 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000168', 'thcs_nguyen_du.9a5.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1403, 1479, NULL, '079211700169', 'Đặng Quang Đạt', '2011-01-17', 'Nam', 'Lớp 9A5, số 179 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000169', 'thcs_nguyen_du.9a5.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1404, 1480, NULL, '079311700170', 'Bùi Phương Duyên', '2011-08-28', 'Nữ', 'Lớp 9A5, số 180 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000170', 'thcs_nguyen_du.9a5.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1405, 1481, NULL, '079211700171', 'Đỗ Quang Duy', '2011-03-11', 'Nam', 'Lớp 9A5, số 181 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000171', 'thcs_nguyen_du.9a5.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1406, 1482, NULL, '079311700172', 'Hồ Phương Giang', '2011-10-22', 'Nữ', 'Lớp 9A5, số 182 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000172', 'thcs_nguyen_du.9a5.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed');
INSERT INTO `thisinh` (`maThiSinh`, `maTaiKhoan`, `maHoSoThiSinh`, `soDinhDanh_CCCD`, `hoTen`, `ngaySinh`, `gioiTinh`, `diaChi`, `soDienThoai`, `email`, `matruong`, `duDieuKien`, `trangthai`, `soBaoDanh`, `tenDiaDiemThi`, `phongthi`, `lichThi`, `ngayTao`, `ngayCapNhat`, `trangThaiTrungTuyen`) VALUES
(1407, 1483, NULL, '079211700173', 'Ngô Quang Giang', '2011-05-05', 'Nam', 'Lớp 9A5, số 183 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000173', 'thcs_nguyen_du.9a5.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1408, 1484, NULL, '079311700174', 'Dương Phương Hà', '2011-12-16', 'Nữ', 'Lớp 9A5, số 184 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000174', 'thcs_nguyen_du.9a5.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1409, 1485, NULL, '079211700175', 'Lý Quang Hải', '2011-07-27', 'Nam', 'Lớp 9A5, số 185 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000175', 'thcs_nguyen_du.9a5.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1410, 1486, NULL, '079311700176', 'Đinh Phương Hân', '2011-02-10', 'Nữ', 'Lớp 9A5, số 186 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000176', 'thcs_nguyen_du.9a5.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1411, 1487, NULL, '079211700177', 'Đoàn Quang Hiếu', '2011-09-21', 'Nam', 'Lớp 9A5, số 187 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000177', 'thcs_nguyen_du.9a5.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1412, 1488, NULL, '079311700178', 'Lâm Phương Hằng', '2011-04-04', 'Nữ', 'Lớp 9A5, số 188 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000178', 'thcs_nguyen_du.9a5.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1413, 1489, NULL, '079211700179', 'Trịnh Quang Hoàng', '2011-11-15', 'Nam', 'Lớp 9A5, số 189 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000179', 'thcs_nguyen_du.9a5.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1414, 1490, NULL, '079311700180', 'Nguyễn Phương Hạnh', '2011-06-26', 'Nữ', 'Lớp 9A5, số 190 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000180', 'thcs_nguyen_du.9a5.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1415, 1491, NULL, '079211700181', 'Trần Quang Huy', '2011-01-09', 'Nam', 'Lớp 9A5, số 191 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000181', 'thcs_nguyen_du.9a5.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1416, 1492, NULL, '079311700182', 'Lê Phương Hoa', '2011-08-20', 'Nữ', 'Lớp 9A5, số 192 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000182', 'thcs_nguyen_du.9a5.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1417, 1493, NULL, '079211700183', 'Phạm Quang Hùng', '2011-03-03', 'Nam', 'Lớp 9A5, số 193 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000183', 'thcs_nguyen_du.9a5.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1418, 1494, NULL, '079311700184', 'Hoàng Phương Hương', '2011-10-14', 'Nữ', 'Lớp 9A5, số 194 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000184', 'thcs_nguyen_du.9a5.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1419, 1495, NULL, '079211700185', 'Huỳnh Quang Hưng', '2011-05-25', 'Nam', 'Lớp 9A5, số 195 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000185', 'thcs_nguyen_du.9a5.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1420, 1496, NULL, '079311700186', 'Phan Phương Huyền', '2011-12-08', 'Nữ', 'Lớp 9A5, số 196 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000186', 'thcs_nguyen_du.9a5.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1421, 1497, NULL, '079211700187', 'Vũ Quang Khoa', '2011-07-19', 'Nam', 'Lớp 9A5, số 197 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000187', 'thcs_nguyen_du.9a5.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1422, 1498, NULL, '079311700188', 'Võ Phương Lan', '2011-02-02', 'Nữ', 'Lớp 9A5, số 198 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000188', 'thcs_nguyen_du.9a5.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1423, 1499, NULL, '079211700189', 'Đặng Quang Khang', '2011-09-13', 'Nam', 'Lớp 9A5, số 199 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000189', 'thcs_nguyen_du.9a5.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1424, 1500, NULL, '079311700190', 'Bùi Phương Linh', '2011-04-24', 'Nữ', 'Lớp 9A5, số 200 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000190', 'thcs_nguyen_du.9a5.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1425, 1501, NULL, '079211700191', 'Đỗ Quang Khôi', '2011-11-07', 'Nam', 'Lớp 9A5, số 201 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000191', 'thcs_nguyen_du.9a5.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1426, 1502, NULL, '079311700192', 'Hồ Phương Mai', '2011-06-18', 'Nữ', 'Lớp 9A5, số 202 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000192', 'thcs_nguyen_du.9a5.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1427, 1503, NULL, '079211700193', 'Ngô Quang Lâm', '2011-01-01', 'Nam', 'Lớp 9A5, số 203 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000193', 'thcs_nguyen_du.9a5.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1428, 1504, NULL, '079311700194', 'Dương Phương My', '2011-08-12', 'Nữ', 'Lớp 9A5, số 204 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000194', 'thcs_nguyen_du.9a5.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1429, 1505, NULL, '079211700195', 'Lý Quang Long', '2011-03-23', 'Nam', 'Lớp 9A5, số 205 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000195', 'thcs_nguyen_du.9a5.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1430, 1506, NULL, '079311700196', 'Đinh Phương Ngân', '2011-10-06', 'Nữ', 'Lớp 9A5, số 206 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000196', 'thcs_nguyen_du.9a5.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1431, 1507, NULL, '079211700197', 'Đoàn Quang Minh', '2011-05-17', 'Nam', 'Lớp 9A5, số 207 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000197', 'thcs_nguyen_du.9a5.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1432, 1508, NULL, '079311700198', 'Lâm Phương Nhung', '2011-12-28', 'Nữ', 'Lớp 9A5, số 208 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000198', 'thcs_nguyen_du.9a5.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1433, 1509, NULL, '079211700199', 'Trịnh Quang Nam', '2011-07-11', 'Nam', 'Lớp 9A5, số 209 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000199', 'thcs_nguyen_du.9a5.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1434, 1510, NULL, '079311700200', 'Nguyễn Phương Trang', '2011-02-22', 'Nữ', 'Lớp 9A5, số 210 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000200', 'thcs_nguyen_du.9a5.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1435, 1511, NULL, '079211700201', 'Trần Minh An', '2011-10-06', 'Nam', 'Lớp 9A6, số 211 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000201', 'thcs_nguyen_du.9a6.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1436, 1512, NULL, '079311700202', 'Lê Thảo Ánh', '2011-05-17', 'Nữ', 'Lớp 9A6, số 212 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000202', 'thcs_nguyen_du.9a6.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1437, 1513, NULL, '079211700203', 'Phạm Minh Bình', '2011-12-28', 'Nam', 'Lớp 9A6, số 213 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000203', 'thcs_nguyen_du.9a6.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1438, 1514, NULL, '079311700204', 'Hoàng Thảo Bích', '2011-07-11', 'Nữ', 'Lớp 9A6, số 214 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000204', 'thcs_nguyen_du.9a6.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1439, 1515, NULL, '079211700205', 'Huỳnh Minh Cường', '2011-02-22', 'Nam', 'Lớp 9A6, số 215 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000205', 'thcs_nguyen_du.9a6.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1440, 1516, NULL, '079311700206', 'Phan Thảo Chi', '2011-09-05', 'Nữ', 'Lớp 9A6, số 216 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000206', 'thcs_nguyen_du.9a6.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1441, 1517, NULL, '079211700207', 'Vũ Minh Dũng', '2011-04-16', 'Nam', 'Lớp 9A6, số 217 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000207', 'thcs_nguyen_du.9a6.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1442, 1518, NULL, '079311700208', 'Võ Thảo Dung', '2011-11-27', 'Nữ', 'Lớp 9A6, số 218 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000208', 'thcs_nguyen_du.9a6.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1443, 1519, NULL, '079211700209', 'Đặng Minh Đạt', '2011-06-10', 'Nam', 'Lớp 9A6, số 219 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000209', 'thcs_nguyen_du.9a6.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1444, 1520, NULL, '079311700210', 'Bùi Thảo Duyên', '2011-01-21', 'Nữ', 'Lớp 9A6, số 220 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000210', 'thcs_nguyen_du.9a6.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1445, 1521, NULL, '079211700211', 'Đỗ Minh Duy', '2011-08-04', 'Nam', 'Lớp 9A6, số 221 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000211', 'thcs_nguyen_du.9a6.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1446, 1522, NULL, '079311700212', 'Hồ Thảo Giang', '2011-03-15', 'Nữ', 'Lớp 9A6, số 222 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000212', 'thcs_nguyen_du.9a6.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1447, 1523, NULL, '079211700213', 'Ngô Minh Giang', '2011-10-26', 'Nam', 'Lớp 9A6, số 223 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000213', 'thcs_nguyen_du.9a6.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1448, 1524, NULL, '079311700214', 'Dương Thảo Hà', '2011-05-09', 'Nữ', 'Lớp 9A6, số 224 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000214', 'thcs_nguyen_du.9a6.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1449, 1525, NULL, '079211700215', 'Lý Minh Hải', '2011-12-20', 'Nam', 'Lớp 9A6, số 225 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000215', 'thcs_nguyen_du.9a6.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1450, 1526, NULL, '079311700216', 'Đinh Thảo Hân', '2011-07-03', 'Nữ', 'Lớp 9A6, số 226 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000216', 'thcs_nguyen_du.9a6.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1451, 1527, NULL, '079211700217', 'Đoàn Minh Hiếu', '2011-02-14', 'Nam', 'Lớp 9A6, số 227 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000217', 'thcs_nguyen_du.9a6.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1452, 1528, NULL, '079311700218', 'Lâm Thảo Hằng', '2011-09-25', 'Nữ', 'Lớp 9A6, số 228 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000218', 'thcs_nguyen_du.9a6.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1453, 1529, NULL, '079211700219', 'Trịnh Minh Hoàng', '2011-04-08', 'Nam', 'Lớp 9A6, số 229 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000219', 'thcs_nguyen_du.9a6.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1454, 1530, NULL, '079311700220', 'Nguyễn Thảo Hạnh', '2011-11-19', 'Nữ', 'Lớp 9A6, số 230 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000220', 'thcs_nguyen_du.9a6.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1455, 1531, NULL, '079211700221', 'Trần Minh Huy', '2011-06-02', 'Nam', 'Lớp 9A6, số 231 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000221', 'thcs_nguyen_du.9a6.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1456, 1532, NULL, '079311700222', 'Lê Thảo Hoa', '2011-01-13', 'Nữ', 'Lớp 9A6, số 232 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000222', 'thcs_nguyen_du.9a6.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1457, 1533, NULL, '079211700223', 'Phạm Minh Hùng', '2011-08-24', 'Nam', 'Lớp 9A6, số 233 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000223', 'thcs_nguyen_du.9a6.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1458, 1534, NULL, '079311700224', 'Hoàng Thảo Hương', '2011-03-07', 'Nữ', 'Lớp 9A6, số 234 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000224', 'thcs_nguyen_du.9a6.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1459, 1535, NULL, '079211700225', 'Huỳnh Minh Hưng', '2011-10-18', 'Nam', 'Lớp 9A6, số 235 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000225', 'thcs_nguyen_du.9a6.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1460, 1536, NULL, '079311700226', 'Phan Thảo Huyền', '2011-05-01', 'Nữ', 'Lớp 9A6, số 236 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000226', 'thcs_nguyen_du.9a6.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1461, 1537, NULL, '079211700227', 'Vũ Minh Khoa', '2011-12-12', 'Nam', 'Lớp 9A6, số 237 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000227', 'thcs_nguyen_du.9a6.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1462, 1538, NULL, '079311700228', 'Võ Thảo Lan', '2011-07-23', 'Nữ', 'Lớp 9A6, số 238 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000228', 'thcs_nguyen_du.9a6.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1463, 1539, NULL, '079211700229', 'Đặng Minh Khang', '2011-02-06', 'Nam', 'Lớp 9A6, số 239 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000229', 'thcs_nguyen_du.9a6.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1464, 1540, NULL, '079311700230', 'Bùi Thảo Linh', '2011-09-17', 'Nữ', 'Lớp 9A6, số 240 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000230', 'thcs_nguyen_du.9a6.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1465, 1541, NULL, '079211700231', 'Đỗ Minh Khôi', '2011-04-28', 'Nam', 'Lớp 9A6, số 241 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000231', 'thcs_nguyen_du.9a6.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1466, 1542, NULL, '079311700232', 'Hồ Thảo Mai', '2011-11-11', 'Nữ', 'Lớp 9A6, số 242 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000232', 'thcs_nguyen_du.9a6.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1467, 1543, NULL, '079211700233', 'Ngô Minh Lâm', '2011-06-22', 'Nam', 'Lớp 9A6, số 243 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000233', 'thcs_nguyen_du.9a6.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1468, 1544, NULL, '079311700234', 'Dương Thảo My', '2011-01-05', 'Nữ', 'Lớp 9A6, số 244 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000234', 'thcs_nguyen_du.9a6.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1469, 1545, NULL, '079211700235', 'Lý Minh Long', '2011-08-16', 'Nam', 'Lớp 9A6, số 245 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000235', 'thcs_nguyen_du.9a6.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1470, 1546, NULL, '079311700236', 'Đinh Thảo Ngân', '2011-03-27', 'Nữ', 'Lớp 9A6, số 246 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000236', 'thcs_nguyen_du.9a6.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1471, 1547, NULL, '079211700237', 'Đoàn Minh Minh', '2011-10-10', 'Nam', 'Lớp 9A6, số 247 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000237', 'thcs_nguyen_du.9a6.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1472, 1548, NULL, '079311700238', 'Lâm Thảo Nhung', '2011-05-21', 'Nữ', 'Lớp 9A6, số 248 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000238', 'thcs_nguyen_du.9a6.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1473, 1549, NULL, '079211700239', 'Trịnh Minh Nam', '2011-12-04', 'Nam', 'Lớp 9A6, số 249 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000239', 'thcs_nguyen_du.9a6.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1474, 1550, NULL, '079311700240', 'Nguyễn Thảo Trang', '2011-07-15', 'Nữ', 'Lớp 9A6, số 250 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000240', 'thcs_nguyen_du.9a6.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1475, 1551, NULL, '079211700241', 'Trần Tuấn An', '2011-03-27', 'Nam', 'Lớp 9A7, số 251 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000241', 'thcs_nguyen_du.9a7.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1476, 1552, NULL, '079311700242', 'Lê Khánh Ánh', '2011-10-10', 'Nữ', 'Lớp 9A7, số 252 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000242', 'thcs_nguyen_du.9a7.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1477, 1553, NULL, '079211700243', 'Phạm Tuấn Bình', '2011-05-21', 'Nam', 'Lớp 9A7, số 253 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000243', 'thcs_nguyen_du.9a7.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1478, 1554, NULL, '079311700244', 'Hoàng Khánh Bích', '2011-12-04', 'Nữ', 'Lớp 9A7, số 254 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000244', 'thcs_nguyen_du.9a7.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1479, 1555, NULL, '079211700245', 'Huỳnh Tuấn Cường', '2011-07-15', 'Nam', 'Lớp 9A7, số 255 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000245', 'thcs_nguyen_du.9a7.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1480, 1556, NULL, '079311700246', 'Phan Khánh Chi', '2011-02-26', 'Nữ', 'Lớp 9A7, số 256 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000246', 'thcs_nguyen_du.9a7.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1481, 1557, NULL, '079211700247', 'Vũ Tuấn Dũng', '2011-09-09', 'Nam', 'Lớp 9A7, số 257 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000247', 'thcs_nguyen_du.9a7.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1482, 1558, NULL, '079311700248', 'Võ Khánh Dung', '2011-04-20', 'Nữ', 'Lớp 9A7, số 258 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000248', 'thcs_nguyen_du.9a7.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1483, 1559, NULL, '079211700249', 'Đặng Tuấn Đạt', '2011-11-03', 'Nam', 'Lớp 9A7, số 259 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000249', 'thcs_nguyen_du.9a7.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1484, 1560, NULL, '079311700250', 'Bùi Khánh Duyên', '2011-06-14', 'Nữ', 'Lớp 9A7, số 260 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000250', 'thcs_nguyen_du.9a7.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1485, 1561, NULL, '079211700251', 'Đỗ Tuấn Duy', '2011-01-25', 'Nam', 'Lớp 9A7, số 261 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000251', 'thcs_nguyen_du.9a7.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1486, 1562, NULL, '079311700252', 'Hồ Khánh Giang', '2011-08-08', 'Nữ', 'Lớp 9A7, số 262 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000252', 'thcs_nguyen_du.9a7.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1487, 1563, NULL, '079211700253', 'Ngô Tuấn Giang', '2011-03-19', 'Nam', 'Lớp 9A7, số 263 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000253', 'thcs_nguyen_du.9a7.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1488, 1564, NULL, '079311700254', 'Dương Khánh Hà', '2011-10-02', 'Nữ', 'Lớp 9A7, số 264 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000254', 'thcs_nguyen_du.9a7.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1489, 1565, NULL, '079211700255', 'Lý Tuấn Hải', '2011-05-13', 'Nam', 'Lớp 9A7, số 265 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000255', 'thcs_nguyen_du.9a7.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1490, 1566, NULL, '079311700256', 'Đinh Khánh Hân', '2011-12-24', 'Nữ', 'Lớp 9A7, số 266 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000256', 'thcs_nguyen_du.9a7.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1491, 1567, NULL, '079211700257', 'Đoàn Tuấn Hiếu', '2011-07-07', 'Nam', 'Lớp 9A7, số 267 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000257', 'thcs_nguyen_du.9a7.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1492, 1568, NULL, '079311700258', 'Lâm Khánh Hằng', '2011-02-18', 'Nữ', 'Lớp 9A7, số 268 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000258', 'thcs_nguyen_du.9a7.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1493, 1569, NULL, '079211700259', 'Trịnh Tuấn Hoàng', '2011-09-01', 'Nam', 'Lớp 9A7, số 269 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000259', 'thcs_nguyen_du.9a7.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1494, 1570, NULL, '079311700260', 'Nguyễn Khánh Hạnh', '2011-04-12', 'Nữ', 'Lớp 9A7, số 270 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000260', 'thcs_nguyen_du.9a7.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1495, 1571, NULL, '079211700261', 'Trần Tuấn Huy', '2011-11-23', 'Nam', 'Lớp 9A7, số 271 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000261', 'thcs_nguyen_du.9a7.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1496, 1572, NULL, '079311700262', 'Lê Khánh Hoa', '2011-06-06', 'Nữ', 'Lớp 9A7, số 272 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000262', 'thcs_nguyen_du.9a7.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1497, 1573, NULL, '079211700263', 'Phạm Tuấn Hùng', '2011-01-17', 'Nam', 'Lớp 9A7, số 273 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000263', 'thcs_nguyen_du.9a7.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1498, 1574, NULL, '079311700264', 'Hoàng Khánh Hương', '2011-08-28', 'Nữ', 'Lớp 9A7, số 274 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000264', 'thcs_nguyen_du.9a7.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1499, 1575, NULL, '079211700265', 'Huỳnh Tuấn Hưng', '2011-03-11', 'Nam', 'Lớp 9A7, số 275 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000265', 'thcs_nguyen_du.9a7.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1500, 1576, NULL, '079311700266', 'Phan Khánh Huyền', '2011-10-22', 'Nữ', 'Lớp 9A7, số 276 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000266', 'thcs_nguyen_du.9a7.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1501, 1577, NULL, '079211700267', 'Vũ Tuấn Khoa', '2011-05-05', 'Nam', 'Lớp 9A7, số 277 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000267', 'thcs_nguyen_du.9a7.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1502, 1578, NULL, '079311700268', 'Võ Khánh Lan', '2011-12-16', 'Nữ', 'Lớp 9A7, số 278 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000268', 'thcs_nguyen_du.9a7.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1503, 1579, NULL, '079211700269', 'Đặng Tuấn Khang', '2011-07-27', 'Nam', 'Lớp 9A7, số 279 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000269', 'thcs_nguyen_du.9a7.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1504, 1580, NULL, '079311700270', 'Bùi Khánh Linh', '2011-02-10', 'Nữ', 'Lớp 9A7, số 280 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000270', 'thcs_nguyen_du.9a7.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1505, 1581, NULL, '079211700271', 'Đỗ Tuấn Khôi', '2011-09-21', 'Nam', 'Lớp 9A7, số 281 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000271', 'thcs_nguyen_du.9a7.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1506, 1582, NULL, '079311700272', 'Hồ Khánh Mai', '2011-04-04', 'Nữ', 'Lớp 9A7, số 282 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000272', 'thcs_nguyen_du.9a7.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1507, 1583, NULL, '079211700273', 'Ngô Tuấn Lâm', '2011-11-15', 'Nam', 'Lớp 9A7, số 283 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000273', 'thcs_nguyen_du.9a7.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1508, 1584, NULL, '079311700274', 'Dương Khánh My', '2011-06-26', 'Nữ', 'Lớp 9A7, số 284 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000274', 'thcs_nguyen_du.9a7.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1509, 1585, NULL, '079211700275', 'Lý Tuấn Long', '2011-01-09', 'Nam', 'Lớp 9A7, số 285 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000275', 'thcs_nguyen_du.9a7.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1510, 1586, NULL, '079311700276', 'Đinh Khánh Ngân', '2011-08-20', 'Nữ', 'Lớp 9A7, số 286 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000276', 'thcs_nguyen_du.9a7.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1511, 1587, NULL, '079211700277', 'Đoàn Tuấn Minh', '2011-03-03', 'Nam', 'Lớp 9A7, số 287 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000277', 'thcs_nguyen_du.9a7.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1512, 1588, NULL, '079311700278', 'Lâm Khánh Nhung', '2011-10-14', 'Nữ', 'Lớp 9A7, số 288 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000278', 'thcs_nguyen_du.9a7.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1513, 1589, NULL, '079211700279', 'Trịnh Tuấn Nam', '2011-05-25', 'Nam', 'Lớp 9A7, số 289 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000279', 'thcs_nguyen_du.9a7.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1514, 1590, NULL, '079311700280', 'Nguyễn Khánh Trang', '2011-12-08', 'Nữ', 'Lớp 9A7, số 290 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000280', 'thcs_nguyen_du.9a7.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1515, 1591, NULL, '079211700281', 'Trần Gia An', '2011-08-20', 'Nam', 'Lớp 9A8, số 291 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000281', 'thcs_nguyen_du.9a8.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1516, 1592, NULL, '079311700282', 'Lê Quỳnh Ánh', '2011-03-03', 'Nữ', 'Lớp 9A8, số 292 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000282', 'thcs_nguyen_du.9a8.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1517, 1593, NULL, '079211700283', 'Phạm Gia Bình', '2011-10-14', 'Nam', 'Lớp 9A8, số 293 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000283', 'thcs_nguyen_du.9a8.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1518, 1594, NULL, '079311700284', 'Hoàng Quỳnh Bích', '2011-05-25', 'Nữ', 'Lớp 9A8, số 294 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000284', 'thcs_nguyen_du.9a8.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1519, 1595, NULL, '079211700285', 'Huỳnh Gia Cường', '2011-12-08', 'Nam', 'Lớp 9A8, số 295 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000285', 'thcs_nguyen_du.9a8.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1520, 1596, NULL, '079311700286', 'Phan Quỳnh Chi', '2011-07-19', 'Nữ', 'Lớp 9A8, số 296 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000286', 'thcs_nguyen_du.9a8.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1521, 1597, NULL, '079211700287', 'Vũ Gia Dũng', '2011-02-02', 'Nam', 'Lớp 9A8, số 297 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000287', 'thcs_nguyen_du.9a8.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1522, 1598, NULL, '079311700288', 'Võ Quỳnh Dung', '2011-09-13', 'Nữ', 'Lớp 9A8, số 298 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000288', 'thcs_nguyen_du.9a8.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1523, 1599, NULL, '079211700289', 'Đặng Gia Đạt', '2011-04-24', 'Nam', 'Lớp 9A8, số 299 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000289', 'thcs_nguyen_du.9a8.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1524, 1600, NULL, '079311700290', 'Bùi Quỳnh Duyên', '2011-11-07', 'Nữ', 'Lớp 9A8, số 300 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000290', 'thcs_nguyen_du.9a8.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1525, 1601, NULL, '079211700291', 'Đỗ Gia Duy', '2011-06-18', 'Nam', 'Lớp 9A8, số 301 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000291', 'thcs_nguyen_du.9a8.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1526, 1602, NULL, '079311700292', 'Hồ Quỳnh Giang', '2011-01-01', 'Nữ', 'Lớp 9A8, số 302 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000292', 'thcs_nguyen_du.9a8.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1527, 1603, NULL, '079211700293', 'Ngô Gia Giang', '2011-08-12', 'Nam', 'Lớp 9A8, số 303 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000293', 'thcs_nguyen_du.9a8.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1528, 1604, NULL, '079311700294', 'Dương Quỳnh Hà', '2011-03-23', 'Nữ', 'Lớp 9A8, số 304 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000294', 'thcs_nguyen_du.9a8.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1529, 1605, NULL, '079211700295', 'Lý Gia Hải', '2011-10-06', 'Nam', 'Lớp 9A8, số 305 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000295', 'thcs_nguyen_du.9a8.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1530, 1606, NULL, '079311700296', 'Đinh Quỳnh Hân', '2011-05-17', 'Nữ', 'Lớp 9A8, số 306 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000296', 'thcs_nguyen_du.9a8.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1531, 1607, NULL, '079211700297', 'Đoàn Gia Hiếu', '2011-12-28', 'Nam', 'Lớp 9A8, số 307 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000297', 'thcs_nguyen_du.9a8.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1532, 1608, NULL, '079311700298', 'Lâm Quỳnh Hằng', '2011-07-11', 'Nữ', 'Lớp 9A8, số 308 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000298', 'thcs_nguyen_du.9a8.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1533, 1609, NULL, '079211700299', 'Trịnh Gia Hoàng', '2011-02-22', 'Nam', 'Lớp 9A8, số 309 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000299', 'thcs_nguyen_du.9a8.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1534, 1610, NULL, '079311700300', 'Nguyễn Quỳnh Hạnh', '2011-09-05', 'Nữ', 'Lớp 9A8, số 310 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000300', 'thcs_nguyen_du.9a8.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1535, 1611, NULL, '079211700301', 'Trần Gia Huy', '2011-04-16', 'Nam', 'Lớp 9A8, số 311 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000301', 'thcs_nguyen_du.9a8.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1536, 1612, NULL, '079311700302', 'Lê Quỳnh Hoa', '2011-11-27', 'Nữ', 'Lớp 9A8, số 312 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000302', 'thcs_nguyen_du.9a8.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1537, 1613, NULL, '079211700303', 'Phạm Gia Hùng', '2011-06-10', 'Nam', 'Lớp 9A8, số 313 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000303', 'thcs_nguyen_du.9a8.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1538, 1614, NULL, '079311700304', 'Hoàng Quỳnh Hương', '2011-01-21', 'Nữ', 'Lớp 9A8, số 314 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000304', 'thcs_nguyen_du.9a8.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1539, 1615, NULL, '079211700305', 'Huỳnh Gia Hưng', '2011-08-04', 'Nam', 'Lớp 9A8, số 315 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000305', 'thcs_nguyen_du.9a8.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1540, 1616, NULL, '079311700306', 'Phan Quỳnh Huyền', '2011-03-15', 'Nữ', 'Lớp 9A8, số 316 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000306', 'thcs_nguyen_du.9a8.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1541, 1617, NULL, '079211700307', 'Vũ Gia Khoa', '2011-10-26', 'Nam', 'Lớp 9A8, số 317 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000307', 'thcs_nguyen_du.9a8.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1542, 1618, NULL, '079311700308', 'Võ Quỳnh Lan', '2011-05-09', 'Nữ', 'Lớp 9A8, số 318 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000308', 'thcs_nguyen_du.9a8.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1543, 1619, NULL, '079211700309', 'Đặng Gia Khang', '2011-12-20', 'Nam', 'Lớp 9A8, số 319 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000309', 'thcs_nguyen_du.9a8.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1544, 1620, NULL, '079311700310', 'Bùi Quỳnh Linh', '2011-07-03', 'Nữ', 'Lớp 9A8, số 320 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000310', 'thcs_nguyen_du.9a8.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1545, 1621, NULL, '079211700311', 'Đỗ Gia Khôi', '2011-02-14', 'Nam', 'Lớp 9A8, số 321 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000311', 'thcs_nguyen_du.9a8.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1546, 1622, NULL, '079311700312', 'Hồ Quỳnh Mai', '2011-09-25', 'Nữ', 'Lớp 9A8, số 322 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000312', 'thcs_nguyen_du.9a8.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1547, 1623, NULL, '079211700313', 'Ngô Gia Lâm', '2011-04-08', 'Nam', 'Lớp 9A8, số 323 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000313', 'thcs_nguyen_du.9a8.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1548, 1624, NULL, '079311700314', 'Dương Quỳnh My', '2011-11-19', 'Nữ', 'Lớp 9A8, số 324 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000314', 'thcs_nguyen_du.9a8.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1549, 1625, NULL, '079211700315', 'Lý Gia Long', '2011-06-02', 'Nam', 'Lớp 9A8, số 325 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000315', 'thcs_nguyen_du.9a8.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1550, 1626, NULL, '079311700316', 'Đinh Quỳnh Ngân', '2011-01-13', 'Nữ', 'Lớp 9A8, số 326 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000316', 'thcs_nguyen_du.9a8.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1551, 1627, NULL, '079211700317', 'Đoàn Gia Minh', '2011-08-24', 'Nam', 'Lớp 9A8, số 327 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000317', 'thcs_nguyen_du.9a8.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1552, 1628, NULL, '079311700318', 'Lâm Quỳnh Nhung', '2011-03-07', 'Nữ', 'Lớp 9A8, số 328 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000318', 'thcs_nguyen_du.9a8.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1553, 1629, NULL, '079211700319', 'Trịnh Gia Nam', '2011-10-18', 'Nam', 'Lớp 9A8, số 329 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000319', 'thcs_nguyen_du.9a8.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1554, 1630, NULL, '079311700320', 'Nguyễn Quỳnh Trang', '2011-05-01', 'Nữ', 'Lớp 9A8, số 330 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000320', 'thcs_nguyen_du.9a8.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1555, 1631, NULL, '079211700321', 'Trần Bảo An', '2011-01-13', 'Nam', 'Lớp 9A9, số 331 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000321', 'thcs_nguyen_du.9a9.01@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1556, 1632, NULL, '079311700322', 'Lê Thanh Ánh', '2011-08-24', 'Nữ', 'Lớp 9A9, số 332 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000322', 'thcs_nguyen_du.9a9.02@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1557, 1633, NULL, '079211700323', 'Phạm Bảo Bình', '2011-03-07', 'Nam', 'Lớp 9A9, số 333 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000323', 'thcs_nguyen_du.9a9.03@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1558, 1634, NULL, '079311700324', 'Hoàng Thanh Bích', '2011-10-18', 'Nữ', 'Lớp 9A9, số 334 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000324', 'thcs_nguyen_du.9a9.04@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1559, 1635, NULL, '079211700325', 'Huỳnh Bảo Cường', '2011-05-01', 'Nam', 'Lớp 9A9, số 335 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000325', 'thcs_nguyen_du.9a9.05@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1560, 1636, NULL, '079311700326', 'Phan Thanh Chi', '2011-12-12', 'Nữ', 'Lớp 9A9, số 336 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000326', 'thcs_nguyen_du.9a9.06@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1561, 1637, NULL, '079211700327', 'Vũ Bảo Dũng', '2011-07-23', 'Nam', 'Lớp 9A9, số 337 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000327', 'thcs_nguyen_du.9a9.07@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1562, 1638, NULL, '079311700328', 'Võ Thanh Dung', '2011-02-06', 'Nữ', 'Lớp 9A9, số 338 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000328', 'thcs_nguyen_du.9a9.08@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1563, 1639, NULL, '079211700329', 'Đặng Bảo Đạt', '2011-09-17', 'Nam', 'Lớp 9A9, số 339 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000329', 'thcs_nguyen_du.9a9.09@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1564, 1640, NULL, '079311700330', 'Bùi Thanh Duyên', '2011-04-28', 'Nữ', 'Lớp 9A9, số 340 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000330', 'thcs_nguyen_du.9a9.10@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1565, 1641, NULL, '079211700331', 'Đỗ Bảo Duy', '2011-11-11', 'Nam', 'Lớp 9A9, số 341 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000331', 'thcs_nguyen_du.9a9.11@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1566, 1642, NULL, '079311700332', 'Hồ Thanh Giang', '2011-06-22', 'Nữ', 'Lớp 9A9, số 342 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000332', 'thcs_nguyen_du.9a9.12@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1567, 1643, NULL, '079211700333', 'Ngô Bảo Giang', '2011-01-05', 'Nam', 'Lớp 9A9, số 343 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000333', 'thcs_nguyen_du.9a9.13@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1568, 1644, NULL, '079311700334', 'Dương Thanh Hà', '2011-08-16', 'Nữ', 'Lớp 9A9, số 344 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000334', 'thcs_nguyen_du.9a9.14@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1569, 1645, NULL, '079211700335', 'Lý Bảo Hải', '2011-03-27', 'Nam', 'Lớp 9A9, số 345 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000335', 'thcs_nguyen_du.9a9.15@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1570, 1646, NULL, '079311700336', 'Đinh Thanh Hân', '2011-10-10', 'Nữ', 'Lớp 9A9, số 346 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000336', 'thcs_nguyen_du.9a9.16@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1571, 1647, NULL, '079211700337', 'Đoàn Bảo Hiếu', '2011-05-21', 'Nam', 'Lớp 9A9, số 347 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000337', 'thcs_nguyen_du.9a9.17@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1572, 1648, NULL, '079311700338', 'Lâm Thanh Hằng', '2011-12-04', 'Nữ', 'Lớp 9A9, số 348 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000338', 'thcs_nguyen_du.9a9.18@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1573, 1649, NULL, '079211700339', 'Trịnh Bảo Hoàng', '2011-07-15', 'Nam', 'Lớp 9A9, số 349 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000339', 'thcs_nguyen_du.9a9.19@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1574, 1650, NULL, '079311700340', 'Nguyễn Thanh Hạnh', '2011-02-26', 'Nữ', 'Lớp 9A9, số 350 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000340', 'thcs_nguyen_du.9a9.20@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1575, 1651, NULL, '079211700341', 'Trần Bảo Huy', '2011-09-09', 'Nam', 'Lớp 9A9, số 351 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000341', 'thcs_nguyen_du.9a9.21@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1576, 1652, NULL, '079311700342', 'Lê Thanh Hoa', '2011-04-20', 'Nữ', 'Lớp 9A9, số 352 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000342', 'thcs_nguyen_du.9a9.22@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1577, 1653, NULL, '079211700343', 'Phạm Bảo Hùng', '2011-11-03', 'Nam', 'Lớp 9A9, số 353 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000343', 'thcs_nguyen_du.9a9.23@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed');
INSERT INTO `thisinh` (`maThiSinh`, `maTaiKhoan`, `maHoSoThiSinh`, `soDinhDanh_CCCD`, `hoTen`, `ngaySinh`, `gioiTinh`, `diaChi`, `soDienThoai`, `email`, `matruong`, `duDieuKien`, `trangthai`, `soBaoDanh`, `tenDiaDiemThi`, `phongthi`, `lichThi`, `ngayTao`, `ngayCapNhat`, `trangThaiTrungTuyen`) VALUES
(1578, 1654, NULL, '079311700344', 'Hoàng Thanh Hương', '2011-06-14', 'Nữ', 'Lớp 9A9, số 354 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000344', 'thcs_nguyen_du.9a9.24@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1579, 1655, NULL, '079211700345', 'Huỳnh Bảo Hưng', '2011-01-25', 'Nam', 'Lớp 9A9, số 355 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000345', 'thcs_nguyen_du.9a9.25@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1580, 1656, NULL, '079311700346', 'Phan Thanh Huyền', '2011-08-08', 'Nữ', 'Lớp 9A9, số 356 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000346', 'thcs_nguyen_du.9a9.26@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1581, 1657, NULL, '079211700347', 'Vũ Bảo Khoa', '2011-03-19', 'Nam', 'Lớp 9A9, số 357 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000347', 'thcs_nguyen_du.9a9.27@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1582, 1658, NULL, '079311700348', 'Võ Thanh Lan', '2011-10-02', 'Nữ', 'Lớp 9A9, số 358 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000348', 'thcs_nguyen_du.9a9.28@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1583, 1659, NULL, '079211700349', 'Đặng Bảo Khang', '2011-05-13', 'Nam', 'Lớp 9A9, số 359 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000349', 'thcs_nguyen_du.9a9.29@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1584, 1660, NULL, '079311700350', 'Bùi Thanh Linh', '2011-12-24', 'Nữ', 'Lớp 9A9, số 360 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000350', 'thcs_nguyen_du.9a9.30@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1585, 1661, NULL, '079211700351', 'Đỗ Bảo Khôi', '2011-07-07', 'Nam', 'Lớp 9A9, số 361 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000351', 'thcs_nguyen_du.9a9.31@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1586, 1662, NULL, '079311700352', 'Hồ Thanh Mai', '2011-02-18', 'Nữ', 'Lớp 9A9, số 362 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000352', 'thcs_nguyen_du.9a9.32@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1587, 1663, NULL, '079211700353', 'Ngô Bảo Lâm', '2011-09-01', 'Nam', 'Lớp 9A9, số 363 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000353', 'thcs_nguyen_du.9a9.33@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1588, 1664, NULL, '079311700354', 'Dương Thanh My', '2011-04-12', 'Nữ', 'Lớp 9A9, số 364 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000354', 'thcs_nguyen_du.9a9.34@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1589, 1665, NULL, '079211700355', 'Lý Bảo Long', '2011-11-23', 'Nam', 'Lớp 9A9, số 365 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000355', 'thcs_nguyen_du.9a9.35@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1590, 1666, NULL, '079311700356', 'Đinh Thanh Ngân', '2011-06-06', 'Nữ', 'Lớp 9A9, số 366 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000356', 'thcs_nguyen_du.9a9.36@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1591, 1667, NULL, '079211700357', 'Đoàn Bảo Minh', '2011-01-17', 'Nam', 'Lớp 9A9, số 367 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000357', 'thcs_nguyen_du.9a9.37@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1592, 1668, NULL, '079311700358', 'Lâm Thanh Nhung', '2011-08-28', 'Nữ', 'Lớp 9A9, số 368 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000358', 'thcs_nguyen_du.9a9.38@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1593, 1669, NULL, '079211700359', 'Trịnh Bảo Nam', '2011-03-11', 'Nam', 'Lớp 9A9, số 369 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000359', 'thcs_nguyen_du.9a9.39@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1594, 1670, NULL, '079311700360', 'Nguyễn Thanh Trang', '2011-10-22', 'Nữ', 'Lớp 9A9, số 370 đường Nguyễn Du, phường Bến Thành, TP.HCM', '0960000360', 'thcs_nguyen_du.9a9.40@example.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1595, 1671, NULL, '079211700361', 'Võ Hữu An', '2011-09-13', 'Nam', 'Lớp 9A1, số 11 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000361', 'thcs_le_quy_don.9a1.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1596, 1672, NULL, '079311700362', 'Đặng Ngọc Ánh', '2011-04-24', 'Nữ', 'Lớp 9A1, số 12 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000362', 'thcs_le_quy_don.9a1.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1597, 1673, NULL, '079211700363', 'Bùi Hữu Bình', '2011-11-07', 'Nam', 'Lớp 9A1, số 13 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000363', 'thcs_le_quy_don.9a1.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1598, 1674, NULL, '079311700364', 'Đỗ Ngọc Bích', '2011-06-18', 'Nữ', 'Lớp 9A1, số 14 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000364', 'thcs_le_quy_don.9a1.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1599, 1675, NULL, '079211700365', 'Hồ Hữu Cường', '2011-01-01', 'Nam', 'Lớp 9A1, số 15 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000365', 'thcs_le_quy_don.9a1.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1600, 1676, NULL, '079311700366', 'Ngô Ngọc Chi', '2011-08-12', 'Nữ', 'Lớp 9A1, số 16 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000366', 'thcs_le_quy_don.9a1.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1601, 1677, NULL, '079211700367', 'Dương Hữu Dũng', '2011-03-23', 'Nam', 'Lớp 9A1, số 17 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000367', 'thcs_le_quy_don.9a1.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1602, 1678, NULL, '079311700368', 'Lý Ngọc Dung', '2011-10-06', 'Nữ', 'Lớp 9A1, số 18 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000368', 'thcs_le_quy_don.9a1.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1603, 1679, NULL, '079211700369', 'Đinh Hữu Đạt', '2011-05-17', 'Nam', 'Lớp 9A1, số 19 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000369', 'thcs_le_quy_don.9a1.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1604, 1680, NULL, '079311700370', 'Đoàn Ngọc Duyên', '2011-12-28', 'Nữ', 'Lớp 9A1, số 20 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000370', 'thcs_le_quy_don.9a1.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1605, 1681, NULL, '079211700371', 'Lâm Hữu Duy', '2011-07-11', 'Nam', 'Lớp 9A1, số 21 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000371', 'thcs_le_quy_don.9a1.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1606, 1682, NULL, '079311700372', 'Trịnh Ngọc Giang', '2011-02-22', 'Nữ', 'Lớp 9A1, số 22 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000372', 'thcs_le_quy_don.9a1.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1607, 1683, NULL, '079211700373', 'Nguyễn Hữu Giang', '2011-09-05', 'Nam', 'Lớp 9A1, số 23 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000373', 'thcs_le_quy_don.9a1.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1608, 1684, NULL, '079311700374', 'Trần Ngọc Hà', '2011-04-16', 'Nữ', 'Lớp 9A1, số 24 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000374', 'thcs_le_quy_don.9a1.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1609, 1685, NULL, '079211700375', 'Lê Hữu Hải', '2011-11-27', 'Nam', 'Lớp 9A1, số 25 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000375', 'thcs_le_quy_don.9a1.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1610, 1686, NULL, '079311700376', 'Phạm Ngọc Hân', '2011-06-10', 'Nữ', 'Lớp 9A1, số 26 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000376', 'thcs_le_quy_don.9a1.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1611, 1687, NULL, '079211700377', 'Hoàng Hữu Hiếu', '2011-01-21', 'Nam', 'Lớp 9A1, số 27 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000377', 'thcs_le_quy_don.9a1.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1612, 1688, NULL, '079311700378', 'Huỳnh Ngọc Hằng', '2011-08-04', 'Nữ', 'Lớp 9A1, số 28 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000378', 'thcs_le_quy_don.9a1.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1613, 1689, NULL, '079211700379', 'Phan Hữu Hoàng', '2011-03-15', 'Nam', 'Lớp 9A1, số 29 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000379', 'thcs_le_quy_don.9a1.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1614, 1690, NULL, '079311700380', 'Vũ Ngọc Hạnh', '2011-10-26', 'Nữ', 'Lớp 9A1, số 30 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000380', 'thcs_le_quy_don.9a1.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1615, 1691, NULL, '079211700381', 'Võ Hữu Huy', '2011-05-09', 'Nam', 'Lớp 9A1, số 31 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000381', 'thcs_le_quy_don.9a1.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1616, 1692, NULL, '079311700382', 'Đặng Ngọc Hoa', '2011-12-20', 'Nữ', 'Lớp 9A1, số 32 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000382', 'thcs_le_quy_don.9a1.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1617, 1693, NULL, '079211700383', 'Bùi Hữu Hùng', '2011-07-03', 'Nam', 'Lớp 9A1, số 33 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000383', 'thcs_le_quy_don.9a1.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1618, 1694, NULL, '079311700384', 'Đỗ Ngọc Hương', '2011-02-14', 'Nữ', 'Lớp 9A1, số 34 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000384', 'thcs_le_quy_don.9a1.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1619, 1695, NULL, '079211700385', 'Hồ Hữu Hưng', '2011-09-25', 'Nam', 'Lớp 9A1, số 35 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000385', 'thcs_le_quy_don.9a1.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1620, 1696, NULL, '079311700386', 'Ngô Ngọc Huyền', '2011-04-08', 'Nữ', 'Lớp 9A1, số 36 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000386', 'thcs_le_quy_don.9a1.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1621, 1697, NULL, '079211700387', 'Dương Hữu Khoa', '2011-11-19', 'Nam', 'Lớp 9A1, số 37 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000387', 'thcs_le_quy_don.9a1.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1622, 1698, NULL, '079311700388', 'Lý Ngọc Lan', '2011-06-02', 'Nữ', 'Lớp 9A1, số 38 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000388', 'thcs_le_quy_don.9a1.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1623, 1699, NULL, '079211700389', 'Đinh Hữu Khang', '2011-01-13', 'Nam', 'Lớp 9A1, số 39 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000389', 'thcs_le_quy_don.9a1.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1624, 1700, NULL, '079311700390', 'Đoàn Ngọc Linh', '2011-08-24', 'Nữ', 'Lớp 9A1, số 40 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000390', 'thcs_le_quy_don.9a1.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1625, 1701, NULL, '079211700391', 'Lâm Hữu Khôi', '2011-03-07', 'Nam', 'Lớp 9A1, số 41 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000391', 'thcs_le_quy_don.9a1.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1626, 1702, NULL, '079311700392', 'Trịnh Ngọc Mai', '2011-10-18', 'Nữ', 'Lớp 9A1, số 42 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000392', 'thcs_le_quy_don.9a1.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1627, 1703, NULL, '079211700393', 'Nguyễn Hữu Lâm', '2011-05-01', 'Nam', 'Lớp 9A1, số 43 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000393', 'thcs_le_quy_don.9a1.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1628, 1704, NULL, '079311700394', 'Trần Ngọc My', '2011-12-12', 'Nữ', 'Lớp 9A1, số 44 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000394', 'thcs_le_quy_don.9a1.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1629, 1705, NULL, '079211700395', 'Lê Hữu Long', '2011-07-23', 'Nam', 'Lớp 9A1, số 45 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000395', 'thcs_le_quy_don.9a1.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1630, 1706, NULL, '079311700396', 'Phạm Ngọc Ngân', '2011-02-06', 'Nữ', 'Lớp 9A1, số 46 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000396', 'thcs_le_quy_don.9a1.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1631, 1707, NULL, '079211700397', 'Hoàng Hữu Minh', '2011-09-17', 'Nam', 'Lớp 9A1, số 47 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000397', 'thcs_le_quy_don.9a1.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1632, 1708, NULL, '079311700398', 'Huỳnh Ngọc Nhung', '2011-04-28', 'Nữ', 'Lớp 9A1, số 48 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000398', 'thcs_le_quy_don.9a1.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1633, 1709, NULL, '079211700399', 'Phan Hữu Nam', '2011-11-11', 'Nam', 'Lớp 9A1, số 49 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000399', 'thcs_le_quy_don.9a1.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1634, 1710, NULL, '079311700400', 'Vũ Ngọc Trang', '2011-06-22', 'Nữ', 'Lớp 9A1, số 50 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000400', 'thcs_le_quy_don.9a1.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1635, 1711, NULL, '079211700401', 'Võ Đức An', '2011-02-06', 'Nam', 'Lớp 9A2, số 51 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000401', 'thcs_le_quy_don.9a2.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1636, 1712, NULL, '079311700402', 'Đặng Kim Ánh', '2011-09-17', 'Nữ', 'Lớp 9A2, số 52 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000402', 'thcs_le_quy_don.9a2.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1637, 1713, NULL, '079211700403', 'Bùi Đức Bình', '2011-04-28', 'Nam', 'Lớp 9A2, số 53 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000403', 'thcs_le_quy_don.9a2.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1638, 1714, NULL, '079311700404', 'Đỗ Kim Bích', '2011-11-11', 'Nữ', 'Lớp 9A2, số 54 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000404', 'thcs_le_quy_don.9a2.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1639, 1715, NULL, '079211700405', 'Hồ Đức Cường', '2011-06-22', 'Nam', 'Lớp 9A2, số 55 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000405', 'thcs_le_quy_don.9a2.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1640, 1716, NULL, '079311700406', 'Ngô Kim Chi', '2011-01-05', 'Nữ', 'Lớp 9A2, số 56 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000406', 'thcs_le_quy_don.9a2.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1641, 1717, NULL, '079211700407', 'Dương Đức Dũng', '2011-08-16', 'Nam', 'Lớp 9A2, số 57 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000407', 'thcs_le_quy_don.9a2.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1642, 1718, NULL, '079311700408', 'Lý Kim Dung', '2011-03-27', 'Nữ', 'Lớp 9A2, số 58 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000408', 'thcs_le_quy_don.9a2.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1643, 1719, NULL, '079211700409', 'Đinh Đức Đạt', '2011-10-10', 'Nam', 'Lớp 9A2, số 59 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000409', 'thcs_le_quy_don.9a2.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1644, 1720, NULL, '079311700410', 'Đoàn Kim Duyên', '2011-05-21', 'Nữ', 'Lớp 9A2, số 60 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000410', 'thcs_le_quy_don.9a2.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1645, 1721, NULL, '079211700411', 'Lâm Đức Duy', '2011-12-04', 'Nam', 'Lớp 9A2, số 61 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000411', 'thcs_le_quy_don.9a2.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1646, 1722, NULL, '079311700412', 'Trịnh Kim Giang', '2011-07-15', 'Nữ', 'Lớp 9A2, số 62 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000412', 'thcs_le_quy_don.9a2.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1647, 1723, NULL, '079211700413', 'Nguyễn Đức Giang', '2011-02-26', 'Nam', 'Lớp 9A2, số 63 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000413', 'thcs_le_quy_don.9a2.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1648, 1724, NULL, '079311700414', 'Trần Kim Hà', '2011-09-09', 'Nữ', 'Lớp 9A2, số 64 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000414', 'thcs_le_quy_don.9a2.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1649, 1725, NULL, '079211700415', 'Lê Đức Hải', '2011-04-20', 'Nam', 'Lớp 9A2, số 65 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000415', 'thcs_le_quy_don.9a2.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1650, 1726, NULL, '079311700416', 'Phạm Kim Hân', '2011-11-03', 'Nữ', 'Lớp 9A2, số 66 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000416', 'thcs_le_quy_don.9a2.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1651, 1727, NULL, '079211700417', 'Hoàng Đức Hiếu', '2011-06-14', 'Nam', 'Lớp 9A2, số 67 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000417', 'thcs_le_quy_don.9a2.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1652, 1728, NULL, '079311700418', 'Huỳnh Kim Hằng', '2011-01-25', 'Nữ', 'Lớp 9A2, số 68 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000418', 'thcs_le_quy_don.9a2.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1653, 1729, NULL, '079211700419', 'Phan Đức Hoàng', '2011-08-08', 'Nam', 'Lớp 9A2, số 69 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000419', 'thcs_le_quy_don.9a2.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1654, 1730, NULL, '079311700420', 'Vũ Kim Hạnh', '2011-03-19', 'Nữ', 'Lớp 9A2, số 70 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000420', 'thcs_le_quy_don.9a2.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1655, 1731, NULL, '079211700421', 'Võ Đức Huy', '2011-10-02', 'Nam', 'Lớp 9A2, số 71 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000421', 'thcs_le_quy_don.9a2.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1656, 1732, NULL, '079311700422', 'Đặng Kim Hoa', '2011-05-13', 'Nữ', 'Lớp 9A2, số 72 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000422', 'thcs_le_quy_don.9a2.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1657, 1733, NULL, '079211700423', 'Bùi Đức Hùng', '2011-12-24', 'Nam', 'Lớp 9A2, số 73 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000423', 'thcs_le_quy_don.9a2.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1658, 1734, NULL, '079311700424', 'Đỗ Kim Hương', '2011-07-07', 'Nữ', 'Lớp 9A2, số 74 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000424', 'thcs_le_quy_don.9a2.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1659, 1735, NULL, '079211700425', 'Hồ Đức Hưng', '2011-02-18', 'Nam', 'Lớp 9A2, số 75 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000425', 'thcs_le_quy_don.9a2.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1660, 1736, NULL, '079311700426', 'Ngô Kim Huyền', '2011-09-01', 'Nữ', 'Lớp 9A2, số 76 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000426', 'thcs_le_quy_don.9a2.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1661, 1737, NULL, '079211700427', 'Dương Đức Khoa', '2011-04-12', 'Nam', 'Lớp 9A2, số 77 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000427', 'thcs_le_quy_don.9a2.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1662, 1738, NULL, '079311700428', 'Lý Kim Lan', '2011-11-23', 'Nữ', 'Lớp 9A2, số 78 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000428', 'thcs_le_quy_don.9a2.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:12', '2026-10-29 10:27:12', 'not_processed'),
(1663, 1739, NULL, '079211700429', 'Đinh Đức Khang', '2011-06-06', 'Nam', 'Lớp 9A2, số 79 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000429', 'thcs_le_quy_don.9a2.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1664, 1740, NULL, '079311700430', 'Đoàn Kim Linh', '2011-01-17', 'Nữ', 'Lớp 9A2, số 80 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000430', 'thcs_le_quy_don.9a2.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1665, 1741, NULL, '079211700431', 'Lâm Đức Khôi', '2011-08-28', 'Nam', 'Lớp 9A2, số 81 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000431', 'thcs_le_quy_don.9a2.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1666, 1742, NULL, '079311700432', 'Trịnh Kim Mai', '2011-03-11', 'Nữ', 'Lớp 9A2, số 82 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000432', 'thcs_le_quy_don.9a2.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1667, 1743, NULL, '079211700433', 'Nguyễn Đức Lâm', '2011-10-22', 'Nam', 'Lớp 9A2, số 83 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000433', 'thcs_le_quy_don.9a2.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1668, 1744, NULL, '079311700434', 'Trần Kim My', '2011-05-05', 'Nữ', 'Lớp 9A2, số 84 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000434', 'thcs_le_quy_don.9a2.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1669, 1745, NULL, '079211700435', 'Lê Đức Long', '2011-12-16', 'Nam', 'Lớp 9A2, số 85 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000435', 'thcs_le_quy_don.9a2.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1670, 1746, NULL, '079311700436', 'Phạm Kim Ngân', '2011-07-27', 'Nữ', 'Lớp 9A2, số 86 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000436', 'thcs_le_quy_don.9a2.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1671, 1747, NULL, '079211700437', 'Hoàng Đức Minh', '2011-02-10', 'Nam', 'Lớp 9A2, số 87 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000437', 'thcs_le_quy_don.9a2.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1672, 1748, NULL, '079311700438', 'Huỳnh Kim Nhung', '2011-09-21', 'Nữ', 'Lớp 9A2, số 88 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000438', 'thcs_le_quy_don.9a2.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1673, 1749, NULL, '079211700439', 'Phan Đức Nam', '2011-04-04', 'Nam', 'Lớp 9A2, số 89 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000439', 'thcs_le_quy_don.9a2.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1674, 1750, NULL, '079311700440', 'Vũ Kim Trang', '2011-11-15', 'Nữ', 'Lớp 9A2, số 90 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000440', 'thcs_le_quy_don.9a2.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1675, 1751, NULL, '079211700441', 'Võ Đình An', '2011-07-27', 'Nam', 'Lớp 9A3, số 91 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000441', 'thcs_le_quy_don.9a3.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1676, 1752, NULL, '079311700442', 'Đặng Mai Ánh', '2011-02-10', 'Nữ', 'Lớp 9A3, số 92 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000442', 'thcs_le_quy_don.9a3.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1677, 1753, NULL, '079211700443', 'Bùi Đình Bình', '2011-09-21', 'Nam', 'Lớp 9A3, số 93 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000443', 'thcs_le_quy_don.9a3.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1678, 1754, NULL, '079311700444', 'Đỗ Mai Bích', '2011-04-04', 'Nữ', 'Lớp 9A3, số 94 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000444', 'thcs_le_quy_don.9a3.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1679, 1755, NULL, '079211700445', 'Hồ Đình Cường', '2011-11-15', 'Nam', 'Lớp 9A3, số 95 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000445', 'thcs_le_quy_don.9a3.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1680, 1756, NULL, '079311700446', 'Ngô Mai Chi', '2011-06-26', 'Nữ', 'Lớp 9A3, số 96 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000446', 'thcs_le_quy_don.9a3.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1681, 1757, NULL, '079211700447', 'Dương Đình Dũng', '2011-01-09', 'Nam', 'Lớp 9A3, số 97 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000447', 'thcs_le_quy_don.9a3.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1682, 1758, NULL, '079311700448', 'Lý Mai Dung', '2011-08-20', 'Nữ', 'Lớp 9A3, số 98 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000448', 'thcs_le_quy_don.9a3.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1683, 1759, NULL, '079211700449', 'Đinh Đình Đạt', '2011-03-03', 'Nam', 'Lớp 9A3, số 99 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000449', 'thcs_le_quy_don.9a3.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1684, 1760, NULL, '079311700450', 'Đoàn Mai Duyên', '2011-10-14', 'Nữ', 'Lớp 9A3, số 100 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000450', 'thcs_le_quy_don.9a3.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1685, 1761, NULL, '079211700451', 'Lâm Đình Duy', '2011-05-25', 'Nam', 'Lớp 9A3, số 101 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000451', 'thcs_le_quy_don.9a3.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1686, 1762, NULL, '079311700452', 'Trịnh Mai Giang', '2011-12-08', 'Nữ', 'Lớp 9A3, số 102 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000452', 'thcs_le_quy_don.9a3.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1687, 1763, NULL, '079211700453', 'Nguyễn Đình Giang', '2011-07-19', 'Nam', 'Lớp 9A3, số 103 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000453', 'thcs_le_quy_don.9a3.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1688, 1764, NULL, '079311700454', 'Trần Mai Hà', '2011-02-02', 'Nữ', 'Lớp 9A3, số 104 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000454', 'thcs_le_quy_don.9a3.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1689, 1765, NULL, '079211700455', 'Lê Đình Hải', '2011-09-13', 'Nam', 'Lớp 9A3, số 105 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000455', 'thcs_le_quy_don.9a3.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1690, 1766, NULL, '079311700456', 'Phạm Mai Hân', '2011-04-24', 'Nữ', 'Lớp 9A3, số 106 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000456', 'thcs_le_quy_don.9a3.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1691, 1767, NULL, '079211700457', 'Hoàng Đình Hiếu', '2011-11-07', 'Nam', 'Lớp 9A3, số 107 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000457', 'thcs_le_quy_don.9a3.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1692, 1768, NULL, '079311700458', 'Huỳnh Mai Hằng', '2011-06-18', 'Nữ', 'Lớp 9A3, số 108 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000458', 'thcs_le_quy_don.9a3.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1693, 1769, NULL, '079211700459', 'Phan Đình Hoàng', '2011-01-01', 'Nam', 'Lớp 9A3, số 109 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000459', 'thcs_le_quy_don.9a3.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1694, 1770, NULL, '079311700460', 'Vũ Mai Hạnh', '2011-08-12', 'Nữ', 'Lớp 9A3, số 110 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000460', 'thcs_le_quy_don.9a3.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1695, 1771, NULL, '079211700461', 'Võ Đình Huy', '2011-03-23', 'Nam', 'Lớp 9A3, số 111 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000461', 'thcs_le_quy_don.9a3.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1696, 1772, NULL, '079311700462', 'Đặng Mai Hoa', '2011-10-06', 'Nữ', 'Lớp 9A3, số 112 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000462', 'thcs_le_quy_don.9a3.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1697, 1773, NULL, '079211700463', 'Bùi Đình Hùng', '2011-05-17', 'Nam', 'Lớp 9A3, số 113 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000463', 'thcs_le_quy_don.9a3.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1698, 1774, NULL, '079311700464', 'Đỗ Mai Hương', '2011-12-28', 'Nữ', 'Lớp 9A3, số 114 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000464', 'thcs_le_quy_don.9a3.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1699, 1775, NULL, '079211700465', 'Hồ Đình Hưng', '2011-07-11', 'Nam', 'Lớp 9A3, số 115 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000465', 'thcs_le_quy_don.9a3.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1700, 1776, NULL, '079311700466', 'Ngô Mai Huyền', '2011-02-22', 'Nữ', 'Lớp 9A3, số 116 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000466', 'thcs_le_quy_don.9a3.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1701, 1777, NULL, '079211700467', 'Dương Đình Khoa', '2011-09-05', 'Nam', 'Lớp 9A3, số 117 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000467', 'thcs_le_quy_don.9a3.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1702, 1778, NULL, '079311700468', 'Lý Mai Lan', '2011-04-16', 'Nữ', 'Lớp 9A3, số 118 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000468', 'thcs_le_quy_don.9a3.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1703, 1779, NULL, '079211700469', 'Đinh Đình Khang', '2011-11-27', 'Nam', 'Lớp 9A3, số 119 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000469', 'thcs_le_quy_don.9a3.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1704, 1780, NULL, '079311700470', 'Đoàn Mai Linh', '2011-06-10', 'Nữ', 'Lớp 9A3, số 120 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000470', 'thcs_le_quy_don.9a3.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1705, 1781, NULL, '079211700471', 'Lâm Đình Khôi', '2011-01-21', 'Nam', 'Lớp 9A3, số 121 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000471', 'thcs_le_quy_don.9a3.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1706, 1782, NULL, '079311700472', 'Trịnh Mai Mai', '2011-08-04', 'Nữ', 'Lớp 9A3, số 122 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000472', 'thcs_le_quy_don.9a3.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1707, 1783, NULL, '079211700473', 'Nguyễn Đình Lâm', '2011-03-15', 'Nam', 'Lớp 9A3, số 123 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000473', 'thcs_le_quy_don.9a3.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1708, 1784, NULL, '079311700474', 'Trần Mai My', '2011-10-26', 'Nữ', 'Lớp 9A3, số 124 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000474', 'thcs_le_quy_don.9a3.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1709, 1785, NULL, '079211700475', 'Lê Đình Long', '2011-05-09', 'Nam', 'Lớp 9A3, số 125 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000475', 'thcs_le_quy_don.9a3.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1710, 1786, NULL, '079311700476', 'Phạm Mai Ngân', '2011-12-20', 'Nữ', 'Lớp 9A3, số 126 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000476', 'thcs_le_quy_don.9a3.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1711, 1787, NULL, '079211700477', 'Hoàng Đình Minh', '2011-07-03', 'Nam', 'Lớp 9A3, số 127 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000477', 'thcs_le_quy_don.9a3.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1712, 1788, NULL, '079311700478', 'Huỳnh Mai Nhung', '2011-02-14', 'Nữ', 'Lớp 9A3, số 128 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000478', 'thcs_le_quy_don.9a3.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1713, 1789, NULL, '079211700479', 'Phan Đình Nam', '2011-09-25', 'Nam', 'Lớp 9A3, số 129 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000479', 'thcs_le_quy_don.9a3.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1714, 1790, NULL, '079311700480', 'Vũ Mai Trang', '2011-04-08', 'Nữ', 'Lớp 9A3, số 130 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000480', 'thcs_le_quy_don.9a3.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1715, 1791, NULL, '079211700481', 'Võ Quang An', '2011-12-20', 'Nam', 'Lớp 9A4, số 131 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000481', 'thcs_le_quy_don.9a4.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1716, 1792, NULL, '079311700482', 'Đặng Phương Ánh', '2011-07-03', 'Nữ', 'Lớp 9A4, số 132 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000482', 'thcs_le_quy_don.9a4.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1717, 1793, NULL, '079211700483', 'Bùi Quang Bình', '2011-02-14', 'Nam', 'Lớp 9A4, số 133 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000483', 'thcs_le_quy_don.9a4.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1718, 1794, NULL, '079311700484', 'Đỗ Phương Bích', '2011-09-25', 'Nữ', 'Lớp 9A4, số 134 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000484', 'thcs_le_quy_don.9a4.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1719, 1795, NULL, '079211700485', 'Hồ Quang Cường', '2011-04-08', 'Nam', 'Lớp 9A4, số 135 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000485', 'thcs_le_quy_don.9a4.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1720, 1796, NULL, '079311700486', 'Ngô Phương Chi', '2011-11-19', 'Nữ', 'Lớp 9A4, số 136 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000486', 'thcs_le_quy_don.9a4.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1721, 1797, NULL, '079211700487', 'Dương Quang Dũng', '2011-06-02', 'Nam', 'Lớp 9A4, số 137 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000487', 'thcs_le_quy_don.9a4.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1722, 1798, NULL, '079311700488', 'Lý Phương Dung', '2011-01-13', 'Nữ', 'Lớp 9A4, số 138 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000488', 'thcs_le_quy_don.9a4.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1723, 1799, NULL, '079211700489', 'Đinh Quang Đạt', '2011-08-24', 'Nam', 'Lớp 9A4, số 139 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000489', 'thcs_le_quy_don.9a4.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1724, 1800, NULL, '079311700490', 'Đoàn Phương Duyên', '2011-03-07', 'Nữ', 'Lớp 9A4, số 140 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000490', 'thcs_le_quy_don.9a4.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1725, 1801, NULL, '079211700491', 'Lâm Quang Duy', '2011-10-18', 'Nam', 'Lớp 9A4, số 141 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000491', 'thcs_le_quy_don.9a4.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1726, 1802, NULL, '079311700492', 'Trịnh Phương Giang', '2011-05-01', 'Nữ', 'Lớp 9A4, số 142 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000492', 'thcs_le_quy_don.9a4.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1727, 1803, NULL, '079211700493', 'Nguyễn Quang Giang', '2011-12-12', 'Nam', 'Lớp 9A4, số 143 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000493', 'thcs_le_quy_don.9a4.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1728, 1804, NULL, '079311700494', 'Trần Phương Hà', '2011-07-23', 'Nữ', 'Lớp 9A4, số 144 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000494', 'thcs_le_quy_don.9a4.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1729, 1805, NULL, '079211700495', 'Lê Quang Hải', '2011-02-06', 'Nam', 'Lớp 9A4, số 145 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000495', 'thcs_le_quy_don.9a4.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1730, 1806, NULL, '079311700496', 'Phạm Phương Hân', '2011-09-17', 'Nữ', 'Lớp 9A4, số 146 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000496', 'thcs_le_quy_don.9a4.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1731, 1807, NULL, '079211700497', 'Hoàng Quang Hiếu', '2011-04-28', 'Nam', 'Lớp 9A4, số 147 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000497', 'thcs_le_quy_don.9a4.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1732, 1808, NULL, '079311700498', 'Huỳnh Phương Hằng', '2011-11-11', 'Nữ', 'Lớp 9A4, số 148 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000498', 'thcs_le_quy_don.9a4.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1733, 1809, NULL, '079211700499', 'Phan Quang Hoàng', '2011-06-22', 'Nam', 'Lớp 9A4, số 149 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000499', 'thcs_le_quy_don.9a4.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1734, 1810, NULL, '079311700500', 'Vũ Phương Hạnh', '2011-01-05', 'Nữ', 'Lớp 9A4, số 150 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000500', 'thcs_le_quy_don.9a4.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1735, 1811, NULL, '079211700501', 'Võ Quang Huy', '2011-08-16', 'Nam', 'Lớp 9A4, số 151 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000501', 'thcs_le_quy_don.9a4.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1736, 1812, NULL, '079311700502', 'Đặng Phương Hoa', '2011-03-27', 'Nữ', 'Lớp 9A4, số 152 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000502', 'thcs_le_quy_don.9a4.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1737, 1813, NULL, '079211700503', 'Bùi Quang Hùng', '2011-10-10', 'Nam', 'Lớp 9A4, số 153 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000503', 'thcs_le_quy_don.9a4.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1738, 1814, NULL, '079311700504', 'Đỗ Phương Hương', '2011-05-21', 'Nữ', 'Lớp 9A4, số 154 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000504', 'thcs_le_quy_don.9a4.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1739, 1815, NULL, '079211700505', 'Hồ Quang Hưng', '2011-12-04', 'Nam', 'Lớp 9A4, số 155 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000505', 'thcs_le_quy_don.9a4.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1740, 1816, NULL, '079311700506', 'Ngô Phương Huyền', '2011-07-15', 'Nữ', 'Lớp 9A4, số 156 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000506', 'thcs_le_quy_don.9a4.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1741, 1817, NULL, '079211700507', 'Dương Quang Khoa', '2011-02-26', 'Nam', 'Lớp 9A4, số 157 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000507', 'thcs_le_quy_don.9a4.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1742, 1818, NULL, '079311700508', 'Lý Phương Lan', '2011-09-09', 'Nữ', 'Lớp 9A4, số 158 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000508', 'thcs_le_quy_don.9a4.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1743, 1819, NULL, '079211700509', 'Đinh Quang Khang', '2011-04-20', 'Nam', 'Lớp 9A4, số 159 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000509', 'thcs_le_quy_don.9a4.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1744, 1820, NULL, '079311700510', 'Đoàn Phương Linh', '2011-11-03', 'Nữ', 'Lớp 9A4, số 160 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000510', 'thcs_le_quy_don.9a4.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1745, 1821, NULL, '079211700511', 'Lâm Quang Khôi', '2011-06-14', 'Nam', 'Lớp 9A4, số 161 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000511', 'thcs_le_quy_don.9a4.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1746, 1822, NULL, '079311700512', 'Trịnh Phương Mai', '2011-01-25', 'Nữ', 'Lớp 9A4, số 162 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000512', 'thcs_le_quy_don.9a4.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1747, 1823, NULL, '079211700513', 'Nguyễn Quang Lâm', '2011-08-08', 'Nam', 'Lớp 9A4, số 163 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000513', 'thcs_le_quy_don.9a4.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1748, 1824, NULL, '079311700514', 'Trần Phương My', '2011-03-19', 'Nữ', 'Lớp 9A4, số 164 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000514', 'thcs_le_quy_don.9a4.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed');
INSERT INTO `thisinh` (`maThiSinh`, `maTaiKhoan`, `maHoSoThiSinh`, `soDinhDanh_CCCD`, `hoTen`, `ngaySinh`, `gioiTinh`, `diaChi`, `soDienThoai`, `email`, `matruong`, `duDieuKien`, `trangthai`, `soBaoDanh`, `tenDiaDiemThi`, `phongthi`, `lichThi`, `ngayTao`, `ngayCapNhat`, `trangThaiTrungTuyen`) VALUES
(1749, 1825, NULL, '079211700515', 'Lê Quang Long', '2011-10-02', 'Nam', 'Lớp 9A4, số 165 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000515', 'thcs_le_quy_don.9a4.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1750, 1826, NULL, '079311700516', 'Phạm Phương Ngân', '2011-05-13', 'Nữ', 'Lớp 9A4, số 166 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000516', 'thcs_le_quy_don.9a4.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1751, 1827, NULL, '079211700517', 'Hoàng Quang Minh', '2011-12-24', 'Nam', 'Lớp 9A4, số 167 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000517', 'thcs_le_quy_don.9a4.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1752, 1828, NULL, '079311700518', 'Huỳnh Phương Nhung', '2011-07-07', 'Nữ', 'Lớp 9A4, số 168 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000518', 'thcs_le_quy_don.9a4.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1753, 1829, NULL, '079211700519', 'Phan Quang Nam', '2011-02-18', 'Nam', 'Lớp 9A4, số 169 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000519', 'thcs_le_quy_don.9a4.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1754, 1830, NULL, '079311700520', 'Vũ Phương Trang', '2011-09-01', 'Nữ', 'Lớp 9A4, số 170 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000520', 'thcs_le_quy_don.9a4.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1755, 1831, NULL, '079211700521', 'Võ Minh An', '2011-05-13', 'Nam', 'Lớp 9A5, số 171 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000521', 'thcs_le_quy_don.9a5.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1756, 1832, NULL, '079311700522', 'Đặng Thảo Ánh', '2011-12-24', 'Nữ', 'Lớp 9A5, số 172 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000522', 'thcs_le_quy_don.9a5.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1757, 1833, NULL, '079211700523', 'Bùi Minh Bình', '2011-07-07', 'Nam', 'Lớp 9A5, số 173 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000523', 'thcs_le_quy_don.9a5.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1758, 1834, NULL, '079311700524', 'Đỗ Thảo Bích', '2011-02-18', 'Nữ', 'Lớp 9A5, số 174 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000524', 'thcs_le_quy_don.9a5.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1759, 1835, NULL, '079211700525', 'Hồ Minh Cường', '2011-09-01', 'Nam', 'Lớp 9A5, số 175 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000525', 'thcs_le_quy_don.9a5.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1760, 1836, NULL, '079311700526', 'Ngô Thảo Chi', '2011-04-12', 'Nữ', 'Lớp 9A5, số 176 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000526', 'thcs_le_quy_don.9a5.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1761, 1837, NULL, '079211700527', 'Dương Minh Dũng', '2011-11-23', 'Nam', 'Lớp 9A5, số 177 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000527', 'thcs_le_quy_don.9a5.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1762, 1838, NULL, '079311700528', 'Lý Thảo Dung', '2011-06-06', 'Nữ', 'Lớp 9A5, số 178 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000528', 'thcs_le_quy_don.9a5.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1763, 1839, NULL, '079211700529', 'Đinh Minh Đạt', '2011-01-17', 'Nam', 'Lớp 9A5, số 179 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000529', 'thcs_le_quy_don.9a5.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1764, 1840, NULL, '079311700530', 'Đoàn Thảo Duyên', '2011-08-28', 'Nữ', 'Lớp 9A5, số 180 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000530', 'thcs_le_quy_don.9a5.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1765, 1841, NULL, '079211700531', 'Lâm Minh Duy', '2011-03-11', 'Nam', 'Lớp 9A5, số 181 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000531', 'thcs_le_quy_don.9a5.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1766, 1842, NULL, '079311700532', 'Trịnh Thảo Giang', '2011-10-22', 'Nữ', 'Lớp 9A5, số 182 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000532', 'thcs_le_quy_don.9a5.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1767, 1843, NULL, '079211700533', 'Nguyễn Minh Giang', '2011-05-05', 'Nam', 'Lớp 9A5, số 183 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000533', 'thcs_le_quy_don.9a5.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1768, 1844, NULL, '079311700534', 'Trần Thảo Hà', '2011-12-16', 'Nữ', 'Lớp 9A5, số 184 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000534', 'thcs_le_quy_don.9a5.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1769, 1845, NULL, '079211700535', 'Lê Minh Hải', '2011-07-27', 'Nam', 'Lớp 9A5, số 185 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000535', 'thcs_le_quy_don.9a5.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1770, 1846, NULL, '079311700536', 'Phạm Thảo Hân', '2011-02-10', 'Nữ', 'Lớp 9A5, số 186 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000536', 'thcs_le_quy_don.9a5.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1771, 1847, NULL, '079211700537', 'Hoàng Minh Hiếu', '2011-09-21', 'Nam', 'Lớp 9A5, số 187 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000537', 'thcs_le_quy_don.9a5.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1772, 1848, NULL, '079311700538', 'Huỳnh Thảo Hằng', '2011-04-04', 'Nữ', 'Lớp 9A5, số 188 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000538', 'thcs_le_quy_don.9a5.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1773, 1849, NULL, '079211700539', 'Phan Minh Hoàng', '2011-11-15', 'Nam', 'Lớp 9A5, số 189 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000539', 'thcs_le_quy_don.9a5.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1774, 1850, NULL, '079311700540', 'Vũ Thảo Hạnh', '2011-06-26', 'Nữ', 'Lớp 9A5, số 190 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000540', 'thcs_le_quy_don.9a5.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1775, 1851, NULL, '079211700541', 'Võ Minh Huy', '2011-01-09', 'Nam', 'Lớp 9A5, số 191 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000541', 'thcs_le_quy_don.9a5.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1776, 1852, NULL, '079311700542', 'Đặng Thảo Hoa', '2011-08-20', 'Nữ', 'Lớp 9A5, số 192 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000542', 'thcs_le_quy_don.9a5.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1777, 1853, NULL, '079211700543', 'Bùi Minh Hùng', '2011-03-03', 'Nam', 'Lớp 9A5, số 193 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000543', 'thcs_le_quy_don.9a5.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1778, 1854, NULL, '079311700544', 'Đỗ Thảo Hương', '2011-10-14', 'Nữ', 'Lớp 9A5, số 194 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000544', 'thcs_le_quy_don.9a5.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1779, 1855, NULL, '079211700545', 'Hồ Minh Hưng', '2011-05-25', 'Nam', 'Lớp 9A5, số 195 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000545', 'thcs_le_quy_don.9a5.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1780, 1856, NULL, '079311700546', 'Ngô Thảo Huyền', '2011-12-08', 'Nữ', 'Lớp 9A5, số 196 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000546', 'thcs_le_quy_don.9a5.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1781, 1857, NULL, '079211700547', 'Dương Minh Khoa', '2011-07-19', 'Nam', 'Lớp 9A5, số 197 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000547', 'thcs_le_quy_don.9a5.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1782, 1858, NULL, '079311700548', 'Lý Thảo Lan', '2011-02-02', 'Nữ', 'Lớp 9A5, số 198 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000548', 'thcs_le_quy_don.9a5.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1783, 1859, NULL, '079211700549', 'Đinh Minh Khang', '2011-09-13', 'Nam', 'Lớp 9A5, số 199 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000549', 'thcs_le_quy_don.9a5.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1784, 1860, NULL, '079311700550', 'Đoàn Thảo Linh', '2011-04-24', 'Nữ', 'Lớp 9A5, số 200 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000550', 'thcs_le_quy_don.9a5.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1785, 1861, NULL, '079211700551', 'Lâm Minh Khôi', '2011-11-07', 'Nam', 'Lớp 9A5, số 201 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000551', 'thcs_le_quy_don.9a5.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1786, 1862, NULL, '079311700552', 'Trịnh Thảo Mai', '2011-06-18', 'Nữ', 'Lớp 9A5, số 202 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000552', 'thcs_le_quy_don.9a5.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1787, 1863, NULL, '079211700553', 'Nguyễn Minh Lâm', '2011-01-01', 'Nam', 'Lớp 9A5, số 203 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000553', 'thcs_le_quy_don.9a5.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1788, 1864, NULL, '079311700554', 'Trần Thảo My', '2011-08-12', 'Nữ', 'Lớp 9A5, số 204 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000554', 'thcs_le_quy_don.9a5.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1789, 1865, NULL, '079211700555', 'Lê Minh Long', '2011-03-23', 'Nam', 'Lớp 9A5, số 205 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000555', 'thcs_le_quy_don.9a5.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1790, 1866, NULL, '079311700556', 'Phạm Thảo Ngân', '2011-10-06', 'Nữ', 'Lớp 9A5, số 206 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000556', 'thcs_le_quy_don.9a5.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1791, 1867, NULL, '079211700557', 'Hoàng Minh Minh', '2011-05-17', 'Nam', 'Lớp 9A5, số 207 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000557', 'thcs_le_quy_don.9a5.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1792, 1868, NULL, '079311700558', 'Huỳnh Thảo Nhung', '2011-12-28', 'Nữ', 'Lớp 9A5, số 208 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000558', 'thcs_le_quy_don.9a5.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1793, 1869, NULL, '079211700559', 'Phan Minh Nam', '2011-07-11', 'Nam', 'Lớp 9A5, số 209 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000559', 'thcs_le_quy_don.9a5.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1794, 1870, NULL, '079311700560', 'Vũ Thảo Trang', '2011-02-22', 'Nữ', 'Lớp 9A5, số 210 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000560', 'thcs_le_quy_don.9a5.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1795, 1871, NULL, '079211700561', 'Võ Tuấn An', '2011-10-06', 'Nam', 'Lớp 9A6, số 211 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000561', 'thcs_le_quy_don.9a6.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1796, 1872, NULL, '079311700562', 'Đặng Khánh Ánh', '2011-05-17', 'Nữ', 'Lớp 9A6, số 212 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000562', 'thcs_le_quy_don.9a6.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1797, 1873, NULL, '079211700563', 'Bùi Tuấn Bình', '2011-12-28', 'Nam', 'Lớp 9A6, số 213 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000563', 'thcs_le_quy_don.9a6.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1798, 1874, NULL, '079311700564', 'Đỗ Khánh Bích', '2011-07-11', 'Nữ', 'Lớp 9A6, số 214 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000564', 'thcs_le_quy_don.9a6.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1799, 1875, NULL, '079211700565', 'Hồ Tuấn Cường', '2011-02-22', 'Nam', 'Lớp 9A6, số 215 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000565', 'thcs_le_quy_don.9a6.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1800, 1876, NULL, '079311700566', 'Ngô Khánh Chi', '2011-09-05', 'Nữ', 'Lớp 9A6, số 216 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000566', 'thcs_le_quy_don.9a6.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1801, 1877, NULL, '079211700567', 'Dương Tuấn Dũng', '2011-04-16', 'Nam', 'Lớp 9A6, số 217 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000567', 'thcs_le_quy_don.9a6.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1802, 1878, NULL, '079311700568', 'Lý Khánh Dung', '2011-11-27', 'Nữ', 'Lớp 9A6, số 218 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000568', 'thcs_le_quy_don.9a6.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1803, 1879, NULL, '079211700569', 'Đinh Tuấn Đạt', '2011-06-10', 'Nam', 'Lớp 9A6, số 219 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000569', 'thcs_le_quy_don.9a6.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1804, 1880, NULL, '079311700570', 'Đoàn Khánh Duyên', '2011-01-21', 'Nữ', 'Lớp 9A6, số 220 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000570', 'thcs_le_quy_don.9a6.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1805, 1881, NULL, '079211700571', 'Lâm Tuấn Duy', '2011-08-04', 'Nam', 'Lớp 9A6, số 221 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000571', 'thcs_le_quy_don.9a6.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1806, 1882, NULL, '079311700572', 'Trịnh Khánh Giang', '2011-03-15', 'Nữ', 'Lớp 9A6, số 222 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000572', 'thcs_le_quy_don.9a6.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1807, 1883, NULL, '079211700573', 'Nguyễn Tuấn Giang', '2011-10-26', 'Nam', 'Lớp 9A6, số 223 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000573', 'thcs_le_quy_don.9a6.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1808, 1884, NULL, '079311700574', 'Trần Khánh Hà', '2011-05-09', 'Nữ', 'Lớp 9A6, số 224 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000574', 'thcs_le_quy_don.9a6.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1809, 1885, NULL, '079211700575', 'Lê Tuấn Hải', '2011-12-20', 'Nam', 'Lớp 9A6, số 225 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000575', 'thcs_le_quy_don.9a6.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1810, 1886, NULL, '079311700576', 'Phạm Khánh Hân', '2011-07-03', 'Nữ', 'Lớp 9A6, số 226 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000576', 'thcs_le_quy_don.9a6.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1811, 1887, NULL, '079211700577', 'Hoàng Tuấn Hiếu', '2011-02-14', 'Nam', 'Lớp 9A6, số 227 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000577', 'thcs_le_quy_don.9a6.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1812, 1888, NULL, '079311700578', 'Huỳnh Khánh Hằng', '2011-09-25', 'Nữ', 'Lớp 9A6, số 228 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000578', 'thcs_le_quy_don.9a6.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1813, 1889, NULL, '079211700579', 'Phan Tuấn Hoàng', '2011-04-08', 'Nam', 'Lớp 9A6, số 229 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000579', 'thcs_le_quy_don.9a6.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1814, 1890, NULL, '079311700580', 'Vũ Khánh Hạnh', '2011-11-19', 'Nữ', 'Lớp 9A6, số 230 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000580', 'thcs_le_quy_don.9a6.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1815, 1891, NULL, '079211700581', 'Võ Tuấn Huy', '2011-06-02', 'Nam', 'Lớp 9A6, số 231 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000581', 'thcs_le_quy_don.9a6.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1816, 1892, NULL, '079311700582', 'Đặng Khánh Hoa', '2011-01-13', 'Nữ', 'Lớp 9A6, số 232 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000582', 'thcs_le_quy_don.9a6.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1817, 1893, NULL, '079211700583', 'Bùi Tuấn Hùng', '2011-08-24', 'Nam', 'Lớp 9A6, số 233 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000583', 'thcs_le_quy_don.9a6.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1818, 1894, NULL, '079311700584', 'Đỗ Khánh Hương', '2011-03-07', 'Nữ', 'Lớp 9A6, số 234 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000584', 'thcs_le_quy_don.9a6.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1819, 1895, NULL, '079211700585', 'Hồ Tuấn Hưng', '2011-10-18', 'Nam', 'Lớp 9A6, số 235 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000585', 'thcs_le_quy_don.9a6.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1820, 1896, NULL, '079311700586', 'Ngô Khánh Huyền', '2011-05-01', 'Nữ', 'Lớp 9A6, số 236 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000586', 'thcs_le_quy_don.9a6.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1821, 1897, NULL, '079211700587', 'Dương Tuấn Khoa', '2011-12-12', 'Nam', 'Lớp 9A6, số 237 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000587', 'thcs_le_quy_don.9a6.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1822, 1898, NULL, '079311700588', 'Lý Khánh Lan', '2011-07-23', 'Nữ', 'Lớp 9A6, số 238 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000588', 'thcs_le_quy_don.9a6.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1823, 1899, NULL, '079211700589', 'Đinh Tuấn Khang', '2011-02-06', 'Nam', 'Lớp 9A6, số 239 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000589', 'thcs_le_quy_don.9a6.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1824, 1900, NULL, '079311700590', 'Đoàn Khánh Linh', '2011-09-17', 'Nữ', 'Lớp 9A6, số 240 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000590', 'thcs_le_quy_don.9a6.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1825, 1901, NULL, '079211700591', 'Lâm Tuấn Khôi', '2011-04-28', 'Nam', 'Lớp 9A6, số 241 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000591', 'thcs_le_quy_don.9a6.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1826, 1902, NULL, '079311700592', 'Trịnh Khánh Mai', '2011-11-11', 'Nữ', 'Lớp 9A6, số 242 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000592', 'thcs_le_quy_don.9a6.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1827, 1903, NULL, '079211700593', 'Nguyễn Tuấn Lâm', '2011-06-22', 'Nam', 'Lớp 9A6, số 243 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000593', 'thcs_le_quy_don.9a6.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1828, 1904, NULL, '079311700594', 'Trần Khánh My', '2011-01-05', 'Nữ', 'Lớp 9A6, số 244 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000594', 'thcs_le_quy_don.9a6.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1829, 1905, NULL, '079211700595', 'Lê Tuấn Long', '2011-08-16', 'Nam', 'Lớp 9A6, số 245 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000595', 'thcs_le_quy_don.9a6.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1830, 1906, NULL, '079311700596', 'Phạm Khánh Ngân', '2011-03-27', 'Nữ', 'Lớp 9A6, số 246 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000596', 'thcs_le_quy_don.9a6.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1831, 1907, NULL, '079211700597', 'Hoàng Tuấn Minh', '2011-10-10', 'Nam', 'Lớp 9A6, số 247 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000597', 'thcs_le_quy_don.9a6.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1832, 1908, NULL, '079311700598', 'Huỳnh Khánh Nhung', '2011-05-21', 'Nữ', 'Lớp 9A6, số 248 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000598', 'thcs_le_quy_don.9a6.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1833, 1909, NULL, '079211700599', 'Phan Tuấn Nam', '2011-12-04', 'Nam', 'Lớp 9A6, số 249 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000599', 'thcs_le_quy_don.9a6.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1834, 1910, NULL, '079311700600', 'Vũ Khánh Trang', '2011-07-15', 'Nữ', 'Lớp 9A6, số 250 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000600', 'thcs_le_quy_don.9a6.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1835, 1911, NULL, '079211700601', 'Võ Gia An', '2011-03-27', 'Nam', 'Lớp 9A7, số 251 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000601', 'thcs_le_quy_don.9a7.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1836, 1912, NULL, '079311700602', 'Đặng Quỳnh Ánh', '2011-10-10', 'Nữ', 'Lớp 9A7, số 252 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000602', 'thcs_le_quy_don.9a7.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1837, 1913, NULL, '079211700603', 'Bùi Gia Bình', '2011-05-21', 'Nam', 'Lớp 9A7, số 253 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000603', 'thcs_le_quy_don.9a7.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1838, 1914, NULL, '079311700604', 'Đỗ Quỳnh Bích', '2011-12-04', 'Nữ', 'Lớp 9A7, số 254 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000604', 'thcs_le_quy_don.9a7.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1839, 1915, NULL, '079211700605', 'Hồ Gia Cường', '2011-07-15', 'Nam', 'Lớp 9A7, số 255 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000605', 'thcs_le_quy_don.9a7.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1840, 1916, NULL, '079311700606', 'Ngô Quỳnh Chi', '2011-02-26', 'Nữ', 'Lớp 9A7, số 256 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000606', 'thcs_le_quy_don.9a7.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1841, 1917, NULL, '079211700607', 'Dương Gia Dũng', '2011-09-09', 'Nam', 'Lớp 9A7, số 257 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000607', 'thcs_le_quy_don.9a7.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1842, 1918, NULL, '079311700608', 'Lý Quỳnh Dung', '2011-04-20', 'Nữ', 'Lớp 9A7, số 258 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000608', 'thcs_le_quy_don.9a7.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1843, 1919, NULL, '079211700609', 'Đinh Gia Đạt', '2011-11-03', 'Nam', 'Lớp 9A7, số 259 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000609', 'thcs_le_quy_don.9a7.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1844, 1920, NULL, '079311700610', 'Đoàn Quỳnh Duyên', '2011-06-14', 'Nữ', 'Lớp 9A7, số 260 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000610', 'thcs_le_quy_don.9a7.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1845, 1921, NULL, '079211700611', 'Lâm Gia Duy', '2011-01-25', 'Nam', 'Lớp 9A7, số 261 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000611', 'thcs_le_quy_don.9a7.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1846, 1922, NULL, '079311700612', 'Trịnh Quỳnh Giang', '2011-08-08', 'Nữ', 'Lớp 9A7, số 262 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000612', 'thcs_le_quy_don.9a7.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1847, 1923, NULL, '079211700613', 'Nguyễn Gia Giang', '2011-03-19', 'Nam', 'Lớp 9A7, số 263 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000613', 'thcs_le_quy_don.9a7.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1848, 1924, NULL, '079311700614', 'Trần Quỳnh Hà', '2011-10-02', 'Nữ', 'Lớp 9A7, số 264 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000614', 'thcs_le_quy_don.9a7.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1849, 1925, NULL, '079211700615', 'Lê Gia Hải', '2011-05-13', 'Nam', 'Lớp 9A7, số 265 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000615', 'thcs_le_quy_don.9a7.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1850, 1926, NULL, '079311700616', 'Phạm Quỳnh Hân', '2011-12-24', 'Nữ', 'Lớp 9A7, số 266 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000616', 'thcs_le_quy_don.9a7.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1851, 1927, NULL, '079211700617', 'Hoàng Gia Hiếu', '2011-07-07', 'Nam', 'Lớp 9A7, số 267 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000617', 'thcs_le_quy_don.9a7.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1852, 1928, NULL, '079311700618', 'Huỳnh Quỳnh Hằng', '2011-02-18', 'Nữ', 'Lớp 9A7, số 268 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000618', 'thcs_le_quy_don.9a7.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1853, 1929, NULL, '079211700619', 'Phan Gia Hoàng', '2011-09-01', 'Nam', 'Lớp 9A7, số 269 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000619', 'thcs_le_quy_don.9a7.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1854, 1930, NULL, '079311700620', 'Vũ Quỳnh Hạnh', '2011-04-12', 'Nữ', 'Lớp 9A7, số 270 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000620', 'thcs_le_quy_don.9a7.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1855, 1931, NULL, '079211700621', 'Võ Gia Huy', '2011-11-23', 'Nam', 'Lớp 9A7, số 271 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000621', 'thcs_le_quy_don.9a7.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1856, 1932, NULL, '079311700622', 'Đặng Quỳnh Hoa', '2011-06-06', 'Nữ', 'Lớp 9A7, số 272 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000622', 'thcs_le_quy_don.9a7.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1857, 1933, NULL, '079211700623', 'Bùi Gia Hùng', '2011-01-17', 'Nam', 'Lớp 9A7, số 273 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000623', 'thcs_le_quy_don.9a7.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1858, 1934, NULL, '079311700624', 'Đỗ Quỳnh Hương', '2011-08-28', 'Nữ', 'Lớp 9A7, số 274 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000624', 'thcs_le_quy_don.9a7.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1859, 1935, NULL, '079211700625', 'Hồ Gia Hưng', '2011-03-11', 'Nam', 'Lớp 9A7, số 275 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000625', 'thcs_le_quy_don.9a7.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1860, 1936, NULL, '079311700626', 'Ngô Quỳnh Huyền', '2011-10-22', 'Nữ', 'Lớp 9A7, số 276 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000626', 'thcs_le_quy_don.9a7.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1861, 1937, NULL, '079211700627', 'Dương Gia Khoa', '2011-05-05', 'Nam', 'Lớp 9A7, số 277 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000627', 'thcs_le_quy_don.9a7.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1862, 1938, NULL, '079311700628', 'Lý Quỳnh Lan', '2011-12-16', 'Nữ', 'Lớp 9A7, số 278 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000628', 'thcs_le_quy_don.9a7.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1863, 1939, NULL, '079211700629', 'Đinh Gia Khang', '2011-07-27', 'Nam', 'Lớp 9A7, số 279 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000629', 'thcs_le_quy_don.9a7.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1864, 1940, NULL, '079311700630', 'Đoàn Quỳnh Linh', '2011-02-10', 'Nữ', 'Lớp 9A7, số 280 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000630', 'thcs_le_quy_don.9a7.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1865, 1941, NULL, '079211700631', 'Lâm Gia Khôi', '2011-09-21', 'Nam', 'Lớp 9A7, số 281 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000631', 'thcs_le_quy_don.9a7.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1866, 1942, NULL, '079311700632', 'Trịnh Quỳnh Mai', '2011-04-04', 'Nữ', 'Lớp 9A7, số 282 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000632', 'thcs_le_quy_don.9a7.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1867, 1943, NULL, '079211700633', 'Nguyễn Gia Lâm', '2011-11-15', 'Nam', 'Lớp 9A7, số 283 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000633', 'thcs_le_quy_don.9a7.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1868, 1944, NULL, '079311700634', 'Trần Quỳnh My', '2011-06-26', 'Nữ', 'Lớp 9A7, số 284 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000634', 'thcs_le_quy_don.9a7.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1869, 1945, NULL, '079211700635', 'Lê Gia Long', '2011-01-09', 'Nam', 'Lớp 9A7, số 285 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000635', 'thcs_le_quy_don.9a7.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1870, 1946, NULL, '079311700636', 'Phạm Quỳnh Ngân', '2011-08-20', 'Nữ', 'Lớp 9A7, số 286 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000636', 'thcs_le_quy_don.9a7.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1871, 1947, NULL, '079211700637', 'Hoàng Gia Minh', '2011-03-03', 'Nam', 'Lớp 9A7, số 287 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000637', 'thcs_le_quy_don.9a7.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1872, 1948, NULL, '079311700638', 'Huỳnh Quỳnh Nhung', '2011-10-14', 'Nữ', 'Lớp 9A7, số 288 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000638', 'thcs_le_quy_don.9a7.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1873, 1949, NULL, '079211700639', 'Phan Gia Nam', '2011-05-25', 'Nam', 'Lớp 9A7, số 289 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000639', 'thcs_le_quy_don.9a7.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1874, 1950, NULL, '079311700640', 'Vũ Quỳnh Trang', '2011-12-08', 'Nữ', 'Lớp 9A7, số 290 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000640', 'thcs_le_quy_don.9a7.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1875, 1951, NULL, '079211700641', 'Võ Bảo An', '2011-08-20', 'Nam', 'Lớp 9A8, số 291 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000641', 'thcs_le_quy_don.9a8.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1876, 1952, NULL, '079311700642', 'Đặng Thanh Ánh', '2011-03-03', 'Nữ', 'Lớp 9A8, số 292 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000642', 'thcs_le_quy_don.9a8.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1877, 1953, NULL, '079211700643', 'Bùi Bảo Bình', '2011-10-14', 'Nam', 'Lớp 9A8, số 293 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000643', 'thcs_le_quy_don.9a8.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1878, 1954, NULL, '079311700644', 'Đỗ Thanh Bích', '2011-05-25', 'Nữ', 'Lớp 9A8, số 294 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000644', 'thcs_le_quy_don.9a8.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1879, 1955, NULL, '079211700645', 'Hồ Bảo Cường', '2011-12-08', 'Nam', 'Lớp 9A8, số 295 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000645', 'thcs_le_quy_don.9a8.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1880, 1956, NULL, '079311700646', 'Ngô Thanh Chi', '2011-07-19', 'Nữ', 'Lớp 9A8, số 296 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000646', 'thcs_le_quy_don.9a8.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1881, 1957, NULL, '079211700647', 'Dương Bảo Dũng', '2011-02-02', 'Nam', 'Lớp 9A8, số 297 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000647', 'thcs_le_quy_don.9a8.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1882, 1958, NULL, '079311700648', 'Lý Thanh Dung', '2011-09-13', 'Nữ', 'Lớp 9A8, số 298 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000648', 'thcs_le_quy_don.9a8.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1883, 1959, NULL, '079211700649', 'Đinh Bảo Đạt', '2011-04-24', 'Nam', 'Lớp 9A8, số 299 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000649', 'thcs_le_quy_don.9a8.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1884, 1960, NULL, '079311700650', 'Đoàn Thanh Duyên', '2011-11-07', 'Nữ', 'Lớp 9A8, số 300 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000650', 'thcs_le_quy_don.9a8.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1885, 1961, NULL, '079211700651', 'Lâm Bảo Duy', '2011-06-18', 'Nam', 'Lớp 9A8, số 301 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000651', 'thcs_le_quy_don.9a8.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1886, 1962, NULL, '079311700652', 'Trịnh Thanh Giang', '2011-01-01', 'Nữ', 'Lớp 9A8, số 302 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000652', 'thcs_le_quy_don.9a8.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1887, 1963, NULL, '079211700653', 'Nguyễn Bảo Giang', '2011-08-12', 'Nam', 'Lớp 9A8, số 303 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000653', 'thcs_le_quy_don.9a8.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1888, 1964, NULL, '079311700654', 'Trần Thanh Hà', '2011-03-23', 'Nữ', 'Lớp 9A8, số 304 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000654', 'thcs_le_quy_don.9a8.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1889, 1965, NULL, '079211700655', 'Lê Bảo Hải', '2011-10-06', 'Nam', 'Lớp 9A8, số 305 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000655', 'thcs_le_quy_don.9a8.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1890, 1966, NULL, '079311700656', 'Phạm Thanh Hân', '2011-05-17', 'Nữ', 'Lớp 9A8, số 306 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000656', 'thcs_le_quy_don.9a8.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1891, 1967, NULL, '079211700657', 'Hoàng Bảo Hiếu', '2011-12-28', 'Nam', 'Lớp 9A8, số 307 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000657', 'thcs_le_quy_don.9a8.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1892, 1968, NULL, '079311700658', 'Huỳnh Thanh Hằng', '2011-07-11', 'Nữ', 'Lớp 9A8, số 308 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000658', 'thcs_le_quy_don.9a8.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1893, 1969, NULL, '079211700659', 'Phan Bảo Hoàng', '2011-02-22', 'Nam', 'Lớp 9A8, số 309 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000659', 'thcs_le_quy_don.9a8.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1894, 1970, NULL, '079311700660', 'Vũ Thanh Hạnh', '2011-09-05', 'Nữ', 'Lớp 9A8, số 310 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000660', 'thcs_le_quy_don.9a8.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1895, 1971, NULL, '079211700661', 'Võ Bảo Huy', '2011-04-16', 'Nam', 'Lớp 9A8, số 311 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000661', 'thcs_le_quy_don.9a8.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1896, 1972, NULL, '079311700662', 'Đặng Thanh Hoa', '2011-11-27', 'Nữ', 'Lớp 9A8, số 312 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000662', 'thcs_le_quy_don.9a8.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1897, 1973, NULL, '079211700663', 'Bùi Bảo Hùng', '2011-06-10', 'Nam', 'Lớp 9A8, số 313 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000663', 'thcs_le_quy_don.9a8.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1898, 1974, NULL, '079311700664', 'Đỗ Thanh Hương', '2011-01-21', 'Nữ', 'Lớp 9A8, số 314 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000664', 'thcs_le_quy_don.9a8.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1899, 1975, NULL, '079211700665', 'Hồ Bảo Hưng', '2011-08-04', 'Nam', 'Lớp 9A8, số 315 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000665', 'thcs_le_quy_don.9a8.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1900, 1976, NULL, '079311700666', 'Ngô Thanh Huyền', '2011-03-15', 'Nữ', 'Lớp 9A8, số 316 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000666', 'thcs_le_quy_don.9a8.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1901, 1977, NULL, '079211700667', 'Dương Bảo Khoa', '2011-10-26', 'Nam', 'Lớp 9A8, số 317 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000667', 'thcs_le_quy_don.9a8.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1902, 1978, NULL, '079311700668', 'Lý Thanh Lan', '2011-05-09', 'Nữ', 'Lớp 9A8, số 318 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000668', 'thcs_le_quy_don.9a8.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1903, 1979, NULL, '079211700669', 'Đinh Bảo Khang', '2011-12-20', 'Nam', 'Lớp 9A8, số 319 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000669', 'thcs_le_quy_don.9a8.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1904, 1980, NULL, '079311700670', 'Đoàn Thanh Linh', '2011-07-03', 'Nữ', 'Lớp 9A8, số 320 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000670', 'thcs_le_quy_don.9a8.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1905, 1981, NULL, '079211700671', 'Lâm Bảo Khôi', '2011-02-14', 'Nam', 'Lớp 9A8, số 321 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000671', 'thcs_le_quy_don.9a8.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1906, 1982, NULL, '079311700672', 'Trịnh Thanh Mai', '2011-09-25', 'Nữ', 'Lớp 9A8, số 322 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000672', 'thcs_le_quy_don.9a8.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1907, 1983, NULL, '079211700673', 'Nguyễn Bảo Lâm', '2011-04-08', 'Nam', 'Lớp 9A8, số 323 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000673', 'thcs_le_quy_don.9a8.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1908, 1984, NULL, '079311700674', 'Trần Thanh My', '2011-11-19', 'Nữ', 'Lớp 9A8, số 324 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000674', 'thcs_le_quy_don.9a8.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1909, 1985, NULL, '079211700675', 'Lê Bảo Long', '2011-06-02', 'Nam', 'Lớp 9A8, số 325 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000675', 'thcs_le_quy_don.9a8.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1910, 1986, NULL, '079311700676', 'Phạm Thanh Ngân', '2011-01-13', 'Nữ', 'Lớp 9A8, số 326 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000676', 'thcs_le_quy_don.9a8.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1911, 1987, NULL, '079211700677', 'Hoàng Bảo Minh', '2011-08-24', 'Nam', 'Lớp 9A8, số 327 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000677', 'thcs_le_quy_don.9a8.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1912, 1988, NULL, '079311700678', 'Huỳnh Thanh Nhung', '2011-03-07', 'Nữ', 'Lớp 9A8, số 328 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000678', 'thcs_le_quy_don.9a8.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1913, 1989, NULL, '079211700679', 'Phan Bảo Nam', '2011-10-18', 'Nam', 'Lớp 9A8, số 329 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000679', 'thcs_le_quy_don.9a8.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1914, 1990, NULL, '079311700680', 'Vũ Thanh Trang', '2011-05-01', 'Nữ', 'Lớp 9A8, số 330 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000680', 'thcs_le_quy_don.9a8.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1915, 1991, NULL, '079211700681', 'Võ Văn An', '2011-01-13', 'Nam', 'Lớp 9A9, số 331 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000681', 'thcs_le_quy_don.9a9.01@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1916, 1992, NULL, '079311700682', 'Đặng Thị Ánh', '2011-08-24', 'Nữ', 'Lớp 9A9, số 332 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000682', 'thcs_le_quy_don.9a9.02@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1917, 1993, NULL, '079211700683', 'Bùi Văn Bình', '2011-03-07', 'Nam', 'Lớp 9A9, số 333 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000683', 'thcs_le_quy_don.9a9.03@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1918, 1994, NULL, '079311700684', 'Đỗ Thị Bích', '2011-10-18', 'Nữ', 'Lớp 9A9, số 334 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000684', 'thcs_le_quy_don.9a9.04@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1919, 1995, NULL, '079211700685', 'Hồ Văn Cường', '2011-05-01', 'Nam', 'Lớp 9A9, số 335 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000685', 'thcs_le_quy_don.9a9.05@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed');
INSERT INTO `thisinh` (`maThiSinh`, `maTaiKhoan`, `maHoSoThiSinh`, `soDinhDanh_CCCD`, `hoTen`, `ngaySinh`, `gioiTinh`, `diaChi`, `soDienThoai`, `email`, `matruong`, `duDieuKien`, `trangthai`, `soBaoDanh`, `tenDiaDiemThi`, `phongthi`, `lichThi`, `ngayTao`, `ngayCapNhat`, `trangThaiTrungTuyen`) VALUES
(1920, 1996, NULL, '079311700686', 'Ngô Thị Chi', '2011-12-12', 'Nữ', 'Lớp 9A9, số 336 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000686', 'thcs_le_quy_don.9a9.06@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1921, 1997, NULL, '079211700687', 'Dương Văn Dũng', '2011-07-23', 'Nam', 'Lớp 9A9, số 337 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000687', 'thcs_le_quy_don.9a9.07@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1922, 1998, NULL, '079311700688', 'Lý Thị Dung', '2011-02-06', 'Nữ', 'Lớp 9A9, số 338 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000688', 'thcs_le_quy_don.9a9.08@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1923, 1999, NULL, '079211700689', 'Đinh Văn Đạt', '2011-09-17', 'Nam', 'Lớp 9A9, số 339 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000689', 'thcs_le_quy_don.9a9.09@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1924, 2000, NULL, '079311700690', 'Đoàn Thị Duyên', '2011-04-28', 'Nữ', 'Lớp 9A9, số 340 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000690', 'thcs_le_quy_don.9a9.10@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1925, 2001, NULL, '079211700691', 'Lâm Văn Duy', '2011-11-11', 'Nam', 'Lớp 9A9, số 341 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000691', 'thcs_le_quy_don.9a9.11@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1926, 2002, NULL, '079311700692', 'Trịnh Thị Giang', '2011-06-22', 'Nữ', 'Lớp 9A9, số 342 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000692', 'thcs_le_quy_don.9a9.12@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1927, 2003, NULL, '079211700693', 'Nguyễn Văn Giang', '2011-01-05', 'Nam', 'Lớp 9A9, số 343 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000693', 'thcs_le_quy_don.9a9.13@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1928, 2004, NULL, '079311700694', 'Trần Thị Hà', '2011-08-16', 'Nữ', 'Lớp 9A9, số 344 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000694', 'thcs_le_quy_don.9a9.14@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1929, 2005, NULL, '079211700695', 'Lê Văn Hải', '2011-03-27', 'Nam', 'Lớp 9A9, số 345 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000695', 'thcs_le_quy_don.9a9.15@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1930, 2006, NULL, '079311700696', 'Phạm Thị Hân', '2011-10-10', 'Nữ', 'Lớp 9A9, số 346 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000696', 'thcs_le_quy_don.9a9.16@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1931, 2007, NULL, '079211700697', 'Hoàng Văn Hiếu', '2011-05-21', 'Nam', 'Lớp 9A9, số 347 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000697', 'thcs_le_quy_don.9a9.17@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1932, 2008, NULL, '079311700698', 'Huỳnh Thị Hằng', '2011-12-04', 'Nữ', 'Lớp 9A9, số 348 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000698', 'thcs_le_quy_don.9a9.18@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1933, 2009, NULL, '079211700699', 'Phan Văn Hoàng', '2011-07-15', 'Nam', 'Lớp 9A9, số 349 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000699', 'thcs_le_quy_don.9a9.19@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1934, 2010, NULL, '079311700700', 'Vũ Thị Hạnh', '2011-02-26', 'Nữ', 'Lớp 9A9, số 350 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000700', 'thcs_le_quy_don.9a9.20@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1935, 2011, NULL, '079211700701', 'Võ Văn Huy', '2011-09-09', 'Nam', 'Lớp 9A9, số 351 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000701', 'thcs_le_quy_don.9a9.21@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1936, 2012, NULL, '079311700702', 'Đặng Thị Hoa', '2011-04-20', 'Nữ', 'Lớp 9A9, số 352 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000702', 'thcs_le_quy_don.9a9.22@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1937, 2013, NULL, '079211700703', 'Bùi Văn Hùng', '2011-11-03', 'Nam', 'Lớp 9A9, số 353 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000703', 'thcs_le_quy_don.9a9.23@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1938, 2014, NULL, '079311700704', 'Đỗ Thị Hương', '2011-06-14', 'Nữ', 'Lớp 9A9, số 354 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000704', 'thcs_le_quy_don.9a9.24@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1939, 2015, NULL, '079211700705', 'Hồ Văn Hưng', '2011-01-25', 'Nam', 'Lớp 9A9, số 355 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000705', 'thcs_le_quy_don.9a9.25@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1940, 2016, NULL, '079311700706', 'Ngô Thị Huyền', '2011-08-08', 'Nữ', 'Lớp 9A9, số 356 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000706', 'thcs_le_quy_don.9a9.26@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1941, 2017, NULL, '079211700707', 'Dương Văn Khoa', '2011-03-19', 'Nam', 'Lớp 9A9, số 357 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000707', 'thcs_le_quy_don.9a9.27@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1942, 2018, NULL, '079311700708', 'Lý Thị Lan', '2011-10-02', 'Nữ', 'Lớp 9A9, số 358 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000708', 'thcs_le_quy_don.9a9.28@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1943, 2019, NULL, '079211700709', 'Đinh Văn Khang', '2011-05-13', 'Nam', 'Lớp 9A9, số 359 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000709', 'thcs_le_quy_don.9a9.29@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1944, 2020, NULL, '079311700710', 'Đoàn Thị Linh', '2011-12-24', 'Nữ', 'Lớp 9A9, số 360 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000710', 'thcs_le_quy_don.9a9.30@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1945, 2021, NULL, '079211700711', 'Lâm Văn Khôi', '2011-07-07', 'Nam', 'Lớp 9A9, số 361 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000711', 'thcs_le_quy_don.9a9.31@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1946, 2022, NULL, '079311700712', 'Trịnh Thị Mai', '2011-02-18', 'Nữ', 'Lớp 9A9, số 362 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000712', 'thcs_le_quy_don.9a9.32@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1947, 2023, NULL, '079211700713', 'Nguyễn Văn Lâm', '2011-09-01', 'Nam', 'Lớp 9A9, số 363 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000713', 'thcs_le_quy_don.9a9.33@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1948, 2024, NULL, '079311700714', 'Trần Thị My', '2011-04-12', 'Nữ', 'Lớp 9A9, số 364 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000714', 'thcs_le_quy_don.9a9.34@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1949, 2025, NULL, '079211700715', 'Lê Văn Long', '2011-11-23', 'Nam', 'Lớp 9A9, số 365 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000715', 'thcs_le_quy_don.9a9.35@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1950, 2026, NULL, '079311700716', 'Phạm Thị Ngân', '2011-06-06', 'Nữ', 'Lớp 9A9, số 366 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000716', 'thcs_le_quy_don.9a9.36@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1951, 2027, NULL, '079211700717', 'Hoàng Văn Minh', '2011-01-17', 'Nam', 'Lớp 9A9, số 367 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000717', 'thcs_le_quy_don.9a9.37@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1952, 2028, NULL, '079311700718', 'Huỳnh Thị Nhung', '2011-08-28', 'Nữ', 'Lớp 9A9, số 368 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000718', 'thcs_le_quy_don.9a9.38@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1953, 2029, NULL, '079211700719', 'Phan Văn Nam', '2011-03-11', 'Nam', 'Lớp 9A9, số 369 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000719', 'thcs_le_quy_don.9a9.39@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1954, 2030, NULL, '079311700720', 'Vũ Thị Trang', '2011-10-22', 'Nữ', 'Lớp 9A9, số 370 đường Lê Quý Đôn, phường Xuân Hòa, TP.HCM', '0960000720', 'thcs_le_quy_don.9a9.40@example.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-18 00:00:13', '2026-10-29 10:27:12', 'not_processed'),
(1957, 2043, NULL, '079211700018', 'Nguywn Van A', '2026-10-28', 'Nam', '4 Nguyễn Văn Bảo', '0123657894', 'a@gmail.com', 290, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-28 23:09:49', '2026-10-28 23:09:49', 'not_processed'),
(1958, 2044, NULL, '0792117822419', 'Nguywn Van A', '2000-10-24', 'Nam', '4 Nguyễn Văn Bảo', '0123657894', 'a@gmail.com', 291, 1, 'active', NULL, NULL, NULL, NULL, '2026-10-29 14:36:46', '2026-10-29 14:36:46', 'not_processed');

-- --------------------------------------------------------

--
-- Table structure for table `thoigianphuckhao`
--

CREATE TABLE `thoigianphuckhao` (
  `maDotPhucKhao` int(10) UNSIGNED NOT NULL,
  `maKy` int(10) UNSIGNED NOT NULL,
  `thoigianBatDauPhucKhao` datetime NOT NULL,
  `ThoigianKetThucPhucKhao` datetime NOT NULL,
  `lePhi` decimal(12,2) DEFAULT NULL,
  `trangThai` enum('draft','open','closed') NOT NULL DEFAULT 'draft',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thoigianphuckhao`
--

INSERT INTO `thoigianphuckhao` (`maDotPhucKhao`, `maKy`, `thoigianBatDauPhucKhao`, `ThoigianKetThucPhucKhao`, `lePhi`, `trangThai`, `ngayTao`, `ngayCapNhat`) VALUES
(49, 380, '2026-12-13 13:45:00', '2026-12-14 13:45:00', NULL, 'closed', '2026-11-29 13:46:34', '2026-11-30 15:26:16');

-- --------------------------------------------------------

--
-- Table structure for table `thongbao`
--

CREATE TABLE `thongbao` (
  `maThongBao` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoan` bigint(20) UNSIGNED NOT NULL,
  `tieuDe` varchar(190) NOT NULL,
  `noiDung` text NOT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayDoc` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thongbao`
--

INSERT INTO `thongbao` (`maThongBao`, `maTaiKhoan`, `tieuDe`, `noiDung`, `ngayTao`, `ngayDoc`) VALUES
(106, 1311, 'Đăng ký phúc khảo thành công', 'Yêu cầu phúc khảo môn Toán của bạn đã được ghi nhận, trạng thái: Chờ xử lý.', '2026-10-27 18:25:39', NULL),
(107, 1312, 'Đăng ký phúc khảo thành công', 'Yêu cầu phúc khảo các môn Ngữ văn, Toán, Tiếng Anh của bạn đã được ghi nhận, trạng thái: Chờ xử lý.', '2026-10-27 18:25:39', NULL),
(108, 1313, 'Chờ thanh toán lệ phí phúc khảo', 'Yêu cầu phúc khảo môn Ngữ văn của bạn đang chờ thanh toán lệ phí 30.000 đ.', '2026-10-27 18:25:39', NULL),
(109, 2035, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK166 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(110, 2035, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK133 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(111, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK167 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(112, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK134 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(113, 2038, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK169 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(114, 2038, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK136 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(115, 2039, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK170 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(116, 2039, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK137 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(117, 2041, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK172 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(118, 2041, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK139 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(119, 2042, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK173 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(120, 2042, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK140 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(121, 2032, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK175 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(122, 2032, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK142 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(123, 2032, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK143 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(124, 2032, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK176 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(125, 2033, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK145 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(126, 2033, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK178 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(127, 2033, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK146 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(128, 2033, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK179 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(129, 2034, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK148 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(130, 2034, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK181 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(131, 2035, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK149 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(132, 2035, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK182 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(133, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK151 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(134, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK184 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(135, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK118 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(136, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK152 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(137, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK185 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(138, 2036, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK119 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(139, 2037, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK154 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(140, 2037, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK187 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(141, 2037, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK121 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(142, 2038, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK155 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(143, 2038, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK122 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(144, 2039, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK157 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(145, 2039, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK124 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(146, 2039, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK158 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(147, 2039, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK125 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(148, 2040, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK160 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(149, 2040, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK127 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(150, 2041, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK161 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(151, 2041, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK128 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(152, 2042, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK163 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(153, 2042, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK130 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(154, 2042, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK164 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(155, 2042, 'Bạn được phân công chấm phúc khảo', 'Đơn phúc khảo #PK131 đã được phân công cho bạn chấm.', '2026-10-28 15:52:32', NULL),
(156, 1311, 'Kết quả phúc khảo', 'Đơn phúc khảo của bạn đã có kết quả. Điểm phúc khảo: 7.00', '2026-10-29 11:07:24', NULL),
(157, 2044, 'Kết quả phúc khảo', 'Đơn phúc khảo của bạn đã có kết quả. Điểm phúc khảo: 10.00', '2026-10-29 15:04:19', NULL),
(158, 1311, 'Kết quả phúc khảo', 'Đơn phúc khảo của bạn đã có kết quả. Điểm phúc khảo: 10.00', '2026-11-29 23:04:37', NULL),
(159, 1311, 'Xác nhận nhập học', '[MÔ PHỎNG] Đã ghi nhận xác nhận nhập học tại Trường THPT Marie Curie. Mã biên nhận: F56BFA015532412C0F0FC7F2A6F71351.', '2026-11-29 23:22:20', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `trangthaichamthi`
--

CREATE TABLE `trangthaichamthi` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `ngayDuyet` datetime NOT NULL,
  `nguoiDuyet` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trangthaichamthi`
--

INSERT INTO `trangthaichamthi` (`maKy`, `ngayDuyet`, `nguoiDuyet`) VALUES
(377, '2026-10-29 10:44:27', 2),
(378, '2026-10-29 14:56:02', 2),
(379, '2026-10-29 15:51:27', 2),
(380, '2026-11-29 22:59:23', 2);

-- --------------------------------------------------------

--
-- Table structure for table `trangthaitochucthi`
--

CREATE TABLE `trangthaitochucthi` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `tienToSoBaoDanh` varchar(10) DEFAULT NULL,
  `ngayPhatHanh` datetime DEFAULT NULL,
  `nguoiPhatHanh` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trangthaitochucthi`
--

INSERT INTO `trangthaitochucthi` (`maKy`, `tienToSoBaoDanh`, `ngayPhatHanh`, `nguoiPhatHanh`) VALUES
(377, 'HCM26', '2026-10-29 10:13:50', 2),
(378, 'HCM26', '2026-10-29 14:40:27', 2),
(379, 'HCM26', '2026-10-29 15:38:05', 2),
(380, 'HCM26', '2026-11-29 22:53:56', 2);

-- --------------------------------------------------------

--
-- Table structure for table `truong`
--

CREATE TABLE `truong` (
  `maTruong` int(10) UNSIGNED NOT NULL,
  `maSoTruong` varchar(30) NOT NULL,
  `tenTruong` varchar(150) NOT NULL,
  `capHoc` enum('THCS','THPT') NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `quanHuyen` varchar(100) DEFAULT NULL,
  `khuVucTuyenSinh` varchar(100) DEFAULT NULL,
  `soDienThoai` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `trangThai` tinyint(1) NOT NULL DEFAULT 1,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `truong`
--

INSERT INTO `truong` (`maTruong`, `maSoTruong`, `tenTruong`, `capHoc`, `diaChi`, `quanHuyen`, `khuVucTuyenSinh`, `soDienThoai`, `email`, `trangThai`, `ngayTao`, `ngayCapNhat`) VALUES
(290, 'THCS_NGUYEN_DU', 'Trường THCS Nguyễn Du', 'THCS', '139 Nguyễn Du, phường Bến Thành, TP.HCM', 'Phường Bến Thành', NULL, '0283829870', 'lienhe@thcsnguyenduq1.edu.vn', 1, '2026-10-18 00:00:11', '2026-10-23 14:08:45'),
(291, 'THCS_LE_QUY_DON', 'Trường THCS Lê Quý Đôn', 'THCS', 'Số 2 Lê Quý Đôn, phường Xuân Hòa, TP.HCM', 'Phường Xuân Hòa', NULL, '0987654321', 'thcslequydonq3@gmail.com', 1, '2026-10-18 00:00:11', '2026-10-23 14:08:09'),
(292, 'THPT_NGUYEN_THI_MINH_KHAI', 'Trường THPT Nguyễn Thị Minh Khai', 'THPT', '275 Điện Biên Phủ, Phường Xuân Hòa, TP.HCM', 'Phường Xuân Hòa', NULL, '02839330801', 'thpt.hcm@minhkhai.edu.vn', 1, '2026-10-18 00:40:30', '2026-10-18 00:40:30'),
(293, 'THPT_TRAN_PHU', 'Trường THPT Trần Phú', 'THPT', '18 Lê Thúc Hoạch, Phường Phú Thọ Hòa, TP.HCM', 'Phường Phú Thọ Hòa', NULL, '02838658727', 'c3tranphu.tphcm@moet.edu.vn', 1, '2026-10-18 00:40:30', '2026-10-18 00:40:30'),
(294, 'THPT_MARIE_CURIE', 'Trường THPT Marie Curie', 'THPT', '159 Nam Kỳ Khởi Nghĩa, Phường Xuân Hòa, TP.HCM', 'Phường Xuân Hòa', NULL, '02839306989', 'c3mariecurie.tphcm@moet.edu.vn', 1, '2026-10-18 00:40:30', '2026-10-18 00:40:30');

-- --------------------------------------------------------

--
-- Table structure for table `vaitro`
--

CREATE TABLE `vaitro` (
  `maVaiTro` bigint(20) UNSIGNED NOT NULL,
  `maSoVaiTro` varchar(100) NOT NULL,
  `tenVaiTro` varchar(150) NOT NULL,
  `trangThai` tinyint(1) NOT NULL DEFAULT 1,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vaitro`
--

INSERT INTO `vaitro` (`maVaiTro`, `maSoVaiTro`, `tenVaiTro`, `trangThai`, `ngayTao`) VALUES
(1, 'so_gdtd', 'Sở GD&ĐT', 1, '2026-09-18 23:45:51'),
(2, 'admin', 'Quản trị viên', 1, '2026-09-18 23:45:51'),
(3, 'candidate', 'Học sinh', 1, '2026-09-18 23:56:34'),
(4, 'teacher', 'Giáo viên', 1, '2026-10-12 23:38:30'),
(7, 'teacher_thcs', 'Cán bộ tuyển sinh THCS', 1, '2026-11-29 13:16:10'),
(8, 'teacher_thpt', 'Cán bộ tuyển sinh THPT', 1, '2026-11-29 13:16:10'),
(10, 'council_chair', 'Chủ tịch Hội đồng coi thi', 1, '2026-11-29 13:16:10'),
(11, 'paper_officer', 'Cán bộ nhập phách', 1, '2026-11-29 13:16:10'),
(12, 'score_officer', 'Cán bộ nhập điểm', 1, '2026-11-29 13:16:10'),
(13, 'appeal_officer', 'Hội đồng chấm thi phúc khảo', 1, '2026-11-29 13:16:10');

-- --------------------------------------------------------

--
-- Table structure for table `vaitroquyenhan`
--

CREATE TABLE `vaitroquyenhan` (
  `maVaiTro` bigint(20) UNSIGNED NOT NULL,
  `maQuyen` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vaitroquyenhan`
--

INSERT INTO `vaitroquyenhan` (`maVaiTro`, `maQuyen`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 13),
(1, 14),
(1, 21),
(1, 24),
(1, 27),
(1, 29),
(1, 30),
(1, 32),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 10),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17),
(2, 20),
(2, 21),
(2, 24),
(2, 25),
(2, 26),
(2, 27),
(2, 28),
(2, 30),
(3, 9),
(3, 11),
(3, 12),
(3, 18),
(3, 19),
(3, 22),
(3, 23),
(3, 25),
(3, 26),
(4, 9),
(4, 19),
(4, 25),
(4, 26),
(4, 27),
(4, 28),
(7, 1),
(7, 2),
(7, 3),
(7, 4),
(7, 5),
(7, 6),
(7, 7),
(7, 8),
(7, 10),
(8, 1),
(8, 2),
(8, 3),
(8, 4),
(8, 28),
(10, 15),
(10, 33),
(11, 16),
(12, 17),
(13, 20);

-- --------------------------------------------------------

--
-- Table structure for table `xetdiemuutien`
--

CREATE TABLE `xetdiemuutien` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `maThiSinh` bigint(20) UNSIGNED NOT NULL,
  `nhomUuTien` varchar(30) NOT NULL,
  `nhomKhuyenKhich` varchar(30) NOT NULL,
  `minhChung` text NOT NULL,
  `nguoiDuyet` bigint(20) UNSIGNED NOT NULL,
  `ngayDuyet` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xulydongdiem`
--

CREATE TABLE `xulydongdiem` (
  `maKy` int(10) UNSIGNED NOT NULL,
  `maNhomDongDiem` char(64) NOT NULL,
  `thiSinhDuocChon` longtext NOT NULL,
  `minhChung` text NOT NULL,
  `nguoiXuLy` bigint(20) UNSIGNED NOT NULL,
  `ngayXuLy` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `baithi`
--
ALTER TABLE `baithi`
  ADD PRIMARY KEY (`maBaiThi`),
  ADD UNIQUE KEY `uq_exam_paper_candidate_subject` (`maKy`,`maThiSinh`,`mamonthi`),
  ADD UNIQUE KEY `uq_exam_paper_period_code` (`maKy`,`soPhach`),
  ADD KEY `idx_exam_paper_subject_room` (`mamonthi`,`maPhongThi`),
  ADD KEY `fk_exam_paper_candidate` (`maThiSinh`),
  ADD KEY `fk_exam_paper_room` (`maPhongThi`);

--
-- Indexes for table `bangphancongcoithi`
--
ALTER TABLE `bangphancongcoithi`
  ADD PRIMARY KEY (`maPhanCong`),
  ADD UNIQUE KEY `uq_invigilator_room_subject_position` (`maPhongThi`,`mamon`,`viTri`),
  ADD KEY `idx_invigilator_staff` (`maCanBo`),
  ADD KEY `fk_invigilator_subject` (`mamon`);

--
-- Indexes for table `banluudotxettuyen`
--
ALTER TABLE `banluudotxettuyen`
  ADD PRIMARY KEY (`maDotXetTuyen`),
  ADD KEY `reviewed_by` (`nguoiDuyet`);

--
-- Indexes for table `canbogiaovien`
--
ALTER TABLE `canbogiaovien`
  ADD PRIMARY KEY (`maCanBo`),
  ADD UNIQUE KEY `uq_staff_user_id` (`maTaiKhoan`),
  ADD KEY `idx_staff_active` (`trangthai`),
  ADD KEY `idx_staff_workplace` (`donViCongTac`),
  ADD KEY `idx_staff_email` (`email`),
  ADD KEY `idx_staff_phone` (`soDienThoai`),
  ADD KEY `idx_staff_school_id` (`maTruong`);

--
-- Indexes for table `cauhinhkytuyensinh`
--
ALTER TABLE `cauhinhkytuyensinh`
  ADD PRIMARY KEY (`maKy`),
  ADD KEY `fk_period_config_actor` (`nguoiCapNhat`);

--
-- Indexes for table `chitieutuyensinh`
--
ALTER TABLE `chitieutuyensinh`
  ADD PRIMARY KEY (`maChiTieu`),
  ADD UNIQUE KEY `uq_quota_period_school` (`maKy`,`maTruong`),
  ADD KEY `idx_quota_school` (`maTruong`);

--
-- Indexes for table `diadiemthi`
--
ALTER TABLE `diadiemthi`
  ADD PRIMARY KEY (`maDiaDiemThi`),
  ADD UNIQUE KEY `uq_exam_site_period_code` (`maKy`,`maSoDiaDiem`),
  ADD UNIQUE KEY `uq_exam_site_id_period` (`maDiaDiemThi`,`maKy`),
  ADD KEY `idx_exam_site_period` (`maKy`),
  ADD KEY `fk_exam_site_school` (`maTruong`);

--
-- Indexes for table `diembaithi`
--
ALTER TABLE `diembaithi`
  ADD PRIMARY KEY (`maDiem`),
  ADD UNIQUE KEY `uq_score_paper` (`maBaiThi`),
  ADD UNIQUE KEY `uq_score_code` (`soPhach`),
  ADD KEY `fk_score_user` (`nguoiNhap`);

--
-- Indexes for table `dongnhapdiem`
--
ALTER TABLE `dongnhapdiem`
  ADD PRIMARY KEY (`maDong`),
  ADD UNIQUE KEY `uq_score_import_batch_row` (`maDotNhap`,`soDong`),
  ADD KEY `idx_score_import_row_valid` (`maDotNhap`,`hopLe`);

--
-- Indexes for table `dotnhapdiem`
--
ALTER TABLE `dotnhapdiem`
  ADD PRIMARY KEY (`maDotNhap`),
  ADD KEY `idx_score_import_batch_scope` (`maKy`,`mamonthi`,`maTaiKhoan`),
  ADD KEY `fk_score_import_batch_user` (`maTaiKhoan`),
  ADD KEY `fk_score_import_batch_subject` (`mamonthi`);

--
-- Indexes for table `dotxettuyen`
--
ALTER TABLE `dotxettuyen`
  ADD PRIMARY KEY (`maDotXetTuyen`),
  ADD KEY `idx_admission_run_period` (`maKy`,`trangThai`),
  ADD KEY `fk_admission_run_user` (`maTaiKhoanThucHien`);

--
-- Indexes for table `hoidong`
--
ALTER TABLE `hoidong`
  ADD PRIMARY KEY (`maHoiDong`),
  ADD UNIQUE KEY `uq_council_period_type_name` (`maKy`,`loaiHoiDong`,`tenHoiDong`),
  ADD KEY `idx_council_period_type` (`maKy`,`loaiHoiDong`),
  ADD KEY `idx_council_site` (`maDiaDiemThi`);

--
-- Indexes for table `ketquaphuckhao`
--
ALTER TABLE `ketquaphuckhao`
  ADD PRIMARY KEY (`maKetQuaPhucKhao`),
  ADD UNIQUE KEY `uq_appeal_result_request` (`maPhieuPhucKhao`),
  ADD KEY `fk_appeal_result_grader` (`maTaiKhoanCham`);

--
-- Indexes for table `ketquaxettuyensinh`
--
ALTER TABLE `ketquaxettuyensinh`
  ADD PRIMARY KEY (`maKetQua`),
  ADD UNIQUE KEY `uq_admission_result_run_candidate_aspiration` (`maDotXetTuyen`,`maThiSinh`,`maNguyenVong`),
  ADD KEY `idx_admission_result_school` (`maDotXetTuyen`,`matruong`,`nguyenVongTrungTuyen`,`tongDiemXetTuyen`),
  ADD KEY `idx_admission_result_candidate_period` (`maKy`,`maThiSinh`),
  ADD KEY `fk_admission_result_candidate` (`maThiSinh`),
  ADD KEY `fk_admission_result_aspiration` (`maNguyenVong`),
  ADD KEY `fk_admission_result_school` (`matruong`);

--
-- Indexes for table `kytuyensinh`
--
ALTER TABLE `kytuyensinh`
  ADD PRIMARY KEY (`maKy`),
  ADD KEY `idx_admission_periods_year` (`namHoc`),
  ADD KEY `idx_admission_periods_status` (`giaidoan`);

--
-- Indexes for table `lichsuphancongcoithi`
--
ALTER TABLE `lichsuphancongcoithi`
  ADD PRIMARY KEY (`maLichSu`),
  ADD KEY `idx_invigilator_history_assignment` (`maPhanCong`),
  ADD KEY `idx_invigilator_history_staff` (`maCanBo`),
  ADD KEY `fk_invigilator_history_room` (`maPhongThi`),
  ADD KEY `fk_invigilator_history_subject` (`mamon`);

--
-- Indexes for table `monthi`
--
ALTER TABLE `monthi`
  ADD PRIMARY KEY (`mamonthi`),
  ADD UNIQUE KEY `uq_exam_subject_period_code` (`maKy`,`maSoMon`);

--
-- Indexes for table `monthihoidong`
--
ALTER TABLE `monthihoidong`
  ADD PRIMARY KEY (`maHoiDong`,`mamonthi`),
  ADD KEY `idx_council_subject_subject` (`mamonthi`);

--
-- Indexes for table `nguyenvong`
--
ALTER TABLE `nguyenvong`
  ADD PRIMARY KEY (`maNguyenVong`),
  ADD UNIQUE KEY `uq_aspiration_candidate_period_priority` (`maThiSinh`,`maKy`,`thutuUuTien`),
  ADD UNIQUE KEY `uq_aspiration_candidate_period_school` (`maThiSinh`,`maKy`,`maTruong`),
  ADD KEY `idx_aspiration_school` (`maTruong`),
  ADD KEY `fk_aspiration_period` (`maKy`),
  ADD KEY `idx_aspiration_period_priority` (`maKy`,`thutuUuTien`),
  ADD KEY `idx_aspiration_created_at` (`ngayTao`);

--
-- Indexes for table `nhatkykytuyensinh`
--
ALTER TABLE `nhatkykytuyensinh`
  ADD PRIMARY KEY (`maSuKien`),
  ADD KEY `fk_period_event_period` (`maKy`),
  ADD KEY `fk_period_event_actor` (`maTaiKhoanThucHien`);

--
-- Indexes for table `nhatkysuadiem`
--
ALTER TABLE `nhatkysuadiem`
  ADD PRIMARY KEY (`maNhatKy`),
  ADD KEY `idx_score_log_paper` (`maBaiThi`),
  ADD KEY `idx_score_log_appeal` (`maPhieuPhucKhao`),
  ADD KEY `fk_score_log_user` (`maTaiKhoanSua`);

--
-- Indexes for table `nhomdoituonguutien`
--
ALTER TABLE `nhomdoituonguutien`
  ADD PRIMARY KEY (`maNhom`),
  ADD UNIQUE KEY `uq_priority_candidate_period` (`maKy`,`maThiSinh`),
  ADD KEY `fk_priority_candidate` (`maThiSinh`);

--
-- Indexes for table `phanbodiadiemthi`
--
ALTER TABLE `phanbodiadiemthi`
  ADD PRIMARY KEY (`maPhanBo`),
  ADD UNIQUE KEY `uq_exam_allocation_candidate_period` (`maKy`,`maThiSinh`),
  ADD UNIQUE KEY `uq_exam_allocation_period_candidate_site` (`maKy`,`maThiSinh`,`maDiaDiemThi`),
  ADD KEY `idx_exam_allocation_site` (`maDiaDiemThi`),
  ADD KEY `fk_exam_allocation_candidate` (`maThiSinh`),
  ADD KEY `fk_exam_allocation_site_period` (`maDiaDiemThi`,`maKy`);

--
-- Indexes for table `phancongchamphuckhao`
--
ALTER TABLE `phancongchamphuckhao`
  ADD PRIMARY KEY (`maPhanCong`),
  ADD UNIQUE KEY `uq_appeal_grader_assignment_request` (`maPhieuPhucKhao`),
  ADD KEY `idx_appeal_grader_assignment_member` (`maThanhVien`),
  ADD KEY `fk_appeal_grader_assignment_user` (`maTaiKhoanPhanCong`);

--
-- Indexes for table `phancongchamthi`
--
ALTER TABLE `phancongchamthi`
  ADD PRIMARY KEY (`maPhanCong`),
  ADD UNIQUE KEY `uq_exam_paper_grader_assignment_paper` (`maBaiThi`),
  ADD KEY `idx_exam_paper_grader_assignment_member` (`maThanhVien`),
  ADD KEY `fk_exam_paper_grader_assignment_user` (`maTaiKhoanPhanCong`);

--
-- Indexes for table `phanphongthi`
--
ALTER TABLE `phanphongthi`
  ADD PRIMARY KEY (`maPhanPhong`),
  ADD UNIQUE KEY `uq_room_assignment_candidate_period` (`maKy`,`maThiSinh`),
  ADD KEY `idx_room_assignment_room` (`maPhongThi`),
  ADD KEY `fk_room_assignment_candidate` (`maThiSinh`),
  ADD KEY `fk_room_assignment_site_period` (`maDiaDiemThi`,`maKy`),
  ADD KEY `fk_room_assignment_room_site` (`maPhongThi`,`maDiaDiemThi`),
  ADD KEY `fk_room_assignment_allocation` (`maKy`,`maThiSinh`,`maDiaDiemThi`);

--
-- Indexes for table `phieuphuckhao`
--
ALTER TABLE `phieuphuckhao`
  ADD PRIMARY KEY (`maPhieu`),
  ADD UNIQUE KEY `uq_appeal_candidate_subject_period` (`maKy`,`maThiSinh`,`mamonthi`),
  ADD UNIQUE KEY `uq_appeal_exam_paper` (`maBaiThi`),
  ADD KEY `idx_appeal_subject_status` (`mamonthi`,`trangThaiXuLy`),
  ADD KEY `fk_appeal_candidate` (`maThiSinh`),
  ADD KEY `idx_appeal_status` (`trangThaiXuLy`);

--
-- Indexes for table `phieuxacnhannhaphoc`
--
ALTER TABLE `phieuxacnhannhaphoc`
  ADD PRIMARY KEY (`maPhieu`),
  ADD UNIQUE KEY `uq_enrollment_result` (`maKetQua`),
  ADD UNIQUE KEY `uq_enrollment_period_candidate` (`maKy`,`maThiSinh`),
  ADD UNIQUE KEY `uq_enrollment_receipt` (`maBienNhan`),
  ADD KEY `fk_enrollment_school` (`matruong`),
  ADD KEY `idx_enrollment_candidate` (`maThiSinh`),
  ADD KEY `fk_enrollment_actor` (`maTaiKhoanThucHien`);

--
-- Indexes for table `phieuyeucaudieuchinhhoso`
--
ALTER TABLE `phieuyeucaudieuchinhhoso`
  ADD PRIMARY KEY (`maYeuCau`),
  ADD KEY `idx_adjustment_candidate_status` (`maThiSinh`,`trangthai`),
  ADD KEY `fk_adjustment_submitter` (`maTaiKhoanGui`),
  ADD KEY `fk_adjustment_reviewer` (`maTaiKhoanDuyet`);

--
-- Indexes for table `phongthi`
--
ALTER TABLE `phongthi`
  ADD PRIMARY KEY (`maPhongThi`),
  ADD UNIQUE KEY `uq_exam_room_site_code` (`maDiaDiemThi`,`maSoPhong`),
  ADD UNIQUE KEY `uq_exam_room_id_site` (`maPhongThi`,`maDiaDiemThi`);

--
-- Indexes for table `quyenhan`
--
ALTER TABLE `quyenhan`
  ADD PRIMARY KEY (`maQuyen`),
  ADD UNIQUE KEY `uq_permissions_code` (`maSoQuyen`);

--
-- Indexes for table `sobaodanhduthi`
--
ALTER TABLE `sobaodanhduthi`
  ADD PRIMARY KEY (`maKy`,`maThiSinh`),
  ADD UNIQUE KEY `uq_exam_number_period` (`maKy`,`soBaoDanh`),
  ADD UNIQUE KEY `uq_exam_sequence_period` (`maKy`,`soThuTu`),
  ADD KEY `fk_exam_number_candidate` (`maThiSinh`);

--
-- Indexes for table `sukiencongbo`
--
ALTER TABLE `sukiencongbo`
  ADD PRIMARY KEY (`maSuKien`),
  ADD UNIQUE KEY `uq_publication_period_type` (`maKy`,`loaiCongBo`),
  ADD KEY `fk_publication_user` (`maTaiKhoanCongBo`),
  ADD KEY `idx_publication_period_status` (`maKy`,`trangThai`);

--
-- Indexes for table `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`maTaiKhoan`),
  ADD UNIQUE KEY `uq_users_username` (`tentaikhoan`),
  ADD KEY `idx_users_role_active` (`vaitro`,`trangThai`);

--
-- Indexes for table `taikhoanthanhvienhoidong`
--
ALTER TABLE `taikhoanthanhvienhoidong`
  ADD PRIMARY KEY (`maThanhVien`),
  ADD UNIQUE KEY `uq_council_account_user` (`maTaiKhoan`);

--
-- Indexes for table `taikhoanvaitro`
--
ALTER TABLE `taikhoanvaitro`
  ADD PRIMARY KEY (`maTaiKhoan`,`maVaiTro`),
  ADD KEY `fk_user_roles_role` (`maVaiTro`);

--
-- Indexes for table `thanhvienhoidong`
--
ALTER TABLE `thanhvienhoidong`
  ADD PRIMARY KEY (`maThanhVien`),
  ADD UNIQUE KEY `uq_council_member` (`maHoiDong`,`maCanBo`),
  ADD KEY `idx_council_member_staff` (`maCanBo`);

--
-- Indexes for table `thisinh`
--
ALTER TABLE `thisinh`
  ADD PRIMARY KEY (`maThiSinh`),
  ADD UNIQUE KEY `uq_candidates_national_id` (`soDinhDanh_CCCD`),
  ADD UNIQUE KEY `uq_candidates_candidate_code` (`maHoSoThiSinh`),
  ADD UNIQUE KEY `uq_candidates_user_id` (`maTaiKhoan`),
  ADD KEY `idx_candidates_school` (`matruong`),
  ADD KEY `idx_candidates_status` (`trangthai`),
  ADD KEY `idx_candidate_school_name` (`matruong`,`hoTen`);

--
-- Indexes for table `thoigianphuckhao`
--
ALTER TABLE `thoigianphuckhao`
  ADD PRIMARY KEY (`maDotPhucKhao`),
  ADD UNIQUE KEY `uq_appeal_window_period` (`maKy`);

--
-- Indexes for table `thongbao`
--
ALTER TABLE `thongbao`
  ADD PRIMARY KEY (`maThongBao`),
  ADD KEY `idx_notifications_user` (`maTaiKhoan`,`ngayTao`);

--
-- Indexes for table `trangthaichamthi`
--
ALTER TABLE `trangthaichamthi`
  ADD PRIMARY KEY (`maKy`),
  ADD KEY `fk_grading_actor` (`nguoiDuyet`);

--
-- Indexes for table `trangthaitochucthi`
--
ALTER TABLE `trangthaitochucthi`
  ADD PRIMARY KEY (`maKy`),
  ADD KEY `fk_exam_org_actor` (`nguoiPhatHanh`);

--
-- Indexes for table `truong`
--
ALTER TABLE `truong`
  ADD PRIMARY KEY (`maTruong`),
  ADD UNIQUE KEY `uq_schools_code` (`maSoTruong`),
  ADD KEY `idx_schools_level` (`capHoc`),
  ADD KEY `idx_schools_area` (`khuVucTuyenSinh`),
  ADD KEY `idx_schools_active` (`trangThai`);

--
-- Indexes for table `vaitro`
--
ALTER TABLE `vaitro`
  ADD PRIMARY KEY (`maVaiTro`),
  ADD UNIQUE KEY `uq_roles_code` (`maSoVaiTro`);

--
-- Indexes for table `vaitroquyenhan`
--
ALTER TABLE `vaitroquyenhan`
  ADD PRIMARY KEY (`maVaiTro`,`maQuyen`),
  ADD KEY `fk_role_permissions_permission` (`maQuyen`);

--
-- Indexes for table `xetdiemuutien`
--
ALTER TABLE `xetdiemuutien`
  ADD PRIMARY KEY (`maKy`,`maThiSinh`),
  ADD KEY `candidate_id` (`maThiSinh`),
  ADD KEY `reviewed_by` (`nguoiDuyet`);

--
-- Indexes for table `xulydongdiem`
--
ALTER TABLE `xulydongdiem`
  ADD PRIMARY KEY (`maKy`,`maNhomDongDiem`),
  ADD KEY `resolved_by` (`nguoiXuLy`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `baithi`
--
ALTER TABLE `baithi`
  MODIFY `maBaiThi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2522;

--
-- AUTO_INCREMENT for table `bangphancongcoithi`
--
ALTER TABLE `bangphancongcoithi`
  MODIFY `maPhanCong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- AUTO_INCREMENT for table `canbogiaovien`
--
ALTER TABLE `canbogiaovien`
  MODIFY `maCanBo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=447;

--
-- AUTO_INCREMENT for table `chitieutuyensinh`
--
ALTER TABLE `chitieutuyensinh`
  MODIFY `maChiTieu` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=240;

--
-- AUTO_INCREMENT for table `diadiemthi`
--
ALTER TABLE `diadiemthi`
  MODIFY `maDiaDiemThi` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT for table `diembaithi`
--
ALTER TABLE `diembaithi`
  MODIFY `maDiem` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2402;

--
-- AUTO_INCREMENT for table `dongnhapdiem`
--
ALTER TABLE `dongnhapdiem`
  MODIFY `maDong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `dotnhapdiem`
--
ALTER TABLE `dotnhapdiem`
  MODIFY `maDotNhap` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `dotxettuyen`
--
ALTER TABLE `dotxettuyen`
  MODIFY `maDotXetTuyen` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `hoidong`
--
ALTER TABLE `hoidong`
  MODIFY `maHoiDong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=383;

--
-- AUTO_INCREMENT for table `ketquaphuckhao`
--
ALTER TABLE `ketquaphuckhao`
  MODIFY `maKetQuaPhucKhao` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT for table `ketquaxettuyensinh`
--
ALTER TABLE `ketquaxettuyensinh`
  MODIFY `maKetQua` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT for table `kytuyensinh`
--
ALTER TABLE `kytuyensinh`
  MODIFY `maKy` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=382;

--
-- AUTO_INCREMENT for table `lichsuphancongcoithi`
--
ALTER TABLE `lichsuphancongcoithi`
  MODIFY `maLichSu` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `monthi`
--
ALTER TABLE `monthi`
  MODIFY `mamonthi` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=409;

--
-- AUTO_INCREMENT for table `nguyenvong`
--
ALTER TABLE `nguyenvong`
  MODIFY `maNguyenVong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2458;

--
-- AUTO_INCREMENT for table `nhatkykytuyensinh`
--
ALTER TABLE `nhatkykytuyensinh`
  MODIFY `maSuKien` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `nhatkysuadiem`
--
ALTER TABLE `nhatkysuadiem`
  MODIFY `maNhatKy` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `nhomdoituonguutien`
--
ALTER TABLE `nhomdoituonguutien`
  MODIFY `maNhom` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `phanbodiadiemthi`
--
ALTER TABLE `phanbodiadiemthi`
  MODIFY `maPhanBo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=733;

--
-- AUTO_INCREMENT for table `phancongchamphuckhao`
--
ALTER TABLE `phancongchamphuckhao`
  MODIFY `maPhanCong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT for table `phancongchamthi`
--
ALTER TABLE `phancongchamthi`
  MODIFY `maPhanCong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `phanphongthi`
--
ALTER TABLE `phanphongthi`
  MODIFY `maPhanPhong` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=851;

--
-- AUTO_INCREMENT for table `phieuphuckhao`
--
ALTER TABLE `phieuphuckhao`
  MODIFY `maPhieu` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=250;

--
-- AUTO_INCREMENT for table `phieuxacnhannhaphoc`
--
ALTER TABLE `phieuxacnhannhaphoc`
  MODIFY `maPhieu` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `phieuyeucaudieuchinhhoso`
--
ALTER TABLE `phieuyeucaudieuchinhhoso`
  MODIFY `maYeuCau` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

--
-- AUTO_INCREMENT for table `phongthi`
--
ALTER TABLE `phongthi`
  MODIFY `maPhongThi` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=354;

--
-- AUTO_INCREMENT for table `quyenhan`
--
ALTER TABLE `quyenhan`
  MODIFY `maQuyen` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `sukiencongbo`
--
ALTER TABLE `sukiencongbo`
  MODIFY `maSuKien` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=177;

--
-- AUTO_INCREMENT for table `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `maTaiKhoan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2058;

--
-- AUTO_INCREMENT for table `thanhvienhoidong`
--
ALTER TABLE `thanhvienhoidong`
  MODIFY `maThanhVien` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=460;

--
-- AUTO_INCREMENT for table `thisinh`
--
ALTER TABLE `thisinh`
  MODIFY `maThiSinh` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1959;

--
-- AUTO_INCREMENT for table `thoigianphuckhao`
--
ALTER TABLE `thoigianphuckhao`
  MODIFY `maDotPhucKhao` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `thongbao`
--
ALTER TABLE `thongbao`
  MODIFY `maThongBao` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT for table `truong`
--
ALTER TABLE `truong`
  MODIFY `maTruong` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=296;

--
-- AUTO_INCREMENT for table `vaitro`
--
ALTER TABLE `vaitro`
  MODIFY `maVaiTro` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cauhinhkytuyensinh`
--
ALTER TABLE `cauhinhkytuyensinh`
  ADD CONSTRAINT `fk_period_config_actor` FOREIGN KEY (`nguoiCapNhat`) REFERENCES `taikhoan` (`maTaiKhoan`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_period_config_period` FOREIGN KEY (`maKy`) REFERENCES `kytuyensinh` (`maKy`) ON DELETE CASCADE;

--
-- Constraints for table `chitieutuyensinh`
--
ALTER TABLE `chitieutuyensinh`
  ADD CONSTRAINT `fk_quota_period` FOREIGN KEY (`maKy`) REFERENCES `kytuyensinh` (`maKy`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_quota_school` FOREIGN KEY (`maTruong`) REFERENCES `truong` (`maTruong`) ON UPDATE CASCADE;

--
-- Constraints for table `nhatkykytuyensinh`
--
ALTER TABLE `nhatkykytuyensinh`
  ADD CONSTRAINT `fk_period_event_period` FOREIGN KEY (`maKy`) REFERENCES `kytuyensinh` (`maKy`) ON DELETE CASCADE;

--
-- Constraints for table `phieuyeucaudieuchinhhoso`
--
ALTER TABLE `phieuyeucaudieuchinhhoso`
  ADD CONSTRAINT `fk_adjustment_candidate` FOREIGN KEY (`maThiSinh`) REFERENCES `thisinh` (`maThiSinh`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_adjustment_reviewer` FOREIGN KEY (`maTaiKhoanDuyet`) REFERENCES `taikhoan` (`maTaiKhoan`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_adjustment_submitter` FOREIGN KEY (`maTaiKhoanGui`) REFERENCES `taikhoan` (`maTaiKhoan`) ON UPDATE CASCADE;

--
-- Constraints for table `taikhoanthanhvienhoidong`
--
ALTER TABLE `taikhoanthanhvienhoidong`
  ADD CONSTRAINT `fk_council_account_member` FOREIGN KEY (`maThanhVien`) REFERENCES `thanhvienhoidong` (`maThanhVien`),
  ADD CONSTRAINT `fk_council_account_user` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`);

--
-- Constraints for table `xetdiemuutien`
--
ALTER TABLE `xetdiemuutien`
  ADD CONSTRAINT `xetdiemuutien_ibfk_1` FOREIGN KEY (`maKy`) REFERENCES `kytuyensinh` (`maKy`),
  ADD CONSTRAINT `xetdiemuutien_ibfk_2` FOREIGN KEY (`maThiSinh`) REFERENCES `thisinh` (`maThiSinh`),
  ADD CONSTRAINT `xetdiemuutien_ibfk_3` FOREIGN KEY (`nguoiDuyet`) REFERENCES `taikhoan` (`maTaiKhoan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
