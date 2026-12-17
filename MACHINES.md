# Machine Profiles

> **What this is:** the standing per-Mac capability registry — signing identities, tooling,
> OS/Xcode versions, and known permission blocks with their workarounds. Read the section for
> the Mac you are on (label = `~/.config/directions/this-mac`, with legacy
> `~/.claude/this-mac` fallback; one line, lives outside Syncthing) **before
> resuming machine-dependent work**: builds that need signing, UI automation, fixture capture.
>
> This is the *registry* companion to `37_multi-mac-discipline.md` Rule 2, which says to stamp
> per-doc `## Environment` blocks on spike journals. Those blocks record where one piece of work
> happened; this file records what each machine can *do*. Both exist because OS-level state —
> certs, installed tools, mounted volumes — is per-machine by default and Syncthing does not
> carry it.
>
> **Update discipline:** when a session discovers a new machine fact the hard way (a missing
> cert, an absent tool, a permission block), append it here in the same session — that is the
> entire point. Rot makes this file worse than useless. Stale-date check: each section carries
> a **Verified:** date; treat anything older than ~2 months as a hypothesis, not a fact.
>
> ⚠️ **This repo is public.** Machine facts only — no serial numbers, no personal names
> (identities are listed by type + team, not certificate CN), no secrets.

---

## M1 Max

**Verified:** OS/Xcode rechecked 2026-11-15; signing recorded 2026-11-11; other rows retain their earlier dates. Hostname `M1-Max`.

| Fact | State |
|---|---|
| Hardware | MacBook Pro, Apple M1 Max |
| macOS | 27.2 (build 26B5091g), checked 2026-11-15 |
| Xcode | 27.2 (build 27B5019j), checked 2026-11-15 |
| Signing: Developer ID Application | ✅ present (team <PAID_TEAM_ID>) — Release/notarized builds work |
| Signing: Apple Development ("Mac Development") | Present (team <PERSONAL_TEAM_ID>), recorded 2026-11-11; not rechecked 2026-11-15 |
| AppProbe (UI automation) | ❌ not installed (no app, nothing on PATH) — fall back to AX-by-name automation (never coordinate clicks; display scaling breaks them) |
| jq | ✅ (required by `hooks/install.sh` / `redeploy.sh`) |
| Atlas (helper UI testing) | ✅ 0.1.3, CLI `~/.local/bin/atlas`; helper home `/Users/atlas`; `atlas doctor` ready — 2026-11-27. A SwiftUI quit-confirmation window could not be clicked through Atlas (`focus-changed`/`unlisted`, its buttons absent from `elements`); `atlas close --app` quits the app instead |
| Atlas helper second display | The helper has a second virtual display left of the main one (origin x −1920) that Atlas cannot capture or click. If it holds focus, new app windows centre there (`atlas windows` shows x −1460) regardless of saved frames. Fix: `atlas windows && atlas click <empty main-desktop point>` before `atlas open` — 2026-12-09 |
| macOS 27.2 SDK (Xcode 27.2) | ⚠️ ignores `UIDesignRequiresCompatibility`: toolbar items get system glass capsules, so the App Shell flat toolbar does not hold in builds from this Mac. The M4 Pro's Xcode 26.3 builds with the macOS 26 SDK — 2026-11-28 (Waveform Cue build 11) |
| Core Graphics/Core Text render hashes | Differ from the M4 Pro (macOS 15.8.1): pixel-hash baselines need a per-OS table — 2026-11-27 (Waveform Cue) |
| Playwright (Python) browsers | ❌ bundled Chromium not downloaded (`chrome-headless-shell-1254` missing in TheaterB's `.venv`) — launch with `p.chromium.launch(channel="chrome", headless=True)` to use installed Google Chrome instead of `playwright install` — 2026-12-07 (TheaterB render check) |
| `codesign` relative paths | ⚠️ `codesign --verify`/`-dv` given a **relative** bundle path fails with `No such process` (exit 1) for some bundles; the same bundle verifies with its absolute path. Always pass absolute paths — 2026-12-09 (VideoSelector builds 8/9) |
| Notarization | ✅ keychain profile `Manifest` works for any app (account-wide; `xcrun notarytool submit … --keychain-profile Manifest --wait`); `VideoSorter` profile absent here — 2026-12-09 (VideoSelector build 11) |
| `codesign --sign` by name | ⚠️ the identity name (Developer ID CN — see the **private vault**, `private/apple-developer.md`) fails from the shell with `no identity found` (the `Ü` gets mangled), and a `for` loop under `set -e` carries on. Sign by SHA-1 instead: `D3002F5085B4512CAE0CC1A6DF30FAF717D83B62` (Developer ID Application, `<PAID_TEAM_ID>`) — 2026-12-09 |
| House packages | Canonical `zPackages` is `~/ProgrammingProjects/1-macOS/zPackages` (git, has `AppShellKit`/`ProcessKit`); `~/ProgrammingProjects/zPackages` is a stale partial copy — 2026-11-27 |

**Targeted recheck 2026-09-05:** macOS is now 27.0 (26A5421a); Xcode remains 26.6
(17F113). Codex CLI 0.153.4 and Claude Code 2.1.260 are installed. AppProbe remains absent at
the documented source path, checked app paths, and PATH. Nonprompting Accessibility and input
listen/post preflights returned false for a Python child of the current sandboxed Codex shell;
this does not establish another app's permission state. Signing identities were not rechecked.
See [inventory and limitations](verification/mac-control/environment.md).

**Targeted recheck 2026-11-11:** macOS build 26B5091g (Darwin 27.2); **Xcode 27.2 (27B5019j)**.
`security find-identity -v -p codesigning` now lists **both** Developer ID Application
(<PAID_TEAM_ID>) **and** Apple Development (<PERSONAL_TEAM_ID>), superseding the July absence report.
The November 15 cleanup confirmed OS/Xcode versions only; it did not rerun signing checks.

**Known permission-classifier blocks on this Mac** (and the sanctioned way around them):
- Compound identity probes (`cat X; hostname; sysctl …`) get blocked — run the pieces as
  separate simple commands, or rely on the allowlist rules deployed from
  `CLAUDE-SETTINGS-PERMISSIONS.json` (see `redeploy.sh` step 2c).
- Fixture copies out of `~/ClaudeSessions/` used to be blocked mid-task (left 10/29 tests
  failing once) — now allow-listed via the same file.

## M4 Pro

**Verified:** 2026-11-18 (MousePlus fresh clone); Mac appears reset since 2026-09-11 (macOS 27 beta → 15.8.1, no certs, no Directions label file). Hostname was `<former hostname>` (user renaming).

| Fact | State |
|---|---|
| Hardware | MacBook Pro, Apple M4 Pro |
| macOS | 15.8.1 (24H32) — 2026-11-18 |
| Xcode | 26.3 (17C529) — 2026-11-18 |
| Signing: Developer ID Application | ✅ present (team <PAID_TEAM_ID>) — 2026-11-25; LaunchAway signed DMG built. Was absent 2026-11-18 |
| Notarization | ✅ keychain profile `VideoSorter` works for any app (account-wide API key; use `NOTARY_PROFILE=VideoSorter`); no LaunchAway/MousePlus/DiskVerdict profiles, `99-AUTH` .p8 absent — 2026-11-25 |
| Signing: Apple Development ("Mac Development") | ❌ absent — 2026-11-18; manual-signing projects (team <PERSONAL_TEAM_ID>) fail; build with `CODE_SIGNING_ALLOWED=NO` to compile-check only |
| AppProbe (UI automation) | ❌ not in /Applications — 2026-11-18 |
| jq | ✅ /usr/bin/jq — 2026-11-18 |
| Atlas (helper UI testing) | ✅ 0.1.3, `/Applications/Atlas.app`, CLI `~/.local/bin/atlas` (not on PATH by default); helper `AppAtlas` uid 502; `atlas doctor` ready — 2026-11-21 |
| Fast User Switching | needed for Atlas first sign-in (lock screen had no Switch User without it) — 2026-11-21 |
| `~/ProgrammingProjects` | `chmod 700` so the Atlas helper cannot read projects — 2026-11-21 |
| Ad-hoc Release + hardened runtime | ❌ will not launch when it embeds a third-party framework (Sparkle): library validation rejects it. Build a local Release with `CODE_SIGN_IDENTITY="Developer ID Application" CODE_SIGN_STYLE=Manual DEVELOPMENT_TEAM=<PAID_TEAM_ID>` for launch tests — 2026-11-27 (QuickStatsPanel) |

**Observed 2026-09-11 (ChargeMap acceptance):** iOS 26.5 isolated-simulator UI checks,
map tiles and actual Apple destination search passed; the prior M4 blank-map issue did not
reproduce. A signed physical-iPhone Release build, installation and launch succeeded after
retrying a missing-profile failure with `-allowProvisioningUpdates`. These are dated outcomes,
not current signing/tool inventory or permission for another launch/test.
Evidence: ChargeMap `docs/verification/location-destination.md` and `docs/sessions/2026-09-11.md`;
absolute source paths and review limits are recorded in
[the provenance review](verification/guidance-review-2026-10-17/README.md).

**To fill this in:** on the M4 Pro, run each as its own command —
`security find-identity -v -p codesigning` (record *type + team only*, not the name),
`xcodebuild -version`, `sw_vers`, `ls /Applications/AppProbe.app`, `command -v jq` —
then update the table and the Verified date.

---

*Referenced from `~/.claude/CLAUDE.md` (multi-Mac pre-flight) and `37_multi-mac-discipline.md` Rule 2.*
