# Contributing to `agent-powerpack-skills`

1. Keep every skill self-contained under `skills/<skill-name>/SKILL.md` with valid `name:` and `description:` YAML frontmatter.
2. Run the sandboxed installer test suite before opening a PR:
   ```bash
   bash tests/test_installer.sh
   ```
3. Never commit personal tokens, local home paths, or private client code.
