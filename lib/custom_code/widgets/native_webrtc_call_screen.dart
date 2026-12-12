import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:ui' as ui;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/ads/pocket_ad_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_call_service.dart';

export 'package:pocket_mates_app/custom_code/services/pocket_voice_call_service.dart'
    show PocketAudioCallFeatureService;

/// 🎙️ Random / direct peer-to-peer voice call for spoken English practice.
///
/// * Matchmaking is atomic on the server (`match_random_voice_user`).
/// * Signaling runs on a per-room Realtime channel `call:{room_id}`;
///   every message carries and is verified for `senderId` + `targetId`.
/// * TURN credentials come from the `get-turn-credentials` Edge Function.
/// * Plan limits (Free vs. VIP), the monthly Cloudflare cap, and FDC rewards
///   are all enforced/decided server-side.
class NativeWebRTCCallScreen extends StatefulWidget {
  final String mode; // kept for backwards compatibility; the screen is voice-only
  final String? targetUserId;
  final String? targetUserName;

  const NativeWebRTCCallScreen({
    super.key,
    this.mode = 'Voice',
    this.targetUserId,
    this.targetUserName,
  });

  /// Single, gated entry point used by every button in the app.
  /// Re-checks the admin flag right before opening so a stale UI can't start a call.
  static Future<void> launch(
    BuildContext context, {
    String? targetUserId,
    String? targetUserName,
  }) async {
    await PocketAudioCallFeatureService.refresh(force: true);
    if (!context.mounted) return;
    if (!PocketAudioCallFeatureService.canShowAudioCall()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Voice calls are not available right now.')),
      );
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NativeWebRTCCallScreen(
          mode: 'Voice',
          targetUserId: targetUserId,
          targetUserName: targetUserName,
        ),
      ),
    );
  }

  @override
  State<NativeWebRTCCallScreen> createState() => _NativeWebRTCCallScreenState();
}

class _NativeWebRTCCallScreenState extends State<NativeWebRTCCallScreen> {
  static const MethodChannel _nativeCall =
      MethodChannel('com.poketmates.app/voice_call');
  static const Duration _connectTimeout = Duration(seconds: 20);
  static const Duration _matchPollInterval = Duration(seconds: 2);
  static const Duration _heartbeatInterval = Duration(seconds: 10);
  static const int _warningSeconds = 30;

  final supabase = Supabase.instance.client;
  late final String myUserId;

  // --- Room / signaling -----------------------------------------------------
  String? currentRoomId;
  String? remoteUserId;
  RealtimeChannel? _channel;
  bool _isCaller = false;
  bool _remoteHelloSeen = false;
  bool _offerSent = false;
  bool _answerReceived = false;
  Map<String, dynamic>? _lastOffer;
  int _epoch = 0; // bumps on every teardown so late async work can bail out

  // --- UI state -------------------------------------------------------------
  bool isConnected = false;
  bool isSearching = true;
  String _statusText = 'Initializing audio...';
  bool _isMicMuted = false;
  bool _isSpeakerOn = false; // earpiece by default
  bool _showChatDrawer = false;
  bool _closing = false;

  // --- Plan / limits --------------------------------------------------------
  VoiceCallStatus? _plan;
  bool get _isVip => _plan?.isVip ?? false;
  int _maxSeconds = 300;
  bool _fdcAwardedForCall = false;
  int _fdcEarned = 0;
  bool _partnerIsVip = false;

  // --- Timers ---------------------------------------------------------------
  Timer? _matchTimer;
  Timer? _helloTimer;
  Timer? _connectionTimeoutTimer;
  Timer? _disconnectGraceTimer;
  Timer? _callTicker;
  Timer? _heartbeatTimer;
  DateTime? _connectedAt;
  int _callSeconds = 0;
  bool _matchPolling = false;

  // --- WebRTC ---------------------------------------------------------------
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  List<Map<String, dynamic>> _iceServers = const [];
  int _iceRestartsUsed = 0;
  final List<RTCIceCandidate> _remoteIceCandidatesQueue = [];

  // --- Audio session restore ------------------------------------------------
  bool _bgmWasPlaying = false;

  // Remote User Profile Info
  String? _remoteUserName;
  String? _remoteUserImage;
  bool _isRemoteVerified = false;

  // Text notes during call
  final List<Map<String, dynamic>> _chatMessages = [];
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _chatScrollController = ScrollController();

  static const List<Map<String, String>> _icebreakerTopics = [
    {
      'title': '✈️ Dream Travel & Culture',
      'q1': 'If you could fly anywhere tomorrow, where would you go and why?',
      'q2': 'What is the most unique food or tradition in your hometown?'
    },
    {
      'title': '💼 Work, Career & Goals',
      'q1': 'What are you working on right now that excites you most?',
      'q2': 'Where do you see yourself in 3 years with your English fluency?'
    },
    {
      'title': '🎬 Movies, Music & Hobbies',
      'q1': 'What is the best movie or series you watched recently?',
      'q2': 'What kind of music helps you focus or relax after a long day?'
    },
    {
      'title': '🤖 AI & The Future',
      'q1':
          'Do you believe AI like ChatGPT will replace human jobs, or help us?',
      'q2': 'If you could invent one gadget to help humanity, what would it be?'
    },
    {
      'title': '🔥 Quick Dilemmas',
      'q1': 'Would you rather have infinite time or infinite money?',
      'q2':
          'Early bird or night owl? How do you organize your most productive hours?'
    },
  ];
  int _selectedTopicIndex = 0;

  bool get _isDirect => (widget.targetUserId?.trim() ?? '').isNotEmpty;
  bool get _isMobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  int get _remainingSeconds => (_maxSeconds - _callSeconds).clamp(0, 86400);
  bool get _showTimeWarning =>
      isConnected && _remainingSeconds <= _warningSeconds && _remainingSeconds > 0;

  // ===========================================================================
  // Lifecycle
  // ===========================================================================
  @override
  void initState() {
    super.initState();
    myUserId = supabase.auth.currentUser?.id ?? '';
    _boot();
  }

  Future<void> _boot() async {
    if (myUserId.isEmpty) {
      _abort('Please sign in to use voice calls.');
      return;
    }

    // 1. Server-side visibility gate (admin panel switch + monthly cap).
    await PocketAudioCallFeatureService.refresh(force: true);
    final plan = await PocketVoiceCallApi.status();
    if (!mounted) return;
    if (plan == null ||
        !plan.enabled ||
        !PocketAudioCallFeatureService.canShowAudioCall()) {
      _abort('Voice calls are not available right now.');
      return;
    }
    if (plan.capReached) {
      _abort('Voice calls are paused for now. They will be back soon!');
      return;
    }
    _plan = plan;
    _maxSeconds = plan.maxSeconds;
    if (!_isVip && plan.callsLeft == 0) {
      await _showLimitSheetAndExit('limit_calls');
      return;
    }
    setState(() {});

    // 2. Microphone + audio session.
    final granted = await _requestAudioPermission();
    if (!mounted) return;
    if (!granted) {
      setState(() {
        isSearching = false;
        _statusText = 'Microphone permission is required for Audio Call.';
      });
      return;
    }
    await _prepareCallAudioEnvironment();
    await _openAudioMedia();
    if (!mounted) return;
    if (_localStream == null) return; // error text already shown

    // 3. TURN credentials (parallel with matching below is not needed: cached).
    _iceServers = await PocketVoiceCallApi.fetchIceServers();
    if (!mounted) return;

    // 4. Find a partner.
    if (_isDirect) {
      await _startDirectCall();
    } else {
      _startSearching();
    }
  }

  void _abort(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    Navigator.of(context).maybePop();
    _closing = true;
  }

  Future<void> _showLimitSheetAndExit(String reason) async {
    if (!mounted) return;
    await PocketVoiceUpgradeSheet.show(context, reason: reason);
    if (!mounted) return;
    _closing = true;
    Navigator.of(context).maybePop();
  }

  Future<bool> _requestAudioPermission() async {
    if (kIsWeb) return true;
    try {
      if (_isMobile) {
        final status = await Permission.microphone.request();
        return status.isGranted;
      }
    } catch (e) {
      debugPrint('Permission request error: $e');
    }
    return true;
  }

  // ===========================================================================
  // Audio environment (earpiece default, music paused, screen-lock safe)
  // ===========================================================================
  Future<void> _prepareCallAudioEnvironment() async {
    // Pause BGM + game sounds so nothing fights the call.
    try {
      final bgm = PocketGameAudioService.instance;
      _bgmWasPlaying = bgm.isPlayingNotifier.value;
      await bgm.pause();
      PocketGameSfx.instance.setMuted(true);
    } catch (_) {}

    try {
      await WakelockPlus.enable();
    } catch (_) {}

    if (!_isMobile) return;
    try {
      await _nativeCall.invokeMethod('startCall', {
        'title': 'PoketMates voice call',
        'text': 'Spoken English practice in progress',
      });
    } catch (e) {
      debugPrint('native startCall error: $e');
    }
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        await Helper.setAppleAudioConfiguration(AppleAudioConfiguration(
          appleAudioCategory: AppleAudioCategory.playAndRecord,
          appleAudioCategoryOptions: {
            AppleAudioCategoryOption.allowBluetooth,
          },
          appleAudioMode: AppleAudioMode.voiceChat,
        ));
      } else {
        await Helper.setAndroidAudioConfiguration(
            AndroidAudioConfiguration.communication);
      }
    } catch (e) {
      debugPrint('audio configuration error: $e');
    }
  }

  Future<void> _restoreAudioEnvironment() async {
    try {
      await WakelockPlus.disable();
    } catch (_) {}
    if (_isMobile) {
      try {
        await Helper.setSpeakerphoneOn(false);
      } catch (_) {}
      try {
        await _nativeCall.invokeMethod('stopCall');
      } catch (_) {}
    }
    try {
      final bgm = PocketGameAudioService.instance;
      PocketGameSfx.instance.setMuted(bgm.isMuted);
      if (_bgmWasPlaying && !bgm.isMuted) await bgm.resume();
    } catch (_) {}
  }

  Future<void> _openAudioMedia() async {
    final bool isDesktop = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.macOS);

    final Map<String, dynamic> mediaConstraints = isDesktop
        ? {'audio': true, 'video': false}
        : {
            'audio': {
              'echoCancellation': true,
              'noiseSuppression': true,
              'autoGainControl': true,
              'highpassFilter': true,
            },
            'video': false,
          };

    try {
      _localStream =
          await navigator.mediaDevices.getUserMedia(mediaConstraints);
      _applySpeakerphone();
    } catch (e) {
      debugPrint('Error opening audio media: $e');
      if (mounted) {
        setState(() {
          isSearching = false;
          _statusText = 'Mic unavailable ($e)';
        });
      }
    }
  }

  void _applySpeakerphone() {
    if (!_isMobile) return;
    try {
      Helper.setSpeakerphoneOn(_isSpeakerOn);
    } catch (e) {
      debugPrint('Speakerphone setting error: $e');
    }
  }

  // ===========================================================================
  // Matchmaking
  // ===========================================================================
  void _startSearching() {
    if (!mounted || _closing) return;
    _matchTimer?.cancel();
    setState(() {
      isSearching = true;
      isConnected = false;
      remoteUserId = null;
      currentRoomId = null;
      _callSeconds = 0;
      _chatMessages.clear();
      _statusText = 'Finding an online speaking partner...';
    });
    _pollMatch();
    _matchTimer = Timer.periodic(_matchPollInterval, (_) => _pollMatch());
    // Gentle hint if the queue is quiet.
    final epoch = _epoch;
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted && epoch == _epoch && isSearching && currentRoomId == null) {
        setState(() => _statusText = 'Still looking... fewer people online right now');
      }
    });
  }

  Future<void> _pollMatch() async {
    if (_matchPolling || !mounted || _closing || currentRoomId != null) return;
    _matchPolling = true;
    final epoch = _epoch;
    try {
      final res = await PocketVoiceCallApi.matchRandom();
      if (!mounted || epoch != _epoch || currentRoomId != null) return;
      if (res.isBlocked) {
        _matchTimer?.cancel();
        await _handleBlocked(res.reason);
      } else if (res.isMatched) {
        _matchTimer?.cancel();
        await _enterRoom(res);
      }
    } finally {
      _matchPolling = false;
    }
  }

  Future<void> _startDirectCall() async {
    setState(() {
      isSearching = true;
      _statusText =
          'Calling${(widget.targetUserName ?? '').trim().isNotEmpty ? ' ${widget.targetUserName!.trim()}' : ''}...';
    });
    final res = await PocketVoiceCallApi.startDirect(widget.targetUserId!.trim());
    if (!mounted) return;
    if (res.isBlocked) {
      await _handleBlocked(res.reason);
    } else if (res.isMatched) {
      await _enterRoom(res);
    }
  }

  Future<void> _handleBlocked(String? reason) async {
    switch (reason) {
      case 'limit_calls':
      case 'limit_skips':
        await _showLimitSheetAndExit(reason!);
        break;
      case 'monthly_cap':
        _abort('Voice calls are paused for now. They will be back soon!');
        break;
      case 'already_in_call':
        _abort('You are already in a call.');
        break;
      default:
        _abort('Voice calls are not available right now.');
    }
  }

  // ===========================================================================
  // Room / private signaling
  // ===========================================================================
  Future<void> _enterRoom(VoiceMatchResult m) async {
    final epoch = _epoch;
    currentRoomId = m.roomId;
    remoteUserId = m.partnerId;
    _isCaller = m.isCaller;
    _partnerIsVip = m.partnerIsVip;
    _remoteHelloSeen = false;
    _offerSent = false;
    _answerReceived = false;
    _lastOffer = null;
    _iceRestartsUsed = 0;
    _fdcAwardedForCall = false;
    _fdcEarned = 0;

    setState(() {
      isSearching = true;
      _statusText = _isDirect ? _statusText : 'Partner found! Connecting audio...';
    });
    _fetchRemoteUserInfo(m.partnerId!);

    // Hard 20s connection timeout for this room.
    _connectionTimeoutTimer?.cancel();
    _connectionTimeoutTimer =
        Timer(_connectTimeout, () => _onConnectionTimeout(epoch));

    try {
      await _setupPeerConnection();
      if (!mounted || epoch != _epoch) return;
      await _joinChannel(m.roomId!, epoch);
    } catch (e) {
      debugPrint('enterRoom error: $e');
      if (mounted && epoch == _epoch) {
        _failRoom('Connection problem. Trying again...');
      }
    }
  }

  Future<void> _joinChannel(String roomId, int epoch) async {
    final ready = Completer<bool>();
    final channel = supabase.channel(
      'call:$roomId',
      // Public broadcast channel: the room UUID is unguessable and every payload is
      // verified (senderId / targetId / roomId) before use.
    );
    _channel = channel;

    channel
        .onBroadcast(event: 'hello', callback: (p) => _onSignal('hello', p))
        .onBroadcast(event: 'offer', callback: (p) => _onSignal('offer', p))
        .onBroadcast(event: 'answer', callback: (p) => _onSignal('answer', p))
        .onBroadcast(
            event: 'candidate', callback: (p) => _onSignal('candidate', p))
        .onBroadcast(event: 'bye', callback: (p) => _onSignal('bye', p))
        .onBroadcast(event: 'chat', callback: (p) => _onSignal('chat', p))
        .subscribe((status, [error]) {
      if (status == RealtimeSubscribeStatus.subscribed) {
        if (!ready.isCompleted) ready.complete(true);
      } else if (status == RealtimeSubscribeStatus.channelError ||
          status == RealtimeSubscribeStatus.timedOut ||
          status == RealtimeSubscribeStatus.closed) {
        debugPrint('call channel status: $status $error');
        if (!ready.isCompleted) ready.complete(false);
      }
    });

    final ok = await ready.future.timeout(const Duration(seconds: 10),
        onTimeout: () => false);
    if (!mounted || epoch != _epoch) return;
    if (!ok) {
      _failRoom('Could not open a secure call channel. Trying again...');
      return;
    }

    // Both sides announce themselves until the peer is seen; the caller then
    // sends the offer (avoids the offer being lost before the callee joined).
    _sendHello();
    _helloTimer?.cancel();
    _helloTimer = Timer.periodic(const Duration(milliseconds: 1200), (_) {
      if (isConnected) {
        _helloTimer?.cancel();
      } else {
        _sendHello();
      }
    });
  }

  void _sendHello() => _send('hello', {'ready': _remoteHelloSeen});

  void _send(String event, [Map<String, dynamic> extra = const {}]) {
    final ch = _channel;
    final to = remoteUserId;
    if (ch == null || to == null) return;
    ch.sendBroadcastMessage(event: event, payload: {
      ...extra,
      'senderId': myUserId,
      'targetId': to,
      'roomId': currentRoomId,
    });
  }

  /// Every inbound message must come from our partner, addressed to us, in this room.
  bool _verified(Map<String, dynamic> p) =>
      currentRoomId != null &&
      p['senderId'] == remoteUserId &&
      p['targetId'] == myUserId &&
      p['roomId'] == currentRoomId;

  Future<void> _onSignal(String type, Map<String, dynamic> payload) async {
    if (!_verified(payload)) return;
    final epoch = _epoch;
    try {
      switch (type) {
        case 'hello':
          final firstTime = !_remoteHelloSeen;
          _remoteHelloSeen = true;
          if (firstTime) _sendHello(); // let the peer know we are here too
          if (_isCaller) {
            if (!_offerSent) {
              await _createOffer();
            } else if (!_answerReceived && _lastOffer != null) {
              _send('offer', {'description': _lastOffer}); // peer joined late
            }
          }
          break;
        case 'offer':
          if (_isCaller || _peerConnection == null) return;
          final d = payload['description'] as Map;
          await _peerConnection!.setRemoteDescription(RTCSessionDescription(
              d['sdp'] as String?, d['type'] as String?));
          await _drainCandidates();
          final answer = await _peerConnection!.createAnswer(
              {'offerToReceiveAudio': 1, 'offerToReceiveVideo': 0});
          answer.sdp = _tuneOpus(answer.sdp);
          await _peerConnection!.setLocalDescription(answer);
          if (epoch != _epoch) return;
          _send('answer', {'description': answer.toMap()});
          break;
        case 'answer':
          if (!_isCaller || _peerConnection == null || _answerReceived) return;
          final d = payload['description'] as Map;
          await _peerConnection!.setRemoteDescription(RTCSessionDescription(
              d['sdp'] as String?, d['type'] as String?));
          _answerReceived = true;
          await _drainCandidates();
          break;
        case 'candidate':
          final c = payload['candidate'];
          if (c is! Map || _peerConnection == null) return;
          final cand = RTCIceCandidate(
              c['candidate'] as String?,
              c['sdpMid'] as String?,
              (c['sdpMLineIndex'] as num?)?.toInt());
          final remote = await _peerConnection!.getRemoteDescription();
          if (remote != null) {
            await _peerConnection!.addCandidate(cand);
          } else {
            _remoteIceCandidatesQueue.add(cand);
          }
          break;
        case 'bye':
          _onPartnerLeft();
          break;
        case 'chat':
          if (!mounted) return;
          setState(() => _chatMessages.add({
                'senderId': payload['senderId'],
                'text': (payload['text'] ?? '').toString(),
                'time': DateTime.now(),
              }));
          _scrollToBottom();
          break;
      }
    } catch (e) {
      debugPrint('Signaling error: $type -> $e');
    }
  }

  Future<void> _drainCandidates() async {
    final pc = _peerConnection;
    if (pc == null) return;
    for (final cand in List<RTCIceCandidate>.of(_remoteIceCandidatesQueue)) {
      try {
        await pc.addCandidate(cand);
      } catch (_) {}
    }
    _remoteIceCandidatesQueue.clear();
  }

  // ===========================================================================
  // WebRTC
  // ===========================================================================
  Future<void> _setupPeerConnection() async {
    if (_peerConnection != null) return;
    final pc = await createPeerConnection({
      'iceServers': _iceServers,
      'sdpSemantics': 'unified-plan',
      'bundlePolicy': 'max-bundle',
      'rtcpMuxPolicy': 'require',
    });
    _peerConnection = pc;

    pc.onIceCandidate = (RTCIceCandidate candidate) {
      if (candidate.candidate == null) return;
      _send('candidate', {'candidate': candidate.toMap()});
    };
    pc.onTrack = (RTCTrackEvent event) {
      // Remote audio is played natively by the WebRTC stack.
    };
    pc.onConnectionState = (state) {
      switch (state) {
        case RTCPeerConnectionState.RTCPeerConnectionStateConnected:
          _disconnectGraceTimer?.cancel();
          if (mounted) _onConnected();
          break;
        case RTCPeerConnectionState.RTCPeerConnectionStateDisconnected:
          // Transient blip: give the network a moment, then restart ICE once.
          _disconnectGraceTimer?.cancel();
          _disconnectGraceTimer = Timer(const Duration(seconds: 3), () {
            if (mounted && _peerConnection != null) _handleConnectionLoss();
          });
          break;
        case RTCPeerConnectionState.RTCPeerConnectionStateFailed:
          if (mounted) _handleConnectionLoss();
          break;
        default:
          break;
      }
    };

    for (final track in _localStream?.getAudioTracks() ?? <MediaStreamTrack>[]) {
      await pc.addTrack(track, _localStream!);
    }
  }

  Future<void> _createOffer({bool iceRestart = false}) async {
    final pc = _peerConnection;
    if (pc == null) return;
    final epoch = _epoch;
    final offer = await pc.createOffer({
      'offerToReceiveAudio': 1,
      'offerToReceiveVideo': 0,
      if (iceRestart) 'iceRestart': true,
    });
    offer.sdp = _tuneOpus(offer.sdp);
    await pc.setLocalDescription(offer);
    if (epoch != _epoch) return;
    _offerSent = true;
    _answerReceived = false;
    _lastOffer = offer.toMap();
    _send('offer', {'description': _lastOffer});
  }

  /// WhatsApp-style voice: Opus mono @ ~28 kbps, in-band FEC, DTX, 20 ms frames.
  /// Echo cancellation / noise suppression / AGC come from the capture constraints.
  String? _tuneOpus(String? sdp) {
    if (sdp == null) return sdp;
    final m = RegExp(r'a=rtpmap:(\d+) opus/48000/2', caseSensitive: false)
        .firstMatch(sdp);
    if (m == null) return sdp;
    final pt = m.group(1)!;
    const params = 'minptime=10;useinbandfec=1;usedtx=1;stereo=0;'
        'sprop-stereo=0;maxaveragebitrate=28000;maxplaybackrate=48000;cbr=0';
    final fmtp = RegExp('a=fmtp:$pt [^\r\n]*');
    var out = sdp;
    if (fmtp.hasMatch(out)) {
      out = out.replaceFirstMapped(fmtp, (_) => 'a=fmtp:$pt $params');
    } else {
      out = out.replaceFirstMapped(
          RegExp('(a=rtpmap:$pt opus/48000/2\r?\n)'),
          (mm) => '${mm.group(1)}a=fmtp:$pt $params\r\n');
    }
    if (!out.contains('a=ptime:')) {
      out = out.replaceFirstMapped(
          RegExp('(a=fmtp:$pt [^\r\n]*\r?\n)'), (mm) => '${mm.group(1)}a=ptime:20\r\n');
    }
    return out;
  }

  Future<void> _handleConnectionLoss() async {
    if (!isConnected && currentRoomId == null) return;
    // One automatic ICE restart. Only the caller creates offers (no glare).
    if (_iceRestartsUsed < 1) {
      _iceRestartsUsed++;
      if (_isCaller) {
        try {
          await _createOffer(iceRestart: true);
        } catch (e) {
          debugPrint('ICE restart failed: $e');
        }
      }
      // Both sides: if the restart doesn't recover shortly, give up.
      final epoch = _epoch;
      _disconnectGraceTimer?.cancel();
      _disconnectGraceTimer = Timer(const Duration(seconds: 10), () {
        if (mounted && epoch == _epoch && _peerConnection != null) {
          _handleConnectionLoss();
        }
      });
      return;
    }
    _failRoom('Connection lost.');
  }

  void _onConnectionTimeout(int epoch) {
    if (!mounted || epoch != _epoch || isConnected) return;
    _failRoom("Couldn't connect. Finding another partner...");
  }

  Future<void> _onConnected() async {
    if (isConnected) return;
    final roomId = currentRoomId;
    if (roomId == null) return;
    _connectionTimeoutTimer?.cancel();
    _helloTimer?.cancel();
    _disconnectGraceTimer?.cancel();

    // Server confirms the plan limits and starts the usage clock.
    final epoch = _epoch;
    final max = await PocketVoiceCallApi.connected(roomId);
    if (!mounted || epoch != _epoch) return;
    if (max == null) {
      _failRoom('Voice calls are unavailable right now.', rematch: false);
      return;
    }
    _maxSeconds = max;
    _connectedAt = DateTime.now();
    _callSeconds = 0;

    _callTicker?.cancel();
    _callTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || !isConnected) return;
      final started = _connectedAt;
      if (started == null) return;
      setState(() => _callSeconds = DateTime.now().difference(started).inSeconds);
      if (_callSeconds >= _maxSeconds) {
        _endCall(reason: 'time_limit');
      }
    });
    _heartbeatTimer?.cancel();
    _heartbeatTimer =
        Timer.periodic(_heartbeatInterval, (_) => _sendHeartbeat(epoch));

    setState(() {
      isConnected = true;
      isSearching = false;
      _statusText = 'Connected';
    });
    HapticFeedback.mediumImpact();
    _applySpeakerphone();
    _refreshPlan();
  }

  Future<void> _sendHeartbeat(int epoch) async {
    final roomId = currentRoomId;
    if (roomId == null) return;
    final hb = await PocketVoiceCallApi.heartbeat(roomId);
    if (!mounted || epoch != _epoch || hb == null) return;
    if (hb.awardFdc > 0) _awardFdc(hb.awardFdc);
    if (hb.shouldEnd) {
      switch (hb.reason) {
        case 'time_limit':
          _endCall(reason: 'time_limit');
          break;
        case 'partner_ended':
        case 'partner_lost':
          _onPartnerLeft();
          break;
        default:
          _endCall(reason: hb.reason ?? 'server');
      }
    }
  }

  Future<void> _refreshPlan() async {
    final p = await PocketVoiceCallApi.status();
    if (mounted && p != null) setState(() => _plan = p);
  }

  Future<void> _fetchRemoteUserInfo(String userId) async {
    try {
      final data = await supabase
          .from('profile')
          .select('name, profile_image_url')
          .or('id.eq.$userId,user_id.eq.$userId')
          .limit(1)
          .maybeSingle();
      if (!mounted) return;
      setState(() {
        _remoteUserName = data?['name'] ?? widget.targetUserName ?? 'English Mate';
        _remoteUserImage = data?['profile_image_url'];
        _isRemoteVerified = data != null;
      });
    } catch (e) {
      debugPrint('Error fetching remote user info: $e');
      if (mounted) setState(() => _remoteUserName = 'English Mate');
    }
  }

  // ===========================================================================
  // Ending / skipping
  // ===========================================================================
  /// Tear down just the current room (keeps mic + audio environment alive).
  Future<void> _teardownRoom({bool sendBye = true}) async {
    _epoch++;
    final roomId = currentRoomId;
    _connectionTimeoutTimer?.cancel();
    _helloTimer?.cancel();
    _disconnectGraceTimer?.cancel();
    _callTicker?.cancel();
    _heartbeatTimer?.cancel();
    _matchTimer?.cancel();

    if (sendBye && roomId != null) _send('bye');
    final ch = _channel;
    _channel = null;
    if (ch != null) {
      // give the bye a moment to flush, then leave
      Future.delayed(const Duration(milliseconds: 300), () {
        try {
          ch.unsubscribe();
          supabase.removeChannel(ch);
        } catch (_) {}
      });
    }

    _remoteIceCandidatesQueue.clear();
    final pc = _peerConnection;
    _peerConnection = null;
    try {
      await pc?.close();
    } catch (_) {}

    if (roomId != null) {
      // fire and forget: final accounting + possible FDC award
      PocketVoiceCallApi.end(roomId).then((hb) {
        if (hb != null && hb.awardFdc > 0) _awardFdc(hb.awardFdc);
      });
    }
    currentRoomId = null;
    remoteUserId = null;
    _connectedAt = null;
    if (mounted) {
      setState(() {
        isConnected = false;
        _remoteUserName = null;
        _remoteUserImage = null;
        _isRemoteVerified = false;
        _partnerIsVip = false;
      });
    }
  }

  /// Connection problem: drop this room, and for random calls look for a new partner.
  Future<void> _failRoom(String message, {bool rematch = true}) async {
    if (_closing) return;
    await _teardownRoom();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    if (rematch && !_isDirect) {
      _startSearching();
    } else {
      _closing = true;
      await _finishAndLeave(showSummary: false);
    }
  }

  void _onPartnerLeft() {
    if (_closing || currentRoomId == null) return;
    final wasConnected = isConnected;
    final secs = _callSeconds;
    if (_isDirect) {
      _endCall(reason: 'partner_left');
      return;
    }
    // Random call: partner skipped/left -> auto-search again (free of charge).
    _teardownRoom(sendBye: false).then((_) {
      if (!mounted || _closing) return;
      if (wasConnected && secs >= 5) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Your partner left. Finding a new one...')),
        );
      }
      _refreshPlan();
      _startSearching();
    });
  }

  /// "Next" - skip to another random partner (2/day for Free, unlimited for VIP).
  Future<void> _onNextPressed() async {
    if (_closing || _isDirect) return;
    HapticFeedback.mediumImpact();
    final reason = await PocketVoiceCallApi.skip(null);
    if (!mounted) return;
    if (reason != null) {
      if (reason == 'limit_skips') {
        await PocketVoiceUpgradeSheet.show(context, reason: reason);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Voice calls are not available right now.')),
        );
      }
      return;
    }
    await _teardownRoom();
    await _refreshPlan();
    if (!mounted || _closing) return;
    _startSearching();
  }

  void disconnectCall() => _endCall(reason: 'user');

  Future<void> _endCall({String reason = 'user'}) async {
    if (_closing) return;
    _closing = true;
    final wasConnected = isConnected;
    final duration = _callSeconds;
    await _teardownRoom();
    PocketVoiceCallApi.leaveQueue();
    if (!mounted) return;

    if (reason == 'time_limit' && wasConnected) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(_isVip
            ? 'Call ended - 30 minute limit reached.'
            : 'Free call limit reached (5 min). Upgrade for 30-minute calls!'),
      ));
    }
    await _finishAndLeave(
        showSummary: wasConnected && duration >= 15,
        durationSeconds: duration,
        offerUpgrade: reason == 'time_limit' && !_isVip);
  }

  Future<void> _finishAndLeave(
      {required bool showSummary,
      int durationSeconds = 0,
      bool offerUpgrade = false}) async {
    await _restoreAudioEnvironment();
    if (!mounted) return;
    if (showSummary) {
      _showCallFinishedCelebration(durationSeconds, offerUpgrade: offerUpgrade);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  // ===========================================================================
  // FDC (server decides eligibility: >= 60 s of connected audio)
  // ===========================================================================
  Future<void> _awardFdc(int points) async {
    if (_fdcAwardedForCall) return;
    _fdcAwardedForCall = true;
    _fdcEarned = points;
    try {
      final total = await PocketFortressDefenseService.recordActivityPoints(
          'voice_talk',
          customPoints: points);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.shield_rounded, color: Color(0xFFFFFC00)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '+$points Fortress Defense Credits (FDC) earned! Total: $total FDC',
                    style: GoogleFonts.outfit(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFF0F172A),
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error awarding FDC points: $e');
    }
  }

  // --- In-call notes ---------------------------------------------------------
  void _sendTextMessage() {
    final text = _chatController.text.trim();
    if (text.isEmpty || !isConnected) return;
    _send('chat', {'text': text});
    setState(() {
      _chatMessages.add({
        'senderId': myUserId,
        'text': text,
        'time': DateTime.now(),
      });
      _chatController.clear();
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScrollController.hasClients) {
        _chatScrollController.animateTo(
          _chatScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _toggleMic() {
    final tracks = _localStream?.getAudioTracks() ?? const [];
    if (tracks.isEmpty) return;
    final enabled = tracks[0].enabled;
    tracks[0].enabled = !enabled;
    setState(() => _isMicMuted = enabled);
  }

  void _toggleSpeaker() {
    setState(() => _isSpeakerOn = !_isSpeakerOn);
    _applySpeakerphone();
  }

  @override
  void dispose() {
    if (!_closing) {
      // Route popped without going through _endCall (e.g. system back/route removal).
      _closing = true;
      _teardownRoom();
      PocketVoiceCallApi.leaveQueue();
      _restoreAudioEnvironment();
    }
    _matchTimer?.cancel();
    try {
      _localStream?.getTracks().forEach((t) => t.stop());
    } catch (_) {}
    _localStream?.dispose();
    _localStream = null;
    _chatController.dispose();
    _chatScrollController.dispose();
    super.dispose();
  }

  String get _formattedCallDuration => _fmt(_callSeconds);
  String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  void _showCallFinishedCelebration(int durationSeconds,
      {bool offerUpgrade = false}) {
    final formattedTime = _fmt(durationSeconds);
    final earned = _fdcEarned;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return Dialog(
          backgroundColor: const Color(0xFF131722),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.stars_rounded,
                      color: Color(0xFFFFFC00), size: 48),
                ),
                const SizedBox(height: 16),
                Text(
                  'Great Speaking Practice!',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Every spoken conversation boosts your real-world English fluency and confidence.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text('Duration',
                              style: GoogleFonts.inter(
                                  color: Colors.white38, fontSize: 11)),
                          const SizedBox(height: 4),
                          Text(formattedTime,
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                        ],
                      ),
                      Container(width: 1, height: 28, color: Colors.white12),
                      Column(
                        children: [
                          Text('Reward',
                              style: GoogleFonts.inter(
                                  color: Colors.white38, fontSize: 11)),
                          const SizedBox(height: 4),
                          Text(earned > 0 ? '+$earned FDC' : 'Talk 60s+ for FDC',
                              style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFFC00),
                                  fontWeight: FontWeight.bold,
                                  fontSize: earned > 0 ? 16 : 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.pop(ctx);
                      if (offerUpgrade && mounted) {
                        await PocketVoiceUpgradeSheet.show(context,
                            reason: 'time_limit');
                      }
                      if (!_isVip && mounted) {
                        await PocketAdService().showVideoAd(
                          context: context,
                          placementTitle: 'English Practice Complete',
                        );
                      }
                      if (mounted) Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFFC00),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(
                      'Done & Continue',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _closing,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _endCall(reason: 'user');
      },
      child: Scaffold(
      backgroundColor: const Color(0xFF0B0D13),
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0B0D13), Color(0xFF131722), Colors.black],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Main Audio Screen Content
          if (isConnected) ...[
            _buildVoiceCenter(),
            if (_showChatDrawer) _buildInCallChatDrawer(),
          ],

          // Searching Radar State
          if (isSearching) _buildSearchingOverlay(),

          // Top Header Bar
          _buildHeader(),

          // Bottom Call Controls
          if (isConnected) _buildBottomControls(),

          // 30-second warning before the plan's call limit
          if (_showTimeWarning) _buildTimeWarningBanner(),
        ],
      ),
      ),
    );
  }

  Widget _buildTimeWarningBanner() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 62,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFB45309).withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(14),
          border:
              Border.all(color: const Color(0xFFFFFC00).withValues(alpha: 0.6)),
        ),
        child: Row(
          children: [
            const Icon(Icons.timer_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _isVip
                    ? 'Call ends in $_remainingSeconds s (30 min limit)'
                    : 'Free call ends in $_remainingSeconds s - upgrade for 30-minute calls',
                style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700),
              ),
            ),
            if (!_isVip)
              GestureDetector(
                onTap: () => PocketVoiceUpgradeSheet.show(context,
                    reason: 'time_limit'),
                child: Text('₹99',
                    style: GoogleFonts.outfit(
                        color: const Color(0xFFFFFC00),
                        fontWeight: FontWeight.w900)),
              ),
          ],
        ),
      ).animate().fadeIn(duration: 250.ms).slideY(begin: -0.3, end: 0),
    );
  }

  /// "VIP" badge, or remaining free calls / skips.
  Widget _buildPlanChip() {
    final plan = _plan;
    if (plan == null) return const SizedBox.shrink();
    if (plan.isVip) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFC00),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.workspace_premium_rounded,
              size: 14, color: Colors.black),
          const SizedBox(width: 4),
          Text('VIP',
              style: GoogleFonts.outfit(
                  color: Colors.black,
                  fontWeight: FontWeight.w900,
                  fontSize: 11.5)),
        ]),
      );
    }
    return GestureDetector(
      onTap: () => PocketVoiceUpgradeSheet.show(context, reason: 'upgrade'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white24),
        ),
        child: Text(
          'Calls ${plan.callsLeft ?? 0} left • Skips ${plan.skipsLeft ?? 0} left',
          style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 10.5,
              fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 14,
      left: 16,
      right: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildGlassButton(
            onTap: disconnectCall,
            icon: Icons.close_rounded,
            color: Colors.white70,
          ),
          if (isConnected) ...[
            // Status & Timer Pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$_formattedCallDuration / ${_fmt(_maxSeconds)}',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            // Next Partner Match Button (random calls only)
            if (_isDirect) const SizedBox(width: 40) else _buildNextButton(),
          ] else
            _buildPlanChip(),
        ],
      ),
    );
  }

  Widget _buildVoiceCenter() {
    final topic = _icebreakerTopics[_selectedTopicIndex];

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Remote Avatar with Concentric Audio Waves
            Stack(
              alignment: Alignment.center,
              children: [
                // Radiating Glow Waves
                Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                      width: 2,
                    ),
                  ),
                ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                      duration: 1800.ms,
                      begin: const Offset(0.9, 0.9),
                      end: const Offset(1.15, 1.15),
                      curve: Curves.easeInOut,
                    ),
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                ),
                // Avatar Center
                Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFFFC00),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: _remoteUserImage != null
                        ? Image.network(
                            _remoteUserImage!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _defaultAvatar(),
                          )
                        : _defaultAvatar(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Peer Name & Verified Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    _remoteUserName ?? 'English Mate',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (_isRemoteVerified) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.verified_rounded,
                      color: Color(0xFFFFFC00), size: 18),
                ],
                if (_partnerIsVip) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.workspace_premium_rounded,
                      color: Color(0xFFFFFC00), size: 20),
                ],
              ],
            ),
            if (_isVip) ...[
              const SizedBox(height: 10),
              _buildPlanChip(),
            ],
            const SizedBox(height: 6),
            Text(
              'Speaking • Spoken English Practice',
              style: GoogleFonts.inter(
                color: const Color(0xFF10B981),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),

            // Active Icebreaker Topic Box
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              constraints: const BoxConstraints(maxWidth: 380),
              decoration: BoxDecoration(
                color: const Color(0xFF161B26),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.25),
                  width: 0.8,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        topic['title']!,
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFFC00),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedTopicIndex = (_selectedTopicIndex + 1) %
                                _icebreakerTopics.length;
                          });
                        },
                        child: Text(
                          'Next Question ↻',
                          style: GoogleFonts.inter(
                            color: Colors.white54,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '"${topic['q1']!}"',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 12.5,
                      fontStyle: FontStyle.italic,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // Padding for bottom controls dock
          ],
        ),
      ),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      color: const Color(0xFF1E2638),
      child: const Center(
        child: Icon(Icons.person_rounded, color: Color(0xFFFFFC00), size: 50),
      ),
    );
  }

  Widget _buildSearchingOverlay() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.9),
      ),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildRadarIcon(),
              const SizedBox(height: 36),
              Text(
                _statusText,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ).animate().fadeIn(duration: 400.ms),
              const SizedBox(height: 8),
              Text(
                _isDirect
                    ? 'Connecting your private audio call...'
                    : 'Finding an online speaking partner...',
                style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),
              _buildPlanChip(),
              const SizedBox(height: 28),
              _buildGlassButton(
                onTap: disconnectCall,
                icon: Icons.close_rounded,
                color: Colors.redAccent,
                label: 'Cancel',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRadarIcon() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFFFFC00).withValues(alpha: 0.1),
        border: Border.all(
          color: const Color(0xFFFFFC00).withValues(alpha: 0.4),
          width: 2,
        ),
      ),
      child: const Center(
        child: Icon(Icons.record_voice_over_rounded,
            color: Color(0xFFFFFC00), size: 52),
      ),
    )
        .animate(onPlay: (c) => c.repeat())
        .scale(
          duration: 1.4.seconds,
          begin: const Offset(0.92, 0.92),
          end: const Offset(1.08, 1.08),
          curve: Curves.easeInOut,
        )
        .shimmer(duration: 2.seconds, color: const Color(0xFFFFFC00));
  }

  Widget _buildBottomControls() {
    return Positioned(
      bottom: MediaQuery.of(context).padding.bottom + 24,
      left: 20,
      right: 20,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF131722).withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.6),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Mute Mic
              _buildRoundControlButton(
                icon: _isMicMuted ? Icons.mic_off_rounded : Icons.mic_rounded,
                color: _isMicMuted ? Colors.redAccent : Colors.white,
                onTap: _toggleMic,
              ),
              const SizedBox(width: 14),
              // Loudspeaker
              _buildRoundControlButton(
                icon: _isSpeakerOn
                    ? Icons.volume_up_rounded
                    : Icons.volume_down_rounded,
                color: _isSpeakerOn ? const Color(0xFFFFFC00) : Colors.white70,
                onTap: _toggleSpeaker,
              ),
              const SizedBox(width: 14),
              // Topics Sheet
              _buildRoundControlButton(
                icon: Icons.lightbulb_outline_rounded,
                color: const Color(0xFFFFFC00),
                onTap: _showTopicsBottomSheet,
              ),
              const SizedBox(width: 14),
              // In-call Text Drawer
              _buildRoundControlButton(
                icon: _showChatDrawer
                    ? Icons.chat_bubble_rounded
                    : Icons.chat_bubble_outline_rounded,
                color:
                    _showChatDrawer ? const Color(0xFFFFFC00) : Colors.white70,
                onTap: () {
                  setState(() => _showChatDrawer = !_showChatDrawer);
                },
              ),
              const SizedBox(width: 18),
              // End Call
              GestureDetector(
                onTap: disconnectCall,
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x66EF4444),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(Icons.call_end_rounded,
                        color: Colors.white, size: 26),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoundControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Center(
          child: Icon(icon, color: color, size: 22),
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        _onNextPressed();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFC00),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Next',
              style: GoogleFonts.outfit(
                color: Colors.black,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_forward_rounded,
                color: Colors.black, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildInCallChatDrawer() {
    return Positioned(
      bottom: MediaQuery.of(context).padding.bottom + 96,
      left: 16,
      right: 16,
      height: 220,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0F131C).withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
            width: 0.8,
          ),
        ),
        child: Column(
          children: [
            // Chat header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Quick Notes & Spellings',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFFC00),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _showChatDrawer = false),
                    child: const Icon(Icons.close_rounded,
                        color: Colors.white54, size: 18),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Colors.white10),
            // Chat messages list
            Expanded(
              child: ListView.builder(
                controller: _chatScrollController,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                itemCount: _chatMessages.length,
                itemBuilder: (context, index) {
                  final msg = _chatMessages[index];
                  final isMe = msg['senderId'] == myUserId;
                  return Align(
                    alignment:
                        isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isMe
                            ? const Color(0xFFFFFC00).withValues(alpha: 0.9)
                            : Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        msg['text'] as String,
                        style: GoogleFonts.inter(
                          color: isMe ? Colors.black : Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Text Input
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              color: Colors.black38,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _chatController,
                      style:
                          GoogleFonts.inter(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Type spelling or note...',
                        hintStyle: GoogleFonts.inter(
                            color: Colors.white38, fontSize: 12),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.08),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => _sendTextMessage(),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send_rounded,
                        color: Color(0xFFFFFC00), size: 20),
                    onPressed: _sendTextMessage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTopicsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF131722),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.lightbulb_rounded,
                      color: Color(0xFFFFFC00), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Spoken English Icebreakers',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Choose a topic to spark fluent English conversations with your mate:',
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _icebreakerTopics.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = _icebreakerTopics[index];
                    final isSelected = _selectedTopicIndex == index;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedTopicIndex = index;
                        });
                        Navigator.pop(ctx);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFFFFC00).withValues(alpha: 0.12)
                              : Colors.white.withValues(alpha: 0.04),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFFFFC00)
                                : Colors.white10,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title']!,
                              style: GoogleFonts.outfit(
                                color: isSelected
                                    ? const Color(0xFFFFFC00)
                                    : Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '• ${item['q1']!}',
                              style: GoogleFonts.inter(
                                  color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGlassButton({
    required VoidCallback onTap,
    required IconData icon,
    required Color color,
    String? label,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 18),
            if (label != null) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.outfit(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
