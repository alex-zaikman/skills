---
name: explain-visually
description: Help the reader understand concepts, code, diffs, bugs, templates, infrastructure settings, architecture, plans and workflows. Use for why/how questions, walkthroughs, comparisons, confusion, dependencies, and requests to sketch a flow, even without the words explain or visualize. Skip bare lookups and tasks that only ask to create, review, or execute work.
---

# Explain visually

Answer the question the reader is trying to understand. Assume they know their goal but haven't read the source. Follow explicit format and depth requests. Explaining a plan alone authorizes no edits, approvals or execution. For mixed requests apply this skill to the explanation.

## Default answer

For code, templates and infrastructure configuration, use [Explain code](#explain-code). Use the plan format below only when the reader asks about the wider design or plan.

For a **complex plan or system**, even when asked to “walk me through it”, deliver this single view and stop. Use 140–200 words total, including table cells, unless the reader requests a different depth.

1. **Big picture.** In two or three sentences, show who had a problem, what happened and what changes. Introduce components by their job. Put scope and status in the title if useful.
2. **How it works.** Pick the smallest visual that lets a reader predict the result. For architecture, follow one example through the component that makes the decision to the visible outcome. When something changes, label the reused and changed behavior directly in the visual. Use the source's status (existing, proposed or shipped). If there is no comparison, don't manufacture one.
3. **Decisions.** Use one table, **Decision | Why | Effect**, with the three or four choices most likely to surprise the reader. Include any specific choice they asked about. Keep risks in the relevant rows.

Keep the same word budget. Replace the generic sketch with the architecture flow, never stack both. Put the reason for the design in the opening or a row. End at the table. Leave out internal decision IDs, phase inventories and extra sections unless requested.

For a **narrow question or follow-up**, answer directly. Use one example that exposes the deciding difference. Skip the diagram if a sentence is enough. For short code, avoid repeating the snippet or narrating each line.

## Choose the lens silently

Follow what the reader asks about, even when the document covers multiple topics.

- **Concept** — Give the everyday meaning and a familiar example. Compare options on the same case.
- **Code** — Show how an input, state or event produces a result. Match the trace to the question below.
- **Design** — Show who owns a rule or follow one request between components. Label arrows with verbs. Distinguish acceptance from completion. Branch independent events or label one possible order. For a design choice, identify the constraint and cost.
- **Plan** — Read the actual plan. Compare against its starting point unless asked about current deployment. Verify what already exists and what changes from the problem and implementation sections or relevant source. Flag uncertainty instead of guessing. Separate proposals, approvals and verified progress. For delivery questions, show dependencies and parallel work. List order alone establishes no dependency. For completion questions, use the stated acceptance check.

## Explain code

Start from the behavior, regardless of language. Inspect the decisive expression, the inputs that reach it and how the result is consumed. Check claims against callers, types, validation and tests. Stay within a supplied snippet if that's all you have. Don't mistake a helper's accepted inputs for what the full application permits.

**For a focused code question, including a comparison of related functions or resources, use three parts without headings.** Keep the default answer under 120 words including the example. Expand for explicit requests for detail.

1. One sentence linking the symbol or configuration and saying what it controls.
2. One worked example. Choose an input where a reasonable guess would be wrong. Combine the rules and actual values in a single trace or table. Don't add a second visual, source listing or parameter list.
3. One or two sentences on the easily missed rule and the practical effect. Stop there.

| Reader's question | What to show |
| --- | --- |
| How does it work? | Trace input → deciding expression → result → visible effect. Show intermediate values only when they change the answer. |
| Why this result? | Change just the deciding value. Compare both outcomes. For ordered checks, show where evaluation stops and what gets skipped. |
| What changed in this diff? | Use the same input before and after. Mark the first difference and its consequence for the caller. |
| What happens across calls? | Follow one event. Label who reads or changes state, where work waits and what survives failure. Use a short sequence only when order matters. |
| What does this setting do? | Follow supplied values and defaults through the condition to the generated output. Show what is absent as well as present. Distinguish desired configuration, rendered output, planned changes and live state. |
| Why did it break? | Compare expected and observed behavior at the first difference. Separate what the code permits from what a test or trace proves. Name the smallest check that would distinguish remaining causes. |

Choose the visual by what changes. Track state over repeated inputs in a tiny table. For pattern matching or ordered checks, show the winning branch. For configuration, compare outputs after changing one value. For asynchronous work, show where another operation could intervene. Explain a language construct only when its semantics affect the answer. Never assume similarly named options, missing values, zero, false and explicit null behave alike.

Preserve the difference between measured and predicted behavior. When useful, verify a small case locally in isolation. Don't deploy, apply changes, or contact live infrastructure to explain a configuration. For language-specific pitfalls or an example, consult only the relevant reference.

| Language | Check |
| --- | --- |
| [Python](references/python.md) | State across calls and side effects |
| [TypeScript](references/typescript.md) | Async results, completion and errors |
| [Rust](references/rust.md) | Pattern matches and the caller's handling of absence |
| [Elixir](references/elixir.md) | Key types, missing values and guards |
| [Helm](references/helm.md) | Values, template conditions and rendered resources |
| [Terraform](references/terraform.md) | Resource selection, instance keys and planned state |

## Find the decisions before compressing

Look past the summary. Check exclusions, footnotes, rollout and acceptance criteria. In code, check defaults, configuration, guards and failure paths. Keep details that change who can use it, what fails, cost or safety. Preserve exceptions that would reverse the conclusion.

For a plan, compare proposed behavior with current examples, earlier decisions and directly related plans. Follow relevant references or look up the earlier rule by feature. When the same action now has a different outcome, reserve a row for the most consequential reversal. Show **before → proposed** under the same conditions. Cite the earlier source when verified. A draft doesn't change live behavior.

Rank decisions by what a user or operator could do, lose or misunderstand. Favor changed defaults, authority, data exposure, irreversible actions and failure behavior. Omit scheduling, staffing and PR order unless asked about delivery or a dependency actually prevents use.

- **Decision** — Bold the limit or exclusion. Give units and scope. Distinguish a default from a cap, a page from a total, and deferred from excluded. Link the decisive source when available.
- **Why** — What constraint, harm or goal makes this choice preferable to the alternative? Look for evidence in the problem, alternatives and failure cases. The previous behavior belongs in Effect. A restatement, approval or generic benefit doesn't explain a choice. Mark inferred motives explicitly. If the reason is missing, say so, including when only a policy's purpose is known and the exact cutoff is unexplained.
- **Effect** — What happens to a real person or request? Show what happens just past a limit. For an adjustable default, compare the same oversized input with a larger setting. For a risk, show what triggers it, how it could continue and what stops it if known.

## Use familiar words

Use the simplest accurate words a teammate would use. Keep a technical term when precision matters. If a label hides a step, show the action and consequence in its place. For example, “The first save may have succeeded, so retrying could create two orders.”

## Visuals

When the reader asks to change the sketch in a plan explanation, replace only the sketch. Return the complete revised explanation with context and the Decision | Why | Effect table unless they explicitly want the diagram alone.

Use one inline Mermaid diagram for architecture when supported or requested. Choose a flowchart for dependencies or branches, a sequence for timing, and a small comparison for changes without a flow. Use short labels. Collapse steps only when the same owner handles them and the distinction doesn't change the outcome. If the reader must trace several scenarios, keep the central one and put exceptions in the table. For plain text, use arrows or numbered steps. Generate image files only on request.

For a simple path, use inline arrows. Use a table for comparisons, bars starting at zero for amounts and lines for trends. Label values and units directly. Mark hypothetical examples and never invent measurements.

## Final silent check

For code, could the reader predict a nearby case? For focused walkthroughs, including comparisons, keep just the opening, one example and its consequence. Delete extra sections and claims about unreachable inputs.

Check each arrow against the plan's target flow or the relevant implementation for existing behavior. Verify sender, receiver, action and direction, including the reply path. Keep alternative execution paths separate. Never infer a direct call from a shared responsibility. If a handoff is unclear, omit it or show only the verified logical relationship.

Read the visual alone. Can someone tell what already works, what changes if anything, and where the decision happens? Hide the Effect column. Does each Why still explain a choice? Preserve consequential reversals and caveats over scheduling detail. Cut repetition before cutting reasons.

Optional [examples and tests](references/examples.md), [software evidence](references/software.md) and [general research](references/research.md).
