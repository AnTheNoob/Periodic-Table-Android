# Periodic Table Offline App (decoded)

This repository contains an Apktool decode of the Android app `io.periodictable.offline`. It is useful for inspecting and making small changes to the packaged app, but it is **not the original Android source project**. The Android wrapper is Smali; the original Java/Kotlin source, Gradle files, and signing key are not available.

## Contents

- `AndroidManifest.xml` — decoded manifest. Debugging and Android backups are disabled in this working copy.
- `smali/` and `smali_classes2/` — disassembled DEX code for the Android wrapper.
- `assets/site/` — bundled website, including element pages, chemistry tools, styles, scripts, fonts, and images.
- `res/` — decoded Android resources.
- `original/` — manifest and APK signing metadata retained by Apktool for reference. These signatures do not sign a rebuilt APK.
- `apktool.yml` — Apktool decode metadata.

The website is bundled locally, though some pages include external advertising and analytics scripts and can make network requests.

## Build

Requires Apktool and a compatible Android resource toolchain. From this directory:

```sh
apktool b . -o build/periodic-table-unsigned.apk
```

The build output is unsigned and cannot be distributed as the original signed app. The original signing key cannot be recovered from an APK.

The decoded tree was checked with Apktool 2.7.0-dirty. DEX assembly succeeded, but resource compilation failed in `aapt` with `First type is not attr`. A successful rebuild has not been verified; newer or different Apktool/resource toolchains may be needed.

## Provenance

The source APK was `Periodic Table.apk` and is not included in this repository. Its SHA-256 is:

```text
7baa12910a00b151f888991059a31cbee1520e74082f3abfc05d834d970e94aa
```

## Notes for changes

Keep generated build output and signing materials out of version control. The `assets/site/` files are packaged website output, not maintainable source modules; edits there should be made carefully and checked against linked local assets. There is no automated test suite in this decoded project.
