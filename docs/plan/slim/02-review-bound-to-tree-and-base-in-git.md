# Ticket: The review binds through a hand-off commit in git, to a tree and a base

## What to build

The expand step of the hand-off's move into git. After the last review round, a commit with an
empty diff is appended at the head of the branch. Its message carries the hand-off text and the
trailers `Reviewed-tree:` and `Reviewed-base:`: the tree of the last commit a review saw and its
merge base with `main`.

The review-binding sensor reads that commit from git.

- The review binds where the head's tree and merge base equal the trailers.
- Otherwise the sensor lists each commit after the last commit whose tree equals
  `Reviewed-tree`, before the hand-off commit or after it.
- Where no commit has that tree, it reports that only a review of the whole branch binds.

The pull request description still binds through `Reviewed at:` and `Folded from:` beside it, so a
pull request open today stays bound; ticket 03 removes that path.

The ticket proposes the `NUC-` ADR of the hand-off in git, with what it changes in
NUC-main-only-via-pr §5 and
[`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done).
The ADR confirms the appended hand-off commit, since an amend rewrites history, which
NUC-main-only-via-pr §2 keeps with the human. If the ADR chooses another form, the session stops
and revises these criteria with the human before implementing. The `review` skill says how to
write the hand-off commit.

## Acceptance criteria

- [ ] Given a branch whose head is a hand-off commit with the trailers of its tree and base, when
      the sensor runs without a description, then it reports the review as binding.
- [ ] Given that branch folded by topic, with the same tree and base and the hand-off commit kept
      at its head, when the sensor runs, then the review still binds.
- [ ] Given a review of commit X, then fixes F1 and F2 that no review saw, then a hand-off commit
      with the tree of X, when the sensor runs, then it lists F1 and F2.
- [ ] Given a commit with a changed tree after the hand-off commit, when the sensor runs, then it
      lists that commit.
- [ ] Given a branch rebased onto a newer `main`, when the sensor runs, then it reports that only
      a review of the whole branch binds.
- [ ] Given a hand-off commit without one of the two trailers, when the sensor runs, then it names
      the missing trailer.
- [ ] Given a `feat/` branch whose range carries the hand-off commits of the tickets it
      integrates and one of its own at its head, when the sensor runs, then it reads only the one
      at the head; without one at the head, it reports that the branch has no hand-off.
- [ ] Given each existing case of `scripts/test-sensor-review-binding.sh`, when it runs, then it
      passes unchanged.

## Read first

- Touches: `scripts/sensor-review-binding.sh`, `scripts/test-sensor-review-binding.sh`,
  `.github/workflows/review-binding.yml`, `.agents/skills/review/SKILL.md`,
  `.github/PULL_REQUEST_TEMPLATE.md`,
  [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done),
  `docs/adr/NUC-main-only-via-pr.md`, `docs/adr/` (the new ADR), `docs/adr/NUC.blobs`,
  `CONTRIBUTING.md` (*Integration branches*), the baseline file of ticket 01
- The spec `docs/plan/slim/spec.md`, *Implementation decisions*: hand-off in git, expand, migrate,
  contract.
- Golden path: the fixture repositories of `scripts/test-sensor-review-binding.sh`.

## Blocked by

- docs/plan/slim/01-rule-text-grows-only-by-decision.md

## Mode

with the human: the ticket proposes a `NUC-` ADR that changes a rule of `AGENTS.md`, which only
the human accepts. The stop: where the ADR, its review, and the sensor do not fit one session,
the session hands off after the ADR's commits, and the sensor goes on in a ticket of its own.
