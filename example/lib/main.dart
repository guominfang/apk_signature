import 'dart:async';

import 'package:apk_signature/apk_signature.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _signatureInfo = 'Loading signature...';
  final _apkSignaturePlugin = ApkSignature();

  @override
  void initState() {
    super.initState();
    initSignatureState();
  }

  Future<void> initSignatureState() async {
    String signatureInfo;
    try {
      final signature = await _apkSignaturePlugin.signature;
      signatureInfo = switch (signature) {
        null => 'No APK signature found.',
        _ =>
          'SHA-1: ${signature.sha1hex}\n'
              'SHA-256: ${signature.sha256hex}\n'
              'MD5: ${signature.md5hex}',
      };
    } on PlatformException catch (e) {
      signatureInfo = 'Failed to get APK signature: ${e.message ?? e.code}';
    }

    if (!mounted) return;

    setState(() {
      _signatureInfo = signatureInfo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('APK Signature example')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(child: Text(_signatureInfo)),
        ),
      ),
    );
  }
}
