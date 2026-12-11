import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';
import '../services/lookup_history_service.dart';
import 'word_detail_page.dart';
import '../../grammar/pages/grammar_detail_page.dart';

class LookupHistoryPage extends StatefulWidget {
  const LookupHistoryPage({super.key});

  @override
  State<LookupHistoryPage> createState() => _LookupHistoryPageState();
}

class _LookupHistoryPageState extends State<LookupHistoryPage> {
  late Future<List<Map<String, dynamic>>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = LookupHistoryService.getHistory(limit: 100);
  }

  Future<void> _reload() async {
    setState(() {
      _historyFuture = LookupHistoryService.getHistory(limit: 100);
    });

    await _historyFuture;
  }

  DateTime? _parseDateTime(dynamic value) {
    if (value is DateTime) {
      return value.toLocal();
    }

    if (value is String) {
      return DateTime.tryParse(value)?.toLocal();
    }

    return null;
  }

  String formatHistoryTime(dynamic value) {
    final dateTime = _parseDateTime(value);

    if (dateTime == null) return '--:--';

    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  void _openItem(Map<String, dynamic> item) {
    final type = item['item_type']?.toString();
    final itemData = item['item_data'];

    if (type == 'grammar') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => GrammarDetailPage(
            id: item['item_key'],
          ),
        ),
      );
      return;
    }

    if (type == 'vocabulary' && itemData is Map) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => WordDetailPage(
            word: Map<String, dynamic>.from(itemData),
          ),
        ),
      );
    }
  }

  Map<String, List<Map<String, dynamic>>> _groupByDate(
    List<Map<String, dynamic>> items,
  ) {
    final groups = <String, List<Map<String, dynamic>>>{};

    for (final item in items) {
      final date = _parseDateTime(item['searched_at']);

      if (date == null) continue;

      final key =
          '${date.year.toString().padLeft(4, '0')}-'
          '${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}';

      groups.putIfAbsent(key, () => []).add(item);
    }

    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn =
        Supabase.instance.client.auth.currentUser != null;

    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return Scaffold(
          backgroundColor: const Color(0xFFF7F9FA),
          appBar: AppBar(
            title: Text(strings.lookupHistory),
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF263238),
          ),
          body: !isLoggedIn
              ? Center(
                  child: Text(strings.loginToViewHistory),
                )
              : FutureBuilder<List<Map<String, dynamic>>>(
                  future: _historyFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF35A995),
                        ),
                      );
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(strings.historyLoadFailed),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _reload,
                              child: Text(strings.retry),
                            ),
                          ],
                        ),
                      );
                    }

                    final items = snapshot.data ?? [];

                    if (items.isEmpty) {
                      return Center(
                        child: Text(strings.noSearchHistory),
                      );
                    }

                    final groups = _groupByDate(items);

                    return RefreshIndicator(
                      onRefresh: _reload,
                      child: ListView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        children: groups.entries.map((entry) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 12,
                                  bottom: 10,
                                ),
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF263238),
                                  ),
                                ),
                              ),
                              ...entry.value.map(_buildHistoryItem),
                            ],
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  Widget _buildHistoryItem(Map<String, dynamic> item) {
    final type = item['item_type']?.toString() ?? '';
    final title = item['title']?.toString() ?? '';
    final reading = item['reading']?.toString() ?? '';
    final meaning = item['meaning']?.toString() ?? '';

    final timeText = formatHistoryTime(item['searched_at']);

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE0F2EF),
          child: Icon(
            type == 'grammar'
                ? Icons.edit_note_rounded
                : Icons.menu_book_rounded,
            color: const Color(0xFF35A995),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF263238),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            [
              if (reading.isNotEmpty) reading,
              if (meaning.isNotEmpty) meaning,
            ].join('\n'),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: Text(
          timeText,
          style: const TextStyle(
            color: Colors.black45,
            fontSize: 12,
          ),
        ),
        onTap: () => _openItem(item),
      ),
    );
  }
}