import 'package:flutter/material.dart';

import '../models/learn_topic.dart';

// Financial literacy content (Phase 5). Written in Bahasa Melayu for
// Malaysian university students. Facts about PTPTN, NSRC, the Consumer
// Credit Act 2025, mule-account offences, ASNB, KWSP, Tabung Haji, CDS
// accounts and the SC/BNM alert lists were checked against the sources
// listed with each topic on 1 December 2026. Rules and amounts can
// change: review this file before UAT and at least once a year.
// Content should be reviewed by the project supervisor.

/// Score (as a fraction) needed for a topic to count as completed.
const double quizPassMark = 0.6;

const List<LearnGroup> learnGroups = [
  LearnGroup('budget', 'Asas Bajet & Urus Elaun'),
  LearnGroup('ptptn', 'PTPTN & Dana Kecemasan'),
  LearnGroup('savings', 'Simpanan & Jimat di Kampus'),
  LearnGroup('debt', 'Hutang, BNPL & Penipuan'),
  LearnGroup('invest', 'Pelaburan Jangka Panjang'),
];

const _akpk = LearnSource('Agensi Kaunseling dan Pengurusan Kredit (AKPK)', 'https://www.akpk.org.my');
const _govFinEd = LearnSource(
  'MyGOV: Pendidikan Kewangan',
  'https://www.malaysia.gov.my/my/categories/kewangan-percukaian/pendidikan-kewangan',
);
const _bnmConsumer = LearnSource('Bank Negara Malaysia: Consumer Education', 'https://www.bnm.gov.my/consumer-info');
const _scAlert = LearnSource('Suruhanjaya Sekuriti: Senarai Peringatan Pelabur', 'https://www.sc.com.my/investor-alert');
const _bnmFca = LearnSource('BNM: Financial Consumer Alert', 'https://www.bnm.gov.my/financial-fraud-alerts');
const _bnmAsnbClone = LearnSource(
  'BNM: Kemas kini FCA (19 April 2024)',
  'https://www.bnm.gov.my/-/fca-update-240419',
);

/// Shown at the end of every investment article.
const _investDisclaimer = LearnSection(
  heading: 'Penafian',
  paragraphs: [
    'Artikel ini untuk tujuan pendidikan sahaja dan bukan nasihat pelaburan. Pulangan pelaburan tidak '
        'dijamin dan nilai pelaburan boleh turun. Baca dokumen rasmi produk dan dapatkan nasihat daripada '
        'pihak berlesen sebelum membuat keputusan.',
  ],
);

const List<LearnTopic> learnTopics = [
  // ---------------------------------------------------------------- budget
  LearnTopic(
    key: 'budget_basics',
    groupKey: 'budget',
    title: 'Asas Bajet Pelajar',
    summary: 'Bajet ialah pelan ke mana duit anda pergi, dibuat sebelum duit itu dibelanjakan.',
    minutes: 3,
    icon: Icons.account_balance_wallet_outlined,
    sections: [
      LearnSection(
        heading: 'Apa itu bajet?',
        paragraphs: [
          'Bajet ialah pelan ringkas yang menetapkan berapa banyak wang boleh dibelanjakan untuk setiap '
              'perkara dalam satu tempoh, contohnya sebulan atau satu semester. Tanpa bajet, ramai pelajar '
              'hanya sedar duit sudah habis apabila baki akaun hampir kosong.',
        ],
      ),
      LearnSection(
        heading: 'Lima langkah membina bajet',
        bullets: [
          'Kira semua wang masuk: elaun keluarga, PTPTN, biasiswa dan upah kerja sambilan.',
          'Tolak komitmen tetap dahulu: sewa, yuran, pengangkutan dan bil telefon.',
          'Asingkan simpanan pada awal bulan. Jangan tunggu baki di hujung bulan.',
          'Bahagikan baki kepada kategori harian seperti makan dan pengangkutan.',
          'Rekod setiap perbelanjaan dan semak bajet setiap minggu.',
        ],
      ),
      LearnSection(
        heading: 'Panduan 50/30/20',
        paragraphs: [
          'Satu panduan popular membahagikan pendapatan kepada 50% keperluan, 30% kehendak dan 20% '
              'simpanan. Bagi pelajar yang hidup dengan elaun terhad, bahagian keperluan biasanya lebih besar. '
              'Gunakan panduan ini sebagai titik mula dan ubah ikut keadaan sebenar anda. Yang penting, '
              'simpanan anda tidak menjadi sifar.',
        ],
      ),
      LearnSection(
        heading: 'Dalam SemSaver',
        paragraphs: [
          'Tetapkan had bulanan di tab Budget. SemSaver akan memberi amaran apabila perbelanjaan mencecah '
              '80% dan 100% had yang anda tetapkan.',
        ],
      ),
    ],
    keyPoints: [
      'Bajet ialah pelan, bukan hukuman.',
      'Bayar komitmen tetap dan simpanan dahulu.',
      'Semak bajet setiap minggu, bukan hanya di hujung bulan.',
    ],
    sources: [_akpk, _govFinEd],
    quiz: [
      QuizQuestion(
        question: 'Apakah maksud bajet?',
        options: [
          'Senarai barang yang sudah dibeli',
          'Pelan berapa banyak wang boleh dibelanjakan untuk setiap perkara dalam satu tempoh',
          'Baki dalam akaun bank',
          'Jumlah hutang PTPTN',
        ],
        answer: 1,
        explanation: 'Bajet dibuat sebelum berbelanja supaya anda tahu had bagi setiap perkara.',
      ),
      QuizQuestion(
        question: 'Elaun baru masuk. Apakah yang patut diasingkan dahulu?',
        options: [
          'Duit hiburan',
          'Komitmen tetap dan simpanan',
          'Duit membeli-belah dalam talian',
          'Tiada. Belanja dahulu, simpan baki.',
        ],
        answer: 1,
        explanation: 'Komitmen tetap mesti dibayar, dan simpanan yang diasingkan awal lebih mudah dikekalkan.',
      ),
      QuizQuestion(
        question: 'Dalam panduan 50/30/20, bahagian 20% biasanya untuk apa?',
        options: ['Hiburan', 'Makan', 'Simpanan', 'Pengangkutan'],
        answer: 2,
        explanation: '50% keperluan, 30% kehendak, 20% simpanan. Pelajar boleh mengubah peratusnya ikut keadaan.',
      ),
      QuizQuestion(
        question: 'Kenapa bajet patut disemak setiap minggu?',
        options: [
          'Supaya perbelanjaan boleh dibetulkan sebelum duit habis',
          'Kerana bank mewajibkannya',
          'Supaya elaun bertambah',
          'Tiada sebab khusus',
        ],
        answer: 0,
        explanation: 'Semakan mingguan memberi peluang untuk mengurangkan belanja lebih awal.',
      ),
      QuizQuestion(
        question: 'Ali menerima RM800. Sewa RM250 dan pengangkutan RM50. Berapakah baki selepas komitmen tetap?',
        options: ['RM550', 'RM500', 'RM450', 'RM600'],
        answer: 1,
        explanation: 'RM800 − RM250 − RM50 = RM500. Daripada baki inilah simpanan dan belanja harian dirancang.',
      ),
    ],
  ),
  LearnTopic(
    key: 'needs_wants',
    groupKey: 'budget',
    title: 'Keperluan vs Kehendak',
    summary: 'Bezakan apa yang anda perlukan dengan apa yang anda mahukan sebelum membeli.',
    minutes: 2,
    icon: Icons.shopping_cart_outlined,
    sections: [
      LearnSection(
        heading: 'Apa bezanya?',
        paragraphs: [
          'Keperluan ialah perkara yang anda perlukan untuk hidup dan belajar: makanan, tempat tinggal, '
              'pengangkutan ke kelas dan bahan kursus. Kehendak pula menyeronokkan tetapi boleh ditangguh atau '
              'dikurangkan, contohnya minuman kafe yang mahal, langganan hiburan dan pakaian baharu setiap bulan.',
        ],
      ),
      LearnSection(
        heading: 'Kawasan kelabu',
        paragraphs: [
          'Ada perkara yang bercampur. Makan ialah keperluan, tetapi makan di restoran mahal setiap hari '
              'ialah kehendak. Telefon ialah keperluan, tetapi model terbaharu ialah kehendak.',
        ],
      ),
      LearnSection(
        heading: 'Tiga soalan sebelum membeli',
        bullets: [
          'Adakah saya memerlukannya minggu ini untuk hidup atau belajar?',
          'Adakah saya masih mahukannya selepas 48 jam?',
          'Adakah pembelian ini mengurangkan duit keperluan sehingga elaun seterusnya?',
        ],
      ),
      LearnSection(
        heading: 'Kehendak tidak salah',
        paragraphs: [
          'Merancang sedikit wang untuk kehendak membantu anda kekal dengan bajet. Masalah timbul apabila '
              'kehendak dibayar dengan duit keperluan atau dengan hutang.',
        ],
      ),
    ],
    keyPoints: [
      'Keperluan dahulu, kehendak kemudian.',
      'Tunggu 48 jam sebelum membeli barang yang tidak dirancang.',
      'Jangan bayar kehendak dengan hutang.',
    ],
    sources: [_akpk, _govFinEd],
    quiz: [
      QuizQuestion(
        question: 'Antara berikut, yang manakah keperluan?',
        options: ['Langganan muzik premium', 'Tiket bas ke kampus', 'Kasut sukan edisi terhad', 'Kopi kafe setiap pagi'],
        answer: 1,
        explanation: 'Pengangkutan ke kelas diperlukan untuk belajar. Yang lain boleh ditangguh atau dikurangkan.',
      ),
      QuizQuestion(
        question: 'Makan ialah keperluan. Bagaimana pula dengan makan di restoran mahal setiap hari?',
        options: ['Keperluan', 'Kehendak', 'Simpanan', 'Komitmen tetap'],
        answer: 1,
        explanation: 'Keperluannya ialah makan. Pilihan yang mahal setiap hari ialah kehendak.',
      ),
      QuizQuestion(
        question: 'Apakah tujuan menunggu 48 jam sebelum membeli?',
        options: [
          'Menunggu harga naik',
          'Memberi masa untuk menilai sama ada barang itu benar-benar perlu',
          'Menunggu elaun seterusnya sahaja',
          'Mengelak cukai',
        ],
        answer: 1,
        explanation: 'Keinginan membeli secara tiba-tiba selalunya hilang selepas beberapa hari.',
      ),
      QuizQuestion(
        question: 'Bilakah kehendak menjadi masalah?',
        options: [
          'Apabila dirancang dalam bajet',
          'Apabila dibayar dengan duit keperluan atau dengan hutang',
          'Apabila nilainya kecil',
          'Apabila dibeli bersama kawan',
        ],
        answer: 1,
        explanation: 'Kehendak yang dirancang tidak salah. Yang bahaya ialah mengorbankan keperluan atau berhutang.',
      ),
      QuizQuestion(
        question: 'Duit makan hampir habis. Apakah langkah paling bijak?',
        options: [
          'Guna BNPL untuk membeli makanan segera',
          'Kurangkan kehendak dahulu seperti hiburan dan minuman mahal',
          'Langkau makan',
          'Pinjam daripada pemberi pinjam wang tidak berlesen',
        ],
        answer: 1,
        explanation: 'Potong kehendak dahulu supaya keperluan asas seperti makan tetap terjaga tanpa berhutang.',
      ),
    ],
  ),

  // ----------------------------------------------------------------- ptptn
  LearnTopic(
    key: 'ptptn_smart',
    groupKey: 'ptptn',
    title: 'Urus Wang PTPTN dengan Bijak',
    summary: 'Wang PTPTN ialah pinjaman. Ia masuk sekali gus tetapi perlu bertahan satu semester.',
    minutes: 3,
    icon: Icons.account_balance_outlined,
    sections: [
      LearnSection(
        heading: 'PTPTN ialah pinjaman',
        paragraphs: [
          'Wang PTPTN bukan biasiswa. Ia pinjaman yang perlu dibayar balik selepas tamat pengajian. Setiap '
              'ringgit yang dibelanjakan hari ini ialah hutang anda pada masa depan.',
        ],
      ),
      LearnSection(
        heading: 'Masuk sekali gus, perlu tahan lama',
        paragraphs: [
          'Menurut PTPTN, wang pinjaman dikreditkan terus ke akaun bank peribadi pelajar. Untuk semester '
              'berikutnya, pengeluaran bergantung pada status pengajian yang masih aktif dan keputusan '
              'peperiksaan semester lepas. Oleh kerana wang masuk sekali gus, mudah untuk rasa "kaya" pada '
              'minggu pertama.',
        ],
        bullets: [
          'Bayar yuran dan sewa yang wajib dahulu.',
          'Pindahkan baki ke akaun simpanan berasingan, kemudian "gajikan" diri anda setiap bulan.',
          'Elak menggunakan wang PTPTN untuk barang mahal yang tiada kaitan dengan pengajian.',
          'Simpan sebahagian sebagai dana kecemasan.',
        ],
      ),
      LearnSection(
        heading: 'Bilakah perlu bayar balik?',
        paragraphs: [
          'Menurut laman rasmi PTPTN, bayaran balik perlu dibuat selepas 12 bulan tamat pinjaman, tanpa '
              'menunggu notis daripada PTPTN. Kos upah (ujrah) dikenakan mulai bulan ke-13. Peminjam yang '
              'membayar lebih awal tidak dikenakan kos upah dalam tempoh 12 bulan tersebut. Peraturan boleh '
              'berubah, jadi sentiasa semak maklumat terkini di laman rasmi PTPTN atau aplikasi myPTPTN.',
        ],
      ),
      LearnSection(
        heading: 'Dalam SemSaver',
        paragraphs: [
          'Rekod PTPTN sebagai Allowance dan cipta pelan semester. Semester Overview akan menunjukkan '
              'berapa yang boleh dibelanjakan setiap hari supaya wang cukup sehingga hujung semester.',
        ],
      ),
    ],
    keyPoints: [
      'PTPTN ialah hutang, bukan hadiah.',
      'Bahagikan wang mengikut bulan dalam semester.',
      'Bayaran balik bermula selepas 12 bulan tamat pinjaman, tanpa menunggu notis.',
    ],
    sources: [
      LearnSource('PTPTN: Bayaran Balik', 'https://www.ptptn.gov.my/bayaran-balik/'),
      LearnSource('PTPTN: Soalan Lazim', 'https://www.ptptn.gov.my/soalan-lazim/'),
    ],
    quiz: [
      QuizQuestion(
        question: 'Wang PTPTN ialah…',
        options: ['Biasiswa yang tidak perlu dibayar', 'Pinjaman yang perlu dibayar balik', 'Hadiah kerajaan', 'Gaji'],
        answer: 1,
        explanation: 'PTPTN ialah pinjaman pendidikan yang perlu dibayar balik selepas tamat pengajian.',
      ),
      QuizQuestion(
        question: 'Menurut PTPTN, bilakah bayaran balik perlu dibuat?',
        options: [
          'Sebaik sahaja wang diterima',
          'Selepas 12 bulan tamat pinjaman',
          'Hanya selepas menerima notis',
          'Selepas 10 tahun',
        ],
        answer: 1,
        explanation: 'Laman rasmi PTPTN menyatakan bayaran balik dibuat selepas 12 bulan tamat pinjaman.',
      ),
      QuizQuestion(
        question: 'Perlukah peminjam menunggu notis PTPTN sebelum mula membayar?',
        options: [
          'Ya, wajib menunggu notis',
          'Tidak. Bayaran perlu dibuat tanpa menunggu notis.',
          'Hanya jika bekerja di sektor awam',
          'Hanya jika baki melebihi RM10,000',
        ],
        answer: 1,
        explanation: 'PTPTN meminta peminjam membayar tanpa menunggu Notis Arahan Bayaran Balik.',
      ),
      QuizQuestion(
        question: 'Apakah cara terbaik mengurus wang PTPTN yang masuk sekali gus?',
        options: [
          'Belanja ikut rasa',
          'Bahagikan mengikut bulan dalam semester dan "gajikan" diri sendiri',
          'Belanjakan semuanya pada minggu pertama',
          'Pinjamkan kepada kawan',
        ],
        answer: 1,
        explanation: 'Membahagikan wang mengikut bulan memastikan ia cukup sehingga hujung semester.',
      ),
      QuizQuestion(
        question: 'Bilakah kos upah (ujrah) mula dikenakan?',
        options: ['Bulan pertama selepas tamat pinjaman', 'Bulan ke-13', 'Bulan ke-24', 'Tidak pernah'],
        answer: 1,
        explanation: 'Menurut PTPTN, kos upah bulanan dikenakan bermula bulan ke-13.',
      ),
    ],
  ),
  LearnTopic(
    key: 'emergency_fund',
    groupKey: 'ptptn',
    title: 'Dana Kecemasan Pelajar',
    summary: 'Simpanan kecil khas untuk perkara tidak dijangka supaya anda tidak terpaksa berhutang.',
    minutes: 2,
    icon: Icons.health_and_safety_outlined,
    sections: [
      LearnSection(
        heading: 'Apa itu dana kecemasan?',
        paragraphs: [
          'Dana kecemasan ialah wang yang disimpan khas untuk perkara tidak dijangka: telefon atau laptop '
              'rosak, kos klinik, tambang pulang ke kampung secara tergesa-gesa, atau elaun yang lewat masuk. '
              'Ia bukan untuk jualan murah atau percutian.',
        ],
      ),
      LearnSection(
        heading: 'Berapa banyak untuk pelajar?',
        paragraphs: [
          'Orang yang bekerja biasanya disarankan menyimpan perbelanjaan beberapa bulan. Bagi pelajar, '
              'mulakan dengan sasaran kecil yang realistik, contohnya perbelanjaan asas untuk 2 hingga 4 minggu. '
              'Yang penting ialah bermula, walaupun hanya RM5 seminggu.',
        ],
      ),
      LearnSection(
        heading: 'Cara membinanya',
        bullets: [
          'Simpan dana di akaun atau dompet berasingan supaya tidak terguna.',
          'Simpan sebaik sahaja elaun masuk.',
          'Tambah apabila menerima wang lebih, seperti duit raya atau upah kerja sambilan.',
          'Jika dana digunakan, isi semula secepat mungkin.',
        ],
      ),
      LearnSection(
        heading: 'Kenapa penting?',
        paragraphs: [
          'Tanpa dana kecemasan, perbelanjaan mengejut sering dibayar dengan BNPL atau pinjaman. Ini boleh '
              'membawa kepada caj lewat dan tekanan kewangan.',
        ],
      ),
      LearnSection(
        heading: 'Dalam SemSaver',
        paragraphs: [
          'Cipta Savings Goal bernama "Dana Kecemasan". Jika Survival Mode muncul di Home, itu tanda dana '
              'kecemasan semakin penting.',
        ],
      ),
    ],
    keyPoints: [
      'Dana kecemasan hanya untuk perkara tidak dijangka.',
      'Mulakan kecil: perbelanjaan asas 2 hingga 4 minggu.',
      'Simpan berasingan dan isi semula selepas digunakan.',
    ],
    sources: [_akpk, _bnmConsumer],
    quiz: [
      QuizQuestion(
        question: 'Yang manakah penggunaan dana kecemasan yang betul?',
        options: ['Jualan murah 11.11', 'Laptop rosak sebelum tarikh hantar tugasan', 'Tiket konsert', 'Kasut baharu'],
        answer: 1,
        explanation: 'Laptop yang rosak ialah keperluan mengejut untuk belajar. Yang lain ialah kehendak.',
      ),
      QuizQuestion(
        question: 'Di manakah sebaiknya dana kecemasan disimpan?',
        options: [
          'Bersama duit belanja harian',
          'Di akaun atau dompet berasingan',
          'Dalam bentuk barang kemas yang dipakai',
          'Dipinjamkan kepada kawan',
        ],
        answer: 1,
        explanation: 'Dana yang berasingan tidak mudah terguna untuk belanja biasa.',
      ),
      QuizQuestion(
        question: 'Apakah sasaran permulaan yang realistik bagi pelajar?',
        options: ['Perbelanjaan asas 2 hingga 4 minggu', 'RM50,000', 'Tidak perlu sasaran', 'Gaji setahun'],
        answer: 0,
        explanation: 'Sasaran kecil lebih mudah dicapai dan boleh ditambah kemudian.',
      ),
      QuizQuestion(
        question: 'Apakah yang patut dilakukan selepas menggunakan dana kecemasan?',
        options: [
          'Lupakan sahaja',
          'Isi semula secepat mungkin',
          'Tutup akaun',
          'Berhutang untuk menggantikannya serta-merta',
        ],
        answer: 1,
        explanation: 'Isi semula supaya anda bersedia untuk kecemasan seterusnya.',
      ),
      QuizQuestion(
        question: 'Tanpa dana kecemasan, apakah risiko yang biasa berlaku?',
        options: [
          'Perbelanjaan mengejut dibayar dengan hutang atau BNPL',
          'Elaun bertambah',
          'Markah peperiksaan naik',
          'Tiada risiko',
        ],
        answer: 0,
        explanation: 'Tanpa simpanan, ramai terpaksa berhutang apabila berlaku kecemasan.',
      ),
    ],
  ),

  // --------------------------------------------------------------- savings
  LearnTopic(
    key: 'saving_goals',
    groupKey: 'savings',
    title: 'Menyimpan untuk Sasaran',
    summary: 'Sasaran yang jelas dan jumlah mingguan yang kecil menjadikan simpanan lebih mudah.',
    minutes: 2,
    icon: Icons.savings_outlined,
    sections: [
      LearnSection(
        heading: 'Sasaran memberi sebab untuk menyimpan',
        paragraphs: [
          '"Menyimpan" tanpa sasaran mudah dilupakan. Sasaran yang jelas, contohnya laptop RM2,500 sebelum '
              'semester 3, memberitahu anda berapa yang perlu disimpan dan bila.',
        ],
      ),
      LearnSection(
        heading: 'Jadikan sasaran SMART',
        bullets: [
          'Specific (spesifik): apa yang mahu dibeli atau dicapai.',
          'Measurable (boleh diukur): berapa ringgit.',
          'Achievable (boleh dicapai): sesuai dengan elaun anda.',
          'Relevant (relevan): penting untuk anda.',
          'Time-bound (bertempoh): ada tarikh sasaran.',
        ],
      ),
      LearnSection(
        heading: 'Pecahkan kepada jumlah mingguan',
        paragraphs: [
          'Bahagikan baki sasaran dengan bilangan minggu yang tinggal. Contohnya, RM600 dalam 12 minggu '
              'bersamaan RM50 seminggu. Jumlah mingguan lebih mudah dicapai dan dipantau berbanding satu '
              'jumlah besar.',
        ],
      ),
      LearnSection(
        heading: 'Simpan dahulu, belanja kemudian',
        paragraphs: [
          'Asingkan simpanan sebaik sahaja wang masuk. Anda juga boleh menetapkan pindahan automatik ke '
              'akaun simpanan supaya ia berlaku tanpa perlu diingat.',
        ],
      ),
      LearnSection(
        heading: 'Dalam SemSaver',
        paragraphs: [
          'Savings Goals mengira jumlah simpanan mingguan yang diperlukan berdasarkan tarikh sasaran anda.',
        ],
      ),
    ],
    keyPoints: [
      'Tetapkan sasaran SMART: apa, berapa, bila.',
      'Pecahkan sasaran kepada jumlah mingguan.',
      'Simpan sebaik sahaja wang masuk.',
    ],
    sources: [_akpk, _govFinEd],
    quiz: [
      QuizQuestion(
        question: 'Yang manakah sasaran SMART?',
        options: [
          'Saya mahu simpan duit',
          'Simpan RM600 untuk yuran kursus sebelum 1 Mac',
          'Simpan banyak-banyak',
          'Beli sesuatu nanti',
        ],
        answer: 1,
        explanation: 'Sasaran ini menyatakan apa, berapa dan bila, jadi ia boleh diukur dan dipantau.',
      ),
      QuizQuestion(
        question: 'Anda perlu menyimpan RM600 dalam 12 minggu. Berapakah jumlah seminggu?',
        options: ['RM40', 'RM50', 'RM60', 'RM72'],
        answer: 1,
        explanation: 'RM600 ÷ 12 minggu = RM50 seminggu.',
      ),
      QuizQuestion(
        question: 'Bilakah masa terbaik untuk menyimpan?',
        options: [
          'Selepas semua perbelanjaan, jika ada baki',
          'Sebaik sahaja wang masuk',
          'Hanya pada hujung tahun',
          'Apabila ada jualan',
        ],
        answer: 1,
        explanation: 'Simpan dahulu, kemudian belanja. Baki di hujung bulan selalunya tiada.',
      ),
      QuizQuestion(
        question: 'Dalam SMART, "T" (Time-bound) bermaksud…',
        options: ['Ada tarikh sasaran', 'Tunai sahaja', 'Tiada had', 'Tambah faedah'],
        answer: 0,
        explanation: 'Tarikh sasaran menentukan berapa banyak perlu disimpan setiap minggu.',
      ),
      QuizQuestion(
        question: 'Kenapa jumlah mingguan membantu?',
        options: [
          'Lebih kecil, mudah dicapai dan mudah dipantau',
          'Bank memberi faedah lebih',
          'Ia wajib di sisi undang-undang',
          'Ia tidak membantu',
        ],
        answer: 0,
        explanation: 'Langkah kecil yang konsisten lebih mudah dikekalkan.',
      ),
    ],
  ),
  LearnTopic(
    key: 'campus_saving',
    groupKey: 'savings',
    title: 'Jimat di Kampus',
    summary: 'Penjimatan kecil pada makan, pengangkutan dan bahan kursus memberi kesan besar.',
    minutes: 3,
    icon: Icons.restaurant_outlined,
    sections: [
      LearnSection(
        heading: 'Makan: perbelanjaan paling kerap',
        paragraphs: [
          'Makan ialah perbelanjaan yang paling kerap bagi ramai pelajar. Jadi, penjimatan kecil di sini '
              'memberi kesan besar. Jimat RM3 sehari bersamaan lebih kurang RM90 sebulan.',
        ],
        bullets: [
          'Rancang menu mingguan. Jika dibenarkan memasak, beli barang dapur bersama rakan serumah.',
          'Bawa botol air sendiri.',
          'Bandingkan harga kafe kolej dengan gerai di sekitar kampus.',
          'Hadkan penghantaran makanan kerana caj penghantaran dan servis cepat bertambah.',
        ],
      ),
      LearnSection(
        heading: 'Pengangkutan',
        bullets: [
          'Gunakan bas kampus atau pengangkutan awam jika ada.',
          'Kongsi perjalanan dengan rakan yang menuju ke arah sama.',
          'Rancang supaya beberapa urusan selesai dalam satu perjalanan.',
        ],
      ),
      LearnSection(
        heading: 'Bahan akademik',
        bullets: [
          'Pinjam buku dari perpustakaan atau beli buku terpakai daripada senior.',
          'Gunakan bahan digital yang disediakan universiti jika ada.',
          'Cetak hanya apabila perlu.',
        ],
      ),
      LearnSection(
        heading: 'Langganan dan perbelanjaan kecil',
        paragraphs: [
          'Semak langganan bulanan seperti streaming dan aplikasi premium. Perbelanjaan kecil yang kerap '
              'selalunya lebih besar daripada yang disangka apabila dijumlahkan.',
        ],
      ),
      LearnSection(
        heading: 'Dalam SemSaver',
        paragraphs: [
          'Kad Spending Insights di Home menunjukkan kumpulan perbelanjaan terbesar anda bulan ini. '
              'Mulakan penjimatan di situ.',
        ],
      ),
    ],
    keyPoints: [
      'Jimat RM3 sehari ≈ RM90 sebulan.',
      'Mulakan dengan kategori perbelanjaan terbesar.',
      'Semak langganan dan perbelanjaan kecil yang berulang.',
    ],
    sources: [],
    quiz: [
      QuizQuestion(
        question: 'Jimat RM3 sehari bersamaan lebih kurang berapa sebulan?',
        options: ['RM30', 'RM90', 'RM300', 'RM9'],
        answer: 1,
        explanation: 'RM3 × 30 hari = RM90.',
      ),
      QuizQuestion(
        question: 'Yang manakah cara menjimatkan kos pengangkutan?',
        options: [
          'Naik e-hailing seorang diri setiap hari',
          'Kongsi perjalanan dengan rakan yang sehala',
          'Naik teksi untuk jarak dekat',
          'Beli kereta baharu',
        ],
        answer: 1,
        explanation: 'Berkongsi perjalanan membahagikan kos antara beberapa orang.',
      ),
      QuizQuestion(
        question: 'Kenapa kerap memesan penghantaran makanan boleh membebankan?',
        options: ['Caj penghantaran dan servis bertambah', 'Makanannya lebih sihat', 'Ia percuma', 'Ia wajib'],
        answer: 0,
        explanation: 'Caj tambahan kecil setiap pesanan menjadi besar apabila dijumlahkan sebulan.',
      ),
      QuizQuestion(
        question: 'Bagaimanakah cara menjimatkan kos bahan akademik?',
        options: [
          'Beli buku baharu untuk setiap subjek',
          'Pinjam di perpustakaan atau beli buku terpakai',
          'Cetak semua nota berwarna',
          'Langgan semua aplikasi premium',
        ],
        answer: 1,
        explanation: 'Perpustakaan dan buku terpakai memberi ilmu yang sama dengan kos lebih rendah.',
      ),
      QuizQuestion(
        question: 'Di manakah anda patut mula berjimat?',
        options: ['Kategori perbelanjaan terbesar anda', 'Kategori terkecil', 'Yuran pengajian', 'Sewa yang sudah dibayar'],
        answer: 0,
        explanation: 'Peratus penjimatan yang sama memberi kesan paling besar pada kategori terbesar.',
      ),
    ],
  ),

  // ------------------------------------------------------------------ debt
  LearnTopic(
    key: 'bnpl_debt',
    groupKey: 'debt',
    title: 'BNPL & Hutang',
    summary: '"Beli Sekarang Bayar Kemudian" mudah digunakan, tetapi ia tetap hutang.',
    minutes: 3,
    icon: Icons.credit_card_outlined,
    sections: [
      LearnSection(
        heading: 'Apa itu BNPL?',
        paragraphs: [
          'Beli Sekarang Bayar Kemudian (BNPL) membolehkan anda membeli barang dan membayar secara ansuran, '
              'selalunya tanpa faedah jika dibayar tepat pada masanya. Pendaftarannya mudah, kadangkala hanya '
              'beberapa klik dalam aplikasi membeli-belah.',
        ],
      ),
      LearnSection(
        heading: 'Kenapa perlu berhati-hati?',
        bullets: [
          'Ia tetap hutang. Ansuran masa depan mengurangkan elaun bulan-bulan akan datang.',
          'Caj lewat dikenakan jika terlepas bayaran, dan boleh bertambah jika berulang.',
          'Mudah membuka beberapa akaun BNPL serentak dan hilang kawalan jumlah sebenar hutang.',
          '"0% faedah" hanya kekal jika semua ansuran dibayar tepat pada masanya.',
        ],
      ),
      LearnSection(
        heading: 'Undang-undang baharu',
        paragraphs: [
          'Akta Kredit Pengguna 2025 berkuat kuasa pada 1 Mac 2026 dan menubuhkan Suruhanjaya Kredit '
              'Pengguna untuk mengawal selia penyedia kredit bukan bank, termasuk BNPL. Penyedia BNPL perlu '
              'menilai kemampuan pengguna sebelum meluluskan pembiayaan. Kerajaan juga memaklumkan bahawa '
              'penyedia BNPL perlu melaporkan data kredit pengguna kepada agensi pelaporan kredit. Ini '
              'bermakna tabiat bayaran anda hari ini boleh mempengaruhi permohonan pinjaman pada masa depan.',
        ],
      ),
      LearnSection(
        heading: 'Peraturan ringkas sebelum menggunakan BNPL',
        bullets: [
          'Gunakan hanya untuk keperluan yang sudah ada dalam bajet.',
          'Pastikan semua ansuran mampu dibayar daripada elaun akan datang.',
          'Jangan sekali-kali menggunakan BNPL untuk membayar hutang lain.',
          'Rekod setiap ansuran sebagai rekod berulang (recurring) dalam SemSaver supaya tidak terlepas.',
        ],
      ),
      LearnSection(
        heading: 'Jika sudah terbeban',
        paragraphs: [
          'Senaraikan semua hutang dan tarikh bayarannya, kemudian hubungi penyedia untuk berbincang. AKPK, '
              'agensi yang ditubuhkan oleh Bank Negara Malaysia, menyediakan khidmat kaunseling kewangan dan '
              'pengurusan kredit secara percuma.',
        ],
      ),
    ],
    keyPoints: [
      'BNPL ialah hutang, walaupun "0% faedah".',
      'Akta Kredit Pengguna 2025 kini mengawal selia penyedia BNPL.',
      'Perlukan bantuan? AKPK menyediakan kaunseling percuma.',
    ],
    sources: [
      LearnSource('Consumer Credit Oversight Board (CCOB)', 'https://ccob.my'),
      LearnSource('Bernama: Laporan data kredit BNPL', 'https://www.bernama.com/en/general/news.php?id=2507376'),
      _akpk,
    ],
    quiz: [
      QuizQuestion(
        question: 'BNPL sebenarnya ialah…',
        options: ['Simpanan', 'Hutang yang dibayar secara ansuran', 'Diskaun', 'Biasiswa'],
        answer: 1,
        explanation: 'Barang diterima sekarang, tetapi anda berhutang ansuran pada masa depan.',
      ),
      QuizQuestion(
        question: 'Bilakah "0% faedah" BNPL benar-benar kekal 0%?',
        options: [
          'Selalu, walaupun lewat membayar',
          'Hanya jika semua ansuran dibayar tepat pada masanya',
          'Hanya untuk pelajar',
          'Tidak pernah',
        ],
        answer: 1,
        explanation: 'Bayaran lewat biasanya dikenakan caj, jadi kosnya tidak lagi 0%.',
      ),
      QuizQuestion(
        question: 'Bilakah Akta Kredit Pengguna 2025 berkuat kuasa?',
        options: ['1 Januari 2025', '1 Mac 2026', '31 Disember 2027', 'Belum berkuat kuasa'],
        answer: 1,
        explanation: 'Akta ini berkuat kuasa pada 1 Mac 2026 bersama penubuhan Suruhanjaya Kredit Pengguna.',
      ),
      QuizQuestion(
        question: 'Yang manakah penggunaan BNPL paling berisiko?',
        options: [
          'Membeli keperluan yang sudah dibajet',
          'Menggunakan BNPL untuk membayar hutang BNPL lain',
          'Membayar ansuran tepat pada masanya',
          'Merekod ansuran dalam bajet',
        ],
        answer: 1,
        explanation: 'Membayar hutang dengan hutang baharu menyebabkan jumlah hutang terus meningkat.',
      ),
      QuizQuestion(
        question: 'Agensi manakah yang menyediakan kaunseling kewangan secara percuma?',
        options: ['AKPK', 'Pemberi pinjam wang tidak berlesen', 'Syarikat BNPL', 'Kedai pajak gadai'],
        answer: 0,
        explanation: 'AKPK ditubuhkan oleh Bank Negara Malaysia dan perkhidmatannya percuma.',
      ),
    ],
  ),
  LearnTopic(
    key: 'scams_mule',
    groupKey: 'debt',
    title: 'Penipuan Kewangan & Akaun Keldai',
    summary: 'Kenali penipuan yang menyasarkan pelajar dan jangan sekali-kali "menyewakan" akaun bank anda.',
    minutes: 3,
    icon: Icons.gpp_maybe_outlined,
    sections: [
      LearnSection(
        heading: 'Penipuan yang biasa menyasarkan pelajar',
        bullets: [
          'Tawaran kerja sambilan "mudah" yang meminta anda menyerahkan akaun bank atau memindahkan wang.',
          'Panggilan yang menyamar sebagai pegawai bank, polis atau agensi kerajaan.',
          'Pelaburan yang menjanjikan pulangan tinggi dan cepat.',
          'Jualan dalam talian yang meminta bayaran penuh terlebih dahulu ke akaun individu.',
          'Love scam di media sosial.',
        ],
      ),
      LearnSection(
        heading: 'Apa itu akaun keldai?',
        paragraphs: [
          'Akaun keldai ialah akaun bank yang digunakan oleh sindiket untuk menerima dan memindahkan wang '
              'hasil penipuan. Sindiket sering memujuk pelajar dengan upah kecil untuk "menyewa" akaun, kad ATM '
              'atau maklumat perbankan dalam talian mereka.',
        ],
      ),
      LearnSection(
        heading: 'Hukumannya berat',
        paragraphs: [
          'Pindaan Kanun Keseksaan memperkenalkan kesalahan khusus berkaitan akaun keldai. Di bawah Seksyen '
              '424B, menyerahkan akaun atau kawalan akaun kepada orang lain boleh dihukum penjara sehingga 7 '
              'tahun dan denda sehingga RM100,000. Di bawah Seksyen 424C, menggunakan akaun sendiri atau akaun '
              'orang lain untuk transaksi tanpa tujuan yang sah boleh dihukum penjara antara 3 hingga 10 tahun '
              'atau denda antara RM10,000 hingga RM150,000, atau kedua-duanya. Upah kecil tidak berbaloi.',
        ],
      ),
      LearnSection(
        heading: 'Lindungi diri anda',
        bullets: [
          'Jangan sekali-kali berkongsi kod TAC/OTP, kata laluan atau kad ATM.',
          'Jangan "sewa" atau pinjamkan akaun bank anda kepada sesiapa.',
          'Bank dan agensi kerajaan tidak akan meminta anda memindahkan wang ke "akaun selamat".',
          'Semak nombor akaun dan nombor telefon penjual di portal Semak Mule PDRM sebelum membayar.',
        ],
      ),
      LearnSection(
        heading: 'Jika anda tertipu',
        paragraphs: [
          'Segera hubungi talian NSRC 997, yang beroperasi 24 jam, dan bank anda. Laman rasmi kerajaan '
              'menyarankan laporan dibuat dalam tempoh 24 jam selepas menyedari penipuan, supaya pihak berkuasa '
              'boleh menyekat akaun dan transaksi.',
        ],
      ),
    ],
    keyPoints: [
      'Jangan sewa atau pinjamkan akaun bank, walaupun kepada kawan.',
      'Jangan kongsi TAC/OTP dengan sesiapa.',
      'Tertipu? Hubungi NSRC 997 dan bank anda segera.',
    ],
    sources: [
      LearnSource('MyGOV: Hotline NSRC 997', 'https://www.malaysia.gov.my/my/topics/hotline-nsrc-997'),
      LearnSource('PDRM: Semak Mule', 'https://semakmule.rmp.gov.my'),
      LearnSource(
        'Utusan Malaysia: Hukuman akaun keldai (Seksyen 424B)',
        'https://www.utusan.com.my/nasional/2025/07/pemilik-akaun-keldai-boleh-dipenjara-hingga-10-tahun/',
      ),
      LearnSource('Bernama: Pertuduhan Seksyen 424C(1)', 'https://www.bernama.com/bm/news.php?id=2635057'),
    ],
    quiz: [
      QuizQuestion(
        question: 'Apakah akaun keldai?',
        options: [
          'Akaun simpanan untuk haiwan',
          'Akaun bank yang digunakan sindiket untuk menerima dan memindahkan wang hasil penipuan',
          'Akaun bersama ibu bapa',
          'Akaun PTPTN',
        ],
        answer: 1,
        explanation: 'Pemilik akaun keldai boleh didakwa walaupun bukan dia yang menipu mangsa.',
      ),
      QuizQuestion(
        question: 'Seseorang menawarkan RM200 untuk "menyewa" akaun bank anda. Apakah tindakan yang betul?',
        options: [
          'Terima kerana upahnya lumayan',
          'Tolak, kerana ia boleh menjadi kesalahan jenayah',
          'Terima tetapi untuk sebulan sahaja',
          'Berikan kad ATM sahaja',
        ],
        answer: 1,
        explanation: 'Menyerahkan akaun atau kawalan akaun kepada orang lain ialah kesalahan di bawah Kanun Keseksaan.',
      ),
      QuizQuestion(
        question: 'Apakah nombor talian NSRC untuk melaporkan penipuan kewangan dalam talian?',
        options: ['999', '997', '991', '15999'],
        answer: 1,
        explanation: 'NSRC (Pusat Respons Penipuan Kebangsaan) boleh dihubungi di talian 997, 24 jam sehari.',
      ),
      QuizQuestion(
        question: 'Seorang "pegawai bank" menelefon dan meminta kod TAC/OTP anda. Apakah tindakan yang betul?',
        options: [
          'Berikan kerana dia pegawai bank',
          'Jangan berikan. Tamatkan panggilan dan hubungi bank melalui nombor rasmi.',
          'Berikan separuh kod sahaja',
          'Hantar kod melalui WhatsApp',
        ],
        answer: 1,
        explanation: 'TAC/OTP ialah kunci akaun anda. Pihak bank tidak akan memintanya.',
      ),
      QuizQuestion(
        question: 'Di bawah Seksyen 424C Kanun Keseksaan, berapakah hukuman penjara maksimum?',
        options: ['1 tahun', '3 tahun', '10 tahun', 'Tiada hukuman'],
        answer: 2,
        explanation: 'Seksyen 424C memperuntukkan penjara antara 3 hingga 10 tahun atau denda, atau kedua-duanya.',
      ),
    ],
  ),
  // ---------------------------------------------------------------- invest
  LearnTopic(
    key: 'asnb_unit_trust',
    groupKey: 'invest',
    title: 'ASNB & Unit Amanah',
    summary: 'Kenali ASB, ASM dan cara unit amanah berfungsi sebelum mula melabur.',
    minutes: 3,
    icon: Icons.pie_chart_outline,
    sections: [
      LearnSection(
        heading: 'Apa itu unit amanah?',
        paragraphs: [
          'Unit amanah mengumpul wang daripada ramai pelabur. Wang itu diuruskan oleh pengurus dana '
              'profesional dan dilaburkan dalam pelbagai aset. Anda memiliki "unit" dalam dana tersebut. '
              'Amanah Saham Nasional Berhad (ASNB) ialah pengurus unit amanah di bawah kumpulan PNB.',
        ],
      ),
      LearnSection(
        heading: 'ASB dan ASM',
        paragraphs: [
          'ASB (Amanah Saham Bumiputera) hanya untuk pelabur Bumiputera, manakala ASM (Amanah Saham '
              'Malaysia) terbuka kepada semua warganegara Malaysia. Harga ASB ditetapkan pada RM1 seunit dan '
              'pelaburan permulaan serendah 10 unit (RM10). Akaun Dewasa untuk mereka berumur 18 tahun ke atas, '
              'dengan had maksimum 300,000 unit. Unit dana ASM dikeluarkan secara berkala dan boleh habis '
              'dilanggan.',
        ],
      ),
      LearnSection(
        heading: 'Pulangan tidak dijamin',
        paragraphs: [
          'Agihan pendapatan diumumkan setiap tahun dan bergantung pada prestasi pelaburan dana. Prestasi '
              'tahun-tahun lepas bukan jaminan pulangan masa depan. ASNB juga menawarkan dana harga berubah, '
              'dan nilai unitnya boleh naik atau turun.',
        ],
      ),
      LearnSection(
        heading: 'Cara bermula',
        bullets: [
          'Buka akaun melalui aplikasi myASNB, cawangan ASNB atau ejen yang dilantik seperti bank.',
          'Bina dana kecemasan dahulu, kemudian mula dengan jumlah kecil secara berkala, contohnya RM20 sebulan.',
          'Labur hanya melalui saluran rasmi.',
        ],
      ),
      LearnSection(
        heading: 'Awas penyamar',
        paragraphs: [
          'Penipu kadangkala menggunakan nama ASNB. Bank Negara Malaysia pernah menyenaraikan "ASNB '
              'Investment", yang tiada kaitan dengan Amanah Saham Nasional Berhad, dalam senarai amarannya. '
              'Tawaran "pelaburan ASNB" melalui WhatsApp dengan pulangan bulanan yang tinggi ialah tanda bahaya.',
        ],
      ),
      _investDisclaimer,
    ],
    keyPoints: [
      'ASB untuk Bumiputera; ASM terbuka kepada semua warganegara Malaysia.',
      'Agihan bergantung pada prestasi dana dan tidak dijamin.',
      'Labur hanya melalui myASNB, cawangan atau ejen rasmi.',
    ],
    sources: [
      LearnSource('ASNB (laman rasmi)', 'https://www.asnb.com.my'),
      LearnSource(
        'Maybank2u (ejen ASNB): Skim Amanah Saham Bumiputera',
        'https://www.maybank2u.com.my/maybank2u/malaysia/en/personal/wealth/asnb/skim_amanah_saham_bumiputera.page',
      ),
      _bnmAsnbClone,
    ],
    quiz: [
      QuizQuestion(
        question: 'Apakah unit amanah?',
        options: [
          'Pinjaman peribadi daripada bank',
          'Dana yang mengumpul wang ramai pelabur dan diurus oleh pengurus dana profesional',
          'Akaun semasa',
          'Polisi insurans',
        ],
        answer: 1,
        explanation: 'Pelabur memiliki unit dalam dana yang dilaburkan oleh pengurus dana.',
      ),
      QuizQuestion(
        question: 'Dana ASNB manakah yang terbuka kepada semua warganegara Malaysia?',
        options: ['ASB', 'ASM', 'ASB 2', 'Tiada'],
        answer: 1,
        explanation: 'ASB dan ASB 2 untuk Bumiputera, manakala dana ASM terbuka kepada semua warganegara Malaysia.',
      ),
      QuizQuestion(
        question: 'Berapakah harga seunit ASB?',
        options: ['Berubah setiap hari', 'Tetap RM1 seunit', 'RM10 seunit', 'RM100 seunit'],
        answer: 1,
        explanation: 'ASB ialah dana harga tetap pada RM1 seunit.',
      ),
      QuizQuestion(
        question: 'Bagaimanakah agihan pendapatan ASNB ditentukan?',
        options: [
          'Dijamin sama setiap tahun',
          'Bergantung pada prestasi dana dan tidak dijamin',
          'Ditetapkan oleh pelabur sendiri',
          'Sentiasa 10% setahun',
        ],
        answer: 1,
        explanation: 'Agihan diumumkan setiap tahun berdasarkan prestasi pelaburan dana.',
      ),
      QuizQuestion(
        question: 'Seseorang menawarkan "pelaburan ASNB" dengan pulangan 5% sebulan melalui WhatsApp. Apakah tindakan yang betul?',
        options: [
          'Labur segera sebelum tawaran tamat',
          'Abaikan, labur hanya melalui saluran rasmi dan semak senarai amaran BNM/SC',
          'Pindahkan wang ke akaun peribadinya',
          'Kongsikan tawaran itu kepada kawan',
        ],
        answer: 1,
        explanation: 'Pulangan bulanan yang tinggi dan saluran tidak rasmi ialah tanda penipuan.',
      ),
    ],
  ),
  LearnTopic(
    key: 'kwsp_tabung_haji',
    groupKey: 'invest',
    title: 'KWSP Sukarela & Tabung Haji',
    summary: 'Simpanan jangka panjang boleh bermula walaupun anda masih belajar.',
    minutes: 3,
    icon: Icons.elderly_outlined,
    sections: [
      LearnSection(
        heading: 'Kenapa mula awal?',
        paragraphs: [
          'Masa ialah kelebihan terbesar orang muda. Simpanan kecil yang bermula awal mempunyai lebih banyak '
              'masa untuk berkembang. Namun, pastikan dana kecemasan sudah ada sebelum menyimpan untuk '
              'jangka panjang.',
        ],
      ),
      LearnSection(
        heading: 'Caruman sukarela KWSP',
        paragraphs: [
          'Ahli KWSP boleh mencarum sendiri pada bila-bila masa melalui caruman sukarela (kini dikenali '
              'sebagai i-Simpan), tertakluk kepada had RM100,000 setahun. Bagi mereka yang bekerja sendiri atau '
              'tiada pendapatan tetap, program i-Saraan memberikan insentif padanan kerajaan sebanyak 20%, '
              'dihadkan kepada RM500 setahun dan RM5,000 seumur hidup. Semak syarat kelayakan terkini dengan KWSP.',
          'Simpanan KWSP direka untuk persaraan, jadi pengeluaran adalah terhad mengikut syarat KWSP. '
              'Jangan masukkan wang yang anda perlukan dalam masa terdekat.',
        ],
      ),
      LearnSection(
        heading: 'Tabung Haji',
        paragraphs: [
          'Bagi pelajar Muslim, Lembaga Tabung Haji (TH) menyediakan simpanan patuh syariah. Akaun boleh '
              'dimohon dalam talian melalui THiJARI. Bagi akaun dewasa, permohonan yang berjaya perlu '
              'diaktifkan di cawangan TH dalam tempoh 30 hari dengan MyKad dan deposit permulaan RM2.',
          'TH kini mensyaratkan baki simpanan minimum RM15,000 untuk menerima tawaran haji, dan mulai 1 '
              'Januari 2029 giliran haji akan disusun berdasarkan tarikh pendaftaran dan pencapaian baki '
              'minimum tersebut. Menyimpan sedikit demi sedikit dari sekarang memudahkan sasaran ini dicapai.',
        ],
      ),
      LearnSection(
        heading: 'Susunan yang bijak',
        bullets: [
          'Pertama: bajet yang seimbang dan tiada hutang tertunggak.',
          'Kedua: dana kecemasan untuk 2 hingga 4 minggu perbelanjaan asas.',
          'Ketiga: simpanan jangka panjang seperti KWSP, Tabung Haji atau unit amanah.',
        ],
      ),
      _investDisclaimer,
    ],
    keyPoints: [
      'Caruman sukarela KWSP dihadkan RM100,000 setahun.',
      'Simpanan KWSP untuk persaraan; pengeluaran terhad.',
      'Tabung Haji: baki minimum RM15,000 untuk tawaran haji.',
    ],
    sources: [
      LearnSource(
        'MOF/Bernama: Caruman sukarela KWSP',
        'https://mof.gov.my/portal/ms/berita/akhbar/872-000-ahli-kwsp-buat-caruman-sukarela-setakat-ogos-2024-lim',
      ),
      LearnSource('Sinar Harian/Bernama: Insentif i-Saraan', 'https://www.sinarharian.com.my/ampArticle/692284'),
      LearnSource('Tabung Haji: Soalan Lazim THiJARI', 'https://www.tabunghaji.gov.my/ms/simpanan/soalan-lazim/soalan-lazim-thijari'),
      LearnSource('Bernama: Syarat simpanan minimum TH', 'https://bernama.com/bm/am/news.php?id=2605911'),
    ],
    quiz: [
      QuizQuestion(
        question: 'Berapakah had caruman sukarela KWSP setahun?',
        options: ['RM10,000', 'RM100,000', 'Tiada had', 'RM1,000'],
        answer: 1,
        explanation: 'Caruman sukarela tertakluk kepada had tahunan RM100,000.',
      ),
      QuizQuestion(
        question: 'Simpanan KWSP terutamanya bertujuan untuk…',
        options: ['Belanja harian', 'Persaraan', 'Membeli telefon baharu', 'Membayar BNPL'],
        answer: 1,
        explanation: 'KWSP ialah simpanan persaraan, jadi pengeluaran adalah terhad.',
      ),
      QuizQuestion(
        question: 'Insentif padanan kerajaan i-Saraan dihadkan kepada berapa setahun?',
        options: ['RM50', 'RM500', 'RM5,000', 'Tiada had'],
        answer: 1,
        explanation: 'Insentif i-Saraan ialah 20%, dihadkan RM500 setahun dan RM5,000 seumur hidup.',
      ),
      QuizQuestion(
        question: 'Berapakah baki simpanan minimum Tabung Haji untuk menerima tawaran haji?',
        options: ['RM1,300', 'RM5,000', 'RM15,000', 'RM50,000'],
        answer: 2,
        explanation: 'TH mensyaratkan baki minimum RM15,000 untuk menerima tawaran haji.',
      ),
      QuizQuestion(
        question: 'Sebelum memulakan simpanan jangka panjang, apakah yang patut ada dahulu?',
        options: ['Kereta', 'Dana kecemasan', 'Kad kredit', 'Telefon baharu'],
        answer: 1,
        explanation: 'Dana kecemasan melindungi anda daripada terpaksa mengeluarkan simpanan jangka panjang atau berhutang.',
      ),
    ],
  ),
  LearnTopic(
    key: 'stocks_etf_compound',
    groupKey: 'invest',
    title: 'Saham, ETF & Kuasa Kompaun',
    summary: 'Faham cara pelaburan berkembang, risikonya dan kenapa masa itu penting.',
    minutes: 3,
    icon: Icons.show_chart,
    sections: [
      LearnSection(
        heading: 'Kuasa kompaun',
        paragraphs: [
          'Kompaun berlaku apabila pulangan pelaburan turut menjana pulangan. Contoh ilustrasi (bukan '
              'jangkaan): RM100 sebulan selama 10 tahun ialah modal RM12,000. Jika ia berkembang pada kadar '
              'andaian 5% setahun, nilainya lebih kurang RM15,500. Jika diteruskan selama 20 tahun, modal '
              'RM24,000 boleh menjadi lebih kurang RM41,100. Masa yang lebih panjang memberi kesan yang jauh '
              'lebih besar.',
        ],
      ),
      LearnSection(
        heading: 'Saham',
        paragraphs: [
          'Membeli saham bermaksud memiliki sebahagian kecil sesebuah syarikat. Harga saham naik dan turun, '
              'dan sesetengah syarikat membayar dividen. Untuk membeli saham di Bursa Malaysia, anda memerlukan '
              'akaun dagangan dengan broker dan akaun CDS. Akaun CDS individu hanya boleh dibuka oleh mereka '
              'yang berumur 18 tahun ke atas.',
        ],
      ),
      LearnSection(
        heading: 'ETF',
        paragraphs: [
          'ETF (Exchange-Traded Fund) ialah dana yang mengikut sesuatu indeks atau kumpulan aset dan '
              'diniagakan di bursa seperti saham. Satu unit ETF memberi pendedahan kepada banyak syarikat '
              'sekali gus, jadi risiko tidak bergantung pada satu syarikat sahaja.',
        ],
      ),
      LearnSection(
        heading: 'Risiko dan pulangan',
        bullets: [
          'Pulangan yang lebih tinggi biasanya datang dengan risiko yang lebih tinggi.',
          'Nilai pelaburan boleh turun, termasuk di bawah modal asal.',
          'Labur hanya wang yang tidak diperlukan dalam masa terdekat.',
          'Pelbagaikan pelaburan dan jangan berhutang untuk melabur.',
          'Elak produk berleveraj seperti CFD jika belum faham. Anda tidak memiliki saham sebenar dan '
              'kerugian boleh berganda.',
        ],
      ),
      _investDisclaimer,
    ],
    keyPoints: [
      'Kompaun: pulangan menjana pulangan; masa ialah kunci.',
      'Saham dan ETF boleh naik dan turun nilainya.',
      'Pelbagaikan dan jangan berhutang untuk melabur.',
    ],
    sources: [
      LearnSource('Bursa Malaysia (laman rasmi)', 'https://www.bursamalaysia.com'),
      LearnSource('StashAway: Cara buka akaun broker di Malaysia', 'https://www.stashaway.my/r/how-to-open-stock-brokerage-account-malaysia'),
      _scAlert,
    ],
    quiz: [
      QuizQuestion(
        question: 'Apakah maksud kompaun dalam pelaburan?',
        options: ['Pulangan yang turut menjana pulangan', 'Caj bank bulanan', 'Cukai pendapatan', 'Diskaun pembelian'],
        answer: 0,
        explanation: 'Dengan kompaun, pulangan ditambah kepada modal dan turut berkembang.',
      ),
      QuizQuestion(
        question: 'Memiliki saham bermaksud…',
        options: [
          'Meminjamkan wang kepada bank',
          'Memiliki sebahagian kecil sesebuah syarikat',
          'Menyimpan wang dalam akaun semasa',
          'Membeli polisi insurans',
        ],
        answer: 1,
        explanation: 'Pemegang saham ialah pemilik sebahagian kecil syarikat.',
      ),
      QuizQuestion(
        question: 'Berapakah umur minimum untuk membuka akaun CDS individu?',
        options: ['16 tahun', '18 tahun', '21 tahun', '25 tahun'],
        answer: 1,
        explanation: 'Akaun CDS individu boleh dibuka oleh mereka yang berumur 18 tahun ke atas.',
      ),
      QuizQuestion(
        question: 'Apakah kelebihan utama ETF?',
        options: [
          'Pulangan dijamin',
          'Pendedahan kepada banyak syarikat sekali gus',
          'Tiada risiko langsung',
          'Tiada caj langsung',
        ],
        answer: 1,
        explanation: 'ETF mengikut indeks atau kumpulan aset, jadi ia memberi kepelbagaian.',
      ),
      QuizQuestion(
        question: 'Yang manakah amalan pelaburan yang bijak?',
        options: [
          'Guna BNPL untuk membeli saham',
          'Labur wang yang tidak diperlukan dalam masa terdekat dan pelbagaikan',
          'Letak semua wang dalam satu saham',
          'Ikut "tip saham" daripada kumpulan Telegram',
        ],
        answer: 1,
        explanation: 'Wang jangka panjang dan kepelbagaian mengurangkan risiko terpaksa menjual pada masa yang salah.',
      ),
    ],
  ),
  LearnTopic(
    key: 'investment_scams',
    groupKey: 'invest',
    title: 'Kenali Skim Pelaburan Palsu',
    summary: 'Pulangan tinggi yang "dijamin" hampir selalu tanda penipuan. Semak dahulu sebelum melabur.',
    minutes: 3,
    icon: Icons.report_gmailerrorred_outlined,
    sections: [
      LearnSection(
        heading: 'Tanda-tanda amaran',
        bullets: [
          'Pulangan tinggi yang "dijamin" dalam masa singkat, contohnya 10% sebulan.',
          'Desakan untuk segera membuat keputusan ("tawaran terhad hari ini").',
          'Pulangan bergantung pada mencari ahli baharu (skim piramid atau Ponzi).',
          'Wang diminta dimasukkan ke akaun individu, bukan akaun syarikat berlesen.',
          'Penjelasan kabur tentang cara keuntungan diperoleh.',
          'Dipromosikan dalam kumpulan Telegram atau WhatsApp dengan "testimoni" dan tangkapan skrin keuntungan.',
        ],
      ),
      LearnSection(
        heading: 'Entiti klon',
        paragraphs: [
          'Penipu sering meniru nama syarikat atau institusi yang sah. Suruhanjaya Sekuriti dan Bank Negara '
              'Malaysia pernah menyenaraikan entiti klon yang menggunakan nama seperti Tabung Haji dan ASNB. '
              'Nama yang dikenali tidak bermakna tawaran itu sah.',
        ],
      ),
      LearnSection(
        heading: 'Semak sebelum melabur',
        bullets: [
          'Senarai Peringatan Pelabur (Investor Alert List) Suruhanjaya Sekuriti: sc.com.my/investor-alert.',
          'Senarai Financial Consumer Alert Bank Negara Malaysia: bnm.gov.my/fca.',
          'Portal Semak Mule PDRM untuk nombor akaun dan nombor telefon.',
        ],
      ),
      LearnSection(
        paragraphs: [
          'Senarai amaran ini tidak lengkap. Jika sesebuah syarikat tiada dalam senarai, itu tidak bermakna '
              'ia berlesen. Pastikan syarikat itu benar-benar dilesenkan oleh pihak berkuasa.',
        ],
      ),
      LearnSection(
        heading: 'Jika sudah terlibat',
        paragraphs: [
          'Hentikan semua bayaran, termasuk "yuran pengeluaran" yang diminta untuk mengeluarkan keuntungan. '
              'Segera hubungi bank anda dan talian NSRC 997, kemudian laporkan kepada Suruhanjaya Sekuriti '
              'atau Bank Negara Malaysia.',
        ],
      ),
      _investDisclaimer,
    ],
    keyPoints: [
      'Pulangan tinggi yang dijamin = tanda bahaya.',
      'Semak senarai amaran SC dan BNM; ketiadaan nama bukan bukti lesen.',
      'Tertipu? Hubungi bank dan NSRC 997 segera.',
    ],
    sources: [
      _scAlert,
      _bnmFca,
      LearnSource(
        'SC: Senarai Peringatan Pelabur (13 Jun 2023)',
        'https://www.sc.com.my/bm/sumber/siaran-akhbar-dan-pengumuman/pengumuman-amaran-pelabur/senarai-peringatan-pelabur-setakat-1362023',
      ),
      _bnmAsnbClone,
    ],
    quiz: [
      QuizQuestion(
        question: 'Yang manakah tanda skim pelaburan palsu?',
        options: [
          'Pulangan tinggi yang dijamin dalam masa singkat',
          'Dokumen produk yang didaftarkan dengan pihak berkuasa',
          'Diuruskan oleh syarikat berlesen',
          'Pulangan dinyatakan tidak dijamin',
        ],
        answer: 0,
        explanation: 'Pelaburan sebenar tidak menjamin pulangan tinggi dalam masa singkat.',
      ),
      QuizQuestion(
        question: 'Apakah "entiti klon"?',
        options: [
          'Syarikat yang sah dan berlesen',
          'Penipu yang meniru nama syarikat atau institusi yang sah',
          'Bank digital baharu',
          'Koperasi pelajar',
        ],
        answer: 1,
        explanation: 'Entiti klon menggunakan nama yang dikenali supaya mangsa percaya.',
      ),
      QuizQuestion(
        question: 'Di manakah anda boleh menyemak senarai entiti yang tidak dibenarkan oleh Suruhanjaya Sekuriti?',
        options: ['Investor Alert List SC', 'Senarai kenalan WhatsApp', 'Komen di TikTok', 'Iklan di Facebook'],
        answer: 0,
        explanation: 'SC mengemas kini Senarai Peringatan Pelabur secara berkala di laman webnya.',
      ),
      QuizQuestion(
        question: 'Sebuah syarikat tiada dalam senarai amaran BNM. Apakah maksudnya?',
        options: [
          'Pasti berlesen',
          'Tidak semestinya berlesen; perlu disemak lagi',
          'Pasti selamat',
          'Dijamin oleh kerajaan',
        ],
        answer: 1,
        explanation: 'Senarai amaran tidak lengkap. Pastikan lesen syarikat itu secara terus.',
      ),
      QuizQuestion(
        question: 'Skim yang pulangannya bergantung pada mencari ahli baharu dipanggil…',
        options: ['Simpanan tetap', 'Skim piramid atau Ponzi', 'ETF', 'Caruman KWSP'],
        answer: 1,
        explanation: 'Skim ini runtuh apabila ahli baharu berkurangan, dan kebanyakan peserta kehilangan wang.',
      ),
    ],
  ),
];

LearnTopic? learnTopicByKey(String key) {
  for (final t in learnTopics) {
    if (t.key == key) return t;
  }
  return null;
}
