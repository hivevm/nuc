# Ticket: A Measures line that gathers several branches says one figure the sensor reads

## What to build

Step 6 of the `design-revision` skill says that a `feat/` branch's `Measures:` line gathers its
tickets'. The form of `.agents/skills/review/handoff.md` gives one figure,
`review rounds <n>`, and nothing says how several are gathered. The hand-off of #104 wrote:

```text
- Measures: checks 36 s | review rounds 2 (ticket 01), 4 (tickets 02 to 06, the rebuild included)
```

`scripts/sensor-work-measures.sh` reads the first match of `review rounds [0-9]+` and ignores
the rest of the line. So it reports #104 at 2 rounds of review, where its tickets took 6.
The design revision of spec `slim` read this from the code; it did not run the sensor, which
reads GitHub and runs on the human's instruction.

Build:

- the form says how a gathered line is written: the sum, as `review rounds 6`, with the split
  per branch under *Review*;
- the sensor reports a `Measures:` line it cannot read as one figure as unknown, or reads the
  sum, so that a gathered line is never read as its first part.

## Acceptance criteria

- [ ] Given `handoff.md`, when its `Measures:` field is read, then it says how a line that gathers
      several branches is written.
- [ ] Given a hand-off commit whose `Measures:` line gathers two branches in the form chosen, when
      the work-measures sensor runs on its fixture, then it reports their total.
- [ ] Given a hand-off commit whose line has two `review rounds` figures, when the sensor runs on
      its fixture, then it does not report the first as the whole.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes, the budget check included.

## Read first

- Touches: `.agents/skills/review/handoff.md`, `.agents/skills/design-revision/SKILL.md`
  (step 6), `scripts/sensor-work-measures.sh`, `scripts/test-sensor-work-measures.sh`,
  `scripts/budget.txt`
- `find_handoff` in `scripts/lib/git.sh`, which the sensor reads the hand-off commit by.
- The ticket of host-adapter it waits for rewrites the same sensor and self-test.

## Blocked by

- docs/plan/host-adapter/03-the-core-sensors-read-git-only.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work, and the form of
the hand-off is read by every session. Stop and hand off where the form needs more than one
field changed.
