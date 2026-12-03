import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';

class PocketHomeWidgetCardItem {
  final String badge;
  final String title;
  final String subtitle;

  const PocketHomeWidgetCardItem({
    required this.badge,
    required this.title,
    required this.subtitle,
  });

  Map<String, dynamic> toJson() => {
        'badge': badge,
        'title': title,
        'subtitle': subtitle,
      };
}

class PocketHomeWidgetService {
  PocketHomeWidgetService._();
  static final PocketHomeWidgetService instance = PocketHomeWidgetService._();

  static const MethodChannel _widgetChannel =
      MethodChannel('com.poketmates.app/home_widget');

  static const String _kModeKey = 'pm_home_widget_mode';
  static const String _kProExpiryKey = 'pm_home_widget_pro_expiry_ms';

  final ValueNotifier<String> activeModeNotifier =
      ValueNotifier<String>('vocab'); // 'vocab' | 'psc_core'
  final ValueNotifier<PocketHomeWidgetCardItem> previewItemNotifier =
      ValueNotifier<PocketHomeWidgetCardItem>(vocabCards.first);
  final ValueNotifier<bool> hasProPackNotifier = ValueNotifier<bool>(false);

  static const List<PocketHomeWidgetCardItem> vocabCards = [
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Resilient',
      subtitle: 'തളരാത്ത മനസ്സുള്ള • She stayed resilient.',
    ),
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Break the ice',
      subtitle: 'സംസാരം തുടങ്ങുക • Smile to break the ice.',
    ),
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Consistent',
      subtitle: 'സ്ഥിരതയുള്ള • Small consistent steps win.',
    ),
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Eloquent',
      subtitle: 'വ്യക്തമായി സംസാരിക്കുന്ന • An eloquent speaker.',
    ),
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Pragmatic',
      subtitle: 'പ്രായോഗികമായ • Take a pragmatic approach.',
    ),
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Call it a day',
      subtitle: 'ജോലി നിർത്തി വിശ്രമിക്കുക • Let’s call it a day.',
    ),
    PocketHomeWidgetCardItem(
      badge: 'DAILY VOCAB',
      title: 'Meticulous',
      subtitle: 'സൂക്ഷ്മതയുള്ള • Meticulous planning helps.',
    ),
  ];

  static const List<PocketHomeWidgetCardItem> pscCoreCards = [
    PocketHomeWidgetCardItem(
      badge: 'PSC MATHS',
      title: 'x% of y = y% of x',
      subtitle: '24% of 50 = 50% of 24 = 12 (2-sec trick)',
    ),
    PocketHomeWidgetCardItem(
      badge: 'PSC ENGLISH',
      title: 'Prefer + TO (not Than)',
      subtitle: 'I prefer tea TO coffee • Senior TO me',
    ),
    PocketHomeWidgetCardItem(
      badge: 'PSC മലയാളം',
      title: 'സന്ധി: തിരു + ഓണം',
      subtitle: 'തിരുവോണം = ആഗമസന്ധി ("വ" ആഗമിച്ചു)',
    ),
    PocketHomeWidgetCardItem(
      badge: 'PSC MATHS',
      title: 'Time & Work Formula',
      subtitle: 'Together = (A × B) / (A + B) days',
    ),
    PocketHomeWidgetCardItem(
      badge: 'PSC മലയാളം',
      title: 'തൂലികാനാമം: സഞ്ജയൻ',
      subtitle: 'എം. ആർ. നായർ • ഉറൂബ് = പി. സി. കുട്ടികൃഷ്ണൻ',
    ),
    PocketHomeWidgetCardItem(
      badge: 'PSC ENGLISH',
      title: 'Call off = Cancel',
      subtitle: 'Put off = Postpone • Put out = Extinguish',
    ),
  ];

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final mode = prefs.getString(_kModeKey) ?? 'vocab';
    activeModeNotifier.value = mode;
    final expMs = prefs.getInt(_kProExpiryKey);
    final hasRewarded = expMs != null &&
        DateTime.fromMillisecondsSinceEpoch(expMs).isAfter(DateTime.now());
    hasProPackNotifier.value =
        PocketAdMobService.instance.isUserVipSync() || hasRewarded;

    final list = mode == 'psc_core' ? pscCoreCards : vocabCards;
    previewItemNotifier.value = list.first;
    await syncToNativeWidget(mode: mode, item: list.first);
  }

  Future<void> unlockProPack({
    Duration duration = const Duration(days: 7),
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final expiry = DateTime.now().add(duration);
    await prefs.setInt(_kProExpiryKey, expiry.millisecondsSinceEpoch);
    hasProPackNotifier.value = true;
  }

  Future<void> setWidgetMode(String mode) async {
    activeModeNotifier.value = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kModeKey, mode);
    final list = mode == 'psc_core' ? pscCoreCards : vocabCards;
    final item = list.first;
    previewItemNotifier.value = item;
    await syncToNativeWidget(mode: mode, item: item);
  }

  Future<void> shufflePreviewAndSync() async {
    final mode = activeModeNotifier.value;
    final list = mode == 'psc_core' ? pscCoreCards : vocabCards;
    final current = previewItemNotifier.value;
    final candidates = list.where((e) => e.title != current.title).toList();
    final next = candidates.isEmpty
        ? list.first
        : candidates[Random().nextInt(candidates.length)];
    previewItemNotifier.value = next;
    await syncToNativeWidget(mode: mode, item: next);
  }

  Future<void> syncToNativeWidget({
    required String mode,
    required PocketHomeWidgetCardItem item,
  }) async {
    final list = mode == 'psc_core' ? pscCoreCards : vocabCards;
    final itemsJson = jsonEncode(list.map((e) => e.toJson()).toList());
    try {
      await _widgetChannel.invokeMethod('saveWidgetPayload', {
        'badge': item.badge,
        'title': item.title,
        'subtitle': item.subtitle,
        'itemsJson': itemsJson,
      });
    } catch (e) {
      debugPrint('Widget sync warning: $e');
    }
  }
}
