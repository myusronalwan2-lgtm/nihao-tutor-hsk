class CurriculumItem {
  final String id;
  final String hanzi; // Teks target bahasa (Hanzi untuk Mandarin / Teks Jerman)
  final String pinyin; // Pinyin untuk Mandarin / Panduan baca & tag untuk Jerman
  final String meaning;
  final String guide;

  const CurriculumItem({
    required this.id,
    required this.hanzi,
    required this.pinyin,
    required this.meaning,
    required this.guide,
  });
}

class CurriculumUnit {
  final String id;
  final int level;
  final String code;
  final String title;
  final String focus;
  final String instruction;
  final List<CurriculumItem> items;

  const CurriculumUnit({
    required this.id,
    required this.level,
    required this.code,
    required this.title,
    required this.focus,
    required this.instruction,
    required this.items,
  });
}

class QuizQuestion {
  final int level;
  final String promptHanzi;
  final String promptPinyin;
  final String questionText;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.level,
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
  final int level;
  final String title;
  final List<RoleplayStep> steps;

  const RoleplayScenario({
    required this.level,
    required this.title,
    required this.steps,
  });
}

class MandarinData {
  static String levelName(int level) {
    switch (level) {
      case 0:
        return 'Level 0 • Fondasi Pinyin & Nada';
      case 1:
        return 'Level 1 (HSK 1) • Pemula Mutlak';
      case 2:
        return 'Level 2 (HSK 2) • Percakapan Harian';
      case 3:
        return 'Level 3 (HSK 3) • Kalimat Kompleks';
      case 4:
        return 'Level 4 (HSK 4) • Menengah & Opini';
      default:
        return 'HSK $level';
    }
  }

  static List<CurriculumUnit> unitsForLevel(int level) =>
      units.where((u) => u.level == level).toList();

  static List<CurriculumItem> itemsForLevel(int level) =>
      units.where((u) => u.level == level).expand((u) => u.items).toList();

  static const List<CurriculumUnit> units = [
    CurriculumUnit(
      id: 'u0_1',
      level: 0,
      code: 'Level 0.1',
      title: 'Konsonan Bibir & Lidah Depan (b, p, m, f, d, t, n, l)',
      focus: 'Listening & Speaking Dasar',
      instruction: '1. Ketuk speaker (Pelan) untuk membedakan bunyi tanpa hembusan (b, d) vs hembusan angin kuat (p, t).\n'
          '2. Taruh telapak tangan di depan mulut saat berlatih: "p" dan "t" harus menghembuskan angin!\n'
          '3. Lanjut ke tab Listening & Speaking di unit ini, lalu tandai selesai.',
      items: [
        CurriculumItem(id: '0_1_1', hanzi: '爸爸', pinyin: 'b · bàba', meaning: 'Ayah', guide: 'Huruf "b" di Mandarin dibaca seperti "p" lembut tanpa hembusan angin.'),
        CurriculumItem(id: '0_1_2', hanzi: '朋友', pinyin: 'p · péngyou', meaning: 'Teman', guide: 'Huruf "p" harus mengeluarkan hembusan angin kuat (seperti ph).'),
        CurriculumItem(id: '0_1_3', hanzi: '妈妈', pinyin: 'm · māma', meaning: 'Ibu', guide: 'Sama seperti huruf "m" pada kata "mama".'),
        CurriculumItem(id: '0_1_4', hanzi: '米饭', pinyin: 'f · mǐfàn', meaning: 'Nasi', guide: 'Sama seperti huruf "f" pada kata "foto".'),
        CurriculumItem(id: '0_1_5', hanzi: '大', pinyin: 'd · dà', meaning: 'Besar', guide: 'Huruf "d" dibaca seperti "t" lembut tanpa hembusan angin.'),
        CurriculumItem(id: '0_1_6', hanzi: '他', pinyin: 't · tā', meaning: 'Dia (laki-laki)', guide: 'Huruf "t" harus disertai hembusan angin kuat (seperti th).'),
        CurriculumItem(id: '0_1_7', hanzi: '你', pinyin: 'n · nǐ', meaning: 'Kamu', guide: 'Sama seperti huruf "n" pada kata "nasi".'),
        CurriculumItem(id: '0_1_8', hanzi: '来', pinyin: 'l · lái', meaning: 'Datang', guide: 'Sama seperti huruf "l" pada kata "lama".'),
      ],
    ),
    CurriculumUnit(
      id: 'u0_2',
      level: 0,
      code: 'Level 0.2',
      title: 'Konsonan Tenggorokan & Desis (g, k, h, j, q, x, zh, ch, sh, r, z, c, s)',
      focus: 'Listening & Speaking Dasar',
      instruction: '1. Untuk j/q/x lidah datar di belakang gigi bawah; untuk zh/ch/sh/r ujung lidah ditekuk ke langit-langit atas.\n'
          '2. Dengarkan perbedaan "q" (berangin) vs "j" (lembut), serta "z" (dz) vs "c" (ts berangin).\n'
          '3. Uji pendengaranmu di sub-tab Listening unit ini.',
      items: [
        CurriculumItem(id: '0_2_1', hanzi: '哥哥', pinyin: 'g · gēge', meaning: 'Kakak laki-laki', guide: 'Dibaca seperti "k" lembut tanpa hembusan angin.'),
        CurriculumItem(id: '0_2_2', hanzi: '看', pinyin: 'k · kàn', meaning: 'Melihat', guide: 'Dibaca "k" dengan hembusan angin kuat dari tenggorokan.'),
        CurriculumItem(id: '0_2_3', hanzi: '好', pinyin: 'h · hǎo', meaning: 'Baik', guide: 'Seperti "h" agak serak dari pangkal tenggorokan (mirip kh lembut).'),
        CurriculumItem(id: '0_2_4', hanzi: '家', pinyin: 'j · jiā', meaning: 'Rumah / Keluarga', guide: 'Seperti "c" lembut, lidah datar menyentuh gigi bawah.'),
        CurriculumItem(id: '0_2_5', hanzi: '去', pinyin: 'q · qù', meaning: 'Pergi', guide: 'Seperti "c" dengan hembusan angin kuat ("ch" tipis).'),
        CurriculumItem(id: '0_2_6', hanzi: '谢谢', pinyin: 'x · xièxie', meaning: 'Terima kasih', guide: 'Seperti "sy" tipis dengan bibir agak tertarik ke samping.'),
        CurriculumItem(id: '0_2_7', hanzi: '中国', pinyin: 'zh · Zhōngguó', meaning: 'Tiongkok', guide: 'Seperti "j", tetapi ujung lidah ditekuk ke langit-langit.'),
        CurriculumItem(id: '0_2_8', hanzi: '吃', pinyin: 'ch · chī', meaning: 'Makan', guide: 'Seperti "c" berhembus kuat dengan ujung lidah ditekuk ke atas.'),
        CurriculumItem(id: '0_2_9', hanzi: '水', pinyin: 'sh · shuǐ', meaning: 'Air', guide: 'Seperti "sy" dengan ujung lidah ditekuk ke atas.'),
        CurriculumItem(id: '0_2_10', hanzi: '人', pinyin: 'r · rén', meaning: 'Orang', guide: 'Antara "r" Inggris dan "z", ujung lidah ditekuk tanpa getar.'),
        CurriculumItem(id: '0_2_11', hanzi: '再见', pinyin: 'z · zàijiàn', meaning: 'Sampai jumpa', guide: 'Seperti "dz/ts" lembut, ujung lidah lurus di belakang gigi.'),
        CurriculumItem(id: '0_2_12', hanzi: '菜', pinyin: 'c · cài', meaning: 'Sayur / Masakan', guide: 'Seperti "ts" dengan hembusan angin kuat.'),
        CurriculumItem(id: '0_2_13', hanzi: '三', pinyin: 's · sān', meaning: 'Tiga', guide: 'Sama seperti huruf "s" pada kata "satu".'),
      ],
    ),
    CurriculumUnit(
      id: 'u0_3',
      level: 0,
      code: 'Level 0.3',
      title: 'Vokal Dasar & Vokal Gabungan (a, o, e, i, u, ü, ai, ao, ang...)',
      focus: 'Listening, Reading & Speaking',
      instruction: '1. Perhatikan bunyi unik "e" (agak ke dalam tenggorokan) dan "ü" (bibir membulat seperti "u", tapi bunyikan "i").\n'
          '2. Dengarkan suara tiap kata pelan-pelan lalu tirukan di sub-tab Speaking.',
      items: [
        CurriculumItem(id: '0_3_1', hanzi: '八', pinyin: 'a · bā', meaning: 'Delapan', guide: 'Vokal "a" terbuka lebar seperti pada "ayah".'),
        CurriculumItem(id: '0_3_2', hanzi: '我', pinyin: 'o · wǒ', meaning: 'Saya', guide: 'Vokal "o" dibaca agak meluncur seperti "uo" dengan bibir bulat.'),
        CurriculumItem(id: '0_3_3', hanzi: '喝', pinyin: 'e · hē', meaning: 'Minum', guide: 'Seperti "e" pada "elang" agak ditarik ke belakang tenggorokan.'),
        CurriculumItem(id: '0_3_4', hanzi: '一', pinyin: 'i · yī', meaning: 'Satu', guide: 'Seperti "i" pada kata "ibu".'),
        CurriculumItem(id: '0_3_5', hanzi: '五', pinyin: 'u · wǔ', meaning: 'Lima', guide: 'Seperti "u" pada kata "buku".'),
        CurriculumItem(id: '0_3_6', hanzi: '女', pinyin: 'ü · nǚ', meaning: 'Perempuan', guide: 'Bentuk bibir bulat "u", lalu ucapkan bunyi "i".'),
        CurriculumItem(id: '0_3_7', hanzi: '爱', pinyin: 'ai · ài', meaning: 'Cinta', guide: 'Sama seperti "ai" pada kata "sampai".'),
        CurriculumItem(id: '0_3_8', hanzi: '杯', pinyin: 'ei · bēi', meaning: 'Gelas', guide: 'Seperti "ei" pada seruan "hei".'),
        CurriculumItem(id: '0_3_9', hanzi: '猫', pinyin: 'ao · māo', meaning: 'Kucing', guide: 'Seperti "au" pada kata "kalau".'),
        CurriculumItem(id: '0_3_10', hanzi: '忙', pinyin: 'ang · máng', meaning: 'Sibuk', guide: 'Seperti "ang" pada kata "datang".'),
      ],
    ),
    CurriculumUnit(
      id: 'u0_4',
      level: 0,
      code: 'Level 0.4',
      title: '4 Nada Mandarin + Nada Netral (mā, má, mǎ, mà, ma)',
      focus: 'Listening & Speaking Kritis',
      instruction: '1. Hafalkan kontur: Nada 1 datar tinggi (55), Nada 2 naik (35), Nada 3 turun-naik (214), Nada 4 jatuh tajam (51).\n'
          '2. Putar ke-5 kata "ma" berulang kali, lalu uji telingamu di sub-tab Listening sampai benar semua!',
      items: [
        CurriculumItem(id: '0_4_1', hanzi: '妈', pinyin: 'mā (Nada 1)', meaning: 'Ibu', guide: 'Nada 1 (55 ───): tinggi dan datar stabil dari awal sampai akhir.'),
        CurriculumItem(id: '0_4_2', hanzi: '麻', pinyin: 'má (Nada 2)', meaning: 'Rami / Kebas', guide: 'Nada 2 (35 ╱): naik dari sedang ke tinggi, seperti orang bertanya "Hah?".'),
        CurriculumItem(id: '0_4_3', hanzi: '马', pinyin: 'mǎ (Nada 3)', meaning: 'Kuda', guide: 'Nada 3 (214 ╲╱): turun rendah ke tenggorokan lalu naik sedikit.'),
        CurriculumItem(id: '0_4_4', hanzi: '骂', pinyin: 'mà (Nada 4)', meaning: 'Memarahi', guide: 'Nada 4 (51 ╲): jatuh cepat dan tegas dari tinggi ke rendah.'),
        CurriculumItem(id: '0_4_5', hanzi: '吗', pinyin: 'ma (Netral)', meaning: 'Partikel tanya (...kah?)', guide: 'Nada Netral: diucapkan sangat pendek, ringan, tanpa penekanan.'),
        CurriculumItem(id: '0_4_6', hanzi: '买', pinyin: 'mǎi (Nada 3)', meaning: 'Membeli', guide: 'Bandingkan Nada 3 "mǎi" (beli) dengan Nada 4 "mài" (jual)!'),
        CurriculumItem(id: '0_4_7', hanzi: '卖', pinyin: 'mài (Nada 4)', meaning: 'Menjual', guide: 'Jatuh tajam dan tegas: mài = menjual.'),
      ],
    ),
    CurriculumUnit(
      id: 'u1_1',
      level: 1,
      code: 'Level 1.1',
      title: 'HSK 1: Sapaan & Perkenalan Diri',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Pelajari pola identitas "A + 是 + B" dan kata tanya "什么 (apa)".\n'
          '2. Matikan sakelar "Pinyin" di bawah untuk melatih mata membaca huruf Hanzi secara langsung.\n'
          '3. Latih perkenalan dirimu di sub-tab Speaking.',
      items: [
        CurriculumItem(id: '1_1_1', hanzi: '你好！', pinyin: 'Nǐ hǎo!', meaning: 'Halo!', guide: 'Sapaan paling dasar. Untuk orang lebih tua/sopan gunakan 您好 (Nín hǎo).'),
        CurriculumItem(id: '1_1_2', hanzi: '你叫什么名字？', pinyin: 'Nǐ jiào shénme míngzi?', meaning: 'Siapa nama kamu?', guide: 'jiào = dipanggil, shénme = apa, míngzi = nama.'),
        CurriculumItem(id: '1_1_3', hanzi: '我叫安迪。', pinyin: 'Wǒ jiào Āndí.', meaning: 'Nama saya Andi.', guide: 'Ganti Āndí dengan namamu sendiri saat berbicara.'),
        CurriculumItem(id: '1_1_4', hanzi: '我是印度尼西亚人。', pinyin: 'Wǒ shì Yìndùníxīyà rén.', meaning: 'Saya orang Indonesia.', guide: 'Pola: Subjek + 是 (adalah) + Identitas.'),
        CurriculumItem(id: '1_1_5', hanzi: '很高兴认识你！', pinyin: 'Hěn gāoxìng rènshi nǐ!', meaning: 'Senang berkenalan denganmu!', guide: 'gāoxìng = senang, rènshi = mengenal.'),
      ],
    ),
    CurriculumUnit(
      id: 'u1_2',
      level: 1,
      code: 'Level 1.2',
      title: 'HSK 1: Angka, Waktu & Bertanya Harga',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Hafalkan angka 1–10 (11 = shí yī, 20 = èr shí).\n'
          '2. Perhatikan kata tanya "多少钱 (berapa uang)" dan "几点 (jam berapa)".\n'
          '3. Kerjakan kuis Listening untuk menguji kecepatan tangkap angkanya.',
      items: [
        CurriculumItem(id: '1_2_1', hanzi: '一，二，三，四，五。', pinyin: 'Yī, èr, sān, sì, wǔ.', meaning: 'Satu, dua, tiga, empat, lima.', guide: 'Angka dasar 1 sampai 5.'),
        CurriculumItem(id: '1_2_2', hanzi: '六，七，八，九，十。', pinyin: 'Liù, qī, bā, jiǔ, shí.', meaning: 'Enam, tujuh, delapan, sembilan, sepuluh.', guide: 'Untuk 11–19 cukup gabungkan 十 + angka (contoh: 15 = shí wǔ).'),
        CurriculumItem(id: '1_2_3', hanzi: '这个苹果多少钱？', pinyin: 'Zhège píngguǒ duōshao qián?', meaning: 'Apel ini berapa harganya?', guide: 'zhège = ini (satuan benda), duōshao qián = berapa uang.'),
        CurriculumItem(id: '1_2_4', hanzi: '五块钱。', pinyin: 'Wǔ kuài qián.', meaning: 'Lima yuan.', guide: '"kuài" adalah satuan mata uang dalam percakapan sehari-hari.'),
        CurriculumItem(id: '1_2_5', hanzi: '现在几点？现在九点。', pinyin: 'Xiànzài jǐ diǎn? Xiànzài jiǔ diǎn.', meaning: 'Sekarang jam berapa? Sekarang jam sembilan.', guide: 'xiànzài = sekarang, diǎn = jam/pukul.'),
      ],
    ),
    CurriculumUnit(
      id: 'u1_3',
      level: 1,
      code: 'Level 1.3',
      title: 'HSK 1: Keluarga, Lokasi (在) & Kepemilikan (的)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Pahami fungsi "的 (de)" sebagai penunjuk kepemilikan (seperti "-ku").\n'
          '2. Pahami pola lokasi: Subjek + 在 + Tempat + Aktivitas.\n'
          '3. Latih membaca tanpa Pinyin sebelum lanjut ke Listening & Speaking.',
      items: [
        CurriculumItem(id: '1_3_1', hanzi: '这是我爸爸，那是我妈妈。', pinyin: 'Zhè shì wǒ bàba, nà shì wǒ māma.', meaning: 'Ini ayah saya, itu ibu saya.', guide: 'zhè = ini, nà = itu.'),
        CurriculumItem(id: '1_3_2', hanzi: '他是我的好朋友。', pinyin: 'Tā shì wǒ de hǎo péngyou.', meaning: 'Dia adalah teman baik saya.', guide: '"wǒ de" = milik saya.'),
        CurriculumItem(id: '1_3_3', hanzi: '你在哪儿？我在家。', pinyin: 'Nǐ zài nǎr? Wǒ zài jiā.', meaning: 'Kamu di mana? Saya di rumah.', guide: 'zài = berada di, nǎr = mana.'),
        CurriculumItem(id: '1_3_4', hanzi: '我在学校学习汉语。', pinyin: 'Wǒ zài xuéxiào xuéxí Hànyǔ.', meaning: 'Saya belajar Mandarin di sekolah.', guide: 'Urutan tempat selalu ditaruh SEBELUM kata kerja!'),
        CurriculumItem(id: '1_3_5', hanzi: '我家有三口人。', pinyin: 'Wǒ jiā yǒu sān kǒu rén.', meaning: 'Keluargaku ada 3 orang.', guide: 'Satuan hitung untuk anggota keluarga menggunakan 口 (kǒu).'),
      ],
    ),
    CurriculumUnit(
      id: 'u1_4',
      level: 1,
      code: 'Level 1.4',
      title: 'HSK 1: Makan, Minum & Frasa Penyelamat Pemula',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Bedakan "想 (ingin)" dengan "喜欢 (suka)" dan "会 (bisa setelah belajar)".\n'
          '2. Hafalkan kalimat terakhir ("Maaf saya tidak mengerti") karena sangat berguna saat berbicara langsung!',
      items: [
        CurriculumItem(id: '1_4_1', hanzi: '我想喝一杯热茶。', pinyin: 'Wǒ xiǎng hē yì bēi rè chá.', meaning: 'Saya ingin minum segelas teh panas.', guide: 'yì bēi = segelas/secangkir.'),
        CurriculumItem(id: '1_4_2', hanzi: '你想吃什么？我吃米饭。', pinyin: 'Nǐ xiǎng chī shénme? Wǒ chī mǐfàn.', meaning: 'Kamu mau makan apa? Saya makan nasi.', guide: 'chī = makan, hē = minum.'),
        CurriculumItem(id: '1_4_3', hanzi: '你会说汉语吗？', pinyin: 'Nǐ huì shuō Hànyǔ ma?', meaning: 'Apakah kamu bisa bicara bahasa Mandarin?', guide: 'huì menyatakan kemampuan yang dipelajari.'),
        CurriculumItem(id: '1_4_4', hanzi: '对不起，我听不懂。', pinyin: 'Duìbuqǐ, wǒ tīngbudǒng.', meaning: 'Maaf, saya tidak mengerti (yang didengar).', guide: 'tīng = dengar, dǒng = mengerti.'),
        CurriculumItem(id: '1_4_5', hanzi: '请再说一遍，谢谢！', pinyin: 'Qǐng zài shuō yí biàn, xièxie!', meaning: 'Tolong katakan sekali lagi, terima kasih!', guide: 'qǐng = tolong/silakan, yí biàn = satu kali.'),
      ],
    ),
    CurriculumUnit(
      id: 'u2_1',
      level: 2,
      code: 'Level 2.1',
      title: 'HSK 2: Perbandingan (比) & Pengalaman Lampau (过)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Pola membandingkan dua hal: A + 比 (bǐ) + B + Kata Sifat.\n'
          '2. Pola pernah melakukan sesuatu: Kata Kerja + 过 (guo). Untuk menyangkal pakai 没 (méi), bukan 不!',
      items: [
        CurriculumItem(id: '2_1_1', hanzi: '今天比昨天更冷一点儿。', pinyin: 'Jīntiān bǐ zuótiān gèng lěng yìdiǎnr.', meaning: 'Hari ini sedikit lebih dingin dibanding kemarin.', guide: 'Jangan tambahkan 很 di depan kata sifat saat memakai 比.'),
        CurriculumItem(id: '2_1_2', hanzi: '他比我高，跑得也比我快。', pinyin: 'Tā bǐ wǒ gāo, pǎo de yě bǐ wǒ kuài.', meaning: 'Dia lebih tinggi dariku, larinya juga lebih cepat dariku.', guide: 'pǎo de kuài = larinya cepat.'),
        CurriculumItem(id: '2_1_3', hanzi: '我去过北京，非常喜欢那里。', pinyin: 'Wǒ qùguo Běijīng, fēicháng xǐhuan nàlǐ.', meaning: 'Saya pernah pergi ke Beijing, sangat suka di sana.', guide: 'qùguo = pernah pergi.'),
        CurriculumItem(id: '2_1_4', hanzi: '我还没吃过中国菜。', pinyin: 'Wǒ hái méi chīguo Zhōngguócài.', meaning: 'Saya belum pernah makan masakan Tiongkok.', guide: 'Bentuk negatif "belum pernah" = 还没 + Kata Kerja + 过.'),
      ],
    ),
    CurriculumUnit(
      id: 'u2_2',
      level: 2,
      code: 'Level 2.2',
      title: 'HSK 2: Arah, Jarak (离) & Transportasi',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Untuk jarak dua tempat pakai: Tempat A + 离 (lí) + Tempat B + 远/近.\n'
          '2. Perhatikan cara bertanya arah dengan "怎么走 (bagaimana jalannya?)".',
      items: [
        CurriculumItem(id: '2_2_1', hanzi: '我家离公司很近，走路十分钟就到。', pinyin: 'Wǒ jiā lí gōngsī hěn jìn, zǒulù shí fēnzhōng jiù dào.', meaning: 'Rumahku dekat dari kantor, jalan kaki 10 menit sampai.', guide: 'lí = berjarak dari, jìn = dekat, yuǎn = jauh.'),
        CurriculumItem(id: '2_2_2', hanzi: '机场离市中心远不远？', pinyin: 'Jīchǎng lí shìzhōngxīn yuǎn bu yuǎn?', meaning: 'Apakah bandara jauh dari pusat kota?', guide: 'Pertanyaan "A 不 A" (yuǎn bu yuǎn) setara dengan "yuǎn ma?".'),
        CurriculumItem(id: '2_2_3', hanzi: '我们坐公共汽车去吧。', pinyin: 'Wǒmen zuò gōnggòng qìchē qù ba.', meaning: 'Ayo kita naik bus pergi ke sana.', guide: 'Naik kendaraan memakai kata kerja 坐 (zuò).'),
        CurriculumItem(id: '2_2_4', hanzi: '请问，去火车站怎么走？', pinyin: 'Qǐngwèn, qù huǒchēzhàn zěnme zǒu?', meaning: 'Permisi, jalan ke stasiun kereta bagaimana?', guide: 'zěnme zǒu = bagaimana cara menuju/berjalan ke sana.'),
      ],
    ),
    CurriculumUnit(
      id: 'u2_3',
      level: 2,
      code: 'Level 2.3',
      title: 'HSK 2: Aktivitas Sedang Berlangsung (正在) & Ajakan (吧)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Gunakan "正在…呢" untuk aksi yang sedang dikerjakan saat ini juga.\n'
          '2. Gunakan partikel "吧 (ba)" di akhir kalimat untuk mengajak atau memberi saran.',
      items: [
        CurriculumItem(id: '2_3_1', hanzi: '哥哥正在房间里听音乐呢。', pinyin: 'Gēge zhèngzài fángjiān lǐ tīng yīnyuè ne.', meaning: 'Kakak sedang mendengarkan musik di kamar.', guide: 'fángjiān lǐ = di dalam kamar.'),
        CurriculumItem(id: '2_3_2', hanzi: '时间不早了，我们回家吧。', pinyin: 'Shíjiān bù zǎo le, wǒmen huíjiā ba.', meaning: 'Sudah larut, ayo kita pulang.', guide: 'bù zǎo le = sudah tidak pagi/sudah larut.'),
        CurriculumItem(id: '2_3_3', hanzi: '你能帮我找一下手机吗？', pinyin: 'Nǐ néng bāng wǒ zhǎo yíxià shǒujī ma?', meaning: 'Bisakah kamu bantu saya cari HP sebentar?', guide: '一下 (yíxià) membuat permintaan terdengar lebih halus.'),
        CurriculumItem(id: '2_3_4', hanzi: '外面下大雨了，别出去了。', pinyin: 'Wàimiàn xià dàyǔ le, bié chūqù le.', meaning: 'Di luar hujan deras, jangan keluar lagi.', guide: '别 (bié) = jangan.'),
      ],
    ),
    CurriculumUnit(
      id: 'u2_4',
      level: 2,
      code: 'Level 2.4',
      title: 'HSK 2: Sebab-Akibat (因为…所以) & Kontras (虽然…但是)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Di bahasa Mandarin, kata hubung sering hadir berpasangan!\n'
          '2. Hafalkan pasangan wajib: 因为…所以… (karena… maka…) dan 虽然…但是… (meskipun… tetapi…).',
      items: [
        CurriculumItem(id: '2_4_1', hanzi: '虽然汉字有点儿难，但是很有意思。', pinyin: 'Suīrán Hànzì yǒudiǎnr nán, dànshì hěn yǒu yìsi.', meaning: 'Meskipun Hanzi agak sulit, tetapi sangat menarik.', guide: 'yǒudiǎnr = agak sedikit (untuk kesan kurang nyaman/sulit).'),
        CurriculumItem(id: '2_4_2', hanzi: '因为今天下雨，所以我没去跑步。', pinyin: 'Yīnwèi jīntiān xiàyǔ, suǒyǐ wǒ méi qù pǎobù.', meaning: 'Karena hari ini hujan, jadi saya tidak pergi lari.', guide: 'Gunakan 没 untuk menyangkal kejadian lampau.'),
        CurriculumItem(id: '2_4_3', hanzi: '他每天早上都喝一杯咖啡。', pinyin: 'Tā měitiān zǎoshang dōu hē yì bēi kāfēi.', meaning: 'Setiap pagi dia selalu minum secangkir kopi.', guide: '每 (setiap) biasanya berpasangan dengan 都 (semua/selalu).'),
        CurriculumItem(id: '2_4_4', hanzi: '我觉得这件衣服很适合你。', pinyin: 'Wǒ juéde zhè jiàn yīfu hěn shìhé nǐ.', meaning: 'Menurutku baju ini sangat cocok untukmu.', guide: 'jiàn adalah kata satuan untuk pakaian.'),
      ],
    ),
    CurriculumUnit(
      id: 'u3_1',
      level: 3,
      code: 'Level 3.1',
      title: 'HSK 3: Struktur 把 (bǎ) & Kalimat Pasif 被 (bèi)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Struktur 把: Subjek + 把 + Objek + Kata Kerja + Hasil.\n'
          '2. Struktur 被: kalimat pasif ("di-/ter-") untuk kejadian tak terduga.',
      items: [
        CurriculumItem(id: '3_1_1', hanzi: '请把窗户关上，外面风太大了。', pinyin: 'Qǐng bǎ chuānghu guānshàng, wàimiàn fēng tài dà le.', meaning: 'Tolong tutup jendelanya, angin di luar terlalu kencang.', guide: 'Objek "jendela" ditaruh sebelum kata kerja "tutup".'),
        CurriculumItem(id: '3_1_2', hanzi: '我把作业写完了。', pinyin: 'Wǒ bǎ zuòyè xiěwán le.', meaning: 'Saya sudah selesai menulis PR-nya.', guide: 'Kata kerja dalam kalimat 把 harus ada pelengkap hasil (seperti 完/好).'),
        CurriculumItem(id: '3_1_3', hanzi: '我的伞不小心被朋友拿走了。', pinyin: 'Wǒ de sǎn bù xiǎoxīn bèi péngyou názǒu le.', meaning: 'Payungku tidak sengaja terbawa oleh teman.', guide: 'A + 被 + Pelaku + Kata Kerja = A di-kerja-kan oleh Pelaku.'),
        CurriculumItem(id: '3_1_4', hanzi: '蛋糕被小猫吃掉了！', pinyin: 'Dàngāo bèi xiǎomāo chīdiào le!', meaning: 'Kuenya habis dimakan kucing kecil!', guide: 'diào menunjukkan benda hilang/habis.'),
      ],
    ),
    CurriculumUnit(
      id: 'u3_2',
      level: 3,
      code: 'Level 3.2',
      title: 'HSK 3: Syarat (如果…就) & Pengecualian (除了…以外)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Latih menggabungkan dua klausa panjang agar bicaramu lebih mengalir.\n'
          '2. Perhatikan posisi "就 (maka)" dan "还/也 (juga/masih)" sebelum kata kerja.',
      items: [
        CurriculumItem(id: '3_2_1', hanzi: '如果你有空的话，我们就去看电影。', pinyin: 'Rúguǒ nǐ yǒukòng dehuà, wǒmen jiù qù kàn diànyǐng.', meaning: 'Jika kamu ada waktu luang, kita pergi nonton film.', guide: '如果...的话, ...就... = Jika..., maka...'),
        CurriculumItem(id: '3_2_2', hanzi: '除了中文以外，他还会说英语。', pinyin: 'Chúle Zhōngwén yǐwài, tā hái huì shuō Yīngyǔ.', meaning: 'Selain Mandarin, dia juga bisa bicara Inggris.', guide: '除了 A 以外, ...还 B = Selain A, juga B.'),
        CurriculumItem(id: '3_2_3', hanzi: '我刚搬到这个城市，还不太熟悉。', pinyin: 'Wǒ gāng bāndào zhège chéngshì, hái bú tài shúxī.', meaning: 'Saya baru saja pindah ke kota ini, belum terlalu akrab.', guide: '刚 (baru saja) menyatakan waktu sangat dekat dengan sekarang.'),
        CurriculumItem(id: '3_2_4', hanzi: '先刷牙，然后再吃早饭。', pinyin: 'Xiān shuāyá, ránhòu zài chī zǎofàn.', meaning: 'Sikat gigi dulu, setelah itu baru sarapan.', guide: '先...，然后... = Pertama..., kemudian...'),
      ],
    ),
    CurriculumUnit(
      id: 'u3_3',
      level: 3,
      code: 'Level 3.3',
      title: 'HSK 3: Perubahan Bertahap (越…越) & Pelengkap Arah',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Pola "越 A 越 B" menyatakan hubungan berbanding lurus ("Semakin A, semakin B").\n'
          '2. Perhatikan gabungan kata kerja + 出来 (keluar) atau 进去 (masuk).',
      items: [
        CurriculumItem(id: '3_3_1', hanzi: '你练习得越多，说得就越流利。', pinyin: 'Nǐ liànxí de yuè duō, shuō de jiù yuè liúlì.', meaning: 'Semakin banyak kamu berlatih, semakin lancar bicaranya.', guide: 'liúlì = fasih / lancar.'),
        CurriculumItem(id: '3_3_2', hanzi: '天气越来越热了，多喝点儿水。', pinyin: 'Tiānqì yuèláiyuè rè le, duō hē diǎnr shuǐ.', meaning: 'Cuaca semakin lama semakin panas, minumlah lebih banyak air.', guide: '越来越 + Kata Sifat = semakin lama semakin...'),
        CurriculumItem(id: '3_3_3', hanzi: '请大家把书拿出来，翻到第十页。', pinyin: 'Qǐng dàjiā bǎ shū náchūlái, fāndào dì shí yè.', meaning: 'Silakan semuanya keluarkan buku, buka ke halaman 10.', guide: 'náchūlái = ambil keluar.'),
        CurriculumItem(id: '3_3_4', hanzi: '别着急，问题一定会解决的。', pinyin: 'Bié zháojí, wèntí yídìng huì jiějué de.', meaning: 'Jangan cemas, masalahnya pasti akan terselesaikan.', guide: 'jiějué = menyelesaikan.'),
      ],
    ),
    CurriculumUnit(
      id: 'u4_1',
      level: 4,
      code: 'Level 4.1',
      title: 'HSK 4: Menyampaikan Opini & Sudut Pandang',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Di level HSK 4, latih dirimu membaca kalimat panjang tanpa menyalakan Pinyin terlebih dahulu.\n'
          '2. Gunakan pembuka opini seperti "在我看来" saat berbicara di tab AI Bot.',
      items: [
        CurriculumItem(id: '4_1_1', hanzi: '在我看来，养成每天阅读的习惯非常重要。', pinyin: 'Zài wǒ kànlái, yǎngchéng měitiān yuèdú de xíguàn fēicháng zhòngyào.', meaning: 'Menurut pandangan saya, membentuk kebiasaan membaca tiap hari sangat penting.', guide: 'yǎngchéng ... xíguàn = membentuk kebiasaan.'),
        CurriculumItem(id: '4_1_2', hanzi: '对我来说，多听多说是提高口语最好的办法。', pinyin: 'Duì wǒ láishuō, duō tīng duō shuō shì tígāo kǒuyǔ zuì hǎo de bànfǎ.', meaning: 'Bagi saya, banyak mendengar dan bicara adalah cara terbaik meningkatkan lisan.', guide: '对 [Subjek] 来说 = Bagi [Subjek].'),
        CurriculumItem(id: '4_1_3', hanzi: '其实，成功的秘诀就是坚持不懈地努力。', pinyin: 'Qíshí, chénggōng de mìjué jiùshì jiānchí búxiè de nǔlì.', meaning: 'Sebenarnya, rahasia sukses adalah berusaha tanpa menyerah.', guide: 'qíshí = sebenarnya.'),
        CurriculumItem(id: '4_1_4', hanzi: '随着科技的发展，人们的生活越来越方便。', pinyin: 'Suízhe kējì de fāzhǎn, rénmen de shēnghuó yuèláiyuè fāngbiàn.', meaning: 'Seiring perkembangan teknologi, hidup orang-orang makin praktis.', guide: '随着... = Seiring dengan...'),
      ],
    ),
    CurriculumUnit(
      id: 'u4_2',
      level: 4,
      code: 'Level 4.2',
      title: 'HSK 4: Konjungsi Kompleks (不仅…而且, 不管…都, 既然…就)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Hafalkan tiga pasangan konjungsi utama ujian HSK 4 ini.\n'
          '2. Perhatikan cara membangun argumen sebab, syarat tanpa batas, dan penambahan poin.',
      items: [
        CurriculumItem(id: '4_2_1', hanzi: '这种方法不仅省时间，而且效果很好。', pinyin: 'Zhè zhǒng fāngfǎ bùjǐn shěng shíjiān, érqiě xiàoguǒ hěn hǎo.', meaning: 'Metode ini bukan hanya hemat waktu, melainkan hasilnya juga bagus.', guide: '不仅...，而且... = Bukan hanya..., melainkan juga...'),
        CurriculumItem(id: '4_2_2', hanzi: '不管遇到什么困难，我们都应该坚持下去。', pinyin: 'Bùguǎn yùdào shénme kùnnan, wǒmen dōu yīnggāi jiānchí xiàqù.', meaning: 'Tak peduli kesulitan apa pun, kita semua harus terus bertahan.', guide: '不管 + kata tanya ..., ...都...'),
        CurriculumItem(id: '4_2_3', hanzi: '既然大家都同意这个计划，那我们就马上开始吧。', pinyin: 'Jìrán dàjiā dōu tóngyì zhège jìhuà, nà wǒmen jiù mǎshàng kāishǐ ba.', meaning: 'Karena semua sudah setuju rencana ini, kalau begitu ayo langsung mulai.', guide: '既然 dipakai untuk fakta yang sudah pasti terjadi.'),
        CurriculumItem(id: '4_2_4', hanzi: '只要肯下功夫，就没有学不会的知识。', pinyin: 'Zhǐyào kěn xià gōngfu, jiù méiyǒu xuébuhuì de zhīshi.', meaning: 'Asalkan mau tekun berusaha, tidak ada ilmu yang tak bisa dikuasai.', guide: '只要...，就... = Asalkan..., maka...'),
      ],
    ),
    CurriculumUnit(
      id: 'u4_3',
      level: 4,
      code: 'Level 4.3',
      title: 'HSK 4: Penekanan (连…都), Kebalikan (反而) & Simpulan',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Ini unit puncak kurikulum HSK 4!\n'
          '2. Dengarkan intonasi alami kalimat panjang, lalu tantang dirimu berbicara dengan AI Bot mode HSK 4.',
      items: [
        CurriculumItem(id: '4_3_1', hanzi: '他工作太忙了，连吃午饭的时间都没有。', pinyin: 'Tā gōngzuò tài máng le, lián chī wǔfàn de shíjiān dōu méiyǒu.', meaning: 'Dia terlalu sibuk kerja, bahkan waktu makan siang pun tidak punya.', guide: '连 + [Hal ekstrem] + 都/也 = Bahkan ... pun ...'),
        CurriculumItem(id: '4_3_2', hanzi: '听了他的解释，我不但没生气，反而觉得很感动。', pinyin: 'Tīngle tā de jiěshì, wǒ búdàn méi shēngqì, fǎn\'ér juéde hěn gǎndòng.', meaning: 'Mendengar penjelasannya, saya bukan cuma tak marah, justru terharu.', guide: '反而 = justru / sebaliknya dari dugaan.'),
        CurriculumItem(id: '4_3_3', hanzi: '经过几个月的努力，他的发音终于标准多了。', pinyin: 'Jīngguò jǐ ge yuè de nǔlì, tā de fāyīn zhōngyú biāozhǔn duō le.', meaning: 'Setelah berusaha beberapa bulan, pelafalannya akhirnya jauh lebih standar.', guide: '经过 = melewati / melalui proses.'),
        CurriculumItem(id: '4_3_4', hanzi: '总之，语言需要每天使用才能真正掌握。', pinyin: 'Zǒngzhī, yǔyán xūyào měitiān shǐyòng cái néng zhēnzhèng zhǎngwò.', meaning: 'Singkatnya, bahasa perlu dipakai setiap hari agar benar-benar dikuasai.', guide: '总之 = Singkatnya; 才 = barulah.'),
      ],
    ),
  ];

  static const List<QuizQuestion> levelQuizzes = [
    QuizQuestion(level: 0, promptHanzi: '朋友 (péngyou)', promptPinyin: 'Huruf "p"', questionText: 'Bagaimana cara melafalkan konsonan "p" di Mandarin?', options: ['Sama persis dengan b', 'Dengan hembusan angin kuat', 'Lidah ditekuk ke atas', 'Tanpa suara'], correctIndex: 1),
    QuizQuestion(level: 0, promptHanzi: '妈 (mā)', promptPinyin: 'Nada 1', questionText: 'Kontur suara Nada 1 adalah...', options: ['Naik ke atas', 'Turun tajam', 'Tinggi datar stabil', 'Turun lalu naik'], correctIndex: 2),
    QuizQuestion(level: 0, promptHanzi: '马 (mǎ)', promptPinyin: 'Nada 3', questionText: 'Apa arti kata "mǎ" (Nada 3)?', options: ['Ibu', 'Kuda', 'Memarahi', 'Apakah'], correctIndex: 1),
    QuizQuestion(level: 0, promptHanzi: '谢谢 (xièxie)', promptPinyin: 'Huruf "x"', questionText: 'Bagaimana posisi lidah saat membaca "x" dalam Pinyin?', options: ['Lidah datar di gigi bawah (seperti sy tipis)', 'Lidah bergetar', 'Lidah ditekuk ke belakang', 'Bibir dirapatkan'], correctIndex: 0),

    QuizQuestion(level: 1, promptHanzi: '我是印度尼西亚人。', promptPinyin: 'Wǒ shì Yìndùníxīyà rén.', questionText: 'Apa fungsi kata "是 (shì)"?', options: ['Pergi', 'Adalah', 'Ingin', 'Di'], correctIndex: 1),
    QuizQuestion(level: 1, promptHanzi: '你今天忙___？', promptPinyin: 'Nǐ jīntiān máng ___?', questionText: 'Partikel untuk bertanya "Apakah kamu sibuk?" adalah...', options: ['的', '吗', '了', '在'], correctIndex: 1),
    QuizQuestion(level: 1, promptHanzi: '我想喝一杯热茶。', promptPinyin: 'Wǒ xiǎng hē yì bēi rè chá.', questionText: 'Arti kalimat di atas adalah...', options: ['Saya ingin minum segelas teh panas', 'Saya sudah makan nasi', 'Saya mau membeli apel', 'Saya di rumah belajar'], correctIndex: 0),
    QuizQuestion(level: 1, promptHanzi: '对不起，我听不懂。', promptPinyin: 'Duìbuqǐ, wǒ tīngbudǒng.', questionText: 'Apa makna kalimat tersebut?', options: ['Harganya terlalu mahal', 'Maaf, saya tidak mengerti yang didengar', 'Sampai jumpa besok', 'Siapa namamu?'], correctIndex: 1),

    QuizQuestion(level: 2, promptHanzi: '今天___昨天冷。', promptPinyin: 'Jīntiān ___ zuótiān lěng.', questionText: 'Kata pembanding "lebih... daripada..." adalah...', options: ['在', '被', '比', '离'], correctIndex: 2),
    QuizQuestion(level: 2, promptHanzi: '我去过北京。', promptPinyin: 'Wǒ qùguo Běijīng.', questionText: 'Fungsi "过 (guo)" setelah kata kerja adalah...', options: ['Sedang terjadi', 'Pernah mengalami', 'Akan terjadi', 'Perintah'], correctIndex: 1),
    QuizQuestion(level: 2, promptHanzi: '虽然汉字难，___很有意思。', promptPinyin: 'Suīrán Hànzì nán, ___ hěn yǒu yìsi.', questionText: 'Pasangan kata hubung "虽然" adalah...', options: ['所以', '但是', '因为', '而且'], correctIndex: 1),
    QuizQuestion(level: 2, promptHanzi: '因为下雨，所以我没去。', promptPinyin: 'Yīnwèi xiàyǔ, suǒyǐ wǒ méi qù.', questionText: 'Mengapa memakai "没" bukan "不"?', options: ['Menyangkal kejadian lampau', 'Kalimat tanya', 'Menyatakan jarak', 'Kata sifat'], correctIndex: 0),

    QuizQuestion(level: 3, promptHanzi: '请___窗户关上。', promptPinyin: 'Qǐng ___ chuānghu guānshàng.', questionText: 'Struktur aktif yang meletakkan objek di depan kata kerja memakai...', options: ['把', '被', '比', '过'], correctIndex: 0),
    QuizQuestion(level: 3, promptHanzi: '我的伞被朋友拿走了。', promptPinyin: 'Wǒ de sǎn bèi péngyou názǒu le.', questionText: 'Kalimat pasif ini berarti...', options: ['Saya meminjamkan payung', 'Payung saya terbawa oleh teman', 'Payung itu mahal', 'Teman saya membeli payung'], correctIndex: 1),
    QuizQuestion(level: 3, promptHanzi: '练习得越___，说得就越流利。', promptPinyin: 'Liànxí de yuè ___, shuō de jiù yuè liúlì.', questionText: 'Untuk "Semakin banyak berlatih...", kata yang tepat adalah...', options: ['少', '慢', '多', '贵'], correctIndex: 2),
    QuizQuestion(level: 3, promptHanzi: '除了中文以外，他还会说英语。', promptPinyin: 'Chúle Zhōngwén yǐwài, tā hái huì shuō Yīngyǔ.', questionText: 'Arti pola "除了...以外，...还..." adalah...', options: ['Selain..., juga...', 'Kecuali..., tidak...', 'Walaupun..., tetap...', 'Karena..., maka...'], correctIndex: 0),

    QuizQuestion(level: 4, promptHanzi: '不仅省时间，___效果很好。', promptPinyin: 'Bùjǐn shěng shíjiān, ___ xiàoguǒ hěn hǎo.', questionText: 'Pasangan konjungsi untuk "不仅" adalah...', options: ['但是', '而且', '所以', '或者'], correctIndex: 1),
    QuizQuestion(level: 4, promptHanzi: '不管遇到什么困难，我们___要坚持。', promptPinyin: 'Bùguǎn yùdào shénme kùnnan, wǒmen ___ yào jiānchí.', questionText: 'Pelengkap wajib pola "不管..." adalah...', options: ['才', '都', '被', '吗'], correctIndex: 1),
    QuizQuestion(level: 4, promptHanzi: '他忙得连吃饭的时间都没有。', promptPinyin: 'Tā máng de lián chīfàn de shíjiān dōu méiyǒu.', questionText: 'Arti pola "连...都..." dalam kalimat tersebut adalah...', options: ['Bahkan waktu makan pun tidak punya', 'Selalu makan siang', 'Baru selesai makan', 'Ingin makan bersama'], correctIndex: 0),
    QuizQuestion(level: 4, promptHanzi: '我不但没生气，反而觉得很感动。', promptPinyin: 'Wǒ búdàn méi shēngqì, fǎn\'ér juéde hěn gǎndòng.', questionText: 'Makna kata "反而 (fǎn\'ér)" adalah...', options: ['Justru / sebaliknya dari dugaan', 'Pertama-tama', 'Singkatnya', 'Mumpung'], correctIndex: 0),
  ];

  static const List<RoleplayScenario> roleplayScenarios = [
    RoleplayScenario(
      level: 1,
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
      level: 2,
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
      level: 3,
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
      level: 4,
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

