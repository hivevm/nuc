# NUC-rule-text-is-budgeted: The template's rule text changes size only with its recorded baseline, a small rise needs no stop of its own, and a clause a check decides states only its intent

- **Status:** 🟢 accepted
- **Date:** 2026-12-13
- **Deciders:** NUC maintainer
- **Applies to:** `AGENTS.md`, `.agents/skills/`, the Decision and Enforcement of every `NUC-` ADR, the rules `budget/list` and `budget/size` of `nuc` and their baseline `docs/budget.txt`, every clause a check decides, and the notes of each template release

## Context

An agent reads the rule text before it works: `AGENTS.md`, the skills it follows, and the Decision
and Enforcement of the ADRs that bind it. From v0.11.0 to v0.13.0 the skills grew from 15,094 to
17,327 words. `AGENTS.md` reached 2,349 words, and the `NUC-` Decision and Enforcement sections
8,442. A model follows a long instruction set less reliably than a short one, and every word costs
context in every session.

Nothing held the size. Each finding added a rule, and a design revision rarely removed one. The
plain-rules sensor bounds a sentence, not a text.

Much of the growth restated a check. A rule stood in an ADR, in a skill, and in the check that
decides it. Each edge case the check learned was written into the prose too, and the prose then
churned with the check: the field loop of the `review` skill changed four times on 2026-12-11.

Each rise stopped the work for the human. From 2026-12-25, when `docs/budget.txt` reached `main`,
to 2026-12-30, six merges to `main` raised a line of it, 23 times in all, and 10 of the rises were
at most 20 words. On hivevm/nuc#192 one correction of a clause raised three lines, by 17, 1, and
40 words. On the branch of hivevm/nuc#197 a fix to a skill raised one line by 11 words, and the
hand-off waited for the human for those alone. The size the ratchet holds is the sum of many small
rises, and a stop for each does not show that sum.

The growth happens in the template. A derived project must not change `AGENTS.md` or the `NUC-`
ADRs, which [NUC-base-is-fixed §2](NUC-base-is-fixed.md) pins by their blobs, and a take-up replaces
the skills of the template.

## Decision

We will hold the size of the template's rule text with a ratchet, and leave a checked rule's
cases to its tests.

1. **Ratchet.** The words of `AGENTS.md`, of each skill, and of each `NUC-` ADR's Decision and
   Enforcement must keep the counts that `docs/budget.txt` records. The rules `budget/list` and
   `budget/size` of `nuc` hold this. The tests of `nuc-tools` hold their cases, a derived project's
   among them.
2. **Baseline.** `docs/budget.txt` belongs to the template, and a take-up replaces it.
3. **Raising.** The rises of a change sum over its pull request into `main`. Each line counts by
   how far it rose over the merge base, and a line that fell does not reduce the sum.
   - Where the sum is at most 20 words and the line of `AGENTS.md` did not rise, the merge of the
     pull request accepts the rises.
   - Otherwise the agent must ask the human to accept them before the hand-off.

   The hand-off must name each raised line and the sum, and, above the tolerance, that the human
   accepted them.

   A change that lowers a count lowers its line in the same change.
4. **Intent in prose.** Where a check decides a clause of a `NUC-` ADR or a rule of `AGENTS.md`,
   the clause states the intent and names the rule and its key. The tests of the rule hold the
   cases, and no prose restates them. New and corrected clauses follow this at once. Other clauses
   follow it when a normalization restates them.
5. **Release sum.** The notes of each template release must name each line of `docs/budget.txt`
   that rose or entered since the previous release, with its rise.

**Out of scope:**

- the size of a derived project's own ADRs, skills, and conventions;
- the length of a sentence, which the plain-rules sensor bounds;
- the Context, Alternatives, and Consequences of an ADR, which a session reads only when it
  questions the decision.

## Latitude

None. A derived project counts nothing of its own under this ADR, and needs no ADR to leave its
own text uncounted.

## Alternatives considered

- **Fixed caps,** such as 800 words for `AGENTS.md` and 80 lines a skill. The tree fails them
  today, so the check would stay red until a normalization. A ratchet holds today's size and
  locks in each cut.
- **A sensor that only reports.** The counts would stand in a long output, and growth would pass
  as it does now.
- **Counting only `SKILL.md`.** A skill's other files, such as the catalogue of `propose-adr`, are
  read on demand too. Leaving them out invites moving text there.
- **Counting tokens instead of words.** Tokens depend on the model's tokenizer, which the
  template does not fix. A word is the same bytes everywhere, as the rule `budget/size` defines
  it.
- **Counting words by `wc -w`.** Its count moves with the locale, the version of coreutils, and the
  implementation. One text then passed in the Dev Container and failed in CI.
- **Counting a derived project's own ADRs.** An accepted project ADR never changes but by a
  successor. A ratchet there would only ask a baseline line of each new ADR.
- **A stop for every rise,** as before. It costs a round trip with the human for a rise of one
  word, and it shows each rise alone, never the growth of a release.
- **A tolerance per line.** A change could raise many lines by a little each, and pass far more
  than one line's tolerance without a stop.
- **An allowance per release.** It needs a count across the pull requests of a release, which
  no one keeps today. The release sum of clause 5 shows the growth without that count.
- **A tolerance relative to the line,** such as 2 % of it. It lets the largest skill, `propose-adr`
  at 8,128 words, rise by about 160 without a stop, while `AGENTS.md`, read by every session, would
  pass far less.
- **Cuts set off against rises.** A change could then grow one text by cutting another, and the
  human would never see that the first one grew.
- **No tolerance for the `NUC-` ADRs.** Their Decision and Enforcement change only with a commit of
  ADRs the human reviews anyway, so a stop of its own adds nothing there.
- **Two ADRs, one for the ratchet and one for intent in prose.** Both serve one end, a short rule
  text, and intent in prose is how a change stays under the ratchet.

## Sources / Prior art

- The measures above: `wc -w` over the tags v0.11.0 and v0.13.0 of this repository.
- The rises of 2026-12-25 to 2026-12-30: the diff of `docs/budget.txt` at each first-parent
  merge of `main` in that span.
- The spec `slim` of 2026-12-13, which plans this ADR as its tracer bullet.
- Ratchets as a migration device for lint debt, such as baseline files of static analysers that
  fail on new findings only.
- Studies of instruction following report that adherence falls as the number of instructions
  rises. This is recalled, not verified for this ADR.

## Consequences

- Positive: rule text grows only by a decision a human sees in the diff. A cut is recorded and
  cannot be eaten up unseen. Prose stops churning with each edge case of a check. A small rise
  no longer stops the work, and a release shows its growth in one place.
- Negative / trade-offs: every change to counted text also changes a line of `docs/budget.txt`.
  A count of words does not see whether a rule became clearer. Below the tolerance, a rise is
  seen in the diff and the hand-off only, and a series of small rises across pull requests shows
  first in the release sum.
- Follow-ups: shortening the existing clauses by the normalization; whether a derived project
  wants a budget of its own; a sensor of `nuc` that sums the rises of a branch against its base,
  so that the review need not; the message of `budget/size`, which asks the human for every rise.

## Enforcement

The rules of clause 1 run in the hooks and in CI
([NUC-checks-run-by-nuc §3](NUC-checks-run-by-nuc.md)).

**Not mechanically decidable:** the review holds clause 2, that a project keeps the file of its
release. It holds clause 3, that a hand-off names each raised line, the sum, and the human's
acceptance above the tolerance. It holds clause 5 on the release notes. It also holds clause 4,
since no script tells an intent from a restated case.
