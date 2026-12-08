# 186 — Agent apps: standard shortcuts need self-handled key equivalents

**Tags:** LSUIElement, agent app, no menu bar, performKeyEquivalent, key equivalent, Command-A, Command-W, Command-Comma, selectAll, performClose, NSWindow, NSTextField, non-activating panel, menu key equivalent, accessibility

**Extracted from:** SmallDictionary (2026-12-08)

## The problem

In a menu-bar-less agent app (`LSUIElement` + `.accessory`, e.g. a hotkey panel), the
standard editing/window shortcuts silently stop working:

- **Command-A** no longer selects all in a text field.
- **Command-Comma** no longer opens Settings (there is no app menu → no Preferences item).
- **Command-W** no longer closes a window (no File → Close item).

The menu-key-equivalent path is what normally delivers these; with no menu bar — and the
app never becoming the active application when its panel is a non-activating `NSPanel` —
nothing in the chain answers them. The keys may arrive as a text command
(`control:textView:doCommandBy:`) or not at all, depending on the first responder.

## The fix

Answer the equivalents yourself, on the exact object that owns the action:

- **Text field shortcuts** → subclass `NSTextField`, override `performKeyEquivalent(with:)`.
- **Window shortcuts** → subclass `NSWindow`, override `performKeyEquivalent(with:)`.
- Belt-and-braces: also handle the same selectors in the field editor's
  `control(_:textView:doCommandBy:)` delegate, in case AppKit delivers the key as a text
  command instead of an equivalent.

Match the exact modifier set (`.command` only) so you never swallow broader user chords,
and route to the same action as the visible affordance (gear button, traffic light) so
behavior stays identical.

## Code (SmallDictionary's field)

```swift
final class PanelSearchField: NSTextField {
    var onSettingsCommand: (() -> Void)?   // Command-Comma action

    override func performKeyEquivalent(with event: NSEvent) -> Bool {
        let modifiers = event.modifierFlags.intersection([.command, .option, .control, .shift])
        guard modifiers == .command else {
            return super.performKeyEquivalent(with: event)
        }
        switch event.charactersIgnoringModifiers?.lowercased() {
        case "a":                       // select all — no Edit menu exists
            if let editor = currentEditor() {
                editor.selectAll(nil)
            } else if let window, window.makeFirstResponder(self) {
                currentEditor()?.selectAll(nil)
            }
            return true
        case ",":                       // Preferences — no app menu exists
            onSettingsCommand?()
            return true
        default:
            return super.performKeyEquivalent(with: event)
        }
    }
}

// Window-level variant (settings window): Command-W === red traffic light
final class SettingsWindow: NSWindow {
    override func performKeyEquivalent(with event: NSEvent) -> Bool {
        let modifiers = event.modifierFlags.intersection([.command, .option, .control, .shift])
        if modifiers == .command, event.charactersIgnoringModifiers?.lowercased() == "w" {
            performClose(self)          // same path as Escape / traffic light
            return true
        }
        return super.performKeyEquivalent(with: event)
    }
}
```

Delegate fallback (only fires if the key arrives as a text command instead):

```swift
func control(_ control: NSControl, textView: NSTextView,
             doCommandBy commandSelector: Selector) -> Bool {
    switch commandSelector {
    case #selector(NSResponder.selectAll(_:)):
        textView.selectAll(nil)
        return true
    default:
        return false                    // never break normal editing (caret, Escape)
    }
}
```

## Gotchas

- Test on a real running app in every case where focus differs: field editor active,
  field unfocused, panel visible vs hidden. `performKeyEquivalent` is consulted through
  the key window's view hierarchy, so unfocused-field handling needs the
  `makeFirstResponder` hop shown above.
- If a SwiftUI container hosts the AppKit control, a root-level `.onKeyPress` fallback
  (the way Escape is often handled) is unreliable for command chords with an
  AppKit first responder — don't rely on it as the only path.
- Related: #08 (keyboard-shortcut tiers), #116 (bare-key shortcut vs focused TextField),
  #185 (tips in non-activating panels).
