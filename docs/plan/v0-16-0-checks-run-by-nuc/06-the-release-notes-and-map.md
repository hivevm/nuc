# Ticket: the release branch of v0.16.0, its notes, and its map

## What to build

The pull request that lands v0.16.0 moves the release line and carries notes the human tags with.
The notes say what changed and what a derived project does to take it up:

- the map from each clause of NUC-checks-are-bash to its home in NUC-checks-run-by-nuc;
- each `NUC-` clause that changed in meaning, so that a project supersedes its own ADR that cites
  one;
- the corrected `NUC-` ADRs, which a project replaces whole;
- the minimum `nuc` 0.13.0;
- `not_gates` as the successor of the v0.15.0 workaround that turned `github/check-lists` off;
- that v0.16.0 absorbs the v0.15.1 the notes of v0.15.0 announced;
- that it is a minor where NUC-releases-are-semver-tags §3 gives a major, and the steps a project
  takes.

## Acceptance criteria

- [ ] Given the release branch, when `nuc gate` runs, then it passes, and the README's release
      line names v0.16.0.
- [ ] Given the release branch, when `nuc.toml` and the Dev Container lock are read, then they ask
      for `nuc` 0.13.0.
- [ ] Given the notes, when a project on v0.15.0 follows them, then each step names its files,
      the map covers each of the old ADR's nine clauses, and each clause changed in meaning is
      named.
- [ ] Given the release-notes sensor, when it runs on the branch, then each merge since v0.15.0
      appears in the notes or is named in the hand-off as not worth a line.

## Read first

- Touches: `README.md` (the section *Template*), the release branch's hand-off
- NUC-releases-are-semver-tags §2, §3, §6, and §7
- The map of 01 and the clause lists of 02 and 03: `git log --format=%B v0.15.0..origin/main`,
  the hand-off commits of 01, 02, and 03
- The notes of v0.15.0 (`gh release view v0.15.0`) as prior art
- `nuc sense release-notes`
- Seam: `nuc gate`

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/02-correct-the-gate-and-host-adrs.md
- docs/plan/v0-16-0-checks-run-by-nuc/03-correct-the-record-and-work-adrs.md
- docs/plan/v0-16-0-checks-run-by-nuc/04-the-guides-name-nuc.md
- docs/plan/v0-16-0-checks-run-by-nuc/05-setup-leaves-a-green-gate.md

## Mode

with the human: only the human cuts a release.
