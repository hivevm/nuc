# Ticket: The core sensors read git only, on any host

## What to build

The release-notes and work-measures sensors read the hand-off commit, and otherwise the merge
message or rounds unknown. Their GitHub CLI fallback goes. They find a pull request's merge as
any merge commit on the first-parent line of `main`, and read the number and branch from GitHub's
subject only where it has that form. They stay on instruction, and their headers and the check
runner's comments give the new reason. The ready-for-main script names the host step in neutral
words, and the contributing guide gives the GitHub command. The boundary check's exemptions for
these scripts go.

## Acceptance criteria

- [ ] Given a merge without a hand-off commit and no `gh` on the `PATH`, when the release-notes
      sensor runs, then it reads the merge message and says so.
- [ ] Given the same, when the work-measures sensor runs, then it reports the rounds as unknown
      and reads the hours from git.
- [ ] Given a merge whose subject is not GitHub's, when either sensor runs, then it lists that
      merge, by its subject.
- [ ] Given the template, when the boundary check runs, then it exempts none of the three scripts.

## Read first

- Touches: `scripts/sensor-release-notes.sh`, `scripts/test-sensor-release-notes.sh`,
  `scripts/sensor-work-measures.sh`, `scripts/test-sensor-work-measures.sh`,
  `scripts/ready-for-main.sh`, `scripts/test-ready-for-main.sh`, `scripts/check-all.sh` (their
  `# On instruction:` lines), `CONTRIBUTING.md` (Integration branches, Cutting a release), the
  design-revision skill (the Measures sources), the boundary check's table
- `find_handoff` in `scripts/lib/git.sh`.

## Blocked by

- docs/plan/host-adapter/02-a-check-holds-the-boundary.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. The
self-tests decide each criterion, and a wrong result costs one revert.
