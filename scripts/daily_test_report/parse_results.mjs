// Reads the newline-delimited JSON written by
// `flutter test --file-reporter json:<path>` and reduces it to the counts and
// failure details the daily report needs.

const MAX_ERROR_CHARS = 3000;
const MAX_STACK_CHARS = 1500;
const MAX_PRINT_CHARS = 1500;

export function truncate(text, limit) {
  if (text.length <= limit) return text;
  return `${text.slice(0, limit)}\n… (${text.length - limit} more characters)`;
}

/**
 * @param {string} text contents of the JSON reporter file
 * @param {{repoRoot?: string}} [options] prefix stripped from suite paths
 * @returns {{
 *   completed: boolean,
 *   success: boolean,
 *   total: number,
 *   passed: number,
 *   failed: number,
 *   skipped: number,
 *   failures: Array<{suite: string, name: string, errors: string[], output: string}>,
 * }}
 */
export function parseFlutterJsonReport(text, { repoRoot = '' } = {}) {
  const root = repoRoot.endsWith('/') ? repoRoot : `${repoRoot}/`;
  const relative = (path) =>
    repoRoot && path.startsWith(root) ? path.slice(root.length) : path;
  const suites = new Map();
  const tests = new Map();
  let completed = false;
  let success = false;

  for (const line of text.split('\n')) {
    if (!line.trim()) continue;
    let event;
    try {
      event = JSON.parse(line);
    } catch {
      continue;
    }
    switch (event.type) {
      case 'suite':
        suites.set(
          event.suite.id,
          relative(event.suite.path ?? '(unknown suite)'),
        );
        break;
      case 'testStart':
        tests.set(event.test.id, {
          name: event.test.name,
          suiteID: event.test.suiteID,
          errors: [],
          prints: [],
          result: null,
          hidden: false,
          skipped: false,
        });
        break;
      case 'error': {
        const test = tests.get(event.testID);
        if (!test) break;
        const error = truncate(String(event.error ?? ''), MAX_ERROR_CHARS);
        const stack = truncate(
          String(event.stackTrace ?? ''),
          MAX_STACK_CHARS,
        );
        test.errors.push(stack ? `${error}\n${stack}` : error);
        break;
      }
      case 'print': {
        const test = tests.get(event.testID);
        if (test) test.prints.push(String(event.message ?? ''));
        break;
      }
      case 'testDone': {
        const test = tests.get(event.testID);
        if (!test) break;
        test.result = event.result;
        test.hidden = Boolean(event.hidden);
        test.skipped = Boolean(event.skipped);
        break;
      }
      case 'done':
        completed = true;
        success = Boolean(event.success);
        break;
      default:
        break;
    }
  }

  let passed = 0;
  let failed = 0;
  let skipped = 0;
  const failures = [];
  for (const test of tests.values()) {
    const didFail = test.result !== null && test.result !== 'success';
    // Hidden entries are the runner's "loading <file>" pseudo-tests. They only
    // matter when a file fails to load, e.g. a compile error.
    if (test.hidden && !didFail) continue;
    if (test.result === null) continue;
    if (didFail) {
      failed++;
      failures.push({
        suite: suites.get(test.suiteID) ?? '(unknown suite)',
        name: test.name,
        errors: test.errors,
        output: truncate(test.prints.join('\n'), MAX_PRINT_CHARS),
      });
    } else if (test.skipped) {
      skipped++;
    } else {
      passed++;
    }
  }

  return {
    completed,
    success,
    total: passed + failed + skipped,
    passed,
    failed,
    skipped,
    failures,
  };
}
