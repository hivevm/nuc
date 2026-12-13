# Ticket: A pull request into main fails on a fixup commit it carries

## What to build

`main` keeps what it merges, and nobody rewrites it
([NUC-main-only-via-pr §4](../../adr/NUC-main-only-via-pr.md)). So the `review` skill, section 5,
folds a fixup only on a branch that integrates on a `feat/` branch, and makes every other fix a
commit of its own. Only `scripts/ready-for-main.sh` refuses a fixup, and it runs by hand, on
instruction, for a `feat/` branch.

Five fixups stand on `main`:

- 33ec70c `fixup! docs(normalize): the map in a commit stands under a line 'ADR map:'` and
  be77e3f `fixup! docs(skills): a plan lands on main before its tickets are claimed`, merged with
  #54 (`fix/findings-52-53`) on 2026-11-17, after the review skill asked for a fix of its own on
  such a branch (f2b4b00, 2026-11-15);
- 929d99d, 639dbf7, and 7ab70a5, merged with #12 (1bc9c65) on 2026-10-26, before that rule.

No check saw them. A mistake a check would have caught becomes a check
([`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done)); only what every agent
hits enforces a rule ([NUC-main-only-via-pr §7](../../adr/NUC-main-only-via-pr.md)).

A check fails on each commit a pull request into `main` adds whose subject starts with `fixup!`,
`squash!`, or `amend!`, and names it with a key. It judges only a pull request into `main`. A
fixup is what section 5 of the `review` skill asks for on a ticket branch that integrates on a
`feat/` branch, and on the `feat/` branch until its rebuild by topic. So the check must pass
there, and wherever the hooks run it before a commit, a merge, or a push of such a branch. The
session argues in the hand-off how the check learns that it judges a pull request into `main`,
such as the base CI names, and how it stands in the three lists of
[NUC-checks-are-bash §5](../../adr/NUC-checks-are-bash.md). The hooks are the pinned shims of
`nuc` ([NUC-hooks-run-nuc](../../adr/NUC-hooks-run-nuc.md)); whether `nuc` refuses the same
before a push to `main` is a question for `hivevm/nuc-tools`, which the hand-off names.

The human decided on 2026-12-13 to build this check, as described here. It adds a check, so it
ships with a minor (NUC-releases-are-semver-tags §3): v0.13.0, not yet cut.

## Acceptance criteria

- [ ] Given a pull request into `main` whose commits since its base include a subject `fixup! x`,
      when the check runs, then it fails and its line ends in its key.
- [ ] Given a pull request into `main` with no such subject, and one whose body only mentions
      `fixup!`, when the check runs, then it passes.
- [ ] Given a ticket branch that integrates on a `feat/` branch, and the `feat/` branch before its
      rebuild, each carrying a `fixup!` commit, when the check runs as the hooks and
      `scripts/check-all.sh` run it there, then it passes.
- [ ] Given `.github/workflows/checks.yml`, when a pull request into `main` runs it, then the
      check runs there with the pull request's base.
- [ ] Given the history of `main`, when the check runs on `main` itself, then none of the five
      fixups of #12 and #54 fails: the check reads only what a pull request adds.

## Read first

- Touches: the check that carries the rule and its self-test and table,
  `.github/workflows/checks.yml`, `scripts/check-all.sh`, `CONTRIBUTING.md` (where the check
  is listed)
- [NUC-main-only-via-pr](../../adr/NUC-main-only-via-pr.md), clauses 4, 5, and 7;
  [NUC-checks-are-bash](../../adr/NUC-checks-are-bash.md), clauses 1, 2, and 5.
- `scripts/ready-for-main.sh`, its step 1, the refusal to copy.
- `docs/CONVENTIONS.md`: "A check's cases are a table".

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work, and a new
check of CI binds every derived project's pull requests. A test decides each criterion, and a
wrong result costs one revert. Stop and hand off where the check cannot learn the base of a pull
request in CI without a token, since reading GitHub needs the human's instruction.
