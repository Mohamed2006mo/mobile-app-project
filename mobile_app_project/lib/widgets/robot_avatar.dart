import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Animated, glowing Robot Companion widget that evolves across 3 stages:
/// Stage 1 (Level 1-2): Core Chip
/// Stage 2 (Level 3-5): Mini Bot
/// Stage 3 (Level 6+):  Super Mecha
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
      duration: const Duration(milliseconds: 2200),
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

  Color get _accentColor {
    if (widget.locked) return Colors.grey;
    switch (widget.stage) {
      case 1:
        return const Color(0xFF00E5FF); // Cyan
      case 2:
        return const Color(0xFF8B5CF6); // Violet
      default:
        return const Color(0xFFF472B6); // Neon Pink/Magenta
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final floatOffset = widget.animate
            ? math.sin(_controller.value * math.pi) * -7
            : 0.0;
        final glowPulse = widget.animate ? 0.28 + (_controller.value * 0.22) : 0.15;

        return Transform.translate(
          offset: Offset(0, floatOffset),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer neon aura ring
                Container(
                  width: widget.size * 0.88,
                  height: widget.size * 0.88,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        _accentColor.withValues(alpha: glowPulse),
                        _accentColor.withValues(alpha: 0.0),
                      ],
                    ),
                    border: Border.all(
                      color: _accentColor.withValues(alpha: widget.locked ? 0.2 : 0.45),
                      width: 1.5,
                    ),
                  ),
                ),

                // Robot body per evolution stage
                if (widget.stage == 1) _buildCoreChip(),
                if (widget.stage == 2) _buildMiniBot(),
                if (widget.stage == 3) _buildSuperMecha(),

                if (widget.locked)
                  Container(
                    width: widget.size * 0.88,
                    height: widget.size * 0.88,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.55),
                    ),
                    child: Icon(
                      Icons.lock_outline,
                      color: Colors.white70,
                      size: widget.size * 0.28,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Stage 1: Glowing AI Core Chip
  Widget _buildCoreChip() {
    final coreSize = widget.size * 0.52;
    return Container(
      width: coreSize,
      height: coreSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(coreSize * 0.34),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
        border: Border.all(color: _accentColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: _accentColor.withValues(alpha: 0.45),
            blurRadius: 16,
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _ledEye(coreSize * 0.16),
            SizedBox(width: coreSize * 0.18),
            _ledEye(coreSize * 0.16),
          ],
        ),
      ),
    );
  }

  // Stage 2: Mini Bot with antenna & visor
  Widget _buildMiniBot() {
    final headW = widget.size * 0.58;
    final headH = widget.size * 0.46;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Antenna
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: _accentColor,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: _accentColor, blurRadius: 8)],
          ),
        ),
        Container(width: 2.5, height: widget.size * 0.08, color: _accentColor),
        // Robot Head
        Container(
          width: headW,
          height: headH,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF283548), Color(0xFF111827)],
            ),
            border: Border.all(color: _accentColor, width: 2),
            boxShadow: [
              BoxShadow(
                color: _accentColor.withValues(alpha: 0.45),
                blurRadius: 16,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: headW * 0.72,
              height: headH * 0.45,
              decoration: BoxDecoration(
                color: const Color(0xFF090D16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ledEye(headW * 0.14),
                  _ledEye(headW * 0.14),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Stage 3: Super Mecha with cyber wings & visor
  Widget _buildSuperMecha() {
    final headW = widget.size * 0.56;
    final headH = widget.size * 0.46;
    return Stack(
      alignment: Alignment.center,
      children: [
        // Cyber Wings
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _wing(isLeft: true),
            SizedBox(width: headW * 0.82),
            _wing(isLeft: false),
          ],
        ),
        // Evolved Head + Crown
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_awesome, color: _accentColor, size: widget.size * 0.16),
            const SizedBox(height: 2),
            Container(
              width: headW,
              height: headH,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF312E81), Color(0xFF0F172A)],
                ),
                border: Border.all(color: _accentColor, width: 2.2),
                boxShadow: [
                  BoxShadow(
                    color: _accentColor.withValues(alpha: 0.55),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: headW * 0.76,
                  height: headH * 0.44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF090D16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _ledEye(headW * 0.16, isVisor: true),
                      _ledEye(headW * 0.16, isVisor: true),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _wing({required bool isLeft}) {
    return Transform.rotate(
      angle: isLeft ? -0.35 : 0.35,
      child: Container(
        width: widget.size * 0.14,
        height: widget.size * 0.38,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_accentColor, _accentColor.withValues(alpha: 0.15)],
          ),
        ),
      ),
    );
  }

  Widget _ledEye(double size, {bool isVisor = false}) {
    return Container(
      width: isVisor ? size * 1.3 : size,
      height: isVisor ? size * 0.55 : size,
      decoration: BoxDecoration(
        color: _accentColor,
        borderRadius: BorderRadius.circular(isVisor ? 4 : size),
        boxShadow: [
          BoxShadow(
            color: _accentColor.withValues(alpha: 0.8),
            blurRadius: 8,
          ),
        ],
      ),
    );
  }
}
