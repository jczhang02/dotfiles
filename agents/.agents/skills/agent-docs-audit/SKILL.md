---
name: agent-docs-audit
description: Audit a repo's agent-facing text, turn enforceable rules into checks, delete the rest, and ablate what remains.
disable-model-invocation: true
---

# Agent docs audit

Agent-facing text is every file an agent reads as instructions: `CLAUDE.md` / `AGENTS.md` and their `@` imports, skills, `.cursor/rules`, and architecture or spec docs that those files point to.
Text has to earn its place: a check enforces a rule on every run, and prose only sometimes does.
Classify claims with the vocabulary of the `writing-for-agents` skill (cache, no-op, sediment).

## 1. Inventory

List every agent-facing file with its byte size (`wc -c`).
Split each file into claims (one bullet or one sentence each) and give every claim one class:

- **restates**: code, config, `--help` or the directory layout already says it. Action: delete.
- **enforceable**: a lint, type, test, hook or CI step can catch a violation. Action: convert, then delete.
- **judgment**: no check can catch it. Action: keep, in as few words as it needs.

Done when the table (file, claim, class, action) covers every claim of every file. Show it before editing.

## 2. Enforce, then prune

1. For each enforceable claim, write the check. Show it failing on a violation and passing on the current code.
2. Delete the claim's prose once its check is in CI or the pre-commit config.
3. Delete every restating claim.
4. Shrink the root file to judgment calls.

Done when every enforceable row names its check, the project's checks pass, and `scripts/agent-docs-check` (or `agent-docs-check`) passes. If the repo has no such check yet, run `agent-init` to add it.

## 3. Ablate what remains

Run this when skills or docs beyond the root file remain. Format and isolation details: `agent-ablate --help`.

1. Pick 1 or 2 real tasks from the repo's history, such as a merged change with its issue text. `task.md` is the issue text. `probe` scores the result with the change's tests plus stress tests. Give each probe at least 6 independent checks so that a 2-point margin means something.
2. Write `evals/ablation.json` with 3 conditions: A keeps all text, B keeps domain text only, C keeps a minimal root file and no skills or extra docs. Use 3 replicates and `min_margin` 2.
3. Commit `evals/` before any run. The commit is the pre-registration: change nothing in `evals/` after you see results.
4. Run `agent-ablate --dry-run`, then `agent-ablate`.

Done when the scorecard is valid. An INVALID scorecard means a leak or a broken probe: fix the cause and rerun.

## 4. Apply and report

1. Delete everything under the scorecard's "Delete" heading, and commit.
2. Report the medians per condition and the files no run opened. Report where text hurt (a larger set scored lower) or helped.
3. Read the diffs of failed runs. Turn each failure that recurs across replicates into a test or lint, not new prose.

Done when the deletions and new checks are committed, and the report names each one.
