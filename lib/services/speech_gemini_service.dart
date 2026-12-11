import 'dart:convert';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechGeminiService {
  static final SpeechGeminiService instance = SpeechGeminiService._internal();
  SpeechGeminiService._internal();

  final FlutterTts _tts = FlutterTts();
  final SpeechToText _stt = SpeechToText();
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  static const _keyApiKey = 'gemini_api_key';
  static const _keyMastered = 'mastered_phrase_ids';
  static const _keyPassedExams = 'passed_hsk_exams';
  static const _keyFreeMode = 'free_unlock_all_levels';

  bool _ttsInitialized = false;
  bool _sttInitialized = false;
  String _zhLocaleId = 'zh_CN';

  Future<void> initTts() async {
    if (_ttsInitialized) return;
    await _tts.setLanguage('zh-CN');
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.45);
    _ttsInitialized = true;
  }

  Future<void> speak(String text, {bool slow = false}) async {
    await initTts();
    await _tts.stop();
    await _tts.setSpeechRate(slow ? 0.28 : 0.45);
    await _tts.speak(text);
  }

  Future<void> stopSpeaking() async {
    await _tts.stop();
  }

  Future<bool> initStt({
    void Function(String status)? onStatus,
    void Function(String error)? onError,
  }) async {
    if (_sttInitialized) return true;
    final available = await _stt.initialize(
      onStatus: (s) => onStatus?.call(s),
      onError: (e) => onError?.call(e.errorMsg),
    );
    if (available) {
      final locales = await _stt.locales();
      for (final loc in locales) {
        final id = loc.localeId.toLowerCase();
        if (id == 'zh_cn' || id == 'zh-cn' || id.startsWith('cmn')) {
          _zhLocaleId = loc.localeId;
          break;
        }
        if (id.startsWith('zh')) {
          _zhLocaleId = loc.localeId;
        }
      }
      _sttInitialized = true;
    }
    return available;
  }

  Future<void> startListening({
    required void Function(String text, bool isFinal) onResult,
    void Function(String status)? onStatus,
    void Function(String error)? onError,
  }) async {
    final ok = await initStt(onStatus: onStatus, onError: onError);
    if (!ok) {
      onError?.call('Mikrofon atau pengenalan suara tidak tersedia.');
      return;
    }
    await _tts.stop();
    await _stt.listen(
      localeId: _zhLocaleId,
      listenFor: const Duration(seconds: 15),
      pauseFor: const Duration(seconds: 3),
      onResult: (res) => onResult(res.recognizedWords, res.finalResult),
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.confirmation,
        partialResults: true,
        cancelOnError: true,
      ),
    );
  }

  Future<void> stopListening() async {
    await _stt.stop();
  }

  // --- Penyimpanan Lokal (API Key & Progresi HSK 1-4) ---
  Future<String> getApiKey() async => (await _prefs.getString(_keyApiKey)) ?? '';

  Future<void> saveApiKey(String key) async => await _prefs.setString(_keyApiKey, key.trim());

  Future<Set<String>> getMasteredIds() async {
    final list = await _prefs.getStringList(_keyMastered);
    return list?.toSet() ?? <String>{};
  }

  Future<void> toggleMastered(String id) async {
    final current = await getMasteredIds();
    if (current.contains(id)) {
      current.remove(id);
    } else {
      current.add(id);
    }
    await _prefs.setStringList(_keyMastered, current.toList());
  }

  Future<Set<int>> getPassedExams() async {
    final list = await _prefs.getStringList(_keyPassedExams);
    return list?.map((e) => int.tryParse(e) ?? 0).where((e) => e > 0).toSet() ?? <int>{};
  }

  Future<void> markExamPassed(int hskLevel) async {
    final current = await getPassedExams();
    current.add(hskLevel);
    await _prefs.setStringList(_keyPassedExams, current.map((e) => e.toString()).toList());
  }

  Future<bool> getFreeMode() async => (await _prefs.getBool(_keyFreeMode)) ?? false;

  Future<void> setFreeMode(bool enabled) async => await _prefs.setBool(_keyFreeMode, enabled);

  // --- Gemini AI Bot Adaptif HSK 1 - HSK 4 ---
  Future<String> chatWithGemini({
    required List<Map<String, String>> history,
    required String userMessage,
    required int targetHskLevel,
  }) async {
    final apiKey = await getApiKey();
    if (apiKey.isEmpty) {
      throw Exception('API Key Gemini belum diisi. Silakan tempel di tab Atur.');
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey',
    );

    final contents = <Map<String, dynamic>>[];
    for (final msg in history) {
      contents.add({
        'role': msg['role'] == 'user' ? 'user' : 'model',
        'parts': [
          {'text': msg['text'] ?? ''}
        ],
      });
    }
    contents.add({
      'role': 'user',
      'parts': [
        {'text': userMessage}
      ],
    });

    final levelGuideline = switch (targetHskLevel) {
      1 => 'Level HSK 1 (Pemula): pakai kalimat sangat pendek, kosakata dasar, wajib beri Pinyin & arti Bahasa Indonesia.',
      2 => 'Level HSK 2: pakai kalimat sehari-hari dengan pola 比/过/虽然...但是..., beri Pinyin & arti Bahasa Indonesia.',
      3 => 'Level HSK 3: pakai kalimat majemuk pola 把/被/如果...就.../越...越..., beri Pinyin & arti Bahasa Indonesia.',
      _ => 'Level HSK 4 (Menengah): pakai bahasa natural & konjungsi 不仅...而且.../不管...都.../既然...就..., beri Pinyin ringkas & terjemahan/koreksi dalam Bahasa Indonesia.',
    };

    final payload = {
      'systemInstruction': {
        'parts': [
          {
            'text': 'Kamu adalah guru bahasa Mandarin ramah untuk pelajar berbahasa Indonesia. '
                'Sesuaikan materi dengan $levelGuideline\n'
                'Format balasan ringkas:\n'
                '1) Balasan Mandarin (Hanzi)\n'
                '2) Pinyin: ...\n'
                '3) Arti: ...\n'
                '4) Koreksi/Tips singkat Bahasa Indonesia + ajukan 1 pertanyaan lanjutan sesuai level HSK $targetHskLevel.'
          }
        ]
      },
      'contents': contents,
      'generationConfig': {
        'temperature': 0.7,
        'maxOutputTokens': 600,
      }
    };

    final response = await http
        .post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 25));

    if (response.statusCode != 200) {
      throw Exception('Gagal menghubungi Gemini (${response.statusCode}): ${response.body}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) {
      throw Exception('Respons AI kosong.');
    }
    final parts = candidates[0]['content']['parts'] as List<dynamic>;
    return parts.map((e) => e['text']?.toString() ?? '').join('\n').trim();
  }
}
