import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mybudget_flutter/l10n/app_language.dart';
import 'package:mybudget_flutter/l10n/app_strings.dart';
import 'package:mybudget_flutter/models/allowance_period.dart';
import 'package:mybudget_flutter/models/semester_plan.dart';
import 'package:mybudget_flutter/models/student_profile.dart';
import 'package:mybudget_flutter/models/transaction_record.dart';
import 'package:mybudget_flutter/providers/dashboard_provider.dart';
import 'package:mybudget_flutter/providers/profile_provider.dart';
import 'package:mybudget_flutter/screens/home_screen.dart';
import 'package:mybudget_flutter/theme/app_colors.dart';
import 'package:mybudget_flutter/theme/app_theme.dart';
import 'package:mybudget_flutter/utils/date_utils.dart';
import 'package:mybudget_flutter/utils/finance_calculator.dart';
import 'package:mybudget_flutter/utils/money.dart';
import 'package:mybudget_flutter/widgets/dashboard/semester_ring_hero.dart';
import 'package:mybudget_flutter/widgets/design_a.dart';
import 'package:mybudget_flutter/widgets/form_fields.dart';
import 'package:mybudget_flutter/widgets/semsaver_logo.dart';
import 'package:provider/provider.dart';

// Phase C1 (25/12/2026): darker colours, buttons, new logo and Home with the
// double ring. Sample data only; no Supabase. Overflow fails the tests.

class FakeDashboard extends ChangeNotifier implements DashboardProvider {
  FakeDashboard(this.data);
  @override
  final DashboardData? data;
  @override
  String? get error => null;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeProfile extends ChangeNotifier implements ProfileProvider {
  @override
  Uint8List? get photo => null;
  @override
  StudentProfile? get profile => const StudentProfile(
        id: 'u1',
        fullName: 'Nur Aisyah binti Abdul Rahman',
        email: 'aisyah@example.com',
        university: 'Universiti Pendidikan Sultan Idris (UPSI)',
        programme: 'Kejuruteraan Perisian',
        yearOfStudy: 3,
        currentSemester: 6,
        mainFinancialSource: 'ptptn',
      );
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

DateTime _day(int offset) {
  final t = AppDates.today();
  return DateTime(t.year, t.month, t.day + offset);
}

/// Semester with RM2,500.00 to spend, 121 days long, [spent] sen used.
DashboardData homeData({int spent = 30000, int startOffset = -40, bool empty = false}) {
  if (empty) return _data(null, null, null, const []);
  final plan = SemesterPlan(
    id: 'p1',
    name: 'Sem 6',
    startDate: _day(startOffset),
    endDate: _day(startOffset + 120),
    ptptnScholarshipCents: 400000,
    tuitionCents: 90000,
    accommodationCents: 60000,
  );
  TransactionRecord tx(String id, String title, String cat, String icon, int cents, int day, {String type = 'expense'}) =>
      TransactionRecord(
        id: id,
        type: type,
        categoryId: id,
        amountCents: cents,
        title: title,
        note: null,
        date: _day(day),
        categoryName: cat,
        categoryKey: 'shopping',
        categoryIcon: icon,
        isEssential: false,
      );
  final list = [tx('t1', 'Cetak laporan FYP', 'Printing', 'print', spent, -1)];
  final s = calculateSemester(plan: plan, transactions: list, today: AppDates.today());
  final survival = assessSurvival(
    remainingCents: s.remainingCents,
    dailyLimitCents: s.dailyLimitCents,
    plannedDailyCents: s.plannedDailyCents,
    daysRemaining: s.daysRemaining,
  );
  return _data(plan, s, survival, [
    tx('r1', 'Nasi campur', 'Food', 'restaurant', 750, 0),
    tx('r2', 'Gaji sambilan', 'Part-time job', 'work', 12000, -1, type: 'income'),
    ...list,
  ]);
}

DashboardData _data(SemesterPlan? plan, SemesterSummary? s, SurvivalAssessment? survival, List<TransactionRecord> recent) {
  final allowance = plan == null
      ? null
      : AllowancePeriod(source: 'ptptn', amountCents: 90000, receivedDate: _day(-14), nextAllowanceDate: _day(16));
  return DashboardData(
    allowance: allowance,
    allowanceSummary:
        allowance == null ? null : calculateAllowance(period: allowance, transactions: const [], today: AppDates.today()),
    semesterPlan: plan,
    semesterSummary: s,
    survival: survival,
    survivalSource: survival == null ? null : SurvivalSource.semester,
    cutBackSuggestion: null,
    thisMonth: const PeriodTotals(0, 0, 0),
    spendingGroups: const [],
    insight: null,
    goals: const [],
    recent: recent,
    budgetStatuses: const [],
    notifications: const [],
    recurring: const [],
    recurringSuggestions: const [],
    periodTransactions: const [],
    shortcuts: const [],
    quizResults: const [],
  );
}

Future<void> pumpHome(
  WidgetTester tester,
  DashboardData? data, {
  AppLanguage language = AppLanguage.en,
  double textScale = 1,
  Size size = const Size(360, 780),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  addTearDown(() => LanguageProvider(AppLanguage.en)); // back to English for other tests
  await tester.pumpWidget(MultiProvider(
    key: UniqueKey(),
    providers: [
      ChangeNotifierProvider(lazy: false, create: (_) => LanguageProvider(language)),
      ChangeNotifierProvider<ProfileProvider>(create: (_) => FakeProfile()),
      ChangeNotifierProvider<DashboardProvider>.value(value: FakeDashboard(data)),
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      locale: Locale(language.code),
      supportedLocales: const [Locale('en'), Locale('ms')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: HomeScreen(onGoToTab: (_) {}),
    ),
  ));
  await tester.pumpAndSettle();
}

/// The real fonts, so text widths match the phone.
Future<void> loadAppFonts() async {
  for (final (family, files) in [
    (AppFonts.body, ['DMSans-Regular', 'DMSans-Medium', 'DMSans-Bold']),
    (AppFonts.display, ['Syne-SemiBold', 'Syne-Bold']),
  ]) {
    final loader = FontLoader(family);
    for (final f in files) {
      loader.addFont(Future.value(ByteData.sublistView(File('assets/fonts/$f.ttf').readAsBytesSync())));
    }
    await loader.load();
  }
}

/// WCAG contrast ratio of two solid colours.
double contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return x > y ? (x + 0.05) / (y + 0.05) : (y + 0.05) / (x + 0.05);
}

void main() {
  setUpAll(loadAppFonts);

  final states = <String, DashboardData Function()>{
    'normal': () => homeData(),
    'warning': () => homeData(spent: 170000),
    'overspent': () => homeData(spent: 300000),
    'not started': () => homeData(startOffset: 5),
    'new user': () => homeData(empty: true),
  };

  for (final entry in states.entries) {
    for (final language in AppLanguage.values) {
      testWidgets('Home (${entry.key}) fits a small phone with large text (${language.code})', (tester) async {
        // Tall view so the whole page is laid out, not only the first part.
        await pumpHome(tester, entry.value(), language: language, textScale: 1.3, size: const Size(320, 3000));
        expect(tester.takeException(), isNull);
      });
    }
  }

  DoubleRing ring(WidgetTester tester) => tester.widget<DoubleRing>(find.byType(DoubleRing));

  testWidgets('rings show money left and time left', (tester) async {
    await pumpHome(tester, homeData());
    expect(ring(tester).outer, closeTo(220000 / 250000, 0.001));
    expect(ring(tester).inner, closeTo(1 - homeData().semesterSummary!.elapsedFraction, 0.001));
    expect(ring(tester).outerColor, AppColors.gold);
    expect(find.text(Money.format(220000)), findsOneWidget);
    expect(find.text('Money left 88%'), findsOneWidget);
  });

  testWidgets('ring turns orange with a warning, and full red when overspent', (tester) async {
    await pumpHome(tester, homeData(spent: 170000));
    expect(ring(tester).outerColor, AppColors.orange);
    expect(find.text('View details'), findsOneWidget);

    await pumpHome(tester, homeData(spent: 300000));
    expect(ring(tester).outer, 1);
    expect(ring(tester).outerColor, AppColors.red);
    expect(find.text('Overspent'), findsOneWidget);
    expect(find.text(Money.format(50000)), findsOneWidget);
  });

  testWidgets('before the semester starts all the time is left', (tester) async {
    final data = homeData(startOffset: 5);
    expect(SemesterRingHero.timeLeftFraction(data.semesterSummary!), 1);
    await pumpHome(tester, data);
    expect(find.text('Planned spending'), findsOneWidget);
  });

  testWidgets('new user sees the logo and the Start button', (tester) async {
    await pumpHome(tester, homeData(empty: true), language: AppLanguage.ms);
    expect(find.byType(SemSaverLogo), findsOneWidget);
    expect(find.text('Mula'), findsOneWidget);
    expect(find.byType(SemesterRingHero), findsNothing);
    expect(find.text('Cipta pelan semester'), findsNothing); // the setup covers it
  });

  testWidgets('amount sits at the right edge of the spending panel', (tester) async {
    await pumpHome(tester, homeData());
    final daily = Money.format(homeData().semesterSummary!.dailyLimitCents);
    expect(tester.getTopRight(find.text(daily)).dx, closeTo(tester.getTopRight(find.byType(SegmentTrack)).dx, 1));
  });

  testWidgets('Add opens the three choices', (tester) async {
    await pumpHome(tester, homeData());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text(S.current.addExpense), findsOneWidget);
    expect(find.text(S.current.addIncome), findsOneWidget);
    expect(find.text(S.current.splitBill), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('main button: gold, grey when not allowed, dim gold while saving', (tester) async {
    Future<Color?> fill({VoidCallback? onPressed, bool loading = false}) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(body: PrimaryButton(label: 'Save', onPressed: onPressed, isLoading: loading)),
      ));
      final b = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      return b.style!.backgroundColor!.resolve(b.enabled ? {} : {WidgetState.disabled});
    }

    expect(await fill(onPressed: () {}), AppColors.gold);
    expect(await fill(), AppColors.disabledFill);
    expect(await fill(onPressed: () {}, loading: true), AppColors.goldBusy);
  });

  test('text colours are readable on the darker surfaces (WCAG AA, 4.5)', () {
    for (final (text, back) in [
      (AppColors.ink, AppColors.background),
      (AppColors.gray600, AppColors.surface),
      (AppColors.gray600, AppColors.cardGlow),
      (AppColors.gray500, AppColors.surface),
      (AppColors.disabledText, AppColors.disabledFill),
      (AppColors.onPrimary, AppColors.gold),
      (AppColors.gold, AppColors.surface),
      (AppColors.teal, AppColors.background),
      (AppColors.red, AppColors.surface),
      (AppColors.onAmberBg, AppColors.amberBg),
      (AppColors.onRedBg, AppColors.redBg),
      (AppColors.onRed, AppColors.red),
    ]) {
      expect(contrast(text, back), greaterThanOrEqualTo(4.5), reason: '$text on $back');
    }
  });
}
