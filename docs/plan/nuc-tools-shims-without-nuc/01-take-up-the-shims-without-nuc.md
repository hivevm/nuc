# Ticket: The git hooks are the shims of the first nuc release that guards main without nuc

## What to build

The template takes up the first release of `hivevm/nuc-tools` that meets both of these, called
*the release* below:

- its `nuc gate` supports a tree of template v0.13, as 0.4.0 does;
- its shims act without `nuc` as [NUC-hooks-run-nuc §7](../../adr/NUC-hooks-run-nuc.md) says:
  they refuse a commit, a merge, and a push on `main`, warn on the rest, and run no check.

The template still carries the shims, the blob list, and the `minimum` of `nuc` 0.2.2. `nuc` 0.3.x
refuses a v0.13 tree in `nuc gate` with exit 2, so the template skipped it (the human's choice of
2026-12-16). `nuc` 0.4.0, released 2026-12-18, supports v0.13, but its `shims/pre-commit` still
refuses without `nuc` in `[shim/pre-commit:missing]`. Taking 0.4.0 up would break
[NUC-hooks-run-nuc §1](../../adr/NUC-hooks-run-nuc.md), while `scripts/check-hooks.sh`, which
compares blobs only, still passed.

The ticket waits on the release, which no blocker can name. Claim it only once
<https://github.com/hivevm/nuc-tools/releases> holds a release whose notes name template v0.13 as
supported and whose `shims/` act as clause 7 says. Read the shims themselves, not only the notes. A
session that finds none stops before the claim and tells the human.

In one change, as [NUC-hooks-run-nuc §2](../../adr/NUC-hooks-run-nuc.md) requires:

- the five hooks under `.githooks/` become the `shims/` of the release, unchanged;
- `.githooks/nuc.blobs` names the release, the new blobs, and every `hook/` rule of it;
- `nuc.toml` names the release as its `minimum`, and the same rules;
- the Dev Container's lock holds the `nuc` Feature at a version that installs the release, and
  CI's install step gets a `nuc` no older than the minimum;
- `scripts/test-git-hooks.sh` asserts the column *Without `nuc`* of the table of the git hooks in
  `CONTRIBUTING.md` in place of the refusals without `nuc`;
- every passage that says a hook without `nuc` refuses changes with the shims:
  - `scripts/check-devcontainer.sh`, its header and its messages with the key
    `devcontainer/nuc:absent`, and `scripts/fixtures/check-devcontainer.txt`;
  - the comment on the `nuc` Feature in `.devcontainer/devcontainer.json`;
  - in `CONTRIBUTING.md`, the paragraph on `nuc` in the section Git hooks and the line above its
    table.

From 0.3.0 on, the shims run `nuc gate` rather than `scripts/check-all.sh`. `nuc gate` runs the
runner's list, the scripts it ports in-process, and every other line as bash. That touches
[NUC-checks-are-bash §6](../../adr/NUC-checks-are-bash.md), which names `scripts/check-all.sh` as
the local gate, and the proposed ADR parked on the branch `docs/nuc-checks-run-by-nuc`. Before any
file moves, the session reads the release notes against both, and brings the human the question
whether the take-up needs a correction of a `NUC-` ADR (`propose-adr`) or stays inside what the
ADRs in force decide. The parked branch stays untouched unless the human says otherwise.

**Release gate.** Since #123, `main` carries NUC-hooks-run-nuc §7 while its hooks refuse every
hook without `nuc`. The template cuts no release until this ticket has landed. Otherwise a
derived project takes up an accepted clause that its own hooks break. A session asked to cut a
release while this ticket is open stops and tells the human.

## Acceptance criteria

- [ ] Given the release, when the session starts, then it names the release notes' "What a
      derived project acts on" and says for each item whether the template acts on it, and the
      human has decided on the ADR question above.
- [ ] Given the hooks of the release's `shims/`, when `scripts/check-hooks.sh` runs, then it passes,
      and it fails where one hook differs by one byte from its blob, or where `nuc.toml` names a
      `minimum` below the release.
- [ ] Given `nuc` of the release on the `PATH`, when `scripts/test-git-hooks.sh` runs, then every
      row of the table of the git hooks in `CONTRIBUTING.md` holds, each refusal asserted by its
      exit code and key, a `nuc` older than the release among them (NUC-hooks-run-nuc §6).
- [ ] Given no `nuc` on the `PATH`, when `scripts/test-git-hooks.sh` runs, then every row of the
      column *Without `nuc`* of that table holds: a commit, a merge, and a push on `main` refused,
      every other one passed, with a warning but from `reference-transaction`, each asserted by
      its exit code and key (NUC-hooks-run-nuc §7).
- [ ] Given a commit, a merge, and a push in this repository with `nuc` of the release, when each
      hook runs, then `nuc gate` runs the runner's list to the end and does not refuse the tree as
      too new.
- [ ] Given `nuc` 0.2.2 in the Dev Container, when the container is rebuilt from the new lock,
      then `nuc --version` names the release or later; and CI's install step reports a `nuc` no
      older than the minimum.
- [ ] Given a runner list without the label `Documentation consistency`, when the release's
      `pre-commit` shim runs on a documentation-only commit, then the behaviour the release notes
      name holds, and `scripts/check-all.sh` still carries that label.
- [ ] Given the take-up, when a reader goes through each passage of the build list above, then
      none says that a hook without `nuc` refuses.
- [ ] Given the hand-off, then it lists under "A derived project acts on" each step of the
      take-up, the new `minimum` among them, the column *Without `nuc`* of the table of the git
      hooks, and which nuc-tools release notes a project reads.

## Read first

- Touches: `.githooks/` (the five hooks and `nuc.blobs`), `nuc.toml`,
  `.devcontainer/devcontainer.json`, `.devcontainer/devcontainer-lock.json`,
  `.github/workflows/checks.yml` (the step that installs `nuc`), `scripts/test-git-hooks.sh`,
  `scripts/check-hooks.sh` and its self-test, `CONTRIBUTING.md` (the section Git hooks),
  `scripts/check-all.sh` where the shims need a label of it, `scripts/check-devcontainer.sh` and
  its fixtures
- ADRs: [NUC-hooks-run-nuc §1–§7](../../adr/NUC-hooks-run-nuc.md),
  [NUC-checks-are-bash §6](../../adr/NUC-checks-are-bash.md),
  [NUC-container-hides-host-daemon §3](../../adr/NUC-container-hides-host-daemon.md)
- Golden path: commit 275a964, `feat(hooks): the git hooks are the pinned shims of nuc`, which
  took up the 0.2.2 shims
- Sources: the release notes of `nuc` v0.3.0, v0.4.0, and the release at
  <https://github.com/hivevm/nuc-tools/releases>; the nuc-tools backlog entry that the template's
  hooks self-test does not fit the shims that run `nuc gate`
- Seam: `scripts/test-git-hooks.sh` on fixture repositories, `scripts/test-check-hooks.sh`

## Blocked by

- docs/plan/devcontainer-lock-meets-minimum/01-the-locked-nuc-feature-meets-the-minimum.md

## Mode

with the human: the take-up may need a correction of a `NUC-` ADR (NUC-checks-are-bash §6, the
ADR parked on `docs/nuc-checks-run-by-nuc`), which only the human decides, and it changes what
every hook in this repository runs.
