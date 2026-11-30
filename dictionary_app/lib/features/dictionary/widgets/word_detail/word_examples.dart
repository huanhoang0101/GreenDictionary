
import 'package:flutter/material.dart';

import '../../../../core/localization/app_language.dart';
import '../../../dictionary/services/example_sentence_service.dart';
import '../../../../core/utils/word_detail_helper.dart';

class WordExamples extends StatefulWidget {
  final List<String> searchTerms;
  final AppLanguage language;
  final ExampleSentenceService service;

  const WordExamples({
    super.key,
    required this.searchTerms,
    required this.language,
    required this.service,
  });

  @override
  State<WordExamples> createState() => _WordExamplesState();
}

class _WordExamplesState extends State<WordExamples> {
  late Future<List<Map<String, dynamic>>> _future;

  String get _query => widget.searchTerms.isEmpty
      ? ''
      : widget.searchTerms.first;

  String get _translationLanguage =>
      widget.language == AppLanguage.vi ? 'vi' : 'en';

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  @override
  void didUpdateWidget(covariant WordExamples oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.searchTerms != widget.searchTerms ||
        oldWidget.language != widget.language) {
      _future = _load();
    }
  }

  Future<List<Map<String, dynamic>>> _load() {
    if (_query.isEmpty) return Future.value([]);

    return widget.service.searchExamples(
      query: _query,
      language: _translationLanguage,
      limit: 8,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_query.isEmpty) return const SizedBox.shrink();

    final title = WordDetailHelper.label(
      widget.language,
      'Câu ví dụ',
      '例文',
      'Example sentences',
    );

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _surface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(title),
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

        final examples = snapshot.data!.where((example) {
          final japanese = example['japanese']?.toString().trim() ?? '';
          final translation =
              example['translation']?.toString().trim() ?? '';

          return japanese.isNotEmpty && translation.isNotEmpty;
        }).toList();

        if (examples.isEmpty) return const SizedBox.shrink();

        return _surface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _title(title),
              ...examples.asMap().entries.map((entry) {
                final example = entry.value;
                final japanese = example['japanese'].toString();
                final translation = example['translation'].toString();

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: entry.key == examples.length - 1 ? 0 : 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _highlightJapanese(japanese),
                      const SizedBox(height: 5),
                      Text(
                        translation,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Color(0xFF35A995),
                        ),
                      ),
                      if (entry.key != examples.length - 1)
                        const Divider(height: 22),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _highlightJapanese(String sentence) {
    final terms = widget.searchTerms
        .where((term) => term.trim().isNotEmpty)
        .toSet()
        .toList()
      ..sort((a, b) => b.length.compareTo(a.length));

    String? matchedTerm;

    for (final term in terms) {
      if (sentence.contains(term)) {
        matchedTerm = term;
        break;
      }
    }

    if (matchedTerm == null) {
      return Text(
        sentence,
        style: const TextStyle(
          fontSize: 16,
          height: 1.7,
          fontWeight: FontWeight.w500,
          color: Color(0xFF263238),
        ),
      );
    }

    final spans = <TextSpan>[];
    var index = 0;

    while (index < sentence.length) {
      final matchIndex = sentence.indexOf(matchedTerm, index);

      if (matchIndex == -1) {
        spans.add(TextSpan(text: sentence.substring(index)));
        break;
      }

      if (matchIndex > index) {
        spans.add(
          TextSpan(
            text: sentence.substring(index, matchIndex),
          ),
        );
      }

      spans.add(
        TextSpan(
          text: matchedTerm,
          style: const TextStyle(
            color: Color(0xFF168F7B),
            fontWeight: FontWeight.bold,
            backgroundColor: Color(0xFFE5F4F1),
          ),
        ),
      );

      index = matchIndex + matchedTerm.length;
    }

    return Text.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 16,
          height: 1.7,
          fontWeight: FontWeight.w500,
          color: Color(0xFF263238),
        ),
        children: spans,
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
