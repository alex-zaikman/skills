---
name: code-conventions
description: Coding conventions for source code, with language flavors for Python, TypeScript, and Rust. Covers single source of truth, single-concern functions, intent-revealing code, ownership of state and resources, input validation, logging, error handling, and comment style. Read before writing or editing source code in any language, and when reviewing a diff for design quality. Tests also follow test-conventions.
---

# Code conventions

These are defaults. The repository's own instructions, tool configuration, and
established style take precedence wherever they differ.

Read the reference for the language being edited, in addition to this file:

| Language | Reference |
|---|---|
| Python | [references/python.md](references/python.md) |
| TypeScript | [references/typescript.md](references/typescript.md) |
| Rust | [references/rust.md](references/rust.md) |

For any other language, apply the rules below in that language's own idiom.
Test code also follows the `test-conventions` skill.

## Design and ownership

- Give each function one concern, with direct, declarative control flow. Prefer
  guard clauses, early returns, and the language's dispatch construct over
  nested branches and long conditional chains on one value.
- Write intent-oriented code: the reader should see *what* is meant, not decode
  *how* it is done. Name for intent, and hide bookkeeping behind a small helper
  or property with an intent-revealing name. Branch on *what to do*, not *which
  function to call*, and compute the varying part once instead of duplicating
  a call across both branches of a conditional.
- Keep a single source of truth for a value, rule, or closed vocabulary used in
  more than one place: one definition (a constant, an enumeration, a schema, or
  a small helper) that every site references. A literal retyped in a producer
  and in the consumer that reads it fails silently on a typo. This includes
  tests: a status, label, or error message typed in a fake and again in an
  assertion is two copies.
- Keep genuinely distinct vocabularies separate. Do not merge two sets that
  only happen to share some values today.
- Before writing new logic, search the codebase for an existing helper that
  does or almost does it. Extending it beats a parallel implementation.
- Use an idiomatic construct or a new abstraction only when it demonstrably
  reduces complexity.
- Split files that mix unrelated concerns. Judge by cohesion, not line count.
- Pass state explicitly. No process-wide mutable state or singletons, and no
  state smuggled out through closures. If a design forces either, restructure
  ownership instead.
- Know which resources a component owns and which it borrows. Release owned
  ones on every path, including a failed or cancelled startup.
- Validate untrusted input once, at the boundary that owns it, with the
  existing schema or constructor. Do not recreate its rules elsewhere.
- Put shared authentication, retry, and error handling at the common request
  boundary. Defaults must be predictable; a new retry needs a failure model
  that supports it.
- Fix the root cause, never bolt on a patch: no special case, flag, wrapper,
  or catch added at the call site, and no suppressed diagnostic to hide the
  problem. Prefer the fix that deletes or simplifies. If the same area needs a
  second or third fix, stop and rethink the design.

## Logging and errors

- Log through the project's logger, never with print or console output in
  library code.
- Log failure paths and non-obvious branches. Keep logs quiet and free of
  personal data, credentials, secrets, and sensitive user content.
- Report failures with typed errors that callers can tell apart without
  parsing text. Reuse the project's existing error types and formatters
  instead of hand-rolling a message.
- Catch only at a real recovery, translation, or cleanup boundary. Preserve
  the cause, and never turn a failure into silent success.
- Missing required configuration is an error raised to the caller, not a log
  line followed by a process exit.

## Comments

Comments state facts about the code as it is now, not how it got there: never
"extracted from X", "ported from Y", "changed from Z", and no session, pull
request, ticket, or line-number history. Version control already owns that
history.

A comment earns its place only by saying something a reader cannot get from
the code itself: a non-obvious invariant, a race or ordering guarantee, a
workaround for a specific external bug, a scope boundary that looks like it
should be wider than it is. Never restate what the code already says.

If a function needs a long comment to be understood, the function is doing too
much. Split it into named functions whose names carry the "what", and keep the
comment for the one "why" that cannot be named away. Prefer removing that class
of comment over compressing it.

Never put issue-tracker references in code: no issue IDs, tracker URLs, or
ticket numbers in comments, docstrings, or strings. Explain the *why* in plain
terms instead. Branch names, commit messages, and pull request descriptions may
reference issues.

## Before finishing

Reread the diff for duplicated concepts, and for assertions or casts that
conceal a broken contract. A passing linter does not establish design quality.
