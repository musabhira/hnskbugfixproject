package com.poketmates.app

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

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        mediaHelper?.dispose()
        mediaHelper = null
        // Unregister factory on cleanup to prevent memory leaks
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "pocketNativeCardFactory")
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
