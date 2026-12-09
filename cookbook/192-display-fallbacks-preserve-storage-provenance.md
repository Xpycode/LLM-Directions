# 192 — Display fallbacks must preserve storage provenance

**Tags:** Codable, missing keys, fallback, persistence, inheritance, configuration, round trip, stale IDs

**Extracted from:** MousePlus (2026-12-09); solution recorded 2026-11-27.

## Problem

Decoding a missing configuration key into sample/default items makes the interface usable, but
an unrelated settings save can then persist those defaults. MousePlus also converted dependent
profile overrides when their Global ring was missing. A display repair had become a data edit.
Likewise, pruning every currently unresolvable profile ID removed externally stored information
when the user only renamed a Global item.

## Pattern

Track which keys were absent separately from values used for display. Omit an absent key on
encode until an explicit edit supplies it. Resolve inherited layouts for display without
rewriting their stored metadata. Distinguish an absent key from an explicitly empty collection.

Simplified illustration of the storage/display split:

```swift
struct RingSettings: Codable {
    private var storedItems: [String]?
    var itemsForDisplay: [String] { storedItems ?? ["Sample"] }

    enum CodingKeys: String, CodingKey { case items }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        // A present-but-malformed value must still fail; do not hide corruption.
        storedItems = c.contains(.items)
            ? try c.decode([String].self, forKey: .items) : nil
    }
    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        if let storedItems { try c.encode(storedItems, forKey: .items) }
    }
    mutating func replaceItems(_ items: [String]) { storedItems = items }
}
```

The production model tracks missing bands explicitly. For dependent-ID cleanup, compute IDs
actually deleted by the current edit and remove only those references. Do not equate “unresolved
right now” with “the user deleted this.” Defaults, repair and migration are different operations.

## Evidence and source

The recorded regressions loaded disposable files, made unrelated edits, saved, and compared the
stored profiles. They also restored missing rings and checked that customized items reconnected.
The stale-ID repair passed 117 focused tests; the missing-ring repair passed 119, with a helper UI
check of the restored profile. Historical evidence only; not rerun for this entry.

- Storage: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/01_Project/MousePlus/Models/Configuration.swift`
- Resolution/cleanup: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/01_Project/MousePlus/Models/AppHUDResolver.swift`
- Save integration: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/01_Project/MousePlus/ViewModels/SettingsWorkspaceCoordinator.swift`
- Record: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/docs/sessions/2026-11-27.md`

Complements [#122](122-codable-tolerant-migration-no-wipe.md): successful tolerant decoding alone
does not prove a later save preserves the original meaning.
