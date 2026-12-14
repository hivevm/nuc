# Ticket: The review of a rebuild by topic follows NUC-main-only-via-pr, and the fold line goes

## What to build

Step 7 of the integration branches in `CONTRIBUTING.md` still says two things that spec `slim`
made untrue or unsure:

- "Only a rebuild that is a fold takes its fold line instead". Ticket 03 of `slim` removed the
  fold line, `Folded from:`, everywhere else. The sentence was left stale.
- "A rebuild that reorders commits or splits them, such as into a commit of ADRs, needs the
  review of step 5." Since ticket 02 of `slim`,
  [NUC-main-only-via-pr §5](../../adr/NUC-main-only-via-pr.md) and
  [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done) bind a review while the
  head keeps the reviewed tree and base. A rebuild by topic on an unchanged `main` keeps both, so
  the binding holds, and `scripts/sensor-review-binding.sh` reports it bound. Where `AGENTS.md`
  and `CONTRIBUTING.md` disagree, `AGENTS.md` governs.

The design revision of spec `slim` proposes the drop of the second sentence, under
[NUC-design-is-revised §7](../../adr/NUC-design-is-revised.md). Evidence: round 4 of #104 reviewed
its rebuild under this step. It found stale commit hashes in the hand-off text and one nit, a
pointer that landed with the topic of ticket 05 instead of 03. It found nothing in the tree. It
did not find the commit of ADRs only that was red alone, which the hand-off already named. No ADR
or criterion cites the step.

The human decided on 2026-12-13 to drop it. A rebuild that keeps the tree and the base keeps the
review, as the ADR says. Step 7 keeps its rule that commits of ADRs only come before their code,
and points at step 5 only for a rebuild that changes the tree or the base. Section 1 of the
`review` skill, which asks a review of the whole branch after any rework but a fold, is to say
the same. The fold line goes too.

## Acceptance criteria

- [ ] Given `CONTRIBUTING.md`, when it is searched for "fold line" and `Folded from`, then neither
      stands.
- [ ] Given step 7 of the integration branches, section 1 of the `review` skill, and
      NUC-main-only-via-pr §5, when they are read side by side, then they say the same of when a
      rebuild needs a review.
- [ ] Given the drop, when `git diff --stat` is read, then `CONTRIBUTING.md` loses more lines than
      it gains.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes, the budget check included.

## Read first

- Touches: `CONTRIBUTING.md` (Integration branches, steps 5 and 7), `.agents/skills/review/SKILL.md`
  (section 1, the review after a rework), `scripts/budget.txt`
- Section 5 of `.agents/skills/review/SKILL.md`, the hand-off commit and what keeps its review.
- The convention "A rule changes everywhere it is stated" of `docs/CONVENTIONS.md`.

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work.
Stop and hand off where a text contradicts the drop beyond step 5 and step 7 of the integration
branches, section 1 of the review skill, NUC-main-only-via-pr §5, and section 5 of `AGENTS.md`,
which already agrees.
