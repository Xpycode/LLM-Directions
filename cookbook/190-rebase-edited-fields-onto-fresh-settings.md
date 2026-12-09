# 190 — Rebase edited fields onto fresh settings

**Tags:** settings, stale draft, three-way merge, WritableKeyPath, multi-Mac, lost update, conflict resolution

**Extracted from:** WebsiteStatus (2026-12-09); solution recorded 2026-12-06.

## Problem

An editor opens a settings file, another Mac changes it, and the user chooses “Keep My Edits.”
Writing the whole old draft also restores stale values in fields the user never touched.
Reading the file again before saving does not help if the next step replaces it with that draft.

## Pattern

Keep three values: the original draft, the user's current draft, and the latest file-derived
draft. Start with the latest version and overlay only fields that differ from the original.
The conflict policy here is explicit: after choosing Keep My Edits, the user's value wins when
both writers changed the same field. An unchanged field takes the newest file's value.

Adapted from `SiteDraft.rebased(from:onto:)`:

```swift
struct SettingsDraft: Equatable {
    var name: String
    var url: String
    var enabled: Bool

    func rebased(from original: Self, onto latest: Self) -> Self {
        var result = latest
        func take<Value: Equatable>(_ key: WritableKeyPath<Self, Value>) {
            if self[keyPath: key] != original[keyPath: key] {
                result[keyPath: key] = self[keyPath: key]
            }
        }
        take(\.name)
        take(\.url)
        take(\.enabled)
        return result
    }
}
```

Validate the merged draft before writing. Update the baseline after a successful reload/save.
Lists need a deliberate policy: WebsiteStatus treats its live-check list as one field; this is
not an element-by-element merge. A field changed and then restored to its original value counts
as unchanged. This merge does not itself prevent another write between the fresh read and save;
use locking or revision checks if that race must be excluded.

## Evidence and source

The session records the bug found during UI checking, the repair and a successful UI recheck;
the core suite passed 228 tests. `SiteDraftTests` checks preservation of remote changes and the
no-local-edits case. These are historical results, not tests rerun for this extraction.

- Source: `/Users/sim/ProgrammingProjects/1-macOS/WebsiteStatus/01_Project/StatusCore/Sources/StatusCore/Editing/SiteDraft.swift`
- Tests: `/Users/sim/ProgrammingProjects/1-macOS/WebsiteStatus/01_Project/StatusCore/Tests/StatusCoreTests/Editing/SiteDraftTests.swift`
- Record: `/Users/sim/ProgrammingProjects/1-macOS/WebsiteStatus/docs/sessions/2026-12-06.md`
