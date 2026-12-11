import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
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
    final colors = context.roboColors;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Stats Row
        Row(
          children: [
            Expanded(
              child: GlassCard(
                glowColor: colors.accentPrimary,
                child: Column(
                  children: [
                    Text(
                      '$totalXp',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: colors.accentPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Total XP',
                      style: TextStyle(color: colors.textSecondary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GlassCard(
                glowColor: colors.accentSecondary,
                child: Column(
                  children: [
                    Text(
                      '$completedCount',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: colors.accentSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Quests Done',
                      style: TextStyle(color: colors.textSecondary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        Text(
          'Grove Evolution Lab',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),

        _EvolutionTile(
          stageLevel: 1,
          stageName: 'Stage 1: Moss Sprout',
          requirement: 'Unlocked at Level 1',
          isUnlocked: level >= 1,
          accentColor: colors.accentPrimary,
        ),
        const SizedBox(height: 10),
        _EvolutionTile(
          stageLevel: 3,
          stageName: 'Stage 2: Forest Bonsai',
          requirement: 'Unlock at Level 3',
          isUnlocked: level >= 3,
          accentColor: colors.accentSecondary,
        ),
        const SizedBox(height: 10),
        _EvolutionTile(
          stageLevel: 6,
          stageName: 'Stage 3: Sacred Elder',
          requirement: 'Unlock at Level 6',
          isUnlocked: level >= 6,
          accentColor: colors.accentTertiary,
        ),
        const SizedBox(height: 24),

        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.textPrimary,
            side: BorderSide(color: colors.cardBorder, width: 1.2),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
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
    final colors = context.roboColors;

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
                    color: isUnlocked
                        ? colors.textPrimary
                        : colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  requirement,
                  style: TextStyle(color: colors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          Icon(
            isUnlocked ? Icons.check_circle : Icons.lock_outline,
            color: isUnlocked ? const Color(0xFF10B981) : colors.textSecondary,
          ),
        ],
      ),
    );
  }
}
