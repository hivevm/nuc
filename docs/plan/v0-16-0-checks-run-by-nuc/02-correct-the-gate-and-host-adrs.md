# Ticket: the ADRs of the gate, the host, and the hooks name today's paths

## What to build

The `NUC-` ADRs on integration, the host, the hooks, the container, the releases, and the base
name the commands of `nuc`, its rules, and the paths of today, where they name a script of
`scripts/` or the runner. The template corrects its own base in place, and the correction carries
the text that cites it and its budget lines.

The ADRs: NUC-host-is-an-adapter, NUC-main-only-via-pr, NUC-hooks-run-nuc,
NUC-container-hides-host-daemon, NUC-releases-are-semver-tags, NUC-base-is-fixed, and
NUC-adrs-are-named-by-category, the *Applies to* lines included.

NUC-host-is-an-adapter changes in meaning. Its clause 2 makes the adapter `.github/` and
`scripts/host/github/`, its clause 3 has the runner discover the adapter's scripts, its *Latitude*
allows `scripts/host/<host>/`, and its *Alternatives considered* rejects the configuration that
now declares the adapter's checks. The human decides the new text of each such clause before it is
written.

## Acceptance criteria

- [ ] Given these seven ADRs, when they are searched for a path under `scripts/` outside
      `.github/scripts/`, for `check-all`, and for "runner", then none remains in a
      *Decision*, *Latitude*, *Enforcement*, or *Applies to* line, and each hit left in *Context* or
      *Alternatives considered* describes the tree before v0.15.0 and is named in the hand-off.
- [ ] Given a clause whose meaning changes, NUC-host-is-an-adapter §2 and §3 among them, when it is
      corrected, then the human decided its new text, and the hand-off names the clause as
      changed in meaning.
- [ ] Given these seven ADRs, when they are searched for the superseded ADR, then each citation
      cites the clause of NUC-checks-run-by-nuc that carries it, by the map of 01's hand-off. A
      sentence that names the old ADR as history names its successor on the same line.
      NUC-hooks-run-nuc cites clause 8 of the old ADR, which has no successor.
- [ ] Given each other correction, when the hand-off is read, then it lists each changed clause and
      why its decision did not change.
- [ ] Given the corrected tree, when `nuc gate` runs, then it passes: the blobs, the budget, and
      the citations agree.

## Read first

- Touches: the seven ADRs under `docs/adr/`, `docs/adr/NUC.blobs`, `docs/budget.txt`
- NUC-decisions-are-proposed-then-accepted §4 and §6; NUC-rule-text-is-budgeted;
  NUC-releases-are-semver-tags §3
- `nuc explain <rule>` for each rule a correction names in place of a script
- Seam: `nuc gate`
- Whichever of 02 and 03 merges second rebases and recomputes its lines of the blob list and the
  budget.

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: the clauses that change in meaning need the human's decision.
