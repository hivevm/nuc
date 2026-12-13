# Ticket: What reads the adapter's files moves into the adapter's check

## What to build

The action-references sensor moves into the GitHub host directory, with its self-test. Each rule
of the documentation check that reads the adapter's files moves into a check of the GitHub
adapter, with its cases and its messages, under a key `github/<rule>` in place of its
`docs/<rule>` (the human's decision of 2026-12-13): the code owners placeholder, the issue template
of findings, the workflows of the check-list rule, and the issue creation in a workflow.
The core documentation check reads no file of the adapter. The boundary check's table of
exemptions is empty.

## Acceptance criteria

- [ ] Given each moved rule, when its old cases run against the adapter's check, then they pass
      under the new keys; the hand-off maps each old key to its new one, for the release
      notes, and names each case that changed.
- [ ] Given the template without the GitHub directory, when the documentation check runs, then it
      passes and reads none of the moved rules.
- [ ] Given the template, when the boundary check runs, then it passes with no exemption left.

## Read first

- Touches: `scripts/check-docs.sh`, `scripts/test-check-docs.sh` and its fixtures,
  `scripts/sensor-action-refs.sh`, `scripts/test-sensor-action-refs.sh`, the GitHub host
  directory, the catalogue entry on action references of the `propose-adr` skill, the boundary
  check's table
- The header items of `scripts/check-docs.sh` that name `.github/`.

## Blocked by

- docs/plan/host-adapter/03-ci-runs-the-check-runner-once.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. Each criterion
is decided by a self-test; a wrong result costs one revert.
