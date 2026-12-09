# 189 — Enforce a window's minimum size when its NSHostingController has `sizingOptions = []`

**Tags:** NSHostingController, sizingOptions, contentMinSize, minSize, windowWillResize, live resize, NSWindowDelegate, AppKit SwiftUI window, sheet(item:), isPresented if let empty sheet

**Extracted from:** ClipSmart / Aloft (2026-12-09)

## The problem

An AppKit-owned window hosts SwiftUI via `NSWindow(contentViewController: NSHostingController(...))`.
To keep SwiftUI from resizing the window (window size is user-owned; fitted sheets or content
changes otherwise grow/shrink it), the controller sets `host.sizingOptions = []`. The window
also sets `contentMinSize = 480×360`.

Result: a user can drag the window far below the minimum (398×268 here), clipping the header
and toolbar buttons. `contentMinSize` reads back correctly in unit tests, so a test that only
asserts the property passes while the real drag fails.

## Why

With `sizingOptions = []` the hosting view contributes no constraint-based minimum, and AppKit
then did not honor `contentMinSize` during live resize (macOS 27.2). An otherwise identical
window with default `sizingOptions` stopped at its minimum. That A/B — same setup, one option
different — is the quickest proof. Reproduce with a real edge drag (Atlas `drag` works), not
an accessibility `AXSize` set: programmatic `setFrame` never honors min size anyway.

## The fix

Keep `sizingOptions = []` and clamp in the window delegate. It's explicit and unit-testable.

```swift
static let contentMinimum = NSSize(width: 480, height: 360)

// at creation
created.delegate = self
created.contentMinSize = Self.contentMinimum

// NSWindowDelegate — called for user live resize
func windowWillResize(_ sender: NSWindow, to frameSize: NSSize) -> NSSize {
    let minFrame = sender.frameRect(forContentRect: NSRect(origin: .zero,
                                                           size: Self.contentMinimum)).size
    return NSSize(width: max(frameSize.width, minFrame.width),
                  height: max(frameSize.height, minFrame.height))
}
```

Test the clamp directly: `controller.windowWillResize(window, to: NSSize(width: 261, height: 197))`
should equal the minimum frame size, and sizes above the floor pass through. Still verify once
with a real drag: the unit test cannot prove AppKit calls the delegate.

Alternative: `host.sizingOptions = [.minSize]` lets SwiftUI's `.frame(minWidth:minHeight:)` set
the floor without ideal-size resizing — but that couples the floor to whatever the root view
reports (gates, placeholders), so the delegate clamp is the more predictable choice.

## Related gotcha (same window, same day)

`.sheet(isPresented: $flag) { if let item = selected { … } }` can present before `selected` is
set and render an **empty sheet**. Use `.sheet(item: $editing) { item in … }` with one optional
state per sheet; set it to `nil` to dismiss programmatically.
