# Apple / WorkTweaks — notes for later sessions

This workspace holds **WorkTweaks** (Xcode project `worse_query.xcodeproj`,
Swift + the worse_query C escape) plus `rust-core/` (a Rust FFI crate whose
`.a` is already committed as `worse_query/WorkTweaksBackupFFI.xcframework`).

## How it builds

- The build is **external**: `.github/workflows/build-ipa.yml` runs
  `xcodebuild` on macOS and produces an unsigned IPA. There is no
  `luros-project.json` build script, so `luros_project_build` cannot build
  this project on the device (no Xcode, no macOS).
- A prebuilt unsigned IPA is kept at the repo root
  (`WorkTweaks-unsigned-ipa.zip`). `luros_package_install` installs an
  `.ipa` (signed with ldid) but that is a *local* test only: the app's
  escape needs an App Group entitlement the sideload signature does not
  provide, so most features will not work that way.
- Editing Swift here is verified by reading the code, not by compiling it.
  Say so in the reply; never claim a build or a device test that did not
  happen.

## Supported range

- iOS **16 through 27** is the supported range (`SupportInfo`).
  iOS 16/17/18/26 are *partial* (App Data + Airlift); iOS 27 is full.
  A build not listed by name opens too, in partial mode, as long as its
  major version is 16–27.
- The escape's flag word is **not** pinned to a major version: every grant
  walks `WorseQueryFlagVariant` (standard, then the iOS 26 extended word)
  and keeps the first accepted, caching it for the session
  (`SandboxBridge.swift`, `WorseQueryGrantState`). Do not reintroduce
  `majorVersion == 26` style pins.
- MobileGestalt is read from and written to the system cache path in
  `MGPaths` (same path on every iOS version); writes are in-place on the
  same inode and are refused unless the current file can be read back.

## Conventions

- `worse_query/` is the Xcode target folder; the target is still named
  `worse_query`, the display name is WorkTweaks. Do not rename it.
- New Swift files must be added to `worse_query.xcodeproj/project.pbxproj`
  (both the PBXFileReference/PBXBuildFile groups and the Sources phase).
