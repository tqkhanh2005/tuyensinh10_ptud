const { execFileSync } = require('node:child_process');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const php = process.argv[2] || 'php';
const markup = execFileSync(php, ['tests/grading_pages_runtime.php', 'render', '/hoi-dong/create_grading.php', 'with-subjects'], { encoding: 'utf8' });
const scripts = [...markup.matchAll(/<script\b[^>]*>([\s\S]*?)<\/script>/gi)].map(m => m[1]).filter(s => s.trim());
for (const script of scripts) new vm.Script(script);
const script = scripts.find(s => s.includes('const initialMembers='));
assert.ok(script, 'Council form script exists');
let subjects = [{ type: 'checkbox', value: '1', checked: true }, { type: 'checkbox', value: '2', checked: true }];
const templateLinks = [{dataset:{format:'xlsx'}},{dataset:{format:'csv'}}];
const controls = {
  members: { appendChild() {} },
  council_type: { value: 'grading' },
  site_wrap: { style: {} },
  subject_wrap: { style: {} },
  create_council: {},
  add_member: {},
  single_subject: {disabled:true,value:''},
  multiple_subjects: {}
};
const context = vm.createContext({ document: {
  getElementById: id => controls[id],
  querySelector: () => subjects[0] || null,
  querySelectorAll: selector => selector === '.council-subject' ? subjects : selector === '.council-template' ? templateLinks : [],
  createElement: () => ({ innerHTML: '', querySelector: () => ({}), remove() {} })
} });
vm.runInContext(script, context);
assert.ok(subjects.every(s => s.type === 'checkbox' && s.checked && !s.disabled));
controls.council_type.value = 'appeal';
context.sync();
assert.ok(subjects.every(s => s.disabled));
assert.equal(controls.single_subject.disabled, false);
assert.equal(controls.single_subject.required, true);
assert.equal(controls.single_subject.hidden, false);
assert.equal(controls.single_subject.value, '1');
assert.equal(controls.multiple_subjects.hidden, true);
assert.ok(templateLinks.every(link => link.href.includes('type=appeal')));
controls.council_type.value = 'invigilation';
context.sync();
assert.ok(subjects.every(s => s.disabled));
assert.equal(controls.subject_wrap.style.display, 'none');
assert.equal(controls.single_subject.disabled, true);
controls.council_type.value = 'grading';
context.sync();
assert.ok(subjects.every(s => !s.disabled && s.checked));
assert.equal(controls.single_subject.disabled, true);
assert.equal(controls.multiple_subjects.hidden, false);
subjects = [];
controls.council_type.value = 'grading';
context.sync();
assert.equal(controls.create_council.disabled, true);
assert.equal(context.html('<img>"'), '&lt;img&gt;&quot;');
console.log('Council scripts parse; multiple/single subject selection, empty state and escaping checks passed.');
