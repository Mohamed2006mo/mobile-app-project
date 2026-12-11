import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class FocusScreen extends StatefulWidget {
  final void Function(int xp) onSessionComplete;

  const FocusScreen({super.key, required this.onSessionComplete});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  int _selectedSeconds = 25 * 60;
  int _remainingSeconds = 25 * 60;
  Timer? _timer;
  bool _isRunning = false;

  void _setDuration(int seconds) {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _selectedSeconds = seconds;
      _remainingSeconds = seconds;
    });
  }

  String get _presetNote {
    if (_selectedSeconds == 15 * 60) {
      return 'Quick Sprint — great for reviewing notes or small tasks';
    }
    if (_selectedSeconds == 25 * 60) {
      return 'Classic Pomodoro — standard 25-min deep focus block';
    }
    if (_selectedSeconds == 45 * 60) {
      return 'Deep Study — ideal for coding or exam prep';
    }
    if (_selectedSeconds == 10) {
      return 'Demo Mode — 10-second quick test for presentation';
    }
    final mins = (_selectedSeconds / 60).round();
    return 'Custom Session — $mins min personalized focus timer';
  }

  void _startOrPause() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }

    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _isRunning = false;
          _remainingSeconds = _selectedSeconds;
        });
        widget.onSessionComplete(30);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Focus complete! +30 XP earned!')),
          );
        }
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _remainingSeconds = _selectedSeconds;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.roboColors;
    final progress = _selectedSeconds == 0
        ? 0.0
        : _remainingSeconds / _selectedSeconds;
    final sliderMinutes = (_selectedSeconds / 60).clamp(1, 60).toDouble();

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: GlassCard(
          isHero: true,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Study Focus Session',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colors.heroTextPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Finish a session to earn +30 XP',
                style: TextStyle(color: colors.heroTextSecondary, fontSize: 13),
              ),
              const SizedBox(height: 16),

              // Suggested Presets
              Wrap(
                spacing: 8,
                runSpacing: 6,
                alignment: WrapAlignment.center,
                children: [
                  ChoiceChip(
                    label: const Text('15m Sprint'),
                    selected: _selectedSeconds == 15 * 60,
                    onSelected: _isRunning
                        ? null
                        : (_) => _setDuration(15 * 60),
                  ),
                  ChoiceChip(
                    label: const Text('25m Classic'),
                    selected: _selectedSeconds == 25 * 60,
                    onSelected: _isRunning
                        ? null
                        : (_) => _setDuration(25 * 60),
                  ),
                  ChoiceChip(
                    label: const Text('45m Deep'),
                    selected: _selectedSeconds == 45 * 60,
                    onSelected: _isRunning
                        ? null
                        : (_) => _setDuration(45 * 60),
                  ),
                  ChoiceChip(
                    label: const Text('10s Demo'),
                    selected: _selectedSeconds == 10,
                    onSelected: _isRunning ? null : (_) => _setDuration(10),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _presetNote,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.accentPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),

              // Custom Time Slider (1 - 60 minutes)
              Row(
                children: [
                  Text(
                    '1m',
                    style: TextStyle(
                      color: colors.heroTextSecondary,
                      fontSize: 12,
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: sliderMinutes,
                      min: 1,
                      max: 60,
                      divisions: 59,
                      label: '${sliderMinutes.round()} min',
                      activeColor: colors.accentPrimary,
                      inactiveColor: Colors.white.withValues(alpha: 0.15),
                      onChanged: _isRunning
                          ? null
                          : (val) => _setDuration(val.round() * 60),
                    ),
                  ),
                  Text(
                    '60m',
                    style: TextStyle(
                      color: colors.heroTextSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Glowing Circular Timer Ring
              SizedBox(
                width: 165,
                height: 165,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 165,
                      height: 165,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 10,
                        backgroundColor: Colors.white.withValues(alpha: 0.12),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _isRunning
                              ? colors.accentPrimary
                              : colors.accentSecondary,
                        ),
                      ),
                    ),
                    Text(
                      _formatTime(_remainingSeconds),
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: colors.heroTextPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: _startOrPause,
                    icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                    label: Text(_isRunning ? 'Pause' : 'Start'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.heroTextPrimary,
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
