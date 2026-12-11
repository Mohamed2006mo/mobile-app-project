import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Animated, evolving Nature Bonsai / Spirit Tree companion:
/// Stage 1 (Level 1-2): Moss Sprout
/// Stage 2 (Level 3-5): Forest Bonsai
/// Stage 3 (Level 6+):  Sacred Elder Tree
class RobotAvatar extends StatefulWidget {
  final int level;
  final double size;
  final bool animate;
  final bool locked;

  const RobotAvatar({
    super.key,
    required this.level,
    this.size = 130,
    this.animate = true,
    this.locked = false,
  });

  int get stage {
    if (level >= 6) return 3;
    if (level >= 3) return 2;
    return 1;
  }

  @override
  State<RobotAvatar> createState() => _RobotAvatarState();
}

class _RobotAvatarState extends State<RobotAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    if (widget.animate) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant RobotAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _accentColor(BuildContext context) {
    if (widget.locked) return Colors.grey;
    final colors = context.roboColors;
    switch (widget.stage) {
      case 1:
        return colors.accentPrimary; // Fern Green
      case 2:
        return colors.accentSecondary; // Warm Sage
      default:
        return colors.accentTertiary; // Amber Gold
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.roboColors;
    final accent = _accentColor(context);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final breatheScale = widget.animate
            ? 0.96 + (_controller.value * 0.08)
            : 1.0;
        final floatY = widget.animate
            ? math.sin(_controller.value * math.pi) * -4.0
            : 0.0;
        final auraGlow = widget.animate
            ? 0.15 + (_controller.value * 0.18)
            : 0.12;

        return Transform.translate(
          offset: Offset(0, floatY),
          child: Transform.scale(
            scale: breatheScale,
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Natural glowing aura ring
                  Container(
                    width: widget.size * 0.92,
                    height: widget.size * 0.92,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          accent.withValues(alpha: auraGlow),
                          accent.withValues(alpha: 0.0),
                        ],
                      ),
                      border: Border.all(
                        color: accent.withValues(
                          alpha: widget.locked ? 0.15 : 0.35,
                        ),
                        width: 1.2,
                      ),
                    ),
                  ),

                  // Evolution stage
                  if (widget.stage == 1) _buildMossSprout(accent, colors),
                  if (widget.stage == 2) _buildGrowingBonsai(accent, colors),
                  if (widget.stage == 3) _buildSacredElderTree(accent, colors),

                  // Locked state overlay
                  if (widget.locked)
                    Container(
                      width: widget.size * 0.92,
                      height: widget.size * 0.92,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.5),
                      ),
                      child: Icon(
                        Icons.lock_outline,
                        color: Colors.white70,
                        size: widget.size * 0.24,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Stage 1: Moss Sprout in Stone Planter
  Widget _buildMossSprout(Color accent, RoboThemeColors colors) {
    final scale = widget.size / 130.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.rotate(
                  angle: -0.3,
                  child: Icon(Icons.eco, color: accent, size: 28 * scale),
                ),
                SizedBox(width: 4 * scale),
                Transform.rotate(
                  angle: 0.4,
                  child: Icon(
                    Icons.eco,
                    color: accent.withValues(alpha: 0.8),
                    size: 22 * scale,
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(bottom: 6 * scale),
              width: 6 * scale,
              height: 6 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [BoxShadow(color: accent, blurRadius: 8)],
              ),
            ),
          ],
        ),
        SizedBox(height: 2 * scale),
        Container(
          width: 4 * scale,
          height: 14 * scale,
          decoration: BoxDecoration(
            color: const Color(0xFF6B5843),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Container(
          width: 42 * scale,
          height: 18 * scale,
          decoration: BoxDecoration(
            color: colors.scaffoldBg == RoboThemeColors.light.scaffoldBg
                ? const Color(0xFF9E9A8E)
                : const Color(0xFF333E37),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(6 * scale),
              bottom: Radius.circular(12 * scale),
            ),
            border: Border.all(
              color: accent.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Container(
              width: 24 * scale,
              height: 3 * scale,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Stage 2: Growing Forest Bonsai
  Widget _buildGrowingBonsai(Color accent, RoboThemeColors colors) {
    final scale = widget.size / 130.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 62 * scale,
              height: 44 * scale,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(22 * scale),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.35),
                    blurRadius: 12,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.park,
                  color: Colors.white.withValues(alpha: 0.9),
                  size: 22 * scale,
                ),
                SizedBox(width: 4 * scale),
                Icon(Icons.eco, color: accent, size: 18 * scale),
              ],
            ),
          ],
        ),
        Container(
          width: 10 * scale,
          height: 22 * scale,
          decoration: BoxDecoration(
            color: const Color(0xFF533F2F),
            borderRadius: BorderRadius.circular(4 * scale),
          ),
        ),
        Container(
          width: 68 * scale,
          height: 14 * scale,
          decoration: BoxDecoration(
            color: colors.scaffoldBg == RoboThemeColors.light.scaffoldBg
                ? const Color(0xFF586F62)
                : const Color(0xFF24362D),
            borderRadius: BorderRadius.circular(8 * scale),
            border: Border.all(
              color: accent.withValues(alpha: 0.6),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Container(
              width: 42 * scale,
              height: 2.5 * scale,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Stage 3: Sacred Elder Tree with Blossoms & Fireflies
  Widget _buildSacredElderTree(Color accent, RoboThemeColors colors) {
    final scale = widget.size / 130.0;
    return Stack(
      alignment: Alignment.center,
      children: [
        ...List.generate(4, (i) {
          final angle = (i * math.pi / 2) + (_controller.value * 0.4);
          return Transform.translate(
            offset: Offset(
              math.cos(angle) * 44 * scale,
              math.sin(angle) * 32 * scale - 14,
            ),
            child: Container(
              width: 4 * scale,
              height: 4 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent,
                boxShadow: [BoxShadow(color: accent, blurRadius: 6)],
              ),
            ),
          );
        }),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 82 * scale,
                  height: 56 * scale,
                  decoration: BoxDecoration(
                    color: const Color(0xFF344E41).withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(28 * scale),
                    border: Border.all(color: accent, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.45),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8 * scale,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome, color: accent, size: 14 * scale),
                      SizedBox(width: 4 * scale),
                      Icon(
                        Icons.local_florist,
                        color: accent,
                        size: 16 * scale,
                      ),
                      SizedBox(width: 4 * scale),
                      Icon(Icons.auto_awesome, color: accent, size: 14 * scale),
                    ],
                  ),
                ),
                Icon(
                  Icons.park,
                  color: const Color(0xFF74A373),
                  size: 38 * scale,
                ),
              ],
            ),
            Container(
              width: 16 * scale,
              height: 24 * scale,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF423023), Color(0xFF5A4433)],
                ),
                borderRadius: BorderRadius.circular(4 * scale),
              ),
            ),
            Container(
              width: 78 * scale,
              height: 14 * scale,
              decoration: BoxDecoration(
                color: colors.scaffoldBg == RoboThemeColors.light.scaffoldBg
                    ? const Color(0xFF7A7568)
                    : const Color(0xFF2C3530),
                borderRadius: BorderRadius.circular(6 * scale),
                border: Border.all(color: accent, width: 1.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  3,
                  (index) => Container(
                    width: 14 * scale,
                    height: 3 * scale,
                    color: accent.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
