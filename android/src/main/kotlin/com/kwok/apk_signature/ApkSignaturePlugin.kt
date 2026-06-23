package com.kwok.apk_signature

import android.content.Context
import android.content.pm.PackageManager
import android.content.pm.Signature
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** ApkSignaturePlugin */
class ApkSignaturePlugin :
    FlutterPlugin,
    MethodCallHandler {
    // The MethodChannel that will the communication between Flutter and native Android
    //
    // This local reference serves to register the plugin with the Flutter Engine and unregister it
    // when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel
    private lateinit var applicationContext: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        applicationContext = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "apk_signature")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(
        call: MethodCall,
        result: Result
    ) {
        when (call.method) {
            "appSignature" -> {
                try {
                    result.success(getAppSignature())
                } catch (e: Exception) {
                    result.error("SIGNATURE_ERROR", e.message, null)
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun getAppSignature(): ByteArray? {
        val packageManager = applicationContext.packageManager
        val packageName = applicationContext.packageName
        val signature = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            getSignatureFromSigningInfo(packageManager, packageName)
        } else {
            getSignatureLegacy(packageManager, packageName)
        }

        return signature?.toByteArray()
    }

    private fun getSignatureFromSigningInfo(
        packageManager: PackageManager,
        packageName: String
    ): Signature? {
        val packageInfo = packageManager.getPackageInfo(
            packageName,
            PackageManager.GET_SIGNING_CERTIFICATES
        )
        val signingInfo = packageInfo.signingInfo ?: return null
        val signatures = if (signingInfo.hasMultipleSigners()) {
            signingInfo.apkContentsSigners
        } else {
            signingInfo.apkContentsSigners.takeIf { it.isNotEmpty() }
                ?: signingInfo.signingCertificateHistory
        }

        return signatures.firstOrNull()
    }

    @Suppress("DEPRECATION")
    private fun getSignatureLegacy(
        packageManager: PackageManager,
        packageName: String
    ): Signature? {
        val packageInfo = packageManager.getPackageInfo(packageName, PackageManager.GET_SIGNATURES)
        return packageInfo.signatures?.firstOrNull()
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
