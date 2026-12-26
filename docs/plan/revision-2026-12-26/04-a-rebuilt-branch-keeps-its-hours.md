# Ticket: a rebuilt `feat/` branch keeps the hours its measure reads

## What to build

`nuc sense work-measures` reads the hours of a branch from its first commit to its merge. For the
`feat/` branch of spec v0-16-0-checks-run-by-nuc (hivevm/nuc#177) it reads 0 h. The rebuild of
step 7 of [Integration branches](../../../CONTRIBUTING.md#integration-branches) recreated each
topic commit from a message file, so every commit carries an author date of 08:23 on 2026-12-26.
The merge followed at 08:35. The tickets the branch gathers could start only after #171 merged at
06:14, and their work ran until the hand-off at 08:31, so the branch was open about two hours.
A design revision that looks for a branch open long cannot see one that was rebuilt this way
([NUC-design-is-revised §3](../../adr/NUC-design-is-revised.md), and step 6 of the
[design-revision skill](../../../.agents/skills/design-revision/SKILL.md#6-what-the-work-cost-and-what-slowed-it)).

`git rebase --autosquash` keeps the author date of each commit it folds into. A rebuild that
creates its commits anew does not, unless it passes the date on.

The work decides with the human where the hours live:

- the rebuild of step 7 keeps the author date of the earliest commit of each topic, such as by
  `git commit --date=<date>`, and the guide says so;
- or the hand-off's `Measures:` line carries the hours, and a finding for `nuc-tools` asks the
  sensor to read them there;
- or the sensor reads the earliest commit of the branches the `feat/` branch merged, which a
  finding for `nuc-tools` asks for.

## Acceptance criteria

- [ ] Given a `feat/` branch rebuilt by the chosen way, when `nuc sense work-measures` reads its
      merge on a throwaway clone, then the hours are those from the first commit of its work,
      not from the rebuild.
- [ ] Given the guide or the hand-off form the human chose, when it is read, then it says how the
      rebuild keeps the hours.
- [ ] Given the changed tree, when `nuc gate` runs, then it passes.

## Read first

- Touches: `CONTRIBUTING.md` (*Integration branches*, step 7), or
  `.agents/skills/review/handoff.md`
- `nuc gate --verbose`, the line of the work measures sensor
- The commits of #177: `git log --format='%h %ad %cd %s' --date=iso 6a965b2^1..6a965b2^2`

## Blocked by

- None (can start immediately)

## Mode

with the human: which tool keeps the hours is the human's choice, and a finding for `nuc-tools`
leaves the machine only on the human's instruction.
