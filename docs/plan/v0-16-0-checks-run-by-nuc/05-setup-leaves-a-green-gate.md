# Ticket: the setup self-test holds that a set-up project passes its gate

## What to build

The setup self-test proves again what v0.15.0 left without a test. With only the setup file
deleted, the identity rules name every file that carries a placeholder, so a placeholder no rule
knows is caught. A project set up from the template passes `nuc gate`. Where it adds little cost,
the same case runs on the path without a Dev Container.

The setup scripts and both setup self-tests also drop the branches and cases they keep for a tree
that still has the runner, where such a tree cannot reach them. The setup's close names one case:
a project partway through the setup that takes up a newer release. The hand-off says whether that
case can still happen, and the branch stays where it can.

## Acceptance criteria

- [ ] Given a fixture copy of the template's tree with the setup file deleted and nothing else
      done, when the template-identity rules run on it, then each file that carries a placeholder
      token is named in their output. The case was seen to fail with a token added to a file no
      rule names.
- [ ] Given a fixture copy set up by scripted edits that follow the steps' wording, as the old
      case 2 did, when `nuc gate` runs on it, then it passes. The case was seen to fail with a
      placeholder left in place.
- [ ] Given the path without a Dev Container, when it joins the case, then it passes. Where it adds
      more than 30 s to the self-test, the hand-off drops it and says so.
- [ ] Given the branches for a tree with the runner, when they are gone, then the self-tests pass
      with the cases for that tree removed, each named in the hand-off with its reason.
- [ ] Given the self-test, when `nuc gate` runs on the template's tree, then it passes in its
      declared check.

## Read first

- Touches: `.agents/skills/setup-project/setup.sh`, `.agents/skills/setup-project/test-setup.sh`,
  `.github/scripts/setup.sh`, `.github/scripts/test-setup.sh`, `nuc.toml` (the declared check)
- The cases 1 to 3 of `scripts/test-template-setup.sh` at v0.14.5:
  `git show v0.14.5:scripts/test-template-setup.sh`
- `nuc explain docs/template-identity` and `nuc explain github/template-identity`
- Seam: the setup self-test's fixture copy; prior art: its remaining cases

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: no harness ADR in the template allows unattended work.
