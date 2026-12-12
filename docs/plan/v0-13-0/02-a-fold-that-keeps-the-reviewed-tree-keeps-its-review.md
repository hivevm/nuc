# Ticket: A fold that keeps the reviewed tree keeps its review

## What to build

After a rework on the same base whose head's tree equals the tree of the reviewed head, where
`git range-diff` shows only folded commits and changed messages, the review binds at the new head
without a new round (#89). The hand-off records the reviewed head and the range-diff in its
*Review* section and moves `Reviewed at:` to the new head. A rebase onto a newer main, or any
change of the tree, keeps the whole-branch review.

- [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done)
  says so, in place of "After a rework, only a review of the whole branch at its head binds".
  NUC-main-only-via-pr §5 says the same of the rebuilt `feat/` branch ("a review of the whole
  branch at its head"), and the rebuild is the case #89 measured: the template corrects that
  clause in place too. Each keeps its line in `docs/adr/NUC.blobs`.
- The review-binding sensor reads a hand-off line
  `Folded from: <commit>, tree <tree>, base <commit>` beside `Reviewed at:`. It decides what a
  script can, from the recorded hashes alone: the fold binds where the recorded tree equals the
  tree of the new head and the recorded base equals the new head's merge base with the base the
  sensor is given, `main` or the `feat/` branch a ticket's pull request targets. It then reports
  the review as binding by a fold of the reviewed head, a report of its own: a hand-off whose
  `Reviewed at:` names the head binds today already, and the new rows are red before the code.
  Otherwise it reports the commits after the base as unreviewed. After a force-push the folded
  commit is reachable from no ref, and the clone of the `review-binding` workflow lacks it, so
  the sensor never needs to resolve it. Whether the range-diff shows only folds and messages,
  and no hunk moved between commits, is the reader's judgement, from the range-diff the hand-off
  names.
- `Folded from:` is described in the comment of the *Review* section of the pull request
  template, not added as a `- Field:` line: a field there would make the sensor of ticket 01
  report it missing from every hand-off without a fold.
- The `review` skill names the case in section 1 ("After a rework, the review is of the whole
  branch at its head") and section 5, and so do the steps of Integration branches in
  `CONTRIBUTING.md`.

## Acceptance criteria

- [ ] Given a branch whose fixups were folded into a head of the same tree on the same base, and a
      hand-off with `Reviewed at:` at the new head and `Folded from:` with the reviewed head, its
      tree and its base, when the sensor runs, then it reports the review as binding by a fold of
      the reviewed head.
- [ ] Given the same, in a clone that lacks the folded commit, when the sensor runs, then it
      reports the review as binding by a fold: it reads only the recorded tree and base.
- [ ] Given the same, but the new head's tree differs from the recorded tree, when the sensor
      runs, then it reports the change as unreviewed and names both trees, with their diff where
      the recorded tree resolves in the clone.
- [ ] Given a fold onto a newer main, when the sensor runs, then it reports the change as
      unreviewed: the base moved.
- [ ] Given a hand-off without `Folded from:`, when the sensor of ticket 01 runs on it, then
      it reports no field missing for it.
- [ ] Given [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done) and
      NUC-main-only-via-pr §5, when they are read, then they state the case and its limits, and
      `docs/adr/NUC.blobs` holds the new blob of each file.

## Read first

- Touches: `AGENTS.md`, `docs/adr/NUC-main-only-via-pr.md` (clause 5), `docs/adr/NUC.blobs`,
  `scripts/sensor-review-binding.sh`, `scripts/test-sensor-review-binding.sh`,
  `.agents/skills/review/SKILL.md` (sections 1 and 5), `.github/PULL_REQUEST_TEMPLATE.md` (the
  comment of *Review*), `CONTRIBUTING.md` (Integration branches)
- [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done),
  the review rules; NUC-main-only-via-pr §5, the `feat/` branch; NUC-base-is-fixed §2, the blob
  list.
- `.github/workflows/review-binding.yml`, the clone the sensor runs in on a pull request.
- The measure of v0.12.2 in #89, and the rounds of the ticket of revision-2026-11-18 (pull request
  #94), the cases this would have spared.

## Blocked by

- docs/plan/v0-13-0/01-the-hand-off-sensor-lists-the-template-fields-it-lacks.md

## Mode

with the human: it changes a rule of `AGENTS.md` and a `NUC-` clause, which only the human
accepts, and the template has no harness ADR for unattended work. It is the largest ticket, eight
files; most of them change a sentence. Stop and hand off when the sensor cannot tell a fold from a
rework by the recorded tree and base alone, or when the session runs past the rule texts and the
sensor without reaching `CONTRIBUTING.md`.
