# skills

Reusable development skills for coding agents, usable across projects.

## Layout

Each skill is a self-contained folder under `skills/`, following the
[Agent Skills](https://agentskills.io/specification) format. Everything a
skill links to lives inside its own folder, so it still works when installed
alone:

```
skills/
  <skill-name>/
    SKILL.md
    references/   # optional: docs the skill links to
    scripts/      # optional: code the skill runs
```

## Skills

| Skill | Use it for |
|---|---|
| [code-conventions](skills/code-conventions/SKILL.md) | Coding conventions, with flavors for Python, TypeScript, and Rust |
| [test-conventions](skills/test-conventions/SKILL.md) | Test conventions and coverage assessment, with flavors for pytest, Vitest, and Rust |
| [stacked-prs](skills/stacked-prs/SKILL.md) | GitHub's native stacked pull requests with the `gh stack` CLI |

A skill with language flavors keeps its shared rules in `SKILL.md` and one file
per language in `references/`. The agent reads only the flavor for the language
it is working in.

`.claude/skills` and `.agents/skills` are relative symlinks to `skills/`, so a
checkout of this repository has the skills active in Claude Code and in Codex
without any setup. On Windows, the checkout needs Git symlink support
(`core.symlinks`) turned on.

## Use in a project

```bash
npx skills add alex-zaikman/skills                      # choose from all skills
npx skills add alex-zaikman/skills --skill stacked-prs  # one skill
```

Or copy a skill folder into your agent's skills directory.

## License

MIT. See [LICENSE](LICENSE).
