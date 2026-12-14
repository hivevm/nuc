# Ticket: The proof without the adapter costs less than a run of the checks

## What to build

Case 6 of `scripts/test-template-setup.sh` proves that the core is green without the GitHub
adapter and without `gh`: it copies the tree, deletes the adapter, closes the setup, and runs
the copy's own `scripts/check-all.sh`, with `--changed`, plus the hooks. That makes the
template-setup self-test the slowest check of the run, and the run cannot end before it:

| Measure | Before spec `host-adapter` | After |
|---|---|---|
| CI | five jobs side by side, the longest 1 min 37 s | one job, 6 min 12 s with case 6 whole, 3 min 46 s after its cut to `--changed` (the template-setup self-test 176 s of 220 s) |
| `scripts/check-all.sh`, locally | 29 s, slowest the normalize map self-test, 28 s (the revision of `slim`) | 44 s at a load near 15, slowest the template-setup self-test, 42 s; 107 s at a load near 38, that self-test 106 s (this revision) |

Ticket 04 of the spec set a stop of 5 minutes on the one job; the cut of case 6 brought it under,
by 74 s. Each check added to the core now adds to the copy's run too.

After this ticket, case 6 proves the same, a core green without the adapter and without `gh`,
at the cost of the checks that can tell, not of the whole runner. Ways to weigh: run on the copy
only the checks that read the adapter or a host, the boundary check, `scripts/check-docs.sh`,
and the hooks; or let the runner on the copy run no self-test; or move the case to a self-test of
its own whose `# Inputs:` names the adapter and the core's library, so that `--changed` skips it.
CI runs every self-test (NUC-checks-are-bash §6), so the last helps only locally.

## Acceptance criteria

- [ ] Given the GitHub adapter deleted from a copy and a `PATH` without `gh`, when case 6 runs,
      then the copy's checks that read the adapter's files or call a host pass, and its hooks pass
      a commit off main and refuse one on main, as today.
- [ ] Given a core script of the copy that reads `.github/`, when the copy's boundary check runs
      in a sub-case of case 6, then it fails with `[boundary/core:adapter]`.
- [ ] Given case 6, when it is read, then it does not run the copy's `scripts/check-all.sh`.

The times are measures of the hand-off, not criteria: the template-setup self-test on an idle
machine before and after, and the one CI job on the ticket's pull request against 3 min 46 s.
The human pushes, and CI's time is read from that run.

## Read first

- Touches: `scripts/test-template-setup.sh`, and where a check moves, `scripts/check-all.sh`
  and `scripts/test-check-all.sh`.
- The hand-off of #106 (`git show caa90c9`), *Could not confirm*: how the cut to `--changed` was
  chosen over a second job.
- [NUC-host-is-an-adapter](../../adr/NUC-host-is-an-adapter.md), *Enforcement*: the self-test
  runs the core green without the adapter and without `gh`, for clauses 1 and 6.
- The convention "A self-test decides by what it sees, never by the clock" of
  `docs/CONVENTIONS.md`: the times are measures of the hand-off, not assertions of a case.

## Blocked by

- None (can start immediately)

## Mode

with the human: the gain is a measure no test decides, CI's time needs a push on the human's
instruction ([NUC-main-only-via-pr §2](../../adr/NUC-main-only-via-pr.md)), and which checks
still prove clauses 1 and 6 of NUC-host-is-an-adapter is a judgement on its *Enforcement*. Stop
and hand off where the proof would no longer run the copy's hooks or its boundary check.
