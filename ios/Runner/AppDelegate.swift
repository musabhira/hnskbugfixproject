import UIKit
import Flutter
import UserNotifications
import MediaPlayer
import AVFoundation

@main
@objc class AppDelegate: FlutterAppDelegate {
  private var audioMediaChannel: FlutterMethodChannel?
  private var voiceCallChannel: FlutterMethodChannel?
  /// True while a WebRTC voice call is live. The media/now-playing code must NOT
  /// switch the shared AVAudioSession to .playback in that window (it mutes the mic).
  private var isVoiceCallActive = false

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
    }

    if let controller = window?.rootViewController as? FlutterViewController {
      let callChannel = FlutterMethodChannel(
        name: "com.poketmates.app/voice_call",
        binaryMessenger: controller.binaryMessenger
      )
      self.voiceCallChannel = callChannel
      callChannel.setMethodCallHandler { [weak self] call, result in
        switch call.method {
        case "startCall":
          self?.isVoiceCallActive = true
          self?.applyVoiceCallAudioSession()
          result(true)
        case "stopCall":
          self?.isVoiceCallActive = false
          try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
          result(true)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }

    // If anything (ads, another plugin, an interruption) pulls the session away
    // from playAndRecord/voiceChat during a call, put it back immediately.
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleAudioRouteChange(_:)),
      name: AVAudioSession.routeChangeNotification,
      object: nil
    )
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleAudioInterruption(_:)),
      name: AVAudioSession.interruptionNotification,
      object: nil
    )

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// Voice-call audio session: playAndRecord + voiceChat gives hardware echo
  /// cancellation, earpiece routing and keeps the mic alive.
  private func applyVoiceCallAudioSession() {
    let session = AVAudioSession.sharedInstance()
    do {
      try session.setCategory(
        .playAndRecord,
        mode: .voiceChat,
        options: [.allowBluetooth]
      )
      try session.setActive(true)
    } catch {
      NSLog("PoketMates: failed to apply voice-call audio session: \(error)")
    }
  }

  @objc private func handleAudioRouteChange(_ note: Notification) {
    guard isVoiceCallActive else { return }
    let session = AVAudioSession.sharedInstance()
    if session.category != .playAndRecord {
      DispatchQueue.main.async { [weak self] in self?.applyVoiceCallAudioSession() }
    }
  }

  @objc private func handleAudioInterruption(_ note: Notification) {
    guard isVoiceCallActive,
          let raw = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
          AVAudioSession.InterruptionType(rawValue: raw) == .ended else { return }
    applyVoiceCallAudioSession()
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
    // Never override the session while a voice call is live: .playback would
    // mute the microphone and kill the WebRTC audio path.
    if !isVoiceCallActive {
      try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: [.allowBluetooth, .allowBluetoothA2DP])
      try? AVAudioSession.sharedInstance().setActive(true)
    }
    let info: [String: Any] = [
      MPMediaItemPropertyTitle: title,
      MPMediaItemPropertyArtist: artist,
      MPMediaItemPropertyAlbumTitle: "PoketMates Played",
      MPNowPlayingInfoPropertyPlaybackRate: isPlaying ? 1.0 : 0.0,
    ]
    MPNowPlayingInfoCenter.default().nowPlayingInfo = info
  }
}
