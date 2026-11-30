
import 'package:flutter/material.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/utils/word_detail_helper.dart';

class WordMeanings extends StatelessWidget {
  final Map<String, dynamic> word;
  final AppLanguage language;

  const WordMeanings({
    super.key,
    required this.word,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    final senses = WordDetailHelper.getSenses(word);

    final title = WordDetailHelper.label(
      language,
      'Ý nghĩa',
      '意味',
      'Meanings',
    );

    if (senses.isEmpty) {
      final meanings = WordDetailHelper.getMeanings(word);

      if (meanings.isEmpty) return const SizedBox.shrink();

      return _surface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title(title),
            ...meanings.map(_meaningLine),
          ],
        ),
      );
    }

    return _surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title(title),
          ...senses.asMap().entries.map((entry) {
            final index = entry.key;
            final sense = entry.value;

            final glosses = sense['gloss'] is List
                ? sense['gloss'] as List
                : [];

            final meanings = glosses.map((gloss) {
              if (gloss is String) return gloss.trim();

              if (gloss is Map) {
                final lang = gloss['lang']?.toString() ?? 'eng';
                if (lang != 'eng') return '';
                return gloss['text']?.toString().trim() ?? '';
              }

              return '';
            }).where((text) => text.isNotEmpty).toList();

            final pos = sense['pos'] is List
                ? List<dynamic>.from(sense['pos'])
                : <dynamic>[];

            final misc = sense['misc'] is List
                ? List<dynamic>.from(sense['misc'])
                : <dynamic>[];

            final fields = sense['field'] is List
                ? List<dynamic>.from(sense['field'])
                : <dynamic>[];

            final info = sense['s_inf'] is List
                ? List<dynamic>.from(sense['s_inf'])
                : <dynamic>[];

            final related = sense['xref'] is List
                ? List<dynamic>.from(sense['xref'])
                : <dynamic>[];

            final antonyms = sense['ant'] is List
                ? List<dynamic>.from(sense['ant'])
                : <dynamic>[];

            return Padding(
              padding: EdgeInsets.only(
                top: index == 0 ? 0 : 14,
                bottom: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (senses.length > 1)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        '${WordDetailHelper.label(language, 'Nghĩa', '意味', 'Sense')} ${index + 1}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF35A995),
                        ),
                      ),
                    ),

                  ...meanings.map(_meaningLine),

                  if (pos.isNotEmpty)
                    _tagList(pos),

                  if (misc.isNotEmpty)
                    _tagList(misc, category: 'misc'),

                  if (fields.isNotEmpty)
                    _tagList(fields, category: 'field'),

                  if (info.isNotEmpty)
                    ...info.map(
                      (item) => Text(
                        '• $item',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF64747A),
                        ),
                      ),
                    ),

                  if (related.isNotEmpty)
                    _tagList(related),

                  if (antonyms.isNotEmpty)
                    _tagList(antonyms),

                  if (index != senses.length - 1)
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Divider(
                        height: 1,
                        color: Color(0xFFE8EFED),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _meaningLine(String meaning) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              color: Color(0xFF35A995),
              fontSize: 17,
            ),
          ),
          Expanded(
            child: Text(
              meaning,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Color(0xFF263238),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tagList(
    List<dynamic> values, {
    String? category,
  }) {
    if (values.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 7,
        runSpacing: 7,
        children: values.map((value) {
          final original = value.toString();

          final display = category == null
              ? WordDetailHelper.translateTag(original, language)
              : WordDetailHelper.translateMetadataTag(
                  original,
                  category,
                  language,
                );

          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE5F4F1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              display,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF168F7B),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _surface({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: child,
    );
  }

  Widget _title(String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF263238),
        ),
      ),
    );
  }
}
