
import 'package:flutter/material.dart';

import '../../../shared/widgets/header.dart';
import '../../translation/pages/translation_page.dart';
import '../../vocabulary/pages/vocabulary_groups_page.dart';
import '../../grammar/pages/grammar_page.dart';
import 'home_page.dart';
import 'dashboard_page.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    6,
    (_) => GlobalKey<NavigatorState>(),
  );

  Widget _buildTabNavigator(int index, Widget page) {
    return Navigator(
      key: _navigatorKeys[index],
      onGenerateRoute: (settings) {
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => page,
        );
      },
    );
  }

  List<Widget> get _pages => [
        _buildTabNavigator(0, const HomePage()),
        _buildTabNavigator(1, const VocabularyGroupsPage()),
        _buildTabNavigator(2, const GrammarPage()),
        _buildTabNavigator(3, const TranslationPage()),
        _buildTabNavigator(
          4,
          PlaceholderPage(
            title: AppStrings(appLanguage.value).mockExam,
            description: AppStrings(appLanguage.value).comingSoon,
            icon: Icons.assignment_outlined,
          ),
        ),
        _buildTabNavigator(
          5,
          DashboardPage(
            onNavigate: _selectPage,
            onNavigateFresh: _resetTabAndSelect,
          ),
        ),
      ];

  void _selectPage(int index) {
    if (index < 0 || index >= _navigatorKeys.length) return;

    if (index == _selectedIndex) {
      _resetTabAndSelect(index);
      return;
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  void _resetTabAndSelect(int index) {
    if (index < 0 || index >= _navigatorKeys.length) return;

    setState(() {
      _navigatorKeys[index] = GlobalKey<NavigatorState>();
      _selectedIndex = index;
    });
  }

  Widget _buildMobileNavigation(AppStrings strings) {
    // Dashboard không nằm trong 5 mục điều hướng chính.
    final navigationIndex = _selectedIndex < 5 ? _selectedIndex : 0;

    return NavigationBar(
      selectedIndex: navigationIndex,
      onDestinationSelected: _selectPage,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFF35A995).withValues(alpha: 0.15),
      elevation: 3,
      height: 68,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.search),
          selectedIcon: const Icon(Icons.search, color: Color(0xFF35A995)),
          label: strings.searchWords,
        ),
        NavigationDestination(
          icon: const Icon(Icons.bookmark_outline),
          selectedIcon: const Icon(
            Icons.bookmark,
            color: Color(0xFF35A995),
          ),
          label: strings.savedWords,
        ),
        NavigationDestination(
          icon: const Icon(Icons.book_outlined),
          selectedIcon: const Icon(
            Icons.book,
            color: Color(0xFF35A995),
          ),
          label: strings.grammar,
        ),
        NavigationDestination(
          icon: const Icon(Icons.translate),
          selectedIcon: const Icon(
            Icons.translate,
            color: Color(0xFF35A995),
          ),
          label: strings.translate,
        ),
        NavigationDestination(
          icon: const Icon(Icons.assignment_outlined),
          selectedIcon: const Icon(
            Icons.assignment,
            color: Color(0xFF35A995),
          ),
          label: strings.mockExam,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, _) {
        final strings = AppStrings(language);

        return LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 750;

            return Scaffold(
              backgroundColor: const Color(0xFFF7FAF9),
              body: Column(
                children: [
                  Header(
                    selectedIndex: _selectedIndex,
                    onMenuSelected: _selectPage,
                  ),
                  Expanded(
                    child: IndexedStack(
                      index: _selectedIndex,
                      children: _pages,
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: isMobile
                  ? _buildMobileNavigation(strings)
                  : null,
            );
          },
        );
      },
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const PlaceholderPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: const Color(0xFF35A995),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
