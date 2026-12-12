# Ticket: The traceability check fails on a Verifies marker split over two lines

## What to build

The traceability check fails, with a key of its own, on a `Verifies:` line that ends in a comma or
in `and` and is followed by a comment line that holds only identifiers (#74). Today such a line is
no marker, and the citation on the second line is lost unseen.

## Acceptance criteria

- [ ] Given a test with `# Verifies: <ID-1>,` and on the next line `# <ID-2>`, when the check runs,
      then it fails on that file and line and ends its line in its key.
- [ ] Given the same with `and` at the end of the first line, when the check runs, then it fails
      the same way.
- [ ] Given a marker on one line followed by a comment line of prose that names an identifier, when
      the check runs, then it passes: only a line of identifiers continues a marker.
- [ ] Given this repository, when `scripts/check-all.sh` runs, then the check passes.

## Read first

- Touches: `scripts/check-traceability.sh`, `scripts/fixtures/check-traceability.txt`,
  `scripts/test-check-traceability.sh`, `.agents/skills/propose-adr/SKILL.md` (section 5:
  step 3, whose reason becomes the check's failure, and the case of step 4's loop that a split
  moved a citation off the marker's line, which the check now catches)
- NUC-decisions-cite-tests, the clause on markers.
- The rows of `scripts/fixtures/check-traceability.txt`, the form of a case.

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR for unattended work, and a new rule of a shipped
check binds every derived project's markers. Stop and hand off when a comment form of a supported
language cannot be told from a marker's continuation in the table's notation.
