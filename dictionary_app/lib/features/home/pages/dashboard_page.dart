import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../authentication/services/auth_service.dart';
import '../../profile/services/profile_service.dart';
import '../../profile/pages/profile_page.dart';
import '../../vocabulary/services/saved_vocabulary_service.dart';
import '../../vocabulary/services/study_activity_service.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

class DashboardPage extends StatefulWidget {
  final ValueChanged<int>? onNavigate;
  final ValueChanged<int>? onNavigateFresh;

  const DashboardPage({super.key, this.onNavigate, this.onNavigateFresh});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Map<String, dynamic>? _profile;

  bool _isLoading = true;
  int _savedItemCount = 0;
  int _studyStreak = 0;

  StreamSubscription<AuthState>? _authSubscription;

  @override
  void initState() {
    super.initState();

    _loadDashboard();

    // Tự cập nhật Dashboard khi đăng nhập hoặc đăng xuất.
    _authSubscription = AuthService.authStateChanges.listen((_) {
      _loadDashboard();
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadDashboard() async {
    final user = AuthService.currentUser;

    if (user == null) {
      if (!mounted) return;

      setState(() {
        _profile = null;
        _savedItemCount = 0;
        _studyStreak = 0;
        _isLoading = false;
      });

      return;
    }

    if (mounted) {
      setState(() {
        _isLoading = true;
      });
    }

    try {
      final results = await Future.wait([
        ProfileService.getProfile(),
        SavedVocabularyService.getAllSavedItems(),
        StudyActivityService.getCurrentStreak(),
      ]);

      if (!mounted) return;

      setState(() {
        _profile = results[0] as Map<String, dynamic>?;
        _savedItemCount = (results[1] as List<Map<String, dynamic>>).length;
        _studyStreak = results[2] as int;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _savedItemCount = 0;
        _studyStreak = 0;
        _isLoading = false;
      });
    }
  }

  void _showComingSoon(String feature, AppStrings strings) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$feature${strings.comingSoon}')));
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;

    final profileName = _profile?['full_name']?.toString().trim();

    final name = profileName != null && profileName.isNotEmpty
        ? profileName
        : user?.email ?? 'Bạn';

    final avatarUrl = _profile?['avatar_url']?.toString();

    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return Scaffold(
          backgroundColor: const Color(0xFFF7F9FA),
          body: SafeArea(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.sizeOf(context).width < 600
                          ? 14
                          : 24,
                      vertical: MediaQuery.sizeOf(context).width < 600
                          ? 18
                          : 24,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(name, avatarUrl, strings),
                            const SizedBox(height: 32),
                            Text(
                              strings.learningOverview,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF263238),
                              ),
                            ),
                            const SizedBox(height: 16),

                            LayoutBuilder(
                              builder: (context, constraints) {
                                final columns = constraints.maxWidth >= 700
                                    ? 3
                                    : 1;

                                return GridView.count(
                                  crossAxisCount: columns,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: columns == 3 ? 1.8 : 3.2,
                                  children: [
                                    Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          if (AuthService.currentUser == null) {
                                            _showComingSoon(
                                              strings.loginToManageSavedWords,
                                              strings,
                                            );
                                            return;
                                          }

                                          widget.onNavigateFresh?.call(1);
                                        },
                                        mouseCursor: SystemMouseCursors.click,
                                        hoverColor: const Color(0xFFE8F7F3),
                                        borderRadius: BorderRadius.circular(16),
                                        child: _StatCard(
                                          icon: Icons.bookmark_outline,
                                          title: strings.savedVocabulary,
                                          value: user == null
                                              ? '—'
                                              : '$_savedItemCount',
                                          subtitle: user == null
                                              ? strings.loginToView
                                              : strings.vocabularyUnit,
                                          color: const Color(0xFF35A995),
                                        ),
                                      ),
                                    ),

                                    _StatCard(
                                      icon:
                                          Icons.local_fire_department_outlined,
                                      title: strings.studyStreak,
                                      value: user == null
                                          ? '—'
                                          : '$_studyStreak',
                                      subtitle: strings.consecutiveDays,
                                      color: const Color(0xFFFFA726),
                                    ),

                                    _StatCard(
                                      icon: Icons.flag_outlined,
                                      title: strings.jlptProgress,
                                      value: '—',
                                      subtitle: strings.completed,
                                      color: const Color(0xFF5C6BC0),
                                    ),
                                  ],
                                );
                              },
                            ),

                            const SizedBox(height: 36),

                            Text(
                              strings.learningTools,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF263238),
                              ),
                            ),
                            const SizedBox(height: 16),

                            LayoutBuilder(
                              builder: (context, constraints) {
                                final columns = constraints.maxWidth >= 700
                                    ? 4
                                    : 2;

                                return GridView.count(
                                  crossAxisCount: columns,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1.2,
                                  children: [
                                    _FeatureCard(
                                      icon: Icons.menu_book_rounded,
                                      title: strings.dictionaryFeature,
                                      onTap: () => _showComingSoon(
                                        strings.dictionary,
                                        strings,
                                      ),
                                    ),
                                    _FeatureCard(
                                      icon: Icons.translate_rounded,
                                      title: strings.kanji,
                                      onTap: () => _showComingSoon(
                                        strings.kanji,
                                        strings,
                                      ),
                                    ),
                                    _FeatureCard(
                                      icon: Icons.edit_note_rounded,
                                      title: strings.grammar,
                                      onTap: () => widget.onNavigate?.call(2),
                                    ),
                                    _FeatureCard(
                                      icon: Icons.style_outlined,
                                      title: strings.flashcardFeature,
                                      onTap: () => _showComingSoon(
                                        strings.flashcardFeature,
                                        strings,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),

                            const SizedBox(height: 36),

                            Card(
                              elevation: 0,
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(16),
                                leading: const CircleAvatar(
                                  backgroundColor: Color(0xFFE0F2EF),
                                  child: Icon(
                                    Icons.person_outline,
                                    color: Color(0xFF35A995),
                                  ),
                                ),
                                title: Text(
                                  strings.accountInformation,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  strings.manageAccountDescription,
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const ProfilePage(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(String name, String? avatarUrl, AppStrings strings) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.dashboard,
                style: TextStyle(
                  fontSize: MediaQuery.sizeOf(context).width < 600 ? 24 : 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263238),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${strings.helloUser} $name!',
                style: const TextStyle(fontSize: 15, color: Color(0xFF607D8B)),
              ),
            ],
          ),
        ),
        CircleAvatar(
          radius: 26,
          backgroundColor: const Color(0xFFE0F2EF),
          backgroundImage: avatarUrl != null && avatarUrl.isNotEmpty
              ? NetworkImage(avatarUrl)
              : null,
          child: avatarUrl == null || avatarUrl.isEmpty
              ? const Icon(Icons.person, color: Color(0xFF35A995))
              : null,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(MediaQuery.sizeOf(context).width < 600 ? 14 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF263238),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263238),
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34, color: const Color(0xFF35A995)),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF263238),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
