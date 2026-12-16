# Ticket: The Dev Container check fails where the lock pins a nuc older than the minimum

## What to build

`scripts/check-devcontainer.sh` holds that the Dev Container adds the Feature
`ghcr.io/hivevm/features/nuc`, and the rule of its locked Features holds its tag and that the
lock names it. Nothing compares the version the lock pins with the `minimum` of `nuc.toml`. A
change that raises the minimum and leaves the lock passes every check, and a container rebuilt from
it installs a `nuc` that every hook refuses as too old. The finding hivevm/nuc#117 reports this from
a derived project: one commit was red alone, unseen by the checks, and only a review found it.

The `nuc` rule of the check reads the `version` of the lock's entry for the Feature and fails where
it is older than the `minimum` of `nuc.toml`. The Feature's version names the release of `nuc` it
installs (the description of `src/nuc/devcontainer-feature.json` in `hivevm/features`), so the two
compare as releases.

The second half of the finding's proposal, a definition that names the Feature while the lock has
no entry for it, already fails the rule of the locked Features, since the lock must name exactly
the definition's Features. The ticket adds no rule for it, only a case that pins it.

It blocks `docs/plan/nuc-tools-0-4-0/01-take-up-nuc-tools-0-4-0.md`, so that the check holds the
take-up, which raises the minimum and moves the lock.

## Acceptance criteria

- [ ] Given a lock that pins the nuc Feature at 0.2.2 and a `nuc.toml` with `minimum = "0.4.0"`,
      when the check runs, then it fails with a line that names the locked version and the minimum,
      cites NUC-hooks-run-nuc §3 and §4, and ends in `[devcontainer/nuc:below-minimum]`.
- [ ] Given a lock at the minimum, or newer, when the check runs, then the rule passes; versions
      compare numerically by part, so 0.10.0 is newer than 0.9.0.
- [ ] Given a lock entry for the nuc Feature without a `version`, when the check runs, then it
      fails with a key of its own reason.
- [ ] Given a tree without `nuc.toml`, or a `nuc.toml` without a `minimum`, when the check runs,
      then the rule says nothing: `scripts/check-hooks.sh` holds that `nuc.toml` and its minimum
      exist.
- [ ] Given a definition with the nuc Feature and a lock without its entry, when the check runs,
      then the rule of the locked Features fails, as it does today; a case pins it.
- [ ] Given this repository, when `scripts/check-all.sh` runs, then the check passes: the lock pins
      0.2.2 and the minimum is 0.2.2.
- [ ] Each new case of `scripts/fixtures/check-devcontainer.txt` is seen to fail against the check
      before the rule.
- [ ] The hand-off names under "A derived project acts on" that the check now reads `nuc.toml`,
      and that a project whose lock lags its minimum moves the lock. The issue hivevm/nuc#117 is
      the human's to close with a link to the merge.

## Read first

- Touches: `scripts/check-devcontainer.sh`, `scripts/fixtures/check-devcontainer.txt`,
  `scripts/test-check-devcontainer.sh` where its tree steps need a lock entry with a version or a
  `nuc.toml`, the Enforcement of NUC-hooks-run-nuc where it names the check of the Dev Container
- ADRs: [NUC-hooks-run-nuc §3–§4](../../adr/NUC-hooks-run-nuc.md),
  [NUC-container-hides-host-daemon §3](../../adr/NUC-container-hides-host-daemon.md),
  [NUC-checks-are-bash §1](../../adr/NUC-checks-are-bash.md) (no JSON or TOML parser)
- Golden path: the comparison `older` and the reading of `minimum` in `scripts/check-hooks.sh`,
  which holds the minimum against the release of the shims; the existing `nuc` rule and its
  cases at the end of the fixture table
- Source: the finding hivevm/nuc#117
- Seam: the fixture table of `scripts/test-check-devcontainer.sh`

## Blocked by

- None (can start immediately)

## Mode

unattended:

- a test decides its criteria: the fixture table, each case seen to fail before the rule;
- its scope is isolated to one rule of one check and its cases, and a wrong result costs one
  revert;
- it touches no ADR's decision and nothing a harness ADR keeps with the human; at most the
  Enforcement of NUC-hooks-run-nuc names the new rule;
- a wrong result shows as a red check on this repository or a case that passes without the rule;
  the self-test and `scripts/check-all.sh` prove it right;
- stop: where a case still fails after the third attempt, or the rule would need a parser beyond
  what NUC-checks-are-bash §1 allows, the session leaves its state here and hands off.
