part of 'app_strings.dart';

/// Profile, settings, notifications and reset.
mixin _ProfileStrings on _StringsBase {

  // ---- profile_screen.dart ----
  String get allDataDeleted => _t('All your data was deleted. You can set up SemSaver again from Home.', 'Semua data anda telah dipadam. Anda boleh sediakan SemSaver semula dari Utama.');
  String get logOutQ => _t('Log out?', 'Log keluar?');
  String get logOutMessage => _t('You will need to log in again to see your budget.', 'Anda perlu log masuk semula untuk melihat bajet anda.');
  String get logOut => _t('Log out', 'Log keluar');
  String get couldNotLoadProfile => _t('Could not load your profile.', 'Tidak dapat memuatkan profil anda.');
  String get editStudentProfile => _t('Edit student profile', 'Edit profil pelajar');
  String get monthlyBudget => _t('Monthly budget', 'Bajet bulanan');
  String get monthlyBudgetSub => _t('Set your monthly spending limits', 'Tetapkan had perbelanjaan bulanan anda');
  String get allowance => _t('Allowance', 'Elaun');
  String get allowanceSub => _t('Current allowance and history', 'Elaun semasa dan sejarah');
  String get savingsGoals => _t('Savings goals', 'Matlamat simpanan');
  String get savingsGoalsSub => _t('All goals, progress and history', 'Semua matlamat, kemajuan dan sejarah');
  String get recurringTransactions => _t('Recurring transactions', 'Transaksi berulang');
  String get recurringSub => _t('Rent, phone plan, weekly allowance', 'Sewa, pelan telefon, elaun mingguan');
  String get learnSub => _t('Financial literacy articles and quizzes', 'Artikel literasi kewangan dan kuiz');
  String get myCategories => _t('My categories', 'Kategori saya');
  String get myCategoriesSub => _t('Add or delete your own categories', 'Tambah atau padam kategori anda sendiri');
  String get sharedExpenses => _t('Shared expenses', 'Perbelanjaan dikongsi');
  String get sharedExpensesSub => _t('Split rent, bills and group meals', 'Kongsi sewa, bil dan makan berkumpulan');
  String get notificationsSub => _t('Your budget alerts', 'Amaran bajet anda');
  String get notificationSettings => _t('Notification settings', 'Tetapan notifikasi');
  String get notificationSettingsSub => _t('Phone notifications, daily reminder time', 'Notifikasi telefon, masa peringatan harian');
  String get privacySecurity => _t('Privacy & security', 'Privasi & keselamatan');
  String get privacySecuritySub => _t('Your data, change password, delete account', 'Data anda, tukar kata laluan, padam akaun');
  String get resetAllMyData => _t('Reset all my data', 'Set semula semua data saya');
  String get resetAllMyDataSub => _t('Delete all records and start again (account kept)', 'Padam semua rekod dan mula semula (akaun dikekalkan)');
  String get sectionMoney => _t('Money', 'Kewangan');
  String get sectionSettings => _t('Settings', 'Tetapan');
  String get semesterSub => _t('Plan and semester balance', 'Pelan dan baki semester');
  String get completeAcademicProfile => _t('Complete your academic profile so SemSaver can plan around your semester.', 'Lengkapkan profil akademik anda supaya SemSaver boleh merancang mengikut semester anda.');

  // ---- edit_profile_screen.dart ----
  String get profileUpdated => _t('Profile updated.', 'Profil dikemas kini.');
  String get personal => _t('Personal', 'Peribadi');
  String get emailCannotChange => _t('Email (cannot be changed)', 'E-mel (tidak boleh ditukar)');
  String get academic => _t('Academic', 'Akademik');

  // ---- reset_data_dialog.dart ----
  String get resetAllMyDataQ => _t('Reset all my data?', 'Set semula semua data saya?');
  String get resetDeletesAll => _t('This permanently deletes all your transactions, allowances, semester plans, budgets, savings goals, recurring records, shared expenses, notifications, quiz results and your own categories.', 'Ini memadam secara kekal semua transaksi, elaun, pelan semester, bajet, matlamat simpanan, rekod berulang, perbelanjaan dikongsi, notifikasi, keputusan kuiz dan kategori anda sendiri.');
  String get resetKeepsAccount => _t('Your account and student profile are kept. This cannot be undone.', 'Akaun dan profil pelajar anda dikekalkan. Tindakan ini tidak boleh dibatalkan.');
  String typeToConfirm(String word) => _t('Type $word to confirm', 'Taip $word untuk mengesahkan');
  String get buttonOnAfterWord => _t('The button turns on after the word is typed correctly.', 'Butang aktif selepas perkataan ditaip dengan betul.');
  String get deleteEverything => _t('Delete everything', 'Padam semuanya');

  // ---- notification_settings_screen.dart ----
  String get notificationsBlocked => _t('Notifications are blocked. Allow them in Android Settings → Apps → SemSaver → Notifications.', 'Notifikasi disekat. Benarkan di Tetapan Android → Apl → SemSaver → Pemberitahuan.');
  String get allowNotificationsFirst => _t('Allow notifications first (switch above).', 'Benarkan notifikasi dahulu (suis di atas).');
  String get androidBlocking => _t('Android is blocking SemSaver notifications. Turn them on in Android Settings → Apps → SemSaver → Notifications. In-app alerts (the bell on Home) still work.', 'Android menyekat notifikasi SemSaver. Hidupkan di Tetapan Android → Apl → SemSaver → Pemberitahuan. Amaran dalam app (loceng di Utama) masih berfungsi.');
  String get showNotificationsOnPhone => _t('Show notifications on my phone', 'Tunjuk notifikasi pada telefon saya');
  String get showNotificationsSub => _t('Budget alerts, low allowance and upcoming payments', 'Amaran bajet, elaun rendah dan bayaran akan datang');
  String get dailyReminder => _t('Daily spending reminder', 'Peringatan belanja harian');
  String get dailyReminderSub => _t('A gentle nudge to record what you spent today', 'Peringatan lembut untuk merekod perbelanjaan hari ini');
  String get reminderTime => _t('Reminder time', 'Masa peringatan');
  String get sendTestNotification => _t('Send a test notification', 'Hantar notifikasi ujian');
  String get remindersScheduledInfo => _t('Reminders are scheduled on this phone (Malaysia time). Android may deliver them a few minutes late to save battery. Notifications are available on Android only.', 'Peringatan dijadualkan pada telefon ini (waktu Malaysia). Android mungkin menghantarnya lewat beberapa minit untuk menjimatkan bateri. Notifikasi hanya untuk Android.');

  // ---- notifications_screen.dart ----
  String get markAllRead => _t('Mark all read', 'Tanda semua dibaca');
  String unreadCount(int n) => _t('$n unread', '$n belum dibaca');
  String get alreadyRead => _t('Already read', 'Sudah dibaca');
  String get noNotificationsYet => _t('No notifications yet', 'Belum ada notifikasi');
  String get notificationsAppearHere => _t('Budget alerts, low-allowance warnings and reminders will appear here.', 'Amaran bajet, amaran elaun rendah dan peringatan akan dipaparkan di sini.');

  // ---- recurring_list_screen.dart ----
  String get suggestedFromRecords => _t('Suggested from your records', 'Dicadangkan daripada rekod anda');
  String get suggestedFromRecordsInfo => _t('These expenses appeared in both of the last two months with a similar amount and date.', 'Perbelanjaan ini muncul dalam dua bulan lepas dengan jumlah dan tarikh yang hampir sama.');
  String willBeRecordedMonthly(String title) => _t('$title will be recorded every month.', '$title akan direkod setiap bulan.');
  String get yourRecurringItems => _t('Your recurring items', 'Item berulang anda');
  String get nothingRecurring => _t('Nothing recurring yet', 'Belum ada item berulang');
  String get nothingRecurringHint => _t('Add rent, a phone plan or a weekly allowance once and it is recorded for you.', 'Tambah sewa, pelan telefon atau elaun mingguan sekali dan ia direkod untuk anda.');
  String itemResumed(String title) => _t('$title resumed.', '$title disambung semula.');
  String itemPaused(String title) => _t('$title paused.', '$title dijeda.');
  String nextDate(String date) => _t('Next: $date', 'Seterusnya: $date');
  String get paused => _t('Paused', 'Dijeda');
  String aroundDayEachMonth(String amount, int day) => _t('$amount around day $day each month', '$amount sekitar hari $day setiap bulan');
  String get notRecurring => _t('Not recurring', 'Bukan berulang');

  // ---- recurring_form_screen.dart ----
  String get recurringSaved => _t('Recurring transaction saved.', 'Transaksi berulang disimpan.');
  String get deleteRecurringQ => _t('Delete recurring transaction?', 'Padam transaksi berulang?');
  String get deleteRecurringMessage => _t('It will stop being recorded. Records already created are kept.', 'Ia tidak akan direkod lagi. Rekod yang sudah dicipta dikekalkan.');
  String get recurringDeleted => _t('Recurring transaction deleted.', 'Transaksi berulang dipadam.');
  String get editRecurring => _t('Edit recurring', 'Edit item berulang');
  String get newRecurring => _t('New recurring transaction', 'Transaksi berulang baharu');
  String get recurringFormInfo => _t('For money that comes or goes on a fixed schedule, such as rent, a phone plan or a weekly allowance. SemSaver records it automatically on each date.', 'Untuk wang yang masuk atau keluar mengikut jadual tetap, seperti sewa, pelan telefon atau elaun mingguan. SemSaver merekodnya secara automatik pada setiap tarikh.');
  String get typeLabel => _t('Type', 'Jenis');
  String get amount => _t('Amount', 'Jumlah');
  String get houseRentExample => _t('e.g. House rent (optional)', 'cth. Sewa rumah (pilihan)');
  String get tooLong => _t('Too long.', 'Terlalu panjang.');
  String get repeats => _t('Repeats', 'Berulang');
  String get nextDateLabel => _t('Next date', 'Tarikh seterusnya');
  String get pastDatesRecorded => _t('Past dates up to today will be recorded straight away.', 'Tarikh lalu sehingga hari ini akan direkod serta-merta.');
  String get deleteRecurring => _t('Delete recurring transaction', 'Padam transaksi berulang');

  // ---- categories_screen.dart ----
  String categoryAdded(String name) => _t('"$name" added.', '"$name" ditambah.');
  String deleteNamedQ(String name) => _t('Delete "$name"?', 'Padam "$name"?');
  String get deleteCategoryMessage => _t('A category can only be deleted if no transaction or recurring record uses it. Any budget for this category will also be removed.', 'Kategori hanya boleh dipadam jika tiada transaksi atau rekod berulang yang menggunakannya. Sebarang bajet untuk kategori ini juga akan dibuang.');
  String categoryDeleted(String name) => _t('"$name" deleted.', '"$name" dipadam.');
  String categoryStillUsed(String name) => _t('"$name" is still used by some transactions or recurring records. Change their category first, then try again.', '"$name" masih digunakan oleh beberapa transaksi atau rekod berulang. Tukar kategorinya dahulu, kemudian cuba lagi.');
  String get noneYetSystemAvailable => _t('None yet. System categories are always available.', 'Belum ada. Kategori sistem sentiasa tersedia.');
  String get expenseCategories => _t('Expense categories', 'Kategori perbelanjaan');
  String get incomeCategories => _t('Income categories', 'Kategori pendapatan');
  String get onlyYourCategories => _t('Only categories you created are listed here. The built-in student categories cannot be deleted.', 'Hanya kategori yang anda cipta disenaraikan di sini. Kategori pelajar terbina dalam tidak boleh dipadam.');

  // ---- category_form_sheet.dart ----
  String get categoryExists => _t('A category with this name already exists.', 'Kategori dengan nama ini sudah wujud.');
  String get newExpenseCategory => _t('New expense category', 'Kategori perbelanjaan baharu');
  String get newIncomeCategory => _t('New income category', 'Kategori pendapatan baharu');
  String get categoryName => _t('Category name', 'Nama kategori');
  String get expenseCategoryExample => _t('e.g. Gym, Club fees', 'cth. Gim, Yuran kelab');
  String get incomeCategoryExample => _t('e.g. Tutoring', 'cth. Tuisyen');
  String get icon => _t('Icon', 'Ikon');
  String get essentialSpending => _t('Essential spending', 'Perbelanjaan penting');
  String get essentialSpendingSub => _t('Needs such as food or transport. Used by Survival Mode tips.', 'Keperluan seperti makanan atau pengangkutan. Digunakan oleh tip Mod Survival.');
  String get createCategory => _t('Create category', 'Cipta kategori');

  // ---- insights_detail_screen.dart ----
  String get notEnoughLastMonth => _t('Not enough records last month to compare yet.', 'Belum cukup rekod bulan lepas untuk dibandingkan.');
  String get sameAsLastMonth => _t('You are spending the same as this time last month.', 'Anda berbelanja sama seperti waktu ini bulan lepas.');
  String comparedToLastMonth(int percent, bool more, String amount) => _t('You have spent $percent% ${more ? 'more' : 'less'} than by this day last month ($amount).', 'Anda telah berbelanja $percent% ${more ? 'lebih' : 'kurang'} berbanding hari yang sama bulan lepas ($amount).');
  String recordAtLeast(int min, int sofar) => _t('Record at least $min expenses this month to unlock all insights ($sofar so far). Numbers below use what you have recorded.', 'Rekod sekurang-kurangnya $min perbelanjaan bulan ini untuk membuka semua analisis ($sofar setakat ini). Angka di bawah menggunakan apa yang telah anda rekod.');
  String highestGroup(String group, int percent, String amount) => _t('Highest: $group ($percent%, $amount)', 'Tertinggi: $group ($percent%, $amount)');
  String get needsVsWantsThisMonth => _t('Needs vs wants this month', 'Keperluan vs kehendak bulan ini');
  String get noExpensesThisMonthYet => _t('No expenses this month yet.', 'Belum ada perbelanjaan bulan ini.');
  String get needs => _t('Needs', 'Keperluan');
  String get wants => _t('Wants', 'Kehendak');
  String get budgetPerformance => _t('Budget performance', 'Prestasi bajet');
  String get setBudgetsToSee => _t('Set budgets in the Budget tab to see how you are doing.', 'Tetapkan bajet di tab Bajet untuk melihat prestasi anda.');
  String withinLimit(int within, int total) => _t('$within of $total ${total == 1 ? 'budget is' : 'budgets are'} within the limit', '$within daripada $total bajet dalam had');
  String overTheLimit(int n) => _t('$n over the limit. Check the Budget tab for details.', '$n melebihi had. Semak tab Bajet untuk butiran.');
  String get semesterSpendingTrend => _t('Semester spending trend', 'Trend belanja semester');
  String get createPlanForTrend => _t('Create a semester plan on Home to see your spending month by month.', 'Cipta pelan semester untuk melihat perbelanjaan anda bulan demi bulan.');
  String get semesterNotStarted => _t('The semester has not started yet.', 'Semester belum bermula.');
  String get byStudentCategory => _t('By student category', 'Ikut kategori pelajar');
  String get spendingInsights => _t('Spending Insights', 'Analisis Perbelanjaan');

  // ---- privacy_security_screen.dart ----
  String get currentPasswordIncorrect => _t('Your current password is incorrect.', 'Kata laluan semasa anda salah.');
  String get yourData => _t('Your data', 'Data anda');
  String get whatStoredTitle => _t('What SemSaver stores', 'Apa yang SemSaver simpan');
  String get whatStoredText => _t('Your account email, your student profile (name, university, programme, year, semester), your profile photo if you add one, your money records (transactions, allowances, semester plan, budgets, savings, recurring and shared expenses), notifications and quiz results.', 'E-mel akaun, profil pelajar anda (nama, universiti, program, tahun, semester), gambar profil jika anda menambahnya, rekod kewangan anda (transaksi, elaun, pelan semester, bajet, simpanan, perbelanjaan berulang dan dikongsi), notifikasi dan keputusan kuiz.');
  String get yourPasswordTitle => _t('Your password', 'Kata laluan anda');
  String get yourPasswordText => _t('Handled by Supabase Authentication and stored only as a secure hash. SemSaver never stores or sees your password in plain text.', 'Diuruskan oleh Supabase Authentication dan disimpan hanya sebagai hash yang selamat. SemSaver tidak pernah menyimpan atau melihat kata laluan anda dalam teks biasa.');
  String get whoCanSeeTitle => _t('Who can see it', 'Siapa boleh melihatnya');
  String get whoCanSeeText => _t('Only you. Every table is protected by Row Level Security, so other students cannot read or change your records. The project developer can access the database for maintenance and testing.', 'Hanya anda. Setiap jadual dilindungi oleh Row Level Security, jadi pelajar lain tidak boleh membaca atau mengubah rekod anda. Pembangun projek boleh mengakses pangkalan data untuk penyelenggaraan dan pengujian.');
  String get onThisPhoneTitle => _t('On this phone', 'Pada telefon ini');
  String get onThisPhoneText => _t('Your login session, your language and the reminders you turned on. Your login session and reminders are removed when you log out.', 'Sesi log masuk, bahasa pilihan dan peringatan yang anda hidupkan. Sesi log masuk dan peringatan dibuang apabila anda log keluar.');
  String get howUsedTitle => _t('How it is used', 'Bagaimana ia digunakan');
  String get howUsedText => _t('Only to run SemSaver\'s features. Your data is not sold or shared with advertisers. SemSaver is a university final year project.', 'Hanya untuk menjalankan ciri SemSaver. Data anda tidak dijual atau dikongsi dengan pengiklan. SemSaver ialah projek tahun akhir universiti.');
  String get yourChoicesTitle => _t('Your choices', 'Pilihan anda');
  String get yourChoicesText => _t('Reset all your data from the Profile page (account kept), or delete your account below (everything removed).', 'Set semula semua data anda dari halaman Profil (akaun dikekalkan), atau padam akaun anda di bawah (semuanya dibuang).');
  String get changePasswordSub => _t('Change the password you use to log in.', 'Tukar kata laluan yang anda gunakan untuk log masuk.');
  String get changePassword => _t('Change password', 'Tukar kata laluan');
  String get deleteAccount => _t('Delete account', 'Padam akaun');
  String get deleteAccountInfo => _t('Permanently deletes your account, your student profile and all your records. This cannot be undone.', 'Memadam akaun, profil pelajar dan semua rekod anda secara kekal. Tindakan ini tidak boleh dibatalkan.');
  String get deleteMyAccount => _t('Delete my account', 'Padam akaun saya');
  String get passwordChanged => _t('Password changed.', 'Kata laluan ditukar.');
  String get currentPassword => _t('Current password', 'Kata laluan semasa');
  String get newPassword => _t('New password', 'Kata laluan baharu');
  String get confirmNewPassword => _t('Confirm new password', 'Sahkan kata laluan baharu');
  String get saveNewPassword => _t('Save new password', 'Simpan kata laluan baharu');
  String get deleteYourAccountQ => _t('Delete your account?', 'Padam akaun anda?');
  String get deleteAccountWarning => _t('Your account, student profile and all your records will be permanently deleted. You will need to register again to use SemSaver.', 'Akaun, profil pelajar dan semua rekod anda akan dipadam secara kekal. Anda perlu mendaftar semula untuk menggunakan SemSaver.');

  // ---- learn_screen.dart ----
  String get financialLiteracy => _t('Financial Literacy', 'Literasi Kewangan');
  String topicsDoneSlash(int done, int total) => _t('$done / $total topics completed', '$done / $total topik selesai');
  String get topicsCompletedShort => _t('topics completed', 'topik selesai');
  String learnIntro(int pass) => _t('Read a short article, then answer the quiz. Score $pass% to complete the topic. Articles are in Bahasa Melayu.', 'Baca artikel pendek, kemudian jawab kuiz. Lulus $pass% untuk melengkapkan topik.');
  String completedBest(int best, int total) => _t('Completed · best $best/$total', 'Selesai · terbaik $best/$total');
  String bestTryAgain(int best, int total) => _t('Best $best/$total · try again', 'Terbaik $best/$total · cuba lagi');
  String minReadQuestions(int minutes, int questions) => _t('$minutes min read · $questions questions', '$minutes min bacaan · $questions soalan');

  // ---- article_screen.dart ----
  String get topicNotFound => _t('Topic not found.', 'Topik tidak dijumpai.');
  String minRead(int minutes) => _t('$minutes min read', '$minutes min bacaan');
  String completedBestScore(int best, int total) => _t('Completed. Your best score: $best/$total.', 'Selesai. Markah terbaik anda: $best/$total.');
  String bestScoreTryAgain(int best, int total) => _t('Your best score: $best/$total. Try again to complete this topic.', 'Markah terbaik anda: $best/$total. Cuba lagi untuk melengkapkan topik ini.');
  String takeQuiz(int n) => _t('Take the quiz ($n questions)', 'Jawab kuiz ($n soalan)');
  String get retakeQuiz => _t('Retake the quiz', 'Jawab semula kuiz');
  String get keyPoints => _t('Key points', 'Isi penting');
  String get generalTip => _t('General practical tip from SemSaver.', 'Tip praktikal umum daripada SemSaver.');
  String get sourcesTapToCopy => _t('Sources (tap to copy the link)', 'Sumber (tekan untuk salin pautan)');
  String linkCopied(String url) => _t('Link copied: $url', 'Pautan disalin: $url');
  String get infoCheckedOn => _t('Information checked on 1 December 2026. Rules can change, please refer to the official sources.', 'Maklumat disemak pada 1 Disember 2026. Peraturan boleh berubah, sila rujuk sumber rasmi.');

  // ---- quiz_screen.dart ----
  String get quiz => _t('Quiz', 'Kuiz');
  String questionOf(int n, int total) => _t('Question $n of $total', 'Soalan $n daripada $total');
  String get correct => _t('Correct!', 'Betul!');
  String get notQuite => _t('Not quite.', 'Kurang tepat.');
  String get checkAnswer => _t('Check answer', 'Semak jawapan');
  String get nextQuestion => _t('Next question', 'Soalan seterusnya');
  String get seeMyScore => _t('See my score', 'Lihat markah saya');
  String topicComplete(String topic) => _t('Well done! The topic "$topic" is complete.', 'Tahniah! Topik "$topic" telah lengkap.');
  String almostNeed(int n) => _t('Almost! You need at least $n correct answers. Read the article again and try again.', 'Hampir! Anda perlukan sekurang-kurangnya $n jawapan betul. Baca semula artikel dan cuba lagi.');
  String get savingScore => _t('Saving your score…', 'Menyimpan markah anda…');
  String get trySavingAgain => _t('Try saving again', 'Cuba simpan semula');
  String get scoreSaved => _t('Score saved.', 'Markah disimpan.');
  String get backToArticle => _t('Back to article', 'Kembali ke artikel');

  // ---- forgot_password_screen.dart ----
  String get resetCodeSent => _t('If this email is registered, a reset code has been sent.', 'Jika e-mel ini berdaftar, kod set semula telah dihantar.');
  String get passwordUpdated => _t(
      'Password updated. Log in with your new password.', 'Kata laluan dikemas kini. Log masuk dengan kata laluan baharu anda.');
  String get resetPassword => _t('Reset password', 'Set semula kata laluan');
  String enterCodeSentTo(String email) => _t('Enter the code sent to $email and choose a new password.', 'Masukkan kod yang dihantar ke $email dan pilih kata laluan baharu.');
  String get enterRegisteredEmail => _t('Enter the email you registered with. We will send you a code to reset your password.', 'Masukkan e-mel yang anda daftarkan. Kami akan menghantar kod untuk set semula kata laluan anda.');
  String get sendResetCode => _t('Send reset code', 'Hantar kod set semula');
  String get resetCode => _t('Reset code', 'Kod set semula');
  String get codeFromEmail => _t('Code from your email', 'Kod daripada e-mel anda');
  String get typeNewPasswordAgain => _t('Type the new password again', 'Taip kata laluan baharu sekali lagi');
  String get resendCode => _t('Resend code', 'Hantar semula kod');

  // ---- cat avatars (24/12/2026) ----
  String get chooseAvatar => _t('Choose your avatar', 'Pilih avatar anda');
  String get chooseAvatarSub => _t('Use your own photo, a cat or your initials.', 'Guna gambar sendiri, kucing atau huruf nama anda.');
  String get useOwnPhoto => _t('Use my own photo', 'Guna gambar sendiri');
  String get changePhoto => _t('Choose another photo', 'Pilih gambar lain');
  String get savingPhoto => _t('Saving photo…', 'Menyimpan gambar…');
  String get removePhoto => _t('Remove photo', 'Buang gambar');
  String get photoPrivate => _t('Other students cannot see your photo.', 'Pelajar lain tidak boleh melihat gambar anda.');
  String get useInitials => _t('Use my initials', 'Guna huruf nama saya');
  String get avatarSaved => _t('Avatar updated.', 'Avatar dikemas kini.');
  String get changeAvatar => _t('Change avatar', 'Tukar avatar');
  String get catCalico => _t('Calico', 'Calico');
  String get catSiamese => _t('Siamese', 'Siam');
  String get catTabby => _t('Tabby', 'Tabby');
  String get catOyen => _t('Ginger (Oyen)', 'Oyen');
  String get catBritishShorthair => _t('British Shorthair', 'British Shorthair');
  String get catMaineCoon => _t('Maine Coon', 'Maine Coon');
}
