import 'package:flutter/material.dart';

/// Deep dark futuristic background with soft glowing cyan and purple orbs,
/// inspired by ThreeUI's dark glassmorphism aesthetic.
class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF080C18),
            Color(0xFF0F172A),
            Color(0xFF131129),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Top-left cyan ambient glow
          Positioned(
            top: -80,
            left: -60,
            child: _GlowOrb(
              size: 240,
              color: const Color(0xFF00E5FF).withValues(alpha: 0.16),
            ),
          ),
          // Bottom-right purple ambient glow
          Positioned(
            bottom: -90,
            right: -60,
            child: _GlowOrb(
              size: 260,
              color: const Color(0xFF8B5CF6).withValues(alpha: 0.18),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 110,
            spreadRadius: 40,
          ),
        ],
      ),
    );
  }
}
