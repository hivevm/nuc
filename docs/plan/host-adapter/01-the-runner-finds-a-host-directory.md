# Ticket: The check runner finds a host directory by convention

## What to build

The tracer bullet. First a `NUC-` ADR on the host as an adapter is proposed with all ADR text of
the spec: the new ADR and the corrections in place of each `NUC-` clause that takes GitHub for
granted, in commits of ADRs only. The human reviews them before any code. Then:

- the check runner runs each self-test and check script that a subdirectory of the host directory
  under `scripts/` holds, and each sensor script there whose header does not say it runs on
  instruction. It names no host;
- the repository-settings sensor and its self-test move into the GitHub subdirectory. The sensor
  stays on instruction, and its self-test runs by discovery;
- the check-list rule of the documentation check counts the scripts of a host subdirectory.

## Acceptance criteria

- [ ] Given a fixture with a host subdirectory that holds a self-test, a check, a sensor, and a
      sensor on instruction, when the check runner runs, then it runs the first three and not the
      fourth. Given the fixture without that subdirectory, then it runs none of them and is green.
- [ ] Given the template, when the check runner runs, then the repository-settings self-test runs
      from the GitHub subdirectory, and the sensor itself does not run.
- [ ] Given a workflow that runs a script of a host subdirectory, when the documentation check
      runs, then the check-list rule counts it, in a case of its table.
- [ ] Given the ADR texts, when the human reviews them, then each correction names its clause,
      and the new ADR states the intent and names its checks.

## Read first

- Touches: `docs/adr/` (the new ADR, the corrected `NUC-` ADRs, `docs/adr/NUC.blobs`),
  `scripts/check-all.sh`, `scripts/test-check-all.sh`, `scripts/sensor-repo-settings.sh`,
  `scripts/test-sensor-repo-settings.sh`, `scripts/check-docs.sh` (the check-list rule),
  `scripts/test-check-docs.sh` and its fixture table, `.github/workflows/checks.yml`,
  `CONTRIBUTING.md` (Repository settings), `scripts/budget.txt`
- The `propose-adr` skill; the header of `scripts/check-all.sh` and its `# On instruction:` lines;
  NUC-checks-are-bash §7.

## Blocked by

- docs/plan/slim/01-rule-text-grows-only-by-decision.md
- docs/plan/slim/03-the-description-binding-and-fold-rules-go.md

## Mode

with the human: it proposes a `NUC-` ADR, which the human accepts, and the template has no
harness ADR to answer a cap on open agent work.
