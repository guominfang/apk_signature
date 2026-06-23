import 'dart:typed_data';

import 'package:apk_signature/apk_signature.dart';
import 'package:apk_signature/apk_signature_method_channel.dart';
import 'package:apk_signature/apk_signature_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockApkSignaturePlatform
    with MockPlatformInterfaceMixin
    implements ApkSignaturePlatform {
  @override
  Future<Uint8List?> appSignature() =>
      Future.value(Uint8List.fromList([1, 2, 3]));
}

void main() {
  final ApkSignaturePlatform initialPlatform = ApkSignaturePlatform.instance;

  test('$MethodChannelApkSignature is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelApkSignature>());
  });

  test('signature wraps platform bytes', () async {
    final apkSignaturePlugin = ApkSignature();
    final fakePlatform = MockApkSignaturePlatform();
    ApkSignaturePlatform.instance = fakePlatform;

    final signature = await apkSignaturePlugin.signature;

    expect(signature, isNotNull);
    expect(signature!.bytes, [1, 2, 3]);
  });

  test('signature exposes certificate hashes', () {
    final signature = Signature(Uint8List.fromList([1, 2, 3]));

    expect(signature.sha1hex, '7037807198c22a7d2b0807371d763779a84fdfcf');
    expect(
      signature.sha256hex,
      '039058c6f2c0cb492c533b0a4d14ef77cc0f78abccced5287d84a1a2011cfb81',
    );
    expect(signature.md5hex, '5289df737df57326fcdd22597afb1fac');
  });

  test('check returns true outside Android', () async {
    final apkSignaturePlugin = ApkSignature();
    final fakePlatform = MockApkSignaturePlatform();
    ApkSignaturePlatform.instance = fakePlatform;

    expect(
      await apkSignaturePlugin.check(androidSha1Hex: 'not-a-real-sha1'),
      true,
    );
  });
}
