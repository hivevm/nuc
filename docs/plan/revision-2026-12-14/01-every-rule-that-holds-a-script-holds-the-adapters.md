# Ticket: Every rule that holds a script holds the adapter's

## What to build

Ticket 01 of spec `host-adapter` put scripts under `scripts/host/<host>/` and widened two rules of
`scripts/check-shell.sh`, `shell/bash-floor` and `shell/root`, to read them; clause 9 of
[NUC-checks-are-bash](../../adr/NUC-checks-are-bash.md) names them for the root. Three rules
that hold a script still read only the scripts directly under `scripts/`, each by a glob of its
own:

- `shell/mode` of `scripts/check-shell.sh` holds `scripts/*.sh` and the skills' scripts to mode
  100755; clause 9's sentence on the mode names the same. A script of `scripts/host/github/`
  tracked as 100644 passes.
- `docs/check-tables` of `scripts/check-docs.sh` reads `scripts/check-*.sh` at depth one. The
  adapter's check `scripts/host/github/check-github.sh` holds rule keys and has its table under
  `scripts/host/github/fixtures/`, which no rule requires or ties to its self-test. Clause 8
  speaks of the tables under `scripts/fixtures/` alone.
- rule 4 of `scripts/check-traceability.sh` reads `scripts/sensor-<name>.sh` alone, so a sensor
  of the adapter without its self-test, or with one that cites no ADR, passes, against clause 4.

The hand-off of #106 named the first two as doubts. Each gap is the same concept, the scripts
the template ships, stated once per rule. After this ticket the rules read one list of them, a
function of `scripts/lib/` that names `scripts/*.sh` and `scripts/host/*/*.sh` and that the
rules narrow by name, and the clauses name the adapter's scripts and tables where they name the
core's.

## Acceptance criteria

- [ ] Given a fixture whose `scripts/host/x/check-x.sh` is tracked with mode 100644, when
      `scripts/check-shell.sh` runs, then it fails with `[shell/mode:exec]` on that path; a row
      of `scripts/fixtures/check-shell.txt` holds the case.
- [ ] Given a fixture whose `scripts/host/x/check-x.sh` holds a rule key and no table under
      `scripts/host/x/fixtures/`, when `scripts/check-docs.sh` runs, then it fails with
      `[docs/check-tables:absent]`; given the table but a self-test that names none, then
      `[docs/check-tables:unread]`; rows of `scripts/fixtures/check-docs-record.txt` hold both.
- [ ] Given a fixture with `scripts/host/x/sensor-x.sh` and no `scripts/host/x/test-sensor-x.sh`,
      when `scripts/check-traceability.sh` runs, then it fails with
      `[traceability/sensor-tests:absent]`; a row of `scripts/fixtures/check-traceability.txt`
      holds the case.
- [ ] Given NUC-checks-are-bash, when its *Applies to* and clauses 4, 8, and 9 are read, then each
      names the adapter's scripts or tables beside the core's, and its *Enforcement* names the
      rules that hold them.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.

## Read first

- Touches: `scripts/check-shell.sh`, `scripts/check-docs.sh`, `scripts/check-traceability.sh`,
  a file of `scripts/lib/`, their self-tests and tables, `docs/adr/NUC-checks-are-bash.md`,
  `docs/adr/NUC.blobs`, `scripts/budget.txt`, and the release step 3 of `CONTRIBUTING.md`, which
  names the tables under `scripts/fixtures/` alone.
- `git show 6f62d32 -- scripts/check-shell.sh`, the widening of the two rules that went in.
- `scripts/lib/host.sh`: `host_scripts` lists what the runner runs, not every script there, and
  is not the list this ticket needs.
- Ticket 07 of `docs/plan/revision-2026-12-13/`: the commit of the ADR correction is red alone
  on the budget until that ticket lands.

## Blocked by

- None (can start immediately)

## Mode

with the human: the ticket corrects clauses 4, 8, and 9 of a `NUC-` ADR in place, which only the
human accepts, and the commit of ADRs comes before the code for the human's review.
The human agreed on 2026-12-14 to the correction in place; the text is reviewed once, with the
other ADR text of this revision, before the code.
