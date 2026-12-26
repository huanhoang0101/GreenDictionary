
import 'package:flutter/material.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/utils/word_detail_helper.dart';

class WordConjugation extends StatelessWidget {
  final dynamic conjugation;
  final AppLanguage language;

  const WordConjugation({
    super.key,
    required this.conjugation,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    if (conjugation is! Map) {
      return const SizedBox.shrink();
    }

    final data = Map<String, dynamic>.from(conjugation);
    final rawForms = data['forms'];

    if (rawForms is! List) {
      return const SizedBox.shrink();
    }

    final forms = rawForms
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .where((item) => (item['value']?.toString() ?? '').trim().isNotEmpty)
        .toList();

    if (forms.isEmpty) return const SizedBox.shrink();

   
          String getFormLabel(Map<String, dynamic> form) {
      switch (language) {
        case AppLanguage.vi:
          return form['vietnamese']?.toString() ??
              form['japanese']?.toString() ?? '';
        case AppLanguage.ja:
          return form['japanese']?.toString() ??
              form['vietnamese']?.toString() ?? '';
        case AppLanguage.en:
          return form['english']?.toString() ??
              form['japanese']?.toString() ?? '';
        default:
          return form['english']?.toString() ??
              form['japanese']?.toString() ?? '';
      }
    }
  

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            WordDetailHelper.label(
              language,
              'Chia từ',
              '活用',
              'Conjugation',
            ),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263238),
            ),
          ),
          const SizedBox(height: 12),

          ...forms.map((form) {
            final label = getFormLabel(form);
            final value = form['value']?.toString() ?? '';

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 112,
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64747A),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263238),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 6),
          Text(
            WordDetailHelper.label(
              language,
              'Các dạng chia được tạo tự động từ quy tắc cơ bản.',
              '基本的な活用規則から自動生成しています。',
              'Forms are generated automatically using standard rules.',
            ),
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black45,
            ),
          ),
        ],
      ),
    );
  }
}
