# Ticket: A design revision proposes a rule to drop

## What to build

The `design-revision` skill gains a step. The revision names at least one rule, check, or skill
step that prevented nothing since the last revision, and proposes to drop it, or says why none
qualifies. The human decides, and a drop becomes a ticket of the revision. NUC-design-is-revised
states this in a clause corrected in place.

## Acceptance criteria

- [ ] Given NUC-design-is-revised, when it is read, then a clause says that the revision names a
      rule to drop or says why none qualifies, and that the human decides.
- [ ] Given the `design-revision` skill, when the budget check runs, then it passes with the
      skill's baseline no higher than before: the new step replaces text.
- [ ] Given the change, when the plain-rules sensor runs on its commits, then it reports nothing.

## Read first

- Touches: `docs/adr/NUC-design-is-revised.md`, `docs/adr/NUC.blobs`,
  `.agents/skills/design-revision/SKILL.md`, the baseline file of ticket 01
- [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done):
  "The design revision drops what prevented nothing".

## Blocked by

- docs/plan/slim/05-skills-read-the-runners-sensor-lines.md

## Mode

with the human: it changes a clause of a `NUC-` ADR, which the human accepts.
