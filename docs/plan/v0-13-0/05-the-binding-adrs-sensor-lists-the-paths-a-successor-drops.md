# Ticket: The binding ADRs sensor lists the paths a superseding ADR drops from its predecessor's Applies to

## What to build

For each proposed ADR in the tree with `Supersedes:`, whatever paths the run asks about, the
binding ADRs sensor reports each path of a predecessor's *Applies to* that the successor does not
name (#87). It reports and never fails, as the human decided; the reviewer is handed the line
and judges each drop. `propose-adr` section 3 step 7, which asks the session to compare the two by
hand, points at the line. The *Enforcement* of NUC-decisions-are-proposed-then-accepted, which
says what the sensor lists, names the line too; the template corrects it in place, with its line of
`docs/adr/NUC.blobs`.

## Acceptance criteria

- [ ] Given a proposed ADR that supersedes one whose *Applies to* names `a.sh` and `b.sh`, and that
      names only `a.sh`, when the sensor runs, then it reports `b.sh` with both identifiers.
- [ ] Given a successor that names every path of its predecessors, when the sensor runs, then it
      reports no dropped path.
- [ ] Given an accepted ADR with `Supersedes:`, when the sensor runs, then it reports nothing for
      it: the drop was judged at its proposal.
- [ ] Given any of these, when the sensor runs, then it exits as it does today: it fails on none.

## Read first

- Touches: `scripts/sensor-binding-adrs.sh`, `scripts/test-sensor-binding-adrs.sh`,
  `.agents/skills/propose-adr/SKILL.md` (section 3, step 7),
  `docs/adr/NUC-decisions-are-proposed-then-accepted.md` (*Enforcement*), `docs/adr/NUC.blobs`
- The *Applies to* readers of `scripts/lib/adr.sh`.
- NUC-adrs-are-named-by-category §4, supersession.

## Blocked by

- docs/plan/v0-13-0/04-require-fails-on-a-long-sentence-in-a-proposed-adr.md

## Mode

with the human: the template has no harness ADR for unattended work. Stop and hand off when a
path of an *Applies to* written as prose cannot be told from a path.
