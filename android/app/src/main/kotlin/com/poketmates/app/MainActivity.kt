package com.poketmates.app

import android.content.Context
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

        // 🧩 Home Screen Widget Payload Channel
        val widgetChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.poketmates.app/home_widget"
        )
        widgetChannel.setMethodCallHandler { call, result ->
            if (call.method == "saveWidgetPayload") {
                val prefs = applicationContext.getSharedPreferences(
                    PocketMatesHomeWidgetProvider.PREFS_NAME,
                    Context.MODE_PRIVATE
                )
                prefs.edit()
                    .putString("pm_widget_badge", call.argument<String>("badge") ?: "DAILY VOCAB")
                    .putString("pm_widget_title", call.argument<String>("title") ?: "Resilient")
                    .putString("pm_widget_subtitle", call.argument<String>("subtitle") ?: "")
                    .putString("pm_widget_items_json", call.argument<String>("itemsJson") ?: "[]")
                    .apply()
                PocketMatesHomeWidgetProvider.updateAllWidgets(applicationContext)
                result.success(true)
            } else {
                result.notImplemented()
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
