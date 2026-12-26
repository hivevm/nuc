# Ticket: the setup self-test holds that a set-up project passes its gate

## What to build

The setup self-test proves again what v0.15.0 left without a test: a project set up from the
template has every placeholder replaced, and its tree passes `nuc gate`. Where it adds little
cost, the same case runs on the path without a Dev Container.

## Acceptance criteria

- [ ] Given a fixture copy of the template's tree, when the setup replaces the placeholders, then
      no placeholder the template-identity rule names remains. The case was seen to fail with one
      replacement taken out.
- [ ] Given that set-up copy, when `nuc gate` runs on it, then it passes. The case was seen to
      fail with a placeholder left in place.
- [ ] Given the path without a Dev Container, when it is added to the case, then it passes, or
      the hand-off says why it costs too much.
- [ ] Given the self-test, when `nuc gate` runs on the template's tree, then it passes in its
      declared check.

## Read first

- Touches: `.agents/skills/setup-project/test-setup.sh`, `.github/scripts/test-setup.sh`,
  `nuc.toml` (the declared check)
- The cases 1 to 3 of `scripts/test-template-setup.sh` at v0.14.5:
  `git show v0.14.5:scripts/test-template-setup.sh`
- `nuc explain docs/template-identity` and `nuc explain github/template-identity`
- Seam: the setup self-test's fixture copy; prior art: its remaining cases

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: no harness ADR in the template allows unattended work.
