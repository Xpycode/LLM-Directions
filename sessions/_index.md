# Session History

## Active Project
LLM-Directions - Documentation system for AI-assisted development

## Current Status
→ See [PROJECT_STATE.md](../PROJECT_STATE.md)

## Sessions

| Date | Focus | Outcome | Log |
|------|-------|---------|-----|
| 2026-06-07 | Main-menu house-style + Directions copy-vs-drift fix (spilled from zPackages) | Drafted `46_main-menu.md` (main menu = complete command inventory). **Uncommitted.** Diagnosed copy-vs-drift flaw → proposed Index-in-global-CLAUDE.md + `/setup` change. **Decisions parked — see RESUME.md.** | [log](sessions/2026-06-07.md) |
| 2026-06-06 | Evaluate "Unreasonable Effectiveness of HTML" for a cross-project status dashboard | Read Thariq's demo site + official Claude blog + ChatPRD interview + 20 example artifacts (no benchmarks; author = self-described HTML maximalist). Thesis: human-facing output → self-contained `.html` beats markdown (density, >100-line readability, shareable links, two-way interaction, joy). **Decision rule:** HTML for human-facing/comparisons/dashboards; **markdown stays for short outputs, chained agents, anything in a git repo, anything iterated weekly.** Surveyed implementing skills — `dogum/html-artifacts` (faithful essay port), **`voidful/claude-html-report-skill`** (reports/→GitHub Pages w/ manifest+landing page, most relevant), `ghoulvspol/html-effectiveness-skill`, `careerhackeralex/visualize`. **Key diagnosis:** past web-dashboard attempts failed because they were *web apps* (server/build to maintain) — the HTML-artifact pattern has no app/server/build; agent reads filesystem→emits one static html. HTML helps by *deleting* the website idea. Cautions: keep dashboard a disposable/gitignored snapshot (per essay's own git carve-out), don't HTML-ify cookbook/Directions docs, usefulness gated by PROJECT_STATE.md quality. Rec: cheap one-off `dashboard.html` first; install voidful skill only if reused. Connects to 2026-03-24 generator design — reconcile before building. | [log](2026-06-06.md) |
| 2026-05-31 (b) | Standing preference: proactive model switching | Reviewed the current Claude Code model lineup (**Opus 4.8** `claude-opus-4-8` — hard reasoning/architecture/debugging/planning; **Sonnet 4.6** `claude-sonnet-4-6` — well-specified day-to-day coding; **Haiku 4.5** `claude-haiku-4-5` — mechanical edits/searches/doc updates; plus **Default**, **Opus Plan Mode** = Opus-plans→Sonnet-executes, **`/fast`** = faster Opus not a downgrade, and per-subagent overrides). Established the switch heuristic — reasoning-bound→Opus, spec-bound→Sonnet, search/grind→Haiku, mixed→Opus Plan Mode — to stop burning Opus on everything. Saved `feedback_proactive-model-switching.md` (+ MEMORY.md pointer): Claude flags the cheaper tier at the START of a task and, at plan↔execute boundaries, reminds the user to verify the active model via `/model` (Claude **can't** see the live model — env context is only a session-start snapshot). | [log](2026-05-31-b.md) |
| 2026-05-31 | Make performer-voice "mood lightener" system global | Imported user's `VOICES.md` (21 comedian/character voices) and promoted it from project-scoped to **global**: wrote `~/.claude/VOICES.md` (full roster + rules) and added a "Performer Voices (Mood Lightener)" section to `~/.claude/CLAUDE.md` so it loads in every project. Established a **TARS-style dial** (default 40%; user says "go to 80% voices" / "drop to 20%") and a **🎭 blockquote marker** (`🎭 *(VoiceName, NN%)*`) so the user can visually tell when Claude is joking — plain text = serious. Hard rule: never voice genuinely bad news (data loss / security / destructive ops). Updated project memory `feedback_voice-level-dial.md` to point at the global home. Test-heavy sprint explicitly deferred to a future session. | [log](2026-05-31.md) |
| 2026-05-28 | Apple developer credentials audit + correction | Discovered team IDs were swapped in `~/.claude/apple-developer.md` (<PAID_TEAM_ID> = paid, not free — confirmed via Membership Details + Certificates portal screenshots). Rebuilt credentials file with full cert inventory (10 certs), complete App ID list, and "New Project Checklist" section with renewal deadline in the private vault. Verified all 4 published apps (syncthingStatus, VideoWallpaper, Group Alarms, ProjectProgressTracker) already use correct team — code was right, docs were wrong. | [log](2026-05-28.md) |
| 2026-05-16 | SFTPmount Wave 0 Step 3 attempt → pivot to 26.5 re-validation → canonized `37_multi-mac-discipline.md` | Pre-flight on M1 Max revealed Step 3 blocked-on-M4-Pro: no `FSKitExp.app`, no `~/scratch/sftpmount-spikes/`, no `pluginkit`/`systemextensionsctl` registration of our extension, no `fskitd` log entries on 2026-05-09. **Hard evidence: spike was on M4 Pro as journal header states.** Pivoted to three parallel read-only checks on macOS 26.5: **(A)** all 6 rev-3 corrections re-validated against current `com.apple.fskit.ftp.appex` Info.plist + entitlements — 5 confirmed, 1 needs update (`LSMinimumSystemVersion`: 26.4 → 26.5); also surfaced 6 additional Info.plist keys to mirror Apple's stock pattern + entitlement decision to drop `com.apple.security.network.server` for SFTP. **(B)** log archaeology (`log show --last 7d`) confirmed no spike traces on this Mac. **(C)** FSKit framework surface on 26.5 SDK (21 public headers + swiftinterface) validated rev-2's `@main UnaryFileSystemExtension` approach exactly. Wrote findings into `01_Project/spike-r2-fskitd/NOTES.md` (143L → 207L) with a 5-item rev-3 punch list ready for next M4 Pro session. SFTPmount commit `f146c66` pushed. **Late session: canonized `37_multi-mac-discipline.md`** (279L) — three cross-Mac recurrences in two weeks (`.claude/settings.local.json` union-merge 2026-05-14, SFTPmount duplicate spike commit 2026-05-15, M1-vs-M4 spike-context discovery today) crossed the "needs a doc" threshold. Structure mirrors `39_libsql-turso-sync.md`: mental model + 4 rules (`git fetch` first / verify machine state on actual machine / union-merge accumulating files / pivot-when-blocked) + 30-second pre-flight + cheatsheet. Inbound refs wired in `00_base.md` + `01_quick-reference.md`. Master commit `b372d58` pushed. **30s discipline range now contiguous 30–39.** **3 commits on `origin/main`** (`1618ebf` session+state, `8bf78ce` allowlist, `b372d58` slot-37 doc) | [log](2026-05-16.md) |
| 2026-05-15 | Audit punch-list cleanup: AutoRedact orphans + consumer-index backfill + script regex fix | **AutoRedact** (not git-tracked): split inline 4-session file `2026-04-05.md` into per-session files `.md`/`-b.md`/`-c.md`/`-d.md` (43/57/44/34 lines). Backup retained `.pre-split-backup`. **Consumer indexes:** added rows in MousePlus (`2026-05-01-a`, local), SFTPmount (`2026-05-09-spike`, pushed as `1eaf000`), KinoBerlin (`2026-01-16-tmdb-ratings-plan` with `(artifact)` label, local-only repo, `089137f`). **Group Alarms** false-positive — entries were already indexed via `(./<file>.md)` bullet-list links the audit regex didn't accept. **Script patch** (`5c1ca10`): `sync-session-index.sh` regex now accepts both `(<file>.md)` and `(./<file>.md)` link forms; verified `✓ in sync` across 11 projects (4 backfilled + 6 regression-test + master self-audit). **SFTPmount duplicate-commit recovery:** another Mac had pushed near-identical spike work; `git reset --hard origin/main` dropped my duplicate, re-added the unique `_index.md` row. **3 commits on `origin/main`** (`5c1ca10`, `246fbd4` allowlist chore, plus SFTPmount's `1eaf000` on a different remote). Audit punch list now 1 item remaining (`/session-close` dogfooding — can't be done retroactively) | [log](2026-05-15.md) |
| 2026-05-13 → -14 | Cross-project Directions audit: six quick-wins + master backfill + 10-consumer sweep + full sync-conflict cleanup + M2 complete | 4 parallel Explore agents scanned 30 projects / 434 logs; web cross-check (AGENTS.md standard, Kiro SDD, 2026 CLAUDE.md guides). **Q2:** rename `55_→36_`. **Q5+Q5b:** archived `/0-DIRECTIONS/` monolith + parallel `docs/`; umbrella dir 30 → 6 entries. **Q4:** `28_xcode-signing-and-sourcekit.md`. **Q1:** `sync-session-index.sh` + `/check-index`. **Q3:** `/session-close` 6-step checklist. **Master backfill:** 9 missing rows. **Consumer cleanup:** 29 bootstrap-contamination files removed across 4 consumers. **Sync-conflict cleanup:** all 12 conflicts under `/ProgrammingProjects/` resolved. **Syncthing prevention:** `.stignore` ignores `.git`, `.DS_Store`, `.claude/settings.local.json`, signing xcconfigs, build/cache dirs. **M2 complete:** `29_web-strato-hosting.md` (230L, 4 web projects); `39_libsql-turso-sync.md` (198L, LEARNING libSQL CDC); `38_ios-swiftui-state.md` (247L, 5 iOS state patterns from Group Alarms). 20s gotchas contiguous 20–29; 30s discipline now 30–36 + 38–39. **M1 complete** (`b5b1d19`): consolidated `50_progressive-context.md` + `52_context-management.md` + `58_context-engineering.md` (1042L of overlap) into canonical three-part `52_context-management.md` (Architecture + Runtime + Information Design); 50 and 58 become breadcrumb stubs; inbound refs updated in 3 files. Audit punch list **fully closed**. **13 commits on `origin/main`** | [audit-day](2026-05-13.md) · [exec-day](2026-05-14.md) |
| 2026-05-10 | Admin: commit pending settings, push | Committed `f098483` (Claude Code permission allowlist additions from 2026-05-01 cleanup), pushed `6e42766..f098483` to `origin/main` | [log](2026-05-10.md) |
| 2026-05-01 | Flatten master structure to fix consumer-bootstrap friction | Moved `docs/cookbook/` → `cookbook/` (62 entries, links rewritten); consolidated drifted `sessions/` folders; replaced `git clone … docs` bootstrap with rsync-with-excludes (no embedded `.git`, no tool-cache bloat); shipped `mcp-templates/`; added cookbook entries 40–61; 2 commits `8b495e5` + `57f2e9a` pushed to `origin/main`; patched BatchTextExtractorPlus inline | [log](2026-05-01.md) |
| 2026-04-28 | Diagnose & prevent codebase-memory-mcp CPU runaway | Killed PID 22328 (837% CPU, 21 GB RAM), freed 5.6 GB by deleting 3 umbrella DBs; wrote PreToolUse guard hook (concrete + templated); shipped `27_mcp-gotchas.md`, `hooks/mcp-guards/`, ecosystem entry, `CLAUDE-GLOBAL-TEMPLATE.md` MCP Hygiene subsection — committed `bf99e2f`, unpushed | [log](2026-04-28.md) |
| 2026-04-21 | Add design-tokens cookbook + correct Penumbra reference model | Created `39-design-tokens.md` (typography/spacing/icons/radii grounded in live Penumbra); added canonical-path + SwiftUI-not-AppKit note to `00-app-shell.md`; promoted Sigil's Theme extensions to sanctioned policy; restructured memory into per-file index | [log](2026-04-21.md) |
| 2026-04-19 | Persist Apple identity + signing conventions | Saved Team ID <PAID_TEAM_ID> + canonical bundle pattern `com.lucesumbrarum.<AppName>` to memory; scanned 8 macOS pbxprojs; added `14_project-identity.md` | [log](2026-04-19.md) |
| 2026-04-14 | Rename root folder XcodeProjects → CodingProjects | Scoped refs, wrote idempotent rename script with backup+rollback; awaiting execution | [log](2026-04-14.md) |
| 2026-04-03 | Install Stream Deck MCP integration for Claude Code | Installed official `@elgato/mcp-server` v0.1.1 globally; native MCP support shipped in Stream Deck 7.4 (April 2026); chose official over 4 community alternatives (verygoodplugins, jxxh204, sohumsuthar, AgentDeck); verified `elgato: Connected` in Claude Code MCP config at both project and user scope | [log](2026-04-03.md) |
| 2026-03-31 | Evaluate Phantom (ghostwright/phantom) autonomous co-worker agent | Not adopting now — flagged as a Mac mini project for a dedicated future session. Key fit: background delegation + persistent cross-project memory via Qdrant-backed MCP (Tailscale + Ollama + Slack channel); less useful for active coding work | [log](2026-03-31.md) |
| 2026-03-24 | Design per-project static website generator for Directions | Bottom-up architecture: each project generates `docs/site/index.html` + `project.json` (data contract); master aggregator at `__DIRECTIONS/site/` discovers all `project.json` files; auto-triggers on `/setup` and `/log`. Complements existing ProjectOverview (top-down). Open questions on schema + LOC/git activity | [log](2026-03-24.md) |
| 2026-03-10 | Install codebase-memory-mcp + persist Apple developer credentials | Installed CMM v0.4.6 to `~/.local/bin/`; auto-registered with 7 editors (Claude Code, Codex CLI, Cursor, Windsurf, Gemini CLI, VS Code, Zed); 4 skills installed (exploring, tracing, quality, reference); complemented Serena (Serena = editing, CMM = exploration/tracing). Created `~/.claude/apple-developer.md` with Team ID <PAID_TEAM_ID> + bundle prefix `com.lucesumbrarum` + signing identity | [log](2026-03-10.md) |
| 2026-02-27 | Wire folder structure into setup flow | Updated template, base, setup command; synced live CLAUDE.md | [log](2026-02-27.md) |
| 2026-02-21 | Improve Claude Code approval-prompt UX | Added rule to global `~/.claude/CLAUDE.md` Communication Style: "always explain the command's purpose in your message before executing it" — workaround until native Claude Code support for command-explanation prompts | [log](2026-02-21.md) |
| 2026-02-18 | Install XcodePreviews globally | Cloned, installed `/preview` command, updated ecosystem docs, tested on Group Alarms | [log](2026-02-18.md) |
| 2026-02-12 | Install codemoot (Claude Code ↔ Codex CLI bridge for cross-model review) | Built from source at `~/Tools/codemoot` (npm `@codemoot/cli` had a `workspace:*` protocol bug); `pnpm link --global`; `codemoot doctor` passes in __DIRECTIONS + Penumbra; added global CLAUDE.md note instructing Claude Code to run `codemoot` via Bash, not the built-in `/code-review` skill | [log](2026-02-12.md) |
| 2026-02-11 | Multi-Mac skills sync + deploy pending Directions updates | Pushed pending commit (skills.sh integration); gitignored `.claude/skills/` and `.agents/` (managed externally by `npx skills`); created `scripts/install-skills.sh` for multi-Mac deployment; kept `settings.local.json` in repo as setup reference | [log](2026-02-11.md) |
| 2026-02-10 | Research pointfreeco/sqlite-data + audit projects with persistence | Reviewed sqlite-data (GRDB-backed, SwiftData-like API `@Table`/`@FetchAll`/`@FetchOne`, CloudKit sync, ~6× faster than GRDB+Codable); audited 1-macOS + 2-iOS — found 6 projects with persistence (MusicServer/GRDB best migration candidate; Nexus/CardGamesTutorials/LangDisp/PhotoInventory on SwiftData; Meeting Recording on Core Data); no adoption yet — bookmarked | [log](2026-02-10.md) |
| 2026-02-02 | Deploy cookbook + sync commands | Vestige patterns stored, 7 commands added to global CLAUDE.md | [log](2026-02-02.md) |
| 2026-01-29 | Installed Vestige memory MCP server | MCP configured for Claude | [log](2026-01-29.md) |
| 2026-01-24 | LLM failure modes reference | Added 53_llm-failure-modes.md from WFGY analysis | [log](2026-01-24.md) |
| 2026-01-23 | System improvement analysis | Simplified onboarding, consolidated docs, added testing guide | [log](2026-01-23.md) |
| 2025-02-07 | Install agent skills marketplace (skills.sh) globally | Installed **261 skills** across SwiftUI/Swift (avdlee), UI/UX (vercel-labs, anthropics, nextlevelbuilder, wshobson, giuseppe-trisciuoglio), web (React/Tailwind/shadcn), workflow patterns (obra/superpowers — TDD, systematic-debugging, verification, planning, git-worktrees), docs generation (PDF/DOCX/XLSX/PPTX), architecture, AWS/DevOps; established `npx skills` as the deployment/update mechanism. (*Filename year is 2025 — may be a typo for 2026; content fits the broader 2026 ecosystem timeline.*) | [log](2025-02-07.md) |

---

## Session Log Template

When starting a new session, create a file: `sessions/YYYY-MM-DD-[a|b|c].md`

```markdown
# Session: [Date] [a/b/c]

## Goal
[What we're trying to accomplish]

## Context
- Previous session: [link or summary]
- Current phase: [discovery|planning|implementation|polish|shipping]

## Progress

### Completed
- [x] [What got done]

### In Progress
- [ ] [What's being worked on]

### Discovered
- [New things learned]

### Decisions Made
- [Decision] → logged in decisions.md

### Blockers
- [Anything blocking progress]

## Next Session
- [What to do next]

## Notes
[Anything else worth remembering]
```

---
*One log per session. Link from here.*
