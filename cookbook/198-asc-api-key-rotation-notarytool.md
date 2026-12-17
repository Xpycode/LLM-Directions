# 198 — Rotating an App Store Connect API key behind notarytool profiles

**Tags:** notarytool, store-credentials, keychain profile, App Store Connect, API key, rotation, notarization, ASC, .p8, key-id, issuer-id, privacy scan

**Extracted from:** CountClockWise (2026-12-17); credentials vault `~/ProgrammingProjects/99-AUTH`.

## The problem

A direct-download macOS app notarizes through Apple's notary service, and `notarytool`
authenticates with an App Store Connect API key (`.p8` + Key ID + Issuer ID). When the Key ID and
Issuer ID leak into public repos (two of three auth factors), the durable fix is **rotating the
key**, not scrubbing history — the third factor (the `.p8`) was never published, but old commits,
tags that must not be deleted (they carry release artifacts), and frozen verification baselines
keep the identifiers reachable forever.

## The gotchas

- **Notary profiles are invisible to `security dump-keychain`.** Stored `store-credentials`
  profiles do not appear as `com.apple.gke.notary.tool` services in a keychain dump, so "no
  profiles found" there proves nothing. Inventory profiles by *probing known names*:
  `xcrun notarytool history --keychain-profile <name>` succeeds or errors per profile.
- **Rotation must re-store *every* profile that uses the old key**, on *every* Mac that notarizes.
  Revoke the old key only after that; a revoked key silently breaks all remaining profiles.
- **Never hardcode the new Key ID in a public repo.** That recreates the exposure. In scripts,
  auto-detect the vault's newest key instead:
  `key="${NOTARY_KEY:-$(ls -t ~/ProgrammingProjects/99-AUTH/AuthKey_*.p8 | head -1)}"`.
- **Key ID + Issuer ID belong in the privacy scan patterns** (`private/privacy-patterns.txt`), so a
  future accidental publication fails `scripts/privacy-scan.sh` before push. The Issuer ID is
  permanent for the team; add new Key IDs as they are created.

## The rotation flow (one prepared Terminal script, secrets stay out of chat)

1. Create the new key in App Store Connect (Users and Access → Integrations → App Store Connect
   API, role *Developer*), download the `.p8` into the vault, `chmod 600`.
2. From a `.command` script opened in the user's Terminal (cookbook #183 interaction): prompt for
   the `.p8` path (default: newest `AuthKey_*.p8` that is not the old key), read Key ID and Issuer
   ID hidden, validate shapes (10 chars / UUID), then for each profile:

   ```bash
   xcrun notarytool store-credentials "$PROFILE" \
     --key "$P8" --key-id "$KEY_ID" --issuer "$ISSUER"   # then verify:
   xcrun notarytool history --keychain-profile "$PROFILE" >/dev/null 2>&1 \
     || echo "verification FAILED for $PROFILE"
   ```

   Validate the script with a `CLOCK_NOTARY_DRYRUN=1`-style mode and dummy values first; failure of
   one profile must not stop the others, and bad input must save nothing.
3. Other Macs re-run the same script (Syncthing carries vault + script); only then revoke the old
   key in App Store Connect.
4. Fix scripts that referenced the old key *file* directly — functional references break on
   revocation; instructional comments in dirty worktrees are flagged, not edited.
