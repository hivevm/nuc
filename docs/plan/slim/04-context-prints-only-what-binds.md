# Ticket: The binding ADRs sensor prints only the prose a session must match

## What to build

With `--sections`, the binding ADRs sensor prints, of each ADR whose *Applies to* paths alone do
not decide, only the prose items of that field. The paths, rule keys, and file names of the field,
which the sensor has already matched, are left out.
[`AGENTS.md` §2](../../../AGENTS.md#2-start-here)
says it in fewer words. The budget check's baseline for `AGENTS.md` records the cut in the same
change.

The binding ADRs' own Decision and Enforcement stay as they are; shortening them is the
normalization's.

## Acceptance criteria

- [ ] Given the template's tree, when the sensor runs with `--sections --path
      scripts/check-all.sh`, then its part on the ADRs that paths do not decide prints no path and
      no rule key that the sensor matches; a token it does not match, such as a glob, stays.
- [ ] Given the same run, when its words are counted, then that part is shorter than on `main`
      before the ticket; the hand-off names both counts.
- [ ] Given each existing case of `scripts/test-sensor-binding-adrs.sh` that is not about that
      part, when it runs, then it passes unchanged; each changed case is named in the hand-off.

## Read first

- Touches: `scripts/sensor-binding-adrs.sh`, `scripts/test-sensor-binding-adrs.sh`,
  [`AGENTS.md` §2](../../../AGENTS.md#2-start-here), the baseline file of ticket 01
- The header of `scripts/sensor-binding-adrs.sh`; `scripts/lib/adr.sh`.

## Blocked by

- docs/plan/slim/03-the-description-binding-and-fold-rules-go.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. The self-test
decides each criterion, and a wrong result costs one revert.
