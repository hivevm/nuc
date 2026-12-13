# Commit subjects fit one line of the log

**Observed:** the subjects of the commits from v0.12.0 to v0.13.0, merges left out, have a median
of 112 characters, and the longest has 217. `git log --oneline` cannot show them on one line, and
the reasons a subject carries belong in the body.

**Where:** the commits of every pull request into `main`; the check of a pull request's commits,
`scripts/check-fixups.sh`, is the one that reads that range.

**Idea:** a check fails a subject over 72 characters, with a key of its own, not one under
`history/fixups`. The human took it out of the spec `slim` on 2026-12-13.
