# 194 — Drive preview artwork and hit targets from one presentation

**Tags:** SwiftUI, AppKit, preview synchronization, hit testing, accessibility, presentation snapshot, stale artwork, pixel regression

**Extracted from:** MousePlus (2026-12-09); solution recorded 2026-11-27.

## Problem

A custom editor preview drew sample items while its pointer targets described the loaded profile.
The drawing had its own sample-seeded model, synchronized later by a callback. Remounting the
editor did not establish that artwork and interaction described the same state. A geometry-only
test passed even when the visible glyphs were wrong.

## Pattern

Derive an immutable presentation from the selected editor state. Make drawing, pointer handling
and accessibility consume the same item identities, geometry and reveal state. Keep interactive
state such as selection/hover explicit, and validate an action's item ID against the current
model before applying it if the model may have changed since that presentation was built.

Illustrative composition; the named views and presentation builder stand for app-specific types:

```swift
var body: some View {
    let presentation = makePresentation(from: editor, reveal: revealState)
    ZStack {
        Artwork(presentation: presentation)
        PointerSurface(presentation: presentation) { intent in
            guard let id = presentation.itemID(for: intent),
                  editor.contains(id) else { return }
            editor.select(id)
        }
        AccessibilitySurface(presentation: presentation) { id in
            guard editor.contains(id) else { return }
            editor.select(id)
        }
    }
}
```

The source uses `EditorRingPresentation` across `RingMenuView`, pointer geometry and accessibility
selection. Deriving views from the same authoritative inputs avoids a second mutable preview
model. Changing `.id` or delaying a callback can hide timing symptoms without removing that split.

## Evidence and source

The regression rendered the previous artwork before its synchronization callback: all six inner
wedge comparisons and the middle wedge comparison failed on the baseline. The repaired suite
checked pixels around glyphs and clicked corresponding wedges after first load, edits and profile
switches. The session records 76 focused tests passing and helper screenshots. The exact original
user sequence was not reproduced; the baseline synchronization defect was. No UI was rerun for
this documentation extraction.

- Source: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/01_Project/MousePlus/Views/MenuEditor/RingPreviewSelector.swift`
- Tests: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/01_Project/MousePlusTests/MenuEditorPreviewSyncTests.swift`
- Record: `/Users/sim/ProgrammingProjects/1-macOS/MousePlus/docs/sessions/2026-11-27.md`
