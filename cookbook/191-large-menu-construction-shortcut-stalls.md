# 191 — Large menus can stall construction and keyboard shortcuts

**Tags:** NSPopUpButton, NSMenuItem, NSMenu, addItem withTitle, quadratic, SwiftUI Commands, slow quit, main thread

**Extracted from:** DiskSpaceAnalyzer (2026-12-09); solution recorded 2026-11-15.

## Problem

A filesystem scan can produce thousands of distinct extensions. Filling an `NSPopUpButton`
with repeated `addItem(withTitle:)` calls hung the main thread: each call searched for an
existing item with that title before adding it. Separately, a SwiftUI Explore submenu containing
one button per extension made Command-Q take about 90 seconds. A process sample showed shortcut
routing rebuilding the menu, rather than a shutdown or memory-management problem.

## Pattern

Construct `NSMenuItem`s directly and install the array once. Rebuild only when the underlying
choice snapshot changes, not for every SwiftUI update. Keep a value-to-position mapping for
selection. Preserve the existing popup target/action wiring.

Adapted from `ExplorationTypePopup.updateNSView`:

```swift
let items = choices.map { choice in
    let item = NSMenuItem(title: choice.title, action: nil, keyEquivalent: "")
    item.toolTip = choice.title
    item.setAccessibilityLabel(choice.title)
    return item
}
popup.menu?.items = items
if let position = positions[selectedChoice] {
    popup.selectItem(at: position)
}
```

Bulk construction fixes the popup's insertion cost; it does not make an enormous main menu a
good interaction surface. In this app the owner removed the unbounded SwiftUI submenu and kept
filtering in the view's filter bar. Consider a searchable chooser for larger collections.
Do not assume replacing insertion also fixes menu validation or shortcut-routing work.

## Evidence and source

The recorded standalone timing for 16,000 popup items improved from 3.5 seconds to 0.07 seconds.
The quit sample attributed roughly 90% of main-thread time to menu rebuilding through
`routeKeyEquivalent`, `_checkMenusForKeyEvent` and `menuNeedsUpdate`. These are measurements from
that application and machine, not universal timings. No benchmark was rerun for extraction.

- Source: `/Users/sim/ProgrammingProjects/1-macOS/DiskSpaceAnalyzer/01_Project/DiskSpaceAnalyzer/Views/ExplorationControls.swift`
- Main-menu change: `/Users/sim/ProgrammingProjects/1-macOS/DiskSpaceAnalyzer/01_Project/DiskSpaceAnalyzer/DiskSpaceAnalyzerApp.swift`
- Record: `/Users/sim/ProgrammingProjects/1-macOS/DiskSpaceAnalyzer/docs/sessions/2026-11-15.md`

Complements [#03](03-appkit-controls.md): normal AppKit control wrappers still need bounded work.
