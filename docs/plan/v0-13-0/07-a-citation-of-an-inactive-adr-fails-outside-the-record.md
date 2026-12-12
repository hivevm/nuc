# Ticket: A citation of a superseded or rejected ADR fails outside the ADR record

## What to build

The rule `docs/adr-refs` of `scripts/check-docs.sh` fails, with a reason of its own, on a
citation of a superseded or rejected ADR in a file outside `docs/adr/`, unless the same line also
names its successor (#81, the check part). A ticket, a spec, a code comment, or a document
then never cites a decision that no longer holds as if it bound the work. Inside `docs/adr/` the
record keeps its text, as `propose-adr` section 5 says. `docs/SPECIFICATION.md` is not exempt; the
message says that only a human changes it.

No clause says this yet: NUC-adrs-are-named-by-category §6 holds only that a cited ADR exists,
and NUC-decisions-cite-tests §6 holds it for markers alone. The template corrects
NUC-adrs-are-named-by-category §6 in place, with its line of `docs/adr/NUC.blobs`, so the rule
checks a clause. `propose-adr` section 5 follows: step 2 undoes a move in
`docs/SPECIFICATION.md`, and step 5 keeps such a hit, which this rule now fails. Both steps then
hand those hits to the human, who moves them in the same acceptance, before its checks pass.

The successor the line names is the cited ADR's own, as its status `superseded by <CAT>-<slug>`
says. A
rejected ADR has none, so a citation of it outside `docs/adr/` always fails. The rule reads every
line, headings and table rows included, as `docs/adr-refs` does today. A file marked
`linguist-generated` in `.gitattributes`, such as a generated `CHANGELOG.md`, is exempt, as
the rule `docs/prose-width` exempts it: nobody rewrites it.

## Acceptance criteria

- [ ] Given a ticket under `docs/plan/` that cites a superseded ADR, when the docs check runs, then
      it fails with the file, the line, and the identifier, and ends its line in its key.
- [ ] Given the same line naming the successor too, when the docs check runs, then it passes.
- [ ] Given a citation of a rejected ADR in a code comment, when the docs check runs, then it
      fails.
- [ ] Given a citation of a superseded ADR in a file marked `linguist-generated`, when the docs
      check runs, then it passes.
- [ ] Given a line that cites a superseded ADR and names an ADR in force that is not its
      successor, when the docs check runs, then it fails.
- [ ] Given an accepted or a proposed ADR under `docs/adr/` that cites a superseded one, when the
      docs check runs, then it passes: only the record is exempt, and a superseded ADR is not read
      today either.
- [ ] Given a citation of a superseded ADR in `docs/SPECIFICATION.md`, when the docs check runs,
      then it fails and its message says that only a human lands the change.
- [ ] Given NUC-adrs-are-named-by-category §6, when it is read, then it states the rule, and
      `docs/adr/NUC.blobs` holds the file's new blob.
- [ ] Given `propose-adr` section 5, when steps 2 and 5 are read, then they hand a hit in
      `docs/SPECIFICATION.md` to the human rather than keep it.
- [ ] Given this repository, when `scripts/check-all.sh` runs, then the rule passes.

## Read first

- Touches: `scripts/check-docs.sh` (the rule `docs/adr-refs` and its header item),
  `scripts/fixtures/check-docs-record.txt`, `docs/adr/NUC-adrs-are-named-by-category.md` (clause 6),
  `docs/adr/NUC.blobs`, `.agents/skills/propose-adr/SKILL.md` (section 5, steps 2 and 5)
- NUC-adrs-are-named-by-category §4 and §6;
  [`AGENTS.md` §2](../../../AGENTS.md#2-start-here) (a superseded ADR is no rule);
  NUC-documents-are-fixed §2.
- `propose-adr` section 5, step 5, which sorts the citations this rule then holds.
- The rows of `docs/adr-refs` in `scripts/fixtures/check-docs-record.txt`.

## Blocked by

- docs/plan/v0-13-0/05-the-binding-adrs-sensor-lists-the-paths-a-successor-drops.md

## Mode

with the human: it corrects a `NUC-` clause, which only the human accepts; the template has no
harness ADR for unattended work; and the rule reaches every file of a derived project. Stop and
hand off when a citation that names the successor on another line of the same sentence needs a
reading the line cannot give.
