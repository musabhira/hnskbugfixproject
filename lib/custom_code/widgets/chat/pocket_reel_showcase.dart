import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Extra "wonder" cards that break up the Homes reel feed: islands, luxury homes
/// (with their owners) and the solar system. Each one teaches an English word.
enum ShowcaseKind { island, luxury, planet }

class PocketReelShowcase {
  final String id;
  final ShowcaseKind kind;
  final String title;
  final String subtitle; // location / owner line
  final String ownerLabel; // 'Owner' / 'Home of' / 'Nation' ... (may be empty)
  final List<String> facts;
  final String word;
  final String wordMeaning;
  final Color c1;
  final Color c2;
  final bool rings;

  const PocketReelShowcase({
    required this.id,
    required this.kind,
    required this.title,
    required this.subtitle,
    this.ownerLabel = '',
    required this.facts,
    required this.word,
    required this.wordMeaning,
    required this.c1,
    required this.c2,
    this.rings = false,
  });

  String get tag {
    switch (kind) {
      case ShowcaseKind.island:
        return '🏝️ ISLAND ESCAPE';
      case ShowcaseKind.luxury:
        return '🏰 LUXURY HOME';
      case ShowcaseKind.planet:
        return '🪐 SOLAR SYSTEM';
    }
  }
}

class PocketReelShowcaseData {
  static const List<PocketReelShowcase> islands = [
    PocketReelShowcase(
      id: 'isl_maldives',
      kind: ShowcaseKind.island,
      title: 'Maldives',
      subtitle: 'Indian Ocean • Capital: Malé',
      ownerLabel: 'A nation of islands',
      facts: [
        'About 1,190 coral islands grouped into atolls.',
        'The lowest-lying country on Earth — roughly 1.5 m above sea level on average.',
        'Famous for overwater villas and crystal-clear lagoons.',
      ],
      word: 'Lagoon',
      wordMeaning: 'A shallow body of water separated from the sea by a reef.',
      c1: Color(0xFF0EA5E9),
      c2: Color(0xFF065F46),
    ),
    PocketReelShowcase(
      id: 'isl_lakshadweep',
      kind: ShowcaseKind.island,
      title: 'Lakshadweep',
      subtitle: 'Arabian Sea • off the Kerala coast',
      ownerLabel: 'India’s smallest Union Territory',
      facts: [
        'A group of 36 islands built from coral; about 10 are inhabited.',
        'Kavaratti is the capital.',
        'Known for turquoise lagoons, diving and coconut palms.',
      ],
      word: 'Atoll',
      wordMeaning: 'A ring-shaped coral island that encloses a lagoon.',
      c1: Color(0xFF22D3EE),
      c2: Color(0xFF166534),
    ),
    PocketReelShowcase(
      id: 'isl_santorini',
      kind: ShowcaseKind.island,
      title: 'Santorini',
      subtitle: 'Aegean Sea • Greece',
      ownerLabel: 'Shaped by a volcano',
      facts: [
        'Its crescent shape is the rim of a giant volcanic caldera.',
        'White-washed houses with blue domes cling to the cliffs.',
        'The sunset at Oia is one of the most photographed in the world.',
      ],
      word: 'Volcano',
      wordMeaning: 'A mountain that can erupt with lava, ash and gas.',
      c1: Color(0xFFF97316),
      c2: Color(0xFF1D4ED8),
    ),
    PocketReelShowcase(
      id: 'isl_borabora',
      kind: ShowcaseKind.island,
      title: 'Bora Bora',
      subtitle: 'French Polynesia • South Pacific',
      ownerLabel: 'Home of the overwater bungalow',
      facts: [
        'A lagoon surrounds an old volcano, Mount Otemanu.',
        'Luxury bungalows are built right over the water.',
        'Reached by a short flight and boat from Tahiti.',
      ],
      word: 'Bungalow',
      wordMeaning: 'A small house, usually with only one floor.',
      c1: Color(0xFF14B8A6),
      c2: Color(0xFF1E3A8A),
    ),
    PocketReelShowcase(
      id: 'isl_havelock',
      kind: ShowcaseKind.island,
      title: 'Havelock Island',
      subtitle: 'Andaman & Nicobar Islands • India',
      ownerLabel: 'Official name: Swaraj Dweep',
      facts: [
        'Part of the Andaman archipelago in the Bay of Bengal.',
        'Radhanagar Beach is often ranked among Asia’s best beaches.',
        'Popular for scuba diving and coral reefs.',
      ],
      word: 'Archipelago',
      wordMeaning: 'A group or chain of many islands.',
      c1: Color(0xFF38BDF8),
      c2: Color(0xFF15803D),
    ),
    PocketReelShowcase(
      id: 'isl_bali',
      kind: ShowcaseKind.island,
      title: 'Bali',
      subtitle: 'Indonesia',
      ownerLabel: 'The “Island of the Gods”',
      facts: [
        'Known for green rice terraces, temples and surf beaches.',
        'Most Balinese people follow a unique form of Hinduism.',
        'Famous for dance, wood carving and the Nyepi “Day of Silence”.',
      ],
      word: 'Terrace',
      wordMeaning: 'A flat step cut into a hillside, used for farming.',
      c1: Color(0xFF34D399),
      c2: Color(0xFF7C2D12),
    ),
  ];

  static const List<PocketReelShowcase> luxury = [
    PocketReelShowcase(
      id: 'lux_antilia',
      kind: ShowcaseKind.luxury,
      title: 'Antilia',
      subtitle: 'Mumbai, India',
      ownerLabel: 'Owner: Mukesh Ambani & family',
      facts: [
        'A 27-storey private residence, among the world’s most expensive homes.',
        'Reportedly includes terraces, a theatre and helipads.',
        'Stands on Altamount Road, Mumbai.',
      ],
      word: 'Residence',
      wordMeaning: 'The place where someone lives, especially a large one.',
      c1: Color(0xFF1E3A8A),
      c2: Color(0xFFF59E0B),
    ),
    PocketReelShowcase(
      id: 'lux_mannat',
      kind: ShowcaseKind.luxury,
      title: 'Mannat',
      subtitle: 'Bandra, Mumbai • India',
      ownerLabel: 'Home of: Shah Rukh Khan',
      facts: [
        'A sea-facing bungalow in Bandra that fans visit from all over.',
        'Its name means “a wish made to God”.',
        'One of Mumbai’s most famous celebrity homes.',
      ],
      word: 'Seafront',
      wordMeaning: 'The part of a town or house that faces the sea.',
      c1: Color(0xFF7C3AED),
      c2: Color(0xFFFB923C),
    ),
    PocketReelShowcase(
      id: 'lux_buckingham',
      kind: ShowcaseKind.luxury,
      title: 'Buckingham Palace',
      subtitle: 'London, United Kingdom',
      ownerLabel: 'Home of: the British monarch',
      facts: [
        'The official London residence of the monarch.',
        'It has 775 rooms, including 19 State Rooms.',
        'The Changing of the Guard happens in front of it.',
      ],
      word: 'Palace',
      wordMeaning: 'A very large, grand house where a king or queen lives.',
      c1: Color(0xFF9F1239),
      c2: Color(0xFFFBBF24),
    ),
    PocketReelShowcase(
      id: 'lux_umaid',
      kind: ShowcaseKind.luxury,
      title: 'Umaid Bhawan Palace',
      subtitle: 'Jodhpur, Rajasthan • India',
      ownerLabel: 'Home of: the Jodhpur royal family',
      facts: [
        'Built between 1929 and 1943 from golden-pink sandstone.',
        'Part is still the royal family’s home; part is a luxury hotel.',
        'It is among the world’s largest private residences.',
      ],
      word: 'Heritage',
      wordMeaning: 'Valuable history and buildings passed down through time.',
      c1: Color(0xFFB45309),
      c2: Color(0xFFFDE68A),
    ),
  ];

  static const List<PocketReelShowcase> planets = [
    PocketReelShowcase(
      id: 'pl_mercury',
      kind: ShowcaseKind.planet,
      title: 'Mercury',
      subtitle: 'The smallest planet • closest to the Sun',
      facts: [
        'It circles the Sun in just 88 Earth days, but one full day (sunrise to sunrise) lasts about 176 Earth days.',
        'It has almost no atmosphere, so nights are freezing.',
        'It has no moons.',
      ],
      word: 'Orbit',
      wordMeaning: 'The curved path of a planet around the Sun.',
      c1: Color(0xFFA8A29E),
      c2: Color(0xFF44403C),
    ),
    PocketReelShowcase(
      id: 'pl_venus',
      kind: ShowcaseKind.planet,
      title: 'Venus',
      subtitle: 'The hottest planet',
      facts: [
        'Thick clouds trap heat — surface temperature is about 465 °C.',
        'It spins backwards compared with most planets.',
        'It is the brightest planet in our night sky.',
      ],
      word: 'Atmosphere',
      wordMeaning: 'The layer of gases around a planet.',
      c1: Color(0xFFFBBF24),
      c2: Color(0xFFB45309),
    ),
    PocketReelShowcase(
      id: 'pl_earth',
      kind: ShowcaseKind.planet,
      title: 'Earth',
      subtitle: 'Our home planet',
      facts: [
        'About 71% of its surface is covered with water.',
        'The only planet known to support life.',
        'It has one natural moon.',
      ],
      word: 'Habitat',
      wordMeaning: 'The natural place where a plant or animal lives.',
      c1: Color(0xFF3B82F6),
      c2: Color(0xFF15803D),
    ),
    PocketReelShowcase(
      id: 'pl_mars',
      kind: ShowcaseKind.planet,
      title: 'Mars',
      subtitle: 'The Red Planet',
      facts: [
        'Iron-rich dust gives it a rusty red colour.',
        'Home of Olympus Mons, the tallest volcano known in the solar system.',
        'It has two small moons: Phobos and Deimos.',
      ],
      word: 'Explore',
      wordMeaning: 'To travel through a place to learn about it.',
      c1: Color(0xFFEF4444),
      c2: Color(0xFF7F1D1D),
    ),
    PocketReelShowcase(
      id: 'pl_jupiter',
      kind: ShowcaseKind.planet,
      title: 'Jupiter',
      subtitle: 'The largest planet',
      facts: [
        'More than 1,300 Earths could fit inside it.',
        'The Great Red Spot is a storm bigger than Earth.',
        'It has dozens of moons, including Io, Europa, Ganymede and Callisto.',
      ],
      word: 'Giant',
      wordMeaning: 'Something that is extremely large.',
      c1: Color(0xFFFDBA74),
      c2: Color(0xFF9A3412),
    ),
    PocketReelShowcase(
      id: 'pl_saturn',
      kind: ShowcaseKind.planet,
      title: 'Saturn',
      subtitle: 'The ringed planet',
      facts: [
        'Its bright rings are made of ice and rock pieces.',
        'It is so light for its size that it would float in a giant bathtub.',
        'Its moon Titan has thick clouds and lakes of liquid methane.',
      ],
      word: 'Ring',
      wordMeaning: 'A circle shape, or a band around something.',
      c1: Color(0xFFFDE68A),
      c2: Color(0xFFA16207),
      rings: true,
    ),
    PocketReelShowcase(
      id: 'pl_uranus',
      kind: ShowcaseKind.planet,
      title: 'Uranus',
      subtitle: 'The sideways planet',
      facts: [
        'It rotates tilted on its side.',
        'Its blue-green colour comes from methane gas.',
        'A year on Uranus lasts about 84 Earth years.',
      ],
      word: 'Tilt',
      wordMeaning: 'To lean to one side.',
      c1: Color(0xFF67E8F9),
      c2: Color(0xFF155E75),
      rings: true,
    ),
    PocketReelShowcase(
      id: 'pl_neptune',
      kind: ShowcaseKind.planet,
      title: 'Neptune',
      subtitle: 'The farthest planet from the Sun',
      facts: [
        'It has the fastest winds in the solar system.',
        'It is so far away that one year lasts about 165 Earth years.',
        'Its deep blue colour comes from methane in the atmosphere.',
      ],
      word: 'Distant',
      wordMeaning: 'Far away in space or time.',
      c1: Color(0xFF60A5FA),
      c2: Color(0xFF1E3A8A),
    ),
  ];

  static final List<PocketReelShowcase> all = [
    ...islands,
    ...luxury,
    ...planets,
  ];

  static int _cursor = 0;

  /// Round-robin through island → luxury → planet so the feed always varies.
  static PocketReelShowcase next() {
    final order = <PocketReelShowcase>[];
    final n = math.max(islands.length, math.max(luxury.length, planets.length));
    for (var i = 0; i < n; i++) {
      if (i < islands.length) order.add(islands[i]);
      if (i < luxury.length) order.add(luxury[i]);
      if (i < planets.length) order.add(planets[i]);
    }
    final item = order[_cursor % order.length];
    _cursor++;
    return item;
  }
}

/// Full-screen reel slide for a [PocketReelShowcase].
class PocketReelShowcaseSlide extends StatelessWidget {
  final PocketReelShowcase card;
  const PocketReelShowcaseSlide({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.of(context).padding;
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(painter: _ShowcaseScenePainter(card)),
        // legibility gradient for the bottom info card
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.45, 1.0],
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.82),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: pad.top + 64,
          left: 18,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: Text(card.tag,
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.0)),
          ),
        ),
        Positioned(
          left: 18,
          right: 18,
          bottom: pad.bottom + 28,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(card.title,
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      height: 1.05)),
              const SizedBox(height: 4),
              Text(card.subtitle,
                  style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
              if (card.ownerLabel.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFCE00).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: const Color(0xFFFFCE00).withValues(alpha: 0.7)),
                  ),
                  child: Text(card.ownerLabel,
                      style: GoogleFonts.outfit(
                          color: const Color(0xFFFFE27A),
                          fontSize: 13,
                          fontWeight: FontWeight.w800)),
                ),
              ],
              const SizedBox(height: 12),
              for (final f in card.facts)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 5),
                        child: Icon(Icons.circle,
                            size: 6, color: Color(0xFF34D399)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(f,
                            style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 13.5,
                                height: 1.3)),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => HapticFeedback.selectionClick(),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Row(
                    children: [
                      const Text('📖', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: GoogleFonts.inter(
                                color: Colors.white70, fontSize: 12.5),
                            children: [
                              TextSpan(
                                  text: 'Word: ${card.word}  ',
                                  style: GoogleFonts.outfit(
                                      color: const Color(0xFFFFCE00),
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14)),
                              TextSpan(text: card.wordMeaning),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ShowcaseScenePainter extends CustomPainter {
  final PocketReelShowcase c;
  _ShowcaseScenePainter(this.c);

  @override
  void paint(Canvas canvas, Size size) {
    switch (c.kind) {
      case ShowcaseKind.island:
        _island(canvas, size);
        break;
      case ShowcaseKind.luxury:
        _luxury(canvas, size);
        break;
      case ShowcaseKind.planet:
        _planet(canvas, size);
        break;
    }
  }

  void _sky(Canvas canvas, Size s, Color top, Color bottom) {
    canvas.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, bottom],
        ).createShader(Offset.zero & s),
    );
  }

  void _island(Canvas canvas, Size s) {
    _sky(canvas, s, const Color(0xFF0B1B3A), c.c1);
    final horizon = s.height * 0.46;
    // sun
    canvas.drawCircle(
      Offset(s.width * 0.72, horizon - 40),
      46,
      Paint()
        ..color = const Color(0xFFFFE9A8).withValues(alpha: 0.9)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );
    // sea
    final sea = Rect.fromLTWH(0, horizon, s.width, s.height - horizon);
    canvas.drawRect(
      sea,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [c.c1.withValues(alpha: 0.95), const Color(0xFF031526)],
        ).createShader(sea),
    );
    // island
    final cx = s.width * 0.5;
    final base = horizon + 26;
    final isl = Path()
      ..moveTo(cx - 150, base + 14)
      ..quadraticBezierTo(cx - 80, base - 70, cx, base - 78)
      ..quadraticBezierTo(cx + 90, base - 66, cx + 150, base + 14)
      ..close();
    canvas.drawPath(isl, Paint()..color = c.c2);
    canvas.drawPath(
        Path()
          ..moveTo(cx - 170, base + 14)
          ..quadraticBezierTo(cx, base + 34, cx + 170, base + 14)
          ..quadraticBezierTo(cx, base + 6, cx - 170, base + 14)
          ..close(),
        Paint()..color = const Color(0xFFF4E3B5));
    // palm trees
    void palm(double x, double h, double lean) {
      final top = Offset(x + lean, base - 70 - h);
      canvas.drawPath(
        Path()
          ..moveTo(x, base - 70)
          ..quadraticBezierTo(x + lean * 0.2, base - 70 - h * 0.6, top.dx, top.dy),
        Paint()
          ..color = const Color(0xFF6B4423)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round,
      );
      for (var i = 0; i < 6; i++) {
        final a = -math.pi + i * math.pi / 5;
        canvas.drawPath(
          Path()
            ..moveTo(top.dx, top.dy)
            ..quadraticBezierTo(top.dx + math.cos(a) * 26,
                top.dy + math.sin(a) * 26 - 10, top.dx + math.cos(a) * 46,
                top.dy + math.sin(a) * 22 + 8),
          Paint()
            ..color = const Color(0xFF166534)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    palm(cx - 40, 62, -14);
    palm(cx + 28, 76, 12);
    palm(cx + 82, 50, 8);
    // wave lines
    final wp = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (var i = 0; i < 6; i++) {
      final y = horizon + 60 + i * 34.0;
      final p = Path()..moveTo(0, y);
      for (var x = 0.0; x <= s.width; x += 40) {
        p.quadraticBezierTo(x + 10, y - 6, x + 20, y);
        p.quadraticBezierTo(x + 30, y + 6, x + 40, y);
      }
      canvas.drawPath(p, wp);
    }
  }

  void _luxury(Canvas canvas, Size s) {
    _sky(canvas, s, c.c1, c.c2.withValues(alpha: 0.85));
    // stars / city lights
    final r = math.Random(c.id.hashCode);
    for (var i = 0; i < 40; i++) {
      canvas.drawCircle(
          Offset(r.nextDouble() * s.width, r.nextDouble() * s.height * 0.35),
          r.nextDouble() * 1.4 + 0.4,
          Paint()..color = Colors.white.withValues(alpha: 0.6));
    }
    final ground = s.height * 0.5;
    canvas.drawRect(
        Rect.fromLTWH(0, ground, s.width, s.height - ground),
        Paint()..color = const Color(0xFF0B0F1A));
    final cx = s.width / 2;
    final bodyPaint = Paint()..color = const Color(0xFF111827);
    final lit = Paint()..color = const Color(0xFFFFE08A);
    // central tower
    final tw = 120.0;
    final th = 230.0;
    final tower = Rect.fromLTWH(cx - tw / 2, ground - th, tw, th);
    canvas.drawRect(tower, bodyPaint);
    // wings
    canvas.drawRect(Rect.fromLTWH(cx - tw / 2 - 110, ground - 140, 110, 140), bodyPaint);
    canvas.drawRect(Rect.fromLTWH(cx + tw / 2, ground - 140, 110, 140), bodyPaint);
    // dome
    canvas.drawPath(
        Path()
          ..moveTo(cx - 36, ground - th)
          ..quadraticBezierTo(cx, ground - th - 70, cx + 36, ground - th)
          ..close(),
        bodyPaint);
    canvas.drawLine(Offset(cx, ground - th - 66), Offset(cx, ground - th - 90),
        Paint()
          ..color = c.c2
          ..strokeWidth = 3);
    // windows
    void windows(Rect area, int cols, int rows) {
      final cw = area.width / cols, ch = area.height / rows;
      for (var i = 0; i < cols; i++) {
        for (var j = 0; j < rows; j++) {
          if (r.nextDouble() < 0.18) continue;
          canvas.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromLTWH(area.left + i * cw + cw * 0.22,
                      area.top + j * ch + ch * 0.2, cw * 0.5, ch * 0.5),
                  const Radius.circular(2)),
              lit);
        }
      }
    }

    windows(tower.deflate(10), 5, 9);
    windows(Rect.fromLTWH(cx - tw / 2 - 100, ground - 130, 90, 120), 4, 5);
    windows(Rect.fromLTWH(cx + tw / 2 + 10, ground - 130, 90, 120), 4, 5);
    // reflection
    canvas.drawRect(
        Rect.fromLTWH(0, ground, s.width, 24),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c.c2.withValues(alpha: 0.35), Colors.transparent],
          ).createShader(Rect.fromLTWH(0, ground, s.width, 24)));
  }

  void _planet(Canvas canvas, Size s) {
    canvas.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF03030B));
    final r = math.Random(c.id.hashCode);
    for (var i = 0; i < 110; i++) {
      canvas.drawCircle(
          Offset(r.nextDouble() * s.width, r.nextDouble() * s.height),
          r.nextDouble() * 1.6 + 0.3,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.25 + r.nextDouble() * 0.6));
    }
    final center = Offset(s.width / 2, s.height * 0.30);
    final rad = math.min(s.width * 0.30, 130.0);
    // sun glow from the top-left
    canvas.drawCircle(
        Offset(-20, -10),
        140,
        Paint()
          ..color = const Color(0xFFFFB74D).withValues(alpha: 0.25)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60));
    if (c.rings) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(-0.35);
      final ringRect =
          Rect.fromCenter(center: Offset.zero, width: rad * 3.3, height: rad * 0.9);
      canvas.drawOval(
          ringRect,
          Paint()
            ..color = c.c1.withValues(alpha: 0.55)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 14);
      canvas.restore();
    }
    final sphere = Rect.fromCircle(center: center, radius: rad);
    canvas.drawCircle(
        center,
        rad,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.5, -0.5),
            radius: 1.05,
            colors: [c.c1, c.c2, const Color(0xFF05050F)],
            stops: const [0.0, 0.62, 1.0],
          ).createShader(sphere));
    // bands
    canvas.save();
    canvas.clipPath(Path()..addOval(sphere));
    for (var i = 0; i < 5; i++) {
      canvas.drawRect(
          Rect.fromLTWH(center.dx - rad, center.dy - rad + i * rad * 0.42 + 12,
              rad * 2, rad * 0.10),
          Paint()..color = Colors.black.withValues(alpha: 0.10));
    }
    canvas.restore();
    if (c.rings) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(-0.35);
      final front = Rect.fromCenter(
          center: Offset.zero, width: rad * 3.3, height: rad * 0.9);
      canvas.clipRect(Rect.fromLTWH(front.left, 0, front.width, front.height));
      canvas.drawOval(
          front,
          Paint()
            ..color = c.c1.withValues(alpha: 0.7)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 14);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ShowcaseScenePainter old) => old.c.id != c.id;
}
