import 'dart:math';
import 'package:flutter/material.dart';
import 'data/mandarin_data.dart';
import 'services/speech_gemini_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MandarinTutorApp());
}

class MandarinTutorApp extends StatelessWidget {
  const MandarinTutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nihao Tutor HSK 1-4',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC62828),
          brightness: Brightness.light,
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    FoundationPage(),
    ReadingPage(),
    SpeakingPage(),
    AiTutorPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_currentIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) {
          SpeechGeminiService.instance.stopSpeaking();
          setState(() => _currentIndex = i);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.abc), label: 'Dasar'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'HSK 1-4'),
          NavigationDestination(icon: Icon(Icons.mic), label: 'Speaking'),
          NavigationDestination(icon: Icon(Icons.smart_toy), label: 'AI Bot'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Pengaturan'),
        ],
      ),
    );
  }
}

// =======================================================
// TAB 1: LEVEL 0 (PINYIN, 4 NADA, & KUIS NADA OFFLINE)
// =======================================================
class FoundationPage extends StatefulWidget {
  const FoundationPage({super.key});

  @override
  State<FoundationPage> createState() => _FoundationPageState();
}

class _FoundationPageState extends State<FoundationPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _svc = SpeechGeminiService.instance;
  late ToneItem _quizTarget;
  String _quizFeedback = 'Tekan "Putar Suara", lalu tebak nada yang kamu dengar.';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _nextToneQuiz();
  }

  void _nextToneQuiz() {
    final items = MandarinData.toneItems;
    _quizTarget = items[Random().nextInt(items.length)];
    _quizFeedback = 'Tekan "Putar Suara", lalu pilih nada yang terdengar.';
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final initials = MandarinData.pinyinItems.where((e) => e.category == 'Initial').toList();
    final finals = MandarinData.pinyinItems.where((e) => e.category == 'Final').toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              const Icon(Icons.school, color: Color(0xFFC62828)),
              const SizedBox(width: 8),
              Text('Level 0: Pinyin & Nada', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Konsonan'),
            Tab(text: 'Vokal'),
            Tab(text: '4 Nada & Kuis'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPinyinList(initials),
              _buildPinyinList(finals),
              _buildTonesTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPinyinList(List<PinyinItem> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.red.shade50,
              child: Text(item.symbol, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFC62828))),
            ),
            title: Text('${item.exampleHanzi} (${item.examplePinyin}) — ${item.meaning}',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(item.soundGuide),
            trailing: IconButton(
              icon: const Icon(Icons.volume_up, color: Color(0xFFC62828)),
              onPressed: () => _svc.speak(item.exampleHanzi, slow: true),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTonesTab() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        ...MandarinData.toneItems.map((t) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${t.name}  [${t.contour}]', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 4),
                          Text('Contoh: ${t.exampleHanzi} (${t.examplePinyin}) = ${t.meaning}',
                              style: const TextStyle(color: Color(0xFFC62828), fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(t.description, style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.volume_up, size: 30, color: Color(0xFFC62828)),
                      onPressed: () => _svc.speak(t.exampleHanzi, slow: true),
                    ),
                  ],
                ),
              ),
            )),
        const Divider(height: 24),
        Card(
          color: Colors.amber.shade50,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('🎧 Mini Kuis Tebak Nada (Offline)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Text(_quizFeedback),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _svc.speak(_quizTarget.exampleHanzi, slow: true),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Putar Suara'),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () => setState(() => _nextToneQuiz()),
                      child: const Text('Soal Baru'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: MandarinData.toneItems.map((t) {
                    return ActionChip(
                      label: Text(t.toneNumber == 0 ? 'Netral' : 'Nada ${t.toneNumber}'),
                      onPressed: () {
                        setState(() {
                          if (t.toneNumber == _quizTarget.toneNumber) {
                            _quizFeedback = '✅ Benar! Itu ${_quizTarget.name}: ${_quizTarget.exampleHanzi} (${_quizTarget.examplePinyin}) = ${_quizTarget.meaning}.';
                          } else {
                            _quizFeedback = '❌ Kurang tepat. Dengarkan lagi konturnya!';
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// =======================================================
// TAB 2: READING & PROGRESI HSK 1 - HSK 4 + UJIAN LEVEL
// =======================================================
class ReadingPage extends StatefulWidget {
  const ReadingPage({super.key});

  @override
  State<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage> {
  final _svc = SpeechGeminiService.instance;
  int _selectedLevel = 1;
  bool _showPinyin = true;
  bool _showMeaning = true;
  bool _freeMode = false;
  Set<String> _mastered = {};
  Set<int> _passedExams = {};

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final ids = await _svc.getMasteredIds();
    final exams = await _svc.getPassedExams();
    final free = await _svc.getFreeMode();
    if (!mounted) return;
    setState(() {
      _mastered = ids;
      _passedExams = exams;
      _freeMode = free;
    });
  }

  bool _isLevelUnlocked(int level) {
    if (level == 1 || _freeMode) return true;
    if (!_isLevelUnlocked(level - 1)) return false;
    final prevLessons = MandarinData.readingLessons.where((e) => e.hskLevel == level - 1).toList();
    final prevDone = prevLessons.where((e) => _mastered.contains(e.id)).length;
    final passedPrev = _passedExams.contains(level - 1);
    return passedPrev || prevDone >= (prevLessons.length * 0.5).ceil();
  }

  Future<void> _openLevelQuiz(int level) async {
    final questions = MandarinData.levelQuizzes.where((q) => q.hskLevel == level).toList();
    final passed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _LevelQuizDialog(hskLevel: level, questions: questions),
    );
    if (passed == true) {
      await _svc.markExamPassed(level);
      await _loadState();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('🎉 Selamat! Kamu lulus Ujian HSK $level. Level berikutnya terbuka!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final levelLessons = MandarinData.readingLessons.where((e) => e.hskLevel == _selectedLevel).toList();
    final levelDone = levelLessons.where((e) => _mastered.contains(e.id)).length;
    final totalDone = _mastered.length;
    final totalAll = MandarinData.readingLessons.length;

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
                  Text('Kurikulum HSK 1–4', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  Chip(label: Text('$totalDone/$totalAll Total')),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(value: totalAll == 0 ? 0 : totalDone / totalAll, minHeight: 7, borderRadius: BorderRadius.circular(8)),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [1, 2, 3, 4].map((lvl) {
                    final unlocked = _isLevelUnlocked(lvl);
                    final selected = _selectedLevel == lvl;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        avatar: Icon(unlocked ? Icons.lock_open : Icons.lock, size: 16),
                        label: Text('HSK $lvl'),
                        selected: selected,
                        onSelected: (_) {
                          if (!unlocked) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Kuasai ≥50% HSK ${lvl - 1} atau lulus Ujian HSK ${lvl - 1} untuk membuka (atau aktifkan Mode Bebas di Pengaturan).'),
                              ),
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
                  Expanded(
                    child: Text(
                      '${MandarinData.levelTitle(_selectedLevel)} ($levelDone/${levelLessons.length})',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => _openLevelQuiz(_selectedLevel),
                    icon: Icon(_passedExams.contains(_selectedLevel) ? Icons.verified : Icons.quiz, size: 18),
                    label: Text(_passedExams.contains(_selectedLevel) ? 'Lulus' : 'Ujian HSK $_selectedLevel'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  FilterChip(
                    label: const Text('Tampilkan Pinyin'),
                    selected: _showPinyin,
                    onSelected: (v) => setState(() => _showPinyin = v),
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
            itemCount: levelLessons.length,
            itemBuilder: (context, i) {
              final item = levelLessons[i];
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
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(6)),
                            child: Text(item.grammarTag, style: const TextStyle(fontSize: 11, color: Color(0xFFC62828), fontWeight: FontWeight.bold)),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'Dengar Normal',
                            icon: const Icon(Icons.volume_up, color: Color(0xFFC62828)),
                            onPressed: () => _svc.speak(item.hanzi),
                          ),
                          IconButton(
                            tooltip: 'Dengar Pelan',
                            icon: const Icon(Icons.slow_motion_video, color: Colors.orange),
                            onPressed: () => _svc.speak(item.hanzi, slow: true),
                          ),
                          IconButton(
                            tooltip: 'Tandai Dikuasai',
                            icon: Icon(isDone ? Icons.check_circle : Icons.check_circle_outline,
                                color: isDone ? Colors.green : Colors.grey),
                            onPressed: () async {
                              await _svc.toggleMastered(item.id);
                              await _loadState();
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(item.hanzi, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      if (_showPinyin)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(item.pinyin, style: const TextStyle(fontSize: 15, color: Color(0xFFC62828), fontWeight: FontWeight.w600)),
                        ),
                      if (_showMeaning)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text('Arti: ${item.meaning}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('💡 ${item.note}', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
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
  final int hskLevel;
  final List<QuizQuestion> questions;

  const _LevelQuizDialog({required this.hskLevel, required this.questions});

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
      title: Text('Ujian HSK ${widget.hskLevel} (${_idx + 1}/${widget.questions.length})'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.promptHanzi, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
// TAB 3: SPEAKING PRACTICE PER LEVEL HSK 1 - HSK 4
// =======================================================
class SpeakingPage extends StatefulWidget {
  const SpeakingPage({super.key});

  @override
  State<SpeakingPage> createState() => _SpeakingPageState();
}

class _SpeakingPageState extends State<SpeakingPage> {
  final _svc = SpeechGeminiService.instance;
  int _hskLevel = 1;
  int _index = 0;
  String _recognized = '';
  String _statusMsg = 'Tekan tombol Mic lalu ucapkan kalimat Mandarin di atas.';
  bool _isListening = false;

  List<LessonPhrase> get _items => MandarinData.readingLessons.where((e) => e.hskLevel == _hskLevel).toList();
  LessonPhrase get _current => _items[_index];

  double _calculateMatch(String target, String spoken) {
    final cleanTarget = target.replaceAll(RegExp(r'[^\u4e00-\u9fff]'), '');
    final cleanSpoken = spoken.replaceAll(RegExp(r'[^\u4e00-\u9fff]'), '');
    if (cleanTarget.isEmpty || cleanSpoken.isEmpty) return 0.0;
    int hits = 0;
    for (int i = 0; i < cleanTarget.length; i++) {
      if (cleanSpoken.contains(cleanTarget[i])) hits++;
    }
    return hits / cleanTarget.length;
  }

  Future<void> _toggleMic() async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    setState(() {
      _recognized = '';
      _statusMsg = 'Mendengarkan... Silakan bicara dalam Bahasa Mandarin.';
      _isListening = true;
    });
    await _svc.startListening(
      onResult: (text, isFinal) {
        if (!mounted) return;
        setState(() {
          _recognized = text;
          if (isFinal) {
            _isListening = false;
            final score = (_calculateMatch(_current.hanzi, text) * 100).round();
            if (score >= 80) {
              _statusMsg = '🎉 Bagus sekali! Kecocokan: $score%';
            } else if (score >= 40) {
              _statusMsg = '👍 Lumayan ($score%). Perhatikan nada suaranya!';
            } else {
              _statusMsg = '🔄 Belum cocok ($score%). Putar audio dulu lalu coba lagi.';
            }
          }
        });
      },
      onStatus: (status) {
        if (mounted && (status == 'done' || status == 'notListening')) {
          setState(() => _isListening = false);
        }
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
                value: _hskLevel,
                items: [1, 2, 3, 4].map((l) => DropdownMenuItem(value: l, child: Text('HSK $l'))).toList(),
                onChanged: (v) {
                  if (v != null) {
                    setState(() {
                      _hskLevel = v;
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
                  Text('${MandarinData.levelTitle(_hskLevel)} • ${_current.grammarTag}',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  const SizedBox(height: 10),
                  Text(_current.hanzi, textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(_current.pinyin, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Color(0xFFC62828))),
                  const SizedBox(height: 6),
                  Text(_current.meaning, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _svc.speak(_current.hanzi),
                        icon: const Icon(Icons.volume_up),
                        label: const Text('Normal'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _svc.speak(_current.hanzi, slow: true),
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
              backgroundColor: _isListening ? Colors.red : const Color(0xFFC62828),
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
                  Text(_recognized.isEmpty ? '...' : _recognized, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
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
// TAB 4: AI BOT ONLINE & OFFLINE SALING VOICE (SPEECH <-> SPEECH)
// =======================================================
class AiTutorPage extends StatefulWidget {
  const AiTutorPage({super.key});

  @override
  State<AiTutorPage> createState() => _AiTutorPageState();
}

class _AiTutorPageState extends State<AiTutorPage> {
  final _svc = SpeechGeminiService.instance;
  final _onlineCtrl = TextEditingController();
  final _offlineCtrl = TextEditingController();

  bool _onlineMode = false; // Default ke Offline Voice agar langsung siap pakai
  bool _offlineVoiceChat = true; // true = Voice Chat Bebas, false = Roleplay Terpandu
  bool _loading = false;
  bool _isListening = false;
  int _targetHsk = 1;
  int _scenarioIdx = 0;
  int? _stepIdx = 0;
  String _roleplayHint = '';

  final List<Map<String, String>> _onlineMessages = [
    {
      'role': 'model',
      'text': '你好！(Nǐ hǎo!)\nPinyin: Nǐ hǎo!\nArti: Halo!\n\nMode AI Online siap memakai Gemini 3.5 Flash-Lite. Pilih target HSK 1–4 lalu mulai mengobrol!'
    }
  ];
  final List<Map<String, String>> _apiHistory = [];

  final List<Map<String, String>> _offlineMessages = [
    {
      'role': 'model',
      'text': '你好！我是小智。我们开始练习中文对话吧！\n'
          'Pinyin: Nǐ hǎo! Wǒ shì Xiǎozhì. Wǒmen kāishǐ liànxí Zhōngwén duìhuà ba!\n'
          'Arti: Halo! Saya Xiaozhi. Ayo mulai latihan ngobrol Mandarin!\n\nTekan tombol Mic di bawah untuk membalas dengan suaramu.'
    }
  ];

  // --- Online Gemini Chat ---
  Future<void> _sendToGemini(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _loading) return;

    _onlineCtrl.clear();
    setState(() {
      _onlineMessages.add({'role': 'user', 'text': trimmed});
      _loading = true;
    });

    try {
      final reply = await _svc.chatWithGemini(
        apiHistory: _apiHistory,
        userMessage: trimmed,
        targetHskLevel: _targetHsk,
      );
      if (!mounted) return;
      _apiHistory.add({'role': 'user', 'text': trimmed});
      _apiHistory.add({'role': 'model', 'text': reply});
      setState(() {
        _onlineMessages.add({'role': 'model', 'text': reply});
        _loading = false;
      });
      final firstLine = reply.split('\n').firstWhere((l) => l.trim().isNotEmpty, orElse: () => '');
      if (firstLine.isNotEmpty) _svc.speak(firstLine);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _onlineMessages.add({
          'role': 'model',
          'text': '⚠️ Mode Online Gagal: $e\n\nTips: Pindah ke tombol "Offline Voice" di atas untuk tetap ngobrol saling suara tanpa internet!'
        });
        _loading = false;
      });
    }
  }

  // --- Offline Saling Voice Chat ---
  void _sendOfflineMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    _offlineCtrl.clear();
    final reply = _svc.replyOfflineVoice(trimmed, _targetHsk);
    setState(() {
      _offlineMessages.add({'role': 'user', 'text': trimmed});
      _offlineMessages.add({'role': 'model', 'text': reply});
    });
    final firstLine = reply.split('\n').firstWhere((l) => l.trim().isNotEmpty, orElse: () => '');
    if (firstLine.isNotEmpty) _svc.speak(firstLine);
  }

  Future<void> _listenForOnline() async {
    if (_isListening) {
      await _svc.stopListening();
      if (mounted) setState(() => _isListening = false);
      return;
    }
    setState(() => _isListening = true);
    await _svc.startListening(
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
      onResult: (words, isFinal) {
        if (!mounted) return;
        setState(() => _roleplayHint = 'Terdengar: $words');
        if (isFinal) {
          setState(() => _isListening = false);
          final cleanSpoken = words.replaceAll(RegExp(r'[^\u4e00-\u9fff]'), '');
          if (cleanSpoken.isEmpty) {
            setState(() => _roleplayHint = 'Suara belum terbaca, coba ucapkan lebih jelas atau ketuk pilihan di bawah.');
            return;
          }
          // Cari pilihan yang paling cocok dengan ucapan
          RoleplayOption bestOpt = step.options.first;
          double bestScore = -1;
          for (final opt in step.options) {
            final target = opt.hanzi.replaceAll(RegExp(r'[^\u4e00-\u9fff]'), '');
            int hits = 0;
            for (int i = 0; i < target.length; i++) {
              if (cleanSpoken.contains(target[i])) hits++;
            }
            final sc = target.isEmpty ? 0.0 : hits / target.length;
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
              final nextBot = MandarinData.roleplayScenarios[_scenarioIdx].steps[bestOpt.nextStepIndex!].botHanzi;
              _svc.speak(nextBot);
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
                value: _targetHsk,
                items: [1, 2, 3, 4].map((l) => DropdownMenuItem(value: l, child: Text('HSK $l'))).toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _targetHsk = v);
                },
              ),
              const Spacer(),
              if (_onlineMode)
                ActionChip(
                  avatar: const Icon(Icons.auto_stories, size: 16),
                  label: const Text('+ Bacaan AI'),
                  onPressed: () => _sendToGemini(
                    'Buatkan 1 paragraf bacaan pendek Mandarin level HSK $_targetHsk (3-4 kalimat) lengkap dengan Pinyin, arti Bahasa Indonesia, dan 1 pertanyaan pemahaman.',
                  ),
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
                    color: isUser ? const Color(0xFFC62828) : Colors.grey.shade200,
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
                            icon: const Icon(Icons.volume_up, color: Color(0xFFC62828)),
                            onPressed: () => _svc.speak((m['text'] ?? '').split('\n').first),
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
                icon: Icon(_isListening ? Icons.stop_circle : Icons.mic,
                    color: _isListening ? Colors.red : const Color(0xFFC62828)),
                onPressed: _listenForOnline,
              ),
              Expanded(
                child: TextField(
                  controller: _onlineCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Ketik / bicara Mandarin atau Indo...',
                    border: OutlineInputBorder(),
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
    const quickStarters = ['你好', '你叫什么名字？', '我很好，谢谢', '我想喝茶', '这个多少钱？', '再见'];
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
                    color: isUser ? const Color(0xFFC62828) : Colors.amber.shade50,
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
                          icon: Icon(Icons.volume_up, color: isUser ? Colors.white : const Color(0xFFC62828)),
                          onPressed: () => _svc.speak((m['text'] ?? '').split('\n').first),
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
                backgroundColor: _isListening ? Colors.red : const Color(0xFFC62828),
                foregroundColor: Colors.white,
                onPressed: _listenForOfflineVoice,
                child: Icon(_isListening ? Icons.stop : Icons.mic),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _offlineCtrl,
                  decoration: InputDecoration(
                    hintText: _isListening ? 'Mendengarkan Mandarin...' : 'Tekan Mic untuk bicara atau ketik...',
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
    final scenario = MandarinData.roleplayScenarios[_scenarioIdx];
    final step = _stepIdx != null ? scenario.steps[_stepIdx!] : null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DropdownButtonFormField<int>(
          value: _scenarioIdx,
          decoration: const InputDecoration(labelText: 'Pilih Skenario Offline (HSK 1–4)', border: OutlineInputBorder()),
          items: List.generate(
            MandarinData.roleplayScenarios.length,
            (i) => DropdownMenuItem(value: i, child: Text(MandarinData.roleplayScenarios[i].title)),
          ),
          onChanged: (v) {
            if (v != null) {
              setState(() {
                _scenarioIdx = v;
                _stepIdx = 0;
                _roleplayHint = '';
              });
              _svc.speak(MandarinData.roleplayScenarios[v].steps[0].botHanzi);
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
                      _svc.speak(scenario.steps[0].botHanzi);
                    },
                    child: const Text('Ulangi Skenario'),
                  ),
                ],
              ),
            ),
          )
        else ...[
          Card(
            color: Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('🗣️ Lawan Bicara:', style: TextStyle(fontWeight: FontWeight.bold)),
                      IconButton(icon: const Icon(Icons.volume_up, color: Color(0xFFC62828)), onPressed: () => _svc.speak(step.botHanzi)),
                    ],
                  ),
                  Text(step.botHanzi, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(step.botPinyin, style: const TextStyle(color: Color(0xFFC62828), fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('Arti: ${step.botMeaning}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _isListening ? Colors.red : const Color(0xFFC62828),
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
                  title: Text(opt.hanzi, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  subtitle: Text('${opt.pinyin}\n${opt.meaning}'),
                  isThreeLine: true,
                  trailing: IconButton(icon: const Icon(Icons.volume_up), onPressed: () => _svc.speak(opt.hanzi)),
                  onTap: () {
                    setState(() {
                      _stepIdx = opt.nextStepIndex;
                      _roleplayHint = '';
                    });
                    if (opt.nextStepIndex != null) {
                      _svc.speak(scenario.steps[opt.nextStepIndex!].botHanzi);
                    } else {
                      _svc.speak(opt.hanzi);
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
  const SettingsPage({super.key});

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
            title: const Text('Mode Bebas (Buka Semua Level HSK 1–4)'),
            subtitle: const Text('Aktifkan jika ingin langsung belajar HSK 2, 3, atau 4 tanpa menunggu syarat kelulusan.'),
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
                Text('📶 Cara Aktifkan Suara Mandarin Offline di Android', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                SizedBox(height: 8),
                Text('1. Suara Pembaca / Listening (TTS) Offline:\n'
                    '   Pengaturan HP -> Sistem -> Bahasa & Masukan -> Output Teks-ke-Ucapan -> Ikon Gerigi Google Speech -> Instal data suara -> Unduh "Chinese (China)".\n\n'
                    '2. Pengenalan Suara / Speaking Mic (STT) Offline:\n'
                    '   Aplikasi Google -> Setelan -> Suara -> Pengenalan Ucapan Offline -> Unduh paket bahasa Mandarin Tiongkok.'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
