class PinyinItem {
  final String symbol;
  final String category;
  final String soundGuide;
  final String exampleHanzi;
  final String examplePinyin;
  final String meaning;

  const PinyinItem({
    required this.symbol,
    required this.category,
    required this.soundGuide,
    required this.exampleHanzi,
    required this.examplePinyin,
    required this.meaning,
  });
}

class ToneItem {
  final int toneNumber;
  final String name;
  final String contour;
  final String description;
  final String exampleHanzi;
  final String examplePinyin;
  final String meaning;

  const ToneItem({
    required this.toneNumber,
    required this.name,
    required this.contour,
    required this.description,
    required this.exampleHanzi,
    required this.examplePinyin,
    required this.meaning,
  });
}

class LessonPhrase {
  final String id;
  final int hskLevel;
  final String grammarTag;
  final String hanzi;
  final String pinyin;
  final String meaning;
  final String note;

  const LessonPhrase({
    required this.id,
    required this.hskLevel,
    required this.grammarTag,
    required this.hanzi,
    required this.pinyin,
    required this.meaning,
    required this.note,
  });
}

class QuizQuestion {
  final int hskLevel;
  final String promptHanzi;
  final String promptPinyin;
  final String questionText;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.hskLevel,
    required this.promptHanzi,
    required this.promptPinyin,
    required this.questionText,
    required this.options,
    required this.correctIndex,
  });
}

class RoleplayOption {
  final String hanzi;
  final String pinyin;
  final String meaning;
  final int? nextStepIndex;

  const RoleplayOption({
    required this.hanzi,
    required this.pinyin,
    required this.meaning,
    required this.nextStepIndex,
  });
}

class RoleplayStep {
  final String botHanzi;
  final String botPinyin;
  final String botMeaning;
  final List<RoleplayOption> options;

  const RoleplayStep({
    required this.botHanzi,
    required this.botPinyin,
    required this.botMeaning,
    required this.options,
  });
}

class RoleplayScenario {
  final int hskLevel;
  final String title;
  final List<RoleplayStep> steps;

  const RoleplayScenario({
    required this.hskLevel,
    required this.title,
    required this.steps,
  });
}

class MandarinData {
  static String levelTitle(int level) {
    switch (level) {
      case 1:
        return 'HSK 1 • Pemula Mutlak';
      case 2:
        return 'HSK 2 • Percakapan Harian';
      case 3:
        return 'HSK 3 • Kalimat Kompleks';
      case 4:
        return 'HSK 4 • Menengah & Opini';
      default:
        return 'HSK $level';
    }
  }

  static const List<PinyinItem> pinyinItems = [
    PinyinItem(symbol: 'b', category: 'Initial', soundGuide: 'Seperti "p" lembut tanpa hembusan', exampleHanzi: '爸爸', examplePinyin: 'bàba', meaning: 'Ayah'),
    PinyinItem(symbol: 'p', category: 'Initial', soundGuide: 'Seperti "p" dengan hembusan angin kuat', exampleHanzi: '朋友', examplePinyin: 'péngyou', meaning: 'Teman'),
    PinyinItem(symbol: 'm', category: 'Initial', soundGuide: 'Sama seperti "m" pada "mama"', exampleHanzi: '妈妈', examplePinyin: 'māma', meaning: 'Ibu'),
    PinyinItem(symbol: 'f', category: 'Initial', soundGuide: 'Sama seperti "f" pada "foto"', exampleHanzi: '饭', examplePinyin: 'fàn', meaning: 'Nasi'),
    PinyinItem(symbol: 'd', category: 'Initial', soundGuide: 'Seperti "t" lembut tanpa hembusan', exampleHanzi: '大', examplePinyin: 'dà', meaning: 'Besar'),
    PinyinItem(symbol: 't', category: 'Initial', soundGuide: 'Seperti "t" dengan hembusan angin kuat', exampleHanzi: '他', examplePinyin: 'tā', meaning: 'Dia'),
    PinyinItem(symbol: 'n', category: 'Initial', soundGuide: 'Sama seperti "n" pada "nasi"', exampleHanzi: '你', examplePinyin: 'nǐ', meaning: 'Kamu'),
    PinyinItem(symbol: 'l', category: 'Initial', soundGuide: 'Sama seperti "l" pada "lama"', exampleHanzi: '来', examplePinyin: 'lái', meaning: 'Datang'),
    PinyinItem(symbol: 'g', category: 'Initial', soundGuide: 'Seperti "k" lembut tanpa hembusan', exampleHanzi: '哥哥', examplePinyin: 'gēge', meaning: 'Kakak lk'),
    PinyinItem(symbol: 'k', category: 'Initial', soundGuide: 'Seperti "k" dengan hembusan angin kuat', exampleHanzi: '看', examplePinyin: 'kàn', meaning: 'Melihat'),
    PinyinItem(symbol: 'h', category: 'Initial', soundGuide: 'Seperti "h" agak serak dari tenggorokan', exampleHanzi: '好', examplePinyin: 'hǎo', meaning: 'Baik'),
    PinyinItem(symbol: 'j', category: 'Initial', soundGuide: 'Seperti "c" lembut (lidah di gigi bawah)', exampleHanzi: '家', examplePinyin: 'jiā', meaning: 'Rumah'),
    PinyinItem(symbol: 'q', category: 'Initial', soundGuide: 'Seperti "c" berhembus kuat ("ch")', exampleHanzi: '去', examplePinyin: 'qù', meaning: 'Pergi'),
    PinyinItem(symbol: 'x', category: 'Initial', soundGuide: 'Seperti "sy" tipis (lidah datar)', exampleHanzi: '谢谢', examplePinyin: 'xièxie', meaning: 'Terima kasih'),
    PinyinItem(symbol: 'zh', category: 'Initial', soundGuide: 'Seperti "j", ujung lidah ditekuk ke atas', exampleHanzi: '中国', examplePinyin: 'Zhōngguó', meaning: 'Tiongkok'),
    PinyinItem(symbol: 'ch', category: 'Initial', soundGuide: 'Seperti "c" berhembus + lidah ke atas', exampleHanzi: '吃', examplePinyin: 'chī', meaning: 'Makan'),
    PinyinItem(symbol: 'sh', category: 'Initial', soundGuide: 'Seperti "sy" + ujung lidah ke atas', exampleHanzi: '水', examplePinyin: 'shuǐ', meaning: 'Air'),
    PinyinItem(symbol: 'r', category: 'Initial', soundGuide: 'Antara "r" Inggris dan "z" tanpa getar', exampleHanzi: '人', examplePinyin: 'rén', meaning: 'Orang'),
    PinyinItem(symbol: 'z', category: 'Initial', soundGuide: 'Seperti "dz/ts" lembut di belakang gigi', exampleHanzi: '再见', examplePinyin: 'zàijiàn', meaning: 'Sampai jumpa'),
    PinyinItem(symbol: 'c', category: 'Initial', soundGuide: 'Seperti "ts" dengan hembusan kuat', exampleHanzi: '菜', examplePinyin: 'cài', meaning: 'Masakan'),
    PinyinItem(symbol: 's', category: 'Initial', soundGuide: 'Sama seperti "s" pada "satu"', exampleHanzi: '三', examplePinyin: 'sān', meaning: 'Tiga'),
    PinyinItem(symbol: 'a', category: 'Final', soundGuide: 'Seperti "a" terbuka lebar', exampleHanzi: '八', examplePinyin: 'bā', meaning: 'Delapan'),
    PinyinItem(symbol: 'o', category: 'Final', soundGuide: 'Seperti "uo" bibir bulat', exampleHanzi: '我', examplePinyin: 'wǒ', meaning: 'Saya'),
    PinyinItem(symbol: 'e', category: 'Final', soundGuide: 'Seperti "e" pada "elang" agak dalam', exampleHanzi: '喝', examplePinyin: 'hē', meaning: 'Minum'),
    PinyinItem(symbol: 'i', category: 'Final', soundGuide: 'Seperti "i" pada "ibu"', exampleHanzi: '一', examplePinyin: 'yī', meaning: 'Satu'),
    PinyinItem(symbol: 'u', category: 'Final', soundGuide: 'Seperti "u" pada "buku"', exampleHanzi: '五', examplePinyin: 'wǔ', meaning: 'Lima'),
    PinyinItem(symbol: 'ü', category: 'Final', soundGuide: 'Bibir bentuk "u", bunyikan "i"', exampleHanzi: '女', examplePinyin: 'nǚ', meaning: 'Perempuan'),
    PinyinItem(symbol: 'ai', category: 'Final', soundGuide: 'Seperti "ai" pada "sampai"', exampleHanzi: '爱', examplePinyin: 'ài', meaning: 'Cinta'),
    PinyinItem(symbol: 'ao', category: 'Final', soundGuide: 'Seperti "au" pada "kalau"', exampleHanzi: '好', examplePinyin: 'hǎo', meaning: 'Baik'),
    PinyinItem(symbol: 'ang', category: 'Final', soundGuide: 'Seperti "ang" pada "datang"', exampleHanzi: '忙', examplePinyin: 'máng', meaning: 'Sibuk'),
  ];

  static const List<ToneItem> toneItems = [
    ToneItem(toneNumber: 1, name: 'Nada 1 (Datar Tinggi)', contour: '55  ───', description: 'Tinggi dan datar stabil dari awal sampai akhir.', exampleHanzi: '妈', examplePinyin: 'mā', meaning: 'Ibu'),
    ToneItem(toneNumber: 2, name: 'Nada 2 (Naik)', contour: '35  ╱', description: 'Naik dari sedang ke tinggi seperti intonasi bertanya.', exampleHanzi: '麻', examplePinyin: 'má', meaning: 'Rami'),
    ToneItem(toneNumber: 3, name: 'Nada 3 (Turun-Naik)', contour: '214  ╲╱', description: 'Turun rendah dulu di tenggorokan lalu naik.', exampleHanzi: '马', examplePinyin: 'mǎ', meaning: 'Kuda'),
    ToneItem(toneNumber: 4, name: 'Nada 4 (Turun Tajam)', contour: '51  ╲', description: 'Jatuh cepat dan tegas dari tinggi ke rendah.', exampleHanzi: '骂', examplePinyin: 'mà', meaning: 'Memarahi'),
    ToneItem(toneNumber: 0, name: 'Nada Netral', contour: '• (ringan)', description: 'Diucapkan pendek, ringan, tanpa tekanan.', exampleHanzi: '吗', examplePinyin: 'ma', meaning: 'Partikel tanya'),
  ];

  static const List<LessonPhrase> readingLessons = [
    // HSK 1
    LessonPhrase(id: 'h1_1', hskLevel: 1, grammarTag: 'Sapaan', hanzi: '你好！你叫什么名字？', pinyin: 'Nǐ hǎo! Nǐ jiào shénme míngzi?', meaning: 'Halo! Siapa nama kamu?', note: 'jiào = dipanggil, shénme = apa.'),
    LessonPhrase(id: 'h1_2', hskLevel: 1, grammarTag: 'Kata 是 (shì)', hanzi: '我是印度尼西亚人。', pinyin: 'Wǒ shì Yìndùníxīyà rén.', meaning: 'Saya orang Indonesia.', note: 'A + 是 + B untuk menyatakan identitas.'),
    LessonPhrase(id: 'h1_3', hskLevel: 1, grammarTag: 'Partikel 吗 (ma)', hanzi: '你今天忙吗？我今天很忙。', pinyin: 'Nǐ jīntiān máng ma? Wǒ jīntiān hěn máng.', meaning: 'Apakah kamu sibuk hari ini? Hari ini saya sangat sibuk.', note: 'Tambahkan "ma" di akhir untuk tanya ya/tidak.'),
    LessonPhrase(id: 'h1_4', hskLevel: 1, grammarTag: 'Keinginan 想', hanzi: '我想喝一杯热茶。', pinyin: 'Wǒ xiǎng hē yì bēi rè chá.', meaning: 'Saya ingin minum segelas teh panas.', note: 'xiǎng = ingin, bēi = satuan gelas.'),
    LessonPhrase(id: 'h1_5', hskLevel: 1, grammarTag: 'Angka & Harga', hanzi: '这个苹果多少钱？五块钱。', pinyin: 'Zhège píngguǒ duōshao qián? Wǔ kuài qián.', meaning: 'Apel ini berapa harganya? Lima yuan.', note: 'duōshao qián = berapa uang.'),
    LessonPhrase(id: 'h1_6', hskLevel: 1, grammarTag: 'Lokasi 在 (zài)', hanzi: '我的好朋友在学校学习。', pinyin: 'Wǒ de hǎo péngyou zài xuéxiào xuéxí.', meaning: 'Teman baik saya belajar di sekolah.', note: 'Pola: Subjek + 在 + Tempat + Aktivitas.'),
    LessonPhrase(id: 'h1_7', hskLevel: 1, grammarTag: 'Kemampuan 会', hanzi: '你会说一点儿汉语吗？', pinyin: 'Nǐ huì shuō yìdiǎnr Hànyǔ ma?', meaning: 'Apakah kamu bisa bicara sedikit Mandarin?', note: 'huì = bisa (keterampilan yang dipelajari).'),
    LessonPhrase(id: 'h1_8', hskLevel: 1, grammarTag: 'Penyelamat', hanzi: '对不起，我听不懂，请再说一遍。', pinyin: 'Duìbuqǐ, wǒ tīngbudǒng, qǐng zài shuō yí biàn.', meaning: 'Maaf saya tidak paham, tolong ulangi sekali lagi.', note: 'Frasa wajib pemula saat lawan bicara terlalu cepat.'),

    // HSK 2
    LessonPhrase(id: 'h2_1', hskLevel: 2, grammarTag: 'Perbandingan 比', hanzi: '今天比昨天更冷一点儿。', pinyin: 'Jīntiān bǐ zuótiān gèng lěng yìdiǎnr.', meaning: 'Hari ini sedikit lebih dingin dibanding kemarin.', note: 'Pola perbandingan: A + 比 + B + Kata Sifat.'),
    LessonPhrase(id: 'h2_2', hskLevel: 2, grammarTag: 'Pengalaman 过', hanzi: '我去过北京，非常喜欢那里。', pinyin: 'Wǒ qùguo Běijīng, fēicháng xǐhuan nàlǐ.', meaning: 'Saya pernah pergi ke Beijing, sangat suka di sana.', note: 'Kata kerja + 过 menyatakan pernah mengalami.'),
    LessonPhrase(id: 'h2_3', hskLevel: 2, grammarTag: 'Sedang 正在', hanzi: '哥哥正在房间里听音乐呢。', pinyin: 'Gēge zhèngzài fángjiān lǐ tīng yīnyuè ne.', meaning: 'Kakak sedang mendengarkan musik di kamar.', note: '正在 ... 呢 menunjukkan aksi sedang berlangsung.'),
    LessonPhrase(id: 'h2_4', hskLevel: 2, grammarTag: 'Saran 吧 (ba)', hanzi: '时间不早了，我们坐出租车回家吧。', pinyin: 'Shíjiān bù zǎo le, wǒmen zuò chūzūchē huíjiā ba.', meaning: 'Sudah larut, ayo kita naik taksi pulang.', note: '吧 di akhir kalimat berfungsi mengajak/saran.'),
    LessonPhrase(id: 'h2_5', hskLevel: 2, grammarTag: 'Jarak 离 (lí)', hanzi: '我家离公司很近，走路十分钟就到。', pinyin: 'Wǒ jiā lí gōngsī hěn jìn, zǒulù shí fēnzhōng jiù dào.', meaning: 'Rumahku dekat dari kantor, jalan kaki 10 menit sampai.', note: 'A + 离 + B + 远/近 untuk menyatakan jarak.'),
    LessonPhrase(id: 'h2_6', hskLevel: 2, grammarTag: 'Bantu 帮 (bāng)', hanzi: '你能帮我找一下我的手机吗？', pinyin: 'Nǐ néng bāng wǒ zhǎo yíxià wǒ de shǒujī ma?', meaning: 'Bisakah kamu bantu saya mencari HP saya sebentar?', note: '一下 setelah kata kerja memberi kesan santai/sebentar.'),
    LessonPhrase(id: 'h2_7', hskLevel: 2, grammarTag: 'Meskipun 虽然…但是', hanzi: '虽然汉字有点儿难，但是很有意思。', pinyin: 'Suīrán Hànzì yǒudiǎnr nán, dànshì hěn yǒu yìsi.', meaning: 'Meskipun Hanzi agak sulit, tetapi sangat menarik.', note: 'Pasangan kata hubung wajib: 虽然...但是...'),
    LessonPhrase(id: 'h2_8', hskLevel: 2, grammarTag: 'Sebab 因为…所以', hanzi: '因为今天下雨，所以我没去跑步。', pinyin: 'Yīnwèi jīntiān xiàyǔ, suǒyǐ wǒ méi qù pǎobù.', meaning: 'Karena hari ini hujan, jadi saya tidak pergi lari.', note: 'Gunakan 没 (bukan 不) untuk menyangkal kejadian lampau.'),

    // HSK 3
    LessonPhrase(id: 'h3_1', hskLevel: 3, grammarTag: 'Struktur 把 (bǎ)', hanzi: '请把窗户关上，外面风太大了。', pinyin: 'Qǐng bǎ chuānghu guānshàng, wàimiàn fēng tài dà le.', meaning: 'Tolong tutup jendelanya, angin di luar terlalu kencang.', note: '把 menaruh objek sebelum kata kerja yang memindah/mengubahnya.'),
    LessonPhrase(id: 'h3_2', hskLevel: 3, grammarTag: 'Pasif 被 (bèi)', hanzi: '我的伞不小心被朋友拿走了。', pinyin: 'Wǒ de sǎn bù xiǎoxīn bèi péngyou názǒu le.', meaning: 'Payungku tidak sengaja terbawa oleh teman.', note: 'A + 被 + Pelaku + Kata Kerja = kalimat pasif.'),
    LessonPhrase(id: 'h3_3', hskLevel: 3, grammarTag: 'Syarat 如果…就', hanzi: '如果你有空的话，我们就一起去看电影。', pinyin: 'Rúguǒ nǐ yǒukòng dehuà, wǒmen jiù yìqǐ qù kàn diànyǐng.', meaning: 'Jika kamu ada waktu luang, kita pergi nonton film bersama.', note: '如果...的话, ...就... = Jika..., maka...'),
    LessonPhrase(id: 'h3_4', hskLevel: 3, grammarTag: 'Kecuali 除了…以外', hanzi: '除了中文以外，他还会说英语和印尼语。', pinyin: 'Chúle Zhōngwén yǐwài, tā hái huì shuō Yīngyǔ hé Yìnníyǔ.', meaning: 'Selain Mandarin, dia juga bisa bicara Inggris dan Indonesia.', note: '除了...以外，...还... = Selain..., juga...'),
    LessonPhrase(id: 'h3_5', hskLevel: 3, grammarTag: 'Semakin 越…越…', hanzi: '你练习得越多，说得就越流利。', pinyin: 'Nǐ liànxí de yuè duō, shuō de jiù yuè liúlì.', meaning: 'Semakin banyak kamu berlatih, semakin lancar bicaranya.', note: '越 A 越 B = Semakin A, semakin B.'),
    LessonPhrase(id: 'h3_6', hskLevel: 3, grammarTag: 'Baru Saja 刚', hanzi: '我刚搬到这个城市，还不太熟悉环境。', pinyin: 'Wǒ gāng bāndào zhège chéngshì, hái bú tài shúxī huánjìng.', meaning: 'Saya baru saja pindah ke kota ini, belum terlalu akrab dengan lingkungannya.', note: '刚 (kata keterangan waktu) diletakkan sebelum kata kerja.'),
    LessonPhrase(id: 'h3_7', hskLevel: 3, grammarTag: 'Arah 拿出来', hanzi: '请大家把书拿出来，翻到第十页。', pinyin: 'Qǐng dàjiā bǎ shū náchūlái, fāndào dì shí yè.', meaning: 'Silakan semuanya keluarkan buku, buka ke halaman 10.', note: '出来 = arah keluar menuju pembicara.'),
    LessonPhrase(id: 'h3_8', hskLevel: 3, grammarTag: 'Selesai 完成补语', hanzi: '今天的作业我终于写完了，可以休息了。', pinyin: 'Jīntiān de zuòyè wǒ zhōngyú xiěwán le, kěyǐ xiūxi le.', meaning: 'PR hari ini akhirnya selesai kutulis, boleh istirahat.', note: 'Kata kerja + 完 menyatakan aksi selesai tuntas.'),

    // HSK 4
    LessonPhrase(id: 'h4_1', hskLevel: 4, grammarTag: 'Opini 在我看来', hanzi: '在我看来，养成每天阅读的习惯非常重要。', pinyin: 'Zài wǒ kànlái, yǎngchéng měitiān yuèdú de xíguàn fēicháng zhòngyào.', meaning: 'Menurut pandangan saya, membentuk kebiasaan membaca tiap hari sangat penting.', note: 'Frasa elegan HSK 4 untuk membuka pendapat pribadi.'),
    LessonPhrase(id: 'h4_2', hskLevel: 4, grammarTag: 'Tidak Peduli 不管…都', hanzi: '不管遇到什么困难，我们都应该坚持下去。', pinyin: 'Bùguǎn yùdào shénme kùnnan, wǒmen dōu yīnggāi jiānchí xiàqù.', meaning: 'Tidak peduli kesulitan apa yang ditemui, kita semua harus terus bertahan.', note: '不管 + kata tanya ..., ...都... = Tak peduli..., tetap...'),
    LessonPhrase(id: 'h4_3', hskLevel: 4, grammarTag: 'Bukan Hanya 不仅…而且', hanzi: '这种学习方法不仅省时间，而且效果很好。', pinyin: 'Zhè zhǒng xuéxí fāngfǎ bùjǐn shěng shíjiān, érqiě xiàoguǒ hěn hǎo.', meaning: 'Metode belajar ini bukan hanya hemat waktu, melainkan hasilnya juga bagus.', note: '不仅...而且... sangat sering muncul di bacaan HSK 4.'),
    LessonPhrase(id: 'h4_4', hskLevel: 4, grammarTag: 'Mumpung/Karena 既然…就', hanzi: '既然大家都同意这个计划，那我们就马上开始吧。', pinyin: 'Jìrán dàjiā dōu tóngyì zhège jìhuà, nà wǒmen jiù mǎshàng kāishǐ ba.', meaning: 'Karena semua sudah setuju rencana ini, kalau begitu ayo langsung mulai.', note: '既然 dipakai untuk fakta yang sudah jelas disepakati.'),
    LessonPhrase(id: 'h4_5', hskLevel: 4, grammarTag: 'Terhadap 对…来说', hanzi: '对我来说，和母语者交流是提高口语最好的办法。', pinyin: 'Duì wǒ láishuō, hé mǔyǔzhě jiāoliú shì tígāo kǒuyǔ zuì hǎo de bànfǎ.', meaning: 'Bagi saya, berinteraksi dengan penutur asli adalah cara terbaik meningkatkan lisan.', note: '对 [Subjek] 来说 = Bagi [Subjek].'),
    LessonPhrase(id: 'h4_6', hskLevel: 4, grammarTag: 'Bahkan 连…也/都', hanzi: '他工作太忙了，连吃午饭的时间都没有。', pinyin: 'Tā gōngzuò tài máng le, lián chī wǔfàn de shíjiān dōu méiyǒu.', meaning: 'Dia terlalu sibuk kerja, bahkan waktu makan siang pun tidak punya.', note: '连 + hal ekstrem + 都/也 untuk menekankan kalimat.'),
    LessonPhrase(id: 'h4_7', hskLevel: 4, grammarTag: 'Sebaliknya 反而', hanzi: '听了他的解释，我不但没生气，反而觉得很感动。', pinyin: 'Tīngle tā de jiěshì, wǒ búdàn méi shēngqì, fǎn\'ér juéde hěn gǎndòng.', meaning: 'Mendengar penjelasannya, saya bukan cuma tak marah, justru merasa terharu.', note: '反而 menunjukkan hasil berlawanan dari dugaan.'),
    LessonPhrase(id: 'h4_8', hskLevel: 4, grammarTag: 'Kesimpulan 总之', hanzi: '总之，只要肯努力，就没有学不会的知识。', pinyin: 'Zǒngzhī, zhǐyào kěn nǔlì, jiù méiyǒu xuébuhuì de zhīshi.', meaning: 'Singkatnya, asalkan mau berusaha, tidak ada ilmu yang tak bisa dipelajari.', note: '总之 = Singkatnya; 只要...就... = Asalkan..., maka...'),
  ];

  static const List<QuizQuestion> levelQuizzes = [
    // HSK 1
    QuizQuestion(hskLevel: 1, promptHanzi: '我是印度尼西亚人。', promptPinyin: 'Wǒ shì Yìndùníxīyà rén.', questionText: 'Apa arti kata "是 (shì)" dalam kalimat di atas?', options: ['Pergi', 'Adalah', 'Ingin', 'Di / Pada'], correctIndex: 1),
    QuizQuestion(hskLevel: 1, promptHanzi: '你今天忙___？', promptPinyin: 'Nǐ jīntiān máng ___?', questionText: 'Partikel apa yang tepat untuk bertanya "Apakah kamu sibuk hari ini?"', options: ['的 (de)', '吗 (ma)', '了 (le)', '在 (zài)'], correctIndex: 1),
    QuizQuestion(hskLevel: 1, promptHanzi: '我想喝一杯热茶。', promptPinyin: 'Wǒ xiǎng hē yì bēi rè chá.', questionText: 'Apa arti kalimat tersebut?', options: ['Saya sudah makan nasi', 'Saya ingin minum segelas teh panas', 'Saya tidak suka kopi', 'Saya mau pulang ke rumah'], correctIndex: 1),
    QuizQuestion(hskLevel: 1, promptHanzi: '对不起，我听不懂。', promptPinyin: 'Duìbuqǐ, wǒ tīngbudǒng.', questionText: 'Kapan kalimat ini digunakan?', options: ['Saat tidak mengerti ucapan lawan bicara', 'Saat menawar harga barang', 'Saat memesan makanan', 'Saat mengucapkan selamat pagi'], correctIndex: 0),

    // HSK 2
    QuizQuestion(hskLevel: 2, promptHanzi: '今天___昨天冷。', promptPinyin: 'Jīntiān ___ zuótiān lěng.', questionText: 'Kata apa yang digunakan untuk membandingkan "Hari ini lebih dingin dari kemarin"?', options: ['在 (zài)', '被 (bèi)', '比 (bǐ)', '离 (lí)'], correctIndex: 2),
    QuizQuestion(hskLevel: 2, promptHanzi: '我去过北京。', promptPinyin: 'Wǒ qùguo Běijīng.', questionText: 'Apa fungsi "过 (guo)" setelah kata kerja 去?', options: ['Menyatakan sedang berlangsung', 'Menyatakan pernah mengalami', 'Menyatakan perintah', 'Menyatakan masa depan'], correctIndex: 1),
    QuizQuestion(hskLevel: 2, promptHanzi: '虽然汉字有点儿难，___很有意思。', promptPinyin: 'Suīrán Hànzì yǒudiǎnr nán, ___ hěn yǒu yìsi.', questionText: 'Pasangan tepat untuk "虽然 (suīrán)" adalah...', options: ['所以 (suǒyǐ)', '但是 (dànshì)', '因为 (yīnwèi)', '而且 (érqiě)'], correctIndex: 1),
    QuizQuestion(hskLevel: 2, promptHanzi: '因为下雨，所以我没去跑步。', promptPinyin: 'Yīnwèi xiàyǔ, suǒyǐ wǒ méi qù pǎobù.', questionText: 'Mengapa memakai "没" bukan "不" sebelum 去?', options: ['Karena kalimat tanya', 'Karena menyangkal kejadian yang sudah lewat', 'Karena kata sifat', 'Karena bentuk perintah'], correctIndex: 1),

    // HSK 3
    QuizQuestion(hskLevel: 3, promptHanzi: '请___窗户关上。', promptPinyin: 'Qǐng ___ chuānghu guānshàng.', questionText: 'Struktur aktif yang mengedepankan objek "窗户" memakai...', options: ['把 (bǎ)', '被 (bèi)', '比 (bǐ)', '过 (guo)'], correctIndex: 0),
    QuizQuestion(hskLevel: 3, promptHanzi: '我的伞被朋友拿走了。', promptPinyin: 'Wǒ de sǎn bèi péngyou názǒu le.', questionText: 'Apa arti kalimat pasif ini?', options: ['Saya meminjamkan payung ke teman', 'Payung saya terbawa oleh teman', 'Teman saya membeli payung baru', 'Payung itu ada di rumah teman'], correctIndex: 1),
    QuizQuestion(hskLevel: 3, promptHanzi: '你练习得越___，说得就越流利。', promptPinyin: 'Nǐ liànxí de yuè ___, shuō de jiù yuè liúlì.', questionText: 'Kata yang tepat untuk "Semakin banyak berlatih, semakin lancar"?', options: ['少 (shǎo)', '慢 (màn)', '多 (duō)', '贵 (guì)'], correctIndex: 2),
    QuizQuestion(hskLevel: 3, promptHanzi: '除了中文以外，他还会说英语。', promptPinyin: 'Chúle Zhōngwén yǐwài, tā hái huì shuō Yīngyǔ.', questionText: 'Apa makna pola "除了...以外，...还..."?', options: ['Kecuali..., tidak ada yang...', 'Selain..., juga...', 'Walaupun..., tetap...', 'Karena..., maka...'], correctIndex: 1),

    // HSK 4
    QuizQuestion(hskLevel: 4, promptHanzi: '这种学习方法不仅省时间，___效果很好。', promptPinyin: 'Zhè zhǒng xuéxí fāngfǎ bùjǐn shěng shíjiān, ___ xiàoguǒ hěn hǎo.', questionText: 'Pasangan kata hubung untuk "不仅 (bùjǐn)" adalah...', options: ['但是 (dànshì)', '而且 (érqiě)', '所以 (suǒyǐ)', '或者 (huòzhě)'], correctIndex: 1),
    QuizQuestion(hskLevel: 4, promptHanzi: '不管遇到什么困难，我们___应该坚持。', promptPinyin: 'Bùguǎn yùdào shénme kùnnan, wǒmen ___ yīnggāi jiānchí.', questionText: 'Pelengkap wajib pola "不管..." adalah...', options: ['才 (cái)', '都 (dōu)', '被 (bèi)', '吗 (ma)'], correctIndex: 1),
    QuizQuestion(hskLevel: 4, promptHanzi: '他忙得连吃饭的时间都没有。', promptPinyin: 'Tā máng de lián chīfàn de shíjiān dōu méiyǒu.', questionText: 'Apa arti pola "连...都..." dalam kalimat ini?', options: ['Bahkan waktu makan pun tidak punya', 'Selalu makan tepat waktu', 'Lebih suka makan daripada kerja', 'Baru saja selesai makan'], correctIndex: 0),
    QuizQuestion(hskLevel: 4, promptHanzi: '听了他的解释，我不但没生气，反而觉得很感动。', promptPinyin: 'Tīngle tā de jiěshì, wǒ búdàn méi shēngqì, fǎn\'ér juéde hěn gǎndòng.', questionText: 'Apa fungsi kata "反而 (fǎn\'ér)"?', options: ['Menunjukkan hasil berlawanan dari dugaan (justru)', 'Menyatakan urutan waktu pertama', 'Menyatakan alasan pribadi', 'Menandai pertanyaan retoris'], correctIndex: 0),
  ];

  static const List<RoleplayScenario> roleplayScenarios = [
    RoleplayScenario(
      hskLevel: 1,
      title: 'HSK 1 • Perkenalan Pertama',
      steps: [
        RoleplayStep(
          botHanzi: '你好！我叫小美。你叫什么名字？',
          botPinyin: 'Nǐ hǎo! Wǒ jiào Xiǎoměi. Nǐ jiào shénme míngzi?',
          botMeaning: 'Halo! Nama saya Xiaomei. Siapa nama kamu?',
          options: [
            RoleplayOption(hanzi: '你好！我叫安迪。我是印尼人。', pinyin: 'Nǐ hǎo! Wǒ jiào Āndí. Wǒ shì Yìnní rén.', meaning: 'Halo! Nama saya Andi. Saya orang Indonesia.', nextStepIndex: 1),
          ],
        ),
        RoleplayStep(
          botHanzi: '很高兴认识你！你学习汉语多久了？',
          botPinyin: 'Hěn gāoxìng rènshi nǐ! Nǐ xuéxí Hànyǔ duōjiǔ le?',
          botMeaning: 'Senang berkenalan denganmu! Sudah berapa lama belajar Mandarin?',
          options: [
            RoleplayOption(hanzi: '我刚开始学习，只会说一点儿。', pinyin: 'Wǒ gāng kāishǐ xuéxí, zhǐ huì shuō yìdiǎnr.', meaning: 'Saya baru mulai belajar, hanya bisa bicara sedikit.', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      hskLevel: 2,
      title: 'HSK 2 • Bertanya Arah & Cuaca',
      steps: [
        RoleplayStep(
          botHanzi: '今天比昨天冷多了，你去过那个新书店吗？',
          botPinyin: 'Jīntiān bǐ zuótiān lěng duō le, nǐ qùguo nàge xīn shūdiàn ma?',
          botMeaning: 'Hari ini jauh lebih dingin dari kemarin, kamu sudah pernah ke toko buku baru itu?',
          options: [
            RoleplayOption(hanzi: '我还没去过，请问离这里远吗？', pinyin: 'Wǒ hái méi qùguo, qǐngwèn lí zhèlǐ yuǎn ma?', meaning: 'Saya belum pernah pergi, permisi apakah jauh dari sini?', nextStepIndex: 1),
          ],
        ),
        RoleplayStep(
          botHanzi: '很近，走路十分钟就到了。我们一起去吧！',
          botPinyin: 'Hěn jìn, zǒulù shí fēnzhōng jiù dào le. Wǒmen yìqǐ qù ba!',
          botMeaning: 'Sangat dekat, jalan kaki 10 menit sampai. Ayo pergi bersama!',
          options: [
            RoleplayOption(hanzi: '太好了！虽然有点冷，但是走路很舒服。', pinyin: 'Tài hǎo le! Suīrán yǒudiǎn lěng, dànshì zǒulù hěn shūfu.', meaning: 'Bagus sekali! Meski agak dingin, jalan kaki sangat nyaman.', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      hskLevel: 3,
      title: 'HSK 3 • Persiapan Ujian & Rencana',
      steps: [
        RoleplayStep(
          botHanzi: '下个月就要考试了，如果你有空，我们一起复习吧？',
          botPinyin: 'Xià ge yuè jiù yào kǎoshì le, rúguǒ nǐ yǒukòng, wǒmen yìqǐ fùxí ba?',
          botMeaning: 'Bulan depan sudah ujian, kalau kamu ada waktu, ayo kita review bersama?',
          options: [
            RoleplayOption(hanzi: '好啊！我刚把作业写完，除了听力以外，我还想练口语。', pinyin: 'Hǎo a! Wǒ gāng bǎ zuòyè xiěwán, chúle tīnglì yǐwài, wǒ hái xiǎng liàn kǒuyǔ.', meaning: 'Boleh! Saya baru selesai menulis PR, selain listening saya juga mau latihan speaking.', nextStepIndex: 1),
          ],
        ),
        RoleplayStep(
          botHanzi: '没问题，我们练习得越多，考得就越好！',
          botPinyin: 'Méi wèntí, wǒmen liànxí de yuè duō, kǎo de jiù yuè hǎo!',
          botMeaning: 'Tidak masalah, semakin banyak kita berlatih, nilai ujiannya semakin bagus!',
          options: [
            RoleplayOption(hanzi: '同意！我先把词典拿出来。', pinyin: 'Tóngyì! Wǒ xiān bǎ cídiǎn náchūlái.', meaning: 'Setuju! Saya keluarkan kamusnya dulu.', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      hskLevel: 4,
      title: 'HSK 4 • Diskusi Kebiasaan Belajar',
      steps: [
        RoleplayStep(
          botHanzi: '你觉得用手机学中文效果怎么样？',
          botPinyin: 'Nǐ juéde yòng shǒujī xué Zhōngwén xiàoguǒ zěnmeyàng?',
          botMeaning: 'Menurutmu bagaimana efektivitas belajar Mandarin memakai HP?',
          options: [
            RoleplayOption(hanzi: '在我看来，这种方法不仅方便，而且不管在哪儿都能练习。', pinyin: 'Zài wǒ kànlái, zhè zhǒng fāngfǎ bùjǐn fāngbiàn, érqiě bùguǎn zài nǎr dōu néng liànxí.', meaning: 'Menurut saya, cara ini bukan hanya praktis, melainkan di mana pun bisa berlatih.', nextStepIndex: 1),
          ],
        ),
        RoleplayStep(
          botHanzi: '说得对！既然这样，那我们每天坚持聊十分钟中文吧。',
          botPinyin: 'Shuō de duì! Jìrán zhèyàng, nà wǒmen měitiān jiānchí liáo shí fēnzhōng Zhōngwén ba.',
          botMeaning: 'Benar juga! Kalau begitu, ayo setiap hari konsisten mengobrol Mandarin 10 menit.',
          options: [
            RoleplayOption(hanzi: '一言为定！只要坚持下去，口语一定会越来越自然。', pinyin: 'Yìyánwéidìng! Zhǐyào jiānchí xiàqù, kǒuyǔ yídìng huì yuèláiyuè zìrán.', meaning: 'Sepakat! Asalkan konsisten, lisan pasti akan semakin natural.', nextStepIndex: null),
          ],
        ),
      ],
    ),
  ];
}
