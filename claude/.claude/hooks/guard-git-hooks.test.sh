#!/usr/bin/env bash
# Regression cases for guard-git-hooks.sh. Each case is a Bash tool command and
# the decision the guard must make. Run: bash guard-git-hooks.test.sh
set -u

check() {
  local hook=$1 want=$2 cmd=$3 out got=allow
  out=$(jq -n --arg c "$cmd" '{tool_input: {command: $c}}' | bash "$hook")
  [ -n "$out" ] && got=deny
  [ "$got" = "$want" ] && return 0
  printf 'FAIL want=%s got=%s:\n%s\n\n' "$want" "$got" "$cmd"
  return 1
}

hook="$(dirname "$0")/guard-git-hooks.sh"
fail=0

check "$hook" deny 'git commit --no-verify -m "chore: x"' || fail=1
check "$hook" deny 'git commit -n -m "chore: x"' || fail=1
check "$hook" deny 'git commit -nm "chore: x"' || fail=1
check "$hook" deny 'git push --no-verify' || fail=1
check "$hook" deny 'git -c core.hooksPath=/dev/null commit -m "chore: x"' || fail=1
check "$hook" deny 'git config core.hooksPath .husky' || fail=1
check "$hook" deny $'git commit --no-verify -F - <<\'EOF\'\nchore: x\nEOF' || fail=1
check "$hook" deny $'cat <<EOF | git commit -n -F -\nchore: x\nEOF' || fail=1

check "$hook" allow 'git commit -m "chore: x"' || fail=1
check "$hook" allow 'git config --get core.hooksPath' || fail=1
check "$hook" allow 'git config --unset core.hooksPath' || fail=1
check "$hook" allow "git commit -m 'chore: mention --no-verify'" || fail=1
check "$hook" allow $'git commit -m "chore: x\n\nexplain --no-verify"' || fail=1
check "$hook" allow $'git commit -F - <<\'EOF\'\nchore: x\n\nblock --no-verify and git commit -n\nEOF' || fail=1
check "$hook" allow $'git commit -m "$(cat <<\'EOF\'\nchore: x\n\nDon\'t use --no-verify.\nEOF\n)"' || fail=1
check "$hook" allow $'git commit -F - <<EOF\nchore: x\n\nskip --no-verify\nEOF\ngit log --oneline -1' || fail=1
check "$hook" allow $'git commit -F - <<-EOF\n\tchore: x\n\tskip --no-verify\n\tEOF' || fail=1

[ "$fail" = 0 ] && echo 'all cases pass'
exit "$fail"
