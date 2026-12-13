# Ticket: Rule text changes size only with its recorded baseline

## What to build

The tracer bullet of spec `slim`. A new check counts the words of `AGENTS.md`, of every Markdown
file of each skill under `.agents/skills/`, and of the Decision and Enforcement of each `NUC-` ADR.
It compares each count with a baseline in a tracked file. It fails, ending its message in a key:

- where a count exceeds its baseline, naming the item, its count, and its baseline;
- where a count fell below its baseline, naming the count to record;
- where a counted item has no baseline.

The ticket proposes the `NUC-` ADR that decides the ratchet and the principle that a clause a
check decides states only its intent and names the check. It records today's counts as the first
baseline, so the check passes on the tree it lands on. The check stands in the three lists of
NUC-checks-are-bash §5.

The ADR also decides who owns the baseline in a derived project, which edits section 6 of
`AGENTS.md`, and what a take-up of a release does with the lines of the template's items. The
hand-off names that under *A derived project acts on*.

## Acceptance criteria

- [ ] Given the tree with its first baseline, when `scripts/check-all.sh` runs, then the budget
      check passes.
- [ ] Given a fixture in which a skill's file gains a word over its baseline, when the check runs,
      then it fails with its key and names the skill, its count, and its baseline.
- [ ] Given a fixture in which `AGENTS.md` lost words, when the check runs, then it fails with its
      key and names the lower count to record.
- [ ] Given a fixture with a skill or a `NUC-` ADR that has no baseline, when the check runs, then
      it fails with its key and names the item.
- [ ] Given a derived project's fixture with a project ADR, when the check runs, then it counts
      that ADR's Decision and Enforcement against the project's own baseline.
- [ ] Given `scripts/check-all.sh`, `checks.yml`, and the required checks of `CONTRIBUTING.md`,
      when the docs check runs, then all three list the budget check.
- [ ] Given the proposed ADR, when the plain-rules sensor runs with `--require`, then it passes.

## Read first

- Touches: `scripts/check-budget.sh` (new), `scripts/test-check-budget.sh` (new),
  `scripts/fixtures/check-budget.txt` (new), the baseline file (new), `scripts/check-all.sh`,
  `.github/workflows/checks.yml`, `CONTRIBUTING.md`, `docs/adr/` (the new ADR), `docs/adr/NUC.blobs`
- The spec `docs/plan/slim/spec.md`, *Implementation decisions*: budget ratchet, intent in prose.
- Golden path: the docs check's record fixtures in `scripts/fixtures/check-docs-record.txt`, a
  file tree per case.
- `docs/CONVENTIONS.md`: "A check's cases are a table", "A self-test decides by what it sees".

## Blocked by

- None (can start immediately)

## Mode

with the human: the ticket proposes a `NUC-` ADR, which only the human accepts, and the template
has no harness ADR to answer a cap on open agent work. The stop: where the ADR, its review, and the
check do not fit one session, the session hands off after the ADR's commits, and the check goes on
in a ticket of its own.
