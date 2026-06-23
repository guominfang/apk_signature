import 'dart:typed_data';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'apk_signature_method_channel.dart';

abstract class ApkSignaturePlatform extends PlatformInterface {
  /// Constructs a ApkSignaturePlatform.
  ApkSignaturePlatform() : super(token: _token);

  static final Object _token = Object();

  static ApkSignaturePlatform _instance = MethodChannelApkSignature();

  /// The default instance of [ApkSignaturePlatform] to use.
  ///
  /// Defaults to [MethodChannelApkSignature].
  static ApkSignaturePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ApkSignaturePlatform] when
  /// they register themselves.
  static set instance(ApkSignaturePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<Uint8List?> appSignature() {
    throw UnimplementedError('appSignature() has not been implemented.');
  }
}
