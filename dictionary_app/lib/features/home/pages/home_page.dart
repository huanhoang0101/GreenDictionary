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

        return LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 600;

            return SingleChildScrollView(
              padding: EdgeInsets.only(
                top: isMobile ? 20 : 36,
                bottom: isMobile ? 28 : 48,
              ),

              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 600;

                  return Column(
                    children: [
                      SizedBox(height: isMobile ? 20 : 32),
                      const SearchSection(),
                      SizedBox(height: isMobile ? 20 : 24),
                      VocabularySection(strings: strings),
                      SizedBox(height: isMobile ? 28 : 40),
                      const FeatureSection(),
                      SizedBox(height: isMobile ? 32 : 48),
                      Footer(strings: strings),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
