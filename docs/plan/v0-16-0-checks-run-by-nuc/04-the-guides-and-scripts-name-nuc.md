# Ticket: the guides, the comments, and the skills name nuc and today's paths

## What to build

A reader of the contributor guide, the setup guide, the README, the checks workflow, the blob
list's header, the backlog, and the skills finds the commands of `nuc` and the paths that exist.
The template's own scripts drop the branches they keep for a tree that still has the runner,
since they only run on the template's tree of the release. The design-revision skill asks only for
evidence a tool or a session can find.

Where it looked first: `CONTRIBUTING.md` (the root of a script, the gate, the self-tests, the git
hooks), `TEMPLATE-SETUP.md`, `README.md`, the header of `.github/workflows/checks.yml`, the header
of `.githooks/nuc.blobs`, `.agents/skills/design-revision/SKILL.md` ("a commit that was red
alone"), `.agents/skills/setup-project/`, `.github/scripts/`, and `docs/backlog/`.

## Acceptance criteria

- [ ] Given the tree outside `docs/adr/`, the shims, and history, when it is searched for a path
      under `scripts/` outside `.github/scripts/`, then each hit is one the hand-off names with its
      reason.
- [ ] Given the setup and adapter scripts, when their branches for a tree with the runner are gone,
      then their self-tests pass with the cases for that tree removed, each named in the hand-off.
- [ ] Given the design-revision skill, when it lists the evidence of a finding, then it names no
      commit red alone.
- [ ] Given the shims' comments and the texts of `nuc` that cite the old ADR, when the ticket
      closes, then a finding for `nuc-tools` is drafted under `.scratch/` for the human to send.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: the files named above
- `nuc explain <rule>` for each rule the text names in place of a script
- The skill `review`, section *Inputs*: a check that leaves is searched across documents
- Seam: `nuc gate`; the self-tests of `.agents/skills/setup-project/` and `.github/scripts/`

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: the finding for `nuc-tools` leaves the machine only on the human's instruction.
