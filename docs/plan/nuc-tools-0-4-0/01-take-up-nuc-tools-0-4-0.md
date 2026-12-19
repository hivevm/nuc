# Ticket: The git hooks are the shims of nuc 0.4.0

## What to build

The template takes up `nuc` 0.4.0 of `hivevm/nuc-tools`, the first release whose `nuc gate`
supports a tree of template v0.13. The template still carries the shims, the blob list, and the
`minimum` of `nuc` 0.2.2. `nuc` 0.3.x refuses a v0.13 tree in `nuc gate` with exit 2, so the
template skipped it (the human's choice of 2026-12-16).

It also waits on a release, which no blocker can name. Claim it only once
<https://github.com/hivevm/nuc-tools/releases> holds a 0.4.0 whose notes name template v0.13 as
supported. A session that finds none stops before the claim and tells the human.

In one change, as [NUC-hooks-run-nuc §2](../../adr/NUC-hooks-run-nuc.md) requires:

- the five hooks under `.githooks/` become the `shims/` of the 0.4.0 release, unchanged;
- `.githooks/nuc.blobs` names release v0.4.0, the new blobs, and every `hook/` rule of 0.4.0;
- `nuc.toml` names `minimum = "0.4.0"` and the same rules;
- the Dev Container's lock holds the `nuc` Feature at a version that installs 0.4.0, and CI's
  install step gets a `nuc` no older than the minimum.

From 0.3.0 on, the shims run `nuc gate` rather than `scripts/check-all.sh`. `nuc gate` runs the
runner's list, the scripts it ports in-process, and every other line as bash. That touches
[NUC-checks-are-bash §6](../../adr/NUC-checks-are-bash.md), which names `scripts/check-all.sh` as
the local gate, and the proposed ADR parked on the branch
`docs/nuc-checks-run-by-nuc`. Before any file moves, the session reads the 0.4.0 release notes
against both, and brings the human the question whether the take-up needs a correction of a
`NUC-` ADR (`propose-adr`) or stays inside what the ADRs in force decide. The parked branch stays
untouched unless the human says otherwise.

Since #123, [NUC-hooks-run-nuc §1](../../adr/NUC-hooks-run-nuc.md) requires shims that act
without `nuc` as [NUC-hooks-run-nuc §7](../../adr/NUC-hooks-run-nuc.md) says. The shims of 0.4.0,
released 2026-12-18, do not: `shims/pre-commit` still refuses with `[shim/pre-commit:missing]`. So
the take-up waits for the first release whose shims guard `main` and warn on the rest, 0.4.x or
later, and takes that one up instead of 0.4.0. A session that finds none stops before the claim and
tells the human. The same change replaces the refusals without `nuc` in
`scripts/test-git-hooks.sh`, the messages of `scripts/check-devcontainer.sh` that say a hook
without `nuc` refuses, the comment in `.devcontainer/devcontainer.json`, and the paragraph of
`CONTRIBUTING.md` that says the shims in `.githooks/nuc.blobs` still refuse.

## Acceptance criteria

- [ ] Given `nuc` 0.4.0 is released with support for template v0.13, when the session starts,
      then it names the release notes' "What a derived project acts on" and says for each item
      whether the template acts on it, and the human has decided on the ADR question above.
- [ ] Given the hooks of the 0.4.0 `shims/`, when `scripts/check-hooks.sh` runs, then it passes,
      and it fails where one hook differs by one byte from its blob, or where `nuc.toml` names a
      `minimum` below 0.4.0.
- [ ] Given `nuc` 0.4.0 on the `PATH`, when `scripts/test-git-hooks.sh` runs, then every row of
      the table of the git hooks in `CONTRIBUTING.md` holds, each refusal asserted by its exit code
      and key, a `nuc` older than 0.4.0 among them (NUC-hooks-run-nuc §6).
- [ ] Given no `nuc` on the `PATH`, when `scripts/test-git-hooks.sh` runs, then every row of the
      column *Without `nuc`* of that table holds: a commit, a merge, and a push on `main` refused,
      every other one passed with a warning, each asserted by its exit code and key
      (NUC-hooks-run-nuc §7).
- [ ] Given a commit, a merge, and a push in this repository with `nuc` 0.4.0, when each hook
      runs, then `nuc gate` runs the runner's list to the end and does not refuse the tree as
      too new.
- [ ] Given `nuc` 0.2.2 in the Dev Container, when the container is rebuilt from the new lock,
      then `nuc --version` names 0.4.0 or later; and CI's install step reports a `nuc` no older
      than the minimum.
- [ ] Given a runner list without the label `Documentation consistency`, when the 0.4.0
      `pre-commit` shim runs on a documentation-only commit, then the behaviour the release notes
      name holds, and `scripts/check-all.sh` still carries that label.
- [ ] Given the hand-off, then it lists under "A derived project acts on" each step of the
      take-up, the new `minimum` among them, and which nuc-tools release notes a project reads.

## Read first

- Touches: `.githooks/` (the five hooks and `nuc.blobs`), `nuc.toml`,
  `.devcontainer/devcontainer.json`, `.devcontainer/devcontainer-lock.json`,
  `.github/workflows/checks.yml` (the step that installs `nuc`), `scripts/test-git-hooks.sh`,
  `scripts/check-hooks.sh` and its self-test, `CONTRIBUTING.md` (the table of the git hooks),
  `scripts/check-all.sh` where the shims need a label of it, `scripts/check-devcontainer.sh` and
  its fixtures
- ADRs: [NUC-hooks-run-nuc §1–§7](../../adr/NUC-hooks-run-nuc.md),
  [NUC-checks-are-bash §6](../../adr/NUC-checks-are-bash.md),
  [NUC-container-hides-host-daemon §3](../../adr/NUC-container-hides-host-daemon.md)
- Golden path: commit 275a964, `feat(hooks): the git hooks are the pinned shims of nuc`, which
  took up the 0.2.2 shims
- Sources: the release notes of `nuc` v0.3.0 and v0.4.0 at
  <https://github.com/hivevm/nuc-tools/releases>; the nuc-tools backlog entry that the template's
  hooks self-test does not fit the shims that run `nuc gate`
- Seam: `scripts/test-git-hooks.sh` on fixture repositories, `scripts/test-check-hooks.sh`

## Blocked by

- docs/plan/devcontainer-lock-meets-minimum/01-the-locked-nuc-feature-meets-the-minimum.md

## Mode

with the human: the take-up may need a correction of a `NUC-` ADR (NUC-checks-are-bash §6, the
ADR parked on `docs/nuc-checks-run-by-nuc`), which only the human decides, and it changes what
every hook in this repository runs.
