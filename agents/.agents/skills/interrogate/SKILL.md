---
name: interrogate
description: Adversarial review across vendors. codex, agy and claude each try to break a diff or design through cospan; only findings a rerun proves survive.
disable-model-invocation: true
---

# Interrogate

Adversaries try to break a change or a design. A finding survives only when a run proves it. The output is a report; the code stays as it was.

## 1. Frame

1. Scope: what the user names (commit range, PR, files). Otherwise the branch diff from its merge base with the base branch, through the working tree.
2. Intent: restate what the change is for, from the user's message, the commits and the PR description. Ask the user when the intent is unclear.
3. Adversaries: one per harness, `codex`, `agy` and `claude` by default, on cospan's default models. The user may name other harnesses or models.
4. Record `git status --short` of the repository.

Done when the scope, the intent sentence and the adversary list are written in your reply.

## 2. Isolate

Give each adversary its own worktree holding the scope's head, uncommitted changes included. For the working-tree scope, from the repository root:

```bash
wt=/tmp/interrogate-<repo>-<short-sha>/<harness>
git worktree add --detach "$wt" HEAD
git diff HEAD --binary > "$wt.patch"
if [ -s "$wt.patch" ]; then git -C "$wt" apply "$wt.patch"; fi
git ls-files --others --exclude-standard -z | xargs -0 -r cp --parents -t "$wt"
```

For a commit range or PR, check out its head commit instead of `HEAD` and skip the patch.

## 3. Fan out

Dispatch every adversary in one message with `cospan_send`: `cwd` is the repository root, `to` is the harness, `readonly` is false so it can write repros. Load the `cospan:<harness>` skill for the other parameters. Each prompt carries the intent, the worktree path, the base commit, `git diff --stat` of the scope, and this brief:

> Break this change. Work only inside `<worktree>`; it holds the change. Prove each finding with a run against the real code: a failing test, a repro script, or command output that shows the wrong behavior. For a design or plan, run a prototype or probe the tree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Report only what you ran; style, naming, structure, and risks that need a future change to matter stay out. No findings is a valid result.

Collect them with one `cospan_wait` over all ids; call it again while the status is `running`, and ask the user before `cospan_continue` when one needs attention. Report a failed delegation as failed.

Then compare `git status --short` with step 1. Any change outside the worktrees is reported first.

## 4. Verify

Rerun every finding's command in its adversary's worktree. Keep a finding when the output shows the failure and the failure breaks the intent; drop the rest with the reason. Merge findings that share a root cause. Adversaries find different failures, so the verdict keeps every verified finding.

## 5. Report

- **Intent**: the restatement.
- **Findings**: for each verified finding, the command, its output, how it breaks the intent, the adversaries that found it, and the repro script verbatim when it is short.
- **Dropped**: per adversary, the count of dropped findings and why.
- **Delegation**: any adversary that failed or timed out.

Then remove each worktree with `git worktree remove --force <path>` and delete `/tmp/interrogate-<repo>-<short-sha>`.
