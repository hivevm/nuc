# Ticket: The Measures line of a hand-off stops asking for tokens

## What to build

Since the patch v0.12.1 (#64), two steps have `nuc measure` fill the tokens of a hand-off's
`Measures:` line: section 3 step 2 of `.agents/skills/work-tickets/SKILL.md`, and section 5 of
`.agents/skills/review/SKILL.md`. No hand-off since then has done so. Each `Measures:` line of these
reads `tokens -`:

- the hand-offs of v0.12.1 (#71), v0.12.2 (#86), v0.12.3 (#91), v0.12.4 (#93), the ticket of
  revision-2026-11-18 (#94), the race fix (#95), and the plan of v0-13-0 (#96);
- each of the seven tickets of v0-13-0 in the hand-off of #97.

`nuc measure` runs here, but its figure does not tell sessions apart. The design revision of
2026-12-13 ran `nuc measure --branch feat/v0-13-0`, which printed `tokens 166773364`. Run again
after the merge, it printed 174547082, since it counts the subagents of one session too. So the
"tokens that stand out" that step 6 of `design-revision` looks for had nothing to compare. The step
prevented nothing, and no check holds it.

The human decided on 2026-12-13 to drop the tokens rather than enforce them:

- The tokens leave the fixed form of the `Measures:` line in the pull request template. The line
  reads `checks <n> s | review rounds <n>`.
- The steps of `work-tickets` and `review` that name `nuc measure` go.
- Step 6 of `design-revision` reads tokens from `nuc measure` only where the human asks.
- CONTRIBUTING's *Measuring a session* keeps the export of tokens as a means the human may use.
  It no longer feeds the `Measures:` line.
- `scripts/sensor-work-measures.sh` reads only `review rounds`. It keeps working, and a hand-off
  that still carries `tokens` is read as before.

The *Context* of [NUC-template-learns-from-projects](../../adr/NUC-template-learns-from-projects.md)
quotes the line with its tokens. Its text is the human's: the session proposes the new wording in
the conversation, and changes it only in wording the human accepted, in a commit of ADRs only
before the code.

## Acceptance criteria

- [ ] Given the pull request template, the issue template `template-finding.md`, `work-tickets`,
      `review`, and `design-revision`, when each is searched for the tokens of a hand-off, then
      none asks for them, and the template's `Measures:` line reads
      `checks <n> s | review rounds <n>`.
- [ ] Given a hand-off whose `Measures:` line still carries `tokens -`, when
      `scripts/sensor-work-measures.sh` and `scripts/sensor-review-binding.sh --hand-off` read it,
      then each reads it as before; the existing cases of
      `scripts/test-sensor-work-measures.sh` that carry `tokens` pin it.
- [ ] Given NUC-template-learns-from-projects, when its *Context* is read, then it quotes the line
      as the template now writes it, in wording the human accepted.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.

## Read first

- Touches: `.github/PULL_REQUEST_TEMPLATE.md`, `.agents/skills/work-tickets/SKILL.md`,
  `.agents/skills/review/SKILL.md`, `.agents/skills/design-revision/SKILL.md`, `CONTRIBUTING.md`
  (*Measuring a session*), `.github/ISSUE_TEMPLATE/template-finding.md`,
  `docs/adr/NUC-template-learns-from-projects.md` and its line in `docs/adr/NUC.blobs`
- The comment of `- Measures:` in the pull request template; step 6 of `design-revision`.
- `scripts/sensor-work-measures.sh`, the one script that reads the `Measures:` line. The new form
  is shorter, and a derived project's hand-offs use it too. So its hand-off says so under *A
  derived project acts on*.

## Blocked by

- None (can start immediately)

## Mode

with the human: a `NUC-` ADR's text changes only in wording the human accepted, and the template
has no harness ADR to answer a cap on open agent work. Stop and hand off where a port in `nuc`
reads the tokens of the `Measures:` line, and name it for `hivevm/nuc-tools`.
