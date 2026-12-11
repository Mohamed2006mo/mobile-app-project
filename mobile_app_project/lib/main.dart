import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/quest.dart';
import 'screens/focus_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quests_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_background.dart';
import 'widgets/robot_avatar.dart';

void main() {
  runApp(const RoboQuestApp());
}

class RoboQuestApp extends StatefulWidget {
  const RoboQuestApp({super.key});

  @override
  State<RoboQuestApp> createState() => _RoboQuestAppState();
}

class _RoboQuestAppState extends State<RoboQuestApp> {
  static const _themeKey = 'is_dark_mode';
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool(_themeKey) ?? false;
    });
  }

  Future<void> _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
    await prefs.setBool(_themeKey, _isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GroveQuest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainShell(isDarkMode: _isDarkMode, onToggleTheme: _toggleTheme),
    );
  }
}

class MainShell extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const MainShell({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static const _questsKey = 'saved_quests';
  static const _xpKey = 'total_xp';
  static const _completedKey = 'completed_count';

  int _selectedIndex = 0;
  int _totalXp = 0;
  int _completedCount = 0;
  List<Quest> _quests = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final savedQuestsJson = prefs.getString(_questsKey);

    List<Quest> loadedQuests;
    if (savedQuestsJson == null) {
      loadedQuests = [
        Quest(
          id: '1',
          title: 'Learn Flutter StatefulWidget',
          category: QuestCategory.study,
          difficulty: QuestDifficulty.medium,
          isImportant: true,
        ),
        Quest(
          id: '2',
          title: 'Add my first custom Quest',
          category: QuestCategory.coding,
          difficulty: QuestDifficulty.easy,
        ),
      ];
    } else {
      final decodedList = jsonDecode(savedQuestsJson) as List<dynamic>;
      loadedQuests = decodedList
          .map((item) => Quest.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    setState(() {
      _quests = loadedQuests;
      _totalXp = prefs.getInt(_xpKey) ?? 0;
      _completedCount = prefs.getInt(_completedKey) ?? 0;
    });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedQuests = jsonEncode(_quests.map((q) => q.toJson()).toList());
    await prefs.setString(_questsKey, encodedQuests);
    await prefs.setInt(_xpKey, _totalXp);
    await prefs.setInt(_completedKey, _completedCount);
  }

  int get _level => (_totalXp ~/ 100) + 1;
  int get _xpInLevel => _totalXp % 100;

  String get _spiritStage {
    if (_level >= 6) return 'Sacred Elder';
    if (_level >= 3) return 'Forest Bonsai';
    return 'Moss Sprout';
  }

  void _checkLevelUp(int previousLevel) {
    if (_level > previousLevel && mounted) {
      final colors = context.roboColors;
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: colors.heroCardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: colors.accentPrimary, width: 1.5),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'GROVE GREW!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: colors.accentPrimary,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              RobotAvatar(level: _level, size: 110),
              const SizedBox(height: 12),
              Text(
                'Reached Level $_level • $_spiritStage',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: colors.heroTextPrimary,
                ),
              ),
            ],
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Awesome!'),
            ),
          ],
        ),
      );
    }
  }

  void _addQuest(Quest quest) {
    setState(() {
      _quests.insert(0, quest);
    });
    _saveData();
  }

  void _toggleQuest(String id) {
    final oldLevel = _level;
    setState(() {
      final quest = _quests.firstWhere((q) => q.id == id);
      quest.isCompleted = !quest.isCompleted;
      if (quest.isCompleted) {
        _totalXp += quest.xpReward;
        _completedCount++;
      } else {
        _totalXp = (_totalXp - quest.xpReward).clamp(0, 999999);
        _completedCount = (_completedCount - 1).clamp(0, 999999);
      }
    });
    _saveData();
    _checkLevelUp(oldLevel);
  }

  void _deleteQuest(String id) {
    setState(() {
      _quests.removeWhere((q) => q.id == id);
    });
    _saveData();
  }

  void _addBonusXp(int xp) {
    final oldLevel = _level;
    setState(() {
      _totalXp += xp;
    });
    _saveData();
    _checkLevelUp(oldLevel);
  }

  void _resetProgress() {
    setState(() {
      _totalXp = 0;
      _completedCount = 0;
      for (final q in _quests) {
        q.isCompleted = false;
      }
    });
    _saveData();
  }

  final List<String> _titles = const [
    'GroveQuest',
    'Quests',
    'Focus Timer',
    'Grove & Lab',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.roboColors;

    final screens = [
      HomeScreen(
        level: _level,
        xpInLevel: _xpInLevel,
        totalXp: _totalXp,
        robotStage: _spiritStage,
        quests: _quests,
      ),
      QuestsScreen(
        quests: _quests,
        onAddQuest: _addQuest,
        onToggleQuest: _toggleQuest,
        onDeleteQuest: _deleteQuest,
      ),
      FocusScreen(onSessionComplete: _addBonusXp),
      ProfileScreen(
        level: _level,
        totalXp: _totalXp,
        completedCount: _completedCount,
        onResetProgress: _resetProgress,
      ),
    ];

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            _titles[_selectedIndex],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: colors.textPrimary,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton.filledTonal(
                onPressed: widget.onToggleTheme,
                style: IconButton.styleFrom(
                  backgroundColor: colors.cardBg,
                  foregroundColor: colors.textPrimary,
                  side: BorderSide(color: colors.cardBorder),
                ),
                icon: Icon(
                  widget.isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                ),
                tooltip: widget.isDarkMode ? 'Light Theme' : 'Dark Theme',
              ),
            ),
          ],
        ),
        body: IndexedStack(index: _selectedIndex, children: screens),
        bottomNavigationBar: SafeArea(
          child: Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: colors.navPillBg,
              borderRadius: BorderRadius.circular(36),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.22),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavPillItem(
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home_rounded,
                  label: 'Home',
                  isSelected: _selectedIndex == 0,
                  accentColor: colors.accentPrimary,
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                _NavPillItem(
                  icon: Icons.checklist_outlined,
                  selectedIcon: Icons.checklist_rounded,
                  label: 'Quests',
                  isSelected: _selectedIndex == 1,
                  accentColor: colors.accentPrimary,
                  onTap: () => setState(() => _selectedIndex = 1),
                ),
                _NavPillItem(
                  icon: Icons.timer_outlined,
                  selectedIcon: Icons.timer_rounded,
                  label: 'Focus',
                  isSelected: _selectedIndex == 2,
                  accentColor: colors.accentPrimary,
                  onTap: () => setState(() => _selectedIndex = 2),
                ),
                _NavPillItem(
                  icon: Icons.person_outline_rounded,
                  selectedIcon: Icons.person_rounded,
                  label: 'Grove',
                  isSelected: _selectedIndex == 3,
                  accentColor: colors.accentPrimary,
                  onTap: () => setState(() => _selectedIndex = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback onTap;

  const _NavPillItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected ? accentColor : Colors.transparent,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected ? Colors.white : Colors.white60,
              size: 22,
            ),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
