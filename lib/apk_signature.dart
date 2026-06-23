import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'apk_signature_platform_interface.dart';
import 'src/signature.dart';

export 'src/signature.dart';

class ApkSignature {
  /// Get the Android APK signing certificate [Signature].
  Future<Signature?> get signature async {
    final bytes = await ApkSignaturePlatform.instance.appSignature();
    if (bytes == null) return null;
    return Signature(bytes);
  }

  /// Check whether the Android APK SHA-1 signature matches [androidSha1Hex].
  FutureOr<bool> check({required String androidSha1Hex}) async {
    if (kIsWeb) return true;
    if (!Platform.isAndroid) return true;

    final sign = await signature;
    if (sign == null) return false;

    return sign.sha1hex == _normalizeHex(androidSha1Hex);
  }

  String _normalizeHex(String value) {
    return value.replaceAll(':', '').replaceAll(' ', '').trim().toLowerCase();
  }
}
