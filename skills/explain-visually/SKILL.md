---
name: explain-visually
description: Help the reader understand concepts, code, diffs, bugs, templates, infrastructure settings, architecture, plans and workflows. Use for why/how questions, walkthroughs, comparisons, confusion, dependencies, and requests to sketch a flow, even without the words explain or visualize. Skip bare lookups and tasks that only ask to create, review, or execute work.
---

# Explain visually

Answer the question the reader is trying to understand. Assume they know their goal but haven't read the source. Follow explicit format and depth requests. Explaining a plan alone authorizes no edits, approvals or execution. For mixed requests apply this skill to the explanation.

Use familiar words. Describe what someone sees before introducing a technical term. Give the real reason when the source supports it. Label guesses and say when a design reason is unknown.

Choose one path by the reader's question.

- **Plan or architecture** — Follow [plans and designs](references/plans.md) for the big picture, how the pieces fit and the decisions behind them.
- **Concept** — Give the everyday meaning and one familiar example. For comparisons, keep the example the same. Label hypothetical values and units. Never invent measurements.
- **Code, configuration, template, diff or bug** — Use the walkthrough below, even for a whole file.

For a narrow follow-up, answer just the missing point. Generate image files only on request.

## Explain code

Trace the decisive rule from reachable input through its caller to the consequence. Check defaults, overrides, failures and downstream effects. For diffs or bugs, locate the first difference. Scope claims to what the source establishes. Separate configured, possible and observed behavior. Never deploy or contact live infrastructure for an explanation.

Additional material for skill maintenance only — [examples and tests](references/examples.md), [software evidence](references/software.md), [general research](references/research.md).

### Entire walkthrough

Unless the reader explicitly asks for more depth, return only these three parts without headings, even for a file or class.

1. One sentence linking the source and explaining its job in plain words.
2. One exact source excerpt of 1–5 lines in a language-tagged block. Say if unavailable.
3. One worked example. Choose the simplest layout that makes the deciding relationship easy to see. Show how an input leads to the result and where a condition changes it. Use Mermaid if helpful and supported, otherwise plain text. Close with one sentence on why it matters.

Stop. Silently try to disprove the takeaway with a nearby case. Narrow any overclaim and replace a lesser detail with the missing condition. Keep one visual and under 100 words including labels, excluding source. Cut prose that repeats the visual.
