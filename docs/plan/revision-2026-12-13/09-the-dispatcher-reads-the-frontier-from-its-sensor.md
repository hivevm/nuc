# Ticket: The dispatching session reads the frontier from its sensor, not from the whole runner

## What to build

Ticket 05 of spec `slim` pointed the skills at the sensor lines of `scripts/check-all.sh`
instead of each sensor. Step 1 of section 1 of `.agents/skills/work-tickets/SKILL.md` now runs
`scripts/check-all.sh --verbose` to read the frontier. That runs every check and self-test:
28 s in the design revision of spec `slim`, about 40 s by the hand-off of #104.
`scripts/sensor-plan-frontier.sh` alone takes under a second, 0 s on the runner's own line. A
dispatching session reads the frontier once per wave, and in parallel work once per ticket that
finishes. The hand-off of #104 names this under *Unsure*.

The convention "A skill points at the runner's sensor line" of `docs/CONVENTIONS.md` lets a skill
name a sensor only for an option the runner does not pass, or for one that runs on instruction.
The human chooses one:

- **An exception.** The skill names `scripts/sensor-plan-frontier.sh` again. The convention adds
  the case: a sensor a skill reads in a loop, where the runner's run costs many times the
  sensor's.
- **The runner runs one sensor.** `scripts/check-all.sh` gains a way to run only the sensors
  named. The skill keeps pointing at the runner. This adds an option to the runner and a case to
  its self-test.

## Acceptance criteria

- [ ] Given a plan with an open ticket, when the dispatching session reads the frontier as
      step 1 says, then the read takes under five seconds on the template.
- [ ] Given `docs/CONVENTIONS.md` and the skill, when both are read, then the skill follows the
      convention.
- [ ] Given the second option, when the self-test of the runner runs, then a case shows that the
      option runs the sensor named and no check.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes, the budget check included.

## Read first

- Touches: `.agents/skills/work-tickets/SKILL.md`, `docs/CONVENTIONS.md`, `scripts/budget.txt`;
  with the second option also `scripts/check-all.sh`, `scripts/test-check-all.sh`
- The header of `scripts/check-all.sh`: what it prints for a sensor, and `--verbose`.

## Blocked by

- None (can start immediately)

## Mode

with the human: the human chooses the option, and a change to the runner touches every gate.
Stop and hand off where the second option needs more than one new option of the runner.

The human chose on 2026-12-14 the first option: the skill names
`scripts/sensor-plan-frontier.sh`, and the convention adds the case of a sensor read in a loop.
