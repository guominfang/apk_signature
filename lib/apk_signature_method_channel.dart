import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'apk_signature_platform_interface.dart';

/// An implementation of [ApkSignaturePlatform] that uses method channels.
class MethodChannelApkSignature extends ApkSignaturePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('apk_signature');

  @override
  Future<Uint8List?> appSignature() {
    return methodChannel.invokeMethod<Uint8List>('appSignature');
  }
}
