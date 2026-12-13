# Ticket: The core is green without the adapter, and the rule text names no host

## What to build

The template-setup self-test gains a path without the GitHub directory, the GitHub host
directory, and `gh` on the `PATH`. It closes the setup and runs the check runner and the hooks
green. The rule text names the host only where the adapter is meant:

- `AGENTS.md` speaks of the host's issue templates, credentials, and secrets, and names GitHub
  as the adapter of the template;
- the catalogue entries on toolchain, secrets, and container access name the CI file of the
  adapter;
- the architecture overview, the contributing guide, the README, and the setup guide say what the
  core is and what the adapter is.

The setup guide says how a project on another host removes the adapter, writes one CI file that
installs `nuc` and calls the check runner, and protects `main` on its host. The setup adds no
step that asks for the host (the human's decision of 2026-12-13).

## Acceptance criteria

- [ ] Given the template without the adapter and without `gh`, when the setup closes and the check
      runner runs, then it is green, and the hooks refuse and pass as with the adapter.
- [ ] Given the setup guide, when a test reads it, then it names every path of the GitHub
      directory and the GitHub host directory.
- [ ] Given the change, when the budget check runs, then `AGENTS.md` and each changed skill stay
      at or below their lines; a rise is named in the hand-off for the human to accept.

## Read first

- Touches: `scripts/test-template-setup.sh`, `TEMPLATE-SETUP.md`, `AGENTS.md`,
  `docs/ARCHITECTURE.md`, `CONTRIBUTING.md`, `README.md`, the `setup-project` skill, the
  toolchain, secrets, and container-access entries of the `propose-adr` catalogue,
  `docs/adr/NUC.blobs`, `scripts/budget.txt`
- The existing paths of `scripts/test-template-setup.sh`, such as the small-project path.

## Blocked by

- docs/plan/host-adapter/05-what-reads-the-adapter-moves-with-it.md

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work, and the rule
text may grow, which only the human accepts.
