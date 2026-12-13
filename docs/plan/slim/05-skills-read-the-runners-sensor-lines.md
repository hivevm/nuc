# Ticket: The skills read the check runner's sensor lines instead of naming each sensor

## What to build

The check runner already prints one line per sensor it runs, and `--verbose` prints the detail.
The skills `review`, `work-tickets`, `propose-adr`, and `design-revision` point at that output
wherever they name a sensor the runner runs with the options they need. A skill names a sensor
itself only where it passes an option the runner does not, or where the sensor runs on
instruction. The budget check's baselines record the cut in the same change.

## Acceptance criteria

- [ ] Given the four skills, when each mention of a `scripts/sensor-*.sh` is listed, then each one
      left passes an option the runner does not pass, or names a sensor that runs on instruction;
      the hand-off lists them.
- [ ] Given the four skills, when the budget check runs, then it passes, with their baselines
      below those of ticket 04.
- [ ] Given the change, when the docs check runs, then its link and skill-pointer rules pass.

## Read first

- Touches: `.agents/skills/review/SKILL.md`, `.agents/skills/work-tickets/SKILL.md`,
  `.agents/skills/propose-adr/SKILL.md`, `.agents/skills/design-revision/SKILL.md`, the baseline
  file of ticket 01
- The header of `scripts/check-all.sh`: what it prints per sensor, and its `# On instruction:`
  lines.

## Blocked by

- docs/plan/slim/04-context-prints-only-what-binds.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. A wrong result
costs one revert.
