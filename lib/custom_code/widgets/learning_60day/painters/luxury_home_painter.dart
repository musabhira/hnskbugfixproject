import 'dart:math' as math;
import 'package:flutter/material.dart';

class LuxuryHomeArtworkWidget extends StatefulWidget {
  final String slug;
  final double? ambientProg;
  final bool isDamaged;
  final bool isNight;

  const LuxuryHomeArtworkWidget({
    super.key,
    required this.slug,
    this.ambientProg,
    this.isDamaged = false,
    this.isNight = false,
  });

  @override
  State<LuxuryHomeArtworkWidget> createState() =>
      _LuxuryHomeArtworkWidgetState();
}

class _LuxuryHomeArtworkWidgetState extends State<LuxuryHomeArtworkWidget>
    with SingleTickerProviderStateMixin {
  AnimationController? _internalController;

  @override
  void initState() {
    super.initState();
    if (widget.ambientProg == null) {
      _internalController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 10),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.ambientProg != null) {
      return CustomPaint(
        painter: LuxuryHomePainter(
          slug: widget.slug,
          ambientProg: widget.ambientProg!,
          isDamaged: widget.isDamaged,
          isNight: widget.isNight,
        ),
        size: Size.infinite,
      );
    }

    return AnimatedBuilder(
      animation: _internalController!,
      builder: (context, _) {
        return CustomPaint(
          painter: LuxuryHomePainter(
            slug: widget.slug,
            ambientProg: _internalController!.value,
            isDamaged: widget.isDamaged,
            isNight: widget.isNight,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class LuxuryHomePainter extends CustomPainter {
  final String slug;
  final double ambientProg;
  final bool isDamaged;
  final bool isNight;

  LuxuryHomePainter({
    required this.slug,
    this.ambientProg = 0.0,
    this.isDamaged = false,
    this.isNight = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    switch (slug) {
      case 'furj_khalifa':
        _paintFurjKhalifa(canvas, size);
        break;
      case 'raj_mahal':
        _paintRajMahal(canvas, size);
        break;
      case 'white_crest':
        _paintWhiteCrest(canvas, size);
        break;
      case 'crowningham_palace':
        _paintCrowninghamPalace(canvas, size);
        break;
      case 'marina_skycrest':
        _paintMarinaSkycrest(canvas, size);
        break;
      default:
        _paintFurjKhalifa(canvas, size);
    }

    if (isDamaged) {
      _paintDamageOverlay(canvas, size);
    }
  }

  /// Shared sleek brushed-steel & frosted-glass monument signpost on twin steel posts
  void _paintArchitecturalSignpost(
    Canvas canvas, {
    required double centerX,
    required double groundY,
    required double width,
    required double height,
    required String title,
  }) {
    final double boardBottom = groundY - height * 0.55;
    final double boardTop = boardBottom - height;
    final double postSpread = width * 0.34;

    // Twin brushed-steel support poles
    final polePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF1F5F9), Color(0xFF94A3B8), Color(0xFF475569)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(centerX - postSpread, boardBottom, postSpread * 2, groundY - boardBottom));

    for (final px in [centerX - postSpread, centerX + postSpread]) {
      canvas.drawRect(
        Rect.fromLTWH(px - 2.2, boardBottom - 2, 4.4, groundY - boardBottom + 2),
        polePaint,
      );
      // Base flange
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(px, groundY), width: 9, height: 3.5),
          const Radius.circular(1.5),
        ),
        Paint()..color = const Color(0xFF64748B),
      );
    }

    // Drop shadow behind board
    final boardRect = Rect.fromLTWH(centerX - width / 2, boardTop, width, height);
    canvas.drawRRect(
      RRect.fromRectAndRadius(boardRect.shift(const Offset(0, 2)), const Radius.circular(6)),
      Paint()..color = Colors.black.withValues(alpha: 0.35),
    );

    // Brushed-steel outer bezel
    canvas.drawRRect(
      RRect.fromRectAndRadius(boardRect, const Radius.circular(6)),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFF8FAFC), Color(0xFF94A3B8), Color(0xFF64748B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(boardRect),
    );

    // Frosted smoked-glass inner plate
    final innerRect = boardRect.deflate(2.0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(innerRect, const Radius.circular(4.5)),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(innerRect),
    );

    // Subtle glass top highlight sheen
    canvas.drawLine(
      Offset(innerRect.left + 4, innerRect.top + 1.5),
      Offset(innerRect.right - 4, innerRect.top + 1.5),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.32)
        ..strokeWidth = 1.0,
    );

    // Crisp metallic-white architectural lettering
    final tp = TextPainter(
      text: TextSpan(
        text: title,
        style: TextStyle(
          color: const Color(0xFFF8FAFC),
          fontSize: math.max(7.5, height * 0.44),
          fontWeight: FontWeight.w800,
          letterSpacing: 1.4,
          shadows: const [
            Shadow(color: Colors.black54, blurRadius: 2, offset: Offset(0, 1)),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
      canvas,
      Offset(centerX - tp.width / 2, innerRect.center.dy - tp.height / 2),
    );
  }

  /// Shared animated sky patrol: flying helicopters, orbital satellite & security drones
  void _paintSkyPatrol(
    Canvas canvas,
    Size size, {
    required double heli1BaseY,
    required double heli2BaseY,
    required double satBaseY,
    required double droneBaseY,
    bool singleHelicopterOnly = false,
  }) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final t = ambientProg;
    final pulse = 0.55 + 0.45 * math.sin(t * math.pi * 2);

    void drawHelicopter(
      double hx,
      double hy, {
      required bool facingRight,
      required bool isPolice,
    }) {
      final dir = facingRight ? 1.0 : -1.0;

      // Landing skids
      final skidPaint = Paint()
        ..color = const Color(0xFF94A3B8)
        ..strokeWidth = 1.4;
      canvas.drawLine(
        Offset(hx - w * 0.025, hy + h * 0.015),
        Offset(hx + w * 0.025, hy + h * 0.015),
        skidPaint,
      );

      // Fuselage
      canvas.drawOval(
        Rect.fromCenter(center: Offset(hx, hy), width: w * 0.082, height: h * 0.026),
        Paint()
          ..shader = LinearGradient(
            colors: isPolice
                ? const [Color(0xFF1E40AF), Color(0xFF0F172A)]
                : const [Color(0xFFF59E0B), Color(0xFF78350F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(Rect.fromCenter(center: Offset(hx, hy), width: w * 0.082, height: h * 0.026)),
      );

      // Cockpit glass
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(hx + dir * w * 0.018, hy - h * 0.002),
          width: w * 0.036,
          height: h * 0.014,
        ),
        Paint()..color = const Color(0xFF7DD3FC),
      );

      // Tail boom & tail rotor
      canvas.drawLine(
        Offset(hx - dir * w * 0.035, hy),
        Offset(hx - dir * w * 0.084, hy - h * 0.005),
        Paint()
          ..color = isPolice ? const Color(0xFF60A5FA) : const Color(0xFFFDE047)
          ..strokeWidth = 2.4,
      );
      canvas.drawCircle(
        Offset(hx - dir * w * 0.084, hy - h * 0.005),
        w * 0.012,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );

      // Spinning main rotor (rapidly oscillating width)
      final rotorW = w * (0.025 + 0.052 * math.sin(t * math.pi * 24).abs());
      canvas.drawLine(
        Offset(hx - rotorW, hy - h * 0.018),
        Offset(hx + rotorW, hy - h * 0.018),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.9)
          ..strokeWidth = 2.0,
      );

      // Searchlight cone at night
      if (isNight) {
        final beam = Path()
          ..moveTo(hx + dir * w * 0.015, hy + h * 0.01)
          ..lineTo(hx + dir * w * 0.06, hy + h * 0.09)
          ..lineTo(hx - dir * w * 0.01, hy + h * 0.09)
          ..close();
        canvas.drawPath(
          beam,
          Paint()..color = const Color(0xFFFEF08A).withValues(alpha: 0.18),
        );
      }

      // Police siren / VIP nav beacon
      final sirenBlink = math.sin(t * math.pi * 12) > 0;
      canvas.drawCircle(
        Offset(hx, hy + h * 0.012),
        2.5,
        Paint()
          ..color = isPolice
              ? (sirenBlink ? const Color(0xFFEF4444) : const Color(0xFF38BDF8))
              : const Color(0xFFFDE047),
      );
    }

    // Helicopter 1: Wide continuous orbit across the sky
    final double orbit1 = math.sin(t * math.pi * 2);
    final double heli1X = cx + orbit1 * w * 0.36;
    final double heli1Y = heli1BaseY + math.cos(t * math.pi * 4) * h * 0.014;
    final bool heli1Right = math.cos(t * math.pi * 2) >= 0;
    drawHelicopter(heli1X, heli1Y, facingRight: heli1Right, isPolice: true);

    if (singleHelicopterOnly) return;

    // Helicopter 2: Counter-orbiting VIP chopper
    final double orbit2 = math.cos(t * math.pi * 2);
    final double heli2X = cx + orbit2 * w * 0.34;
    final double heli2Y = heli2BaseY + math.sin(t * math.pi * 4) * h * 0.014;
    final bool heli2Right = -math.sin(t * math.pi * 2) >= 0;
    drawHelicopter(heli2X, heli2Y, facingRight: heli2Right, isPolice: false);

    // Orbital Satellite gliding across the upper sky
    final double satX = w * (0.12 + ((t * 0.76 + 0.15) % 0.76));
    final double satY = satBaseY + math.sin(t * math.pi * 2) * h * 0.01;
    canvas.drawRect(
      Rect.fromCenter(center: Offset(satX, satY), width: w * 0.028, height: h * 0.020),
      Paint()..color = const Color(0xFFE2E8F0),
    );
    canvas.drawRect(
      Rect.fromCenter(center: Offset(satX - w * 0.036, satY), width: w * 0.036, height: h * 0.013),
      Paint()..color = const Color(0xFF0284C7),
    );
    canvas.drawRect(
      Rect.fromCenter(center: Offset(satX + w * 0.036, satY), width: w * 0.036, height: h * 0.013),
      Paint()..color = const Color(0xFF0284C7),
    );
    // Satellite telemetry dish + blinking beam
    canvas.drawCircle(
      Offset(satX, satY + h * 0.013),
      2.6,
      Paint()..color = const Color(0xFF22D3EE).withValues(alpha: pulse),
    );

    // Security Drone patrolling left-to-right
    final double droneX = cx - math.sin(t * math.pi * 2 + 1.0) * w * 0.30;
    final double droneY = droneBaseY + math.cos(t * math.pi * 6) * h * 0.008;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(droneX, droneY), width: w * 0.042, height: h * 0.011),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF334155),
    );
    canvas.drawCircle(
      Offset(droneX, droneY + 1),
      2.2,
      Paint()..color = const Color(0xFFEF4444).withValues(alpha: pulse),
    );
  }

  /// 🏙️ Furj Khalifa — Realistic towering supertall with 3D cylindrical glass shading,
  /// warm orange-amber podium (no pool), "BURJ KHALIFA" entrance plaque, helipad,
  /// LED dot lights, flying helicopters, orbital satellite & security drones.
  void _paintFurjKhalifa(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final baseY = h * 0.96;

    // 1. Subtle ground shadow (NO pool)
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, baseY + h * 0.01),
        width: w * 0.86,
        height: h * 0.034,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.30),
    );

    void drawRealisticWing(
      double leftX,
      double rightX,
      double topY,
      double botY, {
      bool dotLeft = true,
      bool dotRight = true,
    }) {
      final tw = rightX - leftX;
      if (tw <= 1 || botY <= topY) return;
      final rect = Rect.fromLTWH(leftX, topY, tw, botY - topY);

      // Day vs Night glass facade gradient
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: Radius.circular(tw * 0.32),
          topRight: Radius.circular(tw * 0.32),
        ),
        Paint()
          ..shader = LinearGradient(
            colors: isNight
                ? const [
                    Color(0xFF020617),
                    Color(0xFF0F172A),
                    Color(0xFF1E3A8A),
                    Color(0xFF38BDF8),
                    Color(0xFF0F172A),
                    Color(0xFF020617),
                  ]
                : const [
                    Color(0xFF0C4A6E),
                    Color(0xFF0284C7),
                    Color(0xFF7DD3FC),
                    Color(0xFFF0F9FF),
                    Color(0xFF38BDF8),
                    Color(0xFF075985),
                  ],
            stops: const [0.0, 0.22, 0.44, 0.56, 0.78, 1.0],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(rect),
      );

      // Vertical mullions
      final mullionPaint = Paint()
        ..color = const Color(0xFF082F49).withValues(alpha: 0.30)
        ..strokeWidth = 0.8;
      final int cols = math.max(2, (tw / 6).floor());
      for (int c = 1; c < cols; c++) {
        final mx = leftX + (tw * c / cols);
        canvas.drawLine(Offset(mx, topY + 3), Offset(mx, botY), mullionPaint);
      }

      // Horizontal floor bands + twinkling LED dot lights
      final floorStep = math.max(4.5, h * 0.013);
      final bandPaint = Paint()
        ..color = (isNight ? const Color(0xFF38BDF8) : const Color(0xFFE0F2FE))
            .withValues(alpha: isNight ? 0.45 : 0.55)
        ..strokeWidth = 1.0;
      int rowIdx = 0;
      for (double y = topY + floorStep; y < botY; y += floorStep) {
        canvas.drawLine(Offset(leftX + 0.5, y), Offset(rightX - 0.5, y), bandPaint);
        if (rowIdx % 2 == 0 && tw > 9) {
          final ledGlow = 0.45 +
              0.55 * math.sin((ambientProg * math.pi * 2) + rowIdx * 0.8);
          final ledPaint = Paint()
            ..color = (isNight ? const Color(0xFFFDE047) : const Color(0xFFFEF08A))
                .withValues(alpha: (isNight ? 0.95 : 0.78) * ledGlow);
          if (dotLeft) {
            canvas.drawCircle(Offset(leftX + 2.2, y - 1.5), isNight ? 1.6 : 1.3, ledPaint);
          }
          if (dotRight) {
            canvas.drawCircle(Offset(rightX - 2.2, y - 1.5), isNight ? 1.6 : 1.3, ledPaint);
          }
        }
        rowIdx++;
      }

      // Setback terrace ring + corner LED beacon dots
      canvas.drawLine(
        Offset(leftX, topY + 2),
        Offset(rightX, topY + 2),
        Paint()
          ..color = const Color(0xFFF8FAFC).withValues(alpha: 0.92)
          ..strokeWidth = 2.0,
      );
      final cornerPulse = 0.6 + 0.4 * math.sin(ambientProg * math.pi * 2);
      final cornerPaint = Paint()
        ..color = const Color(0xFFFDE047).withValues(alpha: 0.95 * cornerPulse);
      if (dotLeft) {
        canvas.drawCircle(Offset(leftX + 1.5, topY + 2), 2.3, cornerPaint);
      }
      if (dotRight) {
        canvas.drawCircle(Offset(rightX - 1.5, topY + 2), 2.3, cornerPaint);
      }

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: Radius.circular(tw * 0.32),
          topRight: Radius.circular(tw * 0.32),
        ),
        Paint()
          ..color = const Color(0xFF0C4A6E).withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0,
      );
    }

    final double podiumTop = baseY - h * 0.09;

    // 2. Asymmetric Spiraling Y-Plan Setbacks
    drawRealisticWing(cx - w * 0.26, cx - w * 0.185, h * 0.71, podiumTop);
    drawRealisticWing(cx + w * 0.185, cx + w * 0.26, h * 0.74, podiumTop);

    drawRealisticWing(cx - w * 0.205, cx - w * 0.135, h * 0.58, podiumTop);
    drawRealisticWing(cx + w * 0.135, cx + w * 0.205, h * 0.62, podiumTop);

    drawRealisticWing(cx - w * 0.155, cx - w * 0.088, h * 0.45, podiumTop);
    drawRealisticWing(cx + w * 0.088, cx + w * 0.155, h * 0.49, podiumTop);

    drawRealisticWing(cx - w * 0.115, cx - w * 0.052, h * 0.33, podiumTop);
    drawRealisticWing(cx + w * 0.052, cx + w * 0.115, h * 0.37, podiumTop);

    drawRealisticWing(cx - w * 0.078, cx - w * 0.022, h * 0.22, podiumTop);
    drawRealisticWing(cx + w * 0.022, cx + w * 0.078, h * 0.26, podiumTop);

    // Central high core & upper telescopic tiers
    drawRealisticWing(cx - w * 0.045, cx + w * 0.045, h * 0.125, podiumTop);
    drawRealisticWing(cx - w * 0.028, cx + w * 0.028, h * 0.075, h * 0.15);
    drawRealisticWing(cx - w * 0.015, cx + w * 0.015, h * 0.04, h * 0.09);

    // Observation Sky-Deck glowing golden ring at h*0.15
    canvas.drawRect(
      Rect.fromCenter(center: Offset(cx, h * 0.15), width: w * 0.095, height: 4.5),
      Paint()..color = const Color(0xFFFDE047),
    );

    // Helipad deck on right setback at h*0.49
    canvas.drawRect(
      Rect.fromCenter(center: Offset(cx + w * 0.122, h * 0.488), width: w * 0.068, height: 4.0),
      Paint()..color = const Color(0xFF334155),
    );
    canvas.drawCircle(
      Offset(cx + w * 0.122, h * 0.484),
      2.2,
      Paint()..color = const Color(0xFF22D3EE),
    );

    // 3. Telescopic Needle Spire + Top Communication Dish + Aviation Strobe
    canvas.drawLine(
      Offset(cx, h * 0.008),
      Offset(cx, h * 0.045),
      Paint()
        ..color = const Color(0xFFF8FAFC)
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    final pulse = 0.55 + 0.45 * math.sin(ambientProg * math.pi * 2);
    canvas.drawCircle(
      Offset(cx, h * 0.008),
      5.5 * pulse + 2,
      Paint()..color = const Color(0xFFFDE047).withValues(alpha: 0.65 * pulse),
    );
    canvas.drawCircle(
      Offset(cx, h * 0.008),
      2.4,
      Paint()..color = Colors.white,
    );

    // 4. Warm Orange-Amber Sandstone Podium + Grand Entrance Doors + "BURJ KHALIFA" Plaque
    final podiumRect = Rect.fromLTWH(cx - w * 0.39, podiumTop, w * 0.78, h * 0.09);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        podiumRect,
        topLeft: const Radius.circular(8),
        topRight: const Radius.circular(8),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFDBA74), Color(0xFFEA580C), Color(0xFF9A3412)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(podiumRect),
    );
    for (int i = -5; i <= 5; i++) {
      if (i.abs() <= 1) continue;
      final ax = cx + i * w * 0.062;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromCenter(
            center: Offset(ax, baseY - h * 0.03),
            width: w * 0.036,
            height: h * 0.046,
          ),
          topLeft: const Radius.circular(10),
          topRight: const Radius.circular(10),
        ),
        Paint()..color = const Color(0xFF431407),
      );
    }

    // Grand Center Entrance Portal & Double Glass/Gold Doors
    final doorPortal = Rect.fromCenter(
      center: Offset(cx, baseY - h * 0.034),
      width: w * 0.14,
      height: h * 0.068,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        doorPortal,
        topLeft: const Radius.circular(16),
        topRight: const Radius.circular(16),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFEF08A), Color(0xFFF59E0B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(doorPortal),
    );
    final innerDoor = Rect.fromCenter(
      center: Offset(cx, baseY - h * 0.030),
      width: w * 0.10,
      height: h * 0.056,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        innerDoor,
        topLeft: const Radius.circular(12),
        topRight: const Radius.circular(12),
      ),
      Paint()..color = const Color(0xFF0F172A),
    );
    canvas.drawLine(
      Offset(cx, baseY - h * 0.058),
      Offset(cx, baseY),
      Paint()
        ..color = const Color(0xFFFBBF24)
        ..strokeWidth = 1.6,
    );

    // Sleek brushed-steel & glass "BURJ KHALIFA" monument signpost on twin poles
    _paintArchitecturalSignpost(
      canvas,
      centerX: cx + w * 0.25,
      groundY: baseY,
      width: w * 0.26,
      height: h * 0.032,
      title: 'BURJ KHALIFA',
    );

    // Entrance steps
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(cx, baseY + h * 0.005),
        width: w * 0.20,
        height: h * 0.012,
      ),
      Paint()..color = const Color(0xFFFED7AA),
    );

    // 5. Flanking Palm Trees
    for (final px in [cx - w * 0.42, cx - w * 0.37, cx + w * 0.37, cx + w * 0.42]) {
      canvas.drawLine(
        Offset(px, baseY),
        Offset(px, baseY - h * 0.08),
        Paint()
          ..color = const Color(0xFF78350F)
          ..strokeWidth = 2.6,
      );
      for (double ang = -0.8; ang <= 0.8; ang += 0.4) {
        canvas.drawLine(
          Offset(px, baseY - h * 0.08),
          Offset(
            px + math.sin(ang) * w * 0.04,
            baseY - h * 0.09 - math.cos(ang).abs() * h * 0.015,
          ),
          Paint()
            ..color = const Color(0xFF16A34A)
            ..strokeWidth = 2.2
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    // 6. Animated Helicopters, Orbital Satellite & Drone
    _paintSkyPatrol(
      canvas,
      size,
      heli1BaseY: h * 0.32,
      heli2BaseY: h * 0.20,
      satBaseY: h * 0.08,
      droneBaseY: h * 0.44,
    );
  }

  /// 🕌 Raj Mahal — Directly placed onto the planet ground (NO pool/ground strip),
  /// ultra-detailed 3D marble dome, 4 octagonal 3-tier minarets, carved iwan portal,
  /// "RAJ MAHAL" plaque, day/night golden illumination & orbiting helicopters/satellite.
  void _paintRajMahal(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final baseY = h * 0.95;

    // 1. Subtle ground contact shadow ONLY (NO pool, NO extra ground strip)
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, baseY + h * 0.01),
        width: w * 0.88,
        height: h * 0.034,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.28),
    );

    // 2. Raised Marble Plinth with detailed blind arcade niches & central steps
    final plinthRect = Rect.fromLTWH(cx - w * 0.43, baseY - h * 0.095, w * 0.86, h * 0.095);
    canvas.drawRRect(
      RRect.fromRectAndRadius(plinthRect, const Radius.circular(4)),
      Paint()
        ..shader = LinearGradient(
          colors: isNight
              ? const [Color(0xFFCBD5E1), Color(0xFF94A3B8), Color(0xFF64748B)]
              : const [Color(0xFFFFFFFF), Color(0xFFF1F5F9), Color(0xFFCBD5E1)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(plinthRect),
    );
    for (int i = -7; i <= 7; i++) {
      if (i.abs() <= 1) continue;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromCenter(
            center: Offset(cx + i * w * 0.05, baseY - h * 0.042),
            width: w * 0.028,
            height: h * 0.05,
          ),
          topLeft: const Radius.circular(6),
          topRight: const Radius.circular(6),
        ),
        Paint()..color = isNight ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
      );
    }
    // Grand Marble Steps
    for (int s = 0; s < 3; s++) {
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(cx, baseY - h * 0.015 + s * h * 0.008),
          width: w * (0.12 + s * 0.025),
          height: h * 0.01,
        ),
        Paint()..color = const Color(0xFFE2E8F0),
      );
    }

    // 3. Four 3D-shaded 3-tiered Marble Minarets with balconies & chhatri cupolas
    final minaretSpecs = [
      {'x': cx - w * 0.38, 'h': h * 0.49, 'w': w * 0.040},
      {'x': cx - w * 0.27, 'h': h * 0.39, 'w': w * 0.028},
      {'x': cx + w * 0.27, 'h': h * 0.39, 'w': w * 0.028},
      {'x': cx + w * 0.38, 'h': h * 0.49, 'w': w * 0.040},
    ];
    for (final m in minaretSpecs) {
      final mx = m['x']!;
      final mh = m['h']!;
      final mw = m['w']!;
      final mBot = baseY - h * 0.095;
      final mTop = mBot - mh;
      final mRect = Rect.fromLTWH(mx - mw / 2, mTop, mw, mh);

      canvas.drawRect(
        mRect,
        Paint()
          ..shader = LinearGradient(
            colors: isNight
                ? const [Color(0xFFE2E8F0), Color(0xFF94A3B8), Color(0xFF475569)]
                : const [Color(0xFFFFFFFF), Color(0xFFF1F5F9), Color(0xFF94A3B8)],
            stops: const [0.0, 0.55, 1.0],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(mRect),
      );
      for (final f in [0.28, 0.58, 0.88]) {
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset(mx, mTop + mh * f),
            width: mw * 1.55,
            height: 4.5,
          ),
          Paint()..color = const Color(0xFF94A3B8),
        );
      }
      canvas.drawCircle(
        Offset(mx, mTop - mw * 0.3),
        mw * 0.58,
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFCBD5E1)],
          ).createShader(Rect.fromCircle(center: Offset(mx, mTop - mw * 0.3), radius: mw * 0.6)),
      );
      canvas.drawLine(
        Offset(mx, mTop - mw * 1.35),
        Offset(mx, mTop - mw * 0.7),
        Paint()
          ..color = const Color(0xFFF59E0B)
          ..strokeWidth = 2.0,
      );
    }

    // 4. Main Mausoleum Marble Facade (with 3D sunlit/moonlit shading)
    final bodyRect = Rect.fromLTWH(cx - w * 0.25, baseY - h * 0.41, w * 0.50, h * 0.315);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        bodyRect,
        topLeft: const Radius.circular(5),
        topRight: const Radius.circular(5),
      ),
      Paint()
        ..shader = LinearGradient(
          colors: isNight
              ? const [Color(0xFFE2E8F0), Color(0xFFCBD5E1), Color(0xFF64748B)]
              : const [Color(0xFFFFFFFF), Color(0xFFF8FAFC), Color(0xFFCBD5E1)],
          stops: const [0.0, 0.62, 1.0],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(bodyRect),
    );

    // 5. Flanking Chhatri Domes + Roofline Guldasta Spires
    for (final dx in [-0.155, 0.155]) {
      final chx = cx + w * dx;
      final chy = baseY - h * 0.41;
      canvas.drawRect(
        Rect.fromLTWH(chx - w * 0.04, chy - h * 0.05, w * 0.08, h * 0.05),
        Paint()..color = const Color(0xFFE2E8F0),
      );
      canvas.drawCircle(
        Offset(chx, chy - h * 0.068),
        w * 0.046,
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFCBD5E1)],
          ).createShader(Rect.fromCircle(center: Offset(chx, chy - h * 0.068), radius: w * 0.046)),
      );
      canvas.drawLine(
        Offset(chx, chy - h * 0.125),
        Offset(chx, chy - h * 0.095),
        Paint()
          ..color = const Color(0xFFF59E0B)
          ..strokeWidth = 1.8,
      );
    }

    // 6. Grand Central Bulbous Onion Dome + Lotus Neck + Golden Finial
    final drumRect = Rect.fromLTWH(cx - w * 0.125, baseY - h * 0.485, w * 0.25, h * 0.075);
    canvas.drawRect(
      drumRect,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFCBD5E1)],
        ).createShader(drumRect),
    );
    // Decorative frieze band on drum
    canvas.drawLine(
      Offset(cx - w * 0.125, baseY - h * 0.445),
      Offset(cx + w * 0.125, baseY - h * 0.445),
      Paint()
        ..color = const Color(0xFFF59E0B).withValues(alpha: 0.7)
        ..strokeWidth = 2.0,
    );

    final domePath = Path()
      ..moveTo(cx - w * 0.125, baseY - h * 0.485)
      ..cubicTo(
        cx - w * 0.20, baseY - h * 0.62,
        cx - w * 0.09, baseY - h * 0.74,
        cx, baseY - h * 0.785,
      )
      ..cubicTo(
        cx + w * 0.09, baseY - h * 0.74,
        cx + w * 0.20, baseY - h * 0.62,
        cx + w * 0.125, baseY - h * 0.485,
      )
      ..close();
    canvas.drawPath(
      domePath,
      Paint()
        ..shader = LinearGradient(
          colors: isNight
              ? const [Color(0xFFF8FAFC), Color(0xFFCBD5E1), Color(0xFF64748B)]
              : const [Color(0xFFFFFFFF), Color(0xFFFEF9C3), Color(0xFF94A3B8)],
          stops: const [0.0, 0.55, 1.0],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(Rect.fromLTWH(cx - w * 0.18, baseY - h * 0.79, w * 0.36, h * 0.31)),
    );
    // Golden spire finial
    canvas.drawLine(
      Offset(cx, baseY - h * 0.87),
      Offset(cx, baseY - h * 0.775),
      Paint()
        ..color = const Color(0xFFF59E0B)
        ..strokeWidth = 2.8
        ..strokeCap = StrokeCap.round,
    );

    // 7. Grand Carved Pishtaq Iwan Arch + Golden-Lit Inner Sanctuary
    final pishtaqRect = Rect.fromLTWH(cx - w * 0.108, baseY - h * 0.43, w * 0.216, h * 0.335);
    canvas.drawRect(
      pishtaqRect,
      Paint()
        ..color = const Color(0xFFF59E0B).withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    final iwanRect = Rect.fromLTWH(cx - w * 0.084, baseY - h * 0.37, w * 0.168, h * 0.275);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        iwanRect,
        topLeft: Radius.circular(w * 0.084),
        topRight: Radius.circular(w * 0.084),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF475569), Color(0xFFCBD5E1)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(iwanRect),
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(cx - w * 0.036, baseY - h * 0.205, w * 0.072, h * 0.11),
        topLeft: Radius.circular(w * 0.036),
        topRight: Radius.circular(w * 0.036),
      ),
      Paint()
        ..shader = LinearGradient(
          colors: isNight
              ? const [Color(0xFFFDE047), Color(0xFFD97706)]
              : const [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(cx - w * 0.036, baseY - h * 0.205, w * 0.072, h * 0.11)),
    );

    // Flanking 2-tier shadowed arched niches
    for (final dx in [-0.185, 0.185]) {
      for (final dy in [0.295, 0.18]) {
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Rect.fromCenter(
              center: Offset(cx + w * dx, baseY - h * dy),
              width: w * 0.058,
              height: h * 0.08,
            ),
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
          ),
          Paint()..color = const Color(0xFF475569),
        );
      }
    }

    // Sleek brushed-steel & glass "RAJ MAHAL" monument signpost on twin poles
    _paintArchitecturalSignpost(
      canvas,
      centerX: cx + w * 0.26,
      groundY: baseY,
      width: w * 0.23,
      height: h * 0.038,
      title: 'RAJ MAHAL',
    );

    // 8. 1 Smooth Orbiting Helicopter around Raj Mahal
    _paintSkyPatrol(
      canvas,
      size,
      heli1BaseY: h * 0.14,
      heli2BaseY: h * 0.12,
      satBaseY: h * 0.05,
      droneBaseY: h * 0.34,
      singleHelicopterOnly: true,
    );
  }

  void _paintWhiteCrest(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final baseY = h * 0.92;

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, baseY + h * 0.02), width: w * 0.86, height: h * 0.05),
      Paint()..color = Colors.black.withValues(alpha: 0.25),
    );

    final facadeRect = Rect.fromLTWH(cx - w * 0.38, baseY - h * 0.36, w * 0.76, h * 0.36);
    canvas.drawRRect(
      RRect.fromRectAndRadius(facadeRect, const Radius.circular(4)),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFE2E8F0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(facadeRect),
    );

    final winPaint = Paint()
      ..color = isNight ? const Color(0xFFFDE047) : const Color(0xFF1E293B);
    for (int row = 0; row < 2; row++) {
      for (int col = -3; col <= 3; col++) {
        if (col == 0) continue;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(cx + col * w * 0.095, baseY - h * (0.27 - row * 0.12)),
              width: w * 0.045,
              height: h * 0.07,
            ),
            const Radius.circular(2),
          ),
          winPaint,
        );
      }
    }

    final pedPath = Path()
      ..moveTo(cx - w * 0.17, baseY - h * 0.36)
      ..lineTo(cx, baseY - h * 0.50)
      ..lineTo(cx + w * 0.17, baseY - h * 0.36)
      ..close();
    canvas.drawPath(pedPath, Paint()..color = const Color(0xFFF8FAFC));
    canvas.drawPath(
      pedPath,
      Paint()
        ..color = const Color(0xFF94A3B8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    for (int i = 0; i < 4; i++) {
      final colX = cx - w * 0.12 + i * w * 0.08;
      canvas.drawRect(
        Rect.fromLTWH(colX - w * 0.015, baseY - h * 0.36, w * 0.03, h * 0.36),
        Paint()..color = const Color(0xFFF1F5F9),
      );
    }

    canvas.drawLine(
      Offset(cx, baseY - h * 0.50),
      Offset(cx, baseY - h * 0.64),
      Paint()
        ..color = const Color(0xFFE2E8F0)
        ..strokeWidth = 2,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx, baseY - h * 0.64, w * 0.09, h * 0.055),
      Paint()..color = const Color(0xFFF59E0B),
    );

    _paintSkyPatrol(
      canvas,
      size,
      heli1BaseY: h * 0.24,
      heli2BaseY: h * 0.14,
      satBaseY: h * 0.06,
      droneBaseY: h * 0.34,
    );
  }

  void _paintCrowninghamPalace(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final baseY = h * 0.92;

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, baseY + h * 0.02), width: w * 0.88, height: h * 0.05),
      Paint()..color = Colors.black.withValues(alpha: 0.25),
    );

    final bodyRect = Rect.fromLTWH(cx - w * 0.41, baseY - h * 0.38, w * 0.82, h * 0.38);
    canvas.drawRRect(
      RRect.fromRectAndRadius(bodyRect, const Radius.circular(4)),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFEF3C7), Color(0xFFD97706)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(bodyRect),
    );

    canvas.drawRect(
      Rect.fromLTWH(cx - w * 0.42, baseY - h * 0.42, w * 0.84, h * 0.04),
      Paint()..color = const Color(0xFFFDE68A),
    );
    final ped = Path()
      ..moveTo(cx - w * 0.16, baseY - h * 0.42)
      ..lineTo(cx, baseY - h * 0.53)
      ..lineTo(cx + w * 0.16, baseY - h * 0.42)
      ..close();
    canvas.drawPath(ped, Paint()..color = const Color(0xFFF59E0B));

    final winPaint = Paint()
      ..color = isNight ? const Color(0xFFFDE047) : const Color(0xFF1E293B);
    for (int col = -3; col <= 3; col++) {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromCenter(
            center: Offset(cx + col * w * 0.105, baseY - h * 0.24),
            width: w * 0.052,
            height: h * 0.12,
          ),
          topLeft: const Radius.circular(10),
          topRight: const Radius.circular(10),
        ),
        winPaint,
      );
    }

    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromCenter(center: Offset(cx, baseY - h * 0.07), width: w * 0.18, height: h * 0.14),
        topLeft: const Radius.circular(14),
        topRight: const Radius.circular(14),
      ),
      Paint()
        ..color = const Color(0xFFFBBF24)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    canvas.drawLine(
      Offset(cx, baseY - h * 0.53),
      Offset(cx, baseY - h * 0.67),
      Paint()
        ..color = const Color(0xFFFDE047)
        ..strokeWidth = 2,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx, baseY - h * 0.67, w * 0.10, h * 0.06),
      Paint()..color = const Color(0xFFDC2626),
    );

    _paintSkyPatrol(
      canvas,
      size,
      heli1BaseY: h * 0.22,
      heli2BaseY: h * 0.12,
      satBaseY: h * 0.06,
      droneBaseY: h * 0.34,
    );
  }

  /// 🚢 Marina Skycrest — Triple tapered glass hotel towers, connecting grand glass atrium,
  /// cantilevered SkyPark ship-deck with infinity pool & rooftop palms, brushed-steel signpost
  /// & 1 smooth orbiting helicopter.
  void _paintMarinaSkycrest(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final baseY = h * 0.95;

    // 1. Ground contact shadow
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, baseY + h * 0.012), width: w * 0.90, height: h * 0.036),
      Paint()..color = Colors.black.withValues(alpha: 0.28),
    );

    // 2. Three Tapered Curved Glass Hotel Towers
    final towerTopY = baseY - h * 0.62;
    final towerH = baseY - towerTopY;
    final towerOffsets = [-w * 0.24, 0.0, w * 0.24];

    for (final dx in towerOffsets) {
      final tx = cx + dx;
      final towerPath = Path()
        ..moveTo(tx - w * 0.095, baseY)
        ..quadraticBezierTo(tx - w * 0.088, baseY - towerH * 0.48, tx - w * 0.070, towerTopY)
        ..lineTo(tx + w * 0.070, towerTopY)
        ..quadraticBezierTo(tx + w * 0.088, baseY - towerH * 0.48, tx + w * 0.095, baseY)
        ..close();

      final tRect = Rect.fromLTWH(tx - w * 0.095, towerTopY, w * 0.19, towerH);
      canvas.drawPath(
        towerPath,
        Paint()
          ..shader = LinearGradient(
            colors: isNight
                ? const [
                    Color(0xFF020617),
                    Color(0xFF0F172A),
                    Color(0xFF0284C7),
                    Color(0xFF38BDF8),
                    Color(0xFF0F172A),
                  ]
                : const [
                    Color(0xFF0C4A6E),
                    Color(0xFF0284C7),
                    Color(0xFFBAE6FD),
                    Color(0xFF38BDF8),
                    Color(0xFF075985),
                  ],
            stops: const [0.0, 0.28, 0.52, 0.76, 1.0],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(tRect),
      );

      // Vertical architectural ribs
      final ribPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.32)
        ..strokeWidth = 1.1;
      canvas.drawLine(Offset(tx - w * 0.024, towerTopY), Offset(tx - w * 0.032, baseY), ribPaint);
      canvas.drawLine(Offset(tx + w * 0.024, towerTopY), Offset(tx + w * 0.032, baseY), ribPaint);

      // Illuminated horizontal floor bands + warm room lights
      final int floors = 14;
      for (int f = 1; f < floors; f++) {
        final frac = f / floors;
        final fy = towerTopY + towerH * frac;
        final halfW = w * (0.068 + 0.024 * frac);
        canvas.drawLine(
          Offset(tx - halfW, fy),
          Offset(tx + halfW, fy),
          Paint()
            ..color = (isNight ? const Color(0xFFFDE047) : const Color(0xFFE0F2FE))
                .withValues(alpha: isNight ? 0.65 : 0.45)
            ..strokeWidth = 1.0,
        );
      }

      canvas.drawPath(
        towerPath,
        Paint()
          ..color = const Color(0xFF0C4A6E).withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      );
    }

    // 3. Connecting Glass Atrium Podium & Grand Entrance
    final podiumRect = Rect.fromLTWH(cx - w * 0.37, baseY - h * 0.11, w * 0.74, h * 0.11);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        podiumRect,
        topLeft: const Radius.circular(8),
        topRight: const Radius.circular(8),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF0F172A)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(podiumRect),
    );
    // Illuminated atrium glass ribs
    for (int i = -6; i <= 6; i++) {
      final ax = cx + i * w * 0.052;
      canvas.drawLine(
        Offset(ax, baseY - h * 0.11),
        Offset(ax, baseY),
        Paint()
          ..color = const Color(0xFF38BDF8).withValues(alpha: 0.4)
          ..strokeWidth = 1.0,
      );
    }
    // Center VIP glass portal
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromCenter(center: Offset(cx, baseY - h * 0.042), width: w * 0.12, height: h * 0.084),
        topLeft: const Radius.circular(14),
        topRight: const Radius.circular(14),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFBAE6FD), Color(0xFF0284C7)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromCenter(center: Offset(cx, baseY - h * 0.042), width: w * 0.12, height: h * 0.084)),
    );

    // 4. Iconic Cantilevered SkyPark Ship-Deck + Infinity Pool + Rooftop Palms
    final deckTop = towerTopY - h * 0.065;
    final skyDeck = Path()
      ..moveTo(cx - w * 0.44, towerTopY - h * 0.005)
      ..quadraticBezierTo(cx, deckTop - h * 0.055, cx + w * 0.46, towerTopY - h * 0.03)
      ..lineTo(cx + w * 0.39, towerTopY + h * 0.025)
      ..quadraticBezierTo(cx, towerTopY + h * 0.005, cx - w * 0.40, towerTopY + h * 0.025)
      ..close();
    canvas.drawPath(
      skyDeck,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFF8FAFC), Color(0xFFCBD5E1), Color(0xFF64748B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(cx - w * 0.44, deckTop - h * 0.05, w * 0.90, h * 0.10)),
    );

    // Glowing Infinity Pool strip along the SkyPark
    canvas.drawLine(
      Offset(cx - w * 0.34, towerTopY - h * 0.025),
      Offset(cx + w * 0.34, towerTopY - h * 0.040),
      Paint()
        ..color = const Color(0xFF22D3EE)
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );

    // SkyPark Rooftop Palms + Observation Lounge
    for (final px in [cx - w * 0.28, cx - w * 0.12, cx + w * 0.12, cx + w * 0.28]) {
      canvas.drawLine(
        Offset(px, towerTopY - h * 0.025),
        Offset(px, towerTopY - h * 0.075),
        Paint()
          ..color = const Color(0xFF78350F)
          ..strokeWidth = 1.8,
      );
      canvas.drawCircle(
        Offset(px, towerTopY - h * 0.080),
        w * 0.018,
        Paint()..color = const Color(0xFF16A34A),
      );
    }

    // Bow Aviation Beacon
    final pulse = 0.55 + 0.45 * math.sin(ambientProg * math.pi * 2);
    canvas.drawCircle(
      Offset(cx + w * 0.45, towerTopY - h * 0.032),
      3.5 * pulse + 1.5,
      Paint()..color = const Color(0xFFFDE047).withValues(alpha: 0.7 * pulse),
    );

    // 5. Brushed-Steel & Frosted-Glass "MARINA SKYCREST" Signpost
    _paintArchitecturalSignpost(
      canvas,
      centerX: cx + w * 0.26,
      groundY: baseY,
      width: w * 0.28,
      height: h * 0.038,
      title: 'MARINA SKYCREST',
    );

    // 6. 1 Smooth Orbiting Helicopter above SkyPark
    _paintSkyPatrol(
      canvas,
      size,
      heli1BaseY: h * 0.12,
      heli2BaseY: h * 0.12,
      satBaseY: h * 0.05,
      droneBaseY: h * 0.30,
      singleHelicopterOnly: true,
    );
  }

  void _paintDamageOverlay(Canvas canvas, Size size) {
    final smokePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.42)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(
      Offset(size.width * 0.46, size.height * 0.42),
      size.width * 0.12,
      smokePaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.34),
      size.width * 0.10,
      smokePaint,
    );
  }

  @override
  bool shouldRepaint(covariant LuxuryHomePainter oldDelegate) {
    return oldDelegate.slug != slug ||
        oldDelegate.isDamaged != isDamaged ||
        oldDelegate.isNight != isNight ||
        (oldDelegate.ambientProg - ambientProg).abs() > 0.005;
  }
}
