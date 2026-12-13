# Ticket: CI runs the check runner once, with the range of the pull request

## What to build

The check runner gains a CI option that takes the base and the head and passes them to the
scripts that read a range: the tests-kept, binding ADRs, plain-rules, and review-binding
sensors, and the fixups check. The CI workflow becomes one job that installs `nuc` and calls the
runner with that option. The review-binding workflow folds into it, and the scheduled weekly run
stays. The check-list rule of the documentation check then holds only that the workflow calls
the runner and that the contributing guide names that one job as the required check.

## Acceptance criteria

- [ ] Given a fixture repository and a base and a head, when the check runner runs with the CI
      option, then each range-reading script receives them, as its output shows.
- [ ] Given the CI workflow, when the documentation check runs, then it passes with one job
      that calls the runner. Given a workflow that runs a check script directly, then it fails
      under the check-list key.
- [ ] Given the contributing guide, when the documentation check runs, then the required checks
      name exactly the one job, and the repository-settings sensor expects that job.
- [ ] Given the draft pull request of this ticket's branch, when CI runs, then the one job is
      green. Its time and the sum of the old jobs' times are named in the hand-off.

## Read first

- Touches: `scripts/check-all.sh`, `scripts/test-check-all.sh`, `.github/workflows/checks.yml`,
  `.github/workflows/review-binding.yml`, `scripts/check-docs.sh` (the check-list rule) and its
  table, `CONTRIBUTING.md` (Required checks, Repository settings), the repository-settings sensor
  under the GitHub host directory
- The header of `scripts/check-all.sh`; NUC-checks-are-bash on the three lists.

## Blocked by

- docs/plan/host-adapter/01-the-core-runs-a-host-directory-by-convention.md

## Mode

with the human: the change to the required checks is a repository setting only the human makes,
in the same step as the merge. Stop and hand off where the one job takes longer than 5 minutes in
CI: the human then decides on jobs by group (decision of 2026-12-13).
