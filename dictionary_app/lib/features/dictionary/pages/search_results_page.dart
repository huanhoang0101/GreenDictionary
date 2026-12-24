
import 'package:flutter/material.dart';

import '../services/dictionary_service.dart';
import '../../grammar/services/grammar_service.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';
import 'word_detail_page.dart';
import '../../grammar/pages/grammar_detail_page.dart';

enum SearchType { vocabulary, grammar }

class SearchResultsPage extends StatefulWidget {
  final String query;
  final SearchType searchType;
  final String? level;

  const SearchResultsPage({
    super.key,
    required this.query,
    this.searchType = SearchType.vocabulary,
    this.level,
  });

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  final DictionaryService _dictionaryService = DictionaryService();
  final GrammarService _grammarService = GrammarService();

  List<dynamic> results = [];
  bool isLoading = true;
  String? _selectedLevel;
  String? error;

  int total = 0;
  int offset = 0;
  static const int limit = 20;

  bool get isGrammar => widget.searchType == SearchType.grammar;

  @override
  void initState() {
    super.initState();
    _selectedLevel = widget.level;
    search();
  }

  Future<void> search({bool reset = true}) async {
    if (reset) offset = 0;

    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      if (isGrammar) {
        final data = await _grammarService.search(
          query: widget.query,
          level: _selectedLevel,
          limit: limit,
          offset: offset,
        );

        if (!mounted) return;

        setState(() {
          results = List<dynamic>.from(data['results'] ?? []);
          total = data['total'] ?? 0;
          isLoading = false;
        });
      } else {
        final data = await _dictionaryService.search(widget.query);

        if (!mounted) return;

        setState(() {
          results = data;
          total = data.length;
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = e.toString();
        results = [];
        total = 0;
        isLoading = false;
      });
    }
  }

  void _openDetail(Map<String, dynamic> item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => isGrammar
            ? GrammarDetailPage(id: item['id'])
            : WordDetailPage(word: item),
      ),
    );
  }

  void _nextPage() {
    if (isLoading || offset + limit >= total) return;

    setState(() {
      offset += limit;
    });

    search(reset: false);
  }

  void _previousPage() {
    if (isLoading || offset == 0) return;

    setState(() {
      offset = (offset - limit).clamp(0, total);
    });

    search(reset: false);
  }

  void _changeGrammarLevel(String? level) {
    if (_selectedLevel == level || isLoading) return;

    setState(() {
      _selectedLevel = level;
      offset = 0;
    });

    search(reset: false);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 600;

            return Scaffold(
              backgroundColor: const Color(0xFFF7FAF9),
              appBar: AppBar(
                title: Text(
                  '${isGrammar ? strings.grammar : strings.dictionary}: ${widget.query}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isMobile ? 17 : 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF263238),
                elevation: 0,
              ),
              body: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: _buildBody(
                    strings: strings,
                    isMobile: isMobile,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBody({
    required AppStrings strings,
    required bool isMobile,
  }) {
    if (isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: Color(0xFF35A995),
            ),
            const SizedBox(height: 16),
            Text(
              strings.searching,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    if (error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.redAccent,
              ),
              const SizedBox(height: 12),
              Text(
                strings.searchError,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: search,
                child: Text(strings.retry),
              ),
            ],
          ),
        ),
      );
    }

    if (results.isEmpty) {
      return Column(
        children: [
          if (isGrammar) _buildGrammarLevelFilter(strings: strings),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  strings.noSearchResults,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        if (isGrammar) _buildGrammarLevelFilter(strings: strings),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 24,
              vertical: isMobile ? 14 : 22,
            ),
            itemCount: results.length,
            separatorBuilder: (_, _) => SizedBox(
              height: isMobile ? 9 : 13,
            ),
            itemBuilder: (context, index) {
              final item = Map<String, dynamic>.from(results[index]);

              return isGrammar
                  ? _buildGrammarCard(item, isMobile)
                  : _buildVocabularyCard(item, isMobile);
            },
          ),
        ),
        if (isGrammar && total > limit) _buildPagination(isMobile),
      ],
    );
  }

  Widget _buildVocabularyCard(
    Map<String, dynamic> word,
    bool isMobile,
  ) {
    final kanji = (word['kanji'] as List?) ?? [];
    final kana = (word['kana'] as List?) ?? [];
    final meanings = (word['meanings'] as List?) ?? [];

    final displayWord = kanji.isNotEmpty
        ? kanji.first.toString()
        : kana.isNotEmpty
            ? kana.first.toString()
            : '';

    return _resultCard(
      title: displayWord,
      subtitle: [
        if (kana.isNotEmpty) kana.join(', '),
        if (meanings.isNotEmpty) meanings.take(3).join(', '),
      ].join('\n'),
      isMobile: isMobile,
      onTap: () => _openDetail(word),
    );
  }

  Widget _buildGrammarCard(
    Map<String, dynamic> grammar,
    bool isMobile,
  ) {
    final pattern = grammar['pattern']?.toString() ?? '';
    final reading = grammar['reading']?.toString() ?? '';
    final meaning = grammar['meaning']?.toString() ?? '';
    final level = grammar['level']?.toString() ?? '';

    return _resultCard(
      title: pattern,
      subtitle: [
        if (reading.isNotEmpty) reading,
        if (meaning.isNotEmpty) meaning,
      ].join('\n'),
      level: level,
      isMobile: isMobile,
      onTap: () => _openDetail(grammar),
    );
  }

  Widget _resultCard({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isMobile,
    String? level,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(isMobile ? 15 : 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE5ECEA),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: isMobile ? 21 : 25,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF263238),
                          ),
                        ),
                        if (level != null && level.isNotEmpty)
                          _levelBadge(level),
                      ],
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        subtitle,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: isMobile ? 13 : 14,
                          height: 1.5,
                          color: const Color(0xFF64747A),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF35A995),
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _levelBadge(String level) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F4F1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        level,
        style: const TextStyle(
          fontSize: 12,
          color: Color(0xFF168F7B),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildGrammarLevelFilter({
    required AppStrings strings,
  }) {
    const levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.filterByJlpt,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263238),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildLevelChip(
                label: strings.allLevels,
                value: null,
              ),
              ...levels.map(
                (level) => _buildLevelChip(
                  label: level,
                  value: level,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelChip({
    required String label,
    required String? value,
  }) {
    final selected = _selectedLevel == value;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => _changeGrammarLevel(value),
      selectedColor: const Color(0xFF35A995),
      backgroundColor: const Color(0xFFF7F9FA),
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF263238),
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide(
        color: selected
            ? const Color(0xFF35A995)
            : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildPagination(bool isMobile) {
    final start = offset + 1;
    final end = (offset + results.length).clamp(0, total);

    return Padding(
      padding: EdgeInsets.only(
        bottom: isMobile ? 10 : 16,
        top: 6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: offset > 0 && !isLoading
                ? _previousPage
                : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Text(
            '$start–$end / $total',
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          IconButton(
            onPressed: offset + limit < total && !isLoading
                ? _nextPage
                : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
