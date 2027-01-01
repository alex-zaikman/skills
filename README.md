# <picture><source media="(prefers-color-scheme: dark) and (prefers-reduced-motion: no-preference)" srcset="assets/skills-iron.svg"><source media="(prefers-color-scheme: dark)" srcset="assets/skills-iron.png"><source media="(prefers-reduced-motion: no-preference)" srcset="assets/skills-rust.svg"><img alt="skills" src="assets/skills-rust.png"></picture>

**Reusable skills for AI coding agents: coding, test, and database
conventions, issue planning, pull request review, repository structure, and cleanup.**

[![License: MIT](https://img.shields.io/badge/license-MIT-a33d25.svg?style=flat-square)](LICENSE)
[![Format: Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-a33d25.svg?style=flat-square)](https://agentskills.io/specification)

A skill is a folder of instructions that an agent reads when a task calls for
it: how to write code and tests in this style, how to review a pull request,
how to answer review feedback.

The skills follow the open [Agent Skills](https://agentskills.io/specification)
format, so they work in Claude Code, Codex, and any other agent that supports
it. They are written for any project: where a repository has its own rules,
those rules win.

The [installer](https://github.com/vercel-labs/skills) requires Node.js 22.20 or later.
You can also [install by hand](#by-hand).

```bash
npx skills add alex-zaikman/skills
```

## Where they come from

I built these skills over my career, refining them from one company to the
next. They grew with me, and I still improve them. I hope they help you too.

## The skills

### Rule books

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/manuals-iron.svg">
  <img src="assets/manuals-rust.svg" alt="Three workshop manuals for code, tests, and databases.">
</picture>

The agent loads these on its own while it works.

| Skill | What it covers |
|---|---|
| [code-conventions](skills/code-conventions/SKILL.md) | Coding conventions: simplicity, one source of truth, single-concern functions, ownership of state, validation, logging, errors, comments. A core that holds in every language, plus extra rules for Python, TypeScript, and Rust. |
| [test-conventions](skills/test-conventions/SKILL.md) | Test conventions: what to cover, what to assert, where to put test doubles, isolation, time, cross-platform tests. Extra rules for pytest, Vitest, and Rust. |
| [relational-db-guidelines](skills/relational-db-guidelines/SKILL.md) | Relational database and ORM guidelines: schema design, migrations, queries and pagination, indexes, transactions, connection pools, and when engine-specific SQL is allowed. Extra rules for SQLAlchemy and Alembic, Prisma, Drizzle, Kysely, SQLx, SeaORM, and Diesel, plus worked examples. |

### Workflow

| Skill | What it does | When it runs |
|---|---|---|
| [explain-visually](skills/explain-visually/SKILL.md) | Explains concepts, systems, flows, failures, tradeoffs, code changes and plans with concrete examples. | When you ask how something works, why it changed or which option fits. |
| [plan-issue](skills/plan-issue/SKILL.md) | Turns an issue or ticket into an implementation plan: it finds the root cause, researches options, reviews its own draft, discusses it with you, and publishes the final plan where the issue lives. It never writes code. | When you ask to plan an issue, a ticket, or a task you describe. |
| [pr-review](skills/pr-review/SKILL.md) | A full review of an open pull request from six angles. Findings are verified, then posted as one GitHub review. With `--fix` it also fixes them and re-reviews for up to three rounds. | Only when you ask for it. |
| [address-review](skills/address-review/SKILL.md) | Handles review feedback you received. It checks each claim against the code, rejects the wrong ones with evidence, fixes the confirmed ones at the root cause, and answers the threads. | When you give it review comments or a reviewed pull request. |
| [improve-repo-structure](skills/improve-repo-structure/SKILL.md) | Audits a repository’s layout, plans changes or reorganizes files while checking that behavior stays the same. | When you ask to reorganize source or tests, simplify guidance or clear out stale files. |
| [code-cleanup](skills/code-cleanup/SKILL.md) | A cleanup pass that leaves changed code plainer: it removes leftovers, reuses what already exists, cuts needless indirection and redundant work, and keeps logic where it belongs. It applies the core conventions to code that is already written, checks each edit against a list of what counts as behavior, and hunts no bugs. | When you ask to simplify or clean up code. The two review skills run it when they fix code. |
| [stacked-prs](skills/stacked-prs/SKILL.md) | GitHub's stacked pull requests with the `gh stack` CLI: when to stack, how to do it safely, what needs your approval. | On its own, when git or PR work looks like a stack, or when you mention stacked PRs. |

### How they fit together

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/workflow-iron.svg">
  <img src="assets/workflow-rust.svg" alt="You or an agent implement the plan from plan-issue and open a pull request. pr-review sends findings to address-review. With --fix, pr-review runs code-cleanup before review. address-review runs it on its fixes.">
</picture>

- `code-conventions` and `test-conventions` are the rule books the agent
  follows while writing code, and the two review skills use them as review
  criteria.
- `plan-issue` comes first: it leaves a plan with the issue, with a prompt a
  separate agent can run to implement it. The review skills read that plan as
  the statement of scope.
- `pr-review` reviews a pull request and hands the findings, with any feedback
  already on the pull request, to `address-review`.
- `address-review` also works alone, on any review you give it.
- `code-cleanup` is the cleanup pass. It carries its own copy of the core
  conventions, so it applies the same rules as `code-conventions` whether or
  not that skill is installed. `pr-review --fix` runs it once over the whole
  pull request before reviewing, and `address-review` runs it over its own
  fixes. It also works alone, and without it those two skills do a simpler
  pass themselves.
- `relational-db-guidelines` is a rule book for database work that no other
  skill depends on.
- `improve-repo-structure` works independently. Use it for repository layout
  and navigation. Its survey finds tracked text regardless of language or
  file extension. It ranks likely source, tests, Markdown and data separately.
  The audit lists failures by severity, then unchecked items and passes.
  Each failure includes evidence and a suggested fix. The first
  recommendation includes a way to verify it.
  Use `code-cleanup` to simplify changed code.
- `stacked-prs` is independent of the others.

### What to install together

| To use | Also install |
|---|---|
| `pr-review` | `address-review`, `code-cleanup`, `code-conventions`, `test-conventions` |
| `address-review` | `code-cleanup`, `code-conventions`, `test-conventions` |
| `plan-issue` | `code-conventions`, `test-conventions` |
| `code-conventions`, `test-conventions` | Either works alone. Install both to apply the coding rules to tests too. |
| `relational-db-guidelines`, `code-cleanup`, `explain-visually`, `improve-repo-structure`, `stacked-prs` | Nothing. They work alone. |

## Requirements

| Skill | Needs |
|---|---|
| `pr-review`, `address-review` | `git` and the [GitHub CLI](https://cli.github.com) (`gh`), signed in, in a repository hosted on GitHub. |
| `stacked-prs` | The same, plus the `gh stack` extension. The skill checks for it and asks before installing it. |
| `plan-issue` | `git` and access to the repository's `origin`. For GitHub Issues, sign in with `gh`. |
| `improve-repo-structure` | The optional [survey script](skills/improve-repo-structure/scripts/survey.sh) uses Bash, Git, `awk` and `sort`. The agent can survey manually. |
| `code-conventions`, `test-conventions`, `relational-db-guidelines`, `code-cleanup`, `explain-visually` | No additional tools. |

Issues and tickets come from GitHub Issues by default. Name another tracker
and the skills use the tool your agent has for it. With no tracker,
`plan-issue` works from a task you describe and saves the plan as a local
Markdown file, and follow-up issues become local Markdown files too.

## Install

### With the installer

Add skills to a project with the [`skills`](https://github.com/vercel-labs/skills)
installer. It asks which agent to install for and puts the skills in the
folder that agent reads.

```bash
npx skills add alex-zaikman/skills                      # choose from all skills
npx skills add alex-zaikman/skills --skill stacked-prs  # one skill
```

> [!NOTE]
> Install from GitHub as shown, not from a local path to a checkout:
> `npx skills add <path>` leaves the linked files out.

### By hand

From this checkout, set `PROJECT` to your project's path. This example uses
`.claude/skills` for Claude Code. For Codex, use `.agents/skills` instead.
`cp -RL` copies shared files instead of leaving links back to this checkout.

```bash
dest="${PROJECT:?Set PROJECT to your project path}/.claude/skills"
mkdir -p "$dest"
cp -RL skills/code-cleanup "$dest/"
```

## Update

The installer records each installed skill, with the commit it came from, in
`skills-lock.json` at the root of your project.

```bash
npx skills check              # see what changed here since you installed
npx skills update             # update the skills you have
npx skills update --discover  # also add skills that are new in this repository
```

Commit `skills-lock.json` with your project. On a fresh clone,
`npx skills install` restores the skills it lists.

Skills installed by hand have no lock file: copy the folder again to update.

## Use

Agents can select installed skills automatically. You can also name a skill
in your request. [Codex CLI](https://developers.openai.com/codex/skills/#skill-descriptions-in-codex-cli)
can start with only skill names and paths. If a skill should apply to a
category of requests, put that rule in [AGENTS.md](https://developers.openai.com/codex/guides/agents-md/).
This example enables `explain-visually` for explanations and comparisons.

```markdown
- Before answering a comparison or choice, read and apply `explain-visually`,
  even when the question looks like simple arithmetic. This includes comparing
  measurements or deciding whether the evidence supports a conclusion.
- Also use `explain-visually` for explanations of concepts, code, changes,
  designs, plans, flows and failures, including follow-up questions.
  Skip bare lookups, standalone calculations and tasks solely to create,
  review or execute work.
```

| You want | Ask the agent |
|---|---|
| A plan for an issue, before any code | "Plan issue 42" |
| A review posted on a pull request | "Use pr-review on PR 123" |
| A review, then the findings fixed | "Use pr-review on PR 123 with --fix" |
| Feedback on your pull request handled | "Address the review on my PR" |
| Pasted review comments checked and fixed | "Here is a review, assess and fix it", followed by the comments |
| A read-only layout audit | "Use improve-repo-structure to audit the code, tests and Markdown. Show what passed, what failed and what to fix first." |
| A restructuring plan | "Plan how to reorganize our tests without changing any files." |
| Changed code cleaned up, behavior unchanged | "Clean up this branch" |
| A large change split into a stack | "Split this branch into stacked PRs" |

In Claude Code you can also call a skill directly, for example
`/pr-review 123 --fix`. In Codex, mention it as `$pr-review`.

> [!IMPORTANT]
> `pr-review` and `address-review` act on the pull request: they post comments
> and resolve threads, and when fixing they push commits. Fixes outside the
> pull request's scope and design changes are put to you first. `plan-issue`
> publishes only after you say the plan is final.

## Repository layout

<details>
<summary>How the repository is organized</summary>

```
skills/
  <skill-name>/
    SKILL.md        # the skill: its description and instructions
    references/     # docs the skill links to, read only when needed
    scripts/        # optional tools a skill can run, such as survey.sh
tests/              # run `bash tests/survey.sh` and `bash tests/skills.sh`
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

</details>

## License

MIT. See [LICENSE](LICENSE).
