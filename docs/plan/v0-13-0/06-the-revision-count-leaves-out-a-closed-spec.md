# Ticket: The revision count leaves out the changes of a closed spec

## What to build

The revision-due sensor leaves out the changes a spec's closure covers: the commits of that
spec's tickets up to the commit that deleted its `spec.md`, which its own revision surveyed (#77),
as the human decided. It counts the rest as today. NUC-design-is-revised §4, which defines the
count, says so; the template corrects the clause in place, with its line in `docs/adr/NUC.blobs`.

A commit belongs to a spec in three cases, each read the way this repository's history writes it:

- It deletes one of the spec's ticket files or its `spec.md`.
- A merge brings it in whose message names a branch `ticket/<spec>/...`, or whose range deletes
  the spec's `spec.md`. A ticket lands as several commits through its pull request, and only one
  of them deletes the file. A merge of a `feat/` branch does not count by its range, since it
  carries topics of no spec too.
- Its message names tickets of the spec as `ticket <NN> of <spec>` or `tickets <NN>, <NN> and
  <NN> of <spec>`, or the spec as `spec <spec>`. This is how a topic of a rebuilt `feat/` branch
  names the tickets it folds. A list of numbers without the spec names none, and the spec's name
  inside a longer word, such as an ADR identifier, names nothing.

A change that none of these ties to a spec counts. The commits left out also leave the directories
the sensor lists once the revision is due. The commit that deletes `spec.md`, and each commit
its merge brings in, belongs to the spec too: the spec's revision changed them.

## Acceptance criteria

- [ ] Given a line, a spec whose tickets made 30 changes outside `docs/` and which was closed by
      deleting its `spec.md`, and 10 other changes, when the sensor runs, then it counts 10.
- [ ] Given a closed spec whose ticket landed through a merge as two commits, only one of them
      deleting the ticket file, when the sensor runs, then it leaves out both.
- [ ] Given a merge of a `feat/` branch that deletes a ticket file of a closed spec and carries a
      topic whose message names that ticket and a topic that names nothing, when the sensor runs,
      then it leaves out the first and counts the second.
- [ ] Given a change whose message is `ticket 03 of <spec>` of a closed spec, when the sensor
      runs, then it leaves it out; given one whose message names `NUC-<spec>`, it counts it.
- [ ] Given a topic whose message is `tickets 01 and 02 of <spec>`, when the sensor runs, then it
      leaves it out.
- [ ] Given a due revision, when the sensor lists the directories, then a directory only the
      left-out commits touched is not among them.
- [ ] Given a spec that is not closed, when the sensor runs, then its tickets' changes count.
- [ ] Given a closed spec whose tickets all landed before the line's commit, when the sensor
      runs, then it counts as without that spec: a change before the line never counts, so
      leaving it out reduces nothing.
- [ ] Given a change after the line whose message names no spec and which deletes no ticket
      file, when the sensor runs, then it counts.
- [ ] Given NUC-design-is-revised §4, when it is read, then it states what the count leaves out,
      and `docs/adr/NUC.blobs` holds the file's new blob.

## Read first

- Touches: `scripts/sensor-revision-due.sh`, `scripts/test-sensor-revision-due.sh`,
  `docs/adr/NUC-design-is-revised.md`, `docs/adr/NUC.blobs`, `docs/ARCHITECTURE.md` (the line
  that describes the count),
  `.agents/skills/design-revision/SKILL.md` (step 1, where a revision without a spec takes over
  what a spec's revision found)
- NUC-design-is-revised §4–§6; NUC-base-is-fixed §2.
- How a change names its spec or ticket, as `design-revision` step 1 reads it since v0.12.3.

## Blocked by

- docs/plan/v0-13-0/02-a-fold-that-keeps-the-reviewed-tree-keeps-its-review.md

## Mode

with the human: it corrects a `NUC-` clause, which only the human accepts, and the template has no
harness ADR for unattended work. Stop and hand off when a ticket's commits cannot be told from
other commits by these three readings.
