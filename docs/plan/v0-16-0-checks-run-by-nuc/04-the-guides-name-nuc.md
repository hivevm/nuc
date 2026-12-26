# Ticket: the guides and the comments name nuc and today's paths

## What to build

A reader of the contributor guide, the setup guide, the README, the checks workflow, the blob
list's header, and the backlog finds the commands of `nuc` and the paths that exist. This ticket
changes text only; the scripts and their self-tests are ticket 05's.

Where it looked first:
- `CONTRIBUTING.md`: the root of a script, the gate, the self-tests, the git hooks;
- `TEMPLATE-SETUP.md` and `README.md`;
- the header of `.github/workflows/checks.yml`, its runner wording included;
- the header of `.githooks/nuc.blobs`;
- `docs/backlog/`.

## Acceptance criteria

- [ ] Given the tree outside `docs/adr/`, `docs/plan/`, the shims, the files of ticket 05, and
      history, when it is searched for a path under `scripts/` outside `.github/scripts/`, for
      `check-all`, and for "runner", then no hit remains but those the body of the hand-off
      commit lists, each with its reason; a hit on a CI machine (a GitHub-hosted runner) needs no
      reason.
- [ ] Given the shims' comments and the texts of `nuc` that cite the old ADR, when the ticket
      closes, then a finding for `nuc-tools` is drafted under `.scratch/` for the human to send.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: the files named above
- `nuc explain <rule>` for each rule the text names in place of a script
- The skill `review`, section *Inputs*: a check that leaves is searched across documents
- Seam: `nuc gate`

## Blocked by

- docs/plan/v0-16-0-checks-run-by-nuc/01-tracer-the-successor-adr.md

## Mode

with the human: the finding for `nuc-tools` leaves the machine only on the human's instruction.
