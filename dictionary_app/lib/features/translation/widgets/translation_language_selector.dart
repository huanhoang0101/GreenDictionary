
import 'package:flutter/material.dart';

class TranslationLanguageSelector extends StatelessWidget {
  final String value;
  final bool isSource;
  final bool isLoading;
  final ValueChanged<String> onChanged;

  const TranslationLanguageSelector({
    super.key,
    required this.value,
    required this.isSource,
    required this.isLoading,
    required this.onChanged,
  });

  static const Map<String, String> languages = {
    'AUTO': 'Tự động nhận diện',
    'JA': '日本語',
    'EN': 'English',
    'VI': 'Tiếng Việt',
  };

  @override
  Widget build(BuildContext context) {
    final options = isSource
        ? ['AUTO', 'JA', 'EN', 'VI']
        : ['JA', 'EN', 'VI'];

    final selectedValue =
        options.contains(value) ? value : options.first;

    return DropdownButton<String>(
      value: selectedValue,
      underline: const SizedBox(),
      isExpanded: true,
      items: options.map((code) {
        return DropdownMenuItem<String>(
          value: code,
          child: Text(
            languages[code] ?? code,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      onChanged: isLoading
          ? null
          : (newValue) {
              if (newValue == null) return;
              onChanged(newValue);
            },
    );
  }
}
