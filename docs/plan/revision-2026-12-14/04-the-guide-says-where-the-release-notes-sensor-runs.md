# Ticket: The contributing guide says where the release-notes sensor runs

## What to build

Ticket 03 of spec `host-adapter` moved the release-notes and work-measures sensors into
`scripts/check-all.sh` and CI, on the human's decision of 2026-12-14. The section on releases of
`CONTRIBUTING.md` still ends: "It reads the commits of every merge since the tag, so it runs on a
human's instruction (NUC-checks-are-bash §7)." The runner runs it on every run. The review of
#106 did not see the sentence, and neither did the convention "A rule changes everywhere it is
stated", which missed the fold line of `CONTRIBUTING.md` step 7 in spec `slim` the same way.

After this ticket, the guide says that the runner runs the sensor and prints its list, and step 2
of a release reads that list, or runs the sensor for `--since <tag>`.

The second miss is evidence for a check, which the revision of `slim` set aside because it would
need a list of retired phrases.
The human chooses whether this ticket writes one:

- **A rule of `scripts/check-docs.sh`.** A sentence of a document that links or names a script
  and says it runs on a human's instruction, or by hand, fails where the runner runs that script.
  It reads prose for a phrase, the smell of ticket 08 of `docs/plan/revision-2026-12-13/`.
- **No check.** The sentence is corrected, and the convention stays the answer.

## Acceptance criteria

- [ ] Given `CONTRIBUTING.md`, when the section on releases is read, then it says the runner runs
      the release-notes sensor, and names no clause of NUC-checks-are-bash §7 for it.
- [ ] Given the tree, when it is searched for a script the runner runs together with "on a
      human's instruction" or "by hand", then no sentence says so of it.
- [ ] With the check: given a fixture document that says a script the runner runs runs on a
      human's instruction, when `scripts/check-docs.sh` runs, then it fails under its key; a row
      of `scripts/fixtures/check-docs-record.txt` holds the case.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.

## Read first

- Touches: `CONTRIBUTING.md`; with the check, `scripts/check-docs.sh`,
  `scripts/test-check-docs.sh`, and `scripts/fixtures/check-docs-record.txt`.
- `git show 43d000a -- scripts/check-all.sh CONTRIBUTING.md`, the commit of ticket 03 of
  `host-adapter`.
- The table of step 5 of the hand-off of the revision of `slim` (`git show caa90c9`), the row on
  stale references.

## Blocked by

- None (can start immediately)

## Mode

with the human: whether a check reads prose for the phrase is the human's choice. Without the
check, the ticket is a correction of one sentence that a session may land alone.
