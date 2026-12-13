# Ticket: The step for the citations left at an acceptance keeps only what the docs check does not decide

## What to build

Section 5, step 5 of `.agents/skills/propose-adr/SKILL.md`, "The citations left", landed with
the patch v0.12.4, before a check decided it. It has the session list every citation of an old ADR
left after the move with `git grep`, sorts the hits into five kinds that stay, and moves any other
by hand.

Since ticket 07 of v0-13-0, the rule `docs/adr-refs` of `scripts/check-docs.sh` fails, with the
reason `inactive`, on each citation of a superseded or rejected ADR outside `docs/adr/` whose line
does not name the successor. Step 8 of section 3 runs that check, and so does every commit. Of the
five kinds that stay, only one is still the session's to judge: a hit in a proposed ADR, which the
hand-off names. The others the check leaves alone by its own scope, or by the successor on the
line. The step also restates the hand-over of `docs/SPECIFICATION.md` that step 2 already gives.

A rule in prose is the fallback for what no check can decide, and an older one a newer check makes
needless is dropped ([`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done)). The
design revision of 2026-12-13 proposes the drop.

Step 5 shrinks to:

- run the docs check after the move, and move each `docs/adr-refs` hit of the reason `inactive` to
  the successor, except one in `docs/SPECIFICATION.md`, which step 2 hands to the human;
- name in the hand-off each citation of an old ADR in a proposed ADR, which no check reads.

The human decided on 2026-12-13 to shrink the step, as described here.

## Acceptance criteria

- [ ] Given section 5 of the skill, when step 5 is read, then it names the docs check for the
      citations outside `docs/adr/`, and keeps by hand only the citations in a proposed ADR.
- [ ] Given the skill and `.agents/skills/normalize/SKILL.md`, when each is searched for the
      kinds of hit step 5 listed, then no other step restates a kind the step dropped.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.
- [ ] Given the change, when `git diff --stat` is read, then the skill loses more lines than it
      gains.

## Read first

- Touches: `.agents/skills/propose-adr/SKILL.md`
- [NUC-adrs-are-named-by-category §6](../../adr/NUC-adrs-are-named-by-category.md), which the
  rule `docs/adr-refs` holds.
- The header of `scripts/check-docs.sh`, the rule `docs/adr-refs`, its reason `inactive`, and
  which files it leaves alone (`docs/adr/`, a file marked `linguist-generated`, a pinned file).

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work, and no test
decides a step of a skill; the reviewer judges it. Stop and hand off where a kind of hit turns up
that the step keeps today and the check neither fails nor leaves alone by its scope.
