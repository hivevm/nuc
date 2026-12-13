# Spec: slim, short instructions over deterministic checks, with the hand-off kept in git

## Problem

An agent working in a derived project reads more rule text with every release, and much of it
restates what a check already decides:

- from v0.11.0 to v0.13.0 the skills grew from 15,094 to 17,327 words and the scripts from 10,878
  to 12,752 lines. `AGENTS.md` holds 2,349 words, and the Decision and Enforcement sections of the
  `NUC-` ADRs hold 8,442. Nothing stops the growth, and a design revision rarely removes a rule;
- a rule is often written three times: in an ADR, in a skill, and in the check that decides it.
  Each edge case the check learns is written into the prose too, so the prose churns: the field
  loop of the `review` skill changed four times on 2026-12-11;
- the skills name a dozen sensors one by one, at different steps, though the check runner already
  runs most of them and prints one line for each;
- the review is bound to a head commit and read from the pull request description. A fold needs a
  `Folded from:` line and rules of its own, and the binding works only where the host is GitHub.

## Solution

An agent reads a short core and asks the repository for the rest:

- a ratchet check fails when the counted rule text differs from its recorded size. Text grows only
  by a human's decision, and a cut is recorded in the change that makes it. A design revision
  proposes a rule to drop;
- where a check decides a rule, the ADR states the intent and names the check, and the check's
  table holds the cases;
- the binding ADRs sensor prints, of the ADRs that paths alone do not decide, only the prose an
  agent still has to match by hand;
- the skills point at the check runner's sensor lines, not at each sensor;
- the review and the hand-off live in git, bound to a tree and a base. They need no pull request
  description and no fold rules, and they work on any host.

## Existing behaviour

- The review-binding sensor reads a hand-off from a pull request description: its `Reviewed at:`
  line, its `Folded from:` line, and the headings and fields of the pull request template it lacks.
  A workflow feeds it the description. Its self-test pins every case.
- [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done)
  and NUC-main-only-via-pr §5 say that the hand-off names the reviewed commit, that a sensor lists
  what landed after it, and that a fold keeps a review through `Folded from:`.
- With `--sections`, the binding ADRs sensor prints the binding ADRs' header, Decision, and
  Enforcement, then the whole *Applies to* of every ADR that paths alone do not decide. Its
  self-test pins both.
- The check runner prints one line per sensor it runs, with its headline and the number of lines
  more; `--verbose` prints the detail.
- The check runner, the checks workflow, and the required checks of `CONTRIBUTING.md` list the
  same checks (NUC-checks-are-bash §5), and the docs check fails a script in none of them.
- No check measures the size of rule text.

What must stay: every case of the self-tests and tables named above that a ticket does not change
on purpose; each ticket names the cases it changes. Every gate that fails today still fails, and
every rule a check decides today is still decided by it.

Migration: a pull request open when ticket 02 lands still binds through `Reviewed at:` until
ticket 03 removes it. A derived project takes the change up with the release that carries ticket
03, in one step.

## Goals served

The template's specification is its scaffold, with no criteria of its own yet. The work serves the
template's principles of simplicity and proportionality
([`AGENTS.md` §1](../../../AGENTS.md#1-principles)), its purpose that its gates hold
for every agent and every human, and, by moving the hand-off into git, its use outside GitHub.

## User stories

1. As an agent starting work, I want only the prose I must match printed besides the ADRs that
   bind my paths, so that I spend my context on the work.
2. As an agent following a skill, I want one place for the state of the sensors, so that no skill
   names a sensor the runner already runs.
3. As the human, I want a check to fail when rule text grows, so that the template grows only when
   I decide it should.
4. As the human running a design revision, I want it to propose a rule to drop, so that rules
   that prevent nothing leave.
5. As a reviewer, I want my review recorded in git against a tree and a base, so that a fold
   keeps it without extra rules, on any host.
6. As a maintainer of a project on GitLab or Forgejo, I want the review binding to need no pull
   request description, so that the gate holds there too.
7. As an author of an ADR, I want the check's table to be the full rule, so that I write the
   intent once and never restate its cases.

## Implementation decisions

- **Budget ratchet** (the human chose a ratchet, and counting every Markdown file of a skill, on
  2026-12-13): a check counts the words of `AGENTS.md`, of every Markdown file of each skill, and
  of the Decision and Enforcement of each `NUC-` ADR. It compares each count with a baseline in a
  tracked file.
  - A count over its baseline fails: raising the baseline is a line in the diff, which the
    hand-off names for the human.
  - A count under its baseline fails too, and names the count to record, so that a cut is locked
    in by the change that makes it.
  - A counted item without a baseline fails, such as a new skill or a new ADR.
  - A derived project counts nothing of its own, by the human's decision of 2026-12-13.
- **Intent in prose, cases in the check**: where a check decides a clause, the clause states its
  intent in a sentence or two and names the check and its key. The check's table is the full
  rule. New and corrected clauses of this spec follow this at once. Existing clauses follow it when
  a normalization restates them, not in this spec.
- **Hand-off in git** (the human chose commit trailer and body on 2026-12-13): the hand-off is a
  commit with an empty diff, appended at the head of the branch. Its message carries the hand-off
  text and the trailers `Reviewed-tree:` and `Reviewed-base:`.
  - `Reviewed-tree` is the tree of the last commit a review saw, after the round that saw the
    fixes. `Reviewed-base` is that commit's merge base with `main`.
  - The review binds where the head's tree equals `Reviewed-tree` and its merge base equals
    `Reviewed-base`.
  - Otherwise the sensor lists each commit the review did not see: those after the last commit
    whose tree equals `Reviewed-tree`, before the hand-off commit or after it. Where no commit
    has that tree, it reports that only a review of the whole branch binds.
  - A fold that keeps the tree and the base keeps the review, so `Folded from:` goes.
  - The commit is appended, not amended, because an amend rewrites history, which
    NUC-main-only-via-pr §2 keeps with the human. The ADR of ticket 02 confirms this form. If it
    chooses another, ticket 02's criteria are revised with the human before its implementation.
- **Expand, migrate, contract**: ticket 02 adds the git binding beside the description binding;
  ticket 03 removes the description binding, `Folded from:`, and the rules that only served it.
- **Context**: the binding ADRs sensor stays the context command under its name. With
  `--sections`, its part on the ADRs that paths do not decide prints only the prose items of their
  *Applies to*.
- **Status**: no new script. The check runner's sensor lines are the status, and `--verbose` the
  detail. A skill names a sensor itself only where it needs an option the runner does not pass,
  or one that runs on instruction.
- **Order**: the tickets run in series, since each changes counted text and so the one baseline
  file.
- **Command names**: the scripts keep their names. `nuc` stays the binary of NUC-hooks-run-nuc.
  The commands that the parked proposal on the branch `docs/nuc-checks-run-by-nuc` gives `nuc` can
  take over the scripts later, through its parity run.

## Testing decisions

- Each script is tested by its self-test on fixtures, its cases in a table where it has one
  (`docs/CONVENTIONS.md`, "A check's cases are a table").
- The review binding copies the fixture repositories of the review-binding sensor's self-test; a
  case builds a branch, fixes after a review, a hand-off commit, and a fold.
- The budget check needs files, not histories: a fixture tree per case and a table of expected
  keys, like the docs check's record fixtures.
- The output of the binding ADRs sensor is pinned on its fixtures, by lines, not by wording.

## Out of scope

- The host adapter: moving the workflows, the pull request template, `CODEOWNERS`, the repository
  settings sensor, and the backlog in issues under a GitHub adapter. That is the next spec.
- Restating the `NUC-` ADRs, `AGENTS.md`, and the skills in short form. That is a normalization
  after this spec, on the human's instruction.
- Reviving the parked proposal on the branch `docs/nuc-checks-run-by-nuc`, or moving any script
  into `nuc`.
- Changing the linear rebuild of a `feat/` branch or the merge commit into `main`.
- A limit on the length of commit subjects: a backlog entry, by the human's decision of
  2026-12-13.

## ADR impact

Binding: NUC-large-work-is-planned (this plan), NUC-checks-are-bash (a new check, the three
lists), NUC-main-only-via-pr (hand-off and fold), NUC-decisions-are-proposed-then-accepted (the
review-binding and binding ADRs sensors), NUC-documents-are-fixed (`AGENTS.md`, the pull request
template), NUC-design-is-revised (the revision proposes a drop), NUC-procedures-are-skills (the
skills that name sensors).

New ADRs, proposed in the ticket that implements them and accepted by the human in its pull
request:

- ticket 01: a `NUC-` ADR on the budget ratchet and on intent in prose with cases in the check;
- ticket 02: a `NUC-` ADR on the hand-off in git, bound to a tree and a base. It changes
  NUC-main-only-via-pr §5 and
  [`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done),
  and decides whether that is a correction in place or a successor.

The other tickets correct a `NUC-` clause in place, as the template does with its own ADRs
(NUC-decisions-are-proposed-then-accepted §6). Each such commit carries the text that cites the
clause, as clause 4 of the same ADR allows. Ticket 06 adds a duty that way, as v0.13.0 added
refusals in place.
