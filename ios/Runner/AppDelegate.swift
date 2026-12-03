import UIKit
import Flutter
import UserNotifications
import MediaPlayer
import AVFoundation

@main
@objc class AppDelegate: FlutterAppDelegate {
  private var audioMediaChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }
    application.registerForRemoteNotifications()
    GeneratedPluginRegistrant.register(with: self)

    if let controller = window?.rootViewController as? FlutterViewController {
      let mediaChannel = FlutterMethodChannel(
        name: "com.poketmates.app/audio_media",
        binaryMessenger: controller.binaryMessenger
      )
      self.audioMediaChannel = mediaChannel
      setupRemoteCommandCenter(channel: mediaChannel)

      mediaChannel.setMethodCallHandler { [weak self] call, result in
        if call.method == "updateMediaState",
           let args = call.arguments as? [String: Any] {
          let title = args["title"] as? String ?? "PoketMates Audio"
          let artist = args["artist"] as? String ?? "PoketMates Played"
          let isPlaying = args["isPlaying"] as? Bool ?? false
          self?.updateNowPlaying(title: title, artist: artist, isPlaying: isPlaying)
          result(nil)
        } else if call.method == "stopMediaNotification" {
          MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
          result(nil)
        } else {
          result(FlutterMethodNotImplemented)
        }
      }

      let widgetChannel = FlutterMethodChannel(
        name: "com.poketmates.app/home_widget",
        binaryMessenger: controller.binaryMessenger
      )
      widgetChannel.setMethodCallHandler { call, result in
        if call.method == "saveWidgetPayload",
           let args = call.arguments as? [String: Any] {
          let defaults = UserDefaults(suiteName: "group.com.poketmates.app") ?? UserDefaults.standard
          defaults.set(args["title"] as? String ?? "", forKey: "pm_widget_title")
          defaults.set(args["subtitle"] as? String ?? "", forKey: "pm_widget_subtitle")
          defaults.set(args["badge"] as? String ?? "", forKey: "pm_widget_badge")
          defaults.set(args["itemsJson"] as? String ?? "[]", forKey: "pm_widget_items_json")
          defaults.synchronize()
          result(true)
        } else {
          result(FlutterMethodNotImplemented)
        }
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func setupRemoteCommandCenter(channel: FlutterMethodChannel) {
    let commandCenter = MPRemoteCommandCenter.shared()
    commandCenter.playCommand.isEnabled = true
    commandCenter.playCommand.addTarget { _ in
      channel.invokeMethod("onPlay", arguments: nil)
      return .success
    }
    commandCenter.pauseCommand.isEnabled = true
    commandCenter.pauseCommand.addTarget { _ in
      channel.invokeMethod("onPause", arguments: nil)
      return .success
    }
    commandCenter.nextTrackCommand.isEnabled = true
    commandCenter.nextTrackCommand.addTarget { _ in
      channel.invokeMethod("onNext", arguments: nil)
      return .success
    }
    commandCenter.previousTrackCommand.isEnabled = true
    commandCenter.previousTrackCommand.addTarget { _ in
      channel.invokeMethod("onPrevious", arguments: nil)
      return .success
    }
  }

  private func updateNowPlaying(title: String, artist: String, isPlaying: Bool) {
    try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: [.allowBluetooth, .allowBluetoothA2DP])
    try? AVAudioSession.sharedInstance().setActive(true)
    var info: [String: Any] = [
      MPMediaItemPropertyTitle: title,
      MPMediaItemPropertyArtist: artist,
      MPMediaItemPropertyAlbumTitle: "PoketMates Played",
      MPNowPlayingInfoPropertyPlaybackRate: isPlaying ? 1.0 : 0.0,
    ]
    MPNowPlayingInfoCenter.default().nowPlayingInfo = info
  }
}
