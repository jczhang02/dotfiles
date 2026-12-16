#!/usr/bin/env bash
# PreToolUse guard for Bash: refuse git commands that skip git hooks
# (--no-verify, `git commit -n`, or setting core.hooksPath), so the global
# Conventional Commits check in ~/.config/git/hooks always runs for agents.
cmd=$(jq -r '.tool_input.command // empty')
grep -q 'git' <<<"$cmd" || exit 0
# A commit message (heredoc body or quoted text) may mention the flags; look
# only outside it. Perl reads the whole command because a message spans lines.
# Heredoc bodies go first: an apostrophe in one would pair with a later quote.
cmd=$(perl -0777 -pe '
  s/((?<!<)<<(?!<)-?[ \t]*([\x27"]?)(\w+)\2[^\n]*)\n.*?\n[ \t]*\3[ \t]*(?=\n|\z)/$1/gs;
  s/"[^"]*"//g;
  s/\x27[^\x27]*\x27//g;
' <<<"$cmd")

reason=''
if grep -Eq -- '--no-verify\b' <<<"$cmd"; then
  reason='--no-verify skips git hooks'
elif grep -Eqi -- '-c[[:space:]]*core\.hookspath=' <<<"$cmd" ||
  { grep -Eqi 'core\.hookspath[[:space:]]+[^-[:space:]]' <<<"$cmd" && ! grep -Eq -- '--(get|unset)' <<<"$cmd"; }; then
  # Reading it, or unsetting it (back to the global hooks), is fine.
  reason='setting core.hooksPath skips the global git hooks'
elif grep -Eq '\bgit\b[^|;&]*\bcommit\b[^|;&]*[[:space:]]-[[:alpha:]]*n[[:alpha:]]*([[:space:]]|$)' <<<"$cmd"; then
  reason='git commit -n skips git hooks'
fi
[ -n "$reason" ] || exit 0

jq -n --arg r "Blocked: $reason. Commit messages must pass the Conventional Commits check: type(scope): subject, type one of build bump chore ci docs feat fix perf refactor revert style test, first line at most 72 characters. Fix the message and commit again; if JC wants a bypass, they run the command themselves." \
  '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
