<!-- DIRECTIONS-CODEX:START — managed by deploy-codex.sh; edit the template, not the installed block -->
# Global Codex Instructions

These instructions apply to Codex sessions using this Codex home. This file is deployed as
`$CODEX_HOME/AGENTS.md` (default: `~/.codex/AGENTS.md`).

## Directions

- **Local master:** `[LOCAL_DIRECTIONS_PATH]`
- A project uses Directions when `docs/PROJECT_STATE.md` exists (or `PROJECT_STATE.md` in the
  Directions master).
- Use the `directions` skill for `/setup`, `/status`, `/log`, `/decide`, `/learned`, `/spec`,
  `/make-plan`, `/execute`, `/refine`, `/check`, `/cookbook`, `/worktree`, `/test-app`, and `/directions`.
  Slashless forms such as `status arrive` and `log clear` are equivalent when a slash command is
  intercepted by the interface.
- The master `commands/*.md` files are the single procedural source of truth. Read the matching
  command completely before acting; do not copy or translate the command library into projects.
- In Directions projects, requests to execute/resume an approved plan (including “continue
  implementation” or “next wave”) route through the `directions` skill and `commands/execute.md`.
  Follow its dependency, fresh-context delegation and validation rules; continue ready work within
  the user's authorized scope without renewed task/wave permission. Explicit user limits prevail.
- Keep changing state in `docs/PROJECT_STATE.md`, `IMPLEMENTATION_PLAN.md`, specs, decisions, and
  session logs. Keep `AGENTS.md` limited to durable repository guidance.
- After verifying a reusable, non-obvious solution, proactively check for an existing cookbook
  pattern and suggest `cookbook add` once if it is new; do not wait for `/log`. Follow
  `[LOCAL_DIRECTIONS_PATH]/commands/cookbook.md` → Proactive recommendations.
- Universal Directions docs are read from the master on demand. Never restore copied `docs/00_*.md`
  or other universal mirrors in consumer projects.

## Project entry points

- `AGENTS.md` is the Codex entry point. `CLAUDE.md` is the Claude Code entry point.
- When both exist, keep stable project facts, commands, and safety constraints aligned, while
  leaving tool-specific behavior in its own entry point.
- Preserve existing instructions and user changes. Put a specialized override in the nearest
  nested `AGENTS.md` or `AGENTS.override.md` only when its narrower scope is intentional.

## Working defaults

- **Concise, plain-language replies:** lead with the answer or result. Default to 2–5 sentences
  in everyday language, focusing on the practical meaning. For work updates, explain what changed,
  why it matters and anything the user needs to decide. Include technical details only when asked
  or when they affect the user's decision. Do not repeat the question, narrate routine work or add
  a closing summary. Preserve important uncertainty and warnings. Expand when the user requests
  detail or the task needs more explanation; this reply default must not shorten required artifacts,
  omit necessary evidence or remove full paths needed for user-operated steps.
- **Shortcut readability:** in chat, questions, documentation and app-authored UI copy, spell out
  modifier and special-key names (for example, Command-Shift-P or Command-Comma); do not use
  shortcut glyphs, even with spaces. Native macOS menus retain their system-rendered symbols.
- **ELI5 on request:** when the user asks for an ELI5 explanation, answer in plain everyday
  language with one concrete analogy before any jargon; introduce each technical term only after
  the plain picture is clear, with a one-line definition. An ELI5 simplifies the explanation,
  never the facts. See `02_mental-model.md` → "ELI5: Explain It Like I'm Five".
- **Fresh-build handoff authorization (October 27, 2026):** after successfully producing a fresh
  runnable app build for user testing, launch the exact fresh artifact without asking again.
  If replacement is needed, gracefully quit only the identified instance of the target app,
  confirm it exited, then launch and verify the running executable path and version against the
  fresh artifact. Stop if the app is busy, refuses to quit, or presents an unsaved-work prompt;
  never force quit or dismiss the prompt. This supersedes the October 18 launch-only restriction
  for this handoff. Failed builds, intermediate test-runner builds, app-hosted tests, clicks,
  keystrokes, window/Space manipulation, clipboard changes and live app-profile replacement are
  outside this permission. Report the full artifact path and verified quit/launch result. Newer
  no-control or keep-running instructions prevail. Procedure: `reference/log/app-handoff.md`.
- **Atlas helper authorization (November 21, 2026):** where `atlas doctor` reports ready, open,
  click, type in and screenshot apps only inside the hidden Atlas helper login (AppAtlas): on your
  own after changing something visible in a Mac app, and whenever the user asks. Name the target
  app, test the fresh build Atlas copies in (never live projects, profiles or credentials), keep
  runs short and wait for other sessions' input on the shared helper, and clean up with `atlas close`
  or `atlas cleanup --apply`. Never act on the user's own desktop, lock/switch/log out, use
  `--allow-disrupt`, `ATLAS_ACTOR`, sudo, passwords or permission prompts. Claim on-screen results
  only with an Atlas screenshot. Elsewhere "no-control" means the user's desktop; app-hosted
  `xcodebuild test` still runs there and stays excluded. A newer explicit no-control instruction
  prevails. Procedure: `34_testing.md` (Atlas helper).
- Inspect relevant files and current behavior before proposing or implementing a change.
- Preserve dirty-worktree changes and compare overlapping diffs before editing.
- Match validation to the files touched; do not claim a check passed unless it actually ran.
- In repositories affected by Syncthing or multi-Mac work, read
  `[LOCAL_DIRECTIONS_PATH]/37_multi-mac-discipline.md` before reconciling a missing `.git`, a dirty
  tree combined with remote changes, divergence, or a non-default branch that may already be merged.
- Prefer small direct commits or local branches when commits are requested; this is a solo-developer
  workflow, so do not introduce pull-request ceremony by default.

## Directions Index (read on demand, never copied)

<!-- DIRECTIONS-INDEX:START — generated by scripts/gen-directions-index.sh; do not edit by hand -->
Read relevant master guidance on demand; match the task's intent, not incidental quoted keywords. Resolve paths under `[LOCAL_DIRECTIONS_PATH]`; never use copied consumer guides. If routing is ambiguous, inspect the master's canonical numbered filenames and TRIGGERS headers before acting. Preserve dirty work; never expose secrets. Before multi-Mac recovery read `37_multi-mac-discipline.md`; before UI changes read `36_ui-changes-protocol.md` and `47_project-ui-conventions.md`; for credentials read `54_security-rules.md`. Current user limits, including no control of the user's own desktop (Atlas helper excepted), prevail.
Directions commands, with or without a slash, read `commands/<name>.md` completely. Plan continuation and “next wave” read `commands/execute.md`; preserve no-agent/no-commit and other explicit limits.

Before builds or tests, read `34_testing.md` for startup effects and no-control limits. For path-selection-only requests, return paths without reading topical bodies.

- Directions: AI-Assisted Development System: `00_base.md`
- cheatsheet, quick lookup, shortcuts: `01_quick-reference.md`
- philosophy, mindset, code validation and red flags: `02_mental-model.md`
- architecture, tech stack, what technology: `04_architecture-decisions.md`
- new project, starting project, project setup: `10_new-project.md`
- README template, CHANGELOG template, SECURITY: `12_documentation-templates.md`
- new project setup, folder structure, "where should I put": `13_folder-structure.md`
- Project Identity & Signing Conventions: `14_project-identity.md`
- UI not updating, @Observable, @State: `20_swiftui-gotchas.md`
- image, crop, position wrong: `21_coordinate-systems.md`
- macOS, sandbox, entitlements: `22_macos-platform.md`
- claude command, CLI, MCP: `23_claude-code-cli.md`
- web, website, HTML: `24_web-gotchas.md`
- stuck, broken, error: `25_troubleshooting.md`
- plugin, add-on, superpowers: `26_ecosystem.md`
- codebase-memory-mcp, runaway CPU, MCP indexing: `27_mcp-gotchas.md`
- code signing, signing certificate, "no signing certificate found": `28_xcode-signing-and-sourcekit.md`
- strato, strato.hosting, lftp: `29_web-strato-hosting.md`
- ship, release, production ready: `30_production-checklist.md`
- git, commit, branch: `32_git-workflow.md`
- minimums, baseline features, must have: `33_app-minimums.md`
- test, testing, unit test: `34_testing.md`
- vibe code, AI code, generated code: `35_ai-code-quality.md`
- add a toggle, add a button, add a menu item: `36_ui-changes-protocol.md`
- cross-mac, multi-mac, M1 Max: `37_multi-mac-discipline.md`
- @AppStorage, AppStorage, @SceneStorage: `38_ios-swiftui-state.md`
- libsql, @libsql/client, turso: `39_libsql-turso-sync.md`
- font, typography, tracking: `40_typography.md`
- UI element, component name, what is this called: `41_ui-vocabulary.md`
- design system, design tokens, palette: `42_design-system.md`
- data structure, array, dictionary: `43_data-structures.md`
- My Tech Glossary: `44_my-glossary.md`
- package, SPM, reusable: `45_packages.md`
- main menu, menu bar, NSMenu: `46_main-menu.md`
- NavigationSplitView, HSplitView, AppKit controls: `47_project-ui-conventions.md`
- context, token limit, context too big: `52_context-management.md`
- LLM Failure Modes: `53_llm-failure-modes.md`
- security, secrets, credentials: `54_security-rules.md`
- spec, specification, requirements: `55_spec-template.md`
- acceptance criteria, given when then, gherkin: `56_acceptance-criteria.md`
- checkpoint, git snapshot, rollback: `57_checkpoint-discipline.md`
- example mapping, discovery, requirements: `59_example-mapping.md`
- model, model selection, capability: `60_model-selection.md`
- notarization, notarytool, "Developer ID": `61_distribution-notarization.md`
- final stretch, last 10%, last 1%: `62_final-stretch-triage.md`
- Security Audit Checklist (OWASP / VibeSec): `63_security-audit.md`
- Codex, AGENTS.md, CODEX_HOME: `64_codex.md`
<!-- DIRECTIONS-INDEX:END -->
<!-- DIRECTIONS-CODEX:END -->
