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
| [stacked-prs](skills/stacked-prs/SKILL.md) | GitHub's native stacked pull requests with the `gh stack` CLI |

## Use in a project

```bash
npx skills add alex-zaikman/skills                      # choose from all skills
npx skills add alex-zaikman/skills --skill stacked-prs  # one skill
```

Or copy a skill folder into your agent's skills directory.

## License

MIT. See [LICENSE](LICENSE).
