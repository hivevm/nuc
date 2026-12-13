# Ticket: A check holds the boundary between the core and the host

## What to build

A boundary check reads the core scripts: the scripts and their library, the git hooks, and the
scripts of the skills. It reads neither the self-tests and their fixtures, which build adapters
on purpose, nor a host subdirectory, which is the adapter. It reads code lines only, not
comments. It fails on a code line that calls `gh`, as a command: at the start of the line or
after `;`, `&&`, `||`, `|`, or `$(`, so that a pattern in a string that matches `gh` is no call.
It also fails on a code line that names `.github/`, except a line that says it is not a gate and
the entries of its table of exemptions. The table lists each line left today, by file, so that
tickets 03 to 05 empty it. The check runner and CI run the check and its self-test.

## Acceptance criteria

- [ ] Given a core script that calls `gh`, or names `.github/` on a line not marked as not a gate,
      when the boundary check runs, then it fails with a key of its own.
- [ ] Given a self-test or a fixture that names `.github/`, when it runs, then it passes.
- [ ] Given a comment that names `gh` or `.github/`, a pattern in a string that matches `gh`, or a
      host subdirectory's script that calls `gh`, when it runs, then it passes.
- [ ] Given the template, when it runs, then it passes, and its table lists each line it exempts,
      with the ticket of this spec that removes it.

## Read first

- Touches: the new check, its self-test and fixture table, `scripts/check-all.sh`,
  `.github/workflows/checks.yml`, `CONTRIBUTING.md` (the required checks, if a job changes),
  `scripts/budget.txt` where rule text names it
- A check with a fixture table, such as `scripts/check-budget.sh`, as the golden path.

## Blocked by

- docs/plan/host-adapter/01-the-runner-finds-a-host-directory.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. The self-test
decides each criterion, and a wrong result costs one revert.
