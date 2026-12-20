# The GitHub check does not see a job whose name holds a capital or an underscore

**Observed:** `scripts/host/github/check-github.sh` takes a line for a job only where its name is
lower-case letters, digits, and `-`, and nothing follows the colon. GitHub allows capitals and `_`
too, and a comment after the colon.

- A job `Build_it` in `checks.yml` whose one step is `make test` passes: the rule
  `github/check-lists` reports neither the missing call of the runner nor the missing entry in
  `CONTRIBUTING.md`.
- The lines of such a job count as lines of the job before it. Its call of the runner can so hide
  that the job before it has none.
- The names read between the `required-checks` markers of `CONTRIBUTING.md` have the same limit,
  in this check and in `scripts/host/github/sensor-repo-settings.sh`.

A fix can make a derived project fail that passes today, so the release that carries it says so.

**Where:** `scripts/host/github/check-github.sh`, `scripts/host/github/sensor-repo-settings.sh`,
their self-tests, and `scripts/host/github/fixtures/check-github.txt`. The port in nuc-tools is
held to that table.
