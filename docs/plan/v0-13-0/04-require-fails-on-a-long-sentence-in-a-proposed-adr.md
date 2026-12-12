# Ticket: `--require` of the plain-rules sensor fails on a long sentence in a proposed project ADR

## What to build

`--require` fails on a sentence over 25 words in the Decision or Enforcement of a project ADR
whose status is proposed, since it can still be revised (#75). An accepted ADR stays reported
only, as today: after its acceptance only a superseding ADR or a normalization shortens it.
Four texts say what `--require` fails on or passes, and each says what it now does:
`propose-adr` section 4; the `review` skill, which calls a long sentence of a proposed ADR a
lesser finding and says that `check-all.sh` passes it; the paragraph on the sensor in
[`AGENTS.md` §4](../../../AGENTS.md#4-working-style); and the *Enforcement* of
NUC-documents-are-fixed, which is the decision that makes the sensor a check
(NUC-checks-are-bash §4). The template corrects the last two in place, each with its line of
`docs/adr/NUC.blobs`.

## Acceptance criteria

- [ ] Given a change that adds a 26-word sentence to the Decision of a proposed project ADR,
      when the sensor runs with `--require`, then it fails and names the ADR and the sentence's
      line.
- [ ] Given the same sentence in an accepted project ADR, when the sensor runs with `--require`,
      then it reports the sentence and passes.
- [ ] Given the same sentence in the Context of a proposed ADR, as today, when the sensor runs with
      `--require`, then it passes: only Decision and Enforcement are held.
- [ ] Given `AGENTS.md` and NUC-documents-are-fixed, when they are read, then they name the
      long sentence of a proposed project ADR among what `--require` fails on, and
      `docs/adr/NUC.blobs` holds the new blob of each.
- [ ] Given this repository, when `scripts/check-all.sh` runs, then the sensor passes.

## Read first

- Touches: `scripts/sensor-plain-rules.sh`, `scripts/fixtures/plain-rules.txt`,
  `scripts/test-sensor-plain-rules.sh`, `.agents/skills/propose-adr/SKILL.md` (section 4),
  `AGENTS.md` (section 4, the paragraph on the sensor), `.agents/skills/review/SKILL.md`
  (section 1, on what `check-all.sh` passes, and the lesser findings of section 2),
  `docs/adr/NUC-documents-are-fixed.md` (*Enforcement*), `docs/adr/NUC.blobs`
- The notation of `scripts/fixtures/plain-rules.txt`, which has no step yet that makes an ADR
  proposed; the ticket adds one.
- NUC-checks-are-bash §4, a sensor that a decision makes a check.
- The rows of `scripts/fixtures/plain-rules.txt` for `--require`.

## Blocked by

- docs/plan/v0-13-0/03-the-traceability-check-fails-on-a-split-marker.md
- docs/plan/v0-13-0/06-the-revision-count-leaves-out-a-closed-spec.md

## Mode

with the human: the template has no harness ADR for unattended work, and `--require` gates the
ADRs every derived project proposes. Stop and hand off when the status of an ADR cannot be read
by the readers of `scripts/lib/adr.sh`.
