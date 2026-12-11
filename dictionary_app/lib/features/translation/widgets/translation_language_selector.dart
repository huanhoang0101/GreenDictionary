import 'package:flutter/material.dart';

import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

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

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(appLanguage.value);

    final Map<String, String> languages = {
      'AUTO': strings.autoDetect,
      'JA': '日本語',
      'EN': strings.english,
      'VI': strings.vietnamese,
    };

    final options = isSource ? ['AUTO', 'JA', 'EN', 'VI'] : ['JA', 'EN', 'VI'];

    final selectedValue = options.contains(value) ? value : options.first;

    return DropdownButton<String>(
      value: selectedValue,
      underline: const SizedBox(),
      isExpanded: true,
      items: options.map((code) {
        return DropdownMenuItem<String>(
          value: code,
          child: Text(languages[code] ?? code, overflow: TextOverflow.ellipsis),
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
