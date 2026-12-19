// Weekly check: do the provincial records typed into index.html (skRecords)
// still match the SCPO angling records page?
// Run by .github/workflows/scpo-records-check.yml. It only reads; it never
// changes the app. On any difference, or if the SCPO table can't be read,
// it exits with an error so GitHub emails the repo owner.
//
// Local test: node .github/scripts/check-scpo-records.mjs [saved-page.html]

import { readFileSync, appendFileSync } from 'node:fs';

const SCPO_URL = 'https://scpo.ca/tip/angling-records/';
const WEIGHT_TOL = 0.05;   // lb (the app rounds some ounces to 2 decimals)
const LENGTH_TOL = 0.05;   // in

// ── 1. The app's records ──
const html = readFileSync(new URL('../../index.html', import.meta.url), 'utf8');
const start = html.indexOf('const skRecords = {');
const end = html.indexOf('\n};', start);
if (start < 0 || end < 0) fail('Could not find skRecords in index.html.');
const appRecords = new Function('return ' + html.slice(start + 'const skRecords = '.length, end + 2))();

// ── 2. The SCPO page ──
const page = process.argv[2]
  ? readFileSync(process.argv[2], 'utf8')
  : await fetch(SCPO_URL, { headers: { 'User-Agent': 'SK-Bite-Advisor record check (GitHub Actions)' } })
      .then(r => { if (!r.ok) fail(`SCPO page answered HTTP ${r.status}.`); return r.text(); })
      .catch(e => fail(`Could not load the SCPO page: ${e.message}`));

function decode(s) {
  const named = { amp: '&', lt: '<', gt: '>', quot: '"', apos: "'", nbsp: ' ', ndash: '–', mdash: '—',
    rsquo: '’', lsquo: '‘', rdquo: '”', ldquo: '“', prime: '′', Prime: '″' };
  return s.replace(/&#x([0-9a-f]+);/gi, (_, h) => String.fromCodePoint(parseInt(h, 16)))
          .replace(/&#(\d+);/g, (_, d) => String.fromCodePoint(+d))
          .replace(/&([a-z]+);/gi, (m, n) => named[n] ?? m);
}
const cellText = c => decode(c.replace(/<[^>]+>/g, ' ')).replace(/\s+/g, ' ').trim();
const blank = t => !t || /^[–—-]$/.test(t);
const INCH = /[″”“"]/;

function parseWeight(t) {
  const m = t.match(/(\d+(?:\.\d+)?)\s*lbs?\b(?:\s*(\d+(?:\.\d+)?)\s*oz)?/i);
  return m ? +m[1] + (m[2] ? +m[2] / 16 : 0) : null;
}
function parseLength(t) {
  const m = t.match(/(\d+(?:\.\d+)?)(?:\s+(\d+)\/(\d+))?\s*[″”“"]/);
  return m ? +m[1] + (m[2] ? +m[2] / +m[3] : 0) : null;
}

const tStart = page.indexOf('<table'), tEnd = page.indexOf('</table>', tStart);
if (tStart < 0 || tEnd < 0) fail('No records table found on the SCPO page (the page layout may have changed).');
const rows = [...page.slice(tStart, tEnd).matchAll(/<tr[\s\S]*?<\/tr>/g)]
  .map(r => [...r[0].matchAll(/<t[hd][^>]*>([\s\S]*?)<\/t[hd]>/g)].map(c => cellText(c[1])));
const header = rows.shift() || [];
if (!/species/i.test(header[0] || '') || rows.some(r => r.length !== 5))
  fail(`The SCPO table no longer has the expected 5 columns (header: ${header.join(' | ')}).`);

// Rows with a blank species continue the species above (a second record, usually the length one)
const scpo = {};
let current = null;
for (const [sp, wCell, lCell, water, yearCell] of rows) {
  if (!blank(sp)) current = sp.replace(/\(.*?\)/g, '').trim();
  if (!current) fail('The SCPO table starts with a row that has no species.');
  // A length typed in the weight column (Largemouth Bass) counts as a length
  const weight = INCH.test(wCell) ? null : parseWeight(wCell);
  const length = parseLength(lCell) ?? (INCH.test(wCell) ? parseLength(wCell) : null);
  const year = (yearCell.match(/\d{4}/) || [null])[0];
  const rec = (scpo[current] ||= { weight: null, weightYear: null, length: null, lengthYear: null });
  if (weight != null && rec.weight == null) Object.assign(rec, { weight, weightYear: year && +year });
  if (length != null && rec.length == null) Object.assign(rec, { length, lengthYear: year && +year });
}

// ── 3. Compare ──
const problems = [];
const fmt = v => (v == null ? 'none' : String(Math.round(v * 1000) / 1000));
for (const [species, app] of Object.entries(appRecords)) {
  const s = scpo[species];
  if (!s) { problems.push(`${species}: not found on the SCPO page`); continue; }
  const appWeightYear = app.weight != null ? app.year : null;
  const appLengthYear = app.length != null ? (app.lengthYear ?? app.year) : null;
  const near = (a, b, tol) => (a == null && b == null) || (a != null && b != null && Math.abs(a - b) <= tol);
  if (!near(app.weight, s.weight, WEIGHT_TOL)) problems.push(`${species}: weight record app ${fmt(app.weight)} lb, SCPO ${fmt(s.weight)} lb`);
  if (!near(app.length, s.length, LENGTH_TOL)) problems.push(`${species}: length record app ${fmt(app.length)} in, SCPO ${fmt(s.length)} in`);
  if (s.weight != null && (appWeightYear ?? null) !== (s.weightYear ?? null)) problems.push(`${species}: weight record year app ${appWeightYear ?? 'none'}, SCPO ${s.weightYear ?? 'none'}`);
  if (s.length != null && (appLengthYear ?? null) !== (s.lengthYear ?? null)) problems.push(`${species}: length record year app ${appLengthYear ?? 'none'}, SCPO ${s.lengthYear ?? 'none'}`);
}
for (const species of Object.keys(scpo))
  if (!appRecords[species]) problems.push(`${species}: on the SCPO page but not in the app`);

if (problems.length) {
  report(`## SCPO records differ from the app\n\n${problems.map(p => `- ${p}`).join('\n')}\n\n` +
         `Check ${SCPO_URL} and, if SCPO is right, update \`skRecords\` in index.html.`);
  process.exit(1);
}
report(`## SCPO records match the app\n\nAll ${Object.keys(appRecords).length} species checked against ${SCPO_URL}.`);

function report(md) {
  console.log(md);
  if (process.env.GITHUB_STEP_SUMMARY) appendFileSync(process.env.GITHUB_STEP_SUMMARY, md + '\n');
}
function fail(msg) {
  report(`## SCPO records check could not run\n\n${msg}\n\nOpen ${SCPO_URL} and compare it with the app by hand.`);
  process.exit(1);
}
