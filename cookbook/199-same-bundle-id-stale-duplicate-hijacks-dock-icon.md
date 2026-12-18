# 199 · Stale app with the same bundle ID hijacks the Dock icon — killall Dock can't fix it

**Tags:** Dock icon stale, duplicate bundle identifier, CFBundleIdentifier collision, lsregister -u, app rename leftover, pre-rename build, killall Dock not working, iconservices cache, app switcher icon, Launch Services registration

**Extracted from:** CountClockWise (2026-12-18)

**Problem.** After an app rename (Clock → Count Clock Wise) the build folder still held the old
`Clock.app`. The freshly built app showed its **new** icon in Finder (Finder reads the bundle's
own `Info.plist` + `.icns`), but Dock and the application switcher kept the **old** icon —
through multiple `killall Dock` runs and even a full app relaunch. Both bundles shared
`CFBundleIdentifier` (`com.lucesumbrarum.Clock`), so Launch Services had **two registered apps
for one identity** and kept resolving the icon (and riskier things, like which bundle "owns"
the app) from the stale pre-rename copy.

**Diagnose before clearing caches** — a cache reset alone does *not* fix this, because the
duplicate registration is the source, not the cache:

```bash
# 1. Same bundle ID in both apps? → duplicate-identity conflict, not a cache issue
plutil -extract CFBundleIdentifier raw build/Old.app/Contents/Info.plist
plutil -extract CFBundleIdentifier raw build/New.app/Contents/Info.plist

# 2. Confirm the running instance is the bundle you think it is (ps comm, not command line)
ps -Ao pid,comm | grep "New.app"
```

**Fix: unregister + delete the stale duplicate, then reset caches, then relaunch.**

```bash
LSREG="/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
"$LSREG" -u "$PWD/build/Old.app"            # unregister the stale copy first
rm -rf "$PWD/build/Old.app"                # then delete it — don't leave it to re-register
rm -rf ~/Library/Caches/com.apple.iconservices ~/Library/Caches/com.apple.iconservices.store
find /private/var/folders -name com.apple.iconservices -maxdepth 4 -exec rm -rf {} + 2>/dev/null
find /private/var/folders -name com.apple.iconservices.store -maxdepth 4 -exec rm -rf {} + 2>/dev/null
killall Dock
osascript -e 'tell application id "<bundle.id>" to quit'   # graceful quit, then relaunch
open "$PWD/build/New.app"
```

**Verify:** the relaunched process path (`ps -Ao pid,comm`) plus the new icon visible in Dock
and the switcher. Icon Services rebuilds its caches automatically; no reboot needed.

## Gotchas
- **Renaming an app does not rename its identity.** Keep `CFBundleIdentifier` only if the app is
  a continuation of the same product (intentional here, to keep defaults/Launch-at-login data);
  then make sure no old build with that ID survives anywhere Launch Services can see it.
- **A stale sibling in the same folder is enough.** It doesn't need to have run recently —
  registration is enough for Launch Services to prefer it.
- Don't sign with a certificate *name* that contains non-ASCII characters passed through a
  shell variable pipeline in the same session (encoding mangling broke `codesign --sign` here);
  use the certificate hash from `security find-identity -v -p codesigning` instead.

## See also
- `128-macos-dock-icon-iconservices-cache-refresh.md` — the *generic placeholder* case: icon
  provably in the bundle but Launch Services serves a stale/generic entry. Same cache-reset
  commands, different diagnosis; check for duplicate bundle IDs first when a rename happened.
