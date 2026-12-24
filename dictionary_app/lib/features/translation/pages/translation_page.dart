import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/translation_service.dart';
import '../widgets/translation_text_panel.dart';
import '../widgets/translation_language_selector.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

class TranslationPage extends StatefulWidget {
  const TranslationPage({super.key});

  @override
  State<TranslationPage> createState() => _TranslationPageState();
}

class _TranslationPageState extends State<TranslationPage> {
  // Bộ điều khiển nội dung nhập.
  final TextEditingController _originalController = TextEditingController();
  AppStrings get strings => AppStrings(appLanguage.value);

  // Ngôn ngữ.
  String _sourceLang = 'AUTO';
  String _targetLang = 'VI';

  String? _detectedSourceLang;

  // Kết quả.
  String _translation = '';
  String _originalRomaji = '';
  String _translatedRomaji = '';

  // Trạng thái.
  bool _isLoading = false;
  String _error = '';

  // Kiểm tra chuỗi an toàn.
  bool _hasText(String? value) {
    return (value ?? '').trim().isNotEmpty;
  }

  // Lấy tên ngôn ngữ.
  String _languageName(String? code) {
    switch ((code ?? '').trim().toUpperCase()) {
      case 'AUTO':
        return strings.autoDetect;
      case 'JA':
        return '日本語';
      case 'EN':
        return strings.english;
      case 'VI':
        return strings.vietnamese;
      default:
        return _hasText(code) ? code!.trim() : strings.unknownLanguage;
    }
  }

  @override
  void dispose() {
    _originalController.dispose();
    super.dispose();
  }

  // Xóa kết quả cũ.
  void _clearTranslation() {
    _translation = '';
    _originalRomaji = '';
    _translatedRomaji = '';
    _detectedSourceLang = null;
    _error = '';
  }

  // Chọn ngôn ngữ.
  void _onLanguageChanged({required String value, required bool isSource}) {
    if (_isLoading) return;

    setState(() {
      if (isSource) {
        _sourceLang = value;
      } else {
        _targetLang = value;
      }

      _clearTranslation();
    });

    // Tự động dịch lại khi đổi ngôn ngữ đích
    if (!isSource && _originalController.text.trim().isNotEmpty) {
      _translate();
    }
  }

  // Gọi API dịch.
  Future<void> _translate({
    String? text,
    String? sourceLang,
    String? targetLang,
  }) async {
    final inputText = (text ?? _originalController.text).trim();

    final source = sourceLang ?? _sourceLang;
    final target = targetLang ?? _targetLang;

    if (!_hasText(inputText)) {
      setState(() {
        _clearTranslation();
        _error = strings.enterTextError;
      });
      return;
    }

    if (source == target) {
      setState(() {
        _error = strings.sameLanguageError;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _clearTranslation();
    });

    try {
      // 1. Dịch bằng DeepL.
      final result = await TranslationService.translate(
        text: inputText,
        sourceLang: source,
        targetLang: target,
      );

      final rawDetected = result['sourceLang']?.toString().trim();

      final String? detectedSource = _hasText(rawDetected)
          ? rawDetected!.toUpperCase()
          : (source == 'AUTO' ? null : source);

      final translatedText = result['translation']?.toString() ?? '';

      if (!_hasText(translatedText)) {
        throw Exception(strings.translationResultError);
      }

      if (!mounted) return;

      // 2. Cập nhật kết quả dịch.
      setState(() {
        _sourceLang = source;
        _targetLang = target;
        _detectedSourceLang = detectedSource;
        _translation = translatedText;
        _isLoading = false;
      });

      // 3. Chuyển văn bản gốc sang Romaji nếu là tiếng Nhật.
      if (detectedSource == 'JA') {
        try {
          final romaji = await TranslationService.getRomaji(inputText);

          if (!mounted) return;

          setState(() {
            _originalRomaji = romaji;
          });
        } catch (_) {
          // Lỗi Romaji không ảnh hưởng kết quả dịch.
        }
      }

      // 4. Chuyển bản dịch sang Romaji nếu ngôn ngữ đích là Nhật.
      if (target == 'JA') {
        try {
          final romaji = await TranslationService.getRomaji(translatedText);

          if (!mounted) return;

          setState(() {
            _translatedRomaji = romaji;
          });
        } catch (_) {
          // Lỗi Romaji không ảnh hưởng kết quả dịch.
        }
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _error = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  // Đổi chiều dịch.
  void _swapLanguages() {
    if (_isLoading) return;

    // Trường hợp đã dịch:
    // Lấy bản dịch làm văn bản gốc rồi dịch lại theo chiều ngược.
    if (_translation.trim().isNotEmpty) {
      final translatedText = _translation;
      final oldSource = _detectedSourceLang ?? _sourceLang;
      final oldTarget = _targetLang;

      if (oldSource == 'AUTO' || oldSource == oldTarget) {
        return;
      }

      setState(() {
        _originalController.text = translatedText;

        _sourceLang = oldTarget;
        _targetLang = oldSource;

        _translation = '';
        _originalRomaji = '';
        _translatedRomaji = '';
        _detectedSourceLang = null;
        _error = '';
      });

      if (_originalController.text.trim().isNotEmpty) {
        _translate();
      }
      return;
    }

    // Trường hợp chưa dịch:
    // Giữ nguyên nội dung đang nhập, chỉ đổi ngôn ngữ.
    final oldSource = _sourceLang;
    final oldTarget = _targetLang;

    // AUTO không thể làm ngôn ngữ đích.
    // Nếu nguồn đang là AUTO, chọn ngôn ngữ đích hiện tại làm nguồn
    // và chọn một ngôn ngữ khác làm đích.
    String newSource;
    String newTarget;

    if (oldSource == 'AUTO') {
      newSource = oldTarget;

      if (oldTarget != 'JA') {
        newTarget = 'JA';
      } else {
        newTarget = 'EN';
      }
    } else {
      newSource = oldTarget;
      newTarget = oldSource;
    }

    setState(() {
      _sourceLang = newSource;
      _targetLang = newTarget;

      // Không xóa nội dung đang gõ.
      _translation = '';
      _originalRomaji = '';
      _translatedRomaji = '';
      _detectedSourceLang = null;
      _error = '';
    });
  }

  // Sao chép văn bản.
  Future<void> _copyText(String text) async {
    if (!_hasText(text)) return;

    await Clipboard.setData(ClipboardData(text: text));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(strings.copiedText),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // Widget chọn ngôn ngữ.
  Widget _buildLanguageSelector({
    required String value,
    required bool isSource,
  }) {
    return TranslationLanguageSelector(
      value: value,
      isSource: isSource,
      isLoading: _isLoading,
      onChanged: (newValue) {
        _onLanguageChanged(value: newValue, isSource: isSource);
      },
    );
  }

  // Panel văn bản gốc.

  Widget _buildOriginalPanel() {
    final detected = (_detectedSourceLang ?? '').trim();
    final hasDetectedLanguage = detected.isNotEmpty;

    final actualLanguage = hasDetectedLanguage
        ? _languageName(detected)
        : _languageName(_sourceLang);

    return TranslationTextPanel(
      title: strings.originalText,
      languageSelector: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLanguageSelector(value: _sourceLang, isSource: true),
          if (hasDetectedLanguage && _sourceLang == 'AUTO')
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                '${strings.detectedLanguage} $actualLanguage',
                style: const TextStyle(color: Color(0xFF35A995), fontSize: 12),
              ),
            ),
        ],
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _originalController,
            minLines: 1,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            decoration: InputDecoration(
              hintText: strings.enterTextToTranslate,
              border: InputBorder.none,
            ),
          ),

          if (_originalRomaji.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              _originalRomaji,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ],
      ),
      footer: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: _isLoading ? null : () => _translate(),
          icon: const Icon(Icons.translate_rounded),
          label: Text(strings.translateText),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF79C6B6),
            foregroundColor: const Color(0xFF263B3A),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      onCopy: () => _copyText(_originalController.text),
    );
  }

  // Panel bản dịch.

  Widget _buildTranslationPanel() {
    return TranslationTextPanel(
      title: strings.translatedText,
      languageSelector: _buildLanguageSelector(
        value: _targetLang,
        isSource: false,
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_hasText(_translation))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                strings.translationPlaceholder,
                style: const TextStyle(color: Colors.grey),
              ),
            )
          else
            SelectableText(
              _translation,
              style: const TextStyle(fontSize: 16, height: 1.7),
            ),

          if (_hasText(_translatedRomaji)) ...[
            const Divider(height: 24),
            const Text(
              'Romaji',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 6),
            SelectableText(
              _translatedRomaji,
              style: const TextStyle(color: Color(0xFF35A995), height: 1.6),
            ),
          ],
        ],
      ),
      onCopy: () => _copyText(_translation),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 760;

        return SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 12 : 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.translationPageTitle,
                    style: TextStyle(
                      fontSize: isMobile ? 22 : 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    strings.translationPageDescription,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 24),

                  if (isMobile) ...[
                    _buildOriginalPanel(),

                    const SizedBox(height: 12),

                    Center(
                      child: Tooltip(
                        message: strings.changeLanguage,
                        child: Material(
                          color: const Color(0xFF79C6B6),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: _isLoading ? null : _swapLanguages,
                            child: const SizedBox(
                              width: 44,
                              height: 44,
                              child: Icon(
                                Icons.swap_vert_rounded,
                                color: Color(0xFF263B3A),
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    _buildTranslationPanel(),
                  ] else ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: _buildOriginalPanel()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Tooltip(
                            message: strings.changeLanguage,
                            child: Material(
                              color: const Color(0xFF79C6B6),
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: _isLoading ? null : _swapLanguages,
                                child: const SizedBox(
                                  width: 44,
                                  height: 44,
                                  child: Icon(
                                    Icons.swap_horiz_rounded,
                                    color: Color(0xFF263B3A),
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(child: _buildTranslationPanel()),
                      ],
                    ),
                  ],

                  const SizedBox(height: 16),

                  if (_hasText(_error))
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _error,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),

                  if (_isLoading)
                    const SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),

                  if (_isLoading) Center(child: Text(strings.translating)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
