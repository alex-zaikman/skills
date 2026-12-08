# skills

Reusable skills for AI coding agents. A skill is a folder of instructions that
an agent reads when a task calls for it: how to write code and tests in this
style, how to review a pull request, how to answer review feedback.

The skills follow the open [Agent Skills](https://agentskills.io/specification)
format, so they work in Claude Code, Codex, and any other agent that supports
it. They are written for any project: where a repository has its own rules,
those rules win.

## Where they come from

I built these skills over my career, refining them from one company to the
next. They grew with me, and I still improve them. I hope they help you too.

## The skills

| Skill | What it does | When it is used |
|---|---|---|
| [code-conventions](skills/code-conventions/SKILL.md) | Coding conventions: one source of truth, single-concern functions, ownership of state, validation, logging, errors, comments. Extra rules for Python, TypeScript, and Rust. | Automatically, when the agent writes or edits source code. |
| [test-conventions](skills/test-conventions/SKILL.md) | Test conventions: what to cover, what to assert, where to put test doubles, isolation, time, cross-platform tests. Extra rules for pytest, Vitest, and Rust. | Automatically, when the agent writes or reviews tests, or judges test coverage. |
| [plan-issue](skills/plan-issue/SKILL.md) | Turns an issue or ticket into an implementation plan: it finds the root cause, researches options, reviews its own draft, discusses it with you, and publishes the final plan where the issue lives. It never writes code. | When you ask to plan an issue, a ticket, or a task you describe. |
| [pr-review](skills/pr-review/SKILL.md) | A full review of an open pull request from six angles. Findings are verified, then posted as one GitHub review. With `--fix` it also fixes them and re-reviews for up to three rounds. | Only when you ask for it. |
| [address-review](skills/address-review/SKILL.md) | Handles review feedback you received. It checks each claim against the code, rejects the wrong ones with evidence, fixes the confirmed ones at the root cause, and answers the threads. | When you paste review comments or point at a reviewed pull request and ask to address them. |
| [stacked-prs](skills/stacked-prs/SKILL.md) | GitHub's stacked pull requests with the `gh stack` CLI: when to stack, how to do it safely, what needs your approval. | Automatically, when git or PR work looks like a stack, or when you mention stacked PRs. |

### How they fit together

- `code-conventions` and `test-conventions` are the rule books. The agent
  follows them while writing code, and the two review skills use them as
  review criteria.
- `plan-issue` comes first: it leaves a plan with the issue, with a prompt a
  separate agent can run to implement it. The review skills read that plan as
  the statement of scope.
- `pr-review` reviews a pull request and hands the findings, with any feedback
  already on the pull request, to `address-review`.
- `address-review` also works alone, on any review you give it.
- `stacked-prs` is independent of the others.

Install `pr-review` together with `address-review` and both conventions
skills. Install `plan-issue` together with both conventions skills. The
conventions skills and `stacked-prs` work alone.

## Requirements

- `pr-review`, `address-review`, and `stacked-prs` need `git` and the
  [GitHub CLI](https://cli.github.com) (`gh`), signed in, in a repository
  hosted on GitHub. `plan-issue` needs only `git`.
- Issues and tickets come from GitHub Issues by default. Name another tracker
  and the skills use the tool your agent has for it. With no tracker,
  `plan-issue` works from a task you describe and saves the plan as a local
  Markdown file, and follow-up issues become local Markdown files too.
- `stacked-prs` also needs the `gh stack` extension. The skill checks for it
  and asks before installing it.
- With `--fix`, `pr-review` starts with a `simplify` skill if your agent has
  one, and does that cleanup pass itself if not.
- The conventions skills need nothing.

## Install

Add skills to a project with the [`skills`](https://github.com/vercel-labs/skills)
installer. It asks which agent to install for and puts the skills in the
folder that agent reads.

```bash
npx skills add alex-zaikman/skills                      # choose from all skills
npx skills add alex-zaikman/skills --skill stacked-prs  # one skill
```

To install by hand, copy a skill folder into your agent's skills folder:
`.claude/skills/` for Claude Code, `.agents/skills/` for Codex. Use `cp -RL`,
because some files in a skill are links to a shared copy:

```bash
cp -RL skills/pr-review <your-project>/.claude/skills/
```

Install from GitHub as shown, not from a local path to a checkout:
`npx skills add <path>` leaves the linked files out.

## Use

Once a skill is installed, the agent reads its description and loads it when a
task matches. You can also name a skill in your request.

| You want | Ask the agent |
|---|---|
| A plan for an issue, before any code | "Plan issue 42" |
| A review posted on a pull request | "Use pr-review on PR 123" |
| A review, then the findings fixed | "Use pr-review on PR 123 with --fix" |
| Feedback on your pull request handled | "Address the review on my PR" |
| Pasted review comments checked and fixed | "Here is a review, assess and fix it", followed by the comments |
| A large change split into a stack | "Split this branch into stacked PRs" |

In Claude Code you can also call a skill directly, for example
`/pr-review 123 --fix`. In Codex, mention it as `$pr-review`.

`plan-issue` publishes only after you say the plan is final. `pr-review` and
`address-review` act on the pull request: they post comments and resolve
threads, and when fixing they push commits. Fixes outside the pull request's
scope and design changes are put to you first.

## Repository layout

```
skills/
  <skill-name>/
    SKILL.md        # the skill: its description and instructions
    references/     # docs the skill links to, read only when needed
shared/             # one copy of each doc that several skills use
.claude/skills      # link to skills/, so Claude Code finds them in a checkout
.agents/skills      # link to skills/, so Codex finds them in a checkout
```

- A skill with language flavors keeps its shared rules in `SKILL.md` and one
  file per language in `references/`. The agent reads only the flavor for the
  language it is working in.
- A doc that several skills use has one copy in `shared/`. Each skill that
  needs it has a relative symlink to it in its own `references/`, so a skill
  links only to files inside its own folder.
- On Windows, a checkout needs Git symlink support (`core.symlinks`) turned on.

## License

MIT. See [LICENSE](LICENSE).
