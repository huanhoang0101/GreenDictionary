
import 'package:flutter/material.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/utils/word_detail_helper.dart';

class WordPartsOfSpeech extends StatelessWidget {
  final List<dynamic> parts;
  final AppLanguage language;

  const WordPartsOfSpeech({
    super.key,
    required this.parts,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    if (parts.isEmpty) return const SizedBox.shrink();

    String labelFor(dynamic value) {
      if (value is! Map) return '';

            switch (language) {
        case AppLanguage.vi:
          return value['vietnamese']?.toString() ??
              value['code']?.toString() ?? '';
        case AppLanguage.ja:
          return value['japanese']?.toString() ??
              value['code']?.toString() ?? '';
        case AppLanguage.en:
          return value['english']?.toString() ??
              value['code']?.toString() ?? '';
        default:
          return value['english']?.toString() ??
              value['code']?.toString() ?? '';
      }
    }

    final labels = parts
        .map(labelFor)
        .where((value) => value.trim().isNotEmpty)
        .toSet()
        .toList();

    if (labels.isEmpty) return const SizedBox.shrink();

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
              'Từ loại',
              '品詞',
              'Part of speech',
            ),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263238),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: labels.map((label) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F4F1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF168F7B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
