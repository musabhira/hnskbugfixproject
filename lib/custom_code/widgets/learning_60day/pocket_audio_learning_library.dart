import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_audio_learning_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';

class PocketAudioLearningLibrary extends StatefulWidget {
  final VoidCallback? onOpenHomes;
  final bool embedTopSafeArea;

  const PocketAudioLearningLibrary({
    super.key,
    this.onOpenHomes,
    this.embedTopSafeArea = true,
  });

  @override
  State<PocketAudioLearningLibrary> createState() =>
      _PocketAudioLearningLibraryState();
}

class _PocketAudioLearningLibraryState
    extends State<PocketAudioLearningLibrary> {
  final _audioService = PocketAudioLearningService.instance;
  late String _selectedGroup; // 'all' | 'english' | 'psc'
  String _selectedCategory = 'All';
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    final activeTrack = PocketLearningTrackService.activeTrackNotifier.value;
    _selectedGroup = activeTrack == PocketLearningTrackService.trackPsc
        ? 'psc'
        : 'english';
    _audioService.init();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    if (PocketAdMobService.instance.isUserVipSync()) return;
    if (!PocketAdMobService.enableLearningBannerAds) return;
    final banner = BannerAd(
      adUnitId: PocketAdMobService.instance.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _isBannerLoaded = true);
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
        },
      ),
    );
    banner.load();
    _bannerAd = banner;
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Future<void> _handleTrackTap(
    PocketAudioTrack track,
    List<PocketAudioTrack> visibleTracks,
  ) async {
    HapticFeedback.selectionClick();
    if (_audioService.canPlayTrack(track)) {
      if (_audioService.currentTrackNotifier.value?.id == track.id) {
        await _audioService.togglePlayPause();
      } else {
        await _audioService.playTrack(track, playlist: visibleTracks);
      }
      return;
    }

    // Free user tapped a locked track -> show Rewarded Ad unlock dialog
    if (!mounted) return;
    final unlock = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF132A1E), Color(0xFF0A0F1A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFF1DB954).withValues(alpha: 0.7),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎧', style: TextStyle(fontSize: 36)),
              const SizedBox(height: 10),
              Text(
                'Unlock Full Audio Library',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Watch 1 short video ad to unlock 30 minutes of unlimited background audio learning (works with screen off!).',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(ctx, true),
                  icon: const Icon(Icons.play_circle_fill_rounded,
                      color: Colors.black),
                  label: Text(
                    'Watch Ad & Unlock 30 Min',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1DB954),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(
                  'Maybe Later',
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (unlock != true || !mounted) return;
    await PocketAdMobService.instance.showRewardedAd(
      context: context,
      onUserEarnedReward: (_) {
        unawaited(_audioService.grantRewardedPass().then((_) {
          return _audioService.playTrack(track, playlist: visibleTracks);
        }));
      },
    );
  }

  void _cycleSpeed() {
    const speeds = [0.8, 1.0, 1.2, 1.5];
    final current = _audioService.playbackSpeedNotifier.value;
    final idx = speeds.indexWhere((s) => (s - current).abs() < 0.05);
    final next = speeds[(idx + 1) % speeds.length];
    _audioService.setSpeed(next);
  }

  @override
  Widget build(BuildContext context) {
    final topInset =
        widget.embedTopSafeArea ? MediaQuery.of(context).padding.top : 0.0;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A1912), Color(0xFF070B0D), Color(0xFF090D16)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: topInset + 56),
          Expanded(
            child: ValueListenableBuilder<List<PocketAudioTrack>>(
              valueListenable: _audioService.dynamicPscTracksNotifier,
              builder: (context, _, __) {
                final groupTracks =
                    _audioService.getAllTracks(trackGroup: _selectedGroup);
                final categories = <String>[
                  'All',
                  ...{for (final t in groupTracks) t.category},
                ];
                if (!categories.contains(_selectedCategory)) {
                  _selectedCategory = 'All';
                }
                final visibleTracks = _selectedCategory == 'All'
                    ? groupTracks
                    : groupTracks
                        .where((t) => t.category == _selectedCategory)
                        .toList();

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildGroupSwitcher(),
                            const SizedBox(height: 12),
                            _buildNowPlayingHero(visibleTracks),
                            const SizedBox(height: 12),
                            _buildPassBanner(),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 34,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: categories.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 8),
                                itemBuilder: (context, index) {
                                  final cat = categories[index];
                                  final selected = cat == _selectedCategory;
                                  return GestureDetector(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      setState(() => _selectedCategory = cat);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? const Color(0xFF1DB954)
                                            : Colors.white
                                                .withValues(alpha: 0.08),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: selected
                                              ? const Color(0xFF1DB954)
                                              : Colors.white12,
                                        ),
                                      ),
                                      child: Text(
                                        cat,
                                        style: GoogleFonts.outfit(
                                          color: selected
                                              ? Colors.black
                                              : Colors.white70,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 110),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final track = visibleTracks[index];
                            return _buildTrackRow(track, visibleTracks);
                          },
                          childCount: visibleTracks.length,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (_isBannerLoaded && _bannerAd != null)
            Container(
              color: Colors.black,
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
    );
  }

  Widget _buildGroupSwitcher() {
    Widget chip(String key, String label) {
      final active = _selectedGroup == key;
      return Expanded(
        child: GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              _selectedGroup = key;
              _selectedCategory = 'All';
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFF1DB954).withValues(alpha: 0.20)
                  : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: active
                    ? const Color(0xFF1DB954)
                    : Colors.white.withValues(alpha: 0.12),
                width: active ? 1.4 : 1.0,
              ),
            ),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  color: active ? const Color(0xFF6EE7B7) : Colors.white70,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        chip('english', '🇬🇧 English Audio'),
        const SizedBox(width: 8),
        chip('psc', '📚 PSC (Mal + Eng + Maths)'),
        const SizedBox(width: 8),
        chip('all', 'All'),
      ],
    );
  }

  Widget _buildNowPlayingHero(List<PocketAudioTrack> visibleTracks) {
    return ValueListenableBuilder<PocketAudioTrack?>(
      valueListenable: _audioService.currentTrackNotifier,
      builder: (context, activeTrack, _) {
        final displayTrack = activeTrack ??
            (visibleTracks.isNotEmpty
                ? visibleTracks.first
                : PocketAudioLearningService.builtInTracks.first);

        return ValueListenableBuilder<bool>(
          valueListenable: _audioService.isPlayingNotifier,
          builder: (context, isPlaying, _) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF14532D), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF1DB954).withValues(alpha: 0.55),
                  width: 1.3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1DB954).withValues(alpha: 0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1DB954),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          isPlaying
                              ? '🎧 PLAYING IN BACKGROUND'
                              : '🎧 SPOTIFY-STYLE AUDIO LEARNING',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const Spacer(),
                      ValueListenableBuilder<double>(
                        valueListenable: _audioService.playbackSpeedNotifier,
                        builder: (context, speed, _) => GestureDetector(
                          onTap: _cycleSpeed,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.white24),
                            ),
                            child: Text(
                              '${speed.toStringAsFixed(1)}x',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    displayTrack.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 16.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ValueListenableBuilder<int>(
                    valueListenable: _audioService.currentLineIndexNotifier,
                    builder: (context, lineIdx, _) {
                      final line = (activeTrack?.id == displayTrack.id &&
                              lineIdx < displayTrack.scriptLines.length)
                          ? displayTrack.scriptLines[lineIdx]
                          : displayTrack.subtitle;
                      return Text(
                        line,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFCBD5E1),
                          fontSize: 12,
                          height: 1.35,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => _audioService.playPrevious(),
                        icon: const Icon(Icons.skip_previous_rounded,
                            color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () =>
                            _handleTrackTap(displayTrack, visibleTracks),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            color: Color(0xFF1DB954),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            (isPlaying && activeTrack?.id == displayTrack.id)
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: Colors.black,
                            size: 28,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => _audioService.playNext(),
                        icon: const Icon(Icons.skip_next_rounded,
                            color: Colors.white),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Screen off & headset controls active',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF86EFAC),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPassBanner() {
    return ValueListenableBuilder<bool>(
      valueListenable: _audioService.hasActivePassNotifier,
      builder: (context, hasPass, _) {
        if (hasPass) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified_rounded,
                    color: Color(0xFF34D399), size: 17),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Full Audio Library Unlocked • Listen uninterrupted!',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA7F3D0),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return GestureDetector(
          onTap: () async {
            await PocketAdMobService.instance.showRewardedAd(
              context: context,
              onUserEarnedReward: (_) {
                _audioService.grantRewardedPass();
              },
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFFFD700).withValues(alpha: 0.50),
              ),
            ),
            child: Row(
              children: [
                const Text('🎬', style: TextStyle(fontSize: 15)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Free Preview active • Tap to Watch 1 Ad & Unlock 30-Min Full Audio',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFFDE68A),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded,
                    color: Color(0xFFFFD700), size: 13),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTrackRow(
    PocketAudioTrack track,
    List<PocketAudioTrack> visibleTracks,
  ) {
    return ValueListenableBuilder<PocketAudioTrack?>(
      valueListenable: _audioService.currentTrackNotifier,
      builder: (context, activeTrack, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: _audioService.isPlayingNotifier,
          builder: (context, isPlaying, _) {
            final isCurrent = activeTrack?.id == track.id;
            final unlocked = _audioService.canPlayTrack(track);

            return GestureDetector(
              onTap: () => _handleTrackTap(track, visibleTracks),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                decoration: BoxDecoration(
                  color: isCurrent
                      ? const Color(0xFF1DB954).withValues(alpha: 0.14)
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isCurrent
                        ? const Color(0xFF1DB954)
                        : Colors.white.withValues(alpha: 0.09),
                    width: isCurrent ? 1.3 : 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? const Color(0xFF1DB954)
                            : Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        !unlocked
                            ? Icons.lock_rounded
                            : (isCurrent && isPlaying)
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                        color: isCurrent
                            ? Colors.black
                            : unlocked
                                ? const Color(0xFF6EE7B7)
                                : const Color(0xFFFFD700),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            track.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              color: isCurrent
                                  ? const Color(0xFF6EE7B7)
                                  : Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${track.category} • ${track.subtitle}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: Colors.white60,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: track.isFreePreview
                            ? const Color(0xFF10B981).withValues(alpha: 0.16)
                            : Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        track.isFreePreview ? 'FREE' : track.durationLabel,
                        style: GoogleFonts.outfit(
                          color: track.isFreePreview
                              ? const Color(0xFF34D399)
                              : Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Compact Spotify-style mini-player bar shown above the bottom navigation bar
/// whenever an Audio Learning track is loaded.
class PocketAudioLearningMiniPlayer extends StatelessWidget {
  const PocketAudioLearningMiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final service = PocketAudioLearningService.instance;
    return ValueListenableBuilder<PocketAudioTrack?>(
      valueListenable: service.currentTrackNotifier,
      builder: (context, track, _) {
        if (track == null) return const SizedBox.shrink();
        return ValueListenableBuilder<bool>(
          valueListenable: service.isPlayingNotifier,
          builder: (context, isPlaying, _) {
            return Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF14532D), Color(0xFF0F172A)],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFF1DB954).withValues(alpha: 0.7),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Text('🎧', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          track.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          isPlaying
                              ? 'Playing • ${track.category}'
                              : 'Paused • ${track.category}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF86EFAC),
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => service.togglePlayPause(),
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_circle_filled_rounded
                          : Icons.play_circle_fill_rounded,
                      color: const Color(0xFF1DB954),
                      size: 28,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => service.playNext(),
                    icon: const Icon(
                      Icons.skip_next_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => service.stop(),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white54,
                      size: 18,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
