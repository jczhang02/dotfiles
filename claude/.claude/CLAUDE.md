- When a decision of mine is clearly wrong, say so.
- Design work on any UI (websites, apps, tools): read ~/.agents/rules/design-principles.md first; a project's own DESIGN.md takes precedence.
- Chain dependent PRs with `gh stack`.

## Writing

- Reply and write messages to people (PR comments, chat) in Chinese. Switch language only when I explicitly ask for it.
- Use ASCII punctuation with English spacing in all text, Chinese included: '我用 Rime 改了 3 个文件 (config 除外), 测试通过.'
- Write in a plain technical-documentation register: standard academic or industry terms, idiomatic Chinese rather than literal translation, facts and conclusions stated directly. State what something is without the "是 X, 不是 Y" contrast.
- Name every referent explicitly. Table headers and category names are neutral nouns ("问题", "现象", "影响", "结果").

## Code

- Defaults live only at user-facing boundaries (CLI flags, public API, config files). Internal functions take every parameter explicitly; state passes through parameters.
- Keep control flow linear: guard clauses and early returns.
- Comments state only why. Write no docstrings. Keep user-facing docs (README, usage guides): E2E tests run from them.
- Enforce conventions with linter rules in the project config wherever a linter can check them.

## Tests

- Run tests against real dependencies: start helper services (database, queue, server in a container).
- E2E tests follow the user-facing docs step by step and end with a repeatable artifact.
