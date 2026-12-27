# NUC-template-bash-moves-into-nuc: Each bash script the template still ships becomes a command of `nuc` and goes in the release that takes it up, and the template adds no new bash

- **Status:** 🟡 proposed
- **Date:** 2026-12-27
- **Deciders:** NUC maintainer
- **Applies to:** every script `.agents/skills/<name>/*.sh`, `.agents/lib/*.sh`, and `.github/scripts/*.sh` the template ships, with its self-test, its lines in the `[[check]]` tables of `nuc.toml`, and each skill and document that runs it

## Context

[NUC-checks-run-by-nuc](NUC-checks-run-by-nuc.md) moved every check and sensor of the template into
`nuc`. It kept a few scripts in bash, since a port of each one was new scope for `nuc` and would
have delayed template release v0.15.0. Template release v0.17.0 still ships twelve of them:

- the map script of the normalization, `remap.sh`, with its self-test;
- the setup's `setup.sh` in its skill and in the adapter, each with its self-test;
- the sensor of the repository settings, `sensor-repo-settings.sh`, with its self-test;
- the library `bash.sh`, `pin.sh`, `root.sh`, and `selftest.sh` under `.agents/lib/`.

The claim of a ticket showed the path. `nuc` 0.13.0 carries `nuc branch claim`, and the template
then dropped `claim.sh`, its self-test, and the one library file only it sourced. An ADR of
`nuc-tools` decided the command. The template needed no ADR of its own, since
NUC-checks-run-by-nuc left the scripts' future open.

The scripts still cost every project:

- Each derived project carries a copy. A fix reaches it only by a take-up.
- A contributor on macOS installs a current bash for them, or works in the Dev Container.
- Each script needs a self-test, which `nuc gate` runs on every run, and a line in the ShellCheck
  table.
- On 2026-12-27, ten derived projects carried 10 to 19 of the template's scripts each. Where more
  than twelve, leftovers of earlier releases stayed behind after a take-up.

On hivevm/nuc-tools#240 the template asked for the ports on 2026-12-27. `nuc-tools` plans
`remap.sh` as an optional ticket of `nuc` 0.16.0, built against this ADR once it is accepted. It
plans the sensor of the settings and the setup scripts for `nuc` 0.17.0. The library goes with
the last script that sources it. `src/pin.rs` of `nuc` already does what `pin.sh` does.

NUC-checks-run-by-nuc stays in force. Its clause 6 binds each script until the script goes. Its
clause 4 asks the template to ship a sensor the list does not carry as a script. Under clause 5
of this ADR the template ships no new one, so clause 4 has nothing new to bind.

The merge driver of the ADR index is a shim under `.githooks/`, not a script of these paths.
[NUC-hooks-and-index-run-nuc](NUC-hooks-and-index-run-nuc.md) decides it.

## Decision

We will port each bash script the template still ships to a command of `nuc`, delete it on the
take-up, and add no new one.

1. **Port.** Each script of the template under `.agents/skills/<name>/` and `.github/scripts/`
   becomes a command of `nuc`.
   - The template asks for the port on an issue of `nuc-tools`. An ADR of `nuc-tools` decides the
     command.
   - A file of `.agents/lib/` needs no port. It goes with the last script that sources it.
2. **Interface.** The command keeps what the skill or document that runs the script reads of it.
   - It keeps the arguments, the format of each file the script reads, what the script prints on
     stdout and on stderr, and its exit codes.
   - The text that runs it then changes only in its command.
   - The take-up names each difference of the command in its hand-off.
3. **Removal.** The template release whose `minimum` first names a `nuc` that carries the command
   deletes the script, in one change:
   - the script, its self-test, and their lines in the `[[check]]` tables of `nuc.toml`;
   - each file of `.agents/lib/` that no remaining script sources;
   - each mention of the script in a skill or document, moved to the command.

   Before that release the script stays.
4. **On instruction.** A command that ports a script of
   [NUC-checks-run-by-nuc §5](NUC-checks-run-by-nuc.md) keeps running only on a human's
   instruction, never in the gate or in CI.
5. **No new bash.** The template must add no script under `.agents/` or `.github/scripts/`.
   - A mechanic the template needs beyond the list of `nuc` is asked of `nuc-tools` as a command.
   - Until a release of `nuc` carries the command, the skill does the step by hand or waits.

**Out of scope:**

- the name, options, and tests of each command, which an ADR of `nuc-tools` decides;
- which release of `nuc` carries which port, which the plans of `nuc-tools` decide;
- the git hooks under `.githooks/` and the merge driver of the ADR index
  ([NUC-hooks-and-index-run-nuc](NUC-hooks-and-index-run-nuc.md));
- the scripts of a derived project's own.

## Latitude

A project may keep and add scripts of its own, in its own skills or elsewhere.
NUC-checks-run-by-nuc §6 binds those under its paths. Neither needs an ADR.

## Alternatives considered

- **Keep the scripts in bash, as NUC-checks-run-by-nuc left them.** Nothing changes for `nuc`.
  Every project keeps a copy of each script, its self-test, the bash floor, and the ShellCheck
  table. A fix keeps reaching a project only by a take-up.
- **Port every script at once and delete them in one release.** One take-up removes all of them.
  It waits for the slowest port. `remap.sh` is planned for `nuc` 0.16.0, the setup and the sensor
  of the settings only for 0.17.0.
- **Delete a script as soon as `nuc` releases its command.** The template would drop it before its
  `minimum` names that `nuc`. A project on the older `nuc` would lose the step.
- **Allow a new script while its port is planned.** It eases a step the template needs now. The
  set of scripts would never shrink, and each new script would be written twice.
- **A new interface for each command.** A command line in the style of `nuc` throughout. Each
  skill text would change twice, and the maps a project wrote for `remap.sh` would no longer read.
  `nuc` can still add options later.
- **Ports into another language inside the template, such as Python.** Each project would need a
  further runtime, and its copies would still reach it only by a take-up.
- **An ADR of the template for each port.** It matches the ceremony of a decision to each port.
  The template's side is the same for every script, so one ADR decides it. The command is
  `nuc-tools`' to decide.

## Sources / Prior art

- hivevm/nuc-tools#240, the template's request of the ports —
  <https://github.com/hivevm/nuc-tools/issues/240#issuecomment-8110396463> — and the answer of
  `nuc-tools` on their scope —
  <https://github.com/hivevm/nuc-tools/issues/240#issuecomment-8110437470>.
- The template's commit 5c027f1, which dropped `claim.sh` for `nuc branch claim`.
- The backlog item of `nuc-tools` on a release without the runner, which lists the scripts left
  unported — <https://github.com/hivevm/nuc-tools/tree/main/docs/backlog>.
- The default branches of the eleven repositories of hivevm and mbrigl that carry the template,
  read on 2026-12-27 for the scripts each one ships.

## Consequences

- Positive: a fix to a ported step ships once, in `nuc`, and reaches every project with its next
  `nuc`.
- Positive: the self-tests leave `nuc gate`, so every run gets faster.
- Positive: once the last script goes, the template needs no bash floor and no ShellCheck.
- Negative: every new mechanic of the template waits for a release of `nuc`.
- Negative: `nuc` grows commands that run once, such as the close of the setup.
- Negative: a contributor without `nuc` can no longer run a ported step. Today bash suffices.
- Negative: clause 2 keeps the form of a script's output until a later ADR changes it.
- Follow-ups: once the last script goes, NUC-checks-run-by-nuc §2 and §6 and its *Applies to* bind
  nothing in the template, and a correction or a successor removes them. The paths of
  [NUC-host-is-an-adapter](NUC-host-is-an-adapter.md) that name the scripts of the adapter change
  with them.

## Enforcement

**Not mechanically decidable:** the review holds the clauses, since no rule of `nuc` reads them:

- whether an added file under `.agents/` or `.github/scripts/` is a script (clause 5);
- whether a release deletes each script whose command its `minimum` names, with its self-test,
  its lines in `nuc.toml`, and the library it alone sourced (clause 3);
- whether a command keeps the interface of its script (clause 2). The tests of `nuc-tools` hold
  it against the cases of the script's self-test, which the template does not run;
- whether a ported step of NUC-checks-run-by-nuc §5 still runs on instruction only (clause 4).
