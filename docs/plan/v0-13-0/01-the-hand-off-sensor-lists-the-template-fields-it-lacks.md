# Ticket: The review-binding sensor lists the headings and fields of the pull request template a hand-off lacks

## What to build

A session runs the review-binding sensor on its hand-off draft and gets back each heading and each
field of the pull request template the draft lacks, read off the template itself (#85). The sensor
reports and fails nothing. The `review` skill (section 5) and the `work-tickets` skill (section 3,
step 2) run it in place of the loop they carry since v0.12.3.

A field counts only on a line of its own:

- after a list mark, indented or not, as a hand-off writes it and as a `feat/` pull request
  nests the hand-offs it gathers;
- or at the left margin, on the first line, or after a blank line, a heading, or another field
  at the left margin, as a trailer of a commit message stands. A whole hand-off that is one
  `Reviewed at:` line counts, as the sensor's self-test pins today.

Any other line continues a paragraph or a list item, indented or not, and is no field. The
same holds for the `Reviewed at:` line the sensor already reads, which closes the limit the
comment on #85 names: today a wrapped prose line that starts with `Reviewed at:` counts, and the
sensor takes a hash in it for the reviewed commit.

## Acceptance criteria

- [ ] Given a hand-off that holds every heading and field of the template, when the sensor runs on
      it, then it reports none missing and exits 0.
- [ ] Given a hand-off without the heading `## Doubts` and without the field `- Demo:`, when the
      sensor runs, then it names both, and exits 0.
- [ ] Given a field that only an indented continuation line of prose starts with, when the sensor
      runs, then it counts the field as missing, unlike the loop of v0.12.3.
- [ ] Given a hand-off whose only `Reviewed at:` with a hash stands on an indented continuation
      line of prose, when the sensor runs, then it reads no reviewed commit from it and reports
      the review as bound to nothing.
- [ ] Given a paragraph of prose at the left margin whose wrapped second line starts with
      `Reviewed at:` and a hash, when the sensor runs, then it reads no reviewed commit from it.
- [ ] Given a pull request template with a heading of the project's own, when the sensor runs on a
      hand-off without it, then it names that heading: it reads the template, not a list of its
      own.
- [ ] Given the `review` and `work-tickets` skills, when their hand-off steps are read, then they
      run the sensor and carry no loop of their own.

## Read first

- Touches: `scripts/sensor-review-binding.sh`, `scripts/test-sensor-review-binding.sh`,
  `.agents/skills/review/SKILL.md`, `.agents/skills/work-tickets/SKILL.md`
- `.github/PULL_REQUEST_TEMPLATE.md`, the fields the sensor reads off.
- The loop of `review` section 5, which this replaces, and its list marks.
- Golden path: the `--hand-off` reading the sensor already has.

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR to answer the conditions of unattended work in
[`AGENTS.md` §4](../../../AGENTS.md#4-working-style), and the sensor's report goes into every
hand-off a derived project writes. Stop and hand off when the template's fields cannot be read off
it without a list of the sensor's own.
