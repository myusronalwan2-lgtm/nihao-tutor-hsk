import 'dart:convert';
import 'package:flutter/foundation.dart';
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

  final ValueNotifier<String> langNotifier = ValueNotifier<String>('zh');

  static const _keyLang = 'selected_learning_lang';
  static const _keyApiKey = 'gemini_api_key';
  static const _keyMastered = 'mastered_phrase_ids';
  static const _keyCompletedUnits = 'completed_unit_ids';
  static const _keyPassedExams = 'passed_hsk_exams';
  static const _keyFreeMode = 'free_unlock_all_levels';

  bool _ttsReady = false;
  String _activeTtsLang = '';
  bool _sttInitialized = false;
  String _zhLocaleId = 'zh_CN';
  String _deLocaleId = 'de_DE';

  Future<void> initLanguage() async {
    final saved = await _prefs.getString(_keyLang);
    if (saved == 'zh' || saved == 'de') {
      langNotifier.value = saved!;
    }
  }

  Future<void> setLanguage(String lang) async {
    await stopSpeaking();
    await stopListening();
    langNotifier.value = lang;
    await _prefs.setString(_keyLang, lang);
  }

  Future<void> speak(String text, {bool slow = false, String? lang}) async {
    final code = lang ?? langNotifier.value;
    final ttsLocale = code == 'de' ? 'de-DE' : 'zh-CN';
    if (!_ttsReady || _activeTtsLang != ttsLocale) {
      await _tts.setLanguage(ttsLocale);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      _ttsReady = true;
      _activeTtsLang = ttsLocale;
    }
    await _tts.stop();
    final rate = code == 'de' ? (slow ? 0.34 : 0.48) : (slow ? 0.28 : 0.45);
    await _tts.setSpeechRate(rate);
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
        } else if (id.startsWith('zh') && _zhLocaleId == 'zh_CN') {
          _zhLocaleId = loc.localeId;
        }
        if (id == 'de_de' || id == 'de-de') {
          _deLocaleId = loc.localeId;
        } else if (id.startsWith('de') && _deLocaleId == 'de_DE') {
          _deLocaleId = loc.localeId;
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
    String? lang,
  }) async {
    final ok = await initStt(onStatus: onStatus, onError: onError);
    if (!ok) {
      onError?.call('Mikrofon atau pengenalan suara tidak tersedia.');
      return;
    }
    await _tts.stop();
    final code = lang ?? langNotifier.value;
    await _stt.listen(
      localeId: code == 'de' ? _deLocaleId : _zhLocaleId,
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

  double calculateMatch(String target, String spoken, String lang) {
    if (lang == 'zh') {
      final cleanTarget = target.replaceAll(RegExp(r'[^\u4e00-\u9fff]'), '');
      final cleanSpoken = spoken.replaceAll(RegExp(r'[^\u4e00-\u9fff]'), '');
      if (cleanTarget.isEmpty || cleanSpoken.isEmpty) return 0.0;
      int hits = 0;
      for (int i = 0; i < cleanTarget.length; i++) {
        if (cleanSpoken.contains(cleanTarget[i])) hits++;
      }
      return hits / cleanTarget.length;
    } else {
      String norm(String s) => s
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-zäöüß0-9\s]'), ' ')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      final tWords = norm(target).split(' ').where((w) => w.isNotEmpty).toList();
      final sWords = norm(spoken).split(' ').where((w) => w.isNotEmpty).toSet();
      if (tWords.isEmpty || sWords.isEmpty) return 0.0;
      int hits = 0;
      for (final w in tWords) {
        if (sWords.contains(w)) hits++;
      }
      return hits / tWords.length;
    }
  }

  // --- Penyimpanan Progresi & Pengaturan ---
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

  Future<Set<String>> getCompletedUnits() async {
    final list = await _prefs.getStringList(_keyCompletedUnits);
    return list?.toSet() ?? <String>{};
  }

  Future<void> toggleCompletedUnit(String unitId) async {
    final current = await getCompletedUnits();
    if (current.contains(unitId)) {
      current.remove(unitId);
    } else {
      current.add(unitId);
    }
    await _prefs.setStringList(_keyCompletedUnits, current.toList());
  }

  Future<void> markUnitCompleted(String unitId) async {
    final current = await getCompletedUnits();
    current.add(unitId);
    await _prefs.setStringList(_keyCompletedUnits, current.toList());
  }

  Future<Set<int>> getPassedExams(String lang) async {
    final list = await _prefs.getStringList(_keyPassedExams) ?? <String>[];
    final result = <int>{};
    for (final entry in list) {
      if (entry.startsWith('${lang}_')) {
        final n = int.tryParse(entry.substring(lang.length + 1));
        if (n != null && n >= 0) result.add(n);
      } else if (!entry.contains('_') && lang == 'zh') {
        final n = int.tryParse(entry);
        if (n != null && n >= 0) result.add(n);
      }
    }
    return result;
  }

  Future<void> markExamPassed(String lang, int level) async {
    final list = (await _prefs.getStringList(_keyPassedExams))?.toSet() ?? <String>{};
    list.add('${lang}_$level');
    await _prefs.setStringList(_keyPassedExams, list.toList());
  }

  Future<bool> getFreeMode() async => (await _prefs.getBool(_keyFreeMode)) ?? false;

  Future<void> setFreeMode(bool enabled) async => await _prefs.setBool(_keyFreeMode, enabled);

  // --- Gemini AI Bot Dual-Language (gemini-3.5-flash-lite) ---
  Future<String> chatWithGemini({
    required List<Map<String, String>> apiHistory,
    required String userMessage,
    required int targetLevel,
    required String lang,
  }) async {
    final apiKey = await getApiKey();
    if (apiKey.isEmpty) {
      throw Exception('Kunci API Gemini belum diisi. Silakan tempel di tab Pengaturan.');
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

    final String systemPrompt;
    if (lang == 'de') {
      final levelTag = switch (targetLevel) {
        1 => 'A1 (Pemula: kalimat sederhana, kosakata dasar)',
        2 => 'A2 (Dasar lanjut: Perfekt, Modalverben, weil/dass)',
        3 => 'B1 (Menengah: Nebensatz obwohl/wenn, Passiv, Konjunktiv II)',
        4 => 'B2 (Menengah atas: je...desto, opini formal, Genitiv)',
        _ => 'C1 (Mahir/Akademik: Konjunktiv I, Modalpartikel, Funktionsverbgefüge)',
      };
      systemPrompt = 'Kamu adalah guru bahasa Jerman ramah untuk pelajar berbahasa Indonesia. '
          'Sesuaikan gaya bahasa dengan level $levelTag.\n'
          'Format balasan ringkas:\n'
          '1) Kalimat Bahasa Jerman di baris pertama (hanya teks Jerman agar bisa dibacakan TTS)\n'
          '2) Arti: ...\n'
          '3) Koreksi / Tips Tata Bahasa singkat dalam Bahasa Indonesia + ajukan 1 pertanyaan lanjutan level tersebut.';
    } else {
      final levelTag = switch (targetLevel) {
        1 => 'HSK 1 (Pemula: kalimat sangat pendek, kosakata dasar)',
        2 => 'HSK 2 (Dasar lanjut: pola 比/过/虽然...但是...)',
        3 => 'HSK 3 (Menengah awal: pola 把/被/如果...就.../越...越...)',
        _ => 'HSK 4 (Menengah: bahasa natural, 不仅...而且.../不管...都.../既然...就...)',
      };
      systemPrompt = 'Kamu adalah guru bahasa Mandarin ramah untuk pelajar berbahasa Indonesia. '
          'Sesuaikan materi dengan $levelTag.\n'
          'Format balasan ringkas:\n'
          '1) Kalimat Mandarin (Hanzi) di baris pertama\n'
          '2) Pinyin: ...\n'
          '3) Arti: ...\n'
          '4) Koreksi/Tips singkat Bahasa Indonesia + ajukan 1 pertanyaan lanjutan sesuai level tersebut.';
    }

    final payload = {
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt}
        ]
      },
      'contents': contents,
      'generationConfig': {'maxOutputTokens': 600}
    };

    final response = await http
        .post(url, headers: {'Content-Type': 'application/json'}, body: jsonEncode(payload))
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

  // --- Offline Conversational Voice Engine (Mandarin & Jerman) ---
  String replyOfflineVoice(String input, int targetLevel, String lang) {
    if (lang == 'de') {
      return _replyOfflineGerman(input, targetLevel);
    }
    return _replyOfflineMandarin(input, targetLevel);
  }

  String _replyOfflineGerman(String input, int targetLevel) {
    final s = input.toLowerCase().trim();

    if (s.contains('tschüss') || s.contains('auf wiedersehen') || s.contains('bis morgen') || s.contains('dadah')) {
      return 'Auf Wiedersehen! Viel Erfolg beim Deutschlernen und bis zum nächsten Mal!\n'
          'Arti: Sampai jumpa! Semoga sukses belajar bahasa Jermannya dan sampai ketemu lagi!';
    }
    if (s.contains('danke') || s.contains('vielen dank') || s.contains('makasih')) {
      return 'Gern geschehen! Es freut mich, mit dir auf Deutsch zu sprechen.\n'
          'Arti: Sama-sama! Saya senang bisa berbicara bahasa Jerman denganmu.';
    }
    if (s.contains('wie geht') || s.contains('kabar')) {
      return 'Mir geht es sehr gut, danke! Und wie geht es dir heute?\n'
          'Arti: Kabar saya sangat baik, terima kasih! Bagaimana kabarmu hari ini?';
    }
    if (s.contains('hallo') || s.contains('guten tag') || s.contains('guten morgen') || s.contains('guten abend') || s.contains('halo')) {
      return 'Hallo! Schön, dass du da bist. Wie geht es dir heute?\n'
          'Arti: Halo! Senang kamu di sini. Bagaimana kabarmu hari ini?';
    }
    if (s.contains('wie heißt du') || s.contains('wie heißen sie') || s.contains('siapa nama')) {
      return 'Ich heiße Klara und bin deine Offline-Deutschlehrerin. Wie heißt du?\n'
          'Arti: Nama saya Klara dan saya guru bahasa Jerman offlinemu. Siapa namamu?';
    }
    if (s.contains('ich heiße') || s.contains('mein name') || s.contains('ich bin')) {
      return 'Freut mich, dich kennenzulernen! Woher kommst du und warum lernst du Deutsch?\n'
          'Arti: Senang berkenalan denganmu! Dari mana asalmu dan mengapa kamu belajar bahasa Jerman?';
    }
    if (s.contains('indonesien') || s.contains('deutschland') || s.contains('woher') || s.contains('studieren') || s.contains('arbeiten')) {
      return 'Indonesien ist ein wunderschönes Land! Möchtest du später in Deutschland studieren oder arbeiten?\n'
          'Arti: Indonesia negara yang indah! Apakah nanti kamu ingin kuliah atau bekerja di Jerman?';
    }
    if (s.contains('verstehe nicht') || s.contains('langsamer') || s.contains('schwer')) {
      return 'Kein Problem! Sprechen wir ganz langsam. Sag mir einfach: Ich lerne jeden Tag Deutsch.\n'
          'Arti: Tidak masalah! Ayo bicara pelan-pelan. Coba ucapkan: "Saya belajar Jerman setiap hari."';
    }
    if (s.contains('kaffee') || s.contains('wasser') || s.contains('tee') || s.contains('essen') || s.contains('hunger') || s.contains('durst')) {
      return 'Das klingt lecker! Ich hätte gern eine Tasse Kaffee. Was möchtest du trinken?\n'
          'Arti: Kedengarannya enak! Saya mau secangkir kopi. Kamu ingin minum apa?';
    }
    if (s.contains('wie viel') || s.contains('kostet') || s.contains('teuer') || s.contains('euro')) {
      return 'Das kostet insgesamt zwanzig Euro. Möchtest du bar oder mit Karte bezahlen?\n'
          'Arti: Totalnya dua puluh euro. Kamu mau bayar tunai atau pakai kartu?';
    }
    if (s.contains('wetter') || s.contains('regen') || s.contains('regnet') || s.contains('kalt') || s.contains('warm')) {
      return 'Das Wetter ist heute angenehm, obwohl es etwas windig ist. Gehst du heute noch spazieren?\n'
          'Arti: Cuaca hari ini nyaman, meskipun agak berangin. Apakah hari ini kamu jalan-jalan keluar?';
    }
    if (s.contains('gut') || s.contains('super') || s.contains('toll') || s.contains('ja') || s.contains('baik')) {
      return 'Wunderbar! Je öfter man spricht, desto sicherer wird man. Worüber möchtest du als Nächstes reden?\n'
          'Arti: Luar biasa! Semakin sering berbicara, semakin percaya diri. Mau mengobrol soal apa selanjutnya?';
    }

    if (targetLevel >= 4) {
      return 'Interessanter Punkt! Meiner Meinung nach solltest du das auf Niveau B2/C1 weiter vertiefen. Was denkst du darüber?\n'
          'Arti: Poin menarik ("$input")! Menurutku kamu bisa mendalami ini di level B2/C1. Bagaimana pendapatmu tentang hal itu?';
    }
    return 'Ich habe verstanden: $input. Sehr gut! Versuch mal zu fragen: Wie heißt du? oder Wie viel kostet das?\n'
        'Arti: Saya menangkap: "$input". Bagus! Coba juga tanya: "Wie heißt du?" (Siapa namamu?) atau "Wie viel kostet das?" (Berapa harganya?)';
  }

  String _replyOfflineMandarin(String input, int targetLevel) {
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
    if (s.contains('天气') || s.contains('冷') || s.contains('热') || s.contains('下雨')) {
      return '今天天气不错，既不太冷也不太热，很适合学习！\n'
          'Pinyin: Jīntiān tiānqì búcuò, jì bú tài lěng yě bú tài rè, hěn shìhé xuéxí!\n'
          'Arti: Cuaca hari ini bagus, tidak terlalu dingin dan tidak terlalu panas, cocok buat belajar!';
    }

    if (targetLevel >= 3) {
      return '我听到了你的话，说得很好！既然你在练习 HSK $targetLevel，试试用“因为…所以…”或者“虽然…但是…”造一个句子吧！\n'
          'Pinyin: Wǒ tīngdào le nǐ de huà, shuō de hěn hǎo! Shìshi yòng "yīnwèi... suǒyǐ..." zào yígè jùzi ba!\n'
          'Arti: Saya dengar ucapanmu ("$input"), bagus! Karena kamu latihan HSK $targetLevel, coba buat 1 kalimat pakai "yīnwèi... suǒyǐ..."!';
    }
    return '我听到了：“$input”。很棒！你也可以试着问我：“你叫什么名字？”或者说：“我想喝茶。”\n'
        'Pinyin: Wǒ tīngdào le: "$input". Hěn bàng! Nǐ kěyǐ wèn wǒ: "Nǐ jiào shénme míngzi?" huòzhě "Wǒ xiǎng hē chá."\n'
        'Arti: Saya mendengar: "$input". Bagus! Coba juga tanya: "Siapa namamu?" atau bilang: "Saya ingin minum teh."';
  }
}
