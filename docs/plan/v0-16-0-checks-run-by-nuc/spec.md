# Spec: template release v0.16.0 — the checks run by nuc, and the record says so

## Problem

Template release v0.15.0 removed the bash runner and every check script. `nuc` now runs the
template's checks and sensors from the list it carries for the release, and the remaining bash
lives in the skills and in the GitHub adapter. The record still describes the tree before that:

- The ADR that decides the checks says that they are bash scripts of the template, run by its
  runner. Its title and most of its clauses no longer hold.
- Fifteen further `NUC-` ADRs, the contributor guide, the setup guide, the README, the checks
  workflow, and a skill name script paths that are gone.
- The setup self-test lost the cases that held a freshly set-up project green. Nothing else holds
  that path, since the tests of `nuc-tools` decide each rule, not the template's setup.
- The design-revision skill names evidence, a commit that was red alone, which no tool finds any
  more.

A maintainer or a derived project that reads the record is told how to run and change checks that
do not exist, and an agent that follows the binding ADRs is sent to dead paths.

## Solution

Release v0.16.0, a minor, carries:

- a successor of the checks ADR that decides the tree as it stands: `nuc` runs the list it
  carries, a project declares its own checks in `nuc.toml`, and the template keeps bash only in
  its skills and in its host adapter;
- the other `NUC-` ADRs corrected in place, as the template corrects its own base;
- guides, workflow comments, and skills that name the commands of `nuc` and the paths of today;
- the setup self-test holding again that a set-up project passes its gate;
- release notes with the map from each clause of the old ADR to its new home, and the
  `not_gates` successor of the v0.15.0 workaround.

A derived project takes it up by the map, with `nuc` 0.13.0 or later.

## Existing behaviour

- `nuc gate` with `nuc` 0.13.0 is green on the tree of v0.15.0 and runs the list of v0.15.0.
  `nuc` places v0.16.0 as the newest release it knows and runs that same list.
- `nuc` 0.13.0 names the old checks ADR in its own code: the sensor self-tests' citation rule, the
  coverage of the ADRs its own tests cite, and the texts of two rules. A throwaway spike on
  2026-12-26 superseded the ADR, moved the self-tests' citations, and updated the blob list. The
  traceability rules stayed green. Only the moved citations and the budget line failed, which this
  work writes.
- What must stay: every check of the list green, the shims and their pin unchanged, every
  self-test passing, and every clause of the old ADR that still decides something living on in
  the successor.
- The self-tests of the skills and of the adapter pin the scripts' behaviour; the docs and budget
  rules of the list pin the citations, the blobs, and the budget.

## Goals served

The template's own specification is the scaffold a derived project fills, so it names no goal
this work could serve. The work serves the template's release record (NUC-releases-are-semver-tags)
and the duty that the record states the tree as it stands (NUC-documents-are-fixed).

## User stories

1. As a derived project's agent, I want the binding ADRs to name the commands and paths that
   exist, so that I do not search for scripts that are gone.
2. As a maintainer, I want the ADR that decides the checks to say that `nuc` runs them, so that
   its title and its clauses agree with the tree.
3. As a project taking up the release, I want a map from each old clause to its new home, so that
   I can move my citations without reading both ADRs whole.
4. As a project setting up from the template, I want the setup to be proven to leave a green
   gate, so that my first commit does not fail on the template's own text.
5. As a maintainer, I want the skills to ask only for evidence a tool or a session can find, so
   that a design revision does not look for red commits nothing reports.
6. As a project that kept the v0.15.0 workaround, I want the notes to name `not_gates`, so that I
   can turn `github/check-lists` back on.

## Implementation decisions

- The successor is a new `NUC-` ADR, proposed and accepted before its implementation; the old ADR
  becomes superseded and stays until a normalization. The draft of 2026-12-24 is its starting
  point, revised so that the scripts outside the skills live in the host adapter's directory.
- Every citation of the old ADR moves to the successor's clause that carries it, in the ADRs, the
  rule file, the guides, the comments, the budget, and the `Verifies:` markers of the self-tests.
- The other `NUC-` ADRs are corrected in place. A correction names today's command, rule, or path
  and changes no decision. A clause whose meaning would change is raised with the human instead.
- Text kept for a tree that still has the runner goes, where the script that carries it only ever
  runs on the template's own tree.
- The red commits sensor stays gone; the skill drops the evidence that needs it.
- The whole-tree remap self-test of the normalization stays gone; its fixture cases remain.
- The release is v0.16.0, a minor (NUC-releases-are-semver-tags §3 and §7), and it absorbs the
  v0.15.1 the notes of v0.15.0 announced. The template's minimum is `nuc` 0.13.0.
- The comments of the pinned shims name scripts that are gone. They are blobs of `nuc-tools`, so
  the template does not edit them; a finding to `nuc-tools` names them, with the texts of `nuc`
  that cite the old ADR.

## Testing decisions

- The seam is `nuc gate` on the tree: the docs, budget, blob, and traceability rules of the list
  decide the citations and the record.
- The setup self-test gains two cases at its existing seam, a fixture copy of the template's tree:
  every placeholder the identity rule names is replaced, and the tree after the setup passes
  `nuc gate`. The path without a Dev Container joins the second where it adds little cost.
- Prior art: the remaining cases of the setup self-test and of the adapter's setup self-test.

## Out of scope

- A change to the list `nuc` carries, or a rule of `nuc`; that is a release of `nuc-tools`.
- Editing the shims or their comments.
- Porting the red commits sensor, or any script of the skills, into `nuc`.
- A normalization of the record; the superseded ADR stays.
- Taking up the release in a derived project.

## ADR impact

- Needs a new `proposed` ADR before implementation: the successor of NUC-checks-are-bash.
- Corrects in place, by NUC-decisions-are-proposed-then-accepted §6: the fifteen `NUC-` ADRs that
  name a gone path, among them NUC-host-is-an-adapter, NUC-main-only-via-pr, NUC-hooks-run-nuc,
  NUC-rule-text-is-budgeted, and NUC-template-learns-from-projects.
- Binds the work: NUC-decisions-are-proposed-then-accepted (clauses 4 to 6),
  NUC-adrs-are-named-by-category (clauses 4 and 6), NUC-base-is-fixed,
  NUC-releases-are-semver-tags, NUC-rule-text-is-budgeted, and NUC-documents-are-fixed.
