import 'package:apk_signature/apk_signature.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('APK signature can be read', (WidgetTester tester) async {
    final plugin = ApkSignature();
    final signature = await plugin.signature;

    expect(signature, isNotNull);
    expect(signature!.sha1hex.length, 40);
    expect(signature.sha256hex.length, 64);
    expect(signature.md5hex.length, 32);
  });
}
