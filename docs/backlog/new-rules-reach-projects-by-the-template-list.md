# The rules of nuc 0.16.1 reach the projects one by one, not by the template's list

**Observed:** nuc 0.16.1 adds `comments/python`, `comments/proto`, `workflows/width`,
`shell/sed-in-place`, and `shell/grep-q-pipefail`, each off until `nuc.toml` names it. A trial on
2026-12-28 with every one turned on found: one `sed -i` in forager; no Python or proto finding
but 8 lines in opamp-fleet's upstream proto files; and wide workflow lines, five or six in each of
six projects (34 in all), none in imedge, 94 in opamp-fleet, most of them in its release
workflow. The template itself has only that one line, and nuc-tools, which runs the rules
already, was not part of the trial. In each of those six, one wide line is the template's own
`.github/workflows/checks.yml:61`, the `concurrency.group` expression at 110 columns, inherited
from the template. From nuc 0.16.2, `nuc upgrade` writes the release's `rules` list into
`nuc.toml` and keeps a project's own. A proposal for v0.18.0: wrap that line, and name the five
rules in the template's `rules`, so each project gets them by its take-up instead of an edit of its
own.

**Where:** `nuc.toml` and `.github/workflows/checks.yml` of the template; the release notes of
hivevm/nuc-tools v0.16.1, which name the five rules and their decisions.
