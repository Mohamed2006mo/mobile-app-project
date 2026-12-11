enum QuestDifficulty { easy, medium, hard }

enum QuestCategory { study, coding, personal }

class Quest {
  final String id;
  final String title;
  final QuestCategory category;
  final QuestDifficulty difficulty;
  final bool isImportant;
  bool isCompleted;

  Quest({
    required this.id,
    required this.title,
    this.category = QuestCategory.study,
    this.difficulty = QuestDifficulty.medium,
    this.isImportant = false,
    this.isCompleted = false,
  });

  // XP awarded when this quest is completed
  int get xpReward {
    switch (difficulty) {
      case QuestDifficulty.easy:
        return 10;
      case QuestDifficulty.medium:
        return 25;
      case QuestDifficulty.hard:
        return 50;
    }
  }

  String get difficultyLabel {
    switch (difficulty) {
      case QuestDifficulty.easy:
        return 'Easy';
      case QuestDifficulty.medium:
        return 'Medium';
      case QuestDifficulty.hard:
        return 'Hard';
    }
  }

  String get categoryLabel {
    switch (category) {
      case QuestCategory.study:
        return 'Study';
      case QuestCategory.coding:
        return 'Coding';
      case QuestCategory.personal:
        return 'Personal';
    }
  }

  // Converts a Quest object into a JSON map for local storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category.name,
      'difficulty': difficulty.name,
      'isImportant': isImportant,
      'isCompleted': isCompleted,
    };
  }

  // Recreates a Quest object from a saved JSON map
  factory Quest.fromJson(Map<String, dynamic> json) {
    return Quest(
      id: json['id'] as String,
      title: json['title'] as String,
      category: QuestCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => QuestCategory.study,
      ),
      difficulty: QuestDifficulty.values.firstWhere(
        (d) => d.name == json['difficulty'],
        orElse: () => QuestDifficulty.medium,
      ),
      isImportant: json['isImportant'] as bool? ?? false,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}
