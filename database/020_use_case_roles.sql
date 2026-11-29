-- 020: ma trận tám actor; chọn CSDL đích trước khi chạy. MariaDB/XAMPP.
-- Không xóa tài khoản, hồ sơ, hội đồng hay kết quả. Snapshot giữ phân quyền cũ để đối chiếu.
CREATE TABLE IF NOT EXISTS rbac_020_role_permissions_backup AS SELECT * FROM role_permissions;
CREATE TABLE IF NOT EXISTS rbac_020_user_roles_backup AS SELECT * FROM user_roles;
ALTER TABLE users ADD COLUMN IF NOT EXISTS must_change_password TINYINT(1) NOT NULL DEFAULT 0;
CREATE TABLE IF NOT EXISTS council_member_accounts (
 council_member_id BIGINT UNSIGNED NOT NULL,
 user_id BIGINT UNSIGNED NOT NULL,
 role_code VARCHAR(100) NOT NULL,
 PRIMARY KEY (council_member_id),
 UNIQUE KEY uq_council_account_user (user_id),
 CONSTRAINT fk_council_account_member FOREIGN KEY (council_member_id) REFERENCES council_members(id) ON DELETE RESTRICT,
 CONSTRAINT fk_council_account_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
START TRANSACTION;
INSERT INTO roles(code,name,active) VALUES ('so_gdtd','Sở GD&ĐT',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('teacher_thcs','Cán bộ tuyển sinh THCS',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('teacher_thpt','Cán bộ tuyển sinh THPT',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('candidate','Học sinh',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('council_chair','Chủ tịch Hội đồng coi thi',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('paper_officer','Cán bộ nhập phách',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('score_officer','Cán bộ nhập điểm',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO roles(code,name,active) VALUES ('appeal_officer','Hội đồng chấm thi phúc khảo',1) ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO permissions(code,name) VALUES ('quota.manage','Đặt chỉ tiêu tuyển sinh') ON DUPLICATE KEY UPDATE name=VALUES(name);
INSERT INTO permissions(code,name) VALUES ('room.assign','Sắp xếp thí sinh vào phòng thi') ON DUPLICATE KEY UPDATE name=VALUES(name);
DELETE rp FROM role_permissions rp JOIN roles r ON r.id=rp.role_id WHERE r.code IN ('so_gdtd','teacher_thcs','teacher_thpt','candidate','council_chair','paper_officer','score_officer','appeal_officer');
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='staff.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='staff.create';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='staff.update';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='staff.delete';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='school.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='quota.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='council.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='exam.allocate';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='publication.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='so_gdtd' AND p.code='statistics.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='staff.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='staff.create';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='staff.update';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='staff.delete';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='candidate.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='candidate.create';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='candidate.update';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='candidate.delete';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thcs' AND p.code='adjustment.review';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thpt' AND p.code='staff.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thpt' AND p.code='staff.create';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thpt' AND p.code='staff.update';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thpt' AND p.code='staff.delete';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='teacher_thpt' AND p.code='admitted.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='aspiration.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='exam_card.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='results.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='admission.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='quota.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='adjustment.submit';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='appeal.view';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='appeal.submit';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='candidate' AND p.code='enrollment.confirm';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='council_chair' AND p.code='room.assign';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='council_chair' AND p.code='invigilation.assign';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='paper_officer' AND p.code='paper.manage';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='score_officer' AND p.code='score.enter';
INSERT INTO role_permissions(role_id,permission_id) SELECT r.id,p.id FROM roles r CROSS JOIN permissions p WHERE r.code='appeal_officer' AND p.code='appeal.manage';
-- Chuyển teacher cũ chỉ khi liên kết trường xác định duy nhất; không suy đoán tài khoản thiếu trường.
INSERT IGNORE INTO user_roles(user_id,role_id)
SELECT old.user_id,target.id FROM user_roles old JOIN roles old_role ON old_role.id=old.role_id AND old_role.code='teacher'
JOIN staff st ON st.user_id=old.user_id JOIN schools sc ON sc.id=st.school_id
JOIN roles target ON target.code=IF(sc.level='THCS','teacher_thcs','teacher_thpt')
WHERE sc.level IN ('THCS','THPT') AND (SELECT COUNT(*) FROM staff s2 WHERE s2.user_id=old.user_id)=1
AND (SELECT COUNT(*) FROM rbac_020_user_roles_backup b WHERE b.user_id=old.user_id)=1;
DELETE ur FROM user_roles ur JOIN roles r ON r.id=ur.role_id AND r.code='teacher'
WHERE EXISTS(SELECT 1 FROM (SELECT x.user_id FROM user_roles x JOIN roles xr ON xr.id=x.role_id WHERE xr.code IN ('teacher_thcs','teacher_thpt')) converted WHERE converted.user_id=ur.user_id);
COMMIT;
-- admin/teacher không ánh xạ được và tài khoản nhiều actor giữ nguyên dữ liệu nhưng bị ứng dụng từ chối.
-- Hội đồng cũ giữ nguyên; không đoán role từ role_name tự do và không tự sinh mật khẩu hàng loạt.
