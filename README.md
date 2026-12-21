# Periodic Table Android

An offline periodic table app for Android. This repository uses the decoded APK files as its source code: the Android wrapper is Smali, the app resources are under `res/`, and the WebView content is under `assets/site/`.

## Download

Download **Periodic Table.apk** from the [latest GitHub Release](https://github.com/AnTheNoob/Periodic-Table-Android/releases/latest) and install it on an Android device. The APK in the release is the supplied app binary.

## Source layout

- `AndroidManifest.xml` — Android app manifest
- `smali/` and `smali_classes2/` — decoded Android bytecode
- `res/` — decoded Android resources
- `assets/site/` — bundled website loaded by the app's WebView
- `apktool.yml` — Apktool metadata
- `original/` — decode provenance and APK signing metadata

The WebView loads `file:///android_asset/site/index.html`, which corresponds to `assets/site/index.html` in this repository. This is a decoded APK project, not the original Java/Kotlin and Gradle project. Some web assets are packaged output.

## Rebuild

With Apktool and a compatible Android resource toolchain installed, run:

```sh
./scripts/build-apk.sh
```

The script writes an unsigned APK to `build/periodic-table-unsigned.apk`. Rebuilding this decoded project may require a different Apktool/resource toolchain; Apktool 2.7.0-dirty with the available `aapt` has reported `First type is not attr!`. A rebuilt unsigned APK is not the same as the signed release APK.

## Notes

The signing key used for the supplied APK is not included, and cannot be recovered from the APK. Keep signing keys and generated build files out of version control. Some pages include external advertising or analytics scripts and may make network requests.
