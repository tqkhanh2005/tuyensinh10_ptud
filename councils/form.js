(() => {
  const form = document.getElementById('council-form');
  const box = document.getElementById('members');
  const type = document.getElementById('council_type');
  const staff = JSON.parse(document.getElementById('council-staff').textContent);
  const saved = JSON.parse(document.getElementById('council-members').textContent);
  let dirty = saved.length > 0, submitting = false, counter = 0;
  const roles = ['ra đề', 'phản biện', 'thẩm định'];
  function field(parent, label, element) {
    const col = document.createElement('div'); col.className = 'col-md-3';
    const title = document.createElement('label'); title.className = 'form-label'; title.textContent = label;
    element.id = `council-field-${counter++}`; title.htmlFor = element.id;
    element.className = element.tagName === 'SELECT' ? 'form-select' : 'form-control';
    col.append(title, element); parent.append(col); return element;
  }
  function addMember(data = {}) {
    const row = document.createElement('div'); row.className = 'member-row';
    const person = document.createElement('select'); person.name = 'staff_id[]'; person.required = true;
    field(row, 'Cán bộ', person);
    person.dataset.savedId = String(data.staff_id || '');
    row.syncPerson = () => {
      const before = person.value || person.dataset.savedId || '';
      person.dataset.savedId = '';
      const question = type.value === 'question';
      const subjectCode = selectedTeachingSubject();
      const choices = staff.filter(s => s.active === 1 && (!question || (subjectCode && s.teaching_subject_code === subjectCode)));
      person.replaceChildren(new Option(question && !subjectCode ? '-- Chọn môn thi trước --' : (choices.length ? '-- Chọn cán bộ --' : 'Chưa có giáo viên phù hợp'), ''));
      choices.forEach(s => person.add(new Option(s.name, String(s.id))));
      person.value = choices.some(s => String(s.id) === before) ? before : '';
      person.disabled = question && (!subjectCode || choices.length === 0);
      const removed = Boolean(before && !person.value);
      if (removed) person.dataset.cleared = '1';
      return removed;
    };
    const roleBox = document.createElement('div'); roleBox.className = 'col-md-3';
    const label = document.createElement('label'); label.className = 'form-label'; label.textContent = 'Vai trò';
    const text = document.createElement('input'); text.className = 'form-control'; text.maxLength = 100; text.value = data.role_name || '';
    text.id = `council-field-${counter++}`;
    const choice = document.createElement('select'); choice.className = 'form-select'; choice.id = `council-field-${counter++}`;
    choice.add(new Option('-- Chọn vai trò --', '')); roles.forEach(r => choice.add(new Option(r, r)));
    const normalized = (data.role_name || '').trim().toLocaleLowerCase('vi');
    if (normalized && !roles.includes(normalized)) choice.add(new Option(`Vai trò không hợp lệ: ${data.role_name}`, normalized));
    choice.value = normalized;
    roleBox.append(label, text, choice); row.append(roleBox);
    const task = document.createElement('input'); task.name = 'task_name[]'; task.maxLength = 255; task.value = data.task_name || ''; field(row, 'Nhiệm vụ', task);
    const remove = document.createElement('button'); remove.type = 'button'; remove.className = 'btn btn-outline-danger'; remove.textContent = 'Xóa dòng';
    const actions = document.createElement('div'); actions.className = 'member-actions'; actions.append(remove); row.append(actions);
    remove.addEventListener('click', () => { if (box.children.length === 1) { alert('Cần giữ ít nhất một thành viên.'); return; } row.remove(); dirty = true; });
    row.syncRole = () => {
      const question = type.value === 'question';
      text.hidden = question; text.disabled = question; text.name = question ? '' : 'role_name[]';
      choice.hidden = !question; choice.disabled = !question; choice.required = question; choice.name = question ? 'role_name[]' : '';
      label.htmlFor = question ? choice.id : text.id;
    };
    box.append(row); row.syncRole(); row.syncPerson();
    if (!person.disabled) person.focus();
  }
  function selectedTeachingSubject() {
    const select = form.querySelector('[name="exam_subject_ids[]"]');
    return select.selectedOptions[0]?.dataset.subjectCode || '';
  }
  function syncPeople() {
    let cleared = false;
    [...box.children].forEach(row => {
      const removed = row.syncPerson();
      const person = row.querySelector('[name="staff_id[]"]');
      if (removed || person.dataset.cleared === '1') cleared = true;
      person.dataset.cleared = '';
    });
    const question = type.value === 'question', subject = selectedTeachingSubject();
    const eligible = staff.filter(s => s.active === 1 && s.teaching_subject_code === subject);
    const notice = document.getElementById('council-subject-notice');
    notice.hidden = !question && !cleared;
    notice.textContent = (cleared ? 'Đã bỏ chọn giáo viên không còn phù hợp. Vui lòng chọn lại. ' : '') +
      (question ? (!subject ? 'Chọn môn thi phụ trách trước khi chọn thành viên hội đồng ra đề.' :
        (eligible.length ? `Có ${eligible.length} giáo viên đang hoạt động dạy đúng môn. Giáo viên chưa cập nhật môn không xuất hiện trong danh sách.` : 'Chưa có giáo viên đang hoạt động dạy môn này. Hãy cập nhật Môn giảng dạy trong Quản lý giáo viên, rồi tải lại trang.')) : '');
    const subjects = form.querySelector('[name="exam_subject_ids[]"]');
    form.querySelector('button[type="submit"]').disabled = (type.value !== 'invigilation' && subjects.dataset.hasSubjects === '0') || (question && (!subject || !eligible.length));
  }
  function sync() {
    const invigilation = type.value === 'invigilation';
    document.getElementById('site_wrap').hidden = !invigilation;
    document.getElementById('subject_wrap').hidden = invigilation;
    const site = form.querySelector('[name="exam_site_id"]'); site.disabled = !invigilation; site.required = invigilation;
    const subjects = form.querySelector('[name="exam_subject_ids[]"]'); const hasSubjects = subjects.dataset.hasSubjects !== '0';
    subjects.disabled = invigilation || !hasSubjects; subjects.required = !invigilation && hasSubjects;
    form.querySelector('button[type="submit"]').disabled = !invigilation && !hasSubjects;
    const multiple = type.value === 'grading';
    if (!multiple && subjects.selectedOptions.length > 1) subjects.value = '';
    subjects.multiple = multiple; subjects.size = multiple ? 4 : 1;
    [...box.children].forEach(row => row.syncRole());
    syncPeople();
  }
  (saved.length ? saved : [{}]).forEach(addMember); sync();
  document.getElementById('add_member').addEventListener('click', () => { addMember(); dirty = true; });
  type.addEventListener('change', sync);
  form.querySelector('[name="exam_subject_ids[]"]').addEventListener('change', syncPeople);
  form.addEventListener('input', () => { dirty = true; });
  form.addEventListener('change', () => { dirty = true; });
  form.addEventListener('submit', event => {
    if (submitting) { event.preventDefault(); return; }
    const people = [...box.querySelectorAll('[name="staff_id[]"]')].map(input => input.value);
    if (new Set(people).size !== people.length) { event.preventDefault(); alert('Không được trùng thành viên trong cùng hội đồng.'); return; }
    submitting = true;
  });
  window.addEventListener('beforeunload', event => { if (dirty && !submitting) { event.preventDefault(); event.returnValue = ''; } });
})();
