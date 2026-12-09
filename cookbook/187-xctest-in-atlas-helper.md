# 187 — Run app-hosted XCTest inside the Atlas helper, off the user's desktop

**Tags:** Atlas, AppAtlas, helper login, xcodebuild test-without-building, xctestrun, build-for-testing, TEST_HOST, app-hosted tests, no-control, atlas run, atlas environment

**Extracted from:** ClipSmart / Aloft (2026-12-09)

## The problem

App-hosted tests (`TEST_HOST`, `xcodebuild test`) launch the app on whoever's GUI session runs
them, which means the user's desktop. Under no-control rules every run needs fresh permission.
The Atlas helper is a separate login that is already authorized for app testing, but it **can't
read `~/ProgrammingProjects`** (owner-only), so you can't point `xcodebuild` at the project there.

## The fix

Build on your side; run only the prebuilt test products as the helper.

1. `build-for-testing` → `Build/Products/` holds the `.xctestrun` plus the app/test bundles.
   The `.xctestrun` uses `__TESTROOT__`-relative paths, so the folder is relocatable.
2. Zip it (one file keeps the Atlas manifest to one entry), copy it in, unzip it **as the helper**.
3. `atlas run -- xcodebuild test-without-building -xctestrun …` (max `--timeout 600`).
4. Clean up: rm the unzipped products and result bundles, `atlas cleanup --apply` rolls back the zip.

```sh
W=/private/tmp/myrun; P="$DD/Build/Products"
xcodebuild build-for-testing -scheme App -configuration Testing \
  -destination 'platform=macOS,arch=arm64' -derivedDataPath "$DD"
ditto -c -k --sequesterRsrc --keepParent "$P" $W/products.zip
cat > $W/m.toml <<T
[[files]]
source = "$W/products.zip"
target = "atlas-work/run/products.zip"
T
atlas environment $W/m.toml            # preview → planId; check operation = create
atlas environment apply PLAN_ID
atlas run --timeout 120 -- /usr/bin/ditto -x -k atlas-work/run/products.zip atlas-work/run/
atlas run --timeout 580 -- /usr/bin/xcodebuild test-without-building \
  -xctestrun atlas-work/run/Products/App_macosx27.2-arm64.xctestrun \
  -destination 'platform=macOS,arch=arm64' -parallel-testing-enabled NO \
  -resultBundlePath atlas-work/run/r.xcresult      # add -only-testing:Target/Suite to focus
# output comes back as JSON: .exitCode, .timedOut, .output (the full xcodebuild log)
atlas run -- /bin/rm -rf atlas-work/run/Products atlas-work/run/r.xcresult
atlas cleanup --apply
```

## Gotchas

- **Tests that read source files via `#filePath`** (source-scanning "this symbol is gone" tests)
  fail with EPERM in the helper: the paths baked in point into the owner-only project. Treat these
  as environment failures, or run just those on the desktop with permission.
- **Window placement/geometry tests** can differ: the helper has its own display size.
- Check `atlas readiness --tool xcodebuild` first; if it reports `unknown`, try
  `atlas run -- /usr/bin/xcodebuild -version`, which can still succeed.
- `atlas run` returns non-zero when the test run fails. Read `.exitCode` and `.timedOut` from
  the JSON; a test is green only on `** TEST EXECUTE SUCCEEDED **`.
- The helper keeps its own defaults/Keychain, so even a non-isolated test host can't touch the
  user's live data. Still prefer an isolated Testing configuration.
