# Ticket: the ADRs of the gate, the host, and the hooks name today's paths

## What to build

The `NUC-` ADRs on integration, the host, the hooks, the container, the releases, and the base
name the commands of `nuc`, its rules, and the paths of today, where they name a script of
`scripts/`. Each correction changes no decision. The template corrects its own base in place, and
the correction carries the text that cites it and its budget lines.

The ADRs: NUC-host-is-an-adapter, NUC-main-only-via-pr, NUC-hooks-run-nuc,
NUC-container-hides-host-daemon, NUC-releases-are-semver-tags, NUC-base-is-fixed, and
NUC-adrs-are-named-by-category, the *Applies to* lines included.

## Acceptance criteria

- [ ] Given these seven ADRs, when they are searched for a path under `scripts/` outside
      `.github/scripts/`, then none remains.
- [ ] Given each correction, when the hand-off is read, then it lists each changed clause and why
      its decision did not change. A clause whose meaning would change is named for the human,
      not corrected.
- [ ] Given the corrected tree, when `nuc gate` runs, then it passes: the blobs, the budget, and
      the citations agree.

## Read first

- Touches: the seven ADRs under `docs/adr/`, `docs/adr/NUC.blobs`, `docs/budget.txt`
- NUC-decisions-are-proposed-then-accepted §4 and §6; NUC-rule-text-is-budgeted
- `nuc explain <rule>` for each rule a correction names in place of a script
- Seam: `nuc gate`

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: a correction that would change a clause's meaning needs the human's decision.
