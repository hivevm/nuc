# The review binding sensor flags the template's correction of its own ADRs

**Observed:** On the branch of #123, `scripts/sensor-review-binding.sh` reported commit 43a28f3 for
changing ADR text together with `scripts/budget.txt`. The third bullet of
[NUC-decisions-are-proposed-then-accepted §4](../adr/NUC-decisions-are-proposed-then-accepted.md)
lets the template repository's correction of its own `NUC-` ADRs carry their lines of
`scripts/budget.txt`, and the cited text. The sensor does not know that exception, so every such
correction reports a false positive.

**Where:** `scripts/sensor-review-binding.sh` and its self-test.
