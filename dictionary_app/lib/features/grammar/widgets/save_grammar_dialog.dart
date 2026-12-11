
import 'package:flutter/material.dart';

import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';
import '../../vocabulary/services/vocabulary_group_service.dart';
import '../../vocabulary/services/saved_vocabulary_service.dart';

class SaveGrammarDialog extends StatefulWidget {
  final Map<String, dynamic> grammar;

  const SaveGrammarDialog({
    super.key,
    required this.grammar,
  });

  static Future<bool?> show(
    BuildContext context, {
    required Map<String, dynamic> grammar,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => SaveGrammarDialog(grammar: grammar),
    );
  }

  @override
  State<SaveGrammarDialog> createState() => _SaveGrammarDialogState();
}

class _SaveGrammarDialogState extends State<SaveGrammarDialog> {
  List<Map<String, dynamic>> groups = [];

  final Set<String> selectedGroupIds = {};
  final Set<String> initialGroupIds = {};

  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    loadGroups();
  }

  Future<void> loadGroups() async {
    try {
      if (widget.grammar['id'] == null) {
        throw Exception('Grammar ID not found.');
      }

      final results = await Future.wait([
        VocabularyGroupService.getGroups(),
        SavedVocabularyService.getSavedGroupIdsForItem(
          itemId: widget.grammar['id'],
          itemType: 'openjlpt',
        ),
      ]);

      if (!mounted) return;

      setState(() {
        groups = results[0] as List<Map<String, dynamic>>;

        final savedIds = results[1] as List<String>;
        selectedGroupIds.addAll(savedIds);
        initialGroupIds.addAll(savedIds);

        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      final strings = AppStrings(appLanguage.value);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${strings.grammarSaveError}: $error'),
        ),
      );
    }
  }

  Future<void> createNewGroup(AppStrings strings) async {
    final controller = TextEditingController();

    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.createNewGroup),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            labelText: strings.groupName,
            hintText: strings.groupNameHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () {
              final value = controller.text.trim();

              if (value.isEmpty) return;

              Navigator.pop(dialogContext, value);
            },
            child: Text(strings.create),
          ),
        ],
      ),
    );

    controller.dispose();

    if (name == null || name.isEmpty) return;

    try {
      final newGroup =
          await VocabularyGroupService.createGroup(name: name);

      if (!mounted) return;

      final newGroupId = newGroup['id'].toString();

      setState(() {
        groups.insert(0, newGroup);
        selectedGroupIds.add(newGroupId);
      });
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  bool get hasAddedGroups =>
      selectedGroupIds.difference(initialGroupIds).isNotEmpty;

  bool get hasRemovedGroups =>
      initialGroupIds.difference(selectedGroupIds).isNotEmpty;

  bool get hasChanges => hasAddedGroups || hasRemovedGroups;

  String actionLabel(AppStrings strings) {
    if (!hasChanges) return strings.close;

    if (hasRemovedGroups && !hasAddedGroups) {
      return strings.removeFromGroups;
    }

    if (hasAddedGroups && hasRemovedGroups) {
      return strings.saveChanges;
    }

    return strings.save;
  }

  String grammarTitle(AppStrings strings) {
  return widget.grammar['pattern']?.toString() ??
      strings.grammarTitle;
}

  Future<void> saveGrammar(AppStrings strings) async {
    if (!hasChanges) {
      Navigator.pop(context, false);
      return;
    }

    setState(() {
      isSaving = true;
    });

    final messenger = ScaffoldMessenger.of(context);

    try {
      await SavedVocabularyService.updateItemGroups(
        item: widget.grammar,
        itemType: 'openjlpt',
        groupIds: selectedGroupIds.toList(),
      );

      if (!mounted) return;

      String message;

      if (hasAddedGroups && hasRemovedGroups) {
        message = strings.groupsUpdated;
      } else if (hasRemovedGroups) {
        message = strings.grammarRemovedFromGroups;
      } else {
        message = strings.grammarSavedToGroups;
      }

      Navigator.pop(context, true);

      messenger.showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isSaving = false;
      });

      messenger.showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return AlertDialog(
          title: Text(strings.manageSavedGroups),
          content: SizedBox(
            width: 360,
            child: isLoading
                ? const SizedBox(
                    height: 100,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        grammarTitle(strings),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'JLPT ${widget.grammar['level'] ?? ''}',
                        style: const TextStyle(
                          color: Color(0xFF35A995),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        strings.selectGroupsToSaveGrammar,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (groups.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          child: Text(strings.noGroupsYet),
                        )
                      else
                        Flexible(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: groups.map((group) {
                                final id = group['id'].toString();

                                return CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(group['name'] ?? ''),
                                  value: selectedGroupIds.contains(id),
                                  activeColor: const Color(0xFF35A995),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  onChanged: isSaving
                                      ? null
                                      : (checked) {
                                          setState(() {
                                            if (checked == true) {
                                              selectedGroupIds.add(id);
                                            } else {
                                              selectedGroupIds.remove(id);
                                            }
                                          });
                                        },
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: isSaving
                            ? null
                            : () => createNewGroup(strings),
                        icon: const Icon(
                          Icons.create_new_folder_outlined,
                        ),
                        label: Text(strings.createNewGroup),
                      ),
                    ],
                  ),
          ),
          actions: [
            TextButton(
              onPressed: isSaving
                  ? null
                  : () => Navigator.pop(context, false),
              child: Text(strings.close),
            ),
            FilledButton(
              onPressed: isLoading || isSaving
                  ? null
                  : () => saveGrammar(strings),
              child: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : Text(actionLabel(strings)),
            ),
          ],
        );
      },
    );
  }
}
