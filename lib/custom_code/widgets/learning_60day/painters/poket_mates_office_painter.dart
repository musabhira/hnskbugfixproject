import 'dart:math' as math;
import 'package:flutter/material.dart';

/// 🏛️ Heritage Crimson & White "POKET MATES OFFICE" Mansion Painter
/// Exclusively rendered on Master Admin's Attacking Profile:
/// - Waving Black PoketMates Logo Flag
/// - Realistic Architectural Brass/Slate "POKET MATES OFFICE" Signboard
/// - Animated Patrolling Security Helicopter above the roof
class PoketMatesOfficePainter extends CustomPainter {
  final double ambientProg;
  final bool isNight;

  const PoketMatesOfficePainter({
    this.ambientProg = 0.0,
    this.isNight = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final crimsonMain =
        isNight ? const Color(0xFF7F1D1D) : const Color(0xFFA62626);
    final crimsonDark =
        isNight ? const Color(0xFF450A0A) : const Color(0xFF7B1616);
    final crimsonDeep = const Color(0xFF3A0A0A);
    final whiteTrim =
        isNight ? const Color(0xFFE2E8F0) : const Color(0xFFFDFBF7);
    final goldBand = const Color(0xFFEAB308);
    final goldLight = const Color(0xFFFDE047);
    final eaveDark = const Color(0xFF1F242D);
    final windowGlass =
        isNight ? const Color(0xFFFDE047) : const Color(0xFF1E292B);
    final stepColor = const Color(0xFF8C7B75);

    final baseY = h * 0.96;

    // Soft ground shadow under the building
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.04, baseY - h * 0.015, w * 0.92, h * 0.04),
        const Radius.circular(12),
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.24),
    );

    // -------------------------------------------------------------------------
    // 1. CENTRAL 2-STORY COLONNADE (Back Recessed Hall + 5 Arches per Floor)
    // -------------------------------------------------------------------------
    final centerLeft = w * 0.27;
    final centerRight = w * 0.73;
    final centerW = centerRight - centerLeft;
    final centerTop = h * 0.34;
    final midFloorY = h * 0.64;

    canvas.drawRect(
      Rect.fromLTRB(centerLeft, centerTop, centerRight, baseY),
      Paint()..color = crimsonDeep,
    );

    final parapetPaint = Paint()..color = crimsonMain;
    final trimPaint = Paint()..color = whiteTrim;
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, centerTop - h * 0.042, centerRight, centerTop),
      parapetPaint,
    );
    canvas.drawRect(
      Rect.fromLTRB(
          centerLeft, centerTop - h * 0.049, centerRight, centerTop - h * 0.039),
      trimPaint,
    );
    for (int i = 0; i < 9; i++) {
      final fx = centerLeft + centerW * (0.06 + i * 0.11);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(fx, centerTop - h * 0.06),
            width: w * 0.012,
            height: h * 0.026,
          ),
          const Radius.circular(4),
        ),
        trimPaint,
      );
    }

    // Central ornate dome & Waving Black PoketMates Logo Flag
    final domeCx = w * 0.50;
    final domeBaseY = centerTop - h * 0.048;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(domeCx, domeBaseY - h * 0.022),
          width: w * 0.055,
          height: h * 0.046,
        ),
        const Radius.circular(6),
      ),
      parapetPaint,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(domeCx, domeBaseY - h * 0.046),
        width: w * 0.045,
        height: h * 0.05,
      ),
      math.pi,
      math.pi,
      true,
      trimPaint,
    );

    // Flagpole + Black Waving PoketMates Flag
    final poleTopY = domeBaseY - h * 0.21;
    canvas.drawLine(
      Offset(domeCx, domeBaseY - h * 0.07),
      Offset(domeCx, poleTopY),
      Paint()
        ..color = whiteTrim
        ..strokeWidth = 2.4,
    );
    canvas.drawCircle(
      Offset(domeCx, poleTopY),
      3.0,
      Paint()..color = goldLight,
    );
    _drawBlackPoketMatesFlag(
      canvas,
      poleX: domeCx,
      flagTopY: poleTopY + 3,
      flagW: w * 0.105,
      flagH: h * 0.105,
      ambientProg: ambientProg,
    );

    // 5-Arch Colonnade on Upper & Lower central levels
    _drawArchRow(
      canvas,
      left: centerLeft + w * 0.012,
      right: centerRight - w * 0.012,
      top: centerTop + h * 0.01,
      bottom: midFloorY - h * 0.015,
      archCount: 5,
      pillarColor: crimsonMain,
      archTrim: whiteTrim,
      railingColor: const Color(0xFF94A3B8),
    );
    _drawArchRow(
      canvas,
      left: centerLeft + w * 0.012,
      right: centerRight - w * 0.012,
      top: midFloorY + h * 0.035,
      bottom: baseY - h * 0.03,
      archCount: 5,
      pillarColor: crimsonMain,
      archTrim: whiteTrim,
      railingColor: const Color(0xFF94A3B8),
      hasCenterDoor: true,
    );

    // Mid-level Gold Frieze Band
    canvas.drawRect(
      Rect.fromLTRB(
          centerLeft, midFloorY - h * 0.018, centerRight, midFloorY + h * 0.025),
      Paint()..color = goldBand,
    );
    canvas.drawRect(
      Rect.fromLTRB(
          centerLeft, midFloorY - h * 0.022, centerRight, midFloorY - h * 0.015),
      trimPaint,
    );

    // Central plinth & entrance stairs
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, baseY - h * 0.04, centerRight, baseY),
      Paint()..color = crimsonDark,
    );
    final stairLeft = w * 0.445;
    final stairRight = w * 0.555;
    final stairTop = baseY - h * 0.065;
    canvas.drawRect(
      Rect.fromLTRB(stairLeft, stairTop, stairRight, baseY + h * 0.01),
      Paint()..color = stepColor,
    );
    for (int i = 0; i < 5; i++) {
      final sy = stairTop + (baseY - stairTop) * (i / 5);
      canvas.drawLine(
        Offset(stairLeft, sy),
        Offset(stairRight, sy),
        Paint()
          ..color = Colors.black38
          ..strokeWidth = 1.2,
      );
    }

    // -------------------------------------------------------------------------
    // 2. SYMMETRICAL LEFT & RIGHT 2-STORY WINGS
    // -------------------------------------------------------------------------
    _drawWing(
      canvas,
      w: w,
      h: h,
      isLeft: true,
      baseY: baseY,
      midFloorY: midFloorY,
      crimsonMain: crimsonMain,
      crimsonDark: crimsonDark,
      whiteTrim: whiteTrim,
      goldBand: goldBand,
      eaveDark: eaveDark,
      windowGlass: windowGlass,
    );
    _drawWing(
      canvas,
      w: w,
      h: h,
      isLeft: false,
      baseY: baseY,
      midFloorY: midFloorY,
      crimsonMain: crimsonMain,
      crimsonDark: crimsonDark,
      whiteTrim: whiteTrim,
      goldBand: goldBand,
      eaveDark: eaveDark,
      windowGlass: windowGlass,
    );

    // -------------------------------------------------------------------------
    // 3. REALISTIC ARCHITECTURAL "POKET MATES OFFICE" NAMEPLATE SIGNBOARD
    // -------------------------------------------------------------------------
    _drawRealisticOfficeBoard(canvas, w: w, h: h, midFloorY: midFloorY);

    // -------------------------------------------------------------------------
    // 4. PATROLLING SECURITY HELICOPTER ABOVE POKET MATES OFFICE
    // -------------------------------------------------------------------------
    _drawPatrolHelicopter(canvas, w: w, h: h, ambientProg: ambientProg);
  }

  void _drawBlackPoketMatesFlag(
    Canvas canvas, {
    required double poleX,
    required double flagTopY,
    required double flagW,
    required double flagH,
    required double ambientProg,
  }) {
    final wave = math.sin(ambientProg * math.pi * 2) * 2.6;
    final flagPath = Path()
      ..moveTo(poleX, flagTopY)
      ..quadraticBezierTo(
        poleX + flagW * 0.5,
        flagTopY - 2.5 + wave,
        poleX + flagW,
        flagTopY + 1.5 - wave * 0.4,
      )
      ..lineTo(poleX + flagW, flagTopY + flagH - wave * 0.4)
      ..quadraticBezierTo(
        poleX + flagW * 0.5,
        flagTopY + flagH + 2.0 + wave,
        poleX,
        flagTopY + flagH,
      )
      ..close();

    // Black flag cloth + subtle gold trim border
    canvas.drawPath(flagPath, Paint()..color = const Color(0xFF090B10));
    canvas.drawPath(
      flagPath,
      Paint()
        ..color = const Color(0xFFF59E0B).withValues(alpha: 0.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    // Draw the PoketMates Logo inside the Black Flag (White speech-bubble 'P' + Gold smiling face)
    final cx = poleX + flagW * 0.52;
    final cy = flagTopY + flagH * 0.50 + wave * 0.35;
    final lr = math.min(flagW, flagH) * 0.30;

    // White outer speech-bubble 'P' shape
    final bubblePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final bubblePath = Path()
      ..moveTo(cx - lr * 0.72, cy - lr * 0.80)
      ..lineTo(cx + lr * 0.40, cy - lr * 0.80)
      ..quadraticBezierTo(
          cx + lr * 0.90, cy - lr * 0.80, cx + lr * 0.90, cy - lr * 0.15)
      ..quadraticBezierTo(
          cx + lr * 0.90, cy + lr * 0.65, cx + lr * 0.15, cy + lr * 0.65)
      ..lineTo(cx - lr * 0.50, cy + lr * 0.65)
      ..lineTo(cx - lr * 0.82, cy + lr * 0.95)
      ..lineTo(cx - lr * 0.82, cy - lr * 0.35);
    canvas.drawPath(bubblePath, bubblePaint);

    // Gold inner smiling arc
    const goldColor = Color(0xFFFBBF24);
    final goldPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
          center: Offset(cx - lr * 0.05, cy - lr * 0.12),
          width: lr * 1.05,
          height: lr * 1.05),
      math.pi * 0.85,
      math.pi * 1.25,
      false,
      goldPaint,
    );
    // Two gold eyes + smile
    final eyePaint = Paint()..color = goldColor;
    canvas.drawCircle(Offset(cx - lr * 0.25, cy - lr * 0.18), 1.4, eyePaint);
    canvas.drawCircle(Offset(cx + lr * 0.14, cy - lr * 0.18), 1.4, eyePaint);
    canvas.drawArc(
      Rect.fromCenter(
          center: Offset(cx - lr * 0.05, cy - lr * 0.04),
          width: lr * 0.45,
          height: lr * 0.32),
      0.15,
      math.pi - 0.3,
      false,
      goldPaint..strokeWidth = 1.4,
    );
  }

  void _drawRealisticOfficeBoard(
    Canvas canvas, {
    required double w,
    required double h,
    required double midFloorY,
  }) {
    final signW = w * 0.35;
    final signH = h * 0.095;
    final signRect = Rect.fromCenter(
      center: Offset(w * 0.50, midFloorY + h * 0.004),
      width: signW,
      height: signH,
    );
    final outerRRect =
        RRect.fromRectAndRadius(signRect, const Radius.circular(6));

    // Architectural drop shadow
    canvas.drawRRect(
      outerRRect.shift(const Offset(0, 3.5)),
      Paint()..color = Colors.black.withValues(alpha: 0.42),
    );

    // Brushed metallic bronze/slate plaque gradient
    final plaqueGradient = const LinearGradient(
      colors: [Color(0xFF1F242E), Color(0xFF0F131A), Color(0xFF232936)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(signRect);
    canvas.drawRRect(outerRRect, Paint()..shader = plaqueGradient);

    // Outer brass/gold bevel frame
    canvas.drawRRect(
      outerRRect,
      Paint()
        ..color = const Color(0xFFD97706)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    // Inner fine gold trim inset
    final innerRRect = RRect.fromRectAndRadius(
      signRect.deflate(3.5),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(
      innerRRect,
      Paint()
        ..color = const Color(0xFFFDE047).withValues(alpha: 0.72)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9,
    );

    // 4 Corner brass mounting rivets
    final rivetPaint = Paint()..color = const Color(0xFFFDE047);
    final rivetPositions = [
      Offset(signRect.left + 7, signRect.top + 7),
      Offset(signRect.right - 7, signRect.top + 7),
      Offset(signRect.left + 7, signRect.bottom - 7),
      Offset(signRect.right - 7, signRect.bottom - 7),
    ];
    for (final rp in rivetPositions) {
      canvas.drawCircle(rp, 1.8, rivetPaint);
    }

    // Crisp engraved "POKET MATES" text centered inside plaque
    final tp = TextPainter(
      text: TextSpan(
        text: 'POKET MATES',
        style: TextStyle(
          color: const Color(0xFFFEF08A),
          fontSize: (w * 0.025).clamp(9.5, 16.0),
          fontWeight: FontWeight.w900,
          letterSpacing: 1.6,
          shadows: const [
            Shadow(
              color: Colors.black87,
              offset: Offset(0, 1.2),
              blurRadius: 2,
            ),
          ],
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: signW - 16);
    tp.paint(
      canvas,
      Offset(
        signRect.center.dx - tp.width / 2,
        signRect.center.dy - tp.height / 2,
      ),
    );
  }

  void _drawPatrolHelicopter(
    Canvas canvas, {
    required double w,
    required double h,
    required double ambientProg,
  }) {
    // Smooth figure-8 patrol flight path above the Office roof
    final angle = ambientProg * math.pi * 2;
    final hx = w * 0.50 + math.sin(angle) * (w * 0.28);
    final hy = h * 0.08 + math.cos(angle * 2) * (h * 0.025);
    final facingRight = math.cos(angle) >= 0;

    canvas.save();
    canvas.translate(hx, hy);
    if (!facingRight) {
      canvas.scale(-1.0, 1.0);
    }

    // Subtle downward patrol searchlight beam
    final beamPath = Path()
      ..moveTo(4, 10)
      ..lineTo(-18, 52)
      ..lineTo(26, 52)
      ..close();
    canvas.drawPath(
      beamPath,
      Paint()
        ..shader = LinearGradient(
          colors: [
            const Color(0xFFFDE047).withValues(alpha: 0.22),
            const Color(0xFFFDE047).withValues(alpha: 0.0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(const Rect.fromLTWH(-20, 10, 50, 45)),
    );

    // Landing skids
    final skidPaint = Paint()
      ..color = const Color(0xFF94A3B8)
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-10, 10), const Offset(12, 10), skidPaint);
    canvas.drawLine(const Offset(-6, 5), const Offset(-7, 10), skidPaint);
    canvas.drawLine(const Offset(6, 5), const Offset(7, 10), skidPaint);

    // Tail boom & tail fin
    canvas.drawLine(
      const Offset(-12, 0),
      const Offset(-32, -2),
      Paint()
        ..color = const Color(0xFF0F172A)
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawRect(
      const Rect.fromLTWH(-35, -8, 4, 8),
      Paint()..color = const Color(0xFFD97706),
    );
    // Spinning tail rotor
    final tailPulse = math.sin(ambientProg * math.pi * 24) * 5.0;
    canvas.drawLine(
      Offset(-34, -4 - tailPulse.abs()),
      Offset(-34, -4 + tailPulse.abs()),
      Paint()
        ..color = Colors.white70
        ..strokeWidth = 1.4,
    );

    // Sleek dark-navy & gold helicopter fuselage
    final bodyRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-14, -7, 30, 14),
      const Radius.circular(8),
    );
    canvas.drawRRect(bodyRect, Paint()..color = const Color(0xFF0F172A));
    canvas.drawRRect(
      bodyRect,
      Paint()
        ..color = const Color(0xFFF59E0B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );

    // Tinted cockpit windshield
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(2, -5, 11, 7),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF38BDF8).withValues(alpha: 0.85),
    );

    // Mast & spinning main rotor blur
    canvas.drawLine(
      const Offset(0, -7),
      const Offset(0, -12),
      Paint()
        ..color = Colors.white70
        ..strokeWidth = 2.0,
    );
    final rotorHalf = 22.0 + math.sin(ambientProg * math.pi * 28) * 6.0;
    canvas.drawLine(
      Offset(-rotorHalf, -12),
      Offset(rotorHalf, -12),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.85)
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    canvas.restore();
  }

  void _drawArchRow(
    Canvas canvas, {
    required double left,
    required double right,
    required double top,
    required double bottom,
    required int archCount,
    required Color pillarColor,
    required Color archTrim,
    required Color railingColor,
    bool hasCenterDoor = false,
  }) {
    final totalW = right - left;
    final slotW = totalW / archCount;
    final pillarPaint = Paint()..color = pillarColor;
    final trimPaint = Paint()..color = archTrim;

    canvas.drawRect(
      Rect.fromLTRB(left, top, right, top + (bottom - top) * 0.16),
      pillarPaint,
    );

    for (int i = 0; i < archCount; i++) {
      final x0 = left + i * slotW;
      final x1 = x0 + slotW;
      final cx = (x0 + x1) / 2;
      final archW = slotW * 0.68;
      final archTop = top + (bottom - top) * 0.10;
      final springY = top + (bottom - top) * 0.42;

      canvas.drawRect(
        Rect.fromLTRB(x0, top, x0 + slotW * 0.16, bottom),
        pillarPaint,
      );
      canvas.drawRect(
        Rect.fromLTRB(x1 - slotW * 0.16, top, x1, bottom),
        pillarPaint,
      );

      final archRect = Rect.fromCenter(
        center: Offset(cx, springY),
        width: archW,
        height: (springY - archTop) * 2.0,
      );
      canvas.drawArc(
        archRect,
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = archTrim
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.2,
      );

      if (hasCenterDoor && i == archCount ~/ 2) {
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Rect.fromLTRB(
              cx - archW * 0.34,
              springY - 4,
              cx + archW * 0.34,
              bottom,
            ),
            topLeft: const Radius.circular(14),
            topRight: const Radius.circular(14),
          ),
          Paint()..color = const Color(0xFF0F172A),
        );
      } else {
        final railY = bottom - (bottom - top) * 0.28;
        canvas.drawLine(
          Offset(x0 + slotW * 0.16, railY),
          Offset(x1 - slotW * 0.16, railY),
          Paint()
            ..color = trimPaint.color
            ..strokeWidth = 1.6,
        );
        for (int b = 1; b <= 4; b++) {
          final bx = x0 + slotW * 0.16 + (archW * (b / 5));
          canvas.drawLine(
            Offset(bx, railY),
            Offset(bx, bottom),
            Paint()
              ..color = railingColor
              ..strokeWidth = 1.0,
          );
        }
      }
    }
  }

  void _drawWing(
    Canvas canvas, {
    required double w,
    required double h,
    required bool isLeft,
    required double baseY,
    required double midFloorY,
    required Color crimsonMain,
    required Color crimsonDark,
    required Color whiteTrim,
    required Color goldBand,
    required Color eaveDark,
    required Color windowGlass,
  }) {
    final frontLeft = isLeft ? w * 0.06 : w * 0.72;
    final frontRight = isLeft ? w * 0.28 : w * 0.94;
    final frontW = frontRight - frontLeft;
    final wingTop = h * 0.25;

    canvas.drawRect(
      Rect.fromLTRB(frontLeft, wingTop, frontRight, baseY),
      Paint()..color = crimsonMain,
    );

    final innerStart = isLeft ? frontRight : frontLeft - w * 0.05;
    final innerEnd = isLeft ? frontRight + w * 0.05 : frontLeft;
    canvas.drawRect(
      Rect.fromLTRB(innerStart, wingTop + h * 0.04, innerEnd, baseY),
      Paint()..color = crimsonDark,
    );

    canvas.drawRect(
      Rect.fromLTRB(frontLeft, baseY - h * 0.05, frontRight, baseY),
      Paint()..color = crimsonDark,
    );

    canvas.drawRect(
      Rect.fromLTRB(
          frontLeft - 2, midFloorY - h * 0.015, frontRight + 2, midFloorY + h * 0.025),
      Paint()..color = goldBand,
    );
    canvas.drawRect(
      Rect.fromLTRB(
          frontLeft - 2, midFloorY - h * 0.02, frontRight + 2, midFloorY - h * 0.012),
      Paint()..color = whiteTrim,
    );

    final eavePath = Path();
    if (isLeft) {
      eavePath
        ..moveTo(frontLeft - w * 0.045, wingTop + h * 0.055)
        ..lineTo(frontLeft + frontW * 0.14, wingTop - h * 0.005)
        ..lineTo(frontRight + w * 0.02, wingTop - h * 0.005)
        ..lineTo(frontRight + w * 0.045, wingTop + h * 0.045)
        ..close();
    } else {
      eavePath
        ..moveTo(frontLeft - w * 0.045, wingTop + h * 0.045)
        ..lineTo(frontLeft - w * 0.02, wingTop - h * 0.005)
        ..lineTo(frontRight - frontW * 0.14, wingTop - h * 0.005)
        ..lineTo(frontRight + w * 0.045, wingTop + h * 0.055)
        ..close();
    }
    canvas.drawPath(eavePath, Paint()..color = eaveDark);

    final roofTop = wingTop - h * 0.072;
    canvas.drawRect(
      Rect.fromLTRB(
          frontLeft + frontW * 0.05, roofTop, frontRight - frontW * 0.05, wingTop),
      Paint()..color = crimsonMain,
    );
    canvas.drawRect(
      Rect.fromLTRB(
          frontLeft + frontW * 0.04, roofTop - 3, frontRight - frontW * 0.04, roofTop + 3),
      Paint()..color = whiteTrim,
    );
    for (int f = 0; f < 4; f++) {
      final fx = frontLeft + frontW * (0.12 + f * 0.25);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(fx, roofTop - h * 0.02),
            width: w * 0.013,
            height: h * 0.03,
          ),
          const Radius.circular(4),
        ),
        Paint()..color = whiteTrim,
      );
    }

    for (int i = 0; i < 2; i++) {
      final wx = frontLeft + frontW * (0.28 + i * 0.44);
      final wy = wingTop + (midFloorY - wingTop) * 0.48;
      final winW = frontW * 0.24;
      final winH = (midFloorY - wingTop) * 0.50;
      canvas.drawRect(
        Rect.fromCenter(
            center: Offset(wx, wy), width: winW + 6, height: winH + 6),
        Paint()..color = whiteTrim,
      );
      canvas.drawRect(
        Rect.fromCenter(center: Offset(wx, wy), width: winW, height: winH),
        Paint()..color = windowGlass,
      );
    }

    for (int i = 0; i < 2; i++) {
      final wx = frontLeft + frontW * (0.28 + i * 0.44);
      final wy = midFloorY + (baseY - midFloorY) * 0.48;
      final winW = frontW * 0.24;
      final winH = (baseY - midFloorY) * 0.50;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromCenter(
              center: Offset(wx, wy), width: winW + 6, height: winH + 6),
          topLeft: const Radius.circular(14),
          topRight: const Radius.circular(14),
        ),
        Paint()..color = whiteTrim,
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromCenter(center: Offset(wx, wy), width: winW, height: winH),
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
        ),
        Paint()..color = windowGlass,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PoketMatesOfficePainter oldDelegate) =>
      oldDelegate.ambientProg != ambientProg || oldDelegate.isNight != isNight;
}
