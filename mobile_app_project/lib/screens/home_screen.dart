import 'package:flutter/material.dart';
import '../models/quest.dart';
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

  Color get _stageColor {
    if (level >= 6) return const Color(0xFFF472B6);
    if (level >= 3) return const Color(0xFF8B5CF6);
    return const Color(0xFF00E5FF);
  }

  String get _moodMessage {
    final activeCount = quests.where((q) => !q.isCompleted).length;
    if (activeCount == 0 && quests.isNotEmpty) {
      return 'All quests cleared! Your robot is proud.';
    }
    if (level >= 6) return 'Super Mecha online! Ready for any challenge.';
    if (level >= 3) return 'Mini Bot powered up! Keep the streak going.';
    return 'Complete quests or focus sessions to evolve!';
  }

  @override
  Widget build(BuildContext context) {
    final activeQuests = quests.where((q) => !q.isCompleted).toList();
    final doneCount = quests.where((q) => q.isCompleted).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Hero Robot Companion Card
        GlassCard(
          glowColor: _stageColor,
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _stageColor.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _stageColor.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      'LEVEL $level',
                      style: TextStyle(
                        color: _stageColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  Text(
                    '$totalXp Total XP',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Floating Animated Robot
              RobotAvatar(level: level, size: 140),
              const SizedBox(height: 8),

              Text(
                robotStage,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _moodMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white60, fontSize: 13),
              ),
              const SizedBox(height: 18),

              // Glowing XP Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  height: 10,
                  child: Stack(
                    children: [
                      Container(color: Colors.white.withValues(alpha: 0.1)),
                      FractionallySizedBox(
                        widthFactor: (xpInLevel / 100).clamp(0.03, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [_stageColor, const Color(0xFF8B5CF6)],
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
                    style: TextStyle(color: _stageColor, fontWeight: FontWeight.w600, fontSize: 12),
                  ),
                  const Text(
                    'Next Level',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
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
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00E5FF).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.bolt, color: Color(0xFF00E5FF), size: 22),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${activeQuests.length}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Quests Left',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.white60, fontSize: 12),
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
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.check_circle_outline, color: Color(0xFF10B981), size: 22),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$doneCount',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Completed',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.white60, fontSize: 12),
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
        const Text(
          'Up Next',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 8),
        if (activeQuests.isEmpty)
          const GlassCard(
            child: Text(
              'No active quests! Open the Quests tab to add one.',
              style: TextStyle(color: Colors.white60),
            ),
          )
        else
          ...activeQuests.take(2).map(
                (q) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Icon(
                          q.isImportant ? Icons.star : Icons.radio_button_unchecked,
                          color: q.isImportant ? Colors.amber : Colors.white54,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            q.title,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                        Text(
                          '+${q.xpReward} XP',
                          style: const TextStyle(
                            color: Color(0xFF00E5FF),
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
