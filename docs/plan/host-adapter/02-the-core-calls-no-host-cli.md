# Ticket: The core sensors read git only, and ready-for-main names no host

## What to build

The release-notes and work-measures sensors read the hand-off commit and otherwise the merge
message. Their GitHub CLI fallback goes, and with it their need for `gh`. The ready-for-main
script names the host step in neutral words ("mark the pull request ready"), and the contributing
guide gives the GitHub command for it. The boundary check's exemptions for these scripts go.

## Acceptance criteria

- [ ] Given a merge without a hand-off commit, when the release-notes sensor runs without `gh`
      on the `PATH`, then it reads the merge message and says so; no case runs a stub of `gh`.
- [ ] Given the same, when the work-measures sensor runs, then it reports the rounds as unknown
      for that merge and reads the hours from git.
- [ ] Given the self-tests of both sensors, when they run, then each removed case of the GitHub
      fallback is named in the hand-off with its reason.
- [ ] Given the template, when the boundary check runs, then it lists none of the three scripts.

## Read first

- Touches: `scripts/sensor-release-notes.sh`, `scripts/test-sensor-release-notes.sh`,
  `scripts/sensor-work-measures.sh`, `scripts/test-sensor-work-measures.sh`,
  `scripts/ready-for-main.sh`, `scripts/test-ready-for-main.sh`, `CONTRIBUTING.md` (Integration
  branches, Releases), the design-revision skill (Measures), the boundary check's table
- `find_handoff` in `scripts/lib/git.sh`.

## Blocked by

- docs/plan/host-adapter/01-the-core-runs-a-host-directory-by-convention.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. Each criterion
is decided by a self-test; a wrong result costs one revert.
