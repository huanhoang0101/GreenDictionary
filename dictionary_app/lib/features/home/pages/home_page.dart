import 'package:flutter/material.dart';

import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

import '../../dictionary/widgets/search_section.dart';
import '../../vocabulary/widgets/vocabulary_section.dart';
import '../../../shared/widgets/feature_section.dart';
import '../../../shared/widgets/footer.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 32),

              // Thanh tìm kiếm
              const SearchSection(),

              const SizedBox(height: 24),

              // Từ vựng
              VocabularySection(strings: strings),

              const SizedBox(height: 40),

              // Các tính năng
              const FeatureSection(),

              const SizedBox(height: 48),

              // Footer
              Footer(strings: strings),
            ],
          ),
        );
      },
    );
  }
}