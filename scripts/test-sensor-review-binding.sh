#!/usr/bin/env bash
#
# Self-test of scripts/sensor-review-binding.sh.
#
# Each case builds a throwaway git repository under a temporary directory with a main tagged
# 'base' and a feat/ branch at it, commits onto that branch linearly, runs the sensor against the
# base, with or without a hand-off, and asserts the exit code and the line a reader would meet.
# The cases cover a branch without commits, commits bound only by a hand-off when none is given,
# a hand-off reviewed at the head, commits after its review, the ways its line binds nothing,
# the defaults, the synthetic merge of CI, a rework, a merge on the branch and main taken up by
# one, and a base that does not resolve. Others pin where a field stands, and the headings and
# fields of the pull request template a hand-off lacks. The cases after them commit ADRs and code
# together and apart: the text of an ADR with other paths is listed, its Status, Date, and
# Deciders lines and the index are not, inside a merged branch too.
#
# Verifies: NUC-checks-are-bash
# Inputs: scripts/sensor-review-binding.sh scripts/lib/
#
# Usage:
#     scripts/test-sensor-review-binding.sh
# Exit code 0 when every case passes, 1 otherwise.

set -uo pipefail

# shellcheck source-path=SCRIPTDIR source=lib/selftest.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/selftest.sh"
SENSOR="$ROOT/scripts/sensor-review-binding.sh"

# g <dir> <git args...> — git in the fixture with a fixed identity.
g() {
  fixture "$1"
  local dir="$1"
  shift
  git -C "${dir:?}" -c user.name=fixture -c user.email=fixture@example.invalid "$@"
}

# change <dir> <path> <message> — add one line to a file and commit it.
change() {
  fixture "$1"
  mkdir -p "$(dirname "$1/$2")"
  echo "change" >> "$1/$2"
  g "$1" add -A
  g "$1" commit -q -m "$3"
}

# repo <name> — a repository with one commit on main, tagged 'base', and the integration branch
# feat/x at it checked out, printed as its path.
repo() {
  local dir="$work/$1"
  mkdir -p "$dir"
  git -C "${dir:?}" init -q -b main
  change "$dir" README.md "initial"
  g "$dir" tag base
  g "$dir" switch -q -c feat/x
  echo "$dir"
}

# merge <dir> <branch> <message> — merge the branch into feat/x with --no-ff and the message.
merge() {
  g "$1" switch -q feat/x
  g "$1" merge -q --no-ff -m "$3" "$2"
}

# report <name> <dir> <exit code> <needle> <absent> [args...] — run the sensor in the repository
# with the arguments (default 'base'); it must exit with the code, and its output must contain
# the needle and, unless empty, not the absent.
report() {
  local name="$1" dir="$2" want="$3" needle="$4" absent="$5" out rc
  shift 5
  (($#)) || set -- base
  fixture "$dir"
  out="$(bash "$SENSOR" --root "$dir" "$@" 2>&1)"; rc=$?
  if [[ $rc -eq "$want" && "$out" == *"$needle"* && ( -z "$absent" || "$out" != *"$absent"* ) ]]; then
    passed=$((passed + 1))
    return
  fi
  failed=$((failed + 1))
  echo "FAIL: $name (expected exit $want with \"$needle\", got exit $rc)" >&2
  while IFS= read -r l; do printf '    %s\n' "$l"; done <<< "$out" >&2
}

# expect <exit code> <name> <dir> <needle> — the sensor against 'base' prints the needle.
expect() { report "$2" "$3" "$1" "$4" ""; }

# reject <name> <dir> <needle> — the sensor against 'base' does not print the needle.
reject() { report "$1" "$2" 0 "" "$3"; }

# hand_off <exit code> <name> <dir> <needle> <absent> <text> — run the sensor against 'base' with
# the text as the hand-off; the output must contain the needle and, unless empty, not the absent.
hand_off() {
  printf '%s\n' "$6" > "$work/hand-off.md"
  report "$2" "$3" "$1" "$4" "$5" --hand-off "$work/hand-off.md" base
}

# --- a branch without a hand-off -------------------------------------------------------------

d="$(repo empty)"
expect 0 "a branch without commits has nothing to read" "$d" \
  "no commit since $(g "$d" rev-parse --short base) — nothing to read."

d="$(repo linear)"
change "$d" src/a.py "first linear"
change "$d" src/b.py "second linear"
expect 0 "commits without a hand-off are bound only by one, and the option is named" "$d" \
  "2 commits since $(g "$d" rev-parse --short base), bound only by a hand-off: name the pull request's description with --hand-off <file>."
reject "commits without a hand-off are no finding" "$d" "  - "
reject "commits without a hand-off leave nothing that reads as clean" "$d" "nothing to read"

d="$(repo one)"
change "$d" src/a.py "work"
expect 0 "one commit is counted as one" "$d" "1 commit since"
reject "a history without ADRs mixes nothing" "$d" "mixing ADR text"

# --- the hand-off of the whole branch --------------------------------------------------------

d="$(repo at-head)"
change "$d" src/a.py "first linear"
change "$d" src/b.py "second linear"
hand_off 0 "a hand-off reviewed at the head covers the commits" "$d" \
  "the hand-off was reviewed at the head, $(g "$d" rev-parse --short HEAD), which covers the 2 commits since $(g "$d" rev-parse --short base)." \
  "  - " "$(printf '## Review\n\n- Reviewed at: %s\n' "$(g "$d" rev-parse HEAD)")"
# shellcheck disable=SC2016  # the backticks are literal Markdown, not a command substitution
hand_off 0 "a short commit in backticks binds the review" "$d" \
  "the hand-off was reviewed at the head" "" "$(printf 'Reviewed at: `%s`\n' "$(g "$d" rev-parse --short HEAD)")"
hand_off 0 "an empty placeholder before the filled line is passed over" "$d" \
  "the hand-off was reviewed at the head" "" \
  "$(printf -- '- Reviewed at:\n- Reviewed at: %s\n' "$(g "$d" rev-parse HEAD)")"
hand_off 0 "a hand-off reviewed before the head lists the commits after the review" "$d" \
  "the hand-off: 1 commit after the review at $(g "$d" rev-parse --short HEAD~1), unreviewed:"$'\n'"    $(g "$d" rev-parse --short HEAD) second linear" \
  "first linear" "- Reviewed at: $(g "$d" rev-parse HEAD~1)"
hand_off 0 "the unreviewed diff is summed up" "$d" "src/b.py" "src/a.py" \
  "- Reviewed at: $(g "$d" rev-parse HEAD~1)"
hand_off 0 "the headline of a hand-off before the head counts the finding below" "$d" \
  "2 commits since $(g "$d" rev-parse --short base), bound only by the hand-off; 1 finding below." "" \
  "- Reviewed at: $(g "$d" rev-parse HEAD~1)"
hand_off 0 "a comma after the hash leaves it readable" "$d" \
  "the hand-off: 1 commit after the review at $(g "$d" rev-parse --short HEAD~1)" "" \
  "- Reviewed at: $(g "$d" rev-parse --short HEAD~1), two rounds"

hand_off 0 "a hand-off without the line" "$d" "the hand-off: no 'Reviewed at:' commit" "nothing to read" \
  "$(printf '## Review\n\n- Reviewed at:\n')"
hand_off 0 "a hand-off bound to nothing names no option" "$d" "bound only by the hand-off; 1 finding below." \
  "--hand-off <file>" "- Reviewed at:"
hand_off 0 "a hand-off naming a commit before the branch" "$d" \
  "the hand-off: reviewed at '$(g "$d" rev-parse base)', which is no commit of the branch since the base" "" \
  "- Reviewed at: $(g "$d" rev-parse base)"
hand_off 0 "a hand-off naming a commit that does not resolve" "$d" \
  "reviewed at 'deadbeef', which is no commit of the branch since the base" "" "- Reviewed at: deadbeef"
hand_off 0 "a name that moves with the branch binds nothing" "$d" \
  "reviewed at 'feat/x', which is no commit of the branch since the base" "" "- Reviewed at: feat/x"
g "$d" tag cafe123
hand_off 0 "a ref whose name looks like a hash binds nothing" "$d" \
  "reviewed at 'cafe123', which is no commit of the branch since the base" "" "- Reviewed at: cafe123"
g "$d" switch -q -c other base
change "$d" src/o.py "elsewhere"
other="$(g "$d" rev-parse other)"
g "$d" switch -q feat/x
hand_off 0 "a hand-off naming a commit of another branch" "$d" \
  "which is no commit of the branch since the base" "" "- Reviewed at: $other"

out="$(bash "$SENSOR" --root "$d" --hand-off "$work/no-such-file" base 2>&1)"; rc=$?
if [[ $rc -eq 2 && "$out" == *"is no file"* ]]; then
  passed=$((passed + 1))
else
  failed=$((failed + 1))
  echo "FAIL: a hand-off that is no file exits 2 (got $rc)" >&2
fi

# Without a head or base, the branch checked out is read from its merge base with main.
d="$(repo defaults)"
change "$d" src/a.py "work"
out="$(bash "$SENSOR" --root "$d" 2>&1)"
if [[ "$out" == *"1 commit since $(g "$d" rev-parse --short base)"* ]]; then
  passed=$((passed + 1))
else
  failed=$((failed + 1))
  echo "FAIL: without arguments, the branch checked out is read from its merge base with main" >&2
  while IFS= read -r l; do printf '    %s\n' "$l"; done <<< "$out" >&2
fi

# CI checks out a synthetic merge of the pull request into its base and passes the head.
d="$(repo pull-request)"
change "$d" src/a.py "work"
pr_head="$(g "$d" rev-parse feat/x)"
g "$d" switch -q --detach base
g "$d" merge -q --no-ff -m "Merge $pr_head into base" "$pr_head"
printf -- '- Reviewed at: %s\n' "$pr_head" > "$work/hand-off.md"
report "the pull request's head is read, not the synthetic merge" "$d" 0 \
  "the hand-off was reviewed at the head" "Merge $pr_head" --hand-off "$work/hand-off.md" base "$pr_head"

# A rework: main gains a commit and the feat/ branch is rebased onto it. A hand-off reviewed at
# the head before the rework names a commit the rebase replaced.
d="$(repo rework)"
change "$d" src/a.py "work"
before="$(g "$d" rev-parse HEAD)"
g "$d" switch -q main
change "$d" src/m.py "on main"
g "$d" tag base -f >/dev/null
g "$d" switch -q feat/x
g "$d" rebase -q main >/dev/null 2>&1
hand_off 0 "a rebase leaves the hand-off bound to a commit it replaced" "$d" \
  "which is no commit of the branch since the base" "" "- Reviewed at: $before"
hand_off 0 "a hand-off reviewed at the head after the rework covers the branch" "$d" \
  "the hand-off was reviewed at the head" "" "- Reviewed at: $(g "$d" rev-parse HEAD)"

# --- where a field stands --------------------------------------------------------------------
# A field counts on a line of its own: after a list mark, indented or not, or at the left margin
# on the first line or after a blank line, a heading, or another field there. A line that
# continues a paragraph or a list item is no field (#85).

d="$(repo field-lines)"
change "$d" src/a.py "work"
h="$(g "$d" rev-parse HEAD)"
hand_off 0 "a Reviewed at on an indented continuation of prose is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" \
  "$(printf -- '- Unsure: a sentence of prose that wraps onto a line that starts with\n  Reviewed at: %s by accident\n' "$h")"
hand_off 0 "a Reviewed at that a paragraph at the left margin wraps onto is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" \
  "$(printf 'A paragraph of prose at the left margin, whose second line starts with\nReviewed at: %s and goes on.\n' "$h")"
# shellcheck disable=SC2016  # the backticks are a literal Markdown fence, not a command substitution
hand_off 0 "a Reviewed at inside a fence is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" "$(printf '```\n- Reviewed at: %s\n```\n' "$h")"
hand_off 0 "a Reviewed at in an indented list item binds" "$d" \
  "the hand-off was reviewed at the head" "" "$(printf -- '- Ticket 01:\n  - Reviewed at: %s\n' "$h")"
hand_off 0 "a Reviewed at after a line of prose with a colon is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" \
  "$(printf 'Intro.\n\nThe sensor binds a review only in one case: when a line\nReviewed at: %s stands alone.\n' "$h")"
hand_off 0 "a Reviewed at after a line that ends in a colon is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" "$(printf 'This line ends in a colon:\nReviewed at: %s\n' "$h")"
hand_off 0 "a Reviewed at after a line that starts with an issue number is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" "$(printf 'Some prose names\n#85 is the issue, and\nReviewed at: %s\n' "$h")"
hand_off 0 "a Reviewed at inside a comment is no field" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" "$(printf '<!--\n- Reviewed at: %s\n-->\n' "$h")"
# shellcheck disable=SC2016  # the backticks are a literal Markdown fence, not a command substitution
hand_off 0 "a fence of backticks is not closed by tildes" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" "$(printf '```\n~~~\n- Reviewed at: %s\n```\n' "$h")"
# shellcheck disable=SC2016  # the backticks are a literal Markdown fence, not a command substitution
hand_off 0 "a fence of four backticks is not closed by three" "$d" \
  "the hand-off: no 'Reviewed at:' commit" "covers" "$(printf '````\n```\n- Reviewed at: %s\n````\n' "$h")"
hand_off 0 "a Reviewed at after a blank line of CRLF binds" "$d" \
  "the hand-off was reviewed at the head" "" "$(printf '## Review\r\n\r\nReviewed at: %s\r\n' "$h")"

# --- the fields of the pull request template -------------------------------------------------
# With a hand-off, the sensor lists each heading and field of .github/PULL_REQUEST_TEMPLATE.md
# the hand-off lacks, read off the template, and fails nothing.

d="$(repo template)"
change "$d" src/a.py "work"
h="$(g "$d" rev-parse HEAD)"
mkdir -p "$d/.github"
cat > "$d/.github/PULL_REQUEST_TEMPLATE.md" << 'EOF'
<!-- The hand-off.
## Not a heading, inside a comment
- Not a field: inside a comment -->

## Summary

## Proof

- Tests:
- Demo:  <!-- a demo, where a test cannot show it;
     - Hidden: inside a comment that opens on a field's line -->

## Doubts

- Unsure:
- Step 2:
- **Bold:**

## Our own heading

## Review

- Reviewed at:
EOF
full="$(printf '## Summary\n\nWork.\n\n## Proof\n\n- Tests: none\n- Demo: none\n\n## Doubts\n\n- Unsure: none\n- Step 2: done\n- **Bold:** yes\n\n## Our own heading\n\nText.\n\n## Review\n\n- Reviewed at: %s\n' "$h")"
hand_off 0 "a hand-off with every heading and field of the template lacks none" "$d" \
  "the hand-off was reviewed at the head" "lacks" "$full"
hand_off 0 "a hand-off with every heading and field counts no finding" "$d" \
  "covers the 1 commit since $(g "$d" rev-parse --short base)." "finding" "$full"
hand_off 0 "a lacking heading and field are named, and the sensor fails nothing" "$d" \
  "the hand-off lacks 2 headings and fields of .github/PULL_REQUEST_TEMPLATE.md:"$'\n'"    - Demo:"$'\n'"    ## Doubts" \
  "Unsure:" "$(sed -e '/^## Doubts$/d' -e '/^- Demo:/d' <<< "$full")"
hand_off 0 "the headline counts the lacking fields as one finding" "$d" \
  "covers the 1 commit since $(g "$d" rev-parse --short base); 1 finding below." "" \
  "$(sed -e '/^## Doubts$/d' <<< "$full")"
hand_off 0 "a heading of the project's own is read off the template" "$d" \
  "    ## Our own heading" "" "$(sed -e '/^## Our own heading$/d' <<< "$full")"
hand_off 0 "a heading or field inside a comment of the template is not asked for" "$d" \
  "the hand-off lacks 1 heading" "Hidden" "$(sed -e '/^## Summary$/d' <<< "$full")"
hand_off 0 "a field that only an indented continuation starts with is lacking" "$d" \
  "    - Demo:" "" "${full/$'\n'- Demo: none/$'\n'  Demo: none}"
hand_off 0 "a field at the left margin after a blank line is there" "$d" \
  "the hand-off was reviewed at the head" "lacks" "${full/$'\n'- Demo: none/$'\n\n'Demo: none}"
hand_off 0 "a hand-off with CRLF line ends lacks none" "$d" \
  "the hand-off was reviewed at the head" "lacks" "${full//$'\n'/$'\r\n'}"
hand_off 0 "a field of the project's own with a digit is read off the template" "$d" \
  "    - Step 2:" "" "$(sed -e '/^- Step 2:/d' <<< "$full")"
hand_off 0 "a field of the project's own in bold is read off the template" "$d" \
  "    - **Bold:**" "" "$(sed -e '/^- \*\*Bold:/d' <<< "$full")"
hand_off 0 "a heading inside a fence is lacking" "$d" \
  "    ## Doubts" "" "${full/$'\n'## Doubts$'\n'/$'\n```\n'## Doubts$'\n```\n'}"
# shellcheck disable=SC2016  # the backticks are literal Markdown, not a command substitution
hand_off 0 "an unclosed comment opener inside a fence hides nothing after it" "$d" \
  "the hand-off was reviewed at the head" "lacks" \
  "${full/$'\n'## Doubts$'\n'/$'\n```diff\n-- Ticket:  <!-- the file\n```\n\n'## Doubts$'\n'}"
# shellcheck disable=SC2016  # the backticks are literal Markdown, not a command substitution
opener='The template opens a comment with `<!--` here.'
hand_off 0 "an unclosed comment opener in inline code hides nothing after it" "$d" \
  "the hand-off was reviewed at the head" "lacks" "${full/Work./$opener}"
# shellcheck disable=SC2016  # the backticks are a literal Markdown fence, not a command substitution
hand_off 0 "a Reviewed at right after a closing fence binds, as a new paragraph" "$d" \
  "the hand-off was reviewed at the head" "" "$(printf '```\ncode\n```\nReviewed at: %s\n' "$h")"
hand_off 0 "a Reviewed at after a field of the template at the left margin binds, as a trailer" "$d" \
  "the hand-off was reviewed at the head" "" "$(printf 'Work.\n\nUnsure: none\nReviewed at: %s\n' "$h")"

d="$(repo no-template)"
change "$d" src/a.py "work"
hand_off 0 "without a template nothing is asked for" "$d" \
  "the hand-off was reviewed at the head" "lacks" "- Reviewed at: $(g "$d" rev-parse HEAD)"

# A comment of the template hides each field it holds, in a fence too, and ends at its first
# '-->', inside inline code too; a '<!--' in inline code opens none, as GitHub renders it.
d="$(repo template-quotes)"
change "$d" src/a.py "work"
h="$(g "$d" rev-parse HEAD)"
mkdir -p "$d/.github"
cat > "$d/.github/PULL_REQUEST_TEMPLATE.md" << 'EOF2'
<!-- Write a field as a block:
```
- Fenced: in a fence inside a comment
```
- Hidden: in a comment
-->

## Summary

- Tests:
<!-- a comment ends at `-->` in inline code
- Closed: after that comment
Quote `<!--` in inline code, which opens no comment:
- Opened: after inline code
EOF2
hand_off 0 "a field in a comment of the template is not asked for, one after its first --> is, and inline code opens none" "$d" \
  "the hand-off lacks 3 headings and fields of .github/PULL_REQUEST_TEMPLATE.md:"$'\n'"    - Tests:"$'\n'"    - Closed:"$'\n'"    - Opened:" \
  "Hidden" "$(printf '## Summary\n\nWork.\n\n- Reviewed at: %s\n' "$h")"

# --- a fold that keeps the reviewed tree -----------------------------------------------------
# After a fold that keeps the base and the tree of the reviewed head, the review binds at the new
# head (AGENTS.md, section 5). The hand-off moves 'Reviewed at:' to the new head and names the
# folded head, its tree, and its base on 'Folded from:'; the sensor holds the recorded tree and
# base alone, since a force-push leaves the folded head in no clone (#89).

d="$(repo fold)"
change "$d" src/a.py "work"
change "$d" src/a.py "fixup! work"
reviewed="$(g "$d" rev-parse HEAD)" tree="$(g "$d" rev-parse 'HEAD^{tree}')"
base_at="$(g "$d" rev-parse base)"
g "$d" reset -q --soft base
g "$d" commit -q -m "work"
h="$(g "$d" rev-parse HEAD)"
folded_line="- Folded from: $reviewed, tree $tree, base $base_at"
hand_off 0 "a fold of the same tree on the same base binds the review at the new head" "$d" \
  "the hand-off was reviewed at $(g "$d" rev-parse --short "$reviewed") and binds at the head, $(g "$d" rev-parse --short HEAD), by a fold of the same tree on the same base, which covers the 1 commit since $(g "$d" rev-parse --short base)." \
  "unreviewed" "$(printf -- '- Reviewed at: %s\n%s\n' "$h" "$folded_line")"
hand_off 0 "a fold whose recorded tree is not the folded head's binds nothing, where the head resolves" "$d" \
  "the fold from $(g "$d" rev-parse --short "$reviewed~1") recorded the tree ${tree:0:7}, but the folded head has the tree" \
  "binds at the head" \
  "$(printf -- '- Reviewed at: %s\n- Folded from: %s, tree %s, base %s\n' "$h" "$(g "$d" rev-parse "$reviewed~1")" "$tree" "$base_at")"
hand_off 0 "a Reviewed at right under Folded from at the left margin binds" "$d" \
  "by a fold of the same tree on the same base" "" \
  "$(printf 'Folded from: %s, tree %s, base %s\nReviewed at: %s\n' "$reviewed" "$tree" "$base_at" "$h")"
g "$d" reflog expire --expire=now --all
g "$d" gc -q --prune=now
if g "$d" cat-file -e "$reviewed" 2> /dev/null; then
  failed=$((failed + 1))
  echo "FAIL: the fixture of a clone without the folded head still holds it" >&2
fi
hand_off 0 "a fold binds in a clone that lacks the folded head, by the recorded tree and base" "$d" \
  "binds at the head, $(g "$d" rev-parse --short HEAD), by a fold of the same tree on the same base" \
  "unreviewed" "$(printf -- '- Reviewed at: %s\n%s\n' "$h" "$folded_line")"
hand_off 0 "a hand-off reviewed at the head without Folded from binds as before" "$d" \
  "the hand-off was reviewed at the head, $(g "$d" rev-parse --short HEAD), which covers" "fold" \
  "- Reviewed at: $h"
hand_off 0 "a Folded from without its tree and base binds nothing" "$d" \
  "the hand-off: its 'Folded from:' line names no '<commit>, tree <tree>, base <commit>'" "covers" \
  "$(printf -- '- Reviewed at: %s\n- Folded from: %s\n' "$h" "$reviewed")"

d="$(repo fold-tree)"
change "$d" src/a.py "work"
change "$d" src/a.py "fixup! work"
reviewed="$(g "$d" rev-parse HEAD)" tree="$(g "$d" rev-parse 'HEAD^{tree}')"
g "$d" reset -q --soft base
mkdir -p "$d/src" && echo "more" > "$d/src/b.py"
g "$d" add -A
g "$d" commit -q -m "work"
h="$(g "$d" rev-parse HEAD)"
folded_line="- Folded from: $reviewed, tree $tree, base $(g "$d" rev-parse base)"
hand_off 0 "a fold that changed the tree names both trees and the diff, and binds nothing" "$d" \
  "the fold from $(g "$d" rev-parse --short "$reviewed") recorded the tree ${tree:0:7}, but the head has the tree $(g "$d" rev-parse --short 'HEAD^{tree}')" \
  "binds at the head" "$(printf -- '- Reviewed at: %s\n%s\n' "$h" "$folded_line")"
hand_off 0 "the diff of a changed tree is listed where the recorded tree resolves" "$d" \
  "src/b.py" "" "$(printf -- '- Reviewed at: %s\n%s\n' "$h" "$folded_line")"
hand_off 0 "a fold that changed the tree leaves the commits bound only by the hand-off" "$d" \
  "1 commit since $(g "$d" rev-parse --short base), bound only by the hand-off; 1 finding below." "" \
  "$(printf -- '- Reviewed at: %s\n%s\n' "$h" "$folded_line")"
hand_off 0 "a recorded tree that is not in the clone is named as such" "$d" \
  "the recorded tree is not in this clone" "" \
  "$(printf -- '- Reviewed at: %s\n- Folded from: %s, tree %s, base %s\n' "$h" \
    abcdef0123456789abcdef0123456789abcdef01 1234567890abcdef1234567890abcdef12345678 \
    "$(g "$d" rev-parse base)")"

d="$(repo fold-base)"
change "$d" src/a.py "work"
reviewed="$(g "$d" rev-parse HEAD)" tree="$(g "$d" rev-parse 'HEAD^{tree}')"
base_at="$(g "$d" rev-parse base)"
g "$d" switch -q main
change "$d" README.md "main moves on"
g "$d" switch -q feat/x
g "$d" rebase -q main
h="$(g "$d" rev-parse HEAD)"
printf -- '- Reviewed at: %s\n- Folded from: %s, tree %s, base %s\n' "$h" "$reviewed" "$tree" "$base_at" \
  > "$work/hand-off.md"
report "a fold onto a newer main binds nothing: the base moved" "$d" 0 \
  "recorded the base ${base_at:0:7}, but the head stands on $(g "$d" rev-parse --short main): the base moved" \
  "binds at the head" --hand-off "$work/hand-off.md" main

# The template of this repository names 'Folded from:' in a comment, not as a field: a hand-off
# without a fold lacks nothing for it.
d="$(repo fold-template)"
change "$d" src/a.py "work"
mkdir -p "$d/.github"
cp "$ROOT/.github/PULL_REQUEST_TEMPLATE.md" "$d/.github/"
hand_off 0 "the template of this repository asks no hand-off for Folded from" "$d" \
  "the hand-off was reviewed at the head" "Folded from" \
  "$(sed -E -e ':a' -e '/<!--/{/-->/!{N;ba}}' -e 's/<!--.*-->//' "$ROOT/.github/PULL_REQUEST_TEMPLATE.md" \
    | grep -E '^(## |- [^:]+:)' | sed -E "s/^(- Reviewed at:).*/\1 $(g "$d" rev-parse HEAD)/")"
# Each text that gives the form of the line writes it as a list item: a line at the left margin
# right after the 'Reviewed at:' item continues that item, and the sensor does not read it. The
# template and the review skill give it; any Markdown file that gives it gives it so.
if ! grep -q -- '- Folded from:' "$ROOT/.github/PULL_REQUEST_TEMPLATE.md" \
  || ! grep -q -- '`- Folded from:' "$ROOT/.agents/skills/review/SKILL.md" \
  || grep -qv -- '- Folded from: <' <<< "$(git -C "$ROOT" grep -hE 'Folded from: <' -- '*.md')"; then
  failed=$((failed + 1))
  echo "FAIL: the template, the review skill, and every Markdown file that gives it write Folded from as a list item" >&2
else
  passed=$((passed + 1))
fi

# --- merges on the branch --------------------------------------------------------------------

d="$(repo merged)"
g "$d" switch -q -c topic
change "$d" src/a.py "merged work"
merge "$d" topic "Merge topic"
change "$d" src/b.py "straight onto the branch"
expect 0 "a merge on the branch is a finding" "$d" \
  "1 merge between the base and the head; a feat/ branch carries none (NUC-main-only-via-pr §5), and no review is read from its message:"$'\n'"    $(g "$d" rev-parse --short HEAD~1) Merge topic"
expect 0 "the commits a merge brought count with the others" "$d" "2 commits since"
expect 0 "the headline counts the merge finding" "$d" "bound only by a hand-off: name the pull request's description with --hand-off <file>; 1 finding below."
hand_off 0 "a hand-off reviewed at the head leaves the merge listed" "$d" \
  "Merge topic" "" "- Reviewed at: $(g "$d" rev-parse HEAD)"
hand_off 0 "a hand-off reviewed at the head covers the merged commits too" "$d" \
  "which covers the 2 commits since $(g "$d" rev-parse --short base); 1 finding below." "" \
  "- Reviewed at: $(g "$d" rev-parse HEAD)"

# The feat/ branch takes up what main gained by a merge, instead of a rebase.
d="$(repo take-up)"
change "$d" src/a.py "work"
g "$d" switch -q main
change "$d" src/m.py "on main"
g "$d" switch -q feat/x
g "$d" merge -q --no-ff -m "Merge branch 'main' into feat/x" main
expect 0 "taking up main by a merge is listed" "$d" "Merge branch 'main' into feat/x"


# --- ADRs apart from their implementation ----------------------------------------------------

# adr_repo <name> — a repository whose base carries an accepted ADR and the ADR index, with the
# integration branch feat/x checked out, printed as its path.
adr_repo() {
  local dir="$work/$1"
  mkdir -p "$dir/docs/adr"
  git -C "${dir:?}" init -q -b main
  printf '# FIX-rule-one: One\n\n- **Status:** 🟡 proposed\n- **Date:** 2026-01-01\n- **Deciders:** maintainer\n- **Applies to:** everything\n\n## Decision\n\nOne.\n' \
    > "$dir/docs/adr/FIX-rule-one.md"
  echo "| 0001 | proposed |" > "$dir/docs/adr/README.md"
  g "$dir" add -A
  g "$dir" commit -q -m "initial"
  g "$dir" tag base
  g "$dir" switch -q -c feat/x
  echo "$dir"
}

# swap <file> <sed script> — edit the file in place through a temporary file.
swap() {
  sed "$2" "$1" > "$1.tmp" && mv "$1.tmp" "$1"
}

# commit_all <dir> <message> — commit everything the working tree changed.
commit_all() {
  g "$1" add -A
  g "$1" commit -q -m "$2"
}

d="$(adr_repo adr-mixed)"
echo "More." >> "$d/docs/adr/FIX-rule-one.md"
echo "code" > "$d/a.py"
commit_all "$d" "decide and implement"
expect 0 "a commit changing ADR text and code is listed" "$d" "1 commit mixing ADR text with other paths"
expect 0 "the mixed commit names its ADR and its other path" "$d" \
  "decide and implement: changes the text of docs/adr/FIX-rule-one.md together with a.py"

d="$(adr_repo adr-new)"
printf '# FIX-rule-two: Two\n' > "$d/docs/adr/FIX-rule-two.md"
echo "code" > "$d/a.py"
commit_all "$d" "propose and implement"
expect 0 "a new ADR in a commit with code is listed" "$d" "changes the text of docs/adr/FIX-rule-two.md"

d="$(adr_repo adr-apart)"
echo "More." >> "$d/docs/adr/FIX-rule-one.md"
echo "| 0001 | proposed, revised |" > "$d/docs/adr/README.md"
commit_all "$d" "revise the ADR"
echo "code" > "$d/a.py"
commit_all "$d" "implement"
reject "ADRs and their implementation in commits apart are not listed" "$d" "mixing ADR text"

d="$(adr_repo adr-flip)"
swap "$d/docs/adr/FIX-rule-one.md" 's/🟡 proposed/🟢 accepted/; s/2026-01-01/2026-02-01/'
echo "| 0001 | accepted |" > "$d/docs/adr/README.md"
echo "code" > "$d/a.py"
commit_all "$d" "implement and accept"
reject "the flip to accepted, its date, and the index row landing with the implementation are not listed" \
  "$d" "mixing ADR text"

d="$(adr_repo adr-applies)"
swap "$d/docs/adr/FIX-rule-one.md" 's/everything/src only/'
echo "code" > "$d/a.py"
commit_all "$d" "narrow and implement"
expect 0 "another header line changed with code is text" "$d" "narrow and implement: changes the text"

d="$(adr_repo adr-decider)"
swap "$d/docs/adr/FIX-rule-one.md" 's/maintainer/maintainer, project/'
echo "code" > "$d/a.py"
commit_all "$d" "accept as our own"
reject "a decider added with other paths is not listed" "$d" "mixing ADR text"

d="$(adr_repo adr-many)"
echo "More." >> "$d/docs/adr/FIX-rule-one.md"
for f in a b c d e; do echo "code" > "$d/$f.py"; done
commit_all "$d" "a wide change"
expect 0 "a mixed commit names three other paths and counts the rest" "$d" "c.py and 2 more"

d="$(adr_repo adr-merged)"
g "$d" switch -q -c topic
echo "More." >> "$d/docs/adr/FIX-rule-one.md"
echo "code" > "$d/a.py"
commit_all "$d" "mixed on the topic"
merge "$d" topic "$(printf 'Merge topic\n\n- Reviewed at: %s\n' "$(g "$d" rev-parse topic)")"
expect 0 "a mixed commit of a merged branch is listed" "$d" "mixed on the topic: changes the text"
reject "the merge itself is not listed as mixed" "$d" "Merge topic: changes"
hand_off 0 "a hand-off reviewed at the head still lists the mixed commit" "$d" \
  "mixed on the topic: changes the text" "" "- Reviewed at: $(g "$d" rev-parse HEAD)"
hand_off 0 "a hand-off reviewed at the head counts the mixed commits in its headline" "$d" \
  "which covers the 1 commit since $(g "$d" rev-parse --short base); 2 findings below." "" \
  "- Reviewed at: $(g "$d" rev-parse HEAD)"

d="$(repo bad-base)"
report "a base that does not resolve" "$d" 2 "does not resolve to a commit" "" no-such-ref

# --- summary ---------------------------------------------------------------------------------

summary "Review binding sensor self-test"
