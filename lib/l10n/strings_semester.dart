part of 'app_strings.dart';

/// Semester plan, semester detail and setup wizard.
mixin _SemesterStrings on _StringsBase {

  // ---- semester_plan_form_screen.dart ----
  String get semesterWord => _t('Semester', 'Semester');
  String get chooseSemesterDates => _t('Please choose the semester start and end dates.', 'Sila pilih tarikh mula dan tamat semester.');
  String get endAfterStart => _t('The end date must be after the start date.', 'Tarikh tamat mesti selepas tarikh mula.');
  String get semesterPlanSaved => _t('Semester plan saved.', 'Pelan semester disimpan.');
  String get enterZeroIfNone => _t('0.00 (enter 0 if none)', '0.00 (masukkan 0 jika tiada)');
  String get editSemesterPlan => _t('Edit semester plan', 'Edit pelan semester');
  String get semesterFormInfo => _t('Enter your semester dates, fixed costs and monthly bills. Your money comes from your Allowance (record PTPTN or a scholarship there too, with the source set to PTPTN).', 'Masukkan tarikh semester, kos tetap dan bil bulanan. Wang anda datang daripada Elaun (rekod PTPTN atau biasiswa di sana juga, dengan sumber ditetapkan kepada PTPTN).');
  String get planName => _t('Plan name', 'Nama pelan');
  String get semesterStarts => _t('Semester starts', 'Semester bermula');
  String get semesterEnds => _t('Semester ends', 'Semester tamat');
  String get fromEarlierPlan => _t('From your earlier plan', 'Daripada pelan anda sebelum ini');
  String get earlierPlanSub => _t('New plans take money from your Allowance. Set these to 0 and record PTPTN as an Allowance so it is not counted twice.', 'Pelan baharu mengambil wang daripada Elaun anda. Tetapkan ini kepada 0 dan rekod PTPTN sebagai Elaun supaya tidak dikira dua kali.');
  String get semesterAllowance => _t('Semester allowance', 'Elaun semester');
  String get ptptnOrScholarship => _t('PTPTN or scholarship', 'PTPTN atau biasiswa');
  String get otherCommitmentsSemester => _t('Other commitments (whole semester)', 'Komitmen lain (seluruh semester)');
  String get fixedCosts => _t('Fixed costs', 'Kos tetap');
  String get fixedCostsSub => _t('Required. Enter 0 if you do not pay it.', 'Wajib. Masukkan 0 jika anda tidak membayarnya.');
  String get tuitionFees => _t('Tuition fees', 'Yuran pengajian');
  String get accommodationFees => _t('College / hostel / rental fees', 'Yuran kolej / asrama / sewa');
  String get monthlyBills => _t('Monthly bills', 'Bil bulanan');
  String get monthlyBillsSub => _t('Optional. Amount per month; SemSaver multiplies it by the semester length.', 'Pilihan. Jumlah sebulan; SemSaver mendarabkannya dengan tempoh semester.');
  String get internetWifi => _t('Internet / WiFi', 'Internet / WiFi');
  String get waterElectricity => _t('Water & electricity', 'Air & elektrik');
  String get phoneData => _t('Phone / mobile data', 'Telefon / data mudah alih');
  String get otherMonthlyCosts => _t('Other fixed monthly costs', 'Kos bulanan tetap lain');
  String get moreOptionsEmergency => _t('More options (emergency savings)', 'Pilihan lain (simpanan kecemasan)');
  String get emergencySavingsSemester => _t('Emergency savings (whole semester)', 'Simpanan kecemasan (seluruh semester)');
  String get saveSemesterPlan => _t('Save semester plan', 'Simpan pelan semester');
  String get chooseDatesForBudget => _t('Choose the start and end dates to see your daily budget.', 'Pilih tarikh mula dan tamat untuk melihat bajet harian anda.');
  String get addAllowanceForPlan => _t('Add your Allowance in Profile → Allowance (family money, PTPTN or scholarship) so SemSaver can spread it across the semester and show your daily budget.', 'Tambah Elaun anda di Profil → Elaun (wang keluarga, PTPTN atau biasiswa) supaya SemSaver boleh mengagihkannya sepanjang semester dan menunjukkan bajet harian anda.');
  String allowanceForDays(int days) => _t('Your allowance for $days days', 'Elaun anda untuk $days hari');
  String get moneyInPlan => _t('Money in this plan', 'Wang dalam pelan ini');
  String get monthlyBillsTimesSemester => _t('Monthly bills × semester', 'Bil bulanan × semester');
  String get emergencySavings => _t('Emergency savings', 'Simpanan kecemasan');
  String spendableForDays(int days) => _t('Spendable for $days days', 'Boleh dibelanjakan untuk $days hari');
  String get recommendedPerMonth => _t('Recommended per month', 'Disyorkan sebulan');
  String get recommendedPerWeek => _t('Recommended per week', 'Disyorkan seminggu');
  String get recommendedPerDay => _t('Recommended per day', 'Disyorkan sehari');
  String get costsMoreThanMoney => _t('Your fixed costs and bills are more than your money for the semester. Review the amounts.', 'Kos tetap dan bil anda melebihi wang anda untuk semester ini. Semak semula jumlahnya.');

  // ---- semester_detail_screen.dart ----
  String get allowanceForSemester => _t('Allowance (your allowance, for the semester)', 'Elaun (elaun anda, untuk semester)');
  String get ptptnSlashScholarship => _t('PTPTN / scholarship', 'PTPTN / biasiswa');
  String get extraIncomeSoFar => _t('Extra income so far', 'Pendapatan tambahan setakat ini');
  String get accommodationShort => _t('College / hostel / rental', 'Kolej / asrama / sewa');
  String monthlyBillsTimes(String amount) => _t('Monthly bills ($amount × semester)', 'Bil bulanan ($amount × semester)');
  String get otherCommitments => _t('Other commitments', 'Komitmen lain');
  String get spendingByMonth => _t('Spending by month', 'Belanja ikut bulan');
  String get noMonthsYet => _t('No months to show yet.', 'Belum ada bulan untuk dipaparkan.');
  String get deleteSemesterPlan => _t('Delete semester plan', 'Padam pelan semester');
  String get planWillBeRemoved => _t('The plan will be removed. Your transactions and allowances are not deleted.', 'Pelan akan dibuang. Transaksi dan elaun anda tidak dipadam.');
  String get semesterPlanDeleted => _t('Semester plan deleted.', 'Pelan semester dipadam.');

  // ---- setup_wizard_screen.dart ----
  String get enterAllowanceOrSkip => _t('Enter your allowance amount, or tap "I don\'t get an allowance".', 'Masukkan jumlah elaun anda, atau tekan "Saya tiada elaun".');
  String get chooseSemesterDatesOrSkip => _t('Choose the semester dates, or tap "Skip".', 'Pilih tarikh semester, atau tekan "Langkau".');
  String get enterFeesOrSkip => _t('Enter your tuition and hostel/rental fees (0 if none), or skip this step.', 'Masukkan yuran pengajian dan yuran asrama/sewa (0 jika tiada), atau langkau langkah ini.');
  String get allSet => _t('All set! Your dashboard is ready.', 'Siap! Papan pemuka anda sudah sedia.');
  String get yourAllowance => _t('Your allowance', 'Elaun anda');
  String get yourSemester => _t('Your semester', 'Semester anda');
  String get yourMonthlyBudget => _t('Your monthly budget', 'Bajet bulanan anda');
  String setUpStep(int step) => _t('Setup · $step/3', 'Persediaan · $step/3');
  String get wizardAllowanceInfo => _t('How much do you usually receive, and when does the next one come? Getting PTPTN or a scholarship? Choose it as the source and set the next date to the end of your semester.', 'Berapa yang biasa anda terima, dan bila yang seterusnya masuk? Dapat PTPTN atau biasiswa? Pilih sebagai sumber dan tetapkan tarikh seterusnya pada akhir semester anda.');
  String get mainSource => _t('Main source', 'Sumber utama');
  String get createNextAllowance => _t('Create the next allowance for me with the same amount.', 'Cipta elaun seterusnya untuk saya dengan jumlah yang sama.');
  String get next => _t('Next', 'Seterusnya');
  String get noAllowance => _t('I don\'t get an allowance', 'Saya tiada elaun');
  String get wizardSemesterInfo => _t('Optional. Your fixed costs for the semester and monthly bills. Your money comes from the allowance in step 1.', 'Pilihan. Kos tetap semester dan bil bulanan anda. Wang anda datang daripada elaun dalam langkah 1.');
  String get optionalPerMonth => _t('Optional. Amount per month.', 'Pilihan. Jumlah sebulan.');
  String get skipForNow => _t('Skip for now', 'Langkau dahulu');
  String get setBudgetAutomatically => _t('Set my budget automatically', 'Tetapkan bajet saya secara automatik');
  String get autoBudgetRecommended => _t('Recommended. SemSaver calculates your monthly budget from your allowance and semester plan, takes out savings for your goals, and updates it every month.', 'Disyorkan. SemSaver mengira bajet bulanan anda daripada elaun dan pelan semester, mengasingkan simpanan untuk matlamat anda, dan mengemas kininya setiap bulan.');
  String get budgetThisMonth => _t('Your budget this month', 'Bajet anda bulan ini');
  String afterSaving(String amount) => _t('After saving $amount (suggested).', 'Selepas menyimpan $amount (dicadangkan).');
  String get changeTargetLater => _t('You can change your savings target and any category later on the Budget tab.', 'Anda boleh menukar sasaran simpanan dan mana-mana kategori kemudian di tab Bajet.');
  String get wizardBudgetNeedsData => _t('Add your allowance or semester plan in the previous steps so SemSaver can set your budget. You can also do this later.', 'Tambah elaun atau pelan semester dalam langkah sebelum ini supaya SemSaver boleh menetapkan bajet anda. Anda juga boleh buat kemudian.');
  String get spendingMoneyPerMonth => _t('Spending money per month', 'Wang belanja sebulan');
  String get enterSpendingOrLater => _t('Enter your spending money per month, or leave it empty to set budgets later.', 'Masukkan wang belanja sebulan, atau biarkan kosong untuk tetapkan bajet kemudian.');
  String get finish => _t('Finish', 'Selesai');

  // ---- semester_spending_card.dart ----
  String weekShort(int n) => _t('W$n', 'M$n');
  String weekdayShort(int weekday) => bm
      ? const ['Isn', 'Sel', 'Rab', 'Kha', 'Jum', 'Sab', 'Ahd'][weekday - 1]
      : const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][weekday - 1];
  String dayTitle(String weekday, String date, bool today) => _t('$weekday, $date${today ? ' (today)' : ''}', '$weekday, $date${today ? ' (hari ini)' : ''}');
  String weekTitle(int n, String start, String end, bool current) => _t('Week $n · $start – $end${current ? ' (this week)' : ''}', 'Minggu $n · $start – $end${current ? ' (minggu ini)' : ''}');
  String get spendingTitle => _t('Spending', 'Perbelanjaan');
  String get byDay => _t('By day', 'Ikut hari');
  String get byWeek => _t('By week', 'Ikut minggu');
  String semesterStartsOn(String date) => _t('The semester starts on $date. Your spending will appear here from then.', 'Semester bermula pada $date. Perbelanjaan anda akan dipaparkan di sini mulai tarikh itu.');
  String get highest => _t('Highest', 'Tertinggi');
  String get nothingSpentYet => _t('nothing spent yet', 'belum ada perbelanjaan');
  String weekN(int n) => _t('Week $n', 'Minggu $n');
  String get average => _t('Average', 'Purata');
  String perUnitSoFar(bool week) => _t('${week ? 'per week' : 'per day'} so far', '${week ? 'seminggu' : 'sehari'} setakat ini');
  String get planLabel => _t('Plan', 'Pelan');
  String perUnit(bool week) => week ? _t('per week', 'seminggu') : _t('per day', 'sehari');
  String aboveThePlan(int n, bool week) => _t('$n ${week ? 'week' : 'day'}${n == 1 ? '' : 's'} above the plan so far.', '$n ${week ? 'minggu' : 'hari'} melebihi pelan setakat ini.');
  String planFormula(String daily) => _t('Plan = spendable for the semester ÷ number of days ($daily a day). Tuition, hostel and monthly bills are not counted here because they are fixed costs. Tap a bar to see its amount.', 'Pelan = boleh dibelanjakan semester ÷ bilangan hari ($daily sehari). Yuran pengajian, asrama dan bil bulanan tidak dikira di sini kerana ia kos tetap. Tekan bar untuk melihat jumlahnya.');
  String get notYet => _t('Not yet', 'Belum lagi');
  String abovePlanBy(String amount) => _t('Above plan by $amount', 'Melebihi pelan sebanyak $amount');
  String get withinPlan => _t('Within plan', 'Dalam pelan');
  String get abovePlan => _t('Above plan', 'Melebihi pelan');
  String get planLine => _t('Plan line', 'Garis pelan');
}
