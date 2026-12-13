# Ticket: The review no longer binds through the description, and the fold rules go

## What to build

The contract step. The review-binding sensor reads only the hand-off commit of ticket 02. These
go:

- the reading of `Reviewed at:` and `Folded from:` from a description;
- the listing of the pull request template's headings and fields a description lacks;
- `Folded from:` and its rules in
  [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done),
  NUC-main-only-via-pr §5, `CONTRIBUTING.md`, and the `review` and `work-tickets` skills;
- the fields of the pull request template that only fed the sensor.

The review-binding workflow runs the sensor on the branch, not on the description. The budget
check's baselines record what this removes, in the same change.

## Acceptance criteria

- [ ] Given a branch with a hand-off commit and an empty description, when the workflow's command
      runs, then the review binds as in ticket 02.
- [ ] Given the tree, when `grep -rn 'Folded from' AGENTS.md CONTRIBUTING.md .agents docs/adr
      scripts .github` runs, then it finds only the ADR of ticket 02 and text that is rejected or
      superseded.
- [ ] Given the cases of `scripts/test-sensor-review-binding.sh` that pin the description path,
      when the self-test runs, then they are gone, each named in the hand-off with its reason; the
      cases of ticket 02 pass.
- [ ] Given the budget check, when it runs, then it passes, with baselines for `AGENTS.md` and the
      `review` skill below those of ticket 02.

## Read first

- Touches: `scripts/sensor-review-binding.sh`, `scripts/test-sensor-review-binding.sh`,
  `.github/workflows/review-binding.yml`, `.github/PULL_REQUEST_TEMPLATE.md`,
  `.agents/skills/review/SKILL.md`, `.agents/skills/work-tickets/SKILL.md`,
  [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done),
  `docs/adr/NUC-main-only-via-pr.md`, `docs/adr/NUC.blobs`, `CONTRIBUTING.md`, the baseline file of
  ticket 01
- The ADR of the hand-off in git, from ticket 02.

## Blocked by

- docs/plan/slim/02-review-bound-to-tree-and-base-in-git.md

## Mode

with the human: it removes test cases on purpose, and the human judges each removal.
