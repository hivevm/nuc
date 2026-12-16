# Ticket: The runner prints each check once it and every check before it have ended

## What to build

`scripts/check-all.sh` starts the checks side by side, waits for all of them, and only then prints
one line per check in the order of its list, the slowest check, and the summary. A check that fails
in seconds is named only once the slowest check ends. The finding hivevm/nuc#115 measured this in
a derived project: its slowest check took 700 s to 1000 s, and 15 full runs that the documentation
check or the line-width check failed within 7 s cost about 11,700 s of waiting over two features.
The wait bites every push, through the pre-push hook, every CI run, and every session that runs
the runner by hand.

The runner prints the block of each check as soon as that check and every check before it in the
list have ended. The order, the bytes of each block, the `Slowest:` line, the summary, and the
exit code stay as they are; only the moment each block appears changes. The `Slowest:` line and
the summary still follow the last check. `nuc gate` of `hivevm/nuc-tools` made the same change for
its port (its option 1, the human's choice there), so the bash runner and the port print alike.

## Acceptance criteria

- [ ] Given a list whose second check fails at once and whose last check runs for seconds, when
      the runner runs, then the block of the failing check stands in its output before the last
      check ends.
- [ ] Given a list where a later check ends before an earlier one, when the runner runs, then the
      later block still follows the earlier one: the order is the list's.
- [ ] Given a run in default mode, one with `--verbose`, and one with `--changed` where a
      self-test is skipped, when each ends, then its output is byte for byte what the runner
      printed before the change; the existing cases of `scripts/test-check-all.sh` pass unchanged
      as pins.
- [ ] Given `CHECK_ALL_JOBS=1`, when the runner runs, then each block follows the end of its check,
      one after the other.
- [ ] Given a run that is stopped (TERM or INT) while checks still run, when it stops, then the
      blocks it printed before the stop stay, it prints no further block, no `Slowest:` line and
      no summary, waits for the checks it started, and leaves no file behind, as today.
- [ ] Each new case is seen to fail against the runner before the change.
- [ ] The hand-off names under "A derived project acts on" that the runner's output now streams,
      and that a project's own port of the runner may follow. The issue hivevm/nuc#115 is the
      human's to close with a link to the merge.

## Read first

- Touches: `scripts/check-all.sh` (the function `run` and the loop after its final `wait`),
  `scripts/test-check-all.sh`
- ADRs: [NUC-checks-are-bash §6](../../adr/NUC-checks-are-bash.md),
  [NUC-host-is-an-adapter §4](../../adr/NUC-host-is-an-adapter.md); run
  `scripts/sensor-binding-adrs.sh --sections` for the rest
- Golden path: the loop that prints the blocks today, kept as it is and called per check; the way
  `run` records each check's `.rc` and `.s` files. The port's change for comparison: the commit
  `feat(gate): show each check as soon as it and every check before it have ended` of
  `hivevm/nuc-tools` (its pull request #151)
- Source: the finding hivevm/nuc#115
- Seam: `scripts/test-check-all.sh`, with fake checks of a known duration and exit code

## Blocked by

- None (can start immediately)

## Mode

unattended:

- a test decides its criteria: `scripts/test-check-all.sh`, its old cases as pins and the new ones
  each seen to fail before the change;
- its scope is the print loop of one script, and a wrong result costs one revert;
- it touches no ADR's decision; this repository has no ADR in the role `harness`, so nothing is
  kept with the human by one and no cap on open agent work applies;
- a wrong result shows as a red self-test, a changed output, or a hook that hangs; the self-test
  and a run of `scripts/check-all.sh` and of a push prove it right;
- stop: where a test of timing stays flaky after the third attempt, or the change would alter the
  bytes of any block, the session leaves its state here and hands off.
