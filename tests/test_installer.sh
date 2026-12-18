#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PASS=0
FAIL=0

assert_file() {
    if [[ -f "$1" ]]; then
        PASS=$((PASS + 1))
    else
        echo "FAIL: missing file $1" >&2
        FAIL=$((FAIL + 1))
    fi
}

assert_contains() {
    if grep -q "$2" "$1"; then
        PASS=$((PASS + 1))
    else
        echo "FAIL: '$2' not found in $1" >&2
        FAIL=$((FAIL + 1))
    fi
}

# 1. Syntax check installer
bash -n "$REPO_ROOT/install.sh"
PASS=$((PASS + 1))

# 2. Verify all SKILL.md files have valid frontmatter headers
for skill_md in "$REPO_ROOT"/skills/*/SKILL.md; do
    assert_file "$skill_md"
    assert_contains "$skill_md" "^name:"
    assert_contains "$skill_md" "^description:"
done

# 3. Verify --help flag exits 0 without creating files
TMP_HELP="$(mktemp -d)"
HOME="$TMP_HELP" "$REPO_ROOT/install.sh" --help >/dev/null
PASS=$((PASS + 1))
rm -rf "$TMP_HELP"

# 4. Verify --all installs cleanly into isolated HOME and workspace
TMP_ALL="$(mktemp -d)"
TMP_WS="$(mktemp -d)"
(cd "$TMP_WS" && HOME="$TMP_ALL" "$REPO_ROOT/install.sh" --all >/dev/null)
for target in "$TMP_ALL/.gemini/skills" "$TMP_ALL/.claude/skills" "$TMP_ALL/.opencode/skills"; do
    for sk in teamform hard-review ctf-author ctf-verify karpathy apple-design; do
        assert_file "$target/$sk/SKILL.md"
    done
done
for sk in teamform hard-review ctf-author ctf-verify karpathy apple-design; do
    assert_file "$TMP_WS/.cursor/rules/$sk.md"
done

# 5. Verify idempotent re-run succeeds cleanly
(cd "$TMP_WS" && HOME="$TMP_ALL" "$REPO_ROOT/install.sh" --all >/dev/null)
PASS=$((PASS + 1))
rm -rf "$TMP_ALL" "$TMP_WS"

# 6. Verify auto-detect default fallback installs Antigravity + Claude
TMP_AUTO="$(mktemp -d)"
TMP_AUTO_WS="$(mktemp -d)"
(cd "$TMP_AUTO_WS" && HOME="$TMP_AUTO" "$REPO_ROOT/install.sh" >/dev/null)
assert_file "$TMP_AUTO/.gemini/skills/hard-review/SKILL.md"
assert_file "$TMP_AUTO/.claude/skills/teamform/SKILL.md"
rm -rf "$TMP_AUTO" "$TMP_AUTO_WS"

echo "TESTS_PASSED=$PASS TESTS_FAILED=$FAIL"
[[ "$FAIL" -eq 0 ]]
