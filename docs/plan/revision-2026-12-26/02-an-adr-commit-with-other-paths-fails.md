# Ticket: a commit that changes an ADR's text and a path outside `docs/adr/` fails

## What to build

[NUC-decisions-are-proposed-then-accepted §4](../../adr/NUC-decisions-are-proposed-then-accepted.md)
says that a commit that changes the text of an ADR must change nothing outside `docs/adr/`, with
the exceptions of a normalization and of the template's correction of its own `NUC-` ADRs. The
review binding sensor lists such a commit and fails nothing.

On the tracer branch of spec v0-16-0-checks-run-by-nuc (hivevm/nuc#171), the fix of the first
review round mixed the text of the successor ADR with the scripts and `nuc.toml`. None of the
three review rounds reported it. The sensor's report found it after them, and the human had the
commit split into one of ADRs and one of the rest, with the later commits replayed onto them.
The split cost a further rebuild of a reviewed branch. A check would have refused the commit when
it was made ([`AGENTS.md` §5](../../../AGENTS.md#5-quality-bar--definition-of-done)).

A sensor becomes a check only by a decision
([NUC-checks-run-by-nuc §4](../../adr/NUC-checks-run-by-nuc.md)), and a rule of the list is a
release of `nuc` ([NUC-checks-run-by-nuc §1](../../adr/NUC-checks-run-by-nuc.md)). So this ticket
drafts the decision and the request, and the human decides both:

- a correction in place of the *Enforcement* of NUC-decisions-are-proposed-then-accepted that
  names a rule, such as one of the pre-commit hook or of `nuc gate`, in place of the sensor's
  report;
- a finding for `nuc-tools` that asks for the rule, with the case of #171 and the exceptions of
  clause 4 as its fixtures;
- or neither: the sensor stays, since the review skill already hands its line to every review
  through `nuc gate --verbose`, and the work says whether the rounds of #171 were handed it.

## Acceptance criteria

- [ ] Given the draft of the finding for `nuc-tools` under `.scratch/`, when the human reads it,
      then it names the case of #171, the exceptions of clause 4, and the key a refusal ends in.
- [ ] Given the human's decision, when the *Enforcement* of
      NUC-decisions-are-proposed-then-accepted is read, then it names the rule, or the hand-off
      says why the sensor stays.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: `docs/adr/NUC-decisions-are-proposed-then-accepted.md`, `docs/adr/NUC.blobs`,
  `docs/budget.txt`
- The hand-off commit of hivevm/nuc#171, section *Review*: `git log --grep='^Reviewed-tree: '`
  on the merge of #171
- `nuc sense review-binding`; NUC-checks-run-by-nuc §1 and §4
- NUC-decisions-are-proposed-then-accepted §4 and §6

## Blocked by

- None (can start immediately)

## Mode

with the human: turning a sensor into a check is a decision, and the finding for `nuc-tools`
leaves the machine only on the human's instruction.
