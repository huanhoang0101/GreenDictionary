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

  // Chọn tab.
  // Nếu nhấn lại tab đang chọn thì reset tab đó.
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

  // Reset Navigator của tab rồi chuyển sang tab đó.
  // Tab khác vẫn giữ nguyên trạng thái.
  void _resetTabAndSelect(int index) {
    if (index < 0 || index >= _navigatorKeys.length) return;

    setState(() {
      _navigatorKeys[index] = GlobalKey<NavigatorState>();
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, _) {
        final strings = AppStrings(language);
        return Scaffold(
          body: Column(
            children: [
              Header(
                selectedIndex: _selectedIndex,
                onMenuSelected: _selectPage,
              ),
              Expanded(
                child: IndexedStack(index: _selectedIndex, children: _pages),
              ),
            ],
          ),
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: const Color(0xFF35A995)),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(description),
        ],
      ),
    );
  }
}
