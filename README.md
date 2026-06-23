# apk_signature

A Flutter plugin for reading the Android APK signing certificate and calculating common signature hashes.

## Features

- Reads the current Android app signing certificate bytes.
- Exposes SHA-1, SHA-256, and MD5 hashes as lower-case hex strings.
- Provides a convenience `check` method for validating an expected Android SHA-1 value.

## Usage

```dart
import 'package:apk_signature/apk_signature.dart';

final apkSignature = ApkSignature();
final signature = await apkSignature.signature;

if (signature != null) {
  print('SHA-1: ${signature.sha1hex}');
  print('SHA-256: ${signature.sha256hex}');
  print('MD5: ${signature.md5hex}');
}
```

Validate the Android SHA-1 signature:

```dart
final valid = await apkSignature.check(
  androidSha1Hex: 'AA:BB:CC:DD:...',
);
```

`check` normalizes the input by removing `:` and spaces, then compares it as lower-case hex. On Web and non-Android platforms, `check` returns `true` so the Android-only validation does not block other platforms.

## Notes

This plugin currently exposes a single `Signature?`. For APKs with multiple current signers, the Android implementation returns the first signing certificate. A future API can add `signatures` if full multi-signer support is needed.
