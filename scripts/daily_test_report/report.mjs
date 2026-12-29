// Summarizes the daily `flutter test` run with Claude and emails the report.
//
// Usage, from the repository root:
//   node scripts/daily_test_report/report.mjs <results.json>
//
// Environment:
//   ANTHROPIC_API_KEY        Claude API key. Without it the email carries a
//                            plain summary instead of Claude's analysis.
//   TEST_EXIT_CODE           exit code of `flutter test`
//   CONSOLE_LOG_FILE         console output of the run (used when no results)
//   RECENT_COMMITS_FILE      `git log` of the last day
//   RUN_URL, COMMIT_SHA      links back to the workflow run
//   SMTP_HOST, SMTP_PORT     defaults: smtp.gmail.com, 465
//   SMTP_USERNAME, SMTP_PASSWORD, MAIL_TO, MAIL_FROM (defaults to username)
//   DRY_RUN=1                print the email instead of sending it
//   GITHUB_STEP_SUMMARY      set by GitHub Actions; the report is appended

import { appendFileSync, existsSync, readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

import Anthropic from '@anthropic-ai/sdk';
import { Marked } from 'marked';
import nodemailer from 'nodemailer';

import { parseFlutterJsonReport, truncate } from './parse_results.mjs';

const MODEL = 'claude-opus-5-5';
const MAX_FAILURES_IN_PROMPT = 30;
const MAX_CONSOLE_CHARS = 6000;
const MAX_COMMITS_CHARS = 4000;

const SYSTEM_PROMPT = `You write the daily automated-test report for the \
Living Positively Flutter app, read by the QA engineer over email.

Write GitHub-flavored Markdown, under 400 words:
1. One headline sentence: overall status and counts.
2. "Failures" - group failures that share a root cause. For each group: the \
test file(s) and test names, what the assertion or exception says, and your \
best read of the cause. Say whether it looks like a real regression, a \
flaky/timing issue, or an environment problem, and how confident you are.
3. "Possibly related commits" - only commits from the list provided that \
plausibly touch the failing code; omit the section if none do.
4. "Suggested next step" - one or two concrete actions.

Base every claim on the data provided. If the evidence is thin, say so \
rather than guessing. Put test names, file paths and code in backticks.`;

function readOptional(path, limit) {
  if (!path || !existsSync(path)) return '';
  return truncate(readFileSync(path, 'utf8').trim(), limit);
}

function tail(text, limit) {
  return text.length <= limit ? text : `…\n${text.slice(-limit)}`;
}

export function subjectLine(results, meta) {
  const prefix = `[Living Positively] Daily tests ${meta.date}`;
  if (!results.completed) return `${prefix}: ⚠️ run did not complete`;
  if (results.failed > 0) {
    return `${prefix}: ❌ ${results.failed} failed of ${results.total}`;
  }
  return `${prefix}: ✅ all ${results.passed} passed`;
}

export function buildPrompt(results, meta) {
  const shown = results.failures.slice(0, MAX_FAILURES_IN_PROMPT);
  const failureText = shown
    .map((failure, index) =>
      [
        `### Failure ${index + 1}`,
        `File: ${failure.suite}`,
        `Test: ${failure.name}`,
        `Errors:\n${failure.errors.join('\n---\n') || '(none reported)'}`,
        failure.output ? `Test output:\n${failure.output}` : '',
      ]
        .filter(Boolean)
        .join('\n'),
    )
    .join('\n\n');
  const omitted = results.failures.length - shown.length;

  return [
    `Run date: ${meta.date}`,
    `Commit: ${meta.commitSha || 'unknown'}`,
    `flutter test exit code: ${meta.exitCode}`,
    `Run completed: ${results.completed ? 'yes' : 'no'}`,
    `Totals: ${results.passed} passed, ${results.failed} failed, ` +
      `${results.skipped} skipped`,
    '',
    '<recent_commits>',
    meta.recentCommits || '(none in the last day)',
    '</recent_commits>',
    '',
    '<failures>',
    failureText || '(no individual test failures were recorded)',
    omitted > 0 ? `\n(${omitted} more failures not shown)` : '',
    '</failures>',
    results.completed
      ? ''
      : `\n<console_tail>\n${meta.consoleTail || '(empty)'}\n</console_tail>`,
  ].join('\n');
}

export function fallbackMarkdown(results, meta, reason) {
  const lines = [
    `**${subjectLine(results, meta).replace(/^\[[^\]]+\] /, '')}**`,
    '',
    `${results.passed} passed, ${results.failed} failed, ` +
      `${results.skipped} skipped.`,
  ];
  if (results.failures.length > 0) {
    lines.push('', '### Failures');
    for (const failure of results.failures.slice(0, MAX_FAILURES_IN_PROMPT)) {
      lines.push(`- \`${failure.suite}\`: \`${failure.name}\``);
    }
  }
  if (!results.completed && meta.consoleTail) {
    lines.push('', '### End of the console output', '```', meta.consoleTail, '```');
  }
  if (reason) lines.push('', `_No AI summary: ${reason}_`);
  return lines.join('\n');
}

async function summarizeWithClaude(results, meta) {
  const client = new Anthropic();
  const response = await client.beta.messages.create({
    model: MODEL,
    max_tokens: 8000,
    output_config: { effort: 'medium' },
    // On a safety decline, rerun on Anthropic's recommended fallback model.
    betas: ['server-side-fallback-2026-07-01'],
    fallbacks: 'default',
    system: SYSTEM_PROMPT,
    messages: [{ role: 'user', content: buildPrompt(results, meta) }],
  });

  if (response.stop_reason === 'refusal') {
    return { markdown: null, reason: 'the model declined the request' };
  }
  const text = response.content
    .filter((block) => block.type === 'text')
    .map((block) => block.text)
    .join('\n')
    .trim();
  if (!text) return { markdown: null, reason: 'the model returned no text' };
  const note =
    response.stop_reason === 'max_tokens' ? '\n\n_(summary truncated)_' : '';
  return { markdown: text + note, reason: null };
}

async function buildReport(results, meta) {
  // A clean run needs no analysis.
  if (results.completed && results.failed === 0) {
    return fallbackMarkdown(results, meta, null);
  }
  if (!process.env.ANTHROPIC_API_KEY) {
    return fallbackMarkdown(results, meta, 'ANTHROPIC_API_KEY is not set');
  }
  try {
    const { markdown, reason } = await summarizeWithClaude(results, meta);
    return markdown ?? fallbackMarkdown(results, meta, reason);
  } catch (error) {
    // The email must still go out when the Claude call fails.
    const reason =
      error instanceof Anthropic.APIError
        ? `Claude API error ${error.status ?? ''} (${error.constructor.name})`
        : `unexpected error (${error.name})`;
    console.error(`Claude summary failed: ${reason}`, error);
    return fallbackMarkdown(results, meta, reason);
  }
}

function escapeHtml(text) {
  return text
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;');
}

// Test names such as `List<String>` must not be rendered as HTML tags.
const markdownToHtml = new Marked({
  gfm: true,
  renderer: {
    html({ text }) {
      return escapeHtml(text);
    },
  },
});

export function renderHtml(markdown) {
  return markdownToHtml.parse(markdown);
}

function withFooter(markdown, meta) {
  const links = [meta.runUrl ? `[Workflow run](${meta.runUrl})` : '']
    .concat(meta.commitSha ? [`commit \`${meta.commitSha.slice(0, 7)}\``] : [])
    .filter(Boolean)
    .join(' · ');
  return links ? `${markdown}\n\n---\n${links}` : markdown;
}

async function sendEmail(subject, markdown) {
  const message = {
    from: process.env.MAIL_FROM || process.env.SMTP_USERNAME,
    to: process.env.MAIL_TO,
    subject,
    text: markdown,
    html: renderHtml(markdown),
  };
  if (process.env.DRY_RUN === '1') {
    console.log(`DRY_RUN: would send "${subject}" to ${message.to}`);
    console.log(message.html);
    return;
  }
  for (const name of ['SMTP_USERNAME', 'SMTP_PASSWORD', 'MAIL_TO']) {
    if (!process.env[name]) throw new Error(`${name} is not set`);
  }
  const port = Number(process.env.SMTP_PORT || 465);
  const transport = nodemailer.createTransport({
    host: process.env.SMTP_HOST || 'smtp.gmail.com',
    port,
    secure: port === 465,
    auth: {
      user: process.env.SMTP_USERNAME,
      pass: process.env.SMTP_PASSWORD,
    },
  });
  await transport.sendMail(message);
  console.log(`Sent "${subject}".`);
}

async function main() {
  const resultsPath = process.argv[2];
  const rawResults = readOptional(resultsPath, Number.MAX_SAFE_INTEGER);
  const results = parseFlutterJsonReport(rawResults, {
    repoRoot: process.cwd(),
  });
  const meta = {
    date: new Date().toISOString().slice(0, 10),
    exitCode: process.env.TEST_EXIT_CODE ?? 'unknown',
    runUrl: process.env.RUN_URL ?? '',
    commitSha: process.env.COMMIT_SHA ?? '',
    recentCommits: readOptional(
      process.env.RECENT_COMMITS_FILE,
      MAX_COMMITS_CHARS,
    ),
    consoleTail: tail(
      readOptional(process.env.CONSOLE_LOG_FILE, Number.MAX_SAFE_INTEGER),
      MAX_CONSOLE_CHARS,
    ),
  };

  const markdown = withFooter(await buildReport(results, meta), meta);
  if (process.env.GITHUB_STEP_SUMMARY) {
    appendFileSync(process.env.GITHUB_STEP_SUMMARY, `${markdown}\n`);
  }
  await sendEmail(subjectLine(results, meta), markdown);
}

if (import.meta.url === pathToFileURL(process.argv[1]).href) {
  await main();
}
