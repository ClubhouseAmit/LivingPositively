import assert from 'node:assert/strict';
import { test } from 'node:test';

import { parseFlutterJsonReport } from './parse_results.mjs';
import {
  buildPrompt,
  fallbackMarkdown,
  renderHtml,
  subjectLine,
} from './report.mjs';

function report(...events) {
  return events.map((event) => JSON.stringify(event)).join('\n');
}

const suite = { type: 'suite', suite: { id: 1, path: 'test/a_test.dart' } };
const start = (id, name, extra = {}) => ({
  type: 'testStart',
  test: { id, name, suiteID: 1, ...extra },
});
const done = (testID, result, extra = {}) => ({
  type: 'testDone',
  testID,
  result,
  hidden: false,
  skipped: false,
  ...extra,
});
const meta = { date: '2026-12-23', exitCode: 1, commitSha: 'abc1234' };

test('counts passed, failed, and skipped tests', () => {
  const results = parseFlutterJsonReport(
    report(
      suite,
      start(1, 'passes'),
      done(1, 'success'),
      start(2, 'fails'),
      { type: 'error', testID: 2, error: 'Expected: 1', stackTrace: 'at a:1' },
      { type: 'print', testID: 2, message: 'debug line' },
      done(2, 'failure'),
      start(3, 'is skipped'),
      done(3, 'success', { skipped: true }),
      { type: 'done', success: false },
    ),
  );

  assert.equal(results.completed, true);
  assert.equal(results.success, false);
  assert.deepEqual(
    [results.total, results.passed, results.failed, results.skipped],
    [3, 1, 1, 1],
  );
  assert.deepEqual(results.failures, [
    {
      suite: 'test/a_test.dart',
      name: 'fails',
      errors: ['Expected: 1\nat a:1'],
      output: 'debug line',
    },
  ]);
});

test('ignores hidden loading entries unless the file failed to load', () => {
  const results = parseFlutterJsonReport(
    report(
      suite,
      start(1, 'loading test/a_test.dart'),
      done(1, 'success', { hidden: true }),
      start(2, 'loading test/b_test.dart'),
      { type: 'error', testID: 2, error: 'Compilation failed' },
      done(2, 'error', { hidden: true }),
      { type: 'done', success: false },
    ),
  );

  assert.equal(results.total, 1);
  assert.equal(results.failed, 1);
  assert.equal(results.failures[0].name, 'loading test/b_test.dart');
});

test('treats a report without a done event as incomplete', () => {
  const results = parseFlutterJsonReport(
    `${report(suite, start(1, 'passes'), done(1, 'success'))}\nnot json`,
  );

  assert.equal(results.completed, false);
  assert.equal(results.passed, 1);
});

test('makes suite paths relative to the repository root', () => {
  const results = parseFlutterJsonReport(
    report(
      { type: 'suite', suite: { id: 1, path: '/work/repo/test/a_test.dart' } },
      start(1, 'fails'),
      done(1, 'failure'),
    ),
    { repoRoot: '/work/repo' },
  );

  assert.equal(results.failures[0].suite, 'test/a_test.dart');
});

test('an empty report is incomplete with no tests', () => {
  const results = parseFlutterJsonReport('');

  assert.equal(results.completed, false);
  assert.equal(results.total, 0);
});

test('subject line reflects the outcome', () => {
  const base = { completed: true, passed: 5, failed: 0, total: 5 };

  assert.match(subjectLine(base, meta), /✅ all 5 passed$/);
  assert.match(
    subjectLine({ ...base, failed: 2, total: 7 }, meta),
    /❌ 2 failed of 7$/,
  );
  assert.match(
    subjectLine({ ...base, completed: false }, meta),
    /⚠️ run did not complete$/,
  );
});

test('prompt includes the console tail only for incomplete runs', () => {
  const results = parseFlutterJsonReport('');
  const incomplete = buildPrompt(results, { ...meta, consoleTail: 'boom' });
  const complete = buildPrompt(
    { ...results, completed: true },
    { ...meta, consoleTail: 'boom' },
  );

  assert.match(incomplete, /<console_tail>\nboom\n<\/console_tail>/);
  assert.doesNotMatch(complete, /console_tail/);
});

test('fallback summary lists failures and the reason', () => {
  const markdown = fallbackMarkdown(
    {
      completed: true,
      passed: 1,
      failed: 1,
      skipped: 0,
      total: 2,
      failures: [{ suite: 'test/a_test.dart', name: 'fails' }],
    },
    meta,
    'ANTHROPIC_API_KEY is not set',
  );

  assert.match(markdown, /- `test\/a_test.dart`: `fails`/);
  assert.match(markdown, /_No AI summary: ANTHROPIC_API_KEY is not set_/);
});

test('rendered HTML escapes raw tags instead of rendering them', () => {
  const html = renderHtml('Failed: parse List<String> <script>x</script>');

  assert.doesNotMatch(html, /<script\b/i);
  assert.match(html, /&lt;script&gt;/);
});
