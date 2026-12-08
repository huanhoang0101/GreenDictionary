import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/config/supabase_config.dart';
import '../../../core/utils/word_detail_helper.dart';

class LookupHistoryService {
  static SupabaseClient get _client => SupabaseConfig.client;

  static String? get _userId => _client.auth.currentUser?.id;

  static Future<void> recordVocabulary(
    Map<String, dynamic> word,
  ) async {
    final id = word['id'];
    if (id == null) return;

    final kanji = WordDetailHelper.extractTexts(word['kanji']);
    final kana = WordDetailHelper.extractTexts(word['kana']);
    final meanings = WordDetailHelper.getMeanings(word);

    final title = kanji.isNotEmpty
        ? kanji.first
        : kana.isNotEmpty
            ? kana.first
            : '';

    if (title.isEmpty) return;

    await _record(
      itemType: 'vocabulary',
      itemKey: id.toString(),
      title: title,
      reading: kana.join(', '),
      meaning: meanings.take(3).join(', '),
      itemData: word,
    );
  }

  static Future<void> recordGrammar(
    Map<String, dynamic> grammar,
  ) async {
    final id = grammar['id'];
    final pattern = grammar['pattern']?.toString() ?? '';

    if (id == null || pattern.isEmpty) return;

    await _record(
      itemType: 'grammar',
      itemKey: id.toString(),
      title: pattern,
      reading: grammar['reading']?.toString() ?? '',
      meaning: grammar['meaning']?.toString() ?? '',
      itemData: grammar,
    );
  }

  static Future<void> _record({
    required String itemType,
    required String itemKey,
    required String title,
    required String reading,
    required String meaning,
    required Map<String, dynamic> itemData,
  }) async {
    final userId = _userId;
    if (userId == null) return;

    final now = DateTime.now().toUtc().toIso8601String();

    await _client.from('lookup_history').upsert(
      {
        'user_id': userId,
        'item_type': itemType,
        'item_key': itemKey,
        'title': title,
        'reading': reading,
        'meaning': meaning,
        'item_data': itemData,
        'searched_at': now,
      },
      onConflict: 'user_id,item_type,item_key',
    );

    await _recordLookupActivity(userId);
  }

  static Future<void> _recordLookupActivity(
    String userId,
  ) async {
    final now = DateTime.now();
    final date =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    await _client.from('study_activity').upsert(
      {
        'user_id': userId,
        'activity_date': date,
        'activity_type': 'lookup',
      },
      onConflict: 'user_id,activity_date,activity_type',
    );
  }

  static Future<List<Map<String, dynamic>>> getHistory({
    int limit = 100,
  }) async {
    final userId = _userId;
    if (userId == null) return [];

    final response = await _client
        .from('lookup_history')
        .select()
        .eq('user_id', userId)
        .order('searched_at', ascending: false)
        .limit(limit);

    return List<Map<String, dynamic>>.from(response);
  }
}