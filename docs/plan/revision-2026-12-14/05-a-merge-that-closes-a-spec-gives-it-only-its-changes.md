# Ticket: A merge that closes a spec gives it only its changes

## What to build

`scripts/sensor-revision-due.sh` leaves out of the count the changes a closed spec covers
([NUC-design-is-revised §4](../../adr/NUC-design-is-revised.md)). The clause gives a spec each
commit of "the merge that brings the closing commit in", unless that merge is of a `feat/`
branch, and the sensor does as the clause says. The defect is in the clause.

#106 merged a branch `ticket/host-adapter/01-…` that carried the design revision of spec `slim`,
which closes `slim`, and then the six tickets of spec `host-adapter`, as one collecting pull
request. The rule gave all of it to `slim`. On `main` at 76df684, before the revision of
`host-adapter` ran, the sensor said "12 changes of the closed spec slim are left out", where the
tickets of `slim` are six. The six changes of `host-adapter` left the count before any revision
had surveyed them: the revision of `slim` read that spec as context only. Had this revision not
been run, nothing would have counted them.

After this ticket, a change the closing merge brings in counts for its spec only where no other
rule names another spec for it: the merge of a branch `ticket/<other>/`, a ticket file of
`docs/plan/<other>/` it deletes, or a message that names `<other>`. A change some other rule
gives to an open spec stays in the count until that spec closes.

## Acceptance criteria

- [ ] Given a fixture where one merge of a branch `ticket/b/01-x` brings the commit that deletes
      `docs/plan/a/spec.md` and a commit that deletes `docs/plan/b/01-x.md` and touches a file
      outside `docs/`, and `docs/plan/b/spec.md` is open, when the sensor runs, then that commit
      counts.
- [ ] Given the same fixture after a commit that deletes `docs/plan/b/spec.md`, when the sensor
      runs, then the commit is left out, for `b`.
- [ ] Given a closing merge whose changes name no other spec, when the sensor runs, then each is
      left out for the spec it closes, as today.
- [ ] Given NUC-design-is-revised §4, when it is read, then a change the closing merge brings in
      is the closing spec's only where no other part of the clause names another spec for it.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes, and the sensor names the specs
      it left out, each with its own changes.

## Read first

- Touches: `docs/adr/NUC-design-is-revised.md`, `docs/adr/NUC.blobs`, `scripts/budget.txt`,
  `scripts/sensor-revision-due.sh`, `scripts/test-sensor-revision-due.sh`.
- Ticket 07 of `docs/plan/revision-2026-12-13/`: the commit of the ADR correction is red alone
  on the budget until that ticket lands.
- The header of `scripts/sensor-revision-due.sh`, the four rules that give a change to a spec.
- `git log --first-parent --oneline 522d461..76df684` and `git log --oneline 522d461..caa90c9`:
  the merge of the evidence and what it carried.

## Blocked by

- None (can start immediately)

## Mode

with the human: it corrects [NUC-design-is-revised §4](../../adr/NUC-design-is-revised.md) in
place, which only the human accepts, and the commit of ADRs comes before the code for the human's
review. Stop and hand off where the history does not show which spec a change belongs to.
The human agreed on 2026-12-14 to the correction in place; the text is reviewed once, with the
other ADR text of this revision, before the code.
