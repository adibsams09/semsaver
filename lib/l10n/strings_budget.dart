part of 'app_strings.dart';

/// Budget, savings target and Reports.
mixin _BudgetStrings on _StringsBase {

  // ---- budget_screen.dart ----
  String budgetsCopied(int n) => n == 0
      ? _t('No budgets to copy from last month.', 'Tiada bajet untuk disalin dari bulan lepas.')
      : _t("Copied $n ${n == 1 ? 'budget' : 'budgets'}.", '$n bajet disalin.');
  String get budgetResetToAuto => _t('Budget reset to automatic.', 'Bajet ditetapkan semula kepada automatik.');
  String get deleteBudgetQ => _t('Delete budget?', 'Padam bajet?');
  String deleteBudgetMessage(String name, String month) => _t('The limit for $name in $month will be removed. Your transactions are not affected.', 'Had untuk $name pada $month akan dibuang. Transaksi anda tidak terjejas.');
  String get budgetDeleted => _t('Budget deleted.', 'Bajet dipadam.');
  String get monthlyBudgetTitle => _t('Monthly Budget', 'Bajet Bulanan');
  String get autoBudgetOn => _t('Automatic budget turned on.', 'Bajet automatik dihidupkan.');
  String get autoBudgetOff => _t('Automatic budget turned off. Your budgets stay as they are.', 'Bajet automatik dimatikan. Bajet anda kekal seperti sedia ada.');
  String get allBudgetsAutoAgain => _t('All budgets this month are automatic again.', 'Semua bajet bulan ini kembali automatik.');
  String get overallLimit => _t('Overall limit', 'Had keseluruhan');
  String get setMonthlyLimitTitle => _t('Set a monthly spending limit', 'Tetapkan had perbelanjaan bulanan');
  String get warnsAt80 => _t('SemSaver warns you at 80%, at 100% and when you go over.', 'SemSaver memberi amaran pada 80%, 100% dan apabila anda terlebih.');
  String get setMonthlyLimit => _t('Set monthly limit', 'Tetapkan had bulanan');
  String get copyBudgetsLastMonth => _t('Copy budgets from last month', 'Salin bajet dari bulan lepas');
  String get noCategoryBudgets => _t('No category budgets yet', 'Belum ada bajet kategori');
  String get categoryBudgetsHint => _t('Optional. Add a limit only for categories you want to watch, such as food.', 'Pilihan. Tambah had hanya untuk kategori yang anda mahu pantau, contohnya makanan.');
  String get addCategoryBudget => _t('Add category budget', 'Tambah bajet kategori');
  String get whatIsThis => _t('What is this?', 'Apakah ini?');
  String get understood => _t('Got it', 'Faham');
  String get withoutBudgetHelp1 => _t('This is money you spent in the month shown, in categories that have no budget limit yet.', 'Ini ialah wang yang anda belanjakan pada bulan yang dipaparkan, dalam kategori yang belum ada had bajet.');
  String get withoutBudgetHelp2 => _t('Nothing is wrong. It still counts towards your overall monthly budget, except fees and bills already in your semester plan.', 'Tiada apa yang salah. Ia tetap dikira dalam bajet bulanan keseluruhan, kecuali yuran dan bil yang sudah ada dalam pelan semester anda.');
  String get withoutBudgetHelp3 => _t('Want to watch one of them? Add a limit for it under Category budgets.', 'Mahu pantau salah satu? Tambah had untuknya di bahagian Bajet kategori.');
  String get spendingWithoutBudget => _t('Spending without a budget', 'Perbelanjaan tanpa bajet');
  String amountOver(String amount) => _t('$amount over', 'terlebih $amount');
  String get fullyUsed => _t('Fully used', 'Habis digunakan');
  String amountLeft(String amount) => _t('$amount left', 'baki $amount');
  String get overBy => _t('Over by', 'Terlebih');
  String get leftToSpend => _t('Left to spend', 'Baki untuk belanja');
  String spentOfLimitShort(String spent, String limit) => _t('$spent spent of $limit', '$spent dibelanja daripada $limit');
  String amountOfLimitShort(String spent, String limit) => _t('$spent of $limit', '$spent daripada $limit');
  String todayMarkerHint(int percent) => _t('White line = today, $percent% of the month', 'Garis putih = hari ini, $percent% bulan ini');
  String get categoryBudgetsTitle => _t('Category budgets', 'Bajet kategori');
  String get autoUpdatedMonthly => _t('Updated by SemSaver every month', 'Dikemas kini SemSaver setiap bulan');
  String get autoIsOff => _t('Off', 'Dimatikan');
  String get moneyThisMonth => _t('Money this month', 'Wang bulan ini');
  String get toSpend => _t('To spend', 'Untuk belanja');
  String get toSave => _t('To save', 'Untuk simpan');
  String get howCalculated => _t('How it is calculated', 'Cara pengiraan');
  String get semesterMoneyPerMonth => _t('Semester plan (per month)', 'Pelan semester (sebulan)');
  String get autoBadge => _t('Auto', 'Auto');
  String get automaticBudget => _t('Automatic budget', 'Bajet automatik');
  String get autoBudgetFrom => _t('From your allowance, semester plan and savings goals. Updated every month.', 'Daripada elaun, pelan semester dan matlamat simpanan anda. Dikemas kini setiap bulan.');
  String get addAllowanceForBudget => _t('Add your allowance or semester plan so SemSaver can set your budget.', 'Tambah elaun atau pelan semester supaya SemSaver boleh menetapkan bajet anda.');
  String get commitmentsUseAll => _t('Your commitments use all of your money this month, so no budget could be set. Check your allowance and semester plan.', 'Komitmen anda menggunakan semua wang bulan ini, jadi tiada bajet dapat ditetapkan. Semak elaun dan pelan semester anda.');
  String get allowancePerMonth => _t('Allowance (per month)', 'Elaun (sebulan)');
  String get semesterPlanPerMonth =>
      _t('Semester fees & bills (spread per month)', 'Yuran & bil semester (dibahagi ikut bulan)');
  String get extraIncomeThisMonth => _t('Extra income this month', 'Pendapatan tambahan bulan ini');
  String get savingsForGoals => _t('Savings (for your goals)', 'Simpanan (untuk matlamat anda)');
  String get savingsYourTarget => _t('Savings (your target)', 'Simpanan (sasaran anda)');
  String get savingsSuggested => _t('Savings (suggested)', 'Simpanan (dicadangkan)');
  String goalsCapped(String amount) => _t('Your goals need $amount a month. SemSaver set aside half of your money so you still have a budget. Consider a later target date.', 'Matlamat anda memerlukan $amount sebulan. SemSaver mengasingkan separuh wang anda supaya anda masih ada bajet. Pertimbangkan tarikh sasaran yang lebih lewat.');
  String get budgetForSpending => _t('Budget for spending', 'Bajet untuk belanja');
  String get overallLimitExplained => _t('This is your overall limit for the month. Category limits are optional: add one yourself only for categories you want to watch.', 'Ini had keseluruhan anda untuk bulan ini. Had kategori adalah pilihan: tambah sendiri hanya untuk kategori yang anda mahu pantau.');
  String resetAllToAuto(int n) => _t('Reset all to automatic ($n set by you)', 'Kembalikan semua kepada automatik ($n ditetapkan oleh anda)');

  // ---- budget_form_sheet.dart ----
  String get newCategoryBudget => _t('New category budget', 'Bajet kategori baharu');
  String get budgetIsAutoInfo => _t('This amount is set automatically from your allowance, semester plan and savings goals. If you save a different amount, it becomes your own and is no longer updated automatically.', 'Jumlah ini ditetapkan secara automatik daripada elaun, pelan semester dan matlamat simpanan anda. Jika anda simpan jumlah lain, ia menjadi milik anda dan tidak lagi dikemas kini secara automatik.');
  String get budgetIsManualInfo => _t('You set this amount yourself, so SemSaver does not change it. Tap "Reset to automatic" to let SemSaver calculate it again.', 'Anda menetapkan jumlah ini sendiri, jadi SemSaver tidak mengubahnya. Tekan "Kembali ke automatik" supaya SemSaver mengiranya semula.');
  String get allCategoriesHaveBudget => _t('All categories already have a budget', 'Semua kategori sudah ada bajet');
  String get selectCategory => _t('Select category', 'Pilih kategori');
  String get monthlyLimit => _t('Monthly limit', 'Had bulanan');
  String get saveLimit => _t('Save limit', 'Simpan had');
  String get addBudget => _t('Add budget', 'Tambah bajet');
  String get resetToAuto => _t('Reset to automatic', 'Kembali ke automatik');
  String get deleteBudget => _t('Delete budget', 'Padam bajet');

  // ---- savings_target_card.dart ----
  String get monthlySavings => _t('Monthly savings', 'Simpanan bulanan');
  String get change => _t('Change', 'Tukar');
  String get addAllowanceForSavings => _t('Add your allowance or semester plan so SemSaver can plan your savings.', 'Tambah elaun atau pelan semester supaya SemSaver boleh merancang simpanan anda.');
  String amountPerMonth(String amount) => _t('$amount a month', '$amount sebulan');
  String get yourTarget => _t('Your target', 'Sasaran anda');
  String get suggested => _t('Suggested', 'Dicadangkan');
  String reasonableUpTo(String amount) => _t('Reasonable: up to $amount a month.', 'Munasabah: sehingga $amount sebulan.');
  String targetTooHigh(String amount) => _t('This target may be too high for your essentials. Suggested: $amount or less.', 'Sasaran ini mungkin terlalu tinggi untuk keperluan asas anda. Dicadangkan: $amount atau kurang.');
  String goalsNeedInstead(String amount) => _t('Your savings goals need $amount a month, so that amount is set aside instead.', 'Matlamat simpanan anda memerlukan $amount sebulan, jadi jumlah itu diasingkan.');
  String get addPlanForProjection => _t('Add a semester plan to see how much you will have saved by the end of the semester.', 'Tambah pelan semester untuk melihat berapa yang anda akan simpan menjelang akhir semester.');
  String savedByDate(String date) => _t('If you follow the plan, by $date you will have', 'Jika ikut pelan, menjelang $date anda ada');
  String planTimesMonths(String amount, int months, String total) => _t('Plan: $amount × $months ${months == 1 ? 'month' : 'months'} = $total', 'Pelan: $amount × $months bulan = $total');
  String savedSoFar(String amount) => _t('Saved so far: $amount', 'Disimpan setakat ini: $amount');
  String get onTrack => _t('On track', 'Mengikut rancangan');
  String get behind => _t('Behind', 'Ketinggalan');
  String get savedFormula => _t('Saved = money per month − expenses you recorded (fees left out).', 'Disimpan = wang sebulan − perbelanjaan yang direkod (yuran tidak dikira).');

  // ---- savings_target_sheet.dart ----
  String get willSuggestSavings => _t('SemSaver will suggest your monthly savings.', 'SemSaver akan mencadangkan simpanan bulanan anda.');
  String savingsTargetSet(String amount) => _t('Savings target set to $amount a month.', 'Sasaran simpanan ditetapkan kepada $amount sebulan.');
  String get monthlySavingsTarget => _t('Monthly savings target', 'Sasaran simpanan bulanan');
  String moneyPerMonth(String amount) => _t('Money per month: $amount', 'Wang sebulan: $amount');
  String essentialsAbout(String amount, bool fromRecords) => _t('Essentials: about $amount ${fromRecords ? '(from your records)' : '(80% estimate until you have a full month of records)'}', 'Keperluan asas: lebih kurang $amount ${fromRecords ? '(daripada rekod anda)' : '(anggaran 80% sehingga anda ada rekod sebulan penuh)'}');
  String suggestedAndReasonable(String suggested, String max) => _t('Suggested: $suggested a month. Reasonable: up to $max a month.', 'Dicadangkan: $suggested sebulan. Munasabah: sehingga $max sebulan.');
  String get iWantToSave => _t('I want to save per month', 'Saya mahu simpan sebulan');
  String leavesTooLittle(String left, String essentials, String max) => _t('This leaves $left for spending, but your essentials need about $essentials. A reasonable amount is up to $max.', 'Ini meninggalkan $left untuk belanja, tetapi keperluan asas anda memerlukan lebih kurang $essentials. Jumlah munasabah ialah sehingga $max.');
  String useInstead(String amount) => _t('Use $amount instead', 'Guna $amount');
  String goodLeftForSpending(String amount) => _t('Good. About $amount a month is left for spending.', 'Bagus. Lebih kurang $amount sebulan tinggal untuk belanja.');
  String get saveMyTarget => _t('Save my target', 'Simpan sasaran saya');
  String get saveAnyway => _t('Save anyway', 'Simpan juga');
  String followSuggestion(String amount) => _t('Follow SemSaver\'s suggestion ($amount)', 'Ikut cadangan SemSaver ($amount)');

  // ---- reports_screen.dart ----
  String get incomeMinusExpenses => _t('Income minus expenses', 'Pendapatan tolak belanja');
  String get notSafeToSpendNote => _t('This is not your safe-to-spend amount. See Home for that.', 'Ini bukan jumlah selamat dibelanjakan. Lihat di Utama.');
  String get spendingByCategory => _t('Spending by category', 'Belanja ikut kategori');
  String get insights => _t('Insights', 'Analisis');
  String get noExpensesThisMonth => _t('No expenses in this month.', 'Tiada perbelanjaan bulan ini.');
  String get dailySpending => _t('Daily spending', 'Belanja harian');
  String get monthNotStarted => _t('This month has not started yet.', 'Bulan ini belum bermula.');
  String averagePerDay(String amount) => _t('Average $amount per day', 'Purata $amount sehari');
  String get incomeVsExpenses6 => _t('Income vs expenses (6 months)', 'Pendapatan vs perbelanjaan (6 bulan)');
  String get whereMoneyCameFrom => _t('Where your money came from', 'Dari mana wang anda datang');
  String get noIncomeThisMonth => _t('No income recorded in this month.', 'Tiada pendapatan direkod bulan ini.');
  String get savingsProgress => _t('Savings progress', 'Kemajuan simpanan');
  String get noSavingsGoalsYet => _t('No savings goals yet.', 'Belum ada matlamat simpanan.');
  String savedInTotal(String amount) => _t('$amount saved in total', '$amount disimpan keseluruhannya');
  String get allGoalsCompleted => _t('All goals completed.', 'Semua matlamat tercapai.');
  String activeGoalsProgress(String saved, String target) => _t('$saved of $target for active goals', '$saved daripada $target untuk matlamat aktif');

  // ---- simple_bar_chart.dart ----
  String get noDataForPeriod => _t('No data for this period yet.', 'Belum ada data untuk tempoh ini.');
  String maxRm(String amount) => _t('Max RM $amount', 'Maks RM $amount');
}
