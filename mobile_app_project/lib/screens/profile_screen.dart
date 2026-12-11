import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';
import '../widgets/robot_avatar.dart';

class ProfileScreen extends StatelessWidget {
  final int level;
  final int totalXp;
  final int completedCount;
  final VoidCallback onResetProgress;

  const ProfileScreen({
    super.key,
    required this.level,
    required this.totalXp,
    required this.completedCount,
    required this.onResetProgress,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Stats Row
        Row(
          children: [
            Expanded(
              child: GlassCard(
                glowColor: const Color(0xFF00E5FF),
                child: Column(
                  children: [
                    Text(
                      '$totalXp',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00E5FF),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Total XP', style: TextStyle(color: Colors.white60)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GlassCard(
                glowColor: const Color(0xFF8B5CF6),
                child: Column(
                  children: [
                    Text(
                      '$completedCount',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8B5CF6),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Quests Done', style: TextStyle(color: Colors.white60)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        const Text(
          'Robot Evolution Lab',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        _EvolutionTile(
          stageLevel: 1,
          stageName: 'Stage 1: Core Chip',
          requirement: 'Unlocked at Level 1',
          isUnlocked: level >= 1,
          accentColor: const Color(0xFF00E5FF),
        ),
        const SizedBox(height: 10),
        _EvolutionTile(
          stageLevel: 3,
          stageName: 'Stage 2: Mini Bot',
          requirement: 'Unlock at Level 3',
          isUnlocked: level >= 3,
          accentColor: const Color(0xFF8B5CF6),
        ),
        const SizedBox(height: 10),
        _EvolutionTile(
          stageLevel: 6,
          stageName: 'Stage 3: Super Mecha',
          requirement: 'Unlock at Level 6',
          isUnlocked: level >= 6,
          accentColor: const Color(0xFFF472B6),
        ),
        const SizedBox(height: 24),

        OutlinedButton.icon(
          onPressed: onResetProgress,
          icon: const Icon(Icons.restart_alt),
          label: const Text('Reset Progress'),
        ),
      ],
    );
  }
}

class _EvolutionTile extends StatelessWidget {
  final int stageLevel;
  final String stageName;
  final String requirement;
  final bool isUnlocked;
  final Color accentColor;

  const _EvolutionTile({
    required this.stageLevel,
    required this.stageName,
    required this.requirement,
    required this.isUnlocked,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      glowColor: isUnlocked ? accentColor : null,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          RobotAvatar(
            level: stageLevel,
            size: 64,
            animate: isUnlocked,
            locked: !isUnlocked,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stageName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? Colors.white : Colors.white54,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  requirement,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
          Icon(
            isUnlocked ? Icons.check_circle : Icons.lock_outline,
            color: isUnlocked ? const Color(0xFF10B981) : Colors.white38,
          ),
        ],
      ),
    );
  }
}
