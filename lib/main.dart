import 'dart:math';
import 'package:flutter/material.dart';
import 'data/german_data.dart';
import 'data/mandarin_data.dart';
import 'services/speech_gemini_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SpeechGeminiService.instance.initLanguage();
  runApp(const PolyglotTutorApp());
}

class AppCurriculum {
  static int maxLevel(String lang) => lang == 'de' ? 5 : 4;

  static String levelName(String lang, int level) =>
      lang == 'de' ? GermanData.levelName(level) : MandarinData.levelName(level);

  static String shortLevel(String lang, int level) {
    if (level == 0) return 'Level 0';
    if (lang == 'de') {
      const tags = ['', 'A1', 'A2', 'B1', 'B2', 'C1'];
      return (level >= 1 && level < tags.length) ? tags[level] : 'L$level';
    }
    return 'HSK $level';
  }

  static List<CurriculumUnit> allUnits(String lang) =>
      lang == 'de' ? GermanData.units : MandarinData.units;

  static List<CurriculumUnit> unitsForLevel(String lang, int level) =>
      lang == 'de' ? GermanData.unitsForLevel(level) : MandarinData.unitsForLevel(level);

  static List<CurriculumItem> itemsForLevel(String lang, int level) =>
      lang == 'de' ? GermanData.itemsForLevel(level) : MandarinData.itemsForLevel(level);

  static List<QuizQuestion> quizzesForLevel(String lang, int level) =>
      (lang == 'de' ? GermanData.levelQuizzes : MandarinData.levelQuizzes)
          .where((q) => q.level == level)
          .toList();

  static List<RoleplayScenario> scenarios(String lang) =>
      lang == 'de' ? GermanData.roleplayScenarios : MandarinData.roleplayScenarios;

  static Color accentColor(String lang) =>
      lang == 'de' ? const Color(0xFF1565C0) : const Color(0xFFC62828);
}

class PolyglotTutorApp extends StatelessWidget {
  const PolyglotTutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: SpeechGeminiService.instance.langNotifier,
      builder: (context, lang, _) {
        return MaterialApp(
          title: 'Nihao & Hallo Tutor',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppCurriculum.accentColor(lang),
              brightness: Brightness.light,
            ),
          ),
          home: HomeShell(lang: lang),
        );
      },
    );
  }
}

class HomeShell extends StatefulWidget {
  final String lang;

  const HomeShell({super.key, required this.lang});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      CurriculumRoadmapPage(lang: widget.lang),
      ReadingPage(lang: widget.lang),
      SpeakingPage(lang: widget.lang),
      AiTutorPage(lang: widget.lang),
      SettingsPage(lang: widget.lang),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLow,
                border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Row(
                children: [
                  Icon(Icons.translate, size: 20, color: AppCurriculum.accentColor(widget.lang)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.lang == 'de' ? 'Jerman (0–C1)' : 'Mandarin (0–HSK 4)',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'zh', label: Text('🇨🇳 Mandarin')),
                      ButtonSegment(value: 'de', label: Text('🇩🇪 Jerman')),
                    ],
                    selected: {widget.lang},
                    onSelectionChanged: (s) => SpeechGeminiService.instance.setLanguage(s.first),
                  ),
                ],
              ),
            ),
            Expanded(child: pages[_currentIndex]),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) {
          SpeechGeminiService.instance.stopSpeaking();
          setState(() => _currentIndex = i);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.route), label: 'Kurikulum'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Reading'),
          NavigationDestination(icon: Icon(Icons.mic), label: 'Speaking'),
          NavigationDestination(icon: Icon(Icons.smart_toy), label: 'AI Bot'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Pengaturan'),
        ],
      ),
    );
  }
}

// =======================================================
// TAB 1: PETA KURIKULUM & PROGRESI (MANDARIN 0-HSK4 / JERMAN 0-C1)
// =======================================================
class CurriculumRoadmapPage extends StatefulWidget {
  final String lang;

  const CurriculumRoadmapPage({super.key, required this.lang});

  @override
  State<CurriculumRoadmapPage> createState() => _CurriculumRoadmapPageState();
}

class _CurriculumRoadmapPageState extends State<CurriculumRoadmapPage> {
  final _svc = SpeechGeminiService.instance;
  Set<String> _completedUnits = {};
  Set<int> _passedExams = {};
  bool _freeMode = false;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  @override
  void didUpdateWidget(covariant CurriculumRoadmapPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lang != widget.lang) {
      _loadState();
    }
  }

  Future<void> _loadState() async {
    final u = await _svc.getCompletedUnits();
    final e = await _svc.getPassedExams(widget.lang);
    final f = await _svc.getFreeMode();
    if (!mounted) return;
    setState(() {
      _completedUnits = u;
      _passedExams = e;
      _freeMode = f;
    });
  }

  bool _isLevelUnlocked(int level) {
    if (level == 0 || _freeMode) return true;
    if (!_isLevelUnlocked(level - 1)) return false;
    final prevUnits = AppCurriculum.unitsForLevel(widget.lang, level - 1);
    final prevDone = prevUnits.where((u) => _completedUnits.contains(u.id)).length;
    return _passedExams.contains(level - 1) || prevDone >= (prevUnits.length * 0.5).ceil();
  }

  Future<void> _openUnit(CurriculumUnit unit, bool unlocked) async {
    if (!unlocked) {
      final prevLabel = AppCurriculum.shortLevel(widget.lang, unit.level - 1);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Selesaikan ≥50% unit $prevLabel atau lulus Ujian $prevLabel untuk membuka (atau aktifkan Mode Bebas di Pengaturan).',
          ),
        ),
      );
      return;
    }
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => UnitStudyPage(unit: unit, lang: widget.lang)),
    );
    await _loadState();
  }

  Future<void> _openLevelQuiz(int level) async {
    final questions = AppCurriculum.quizzesForLevel(widget.lang, level);
    final label = AppCurriculum.shortLevel(widget.lang, level);
    final passed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _LevelQuizDialog(levelLabel: label, questions: questions),
    );
    if (passed == true) {
      await _svc.markExamPassed(widget.lang, level);
      await _loadState();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('🎉 Selamat! Kamu lulus Ujian $label. Level berikutnya terbuka!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final units = AppCurriculum.allUnits(widget.lang);
    final totalUnits = units.length;
    final totalDone = units.where((u) => _completedUnits.contains(u.id)).length;
    final maxLvl = AppCurriculum.maxLevel(widget.lang);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                widget.lang == 'de' ? 'Peta Belajar Jerman (0–C1)' : 'Peta Belajar Mandarin (0–HSK 4)',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Chip(
              avatar: Icon(Icons.emoji_events, size: 16, color: AppCurriculum.accentColor(widget.lang)),
              label: Text('$totalDone/$totalUnits Unit'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: totalUnits == 0 ? 0 : totalDone / totalUnits,
          minHeight: 8,
          borderRadius: BorderRadius.circular(8),
        ),
        const SizedBox(height: 8),
        Card(
          color: Colors.amber.shade50,
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              '📌 Cara Belajar: Ketuk unit dari Level 0 berurutan ke bawah. Di dalam tiap unit ada Instruksi, Reading, Listening, dan Speaking!',
              style: TextStyle(fontSize: 13),
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (int lvl = 0; lvl <= maxLvl; lvl++) ...[
          _buildLevelSection(lvl),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildLevelSection(int lvl) {
    final levelUnits = AppCurriculum.unitsForLevel(widget.lang, lvl);
    final doneCount = levelUnits.where((u) => _completedUnits.contains(u.id)).length;
    final unlocked = _isLevelUnlocked(lvl);
    final examPassed = _passedExams.contains(lvl);
    final accent = AppCurriculum.accentColor(widget.lang);
    final shortLvl = AppCurriculum.shortLevel(widget.lang, lvl);

    return Card(
      elevation: unlocked ? 2 : 0,
      color: unlocked ? null : Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(unlocked ? Icons.lock_open : Icons.lock, size: 20, color: unlocked ? accent : Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(AppCurriculum.levelName(widget.lang, lvl),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                ),
                Text('$doneCount/${levelUnits.length}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: accent)),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: levelUnits.isEmpty ? 0 : doneCount / levelUnits.length,
              minHeight: 5,
              borderRadius: BorderRadius.circular(6),
            ),
            const SizedBox(height: 10),
            ...levelUnits.map((u) {
              final isDone = _completedUnits.contains(u.id);
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: isDone ? Colors.green.shade50 : (unlocked ? Colors.white : Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: isDone ? Colors.green.shade300 : Colors.grey.shade300),
                ),
                child: ListTile(
                  dense: true,
                  leading: CircleAvatar(
                    radius: 16,
                    backgroundColor: isDone ? Colors.green : (unlocked ? accent.withAlpha(28) : Colors.grey.shade300),
                    child: Icon(
                      isDone ? Icons.check : (unlocked ? Icons.play_arrow : Icons.lock),
                      size: 18,
                      color: isDone ? Colors.white : (unlocked ? accent : Colors.grey),
                    ),
                  ),
                  title: Text('${u.code}: ${u.title}',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: Text('${u.focus} • ${u.items.length} materi',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openUnit(u, unlocked),
                ),
              );
            }),
            if (unlocked)
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonalIcon(
                  onPressed: () => _openLevelQuiz(lvl),
                  icon: Icon(examPassed ? Icons.verified : Icons.quiz, size: 18),
                  label: Text(examPassed ? 'Ujian $shortLvl Lulus' : 'Ujian $shortLvl'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// HALAMAN DETAIL UNIT (INSTRUKSI + READING + LISTENING + SPEAKING)
// =======================================================
class UnitStudyPage extends StatefulWidget {
  final CurriculumUnit unit;
  final String lang;

  const UnitStudyPage({super.key, required this.unit, required this.lang});

  @override
  State<UnitStudyPage> createState() => _UnitStudyPageState();
}

class _UnitStudyPageState extends State<UnitStudyPage> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final _svc = SpeechGeminiService.instance;

  bool _isDone = false;
  bool _showGuide = true;
  bool _showMeaning = true;

  late CurriculumItem _listenTarget;
  late List<CurriculumItem> _listenOptions;
  String _listenFeedback = 'Tekan "Putar Audio Soal", lalu pilih arti yang tepat!';
  int _listenCorrect = 0;
  int _listenAttempts = 0;

  int _speakIdx = 0;
  String _recognized = '';
  String _speakStatus = 'Tekan Mic dan ucapkan kata/kalimat di atas.';
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
    _loadCompletion();
    _nextListenQuestion();
  }

  Future<void> _loadCompletion() async {
    final done = await _svc.getCompletedUnits();
    if (mounted) setState(() => _isDone = done.contains(widget.unit.id));
  }

  void _nextListenQuestion() {
    final all = List<CurriculumItem>.from(widget.unit.items);
    all.shuffle();
    _listenTarget = all.first;
    _listenOptions = all.take(min(4, all.length)).toList()..shuffle();
    _listenFeedback = 'Tekan "Putar Audio Soal", lalu pilih jawaban yang cocok.';
  }

  Future<void> _toggleUnitMic() async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    final targetItem = widget.unit.items[_speakIdx];
    final langName = widget.lang == 'de' ? 'Jerman' : 'Mandarin';
    setState(() {
      _recognized = '';
      _speakStatus = 'Mendengarkan $langName... ucapkan "${targetItem.hanzi}"';
      _isListening = true;
    });
    await _svc.startListening(
      lang: widget.lang,
      onResult: (words, isFinal) {
        if (!mounted) return;
        setState(() {
          _recognized = words;
          if (isFinal) {
            _isListening = false;
            final pct = (_svc.calculateMatch(targetItem.hanzi, words, widget.lang) * 100).round();
            if (pct >= 80) {
              _speakStatus = '🎉 Mantap! Kecocokan: $pct%';
            } else if (pct >= 40) {
              _speakStatus = '👍 Lumayan ($pct%). Ulangi lagi agar lebih jelas!';
            } else {
              _speakStatus = '🔄 Belum pas ($pct%). Putar contoh suaranya dulu.';
            }
          }
        });
      },
      onStatus: (s) {
        if (mounted && (s == 'done' || s == 'notListening')) setState(() => _isListening = false);
      },
      onError: (e) {
        if (mounted) {
          setState(() {
            _isListening = false;
            _speakStatus = 'Info Mic: $e';
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _svc.stopSpeaking();
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.unit.code),
        actions: [
          TextButton.icon(
            onPressed: () async {
              await _svc.toggleCompletedUnit(widget.unit.id);
              await _loadCompletion();
            },
            icon: Icon(_isDone ? Icons.check_circle : Icons.check_circle_outline,
                color: _isDone ? Colors.green : null),
            label: Text(_isDone ? 'Selesai' : 'Tandai Selesai'),
          ),
        ],
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(icon: Icon(Icons.menu_book), text: 'Materi & Baca'),
            Tab(icon: Icon(Icons.headphones), text: 'Listening'),
            Tab(icon: Icon(Icons.mic), text: 'Speaking'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildMaterialsTab(),
          _buildListeningTab(),
          _buildSpeakingTab(),
        ],
      ),
    );
  }

  Widget _buildMaterialsTab() {
    final accent = AppCurriculum.accentColor(widget.lang);
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Text(widget.unit.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Card(
          color: Colors.amber.shade50,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('📋 Instruksi Cara Mempelajari Unit Ini:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 6),
                Text(widget.unit.instruction, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            FilterChip(
              label: Text(widget.lang == 'de' ? 'Tampilkan Pelafalan' : 'Tampilkan Pinyin'),
              selected: _showGuide,
              onSelected: (v) => setState(() => _showGuide = v),
            ),
            const SizedBox(width: 8),
            FilterChip(
              label: const Text('Tampilkan Arti'),
              selected: _showMeaning,
              onSelected: (v) => setState(() => _showMeaning = v),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...widget.unit.items.map((item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(item.hanzi,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                        IconButton(
                          tooltip: 'Suara Normal',
                          icon: Icon(Icons.volume_up, color: accent),
                          onPressed: () => _svc.speak(item.hanzi, lang: widget.lang),
                        ),
                        IconButton(
                          tooltip: 'Suara Pelan',
                          icon: const Icon(Icons.slow_motion_video, color: Colors.orange),
                          onPressed: () => _svc.speak(item.hanzi, slow: true, lang: widget.lang),
                        ),
                      ],
                    ),
                    if (_showGuide)
                      Text(item.pinyin, style: TextStyle(fontSize: 14, color: accent, fontWeight: FontWeight.w600)),
                    if (_showMeaning)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text('Arti: ${item.meaning}', style: const TextStyle(fontWeight: FontWeight.w500)),
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text('💡 ${item.guide}', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                    ),
                  ],
                ),
              ),
            )),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () async {
            await _svc.markUnitCompleted(widget.unit.id);
            await _loadCompletion();
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('✅ ${widget.unit.code} ditandai selesai!')),
            );
          },
          icon: Icon(_isDone ? Icons.verified : Icons.check),
          label: Text(_isDone ? 'Unit Sudah Selesai ✓' : 'Selesaikan Unit Ini'),
        ),
      ],
    );
  }

  Widget _buildListeningTab() {
    final accent = AppCurriculum.accentColor(widget.lang);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: accent.withAlpha(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('🎧 Latihan Mendengar (Offline)',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('Benar: $_listenCorrect/$_listenAttempts',
                        style: TextStyle(fontWeight: FontWeight.bold, color: accent)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(_listenFeedback),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _svc.speak(_listenTarget.hanzi, lang: widget.lang),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Putar Audio Soal'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _svc.speak(_listenTarget.hanzi, slow: true, lang: widget.lang),
                      icon: const Icon(Icons.slow_motion_video),
                      label: const Text('Putar Pelan'),
                    ),
                    OutlinedButton(
                      onPressed: () => setState(() => _nextListenQuestion()),
                      child: const Text('Soal Baru'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Pilih arti yang sesuai dengan audio yang kamu dengar:',
            style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        ..._listenOptions.map((opt) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(opt.meaning, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(opt.pinyin),
                trailing: const Icon(Icons.touch_app),
                onTap: () {
                  setState(() {
                    _listenAttempts++;
                    if (opt.id == _listenTarget.id) {
                      _listenCorrect++;
                      _listenFeedback = '✅ Benar! Jawabannya "${_listenTarget.hanzi}" = ${_listenTarget.meaning}.';
                    } else {
                      _listenFeedback = '❌ Kurang tepat. Itu tadi arti dari "${opt.hanzi}", coba putar soalnya lagi!';
                    }
                  });
                },
              ),
            )),
      ],
    );
  }

  Widget _buildSpeakingTab() {
    final item = widget.unit.items[_speakIdx];
    final accent = AppCurriculum.accentColor(widget.lang);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Latihan Speaking (${_speakIdx + 1}/${widget.unit.items.length})',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Text(item.hanzi, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(item.pinyin, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: accent)),
                  const SizedBox(height: 6),
                  Text(item.meaning, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _svc.speak(item.hanzi, lang: widget.lang),
                        icon: const Icon(Icons.volume_up),
                        label: const Text('Dengar Normal'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _svc.speak(item.hanzi, slow: true, lang: widget.lang),
                        icon: const Icon(Icons.slow_motion_video),
                        label: const Text('Pelan'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: FloatingActionButton.large(
              heroTag: 'unit_speak_mic',
              backgroundColor: _isListening ? Colors.red : accent,
              foregroundColor: Colors.white,
              onPressed: _toggleUnitMic,
              child: Icon(_isListening ? Icons.stop : Icons.mic, size: 36),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: Colors.grey.shade100,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Yang terdengar HP:', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                  Text(_recognized.isEmpty ? '...' : _recognized,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(_speakStatus, style: const TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed: _speakIdx > 0 ? () => setState(() { _speakIdx--; _recognized = ''; }) : null,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Sebelumnya'),
              ),
              ElevatedButton.icon(
                onPressed: _speakIdx < widget.unit.items.length - 1
                    ? () => setState(() { _speakIdx++; _recognized = ''; })
                    : null,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Berikutnya'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// =======================================================
// TAB 2: READING CEPAT (SEMUA LEVEL)
// =======================================================
class ReadingPage extends StatefulWidget {
  final String lang;

  const ReadingPage({super.key, required this.lang});

  @override
  State<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage> {
  final _svc = SpeechGeminiService.instance;
  int _selectedLevel = 1;
  bool _showGuide = true;
  bool _showMeaning = true;
  bool _freeMode = false;
  Set<String> _mastered = {};
  Set<String> _completedUnits = {};
  Set<int> _passedExams = {};

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  @override
  void didUpdateWidget(covariant ReadingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lang != widget.lang) {
      _selectedLevel = 1;
      _loadState();
    }
  }

  Future<void> _loadState() async {
    final ids = await _svc.getMasteredIds();
    final units = await _svc.getCompletedUnits();
    final exams = await _svc.getPassedExams(widget.lang);
    final free = await _svc.getFreeMode();
    if (!mounted) return;
    setState(() {
      _mastered = ids;
      _completedUnits = units;
      _passedExams = exams;
      _freeMode = free;
    });
  }

  bool _isLevelUnlocked(int level) {
    if (level == 0 || _freeMode) return true;
    if (!_isLevelUnlocked(level - 1)) return false;
    final prevUnits = AppCurriculum.unitsForLevel(widget.lang, level - 1);
    final prevDone = prevUnits.where((u) => _completedUnits.contains(u.id)).length;
    return _passedExams.contains(level - 1) || prevDone >= (prevUnits.length * 0.5).ceil();
  }

  @override
  Widget build(BuildContext context) {
    final items = AppCurriculum.itemsForLevel(widget.lang, _selectedLevel);
    final allItems = AppCurriculum.allUnits(widget.lang).expand((u) => u.items).toList();
    final doneCount = allItems.where((i) => _mastered.contains(i.id)).length;
    final maxLvl = AppCurriculum.maxLevel(widget.lang);
    final accent = AppCurriculum.accentColor(widget.lang);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.lang == 'de' ? 'Reading (0–C1)' : 'Reading (0–HSK 4)',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Chip(label: Text('$doneCount/${allItems.length} Hafal')),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [for (int lvl = 0; lvl <= maxLvl; lvl++) lvl].map((lvl) {
                    final unlocked = _isLevelUnlocked(lvl);
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        avatar: Icon(unlocked ? Icons.lock_open : Icons.lock, size: 16),
                        label: Text(AppCurriculum.shortLevel(widget.lang, lvl)),
                        selected: _selectedLevel == lvl,
                        onSelected: (_) {
                          if (!unlocked) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Selesaikan ${AppCurriculum.shortLevel(widget.lang, lvl - 1)} dulu atau aktifkan Mode Bebas di Pengaturan.')),
                            );
                            return;
                          }
                          setState(() => _selectedLevel = lvl);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  FilterChip(
                    label: Text(widget.lang == 'de' ? 'Tampilkan Pelafalan' : 'Tampilkan Pinyin'),
                    selected: _showGuide,
                    onSelected: (v) => setState(() => _showGuide = v),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Tampilkan Arti'),
                    selected: _showMeaning,
                    onSelected: (v) => setState(() => _showMeaning = v),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];
              final isDone = _mastered.contains(item.id);
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                color: isDone ? Colors.green.shade50 : null,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(item.hanzi, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                          IconButton(icon: Icon(Icons.volume_up, color: accent), onPressed: () => _svc.speak(item.hanzi, lang: widget.lang)),
                          IconButton(icon: const Icon(Icons.slow_motion_video, color: Colors.orange), onPressed: () => _svc.speak(item.hanzi, slow: true, lang: widget.lang)),
                          IconButton(
                            icon: Icon(isDone ? Icons.check_circle : Icons.check_circle_outline, color: isDone ? Colors.green : Colors.grey),
                            onPressed: () async {
                              await _svc.toggleMastered(item.id);
                              await _loadState();
                            },
                          ),
                        ],
                      ),
                      if (_showGuide)
                        Text(item.pinyin, style: TextStyle(fontSize: 14, color: accent, fontWeight: FontWeight.w600)),
                      if (_showMeaning)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text('Arti: ${item.meaning}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('💡 ${item.guide}', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _LevelQuizDialog extends StatefulWidget {
  final String levelLabel;
  final List<QuizQuestion> questions;

  const _LevelQuizDialog({required this.levelLabel, required this.questions});

  @override
  State<_LevelQuizDialog> createState() => _LevelQuizDialogState();
}

class _LevelQuizDialogState extends State<_LevelQuizDialog> {
  int _idx = 0;
  int _score = 0;
  int? _picked;

  @override
  Widget build(BuildContext context) {
    final q = widget.questions[_idx];
    final isLast = _idx == widget.questions.length - 1;

    return AlertDialog(
      title: Text('Ujian ${widget.levelLabel} (${_idx + 1}/${widget.questions.length})'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.promptHanzi, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            Text(q.promptPinyin, style: const TextStyle(color: Color(0xFFC62828), fontSize: 13)),
            const SizedBox(height: 10),
            Text(q.questionText, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            ...List.generate(q.options.length, (i) {
              final selected = _picked == i;
              Color? tileColor;
              if (_picked != null) {
                if (i == q.correctIndex) {
                  tileColor = Colors.green.shade100;
                } else if (selected) {
                  tileColor = Colors.red.shade100;
                }
              }
              return Container(
                margin: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(color: tileColor, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
                child: ListTile(
                  dense: true,
                  title: Text(q.options[i]),
                  onTap: _picked != null
                      ? null
                      : () {
                          setState(() {
                            _picked = i;
                            if (i == q.correctIndex) _score++;
                          });
                        },
                ),
              );
            }),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Tutup')),
        if (_picked != null)
          FilledButton(
            onPressed: () {
              if (!isLast) {
                setState(() {
                  _idx++;
                  _picked = null;
                });
              } else {
                Navigator.pop(context, _score >= 3);
              }
            },
            child: Text(isLast ? 'Selesai (Skor $_score/${widget.questions.length})' : 'Lanjut'),
          ),
      ],
    );
  }
}

// =======================================================
// TAB 3: SPEAKING DRILL CEPAT (MANDARIN & JERMAN)
// =======================================================
class SpeakingPage extends StatefulWidget {
  final String lang;

  const SpeakingPage({super.key, required this.lang});

  @override
  State<SpeakingPage> createState() => _SpeakingPageState();
}

class _SpeakingPageState extends State<SpeakingPage> {
  final _svc = SpeechGeminiService.instance;
  int _level = 0;
  int _index = 0;
  String _recognized = '';
  String _statusMsg = 'Tekan tombol Mic lalu ucapkan kalimat di atas.';
  bool _isListening = false;

  @override
  void didUpdateWidget(covariant SpeakingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lang != widget.lang) {
      _svc.stopListening();
      _level = 0;
      _index = 0;
      _recognized = '';
      _isListening = false;
      _statusMsg = 'Tekan tombol Mic lalu ucapkan kalimat di atas.';
    }
  }

  List<CurriculumItem> get _items => AppCurriculum.itemsForLevel(widget.lang, _level);
  CurriculumItem get _current => _items[_index];

  Future<void> _toggleMic() async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    final langName = widget.lang == 'de' ? 'Jerman' : 'Mandarin';
    setState(() {
      _recognized = '';
      _statusMsg = 'Mendengarkan... Silakan bicara dalam Bahasa $langName.';
      _isListening = true;
    });
    await _svc.startListening(
      lang: widget.lang,
      onResult: (text, isFinal) {
        if (!mounted) return;
        setState(() {
          _recognized = text;
          if (isFinal) {
            _isListening = false;
            final score = (_svc.calculateMatch(_current.hanzi, text, widget.lang) * 100).round();
            if (score >= 80) {
              _statusMsg = '🎉 Bagus sekali! Kecocokan: $score%';
            } else if (score >= 40) {
              _statusMsg = '👍 Lumayan ($score%). Perhatikan pelafalannya!';
            } else {
              _statusMsg = '🔄 Belum cocok ($score%). Putar audio dulu lalu coba lagi.';
            }
          }
        });
      },
      onStatus: (status) {
        if (mounted && (status == 'done' || status == 'notListening')) setState(() => _isListening = false);
      },
      onError: (err) {
        if (mounted) {
          setState(() {
            _isListening = false;
            _statusMsg = 'Info Mic: $err';
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxLvl = AppCurriculum.maxLevel(widget.lang);
    final accent = AppCurriculum.accentColor(widget.lang);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Speaking (${_index + 1}/${_items.length})',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ),
              DropdownButton<int>(
                value: _level,
                items: [for (int l = 0; l <= maxLvl; l++) l]
                    .map((l) => DropdownMenuItem(value: l, child: Text(AppCurriculum.shortLevel(widget.lang, l))))
                    .toList(),
                onChanged: (v) {
                  if (v != null) {
                    setState(() {
                      _level = v;
                      _index = 0;
                      _recognized = '';
                      _statusMsg = 'Tekan tombol Mic untuk berlatih.';
                    });
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Text(AppCurriculum.levelName(widget.lang, _level), style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  const SizedBox(height: 10),
                  Text(_current.hanzi, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(_current.pinyin, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: accent)),
                  const SizedBox(height: 6),
                  Text(_current.meaning, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(onPressed: () => _svc.speak(_current.hanzi, lang: widget.lang), icon: const Icon(Icons.volume_up), label: const Text('Normal')),
                      OutlinedButton.icon(onPressed: () => _svc.speak(_current.hanzi, slow: true, lang: widget.lang), icon: const Icon(Icons.slow_motion_video), label: const Text('Pelan')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: FloatingActionButton.large(
              heroTag: 'tab_speaking_mic',
              backgroundColor: _isListening ? Colors.red : accent,
              foregroundColor: Colors.white,
              onPressed: _toggleMic,
              child: Icon(_isListening ? Icons.stop : Icons.mic, size: 36),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: Colors.grey.shade100,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Yang terdengar oleh HP:', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                  const SizedBox(height: 4),
                  Text(_recognized.isEmpty ? '...' : _recognized, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(_statusMsg, style: const TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed: _index > 0 ? () => setState(() { _index--; _recognized = ''; }) : null,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Sebelumnya'),
              ),
              ElevatedButton.icon(
                onPressed: _index < _items.length - 1 ? () => setState(() { _index++; _recognized = ''; }) : null,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Berikutnya'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// =======================================================
// TAB 4: AI BOT ONLINE & OFFLINE SALING VOICE (MANDARIN & JERMAN)
// =======================================================
class AiTutorPage extends StatefulWidget {
  final String lang;

  const AiTutorPage({super.key, required this.lang});

  @override
  State<AiTutorPage> createState() => _AiTutorPageState();
}

class _AiTutorPageState extends State<AiTutorPage> {
  final _svc = SpeechGeminiService.instance;
  final _onlineCtrl = TextEditingController();
  final _offlineCtrl = TextEditingController();

  bool _onlineMode = false;
  bool _offlineVoiceChat = true;
  bool _loading = false;
  bool _isListening = false;
  int _targetLevel = 1;
  int _scenarioIdx = 0;
  int? _stepIdx = 0;
  String _roleplayHint = '';

  final Map<String, List<Map<String, String>>> _onlineMsgsByLang = {
    'zh': [
      {
        'role': 'model',
        'text': '你好！(Nǐ hǎo!)\nPinyin: Nǐ hǎo!\nArti: Halo!\n\nMode AI Online Mandarin siap (Gemini 3.5 Flash-Lite). Pilih HSK 1–4 dan mulai ngobrol!'
      }
    ],
    'de': [
      {
        'role': 'model',
        'text': 'Hallo! Wie geht es dir?\nArti: Halo! Apa kabar?\n\nMode AI Online Jerman siap (Gemini 3.5 Flash-Lite). Pilih level A1–C1 dan mulai mengobrol!'
      }
    ],
  };

  final Map<String, List<Map<String, String>>> _apiHistByLang = {'zh': [], 'de': []};

  final Map<String, List<Map<String, String>>> _offlineMsgsByLang = {
    'zh': [
      {
        'role': 'model',
        'text': '你好！我是小智。我们开始练习中文对话吧！\n'
            'Pinyin: Nǐ hǎo! Wǒ shì Xiǎozhì. Wǒmen kāishǐ liànxí Zhōngwén duìhuà ba!\n'
            'Arti: Halo! Saya Xiaozhi. Ayo mulai latihan ngobrol Mandarin!\n\nTekan Mic untuk membalas dengan suara.'
      }
    ],
    'de': [
      {
        'role': 'model',
        'text': 'Hallo! Ich heiße Klara. Lass uns zusammen Deutsch sprechen!\n'
            'Arti: Halo! Nama saya Klara. Ayo berbicara bahasa Jerman bersama!\n\nTekan Mic di bawah untuk membalas dengan suaramu.'
      }
    ],
  };

  @override
  void didUpdateWidget(covariant AiTutorPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lang != widget.lang) {
      _svc.stopListening();
      _isListening = false;
      _scenarioIdx = 0;
      _stepIdx = 0;
      _roleplayHint = '';
      if (_targetLevel > AppCurriculum.maxLevel(widget.lang)) {
        _targetLevel = AppCurriculum.maxLevel(widget.lang);
      }
    }
  }

  List<Map<String, String>> get _onlineMessages => _onlineMsgsByLang[widget.lang]!;
  List<Map<String, String>> get _apiHistory => _apiHistByLang[widget.lang]!;
  List<Map<String, String>> get _offlineMessages => _offlineMsgsByLang[widget.lang]!;

  Future<void> _sendToGemini(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _loading) return;

    final activeLang = widget.lang;
    _onlineCtrl.clear();
    setState(() {
      _onlineMsgsByLang[activeLang]!.add({'role': 'user', 'text': trimmed});
      _loading = true;
    });

    try {
      final reply = await _svc.chatWithGemini(
        apiHistory: _apiHistByLang[activeLang]!,
        userMessage: trimmed,
        targetLevel: _targetLevel,
        lang: activeLang,
      );
      if (!mounted) return;
      _apiHistByLang[activeLang]!.add({'role': 'user', 'text': trimmed});
      _apiHistByLang[activeLang]!.add({'role': 'model', 'text': reply});
      setState(() {
        _onlineMsgsByLang[activeLang]!.add({'role': 'model', 'text': reply});
        _loading = false;
      });
      final firstLine = reply.split('\n').firstWhere((l) => l.trim().isNotEmpty, orElse: () => '');
      if (firstLine.isNotEmpty) _svc.speak(firstLine, lang: activeLang);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _onlineMsgsByLang[activeLang]!.add({
          'role': 'model',
          'text': '⚠️ Mode Online Gagal: $e\n\nTips: Pindah ke "Offline" untuk tetap berlatih saling bicara tanpa internet!'
        });
        _loading = false;
      });
    }
  }

  void _sendOfflineMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    _offlineCtrl.clear();
    final reply = _svc.replyOfflineVoice(trimmed, _targetLevel, widget.lang);
    setState(() {
      _offlineMessages.add({'role': 'user', 'text': trimmed});
      _offlineMessages.add({'role': 'model', 'text': reply});
    });
    final firstLine = reply.split('\n').firstWhere((l) => l.trim().isNotEmpty, orElse: () => '');
    if (firstLine.isNotEmpty) _svc.speak(firstLine, lang: widget.lang);
  }

  Future<void> _listenForOnline() async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    setState(() => _isListening = true);
    await _svc.startListening(
      lang: widget.lang,
      onResult: (words, isFinal) {
        if (!mounted) return;
        _onlineCtrl.text = words;
        if (isFinal) {
          setState(() => _isListening = false);
          if (words.trim().isNotEmpty) _sendToGemini(words);
        }
      },
      onStatus: (s) {
        if (mounted && (s == 'done' || s == 'notListening')) setState(() => _isListening = false);
      },
      onError: (_) {
        if (mounted) setState(() => _isListening = false);
      },
    );
  }

  Future<void> _listenForOfflineVoice() async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    setState(() => _isListening = true);
    await _svc.startListening(
      lang: widget.lang,
      onResult: (words, isFinal) {
        if (!mounted) return;
        _offlineCtrl.text = words;
        if (isFinal) {
          setState(() => _isListening = false);
          if (words.trim().isNotEmpty) _sendOfflineMessage(words);
        }
      },
      onStatus: (s) {
        if (mounted && (s == 'done' || s == 'notListening')) setState(() => _isListening = false);
      },
      onError: (err) {
        if (mounted) {
          setState(() => _isListening = false);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Info Mic: $err')));
        }
      },
    );
  }

  Future<void> _listenForRoleplay(RoleplayStep step) async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    setState(() {
      _isListening = true;
      _roleplayHint = 'Mendengarkan jawabanmu...';
    });
    await _svc.startListening(
      lang: widget.lang,
      onResult: (words, isFinal) {
        if (!mounted) return;
        setState(() => _roleplayHint = 'Terdengar: $words');
        if (isFinal) {
          setState(() => _isListening = false);
          RoleplayOption bestOpt = step.options.first;
          double bestScore = -1;
          for (final opt in step.options) {
            final sc = _svc.calculateMatch(opt.hanzi, words, widget.lang);
            if (sc > bestScore) {
              bestScore = sc;
              bestOpt = opt;
            }
          }
          if (bestScore >= 0.35) {
            setState(() {
              _stepIdx = bestOpt.nextStepIndex;
              _roleplayHint = '✅ Cocok (${(bestScore * 100).round()}%): ${bestOpt.hanzi}';
            });
            if (bestOpt.nextStepIndex != null) {
              _svc.speak(
                AppCurriculum.scenarios(widget.lang)[_scenarioIdx].steps[bestOpt.nextStepIndex!].botHanzi,
                lang: widget.lang,
              );
            }
          } else {
            setState(() => _roleplayHint = 'Belum cocok (${(bestScore * 100).round()}%). Coba ulangi atau ketuk kartu balasan.');
          }
        }
      },
      onStatus: (s) {
        if (mounted && (s == 'done' || s == 'notListening')) setState(() => _isListening = false);
      },
      onError: (_) {
        if (mounted) setState(() => _isListening = false);
      },
    );
  }

  @override
  void dispose() {
    _onlineCtrl.dispose();
    _offlineCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxLvl = AppCurriculum.maxLevel(widget.lang);
    final levelTag = AppCurriculum.shortLevel(widget.lang, _targetLevel);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
          child: Row(
            children: [
              Expanded(
                child: Text('Tutor Bot', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Offline')),
                  ButtonSegment(value: true, label: Text('AI Online')),
                ],
                selected: {_onlineMode},
                onSelectionChanged: (s) => setState(() => _onlineMode = s.first),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
          child: Row(
            children: [
              const Text('Level:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(width: 6),
              DropdownButton<int>(
                isDense: true,
                value: _targetLevel,
                items: [for (int l = 1; l <= maxLvl; l++) l]
                    .map((l) => DropdownMenuItem(value: l, child: Text(AppCurriculum.shortLevel(widget.lang, l))))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _targetLevel = v);
                },
              ),
              const Spacer(),
              if (_onlineMode)
                ActionChip(
                  avatar: const Icon(Icons.auto_stories, size: 16),
                  label: const Text('+ Bacaan AI'),
                  onPressed: () {
                    final prompt = widget.lang == 'de'
                        ? 'Buatkan 1 paragraf bacaan pendek Bahasa Jerman level $levelTag (3-4 kalimat) lengkap dengan artinya dalam Bahasa Indonesia dan 1 pertanyaan pemahaman.'
                        : 'Buatkan 1 paragraf bacaan pendek Mandarin level $levelTag (3-4 kalimat) lengkap dengan Pinyin, arti Bahasa Indonesia, dan 1 pertanyaan pemahaman.';
                    _sendToGemini(prompt);
                  },
                )
              else
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Voice Chat')),
                    ButtonSegment(value: false, label: Text('Roleplay')),
                  ],
                  selected: {_offlineVoiceChat},
                  onSelectionChanged: (s) => setState(() => _offlineVoiceChat = s.first),
                ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: _onlineMode
              ? _buildOnlineChat()
              : (_offlineVoiceChat ? _buildOfflineVoiceChat() : _buildOfflineRoleplay()),
        ),
      ],
    );
  }

  Widget _buildOnlineChat() {
    final accent = AppCurriculum.accentColor(widget.lang);
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _onlineMessages.length,
            itemBuilder: (context, i) {
              final m = _onlineMessages[i];
              final isUser = m['role'] == 'user';
              return Align(
                alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.84),
                  decoration: BoxDecoration(
                    color: isUser ? accent : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m['text'] ?? '', style: TextStyle(color: isUser ? Colors.white : Colors.black87, fontSize: 15)),
                      if (!isUser)
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            iconSize: 20,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: Icon(Icons.volume_up, color: accent),
                            onPressed: () => _svc.speak((m['text'] ?? '').split('\n').first, lang: widget.lang),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (_loading) const LinearProgressIndicator(),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              IconButton(
                icon: Icon(_isListening ? Icons.stop_circle : Icons.mic, color: _isListening ? Colors.red : accent),
                onPressed: _listenForOnline,
              ),
              Expanded(
                child: TextField(
                  controller: _onlineCtrl,
                  decoration: InputDecoration(
                    hintText: widget.lang == 'de' ? 'Ketik / bicara Jerman atau Indo...' : 'Ketik / bicara Mandarin atau Indo...',
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                  onSubmitted: _sendToGemini,
                ),
              ),
              const SizedBox(width: 6),
              IconButton.filled(onPressed: () => _sendToGemini(_onlineCtrl.text), icon: const Icon(Icons.send)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOfflineVoiceChat() {
    final accent = AppCurriculum.accentColor(widget.lang);
    final quickStarters = widget.lang == 'de'
        ? const ['Hallo!', 'Wie heißt du?', 'Mir geht es gut', 'Ich hätte gern Kaffee', 'Wie viel kostet das?', 'Auf Wiedersehen!']
        : const ['你好', '你叫什么名字？', '我很好，谢谢', '我想喝茶', '这个多少钱？', '再见'];

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _offlineMessages.length,
            itemBuilder: (context, i) {
              final m = _offlineMessages[i];
              final isUser = m['role'] == 'user';
              return Align(
                alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.84),
                  decoration: BoxDecoration(
                    color: isUser ? accent : Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: isUser ? null : Border.all(color: Colors.amber.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m['text'] ?? '', style: TextStyle(color: isUser ? Colors.white : Colors.black87, fontSize: 15)),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: Icon(Icons.volume_up, color: isUser ? Colors.white : accent),
                          onPressed: () => _svc.speak((m['text'] ?? '').split('\n').first, lang: widget.lang),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: quickStarters.map((q) {
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ActionChip(
                  label: Text(q, style: const TextStyle(fontSize: 12)),
                  onPressed: () => _sendOfflineMessage(q),
                ),
              );
            }).toList(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
          child: Row(
            children: [
              FloatingActionButton.small(
                heroTag: 'offline_mic_btn',
                backgroundColor: _isListening ? Colors.red : accent,
                foregroundColor: Colors.white,
                onPressed: _listenForOfflineVoice,
                child: Icon(_isListening ? Icons.stop : Icons.mic),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _offlineCtrl,
                  decoration: InputDecoration(
                    hintText: _isListening
                        ? 'Mendengarkan...'
                        : (widget.lang == 'de' ? 'Bicara Jerman atau ketik...' : 'Bicara Mandarin atau ketik...'),
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                  onSubmitted: _sendOfflineMessage,
                ),
              ),
              const SizedBox(width: 6),
              IconButton.filled(onPressed: () => _sendOfflineMessage(_offlineCtrl.text), icon: const Icon(Icons.send)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOfflineRoleplay() {
    final scenarios = AppCurriculum.scenarios(widget.lang);
    final safeIdx = _scenarioIdx < scenarios.length ? _scenarioIdx : 0;
    final scenario = scenarios[safeIdx];
    final step = _stepIdx != null ? scenario.steps[_stepIdx!] : null;
    final accent = AppCurriculum.accentColor(widget.lang);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DropdownButtonFormField<int>(
          value: safeIdx,
          decoration: const InputDecoration(labelText: 'Pilih Skenario Offline', border: OutlineInputBorder()),
          items: List.generate(
            scenarios.length,
            (i) => DropdownMenuItem(value: i, child: Text(scenarios[i].title)),
          ),
          onChanged: (v) {
            if (v != null) {
              setState(() {
                _scenarioIdx = v;
                _stepIdx = 0;
                _roleplayHint = '';
              });
              _svc.speak(scenarios[v].steps[0].botHanzi, lang: widget.lang);
            }
          },
        ),
        const SizedBox(height: 16),
        if (step == null)
          Card(
            color: Colors.green.shade50,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text('🎉 Skenario Selesai!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _stepIdx = 0;
                        _roleplayHint = '';
                      });
                      _svc.speak(scenario.steps[0].botHanzi, lang: widget.lang);
                    },
                    child: const Text('Ulangi Skenario'),
                  ),
                ],
              ),
            ),
          )
        else ...[
          Card(
            color: accent.withAlpha(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('🗣️ Lawan Bicara:', style: TextStyle(fontWeight: FontWeight.bold)),
                      IconButton(icon: Icon(Icons.volume_up, color: accent), onPressed: () => _svc.speak(step.botHanzi, lang: widget.lang)),
                    ],
                  ),
                  Text(step.botHanzi, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(step.botPinyin, style: TextStyle(color: accent, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text('Arti: ${step.botMeaning}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _isListening ? Colors.red : accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: () => _listenForRoleplay(step),
            icon: Icon(_isListening ? Icons.stop : Icons.mic),
            label: Text(_isListening ? 'Mendengarkan...' : 'Balas Pakai Suara (Mic)'),
          ),
          if (_roleplayHint.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_roleplayHint, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
            ),
          const SizedBox(height: 14),
          const Text('Atau ketuk pilihan balasan:', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          ...step.options.map((opt) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(opt.hanzi, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  subtitle: Text('${opt.pinyin}\n${opt.meaning}'),
                  isThreeLine: true,
                  trailing: IconButton(icon: const Icon(Icons.volume_up), onPressed: () => _svc.speak(opt.hanzi, lang: widget.lang)),
                  onTap: () {
                    setState(() {
                      _stepIdx = opt.nextStepIndex;
                      _roleplayHint = '';
                    });
                    if (opt.nextStepIndex != null) {
                      _svc.speak(scenario.steps[opt.nextStepIndex!].botHanzi, lang: widget.lang);
                    } else {
                      _svc.speak(opt.hanzi, lang: widget.lang);
                    }
                  },
                ),
              )),
        ],
      ],
    );
  }
}

// =======================================================
// TAB 5: PENGATURAN (100% BAHASA INDONESIA)
// =======================================================
class SettingsPage extends StatefulWidget {
  final String lang;

  const SettingsPage({super.key, required this.lang});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _svc = SpeechGeminiService.instance;
  final _keyCtrl = TextEditingController();
  bool _obscure = true;
  bool _freeMode = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final k = await _svc.getApiKey();
    final f = await _svc.getFreeMode();
    if (!mounted) return;
    setState(() {
      _keyCtrl.text = k;
      _freeMode = f;
    });
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Pengaturan & Mode Offline', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        Card(
          child: SwitchListTile(
            title: const Text('Mode Bebas (Buka Semua Level)'),
            subtitle: const Text('Buka semua unit Mandarin (0–HSK 4) & Jerman (0–C1) tanpa menunggu syarat kelulusan.'),
            value: _freeMode,
            onChanged: (v) async {
              await _svc.setFreeMode(v);
              setState(() => _freeMode = v);
            },
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('🔑 Kunci API Gemini (Untuk AI Online)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                const Text('Tersimpan lokal hanya di HP kamu (tidak ikut saat berbagi APK).', style: TextStyle(fontSize: 13)),
                const SizedBox(height: 12),
                TextField(
                  controller: _keyCtrl,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: 'Tempel Kunci API Gemini di sini',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () async {
                    await _svc.saveApiKey(_keyCtrl.text);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Kunci API tersimpan di HP!')),
                    );
                  },
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Kunci API'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          color: Colors.amber.shade50,
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('📶 Cara Aktifkan Suara Mandarin & Jerman Offline di Android',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                SizedBox(height: 8),
                Text('1. Suara Pembaca / Listening (TTS) Offline:\n'
                    '   Pengaturan HP -> Sistem -> Bahasa & Masukan -> Output Teks-ke-Ucapan -> Ikon Gerigi Google Speech -> Instal data suara -> Unduh "Chinese (China)" DAN "German (Germany)".\n\n'
                    '2. Pengenalan Suara / Speaking Mic (STT) Offline:\n'
                    '   Aplikasi Google -> Setelan -> Suara -> Pengenalan Ucapan Offline -> Unduh paket Mandarin Tiongkok & Deutsch (Deutschland).'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
