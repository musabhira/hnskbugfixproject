import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_theme_service.dart';

/// 🎯 Clean, Minimal, Marketable Kerala PSC & Competitive Exam Selector
/// Single-language UI controlled by a top EN / ML toggle pill.
class PscExamSelectorSheet extends StatefulWidget {
  final String? userId;
  final ValueChanged<PscExamItem>? onSaved;

  const PscExamSelectorSheet({
    super.key,
    this.userId,
    this.onSaved,
  });

  static Future<PscExamItem?> show(
    BuildContext context, {
    String? userId,
    ValueChanged<PscExamItem>? onSaved,
  }) {
    return showModalBottomSheet<PscExamItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PscExamSelectorSheet(
        userId: userId,
        onSaved: onSaved,
      ),
    );
  }

  @override
  State<PscExamSelectorSheet> createState() => _PscExamSelectorSheetState();
}

class _PscExamSelectorSheetState extends State<PscExamSelectorSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategoryId = 'all';
  late PscExamItem _pendingExam;

  @override
  void initState() {
    super.initState();
    _pendingExam = PocketPscExamCatalog.currentExam;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PscExamCategory> get _filteredCategories {
    final q = _searchQuery.trim().toLowerCase();
    return PocketPscExamCatalog.categories
        .where((c) => _selectedCategoryId == 'all' || c.id == _selectedCategoryId)
        .map((cat) {
          if (q.isEmpty) return cat;
          final matched = cat.exams.where((e) {
            return e.title.toLowerCase().contains(q) ||
                e.titleMl.toLowerCase().contains(q) ||
                e.category.toLowerCase().contains(q) ||
                e.levelTag.toLowerCase().contains(q);
          }).toList();
          return PscExamCategory(
            id: cat.id,
            title: cat.title,
            titleMl: cat.titleMl,
            icon: cat.icon,
            exams: matched,
          );
        })
        .where((cat) => cat.exams.isNotEmpty)
        .toList();
  }

  Future<void> _handleSave() async {
    HapticFeedback.mediumImpact();
    await PocketPscExamCatalog.setSelectedExam(
      _pendingExam,
      userId: widget.userId,
    );
    widget.onSaved?.call(_pendingExam);
    if (mounted) {
      Navigator.pop(context, _pendingExam);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = _filteredCategories;
    final topPad = MediaQuery.of(context).padding.top;

    return ValueListenableBuilder<bool>(
      valueListenable: PscThemeService.isMalayalamNotifier,
      builder: (context, isMl, _) {
        return Container(
          height: MediaQuery.of(context).size.height - topPad,
          decoration: const BoxDecoration(
            color: Color(0xFF0B0E14),
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            border: Border(
              top: BorderSide(color: Color(0xFFFFD700), width: 1.5),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Clean Header + Single EN/ML Toggle
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 10, 8),
                child: Row(
                  children: [
                    const Text('🏆', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isMl ? 'പരീക്ഷ തിരഞ്ഞെടുക്കുക' : 'Select Exam',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            isMl
                                ? '90 ദിവസത്തെ സിലബസ് പരീക്ഷയ്ക്കനുസരിച്ച് മാറും'
                                : 'Tailored 90-day syllabus & mock track',
                            style: GoogleFonts.inter(
                              color: Colors.white54,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Single EN / ML Language Filter Pill
                    const PscLanguageTogglePill(),
                    const SizedBox(width: 4),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white60, size: 22),
                    ),
                  ],
                ),
              ),

              // Minimal Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF141923),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _searchQuery = v),
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 13),
                    cursorColor: const Color(0xFFFFD700),
                    decoration: InputDecoration(
                      hintText: isMl
                          ? 'പരീക്ഷ തിരയുക (LDC, CPO, KTET, RRB...)'
                          : 'Search LDC, CPO, Degree, KTET, RRB...',
                      hintStyle: GoogleFonts.inter(
                          color: Colors.white38, fontSize: 12.5),
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: Color(0xFFFFD700), size: 18),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded,
                                  color: Colors.white54, size: 17),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Clean Category Filter Chips (Single Language)
              SizedBox(
                height: 32,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  children: [
                    _buildCategoryChip(
                      'all',
                      isMl
                          ? 'എല്ലാം (${PocketPscExamCatalog.allExams.length})'
                          : 'All (${PocketPscExamCatalog.allExams.length})',
                    ),
                    ...PocketPscExamCatalog.categories.map(
                      (c) => _buildCategoryChip(
                        c.id,
                        '${c.icon} ${isMl ? c.titleMl : c.title}',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Minimal 2-Column Grid Grouped by Single-Language Category Headers
              Expanded(
                child: categories.isEmpty
                    ? Center(
                        child: Text(
                          isMl
                              ? '"$_searchQuery" കണ്ടെത്താനായില്ല'
                              : 'No exams found for "$_searchQuery"',
                          style: GoogleFonts.outfit(
                              color: Colors.white54, fontSize: 13.5),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(14, 2, 14, 16),
                        itemCount: categories.length,
                        itemBuilder: (context, idx) {
                          final cat = categories[idx];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 12, bottom: 8),
                                child: Row(
                                  children: [
                                    Text(cat.icon,
                                        style: const TextStyle(fontSize: 14)),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        isMl ? cat.titleMl : cat.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.outfit(
                                          color: const Color(0xFFFFD700),
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 2.05,
                                ),
                                itemCount: cat.exams.length,
                                itemBuilder: (context, eIdx) =>
                                    _buildMinimalGridCard(cat.exams[eIdx], isMl),
                              ),
                            ],
                          );
                        },
                      ),
              ),

              // Clean, Marketable Bottom Save Bar
              Container(
                padding: EdgeInsets.fromLTRB(
                    16, 12, 16, MediaQuery.of(context).padding.bottom + 14),
                decoration: const BoxDecoration(
                  color: Color(0xFF111621),
                  border: Border(top: BorderSide(color: Colors.white12)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${_pendingExam.icon} ${isMl && _pendingExam.titleMl.isNotEmpty ? _pendingExam.titleMl : _pendingExam.title}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isMl
                                ? '90-Day ട്രാക്ക് • ${_pendingExam.levelTag}'
                                : '90-Day Track • ${_pendingExam.levelTag}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: const Color(0xFFFFD700),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFD700),
                        foregroundColor: Colors.black,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _handleSave,
                      child: Text(
                        'Save',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip(String id, String label) {
    final isSelected = _selectedCategoryId == id;
    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _selectedCategoryId = id);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFFFD700)
                : const Color(0xFF151B26),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? const Color(0xFFFFD700) : Colors.white12,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              color: isSelected ? Colors.black : Colors.white70,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMinimalGridCard(PscExamItem exam, bool isMl) {
    final isSelected = _pendingExam.id == exam.id;
    final displayTitle =
        isMl && exam.titleMl.isNotEmpty ? exam.titleMl : exam.title;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _pendingExam = exam);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFFD700).withValues(alpha: 0.14)
              : const Color(0xFF141923),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFFFD700) : Colors.white10,
            width: isSelected ? 1.4 : 0.8,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(exam.icon, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    exam.levelTag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: isSelected
                          ? const Color(0xFFFFD700)
                          : Colors.white54,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (isSelected)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xFFFFD700),
                    size: 14,
                  ),
              ],
            ),
            Text(
              displayTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                color: isSelected ? const Color(0xFFFFD700) : Colors.white,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
