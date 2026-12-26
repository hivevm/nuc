# Ticket: a take-up writes no convention about the template's own files into a project

## What to build

The template's `docs/CONVENTIONS.md` holds entries about files only the template writes, and each
take-up of a release carries them into a derived project's conventions:

- "A check's cases are a table" speaks of checks whose messages end in rule keys, which a project
  does not write. The rule `docs/check-tables` decides that such a check has a table its self-test
  reads; the order of case before code and a case that expects the key, not the wording, no check
  decides.
- "A skill points at the gate's sensor line" governs how a skill is written. A project without
  skills of its own drops it, and the next take-up puts it back (hivevm/nuc#176).
- "A self-test decides by what it sees, never by the clock" cites a self-test of the template's
  (hivevm/nuc#78), which hivevm/nuc#165 names too. A project's own `[[check]]` scripts carry
  self-tests of their own.

"A self-test asserts what it builds", which neither issue names, stays.

After this ticket, a take-up writes into a project's conventions only the entries the human
keeps there. An entry about the template's own files lives where only the template carries it,
or goes. The human chooses, before the work starts:

- for "A check's cases are a table": delete it, or move it with what no check decides;
- for "A skill points at the gate's sensor line": move it into the guidance for writing a skill,
  such as NUC-procedures-are-skills by a correction in place or a skill's own file, or into a file
  only the template's repository carries;
- for "A self-test decides by what it sees, never by the clock": keep it, since a project's own
  `[[check]]` scripts carry self-tests, or treat it as the two above;
- for an entry a project dropped: the notes of the next release say that it stays dropped, or,
  as hivevm/nuc#176 proposes too, every take-up lists each shipped entry the project's document
  lacks and asks the human before it adds one.

The cause is hivevm/nuc#165, beyond its citation part, which v0.16.0 settled, and hivevm/nuc#176.

## Acceptance criteria

- [ ] Given the template's `docs/CONVENTIONS.md`, when it is read, then no entry the human chose
      to move or delete stands in it, and the other entries stand unchanged.
- [ ] Given an entry the human chose to move, when the place it moved to is read, then it says
      the same, and the place is one that a take-up does not write into a project's conventions.
- [ ] Given the tree, when it is searched for the titles of the moved and deleted entries, then
      nothing but history and the new place names them, and every link to their old place is
      moved.
- [ ] Given a clone of a derived project on v0.16.0 that dropped one of the entries, when
      `nuc upgrade` runs and step 5 of the draft notes of the next release is followed, then the
      entry stays dropped, by the way the human chose.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes, and each line of
      `docs/budget.txt` the move changes is set to its count, a raised one named in the hand-off
      for the human to accept.

## Read first

- Touches: `docs/CONVENTIONS.md`, the place the human chooses for each moved entry,
  `docs/budget.txt`, and the draft notes of the next release under `.scratch/`
- hivevm/nuc#165 and hivevm/nuc#176, with their proposals
- [NUC-documents-are-fixed §6](../../adr/NUC-documents-are-fixed.md), the conventions;
  [NUC-procedures-are-skills](../../adr/NUC-procedures-are-skills.md), if the skill entry moves
  there; [NUC-rule-text-is-budgeted](../../adr/NUC-rule-text-is-budgeted.md), if an entry moves
  into a skill or a `NUC-` ADR
- [NUC-releases-are-semver-tags §6](../../adr/NUC-releases-are-semver-tags.md), the take-up
- `nuc explain docs/check-tables`
- The take-up steps of the v0.16.0 notes, step 5, which takes up the changes to
  `docs/CONVENTIONS.md`: `gh release view v0.16.0`

## Blocked by

- None (can start immediately)

## Mode

with the human: where each entry goes, and how a dropped entry stays dropped, are the human's
choices, and a correction in place of a `NUC-` ADR follows
NUC-decisions-are-proposed-then-accepted.
