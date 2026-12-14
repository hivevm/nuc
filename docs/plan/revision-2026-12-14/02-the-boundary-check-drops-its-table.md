# Ticket: The boundary check drops its table of exemptions

## What to build

The table `scripts/boundary.txt` of `scripts/check-boundary.sh` exempted the lines of core
scripts that still called `gh` or named `.github/` while the tickets of spec `host-adapter`
moved them. Those tickets emptied it, and its header says so. A table that is empty for good
prevents nothing, and its machinery stays: the parsing of entries, the keys
`boundary/table:malformed` and `boundary/table:stale`, the step `exempt` of the self-test and its
seven rows, a row whose reason names the table, the self-test's case that the table is empty,
and a sentence of [NUC-host-is-an-adapter §5](../../adr/NUC-host-is-an-adapter.md), with its
*Applies to* and its *Enforcement*.

That ADR cites the table, and the design-revision skill keeps what an ADR cites. The table is
proposed to drop all the same, because the ADR is the template's own: the human corrects
clause 5 in place by NUC-decisions-are-proposed-then-accepted §6, and the citation goes with the
drop.

A line that must break the boundary belongs in the adapter, which clause 2 already says. The
human decided on 2026-12-14 to drop the table
([NUC-design-is-revised §7](../../adr/NUC-design-is-revised.md)). A derived project that needs an
exemption while it moves its own scripts brings one back by an ADR of its own.

## Acceptance criteria

- [ ] Given the tree, when it is searched, then `scripts/boundary.txt`, the keys
      `boundary/table:malformed` and `boundary/table:stale`, the fixture step `exempt`, and the
      self-test's case on the template's own table are gone.
- [ ] Given `scripts/check-boundary.sh`, when its header and its passing message are read, then
      they name no table.
- [ ] Given NUC-host-is-an-adapter, when clause 5, *Applies to*, and *Enforcement* are read, then
      they name the boundary check without a table.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes, and `scripts/check-budget.sh`
      reports the ADR's words fallen.

## Read first

- Touches: `scripts/check-boundary.sh`, `scripts/test-check-boundary.sh`,
  `scripts/fixtures/check-boundary.txt`, `scripts/boundary.txt`,
  `docs/adr/NUC-host-is-an-adapter.md`, `docs/adr/NUC.blobs`, `scripts/budget.txt`.
- The *Proposed drops* of this revision's hand-off.
- Ticket 07 of `docs/plan/revision-2026-12-13/`: the commit of the ADR correction is red alone
  on the budget until that ticket lands.

## Blocked by

- None (can start immediately)

## Mode

with the human: the drop is the human's decision, and it corrects clause 5 of a `NUC-` ADR in
place, which only the human accepts.
