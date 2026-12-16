# Ticket: The revision count leaves out the fixup, squash, and amend commits

## What to build

`scripts/sensor-revision-due.sh` counts every commit outside `docs/` since the last design
revision, merges excluded, as [NUC-design-is-revised §4](../../adr/NUC-design-is-revised.md)
defines a change. A `feat/` branch may carry its fixes as `fixup!`, `squash!`, and `amend!`
commits until its rebuild by topic folds them into the commits they name; the fixups check refuses
them only in a pull request into `main`. On the branch, the sensor counts each of them as a change,
and after the rebuild the same work counts fewer: the count falls when the branch is squashed, and
calls a revision due earlier than the work warrants. The finding hivevm/nuc#116 measured 49
changes on one branch, 20 of them `fixup!` or `amend!` commits.

Two parts, in this order:

1. **The ADR.** Clause 4 of NUC-design-is-revised says what a change is, so it changes first: a
   commit whose subject starts with `fixup! `, `squash! `, or `amend! ` is no change, since the
   rebuild folds it into the commit it names. The template corrects its own `NUC-` ADRs in place
   ([NUC-decisions-are-proposed-then-accepted §6](../../adr/NUC-decisions-are-proposed-then-accepted.md)),
   with its line of `docs/adr/NUC.blobs` and, where the words rise, of `scripts/budget.txt`. The
   session proposes the wording, and the human accepts it before the sensor changes.
2. **The sensor.** It leaves out each commit with such a subject, the subjects
   `scripts/check-fixups.sh` reads, from the count and from the directories it lists, and says in
   its report how many it left out.

## Acceptance criteria

- [ ] Given the session starts, when it has read clause 4 of that ADR, then it brings the human
      the corrected wording of the bullet that defines a change, and the ADR commit holds the
      wording the human accepted, before any commit of the sensor.
- [ ] Given two commits outside `docs/` since the line, and three more whose subjects start with
      `fixup! `, `squash! `, and `amend! `, when the sensor runs, then it counts 2 changes and its
      report says that it left out 3 fixups.
- [ ] Given a commit outside `docs/` whose subject holds the word later, as
      `docs: fixup! in the middle`, or starts with `fixup:`, when the sensor runs, then it counts
      that commit as a change.
- [ ] Given a due revision, a directory `a/` that two changes touched, and a directory `b/` that
      only fixups touched, when the sensor lists the directories, then it lists `a/` with 2 changes
      and does not list `b/`.
- [ ] Given a history without fixups, when the sensor runs, then its report is the one it printed
      before the change; the existing cases of `scripts/test-sensor-revision-due.sh` pass as pins.
- [ ] Each new case is seen to fail against the sensor before the change.
- [ ] The hand-off names under "A derived project acts on" that clause 4 of NUC-design-is-revised
      changes, with its line of `NUC.blobs`, and that the count leaves out fixups, so a project's
      count on a `feat/` branch may fall. The issue hivevm/nuc#116 is the human's to close with a
      link to the merge.

## Read first

- Touches: `docs/adr/NUC-design-is-revised.md` (clause 4 and its Enforcement), `docs/adr/NUC.blobs`,
  `scripts/budget.txt`, `scripts/sensor-revision-due.sh` (its count and its header),
  `scripts/test-sensor-revision-due.sh`
- ADRs: [NUC-design-is-revised §4](../../adr/NUC-design-is-revised.md); run
  `scripts/sensor-binding-adrs.sh --sections` for the rest
- Golden path: how the sensor already leaves out the changes of a closed spec, which clause 4 also
  names, and says how many in its report; the subject test of `scripts/check-fixups.sh`
- Source: the finding hivevm/nuc#116
- Seam: the fixture repositories of `scripts/test-sensor-revision-due.sh`

## Blocked by

- None (can start immediately)

## Mode

with the human: it corrects clause 4 of a `NUC-` ADR, whose wording only the human accepts. Once the
human has accepted it, the sensor's part may run without a stop.
