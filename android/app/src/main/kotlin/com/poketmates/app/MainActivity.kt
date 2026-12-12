package com.poketmates.app

import android.content.Intent
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin
import io.flutter.plugins.googlemobileads.NativeAdFactory

class MainActivity : FlutterActivity() {
    private var mediaHelper: PocketMediaSessionHelper? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Register custom NativeAdFactory for POKET Native Advanced Ads
        val factory: NativeAdFactory = PocketNativeAdFactory(layoutInflater)
        GoogleMobileAdsPlugin.registerNativeAdFactory(flutterEngine, "pocketNativeCardFactory", factory)

        // 🎧 Background Media Notification + Lock Screen Controls ("PoketMates")
        val mediaChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.poketmates.app/audio_media"
        )
        registerVoiceCallChannel(flutterEngine)
        mediaHelper = PocketMediaSessionHelper(applicationContext, mediaChannel)
        mediaChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "updateMediaState" -> {
                    val title = call.argument<String>("title") ?: "PoketMates Audio"
                    val artist = call.argument<String>("artist") ?: "PoketMates Played"
                    val isPlaying = call.argument<Boolean>("isPlaying") ?: false
                    mediaHelper?.updateMediaState(title, artist, isPlaying)
                    result.success(null)
                }
                "stopMediaNotification" -> {
                    mediaHelper?.stopMediaNotification()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun registerVoiceCallChannel(flutterEngine: FlutterEngine) {
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.poketmates.app/voice_call"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "startCall" -> {
                    try {
                        val intent = Intent(this, VoiceCallService::class.java).apply {
                            putExtra(VoiceCallService.EXTRA_TITLE, call.argument<String>("title"))
                            putExtra(VoiceCallService.EXTRA_TEXT, call.argument<String>("text"))
                        }
                        ContextCompat.startForegroundService(this, intent)
                        result.success(true)
                    } catch (e: Exception) {
                        // Never let a service-start failure break the call itself.
                        result.success(false)
                    }
                }
                "stopCall" -> {
                    try {
                        startService(Intent(this, VoiceCallService::class.java).apply {
                            action = VoiceCallService.ACTION_STOP
                        })
                    } catch (_: Exception) {
                    }
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        mediaHelper?.dispose()
        mediaHelper = null
        // Unregister factory on cleanup to prevent memory leaks
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "pocketNativeCardFactory")
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
