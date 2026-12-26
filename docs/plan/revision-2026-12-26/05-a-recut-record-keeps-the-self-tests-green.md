# Ticket: a re-cut record keeps the self-tests green

## What to build

Up to v0.14.5, `scripts/test-normalize-tree.sh` ran the map script of the normalization on a copy
of the template's tree, moving every ADR to a new identifier, and held that every other self-test
still passed in the copy. So no self-test carried a literal identifier of the record, which a
re-cut breaks. Its header named it the costliest self-test, and it ran by its inputs, on `main`,
and weekly. v0.15.0 removed it with the runner. The
spec v0-16-0-checks-run-by-nuc decided that it stays gone and that its fixture cases remain.

The hand-offs of hivevm/nuc#177 and #178 both name what that leaves open: nothing now stops a
self-test from carrying such an identifier, and only the convention *A self-test asserts what it
builds* of [`docs/CONVENTIONS.md`](../../CONVENTIONS.md) asks it. Both left it to the human, for a
backlog entry or a finding, and neither filed one.

The work decides with the human whether the guard comes back, and how:

- a declared check of `nuc.toml` that runs `.agents/skills/normalize/remap.sh` with a fixture map
  on a copy of the tree, and then the declared self-tests on that copy;
- or a case of `.agents/skills/normalize/test-remap.sh` that does the same at its seam;
- or nothing, and the convention stays the only guard, which the hand-off says.

A declared check runs on every run of `nuc gate`
([NUC-checks-run-by-nuc §2](../../adr/NUC-checks-run-by-nuc.md)). The cost of the
copy and of a second run of the self-tests is measured before the choice.

## Acceptance criteria

- [ ] Given the guard the human chose, when a self-test carries a literal identifier of a `NUC-`
      ADR that the fixture map moves, then it fails; it was seen to fail so.
- [ ] Given the guard, when `nuc gate` runs on the template's tree, then it passes, and the seconds
      it adds are named in the hand-off.
- [ ] Given the human's choice of nothing, when the hand-off is read, then it says why, and
      this ticket's file is deleted.

## Read first

- Touches: `.agents/skills/normalize/test-remap.sh`, `nuc.toml`
- The whole-tree self-test at v0.14.5: `git show v0.14.5:scripts/test-normalize-tree.sh`
- [`docs/CONVENTIONS.md`](../../CONVENTIONS.md), the entry *A self-test asserts what it builds*
- The doubts of the hand-off commits of #177 and #178
- Seam: the fixture copy of `.agents/skills/normalize/test-remap.sh`

## Blocked by

- None (can start immediately)

## Mode

with the human: the spec of v0.16.0 decided that the guard stays gone, so its return is the
human's decision.
