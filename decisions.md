# Decisions Log

This file tracks the WHY behind technical and design decisions.

---

## Template

### [Date] - [Decision Title]
**Context:** [What situation prompted this decision?]
**Options Considered:**
1. [Option A] - [pros/cons]
2. [Option B] - [pros/cons]

**Decision:** [What we chose]
**Rationale:** [Why we chose it]
**Consequences:** [What this means going forward]

---

## Decisions

### 2026-11-21 - Authorize interactive testing inside the Atlas helper

**Context:** The no-desktop-control rule exists because up to ~10 parallel sessions would
otherwise collide with each other and with the user. Atlas 0.1.3 (InsaneArts, MIT) provides a
hidden second macOS login (AppAtlas) with its own screen, pointer, focus and clipboard, and its
Claude Code/Codex plugin teaches every session to use it.

**Decision:** The user chose “after UI changes”: sessions may use Atlas on their own after
changing something visible in a Mac app, and whenever asked, inside the helper only.

**Rationale:** Automates visual verification without touching the user's desktop; the shared
helper serializes input.

**Consequences:** The user's desktop rules and the fresh-build handoff are unchanged.
App-hosted `xcodebuild test`, lock/switch/logout, `--allow-disrupt`, `ATLAS_ACTOR`, credentials
and permission prompts stay excluded. `~/ProgrammingProjects` is owner-only so the helper cannot
read projects. Watch for collisions on the one shared helper screen. Details: `34_testing.md`
(Atlas helper).

### 2026-10-27 - Authorize graceful fresh-build handoff

**Context:** Reviewing Penumbra and Aloft logs confirmed repeated testing burden and an extra
approval round when an existing app prevented launching a fresh build. The October 18 standing
permission covered launch but explicitly excluded quitting an existing instance.

**Decision:** The user answered **“yes”** to: “should standing permission include gracefully
quitting only the target app, launching its successful fresh build, and verifying the running
version—stopping if the app is busy, refuses to quit, or asks about unsaved work?” Apply this
standing scope across both tools when handing off an authorized successful runnable build for
user testing. Identify the exact target, confirm graceful exit before replacement, and verify
the running executable path and version against the fresh artifact; do not ask again within scope.

**Rationale:** Remove repeated permission exchanges from routine rebuild handoffs while protecting
active work and preserving the user's limits on other desktop control.

**Consequences:** Stop on active work, a quit refusal/timeout or save prompt; no force quit or
prompt dismissal. No failed/intermediate test builds, app-hosted testing, installation, unrelated
app control, simulated input, window/Space manipulation, clipboard or live-profile changes are
authorized by this decision. Newer no-control/keep-running instructions prevail. The shared
[handoff procedure](reference/log/app-handoff.md) owns details. This does not resume Mac-control
recovery or host acceptance. Shortcut-preference routing and testing/diagnostics improvements
remain proposed; the answer approves the handoff policy only.

### 2026-10-17 - Deploy locally and migrate consumer instruction routing

**Context:** User accepted the presented instruction-size tradeoffs, asked whether existing
projects inherit updates, then explicitly requested “deploy and migrate then.” The local master
has completed source changes but still-open host acceptance. Consumer discovery found dirty
trees, missing local Git metadata and legacy universal guide copies.

**Alternatives:** wait for E1 before any installation; rewrite/delete all inherited documentation;
or deploy the requested local source and migrate routing while preserving consumer content.

**Decision:** Perform the explicitly requested rollout on this Mac for both tools. Add missing
tool entry points, append canonical-master routing to existing instructions, and replace only
the byte-identical generic placeholder agent files. Retain verified original backups and all
legacy guide/state/history bytes; preserve project-specific constraints and current user limits.

**Rationale:** Shared-master routing gives existing projects current procedures without unsafe
deletion of unique guide additions, unrelated dirty changes or unverified task-state reconciliation.
Deployment is an explicit user choice while acceptance remains incomplete, not evidence that it passed.

**Consequences:** [Rollout evidence](verification/lean/rollout-2026-10-17/README.md) records both local
deployments, 110 consumer roots and 261 instruction changes. New tool sessions are required to
reload installation state. Existing copies remain historical references; no physical copy cleanup
or legacy state-schema reconciliation is claimed. No other-Mac deployment, provider batch,
desktop control, commit or push follows. E1, runtime regressions and the deferred Claude rows remain open.

### 2026-10-17 - Accept the reviewed instruction-size increases

**Context:** Local lean-efficiency work is complete, with smaller combined global/project entries
but larger standalone entries and some conditional procedures. Corrected-host effects remain unobserved.

**Decision:** User explicitly accepts the presented source-size tradeoffs: standalone Codex +558
bytes and Claude +1,483 bytes; arrival load set +1,909 bytes; execution/log reuse guidance +989
bytes. Retain the documented discovery, preservation and reuse safeguards.

**Consequences:** These specific source-size increases no longer need a user decision. This is
not acceptance of historical runtime regressions, a guarantee of instruction adherence, E1
completion, or authorization to deploy, migrate consumers or resume parked host testing.
Other unlisted size changes are not implicitly accepted. New sessions use installed global
instructions plus project instructions; Codex's Directions skill reads the live master, whereas
Claude's installed command copies require refreshing. Legacy conflicting project guidance needs
targeted review, not automatic rewriting. E1 and the thirty deferred Claude observations remain open.

### 2026-10-17 - Admit pilot hosts only under an exact broker registry

**Context:** The isolated Codex 0.163.0 rejection probe advertised native helpers and Code Mode
wrappers while its broker tools were behind disabled Code Mode. Registration and feature flags
alone did not establish a usable confined tool surface for the proposed read-only pilot.

**Options:** accept advertised but disabled helpers; account for arbitrary native/wrapper paths;
or require four direct broker functions and reject every other path.

**Decision:** Adopt [directions-broker-only-v1](verification/lean/pilot/host-policy.md), the exact
direct registry with matching schemas and no equivalent-accounting exception. Admission also
requires independent dispatch, isolation, accounting, manifest and failure/teardown evidence.

**Rationale:** Four typed callbacks have a finite boundary the broker can inspect. Empty discovery,
prompt compliance and a filesystem sandbox do not prove that host-internal alternatives are absent.
Changing policy to fit an observed wrapper would conceal the missing confinement evidence.

**Consequences:** No live host configuration is admitted today. The existing probe is rejected,
and the strengthened diagnostic checks advertisement only. E1 stays open. Find a supported registry
control before adapter integration; an alternate host/authentication design or wider tool contract
requires separate review. No provider request, pilot or deployment follows from this decision.

### 2026-10-16 - Lean workflow authority and proportionality contracts (LE06)

**Context:** The approved efficiency plan needs one task-state authority and consistent lifecycle
rules without migrating live consumers or discarding old evidence.
**Options:** keep mirrored checkboxes; derive state from the selected plan; automate a new database.
**Decision:** The selected plan owns task IDs, status, prerequisites, gates and evidence. TASKS owns
backlog/inbox and links to active work. PROJECT_STATE owns the selected-plan pointer and points to
one current handoff. A session log's earlier Resume blocks remain historical after a newer pointer.
No-plan work remains in TASKS; ambiguous multiple plans require selection, not guessed aggregation.
Migration preserves original copies, reports conflicting evidence, resumes idempotently and never
promotes an unchecked/manual gate from a stale mirror. New plans use this contract; legacy consumers
use explicit reconciliation before their mirrors are retired.

Coherent validated commits may cover related tasks, with task-to-commit evidence. Tasks are bounded
by independently verifiable outcomes, not an arbitrary duration. Preserve existing fresh-context
delegation for independent work: no new bypass exception is adopted. Coupled work stays serial.
Risk-based review reruns follow concrete changes/findings; no fixed number of passes. Documentation
repositories retain their existing direct-commit exception. Before substantial workflow work,
establish one concrete user journey; spikes name an observable result, agreed limit and stop/replan
condition. A new subsystem requires a scoped decision, not silent expansion.

Collision detection is relevant at arrival, before checkout/branch/worktree mutations and known
concurrency, not ordinary read-only status. Preserve the existing SessionStart guard and report
Codex detector limitations honestly. Verify repository identity before remote-state claims.
**Rationale:** These choices implement the approved plan's defaults using existing Markdown records,
with explicit examples in `verification/lean/policy-and-migration.md`.
**Limits:** No measured dispatch speedup, AC08 efficiency claim, live migration, deployment or
Mac-control acceptance follows. Host observations remain E1; workflow edits follow in LE10–LE12.

### 2026-09-10 - Pin the existing spike runtime root independently of temporary-directory lookup

**Context:** A private-lock counterexample showed that successful Darwin temporary-directory
lookup can select different roots for cooperating launchers, defeating cross-session exclusion.
The historical unresolved marker must remain authoritative; creating another namespace bypasses it.

**Options Considered:**
1. Keep discovery authoritative — preserves the demonstrated split-lock possibility.
2. Add a machine-local registry/provisioning subsystem — introduces a new bootstrap trust boundary.
3. Share the canonical source pin already used by native capture callers — narrow, explicit host scope.

**Decision:** Use one shared source pin, require lookup agreement and open only the existing
directory/marker without creation. Native entry points validate the same pin. Opt-in kernel inventory
uses an explicitly hashed compiled artifact under that shared exclusion.
**Rationale:** This fixes the reproduced prerequisite using the existing configured namespace and
descriptor validation, without moving or recreating historical recovery state.
**Consequences:** Other Macs and missing runtime state fail closed; future provisioning or pin
changes need their own reviewed contract. Fixed worker names/UID, cooperative launchers and retained
namespace continuity remain assumptions. Native observation passed, but recovery and Gate A remain
incomplete. [Implementation, review and native evidence](verification/mac-control/shared-root-and-kernel-integration.md).

### 2026-09-09 - Bind acquired-now history to a freshly retained prospective baseline

**Context:** Original acquisition records contain marker and raw-trace hashes, but no independently
retained digest for either complete historical report. The prepared preflight cannot authenticate
those reports by calculating hashes now and describing them as original pins.

**Options Considered:**
1. Treat a new hash as original authority — misstates acquisition history.
2. Continue searching indefinitely or build another generic storage format — no concrete delivery gain.
3. Acquire a fresh marker/boot baseline and bind an explicitly acquired-now copy of historical evidence.

**Decision:** Implement option 3 with existing baseline/provisioning/retention APIs. Preserve exact
historical bytes separately, classify them as acquired-now failed/unknown archival context, and bind
their hash/size inside the new baseline's authenticated canonical provenance. The new original writer
retains that baseline in an independently configured slot before any later restart use.

**Rationale:** The new acquisition establishes an honest prospective observation without inventing
the old crash's identity or changing existing storage schemas. Fresh-process reload validates the
binding through the original slot identities, not a self-supplied report hash.

**Consequences:** Native capture remains pending. A later boot and unchanged original namespace are
still required; reload alone grants no input or recovery authority. Historical outcomes remain failed/
unknown. Partial artifacts are preserved; no repair or automatic retry. Private tests and independent
review passed. See [procedure and validation](verification/mac-control/prospective-acquisition.md).

### 2026-09-09 - Preserve witness identities in a separate configured local anchor

**Context:** The activation caller could retain original evidence bytes and provenance, but a fresh
process still needed an independently trusted identity for its storage directory. Deriving that
identity from discovered evidence at restart would lose the original acquisition boundary.

**Options Considered:**
1. Keep identity pins only in memory — cannot support caller restart.
2. Trust identities/hashes supplied by arbitrary surviving reports — circular authentication.
3. Store original slot identities in a separate explicitly configured local anchor during provisioning.

**Decision:** Implement option 3 under the existing trusted-caller/cooperating same-UID model.
Provision fixed private slots once, durably retain their original identities before evidence
collection, and require the configured evidence and anchor roots explicitly during reload.

**Rationale:** A separate configuration namespace preserves the original identities across process
death without reconstructing trust from later evidence. Permanent provisioning fences and exclusive
publication retain failures; complete publication can establish durability anew on explicit reload.

**Consequences:** The installer-selected anchor and original writer remain the root of trust; hostile
same-UID modification is outside this model. Missing or replaced state is not repaired. Offline
tests and independent review passed; persistent deployment-location validation remains pending.
This does not authorize native bootstrap, input, replay or a change to Gate A. See
[implementation and validation](verification/mac-control/persistent-witness-provisioning.md).

### 2026-09-09 - Require independently retained activation evidence and permanent one-shot consumption

**Context:** A clean initialization marker and published activation receipt can survive a crash
before the writer finishes its directory flush. Removing fences or hashing surviving files would
erase the distinction between completed activation and interrupted publication. Later normal
cleanup to clean could also make a reusable receipt admit another run.

**Options Considered:**
1. Treat receipt presence as completion and remove startup fences — simple, but cannot establish
   durability or prevent replay after cleanup.
2. Refuse every interrupted publication permanently — conservative, but discards independently
   acquired evidence even when exact continuity can be verified.
3. Retain completion evidence externally, permit explicit reconciliation only from an original
   post-publication checkpoint, and consume activation permanently before identified admission.

**Decision:** Choose option 3. Completion sealing happens during fresh initialization under the
original lock. Activation may deliver an independently retained checkpoint after its last namespace
mutation. Explicit reconciliation requires that exact pinned checkpoint, validates fresh context and
unchanged files, and establishes durability anew. Admission permanently writes consumption, flushes
the directory and the identified unresolved marker through the existing inode before returning ownership.

**Rationale:** Post-publication evidence binds the directory metadata a pre-publication stamp cannot
predict. Independently acquired pins distinguish retained observations from self-authenticating
reports. Permanent consumption prevents receipt replay even after cleanup restores clean.

**Consequences:** Ordinary startup rejects all initialization/activation artifacts; the CLI never
loads authority automatically. Missing checkpoints or changed evidence stay blocked. Native caller,
durable pin retention and live validation remain pending; no foreground grant or historical success
is inferred. See [implementation and verification](verification/mac-control/legacy-activation.md).

### 2026-09-09 - Keep legacy bootstrap initialization fenced until separate activation verification

**Context:** The historical worker-crash marker is plain `unresolved`, without a run-bound ledger
or post-state checkpoint. Native inventory now works outside the shell sandbox, but an empty
current inventory cannot settle that old event uncertainty. A prospective locked boot/marker
baseline can support a subsequently verified boot transition; it cannot retrofit historical identity.

**Options Considered:**
1. Relax the existing recovery verifier for the legacy report — would treat incomplete historical
   evidence as authority and weaken the run-bound recovery contract.
2. Initialize a clean marker and immediately remove bootstrap artifacts — requires crash-safe
   activation and durable cleanup to be proven in the same transaction.
3. Separate initialization from activation, retaining a durable fence and complete audit — keeps
   partial writes and successful preparation unambiguously blocked at the launch gate.

**Decision:** Use option 3 for the isolated spike. Initialization requires independently pinned
baseline/history provenance, fresh different-boot context, complete empty inventory and unchanged
namespace/marker identity under the original lock. Preserve the fence and all audit artifacts after
success; the launcher rejects every bootstrap artifact before interpreting marker bytes.

**Rationale:** A digest authenticates nothing when computed from the same untrusted report at load
time. Similarly, a clean marker is insufficient when evidence publication or activation may still
be incomplete. Retained ownership, evidence checks and an explicit fence make these boundaries
testable without introducing another implicit recovery path.

**Consequences:** `initializedFenced` never permits launch or establishes native recovery. Activation
needs its own reviewed durable commit point and launcher validation. Historical evidence remains
failed/unknown; no old input or capability is replayed. Offline tests cover process death, integrity
changes and failed writes; actual boot freshness and native bootstrap remain unverified. See
[implementation and validation](verification/mac-control/legacy-bootstrap-implementation.md).

### 2026-09-09 - Require explicit crash recovery checkpoints and run-bound durable evidence

**Context:** The disposable worker-crash case retained twelve matching events, detected worker EOF
within 1.795 ms and closed the target normally. It lacked worker closure. Source review showed that
the final key-up posting acknowledgement precedes the worker's held-state update; the plain runtime
marker also lacks identity linking its uncertainty to a specific run. Buffered trace persistence
after teardown cannot satisfy the protocol's pre-dispatch recovery ledger requirement.

**Options Considered:**
1. Clear the marker from balanced receipts and process absence — convenient, but lacks explicit
   state/identity proof and cannot survive a missing trace or unrelated later run.
2. Require only a normal stop acknowledgement — preserves current behavior but leaves no recovery
   route for a worker that has already died.
3. Retain the current marker and develop an independently verifiable checkpoint plus durable
   run-bound record — additional spike work, aligned with the existing recovery protocol.

**Decision:** Choose option 3. Implement record parsing/transitions offline first, then a checkpoint
after the worker's held-state update and persistence that blocks new admission without blocking
Stop/watchdogs. Current evidence remains detection evidence, not retrospective recovery authority.

**Rationale:** Recovery must account for both process identity and every uncertain event boundary.
An explicit checkpoint can support a replacement proof for a dead worker; matching receipts and
process death alone do not establish the full contract.

**Consequences:** Keep the existing unresolved marker and task1.3/GateA open. Reject legacy/corrupt
records and stale checkpoints; never replay old input. Native delivery/cleanup proof and future
foreground approval are still required. See [review and acceptance cases](verification/mac-control/worker-crash-reconciliation.md).

> Earlier ADRs also live in [`decisions-archive.md`](decisions-archive.md), with summaries in the
> Condensed Log further down this file.

### 2026-09-06 - Separate loss-timing evidence from control authority and drain success

**Context:** The disposable Mac-control client stopped successfully on EOF and missing heartbeats,
but its trace recorded only detection/receipt timing. Heartbeat age at detection exceeded 3000 ms
slightly; actual suppression began later than the last heartbeat. A drain-only verdict could neither
establish nor refute the specified loss-to-detection bound. It also preceded target teardown.

**Options Considered:**
1. Treat heartbeat age or a generic drain result as the entire case verdict — simple, but conflates
   different intervals and can conceal a missed deadline or incomplete teardown.
2. Send a timestamped fault announcement through the control channel — convenient correlation, but
   adds traffic around the fault and risks changing the behavior being measured.
3. Record client operation brackets locally, combine with supervisor timestamps after teardown —
   preserves the existing fault path and makes uncertainty explicit, at the cost of a second artifact.

**Decision:** Use option 3 in the standalone spike. Share the continuous boot clock for evidence;
client timestamps never authorize input or refresh liveness. Compare the conservative injection-start
to detection upper bound against three seconds with integer nanoseconds and no tolerance. Report
heartbeat age and threshold overshoot separately. Final case success also requires measured drain,
the intended stop reason, supervisor exit, successful reported teardown and saved evidence.

**Rationale:** This tests the interval the requirement names without silently relaxing it. Recording
before/after brackets handles non-atomic pipe closure honestly; final evaluation catches errors that
appear after the earlier drain result.

**Consequences:** Preserve both client and supervisor artifacts. Crash before client persistence
leaves missing evidence, not a pass or recovery proof. A polling timer does not establish zero
overshoot. The updated implementation passed offline tests but still needs a new live window;
task 1.3, AC12 and Gate A remain open. See [verification](verification/mac-control/loss-instrumentation.md).

### 2026-09-05 - Plan a local Mac-control coordinator with enforcement in the input executor

**Status:** Proposed architecture for the reviewed feature plan; no runtime implementation or
provider compatibility approved as complete.

**Context:** Concurrent coding sessions across projects interrupt the user's typing when they
activate apps or send input. The requested interface includes session identity, Yes/No/Wait,
a five-second countdown, remaining time, and test steps. Directions documents an AppProbe overlay,
but AppProbe is absent at its local documented path and existing harnesses have no shared owner.

**Options Considered:**
1. **swiftDialog plus scripts:** useful existing buttons/timers, but still needs a broker and
   reliable cancellation of input workers; another process separates UI from control state.
2. **Native AppKit helper and shared CLI:** one queue/approval owner, clear lifecycle and native
   nonactivating panels; requires a small maintained companion and verified tool adapters.
3. **Provider controls or hooks alone:** existing approval/stop mechanisms help, but their coverage,
   error behavior, and lock lifecycle do not establish the required cross-provider timed grants.

**Planning decision:** use option 2 as the v1 design, gated by a standalone compatibility/stop
spike. Put ownership and deadline checks at typed action dispatch. Treat hooks as supplementary
routing/denial, not as permission to run an unchecked script. Keep the spec in Review until execution.

**Rationale:** A visible timer is useful only if the actual input path respects it. A native helper
can bind human approval, progress, and stop state to one local coordinator. Staged compatibility
checks expose unsupported backends before a polished overlay creates a false sense of protection.

**Consequences:** only cooperating, verified executors are protected; arbitrary same-user automation
is outside the guarantee. No automatic approval, renewal, or resume. Stop/expiry closes admission,
and another owner cannot start until managed input is quiescent. Fresh-build launch authorization
persists, but a stopped handoff after quit leaves freshLaunchPending rather than launching anyway.
State is per-Mac and outside synced projects. The first deliverable is evidence for a usable bounded
input path, not deployment. See the [spec](specs/mac-control-coordinator.md),
[plan](IMPLEMENTATION_PLAN.md), and [primary-source research](specs/mac-control-research.md).

**2026-09-05 execution refinement — protocol revision 1:** The user identified occasional UI-test
interruptions across projects and supplied a Conjoyn shell/AppleScript example. The accompanying
temporary Swift inspector only reads AX/window metadata. This makes the boundary action-specific:
verified noninterfering inspection remains background work; focus/input requires a controlled path.

**Protocol alternatives and decision:** A check-then-run script and a reusable session-labelled
permission cannot prevent retries or an in-flight worker from outliving Stop. Freeze a finite typed
manifest, bind ownership to a live connection incarnation, and validate the current grant before
each dispatch and cached execute reply. Keep envelope/request/step replay records separate from
authority; terminal payloads become keyed fingerprints rather than retained text.

**Recovery rationale and consequences:** A new socket or exited worker alone cannot prove queued
input has drained. Use a private crash-surviving supervision ledger, stop-epoch acknowledgements
with step dispositions, and verified bootstrap/recovery evidence before releasing the slot. Unknown
step outcomes remain non-retryable. These requirements came from independent contract review and
are frozen for the spike, not claimed as demonstrated OS behavior. Task 1.3 must prove they are
implementable on the first Mac before production expansion. See [the protocol](tools/mac-control/Protocol.md)
and [review resolutions](verification/mac-control/protocol.md).

**2026-09-05 spike refinement — separate drain from functional success:** The first native input
run delivered and accounted for every event, but a broken disposable text view inserted nothing.
Treating any failed assertion as unresolved input would block a safe retry indefinitely; treating
event receipt as functional success would hide the actual defect. Record those outcomes separately:
`drainVerified` needs matching posts/target receipts and origins, closed admission, empty held keys
and owned-worker exit; the text experiment additionally needs correct sample-prefix/count evidence.
Unknown delivery still blocks retries. An old conservative marker may be reconciled only against
its complete preserved trace and child-exit evidence, under exclusive ownership with no intervening
run. This is not general crash/bootstrap recovery. The corrected first case passed, but broader
Gate A and provider compatibility remain unproven. See [measured evidence](verification/mac-control/stop-spike.md).

### 2026-08-30 - Codex uses a thin adapter over the live Claude Directions commands

**Context:** Directions already has a mature Claude Code command library under `commands/`, and the
same session/state discipline is wanted while evaluating Codex. Translating every command into a
second Codex-owned copy would make fixes to `/log`, `/status`, and related workflows drift between
tools. Codex also reserves some slash commands, including `/status`.

**Options Considered:**
1. **Copy and translate every command for Codex** — direct per-command invocation, but two large
   instruction sets to reconcile after every Directions change.
2. **Use a thin Codex skill that routes to the live command files** — one small compatibility layer;
   Codex reads the selected shared command before acting.
3. **Rely on ad-hoc prompts in Codex** — no setup cost, but session logging and state updates lose
   the deterministic Directions contract.

**Decision:** Option 2. Version `codex/skills/directions/` in this repository and link it into the
local Codex skills directory. Invoke it explicitly as `$directions /status`, `$directions /log`, and
so on; natural-language requests may select it implicitly.

**Rationale:** The existing command files remain the only procedural source of truth, so both tools
receive future fixes immediately. The adapter contains only tool-specific routing, permission, and
fallback rules. Explicit `$directions` invocation also avoids collisions with Codex's built-in slash
commands while making the selected workflow visible.

**Consequences:** Claude Code remains unchanged. Codex must be able to read this repository path,
and genuinely Claude-only hooks or state files need evidence-based fallbacks rather than invented
equivalence. Cross-Mac restore must install or link the Codex skill separately; that deployment step
is not yet folded into `redeploy.sh`. Real-project use should drive any further adapter rules.

**2026-09-01 refinement:** Real use showed that requiring `$directions` makes routine commands
needlessly cumbersome. Bare workflow requests (`/status arrive` or `status arrive`) are now the
primary Codex convention; `$directions /status` remains a compatibility fallback. Slashless forms
also handle cases where the interface reserves a slash command before the model can see it. This
changes invocation ergonomics only—the thin adapter and live `commands/*.md` source remain intact.

**2026-09-04 refinement:** Make Codex deployment first-class rather than relying on a one-off link in
the legacy `~/.codex/skills` directory. The versioned skill remains the adapter, but
`deploy-codex.sh` now links it into the active build's user-skill location (`CODEX_HOME/skills`) and
merges a generated, marked Directions block into global `$CODEX_HOME/AGENTS.md` (default
`~/.codex/AGENTS.md`). The block carries the
master path and live topic index while preserving unrelated personal instructions. Shared commands
mark Claude-only model integration explicitly; `/directions update` selects the active tool's
deployer. A standalone skill remains the right first deployment because this is one personal
workflow still being exercised; a plugin and Codex hooks are deferred until their extra packaging,
trust, payload, and noise behavior is proven in real sessions.

**2026-09-04 model/context refinement:** Keep capability tiers and escalation order provider-neutral
in `60_model-selection.md`; put volatile current model mappings in `23_claude-code-cli.md` and
`64_codex.md`. Model capability, reasoning effort, context quality, and parallelism are separate
controls. Diagnose missing or polluted context before escalating. The Codex reference owns current
CLI controls such as `/usage`, `/status`, `/permissions`, and `/statusline`, while `AGENTS.md` stays
lean. After an explicit fleet-backfill request, the ten recently active projects received tailored
root `AGENTS.md` files containing only stable project facts, validation, safety constraints, and live
Directions routing—no copied universal docs or mutable state.

### 2026-07-18 - House design system (`42_`) + appearance standard: dark default, user-selectable light

**Context:** A Claude-Desktop screenshot critique of DiskVerdict/Conjoyn/Penumbra/CropBatch/Magpie
diagnosed the "LLM-generated look": system semantic colors (no temperature), accent sprayed on
everything, one global corner radius, centered big-SF-Symbol empty states, default-weight SF
headings — and, collectively, five apps sharing one visual center. It proposed a per-app DESIGN.md
token system (light-first). Meanwhile the repo's own appearance story had drifted three ways:
cookbook §0 blurb + the shell-check skill still mandated forced dark, while `00-app-shell.md` §2
had already moved to adaptive-by-default. User direction: dark stays standard, light must be available.

**Options Considered:**
1. **Drop DESIGN.md into each app repo as-is** — recreates copy-vs-drift (5 drifting foundations);
   keeps its light-first default, contradicting the house aesthetic.
2. **Adopt as master doc, keep forced-dark** — resolves drift but rejects the wanted light mode.
3. **Split shared-vs-per-app + dark-default/user-switchable** — foundation in master
   `42_design-system.md` (read on demand); app repos carry only the filled §1 brief + Theme;
   appearance = dark first launch + Light/Dark/Match-System picker via
   `NSApplication.shared.appearance` (#113); critique pass folded into `/check design`.

**Decision:** Option 3.

**Rationale:** The banned-patterns list is the real value — negative constraints beat aspirational
prose for steering a model off its statistical center. Per-app briefs (unique accent + distinctive
element, human-picked) attack the sameness. Master-homed foundation is this framework's own
copy-vs-drift lesson applied to design. Dark-default + picker honors both the existing aesthetic
and the new direction, using the mechanism #113 already proved. The semantic-colors ban is adopted
*with its cost stated* (Theme must carry adaptation + Increase Contrast) so a future session
doesn't "fix" it back.

**Consequences:** shell-check checks #2/#7 now audit for the picker + an appearance-aware Theme
(hardcoded forced dark = pass-with-note; keeping forced dark stays a legitimate per-app opt-in,
`00-app-shell.md` §2.1 — e.g. Penumbra). The skill is now versioned in repo `skills/` (was
live-only on the M4-Pro — the git-bootstrap lesson). `/check` gains a `design` mode; cookbook §0 +
`00-app-shell.md` §2 aligned; Directions Index regenerated. Appearance wave 1: DiskVerdict,
Conjoyn, TimeCodeEditor, Magpie; rest gradually. ACK shared screens must consume the host app's
Theme tokens. Per-app accents pending (orange stays Penumbra's; Conjoyn needs its own).

### 2026-07-11 - Reject `claude-octopus` wholesale; adopt only its blind-spot-injection idea, Claude-only

**Context:** Considered whether `claude-octopus` (nyldn) — a multi-provider AI-orchestration plugin
(52 commands, 55 skills, 58 hooks, 32 personas, v9.52.0; 348 md + 429 shell) — could strengthen the
Directions framework, whose whole thrust is a *lean, curated, solo, Claude-Code-only* toolset (we'd
just pruned commands 38→15 to fight bloat). Its headline feature is a "council/consensus" that runs
multiple vendor CLIs (Codex/Gemini/Qwen) adversarially and gates on agreement.

**Options Considered:**
1. **Install it wholesale** — instant multi-model review. Cons: the value is inseparable from *paid*
   external CLIs we don't run; adds per-Mac wiring (the exact cross-Mac tax `37_` warns about); a
   ~2,900-line `orchestrate.sh` + ~2,500-line `council.sh` maintenance surface riddled with
   bug-number patches; re-inflates the command/hook count we just cut. Its own `debate.sh` concedes
   *"convergent agreement between models may indicate shared blind spots, not correctness."*
2. **Borrow personas / freeze-guard hooks** — decent but overlap our existing `fable5` agents +
   integrity guardrails; marginal.
3. **Extract only the `config/blind-spots/` idea, reimplemented Claude-only** — a keyword→prompt
   library that injects the perspectives an LLM structurally forgets. Provider-free, ~40 lines.

**Decision:** Option 3. Skip the whole orchestration/vendor layer; reimplement just the blind-spot
injection as **cookbook #159**, with a seed library sourced from *our own* numbered gotcha docs
(20_/21_/22_/38_/61_/32_/29_/36_ + prior cookbook entries) rather than octopus's B2B-SaaS entries,
plus a ~15-line jq matcher.

**Rationale:** It captures the actual mechanism of value behind "council" (surface what one model
reliably misses) with zero external dependencies, zero API cost, negligible context, and one owned
file — while *inverting* octopus's premise: encode our own hard-won blind spots instead of renting a
stranger's. Multi-Claude "consensus" would share Claude's blind spots anyway, so the vendor diversity
(the only thing we can't reproduce) is also the part with the worst cost/maintenance profile.

**Consequences:** #159 is a manual pattern first (skim/paste before `/check`/spec/hand-off); a
`UserPromptSubmit` hook to auto-inject is deliberately deferred until the manual form proves it fires
more usefully than it nags. The seed grows by one row whenever Claude is caught skipping the same
category twice. We do **not** take on octopus as a dependency; re-evaluate only if we ever routinely
run multiple vendor CLIs locally.

### 2026-06-13 - Cross-project status view: disposable `dashboard.html`, not a committed `project.json` generator

**Context:** A "current state of all my work" view had been parked through two sessions with two competing designs. **2026-03-24** designed a bottom-up *committed generator*: every project emits `docs/site/index.html` + a `project.json` data contract, a master aggregator at `__DIRECTIONS/site/` scans all the `project.json` files, with auto-triggers wired into `/setup` and `/log`. **2026-06-06** (after reading Thariq Shihipar's "Unreasonable Effectiveness of HTML") proposed the opposite: a top-down, on-demand, *disposable* `dashboard.html` — one agent/script reads every project's `PROJECT_STATE.md` + git and emits a single static page; gitignored, no per-project files, no triggers. The standing instruction was "build one, not both." This session resolved it and built the proof-of-concept.

**Options Considered:**
1. **Committed `project.json` generator (2026-03-24)** — per-project committed artifacts + master aggregator + `/setup`/`/log` triggers.
   - Pros: always-fresh (regenerates on every log); structured data contract reusable by other tools.
   - Cons: reintroduces exactly what sank every prior web-dashboard attempt — standing maintenance surface (N committed `project.json` files that drift, two trigger integrations to keep working, an aggregator to maintain). Also violates its own motivating principle: the HTML-effectiveness decision rule says *markdown stays for anything git-tracked or iterated weekly* — committed, weekly-regenerated state files are precisely that case wearing an HTML hat.
2. **Disposable gitignored `dashboard.html` (2026-06-06)** — one top-down script, scans `PROJECT_STATE.md` across the fleet, emits one self-contained page. Gitignored script + output. No per-project files, no triggers.
   - Pros: zero standing surface; reversible; the scan itself measures whether a dashboard is even worth keeping (how many projects have fresh vs. drifted state); faithful to the essay's HTML-for-human-facing-dashboards rule.
   - Cons: snapshot only (accurate at generation time); must be re-run manually.

**Decision:** Option 2. Built `dashboard.py` (stdlib-only, ~Python 3.9) + its `dashboard.html` output, both **gitignored** alongside the existing local-tool precedent (`docs-browser.html`, `docs.sh`). Top-down: scans `~/ProgrammingProjects/<category>/<project>/docs/PROJECT_STATE.md` (+ the master at repo root), parses Phase/Focus/Blockers/one-liner, adds last-session date (from `sessions/*.md` filenames) and last git commit, emits one dark self-contained page with client-side search + phase/blocked filter chips, sorted by most-recent activity so stale projects sink. Option 1 (the 2026-03-24 committed generator) is **retired** — not building it.

**Rationale:** Past web dashboards failed because they were *web apps* (server/build/committed artifacts to maintain), and Option 1 is the same shape. Option 2 has no standing surface, is reversible, and respects the principle that motivated the whole idea. Starting cheap and graduating only if it earns its keep is the correct risk order; starting heavy and discovering it wasn't worth it is the expensive mistake. If it proves repeatedly useful it can graduate to a `/dashboard` command or `voidful/claude-html-report-skill` later.

**Consequences:**
- The scan is itself a **drift detector**: on first run, 39/47 projects exposed a parseable `**Phase:**`, 34/47 a `**Focus:**`; the 6 with neither (ScreenshotFromVideos, PhoneticAlphabet, MousePlus, AutoRedact, LiveInterviewTool, GPSvideo) have `PROJECT_STATE.md` drifted from the lean template. The dashboard surfaces these for cleanup. Genuinely blocked at build time: zPackages.
- Parser must tolerate format variance: `**Project:**` is often `Name — one-liner` / `Name → New (note)` (split on the first ` — `/` · `/` (`); `**Blockers:**` is usually omitted when empty and, when present, frequently reads `none for v1 …` / `none for dev …` (treat any "none…" prefix as no blocker). Both were real bugs caught on first run.
- Nothing is committed and nothing touches consumer repos — no `project.json` written anywhere, no `/setup`/`/log` changes. Re-run with `python3 dashboard.py && open dashboard.html`.
- Decision rule reaffirmed: **HTML for human-facing dashboards/comparisons; markdown stays in git repos and for agent-consumed docs.** Do NOT HTML-ify cookbook or Directions docs.

---

> Six older full ADRs (2026-05-14 ×3, 2026-05-13 ×2, 2026-01-25) archived to
> [`decisions-archive.md`](decisions-archive.md) on 2026-07-02 — condensed one-paragraph summaries
> of each remain in the Condensed Log immediately below.

---

## Condensed Log (summaries — migrated from PROJECT_STATE.md, 2026-06-09)

> One-paragraph decision/outcome summaries, newest first. Lighter than the full ADRs above; kept
> verbatim here so PROJECT_STATE.md can stay a lean digest. Some overlap with ADRs above is intentional.

- 2026-07-13: **Skills deploy is COPY-ONLY; commands deploy PRUNES.** `redeploy.sh` gained a Skills section that installs the repo's `skills/` into `~/.claude/skills/` but **never removes** anything — the deliberate inverse of the commands policy (which prunes retired Directions commands via git-deletion provenance). Reason: `~/.claude/skills/` holds ~263 mostly third-party skills (npx/plugin-managed) we don't own; a prune keyed on "not in the repo" would nuke them. Same script, opposite reconciliation rule per artifact type — because commands are a closed canonical set and skills are a shared namespace.
- 2026-07-13: **A skill must be versioned in the repo, not left live-only on one Mac.** The `git-bootstrap` skill was a "phantom": five docs referenced it, but it had only ever been authored as a *live* `~/.claude/skills/` file on the M1 Max — never committed. An un-versioned live skill is invisible to origin and to every other machine, so it silently never propagates (this Mac and the session skill-list both showed it "missing"). Fix: repo now carries a `skills/` source dir + `redeploy.sh` installs from it. Corollary to the 2026-06-08 copy-vs-drift decision: the cure for drift is a single versioned source, and that applies to skills too, not just docs/commands.
- 2026-06-19: **Model-tier signal = session type (command), not prompt keywords.** A regex matches *form* not *meaning* — "implement" can be trivial or subtle. A `/spec`/`/plan`/`/execute` invocation is an explicit declaration of intent → near-zero false positives. Replaced keyword-guessing with phase-aware gating: `/execute` **gates** to Sonnet, `/spec`+`/plan` **nudge** to Opus, `/session-close` reminds the next session's model. Keyword hook stays only as a weak backstop.
- 2026-06-19: **Switch models at the `/clear` boundary, not mid-session.** Switching model is a prompt-cache miss (per-model cache) — the new model re-reads the whole context at full input price. Cheapest when context is empty, right after `/clear`. Pattern: end-of-session reminder → clear → switch → start. Mid-session switch at 180k+ context buys little for the cost.
- 2026-06-19: **Loudness is channel-specific.** Statusline = true ANSI red (terminal line, renders ANSI). Chat / `systemMessage` = CAPS + emoji (plain-text channels — ANSI leaks as literal escape codes). Match the technique to the channel, not the desired emphasis.
- 2026-06-14: **ACK monetization naming: tip-jar framing.** "Leave a Tip" / "Tip Jar" chosen over "Donate" (reads as charity) and "Support" (collides with the website's help-desk page, cookbook #105). Baked into `AppCitizenshipKit`, so every app in the citizenship rollout inherits it. *(Moved here from PROJECT_STATE.md, 2026-07-18.)*
- 2026-06-17: **Per-project `docs/` Directions are vestigial — rely on the master path, sync on demand only.** Surveyed all 44 projects carrying a `docs/00_base.md` Directions copy: every one is "behind" master (none had ref doc #62; cookbook tops scattered 40→109 vs master 120; 16 have no `cookbook/` dir at all). **Decided NOT to mass-sync.** Rationale: the live lookup paths don't read the project copy — the global `CLAUDE.md` cookbook lookup resolves the index + sub-files from the **master repo** (`…/__DIRECTIONS/`), and slash commands run from `~/.claude/commands/` (or a project's own `.claude/`), never from `docs/commands/`. So the per-project `docs/` Directions are reference snapshots nothing on the hot path consults — the 16 cookbook-less projects working fine prove it. Mass-running `/update-directions` across 44 repos = pure git churn. Sync a project's `docs/` only when it must be self-contained; otherwise let master be the single source (same read-on-demand principle as the 2026-06-08 copy-vs-drift fix). Synced only 3 active projects this session (DiskVerdict/Conjoyn/App-Websites) on explicit request, docs-only.
- 2026-06-17: **`reset --mixed` over `reset --hard` when the session-start "phantom" banner under-counts.** The start-up oracle hashes dirty *tracked* paths against origin and, finding them byte-identical (Syncthing-carried), advised `git reset --hard origin/main` as "lossless." It missed two things a `--hard` would have destroyed: an index edit to a tracked file (`PATTERNS-COOKBOOK.md`) that *differed* from origin, and genuine *untracked* work (cookbooks #118–120) from a prior session that never `/depart`-ed. **Rule: when `/arrive` says behind-N with local changes, verify file-by-file (`git hash-object <f>` vs `git rev-parse origin/main:<f>`) before any `--hard`; if anything differs, reconcile with `git reset --mixed origin/main`** — it advances HEAD + index to origin while leaving the working tree sacred, collapsing the phantoms to "clean" and surfacing exactly the real delta to commit. Never blind-`--hard` while any path differs from origin. (Mirrors the git-bootstrap skill's `--mixed`-then-`git status` discipline.)
- 2026-06-13: **Added `/arrive` + `/depart` — the cross-Mac handover pair.** `/arrive` = per-project, plain-language version of the session-start git pre-flight (fetch → behind/ahead → read the other Mac's last commit + where you left off; read-only, offers a pull). `/depart` = `/session-close` hygiene + commit + push, framed for switching machines. **Key decision: machine identity lives in git, not in a tracked file.** `/depart` stamps each commit with a `Handoff-from: <Mac>` trailer (immutable, conflict-free); `/arrive` reads it back via `git log --format='%(trailers:key=Handoff-from,valueonly)'`. Rejected the user's first instinct (write "pushed at HH:MM on MacN" into PROJECT_STATE/state `.md`) as redundant with git metadata *and* a sync-conflict footgun (two Macs editing one line — the exact pattern Rule 1 fights). Machine name resolves from `~/.claude/this-mac` (one-line label, **outside** the Syncthing folder so it never travels) with `scutil --get LocalHostName` as fallback — so it works with zero setup. Commands live in `commands/`, copied to `~/.claude/commands/` by `/update-directions` (the other Mac picks them up that way). Verified end-to-end on this Mac (git 2.50; trailer round-trip proven).
- 2026-06-08: **Killed the copy-vs-drift flaw with a read-on-demand model.** Universal Directions docs (`00–61`) are now the single source of truth in the master repo, surfaced to every running project via a topic→doc **Directions Index** in global `~/.claude/CLAUDE.md` (+ tracked mirror in `CLAUDE-GLOBAL-TEMPLATE.md`). `/setup` stops copying them and scaffolds only project-specific files; the "is Directions set up?" sentinel moved `00_base.md` → `PROJECT_STATE.md`. Rationale: copied docs in N projects silently drift and never get new house-style — same problem packages solved with path-deps (single source of truth). Discovered live proof mid-task: the template and live global config had themselves drifted apart. Also reconciled a cross-Mac branch divergence (origin had duplicate cookbook #80/#81 from another Mac; local was a clean superset → `-s ours` merge, pushed `effe3f2`).
- 2026-06-06: **Evaluated Thariq's "Unreasonable Effectiveness of HTML" for a cross-project status dashboard.** Thesis (Anthropic, 2026-05-09): human-facing agent output → self-contained `.html` beats markdown. Decision rule kept: HTML for human-facing/comparisons/dashboards; **markdown stays for short outputs, chained agents, anything git-tracked or iterated weekly.** Surveyed implementing skills (`dogum/html-artifacts`, `voidful/claude-html-report-skill` = reports→GitHub Pages, most relevant). **Diagnosis:** past web-dashboard attempts failed because they were *web apps* (server/build to maintain); the artifact pattern has none — agent reads filesystem, emits one static html. Cautions: keep dashboard disposable/gitignored, don't HTML-ify cookbook/Directions docs, usefulness gated by PROJECT_STATE quality. No code built; PoC `dashboard.html` pending go-ahead. See open question above + connects to 2026-03-24.
- 2026-05-31: **Performer-voice "mood lightener" system made global.** Imported the user's `VOICES.md` (21 comedian/character voices) and promoted it from project-scoped to global: full roster + rules at `~/.claude/VOICES.md`, loaded via a new "Performer Voices (Mood Lightener)" section in `~/.claude/CLAUDE.md` (applies in every project). TARS-style dial, default **40%** (user adjusts: "go to 80% voices" / "drop to 20%"); voiced text wrapped in a `🎭 *(VoiceName, NN%)*` blockquote marker so the user can see when it's a joke; plain text = serious. Hard rule: never voice genuinely bad news (data loss / security / destructive ops). Project memory `feedback_voice-level-dial.md` keeps a pointer to the global home.
- 2026-05-28: **Corrected Apple Developer team IDs in `private/apple-developer.md`.** `<PAID_TEAM_ID>` = paid Individual Developer Program (renewal date in the private vault); `<PERSONAL_TEAM_ID>` = free Personal Team. Docs had these swapped since 2026-03-10; all published apps were always on the correct team. Credentials file rebuilt with full cert inventory + New Project Checklist. **Watch date: renew membership before the vault-recorded date.**
- 2026-05-16 (later): **Canonized `37_multi-mac-discipline.md`** (279L, slot 37 — closes the only open 30s slot). Three recurrences in two weeks pushed the cross-Mac pattern past the "interesting incident" threshold: `.claude/settings.local.json` union-merge (2026-05-14), SFTPmount duplicate spike commit detected at push (2026-05-15), M1-vs-M4 spike-context discovery (2026-05-16). Doc structure mirrors `39_libsql-turso-sync.md`: mental model + Rule 1 (`git fetch` first when crossing Macs) + Rule 2 (verify machine-specific OS state on the actual machine; record host identity in spike journals) + Rule 3 (union-merge for accumulating non-tracked files; `.stignore` to prevent recurrence) + Rule 4 (pivot-when-blocked-by-physical-machine pattern, productive substitute for redoing setup) + 30-second pre-flight template + 8-row cheatsheet. Inbound refs wired in `00_base.md` and `01_quick-reference.md`. Master commit `b372d58` pushed.
- 2026-05-16: **Real-product session on SFTPmount.** Attempted Wave 0 Step 3 from M1 Max; pre-flight surfaced spike-context-on-other-machine (no `FSKitExp.app` here, no `~/scratch/sftpmount-spikes/`, no `fskitd` activity 2026-05-09 in retained log — confirmed via three diagnostic methods that the spike actually ran on M4 Pro per journal header). Pivoted to read-only re-validation of rev-3 plan corrections against macOS 26.5: three parallel checks (Info.plist+entitlements diff, log archaeology, FSKit framework surface). Result: 5/6 rev-3 corrections still hold; correction #5 needs `LSMinimumSystemVersion` 26.4 → 26.5; surfaced 6 additional Info.plist keys to mirror Apple's stock + 1 entitlement decision (drop `com.apple.security.network.server` for SFTP). Findings written into `01_Project/spike-r2-fskitd/NOTES.md` as a 5-item rev-3 punch list. SFTPmount commit `f146c66` pushed. **Cross-Mac collision pattern recurred a 3rd time** (the initial M1-vs-M4 confusion); now warrants its own Directions doc. **Pivot-when-blocked-by-physical-machine pattern proven**: when primary task needs other hardware, read-only validation that informs the next attempt is a productive substitute.
- 2026-05-15: **Audit punch list fully closed.** AutoRedact 4-way split (filesystem only; `2026-04-05.md` 177L → 4 per-session files 43/57/44/34L; `.pre-split-backup` retained). Consumer-index backfills shipped: MousePlus `2026-05-01-a` (local), SFTPmount `2026-05-09-spike` (`Xpycode/SFTPmount 1eaf000`), KinoBerlin `2026-01-16-tmdb-ratings-plan` artifact (local-only repo `089137f`). Group Alarms was a false positive — entries already indexed in bullet list via `(./file.md)` form the audit regex rejected. Patched `sync-session-index.sh` (master `5c1ca10`) to accept `(./)` prefix; verified `✓ in sync` across 11 audits (4 backfilled + 6 regression + master self). Side-incident: SFTPmount remote had near-identical spike commits pushed from another Mac (cross-Mac collision pattern recurring); resolved via `git reset --hard` + redo of the unique `_index.md` row.
- 2026-05-14: **M1 + post-M1 polish.** Consolidated `50_progressive-context.md` + `52_context-management.md` + `58_context-engineering.md` (1042L overlap) into canonical three-part `52_context-management.md` (Architecture + Runtime + Information Design), 1001L; 50/58 became 30-line breadcrumb stubs. Then expanded `13_folder-structure.md` 353L → 711L with Pattern A (no-build/Strato) + Pattern B (framework/Vercel), deploy-artifact tables, setup scripts, migration recipes — closes the web-target gap surfaced in the post-M1 audit.
- 2026-05-14: **M2 COMPLETE — wrote `38_ios-swiftui-state.md`** (247 lines). Five iOS state patterns from Group Alarms incidents, all rooted in "SwiftUI property wrappers are View-only": `@AppStorage` on non-View classes silently fails; `SettingsResetService` over duplicate declarations; pessimistic disk + optimistic memory; two-gate guard for implicit actions; UUID Equatable trap. Bonus: Xcode 16 synced folders auto-track filesystem. M2 fully shipped (29_, 38_, 39_).
- 2026-05-14: **M2 partial — wrote `39_libsql-turso-sync.md`** (198 lines). LEARNING's two libSQL/Turso CDC gotchas: DDL never replicates; raw sqlite3 DML bypasses CDC.
- 2026-05-14: **M2 partial — wrote `29_web-strato-hosting.md`** (230 lines). Codifies Strato hosting gotchas rediscovered across 4 web projects. 20s gotchas range contiguous 20–29.
- 2026-05-14: **Sync-conflict audit closed.** Resolved all sync-conflicts under `/ProgrammingProjects/` (AspectRatioUnifier Wave-7 bases, `.claude/settings.local.json` union-merges for MenuBarPLUS/SFTPmount, 4 `docs/sessions/` superset-dedupes). **Zero sync-conflicts remain.** Bootstrap-contamination sweep: **29 bit-identical session-log files removed across 4 consumers** (LUCESUMBRARUM, AvidMXFPeek, ePubReader, AutoRedact); all `✓ in sync`. *(detail in session logs)*
- 2026-05-14: Shipped `commands/session-close.md` (122 lines) — six-step end-of-session checklist (NOT silent automation). Prevents all four audit-surfaced drift patterns at source: missing Next Session, stale PROJECT_STATE, decisions buried in prose, `_index.md` drift. Friction is intentional: human judgment beats auto-stubs for Next Session text and ADR entries.
- 2026-05-14: Shipped `scripts/sync-session-index.sh` (154 lines, bash 3.2-compat) + `commands/check-index.md`. Detects + optionally fixes `_index.md` drift against files on disk. Supports both link-form and bare-date row formats. Surfaced 9-entry drift in master's own index + a shared 6-entry bootstrap-contamination pattern across 3 consumer projects.
- 2026-05-14: Wrote `28_xcode-signing-and-sourcekit.md` (187 lines) — codifies the `Debug.local.xcconfig` per-machine signing pattern and SourceKit false-positive discipline that had been independently rediscovered in 6+ projects. Fills the open `28_` slot in the 20s gotchas range.
- 2026-05-14: Archived `/0-DIRECTIONS/docs/` (second-gen parallel master, 452 KB, 2026-02-06) to `__archive/2026-02-06-pre-final-flatten-docs/`. Umbrella dir: 7 → 6 entries. Naming-ambiguity risk eliminated.
- 2026-05-13: Archived dormant `/0-DIRECTIONS/` doc monolith (19 dirs + txt + 3 loose sessions, ~600 files, 12 MB, frozen 2026-01-07) to `__archive/2026-01-07-pre-flatten-monolith/` with summary ARCHIVE.md. Umbrella dir: 30 → 7 entries.
- 2026-05-13: Renamed `55_ui-changes-protocol.md` → `36_ui-changes-protocol.md` (fixes duplicate `55_` prefix with `55_spec-template.md`; semantic fit in the 30s process-discipline range). Master refs updated; consumers update on next sync.
- 2026-05-01: Flattened master — cookbook moved to root (`cookbook/` not `docs/cookbook/`); bootstrap is now rsync-with-excludes (no embedded `.git`, no tool-cache bloat). Eliminates `docs/docs/cookbook/` nesting in consumer projects. Cookbook at 62 entries (added 40–61).
- 2026-04-28: Adopted MCP-hygiene pattern — PreToolUse guard on `index_repository` + new `hooks/mcp-guards/` dir; first instance documents codebase-memory-mcp's umbrella-cwd footgun in `27_mcp-gotchas.md`
- 2026-03-24: Designing per-project static site generator — bottom-up complement to ProjectOverview aggregator
- 2026-02-27: Wired `13_folder-structure.md` into setup flow — template, base, and setup command now auto-create numbered folders
- 2026-02-18: Added XcodePreviews (Iron-Ham/XcodePreviews) to ecosystem — global `/preview` command, documented in 26_ecosystem.md and global CLAUDE.md

---
*Add decisions as they are made. Future-you will thank present-you.*

### [2026-12-17] - Personal-data tier system for the public master
**Context:** The public GitHub repository had accumulated identifying personal data: a personal email and machine hostnames in commit authors, both Apple team IDs with the renewal date, subscription amounts, ~90 files with the local home path, and the Developer ID CN (MACHINES.md violated its own no-personal-names policy). Full audit 2026-12-17; no secrets found anywhere.
**Options:** Accept and only stop future leaks · scrub current files but leave history · scrub + rewrite history + move the facts into a private vault.
**Decision:** Full remediation. Three tiers: the public master keeps placeholders only (`<PAID_TEAM_ID>`, `<PERSONAL_TEAM_ID>`, `<Developer ID name>`, `<plan-amount>`, `~/`-relative paths); a gitignored `private/` vault synced across Macs by Syncthing holds personal facts agents need everywhere; `~/.config/directions/` stays machine-local. `scripts/privacy-scan.sh` guards pushes (generic patterns built in; personal patterns load from `private/privacy-patterns.txt`). History was rewritten with git-filter-repo — authors to the GitHub noreply identity, blobs scrubbed, `.claude/settings.local.json` untracked and purged — and force-pushed to main.
**Rationale:** Scrubbing only the current files leaves the data in history, and identity facts cannot be rotated like credentials — purge plus tiering is the durable fix. The vault keeps the facts usable by agents on every Mac without publishing them; Syncthing is device-to-device with no cloud copy.
**Consequences:** All commit SHAs changed — external SHA links break. The other Mac must re-clone (never pull) and copy its local `.claude/settings.local.json` aside first. GitHub Support should be asked to purge cached pre-rewrite views. Pre-rewrite backup: `~/directions-backup-pre-rewrite-2026-12-17.bundle`.

### [2026-12-17] - ASC key-ID tiering, privacy-scan guard and baseline re-freeze
**Context:** The App Store Connect API key behind every notarytool profile had its Key ID and Issuer ID published in several public repos (two of three auth factors; the `.p8` was never published). The key was rotated for CountClockWise: all profiles on this Mac re-stored from a new `.p8` via a prepared Terminal script (cookbook #198); revocation of the old key awaits the other Mac's re-store. Guide 61 (live + frozen baseline copy) still published the real identifiers, and the lean baseline manifest had been stale since the privacy rewrite.
**Options:** Leave the identifiers published as moot-after-revocation · scrub current files and guard with the scan · scrub + history rewrite.
**Decision:** Scrub the live guide 61 and the baseline fixture to placeholders pointing at the vault; add the Issuer UUID and both ASC Key IDs to `private/privacy-patterns.txt` so `privacy-scan.sh` fails on any future publication; re-freeze `verification/lean/baseline/manifest.json` against post-rewrite bytes (84 files, one deleted sync-conflict dropped) so `--check-baseline` passes again. No new history rewrite: revocation is the durable fix for the credential; remaining historical mentions (rewritten history, Conjoyn/ScreenshotFromVideos docs, QuickStatsPanel v1.0.0 tag) are moot once the old key is revoked.
**Rationale:** Key IDs and Issuer IDs behave like personal facts for tiering purposes but, unlike identity facts, the underlying credential can be rotated — rotate first, then treat published identifiers as harmless history. The scan guard prevents recurrence without another rewrite.
**Consequences:** The baseline is now a post-rewrite freeze (documented in `baseline.md`); pre-rewrite byte comparisons are unrecoverable either way. Public-repo scripts must auto-detect the newest vault `.p8` instead of hardcoding Key IDs (LLM-UsageStatus updated; CodexUsageStatus pending its in-progress refactor).
