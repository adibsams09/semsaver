part of 'app_strings.dart';

/// Error messages, form checks, notifications and other text made outside widgets.
mixin _SystemStrings on _StringsBase {

  // ---- error_messages.dart ----
  String get errNoInternet => _t('No internet connection. Please check your network and try again.', 'Tiada sambungan internet. Sila semak rangkaian anda dan cuba lagi.');
  String get errLogin => _t('Incorrect email or password.', 'E-mel atau kata laluan salah.');
  String get errVerifyEmail => _t('Please verify your email first. Check your inbox for the confirmation link.', 'Sila sahkan e-mel anda dahulu. Semak peti masuk untuk pautan pengesahan.');
  String get errEmailExists => _t('An account with this email already exists. Please log in instead.', 'Akaun dengan e-mel ini sudah wujud. Sila log masuk.');
  String get errSendEmail => _t('We could not send the email right now. Please try again later or contact support.', 'Kami tidak dapat menghantar e-mel sekarang. Sila cuba lagi kemudian atau hubungi sokongan.');
  String get errRateLimit => _t('Too many attempts. Please wait a few minutes and try again.', 'Terlalu banyak cubaan. Sila tunggu beberapa minit dan cuba lagi.');
  String get errBadCode => _t('The code is invalid or has expired. Please request a new one.', 'Kod tidak sah atau telah tamat tempoh. Sila minta kod baharu.');
  String get errSamePassword => _t('Your new password must be different from your old password.', 'Kata laluan baharu mesti berbeza daripada kata laluan lama.');
  String get errWeakPassword => _t('Password is too weak. Use at least 8 characters with letters and numbers.', 'Kata laluan terlalu lemah. Guna sekurang-kurangnya 8 aksara dengan huruf dan nombor.');
  String get errCreateProfile => _t('We could not create your student profile. Please check your details and try again.', 'Kami tidak dapat mencipta profil pelajar anda. Sila semak butiran dan cuba lagi.');
  String get errDatabaseUpdate => _t('The database needs an update. Run the latest migration in Supabase (see docs/SUPABASE_SETUP.md), then try again.', 'Pangkalan data perlu dikemas kini. Jalankan migration terkini di Supabase (lihat docs/SUPABASE_SETUP.md), kemudian cuba lagi.');
  String get errPermission => _t('You do not have permission to do this.', 'Anda tiada kebenaran untuk melakukan ini.');
  String get errLoadSave => _t('We could not load or save your data. Please try again.', 'Kami tidak dapat memuat atau menyimpan data anda. Sila cuba lagi.');
  String get errPhoto => _t('This picture cannot be used. Try another one.', 'Gambar ini tidak boleh digunakan. Cuba gambar lain.');
  String get errGeneric => _t('Something went wrong. Please try again.', 'Ada masalah. Sila cuba lagi.');

  // ---- validators.dart ----
  String get vEnterEmail => _t('Please enter your email address.', 'Sila masukkan alamat e-mel anda.');
  String get vValidEmail => _t('Please enter a valid email address.', 'Sila masukkan alamat e-mel yang sah.');
  String get vEnterPassword => _t('Please enter your password.', 'Sila masukkan kata laluan anda.');
  String get vCreatePassword => _t('Please create a password.', 'Sila cipta kata laluan.');
  String vPasswordMin(int n) => _t('Password must be at least $n characters.', 'Kata laluan mesti sekurang-kurangnya $n aksara.');
  String get vPasswordMix => _t('Password must contain both letters and numbers.', 'Kata laluan mesti mengandungi huruf dan nombor.');
  String get vConfirmPassword => _t('Please confirm your password.', 'Sila sahkan kata laluan anda.');
  String get vPasswordsDiffer => _t('Passwords do not match.', 'Kata laluan tidak sepadan.');
  String get vEnterFullName => _t('Please enter your full name.', 'Sila masukkan nama penuh anda.');
  String get vNameShort => _t('Name is too short.', 'Nama terlalu pendek.');
  String get vNameLong => _t('Name must be 100 characters or fewer.', 'Nama mesti 100 aksara atau kurang.');
  String get vNameDigits => _t('Name should not contain numbers.', 'Nama tidak boleh mengandungi nombor.');
  String get vEnterAmount => _t('Please enter an amount (0 if none).', 'Sila masukkan jumlah (0 jika tiada).');
  String get vValidAmount => _t('Enter a valid amount, e.g. 12.50', 'Masukkan jumlah yang sah, cth. 12.50');
  String get vAmountZero => _t('Amount must be more than RM 0.', 'Jumlah mesti lebih daripada RM 0.');
  String vMaxChars(int max) => _t('Must be $max characters or fewer.', 'Mesti $max aksara atau kurang.');
  String get vEnterCode => _t('Please enter the code from your email.', 'Sila masukkan kod daripada e-mel anda.');
  String get vCodeDigits => _t('The code should be 6 to 8 digits.', 'Kod mesti 6 hingga 8 digit.');
  String vMinChars(int min) => _t('Please enter at least $min characters.', 'Sila masukkan sekurang-kurangnya $min aksara.');

  /// "Please enter <what>." The English phrases used by the forms
  /// ('a name', 'your university' …) get a Malay version here.
  String vPleaseEnter(String what) {
    if (!bm) return 'Please enter $what.';
    const ms = {
      'a name': 'nama',
      'a goal name': 'nama matlamat',
      'your university': 'universiti anda',
      'your programme of study': 'program pengajian anda',
    };
    return 'Sila masukkan ${ms[what] ?? what}.';
  }

  // ---- alert_rules.dart ----
  String get nMonthlyBudget => _t('monthly budget', 'bajet bulanan');
  String nCategoryBudget(String category) => _t('$category budget', 'bajet $category');
  String n80Title(String name) => _t('80% of your $name used', '80% $name anda telah digunakan');
  String n80Message(int percent, String name, String month, String left) => _t('You have used $percent% of your $name for $month. $left left.', 'Anda telah menggunakan $percent% $name anda untuk $month. Baki $left.');
  String n100Title(String name) => _t('Your $name is fully used', '$name anda telah habis digunakan');
  String n100Message(String limit, String name, String month) => _t('You have spent the full $limit of your $name for $month.', 'Anda telah membelanjakan keseluruhan $limit $name anda untuk $month.');
  String nOverTitle(String name) => _t('Over your $name', 'Melebihi $name anda');
  String nOverMessage(String amount, String name, String month) => _t('You are $amount over your $name for $month.', 'Anda terlebih $amount daripada $name anda untuk $month.');
  String get budgetLower => _t('budget', 'bajet');
  String nUsedUp(String label) => _t('Your $label is used up', '$label anda telah habis');
  String nRunningLow(String label) => _t('Your $label is running low', '$label anda semakin rendah');
  String nNoMoneyLeft(String label) => _t('There is no money left in your $label. Spend only on essentials.', 'Tiada wang lagi dalam $label anda. Belanja hanya untuk keperluan asas.');
  String nToLast(int days, String limit) => _t('To last $days more days, spend at most $limit per day.', 'Supaya cukup untuk $days hari lagi, belanja paling banyak $limit sehari.');
  String nGoalNear(String goal) => _t('$goal: target date is near', '$goal: tarikh sasaran sudah dekat');
  String nGoalToday(String left) => _t('Today is the target date. $left still to save.', 'Hari ini tarikh sasaran. $left lagi perlu disimpan.');
  String nGoalDaysLeft(int days, String left) => _t('$days ${days == 1 ? 'day' : 'days'} left. $left still to save.', '$days hari lagi. $left lagi perlu disimpan.');
  String nSemesterEndsSoon(String name) => _t('$name ends soon', '$name akan tamat tidak lama lagi');
  String nSemesterDaysLeft(int days) => _t('$days ${days == 1 ? 'day' : 'days'} left. Plan your budget for the next semester.', '$days hari lagi. Rancang bajet anda untuk semester seterusnya.');

  // ---- reminder_planner.dart ----
  String get rDailyTitle => _t('Did you spend anything today?', 'Ada berbelanja hari ini?');
  String get rDailyBody => _t('Take 10 seconds to record today\'s spending in SemSaver.', 'Ambil 10 saat untuk merekod perbelanjaan hari ini dalam SemSaver.');
  String rTomorrow(String title) => _t('Tomorrow: $title', 'Esok: $title');
  String rRecordedTomorrow(bool expense, String amount) => _t('${expense ? 'Expense' : 'Income'} of $amount will be recorded tomorrow.', '${expense ? 'Perbelanjaan' : 'Pendapatan'} $amount akan direkod esok.');
  String rGoalTomorrow(String goal) => _t('$goal: target date is tomorrow', '$goal: tarikh sasaran esok');
  String rStillToSave(String amount) => _t('$amount still to save. Every little bit counts!', '$amount lagi perlu disimpan. Sedikit-sedikit, lama-lama jadi bukit!');
  String rSemesterIn7(String name) => _t('$name ends in 7 days', '$name tamat dalam 7 hari');
  String get rSemesterBody => _t('Review your spending and plan your budget for next semester.', 'Semak perbelanjaan anda dan rancang bajet untuk semester depan.');

  // ---- learn_progress.dart ----
  String get lrEmergency => _t('Survival Mode is on. An emergency fund can help you get through times like this.', 'Mod Survival sedang aktif. Dana kecemasan boleh membantu anda menghadapi situasi seperti ini.');
  String get lrPtptn => _t('You receive PTPTN. Learn how to make it last the whole semester.', 'Anda menerima PTPTN. Ketahui cara memastikan wang itu cukup untuk satu semester.');
  String lrFood(int percent) => _t('Food is $percent% of your spending this month. See how to save on campus.', 'Makan ialah $percent% daripada perbelanjaan anda bulan ini. Lihat cara berjimat di kampus.');
  String get lrBudget => _t('You have not set a budget this month. Start with budget basics.', 'Anda belum menetapkan bajet bulan ini. Mulakan dengan asas bajet.');
  String get lrSavings => _t('You do not have a savings goal yet. Learn how to set one.', 'Anda belum mempunyai sasaran simpanan. Ketahui cara menetapkannya.');
  String get lrNext => _t('Your next topic.', 'Topik seterusnya untuk anda.');

  // ---- budget_suggestion.dart ----

  // ---- finance_calculator.dart ----
  String insBiggest(String group, int percent) => _t('$group is your biggest spending this month ($percent%).', '$group ialah perbelanjaan terbesar anda bulan ini ($percent%).');
  String insMore(int percent) => _t('That is $percent% more than last month.', 'Itu $percent% lebih banyak daripada bulan lepas.');
  String insLess(int percent) => _t('That is $percent% less than last month.', 'Itu $percent% kurang daripada bulan lepas.');

  // ---- dashboard_provider.dart ----
  String get allowanceLower => _t('allowance', 'elaun');
  String get semesterBudgetLower => _t('semester budget', 'bajet semester');
  String get noteFromAllowance => _t('Recorded from Allowance Tracker', 'Direkod daripada Penjejak Elaun');
  String myShareTitle(String description) => _t('$description (my share)', '$description (bahagian saya)');
  String get noteFromShared => _t('From Shared Expense Calculator', 'Daripada Kalkulator Perbelanjaan Dikongsi');

  // ---- profile_provider.dart ----
  String get profileNotFound => _t('Your student profile could not be found.', 'Profil pelajar anda tidak dijumpai.');

  // ---- local_notification_service.dart ----
  String get testNotificationTitle => _t('Notifications are working', 'Notifikasi berfungsi');
  String get testNotificationBody => _t('SemSaver will remind you about your budget here.', 'SemSaver akan mengingatkan anda tentang bajet di sini.');
}
