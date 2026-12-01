<?php
/**
 * FR/UC: FR giao diện dùng chung — Hiển thị bố cục và điều hướng.
 * Vai trò: Người xem trang theo quyền đã kiểm tra.
 * Mô tả: Cung cấp phần dùng chung cho hiển thị bố cục và điều hướng.
 * Luồng: Nhận trang và quyền -> dựng điều hướng -> hiển thị nội dung.
 * Dữ liệu: Dữ liệu do trang truyền vào; quyền từ tài khoản.
 */
/**
 * Global JavaScript Libraries & Setup
 */
?>
<script src="<?= asset('vendor/jquery/jquery.min.js') ?>"></script>
<script src="<?= asset('vendor/bootstrap/bootstrap.bundle.min.js') ?>"></script>
<script>
  // Handle 401 Unauthorized globally for all AJAX requests
  $(document).ajaxError(function(event, jqxhr, settings, thrownError) {
    if (jqxhr.status === 401) {
      window.location.href = '<?= url('/tai-khoan/login') ?>';
    }
  });

  let _globalConfirmCallback = null;
  /**
   * Hiển thị hộp thoại xác nhận chuyên nghiệp (Async Callback)
   */
  window.showConfirm = function(title, message, btnText, btnClass, callback) {
    $('#globalConfirmTitle').text(title || 'Xác nhận');
    $('#globalConfirmMessage').html(message || 'Bạn có chắc chắn thực hiện hành động này?');

    const $btn = $('#globalConfirmBtn');
    $btn.text(btnText || 'Đồng ý');
    $btn.removeClass().addClass('btn px-4 ' + (btnClass || 'btn-primary'));

    _globalConfirmCallback = callback;
    const modal = new bootstrap.Modal(document.getElementById('globalConfirmModal'));
    modal.show();
  };

  $(document).ready(function() {
    $('#globalConfirmBtn').on('click', function() {
      const modal = bootstrap.Modal.getInstance(document.getElementById('globalConfirmModal'));
      if (modal) modal.hide();
      if (typeof _globalConfirmCallback === 'function') {
        _globalConfirmCallback();
      }
    });
  });
</script>
