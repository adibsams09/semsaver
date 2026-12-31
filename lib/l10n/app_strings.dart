import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/widgets.dart';

import '../utils/date_utils.dart';

part 'strings_common.dart';
part 'strings_auth.dart';
part 'strings_home.dart';
part 'strings_money.dart';
part 'strings_budget.dart';
part 'strings_profile.dart';
part 'strings_allowance.dart';
part 'strings_semester.dart';
part 'strings_system.dart';

/// SemSaver's own dictionary (English + Bahasa Melayu).
///
/// Every text has its English and Malay version side by side, for example
///   String get cancel => _t('Cancel', 'Batal');
/// To fix a Malay wording, change only the second text.
///
/// Use in widgets:      context.s.cancel
/// Use outside widgets: S.current.cancel
///
/// The texts are grouped by screen in the strings_*.dart files.
abstract class _StringsBase {
  const _StringsBase();

  /// true = Bahasa Melayu, false = English.
  bool get bm;

  String _t(String en, String ms) => bm ? ms : en;
}

class S extends _StringsBase with _CommonStrings, _AuthStrings, _HomeStrings, _MoneyStrings, _BudgetStrings, _ProfileStrings, _AllowanceStrings, _SemesterStrings, _SystemStrings {
  @override
  final bool bm;
  const S._(this.bm);

  static const en = S._(false);
  static const ms = S._(true);

  /// The language in use, for code that has no BuildContext.
  /// Kept up to date by LanguageProvider.
  static S current = en;

  /// The dictionary for [context]. Falls back to [current] when the widget
  /// is shown without SemSaver's localizations (e.g. in small tests).
  static S of(BuildContext context) => Localizations.of<S>(context, S) ?? current;

  static const LocalizationsDelegate<S> delegate = _SDelegate();
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en' || locale.languageCode == 'ms';

  @override
  Future<S> load(Locale locale) {
    final s = locale.languageCode == 'ms' ? S.ms : S.en;
    S.current = s;
    AppDates.malay = s.bm;
    return SynchronousFuture<S>(s);
  }

  @override
  bool shouldReload(_SDelegate old) => false;
}

/// Short form for widgets: `context.s.cancel`.
extension AppStringsContext on BuildContext {
  S get s => S.of(this);
}
