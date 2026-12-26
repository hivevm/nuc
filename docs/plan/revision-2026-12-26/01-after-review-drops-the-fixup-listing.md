# Ticket: the after-review guide drops its listing of fixups left unfolded

## What to build

The bullet of `.agents/skills/review/after-review.md` that has the implementer run
`git log --oneline -E --grep='^(fixup|amend)! ' <base>..` after the autosquash, and fold what it
prints, is a skill step that three checks make needless:

- `nuc branch ready` refuses a fixup the rework left before the push into `main`
  ([Integration branches](../../../CONTRIBUTING.md#integration-branches), step 7);
- the rule `history/fixups` of `nuc gate --ci` refuses a pull request into `main` that carries a
  commit whose subject starts with `fixup! `, `squash! `, or `amend! `;
- the rule `hook/push-fixups` refuses the push of such a branch where `nuc.toml` lists it.

No hand-off since the design revision of 2026-12-20 names the listing, and no ADR or criterion
cites the bullet. The design revision of spec v0-16-0-checks-run-by-nuc proposes to drop it
([NUC-design-is-revised §7](../../adr/NUC-design-is-revised.md)). The bullet above it, the form
for git before 2.44, stays: a session that meets the refusal of `nuc branch ready` still folds
with it. The human weighs the drop against a session that learns of an unfolded fixup only at
`nuc branch ready`, later than the listing would show it.

## Acceptance criteria

- [ ] Given `.agents/skills/review/after-review.md`, when it is read, then no step lists the
      fixups left after the autosquash, and the form for git before 2.44 says that
      `nuc branch ready` refuses a fixup it left.
- [ ] Given the tree, when it is searched for `grep='^(fixup|amend)! '`, then nothing but history
      names the listing.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes, and the rule-load sensor
      reports the words of the `review` skill fallen.

## Read first

- Touches: `.agents/skills/review/after-review.md`
- `nuc explain history/fixups`, `nuc explain hook/push-fixups`
- [`CONTRIBUTING.md`, *Integration branches*](../../../CONTRIBUTING.md#integration-branches),
  steps 4 and 7
- The drops proposed in the hand-off of the design revision of 2026-12-26

## Blocked by

- None (can start immediately)

## Mode

with the human: the drop is the human's decision
([NUC-design-is-revised §7](../../adr/NUC-design-is-revised.md)).
