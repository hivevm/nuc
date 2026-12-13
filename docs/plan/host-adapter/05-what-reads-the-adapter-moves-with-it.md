# Ticket: What reads the adapter's files moves into the adapter's check

## What to build

The action-references sensor moves into the GitHub host directory, with its self-test. Each rule
or reason of the documentation check that reads the adapter's files moves into a check of the
GitHub adapter, with its cases and messages, under the same rule and reason with the area
`github` in place of `docs` (the human's decision of 2026-12-13):

- the reasons `codeowners`, `instruction`, and `finding` of `docs/template-identity`;
- the reading of the workflows by the check-list rule;
- the reading of the workflows by the rule that no automation opens an issue, whose reading of the
  scripts, hooks, and skills stays in the core.

The core documentation check reads no file of the adapter. The boundary check's table is empty.

## Acceptance criteria

- [ ] Given each moved rule or reason, when its old cases run against the adapter's check, then
      they pass under the new keys; the hand-off maps each old key to its new one, for the release
      notes.
- [ ] Given the template without the GitHub directory, when the documentation check runs, then it
      passes and reports none of the moved keys.
- [ ] Given the template, when the boundary check runs, then it passes with an empty table.

## Read first

- Touches: `scripts/check-docs.sh`, `scripts/test-check-docs.sh` and its fixtures,
  `scripts/sensor-action-refs.sh`, `scripts/test-sensor-action-refs.sh`, the GitHub host
  directory, the action-references entry of the `propose-adr` catalogue, the boundary check's
  table
- The header items of `scripts/check-docs.sh` that name `.github/`.

## Blocked by

- docs/plan/host-adapter/03-the-core-sensors-read-git-only.md
- docs/plan/host-adapter/04-ci-runs-the-check-runner-once.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. The
self-tests decide each criterion, and a wrong result costs one revert.
