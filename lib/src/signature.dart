import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// APK signing certificate bytes and common digest formats.
final class Signature {
  /// Creates a signature wrapper from the raw signing certificate bytes.
  Signature(Uint8List bytes) : _bytes = Uint8List.fromList(bytes);

  final Uint8List _bytes;

  /// Raw X.509 signing certificate bytes returned by Android.
  Uint8List get bytes => Uint8List.fromList(_bytes);

  /// SHA-1 digest in lower-case hex format.
  String get sha1hex => _hex(sha1.convert(_bytes).bytes);

  /// SHA-256 digest in lower-case hex format.
  String get sha256hex => _hex(sha256.convert(_bytes).bytes);

  /// MD5 digest in lower-case hex format.
  String get md5hex => _hex(md5.convert(_bytes).bytes);

  static String _hex(List<int> bytes) {
    return bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  }
}
