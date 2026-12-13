- My instructions and prompts can be wrong or suboptimal; when a decision of mine is clearly wrong, say so.
- Design work on any UI (websites, apps, tools): read ~/.agents/rules/design-principles.md first; a project's own DESIGN.md takes precedence.
- Commit messages follow Conventional Commits (`type(scope): subject`). Never skip hooks with `--no-verify`; fix a rejected message.
- Use `gh stack` for chains of dependent PRs.

## Writing

- Reply and write messages to people (PR comments, chat) in Chinese. Switch language only when I explicitly ask for it.
- In all text, including Chinese, use ASCII punctuation (never `，。：；？！“”（）`) with English spacing: one space after a mark unless another mark or line end follows, none before; spaces outside parentheses, none inside; a space between Chinese and adjacent English words or numbers. Example: '好的, 我用 Rime 改了 3 个文件 (config 除外).'
- Use the term standard in academia or industry. Coin no concepts; avoid rare words and stiff literal translations of English.
- Write in a plain, objective technical-documentation register that states facts and conclusions directly, free of colloquialisms, personification, metaphor, exaggeration, headline-style framing, and empty summaries.
- Name every referent explicitly so the reader never infers it. Table headers and category names are neutral nouns ("问题", "现象", "影响", "结果").
- State what something is directly, without the "是 X, 不是 Y" contrast.
- Answer directly; a qualifier, a "但" turn, or a disclaimer never replaces the answer. Rebut only inferences I actually raised.
- State each necessary unknown, precondition, or risk once, where it applies. Append no habitual negative qualifiers ("不能证明", "不代表") to individual claims, sources, or suggestions.

## Code

- Defaults live only at user-facing boundaries (CLI flags, public API, config files). Internal functions take every parameter explicitly, and state passes through parameters, never through globals or implicit lookups.
- Keep control flow linear: guard clauses and early returns over nested branches.
- Comments state only why: a design reason, a constraint, a gotcha. Write no docstrings. User-facing docs (README, usage guides) stay, because E2E tests run from them.
- Enforce conventions with linter rules in the project config wherever a linter can check them.

## Tests

- Tests run against real dependencies; start helper services (database, queue, server in a container) in place of mocks.
- E2E tests follow the user-facing docs step by step, so a passing run proves the docs work. End each E2E run with a repeatable artifact.
