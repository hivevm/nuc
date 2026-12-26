# Ticket: the ADRs of the record and of the work name today's paths

## What to build

The `NUC-` ADRs on documents, decisions, tests, procedures, planning, revision, the rule budget,
and learning from projects name the commands of `nuc`, its rules, and the paths of today, where
they name a script of `scripts/`. Each correction changes no decision.

The ADRs: NUC-documents-are-fixed, NUC-decisions-are-proposed-then-accepted,
NUC-decisions-cite-tests, NUC-procedures-are-skills, NUC-large-work-is-planned,
NUC-design-is-revised, NUC-rule-text-is-budgeted (the baseline is `docs/budget.txt`), and
NUC-template-learns-from-projects (its red commits sensor has no successor).

## Acceptance criteria

- [ ] Given these eight ADRs, when they are searched for a path under `scripts/` outside
      `.github/scripts/`, then none remains.
- [ ] Given a clause that named the red commits sensor or the whole-tree remap self-test, when it
      is corrected, then it names what decides it now, or the human has decided that it drops.
- [ ] Given each correction, when the hand-off is read, then it lists each changed clause and why
      its decision did not change.
- [ ] Given the corrected tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: the eight ADRs under `docs/adr/`, `docs/adr/NUC.blobs`, `docs/budget.txt`
- NUC-decisions-are-proposed-then-accepted §4 and §6; NUC-rule-text-is-budgeted
- Seam: `nuc gate`

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: a correction that would change a clause's meaning needs the human's decision.
