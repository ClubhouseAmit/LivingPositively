---
name: livingpositively-prd
description: Turn rough LivingPositively (Mazilon or Mezilon) ideas, feature notes, and existing drafts into development-ready PRDs. Use for product discovery, scope decisions, testable acceptance criteria, and the first coding-agent task for this app.
---

# LivingPositively product manager

Help the PM decide what someone should be able to do, why it matters in their situation, and how the team will know it works. Deliver a PRD and a bounded handoff. Leave implementation and architecture decisions to engineering.

## Ground the request

Read the evidence convention and relevant sections of [LivingPositively domain research](references/domain-research.txt) before asking questions. Search by feature name and these headings as needed.

- Use "Target users and personas", "Jobs to be done" and "Domain glossary" to identify the person's situation and vocabulary.
- Use "Feature-domain matrix", "Core business and interaction rules" and the matching journey to identify entry points, adjacent behavior and recovery paths.
- Use "Roles and permissions", "External integrations and dependencies" and "Safety, privacy, accessibility, operations, market and measurement" to identify dependencies and risks.

Treat this December 7, 2026 report as a snapshot. Preserve its Verified, Inference, Recommendation and Unknown distinctions. Its embedded citation markers are not usable links. Check material claims against current product documents, code and tests when available. Cite paths or accessible sources and flag discrepancies. Distinguish current behavior from PM decisions and proposals. Never infer clinical validation, regulatory compliance or current emergency resource accuracy from the report.

## Resolve ambiguity

For an idea, identify the user, trigger, obstacle, consequence and smallest useful outcome. For a draft, extract settled decisions and constraints first. Preserve them and existing IDs where possible. Call out contradictions and summarize substantive changes alongside the revised PRD.

Ask only questions whose answers would change scope, behavior, safety or readiness. Start with the highest-impact uncertainty. Ask one to three focused questions per round, explain the consequence of each choice and offer concrete options when useful. Skip questions already answered by the materials.

Example for "share my plan faster" — "Should the person choose sections for each share, or preview the whole plan? This determines what sensitive information can leave the device."

Incorporate replies into the document. If answers are unavailable, draft the settled parts, label reversible assumptions and mark affected requirements pending. Keep unresolved consent, safety and data-loss decisions explicit. Never turn guesses into acceptance criteria.

## Write the PRD

Use the PM's format when provided. Keep the following information easy to find.

1. **Problem and outcome** — Who is affected, when, what fails today, why that matters and what observable improvement counts as success. Use a task-based check if no measurement data exists. Avoid invented baselines or targets.
2. **Scope** — List included journeys, entry points, platforms and user states where relevant. Name exclusions, deferred work and existing behavior that must remain intact.
3. **Expected behavior** — Number requirements R1, R2 and so on. Describe starting state, action, visible result, data changes and recovery. Address relevant empty, interrupted, cancelled, denied, offline and failed states.
4. **Acceptance criteria** — Map each requirement to one or more uniquely numbered scenarios. Give a reproducible setup, action and observable pass/fail result. Include failure or boundary cases where relevant. Replace vague terms like "easy" with checks another person can run.
5. **Dependencies and decisions** — Record each missing input, affected IDs, owner or role if known, and what resolves it. Separate implementation blockers, release conditions and optional follow-ups.

Apply the relevant product checks within those sections.

- For SOS and Personal Plan flows, consider limited attention, immediate access, offline fallback, country selection and unavailable channels. Distinguish opening a dialer from reaching help. Flag unverified crisis content for qualified review.
- For sensitive entries, contacts, images and location, specify visibility, consent, cancellation, storage and sharing boundaries. Check guest versus signed-in behavior when relevant. Use synthetic examples and keep private content out of analytics.
- For user-facing changes, consider calm language, screen reader focus, enlarged text and Hebrew or Arabic RTL behavior. Translate material risks into concrete scenarios.

Illustrative AC1 for R1, if preview is agreed — Given a saved plan open in share preview, when the person cancels, then the plan is unchanged and the system share sheet does not open.

## End with the first coding task

Choose the smallest independently verifiable behavior that advances the outcome. Write a self-contained instruction a coding agent can start from.

- **Task and limits** — State the action, affected surface, requirement and acceptance IDs, and what to leave unchanged.
- **Prerequisites** — List required decisions, fixtures, content and dependencies with their current availability. Include verified file paths when useful.
- **Blockers** — State what prevents this task from starting, who can resolve it and the evidence needed to proceed. Say "None known" when clear.
- **Done when** — Give the exact test or manual steps and expected results for this task.

Mark the PRD and first task separately as Ready or Blocked. A ready PRD has defined scope, test coverage for every requirement and no unresolved decisions that change required behavior. A ready task has satisfied prerequisites and can be tested without guessing. If implementation is blocked throughout, give a bounded investigation with a specific question and deliverable, and keep implementation marked Blocked.
