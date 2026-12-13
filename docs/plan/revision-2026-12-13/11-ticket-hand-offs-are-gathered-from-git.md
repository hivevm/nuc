# Ticket: A feat/ branch gathers its tickets' hand-offs from git, and the copy under .scratch/ goes

## What to build

Three texts have the dispatching session copy each ticket's hand-off draft out of its worktree,
so that the hand-off of the `feat/` branch can gather it:

- step 3 of section 3 of `.agents/skills/work-tickets/SKILL.md`, its first two sentences;
- step 2 of the integration branches in `CONTRIBUTING.md`, its last two sentences;
- step 6 there, "from the hand-off drafts of the branches it integrates, which step 2 keeps under
  `.scratch/`".

The copy served the hand-off in a pull request description, which no commit carried. Since
tickets 02 and 03 of spec `slim`, a ticket's hand-off is a commit at the head of its branch.
`git merge --ff-only` brings it onto the `feat/` branch with the ticket's commits, so the `feat/`
branch's hand-off can read every ticket's from `git log`. The copy then keeps a second source of
the same text.

The design revision of spec `slim` proposes the drop, under
[NUC-design-is-revised §7](../../adr/NUC-design-is-revised.md). The human decided on
2026-12-13 to drop it. Since `slim` landed, no `feat/`
branch has integrated tickets, so the step prevented nothing. No ADR or criterion cites it.

One thing the drop must keep: the rebuild by topic of step 7 folds the tickets' hand-off commits
away. The `feat/` branch's hand-off gathers them before the rebuild, or from the branch as it
stood before, and the step says which.

## Acceptance criteria

- [ ] Given the three texts, when they are searched for `.scratch/`, then none has the session
      copy or keep a hand-off draft there.
- [ ] Given a `feat/` branch with two tickets integrated, each ending in its hand-off commit, when
      the command that step 6 names runs, then it prints both hand-offs.
- [ ] Given step 7, when it is read, then it says where the gathered hand-offs are read from once
      the rebuild has folded the tickets' commits.
- [ ] Given the change, when `git diff --stat` is read, then the skill and `CONTRIBUTING.md` lose
      more lines than they gain, and `scripts/budget.txt` records the cut.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.

## Read first

- Touches: `.agents/skills/work-tickets/SKILL.md`, `CONTRIBUTING.md` (Integration branches),
  `scripts/budget.txt`
- Section 5 of `.agents/skills/review/SKILL.md`, the hand-off commit and its trailers.
- `find_handoff` in `scripts/lib/git.sh`. It does not tell the first ticket's hand-off from the
  branch's own where the `feat/` branch starts at `main`, as step 1 starts it; the gathering
  reads every hand-off commit of the branch, by its trailers, and does not depend on that.
- Ticket 06, which it waits for, rewrites step 7 of the integration branches too.

## Blocked by

- docs/plan/revision-2026-12-13/06-the-rebuilds-review-follows-the-adr.md

## Mode

with the human: the human decided the drop, under NUC-design-is-revised §7, and the steps
change how every `feat/` branch hands off. Stop and hand off where a harness keeps no `.scratch/`
of the main checkout, or the gathered hand-offs cannot be read once the rebuild has run.
