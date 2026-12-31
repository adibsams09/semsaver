part of 'app_strings.dart';

/// Allowance, savings goals and shared expenses.
mixin _AllowanceStrings on _StringsBase {

  // ---- allowance_form_screen.dart ----
  String get nextAllowanceAfterReceived => _t('The next allowance date must be after the received date.', 'Tarikh elaun seterusnya mesti selepas tarikh diterima.');
  String get commitmentsTooMuch => _t('Commitments and reserved savings cannot be more than the allowance.', 'Komitmen dan simpanan yang diasingkan tidak boleh melebihi elaun.');
  String get allowanceSaved => _t('Allowance saved.', 'Elaun disimpan.');
  String get editAllowance => _t('Edit allowance', 'Edit elaun');
  String get setUpAllowance => _t('Set up allowance', 'Tetapkan elaun');
  String get allowanceFormInfo => _t('Tell us how much you received and when the next allowance arrives. SemSaver will work out how much you can safely spend each day.', 'Beritahu kami berapa yang anda terima dan bila elaun seterusnya masuk. SemSaver akan mengira berapa yang selamat dibelanjakan setiap hari.');
  String get allowanceSource => _t('Allowance source', 'Sumber elaun');
  String get selectSource => _t('Select source', 'Pilih sumber');
  String get chooseSource => _t('Please choose the source.', 'Sila pilih sumber.');
  String get amountReceived => _t('Amount received', 'Jumlah diterima');
  String get receivedOn => _t('Received on', 'Diterima pada');
  String get nextAllowance => _t('Next allowance', 'Elaun seterusnya');
  String get repeatAutomatically => _t('Repeat automatically', 'Ulang secara automatik');
  String get repeatAutomaticallySub => _t('When this period ends, create the next allowance with the same amount and length.', 'Apabila tempoh ini tamat, cipta elaun seterusnya dengan jumlah dan tempoh yang sama.');
  String get moreOptionsAllowance => _t('More options (commitments, savings, note)', 'Pilihan lain (komitmen, simpanan, nota)');
  String get moneyNotForDaily => _t('Money you must not spend on daily needs. Leave empty if none.', 'Wang yang tidak boleh dibelanjakan untuk keperluan harian. Biarkan kosong jika tiada.');
  String get compulsoryCommitments => _t('Compulsory commitments (rent, bills, phone plan)', 'Komitmen wajib (sewa, bil, pelan telefon)');
  String get reservedSavings => _t('Reserved savings', 'Simpanan diasingkan');
  String get optional => _t('Optional', 'Pilihan');
  String get alsoRecordAsIncome => _t('Also record as income', 'Rekod juga sebagai pendapatan');
  String get alsoRecordAsIncomeSub => _t('Adds this allowance to your income history and reports (counted once).', 'Menambah elaun ini ke sejarah pendapatan dan laporan anda (dikira sekali).');
  String get saveAllowance => _t('Save allowance', 'Simpan elaun');

  // ---- allowance_detail_screen.dart ----
  String get allowanceDeletedAutoOff => _t('Allowance deleted. Auto-renew was turned off so it is not created again.', 'Elaun dipadam. Pembaharuan automatik dimatikan supaya ia tidak dicipta semula.');
  String get allowanceDeleted => _t('Allowance deleted.', 'Elaun dipadam.');
  String get recordNew => _t('Record new', 'Rekod baharu');
  String get deleteThisAllowance => _t('Delete this allowance', 'Padam elaun ini');
  String get inThisAllowancePeriod => _t('In this allowance period', 'Dalam tempoh elaun ini');
  String get nothingSinceAllowance => _t('Nothing recorded since you received this allowance.', 'Tiada rekod sejak anda menerima elaun ini.');
  String get allowanceHistory => _t('Allowance history', 'Sejarah elaun');
  String get noAllowancesYet => _t('No allowances recorded yet.', 'Belum ada elaun direkod.');
  String get repeatsAutomatically => _t('Repeats automatically', 'Berulang secara automatik');
  String get moreTooltip => _t('More', 'Lagi');
  String get deleteThisAllowanceQ => _t('Delete this allowance?', 'Padam elaun ini?');
  String receivedOnDate(String amount, String date) => _t('$amount received on $date.', '$amount diterima pada $date.');
  String alsoDeleteIncome(String amount, String date) => _t('Also delete its income record ($amount · $date)', 'Padam juga rekod pendapatannya ($amount · $date)');
  String get expensesNotDeleted => _t('Your expenses in this period will not be deleted.', 'Perbelanjaan anda dalam tempoh ini tidak akan dipadam.');

  // ---- allowance_tracker_card.dart ----
  String get howLongAllowance => _t('How long will your allowance last?', 'Berapa lama elaun anda akan bertahan?');
  String get recordAllowanceHint => _t('Record your PTPTN, scholarship or family allowance to get a safe daily spending limit.', 'Rekod PTPTN, biasiswa atau elaun keluarga untuk mendapat had belanja harian yang selamat.');
  String get overspentBy => _t('Overspent by', 'Terlebih belanja');
  String get allowanceLeft => _t('Allowance left', 'Baki elaun');
  String percentMoneyUsed(int percent) => _t('$percent% of available money used', '$percent% daripada wang tersedia telah digunakan');
  String get otherIncome => _t('Other income', 'Pendapatan lain');
  String get spent => _t('Spent', 'Dibelanja');
  String get setAside => _t('Set aside', 'Diasingkan');
  String get nextAllowancePassed => _t('Your next allowance date has passed. Record the new allowance to keep tracking.', 'Tarikh elaun seterusnya sudah berlalu. Rekod elaun baharu untuk terus menjejak.');
  String safeToSpendPerDay(String amount) => _t('Safe to spend: $amount / day', 'Selamat dibelanjakan: $amount / hari');
  String daysUntilNextAllowance(int days) => _t('$days ${days == 1 ? 'day' : 'days'} until your next allowance', '$days hari lagi sebelum elaun seterusnya');
  String get survivalModeLink => _t('Survival Mode ›', 'Mod Survival ›');

  // ---- savings_goals_screen.dart ----
  String get newGoal => _t('New goal', 'Matlamat baharu');
  String get savingsGoalsTitle => _t('Savings Goals', 'Matlamat Simpanan');
  String get totalSavedLabel => _t('Total saved', 'Jumlah disimpan');
  String goalsSummary(int active, int completed, String? progress) => _t('$active active · $completed completed${progress == null ? '' : ' · $progress'}', '$active aktif · $completed selesai${progress == null ? '' : ' · $progress'}');
  String get noGoalsYet => _t('No goals yet', 'Belum ada matlamat');
  String get startSaving => _t('Start saving for something', 'Mula menyimpan untuk sesuatu');
  String get startSavingHint => _t('A new laptop, an emergency fund or graduation. Tap "New goal" to begin.', 'Komputer riba baharu, dana kecemasan atau konvokesyen. Tekan "Matlamat baharu" untuk mula.');
  String get activeLabel => _t('Active', 'Aktif');
  String get completedLabel => _t('Completed', 'Selesai');
  String savedOfTarget(String saved, String target, String? by) => _t('$saved of $target${by == null ? '' : ' · by $by'}', '$saved daripada $target${by == null ? '' : ' · menjelang $by'}');

  // ---- savings_goal_form_screen.dart ----
  String get goalUpdated => _t('Savings goal updated.', 'Matlamat simpanan dikemas kini.');
  String get goalCreated => _t('Savings goal created.', 'Matlamat simpanan dicipta.');
  String get editSavingsGoal => _t('Edit savings goal', 'Edit matlamat simpanan');
  String get newSavingsGoal => _t('New savings goal', 'Matlamat simpanan baharu');
  String get popularGoals => _t('Popular student goals', 'Matlamat popular pelajar');
  String get popularGoalsSub => _t('Tap one to start, or type your own.', 'Tekan satu untuk mula, atau taip sendiri.');
  String get goalName => _t('Goal name', 'Nama matlamat');
  String get goalNameExample => _t('e.g. New Laptop', 'cth. Komputer Riba Baharu');
  String get targetAmount => _t('Target amount', 'Jumlah sasaran');
  String get targetDateOptional => _t('Target date (optional)', 'Tarikh sasaran (pilihan)');
  String get noTargetDate => _t('No target date', 'Tiada tarikh sasaran');
  String get removeTargetDate => _t('Remove target date', 'Buang tarikh sasaran');
  String get createGoal => _t('Create goal', 'Cipta matlamat');

  // ---- savings_goal_detail_screen.dart ----
  String deleteNamedPlainQ(String name) => _t('Delete $name?', 'Padam $name?');
  String deleteGoalMessage(int n) => _t('The goal and its $n savings records will be removed. This cannot be undone.', 'Matlamat ini dan $n rekod simpanannya akan dibuang. Tindakan ini tidak boleh dibatalkan.');
  String get removeSavingQ => _t('Remove this saving?', 'Buang simpanan ini?');
  String removeSavingMessage(String amount, String date, String goal) => _t('$amount on $date will be removed from $goal.', '$amount pada $date akan dibuang daripada $goal.');
  String get remove => _t('Remove', 'Buang');
  String get savingRemoved => _t('Saving removed.', 'Simpanan dibuang.');
  String get savingsGoal => _t('Savings goal', 'Matlamat simpanan');
  String get editGoal => _t('Edit goal', 'Edit matlamat');
  String get goalNoLongerExists => _t('This goal no longer exists.', 'Matlamat ini sudah tiada.');
  String get savedLower => _t('saved', 'disimpan');
  String ofAmount(String amount) => _t('of $amount', 'daripada $amount');
  String get yourPlan => _t('Your plan', 'Pelan anda');
  String get stillToSave => _t('Still to save', 'Perlu disimpan lagi');
  String get targetDate => _t('Target date', 'Tarikh sasaran');
  String get none => _t('None', 'Tiada');
  String get goalReachedWellDone => _t('You reached this goal. Well done!', 'Anda telah mencapai matlamat ini. Syabas!');
  String savePerWeek(String amount) => _t('Save $amount a week', 'Simpan $amount seminggu');
  String saveAboutWeekly(String amount, int days) => _t('Save about $amount a week to reach it in $days days.', 'Simpan lebih kurang $amount seminggu untuk mencapainya dalam $days hari.');
  String get addTargetDateHint => _t('Add a target date to get a weekly saving suggestion.', 'Tambah tarikh sasaran untuk mendapat cadangan simpanan mingguan.');
  String get targetDatePassed => _t('The target date has passed. Edit the goal to set a new date.', 'Tarikh sasaran sudah berlalu. Edit matlamat untuk tetapkan tarikh baharu.');
  String get addSavings => _t('Add savings', 'Tambah simpanan');
  String get goalReopened => _t('Goal reopened.', 'Matlamat dibuka semula.');
  String get goalMarkedCompleted => _t('Goal marked as completed.', 'Matlamat ditanda selesai.');
  String get reopenGoal => _t('Reopen goal', 'Buka semula matlamat');
  String get markAsCompleted => _t('Mark as completed', 'Tanda sebagai selesai');
  String get deleteGoal => _t('Delete goal', 'Padam matlamat');
  String get savingsHistory => _t('Savings history', 'Sejarah simpanan');
  String get noSavingsAddedYet => _t('No savings added yet. Tap "Add savings" to start.', 'Belum ada simpanan. Tekan "Tambah simpanan" untuk mula.');

  // ---- savings_contribution_sheet.dart ----
  String get goalReachedParty => _t('Goal reached! Well done 🎉', 'Matlamat tercapai! Syabas 🎉');
  String addedToGoal(String amount, String goal) => _t('$amount added to $goal.', '$amount ditambah ke $goal.');
  String addToGoal(String goal) => _t('Add to $goal', 'Tambah ke $goal');
  String savedOfToGo(String saved, String target, String left) => _t('$saved saved of $target · $left to go', '$saved disimpan daripada $target · baki $left');

  // ---- shared_expense_screen.dart ----
  String get eachPersonAtLeast => _t('Each person must pay at least RM 0.01.', 'Setiap orang mesti membayar sekurang-kurangnya RM 0.01.');
  String get chooseCategoryForShare => _t('Please choose a category for your share.', 'Sila pilih kategori untuk bahagian anda.');
  String shareSavedAsExpense(String amount) => _t('Saved. Your share of $amount was added as an expense.', 'Disimpan. Bahagian anda sebanyak $amount ditambah sebagai perbelanjaan.');
  String get calculationSaved => _t('Calculation saved.', 'Pengiraan disimpan.');
  String addedAsExpense(String amount) => _t('$amount added as an expense.', '$amount ditambah sebagai perbelanjaan.');
  String get deleteSplitQ => _t('Delete this split?', 'Padam pembahagian ini?');
  String get splitRemovedExpenseKept => _t('The calculation is removed. The expense already recorded for your share is kept.', 'Pengiraan dibuang. Perbelanjaan yang sudah direkod untuk bahagian anda dikekalkan.');
  String get splitRemoved => _t('The calculation will be removed.', 'Pengiraan akan dibuang.');
  String get sharedExpenseCalculator => _t('Shared Expense Calculator', 'Kalkulator Perbelanjaan Dikongsi');
  String get sharedExpenseInfo => _t('Split rent, bills or a group meal equally, then record only your share.', 'Bahagikan sewa, bil atau makan berkumpulan sama rata, kemudian rekod bahagian anda sahaja.');
  String get whatSharing => _t('What are you sharing?', 'Apa yang anda kongsi?');
  String get rentDecemberExample => _t('e.g. Rent December (optional)', 'cth. Sewa Disember (pilihan)');
  String get totalAmount => _t('Total amount', 'Jumlah keseluruhan');
  String get numberOfPeople => _t('Number of people (including you)', 'Bilangan orang (termasuk anda)');
  String get saveMyShare => _t('Save my share as an expense', 'Simpan bahagian saya sebagai perbelanjaan');
  String get saveMyShareSub => _t('Recorded once, linked to this split.', 'Direkod sekali, dipautkan kepada pembahagian ini.');
  String get categoryForMyShare => _t('Category for my share', 'Kategori untuk bahagian saya');
  String get saveSplit => _t('Save split', 'Simpan pembahagian');
  String get pastSplits => _t('Past splits', 'Pembahagian lalu');
  String get noSplitsYet => _t('No splits yet', 'Belum ada pembahagian');
  String get savedCalculationsHere => _t('Your saved calculations will appear here.', 'Pengiraan yang disimpan akan dipaparkan di sini.');
  String peopleCount(int n) => _t('$n ${n == 1 ? 'person' : 'people'}', '$n orang');
  String get fewerPeople => _t('Fewer people', 'Kurangkan orang');
  String get morePeople => _t('More people', 'Tambah orang');
  String get eachPersonPays => _t('Each person pays', 'Setiap orang bayar');
  String get enterTotalToCalculate => _t('Enter the total amount to calculate.', 'Masukkan jumlah keseluruhan untuk mengira.');
  String splitEven(String total, int people) => _t('$total ÷ $people people', '$total ÷ $people orang');
  String splitUneven(String total, int people, int extra, String higher) => _t('$total ÷ $people people. $extra ${extra == 1 ? 'person pays' : 'people pay'} $higher so the total adds up exactly.', '$total ÷ $people orang. $extra orang membayar $higher supaya jumlahnya tepat.');
  String get savedAsExpenseTick => _t('✓ Saved as expense', '✓ Disimpan sebagai perbelanjaan');
  String get notRecordedAsExpense => _t('Not recorded as expense', 'Tidak direkod sebagai perbelanjaan');
  String get addShare => _t('Add share', 'Tambah bahagian');

  // ---- survival_detail_screen.dart ----
  String get spendingABitFast => _t('Spending a bit fast', 'Berbelanja agak laju');
  String get survivalMode => _t('Survival Mode', 'Mod Survival');
  String get budgetUsedUp => _t('Budget used up', 'Bajet habis digunakan');
  String get nothingToCheck => _t('Nothing to check yet', 'Belum ada apa untuk disemak');
  String get survivalNeedsSetup => _t('Set up your current allowance or an ongoing semester plan on Home to use Survival Mode.', 'Tetapkan elaun semasa atau pelan semester yang sedang berjalan untuk menggunakan Mod Survival.');
  String untilNextAllowanceOn(String date) => _t('until your next allowance on $date', 'sehingga elaun seterusnya pada $date');
  String untilSemesterEndsOn(String date) => _t('until the semester ends on $date', 'sehingga semester tamat pada $date');
  String basedOnPeriod(bool allowance, String period) => _t('Based on your ${allowance ? 'allowance' : 'semester plan'}, $period.', 'Berdasarkan ${allowance ? 'elaun' : 'pelan semester'} anda, $period.');
  String get moneyLeft => _t('Money left', 'Baki wang');
  String get safePerDayNow => _t('Safe per day now', 'Selamat sehari sekarang');
  String get periodLeft => _t('Time left', 'Tempoh');
  String get plannedPerDay => _t('Planned per day', 'Dirancang sehari');
  String daysLeftCount(int days) => _t('$days ${days == 1 ? 'day' : 'days'} left', '$days hari lagi');
  String get whereSpendingHeading => _t('Where your spending is heading', 'Ke mana arah perbelanjaan anda');
  String get averagePerDayLabel => _t('Average per day', 'Purata sehari');
  String get projectedSpend => _t('Projected spend', 'Unjuran belanja');
  String get noSpendingThisPeriod => _t('No spending recorded yet in this period.', 'Belum ada perbelanjaan direkod dalam tempoh ini.');
  String noMoneyForNextDays(int days) => _t('You have no money left for the next $days days.', 'Anda tiada wang untuk $days hari akan datang.');
  String runsOutOn(String date, int days, String more) => _t('At your current pace your money runs out on $date, $days ${days == 1 ? 'day' : 'days'} early. You would need about $more more.', 'Pada kadar sekarang, wang anda habis pada $date, $days hari lebih awal. Anda perlukan lebih kurang $more lagi.');
  String get moneyWillLast => _t('At your current pace your money will last. Keep it up!', 'Pada kadar sekarang, wang anda akan cukup. Teruskan!');
  String get needsVsWants => _t('Needs vs wants', 'Keperluan vs kehendak');
  String get noExpensesThisPeriod => _t('No expenses in this period yet.', 'Belum ada perbelanjaan dalam tempoh ini.');
  String get needsLabel => _t('Needs (food, rent, transport, studies)', 'Keperluan (makanan, sewa, pengangkutan, pengajian)');
  String get wantsLabel => _t('Wants (entertainment, travel, others)', 'Kehendak (hiburan, perjalanan, lain-lain)');
  String get whatYouCanDo => _t('What you can do', 'Apa yang anda boleh buat');
  String get spendLessOnWants => _t('Spend less on these wants for the rest of the period:', 'Kurangkan belanja untuk kehendak ini bagi baki tempoh:');
  String cutAbout(String category, String cut, String spent) => _t('$category: cut about $cut (you spent $spent so far).', '$category: kurangkan lebih kurang $cut (anda sudah belanja $spent).');
  String get mostlyNeeds => _t('Most of your spending is on needs. Look for cheaper meals or shared transport.', 'Kebanyakan perbelanjaan anda untuk keperluan. Cari makanan lebih murah atau kongsi pengangkutan.');
  String get payNeedsFirst => _t('Pay for needs first: food, accommodation and transport.', 'Bayar keperluan dahulu: makanan, tempat tinggal dan pengangkutan.');
  String keepEachDayUnder(String amount) => _t('Try to keep each day under $amount.', 'Cuba kekalkan setiap hari bawah $amount.');
  String get recordEveryExpense => _t('Record every expense so these numbers stay accurate.', 'Rekod setiap perbelanjaan supaya angka ini kekal tepat.');
  String get guidanceOnly => _t('Guidance only, calculated from your own records with simple rules. It is not a guarantee of any financial outcome.', 'Panduan sahaja, dikira daripada rekod anda dengan peraturan mudah. Ia bukan jaminan sebarang hasil kewangan.');
}
