import 'mandarin_data.dart';

class GermanData {
  static String levelName(int level) {
    switch (level) {
      case 0:
        return 'Level 0 • Fondasi Pelafalan & Artikel';
      case 1:
        return 'Level 1 (A1) • Pemula Mutlak';
      case 2:
        return 'Level 2 (A2) • Percakapan Harian';
      case 3:
        return 'Level 3 (B1) • Menengah Mandiri';
      case 4:
        return 'Level 4 (B2) • Menengah Atas & Profesional';
      case 5:
        return 'Level 5 (C1) • Mahir, Akademik & Nuansa';
      default:
        return 'Level $level';
    }
  }

  static List<CurriculumUnit> unitsForLevel(int level) =>
      units.where((u) => u.level == level).toList();

  static List<CurriculumItem> itemsForLevel(int level) =>
      units.where((u) => u.level == level).expand((u) => u.items).toList();

  static const List<CurriculumUnit> units = [
    // ==================== LEVEL 0 (3 UNIT) ====================
    CurriculumUnit(
      id: 'de_u0_1',
      level: 0,
      code: 'Level 0.1',
      title: 'Huruf Spesial (ä, ö, ü, ß) & Diftong (ei, ie, au, eu)',
      focus: 'Listening & Speaking Dasar',
      instruction: '1. Bahasa Jerman punya 4 huruf khusus: ä, ö, ü (Umlaut) dan ß (dibaca "ss").\n'
          '2. Hafalkan aturan emas vokal ganda: "ei" dibaca AI, "ie" dibaca II panjang, "eu/äu" dibaca OI!\n'
          '3. Putar speaker (Pelan), tirukan di sub-tab Speaking, lalu tes di Listening.',
      items: [
        CurriculumItem(id: 'de_0_1_1', hanzi: 'der Käse', pinyin: '[der kee-ze] • ä', meaning: 'Keju', guide: 'Huruf "ä" dibaca seperti "e" terbuka (seperti pada kata "enak").'),
        CurriculumItem(id: 'de_0_1_2', hanzi: 'schön', pinyin: '[syoen] • ö', meaning: 'Indah / Bagus', guide: 'Bentuk bibir bulat seperti mengucapkan "o", tapi bunyikan "e".'),
        CurriculumItem(id: 'de_0_1_3', hanzi: 'die Tür', pinyin: '[di tyür] • ü', meaning: 'Pintu', guide: 'Bentuk bibir bulat seperti "u", tapi bunyikan huruf "i".'),
        CurriculumItem(id: 'de_0_1_4', hanzi: 'die Straße', pinyin: '[di sytra-se] • ß', meaning: 'Jalan', guide: 'Huruf "ß" (Eszett) selalu dibaca seperti "ss" tajam.'),
        CurriculumItem(id: 'de_0_1_5', hanzi: 'eins, zwei, drei', pinyin: '[ains, tsvai, drai] • ei', meaning: 'Satu, dua, tiga', guide: 'Gabungan "ei" SELALU dibaca "AI"!'),
        CurriculumItem(id: 'de_0_1_6', hanzi: 'die Liebe', pinyin: '[di lii-be] • ie', meaning: 'Cinta', guide: 'Gabungan "ie" dibaca "I" panjang!'),
        CurriculumItem(id: 'de_0_1_7', hanzi: 'das Haus, die Häuser', pinyin: '[das haus, di hoi-zer] • au/äu', meaning: 'Rumah / Rumah-rumah', guide: '"au" dibaca AU, sedangkan "eu" dan "äu" dibaca OI.'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u0_2',
      level: 0,
      code: 'Level 0.2',
      title: 'Konsonan Khas Jerman (ch, sch, sp/st, z, w, v, j)',
      focus: 'Listening & Speaking Dasar',
      instruction: '1. Hati-hati jebakan huruf Jerman: "W" dibaca V, "V" dibaca F, "J" dibaca Y, "Z" dibaca TS!\n'
          '2. Gabungan "sch" dibaca SY, dan di awal kata "sp/st" dibaca SYP / SYT.',
      items: [
        CurriculumItem(id: 'de_0_2_1', hanzi: 'ich, nicht', pinyin: '[ikh, nikht] • ch lembut', meaning: 'Saya, tidak', guide: 'Setelah i/e/ä/ö/ü, "ch" dibaca lembut mendesis dari tengah mulut.'),
        CurriculumItem(id: 'de_0_2_2', hanzi: 'das Buch, machen', pinyin: '[das bukh, ma-khen] • ch keras', meaning: 'Buku, membuat', guide: 'Setelah a/o/u/au, "ch" dibaca agak serak dari tenggorokan (seperti kh).'),
        CurriculumItem(id: 'de_0_2_3', hanzi: 'die Schule', pinyin: '[di syu-le] • sch', meaning: 'Sekolah', guide: 'Gabungan "sch" dibaca "sy" tebal.'),
        CurriculumItem(id: 'de_0_2_4', hanzi: 'sprechen, die Stadt', pinyin: '[sypre-khen, di sytat] • sp/st', meaning: 'Berbicara, kota', guide: 'Di awal suku kata, "sp" dibaca SYP dan "st" dibaca SYT.'),
        CurriculumItem(id: 'de_0_2_5', hanzi: 'das Wasser, der Vater', pinyin: '[das va-ser, der fa-ter] • w & v', meaning: 'Air, ayah', guide: '"w" dibaca seperti V/W Inggris, "v" di kata asli Jerman dibaca F!'),
        CurriculumItem(id: 'de_0_2_6', hanzi: 'ja, der Zug', pinyin: '[ya, der tsuk] • j & z', meaning: 'Ya, kereta api', guide: '"j" dibaca Y (ya), sedangkan "z" dibaca TS tegas (tsuk).'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u0_3',
      level: 0,
      code: 'Level 0.3',
      title: 'Artikel Kata Benda (der, die, das) & Huruf Kapital',
      focus: 'Reading & Speaking Dasar',
      instruction: '1. SEMUA kata benda di bahasa Jerman wajib diawali HURUF BESAR (contoh: der Apfel, die Frau, das Buch).\n'
          '2. Setiap benda punya gender: Maskulin (der), Feminin (die), Netral (das). Hafalkan benda selalu bersama artikelnya!',
      items: [
        CurriculumItem(id: 'de_0_3_1', hanzi: 'der Mann, der Tisch', pinyin: '[Maskulin] • der', meaning: 'Pria, meja', guide: 'Kata benda maskulin memakai artikel "der".'),
        CurriculumItem(id: 'de_0_3_2', hanzi: 'die Frau, die Lampe', pinyin: '[Feminin] • die', meaning: 'Wanita, lampu', guide: 'Kata benda feminin (dan semua bentuk jamak/plural) memakai "die".'),
        CurriculumItem(id: 'de_0_3_3', hanzi: 'das Kind, das Wasser', pinyin: '[Netral] • das', meaning: 'Anak, air', guide: 'Kata benda netral memakai artikel "das".'),
        CurriculumItem(id: 'de_0_3_4', hanzi: 'ein Kaffee, eine Tasse Tee', pinyin: '[Artikel Tak Tentu] • ein/eine', meaning: 'Secangkir kopi, secangkir teh', guide: '"ein" untuk der/das; "eine" untuk die.'),
      ],
    ),

    // ==================== LEVEL 1 / A1 (3 UNIT) ====================
    CurriculumUnit(
      id: 'de_u1_1',
      level: 1,
      code: 'Level A1.1',
      title: 'A1: Sapaan, Perkenalan & Konjugasi Kata Kerja',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Kata kerja Jerman berubah sesuai subjek: ich (-e), du (-st), er/sie (-t), wir/Sie (-en).\n'
          '2. Bedakan "du" (kamu akrab) dan "Sie" (Anda sopan, huruf S besar).',
      items: [
        CurriculumItem(id: 'de_1_1_1', hanzi: 'Guten Tag! Wie geht es Ihnen?', pinyin: '[gu-ten tak! vi geet es i-nen?] • Sopan', meaning: 'Selamat siang! Apa kabar Anda?', guide: 'Untuk teman akrab gunakan: "Wie geht es dir?"'),
        CurriculumItem(id: 'de_1_1_2', hanzi: 'Mir geht es gut, danke.', pinyin: '[mir geet es gut, dang-ke] • Respon', meaning: 'Kabar saya baik, terima kasih.', guide: 'Frasa tetap untuk menjawab kabar.'),
        CurriculumItem(id: 'de_1_1_3', hanzi: 'Ich heiße Andi und komme aus Indonesien.', pinyin: '[ikh hai-se Andi unt ko-me aus In-do-ne-zi-en]', meaning: 'Nama saya Andi dan saya berasal dari Indonesia.', guide: 'heißen = bernama, kommen aus = berasal dari.'),
        CurriculumItem(id: 'de_1_1_4', hanzi: 'Wie heißen Sie? Woher kommen Sie?', pinyin: '[vi hai-sen zi? vo-heer ko-men zi?]', meaning: 'Siapa nama Anda? Dari mana asal Anda?', guide: 'Dalam kalimat tanya kata-tanya (W-Frage), kata kerja selalu di posisi ke-2!'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u1_2',
      level: 1,
      code: 'Level A1.2',
      title: 'A1: Angka, Waktu, Hari & Belanja',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Untuk menanyakan harga pakai "Wie viel kostet das?".\n'
          '2. Posisi kata kerja dalam kalimat berita Jerman SELALU di posisi ke-2!',
      items: [
        CurriculumItem(id: 'de_1_2_1', hanzi: 'Wie spät ist es? Es ist neun Uhr.', pinyin: '[vi sy-peet ist es?]', meaning: 'Jam berapa sekarang? Sekarang jam sembilan.', guide: 'Uhr = jam/pukul.'),
        CurriculumItem(id: 'de_1_2_2', hanzi: 'Wie viel kostet dieser Apfel? Zwei Euro.', pinyin: '[vi fil kos-tet di-zer ap-fel?]', meaning: 'Berapa harga apel ini? Dua euro.', guide: 'kosten = berharga.'),
        CurriculumItem(id: 'de_1_2_3', hanzi: 'Heute ist Montag, morgen habe ich frei.', pinyin: '[hoi-te ist mon-tak...]', meaning: 'Hari ini hari Senin, besok saya libur.', guide: 'Perhatikan "habe" tetap di posisi ke-2 setelah "morgen" (Inversi).'),
        CurriculumItem(id: 'de_1_2_4', hanzi: 'Ich hätte gern eine Flasche Wasser.', pinyin: '[ikh he-te gern ai-ne fla-sye va-ser]', meaning: 'Saya mau sebotol air mineral (sopan).', guide: '"Ich hätte gern..." lebih sopan daripada "Ich will...".'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u1_3',
      level: 1,
      code: 'Level A1.3',
      title: 'A1: Negasi (nicht / kein) & Frasa Penyelamat',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Gunakan "kein/keine" untuk menyangkal kata benda (Ich habe kein Geld = Saya tidak punya uang).\n'
          '2. Gunakan "nicht" untuk menyangkal kata kerja atau kata sifat (Ich verstehe nicht).',
      items: [
        CurriculumItem(id: 'de_1_3_1', hanzi: 'Ich habe leider keine Zeit.', pinyin: '[ikh ha-be lai-der kai-ne tsait] • kein', meaning: 'Sayangnya saya tidak punya waktu.', guide: 'die Zeit (feminin) disangkal memakai keine Zeit.'),
        CurriculumItem(id: 'de_1_3_2', hanzi: 'Entschuldigung, ich verstehe das nicht.', pinyin: '[ent-syul-di-gung, ikh fer-syte-he das nikht]', meaning: 'Maaf, saya tidak mengerti itu.', guide: 'Kalimat wajib saat lawan bicara terlalu cepat.'),
        CurriculumItem(id: 'de_1_3_3', hanzi: 'Können Sie bitte etwas langsamer sprechen?', pinyin: '[koe-nen zi bi-te et-vas lang-za-mer sypre-khen?]', meaning: 'Bisakah Anda berbicara sedikit lebih pelan?', guide: 'Modalverb "können" di depan, kata kerja asli "sprechen" di paling belakang!'),
        CurriculumItem(id: 'de_1_3_4', hanzi: 'Sprechen Sie Englisch? Ich lerne noch Deutsch.', pinyin: '[sypre-khen zi eng-lisy?]', meaning: 'Apakah Anda bicara Inggris? Saya masih belajar Jerman.', guide: 'Pertanyaan ya/tidak dimulai langsung dengan kata kerja.'),
      ],
    ),

    // ==================== LEVEL 2 / A2 (3 UNIT) ====================
    CurriculumUnit(
      id: 'de_u2_1',
      level: 2,
      code: 'Level A2.1',
      title: 'A2: Masa Lampau Perfekt (haben/sein + ge-...-t/-en)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Dalam percakapan lisan lampau, bahasa Jerman memakai Perfekt: Subjek + haben/sein + ... + Partizip II di akhir kalimat.\n'
          '2. Pakai "sein" untuk kata kerja berpindah tempat (gehen, fahren, fliegen) atau perubahan kondisi.',
      items: [
        CurriculumItem(id: 'de_2_1_1', hanzi: 'Gestern habe ich meine Freunde getroffen.', pinyin: '[Perfekt + haben] • treffen -> getroffen', meaning: 'Kemarin saya bertemu teman-teman saya.', guide: 'Kata kerja bantu "habe" di posisi 2, "getroffen" di paling belakang!'),
        CurriculumItem(id: 'de_2_1_2', hanzi: 'Letztes Jahr bin ich nach Berlin gefahren.', pinyin: '[Perfekt + sein] • fahren -> gefahren', meaning: 'Tahun lalu saya pergi (naik kendaraan) ke Berlin.', guide: '"fahren" menyatakan perpindahan, sehingga memakai "bin" (sein).'),
        CurriculumItem(id: 'de_2_1_3', hanzi: 'Hast du am Wochenende gut geschlafen?', pinyin: '[Tanya Perfekt]', meaning: 'Apakah kamu tidur nyenyak di akhir pekan?', guide: 'schlafen -> geschlafen.'),
        CurriculumItem(id: 'de_2_1_4', hanzi: 'Am Abend war ich sehr müde und hatte Hunger.', pinyin: '[Präteritum: war & hatte]', meaning: 'Saat malam saya sangat lelah dan merasa lapar.', guide: 'Untuk sein (war) dan haben (hatte), orang Jerman lebih sering pakai bentuk singkat ini.'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u2_2',
      level: 2,
      code: 'Level A2.2',
      title: 'A2: Modalverben & Kasus Akkusativ / Dativ Dasar',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Modalverben (müssen, dürfen, sollen, können) selalu menendang kata kerja kedua ke akhir kalimat dalam bentuk dasar (Infinitiv).\n'
          '2. Setelah kata depan "mit, zu, bei, nach, aus, von", kata benda selalu berbentuk Dativ (dem/der)!',
      items: [
        CurriculumItem(id: 'de_2_2_1', hanzi: 'Ich muss heute bis achtzehn Uhr arbeiten.', pinyin: '[Modalverb: müssen]', meaning: 'Saya harus bekerja sampai jam 6 sore hari ini.', guide: 'muss (posisi 2) ... arbeiten (paling akhir).'),
        CurriculumItem(id: 'de_2_2_2', hanzi: 'Darf man hier Fotos machen?', pinyin: '[Modalverb: dürfen]', meaning: 'Apakah orang boleh mengambil foto di sini?', guide: 'dürfen = boleh / diizinkan; man = orang secara umum.'),
        CurriculumItem(id: 'de_2_2_3', hanzi: 'Ich fahre jeden Morgen mit dem Bus zur Arbeit.', pinyin: '[Dativ: mit dem Bus]', meaning: 'Setiap pagi saya naik bus ke tempat kerja.', guide: 'der Bus berubah menjadi "dem Bus" karena ada "mit" (Dativ).'),
        CurriculumItem(id: 'de_2_2_4', hanzi: 'Kannst du mir bitte den Weg zum Bahnhof zeigen?', pinyin: '[Dativ mir + Akkusativ den Weg]', meaning: 'Bisakah kamu tunjukkan jalan ke stasiun padaku?', guide: 'mir = kepada saya (Dativ).'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u2_3',
      level: 2,
      code: 'Level A2.3',
      title: 'A2: Kata Kerja Terpisah & Kalimat Hubung (weil / dass)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Pada kata kerja terpisah (aufstehen, einkaufen), awalannya melompat ke akhir kalimat!\n'
          '2. Setelah kata hubung "weil (karena)" atau "dass (bahwa)", kata kerja utama pindah ke PALING AKHIR kalimat.',
      items: [
        CurriculumItem(id: 'de_2_3_1', hanzi: 'Ich stehe jeden Tag um sechs Uhr auf.', pinyin: '[Trennbares Verb: aufstehen]', meaning: 'Saya bangun setiap hari pukul enam pagi.', guide: 'aufstehen terpecah menjadi "stehe ... auf".'),
        CurriculumItem(id: 'de_2_3_2', hanzi: 'Ich bleibe zu Hause, weil es heute stark regnet.', pinyin: '[Nebensatz: weil]', meaning: 'Saya tinggal di rumah karena hari ini hujan deras.', guide: 'Perhatikan "regnet" didorong ke paling belakang oleh "weil".'),
        CurriculumItem(id: 'de_2_3_3', hanzi: 'Ich finde, dass Deutsch eine logische Sprache ist.', pinyin: '[Nebensatz: dass]', meaning: 'Menurutku bahasa Jerman adalah bahasa yang logis.', guide: '"ist" berada di paling akhir setelah "dass".'),
        CurriculumItem(id: 'de_2_3_4', hanzi: 'Dieses Handy ist viel teurer als mein altes Handy.', pinyin: '[Komparativ + als]', meaning: 'HP ini jauh lebih mahal daripada HP lamaku.', guide: 'Untuk membandingkan gunakan Komparativ (-er) + als.'),
      ],
    ),

    // ==================== LEVEL 3 / B1 (3 UNIT) ====================
    CurriculumUnit(
      id: 'de_u3_1',
      level: 3,
      code: 'Level B1.1',
      title: 'B1: Kalimat Bertingkat (obwohl, während, wenn) & Urutan Kata',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Di level B1 kamu wajib lancar menggabungkan Nebensatz (anak kalimat) dengan Hauptsatz (induk kalimat).\n'
          '2. Aturan emas B1: Jika kalimat diawali anak kalimat ("Obwohl..."), maka kata kerja induk kalimat langsung menempel setelah koma! (Verb-Komma-Verb).',
      items: [
        CurriculumItem(id: 'de_3_1_1', hanzi: 'Obwohl die Grammatik schwer ist, macht mir Deutsch Spaß.', pinyin: '[obwohl = walaupun]', meaning: 'Meskipun tata bahasanya sulit, bahasa Jerman menyenangkan bagiku.', guide: 'Perhatikan "ist, macht" (kata kerja bertemu kata kerja di koma)!'),
        CurriculumItem(id: 'de_3_1_2', hanzi: 'Wenn ich mehr Zeit hätte, würde ich täglich lesen.', pinyin: '[wenn = jika/apabila]', meaning: 'Jika saya punya lebih banyak waktu, saya akan membaca tiap hari.', guide: 'Menggabungkan syarat "wenn" dengan bentuk pengandaian.'),
        CurriculumItem(id: 'de_3_1_3', hanzi: 'Während ich koche, hört mein Bruder Musik.', pinyin: '[während = sementara]', meaning: 'Sementara saya memasak, adikku mendengarkan musik.', guide: 'während untuk dua kejadian bersamaan.'),
        CurriculumItem(id: 'de_3_1_4', hanzi: 'Ich habe den Regenschirm vergessen, deshalb bin ich nass geworden.', pinyin: '[deshalb = oleh karena itu]', meaning: 'Saya lupa payung, oleh karena itu saya jadi basah kuyup.', guide: '"deshalb" tidak memindah kata kerja ke akhir, melainkan langsung diikuti kata kerja (Inversi).'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u3_2',
      level: 3,
      code: 'Level B1.2',
      title: 'B1: Kalimat Pasif (Passiv) & Konjungsi Ganda',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Bentuk Pasif Sekarang: Subjek + werden (wird/werden) + ... + Partizip II.\n'
          '2. Pelajari pasangan kata hubung: "entweder…oder" (entah…atau) dan "weder…noch" (tidak…maupun).',
      items: [
        CurriculumItem(id: 'de_3_2_1', hanzi: 'Das Paket wird morgen früh geliefert.', pinyin: '[Passiv Präsens]', meaning: 'Paketnya akan diantar besok pagi.', guide: 'wird + geliefert = sedang/akan diantar.'),
        CurriculumItem(id: 'de_3_2_2', hanzi: 'In der Bibliothek darf nicht laut gesprochen werden.', pinyin: '[Passiv + Modalverb]', meaning: 'Di perpustakaan tidak boleh berbicara keras.', guide: 'Passiv dengan modalverb: dürfen + Partizip II + werden.'),
        CurriculumItem(id: 'de_3_2_3', hanzi: 'Wir fahren entweder mit dem Zug oder mit dem Auto.', pinyin: '[entweder ... oder]', meaning: 'Kita pergi entah naik kereta atau naik mobil.', guide: 'Menyatakan dua pilihan.'),
        CurriculumItem(id: 'de_3_2_4', hanzi: 'Er trinkt weder Kaffee noch schwarzen Tee.', pinyin: '[weder ... noch]', meaning: 'Dia tidak minum kopi maupun teh hitam.', guide: 'Jangan tambahkan "nicht" lagi saat memakai weder...noch!'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u3_3',
      level: 3,
      code: 'Level B1.3',
      title: 'B1: Konjunktiv II (Pengandaian & Kesopanan) + zu + Infinitiv',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Konjunktiv II (würde, könnte, hätte, wäre) digunakan untuk permintaan sangat sopan, saran, dan pengandaian.\n'
          '2. Konstruksi "um ... zu" berarti "untuk / agar".',
      items: [
        CurriculumItem(id: 'de_3_3_1', hanzi: 'Könnten Sie mir bitte bei diesem Formular helfen?', pinyin: '[Konjunktiv II Sopan]', meaning: 'Sudikah Anda membantu saya mengisi formulir ini?', guide: '"Könnten" jauh lebih sopan daripada "Können".'),
        CurriculumItem(id: 'de_3_3_2', hanzi: 'An deiner Stelle würde ich sofort mit ihm sprechen.', pinyin: '[Saran: An deiner Stelle]', meaning: 'Jika aku di posisimu, aku akan langsung bicara dengannya.', guide: 'Ungkapan klasik B1 untuk memberi nasihat.'),
        CurriculumItem(id: 'de_3_3_3', hanzi: 'Ich lerne Deutsch, um in Deutschland zu studieren.', pinyin: '[Tujuan: um ... zu]', meaning: 'Saya belajar bahasa Jerman untuk kuliah di Jerman.', guide: 'Dipakai jika subjek di kedua bagian kalimat adalah orang yang sama.'),
        CurriculumItem(id: 'de_3_3_4', hanzi: 'Es ist wichtig, jeden Tag mindestens fünfzehn Minuten zu üben.', pinyin: '[Infinitivsatz mit zu]', meaning: 'Penting untuk berlatih setidaknya 15 menit setiap hari.', guide: 'Kata kerja + "zu" ditaruh di akhir.'),
      ],
    ),

    // ==================== LEVEL 4 / B2 (3 UNIT) ====================
    CurriculumUnit(
      id: 'de_u4_1',
      level: 4,
      code: 'Level B2.1',
      title: 'B2: Struktur Lanjut (je…desto, sowohl…als auch, statt…zu)',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Level B2 menuntut kelancaran berargumen dengan variasi konjungsi tingkat lanjut.\n'
          '2. Perhatikan "je + Komparativ ... (kata kerja di akhir), desto + Komparativ + kata kerja".',
      items: [
        CurriculumItem(id: 'de_4_1_1', hanzi: 'Je öfter man spricht, desto sicherer wird man in der Aussprache.', pinyin: '[je ... desto]', meaning: 'Semakin sering orang berbicara, semakin percaya diri dalam pelafalan.', guide: 'Padanan dari pola Mandarin 越…越…!'),
        CurriculumItem(id: 'de_4_1_2', hanzi: 'Diese App eignet sich sowohl für Anfänger als auch für Fortgeschrittene.', pinyin: '[sowohl ... als auch]', meaning: 'Aplikasi ini cocok baik untuk pemula maupun tingkat lanjut.', guide: 'Artinya mencakup kedua hal sekaligus.'),
        CurriculumItem(id: 'de_4_1_3', hanzi: 'Statt den ganzen Abend fernzusehen, sollten wir lieber spazieren gehen.', pinyin: '[statt ... zu]', meaning: 'Daripada menonton TV semalaman, sebaiknya kita jalan-jalan saja.', guide: 'Pada kata kerja terpisah (fernsehen), "zu" diselipkan di tengah: fernzusehen!'),
        CurriculumItem(id: 'de_4_1_4', hanzi: 'Er verließ das Zimmer, ohne ein einziges Wort zu sagen.', pinyin: '[ohne ... zu]', meaning: 'Dia meninggalkan ruangan tanpa mengucapkan sepatah kata pun.', guide: 'ohne ... zu + Infinitiv = tanpa melakukan...'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u4_2',
      level: 4,
      code: 'Level B2.2',
      title: 'B2: Opini, Diskusi Profesional & Kontra-Argumen',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Matikan teks arti/panduan dan latih membaca opini panjang ini secara langsung.\n'
          '2. Gunakan "einerseits ... andererseits" untuk membahas pro dan kontra secara seimbang.',
      items: [
        CurriculumItem(id: 'de_4_2_1', hanzi: 'Meiner Meinung nach bietet das Homeoffice viele Vorteile für die Work-Life-Balance.', pinyin: '[Opini B2]', meaning: 'Menurut pendapat saya, kerja dari rumah menawarkan banyak keuntungan bagi keseimbangan hidup.', guide: 'Meiner Meinung nach = Menurut pendapat saya (posisi 1, langsung diikuti kata kerja "bietet").'),
        CurriculumItem(id: 'de_4_2_2', hanzi: 'Einerseits spart man viel Zeit, andererseits fehlt oft der persönliche Kontakt.', pinyin: '[einerseits ... andererseits]', meaning: 'Di satu sisi orang hemat banyak waktu, di sisi lain kontak personal sering kurang.', guide: 'Struktur emas untuk esai dan presentasi B2.'),
        CurriculumItem(id: 'de_4_2_3', hanzi: 'Trotz der hohen Kosten lohnt sich eine Weiterbildung langfristig.', pinyin: '[Preposisi Genitiv: trotz]', meaning: 'Meskipun biayanya tinggi, pelatihan lanjutan sepadan dalam jangka panjang.', guide: 'trotz + Genitiv (der hohen Kosten).'),
        CurriculumItem(id: 'de_4_2_4', hanzi: 'Ich bin fest davon überzeugt, dass regelmäßiges Üben zum Erfolg führt.', pinyin: '[Verben mit Präposition]', meaning: 'Saya sangat yakin bahwa latihan rutin membawa pada kesuksesan.', guide: 'überzeugt sein von -> "davon überzeugt, dass..."'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u4_3',
      level: 4,
      code: 'Level B2.3',
      title: 'B2: Nominalisasi, Genitiv (wegen, aufgrund) & Partizip',
      focus: 'Reading, Listening & Speaking',
      instruction: '1. Bahasa Jerman formal (berita/kantor) sering mengubah kata kerja menjadi kata benda (Nominalisasi).\n'
          '2. Pelajari preposisi penyebab resmi: "wegen" dan "aufgrund" yang diikuti kasus Genitiv.',
      items: [
        CurriculumItem(id: 'de_4_3_1', hanzi: 'Aufgrund des starken Regens musste die Veranstaltung abgesagt werden.', pinyin: '[aufgrund + Genitiv]', meaning: 'Dikarenakan hujan deras, acara tersebut terpaksa dibatalkan.', guide: 'des starken Regens adalah bentuk Genitiv maskulin.'),
        CurriculumItem(id: 'de_4_3_2', hanzi: 'Im Vergleich zum Vorjahr hat sich die Qualität deutlich verbessert.', pinyin: '[im Vergleich zu]', meaning: 'Dibandingkan tahun lalu, kualitasnya meningkat secara jelas.', guide: 'sich verbessern = membaik/meningkat.'),
        CurriculumItem(id: 'de_4_3_3', hanzi: 'Die gestern veröffentlichte Studie zeigt überraschende Ergebnisse.', pinyin: '[Partizipialattribut]', meaning: 'Studi yang dipublikasikan kemarin menunjukkan hasil yang mengejutkan.', guide: 'Ciri khas teks bacaan B2/C1: keterangan ditaruh di antara artikel "Die" dan kata benda "Studie"!'),
        CurriculumItem(id: 'de_4_3_4', hanzi: 'Wegen eines technischen Fehlers war das System vorübergehend nicht erreichbar.', pinyin: '[wegen + Genitiv]', meaning: 'Karena sebuah kesalahan teknis, sistem sementara tidak dapat diakses.', guide: 'eines technischen Fehlers = Genitiv.'),
      ],
    ),

    // ==================== LEVEL 5 / C1 (2 UNIT) ====================
    CurriculumUnit(
      id: 'de_u5_1',
      level: 5,
      code: 'Level C1.1',
      title: 'C1: Konjunktiv I (Berita/Laporan) & Partikel Nuansa (doch, eben, halt)',
      focus: 'Reading, Listening & Speaking Lanjut',
      instruction: '1. Di level C1, kalimat berita resmi memakai Konjunktiv I (sei, habe, könne) untuk mengutip ucapan orang lain secara netral.\n'
          '2. Dalam percakapan alami, penutur asli memakai Modalpartikel (doch, mal, eben) untuk memberi nuansa emosi.',
      items: [
        CurriculumItem(id: 'de_5_1_1', hanzi: 'Die Ministerin erklärte, die Wirtschaft habe sich schneller erholt als erwartet.', pinyin: '[Konjunktiv I: habe]', meaning: 'Menteri menjelaskan bahwa perekonomian telah pulih lebih cepat dari perkiraan.', guide: '"habe" menunjukkan kutipan tidak langsung (Indirekte Rede) khas berita Jerman.'),
        CurriculumItem(id: 'de_5_1_2', hanzi: 'Es sei noch zu früh, um endgültige Schlussfolgerungen zu ziehen.', pinyin: '[Konjunktiv I: sei]', meaning: '(Dilaporkan bahwa) masih terlalu dini untuk menarik kesimpulan akhir.', guide: 'Konjunktiv I dari "ist" adalah "sei".'),
        CurriculumItem(id: 'de_5_1_3', hanzi: 'Das kann man doch nicht einfach so stehen lassen!', pinyin: '[Modalpartikel: doch]', meaning: 'Masa hal seperti itu dibiarkan begitu saja sih!', guide: '"doch" memberi penekanan ketidaksetujuan atau pengingat.'),
        CurriculumItem(id: 'de_5_1_4', hanzi: 'Da lässt sich eben nichts machen, wir müssen uns anpassen.', pinyin: '[Modalpartikel: eben]', meaning: 'Yah memang tidak bisa diapa-apakan lagi, kita harus beradaptasi.', guide: '"eben / halt" menandakan fakta yang harus diterima.'),
      ],
    ),
    CurriculumUnit(
      id: 'de_u5_2',
      level: 5,
      code: 'Level C1.2',
      title: 'C1: Gaya Akademik (Funktionsverbgefüge) & Syarat Kompleks',
      focus: 'Reading, Listening & Speaking Lanjut',
      instruction: '1. Funktionsverbgefüge adalah pasangan kata benda + kata kerja formal (contoh: "in Betracht ziehen" = mempertimbangkan).\n'
          '2. Gunakan "vorausgesetzt, dass" dan "sofern" untuk syarat tingkat akademik/bisnis.',
      items: [
        CurriculumItem(id: 'de_5_2_1', hanzi: 'Wir sollten alle möglichen Konsequenzen sorgfältig in Betracht ziehen.', pinyin: '[Funktionsverbgefüge]', meaning: 'Kita sebaiknya mempertimbangkan seluruh konsekuensi yang mungkin dengan saksama.', guide: 'in Betracht ziehen = berücksichtigen / mempertimbangkan.'),
        CurriculumItem(id: 'de_5_2_2', hanzi: 'Die Universität stellt den Studierenden zahlreiche Ressourcen zur Verfügung.', pinyin: '[zur Verfügung stellen]', meaning: 'Universitas menyediakan beragam sumber daya bagi para mahasiswa.', guide: 'zur Verfügung stellen = menyediakan.'),
        CurriculumItem(id: 'de_5_2_3', hanzi: 'Das Projekt kann umgesetzt werden, vorausgesetzt, dass die Finanzierung gesichert ist.', pinyin: '[Syarat C1: vorausgesetzt, dass]', meaning: 'Proyek dapat dilaksanakan, dengan prasyarat bahwa pendanaannya terjamin.', guide: 'vorausgesetzt, dass = asalkan / dengan syarat bahwa.'),
        CurriculumItem(id: 'de_5_2_4', hanzi: 'Zusammenfassend lässt sich festhalten, dass kontinuierliche Praxis unverzichtbar bleibt.', pinyin: '[Simpulan Akademik C1]', meaning: 'Sebagai rangkuman dapat ditegaskan bahwa praktik berkelanjutan tetap tak tergantikan.', guide: 'sich festhalten lassen = dapat ditegaskan/disimpulkan.'),
      ],
    ),
  ];

  static const List<QuizQuestion> levelQuizzes = [
    // Level 0
    QuizQuestion(level: 0, promptHanzi: 'eins, zwei, drei', promptPinyin: 'Diftong "ei"', questionText: 'Bagaimana bunyi gabungan huruf "ei" dalam bahasa Jerman?', options: ['Dibaca "EI" seperti hei', 'Dibaca "AI" seperti sampai', 'Dibaca "II" panjang', 'Dibaca "OI"'], correctIndex: 1),
    QuizQuestion(level: 0, promptHanzi: 'die Straße', promptPinyin: 'Huruf "ß"', questionText: 'Huruf "ß" (Eszett) dilafalkan seperti...', options: ['B tebal', 'Z mendengung', 'SS tajam', 'SY tebal'], correctIndex: 2),
    QuizQuestion(level: 0, promptHanzi: 'das Wasser / der Zug', promptPinyin: 'Konsonan w & z', questionText: 'Bagaimana bunyi "w" dan "z" di awal kata Jerman?', options: ['w dibaca U, z dibaca J', 'w dibaca V, z dibaca TS', 'w dibaca F, z dibaca S', 'w dibaca W, z dibaca Z'], correctIndex: 1),
    QuizQuestion(level: 0, promptHanzi: 'der / die / das', promptPinyin: 'Artikel', questionText: 'Aturan penulisan kata benda dalam bahasa Jerman adalah...', options: ['Selalu huruf kecil', 'Selalu diawali HURUF BESAR', 'Hanya di awal kalimat huruf besar', 'Tidak punya artikel'], correctIndex: 1),

    // Level 1 (A1)
    QuizQuestion(level: 1, promptHanzi: 'Ich ___ aus Indonesien.', promptPinyin: 'Subjek: ich', questionText: 'Bentuk kata kerja "kommen" untuk "ich" adalah...', options: ['kommst', 'kommt', 'komme', 'kommen'], correctIndex: 2),
    QuizQuestion(level: 1, promptHanzi: 'Ich habe ___ Zeit.', promptPinyin: 'die Zeit (feminin)', questionText: 'Kata sangkal yang tepat sebelum kata benda "Zeit" adalah...', options: ['nicht', 'keine', 'kein', 'nichts'], correctIndex: 1),
    QuizQuestion(level: 1, promptHanzi: 'Morgen ___ ich frei.', promptPinyin: 'Aturan posisi kata kerja', questionText: 'Karena "Morgen" di posisi 1, kata kerja "habe" berada di...', options: ['Posisi paling akhir', 'Posisi ke-2 (setelah Morgen)', 'Posisi ke-3 (setelah ich)', 'Tidak perlu kata kerja'], correctIndex: 1),
    QuizQuestion(level: 1, promptHanzi: 'Können Sie langsamer ___?', promptPinyin: 'Modalverb + Infinitiv', questionText: 'Bentuk "sprechen" di akhir kalimat modalverb adalah...', options: ['spreche', 'sprichst', 'sprechen', 'gesprochen'], correctIndex: 2),

    // Level 2 (A2)
    QuizQuestion(level: 2, promptHanzi: 'Letztes Jahr ___ ich nach Berlin gefahren.', promptPinyin: 'Perfekt: fahren', questionText: 'Kata kerja bantu Perfekt untuk "fahren" (berpindah tempat) adalah...', options: ['habe', 'bin', 'werde', 'hatte'], correctIndex: 1),
    QuizQuestion(level: 2, promptHanzi: 'Ich fahre mit ___ Bus.', promptPinyin: 'der Bus + mit (Dativ)', questionText: 'Setelah preposisi "mit", artikel "der" berubah menjadi...', options: ['den', 'dem', 'des', 'die'], correctIndex: 1),
    QuizQuestion(level: 2, promptHanzi: 'Ich bleibe zu Hause, weil es heute stark ___.', promptPinyin: 'Nebensatz: weil', questionText: 'Posisi kata kerja "regnet" setelah "weil" berada di...', options: ['Tepat setelah weil', 'Tepat setelah es', 'Paling akhir kalimat', 'Dihapus'], correctIndex: 2),
    QuizQuestion(level: 2, promptHanzi: 'Ich stehe um sechs Uhr ___.', promptPinyin: 'aufstehen', questionText: 'Awalan kata kerja terpisah yang melompat ke akhir adalah...', options: ['auf', 'aus', 'ein', 'an'], correctIndex: 0),

    // Level 3 (B1)
    QuizQuestion(level: 3, promptHanzi: 'Obwohl es schwer ist, ___ mir Deutsch Spaß.', promptPinyin: 'Verb-Komma-Verb', questionText: 'Setelah koma pada anak kalimat pembuka, posisi pertama diisi oleh...', options: ['Subjek', 'Kata kerja langsung (macht)', 'Kata keterangan', 'Koma lagi'], correctIndex: 1),
    QuizQuestion(level: 3, promptHanzi: 'Das Paket ___ morgen geliefert.', promptPinyin: 'Passiv Präsens', questionText: 'Kata kerja bantu kalimat pasif adalah...', options: ['hat', 'ist', 'wird', 'kann'], correctIndex: 2),
    QuizQuestion(level: 3, promptHanzi: 'Er trinkt ___ Kaffee noch Tee.', promptPinyin: 'Konjungsi negatif ganda', questionText: 'Pasangan kata untuk "noch" (tidak... maupun...) adalah...', options: ['entweder', 'sowohl', 'weder', 'zwar'], correctIndex: 2),
    QuizQuestion(level: 3, promptHanzi: 'Ich lerne Deutsch, ___ in Berlin zu studieren.', promptPinyin: 'Menyatakan tujuan', questionText: 'Kata hubung untuk tujuan "untuk / agar" dengan subjek sama adalah...', options: ['weil', 'um', 'obwohl', 'während'], correctIndex: 1),

    // Level 4 (B2)
    QuizQuestion(level: 4, promptHanzi: 'Je öfter man spricht, ___ sicherer wird man.', promptPinyin: 'Perbandingan bertingkat', questionText: 'Pasangan kata untuk "Je..." adalah...', options: ['als', 'desto', 'aber', 'sondern'], correctIndex: 1),
    QuizQuestion(level: 4, promptHanzi: '___ des starken Regens blieben wir drinnen.', promptPinyin: 'Preposisi Genitiv', questionText: 'Preposisi formal bermakna "dikarenakan" di bawah ini adalah...', options: ['Aufgrund', 'Ohne', 'Gegen', 'Durch'], correctIndex: 0),
    QuizQuestion(level: 4, promptHanzi: 'Statt den ganzen Abend ___, gingen wir raus.', promptPinyin: 'fernsehen + zu', questionText: 'Bentuk "zu + Infinitiv" yang benar untuk kata kerja terpisah "fernsehen" adalah...', options: ['zu fernsehen', 'fernzusehen', 'fernsehen zu', 'gefernsehen'], correctIndex: 1),
    QuizQuestion(level: 4, promptHanzi: 'Die gestern ___ Studie ist neu.', promptPinyin: 'Partizipialattribut', questionText: 'Ciri khas struktur "Die gestern veröffentlichte Studie" adalah...', options: ['Keterangan ditaruh di antara artikel & kata benda', 'Memakai kalimat pasif lampau', 'Tanpa artikel', 'Kata kerja di depan'], correctIndex: 0),

    // Level 5 (C1)
    QuizQuestion(level: 5, promptHanzi: 'Die Ministerin erklärte, die Lage ___ sich verbessert.', promptPinyin: 'Konjunktiv I (Indirekte Rede)', questionText: 'Bentuk Konjunktiv I dari "hat" untuk laporan berita netral adalah...', options: ['hatte', 'habe', 'hätte', 'wäre'], correctIndex: 1),
    QuizQuestion(level: 5, promptHanzi: 'Wir müssen alle Risiken in ___ ziehen.', promptPinyin: 'Funktionsverbgefüge', questionText: 'Frasa formal bermakna "mempertimbangkan" adalah "in ___ ziehen".', options: ['Betracht', 'Verfügung', 'Frage', 'Anspruch'], correctIndex: 0),
    QuizQuestion(level: 5, promptHanzi: 'Wir starten das Projekt, ___, dass alles bereit ist.', promptPinyin: 'Syarat C1', questionText: 'Kata penghubung C1 bermakna "dengan prasyarat bahwa" adalah...', options: ['trotzdem', 'vorausgesetzt', 'deswegen', 'während'], correctIndex: 1),
    QuizQuestion(level: 5, promptHanzi: 'Da lässt sich ___ nichts machen.', promptPinyin: 'Modalpartikel', questionText: 'Partikel "eben / halt" memberi nuansa...', options: ['Pertanyaan terkejut', 'Fakta yang mau tidak mau diterima', 'Perintah marah', 'Keraguan tinggi'], correctIndex: 1),
  ];

  static const List<RoleplayScenario> roleplayScenarios = [
    RoleplayScenario(
      level: 1,
      title: 'A1 • Kennenlernen (Perkenalan)',
      steps: [
        RoleplayStep(
          botHanzi: 'Guten Tag! Ich heiße Lukas. Wie heißen Sie und woher kommen Sie?',
          botPinyin: '[gu-ten tak! ikh hai-se Lukas]',
          botMeaning: 'Selamat siang! Nama saya Lukas. Siapa nama Anda dan dari mana asal Anda?',
          options: [
            RoleplayOption(hanzi: 'Hallo Lukas! Ich heiße Andi und komme aus Indonesien.', pinyin: '[ha-lo Lukas! ikh hai-se Andi...]', meaning: 'Halo Lukas! Nama saya Andi dan berasal dari Indonesia.', nextStepIndex: 1),
          ],
        ),
        RoleplayStep(
          botHanzi: 'Sehr schön! Sprechen Sie schon ein bisschen Deutsch?',
          botPinyin: '[zeer syoen! sypre-khen zi syon ain bis-yen Doitsy?]',
          botMeaning: 'Bagus sekali! Apakah Anda sudah bisa bicara sedikit bahasa Jerman?',
          options: [
            RoleplayOption(hanzi: 'Ja, ich lerne noch Deutsch, aber es macht Spaß!', pinyin: '[ya, ikh ler-ne nokh Doitsy]', meaning: 'Ya, saya masih belajar Jerman, tapi menyenangkan!', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      level: 2,
      title: 'A2 • Am Wochenende (Akhir Pekan)',
      steps: [
        RoleplayStep(
          botHanzi: 'Was hast du am letzten Wochenende gemacht?',
          botPinyin: '[vas hast du am lets-ten vo-khen-en-de ge-makht?]',
          botMeaning: 'Apa yang kamu lakukan akhir pekan kemarin?',
          options: [
            RoleplayOption(hanzi: 'Ich bin nach Berlin gefahren und habe meine Freunde getroffen.', pinyin: '[Perfekt dengan sein & haben]', meaning: 'Saya pergi ke Berlin dan bertemu teman-teman saya.', nextStepIndex: 1),
          ],
        ),
        RoleplayStep(
          botHanzi: 'Klingt toll! Musst du morgen früh arbeiten?',
          botPinyin: '[klingt tol! must du mor-gen frü ar-bai-ten?]',
          botMeaning: 'Kedengarannya seru! Apakah besok pagi kamu harus bekerja?',
          options: [
            RoleplayOption(hanzi: 'Ja, ich stehe um sechs Uhr auf, weil ich viel zu tun habe.', pinyin: '[trennbares Verb + weil]', meaning: 'Ya, saya bangun jam enam karena banyak pekerjaan.', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      level: 3,
      title: 'B1 • Ratschlag geben (Memberi Saran)',
      steps: [
        RoleplayStep(
          botHanzi: 'Obwohl ich viel übe, mache ich beim Sprechen noch Fehler. Was soll ich tun?',
          botPinyin: '[ob-vool ikh fil ü-be...]',
          botMeaning: 'Meskipun saya banyak berlatih, saya masih membuat kesalahan saat bicara. Apa yang harus saya lakukan?',
          options: [
            RoleplayOption(hanzi: 'An deiner Stelle würde ich jeden Tag laut vorlesen, um sicherer zu werden.', pinyin: '[Konjunktiv II + um...zu]', meaning: 'Di posisimu, aku akan membaca nyaring tiap hari agar lebih percaya diri.', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      level: 4,
      title: 'B2 • Diskussion über Homeoffice',
      steps: [
        RoleplayStep(
          botHanzi: 'Wie stehen Sie zum Thema Homeoffice? Hat es mehr Vorteile oder Nachteile?',
          botPinyin: '[Diskusi Profesional B2]',
          botMeaning: 'Bagaimana pendapat Anda soal topik kerja dari rumah? Lebih banyak kelebihan atau kekurangannya?',
          options: [
            RoleplayOption(hanzi: 'Einerseits spart man viel Zeit, andererseits fehlt manchmal der persönliche Austausch.', pinyin: '[einerseits ... andererseits]', meaning: 'Di satu sisi hemat banyak waktu, di sisi lain terkadang kurang interaksi langsung.', nextStepIndex: null),
          ],
        ),
      ],
    ),
    RoleplayScenario(
      level: 5,
      title: 'C1 • Akademische Besprechung',
      steps: [
        RoleplayStep(
          botHanzi: 'Die Leitung berichtete, das Budget sei gekürzt worden. Können wir das Projekt trotzdem fortsetzen?',
          botPinyin: '[Konjunktiv I + Formal C1]',
          botMeaning: 'Pimpinan melaporkan bahwa anggaran telah dipangkas. Bisakah kita tetap melanjutkan proyeknya?',
          options: [
            RoleplayOption(hanzi: 'Wir sollten alle Alternativen in Betracht ziehen, vorausgesetzt, dass das Kernteam verfügbar bleibt.', pinyin: '[in Betracht ziehen + vorausgesetzt, dass]', meaning: 'Kita sebaiknya mempertimbangkan semua alternatif, dengan syarat tim inti tetap tersedia.', nextStepIndex: null),
          ],
        ),
      ],
    ),
  ];
}
