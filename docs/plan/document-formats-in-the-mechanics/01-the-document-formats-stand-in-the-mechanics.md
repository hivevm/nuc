# Ticket: The forms of a glossary entry, a convention, and an index row stand in the mechanics

## What to build

Three clauses spell out the form of an entry that the document holding it spells out again:

- [NUC-documents-are-fixed §5](../../adr/NUC-documents-are-fixed.md): a glossary entry names one
  term in bold, says in one or two sentences what it is, and lists under _Avoid:_ its synonyms.
  The header of `docs/GLOSSARY.md` says the same.
- [NUC-documents-are-fixed §6](../../adr/NUC-documents-are-fixed.md): a convention says in a
  sentence or two what is done and why. The header of `docs/CONVENTIONS.md` says the same.
- [NUC-adrs-are-named-by-category §5](../../adr/NUC-adrs-are-named-by-category.md): a row of the
  ADR index shows the status by the legend's emoji, mirrors `Applies to` verbatim, and stands
  under **Binding** or **Superseded and rejected**. `docs/adr/README.md` holds the legend and the
  two sections.

A document may hold the mechanics a `NUC-` ADR delegates to it
([NUC-documents-are-fixed §8](../../adr/NUC-documents-are-fixed.md)), so each clause could keep
its rule and delegate the form.

**The question for the human first.** `docs/GLOSSARY.md`, `docs/CONVENTIONS.md`, and
`docs/adr/README.md` belong to a derived project once its setup is done, while a `NUC-` clause
does not. A form that only the document states becomes the project's to change. That changes the
clause in meaning, which
[NUC-releases-are-semver-tags §3](../../adr/NUC-releases-are-semver-tags.md) gives as a major,
before v1.0.0 a minor. The session brings the human, for each of the three forms, the choice
between:

- the form stays in the clause, and the document's header points at it instead of restating it;
- the form moves into the document, and the clause delegates it;
- the form stays in both, and the ticket ends for it.

Where a check decides the form, such as the docs check on the index rows, the clause names the
check and its key instead ([NUC-rule-text-is-budgeted §4](../../adr/NUC-rule-text-is-budgeted.md)).

## Acceptance criteria

- [ ] Given the session starts, when it has read the three clauses, the three documents, and which
      key of `scripts/check-docs.sh` decides each form, then it brings the human the choice above
      for each form, with the key where one exists, before any edit.
- [ ] Given the human chose the first or second option for a form, when the change is made, then
      the form stands in one place and the other names it by a link; a check that decides the form
      is named with its key. A form the human chose to keep in both stays as it is.
- [ ] Given a form that moves into a document, when the hand-off names the release part, then it
      says the clause changes in meaning, a major or before v1.0.0 a minor, and what a derived
      project does: keep the form or own it.
- [ ] Given the corrected clauses, when the budget check runs, then each changed line is lowered
      to its words, and `scripts/check-all.sh` passes.
- [ ] The hand-off names under "A derived project acts on" each `NUC-` ADR that changes, with its
      line of `NUC.blobs`, and each document header that changes.

## Read first

- Touches: `docs/adr/NUC-documents-are-fixed.md` (clauses 5, 6),
  `docs/adr/NUC-adrs-are-named-by-category.md` (clause 5), `docs/GLOSSARY.md`,
  `docs/CONVENTIONS.md`, `docs/adr/README.md`, `docs/adr/NUC.blobs`, `scripts/budget.txt`
- ADRs: [NUC-documents-are-fixed §8](../../adr/NUC-documents-are-fixed.md),
  [NUC-base-is-fixed §1](../../adr/NUC-base-is-fixed.md),
  [NUC-releases-are-semver-tags §3](../../adr/NUC-releases-are-semver-tags.md); run
  `scripts/sensor-binding-adrs.sh --sections` for the rest
- Source: the docs check's rules on the index and its placeholders, `scripts/check-docs.sh`
- Seam: the docs check and its fixture table, where a form a check decides is moved

## Blocked by

- None (can start immediately)

## Mode

with the human: whether a form moves out of a `NUC-` clause changes what a derived project may
change, which only the human decides, and the wording of each `NUC-` clause is the human's to
accept.
