# Refine an existing app

Review a working app for worthwhile improvements and preserve what users rely on.

Use the current app project. Accept slashless forms too. In a portfolio hub, prepare a handoff for a selected app unless explicitly authorized to review it there. Read the target's instructions first. Respect narrower user limits throughout.

| Invocation | Coverage |
| --- | --- |
| `/refine quick` | One frequent or consequential workflow. Inspect its source, existing tests and likely failure points. Report the strongest findings and omissions. |
| `/refine` | Default comprehensive review. Cover all six areas below, compare release and development evidence, and attempt isolated reproduction of the highest-impact concerns where safe. |
| `/refine deep` | Add boundary and recovery cases, independent attempts to disprove findings, alternative designs and measured comparisons where feasible. Preserve repeatable fixtures or patches and sanitized results. |

Clarify an ambiguous target or unknown mode. Depth never expands permissions. This is an audit. Leave production code, tracked tests, plans, acceptance gates, backlog, Git state and other projects alone. Write the report and its supporting evidence only. No commit, deployment, release or implementation.

## Start with the person

Recover known preferences from the user's account. Ask once for missing context in ordinary language. What do you actually use it for? What bothers you, even slightly? What would you hate to lose or change? Allow time for a reply while doing independent work. Record unknowns and distinguish assumptions. Never infer dissatisfaction from unused features.

Before sharing implementation history or past findings, give a fresh reviewer only the app purpose, safety limits, a representative task and permitted user-facing materials. Ask what they expect, where they hesitate and how they would recover. Keep this pass separate from code analysis. With no visual evidence, limit it to documented flows. Reconcile impressions with intent afterward.

## Establish the baseline

Read project state, current handoff, relevant decisions, requests, tests and source. Identify the released build from evidence and compare with local changes, including uncommitted edits. Record date, absolute project path, revision, relevant differences from HEAD, mode, actual model if exposed, reviewer independence, limitations and previous review. Use unknown where necessary. Never switch branches or fetch for this comparison. Distinguish shipped behavior, work in progress, pending acceptance and proposals.

Use independent fresh contexts when authorized and available. In comprehensive and deep reviews divide the six areas among reviewers with explicit boundaries. Use a separate final challenger. Keep agents read-only, give them only necessary material and have one owner coordinate probes and write the report. If independence is unavailable, perform separate passes and disclose that limitation. Quick may use a single reviewer.

## Investigate

| Area | Inspect |
| --- | --- |
| Safety | Unintended writes, destructive confirmation, target changes, permission loss, privacy and recovery. |
| Correctness | Trace a displayed claim to its data. Check missing, stale, partial and contradictory observations. |
| Everyday use | Follow the frequent task through success, cancellation, failure, retry and return. |
| Visual design and accessibility | Hierarchy, narrow layouts, long labels, keyboard access, focus and assistive feedback. |
| Performance | Idle and busy work, polling, memory growth, cancellation and repeated work. Separate measurements from hypotheses. |
| Engineering | Shared assumptions in tests and implementation, ownership, unnecessary complexity, maintainability and missing regression cases. |

Read relevant master guidance on demand, including 35_ai-code-quality.md, 36_ui-changes-protocol.md, 47_project-ui-conventions.md, 54_security-rules.md and 63_security-audit.md as applicable. Check existing requests and cookbook matches. Explain adaptation costs. Look for applicable sibling solutions only within scope.

Ask what must remain true even when the context changes. For example, after confirmation is prepared, replace the selected object in a disposable fixture. After connecting, enter demo mode and intercept every outgoing write. State the expected outcome before inspecting the result. Include a normal case and a counterexample. A green existing suite alone cannot establish the missing property.

Before builds or tests read master 34_testing.md and inspect tooling, startup and teardown effects. Use only permitted, isolated probes with disposable data, intercepted services and synthetic credentials. Keep experiments outside the original checkout. Never touch live profiles, user files, real services or the user's desktop. For UI work follow current Atlas authorization and procedures, use a fresh isolated copy and retain screenshot evidence for visual claims. If unsafe or unavailable, give the smallest safe reproduction plan and mark it unrun. Record actual commands, expected and observed results, baseline versus new failures, and durable sanitized evidence. Keep secrets and personal data out.

## Challenge and report

Have the challenger look for counterexamples, intentional tradeoffs, duplicates, version mismatches, unsupported severity and simpler remedies. The owner checks material claims against source, resolves disagreements and drops weak findings. A review with no recommended changes is valid.

Save under the app's `docs/reviews/YYYY-MM-DD-refinement.md` and link relative evidence in `evidence/YYYY-MM-DD/`. Use a unique suffix on collision. Preserve these sections even when brief.

1. **Verdict and baseline** — user priorities, evidence, versions, scope, coverage, independence and unknowns.
2. **Preserve** — behaviors and design choices worth protecting, with checks.
3. **Findings** — rank P0 potential data loss or serious safety issue, P1 incorrect or unreliable behavior, P2 meaningful everyday improvement, P3 optional polish or maintenance. Severity and certainty are separate. For each give ID, affected version, trigger, impact, evidence label (user-described, documentation-backed, source-inspected, runtime-verified), absolute source paths and lines, evidence links, uncertainty, existing request, smallest remedy, rough S/M/L effort and acceptance check. Name the exact environment for runtime evidence.
4. **What would we do differently if we built this app today?** Compare simpler approaches, current platform capabilities and proven patterns against compatibility and migration risk. Separate optional new functionality from fixes. Explain the benefit and smallest experiment. Model age alone justifies no change.
5. **Evidence and next decision** — probes, omissions, unresolved disagreements, remaining gates and suggested order. Flag possible shared bug classes and verified reusable patterns for separate follow-up. Supply a short register entry with app, date, mode, model, report path and outcome. Leave portfolio updates to the hub.

Present the most consequential result, what to preserve and the next decision in plain language. Provide the full report folder and filename. Stop for selection. Selected changes can proceed through `/spec`, `/make-plan`, `/execute` and `/check ship` in the app project under normal authorization.
