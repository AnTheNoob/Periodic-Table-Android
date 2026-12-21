# Periodic Table Android

An offline periodic table app built around an Android WebView. This repository contains a decoded APK, not the original Android source project: the Android wrapper is Smali, and the original Java/Kotlin sources, Gradle project, and signing key are unavailable.

## Project layout

```text
.
├── AndroidManifest.xml       # Decoded Android manifest
├── apktool.yml               # Apktool decode/build metadata
├── assets/site/              # Web content loaded by the app's WebView
├── original/                 # Decode provenance and APK signing metadata
├── res/                      # Decoded Android resources
├── smali/                    # First DEX disassembly
├── smali_classes2/           # Second DEX disassembly
└── scripts/build-apk.sh      # Reproducible unsigned APK build command
```

The WebView entry point is `assets/site/index.html`. Its location matches the `file:///android_asset/site/` URL used by the decoded Android wrapper.

## Build

Install Apktool and a compatible Android resource toolchain, then run:

```sh
./scripts/build-apk.sh
```

The unsigned APK is written to `build/periodic-table-unsigned.apk`. To choose another output path:

```sh
./scripts/build-apk.sh /path/to/output.apk
```

This project was previously checked with Apktool 2.7.0-dirty. DEX assembly succeeded, but resource compilation failed in `aapt` with `First type is not attr`. A successful rebuild has not been verified; another Apktool/resource-toolchain combination may be needed. The generated APK is unsigned and cannot be distributed as the original app. The original signing key cannot be recovered from the APK.

## Provenance and limitations

The source APK was `Periodic Table.apk` and is not included. Its SHA-256 is:

```text
7baa12910a00b151f888991059a31cbee1520e74082f3abfc05d834d970e94aa
```

`assets/site/` contains packaged website output rather than maintainable source modules. Some pages include external advertising or analytics scripts and may make network requests. There is no automated test suite or original Gradle project in this decoded repository.

`original/` retains manifest and signing metadata for reference; those files do not provide the private key needed to sign a rebuilt app.

## Contributing

Keep generated build output and signing materials out of version control. Make web-content changes under `assets/site/` and preserve the linked local files and relative paths used by the pages.
