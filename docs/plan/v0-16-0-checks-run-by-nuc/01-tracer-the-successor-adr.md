# Ticket: tracer — the successor of NUC-checks-are-bash, `checks-run-by-nuc`

## What to build

The ADR that decides the checks says what the tree does: `nuc` runs the list it carries for the
release, a project declares its own checks in `nuc.toml`, and the template keeps bash only in its
skills, the library their scripts share (`.agents/lib/`), and its host adapter's directory
(`.github/scripts/`). The successor is proposed, reviewed by the human, and accepted. The old ADR
is superseded, and every citation of it moves to the successor's clause that carries it. The tree
stays green under `nuc` 0.13.0.

The draft is the starting point. It lives under `.scratch/after-v0-15-0/` of the main checkout,
so this ticket runs there, not in a separate worktree. The draft must be revised:

- the scripts outside the skills live in `.agents/lib/` and under `.github/scripts/`;
- its references to ADRs of `nuc-tools` take a form the docs rules accept for another repository;
- it carries a clause for every clause of the old ADR that still decides something, the root of a
  script and the mode of a script among them;
- a hook without `nuc` guards `main` and passes the rest, as NUC-hooks-run-nuc §7 decides; the
  parked first draft failed every hook instead.

## Acceptance criteria

- [ ] Given the proposal, when the human has reviewed it, then its commit changes only
      `docs/adr/` and the hand-off names that commit.
- [ ] Given the human's acceptance, when the headers are read, then the successor reads accepted
      and the old ADR reads superseded by it.
- [ ] Given the accepted successor, when `nuc gate` runs with `nuc` 0.13.0, then it passes, with
      no citation of NUC-checks-are-bash outside superseded ADRs, the shims under `.githooks/`,
      `docs/plan/`, and history.
- [ ] Given each `Verifies:` marker that cited the old ADR, when the tree is read, then it cites
      the successor, and traceability passes.
- [ ] Given the old ADR's nine clauses, when the body of the hand-off commit is read, then it
      holds the map from each clause to the successor's clause that carries it, or the reason it
      carries none.

## Read first

- Touches: `docs/adr/NUC-checks-are-bash.md`, `docs/adr/NUC-checks-run-by-nuc.md`,
  `docs/adr/NUC.blobs`, `docs/budget.txt`, `AGENTS.md`, and each file that cites the old ADR
  (`git grep -l NUC-checks-are-bash`), except the shims
- The skill `propose-adr`; `docs/adr/README.md`, the bullets *Supersession* and *Citations* under
  *Mechanics*
- NUC-decisions-are-proposed-then-accepted, clauses 3 to 6; NUC-adrs-are-named-by-category,
  clauses 4 and 6; NUC-hooks-run-nuc, clause 7
- The draft and its notes under `.scratch/after-v0-15-0/`
- `docs/backlog/checks-as-declarative-rules.md`, which points at the parked branch of the first
  draft; the branch is gone, and its *Where* line moves
- Seam: `nuc gate`. The spike of 2026-12-26 found that the docs-refs and budget-list rules fail
  until the citations and the budget line move, and that traceability passes.

## Blocked by

- None (can start immediately)

## Mode

with the human: the successor is a decision only the human accepts.
