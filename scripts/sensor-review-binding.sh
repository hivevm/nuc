#!/usr/bin/env bash
#
# Sensor: review binding (AGENTS.md, section 5 — review in a fresh context before handing off;
# section 3 — the ADRs reviewed apart from their implementation).
#
# Whether the review ran in a fresh context no script can tell; the session that wrote a change
# can write any line the reviewer could. What it can tell is which commit the review saw. A
# branch integrates linearly (NUC-main-only-via-pr §5), so no merge message carries a hand-off:
# the hand-off of a branch is the description of its pull request. Its *Review* section carries
# the line 'Reviewed at: <commit>' (.github/PULL_REQUEST_TEMPLATE.md). Given that description as
# a file with --hand-off, this sensor holds the line against the commits between a base and a
# head:
#
#   1. No line, or one without a commit: the review is bound to nothing.
#   2. Anything but the hash of a commit of the branch since the base: a hash that does not
#      resolve, a commit elsewhere, or a name such as the branch's, which moves with the branch
#      and so binds nothing.
#   3. Commits between the reviewed one and the head: what landed unreviewed, usually the fixes
#      made after the findings, or a rework. They are listed, with the diffstat they add up to.
#
# A field counts only on a line of its own: after a list mark, indented or not, or at the left
# margin on the first line or after a blank line, a heading, or a field of the template or
# 'Reviewed at:' there. A line that continues a paragraph or a list item names a field in prose,
# and a hash on it binds nothing. HTML comments and fenced blocks are not read.
#
# With --hand-off, it also lists each heading and each field of .github/PULL_REQUEST_TEMPLATE.md
# the hand-off lacks, read off the template outside its comments, so a project's own heading and
# field are asked for too. It reads no value, and a project without the template is asked for
# nothing.
#
# Reviewed at the head, the hand-off covers every commit since the base. Without --hand-off, as
# scripts/check-all.sh runs it, the sensor counts the commits and says that only a hand-off binds
# them. A rework, a rebase or a regroup, rewrites the commit the line names; the review that binds
# after one is a review of the whole branch at its head, except after a fold (AGENTS.md,
# section 5). The hand-off of a fold moves the line to the new head and names the folded head,
# its tree, and its base on 'Folded from:'. The sensor holds the recorded tree and base against the
# head's, and reads not the folded head, which no clone may hold after a force-push. Whether the
# range-diff shows only joined commits and reworded messages is the reader's to judge.
#
# A merge between the base and the head is listed, since a feat/ branch carries none
# (NUC-main-only-via-pr §5); the commits it brought are counted with the others, and its message
# is not read. A synthetic merge of CI is no such merge: CI passes the pull request's head. It
# reports and never fails on what it finds; the human who decides the merge, or the reviewer of
# the pull request into main, reads it.
#
# The review of an ADR comes before its implementation, and the commits keep the two apart
# (NUC-decisions-are-proposed-then-accepted §3, §4). Every commit between the base and the head,
# those of the merged branches included, that changes the text of an ADR and a path outside
# docs/adr/ is listed too. Its Status, Date, and Deciders lines are not its text here: the flip to
# accepted, which moves the date, may land with the implementation, and the Deciders line is the
# human's record of who decided, not the decision. The index under docs/adr/ goes with its ADRs
# either way. The commits of the exceptions the rules name, a normalization and the template
# repository's correction of its own ADRs, are listed like any other, and the human reads them as
# such.
#
# Pure bash + git. Usage:
#     scripts/sensor-review-binding.sh [--root <dir>] [--hand-off <file>] [base [head]]
# It reads the repository it lives in, as the checks do; --root names another, as its self-test
# does with each fixture.
# The head defaults to HEAD, the branch checked out. Without a base, the merge base of head with
# origin/main (else main) is used: the commits of the branch not yet on the remote's main. CI
# passes the pull request's base and head, never its synthetic merge commit, and its description
# as the hand-off. A base of zeros, which a push event reports for a new branch, counts as none.
# Exit code 0 always, except 2 on a base or head that does not resolve, a hand-off that is no
# file, an argument it does not read, or a root that is no directory.

set -uo pipefail

# shellcheck source-path=SCRIPTDIR source=lib/bash.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/bash.sh"

# shellcheck source-path=SCRIPTDIR source=lib/git.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/git.sh"
# shellcheck source-path=SCRIPTDIR source=lib/adr.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/adr.sh"

caller="$PWD"
# shellcheck source-path=SCRIPTDIR source=lib/root.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/root.sh"
usage="scripts/sensor-review-binding.sh [--root <dir>] [--hand-off <file>] [base [head]]"
enter_root "${BASH_SOURCE[0]}" "$usage" "$@"
set -- "${ARGS[@]}"

# The hand-off is a path from where the sensor was called.
hand_off=""
if [[ "${1:-}" == "--hand-off" ]]; then
  hand_off="${2:-}"
  shift 2 2>/dev/null || shift $#
  [[ -z "$hand_off" || "$hand_off" == /* ]] || hand_off="$caller/$hand_off"
  [[ -f "$hand_off" ]] \
    || { echo "Review binding sensor: hand-off '$hand_off' is no file." >&2; exit 2; }
fi

rest_args "${BASH_SOURCE[0]}" "$usage" 2 "$@"
resolve_change "Review binding sensor" "${1:-}" "${2:-HEAD}" || exit 0
base="$CHANGE_BASE" head="$CHANGE_HEAD"

findings=()

TEMPLATE=".github/PULL_REQUEST_TEMPLATE.md"

# uncommented — print stdin with its HTML comments cut out, a comment over several lines
# included; a line left blank by the cut stays, as an empty line. A carriage return at a line's
# end is dropped, since a pull request body edited on the web may carry one.
uncommented() {
  awk '
    {
      sub(/\r$/, ""); line = $0; out = ""
      while (line != "") {
        if (comment) {
          at = index(line, "-->")
          if (!at) { line = ""; break }
          line = substr(line, at + 3); comment = 0
        } else {
          at = index(line, "<!--")
          if (!at) { out = out line; break }
          out = out substr(line, 1, at - 1); line = substr(line, at + 4); comment = 1
        }
      }
      print out
    }
  '
}

# template_fields — print each heading and each field of the pull request template, as
# '## <heading>' and '- <field>:', outside its comments. A field is a list item at the left margin
# up to its first colon, so a project's own, '- Step 2:' or '- **Demo:**', is read too.
template_fields() {
  [[ -f "$TEMPLATE" ]] || return 0
  uncommented < "$TEMPLATE" | awk '
    /^## / { sub(/[[:space:]]+$/, ""); print; next }
    /^- [^:]+:/ { match($0, /^- [^:]+:(\*\*)?/); print substr($0, 1, RLENGTH) }
  '
}

# hand_off_lines <fields> — read a hand-off on stdin and print 'H <heading>' for each heading and
# 'F <line>' for each line that stands where a field can, its list mark and indentation dropped,
# as the header says; <fields> are the fields, newline-separated, a line may follow as a trailer.
# A fenced block is skipped up to a fence of the same character at least as long, and an HTML
# comment is cut out outside fences and inline code, as Markdown reads both.
hand_off_lines() {
  awk -v fields="$1" '
    BEGIN { prev = "blank"; n = split(fields, field, "\n") }
    function is_field(s,  i) {
      for (i = 1; i <= n; i++) if (field[i] != "" && index(s, field[i]) == 1) return 1
      return 0
    }
    function blanks(k,  b) { b = ""; while (k-- > 0) b = b " "; return b }
    function uncomment(s,  out, at, masked) {
      out = ""
      while (s != "") {
        if (comment) {
          at = index(s, "-->")
          if (!at) return out
          s = substr(s, at + 3); comment = 0
        } else {
          masked = s
          while (match(masked, /`[^`]*`/))
            masked = substr(masked, 1, RSTART - 1) blanks(RLENGTH) substr(masked, RSTART + RLENGTH)
          at = index(masked, "<!--")
          if (!at) return out s
          out = out substr(s, 1, at - 1); s = substr(s, at + 4); comment = 1
        }
      }
      return out
    }
    { sub(/\r$/, "") }
    fence {
      if (match($0, /^[ \t]*(```+|~~~+)[ \t]*$/)) {
        mark = $0; gsub(/[ \t]/, "", mark)
        if (substr(mark, 1, 1) == fence_char && length(mark) >= fence_len) { fence = 0; prev = "blank" }
      }
      next
    }
    !comment && match($0, /^[ \t]*(```+|~~~+)/) {
      mark = substr($0, RSTART, RLENGTH); gsub(/[ \t]/, "", mark)
      fence = 1; fence_char = substr(mark, 1, 1); fence_len = length(mark); prev = "other"; next
    }
    { $0 = uncomment($0) }
    /^[ \t]*$/ { prev = "blank"; next }
    /^#+([ \t]|$)/ && match($0, /^#+/) && RLENGTH <= 6 {
      sub(/[ \t]+$/, ""); print "H " $0; prev = "heading"; next
    }
    /^[ \t]*[-*+][ \t]+/ { sub(/^[ \t]*[-*+][ \t]+/, ""); print "F " $0; prev = "item"; next }
    /^[^ \t]/ && (prev == "blank" || prev == "heading" || prev == "field") {
      print "F " $0; prev = is_field($0) ? "field" : "other"; next
    }
    { prev = "other" }
  '
}

# known_fields — the fields a line at the left margin may follow as a trailer follows another:
# 'Reviewed at:', 'Folded from:', and the template's own, without their list mark.
known_fields() {
  printf '%s\n' "Reviewed at:" "Folded from:"
  template_fields | sed -n 's/^- //p' | sed 's/[*][*]$//'
}

# lacking <hand-off lines> — given the lines hand_off_lines printed, add as one finding each
# heading and field of the pull request template the hand-off lacks. It reads no value: the
# session writes it, and bind() refuses a 'Reviewed at:' without a commit. Without a template it
# asks for nothing.
lacking() {
  local lines="$1" f f_key finding missing=()
  while IFS= read -r f; do
    [[ -n "$f" ]] || continue
    if [[ "$f" == "## "* ]]; then
      grep -qxF -- "H $f" <<< "$lines" || missing+=("$f")
    else
      f_key="${f#- }"
      awk -v f="F ${f_key%\*\*}" 'index($0, f) == 1 { found = 1 } END { exit !found }' \
        <<< "$lines" || missing+=("$f")
    fi
  done < <(template_fields)
  ((${#missing[@]})) || return 0
  finding="the hand-off lacks ${#missing[@]} $( ((${#missing[@]} == 1)) && echo "heading or field" || echo "headings and fields") of $TEMPLATE:"
  for f in "${missing[@]}"; do finding+=$'\n'"    $f"; done
  findings+=("$finding")
}

# bind <label> <lines> <tip> <before> <what> — hold the 'Reviewed at:' line of the lines
# hand_off_lines printed against the commits after <before> up to <tip>, <what> naming them in a
# finding. Returns 0 for a review at the tip, 2 with the commits after the review added as a
# finding, 1 with a finding that it binds nothing.
bind() {
  local label="$1" lines="$2" tip="$3" before="$4" what="$5" line reviewed sha n finding c
  line="$(sed -n 's/^F //p' <<< "$lines" | grep -m1 -E '^Reviewed at:[[:space:]]*[^[:space:]]')"
  reviewed="$(sed -E 's/^[^:]*:[[:space:]]*//; s/[[:space:],].*$//; s/`//g' <<< "$line")"
  if [[ -z "$reviewed" ]]; then
    findings+=("$label: no 'Reviewed at:' commit in its message — the review is bound to nothing")
    return 1
  fi
  # A hash only: a branch name or 'HEAD~1' resolves to wherever it points now, not to what the
  # review saw, and so does a ref whose name looks like one, which git prefers to the hash.
  sha=""
  [[ "$reviewed" =~ ^[0-9a-fA-F]{7,40}$ ]] && sha="$(git rev-parse --verify -q "$reviewed^{commit}" 2>/dev/null)"
  [[ "$sha" == "${reviewed,,}"* ]] || sha=""
  if [[ -z "$sha" ]] || ! git merge-base --is-ancestor "$sha" "$tip" \
    || git merge-base --is-ancestor "$sha" "$before"; then
    findings+=("$label: reviewed at '$reviewed', which is no commit of $what")
    return 1
  fi
  if [[ "$sha" == "$(git rev-parse "$tip")" ]]; then
    return 0
  fi
  n="$(git rev-list --count "$sha..$tip")"
  finding="$label: $n commit$( ((n == 1)) || echo s) after the review at $(git rev-parse --short "$sha"), unreviewed:"
  while IFS= read -r c; do finding+=$'\n'"    $c"; done < <(git log --format='%h %s' "$sha..$tip")
  while IFS= read -r c; do finding+=$'\n'"   $c"; done < <(git diff --stat "$sha" "$tip")
  findings+=("$finding")
  return 2
}

# fold <lines> — where the hand-off reviewed at the head names a fold on its 'Folded from:' line,
# hold the tree and the base it recorded against the head's (AGENTS.md, section 5). The folded
# head itself is not read: after a force-push no clone may hold it. Sets FOLDED to the folded
# head; returns 0 for a fold that keeps both, 1 with a finding that the fold binds nothing, 2 for
# a hand-off without the line.
fold() {
  local line folded tree base_at head_tree merge finding c
  local hex='[0-9a-fA-F]{7,40}' sp='[[:space:]]*'
  line="$(sed -n 's/^F //p' <<< "$1" | grep -m1 -E '^Folded from:' | tr -d '`')"
  [[ -n "$line" ]] || return 2
  if [[ ! "$line" =~ ^Folded\ from:$sp($hex)$sp,${sp}tree[[:space:]]+($hex)$sp,${sp}base[[:space:]]+($hex)([^0-9a-fA-F]|$) ]]; then
    findings+=("the hand-off: its 'Folded from:' line names no '<commit>, tree <tree>, base <commit>' — the fold binds nothing")
    return 1
  fi
  folded="${BASH_REMATCH[1],,}" tree="${BASH_REMATCH[2],,}" base_at="${BASH_REMATCH[3],,}"
  head_tree="$(git rev-parse "$head^{tree}")" merge="$(git merge-base "$head" "$base")"
  # Where the folded head resolves, as in the clone that folded it, its own tree and base are
  # held against the recorded ones: a tree copied from the head after the fixups would bind them
  # unreviewed.
  if git cat-file -e "$folded^{commit}" 2> /dev/null; then
    c="$(git rev-parse "$folded^{tree}")"
    if [[ "$c" != "$tree"* ]]; then
      findings+=("the hand-off: the fold from ${folded:0:7} recorded the tree ${tree:0:7}, but the folded head has the tree ${c:0:7}: the review binds nothing")
      return 1
    fi
    c="$(git merge-base "$folded" "$base")"
    if [[ "$c" != "$base_at"* ]]; then
      findings+=("the hand-off: the fold from ${folded:0:7} recorded the base ${base_at:0:7}, but the folded head stands on ${c:0:7}: the review binds nothing")
      return 1
    fi
  fi
  if [[ "$merge" != "$base_at"* ]]; then
    findings+=("the hand-off: the fold from ${folded:0:7} recorded the base ${base_at:0:7}, but the head stands on $(git rev-parse --short "$merge"): the base moved, and the review binds nothing")
    return 1
  fi
  if [[ "$head_tree" != "$tree"* ]]; then
    finding="the hand-off: the fold from ${folded:0:7} recorded the tree ${tree:0:7}, but the head has the tree ${head_tree:0:7}: the change is unreviewed"
    if git cat-file -e "$tree^{tree}" 2> /dev/null; then
      finding+=":"
      while IFS= read -r c; do finding+=$'\n'"   $c"; done < <(git diff --stat "$tree" "$head_tree")
    else
      finding+="; the recorded tree is not in this clone, so its diff is not shown"
    fi
    findings+=("$finding")
    return 1
  fi
  FOLDED="${folded:0:7}"
}

# adr_text <commit> — the ADR files whose text the commit changes, Status, Date, and Deciders
# lines aside.
adr_text() {
  git diff-tree -r --root --no-commit-id -p -U0 --no-color "$1" -- ":(glob)docs/adr/$ADR_GLOB" \
    | awk -v flip="^[-+]${ADR_ITEM_RE#^}(Status|Date|Deciders):[*][*]" '
    /^diff --git / { file = $NF; sub(/^b\//, "", file); next }
    /^(\+\+\+|---) / { next }
    /^[-+]/ && $0 !~ flip && !(file in seen) { seen[file]; print file }
  '
}

mixed=()
while IFS= read -r c; do
  mapfile -t texts < <(adr_text "$c")
  ((${#texts[@]})) || continue
  mapfile -t others < <(git diff-tree -r --root --no-commit-id --name-only "$c" -- . ':(exclude)docs/adr/')
  ((${#others[@]})) || continue
  more=""
  ((${#others[@]} > 3)) && more=" and $((${#others[@]} - 3)) more"
  mixed+=("$(git log -1 --format='%h %s' "$c"): changes the text of ${texts[*]} together with ${others[*]:0:3}$more")
done < <(git rev-list --no-merges --reverse "$base..$head")

# report_mixed — list the commits that change ADR text together with other paths.
report_mixed() {
  ((${#mixed[@]})) || return 0
  echo "Review binding sensor: ${#mixed[@]} commit$( ((${#mixed[@]} == 1)) || echo s) mixing ADR text with other paths, which NUC-decisions-are-proposed-then-accepted §4 keeps in commits apart:"
  printf '  - %s\n' "${mixed[@]}"
}

mapfile -t merges < <(git rev-list --merges --reverse "$base..$head")
n="$(git rev-list --count --no-merges "$base..$head")"
commits="$n commit$( ((n == 1)) || echo s)"
since="$(git rev-parse --short "$base")"

if ((${#merges[@]})); then
  finding="${#merges[@]} merge$( ((${#merges[@]} == 1)) || echo s) between the base and the head; a feat/ branch carries none (NUC-main-only-via-pr §5), and no review is read from $( ((${#merges[@]} == 1)) && echo its || echo their) message$( ((${#merges[@]} == 1)) || echo s):"
  for m in "${merges[@]}"; do finding+=$'\n'"    $(git log -1 --format='%h %s' "$m")"; done
  findings+=("$finding")
fi

# below — what the headline says of the findings listed under it, the mixed commits as one, so
# that a reader of the headline alone, such as check-all.sh, learns that there are some.
below() {
  local k=$(( ${#findings[@]} + (${#mixed[@]} > 0) ))
  ((k)) && echo "; $k finding$( ((k == 1)) || echo s) below"
}

# report — print the findings and the mixed commits under the headline, and stop.
report() {
  local f
  for f in "${findings[@]}"; do printf '  - %s\n' "$f"; done
  report_mixed
  exit 0
}

lines=""
if [[ -n "$hand_off" ]]; then
  lines="$(hand_off_lines "$(known_fields)" < "$hand_off")"
  lacking "$lines"
fi

if ((n == 0 && ${#merges[@]} == 0)); then
  echo "Review binding sensor: no commit since $since — nothing to read$(below)."
  report
fi

if [[ -z "$hand_off" ]]; then
  echo "Review binding sensor: $commits since $since, bound only by a hand-off: name the pull request's description with --hand-off <file>$(below)."
  report
fi

if bind "the hand-off" "$lines" "$head" "$base" "the branch since the base"; then
  fold "$lines"
  case $? in
    0) echo "Review binding sensor: the hand-off was reviewed at $FOLDED and binds at the head, $(git rev-parse --short "$head"), by a fold of the same tree on the same base, which covers the $commits since $since$(below)." ;;
    1) echo "Review binding sensor: $commits since $since, bound only by the hand-off$(below)." ;;
    *) echo "Review binding sensor: the hand-off was reviewed at the head, $(git rev-parse --short "$head"), which covers the $commits since $since$(below)." ;;
  esac
else
  echo "Review binding sensor: $commits since $since, bound only by the hand-off$(below)."
fi
report
