# Ticket: the ADRs of the record and of the work name today's paths

## What to build

The `NUC-` ADRs on documents, decisions, tests, procedures, planning, revision, the rule budget,
and learning from projects name the commands of `nuc`, its rules, and the paths of today, where
they name a script of `scripts/` or the runner.

The ADRs: NUC-documents-are-fixed, NUC-decisions-are-proposed-then-accepted,
NUC-decisions-cite-tests, NUC-procedures-are-skills, NUC-large-work-is-planned,
NUC-design-is-revised, NUC-rule-text-is-budgeted (the baseline is `docs/budget.txt`), and
NUC-template-learns-from-projects (its red commits sensor has no successor).

The evidence "a commit that was red alone" goes with the red commits sensor, as the human decided
on 2026-12-26. It leaves NUC-design-is-revised §3 (*Filing*), a change in meaning, and with it the
design-revision skill and the issue template of findings, which follow the ADR.

## Acceptance criteria

- [ ] Given these eight ADRs, when they are searched for a path under `scripts/` outside
      `.github/scripts/`, for `check-all`, and for "runner", then none remains in a
      *Decision*, *Latitude*, *Enforcement*, or *Applies to* line, and each hit left in *Context* or
      *Alternatives considered* describes the tree before v0.15.0 and is named in the hand-off.
- [ ] Given a clause that names the red commits sensor, the whole-tree remap self-test, or a commit
      that was red alone, when it is corrected, then it names what decides it now, or it drops, and
      the hand-off names it as changed in meaning.
- [ ] Given the design-revision skill and `.github/ISSUE_TEMPLATE/template-finding.md`, when they
      list the evidence or the measures of a finding, then they name no commit red alone.
- [ ] Given these eight ADRs, when they are searched for the superseded ADR, then each citation
      cites the clause of NUC-checks-run-by-nuc that carries it, by the map of 01's hand-off. A
      sentence that names the old ADR as history names its successor on the same line.
- [ ] Given each other correction, when the hand-off is read, then it lists each changed clause
      and why its decision did not change.
- [ ] Given the corrected tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: the eight ADRs under `docs/adr/`, `docs/adr/NUC.blobs`, `docs/budget.txt`,
  `.agents/skills/design-revision/`, `.github/ISSUE_TEMPLATE/template-finding.md`
- NUC-decisions-are-proposed-then-accepted §4 and §6; NUC-rule-text-is-budgeted;
  NUC-releases-are-semver-tags §3
- Seam: `nuc gate`
- Whichever of 02 and 03 merges second rebases and recomputes its lines of the blob list and the
  budget.

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: a clause that changes in meaning needs the human's decision.
