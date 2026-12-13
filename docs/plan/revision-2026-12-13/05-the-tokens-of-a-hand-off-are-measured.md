# Ticket: The tokens of a hand-off are measured, or the Measures line stops asking for them

## What to build

Since the patch v0.12.1 (#64), section 3 step 2 of `.agents/skills/work-tickets/SKILL.md` and
section 5 of `.agents/skills/review/SKILL.md` have `nuc measure` fill the tokens of a hand-off's
`Measures:` line. No hand-off since then has done so. Each `Measures:` line of these reads
`tokens -`:

- the hand-offs of v0.12.1 (#71), v0.12.2 (#86), v0.12.3 (#91), v0.12.4 (#93), the ticket of
  revision-2026-11-18 (#94), the race fix (#95), and the plan of v0-13-0 (#96);
- each of the seven tickets of v0-13-0 in the hand-off of #97.

`nuc measure` runs here: `nuc measure --branch feat/v0-13-0`, run by the design revision of
2026-12-13, printed `tokens 166773364`. So the step of step 6 of `design-revision` that looks for
"tokens that stand out" has had nothing to compare. The step prevented nothing, and no check holds
it: the hand-off mode of `scripts/sensor-review-binding.sh` reads a field's name, not its value.

The human decides between two answers, and the session builds the one chosen:

- **Measure.** The pull request template and `work-tickets` say today that a value nothing
  measured stands as `-`, and `nuc measure` runs only where the harness is one it reads. A bare
  `-` cannot tell that case from a step skipped. So the `-` of tokens carries its reason, as
  `tokens - (<reason>)`, such as `tokens - (harness not read by nuc measure)`. The template's
  comment, `work-tickets`, and `review` say so. The hand-off mode of the review-binding sensor
  reports a `Measures:` line that is not in the fixed form, and a `-` without a reason, as a
  finding for the reviewer. It fails nothing
  ([NUC-checks-are-bash §4](../../adr/NUC-checks-are-bash.md)).
- **Drop.** The tokens leave the fixed form of the pull request template, the steps of
  `work-tickets` and `review` that name `nuc measure` go, and step 6 of `design-revision` reads
  tokens from `nuc measure` only where the human asks.

## Acceptance criteria

- [ ] Given the choice "measure", a hand-off whose `Measures:` line reads `tokens - | checks 30 s |
      review rounds 2`, when the sensor runs with `--hand-off`, then it names the tokens and
      exits 0; a hand-off with a number there, or with `tokens - (<reason>)`, gets no such
      finding.
- [ ] Given the choice "measure", a `Measures:` line out of the fixed form, when the sensor runs,
      then it names the line.
- [ ] Given the choice "drop", the pull request template, `work-tickets`, `review`, and
      `design-revision`, when each is searched for the tokens of a hand-off, then none asks for
      them.
- [ ] Given either choice, when `scripts/check-all.sh` runs, then it passes.

## Read first

- Touches: `scripts/sensor-review-binding.sh`, `scripts/test-sensor-review-binding.sh`,
  `.github/PULL_REQUEST_TEMPLATE.md`, `.agents/skills/work-tickets/SKILL.md`,
  `.agents/skills/review/SKILL.md`, `.agents/skills/design-revision/SKILL.md`, `CONTRIBUTING.md`
  (the measures of a session)
- The comment of `- Measures:` in the pull request template; step 6 of `design-revision`.
- `scripts/sensor-work-measures.sh`, the one script that reads the `Measures:` line. The
  "measure" option changes the fixed form of that line, which a derived project's hand-offs use
  too; its hand-off says so under *A derived project acts on*.

## Blocked by

- docs/plan/revision-2026-12-13/02-the-hand-off-reader-cuts-comments-once.md

## Mode

with the human: the choice between measuring and dropping is the human's, and the template has no
harness ADR to answer a cap on open agent work. It waits for ticket 02, which reworks the same
reader of the hand-off. The self-test decides each criterion of the choice "measure", and a wrong
result costs one revert. Stop and hand off where the form with a reason would break a reader of
the `Measures:` line, such as a port in `nuc`.
