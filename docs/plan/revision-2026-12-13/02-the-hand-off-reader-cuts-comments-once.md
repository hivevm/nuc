# Ticket: The review-binding sensor cuts comments one way and reads the template once, and its workflow says what it reports

## What to build

Ticket 01 of v0-13-0 gave `scripts/sensor-review-binding.sh` a second cutter of HTML comments:
`uncommented` reads the pull request template, and `uncomment` inside the awk of `hand_off_lines`
reads the hand-off, the latter aware of fences and inline code. `template_fields` reads the
template on each call, and the sensor calls it twice in one run, from `known_fields` and from
`lacking`. The header and the step of `.github/workflows/review-binding.yml` still say the job
reads the `Reviewed at:` line only, not that it lists the headings and fields a description lacks.

Review round 3 of ticket 01 found both and left them for a later change (the hand-off of v0-13-0,
*Doubts*, ticket 01). The design revision of 2026-12-13 found this as logic written a second time,
and a part the workflow's description no longer names.

- One cutter of comments serves the template and the hand-off.
- The template is read once a run.
- The header and the step name of `review-binding.yml` say that the job also lists the headings
  and fields of the pull request template the description lacks.

What the sensor reports does not change.

## Acceptance criteria

- [ ] Given the tree, when `scripts/sensor-review-binding.sh` is read, then it holds one function
      that cuts HTML comments, and reads `.github/PULL_REQUEST_TEMPLATE.md` once a run.
- [ ] Given the 85 cases of `scripts/test-sensor-review-binding.sh`, when it runs, then each
      passes unchanged.
- [ ] Given a template whose comment holds a fence or a backtick, when the sensor reads its fields,
      then it reads the same fields as before; a case pins it.
- [ ] Given `.github/workflows/review-binding.yml`, when its header and step are read, then they
      name both reports of the job.

## Read first

- Touches: `scripts/sensor-review-binding.sh`, `scripts/test-sensor-review-binding.sh`,
  `.github/workflows/review-binding.yml`
- The header of `scripts/sensor-review-binding.sh`, and `uncommented`, `template_fields`,
  `hand_off_lines`, `known_fields`, and `lacking`.

## Blocked by

- None (can start immediately)

## Mode

with the human: the template has no harness ADR to answer a cap on open agent work. The self-test
decides each criterion, and a wrong result costs one revert. Stop and hand off where one cutter
would change a field the template's comments hide today, since the template's comments quote
fields on purpose.
