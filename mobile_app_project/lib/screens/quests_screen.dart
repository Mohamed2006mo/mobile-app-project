import 'package:flutter/material.dart';
import '../models/quest.dart';
import '../widgets/glass_card.dart';

class QuestsScreen extends StatefulWidget {
  final List<Quest> quests;
  final void Function(Quest quest) onAddQuest;
  final void Function(String id) onToggleQuest;
  final void Function(String id) onDeleteQuest;

  const QuestsScreen({
    super.key,
    required this.quests,
    required this.onAddQuest,
    required this.onToggleQuest,
    required this.onDeleteQuest,
  });

  @override
  State<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends State<QuestsScreen> {
  String _filter = 'all';

  List<Quest> get _filteredQuests {
    if (_filter == 'active') {
      return widget.quests.where((q) => !q.isCompleted).toList();
    }
    if (_filter == 'done') {
      return widget.quests.where((q) => q.isCompleted).toList();
    }
    return widget.quests;
  }

  Color _difficultyColor(QuestDifficulty diff) {
    switch (diff) {
      case QuestDifficulty.easy:
        return const Color(0xFF10B981);
      case QuestDifficulty.medium:
        return const Color(0xFFF59E0B);
      case QuestDifficulty.hard:
        return const Color(0xFFF472B6);
    }
  }

  void _openAddQuestSheet() {
    final titleController = TextEditingController();
    QuestCategory selectedCategory = QuestCategory.study;
    QuestDifficulty selectedDifficulty = QuestDifficulty.medium;
    bool isImportant = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF111827),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'New Quest',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: titleController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        labelText: 'Quest title',
                        hintText: 'e.g. Review Flutter widgets',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Category', style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: QuestCategory.values.map((cat) {
                        return ChoiceChip(
                          label: Text(cat.name[0].toUpperCase() + cat.name.substring(1)),
                          selected: selectedCategory == cat,
                          onSelected: (_) => setSheetState(() => selectedCategory = cat),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    const Text('Difficulty', style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: QuestDifficulty.values.map((diff) {
                        final xp = diff == QuestDifficulty.easy
                            ? 10
                            : diff == QuestDifficulty.medium
                                ? 25
                                : 50;
                        final label = diff == QuestDifficulty.medium
                            ? 'Med +$xp'
                            : '${diff.name[0].toUpperCase()}${diff.name.substring(1)} +$xp';
                        return ChoiceChip(
                          label: Text(label),
                          selected: selectedDifficulty == diff,
                          onSelected: (_) => setSheetState(() => selectedDifficulty = diff),
                        );
                      }).toList(),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Mark as Important'),
                      value: isImportant,
                      onChanged: (val) => setSheetState(() => isImportant = val),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          final text = titleController.text.trim();
                          if (text.isEmpty) return;

                          widget.onAddQuest(
                            Quest(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              title: text,
                              category: selectedCategory,
                              difficulty: selectedDifficulty,
                              isImportant: isImportant,
                            ),
                          );
                          Navigator.pop(sheetContext);
                        },
                        child: const Text('Save Quest'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleQuests = _filteredQuests;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _filter == 'all',
                  onSelected: (_) => setState(() => _filter = 'all'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Active'),
                  selected: _filter == 'active',
                  onSelected: (_) => setState(() => _filter = 'active'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Done'),
                  selected: _filter == 'done',
                  onSelected: (_) => setState(() => _filter = 'done'),
                ),
              ],
            ),
          ),
          Expanded(
            child: visibleQuests.isEmpty
                ? const Center(
                    child: Text(
                      'No quests here yet. Tap + to add one!',
                      style: TextStyle(color: Colors.white60),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                    itemCount: visibleQuests.length,
                    itemBuilder: (context, index) {
                      final quest = visibleQuests[index];
                      final diffColor = _difficultyColor(quest.difficulty);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GlassCard(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          glowColor: quest.isImportant && !quest.isCompleted
                              ? Colors.amber
                              : null,
                          child: ListTile(
                            leading: Checkbox(
                              value: quest.isCompleted,
                              activeColor: const Color(0xFF00E5FF),
                              onChanged: (_) => widget.onToggleQuest(quest.id),
                            ),
                            title: Text(
                              quest.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: quest.isCompleted ? Colors.white38 : Colors.white,
                                decoration: quest.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  _Badge(label: quest.categoryLabel, color: const Color(0xFF00E5FF)),
                                  _Badge(
                                    label: '${quest.difficultyLabel} +${quest.xpReward} XP',
                                    color: diffColor,
                                  ),
                                  if (quest.isImportant)
                                    const Icon(Icons.star, color: Colors.amber, size: 16),
                                ],
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.white54),
                              onPressed: () => widget.onDeleteQuest(quest.id),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddQuestSheet,
        backgroundColor: const Color(0xFF00E5FF),
        foregroundColor: const Color(0xFF080C18),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
