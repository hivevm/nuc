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
need a list of retired phrases. The human decided on 2026-12-14 against a check: it would read
prose for a phrase, the smell of ticket 08 of `docs/plan/revision-2026-12-13/`. In its place, the
`review` skill gains one step: where a change moves a script into or out of the runner, or onto
or off an `On instruction:` line, the review searches every document for the script's name.

## Acceptance criteria

- [ ] Given `CONTRIBUTING.md`, when the section on releases is read, then it says the runner runs
      the release-notes sensor, and names no clause of NUC-checks-are-bash §7 for it.
- [ ] Given the tree, when it is searched for a script the runner runs together with "on a
      human's instruction" or "by hand", then no sentence says so of it.
- [ ] Given the `review` skill, when its steps are read, then one says that a change of where a
      script runs searches the documents for the script's name, and names the mistake it prevents.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes, the budget check included.

## Read first

- Touches: `CONTRIBUTING.md`, `.agents/skills/review/SKILL.md`, `scripts/budget.txt`.
- `git show 43d000a -- scripts/check-all.sh CONTRIBUTING.md`, the commit of ticket 03 of
  `host-adapter`.
- The table of step 5 of the hand-off of the revision of `slim` (`git show caa90c9`), the row on
  stale references.

## Blocked by

- None (can start immediately)

## Mode

unattended: the human decided the open choice on 2026-12-14, no ADR changes, and the criteria
are decided by the search and the checks; a wrong sentence is undone by a revert of the commit.
Stop and hand off where the budget check fails on the skill's line and a cut elsewhere in the
skill would change a rule.
