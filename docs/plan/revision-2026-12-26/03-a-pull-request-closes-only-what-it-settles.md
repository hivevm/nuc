# Ticket: a pull request's body closes only the issues the change settles whole

## What to build

The body of the release pull request of v0.16.0 (hivevm/nuc#178) carried the release notes. The
notes said "Closes hivevm/nuc#167, #168, #172, and the citation part of #165" and "Closes #166 in
part". GitHub read the closing keywords and closed hivevm/nuc#166, #167, #168, #172, and #173 at
the merge. The hand-off of the branch had said that they close by hand once v0.16.0 is tagged,
since a release body closes nothing. #166 was settled only in part, and the maintainer reopened
it by hand with a comment.

No text of the template says how a pull request's body names an issue, and no rule reads the body
or the hand-off commit for a closing keyword. `nuc branch ready` already reads the hand-off
commit at the head of a branch for the form of its `Measures:` line.

The work drafts, for the human to choose:

- a sentence in the guide where a pull request is opened, or in the release steps, that the
  template names an issue a change settles in part, or closes by hand after a tag, without a
  closing keyword of the host;
- or a finding for `nuc-tools` that `nuc branch ready` refuses a closing keyword in the hand-off,
  with the case of #178 as its fixture;
- or both.

## Acceptance criteria

- [ ] Given the human's choice, when the guide is read, then it says how a pull request's body
      names an issue the change does not close, or the hand-off says why it does not.
- [ ] Given a finding for `nuc-tools` the human chose, when it is drafted under `.scratch/`, then
      it names the closing keywords GitHub reads and the case of #178.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: `CONTRIBUTING.md`, the sections *Integration branches* and *Cutting a release*,
  where a pull request is opened
- `gh pr view 178 --json body,closingIssuesReferences`; the events of hivevm/nuc#166
- GitHub's documentation of the keywords that link a pull request to an issue
- NUC-releases-are-semver-tags §2, the pull request that moves the line; NUC-host-is-an-adapter §2

## Blocked by

- None (can start immediately)

## Mode

with the human: the choice between a sentence and a rule of `nuc` is the human's, and a finding
for `nuc-tools` leaves the machine only on the human's instruction.
