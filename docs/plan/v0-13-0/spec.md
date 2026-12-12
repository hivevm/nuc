# Spec: v0.13.0, the checks and sensors the open template findings ask for

## Problem

Derived projects reported failures that a reader found and no script did. Each finding's wording
part shipped in a patch; what is left changes what a check or sensor decides, so it waits for a
minor:

- a hand-off that lacks a heading or field of the pull request template goes out unseen (#85);
- a review round that sees only folded commits and the same tree costs a whole review (#89);
- a `Verifies:` marker split over two lines silently cites nothing (#74);
- a long sentence in a proposed project ADR passes `--require`, though only then can it still be
  revised (#75);
- a superseding ADR can drop a path of its predecessor's *Applies to* unseen (#87);
- the design revision's count runs on over a spec revision's own changes (#77);
- a ticket, a spec, or a comment cites a superseded or rejected ADR as if it bound the work (#81).

## Solution

Each failure is reported or refused by a script the project already runs, the hooks and CI
included: a sensor where the decision stays with a reader, a rule of a check where a reader
cannot be wrong. The skills that ask a session to look by hand point at the script instead.

## Existing behaviour

- The review-binding sensor reads a hand-off's `Reviewed at:` line and lists the commits after
  it; it reads no other field. Its self-test pins that.
- [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done):
  after a rework, only a review of the whole branch at its head binds.
- The traceability check reads a marker on one line only; a split marker is no marker.
- The plain-rules sensor's `--require` fails on no long sentence of a project ADR, proposed or not;
  its table pins the accepted case.
- The binding ADRs sensor reads *Applies to* fields but compares no successor with its
  predecessors; step 7 of section 3 of `propose-adr` asks the session to compare them by hand.
- The revision-due sensor counts every commit outside `docs/` since the line
  (NUC-design-is-revised §4); its self-test pins the count.
- The rule `docs/adr-refs` holds that a cited ADR exists; it accepts a citation of a superseded
  or rejected one anywhere.

What must stay: every case of the tables and self-tests named above that the tickets do not
change on purpose; each ticket names the cases it changes.

## Goals served

The template's specification is its scaffold, with no criteria of its own yet. The work serves the
template's purpose that its gates hold for every agent and every human, and the findings of
derived projects (NUC-template-learns-from-projects).

## User stories

1. As a session handing off, I want a sensor to list the headings and fields of the pull request
   template my hand-off lacks, so that the reviewer does not find them missing.
2. As a maintainer, I want a fold of reviewed fixups that keeps the tree to keep its review, so
   that a rework of commit messages costs no review round.
3. As an author of a test, I want the traceability check to fail on a marker I split over two
   lines, so that a citation is never lost unseen.
4. As the human accepting an ADR, I want each long sentence of a proposed project ADR refused,
   so that I never accept a sentence only a superseding ADR can shorten.
5. As a reviewer of a superseding ADR, I want the paths it drops from its predecessor's
   *Applies to* listed, so that I judge each drop.
6. As a project running design revisions, I want a spec's own revision to leave its changes out
   of the next count, so that no revision surveys them twice.
7. As a reader of a ticket, a spec, or a comment, I want no citation of a superseded or rejected
   ADR to stand there as binding, so that I never follow a decision that no longer holds.

## Implementation decisions

- Hand-off fields (#85): a mode of the review-binding sensor, which already reads the hand-off
  file. It reports each heading and each field of the pull request template the hand-off lacks,
  read off the template itself. A field counts only on a line of its own, never on an indented
  continuation of prose, and so does `Reviewed at:`. It reports and fails nothing. `review` and
  `work-tickets` run it in place of their loop.
- Review after a fold (#89), decided by the human on 2026-12-12: a rework on the same base whose
  head's tree equals the reviewed head's tree, where the range-diff shows only folded commits and
  changed messages, keeps its review; the hand-off names the range-diff and moves `Reviewed at:`.
  The sensor decides from the tree and the base the hand-off records, so it needs no commit a
  force-push left unreachable; the reader judges the range-diff.
  A rebase onto a newer main, or any change of the tree, keeps the whole-branch review.
  [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done)
  and NUC-main-only-via-pr §5, for a rebuilt `feat/` branch, say so; the review-binding sensor
  accepts such a head.
- Split markers (#74): the traceability check fails on a `Verifies:` line that ends in a comma or
  `and` and is followed by a comment line of identifiers only, with a key of its own.
- Long sentences (#75): `--require` fails on a sentence over 25 words in the Decision or
  Enforcement of a project ADR whose status is proposed; an accepted ADR stays reported only.
- Dropped paths (#87), decided by the human: a report line of the binding ADRs sensor, never a
  failure, listing for a proposed ADR with `Supersedes:` each path of a predecessor's *Applies to*
  the successor does not name.
- Revision count (#77), decided by the human: the sensor leaves out the changes a spec's closure
  covers, the commits of that spec's tickets up to the commit that deleted its spec, and counts
  the rest. A commit belongs to a spec by the ticket or spec file it deletes, by the merge of a
  ticket branch that brings it in, or by the ticket or spec its message names.
  NUC-design-is-revised §4 says so; the template corrects it in place.
- Citations of inactive ADRs (#81): the rule `docs/adr-refs` fails, with a reason of its own, on a
  citation of a superseded or rejected ADR in a file outside `docs/adr/`, unless the line also
  names its own successor; a rejected ADR has none. A generated file is exempt, the specification
  is not; its message says that only a
  human changes it, and the acceptance of a superseding ADR hands such a hit to the human.
- Each new rule key has its cases in the table of its check (`docs/check-tables`).

## Testing decisions

- Every rule and sensor mode is tested through its existing self-test and table, the seam each
  of them already has; a new key adds rows, never a self-test of its own.
- Each ticket's failing rows are red before its code and green after it, as the review of the
  ticket of revision-2026-11-18 showed for `docs/check-tables`.

## Out of scope

- #90, `docs/check-lists` reading block scalars: it ships with a later minor together with the nuc
  release that ports it, decided by the human on 2026-12-12.
- The helper and `remap.sh` splitting of #74's first proposal, and the comment's proposal on a
  doubled identifier: the check refusing a marker that names one ADR twice, and the map script
  dropping the second mention. Once a split marker fails, a doubled name across lines cannot
  stand; the doubled name on one line stays open in #74, which the
  release of v0.13.0 therefore does not close.
- The exemption of history-like sections #81 asks for: the record under `docs/adr/` is the
  history the rule exempts; a sentence of history elsewhere names the successor on its line.
- The due design revision; it runs as its own work, before or after this plan as the human says.
- Cutting the release: the maintainer's steps of Cutting a release in `CONTRIBUTING.md`, the move
  of the `Template release` line to v0.13.0 included.

## ADR impact

- Bind this work: NUC-checks-are-bash §1, §2 and §4, NUC-releases-are-semver-tags §3 (the minor),
  NUC-design-is-revised §4, NUC-main-only-via-pr, NUC-procedures-are-skills,
  NUC-adrs-are-named-by-category §4 and §6, NUC-decisions-cite-tests,
  NUC-template-learns-from-projects, NUC-base-is-fixed §2 (the blob list),
  NUC-decisions-are-proposed-then-accepted, NUC-documents-are-fixed, NUC-large-work-is-planned.
- Corrected in place, as the template corrects its own `NUC-` ADRs and its rule file, each with
  its line of the blob list:
  - [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done) and
    NUC-main-only-via-pr §5, the review after a fold (ticket 02);
  - NUC-design-is-revised §4, the count (ticket 06);
  - [`AGENTS.md` §4](../../../AGENTS.md#4-working-style) and the *Enforcement* of
    NUC-documents-are-fixed, what `--require` fails on (ticket 04);
  - the *Enforcement* of NUC-decisions-are-proposed-then-accepted, what the binding ADRs sensor
    lists (ticket 05);
  - NUC-adrs-are-named-by-category §6, a citation of an inactive ADR (ticket 07).

  Each but the one of ticket 05 changes a meaning a derived project takes up; before v1.0.0 a
  minor may carry that (NUC-releases-are-semver-tags §3). The one of ticket 05 only describes a
  new report line. Since each of these tickets changes the blob list, and tickets 03, 04, 05 and
  07 change `propose-adr`, they run one after another.
- No new ADR: each ticket implements a finding within the ADRs as they stand or as corrected.
