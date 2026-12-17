# Check — one review command

Audit the work and report. **`/check` replaces `/code-review`, `/quality`, `/reflect`, `/review`,
and `/minimums`.** It has four modes:

| `/check <mode>` | Absorbs | Use when |
|---|---|---|
| **`code`** (default) | code-review + quality + reflect | before a commit/merge, after AI-generated code or a refactor |
| **`ship`** | review + minimums | before a release — production readiness + baseline features |
| **`security`** | security-audit | before deploy, after auth/input/upload changes |
| **`design`** | *(new 2026-07-18)* | after building/editing UI — LLM-tell + design-token audit |
| **`conflicts`** | *(new 2026-12-17)* | when saved notes may contradict — after several `/cookbook add`s, before relying on a pattern or decision |

## Golden rule — audit and present, don't interrogate

The old `/review` + `/minimums` walked 40+ checklist items asking "✓ this? ✓ that?". **Don't.**
The active agent does the audit, then presents **one bucketed findings table** and asks **at most one**
question. Pattern-matching finds candidates; **context decides if they're real** — verify each match,
don't just grep. For deep contextual analysis on a large diff, use an available review subagent when
delegation is authorized (it should filter by confidence and understand structure, not just patterns).

Before executing tests, apply `34_testing.md`: classify headless/app-hosted/interactive effects,
inspect unknown startup and setup/teardown, isolate data, and preserve real exit/process/results
evidence. No-control scope excludes indirect app launches. Verify any AppProbe/backend is present;
otherwise use an available authorized or manual route. An audit request grants no desktop control.
Keep temporary live-state recovery attached to the originating Mac and current authorized scope.

For user acceptance, verify expectations against the integrated artifact and reuse valid evidence
with source/artifact/configuration provenance. Present one finite remaining batch with actions,
expected results, evidence and a completion condition. Name why a passed check needs a repeat.
Report blocked/not-run cases separately; a clean code review does not close manual gates.

---

## Mode: `code`  (default)

Review the diff across perspectives, measure health, report a verdict.

1. **Collect** — `git diff --cached` (staged), `git diff HEAD` (all), or `git diff main...HEAD` (branch).
   List the changed files + what changed. Identify the requested behavior and applicable acceptance
   criteria from the task, spec or user instruction; compare them with the integrated behavior and
   available evidence. Reuse established requirements. Missing evidence is unverified; ambiguous
   requirements are unknown, not permission to invent scope or approve compliance.
2. **Multi-perspective pass** — read each changed file through five lenses:
   | Lens | Asks |
   |---|---|
   | Bug hunter | What crashes? What's unhandled? Force-unwraps, swallowed `try?`, off-by-one? |
   | Security | Hardcoded secrets? Unvalidated input? Auth on protected paths? Internal detail in errors? |
   | Quality | Duplication? File > 400 lines / function > 50 / nesting > 3-4? Magic numbers? Dead/commented code? |
   | Test coverage | New code tested? Error paths covered? Edge cases (empty/nil/max/concurrent)? |
   | Architecture | Fits recorded decisions? Clear responsibilities and interfaces? Complexity contained or spread among callers? |

   For difficult changes or recurring maintenance pain, trace the affected user problem through
   the relevant callers and boundaries. Consult existing decisions and available change history
   to focus on repeatedly troublesome areas; frequent edits alone do not establish a defect.
   When proposing an abstraction change, explain what complexity it hides or removes and what
   callers must then handle. Prefer the smallest change that addresses the demonstrated problem;
   absent a concrete gap, retain the design. Keep this within the existing review scope.
3. **AI-typical smells** (recently-changed files) — happy-path bias (every `if` has an `else`/handling;
   network + file ops have failure paths), verbosity (near-duplicate impls, abstractions used once),
   unguarded `print()` in production paths. Single-use abstractions are candidates for inspection,
   not automatic removal; consider the boundary and caller responsibilities above.
   **Verify `print(`/`try?` in context** — OK inside
   `#if DEBUG` / `#Preview` / `Logger` / CLI output; a flag is only a flag once context confirms it.
4. **Health metrics** (on request or for a "codebase feels bloated" check):
   `find . -name '*.swift' -not -path './.build/*' | xargs wc -l | tail -1` (LOC), file count, top-10
   largest. Thresholds: LOC <10k healthy / >30k review; largest file <300 healthy / >500 review;
   feature interactions `2^n−1−n` (>100 → review boundaries); test coverage >60% healthy / <40% review.
5. **Report** — severity buckets + verdict:
   ```
   Critical (must fix before commit): crash / security / data-loss — `file:line`
   Important (fix soon): missing error handling, untested paths
   Minor (note): style, small refactors    ·    Nitpick: ignore
   Requested behavior: ✅ Met · ⚠️ Gaps found · ❔ Unverified/unknown
   Implementation quality: ✅ Sound · ⚠️ Needs work · ❔ Unverified
   Verdict: ✅ Approved · ⚠️ Needs work · 🚫 Blocked (security)
   ```
   Keep both assessments in this same report, citing evidence or concrete gaps for each. Approve
   only when requested behavior is met and implementation quality is sound; otherwise explain the
   remaining gap or evidence needed. This adds no separate review round or mandatory new tests.
   A security finding is always Critical — **STOP and fix before any commit.** SwiftUI specifics
   (`20_swiftui-gotchas.md`): view bodies < 100 lines, clear state ownership, no heavy compute in body.
   Reference: `35_ai-code-quality.md`.

## Mode: `ship`

Production readiness + baseline features, as an audit — not a 40-question walk.

1. **Load** `30_production-checklist.md` (release prep), `33_app-minimums.md` (baseline: auto-update,
   version visibility, signing, icons, logging, prefs, error/empty/loading states, shortcuts, About,
   menu bar, window state), and `62_final-stretch-triage.md` (the *methodology*: capture-don't-fix).
2. **Audit against them yourself** — inspect code and authorized app evidence, don't quiz the user. Verify that the release
   artifact was produced after the final source fix and test the actual signed/deployed artifact,
   not a same-version Debug build or stale archive, when test effects are authorized; otherwise
   leave artifact acceptance open and supply the finite user-operated batch. Capture every gap; **do not fix mid-pass** (#62
   Rule 1).
3. **Triage into three buckets** using `62_final-stretch-triage.md` Rule 2; judge demonstrated impact,
   relevant risk and agreed requirements, including visual quality/accessibility when required:
   | Bucket | Definition | Default |
   |---|---|---|
   | **1 — Ship-blocker** | core task blocked, crash/data loss, or unmet required release criterion | resolve before ship |
   | **2 — Should-fix** | demonstrated degradation within required acceptance criteria | fix within agreed scope, else defer |
   | **3 — Polish** | optional refinement beyond agreed requirements | defer |
   An inaccessible core control can be a blocker; an unmet required aesthetic outcome is not optional
   polish. Missing acceptance evidence remains blocked/not-run, not a pass or a presumed defect.
4. **Present one table** grouped by bucket + a summary line: "X/Y passed · N ship-blockers · N required
   checks blocked/not-run". Declare ready only when required acceptance and release gates pass.
   If there's no written "done for v1" line yet, propose one (#62 Rule 8) preserving the intended
   outcome and applicable obligations. Defer optional additions once acceptance passes unless scope
   changes. The audit is read-only until the user approves capture.
   Ask one explicit question covering the whole batch: *"Capture these dispositions? Bucket 1 → active
   plan, Bucket 2/3 → `TASKS.md` Backlog tagged v1.1, unconfirmed observations → Inbox."* After approval,
   report what was recorded and restate the active focus.

## Mode: `security`

Run the full checklist in **`63_security-audit.md`** (OWASP / VibeSec: access control / IDOR /
injection / secrets / auth / uploads). That doc is the home; this mode loads and applies it, then
reports findings in the same three-bucket table as `ship` (a real vuln is always bucket 1). For the
always-on security *rules*, see `54_security-rules.md`.

## Mode: `design`

Audit UI against **`42_design-system.md`** (house design system) + the app's own per-app brief
(`DESIGN.md` at the app repo root, §1 of 42_), if present.

1. **Load** `42_design-system.md`; read the app's `DESIGN.md` brief. No brief → that's the first
   finding (the brief is the anti-sameness contract; offer to scaffold it, don't invent its content).
2. **Banned-pattern sweep** (42_ §8) — grep candidates, then **verify in context** (a match is only
   a violation once context confirms): centered big-SF-Symbol empty states, >1 accent-colored
   element per screen, one global radius, top-center segmented nav, system semantic colors for
   chrome, default-weight SF headings, proportional digits in metrics, "Import X to start" heroes.
3. **Token conformance** — inline hex outside `Theme`, off-scale spacing/radii, Theme not
   appearance-aware (must have hand-picked dark + light ramps — 42_ §0).
4. **Shell** — structure (HSplitView, titlebar injection…) is the `shell-check` skill's job; run it
   if the app hasn't been audited recently, don't duplicate its checks here.
5. **Self-critique** — list every place the UI reads as generic/AI-built (file:line), then propose
   the **3 highest-leverage changes** toward the app's brief. Report in the same bucketed table as
   `code`; end with the one question: which of the 3 to apply.

---

## Mode: `conflicts`

Saved notes = the pattern cookbook (`cookbook/` + `PATTERNS-COOKBOOK.md`), `decisions.md`, and
the numbered guides. Find pairs that contradict; **the user decides which note is right.**

1. **Candidates** — run `<master>/scripts/note-conflicts.py` (exit 1 lists tag-overlap pairs;
   `--min-shared 1` widens the net). It is a reading list, not a verdict: shared tags mean
   *same topic*, never *contradicts*. For a specific doubt, use `rg -i '<keyword>'` across
   `PATTERNS-COOKBOOK.md`, `decisions.md` and the numbered guides instead of the pair scan.
2. **Verify in context** — read only the paired files; a pair is only a **Real conflict** once
   context confirms: same subject, incompatible guidance. Same subject + compatible advice is
   **Related**, not a conflict.
3. **Report** — one bucketed table, same shape as `code`:
   - **Real conflict (decide):** same subject, incompatible guidance — quote both sides, `file` each.
   - **Related but compatible:** overlap worth knowing, no contradiction.
   - Skip pairs that are plain noise.
4. **One question, then fix** — ask which note is right for all Real conflicts at once. Only then
   edit: the losing note gets a `> **Superseded by:** <winner>` line at the top, and a `/decide`
   entry records the resolution. Do not merge both notes unasked, and never auto-delete.

## What `/check` does NOT do

- **Interrogate** — no item-by-item "✓?" prompts (the deliberate reversal of old `/review` + `/minimums`).
- **Fix mid-pass** in `ship`/`security` — capture first, triage, then fix (#62).
- **Extract learnings** — that's `/log` §4 (the old `/reflect`→`/compound` handoff now lives there).

Source: `35_ai-code-quality.md`, `30_production-checklist.md`, `33_app-minimums.md`,
`62_final-stretch-triage.md`, `63_security-audit.md`, `42_design-system.md`.
