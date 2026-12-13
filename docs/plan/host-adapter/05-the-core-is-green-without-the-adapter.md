# Ticket: The core is green without the adapter, and the documents say where the host ends

## What to build

The template-setup self-test gains a path without the GitHub directory, without the GitHub host
directory, and without `gh` on the `PATH`. It closes the setup and runs the check runner and the
hooks green. The architecture overview, the contributing guide, the README, and the setup guide
say what the core is and what the adapter is, and how a project on another host replaces the
adapter with one CI file that calls the check runner.

## Acceptance criteria

- [ ] Given the template without the adapter and without `gh`, when the setup closes and the check
      runner runs, then it is green, and the hooks refuse and pass as with the adapter.
- [ ] Given the documents, when the documentation check and the budget check run, then they pass;
      the rule text the documents name grows only by the lines the human accepts in the hand-off.
- [ ] Given the setup guide, when a project on another host follows it, then it names each file
      of the adapter to delete and the one CI file to write. The setup adds no step that asks for
      the host (the human's decision of 2026-12-13).

## Read first

- Touches: `scripts/test-template-setup.sh`, `TEMPLATE-SETUP.md`, `docs/ARCHITECTURE.md`,
  `CONTRIBUTING.md`, `README.md`, the `setup-project` skill, `scripts/budget.txt`
- The existing paths of `scripts/test-template-setup.sh`, such as the small-project path.

## Blocked by

- docs/plan/host-adapter/02-the-core-calls-no-host-cli.md
- docs/plan/host-adapter/04-what-reads-the-adapter-moves-with-it.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work, and the rule
text may grow, which only the human accepts.
