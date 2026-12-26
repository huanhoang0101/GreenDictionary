
class LanguageOption {
  final String code;
  final String name;

  const LanguageOption({
    required this.code,
    required this.name,
  });
}

class LanguageConfig {
  static const List<LanguageOption> languages = [
    LanguageOption(code: 'vi', name: 'Tiếng Việt'),
    LanguageOption(code: 'ja', name: '日本語'),
    LanguageOption(code: 'en', name: 'English'),
    LanguageOption(code: 'ko', name: '한국어'),
    LanguageOption(code: 'zh-CN', name: '简体中文'),
    LanguageOption(code: 'fr', name: 'Français'),
    LanguageOption(code: 'th', name: 'ภาษาไทย'),
    LanguageOption(code: 'my', name: 'မြန်မာဘာသာ'),
    LanguageOption(code: 'bn', name: 'বাংলা'),
    LanguageOption(code: 'si', name: 'සිංහල'),
    LanguageOption(code: 'mn', name: 'Монгол хэл'),
  ];
}
