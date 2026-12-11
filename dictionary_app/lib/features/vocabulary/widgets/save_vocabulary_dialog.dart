
import 'package:flutter/material.dart';

import '../services/vocabulary_group_service.dart';
import '../services/saved_vocabulary_service.dart';
import '../../../core/localization/app_language.dart';
import '../../../core/localization/app_strings.dart';

class SaveVocabularyDialog extends StatefulWidget {
  final Map<String, dynamic> word;

  const SaveVocabularyDialog({
    super.key,
    required this.word,
  });

  static Future<bool?> show(
    BuildContext context, {
    required Map<String, dynamic> word,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => SaveVocabularyDialog(word: word),
    );
  }

  @override
  State<SaveVocabularyDialog> createState() =>
      _SaveVocabularyDialogState();
}

class _SaveVocabularyDialogState
    extends State<SaveVocabularyDialog> {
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
      final groupsResult =
          await VocabularyGroupService.getGroups();

      final savedGroupIds =
          await SavedVocabularyService.getSavedGroupIds(
        wordId: widget.word['id'],
      );

      if (!mounted) return;

      setState(() {
        groups = groupsResult;
        selectedGroupIds.addAll(savedGroupIds);
        initialGroupIds.addAll(savedGroupIds);
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  Future<void> createNewGroup() async {
    final controller = TextEditingController();

    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return ValueListenableBuilder<AppLanguage>(
          valueListenable: appLanguage,
          builder: (context, language, child) {
            final strings = AppStrings(language);

            return AlertDialog(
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
                  onPressed: () =>
                      Navigator.pop(dialogContext),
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
            );
          },
        );
      },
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

  Future<void> saveWord() async {
    if (!hasChanges) {
      Navigator.pop(context, false);
      return;
    }

    setState(() {
      isSaving = true;
    });

    final messenger = ScaffoldMessenger.of(context);

    try {
      await SavedVocabularyService.updateWordGroups(
        word: widget.word,
        groupIds: selectedGroupIds.toList(),
      );

      if (!mounted) return;

      final strings = AppStrings(appLanguage.value);

      String message;

      if (hasAddedGroups && hasRemovedGroups) {
        message = strings.vocabularyGroupsUpdated;
      } else if (hasRemovedGroups) {
        message = strings.vocabularyRemovedFromGroups;
      } else {
        message = strings.vocabularySavedToGroups;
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

  String wordTitle(AppStrings strings) {
    final kanji = List<String>.from(widget.word['kanji'] ?? []);
    final kana = List<String>.from(widget.word['kana'] ?? []);

    if (kanji.isNotEmpty) return kanji.first;
    if (kana.isNotEmpty) return kana.first;

    return strings.vocabularyTitle;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        final strings = AppStrings(language);

        return AlertDialog(
          title: Text(strings.manageVocabularyGroups),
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
                        wordTitle(strings),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        strings.selectGroupsToSaveVocabulary,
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
                                final id =
                                    group['id'].toString();

                                return CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(group['name'] ?? ''),
                                  value: selectedGroupIds.contains(id),
                                  activeColor:
                                      const Color(0xFF35A995),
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
                        onPressed:
                            isSaving ? null : createNewGroup,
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
              onPressed:
                  isLoading || isSaving ? null : saveWord,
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
