import 'package:flutter/material.dart';

import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

class TranslationTextPanel extends StatelessWidget {
  final String title;
  final Widget languageSelector;
  final Widget content;
  final VoidCallback onCopy;
  final Widget? footer;

  const TranslationTextPanel({
    super.key,
    required this.title,
    required this.languageSelector,
    required this.content,
    required this.onCopy,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(appLanguage.value);
    return Container(
      height: 350,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: languageSelector),
              IconButton(
                tooltip: strings.copy,
                onPressed: onCopy,
                icon: const Icon(Icons.copy_rounded),
              ),
            ],
          ),

          const Divider(height: 20),

          Expanded(
            child: Scrollbar(
              thumbVisibility: true,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(right: 8),
                child: content,
              ),
            ),
          ),

          if (footer != null) ...[const SizedBox(height: 12), footer!],
        ],
      ),
    );
  }
}
