import 'package:flutter/material.dart';

import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/lookup_history_service.dart';
import '../pages/lookup_history_page.dart';
import '../pages/word_detail_page.dart';
import '../../grammar/pages/grammar_detail_page.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

class LookupHistorySection extends StatefulWidget {
  const LookupHistorySection({super.key});

  @override
  State<LookupHistorySection> createState() => _LookupHistorySectionState();
}

class _LookupHistorySectionState extends State<LookupHistorySection> {
  late Future<List<Map<String, dynamic>>> _historyFuture;
  StreamSubscription<AuthState>? _authSubscription;

  //bool _isHoveringMore = false;

  @override
  void initState() {
    super.initState();

    _loadHistory();

    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      data,
    ) {
      if (!mounted) return;

      if (data.event == AuthChangeEvent.signedOut) {
        setState(() {
          _historyFuture = Future.value([]);
        });
      } else if (data.event == AuthChangeEvent.signedIn) {
        setState(() {
          _loadHistory();
        });
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  void _loadHistory() {
    _historyFuture = LookupHistoryService.getHistory(limit: 100);
  }

  Future<void> _openHistoryPage() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LookupHistoryPage()),
    );

    if (!mounted) return;

    setState(() {
      _loadHistory();
    });
  }

  void _openItem(Map<String, dynamic> item) {
    final type = item['item_type']?.toString();
    final itemData = item['item_data'];

    if (type == 'grammar') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => GrammarDetailPage(id: item['item_key']),
        ),
      );
      return;
    }

    if (type == 'vocabulary' && itemData is Map) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              WordDetailPage(word: Map<String, dynamic>.from(itemData)),
        ),
      );
    }
  }

  double _measureText(
    String text,
    TextStyle style,
    TextDirection textDirection,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: textDirection,
      maxLines: 1,
    )..layout();

    return painter.width;
  }

  List<Widget> _buildFittingChips(
    List<Map<String, dynamic>> items,
    double availableWidth,
    TextDirection textDirection,
  ) {
    const chipStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFF263238),
    );

    const chipSpacing = 8.0;
    const chipHorizontalPadding = 28.0;

    final widgets = <Widget>[];
    var usedWidth = 0.0;

    for (final item in items) {
      final title = item['title']?.toString().trim() ?? '';

      if (title.isEmpty) continue;

      final textWidth = _measureText(title, chipStyle, textDirection);

      final chipWidth = textWidth + chipHorizontalPadding;
      final totalWidth = chipWidth + (widgets.isEmpty ? 0 : chipSpacing);

      // Nếu chip tiếp theo không vừa thì dừng,
      // không xuống dòng và không làm lệch hai đầu.
      if (usedWidth + totalWidth > availableWidth) {
        break;
      }

      if (widgets.isNotEmpty) {
        widgets.add(const SizedBox(width: chipSpacing));
      }

      widgets.add(
        ActionChip(
          label: Text(
            title,
            style: chipStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          onPressed: () => _openItem(item),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
          labelPadding: const EdgeInsets.symmetric(horizontal: 4),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
          backgroundColor: Colors.white,
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      );

      usedWidth += totalWidth;
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    if (Supabase.instance.client.auth.currentUser == null) {
      return const SizedBox.shrink();
    }
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        return FutureBuilder<List<Map<String, dynamic>>>(
          future: _historyFuture,
          builder: (context, snapshot) {
            final items = snapshot.data ?? [];
            final strings = AppStrings(language);

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  // Luôn căn trái với thanh tìm kiếm
                  Text(
                    strings.recentSearches,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF263238),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Phần chip tự co giãn theo khoảng trống
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        if (snapshot.connectionState ==
                                ConnectionState.waiting ||
                            items.isEmpty) {
                          return const SizedBox(height: 32);
                        }

                        final textDirection = Directionality.of(context);

                        final chips = _buildFittingChips(
                          items,
                          constraints.maxWidth,
                          textDirection,
                        );

                        return SizedBox(
                          height: 36,
                          child: ClipRect(child: Row(children: chips)),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Luôn căn phải với thanh tìm kiếm
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _openHistoryPage,
                        mouseCursor: SystemMouseCursors.click,
                        hoverColor: const Color(0xFFE8F7F3),
                        borderRadius: BorderRadius.circular(6),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          child: Text(strings.viewMore,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF35A995),
                            ),
                          ),
                        ),
                      ),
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
