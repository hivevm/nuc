# Ticket: One reader of the Supersedes field, which the docs check and the binding ADRs sensor share

## What to build

The header of `scripts/lib/adr.sh` says that every script reads an ADR's header one way. The
`Supersedes:` field is read twice, in two ways:

- `read_adr_headers` of `scripts/check-docs.sh` reads it, with its continuation lines, in its
  awk pass over the record (`ADR_SUPERSEDES`);
- `drops` of `scripts/sensor-binding-adrs.sh`, added by ticket 05 of v0-13-0, reads it with an awk
  of its own and the literal `^- [*][*]Supersedes:[*][*]`, not `ADR_ITEM_RE`, and `successors`
  greps for it a third time.

The second reader repeated what the first already handled and missed it at first: review round 1
of ticket 05 found, as a must-fix, that a predecessor named bare or by a link of other text was not
read (the hand-off of v0-13-0, *Review*, ticket 05). The design revision of 2026-12-13 found this
as logic written a second time.

One function of `scripts/lib/adr.sh` reads the identifiers a `Supersedes:` field names, its
continuation lines included, whether linked, bare, or the target of a link of other text. Both
scripts call it. Neither changes what it decides.

## Acceptance criteria

- [ ] Given the tree, when `scripts/check-docs.sh` and `scripts/sensor-binding-adrs.sh` are read,
      then neither carries a reader of the `Supersedes:` field of its own; each calls the one of
      `scripts/lib/adr.sh`.
- [ ] Given the rows of `docs/adr-supersessions` in `scripts/fixtures/check-docs-record.txt`
      and the section "the paths a successor drops" of `scripts/test-sensor-binding-adrs.sh`,
      when both self-tests run, then every existing case passes unchanged.
- [ ] Given a successor whose `Supersedes:` field names one predecessor bare on its first line and
      one by a link of other text on a continuation line, when the sensor and the docs check read
      it, then both read the same two identifiers; a case pins it in each self-test.

## Read first

- Touches: `scripts/lib/adr.sh`, `scripts/check-docs.sh`, `scripts/sensor-binding-adrs.sh`,
  `scripts/test-sensor-binding-adrs.sh`, `scripts/fixtures/check-docs-record.txt`
- The header of `scripts/lib/adr.sh`; `read_adr_headers` of `scripts/check-docs.sh`; `drops` and
  `successors` of `scripts/sensor-binding-adrs.sh`.
- `docs/CONVENTIONS.md`: "A check's cases are a table".

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. The self-tests
decide each criterion, and a wrong result costs one revert. The run time of `check-docs.sh` must
not grow, since its one awk pass exists to read the record once: stop and hand off where the shared
reader costs a second pass over the record.
