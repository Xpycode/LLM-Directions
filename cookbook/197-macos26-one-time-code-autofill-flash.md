# 197 — Stop macOS 26's one-time-code AutoFill menu flashing under a launcher/search field

**Tags:** AutoFill, NSAutoFillRequiresTextContentTypeForOneTimeCodeOnMac, oneTimeCode, NSTextContentType, SPRoundedWindow, SafariPlatformSupport, NSRemoteView, NSPanel, launcher, search field flash, Info.plist

**Extracted from:** SmallDictionary (2026-12-11)

## Problem

A hotkey launcher panel (borderless `NSPanel`, search `NSTextField` focused on summon) "flashes
downward" for a split second on the **first summon after launch**, as if text had been typed.
Intermittent (≈ 2–3 in 7 fresh launches), never on later summons. Nothing in the app's own height
math or window frame changes.

## Cause

Since **macOS 26**, every app that accepts text gets **Security Code AutoFill** for one-time codes
that Messages/Mail detected. When a text field gains focus, AppKit can present the AutoFill menu
next to the insertion point. Briefly. Even when there is nothing to offer. It is an in-process
window at pop-up-menu level, so it reads as "your panel grew":

```
class=SPRoundedWindow level=101 frame=(…, 312×237) content=NSRemoteView
bundle=/System/Library/PrivateFrameworks/SafariPlatformSupport.framework
```

Turning off `isAutomaticTextCompletionEnabled` or the window's `animationBehavior` does **not** stop it.

## Fix: one Info.plist key (documented, macOS 26+)

```xml
<key>NSAutoFillRequiresTextContentTypeForOneTimeCodeOnMac</key>
<true/>
```

XcodeGen (`project.yml` → `info.properties`):

```yaml
        # macOS 26+ offers one-time-code AutoFill in every text field; its menu
        # flashed under the search field on first summon. Opt out.
        NSAutoFillRequiresTextContentTypeForOneTimeCodeOnMac: true
```

With it, only fields whose `contentType = .oneTimeCode` get the menu. Older macOS ignores the key.
Apps that never take verification codes (launchers, dictionaries, search panels, palettes) should
set it.

## How it was diagnosed (reusable)

The flash lasts ~25 ms, too short to screenshot. Two probes found it:

1. **External window poller** (no permissions needed for bounds): poll
   `CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID)` every 2 ms, filter by owner
   name, print number/layer/frame on every change. It showed a second window of the app at layer
   101, not the panel resizing.
2. **In-process identification**: after summon, for ~1 s match the app's own CG window numbers to
   `NSApp.window(withWindowNumber:)` and log `type(of:)`, `contentView` class, and
   `Bundle(for: type(of: window)).bundlePath`. The framework path names the culprit.

Before/after verification: run fresh launch → first summon N times under the poller and count
layer-101 windows (3/7 before, 0/9 after).

Related: #65 / #123 (non-activating `NSPanel` HUDs). The same key applies to any of them with a text field.
