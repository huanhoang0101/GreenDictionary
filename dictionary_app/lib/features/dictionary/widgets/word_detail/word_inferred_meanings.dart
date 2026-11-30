
import 'package:flutter/material.dart';

import '../../../../core/localization/app_language.dart';
import '../../services/dictionary_service.dart';
import '../../../../core/utils/word_detail_helper.dart';

class WordInferredMeanings extends StatefulWidget {
  final Map<String, dynamic> word;
  final AppLanguage language;
  final DictionaryService service;

  const WordInferredMeanings({
    super.key,
    required this.word,
    required this.language,
    required this.service,
  });

  @override
  State<WordInferredMeanings> createState() =>
      _WordInferredMeaningsState();
}

class _WordInferredMeaningsState
    extends State<WordInferredMeanings> {
  Future<Map<String, dynamic>>? _future;

  String get _query {
    final kanji = WordDetailHelper.extractTexts(
      widget.word['kanji'],
    );
    final kana = WordDetailHelper.extractTexts(
      widget.word['kana'],
    );

    if (kanji.isNotEmpty) return kanji.first;
    if (kana.isNotEmpty) return kana.first;
    return '';
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant WordInferredMeanings oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.word['id'] != widget.word['id']) {
      _load();
    }
  }

  void _load() {
    if (widget.language != AppLanguage.vi || _query.isEmpty) {
      _future = null;
      return;
    }

    _future = widget.service.getInferredMeanings(_query);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.language != AppLanguage.vi || _query.isEmpty) {
      return const SizedBox.shrink();
    }

    return FutureBuilder<Map<String, dynamic>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _surface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title('Nghĩa tiếng Việt'),
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(
                      color: Color(0xFF35A995),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const SizedBox.shrink();
        }

        final data = snapshot.data!;
        final rawMeanings = data['meanings'];

        if (rawMeanings is! List) {
          return const SizedBox.shrink();
        }

        String getMeaningText(dynamic item) {
          if (item is String) return item;

          if (item is Map) {
            return item['meaning']?.toString() ??
                item['text']?.toString() ??
                item['word']?.toString() ??
                item['value']?.toString() ??
                '';
          }

          return '';
        }

        final meanings = rawMeanings
            .map(getMeaningText)
            .map((text) => text.trim())
            .where((text) => text.isNotEmpty)
            .toSet()
            .toList();

        if (meanings.isEmpty) {
          return const SizedBox.shrink();
        }

        final totalSentences =
            data['totalSentences']?.toString() ?? '';

        return _surface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _title('Nghĩa tiếng Việt'),
              const Text(
                'Nghĩa suy luận từ câu ví dụ Tatoeba',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 12),
              ...meanings.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    '${entry.key + 1}. ${entry.value}',
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Color(0xFF263238),
                    ),
                  ),
                );
              }),
              if (totalSentences.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Dựa trên $totalSentences câu ví dụ',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black45,
                  ),
                ),
              ],
            ],
          ),
        );
      },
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
      padding: const EdgeInsets.only(bottom: 12),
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
