# Ticket: Three clauses keep their rules and name the texts that carry their steps

## What to build

Three clauses of `NUC-` ADRs walk steps that a skill or `CONTRIBUTING.md` walks again. Two texts
that say the same thing drift apart. A skill carries steps and states no rule
([NUC-procedures-are-skills §3](../../adr/NUC-procedures-are-skills.md)), so where a sentence of
a clause is only a step that another text already carries, the clause can drop it and name that
text.

The candidates, each with the text that walks its steps:

| Clause | Steps it may walk twice | Where they also stand |
|---|---|---|
| [NUC-decisions-are-proposed-then-accepted §8](../../adr/NUC-decisions-are-proposed-then-accepted.md) | the order of a normalization; the clause table in the hand-off; the form of the map | `normalize` skill, sections 2 to 6 |
| [NUC-template-learns-from-projects](../../adr/NUC-template-learns-from-projects.md) clauses 1, 3, 5 | how an entry is marked as drafted; where a draft lies; how an issue is listed | `design-revision`'s `template-findings.md` |
| [NUC-main-only-via-pr §5](../../adr/NUC-main-only-via-pr.md) | the detail of the rebuild by topic | `CONTRIBUTING.md`, the `feat/` workflow, step 7 |

Most sentences of these clauses are rules, not steps. A sentence stays in the clause when any of
these holds:

- it binds a later session or the human: who decides, who confirms, what must stay, what must not
  happen again;
- it forbids something, such as the map in no document;
- a citation elsewhere relies on it, such as NUC-decisions-cite-tests clause 1 on the map moving
  every marker;
- a check or sensor decides it, such as the revision count reading `ticket NN of <spec>`;
- no other text carries it.

A sentence goes only when it is a step that another text carries in the same meaning. A
clause keeps at least one sentence, so no clause number moves. The ticket may end with few
sentences gone, or none: that answer counts as done.

The session proposes the wording, and the human accepts it before the commit. The template
corrects its own `NUC-` ADRs in place
([NUC-decisions-are-proposed-then-accepted §6](../../adr/NUC-decisions-are-proposed-then-accepted.md)),
with their lines of `docs/adr/NUC.blobs` and their lowered lines of `scripts/budget.txt`.

## Acceptance criteria

- [ ] Given the session starts, when it has read the three clauses and the texts in the table,
      then it brings the human a table of each sentence: stays, with the condition above that
      holds, or goes, with where its step stands. No edit comes before the human's answer.
- [ ] Given a sentence that goes, when the session checks the citations of its clause
      by `git grep -n '<ADR>'` over the tree, `docs/plan/` and `.scratch/` aside, read for
      `§<n>`, `clause <n>`, and a citation of the ADR without a number, then each
      citation still points at a clause that says what the citing text relies on, or the citing
      text is corrected in the same change.
- [ ] Given the corrected clauses, when the budget check runs, then each changed line is lowered
      to its words, and `scripts/check-all.sh` passes.
- [ ] Given the hand-off, when it names the release part, then it says whether a clause changed in
      meaning; a sentence that only repeated a step changes none.
- [ ] The hand-off names under "A derived project acts on" each `NUC-` ADR that changes, with its
      line of `NUC.blobs`.

## Read first

- Touches: `docs/adr/NUC-decisions-are-proposed-then-accepted.md` (clause 8),
  `docs/adr/NUC-template-learns-from-projects.md` (clauses 1, 3, 5),
  `docs/adr/NUC-main-only-via-pr.md` (clause 5), `docs/adr/NUC.blobs`, `scripts/budget.txt`; the
  texts that cite these clauses only where a citation would no longer hold, among them
  `.agents/skills/normalize/SKILL.md`, `.agents/skills/review/SKILL.md`,
  `.agents/skills/design-revision/SKILL.md`, `.agents/skills/design-revision/template-findings.md`,
  `CONTRIBUTING.md`, `AGENTS.md`, and `docs/adr/NUC-decisions-cite-tests.md`
- ADRs: [NUC-procedures-are-skills §3](../../adr/NUC-procedures-are-skills.md),
  [NUC-rule-text-is-budgeted §3](../../adr/NUC-rule-text-is-budgeted.md),
  [NUC-releases-are-semver-tags §3](../../adr/NUC-releases-are-semver-tags.md); run
  `scripts/sensor-binding-adrs.sh --sections` for the rest
- Golden path: the split of the skills in #114, where text moved and a pointer joined the parts
- Seam: the budget check and the docs check; no behaviour of a script changes

## Blocked by

- None (can start immediately)

## Mode

with the human: it corrects clauses of three `NUC-` ADRs, whose wording only the human accepts,
and which sentence is a rule is the human's call where the conditions above leave it open. Once
the human has accepted the table and the wording, the rest runs without a stop.
