part of 'app_strings.dart';

/// Shared words: navigation, buttons, dialogs, dates, language setting.
mixin _CommonStrings on _StringsBase {
  // ---- Bottom navigation ----
  String get navHome => _t('Home', 'Utama');
  String get navTransactions => _t('Transactions', 'Transaksi');
  String get navBudget => _t('Budget', 'Bajet');
  String get navReports => _t('Reports', 'Laporan');
  String get navProfile => _t('Profile', 'Profil');

  // ---- Credit under every screen (kept in English in both languages) ----
  String get poweredByMeta => _t('Powered by META', 'Powered by META');

  // ---- Buttons and small words ----
  String get cancel => _t('Cancel', 'Batal');
  String get notNow => _t('Not now', 'Bukan sekarang');
  String get back => _t('Back', 'Kembali');
  String get edit => _t('Edit', 'Edit');
  String get add => _t('Add', 'Tambah');
  String get seeAll => _t('See all', 'Lihat semua');
  String get tryAgain => _t('Try again', 'Cuba lagi');
  String get allow => _t('Allow', 'Benarkan');
  String get select => _t('Select', 'Pilih');
  String get requiredField => _t('Required', 'Wajib diisi');
  String get viewDetails => _t('View details', 'Lihat butiran');
  String get selectDate => _t('Select date', 'Pilih tarikh');
  String get optionalAmountHint => _t('0.00 (optional)', '0.00 (pilihan)');
  String get showPassword => _t('Show password', 'Tunjuk kata laluan');
  String get hidePassword => _t('Hide password', 'Sembunyi kata laluan');
  String get previousMonth => _t('Previous month', 'Bulan sebelumnya');
  String get nextMonth => _t('Next month', 'Bulan seterusnya');

  // ---- University field ----
  String get university => _t('University', 'Universiti');
  String get universityHint => _t('Search or type your university', 'Cari atau taip nama universiti anda');
  String get universityNotListed =>
      _t('Not listed? Just type the full name of your university.', 'Tiada dalam senarai? Taip nama penuh universiti anda.');

  // ---- Academic profile ----
  String yearN(int year) => _t('Year $year', 'Tahun $year');
  String semesterN(int semester) => _t('Semester $semester', 'Semester $semester');
  String yearSemesterShort(int year, int semester) => _t('Year $year · Sem $semester', 'Tahun $year · Sem $semester');

  // ---- Language setting ----
  String get language => _t('Language', 'Bahasa');
  String get languageSubtitle => _t('English or Bahasa Melayu', 'English atau Bahasa Melayu');
  String get chooseLanguage => _t('Choose language', 'Pilih bahasa');
  String get learnStaysMalay =>
      _t('Learn articles are written in Bahasa Melayu.', 'Artikel Learn ditulis dalam Bahasa Melayu.');

  // ---- Notification permission (first launch) ----
  String get turnOnRemindersTitle => _t('Turn on reminders?', 'Hidupkan peringatan?');
  String get turnOnRemindersMessage => _t(
        'SemSaver can notify you when you reach 80% of a budget, when your allowance runs low, '
            'and remind you each evening to record your spending.',
        'SemSaver boleh memberitahu anda apabila bajet mencecah 80%, apabila elaun hampir habis, '
            'dan mengingatkan anda setiap petang untuk merekod perbelanjaan.',
      );
  String get notificationsLaterHint => _t(
        'You can turn on notifications later in Profile → Notification settings.',
        'Anda boleh hidupkan notifikasi kemudian di Profil → Tetapan notifikasi.',
      );
}
