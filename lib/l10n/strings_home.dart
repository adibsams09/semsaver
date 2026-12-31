part of 'app_strings.dart';

/// Home screen and its cards (semester, recent transactions, Learn,
/// Survival Mode banner).
mixin _HomeStrings on _StringsBase {
  // ---- Header ----
  String get goodMorning => _t('Good morning', 'Selamat pagi');
  String get goodAfternoon => _t('Good afternoon', 'Selamat petang');
  String get goodEvening => _t('Good evening', 'Selamat malam');
  String get studentFallbackName => _t('Student', 'Pelajar');
  String get notifications => _t('Notifications', 'Notifikasi');
  String unreadNotifications(int count) => _t('$count unread notifications', '$count notifikasi belum dibaca');

  // ---- "+" menu ----
  String get addExpense => _t('Expense', 'Perbelanjaan');
  String get addExpenseHint => _t('Amount + category, done', 'Jumlah + kategori, siap');
  String get addIncome => _t('Income', 'Pendapatan');
  String get addIncomeHint => _t('Part-time pay, money from family…', 'Gaji sambilan, wang daripada keluarga…');
  String get splitBill => _t('Split a bill', 'Kongsi bil');
  String get splitBillHint => _t('Rent, utilities, group meals', 'Sewa, utiliti, makan berkumpulan');

  // ---- States ----
  String couldNotRefresh(String error) => _t('Could not refresh: $error', 'Tidak dapat dikemas kini: $error');
  String get setupTitle => _t('Set up SemSaver in 3 steps', 'Sediakan SemSaver dalam 3 langkah');
  String get setupSubtitle => _t(
        'Allowance, semester and a suggested budget. About 1 minute.',
        'Elaun, semester dan cadangan bajet. Lebih kurang 1 minit.',
      );
  String get loadingBudget => _t('Loading your budget…', 'Memuatkan bajet anda…');

  // ---- Semester plan card (hero) ----
  String get startsTomorrow => _t('Starts tomorrow', 'Bermula esok');
  String startsInDays(int days) => _t('Starts in $days days', 'Bermula dalam $days hari');
  String dayOfTotal(int day, int total) => _t('Day $day of $total', 'Hari $day daripada $total');
  String get editPlan => _t('Edit plan', 'Edit pelan');
  String get overspentThisSemester => _t('Overspent this semester', 'Terlebih belanja semester ini');
  String get leftToSpendThisSemester => _t('Left to spend this semester', 'Baki untuk dibelanjakan semester ini');
  String get heroPlannedPrefix => _t('Planned ', 'Dirancang ');
  String get heroSpendPrefix => _t('Spend ', 'Belanja ');
  String get heroADay => _t(' a day · ', ' sehari · ');
  String get heroDaysInSemester => _t(' days in the semester', ' hari dalam semester');
  String get heroDaysLeft => _t(' days left', ' hari lagi');
  String get ringSemesterPassed => _t('Semester passed', 'Semester berlalu');
  String get ringBudgetUsed => _t('Budget used', 'Bajet digunakan');
  String get ringAllowanceUsed => _t('Allowance used', 'Elaun digunakan');
  String get spendableForSemester => _t('Spendable for the semester', 'Boleh dibelanjakan semester ini');
  String get spentSoFar => _t('Spent so far', 'Sudah dibelanjakan');
  String projectedSavingsByEnd(String amount) =>
      _t('Projected savings by the end: $amount', 'Unjuran simpanan di akhir semester: $amount');
  String get spendingByDayWeek => _t('Spending by day & week', 'Belanja harian & mingguan');

  // ---- Semester overview card (no active plan / ended) ----
  String get semesterOverview => _t('Semester Overview', 'Gambaran Semester');
  String get planYourSemester => _t('Plan your semester', 'Rancang semester anda');
  String get planYourSemesterHint => _t(
        'Enter your semester dates, funds and fixed costs to get a daily budget for the whole semester.',
        'Masukkan tarikh semester, dana dan kos tetap untuk mendapat bajet harian bagi seluruh semester.',
      );
  String get createSemesterPlan => _t('Create semester plan', 'Cipta pelan semester');
  String semesterHasEnded(String name) => _t('$name has ended', '$name telah tamat');
  String semesterEndedOn(String date) => _t(
        'It ended on $date. Create a plan for your next semester.',
        'Tamat pada $date. Cipta pelan untuk semester seterusnya.',
      );
  String get planNextSemester => _t('Plan next semester', 'Rancang semester seterusnya');
  String get weeklySpendingDetails => _t('Weekly spending & details', 'Belanja mingguan & butiran');
  String daysUntilStarts(int days) =>
      days == 1 ? _t('day until it starts', 'hari lagi sebelum bermula') : _t('days until it starts', 'hari lagi sebelum bermula');
  String daysLeftLabel(int days) => days == 1 ? _t('day left', 'hari lagi') : _t('days left', 'hari lagi');
  String percentPassed(int percent) => _t('$percent% passed', '$percent% berlalu');
  String get overspent => _t('Overspent', 'Terlebih belanja');
  String get spendableLeft => _t('Spendable left', 'Baki boleh belanja');
  String get dailyLimit => _t('Daily limit', 'Had harian');
  String get weeklyLimit => _t('Weekly limit', 'Had mingguan');
  String spentOfSpendable(String spent, String spendable) => _t(
        'Spent $spent of $spendable spendable (tuition and hostel fees are counted as fixed costs).',
        'Telah belanja $spent daripada $spendable yang boleh dibelanjakan (yuran pengajian dan asrama dikira sebagai kos tetap).',
      );
  String projectedSavingsEndOfSemester(String amount) => _t(
        'Projected savings by the end of semester: $amount',
        'Unjuran simpanan di akhir semester: $amount',
      );

  // ---- Recent transactions card ----
  String get recentTransactions => _t('Recent Transactions', 'Transaksi Terkini');
  String get noTransactionsYet => _t('No transactions yet', 'Belum ada transaksi');
  String get noTransactionsYetHint => _t(
        'Your latest income and expenses will appear here.',
        'Pendapatan dan perbelanjaan terkini anda akan dipaparkan di sini.',
      );
  String get addTransaction => _t('Add transaction', 'Tambah transaksi');

  // ---- Learn card ----
  String get learn => _t('Learn', 'Belajar');
  String get allTopics => _t('All topics', 'Semua topik');
  String topicsCompleted(int done, int total) =>
      _t('$done of $total topics completed', '$done daripada $total topik selesai');
  String get allQuizzesPassed =>
      _t('Well done! You have passed every quiz.', 'Tahniah! Anda telah lulus semua kuiz.');
  String get tipForYou => _t('Tip for you', 'Tip untuk anda');

  // ---- Survival Mode banner ----
  String dayCount(int days) => days == 1 ? _t('1 day', '1 hari') : _t('$days days', '$days hari');
  String get untilNextAllowance => _t('your next allowance', 'elaun seterusnya');
  String get untilEndOfSemester => _t('the end of the semester', 'akhir semester');
  String get survivalCautionTitle => _t('You are spending a bit fast', 'Anda berbelanja agak laju');
  String survivalCautionMessage(String limit, String days, String planned) => _t(
        'Keep daily spending under $limit for the next $days (planned: $planned).',
        'Kekalkan belanja harian bawah $limit untuk $days akan datang (dirancang: $planned).',
      );
  String get survivalOnTitle => _t('Survival Mode is on', 'Mod Survival dihidupkan');
  String survivalOnMessage(String period, String days, String limit) => _t(
        'Your balance is running low. To last until $period ($days), spend at most $limit per day.',
        'Baki anda semakin rendah. Supaya cukup sehingga $period ($days), belanja paling banyak $limit sehari.',
      );
  String get survivalCriticalTitle => _t('You have used up this budget', 'Bajet ini sudah habis digunakan');
  String survivalCriticalOver(String amount, String period) => _t(
        'You are $amount over. Spend only on essentials until $period.',
        'Anda terlebih $amount. Belanja hanya untuk keperluan asas sehingga $period.',
      );
  String survivalCriticalNothingLeft(String period) => _t(
        'Nothing is left to spend until $period. Spend only on essentials.',
        'Tiada baki untuk dibelanjakan sehingga $period. Belanja hanya untuk keperluan asas.',
      );
  String survivalCutBack(String category, String amount) =>
      _t('Cut back on $category ($amount spent so far).', 'Kurangkan $category ($amount sudah dibelanjakan).');
  String get survivalEssentialsFirst => _t(
        'Put essentials first: food, accommodation and transport.',
        'Utamakan keperluan asas: makanan, tempat tinggal dan pengangkutan.',
      );
  String survivalBasedOn(bool allowance) => allowance
      ? _t('Based on your allowance and recorded expenses. Guidance only, not a guarantee.',
          'Berdasarkan elaun dan perbelanjaan yang direkod. Panduan sahaja, bukan jaminan.')
      : _t('Based on your semester plan and recorded expenses. Guidance only, not a guarantee.',
          'Berdasarkan pelan semester dan perbelanjaan yang direkod. Panduan sahaja, bukan jaminan.');

  // ---- Home hero, style A (25/12/2026) ----
  String get periodDay => _t('Day', 'Hari');
  String get periodWeek => _t('Week', 'Minggu');
  String get periodMonth => _t('Month', 'Bulan');
  String get leftThisSemesterShort => _t('Left this semester', 'Baki semester');
  String moneyLeftPercent(int p) => _t('Money left $p%', 'Wang tinggal $p%');
  String timeLeftPercent(int p) => _t('Time left $p%', 'Masa tinggal $p%');
  String get canSpend => _t('You can spend', 'Boleh belanja');
  String get plannedToSpend => _t('Planned spending', 'Dirancang untuk belanja');
  String get setupStart => _t('Start', 'Mula');
  String get overspentShort => _t('Overspent', 'Terlebih belanja');
}
