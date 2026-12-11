import 'package:flutter/material.dart';

import '../models/quest.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/robot_avatar.dart';

class HomeScreen extends StatelessWidget {
  final int level;
  final int xpInLevel;
  final int totalXp;
  final String robotStage;
  final List<Quest> quests;

  const HomeScreen({
    super.key,
    required this.level,
    required this.xpInLevel,
    required this.totalXp,
    required this.robotStage,
    required this.quests,
  });

  Color _stageColor(RoboThemeColors colors) {
    if (level >= 6) return colors.accentTertiary;
    if (level >= 3) return colors.accentSecondary;
    return colors.accentPrimary;
  }

  String get _moodMessage {
    final activeCount = quests.where((q) => !q.isCompleted).length;
    if (activeCount == 0 && quests.isNotEmpty) {
      return 'All quests cleared! Your grove is thriving.';
    }
    if (level >= 6) return 'Sacred Elder awakened! Ready for any challenge.';
    if (level >= 3) return 'Forest Bonsai flourishing! Keep the streak going.';
    return 'Complete quests or focus sessions to grow your tree!';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.roboColors;
    final stageColor = _stageColor(colors);
    final activeQuests = quests.where((q) => !q.isCompleted).toList();
    final doneCount = quests.where((q) => q.isCompleted).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Hero Forest Spirit Tree Card
        GlassCard(
          isHero: true,
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: stageColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: stageColor.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Text(
                      'LEVEL $level',
                      style: TextStyle(
                        color: stageColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  Text(
                    '$totalXp Total XP',
                    style: TextStyle(
                      color: colors.heroTextSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Animated Evolving Spirit Tree
              RobotAvatar(level: level, size: 140),
              const SizedBox(height: 8),

              Text(
                robotStage,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: colors.heroTextPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _moodMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.heroTextSecondary, fontSize: 13),
              ),
              const SizedBox(height: 18),

              // XP Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  height: 10,
                  child: Stack(
                    children: [
                      Container(color: Colors.white.withValues(alpha: 0.12)),
                      FractionallySizedBox(
                        widthFactor: (xpInLevel / 100).clamp(0.03, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [stageColor, colors.accentSecondary],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$xpInLevel / 100 XP',
                    style: TextStyle(
                      color: stageColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'Next Level',
                    style: TextStyle(
                      color: colors.heroTextSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Today's Summary
        Row(
          children: [
            Expanded(
              child: GlassCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: colors.accentPrimary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.bolt,
                        color: colors.accentPrimary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${activeQuests.length}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            'Quests Left',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GlassCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.check_circle_outline,
                        color: Color(0xFF10B981),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$doneCount',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            'Completed',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Up Next Preview
        Text(
          'Up Next',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        if (activeQuests.isEmpty)
          GlassCard(
            child: Text(
              'No active quests! Open the Quests tab to add one.',
              style: TextStyle(color: colors.textSecondary),
            ),
          )
        else
          ...activeQuests
              .take(2)
              .map(
                (q) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          q.isImportant
                              ? Icons.star
                              : Icons.radio_button_unchecked,
                          color: q.isImportant
                              ? colors.accentSecondary
                              : colors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            q.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          '+${q.xpReward} XP',
                          style: TextStyle(
                            color: colors.accentPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ],
    );
  }
}
