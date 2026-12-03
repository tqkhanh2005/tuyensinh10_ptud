<?php
/**
 * FR/UC: UC31 — Thêm thí sinh.
 * Vai trò: candidate.create.
 * Mô tả: Phục vụ thao tác thêm thí sinh.
 * Luồng: Chọn hồ sơ -> kiểm tra thông tin -> lưu hoặc hiển thị.
 * Dữ liệu: candidates, users, schools.
 */

declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);


require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/services/candidate_service.php';

require_permission('candidate.create');

$errors = [];
$data = $_POST;
$middleSchools = middle_schools_active_list();
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    require_csrf();
    [$data, $errors] = candidate_validate($_POST);
    $errors += candidate_require_complete($data);
    if ($data['middle_school_id'] > 0 && !in_array($data['middle_school_id'], array_map('intval', array_column($middleSchools, 'id')), true)) {
        $errors['middle_school_id'] = 'Vui lòng chọn một trường THCS đang hoạt động trong danh sách.';
    }
    if (!$errors && candidate_duplicate($data['national_id'])) {
        $errors['national_id'] = 'Thí sinh đã tồn tại trong hệ thống.';
    }
    if (!$errors) {
        try {
            candidate_create($data);
            header('Location: ' . url('/thi-sinh/index.php?created=1'));
            exit;
        } catch (Throwable $e) {
            error_log('Candidate create error: ' . $e->getMessage());
            if ($e instanceof InvalidArgumentException) {
                $errors['general'] = $e->getMessage();
            } elseif (in_array($e->getMessage(), ['Thí sinh/Học sinh đã tồn tại trong hệ thống.', 'Tên tài khoản thí sinh đã tồn tại trong hệ thống.'], true)) {
                $errors['national_id'] = $e->getMessage();
            } else {
                $errors['general'] = 'Không thể lưu dữ liệu. Vui lòng thử lại hoặc liên hệ quản trị để kiểm tra nhật ký lỗi.';
            }
        }
    }
}

require_once __DIR__ . '/../includes/layout/admin_layout.php';

$pageTitle = 'Thêm thí sinh';
$activePage = 'candidates';

admin_layout_start('Thêm thí sinh', 'candidates', ['Quản lý thí sinh' => url('/thi-sinh/index.php'), 'Thêm thí sinh' => '']);
?>
  <div class="row justify-content-center">
    <div class="col-xl-9">
      <div class="d-flex justify-content-between align-items-center gap-3 mb-4">
        <div>
          <h1 class="h3 fw-bold mb-1">Thêm thí sinh/học sinh</h1>
          <p class="text-muted mb-0">Nhập thông tin hồ sơ mới vào hệ thống.</p>
        </div>
        <a class="btn btn-outline-secondary" href="<?= e(url('/thi-sinh/index.php')) ?>">Quay lại</a>
      </div>
      <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-4 p-lg-5">
          <?php if (isset($errors['general'])): ?>
            <div class="alert alert-danger"><?= e($errors['general']) ?></div>
          <?php endif; ?>
          <?php if ($errors && !isset($errors['general'])): ?>
            <div class="alert alert-danger">Vui lòng kiểm tra lại các thông tin chưa hợp lệ.</div>
          <?php endif; ?>
          <form method="post">
            <?= csrf_field() ?>
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label fw-semibold" for="national_id">CCCD/CMND</label>
                <input class="form-control <?= isset($errors['national_id']) ? 'is-invalid' : '' ?>" id="national_id" name="national_id" required value="<?= e($data['national_id'] ?? '') ?>">
                <?php if (isset($errors['national_id'])): ?><div class="invalid-feedback"><?= e($errors['national_id']) ?></div><?php endif; ?>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-semibold" for="full_name">Họ và tên</label>
                <input class="form-control <?= isset($errors['full_name']) ? 'is-invalid' : '' ?>" id="full_name" name="full_name" required value="<?= e($data['full_name'] ?? '') ?>">
                <?php if (isset($errors['full_name'])): ?><div class="invalid-feedback"><?= e($errors['full_name']) ?></div><?php endif; ?>
              </div>
              <div class="col-md-4">
                <label class="form-label fw-semibold" for="date_of_birth">Ngày sinh</label>
                <input class="form-control <?= isset($errors['date_of_birth']) ? 'is-invalid' : '' ?>" id="date_of_birth" type="date" name="date_of_birth" value="<?= e($data['date_of_birth'] ?? '') ?>">
                <?php if (isset($errors['date_of_birth'])): ?><div class="invalid-feedback"><?= e($errors['date_of_birth']) ?></div><?php endif; ?>
              </div>
              <div class="col-md-4">
                <label class="form-label fw-semibold" for="gender">Giới tính</label>
                <select class="form-select <?= isset($errors['gender']) ? 'is-invalid' : '' ?>" id="gender" name="gender" required>
                  <option value="">Chọn giới tính</option>
                  <?php foreach (['Nam', 'Nữ'] as $genderOption): ?>
                    <option value="<?= e($genderOption) ?>" <?= ($data['gender'] ?? '') === $genderOption ? 'selected' : '' ?>><?= e($genderOption) ?></option>
                  <?php endforeach; ?>
                </select>
                <?php if (isset($errors['gender'])): ?><div class="invalid-feedback"><?= e($errors['gender']) ?></div><?php endif; ?>
              </div>
              <div class="col-md-4">
                <label class="form-label fw-semibold" for="middle_school_id">Trường THCS</label>
                <select class="form-select <?= isset($errors['middle_school_id']) ? 'is-invalid' : '' ?>" id="middle_school_id" name="middle_school_id">
                  <option value="0">Chưa chọn trường</option>
                  <?php foreach ($middleSchools as $school): ?>
                    <option value="<?=(int)$school['id']?>" <?=(int)($data['middle_school_id'] ?? 0)===(int)$school['id']?'selected':''?>><?=e($school['school_code'].' — '.$school['name'])?></option>
                  <?php endforeach; ?>
                </select>
                <?php if(isset($errors['middle_school_id'])):?><div class="invalid-feedback"><?=e($errors['middle_school_id'])?></div><?php endif;?>
                <?php if(!$middleSchools):?><div class="form-text">Chưa có trường THCS đang hoạt động. Bạn có thể bổ sung trường tại Quản lý trường học.</div><?php endif;?>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-semibold" for="phone">Điện thoại</label>
                <input class="form-control <?= isset($errors['phone']) ? 'is-invalid' : '' ?>" id="phone" name="phone" value="<?= e($data['phone'] ?? '') ?>">
                <?php if (isset($errors['phone'])): ?><div class="invalid-feedback"><?= e($errors['phone']) ?></div><?php endif; ?>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-semibold" for="email">Email</label>
                <input class="form-control <?= isset($errors['email']) ? 'is-invalid' : '' ?>" id="email" type="email" name="email" value="<?= e($data['email'] ?? '') ?>">
                <?php if (isset($errors['email'])): ?><div class="invalid-feedback"><?= e($errors['email']) ?></div><?php endif; ?>
              </div>
              <div class="col-12">
                <label class="form-label fw-semibold" for="address">Địa chỉ</label>
                <input class="form-control" id="address" name="address" value="<?= e($data['address'] ?? '') ?>">
              </div>
              <div class="col-md-6">
                <label class="form-label fw-semibold" for="eligible">Đủ điều kiện dự thi</label>
                <select class="form-select" id="eligible" name="eligible">
                  <option value="1" <?= (int) ($data['eligible'] ?? 1) === 1 ? 'selected' : '' ?>>Có</option>
                  <option value="0" <?= (int) ($data['eligible'] ?? 1) === 0 ? 'selected' : '' ?>>Không</option>
                </select>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-semibold" for="status">Trạng thái</label>
                <select class="form-select" id="status" name="status">
                  <option value="active" <?= ($data['status'] ?? 'active') === 'active' ? 'selected' : '' ?>>Hoạt động</option>
                  <option value="inactive" <?= ($data['status'] ?? '') === 'inactive' ? 'selected' : '' ?>>Không hoạt động</option>
                </select>
              </div>
            </div>
            <div class="d-flex gap-2 mt-4">
              <button class="btn btn-primary px-4 fw-medium" type="submit">Lưu thông tin</button>
              <a class="btn btn-outline-secondary px-4" href="<?= e(url('/thi-sinh/index.php')) ?>">Hủy</a>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
<?php
admin_layout_end();
