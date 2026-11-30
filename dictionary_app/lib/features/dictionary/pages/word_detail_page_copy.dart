
// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// import '../localization/app_language.dart';
// import '../services/dictionary_service.dart';
// import '../services/example_sentence_service.dart';
// import '../widgets/save_vocabulary_dialog.dart';
// import '../widgets/word_detail/word_header.dart';
// import '../widgets/word_detail/word_spellings.dart';
// import '../widgets/word_detail/word_parts_of_speech.dart';
// import '../widgets/word_detail/word_conjugation.dart';
// import '../widgets/word_detail/word_meanings.dart';
// import '../widgets/word_detail/word_examples.dart';
// import '../widgets/word_detail/word_inferred_meanings.dart';
// import '../utils/word_detail_helper.dart';
// import 'login_page.dart';

// class WordDetailPage extends StatefulWidget {
//   final Map<String, dynamic> word;

//   const WordDetailPage({
//     super.key,
//     required this.word,
//   });

//   @override
//   State<WordDetailPage> createState() => _WordDetailPageState();
// }

// class _WordDetailPageState extends State<WordDetailPage> {
//   final DictionaryService _dictionaryService = DictionaryService();
//   final ExampleSentenceService _exampleSentenceService =
//       ExampleSentenceService();

//   late Future<Map<String, dynamic>> _detailFuture;

//   @override
//   void initState() {
//     super.initState();
//     _detailFuture = _loadWordDetail();
//   }

//   Future<Map<String, dynamic>> _loadWordDetail() async {
//     final id = widget.word['id'];

//     if (id == null) return widget.word;

//     try {
//       final response =
//           await _dictionaryService.getWordDetail(id.toString());

//       final rawWord = response['word'];

//       if (rawWord is Map) {
//         final detailWord = Map<String, dynamic>.from(rawWord);

//         detailWord['_partsOfSpeech'] =
//             response['partsOfSpeech'] ?? [];

//         detailWord['_conjugation'] =
//             response['conjugation'];

//         return detailWord;
//       }

//       return response;
//     } catch (error) {
//       debugPrint('Load word detail error: $error');
//       return widget.word;
//     }
//   }

//   Future<void> _saveWord(
//     BuildContext context,
//     Map<String, dynamic> word,
//   ) async {
//     var user = Supabase.instance.client.auth.currentUser;

//     if (user == null) {
//       final loginResult = await Navigator.push<bool>(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const LoginPage(),
//         ),
//       );

//       if (!context.mounted || loginResult != true) return;

//       user = Supabase.instance.client.auth.currentUser;
//       if (user == null) return;
//     }

//     if (word['id'] == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Từ vựng không có ID hợp lệ.'),
//         ),
//       );
//       return;
//     }

//     final saveWord = <String, dynamic>{
//       ...word,
//       'kanji': WordDetailHelper.extractTexts(word['kanji']),
//       'kana': WordDetailHelper.extractTexts(word['kana']),
//       'meanings': WordDetailHelper.getMeanings(word),
//     };

//     final result = await SaveVocabularyDialog.show(
//       context,
//       word: saveWord,
//     );

//     if (!context.mounted) return;

//     if (result == true) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Đã cập nhật nhóm từ vựng!'),
//         ),
//       );
//     }
//   }

//   Widget _buildDetail(
//     Map<String, dynamic> word,
//     AppLanguage language,
//   ) {
//     final kanjiTexts =
//         WordDetailHelper.extractTexts(word['kanji']);

//     final kanaTexts =
//         WordDetailHelper.extractTexts(word['kana']);

//     final displayWord = kanjiTexts.isNotEmpty
//         ? kanjiTexts.first
//         : kanaTexts.isNotEmpty
//             ? kanaTexts.first
//             : '';

//     final searchTerms = [
//       ...kanjiTexts,
//       ...kanaTexts,
//     ];

//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final contentWidth = constraints.maxWidth < 900
//             ? constraints.maxWidth
//             : 900.0;

//         return ListView(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 20,
//           ),
//           children: [
//             Center(
//               child: SizedBox(
//                 width: contentWidth,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     WordHeader(
//                       word: displayWord,
//                       readings: kanaTexts,
//                     ),

//                     WordSpellings(
//                       word: word,
//                       language: language,
//                     ),

//                     WordPartsOfSpeech(
//                       parts: word['_partsOfSpeech'] is List
//                           ? word['_partsOfSpeech'] as List
//                           : [],
//                       language: language,
//                     ),

//                     WordConjugation(
//                       conjugation: word['_conjugation'],
//                       language: language,
//                     ),

//                     WordMeanings(
//                       word: word,
//                       language: language,
//                     ),

//                     WordInferredMeanings(
//                       key: ValueKey(
//                         'inferred-${word['id'] ?? displayWord}',
//                       ),
//                       word: word,
//                       language: language,
//                       service: _dictionaryService,
//                     ),

//                     WordExamples(
//                       key: ValueKey(
//                         'examples-${word['id'] ?? displayWord}-$language',
//                       ),
//                       searchTerms: searchTerms,
//                       language: language,
//                       service: _exampleSentenceService,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder<AppLanguage>(
//       valueListenable: appLanguage,
//       builder: (context, language, child) {
//         return Scaffold(
//           backgroundColor: const Color(0xFFF7F9FA),
//           appBar: AppBar(
//             title: Text(
//               WordDetailHelper.label(
//                 language,
//                 'Chi tiết từ vựng',
//                 '単語の詳細',
//                 'Word Detail',
//               ),
//             ),
//             backgroundColor: Colors.white,
//             foregroundColor: const Color(0xFF263238),
//             actions: [
//               IconButton(
//                 tooltip: WordDetailHelper.label(
//                   language,
//                   'Lưu từ vựng',
//                   '単語を保存',
//                   'Save vocabulary',
//                 ),
//                 onPressed: () async {
//                   final word = await _detailFuture;

//                   if (!context.mounted) return;

//                   await _saveWord(context, word);
//                 },
//                 icon: const Icon(
//                   Icons.bookmark_add_outlined,
//                 ),
//               ),
//             ],
//           ),
//           body: FutureBuilder<Map<String, dynamic>>(
//             future: _detailFuture,
//             builder: (context, snapshot) {
//               if (snapshot.connectionState ==
//                   ConnectionState.waiting) {
//                 return const Center(
//                   child: CircularProgressIndicator(
//                     color: Color(0xFF35A995),
//                   ),
//                 );
//               }

//               if (snapshot.hasError) {
//                 return Center(
//                   child: Text(
//                     WordDetailHelper.label(
//                       language,
//                       'Không thể tải dữ liệu từ vựng.',
//                       '単語データを読み込めません。',
//                       'Could not load vocabulary data.',
//                     ),
//                   ),
//                 );
//               }

//               final word = snapshot.data ?? widget.word;

//               return _buildDetail(word, language);
//             },
//           ),
//         );
//       },
//     );
//   }
// }
