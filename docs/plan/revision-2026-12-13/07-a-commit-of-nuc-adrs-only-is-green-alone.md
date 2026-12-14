# Ticket: A commit that corrects a NUC- ADR in place is green alone

## What to build

The commit ee86967 of #104 corrects three `NUC-` ADRs in place, in a commit of ADRs only, as
[NUC-decisions-are-proposed-then-accepted §4](../../adr/NUC-decisions-are-proposed-then-accepted.md)
asks. It was red alone, for two causes:

- It wrote into `docs/adr/NUC.blobs` the blob of an `AGENTS.md` that only the next commit,
  e5a8da2, brought. The rule `docs/base-blobs` of `scripts/check-docs.sh` fails on that. The
  commit that changes `AGENTS.md` may change `docs/adr/NUC.blobs` too, so this cause is one of
  order.
- The words of each `NUC-` ADR's Decision and Enforcement have their line in `scripts/budget.txt`
  ([NUC-rule-text-is-budgeted §1](../../adr/NUC-rule-text-is-budgeted.md)). That file stands
  outside `docs/adr/`, so a commit of ADRs only cannot change it, and `scripts/check-budget.sh`
  fails on it. This cause recurs at every correction of a `NUC-` clause.

No gate saw it: the rebuild by topic rebases, which runs no hook, and
`scripts/sensor-red-commits.sh` runs only on the human's instruction. The hand-off named it.

The human chooses how the second cause goes, from these or another:

- **The exception carries the lines.** The template's correction of its own `NUC-` ADRs, which
  clause 4 already lets carry the text that cites them, also carries their lines of
  `scripts/budget.txt`. That is a correction in place of clause 4.
- **The lines move under `docs/adr/`.** The budget check reads the counts of the `NUC-` ADRs from
  a file under `docs/adr/`, beside `docs/adr/NUC.blobs`, so the commit of ADRs carries them. That
  is a correction of NUC-rule-text-is-budgeted §1 and §2.
- **The rebuild runs the checks per commit.** Step 7 of the integration branches in
  `CONTRIBUTING.md`, or `scripts/ready-for-main.sh`, runs the checks on each topic. This finds
  the red commit at the rebuild but does not make it green.

## Acceptance criteria

- [ ] With either of the first two options: given a fixture where one commit of ADRs only corrects
      the Decision of a `NUC-` ADR, when `scripts/check-budget.sh` runs at that commit, then it
      passes; a row of `scripts/fixtures/check-budget.txt` holds the case. With the third: given
      such a commit in a rebuild, when the rebuild's check runs, then it names the commit.
- [ ] Given the corrected clause, when its *Enforcement* is read, then it names the check and the
      key that decide it, and no prose restates the case
      ([NUC-rule-text-is-budgeted §4](../../adr/NUC-rule-text-is-budgeted.md)).
- [ ] Given `CONTRIBUTING.md`, when the steps of a correction of a `NUC-` ADR are read, then they
      say in which commit `docs/adr/NUC.blobs` records the blob of `AGENTS.md`.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.

## Read first

- Touches: `docs/adr/NUC-decisions-are-proposed-then-accepted.md` or
  `docs/adr/NUC-rule-text-is-budgeted.md`, `docs/adr/NUC.blobs`, `scripts/check-budget.sh`,
  `scripts/test-check-budget.sh`, `scripts/fixtures/check-budget.txt`, `scripts/budget.txt`,
  `CONTRIBUTING.md`; with the third option `scripts/ready-for-main.sh` and its self-test
- The rule `docs/base-blobs` in the header of `scripts/check-docs.sh`.
- 1d5f566, the commit of ADRs of spec `host-adapter`, was red alone on the budget the same way.
  Tickets 01, 02, and 05 of `docs/plan/revision-2026-12-14/` correct `NUC-` ADRs and
  `docs/adr/NUC.blobs` too, and meet the same commit red alone until this ticket lands.
- `git show --stat ee86967 e5a8da2`, the two commits of the evidence.

## Blocked by

- None (can start immediately)

## Mode

with the human: each option corrects a `NUC-` clause, which only the human accepts, and the
commit of ADRs comes before its implementation for the human's review. Stop and hand off where the
option chosen needs a third ADR changed.

The human chose on 2026-12-14 the first option: the exception carries the lines. It corrects
clause 4 in place; the text is reviewed once, with the other ADR text of the revisions of
2026-12-13 and 2026-12-14, before the code.
