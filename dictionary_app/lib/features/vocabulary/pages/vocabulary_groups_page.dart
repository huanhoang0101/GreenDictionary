
import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';

import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';
import '../services/vocabulary_group_service.dart';
import '../services/saved_vocabulary_service.dart';
import 'vocabulary_words_page.dart';

class VocabularyGroupsPage extends StatefulWidget {
  const VocabularyGroupsPage({super.key});

  @override
  State<VocabularyGroupsPage> createState() => _VocabularyGroupsPageState();
}

class _VocabularyGroupsPageState extends State<VocabularyGroupsPage> {
  static const Color primaryColor = Color(0xFF35A995);
  static const Color backgroundColor = Color(0xFFF7F9FA);

  List<Map<String, dynamic>> groups = [];
  int savedWordCount = 0;
  bool isLoading = true;
  StreamSubscription<AuthState>? _authSubscription;
  int _loadRequestId = 0;

  @override
  void initState() {
    super.initState();

    loadData();

    _authSubscription =
        Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      final event = data.event;

      if (event == AuthChangeEvent.signedIn ||
          event == AuthChangeEvent.signedOut ||
          event == AuthChangeEvent.tokenRefreshed) {
        if (!mounted) return;

        _loadRequestId++;

        if (event == AuthChangeEvent.signedOut) {
          setState(() {
            groups = [];
            savedWordCount = 0;
            isLoading = false;
          });
        } else {
          setState(() {
            groups = [];
            savedWordCount = 0;
            isLoading = true;
          });

          loadData();
        }
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> loadData() async {
    final requestId = ++_loadRequestId;

    try {
      final results = await Future.wait([
        VocabularyGroupService.getGroups(),
        SavedVocabularyService.getAllSavedItems(),
      ]);

      if (!mounted || requestId != _loadRequestId) return;

      setState(() {
        groups = results[0];
        savedWordCount = results[1].length;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted || requestId != _loadRequestId) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  int getGroupItemCount(Map<String, dynamic> group) {
    final relations =
        group['vocabulary_group_words'] as List<dynamic>? ?? [];

    if (relations.isEmpty) return 0;

    final count = relations.first['count'];

    return count is int ? count : int.tryParse('$count') ?? 0;
  }

  String formatDate(dynamic value) {
    if (value == null) return '--/--/----';

    final date = DateTime.tryParse(value.toString());

    if (date == null) return '--/--/----';

    final localDate = date.toLocal();

    final day = localDate.day.toString().padLeft(2, '0');
    final month = localDate.month.toString().padLeft(2, '0');
    final year = localDate.year.toString();

    return '$day/$month/$year';
  }

  Future<void> showCreateGroupDialog(AppStrings strings) async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(strings.createVocabularyGroup),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: strings.groupName,
                  hintText: strings.groupNameHint,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  labelText: strings.groupDescription,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () async {
                final name = nameController.text.trim();

                if (name.isEmpty) {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(content: Text(strings.enterGroupName)),
                  );
                  return;
                }

                try {
                  await VocabularyGroupService.createGroup(
                    name: name,
                    description: descriptionController.text,
                  );

                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext, true);
                  }
                } catch (error) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      SnackBar(content: Text(error.toString())),
                    );
                  }
                }
              },
              child: Text(strings.create),
            ),
          ],
        );
      },
    );

    nameController.dispose();
    descriptionController.dispose();

    if (result == true) {
      await loadData();
    }
  }

  Future<void> showRenameGroupDialog(
    String groupId,
    String currentName,
    AppStrings strings,
  ) async {
    final nameController = TextEditingController(text: currentName);

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(strings.renameGroup),
          content: TextField(
            controller: nameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: strings.newGroupName,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(strings.cancel),
            ),
            FilledButton(
              onPressed: () async {
                final newName = nameController.text.trim();

                if (newName.isEmpty) {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(content: Text(strings.groupNameRequired)),
                  );
                  return;
                }

                try {
                  await VocabularyGroupService.renameGroup(
                    groupId: groupId,
                    newName: newName,
                  );

                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext, true);
                  }
                } catch (error) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      SnackBar(content: Text(error.toString())),
                    );
                  }
                }
              },
              child: Text(strings.save),
            ),
          ],
        );
      },
    );

    nameController.dispose();

    if (result == true) {
      await loadData();
    }
  }

  Future<void> deleteGroup(
    String groupId,
    String groupName,
    AppStrings strings,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.deleteGroupQuestion),
        content: Text(
          '${strings.confirmDeleteGroup} "$groupName"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await VocabularyGroupService.deleteGroup(groupId);
      await loadData();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  Widget buildGroupCard(
    Map<String, dynamic> group,
    AppStrings strings,
  ) {
    final groupId = group['id'].toString();
    final groupName =
        group['name']?.toString() ?? strings.groupNotNamed;
    final itemCount = getGroupItemCount(group);

    final updatedAt = group['updated_at'] ?? group['created_at'];
    final dateText = formatDate(updatedAt);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE8EEEE)),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VocabularyWordsPage(
                groupId: groupId,
                title: groupName,
              ),
            ),
          ).then((_) => loadData());
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2EE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.folder_rounded,
                      color: primaryColor,
                      size: 21,
                    ),
                  ),
                  const Spacer(),
                  PopupMenuButton<String>(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    iconSize: 21,
                    tooltip: strings.options,
                    onSelected: (value) {
                      if (value == 'rename') {
                        showRenameGroupDialog(
                          groupId,
                          groupName,
                          strings,
                        );
                      } else if (value == 'delete') {
                        deleteGroup(
                          groupId,
                          groupName,
                          strings,
                        );
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'rename',
                        child: Row(
                          children: [
                            const Icon(Icons.edit_outlined, size: 18),
                            const SizedBox(width: 8),
                            Text(strings.rename),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            const Icon(
                              Icons.delete_outline,
                              size: 18,
                              color: Colors.red,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              strings.delete,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                groupName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF263238),
                ),
              ),
              const Spacer(),
              const Divider(
                height: 14,
                thickness: 1,
                color: Color(0xFFEEF1F1),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '$itemCount ${strings.itemCount}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF526565),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      dateText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF899696),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return Scaffold(
          backgroundColor: backgroundColor,
          appBar: AppBar(
            title: Text(strings.savedData),
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            actions: [
              IconButton(
                onPressed: loadData,
                icon: const Icon(Icons.refresh),
                tooltip: strings.refresh,
              ),
            ],
          ),
          body: isLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: loadData,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFE0F2EE),
                            child: Icon(
                              Icons.bookmark,
                              color: primaryColor,
                            ),
                          ),
                          title: Text(
                            strings.allSavedItems,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '$savedWordCount ${strings.saveCount}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    VocabularyWordsPage(
                                  title: strings.allSavedItems,
                                ),
                              ),
                            ).then((_) => loadData());
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            strings.myGroups,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () =>
                                showCreateGroupDialog(strings),
                            icon: const Icon(Icons.add),
                            label: Text(strings.createGroup),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (groups.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 32),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.folder_open,
                                size: 48,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 12),
                              Text(strings.noVocabularyGroups),
                              Text(
                                strings.createFirstGroup,
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: groups.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 16,
                            mainAxisExtent: 150,
                          ),
                          itemBuilder: (context, index) {
                            return buildGroupCard(
                              groups[index],
                              strings,
                            );
                          },
                        ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
