
import 'package:flutter/material.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/utils/word_detail_helper.dart';

class WordSpellings extends StatelessWidget {
  final Map<String, dynamic> word;
  final AppLanguage language;

  const WordSpellings({
    super.key,
    required this.word,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    final kanji = WordDetailHelper.asMaps(word['kanji']);
    final kana = WordDetailHelper.asMaps(word['kana']);

    final kanjiTexts = WordDetailHelper.extractTexts(word['kanji']);
    final kanaTexts = WordDetailHelper.extractTexts(word['kana']);

    if (kanjiTexts.isEmpty && kanaTexts.isEmpty) {
      return const SizedBox.shrink();
    }

    return _surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title(
            WordDetailHelper.label(
              language,
              'Cách viết',
              '表記',
              'Writing',
            ),
          ),

          if (kanjiTexts.isNotEmpty) ...[
            const Text(
              'Kanji',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...kanjiTexts.map((text) {
              final item = kanji.firstWhere(
                (element) => element['text'] == text,
                orElse: () => {},
              );

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        text,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                    if (item['common'] == true)
                      const _CommonLabel(),
                  ],
                ),
              );
            }),
          ],

          if (kanaTexts.isNotEmpty) ...[
            if (kanjiTexts.isNotEmpty)
              const Divider(height: 24),
            const Text(
              'Kana',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...kanaTexts.map((text) {
              final item = kana.firstWhere(
                (element) => element['text'] == text,
                orElse: () => {},
              );

              final applies = item['appliesToKanji'];

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            text,
                            style: const TextStyle(fontSize: 20),
                          ),
                        ),
                        if (item['common'] == true)
                          const _CommonLabel(),
                      ],
                    ),
                    if (applies is List && applies.isNotEmpty)
                      Text(
                        '${WordDetailHelper.label(language, 'Áp dụng cho', '適用する漢字', 'Applies to')}: ${applies.join(', ')}',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],
        ],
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

class _CommonLabel extends StatelessWidget {
  const _CommonLabel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F4F1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Common',
        style: TextStyle(
          fontSize: 11,
          color: Color(0xFF168F7B),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
