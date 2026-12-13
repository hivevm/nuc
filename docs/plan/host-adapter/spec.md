# Spec: host-adapter, a core of git and bash with the host as an adapter

## Problem

A team that keeps its repository on a host other than GitHub cannot take up the template as it
stands. Today the host is wired into the core:

- the continuous integration has five jobs, each with its own list of scripts. Those lists must
  agree with the check runner and with the required checks of the contributing guide, and a check
  holds the three together. A second workflow runs the review-binding sensor apart;
- the release-notes and work-measures sensors fall back to the GitHub CLI for merges older than
  the hand-off commit. The repository-settings sensor needs it always. The final step of the
  ready-for-main script names a GitHub command;
- the documentation check and the action-references sensor read the workflows, the code owners
  file, and the issue templates, all of them files that only GitHub reads;
- nothing tells the core from the host, so each change can tie them closer again.

Spec `slim` moved the review and the hand-off into git. This spec moves the rest of the host out
of the core.

## Solution

The core of the template needs only git and bash, and its gates hold on any host:

- the host's own files are the host adapter. For GitHub, that is the directory GitHub reads,
  together with the scripts that call the host, in a directory of their own;
- the continuous integration runs one job, which calls the check runner with the range of the
  pull request. One required check remains;
- the check runner runs each check and sensor that an adapter brings, found by a directory
  convention, without naming the host;
- a check fails when a core script calls the host's command-line tool or reads the adapter's
  files;
- a self-test builds the template without the adapter and without the GitHub CLI, and the
  checks, the hooks, and the project setup stay green.

A derived project on another host deletes the GitHub adapter and writes one CI file that calls
the check runner.

## Existing behaviour

- The CI workflow has the jobs `docs`, `traceability`, `devcontainer`, `sensors`, and `shell`,
  plus the review-binding workflow. The documentation check's check-list rule holds the workflow
  jobs, the check runner, and the required checks of the contributing guide in agreement. Its
  self-test pins that rule.
- The repository-settings sensor reads the remote's settings with the GitHub CLI, on instruction.
  Its self-test runs it against a stub.
- After spec slim, the release-notes sensor reads the hand-off commit first, then the GitHub CLI,
  then the merge message; the work-measures sensor reads the hand-off commit, then the GitHub CLI,
  and otherwise reports the rounds as not read. Both find merges by the subject GitHub writes,
  `Merge pull request #<n> from <owner>/<branch>`, and run on instruction. Their self-tests pin
  each source.
- The action-references sensor reads the `uses:` lines of the workflows, and the check runner and
  the `sensors` job run it.
- The documentation check reads the adapter's files in three rules: the code owners file and the
  issue template of findings, as reasons of the template-identity rule; the workflows, in the
  check-list rule; and the workflows again, besides the scripts, hooks, and skills, in the rule
  that no automation opens an issue. The check-list rule counts only scripts directly under the
  scripts directory.
- The git hooks name GitHub only in the URL from which `nuc` is installed. They stay as they are.
- A project's toolchain runs by a script that the check runner runs, and by a job of its own in the
  CI workflow that sets the toolchain up; the toolchain entry of the ADR catalogue, the setup
  guide's step 6, and the template-setup self-test assume that job beside the template's five.
- `AGENTS.md` names the issue templates, the credentials for `gh`, and the secrets of GitHub
  Actions; four entries of the ADR catalogue name the workflow file.

What must stay:

- every gate that runs today runs after the change, locally and in CI;
- the protection of `main` on the remote stays the host's setting. The adapter documents it, and
  the core cannot enforce it.

## Goals served

The template's specification is its scaffold, with no criteria of its own yet. The work serves
its principles of simplicity and proportionality, and its purpose that its gates hold for every
agent and every human, on any host.

## User stories

1. As a team on GitLab or Forgejo, I want to take up the template without its GitHub files, so
   that every gate except the protection of `main` holds for me.
2. As a maintainer of the template, I want one CI job that runs the check runner, so that adding
   a check is a single line in the check runner, not a line in three lists.
3. As an agent, I want the core to say nothing about the host, so that I do not read host rules
   that do not apply to my project.
4. As a maintainer, I want a check that fails when a core script reaches for the host, so that
   the boundary does not erode.
5. As a reviewer, I want a self-test that proves the core green without the adapter, so that the
   claim of host independence is decided, not asserted.
6. As a project with a toolchain, I want to set it up in the one CI job, so that my build runs
   where the template's checks run, and the required checks stay one list.

## Implementation decisions

- **The adapter is where the host reads its files.** For GitHub, that is the directory GitHub
  reads, unchanged in place. The scripts that call the host move into a host directory under the
  scripts, one subdirectory per host. Nothing is copied, and setup does not generate anything.
- **Discovery by convention.** The check runner runs each self-test and check script that a host
  subdirectory holds, and each sensor script there, except a sensor whose header says it runs on
  instruction, as the repository-settings sensor does. Deleting the adapter deletes its checks,
  and the core is unchanged. The check-list rule counts the scripts of a host subdirectory too.
- **The boundary check** belongs to the core. It reads the code lines of the core scripts: the
  scripts and their library, the git hooks, and the scripts of the skills; not the self-tests or
  their fixtures, which build adapters on purpose, and not a host subdirectory. It fails on a line
  that calls the host's CLI as a command or names the adapter's directory, except a line that says
  it is not a gate, and a table of exemptions that the tickets empty.
- **No host in the core sensors.** The release-notes and work-measures sensors read the hand-off
  commit, and otherwise the merge message, or report the rounds as unknown. They find a pull
  request's merge as any merge commit on the first-parent line of `main`, and read the number and
  branch from GitHub's subject only where it has that form. They stay on instruction, now because
  they read many commits, not because they read GitHub. The ready-for-main script names the host
  step in neutral words.
- **One CI job for the template's checks.** It runs the check runner with a CI option that takes
  the target branch, the base, and the head of the pull request, and passes them to the scripts
  that read a range. On a push or the weekly run, without a pull request, the option is not given,
  and the runner reads as it does locally. The review-binding workflow folds into the job. A
  project sets its toolchain up as steps of that job, before the runner, and makes the job a
  matrix where it needs one; it adds no job of its own. The check-list rule then holds that each
  gate job calls the runner and no script directly, and that the required checks name that job or
  its matrix entries. The template-setup self-test and the setup guide's step 6 follow.
- **What reads the adapter's files moves with them.** The action-references sensor moves into the
  GitHub host directory. Each rule or reason of the documentation check that reads the adapter's
  files moves into the GitHub adapter's check, under the same rule and reason with the area
  `github` in place of `docs`, such as `github/template-identity:codeowners`. The rule that no
  automation opens an issue splits: its reading of the workflows moves, and its reading of the
  scripts, hooks, and skills stays in the core.
- **Gathered before `main`.** All tickets land in one pull request, as spec `slim` did, so that
  `main` never holds the corrected `NUC-` ADRs without the code that makes them true.
- **Release.** This spec lands on `main` without a release of its own. It ships with the
  normalization that shortens the rule text, as one release, so that a derived project takes up
  both at once.

## Testing decisions

- The check runner's self-test gains discovery: a fixture host directory with a self-test, a
  check, a sensor, and a sensor on instruction; the runner runs the first three, and none without
  the directory.
- The boundary check gets a self-test with a fixture table, as the other checks have.
- The template-setup self-test gains a path without the adapter and without the GitHub CLI on the
  `PATH`, which closes the setup and runs the check runner green.
- The moved scripts keep their self-tests, which move with them. The release-notes and
  work-measures self-tests lose the cases of the GitHub fallback and gain merges with another
  subject.

## Out of scope

- A second adapter for another host. The self-test without the adapter is the proof.
- Moving scripts into `nuc`, or the parked branch `docs/nuc-checks-run-by-nuc`.
- Shortening `AGENTS.md`, the `NUC-` ADRs, or the skills: that is the normalization after this
  spec, on the human's instruction. This spec only removes what names the host where the core
  should not.
- The URL from which the hooks install `nuc`.
- Dependabot's configuration, which stays in the adapter as it is.
- The link check's heading anchors, which follow GitHub's rule; any host that renders Markdown
  differs there only in rare cases.

## ADR impact

Binding: NUC-checks-are-bash (a new check, the check runner, the three lists),
NUC-main-only-via-pr (the protection of `main`, the required checks, ready-for-main),
NUC-documents-are-fixed (the contributing guide, the pull request and issue templates),
NUC-releases-are-semver-tags (release notes), NUC-template-learns-from-projects (the issue
template of findings), NUC-hooks-run-nuc (the jobs that install `nuc`), NUC-procedures-are-skills,
NUC-decisions-cite-tests.

New: a `NUC-` ADR on the boundary between the core and the host, the
discovery by convention, the single CI job, and the boundary check. It is proposed in ticket 01,
with all ADR text of the spec.
The same ticket corrects in place each `NUC-` clause that takes GitHub for granted, as the
template does with its own ADRs (NUC-decisions-are-proposed-then-accepted §6). The human reviews
all ADR text of the spec once, before ticket 01's code, and the tickets then run without a stop.

The work starts after spec `slim` has landed on `main`, since it changes the review-binding
workflow, the sensors, and the budget that slim rewrote or added.
