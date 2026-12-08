
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/config/supabase_config.dart';

class StudyActivityService {
  static SupabaseClient get _client => SupabaseConfig.client;

  static String? get _userId => _client.auth.currentUser?.id;

  /// Ghi nhận người dùng đã học hoặc ôn từ đã lưu hôm nay.
  static Future<void> recordStudy() async {
    final userId = _userId;
    if (userId == null) return;

    final now = DateTime.now();

    final date =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    await _client.from('study_activity').upsert(
      {
        'user_id': userId,
        'activity_date': date,
        'activity_type': 'study',
      },
      onConflict: 'user_id,activity_date,activity_type',
    );
  }

  /// Lấy các ngày có hoạt động học.
  static Future<List<DateTime>> getStudyDates({
    int limit = 365,
  }) async {
    final userId = _userId;
    if (userId == null) return [];

    final response = await _client
        .from('study_activity')
        .select('activity_date')
        .eq('user_id', userId)
        .order('activity_date', ascending: false)
        .limit(limit);

    return response
        .map<DateTime>(
          (item) => DateTime.parse(
            item['activity_date'].toString(),
          ),
        )
        .toList();
  }

  /// Tính streak hiện tại.
  ///
  /// Nếu hôm nay chưa học nhưng hôm qua đã học,
  /// streak vẫn được giữ.
  static Future<int> getCurrentStreak() async {
    final dates = await getStudyDates();

    if (dates.isEmpty) return 0;

    final uniqueDates = dates
        .map((date) => DateTime(date.year, date.month, date.day))
        .toSet();

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterday = todayDate.subtract(const Duration(days: 1));

    DateTime currentDate;

    if (uniqueDates.contains(todayDate)) {
      currentDate = todayDate;
    } else if (uniqueDates.contains(yesterday)) {
      currentDate = yesterday;
    } else {
      return 0;
    }

    var streak = 0;

    while (uniqueDates.contains(currentDate)) {
      streak++;
      currentDate = currentDate.subtract(const Duration(days: 1));
    }

    return streak;
  }
}
