# Tasks

> **Persistent task tracker.** Root path in the Directions master. Progress syncs to PROJECT_STATE.md.
> Current priority: the revised [Directions efficiency plan](specs/directions-lean-efficiency-plan.md).
> Whole-plan execution authorized October 16; task status/evidence lives in the linked plan.
> Mac Control Coordinator tasks and evidence remain deferred below.

## Backlog
<!-- Ideas and future work. Added by /spec deep, user input, or discovered during development. -->
<!-- Priority: top = highest, bottom = lowest -->

- [x] 2026-12-17 — ~~Decide on the public-repo privacy remediation~~ **Completed same day**: full
  remediation — history rewritten (authors to noreply, blobs scrubbed, settings.local.json purged)
  and force-pushed; personal facts moved to the private vault; `scripts/privacy-scan.sh` guards
  pushes. Remaining user actions: ask GitHub Support to purge cached pre-rewrite views, and run
  `bash scripts/recover-after-history-rewrite.sh` on the M4 Pro if it still holds a clone (the
  M1 Max, where the rewrite happened, is already on the new history). See the
  [ADR](decisions.md) and [audit](sessions/2026-12-17.md#session-2026-12-17-second-thread-note-conflict-check-ramen-review-privacy-audit).
- [ ] 2026-12-17 — Optional [ramen](https://github.com/Dachacho/ramen) trial for cross-CLI sessions: local Go
  front-end for Claude Code, Codex, Gemini and OpenCode with mid-thread agent switching. Complementary to
  Directions but no Mistral Vibe support; assess the daemon's attack surface first — do not enable mobile
  pairing (LAN/Tailscale) before a security pass. No installation selected yet.
- [ ] 2026-12-17 — Run a real `/check conflicts` pass over the 29 cookbook candidate pairs (start with
  #99 netrc deploy vs #180 Keychain credential halves); confirm or clear, then resolve any real conflicts
  with the user deciding which note wins.
- [ ] 2026-12-09 — Optional cookbook extraction: keyboard-layout-aware shortcut labels from MousePlus (`KeyCodeNames.swift`, November 21). Candidate identified; addition not yet selected. See [cookbook review](sessions/2026-12-09.md#cookbook-review-and-extraction).
- [ ] 2026-12-09 — Optional cookbook extraction: SQLite prefix bounds and SQL/Swift normalization parity from SmallDictionary (`DictionaryStore.swift`, December 8). Candidate identified; addition not yet selected. See [cookbook review](sessions/2026-12-09.md#cookbook-review-and-extraction).
- [ ] 2026-12-09 — Optional cookbook extraction: coplanar flat-layer bounce-ray artifacts from Berlin3D (`build_scene.py`, December 7). Candidate identified; addition not yet selected. See [cookbook review](sessions/2026-12-09.md#cookbook-review-and-extraction).

- [ ] 2026-11-12 — Optional [lot-map trial](sessions/2026-11-12.md) during ordinary Claude Code work. Recheck a reviewed revision and host compatibility; compare two sessions for useful visibility, correct background/hook indicators and responsiveness. No installation or trial selected. Preserve Directions hooks/statusline and authoritative records.

- [ ] 2026-11-05 — Consider a [Caret Desktop one-page trial](26_ecosystem.md#caret-desktop--optional-website-trial)
  when a new or early-stage website is actively being developed. User suggested TheaterB in
  `3-Websites` as a possible candidate, but is barely working there currently; wait for a real
  website task rather than restarting it solely for the tool. No project selected or installation
  performed. Assess visual iteration, sync quality, responsive behaviour and source maintainability.

- [ ] Select remaining October 27 research improvements and observe the interview/completion guidance
  in natural use. Review against Directions and retired Oversight is complete; interview and subsequent
  completion-policy cleanup and bounded debugging are implemented in the master with static
  scenario review. Shortcut preference is now explicit in both source templates and shared guidance;
  both tools deployed locally October 28. Selected architecture operating-limit questions and
  selective-use ecosystem advice implemented afterward. Code review now distinguishes requested
  behavior from implementation quality in one report, with focused architecture questions for
  difficult changes and abstraction tradeoffs. Planning now distinguishes end-to-end feature
  outcomes from staged compatibility-preserving refactors. Claude's two later changed commands
  refreshed with verified backups; other commands, globals and settings preserved. Runtime
  adherence and project tools remain pending. Observe natural use in Claude Code and Codex equally
  (user clarification November 12); Codex reads the shared command source directly.
  No workflow/service installation or Oversight revival is approved. Reuse the earlier findings.
  [Research](sessions/2026-10-27.md#gitstar-repository-review),
  [follow-up](sessions/2026-10-27.md#broader-top-100-and-oversight-review),
  [pickup](sessions/2026-11-12.md#resume--equal-tool-use).
  The four confirmed context/testing/cookbook contradictions were reconciled in source October 28;
  [completed record](tasks-archive.md#completed). Runtime adherence remains unverified.
- [ ] 2.2 Implement private IPC and client identity.
- [ ] 2.3 Implement request queue and human decision transitions.
- [ ] 2.4 Implement countdown, deadlines, and liveness.
- [ ] 3.1 Implement typed action admission and target checks.
- [ ] 3.2 Implement the bounded AX worker.
- [ ] 3.3 Implement revoke, drain, and failed-stop handling.
- [ ] 3.4 Verify two-client exclusivity at the executor boundary.
- [ ] 3.5 Implement fresh-build handoff and interrupted-launch recovery.
- [ ] 4.1 Add menu-bar queue and safe request panel.
- [ ] 4.2 Add countdown and running overlay.
- [ ] 4.3 Wire emergency stop and environment loss.
- [ ] 4.4 Verify placement and accessibility.
- [ ] 5.1 Implement CLI request/status/progress/action lifecycle.
- [ ] 5.2 Verify Codex client integration.
- [ ] 5.3 Verify Claude client integration.
- [ ] 5.4 Add shared Directions control procedure and routing.
- [ ] 6.1 Add reproducible app packaging and diagnostics.
- [ ] 6.2 Add opt-in install/update/removal with a temporary-home dry run.
- [ ] 7.1 Run the full acceptance matrix.
- [ ] 7.2 Independent lifecycle and integration review.
- [ ] 7.3 Pilot launch and Directions handoff.
- [ ] Finish host acceptance E1 for the [Directions lean-efficiency plan](specs/directions-lean-efficiency-plan.md).
  Local source tasks are implemented; status/evidence and open acceptance criteria belong to that
  plan. Codex matrix complete with open findings. User deferred ten Claude workflow retries and
  twenty assays after quota exhaustion; no automatic resume at reset. Local corrective guidance
  and computed receipts are in [the follow-up](verification/lean/codex-followup.md). Corrected host
  behavior is unobserved; [local runner validation](verification/lean/pilot/validation.md) passes.
  Pilot/registry work is parked following the October 17 clarification to focus on local cleanup.
  Transport validation still precedes any future pilot. Current Codex/Claude entries are 882/1,062
  bytes below baseline; acceptance summaries distinguish committed local changes from historical
  replay. [Saved-read attribution](verification/lean/read-attribution-2026-10-17/README.md) is complete:
  status growth comes from required instructions; execution has some unchanged procedure/log
  rereads. [Conditional status factoring](verification/lean/status-factoring.md) is committed and
  locally validated; [execution/log reuse guidance](verification/lean/execution-read-reuse.md)
  is also committed and reviewed. Next: review E1 evidence gaps and byte tradeoffs before acceptance work.
  User accepted the presented standalone/arrival/reuse-guidance size increases and authorized
  [local rollout](verification/lean/rollout-2026-10-17/README.md): both tools refreshed, 110 consumer
  roots routed to master. E1, runtime regressions and unlisted tradeoffs remain open; no host batch.

## Inbox

- [ ] 2026-11-13 — Adopt **interactive artifact mockups** as a design-exploration step in other
  projects (user: "we should do that more often"). Proven in QuickStatsPanel's ring-gauge
  discussion: two parallel agents (web precedents/perception research + a codebase inventory of
  the real data fields) fed a single-file HTML/SVG mockup with simulated live values and the actual
  setting candidates as controls (size, overlay, colour mode, opacity, scale, scenario states),
  published as a private claude.ai Artifact; the owner judged options by toggling instead of
  reading prose. One headless-Chrome screenshot before publishing caught a real rendering bug.
  Evidence: QuickStatsPanel `output/ring-gauges/ring-gauges.html`,
  [artifact](https://claude.ai/artifact/WNNwTzTsSQDTR63E8YUj9g), QSP `docs/sessions/2026-11-13.md`.
  Decide where it belongs (likely `36_ui-changes-protocol.md` "propose" step, `/spec` design
  questions, or a cookbook pattern); no guidance changed yet.
- [ ] 2026-10-27 — Continue selection after the interview and recent-log scan, using the
  [instruction review](sessions/2026-10-27.md#reddit-instruction-review) and
  [connections review](sessions/2026-10-27.md#reddit-connections-review): test integrity,
  current-vs-intended behavior, lesson promotion, flexible batching, cross-project recall,
  diagnostics-first debugging, and optional capture/client access. User prioritizes testing burden
  in Penumbra/Aloft and the missed spelled-out-shortcuts preference. Reconcile existing accepted
  evidence into finite batches and expose the established preference to both tools; selection of
  remaining changes is pending. Shortcut preference source guidance implemented October 28;
  graceful fresh-build handoff was approved and deployed earlier.
  Both tools refreshed locally after approval October 28; runtime adherence remains unverified.
  Follow the [current handoff](sessions/2026-10-28.md#resume--codex-primary);
  retain MCP-context and untrusted-content observations for triage.
- [ ] 2026-10-16 — Investigate one Claude E1 `status full` response that read master decisions
  when fixture decisions were absent. Codex reported “Not found” correctly; preserve the isolated
  observation before changing guidance. Evidence: `claude-final-S15-root-v2-r1` in
  [host acceptance](verification/lean/host-acceptance.md).

## Retained maintenance evidence

Session-index acceptance is complete under LE02/LE13, with 16 preservation/diagnostic fixtures.
  [F01 / AC01](specs/directions-lean-efficiency.md) links the acceptance contract.
  September 17: indexed the February 18 installation variant; integrated the September 8
  intervention handoff and September 9 M1 Max completion into their canonical daily logs.
  Original conflict bytes are retained under `sessions/reconciled-conflicts/` with provenance links.
  Prior unindexed-log reconciliation is complete. Cross-Mac missing files must still be
  distinguished from index drift. Outside the 25-task feature plan.

## Active plan

[Lean-efficiency tasks and evidence](specs/directions-lean-efficiency-plan.md) own completion,
dependencies and acceptance. The four former sprint mirrors were created during this planning
session and are preserved in its frozen baseline; their status now comes from the selected plan.
The unrelated historical Mac-control records below are retained without migration.

## Deferred Mac-control tasks

The two tasks below are retained outside the current sprint. Their historical next-action wording
does not select restart or recovery work; the October 16 deferral remains current.

- [ ] 1.3 Prove bounded input and stop in a disposable target —
  September 10: prepared kernel capture and separate-process reload now passed once; marker
  unchanged. Preserve the successful transaction and all previous evidence. Retained later-boot
  CLI/caller independently reviewed, persistent library staged; arrange same-Mac restart next.
  No initialization, activation or foreground proof; Gate A remains open.
  Latest [shared-root and kernel integration](verification/mac-control/shared-root-and-kernel-integration.md)
  passed independent review: 456 broad passes/one skip; 20 final C/parser/helper passes.
  One native read-only observation passed in 337.630 ms, marker unchanged. Shared-root
  prerequisite resolved; fresh acquisition caller prepared and inspected, native storage
  scope pending. Preserve all five transactions and three consumed journals; Gate A open.
  Current [kernel-inventory review/prototype](verification/mac-control/kernel-inventory-review.md)
  passed 19 focused tests and independent review; it stays isolated because shared runtime-root
  selection must be enforced before integration.
  Directory-helper fallback can split the lock namespace; reproduced with private locks and
  mocked directory selection. Next trusted existing root contract, preserving the unresolved
  marker and all five failed transactions. No live probe replacement; task/Gate A remain open.
  Latest [inventory disappearance contract](verification/mac-control/inventory-contract-review.md)
  implemented/reviewed: 406 broad passes/one skip, 29 final focused passes. Native probe passed;
  fresh capture failed at observation 3/final/inventoryAfterFirstScanChanged after retention.
  Preserve five transactions, no reload/retry. Next bounded inventory-change contract review;
  task 1.3/Gate A still incomplete.
  Latest [identity-read review](verification/mac-control/identity-read-review.md): fixed native
  failure categories, 397 tests passed/one skip, independent review passed. Single diagnostic
  failed with ESRCH during first identity scan; marker unchanged, no capture/retry. Next review
  all-process inventory stability/completeness; task 1.3 and Gate A remain incomplete.
  Latest [authorized capture failed](verification/mac-control/fresh-caller-review.md#authorized-native-outcome)
  at observation 3/final/processIdentityFirstScanRead after retention. No reload/retry; all four
  failed transactions preserved. Next review native identity-read handling offline; Gate A open.
  [Fresh caller prepared/reviewed](verification/mac-control/fresh-caller-review.md): location
  inspection, 23 focused tests and independent review passed. Next agree exact native capture/reload
  scope; no capture performed, task 1.3 and Gate A remain incomplete.
  [Final-observation offline fixes](verification/mac-control/final-observation-review.md) complete:
  precise identity/observation diagnostics, append-only wrapper outcomes and late-failure tests.
  386 full-suite passes/one skip; independent review passed. No native retry or Gate A closure.
  Next prepare/review fresh caller configuration before separately scoped native work.
  [September 10 inventory review](verification/mac-control/inventory-boundary-review.md) refines
  query/malformed/process-change diagnostics; full suite 369 passed/one skip, 34 final focused
  passes. One native observation passed with unchanged marker; authorized acquisition then failed
  at final `processIdentity` observation after baseline retention. No reload/retry; review the
  late failure next. Preserve all three failed transactions and Gate A.
  [Fresh acquisition/reload caller](verification/mac-control/prospective-acquisition.md) is implemented
  and privately tested; [native attempt failed](verification/mac-control/prospective-acquisition-live.md)
  before baseline retention. [Safe diagnostics now implemented](verification/mac-control/context-probe-diagnostics.md);
  fresh attempt failed at inventory boundary. Review that boundary next; preserve both transactions.
  Historical report classified acquired-now failed/unknown,
  never original crash-authenticated evidence. Marker/recovery and Gate A remain unresolved.
  [Native storage/provenance check](verification/mac-control/storage-and-provenance-review.md) passed
  disposable provision/reload. Original whole-report pins not found; prospective acquisition and
  retention review is next, preserving the historical failed/unknown outcome and unresolved marker.
  [Runnable native preflight](verification/mac-control/native-preflight.md) provides disposable
  provision/reload and read-only legacy inspection; 13 focused tests pass. Establish original
  external pins/provenance and review local storage locations before native use. Gate A stays open.
  [Persistent slot/anchor provisioning](verification/mac-control/persistent-witness-provisioning.md)
  passes 10 new tests; deployment-location validation and read-only native preflight next.
  [Native caller/witness retention](verification/mac-control/native-caller-retention.md) implemented
  with 12 new offline tests; persistent provisioning and external trust-anchor retention next.
  Stop, disconnect and heartbeat-loss
  input drains passed; [live loss timing passed](verification/mac-control/loss-timing-live.md)
  after 32 offline tests. [Escape/key intervention passed](verification/mac-control/intervention-live.md)
  at 8.233833/1.490500 ms; window ended. [Independent focus-loss fixture prepared](verification/mac-control/prepared-focus-window.md)
  September 9; [live startup failed before input](verification/mac-control/focus-loss-startup.md).
  Singleton fix confirmed on [retry](verification/mac-control/focus-loss-retry.md); marker reconciled.
  Final [focus-loss retest passed](verification/mac-control/focus-loss-live.md) after shutdown fix:
  11.248584 ms detection, 0.04275 ms drain, all processes exited0; marker clean.
  [Offline recovery preparation](verification/mac-control/recovery-preparation.md): 49 tests passed;
  [independent subprocess observer now passed](verification/mac-control/recovery-observer.md), 57 tests.
  [Native worker-crash case prepared](verification/mac-control/prepared-worker-crash-window.md): 61 tests;
  [One approved native run completed](verification/mac-control/worker-crash-live.md): 1.794583 ms loss
  detection upper bound, 12 matching events and target fence; all processes exited. Marker unresolved.
  [Reconciliation review complete](verification/mac-control/worker-crash-reconciliation.md): missing
  post-state-update checkpoint and run-bound durable record. [Record model implemented offline](verification/mac-control/recovery-record.md);
  [Checkpoint transport and separate writer added](verification/mac-control/checkpoint-storage.md), 89 tests passed.
  [Identity and durable admission integrated](verification/mac-control/recovery-admission.md).
  [Read-only verifier implemented offline](verification/mac-control/recovery-verifier.md).
  [Snapshot/evidence adapter implemented offline](verification/mac-control/recovery-adapter.md).
  [Darwin context/inventory probe implemented offline](verification/mac-control/recovery-context.md),
  with 15 tests. [Native wire/ack adapter](verification/mac-control/recovery-native.md) adds 12 tests.
  [Single-reader supervisor integration](verification/mac-control/recovery-supervisor.md) connects
  acknowledgements, fault gating and EOF/waits. [Held-lock reconciliation](verification/mac-control/recovery-reconciliation.md)
  now checks retained evidence after teardown with bounded setup/writer and context waits.
  [Native inventory visibility passed](verification/mac-control/native-context-live.md) outside sandbox;
  legacy marker/boot baseline retained unchanged. [Fenced bootstrap initialization](verification/mac-control/legacy-bootstrap-implementation.md)
  now has offline provenance/continuity and process-death tests; launcher rejects its retained artifacts.
  [Activation contract/native handoff reviewed](verification/mac-control/legacy-activation-preparation.md);
  v2 audit binds post-clean marker metadata and rejects six tested rewrite boundaries.
  [Completion seal/read-only preflight](verification/mac-control/legacy-completion-seal.md) now implemented
  offline, including external persistence and process-death checks.
  [Activation/one-shot admission](verification/mac-control/legacy-activation.md) now reaches the actual
  supervisor entry, with explicit checkpoint reconciliation and crash/replay tests. Next native
  caller/independent pin retention; boot freshness and native recovery remain unverified.
  Keep the marker unresolved and Gate A open.
  Broader intervention, clipboard and recovery evidence remain pending.
- [ ] 2.1 Scaffold the isolated Swift package and test harness — depends on Gate A.

---

## Inbox
<!-- Untriaged ideas and observations. For a possible bug, include date + evidence/repro status. -->
<!-- Promote confirmed actionable work to Backlog; dismiss observations that do not recur. -->

<!-- No untriaged observations. Compatibility questions are explicit gates in the plan. -->

---

## Progress Calculation

Selected-plan progress = completed tasks / tasks in that plan, with external gates reported separately.
Backlog, Inbox, unrelated plans and `tasks-archive.md` history never enter that denominator.
The preserved Mac-control records remain legacy evidence until separately scoped reconciliation.

## Workflow Integration

| Command | Action |
|---------|--------|
| `/spec deep` | Adds tasks to Backlog |
| `/make-plan` | Creates selected plan and Active plan link |
| `/execute` | Records validated task status/evidence in selected plan |
| `/log` | Saves current handoff/state; archives only fully accepted plans with evidence |
| `/status` | Derives selected-plan counts and reports open gates separately |
| Any active workflow | Captures non-blocking issues in Backlog and unconfirmed observations in Inbox |

---
*Location: root `TASKS.md` in this master; `docs/TASKS.md` in consumer projects.*
