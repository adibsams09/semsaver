import 'app_strings.dart';

/// Names of SemSaver's built-in categories in English and Bahasa Melayu.
///
/// The database keeps one name per built-in category (English, from
/// migrations 0001/0003). The app shows the name in the chosen language
/// by the category key. Categories the student made stay as typed.
class CategoryNames {
  CategoryNames._();

  /// key → [English, Bahasa Melayu]
  static const Map<String, List<String>> _names = {
    // Income
    'ptptn': ['PTPTN', 'PTPTN'],
    'scholarship': ['Scholarship', 'Biasiswa'],
    'family_allowance': ['Family Allowance', 'Elaun Keluarga'],
    'part_time_job': ['Part-Time Job', 'Kerja Sambilan'],
    'internship_allowance': ['Internship Allowance', 'Elaun Latihan Industri'],
    'financial_aid': ['Financial Aid', 'Bantuan Kewangan'],
    'personal_savings': ['Personal Savings', 'Simpanan Peribadi'],
    'other_income': ['Other Income', 'Pendapatan Lain'],
    // Expense
    'campus_food': ['Campus Food and Drinks', 'Makanan dan Minuman Kampus'],
    'tuition_fees': ['Tuition Fees', 'Yuran Pengajian'],
    'hostel_fees': ['College or Hostel Fees', 'Yuran Kolej atau Asrama'],
    'house_rental': ['House Rental', 'Sewa Rumah'],
    'books_stationery': ['Books and Stationery', 'Buku dan Alat Tulis'],
    'assignment_printing': ['Assignment Printing', 'Cetakan Tugasan'],
    'academic_equipment': ['Academic Equipment', 'Peralatan Akademik'],
    'transportation': ['Transportation', 'Pengangkutan'],
    'travel_home': ['Travelling Back Home', 'Pulang ke Kampung'],
    'internet_data': ['Internet and Mobile Data', 'Internet dan Data Mudah Alih'],
    'groceries': ['Groceries', 'Barang Dapur'],
    'entertainment': ['Entertainment', 'Hiburan'],
    'personal_care': ['Personal Care', 'Penjagaan Diri'],
    'healthcare': ['Healthcare', 'Kesihatan'],
    'emergency': ['Emergency Expenses', 'Perbelanjaan Kecemasan'],
    'other_expense': ['Other Expenses', 'Perbelanjaan Lain'],
    'utilities': ['Utilities (Electricity & Water)', 'Utiliti (Elektrik & Air)'],
  };

  /// The category name to show. Built-in categories follow the language;
  /// in English the database name is kept as it is.
  static String label(String? key, String dbName) {
    final names = _names[key];
    if (names == null) return dbName;
    return S.current.bm ? names[1] : dbName;
  }

  /// A transaction title that is just a built-in category name (Quick Add
  /// saves the category name when no description is typed) follows the
  /// language too. Any other title stays as the student wrote it.
  static String title(String? key, String title) {
    final names = _names[key];
    if (names == null) return title;
    final t = title.trim().toLowerCase();
    if (t == names[0].toLowerCase() || t == names[1].toLowerCase()) {
      return S.current.bm ? names[1] : names[0];
    }
    return title;
  }

  static bool isBuiltIn(String? key) => _names.containsKey(key);
}
