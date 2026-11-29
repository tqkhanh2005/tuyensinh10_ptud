<?php
/**
 * FR/UC: FR cổng công khai — Thông tin tuyển sinh TP.HCM.
 * Vai trò: Khách và người dùng theo quyền.
 * Mô tả: Hiển thị phần nội dung về thông tin tuyển sinh tp.hcm.
 * Luồng: Mở cổng -> chọn thông tin -> xem dữ liệu hoặc trạng thái trống.
 * Dữ liệu: Dữ liệu TP.HCM và bản ghi đã công bố; không tự tạo dữ liệu khi trống.
 */
/**
 * Home View: Tra Cứu Kết Quả Section
 */
?>
<!-- Tra Cứu Kết Quả Section -->
<section id="tra-cuu" class="tw-py-20 tw-px-6 md:tw-px-8 tw-max-w-6xl tw-mx-auto">
  <div class="tw-bg-gradient-to-br tw-from-blue-900 tw-via-blue-800 tw-to-primary tw-text-white tw-rounded-3xl tw-p-8 md:tw-p-14 tw-shadow-xl tw-relative tw-overflow-hidden">
    <div class="tw-absolute tw-right-0 tw-bottom-0 tw-opacity-10 tw-pointer-events-none tw-translate-x-12 tw-translate-y-12">
      <span class="material-symbols-outlined" style="font-size: 260px;">school</span>
    </div>

    <div class="tw-relative tw-z-10 tw-text-center tw-max-w-2xl tw-mx-auto">
      <div class="tw-inline-flex tw-items-center tw-justify-center tw-w-16 tw-h-16 tw-rounded-2xl tw-bg-white/15 tw-backdrop-blur-sm tw-mb-5 tw-shadow-inner">
        <span class="material-symbols-outlined tw-text-3xl tw-text-amber-300">search</span>
      </div>
      <h2 class="tw-text-3xl md:tw-text-4xl tw-font-headline tw-font-extrabold tw-mb-4 tw-tracking-tight">
        Tra cứu Kết quả Tuyển sinh
      </h2>
      <p class="tw-text-blue-100 tw-text-sm md:tw-text-base tw-mb-8 tw-leading-relaxed">
        Hệ thống tra cứu điểm thi và kết quả xét tuyển vào lớp 10 THPT tại TP.HCM.
      </p>

      <div class="tw-flex tw-flex-col sm:tw-flex-row tw-justify-center tw-items-center tw-gap-4">
        <a href="<?= url('/ket-qua.php') ?>" class="tw-w-full sm:tw-w-auto tw-bg-amber-600 hover:tw-bg-amber-500 tw-text-white tw-px-8 tw-py-4 tw-rounded-xl tw-font-bold tw-text-base tw-shadow-lg hover:tw-shadow-xl tw-transition-all tw-no-underline tw-inline-flex tw-items-center tw-justify-center tw-gap-2">
          <span>Tra cứu điểm & trúng tuyển</span>
          <span class="material-symbols-outlined tw-text-lg">arrow_forward</span>
        </a>
        <a href="#guides" class="tw-w-full sm:tw-w-auto tw-bg-white/10 hover:tw-bg-white/20 tw-text-white tw-border tw-border-white/30 tw-px-7 tw-py-4 tw-rounded-xl tw-font-bold tw-text-base tw-transition-all tw-no-underline tw-inline-flex tw-items-center tw-justify-center">
          Hướng dẫn quy trình
        </a>
      </div>
    </div>
  </div>
</section>
