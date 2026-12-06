import 'dart:math' as math;
import 'package:flutter/material.dart';

/// 🏛️ Heritage Crimson & White "POKET MATES OFFICE" Mansion Painter
/// Exclusively rendered on Master Admin's Attacking Profile.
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

    // Color palette matching the heritage red/white/gold mansion
    final crimsonMain = isNight ? const Color(0xFF7F1D1D) : const Color(0xFFA62626);
    final crimsonDark = isNight ? const Color(0xFF450A0A) : const Color(0xFF7B1616);
    final crimsonDeep = const Color(0xFF3A0A0A);
    final whiteTrim = isNight ? const Color(0xFFE2E8F0) : const Color(0xFFFDFBF7);
    final goldBand = const Color(0xFFEAB308);
    final goldLight = const Color(0xFFFDE047);
    final eaveDark = const Color(0xFF1F242D);
    final windowGlass = isNight ? const Color(0xFFFDE047) : const Color(0xFF1E292B);
    final stepColor = const Color(0xFF8C7B75);

    final baseY = h * 0.96;

    // Soft ground shadow under the building
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.04, baseY - h * 0.015, w * 0.92, h * 0.04),
        const Radius.circular(12),
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.22),
    );

    // -------------------------------------------------------------------------
    // 1. CENTRAL 2-STORY COLONNADE (Back Recessed Hall + 5 Arches per Floor)
    // -------------------------------------------------------------------------
    final centerLeft = w * 0.27;
    final centerRight = w * 0.73;
    final centerW = centerRight - centerLeft;
    final centerTop = h * 0.31;
    final midFloorY = h * 0.62;

    // Deep recessed interior wall behind arches
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, centerTop, centerRight, baseY),
      Paint()..color = crimsonDeep,
    );

    // Central rooftop crenellated parapet & dome + flag
    final parapetPaint = Paint()..color = crimsonMain;
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, centerTop - h * 0.045, centerRight, centerTop),
      parapetPaint,
    );
    // White coping & small finials along central parapet
    final trimPaint = Paint()..color = whiteTrim;
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, centerTop - h * 0.052, centerRight, centerTop - h * 0.042),
      trimPaint,
    );
    for (int i = 0; i < 9; i++) {
      final fx = centerLeft + centerW * (0.06 + i * 0.11);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(fx, centerTop - h * 0.064), width: w * 0.012, height: h * 0.028),
          const Radius.circular(4),
        ),
        trimPaint,
      );
    }

    // Central ornate dome & waving flag
    final domeCx = w * 0.50;
    final domeBaseY = centerTop - h * 0.05;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(domeCx, domeBaseY - h * 0.025), width: w * 0.055, height: h * 0.05),
        const Radius.circular(6),
      ),
      parapetPaint,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(domeCx, domeBaseY - h * 0.05), width: w * 0.045, height: h * 0.055),
      math.pi,
      math.pi,
      true,
      trimPaint,
    );
    // Flagpole + waving green/gold PoketMates flag
    final poleTopY = domeBaseY - h * 0.18;
    canvas.drawLine(
      Offset(domeCx, domeBaseY - h * 0.075),
      Offset(domeCx, poleTopY),
      Paint()
        ..color = whiteTrim
        ..strokeWidth = 2.2,
    );
    final wave = math.sin(ambientProg * math.pi * 2) * 3.0;
    final flagPath = Path()
      ..moveTo(domeCx, poleTopY + 2)
      ..quadraticBezierTo(domeCx + w * 0.025, poleTopY - 2 + wave, domeCx + w * 0.052, poleTopY + 3 - wave * 0.5)
      ..lineTo(domeCx + w * 0.052, poleTopY + h * 0.055 - wave * 0.5)
      ..quadraticBezierTo(domeCx + w * 0.025, poleTopY + h * 0.05 + wave, domeCx, poleTopY + h * 0.055)
      ..close();
    canvas.drawPath(flagPath, Paint()..color = const Color(0xFF15803D));
    canvas.drawCircle(
      Offset(domeCx + w * 0.025, poleTopY + h * 0.029 + wave * 0.4),
      w * 0.008,
      Paint()..color = const Color(0xFFDC2626),
    );

    // Draw 5-Arch Colonnade on Upper & Lower central levels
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

    // Mid-level Gold Frieze Band across central span
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, midFloorY - h * 0.018, centerRight, midFloorY + h * 0.025),
      Paint()..color = goldBand,
    );
    canvas.drawRect(
      Rect.fromLTRB(centerLeft, midFloorY - h * 0.022, centerRight, midFloorY - h * 0.015),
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
    // 3. CENTERED "POKET MATES OFFICE" HERITAGE SIGNBOARD
    // -------------------------------------------------------------------------
    final signW = w * 0.34;
    final signH = h * 0.095;
    final signRect = Rect.fromCenter(
      center: Offset(w * 0.50, midFloorY + h * 0.004),
      width: signW,
      height: signH,
    );
    final signRRect = RRect.fromRectAndRadius(signRect, const Radius.circular(8));
    canvas.drawRRect(
      signRRect.shift(const Offset(0, 2)),
      Paint()..color = Colors.black.withValues(alpha: 0.35),
    );
    canvas.drawRRect(
      signRRect,
      Paint()..color = const Color(0xFF141824),
    );
    canvas.drawRRect(
      signRRect,
      Paint()
        ..color = goldLight
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    final tp = TextPainter(
      text: TextSpan(
        text: 'POKET MATES OFFICE',
        style: TextStyle(
          color: goldLight,
          fontSize: (w * 0.025).clamp(9.0, 16.0),
          fontWeight: FontWeight.w900,
          letterSpacing: 1.1,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: signW - 10);
    tp.paint(
      canvas,
      Offset(
        signRect.center.dx - tp.width / 2,
        signRect.center.dy - tp.height / 2,
      ),
    );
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

    // Top spandrel beam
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

      // Left & right pillar columns
      canvas.drawRect(
        Rect.fromLTRB(x0, top, x0 + slotW * 0.16, bottom),
        pillarPaint,
      );
      canvas.drawRect(
        Rect.fromLTRB(x1 - slotW * 0.16, top, x1, bottom),
        pillarPaint,
      );

      // White arch ring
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

      // Center grand doorway on lower floor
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
        // Balcony railing bars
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
    final wingTop = h * 0.22;

    // Wing main facade
    canvas.drawRect(
      Rect.fromLTRB(frontLeft, wingTop, frontRight, baseY),
      Paint()..color = crimsonMain,
    );

    // Side perspective wall (inner bevel)
    final innerStart = isLeft ? frontRight : frontLeft - w * 0.05;
    final innerEnd = isLeft ? frontRight + w * 0.05 : frontLeft;
    canvas.drawRect(
      Rect.fromLTRB(innerStart, wingTop + h * 0.04, innerEnd, baseY),
      Paint()..color = crimsonDark,
    );

    // Lower crimson plinth
    canvas.drawRect(
      Rect.fromLTRB(frontLeft, baseY - h * 0.05, frontRight, baseY),
      Paint()..color = crimsonDark,
    );

    // Gold decorative mid-level band
    canvas.drawRect(
      Rect.fromLTRB(frontLeft - 2, midFloorY - h * 0.015, frontRight + 2, midFloorY + h * 0.025),
      Paint()..color = goldBand,
    );
    canvas.drawRect(
      Rect.fromLTRB(frontLeft - 2, midFloorY - h * 0.02, frontRight + 2, midFloorY - h * 0.012),
      Paint()..color = whiteTrim,
    );

    // Dark pitched overhang eave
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

    // Upper rooftop parapet & white finials
    final roofTop = wingTop - h * 0.075;
    canvas.drawRect(
      Rect.fromLTRB(frontLeft + frontW * 0.05, roofTop, frontRight - frontW * 0.05, wingTop),
      Paint()..color = crimsonMain,
    );
    canvas.drawRect(
      Rect.fromLTRB(frontLeft + frontW * 0.04, roofTop - 3, frontRight - frontW * 0.04, roofTop + 3),
      Paint()..color = whiteTrim,
    );
    for (int f = 0; f < 4; f++) {
      final fx = frontLeft + frontW * (0.12 + f * 0.25);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(fx, roofTop - h * 0.022), width: w * 0.013, height: h * 0.032),
          const Radius.circular(4),
        ),
        Paint()..color = whiteTrim,
      );
    }

    // Two upper rectangular windows + white frames
    for (int i = 0; i < 2; i++) {
      final wx = frontLeft + frontW * (0.28 + i * 0.44);
      final wy = wingTop + (midFloorY - wingTop) * 0.48;
      final winW = frontW * 0.24;
      final winH = (midFloorY - wingTop) * 0.50;
      canvas.drawRect(
        Rect.fromCenter(center: Offset(wx, wy), width: winW + 6, height: winH + 6),
        Paint()..color = whiteTrim,
      );
      canvas.drawRect(
        Rect.fromCenter(center: Offset(wx, wy), width: winW, height: winH),
        Paint()..color = windowGlass,
      );
    }

    // Two lower arched windows + white frames
    for (int i = 0; i < 2; i++) {
      final wx = frontLeft + frontW * (0.28 + i * 0.44);
      final wy = midFloorY + (baseY - midFloorY) * 0.48;
      final winW = frontW * 0.24;
      final winH = (baseY - midFloorY) * 0.50;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromCenter(center: Offset(wx, wy), width: winW + 6, height: winH + 6),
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
