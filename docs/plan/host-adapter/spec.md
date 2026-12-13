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
- The release-notes and work-measures sensors read the hand-off commit first, then the GitHub CLI,
  then the merge message. Their self-tests pin all three sources.
- The action-references sensor reads the `uses:` lines of the workflows, and the check runner and
  the `sensors` job run it.
- The documentation check reads the code owners file (placeholder rule), the issue template of the
  template's findings (close rule), and the workflows (check-list rule).
- The git hooks name GitHub only in the URL from which `nuc` is installed. They stay as they are.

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

## Implementation decisions

- **The adapter is where the host reads its files.** For GitHub, that is the directory GitHub
  reads, unchanged in place. The scripts that call the host move into a host directory under the
  scripts, one subdirectory per host. Nothing is copied, and setup does not generate anything.
- **Discovery by convention.** The check runner runs every check and sensor script, with its
  self-test, that a host subdirectory holds. Deleting the adapter deletes its checks, and the core
  is unchanged.
- **One CI job.** It runs the check runner with a CI option that passes the base and the head of
  the pull request to the scripts that take a range. The review-binding workflow folds into it.
  The check-list rule then holds only that the workflow calls the runner. The required checks in
  the contributing guide shrink to that one job. The scheduled weekly run stays.
- **No host fallback in the core.** The release-notes and work-measures sensors read the hand-off
  commit and otherwise the merge message. Merges from before the hand-off commit lose their
  description fields, and the release notes of v0.13.0 and older are already written. The
  repository-settings sensor moves to the GitHub adapter. The ready-for-main script names the
  host step in neutral words.
- **What reads the adapter's files moves with them.** The action-references sensor and each rule
  of the documentation check that reads the adapter's files move into the GitHub adapter's check,
  under their keys.
- **The boundary check** belongs to the core. It fails on a core script that calls the host's
  CLI, or names the adapter's directory, except a line that says it is not a gate.
- **Release.** This spec lands on `main` without a release of its own. It ships with the
  normalization that shortens the rule text, as one release, so that a derived project takes up
  both at once.

## Testing decisions

- The check runner's self-test gains discovery: a fixture host directory with a check and a
  sensor that the runner runs, and none without the directory.
- The boundary check gets a self-test with a fixture table, as the other checks have.
- The template-setup self-test gains a path without the adapter and without the GitHub CLI on the
  `PATH`, which closes the setup and runs the check runner green.
- The moved scripts keep their self-tests, which move with them. The release-notes and
  work-measures self-tests lose the cases of the GitHub fallback and keep the merge message.

## Out of scope

- A second adapter for another host. The self-test without the adapter is the proof.
- Moving scripts into `nuc`, or the parked branch `docs/nuc-checks-run-by-nuc`.
- Shortening `AGENTS.md`, the `NUC-` ADRs, or the skills: that is the normalization after this
  spec, on the human's instruction. This spec only removes what names the host where the core
  should not.
- The URL from which the hooks install `nuc`.
- Dependabot's configuration, which stays in the adapter as it is.

## ADR impact

Binding: NUC-checks-are-bash (a new check, the check runner, the three lists),
NUC-main-only-via-pr (the protection of `main`, the required checks, ready-for-main),
NUC-documents-are-fixed (the contributing guide, the pull request and issue templates),
NUC-releases-are-semver-tags (release notes), NUC-template-learns-from-projects (the issue
template of findings), NUC-hooks-run-nuc (the jobs that install `nuc`), NUC-procedures-are-skills,
NUC-decisions-cite-tests.

New: a `NUC-` ADR on the boundary between the core and the host, the
discovery by convention, the single CI job, and the boundary check. It is proposed in ticket 01.
The same ticket corrects in place each `NUC-` clause that takes GitHub for granted, as the
template does with its own ADRs (NUC-decisions-are-proposed-then-accepted §6). The human reviews
all ADR text of the spec once, before ticket 01's code, and the tickets then run without a stop.

The work starts after spec `slim` has landed on `main`, since it changes the review-binding
workflow and sensors that slim rewrote.
