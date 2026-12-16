/**
 * Regenerates src/legal/privacy-policy.html and src/legal/terms.html from the
 * app's legal text (frontend/lib/data/terms_content.dart), so the website and
 * the app always show the same documents.
 *
 *   node src/scripts/generateLegalHtml.js
 */
const fs = require('fs');
const path = require('path');

const DART = path.join(__dirname, '..', '..', '..', 'frontend', 'lib', 'data', 'terms_content.dart');
const OUT = path.join(__dirname, '..', 'legal');
const src = fs.readFileSync(DART, 'utf8');

// Value of a Dart string expression: adjacent '...' / "..." literals.
function dartStrings(expr) {
  let out = '';
  for (const m of expr.matchAll(/'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)"/g)) {
    out += (m[1] ?? m[2]).replace(/\\n/g, '\n').replace(/\\(['"\\$])/g, '$1');
  }
  return out;
}
function constString(name) {
  const m = src.match(new RegExp(`const String ${name} =([\\s\\S]*?);\\n`));
  if (!m) throw new Error(`${name} not found`);
  return dartStrings(m[1]);
}
function sections(name) {
  const start = src.indexOf(`const List<LegalSection> ${name} = [`);
  const end = src.indexOf('\n];', start);
  const block = src.slice(start, end);
  const list = [];
  const re = /LegalSection\((?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)"), '''\n?([\s\S]*?)'''\)/g;
  for (const m of block.matchAll(re)) list.push({ heading: (m[1] ?? m[2]).replace(/\\'/g, "'"), body: m[3] });
  return list;
}

const esc = (s) =>
  s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/'/g, '&#x27;');
const link = (s) =>
  s
    .replace(/https?:\/\/[^\s;,)]+[^\s;,.)]/g, (u) => `<a href="${u}">${u}</a>`)
    .replace(/[\w.+-]+@[\w-]+\.[\w.]+[\w]/g, (e) => `<a href="mailto:${e}">${e}</a>`);
const isSubheading = (line) => /^\d+\.\d+ /.test(line) && !/[.;:,]$/.test(line) && line.length < 80;

function render({ title, meta, noteTitle, note, list }) {
  const out = ['<!-- GENERATED from frontend/lib/data/terms_content.dart; edit that file and regenerate. -->'];
  out.push(`<h1>${title.split('\n').map(esc).join('<br>')}</h1>`);
  out.push(`<p class="meta">${meta.split('\n').map(esc).join('<br>')}</p>`);
  const paras = note.split(/\n+/).map((p) => `<p>${esc(p)}</p>`).join('');
  out.push(`<div class="ta"><h2>${esc(noteTitle)}</h2>${paras}</div>`);
  for (const s of list) {
    out.push(`<h2>${esc(s.heading)}</h2>`);
    for (const line of s.body.split('\n').map((l) => l.trim()).filter(Boolean)) {
      out.push(isSubheading(line) ? `<h3>${esc(line)}</h3>` : `<p>${link(esc(line))}</p>`);
    }
  }
  return out.join('\n') + '\n';
}

const docs = {
  'privacy-policy.html': {
    title: constString('privacyTitle'), meta: constString('privacyMeta'),
    noteTitle: constString('privacyTamilNoteTitle'), note: constString('privacyTamilNote'),
    list: sections('privacySections'),
  },
  'terms.html': {
    title: constString('termsTitle'), meta: constString('termsMeta'),
    noteTitle: constString('termsTamilNoteTitle'), note: constString('termsTamilNote'),
    list: sections('termsSections'),
  },
};
for (const [file, doc] of Object.entries(docs)) {
  fs.writeFileSync(path.join(OUT, file), render(doc));
  console.log(`wrote src/legal/${file} (${doc.list.length} sections)`);
}
