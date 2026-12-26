
import 'package:flutter/material.dart';

import '../config/supabase_config.dart';

enum AppLanguage {
  vi,
  ja,
  en,
  ko,
  zhCN,
  fr,
  th,
  my,
  bn,
  si,
  mn,
}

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
    case AppLanguage.ko:
      return 'ko';
    case AppLanguage.zhCN:
      return 'zh-CN';
    case AppLanguage.fr:
      return 'fr';
    case AppLanguage.th:
      return 'th';
    case AppLanguage.my:
      return 'my';
    case AppLanguage.bn:
      return 'bn';
    case AppLanguage.si:
      return 'si';
    case AppLanguage.mn:
      return 'mn';
  }
}

AppLanguage appLanguageFromCode(dynamic value) {
  switch (value?.toString().toLowerCase()) {
    case 'vi':
      return AppLanguage.vi;
    case 'ja':
      return AppLanguage.ja;
    case 'en':
      return AppLanguage.en;
    case 'ko':
      return AppLanguage.ko;
    case 'zh-cn':
      return AppLanguage.zhCN;
    case 'fr':
      return AppLanguage.fr;
    case 'th':
      return AppLanguage.th;
    case 'my':
      return AppLanguage.my;
    case 'bn':
      return AppLanguage.bn;
    case 'si':
      return AppLanguage.si;
    case 'mn':
      return AppLanguage.mn;
    default:
      return defaultAppLanguage;
  }
}

/// Đọc ngôn ngữ đã lưu của tài khoản.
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

/// Đổi giao diện và lưu lựa chọn vào profiles.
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

/// Đưa khách chưa đăng nhập về ngôn ngữ mặc định.
void resetGuestLanguage() {
  appLanguage.value = defaultAppLanguage;
}
