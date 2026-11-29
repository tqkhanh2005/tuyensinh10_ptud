<?php
/**
 * FR/UC: FR cổng công khai — Thông tin tuyển sinh TP.HCM.
 * Vai trò: Khách và người dùng theo quyền.
 * Mô tả: Hiển thị phần nội dung về thông tin tuyển sinh tp.hcm.
 * Luồng: Mở cổng -> chọn thông tin -> xem dữ liệu hoặc trạng thái trống.
 * Dữ liệu: Dữ liệu TP.HCM và bản ghi đã công bố; không tự tạo dữ liệu khi trống.
 */
/**
 * Home View: Client-side Interactive Scripts
 */
?>
<script>
  let currentYoutubeUrl = "";

  function loadYoutube() {
    if (!currentYoutubeUrl) return;

    const container = document.getElementById('youtube-container');
    const placeholder = document.getElementById('youtube-placeholder');
    const iframe = document.getElementById('youtube-iframe');
    
    let embedUrl = currentYoutubeUrl;
    if (embedUrl.includes('watch?v=')) {
      embedUrl = embedUrl.replace('watch?v=', 'embed/');
    }
    if (!embedUrl.includes('autoplay=1')) {
      embedUrl += (embedUrl.includes('?') ? '&' : '?') + 'autoplay=1';
    }

    iframe.src = embedUrl;
    placeholder.classList.add('tw-hidden');
    container.classList.remove('tw-hidden');
  }

  function changeVideo(url, name) {
    currentYoutubeUrl = url;
    document.getElementById('video-title').innerText = name;

    const videoSection = document.getElementById('video-section');
    const container = document.getElementById('youtube-container');
    const placeholder = document.getElementById('youtube-placeholder');
    const iframe = document.getElementById('youtube-iframe');

    videoSection.classList.remove('tw-hidden');
    iframe.src = '';
    container.classList.add('tw-hidden');
    placeholder.classList.remove('tw-hidden');

    // Scroll to video section
    videoSection.scrollIntoView({ behavior: 'smooth' });
  }

  document.querySelectorAll('.js-change-video').forEach((button) => {
    button.addEventListener('click', () => {
      changeVideo(button.dataset.youtubeLink || '', button.dataset.schoolName || '');
    });
  });

  // Responsive Limits
  function getLimits() {
    const isDesktop = window.innerWidth >= 1024;
    return {
      quota: isDesktop ? 6 : 4,
      school: isDesktop ? 3 : 2
    };
  }

  // Search logic
  function setupSearch(inputId, itemClass, containerId, emptyStateId) {
    const input = document.getElementById(inputId);
    if (!input) return;
    const emptyEl = emptyStateId ? document.getElementById(emptyStateId) : null;

    input.addEventListener('input', function() {
      const limits = getLimits();
      const limit = containerId.includes('quota') ? limits.quota : limits.school;
      const filter = this.value.trim().toLowerCase();
      const items = document.querySelectorAll('#' + containerId + ' .' + itemClass);
      const containerEl = document.getElementById(containerId);
      const btnMore = containerEl ? containerEl.parentElement.querySelector('button[id^="btnMore"]') : null;
      
      if (!filter) {
        if (emptyEl) emptyEl.classList.toggle('tw-hidden', items.length > 0);
        // Restore initial limit if no filter
        items.forEach((item, idx) => {
          if (idx < limit) {
            item.classList.remove('hidden-item');
          } else {
            item.classList.add('hidden-item');
          }
        });
        if (btnMore) {
          btnMore.parentElement.style.display = items.length > limit ? 'flex' : 'none';
          btnMore.innerText = (containerId.includes('quota') ? 'Xem thêm chỉ tiêu' : 'Xem thêm cơ sở');
        }
      } else {
        // Searching ignores limit
        let visibleCount = 0;
        items.forEach(item => {
          const text = item.innerText.toLowerCase();
          if (text.includes(filter)) {
            item.classList.remove('hidden-item');
            visibleCount++;
          } else {
            item.classList.add('hidden-item');
          }
        });
        if (emptyEl) {
          if (visibleCount === 0) {
            emptyEl.classList.remove('tw-hidden');
          } else {
            emptyEl.classList.add('tw-hidden');
          }
        }
        if (btnMore) {
          btnMore.parentElement.style.display = 'none';
        }
      }
    });
  }

  setupSearch('quotaSearch', 'quota-item', 'quotaContainer', 'quotaEmptyState');
  setupSearch('schoolSearch', 'school-item', 'thptContainer', 'thptEmptyState');
  setupSearch('schoolSearch', 'school-item', 'thcsContainer', 'thcsEmptyState');

  // Show more logic with staggered animation
  function setupShowMore(btnId, containerId, itemClass) {
    const btn = document.getElementById(btnId);
    if (!btn) return;
    
    btn.addEventListener('click', function() {
      const limits = getLimits();
      const limit = containerId.includes('quota') ? limits.quota : limits.school;
      const items = Array.from(document.querySelectorAll('#' + containerId + ' .' + itemClass));
      const expanded = btn.dataset.expanded !== 'true';
      btn.dataset.expanded = String(expanded);
      
      if (expanded) {
        let delay = 0;
        items.forEach((item, idx) => {
          if (idx >= limit) {
            setTimeout(() => {
              item.classList.remove('hidden-item');
              item.classList.add('animate-fade-in');
              if (typeof initReveal === 'function') initReveal();
            }, delay);
            delay += 70;
          }
        });
      } else {
        items.forEach((item, idx) => {
          if (idx >= limit) {
            item.classList.add('hidden-item');
            item.classList.remove('animate-fade-in');
          }
        });
        document.getElementById(containerId).scrollIntoView({ behavior: 'smooth' });
      }
      
      btn.innerText = expanded ? 'Thu gọn' : (btnId.includes('Quotas') ? 'Xem thêm chỉ tiêu' : 'Xem thêm cơ sở');
    });
  }

  setupShowMore('btnMoreQuotas', 'quotaContainer', 'quota-item');
  setupShowMore('btnMoreThpt', 'thptContainer', 'school-item');
  setupShowMore('btnMoreThcs', 'thcsContainer', 'school-item');

  function applyInitialLimits() {
    const limits = getLimits();
    
    document.querySelectorAll('.quota-item').forEach((item, idx) => {
      if (idx >= limits.quota) item.classList.add('hidden-item');
      else item.classList.remove('hidden-item');
    });
    
    ['thptContainer', 'thcsContainer'].forEach(contId => {
       const items = document.querySelectorAll('#' + contId + ' .school-item');
       items.forEach((item, idx) => {
          if (idx >= limits.school) item.classList.add('hidden-item');
          else item.classList.remove('hidden-item');
       });
    });
    [['btnMoreQuotas', 'quotaContainer', '.quota-item', limits.quota],
     ['btnMoreThpt', 'thptContainer', '.school-item', limits.school],
     ['btnMoreThcs', 'thcsContainer', '.school-item', limits.school]].forEach(([buttonId, containerId, selector, limit]) => {
      const button = document.getElementById(buttonId);
      if (!button) return;
      const count = document.querySelectorAll('#' + containerId + ' ' + selector).length;
      button.parentElement.style.display = count > limit ? 'flex' : 'none';
      button.dataset.expanded = 'false';
      button.innerText = buttonId === 'btnMoreQuotas' ? 'Xem thêm chỉ tiêu' : 'Xem thêm cơ sở';
    });
    ['quotaSearch', 'schoolSearch'].forEach(id => {
      const input = document.getElementById(id);
      if (input?.value.trim()) input.dispatchEvent(new Event('input'));
    });
  }

  // Initialize limits
  applyInitialLimits();
  window.addEventListener('resize', applyInitialLimits);

  // Custom Tab switching for Network
  document.querySelectorAll('#schoolTabs button').forEach(button => {
    button.addEventListener('click', function() {
      this.blur();
      document.querySelectorAll('#schoolTabs button').forEach(btn => {
        btn.classList.remove('active', 'tw-text-primary', 'tw-border-b-4', 'tw-border-primary');
        btn.classList.add('tw-text-on-surface-variant', 'tw-font-medium');
      });
      this.classList.add('active', 'tw-text-primary', 'tw-border-b-4', 'tw-border-primary');
      this.classList.remove('tw-text-on-surface-variant', 'tw-font-medium');
      this.classList.add('tw-font-bold');
      
      // Toggle tab content visibility
      const targetId = this.getAttribute('data-target');
      document.querySelectorAll('#schoolTabsContent .tab-pane').forEach(pane => {
        pane.classList.remove('show', 'active');
      });
      document.getElementById(targetId).classList.add('show', 'active');
      
      document.getElementById('schoolSearch').value = '';
      const emptyThpt = document.getElementById('thptEmptyState');
      const emptyThcs = document.getElementById('thcsEmptyState');
      if (emptyThpt) emptyThpt.classList.add('tw-hidden');
      if (emptyThcs) emptyThcs.classList.add('tw-hidden');
      const limits = getLimits();
      document.querySelectorAll('.school-item').forEach((item) => {
         const parentId = item.parentElement.id;
         const itemsInThisContainer = document.querySelectorAll('#' + parentId + ' .school-item');
         const itemIdx = Array.from(itemsInThisContainer).indexOf(item);
         if (itemIdx < limits.school) item.classList.remove('hidden-item');
         else item.classList.add('hidden-item');
      });
      
      const btnThpt = document.getElementById('btnMoreThpt');
      const btnThcs = document.getElementById('btnMoreThcs');
      if (btnThpt) btnThpt.innerText = 'Xem thêm cơ sở';
      if (btnThcs) btnThcs.innerText = 'Xem thêm cơ sở';
    });
  });
  
  const videoTitleEl = document.getElementById('video-title');
  if (videoTitleEl) {
    videoTitleEl.innerText = "Giới thiệu trường học";
  }

  // Scroll reveal initialization
  const observerOptions = { threshold: 0.1, rootMargin: '0px 0px -50px 0px' };
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('reveal-visible');
        observer.unobserve(entry.target);
      }
    });
  }, observerOptions);
  
  function initReveal() {
    document.querySelectorAll('.reveal').forEach(el => observer.observe(el));
  }
  
  // Initialize on load
  initReveal();
  
  // Re-initialize when "Show More" is clicked or tabs changed
  document.querySelectorAll('button[id^="btnMore"], #schoolTabs button').forEach(btn => {
     btn.addEventListener('click', () => {
        setTimeout(initReveal, 100);
     });
  });
</script>
