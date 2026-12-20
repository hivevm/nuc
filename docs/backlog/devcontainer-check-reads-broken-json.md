# The Dev Container check reads a definition that is no JSON

**Observed:** `scripts/check-devcontainer.sh` reads `.devcontainer/devcontainer.json` and its lock
by brace depth and line patterns, since no JSON parser is guaranteed on the `PATH`. A definition cut
off after `{ "image": "x", "features": { "a:1": {}` is no JSON, and the check does not say so. It
reports what its patterns make of the text: a lock entry missing for `a:1`, the lock's entries
stale, the nuc Feature absent, and every git setting absent. None of them names the cause. No row
of `scripts/fixtures/check-devcontainer.txt` holds a definition that is no JSON, so a port of the
check, as to `nuc`, is free to read it either way.

**Where:** `scripts/check-devcontainer.sh`, its fixture table, and its self-test.
