# Ticket: CI runs the check runner once, and a project's toolchain joins that job

## What to build

The check runner gains a CI option that takes the target branch, the base, and the head and
passes them to the scripts that read a range: the tests-kept, binding ADRs, plain-rules, and
review-binding sensors, and the fixups check. Without the option, as on a push or the weekly run,
it reads as it does locally. The CI workflow becomes one job that installs `nuc` and calls the
runner with that option; the review-binding workflow folds into it. A project sets its toolchain
up as steps of that job, a matrix where it needs one, and adds no job. A matrix runs every
template check once per entry, so its entries stay on Linux runners, where bash and ShellCheck are
at hand, or the project accepts the cost. The check-list rule holds that each gate job calls the
runner and no script directly, and that the required checks name that job or its matrix entries.
The toolchain entry of the ADR catalogue, which loses its step that moves the normalize self-test
into a job of its own, the setup guide's step 6, and the template-setup self-test follow.

## Acceptance criteria

- [ ] Given a fixture repository, a target, a base, and a head, when the check runner runs with
      the CI option, then each range-reading script receives them, as its output shows.
- [ ] Given the CI workflow, when the documentation check runs, then it passes with one job that
      calls the runner. Given a job that runs a check script directly, then it fails under the
      check-list key. Given the job as a matrix, then the required checks name its entries.
- [ ] Given the template-setup self-test, when it runs, then step 6 reads as open until the one
      job sets a toolchain up, and the close of the setup leaves a green workflow.
- [ ] Given the draft pull request of the branch, when CI runs, then the one job is green; its time
      and the old jobs' times are in the hand-off.

## Read first

- Touches: `scripts/check-all.sh`, `scripts/test-check-all.sh`, `.github/workflows/checks.yml`,
  `.github/workflows/review-binding.yml`, `scripts/check-docs.sh` (the check-list rule) and its
  table, `CONTRIBUTING.md` (Repository settings, the `required-checks` markers), the
  repository-settings sensor under the GitHub host directory, the toolchain entry of the
  `propose-adr` catalogue, `TEMPLATE-SETUP.md` (step 6), `scripts/test-template-setup.sh`
  (`open_toolchain`, `close_setup`)
- The header of `scripts/check-all.sh`; NUC-checks-are-bash on the three lists.

## Blocked by

- docs/plan/host-adapter/02-a-check-holds-the-boundary.md

## Mode

with the human: the change to the required checks is a repository setting only the human makes,
in the same step as the merge. Stop and hand off where the one job takes longer than 5 minutes in
CI: the human then decides on jobs by group (decision of 2026-12-13).
