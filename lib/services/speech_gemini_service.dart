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

  // --- Penyimpanan Lokal ---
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

  // --- Gemini AI Bot (Model Terbaru: gemini-3.5-flash-lite) ---
  Future<String> chatWithGemini({
    required List<Map<String, String>> apiHistory,
    required String userMessage,
    required int targetHskLevel,
  }) async {
    final apiKey = await getApiKey();
    if (apiKey.isEmpty) {
      throw Exception('API Key Gemini belum diisi. Silakan tempel di tab Pengaturan.');
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent?key=$apiKey',
    );

    final contents = <Map<String, dynamic>>[];
    for (final msg in apiHistory) {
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
      _ => 'Level HSK 4 (Menengah): pakai bahasa natural & konjungsi 不仅...而且.../不管...都.../既然...就..., beri Pinyin ringkas & penjelasan Bahasa Indonesia.',
    };

    final payload = {
      'systemInstruction': {
        'parts': [
          {
            'text': 'Kamu adalah guru bahasa Mandarin ramah untuk pelajar berbahasa Indonesia. '
                'Sesuaikan materi dengan $levelGuideline\n'
                'Format balasan ringkas:\n'
                '1) Kalimat Mandarin (Hanzi) di baris pertama\n'
                '2) Pinyin: ...\n'
                '3) Arti: ...\n'
                '4) Koreksi/Tips singkat Bahasa Indonesia + ajukan 1 pertanyaan lanjutan sesuai level HSK $targetHskLevel.'
          }
        ]
      },
      'contents': contents,
      'generationConfig': {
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

  // --- Offline Conversational Voice Engine (Saling Speech Tanpa Internet) ---
  String replyOfflineVoice(String input, int targetHsk) {
    final s = input.toLowerCase().trim();

    if (s.contains('再见') || s.contains('拜拜') || s.contains('明天见') || s.contains('dadah')) {
      return '再见！祝你今天开心，明天继续加油！\n'
          'Pinyin: Zàijiàn! Zhù nǐ jīntiān kāixīn, míngtiān jìxù jiāyóu!\n'
          'Arti: Sampai jumpa! Semoga harimu menyenangkan, besok tetap semangat!';
    }
    if (s.contains('谢谢') || s.contains('感谢') || s.contains('makasih')) {
      return '不客气！很高兴能陪你练习中文。\n'
          'Pinyin: Bú kèqi! Hěn gāoxìng néng péi nǐ liànxí Zhōngwén.\n'
          'Arti: Sama-sama! Senang bisa menemanimu berlatih Mandarin.';
    }
    if (s.contains('你好吗') || s.contains('怎么样') || s.contains('忙吗') || s.contains('kabar')) {
      return '我很好，谢谢！你今天忙不忙？\n'
          'Pinyin: Wǒ hěn hǎo, xièxie! Nǐ jīntiān máng bu máng?\n'
          'Arti: Saya sangat baik, terima kasih! Apakah kamu sibuk hari ini?';
    }
    if (s.contains('你好') || s.contains('您好') || s.contains('早上好') || s.contains('晚上好') || s.contains('halo') || s.contains('hai')) {
      return '你好！很高兴和你聊天。你今天怎么样？\n'
          'Pinyin: Nǐ hǎo! Hěn gāoxìng hé nǐ liáotiān. Nǐ jīntiān zěnmeyàng?\n'
          'Arti: Halo! Senang mengobrol denganmu. Bagaimana kabarmu hari ini?';
    }
    if (s.contains('叫什么') || s.contains('什么名字') || s.contains('siapa nama')) {
      return '我叫小智，是你的离线中文老师。你叫什么名字？\n'
          'Pinyin: Wǒ jiào Xiǎozhì, shì nǐ de líxiàn Zhōngwén lǎoshī. Nǐ jiào shénme míngzi?\n'
          'Arti: Nama saya Xiaozhi, guru Mandarin offlinemu. Siapa nama kamu?';
    }
    if (s.contains('我叫') || s.contains('我是') || s.contains('nama saya')) {
      return '很高兴认识你！你是印度尼西亚人吗？\n'
          'Pinyin: Hěn gāoxìng rènshi nǐ! Nǐ shì Yìndùníxīyà rén ma?\n'
          'Arti: Senang berkenalan denganmu! Apakah kamu orang Indonesia?';
    }
    if (s.contains('印尼') || s.contains('印度尼西亚') || s.contains('中国') || s.contains('哪国')) {
      return '印度尼西亚是个很美丽的国家！你去过中国吗？\n'
          'Pinyin: Yìndùníxīyà shì gè hěn měilì de guójiā! Nǐ qùguo Zhōngguó ma?\n'
          'Arti: Indonesia negara yang sangat indah! Kamu pernah pergi ke Tiongkok?';
    }
    if (s.contains('听不懂') || s.contains('再说一遍') || s.contains('太快') || s.contains('难')) {
      return '没关系！慢慢来。你可以先跟我说：“我会说一点儿中文。”\n'
          'Pinyin: Méi guānxi! Mànmàn lái. Nǐ kěyǐ xiān gēn wǒ shuō: "Wǒ huì shuō yìdiǎnr Zhōngwén."\n'
          'Arti: Tidak apa-apa! Pelan-pelan saja. Coba tirukan: "Saya bisa bicara sedikit Mandarin."';
    }
    if (s.contains('多少钱') || s.contains('太贵') || s.contains('便宜') || s.contains('买')) {
      return '这个一共二十块钱。你要买几个？\n'
          'Pinyin: Zhège yígòng èrshí kuài qián. Nǐ yào mǎi jǐ gè?\n'
          'Arti: Ini totalnya 20 yuan. Kamu mau beli berapa buah?';
    }
    if (s.contains('喝') || s.contains('茶') || s.contains('水') || s.contains('咖啡') || s.contains('吃') || s.contains('饭') || s.contains('饿')) {
      return '我也喜欢！请问你想喝热茶还是冰水？\n'
          'Pinyin: Wǒ yě xǐhuan! Qǐngwèn nǐ xiǎng hē rè chá háishi bīng shuǐ?\n'
          'Arti: Saya juga suka! Permisi kamu mau minum teh panas atau air es?';
    }
    if (s.contains('很忙') || s.contains('累') || s.contains('sibuk') || s.contains('capek')) {
      return '辛苦了！学习虽然重要，但是也要注意休息哦。\n'
          'Pinyin: Xīnkǔ le! Xuéxí suīrán zhòngyào, dànshì yě yào zhùyì xiūxi o.\n'
          'Arti: Semangat ya! Meski belajar penting, tetap harus jaga istirahat.';
    }
    if (s.contains('很好') || s.contains('不错') || s.contains('喜欢') || s.contains('会说') || s.contains('baik')) {
      return '太棒了！那你今天想聊什么？可以问我喝茶、天气或者价钱。\n'
          'Pinyin: Tài bàng le! Nà nǐ jīntiān xiǎng liáo shénme? Kěyǐ wèn wǒ hē chá, tiānqì huòzhě jiàqian.\n'
          'Arti: Hebat! Kamu mau ngobrol soal apa hari ini? Bisa tanya soal minum teh, cuaca, atau harga.';
    }
    if (s.contains('没有') || s.contains('没去') || s.contains('不是') || s.contains('不会') || s.contains('不忙')) {
      return '没关系！我们练习得越多，说得就越流利。现在你想学哪一句？\n'
          'Pinyin: Méi guānxi! Wǒmen liànxí de yuè duō, shuō de jiù yuè liúlì. Xiànzài nǐ xiǎng xué nǎ yí jù?\n'
          'Arti: Tidak masalah! Semakin sering berlatih, semakin lancar. Sekarang mau latihan kalimat yang mana?';
    }
    if (s.contains('天气') || s.contains('冷') || s.contains('热') || s.contains('下雨')) {
      return '今天天气不错，既不太冷也不太热，很适合学习！\n'
          'Pinyin: Jīntiān tiānqì búcuò, jì bú tài lěng yě bú tài rè, hěn shìhé xuéxí!\n'
          'Arti: Cuaca hari ini bagus, tidak terlalu dingin dan tidak terlalu panas, cocok buat belajar!';
    }

    if (targetHsk >= 3) {
      return '我听到了你的话，说得很好！既然你在练习 HSK $targetHsk，试试用“因为…所以…”或者“虽然…但是…”造一个句子吧！\n'
          'Pinyin: Wǒ tīngdào le nǐ de huà, shuō de hěn hǎo! Shìshi yòng "yīnwèi... suǒyǐ..." zào yígè jùzi ba!\n'
          'Arti: Saya dengar ucapanmu ("$input"), bagus! Karena kamu latihan HSK $targetHsk, coba buat 1 kalimat pakai "yīnwèi... suǒyǐ..."!';
    }
    return '我听到了：“$input”。很棒！你也可以试着问我：“你叫什么名字？”或者说：“我想喝茶。”\n'
        'Pinyin: Wǒ tīngdào le: "$input". Hěn bàng! Nǐ kěyǐ wèn wǒ: "Nǐ jiào shénme míngzi?" huòzhě "Wǒ xiǎng hē chá."\n'
        'Arti: Saya mendengar: "$input". Bagus! Coba juga tanya: "Siapa namamu?" atau bilang: "Saya ingin minum teh."';
  }
} 
