import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/quest.dart';
import 'screens/focus_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quests_screen.dart';
import 'widgets/app_background.dart';
import 'widgets/robot_avatar.dart';

void main() {
  runApp(const RoboQuestApp());
}

class RoboQuestApp extends StatelessWidget {
  const RoboQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RoboQuest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00E5FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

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

  String get _robotStage {
    if (_level >= 6) return 'Super Mecha';
    if (_level >= 3) return 'Mini Bot';
    return 'Core Chip';
  }

  void _checkLevelUp(int previousLevel) {
    if (_level > previousLevel && mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF111827),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFF00E5FF), width: 1.5),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'LEVEL UP!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00E5FF),
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              RobotAvatar(level: _level, size: 110),
              const SizedBox(height: 12),
              Text(
                'Reached Level $_level • $_robotStage',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
    'RoboQuest',
    'Quests',
    'Focus Timer',
    'Profile & Lab',
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        level: _level,
        xpInLevel: _xpInLevel,
        totalXp: _totalXp,
        robotStage: _robotStage,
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
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            _titles[_selectedIndex],
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: screens[_selectedIndex],
        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xFF0B1120).withValues(alpha: 0.9),
          indicatorColor: const Color(0xFF00E5FF).withValues(alpha: 0.2),
          selectedIndex: _selectedIndex,
          onDestinationSelected: (int newIndex) {
            setState(() {
              _selectedIndex = newIndex;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF00E5FF)),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.checklist_outlined),
              selectedIcon: Icon(Icons.checklist, color: Color(0xFF00E5FF)),
              label: 'Quests',
            ),
            NavigationDestination(
              icon: Icon(Icons.timer_outlined),
              selectedIcon: Icon(Icons.timer, color: Color(0xFF00E5FF)),
              label: 'Focus',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: Color(0xFF00E5FF)),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
