# Ticket: The core runs a host directory by convention, and a check holds the boundary

## What to build

The tracer bullet. First a `NUC-` ADR on the host as an adapter is proposed, and the `NUC-`
clauses that take GitHub for granted are corrected in place, in commits of ADRs only, which the
human reviews before any code. Then:

- the check runner runs each check and sensor script, and its self-test, that a subdirectory of
  the host directory under `scripts/` holds, without naming a host;
- the repository-settings sensor and its self-test move into the GitHub subdirectory, and the
  check runner runs them from there;
- a new boundary check fails on a core script that calls `gh` or names `.github/`. A line that
  says it is not a gate is exempt. The check runner and CI run the check and its self-test.

## Acceptance criteria

- [ ] Given a fixture with a host subdirectory that holds a check and a sensor, when the check
      runner runs, then it runs both and their self-tests. Given the same fixture without that
      subdirectory, then it runs neither and stays green.
- [ ] Given the template, when the check runner runs, then the repository-settings sensor's
      self-test runs from the GitHub subdirectory, and no script under `scripts/` outside it
      calls it.
- [ ] Given a core script that calls `gh`, or names `.github/` on a line that is not marked as
      not a gate, when the boundary check runs, then it fails with a key of its own. Given the
      template after tickets 01 to 04, when it runs, then it passes; until then it lists what is
      left, as a table of exemptions that later tickets empty.
- [ ] Given the ADR texts, when the human reviews them, then each correction in place names its
      clause, and the new ADR states the intent and names its check.

## Read first

- Touches: `docs/adr/` (the new ADR, the corrected `NUC-` ADRs, `docs/adr/NUC.blobs`),
  `scripts/check-all.sh`, `scripts/test-check-all.sh`, `scripts/sensor-repo-settings.sh`,
  `scripts/test-sensor-repo-settings.sh`, `.github/workflows/checks.yml`, `CONTRIBUTING.md`
  (Repository settings), `scripts/budget.txt`
- The `propose-adr` skill; the header of `scripts/check-all.sh`; a check with a fixture table,
  such as `scripts/check-budget.sh`, as the golden path.

## Blocked by

- docs/plan/slim/03-the-description-binding-and-fold-rules-go.md

## Mode

with the human: it proposes a `NUC-` ADR, which the human accepts, and the template has no
harness ADR to answer a cap on open agent work.
