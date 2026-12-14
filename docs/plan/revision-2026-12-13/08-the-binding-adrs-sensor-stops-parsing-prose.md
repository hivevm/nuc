# Ticket: The prose of an Applies to is printed whole, not cut by a parser of English

## What to build

Ticket 04 of spec `slim` gave `scripts/sensor-binding-adrs.sh --sections` the function
`prose_of`. Of the ADRs that paths alone do not decide, it prints only the items of the *Applies
to* that no path of the tree decides. It splits the field at commas, `and`, and `or`, and
guesses which item is a path and which is prose. The output fell from 410 to 178 words of prose
on the template.

It is a parser of English sentences in some 50 lines of bash. The work met three defects in it:

- review round 1 of tickets 02 to 06: prose beside a path was dropped;
- review round 2: the `and`/`or` split dropped words in backticks that are no path;
- the hand-off of #104, *Unsure*: an item can lose its antecedent. With
  `--sections --path docs/plan/`, NUC-main-only-via-pr prints "the git settings the Dev
  Container sets for them" without the git hooks under `.githooks/` that "them" names.

The cause is a field that mixes paths and prose in one sentence. The human chooses one:

- **Split the field.** The *Applies to* names its paths first and its prose after a fixed mark.
  The sensor prints the prose part whole and parses nothing. This changes the ADR template, the
  mirror of the field in the index, and the header of every ADR in force. It is a decision, so
  the session proposes it through `propose-adr`, or the human defers it to the normalization the
  spec `slim` named.
- **Print the prose items whole.** The sensor prints the whole *Applies to* of each ADR that has
  any prose, as before ticket 04. The output grows by about 230 words on the template.
- **Keep `prose_of`.** Its self-test pins the antecedent case as a known limit, and its header
  says so.

## Acceptance criteria

- [ ] Given the fixtures of `scripts/test-sensor-binding-adrs.sh` and an *Applies to* whose prose
      refers back to an item a path decides, when `--sections` runs, then the prose printed
      names what it refers to, or the self-test pins the limit under the third option.
- [ ] Given the self-test, when it runs, then every case it holds today passes, or the change names
      each case it changes and why.
- [ ] Given `--sections --path scripts/check-all.sh` on the template, when it runs before and after,
      then the hand-off names the words of the prose part both times.
- [ ] Given `scripts/check-all.sh`, when it runs, then it passes.

## Read first

- Touches: `scripts/sensor-binding-adrs.sh`, `scripts/test-sensor-binding-adrs.sh`; with the
  first option also `docs/adr/template.md`, `docs/adr/README.md`, and the ADRs in force
- `prose_of` and its header comment in `scripts/sensor-binding-adrs.sh`.
- [NUC-decisions-are-proposed-then-accepted](../../adr/NUC-decisions-are-proposed-then-accepted.md),
  its *Enforcement* on the sensor.

## Blocked by

- None (can start immediately)

## Mode

with the human: the human chooses the option, and the first is a decision the human accepts.
Stop and hand off after two rounds of review that each find a new case of the parser.

The human chose on 2026-12-14 the second option: the sensor prints the prose items whole, and
`prose_of` goes.
