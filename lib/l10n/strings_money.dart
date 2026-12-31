part of 'app_strings.dart';

/// Transactions, quick add and the transaction form.
mixin _MoneyStrings on _StringsBase {

  // ---- Shared words ----
  String get income => _t('Income', 'Pendapatan');
  String get expense => _t('Expense', 'Perbelanjaan');
  String get expenses => _t('Expenses', 'Perbelanjaan');
  String get today => _t('Today', 'Hari ini');
  String get yesterday => _t('Yesterday', 'Semalam');
  String get undo => _t('Undo', 'Batal semula');
  String get save => _t('Save', 'Simpan');
  String get delete => _t('Delete', 'Padam');
  String get category => _t('Category', 'Kategori');
  String get date => _t('Date', 'Tarikh');
  String get note => _t('Note', 'Nota');
  String get description => _t('Description', 'Keterangan');
  String get otherCategory => _t('Other', 'Lain-lain');
  String get overallMonthlyBudget => _t('Overall monthly budget', 'Bajet bulanan keseluruhan');
  String get categoryWord => _t('Category', 'Kategori');

  // ---- history_screen.dart ----
  String get filterAll => _t('All', 'Semua');
  String foundMonthlyExpenses(int n) => _t(
      n == 1
          ? 'We found 1 expense that looks monthly. Make it recurring?'
          : 'We found $n expenses that look monthly. Make them recurring?',
      'Kami jumpa $n perbelanjaan yang nampak bulanan. Jadikan berulang?');
  String get searchTransactionsHint => _t('Search description, category or note', 'Cari keterangan, kategori atau nota');
  String get clearSearch => _t('Clear search', 'Kosongkan carian');
  String get filterByCategory => _t('Filter by category', 'Tapis ikut kategori');
  String get allCategories => _t('All categories', 'Semua kategori');
  String noTransactionsIn(String month) => _t('No transactions in $month', 'Tiada transaksi pada $month');
  String get tapPlusToRecord => _t('Tap + to record your income or spending.', 'Tekan + untuk merekod pendapatan atau perbelanjaan.');
  String get noTransactionsMatch => _t('No transactions match your filters.', 'Tiada transaksi yang sepadan dengan tapisan anda.');

  // ---- quick_add_sheet.dart ----
  String recordedShortcut(String title, String amount) => _t('$title · $amount recorded.', '$title · $amount direkodkan.');
  String get enterAmountFirst => _t('Enter an amount first.', 'Masukkan jumlah dahulu.');
  String get amountTooLarge => _t('Amount is too large.', 'Jumlah terlalu besar.');
  String get tapACategory => _t('Tap a category.', 'Pilih satu kategori.');
  String quickSaved(bool expense, String amount, String category) => _t('${expense ? 'Expense' : 'Income'} $amount · $category saved.', '${expense ? 'Perbelanjaan' : 'Pendapatan'} $amount · $category disimpan.');
  String get fullForm => _t('Full form', 'Borang penuh');
  String get fewer => _t('Fewer', 'Kurang');
  String get more => _t('More…', 'Lagi…');
  String get categorySuggested => _t('Category suggested from your description. Tap another to change.', 'Kategori dicadangkan daripada keterangan anda. Tekan yang lain untuk tukar.');
  String get descriptionExample => _t('e.g. Grab to campus', 'cth. Grab ke kampus');
  String get addDescriptionSuggests => _t('Add description (suggests a category)', 'Tambah keterangan (cadang kategori)');
  String get otherDate => _t('Other date', 'Tarikh lain');

  // ---- transaction_form_screen.dart ----
  String get chooseCategory => _t('Please choose a category.', 'Sila pilih kategori.');
  String get transactionUpdated => _t('Transaction updated.', 'Transaksi dikemas kini.');
  String transactionSaved(bool expense, String amount) => _t('${expense ? 'Expense' : 'Income'} of $amount saved.', '${expense ? 'Perbelanjaan' : 'Pendapatan'} $amount disimpan.');
  String savedRecurring(String frequency) => _t('Saved. It will be recorded $frequency automatically.', 'Disimpan. Ia akan direkod $frequency secara automatik.');
  String get deleteTransactionQ => _t('Delete transaction?', 'Padam transaksi?');
  String get cannotBeUndone => _t('This cannot be undone.', 'Tindakan ini tidak boleh dibatalkan.');
  String get transactionDeleted => _t('Transaction deleted.', 'Transaksi dipadam.');
  String get editTransaction => _t('Edit transaction', 'Edit transaksi');
  String get linkedToAllowanceInfo => _t('This income is linked to your current allowance. Changing it here does not change the allowance; edit the allowance from Profile → Allowance instead.', 'Pendapatan ini dipautkan kepada elaun semasa anda. Mengubahnya di sini tidak mengubah elaun; edit elaun di Profil → Elaun.');
  String get fromRecurringInfo => _t('This record was created by a recurring transaction. Changes here apply to this record only.', 'Rekod ini dicipta oleh transaksi berulang. Perubahan di sini hanya untuk rekod ini.');
  String get noCategoriesFound => _t('No categories found. Make sure the database migration has been run.', 'Tiada kategori dijumpai. Pastikan migration pangkalan data telah dijalankan.');
  String get descriptionExampleSuggests => _t('e.g. Grab to campus (suggests a category)', 'cth. Grab ke kampus (cadang kategori)');
  String get firstDate => _t('First date', 'Tarikh pertama');
  String get repeat => _t('Repeat', 'Ulang');
  String get once => _t('Once', 'Sekali');
  String get everyWeek => _t('Every week', 'Setiap minggu');
  String get everyMonth => _t('Every month', 'Setiap bulan');
  String get recurringAutoInfo => _t('SemSaver records it automatically on each date. Manage it under Profile → Recurring transactions.', 'SemSaver merekodnya secara automatik pada setiap tarikh. Urus di Profil → Transaksi berulang.');
  String get addNoteOptional => _t('Add a note (optional)', 'Tambah nota (pilihan)');
  String get saveChanges => _t('Save changes', 'Simpan perubahan');
  String get saveTransaction => _t('Save transaction', 'Simpan transaksi');
  String get deleteTransaction => _t('Delete transaction', 'Padam transaksi');
  String get howMuchSpend => _t('How much did you spend?', 'Berapa yang anda belanjakan?');
  String get howMuchReceive => _t('How much did you receive?', 'Berapa yang anda terima?');
  String get newWord => _t('New', 'Baharu');
}
