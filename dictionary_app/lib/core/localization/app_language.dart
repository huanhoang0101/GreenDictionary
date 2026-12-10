
import 'package:flutter/material.dart';

import '../config/supabase_config.dart';

enum AppLanguage { vi, ja, en }

const AppLanguage defaultAppLanguage = AppLanguage.ja;

final ValueNotifier<AppLanguage> appLanguage =
    ValueNotifier<AppLanguage>(defaultAppLanguage);

String languageCode(AppLanguage language) {
  switch (language) {
    case AppLanguage.vi:
      return 'vi';
    case AppLanguage.ja:
      return 'ja';
    case AppLanguage.en:
      return 'en';
  }
}

AppLanguage appLanguageFromCode(dynamic value) {
  switch (value?.toString().toLowerCase()) {
    case 'vi':
      return AppLanguage.vi;
    case 'en':
      return AppLanguage.en;
    case 'ja':
    default:
      return AppLanguage.ja;
  }
}

/// Đọc ngôn ngữ đã lưu của tài khoản.
/// Nếu chưa đăng nhập hoặc chưa có dữ liệu thì dùng tiếng Nhật.
Future<void> initializeAppLanguage() async {
  appLanguage.value = defaultAppLanguage;

  final user = SupabaseConfig.client.auth.currentUser;
  if (user == null) return;

  try {
    final profile = await SupabaseConfig.client
        .from('profiles')
        .select('ui_language')
        .eq('id', user.id)
        .maybeSingle();

    appLanguage.value =
        appLanguageFromCode(profile?['ui_language']);
  } catch (_) {
    appLanguage.value = defaultAppLanguage;
  }
}

/// Đổi giao diện ngay lập tức.
/// Nếu đã đăng nhập thì lưu lựa chọn vào profiles.
Future<void> changeLanguage(AppLanguage language) async {
  appLanguage.value = language;

  final user = SupabaseConfig.client.auth.currentUser;
  if (user == null) return;

  await SupabaseConfig.client
      .from('profiles')
      .update({
        'ui_language': languageCode(language),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      })
      .eq('id', user.id);
}

/// Sau khi đăng xuất, trở về ngôn ngữ mặc định của khách.
void resetGuestLanguage() {
  appLanguage.value = defaultAppLanguage;
}
