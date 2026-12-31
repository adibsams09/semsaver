import 'package:flutter/foundation.dart';

import '../constants/spending_groups.dart';
import '../l10n/app_strings.dart';
import '../models/allowance_period.dart';
import '../models/app_notification.dart';
import '../models/learn_topic.dart';
import '../models/monthly_budget.dart';
import '../models/notification_settings.dart';
import '../models/recurring_transaction.dart';
import '../models/savings_contribution.dart';
import '../models/savings_goal.dart';
import '../models/semester_plan.dart';
import '../models/shared_expense.dart';
import '../models/transaction_category.dart';
import '../models/transaction_record.dart';
import '../repositories/allowance_repository.dart';
import '../repositories/budget_repository.dart';
import '../repositories/category_repository.dart';
import '../repositories/notification_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/quiz_repository.dart';
import '../repositories/recurring_repository.dart';
import '../repositories/savings_repository.dart';
import '../repositories/semester_plan_repository.dart';
import '../repositories/shared_expense_repository.dart';
import '../repositories/transaction_repository.dart';
import '../utils/alert_rules.dart';
import '../utils/allowance_renewal.dart';
import '../utils/auto_budget.dart';
import '../utils/budget_calculator.dart';
import '../utils/date_utils.dart';
import '../utils/error_messages.dart';
import '../utils/finance_calculator.dart';
import '../utils/money.dart';
import '../utils/pattern_detector.dart';
import '../utils/quick_entry.dart';
import '../services/local_notification_service.dart';
import '../utils/recurring_scheduler.dart';
import '../utils/reminder_planner.dart';

/// Where the Survival Mode numbers come from.
enum SurvivalSource { allowance, semester }

/// Everything the Home dashboard (and the bell) shows, from real data.
class DashboardData {
  final AllowancePeriod? allowance;
  final AllowanceSummary? allowanceSummary;
  final SemesterPlan? semesterPlan;
  final SemesterSummary? semesterSummary;
  final SurvivalAssessment? survival;
  final SurvivalSource? survivalSource;
  final CategoryTotal? cutBackSuggestion;
  final PeriodTotals thisMonth;
  final List<GroupTotal> spendingGroups;
  final String? insight;
  final List<SavingsGoal> goals;
  final List<TransactionRecord> recent;

  // Phase 3
  final List<BudgetStatus> budgetStatuses; // this month
  final List<AppNotification> notifications;
  final List<RecurringTransaction> recurring;
  final List<RecurringSuggestion> recurringSuggestions;

  // Phase 4: transactions loaded for the dashboard (from the start of the
  // month before last, the allowance period or the semester, whichever is
  // earliest). Used by the Survival Mode and Insights detail screens.
  final List<TransactionRecord> periodTransactions;

  // Phase 4.5: one-tap buttons for expenses recorded often.
  final List<QuickShortcut> shortcuts;

  // Phase 5: saved quiz attempts, newest first.
  final List<QuizResult> quizResults;

  // Phase 5.1: automatic budgets.
  final bool autoBudgetEnabled;
  final AutoBudgetResult? autoBudget; // null = no allowance / current plan

  // Phase 5.2: savings by the end of the semester (null = no current plan).
  final SavingsProjection? savingsProjection;

  const DashboardData({
    required this.allowance,
    required this.allowanceSummary,
    required this.semesterPlan,
    required this.semesterSummary,
    required this.survival,
    required this.survivalSource,
    required this.cutBackSuggestion,
    required this.thisMonth,
    required this.spendingGroups,
    required this.insight,
    required this.goals,
    required this.recent,
    required this.budgetStatuses,
    required this.notifications,
    required this.recurring,
    required this.recurringSuggestions,
    required this.periodTransactions,
    required this.shortcuts,
    this.quizResults = const [],
    this.autoBudgetEnabled = false,
    this.autoBudget,
    this.savingsProjection,
  });

  /// True when nothing has been set up yet (shows the setup wizard card).
  bool get needsSetup => allowance == null && semesterPlan == null && budgetStatuses.isEmpty;

  List<SavingsGoal> get activeGoals => goals.where((g) => !g.isCompleted).toList();
  int get totalSavedCents => goals.fold(0, (sum, g) => sum + g.savedCents);
  int get unreadCount => notifications.where((n) => !n.isRead).length;
}

/// Loads dashboard data from Supabase and runs the calculations.
///
/// Every change made by a form goes through one of the methods below,
/// which then reloads everything. [dataVersion] increases after each
/// successful load so other tabs (Transactions, Budget) know to reload.
class DashboardProvider extends ChangeNotifier {
  DashboardProvider({
    TransactionRepository? transactions,
    CategoryRepository? categories,
    AllowanceRepository? allowances,
    SemesterPlanRepository? semesters,
    SavingsRepository? savings,
    BudgetRepository? budgets,
    NotificationRepository? notifications,
    RecurringRepository? recurring,
    SharedExpenseRepository? sharedExpenses,
    ProfileRepository? profiles,
    QuizRepository? quizzes,
    LocalNotificationService? localNotifications,
  })  : _transactions = transactions ?? TransactionRepository(),
        _categories = categories ?? CategoryRepository(),
        _allowances = allowances ?? AllowanceRepository(),
        _semesters = semesters ?? SemesterPlanRepository(),
        _savings = savings ?? SavingsRepository(),
        _budgets = budgets ?? BudgetRepository(),
        _notifications = notifications ?? NotificationRepository(),
        _recurring = recurring ?? RecurringRepository(),
        _sharedExpenses = sharedExpenses ?? SharedExpenseRepository(),
        _profiles = profiles ?? ProfileRepository(),
        _quizzes = quizzes ?? QuizRepository(),
        _local = localNotifications ?? LocalNotificationService.instance;

  final TransactionRepository _transactions;
  final CategoryRepository _categories;
  final AllowanceRepository _allowances;
  final SemesterPlanRepository _semesters;
  final SavingsRepository _savings;
  final BudgetRepository _budgets;
  final NotificationRepository _notifications;
  final RecurringRepository _recurring;
  final SharedExpenseRepository _sharedExpenses;
  final ProfileRepository _profiles;
  final QuizRepository _quizzes;
  final LocalNotificationService _local;

  NotificationSettings _settings = const NotificationSettings();
  NotificationSettings get notificationSettings => _settings;

  DashboardData? _data;
  List<TransactionCategory> _categoryList = const [];
  final Set<String> _dismissedSuggestions = {};
  bool _isLoading = false;
  String? _error;
  String? _loadedUserId;
  int _generation = 0;
  int _dataVersion = 0;

  DashboardData? get data => _data;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get dataVersion => _dataVersion;

  List<TransactionCategory> get categories => _categoryList;

  List<TransactionCategory> categoriesOfType(String type) =>
      _categoryList.where((c) => c.type == type).toList();

  /// Suggestions not dismissed during this session.
  List<RecurringSuggestion> get visibleSuggestions => (_data?.recurringSuggestions ?? const [])
      .where((s) => !_dismissedSuggestions.contains(s.key))
      .toList();

  /// Loads once per signed-in user.
  Future<void> loadFor(String userId) async {
    if (_loadedUserId == userId && (_data != null || _isLoading)) return;
    _loadedUserId = userId;
    await refresh();
  }

  /// Runs a background step; a failure is logged (visible in the
  /// `flutter run` terminal) instead of stopping the whole dashboard.
  Future<void> _tryStep(String label, Future<void> Function() step) async {
    try {
      await step();
    } catch (e) {
      debugPrint('[SemSaver] $label failed: $e');
    }
  }

  Future<void> refresh() async {
    final generation = ++_generation;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final today = AppDates.today();

      // 1. Record any recurring items that are due (safe to repeat),
      //    renew auto-renewing allowances, and carry budgets into a new month.
      //    Each step is optional: if one fails, Home still loads.
      await _tryStep('Recurring', () => _recordDueRecurring(today));
      await _tryStep('Allowance renewal', () => _renewAllowances(today));
      await _tryStep('Budget carry-over', () => _carryBudgetsIntoNewMonth(today));

      // 2. Load everything in parallel.
      final results = await Future.wait<Object?>([
        _categoryList.isEmpty ? _categories.fetchAll() : Future.value(_categoryList),
        _allowances.fetchCurrent(),
        _semesters.fetchActive(),
        _savings.fetchGoals(),
        _transactions.fetchRecent(limit: 5),
        _budgets.fetchForMonth(today),
        _recurring.fetchAll(),
        _profiles.fetchNotificationSettings(),
        _quizzes.fetchAll(),
        _profiles.fetchBudgetSettings(),
        _allowances.fetchHistory(limit: 24),
      ]);

      final categories = results[0] as List<TransactionCategory>;
      final allowance = results[1] as AllowancePeriod?;
      final plan = results[2] as SemesterPlan?;
      final goals = results[3] as List<SavingsGoal>;
      final recent = results[4] as List<TransactionRecord>;
      var budgets = results[5] as List<MonthlyBudget>;
      final recurring = results[6] as List<RecurringTransaction>;
      final settings = results[7] as NotificationSettings;
      final quizResults = results[8] as List<QuizResult>;
      final budgetSettings = results[9] as ({bool autoBudget, int? savingsTargetCents});
      final autoEnabled = budgetSettings.autoBudget;
      // Income records created by the Allowance Tracker are not "extra" income.
      final allowanceIncomeIds = <String>{
        for (final a in results[10] as List<AllowancePeriod>)
          if (a.incomeTransactionId != null) a.incomeTransactionId!,
        if (allowance?.incomeTransactionId != null) allowance!.incomeTransactionId!,
      };

      // One query covers the last two months (patterns), the allowance
      // period and the semester.
      var from = AppDates.firstOfPreviousMonth(AppDates.firstOfPreviousMonth(today));
      if (allowance != null && allowance.receivedDate.isBefore(from)) from = allowance.receivedDate;
      if (plan != null && plan.startDate.isBefore(from)) from = plan.startDate;
      final transactions = await _transactions.fetchBetween(from, today);

      // Phase 5.1: keep this month's automatic budgets up to date.
      final auto = calculateAutoBudget(
        allowance: allowance,
        plan: plan,
        goals: goals,
        transactions: transactions,
        today: today,
        savingsTargetCents: budgetSettings.savingsTargetCents,
        allowanceIncomeIds: allowanceIncomeIds,
      );
      // Phase 5.2: what the student will have saved by the end of the semester.
      final projection = auto == null
          ? null
          : projectSemesterSavings(
              plan: plan,
              // Past months add their own extra income, so this month's is left out here.
              moneyMonthlyCents: auto.moneyMonthlyCents - auto.extraIncomeCents,
              targetCents: auto.savingsCents,
              transactions: transactions,
              today: today,
              allowanceIncomeIds: allowanceIncomeIds,
              hasAllowanceRecord: allowance != null,
            );
      if (autoEnabled && auto != null && auto.spendableCents > 0) {
        await _tryStep('Auto budget sync', () async {
          final changed = await _syncAutoBudgets(today, budgets, auto);
          if (changed) budgets = await _budgets.fetchForMonth(today);
        });
      }

      final calc = _calculate(today, allowance, plan, goals, transactions, budgets, allowanceIncomeIds);

      // 3. Create alerts (duplicates are ignored by the database), then
      //    load the bell list.
      final newAlerts = await _notifications.insertDrafts(calc.alerts);
      final notifications = await _notifications.fetchRecent();

      if (generation != _generation) return; // logged out or reloaded meanwhile

      // 4. Phone notifications: show new alerts, refresh scheduled reminders.
      _settings = settings;
      await _syncPhoneNotifications(
        newAlerts: newAlerts,
        recurring: recurring,
        goals: goals,
        plan: plan,
      );
      if (generation != _generation) return;

      _categoryList = categories;
      _data = DashboardData(
        allowance: allowance,
        allowanceSummary: calc.allowanceSummary,
        semesterPlan: plan,
        semesterSummary: calc.semesterSummary,
        survival: calc.survival,
        survivalSource: calc.source,
        cutBackSuggestion: calc.suggestion,
        thisMonth: calc.thisMonth,
        spendingGroups: calc.groups,
        insight: calc.insight,
        goals: goals,
        recent: recent,
        budgetStatuses: calc.budgetStatuses,
        notifications: notifications,
        recurring: recurring,
        recurringSuggestions: detectMonthlyPatterns(
          transactions: transactions,
          recurring: recurring,
          today: today,
        ),
        periodTransactions: transactions,
        shortcuts: findShortcuts(transactions, today),
        quizResults: quizResults,
        autoBudgetEnabled: autoEnabled,
        autoBudget: auto,
        savingsProjection: projection,
      );
      _isLoading = false;
      _dataVersion++;
      notifyListeners();
    } catch (e) {
      if (generation != _generation) return;
      _error = friendlyErrorMessage(e);
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Shows new alerts as Android notifications and re-plans reminders.
  /// Failures here never break the dashboard.
  Future<void> _syncPhoneNotifications({
    required List<AppNotification> newAlerts,
    required List<RecurringTransaction> recurring,
    required List<SavingsGoal> goals,
    required SemesterPlan? plan,
  }) async {
    try {
      if (!_settings.enabled) {
        await _local.cancelAll();
        return;
      }
      await _local.showAlerts(newAlerts);
      await _local.syncReminders(planReminders(
        now: DateTime.now(),
        settings: _settings,
        recurring: recurring,
        goals: goals,
        semesterPlan: plan,
      ));
    } catch (e) {
      debugPrint('Phone notification sync failed: $e');
    }
  }

  /// Creates the next allowance(s) when an auto-renewing allowance ends.
  /// If the previous allowance was recorded as income, each new one is too.
  Future<void> _renewAllowances(DateTime today) async {
    final latest = await _allowances.fetchCurrent();
    if (latest == null || !latest.autoRenew) return;
    for (final period in planRenewals(latest, today)) {
      if (await _allowances.existsOn(period.receivedDate, period.source)) continue;
      String? incomeId;
      if (latest.incomeTransactionId != null) {
        incomeId = await _createIncomeForAllowance(period);
      }
      await _allowances.insert(period.copyWith(incomeTransactionId: incomeId));
    }
  }

  /// Copies last month's budgets into the current month once, when the
  /// current month has none. A marker in the profile makes sure a student
  /// who deletes them on purpose is not given them back.
  Future<void> _carryBudgetsIntoNewMonth(DateTime today) async {
    final month = AppDates.firstOfMonth(today);
    final lastCopied = await _profiles.fetchBudgetCopyMonth();
    if (lastCopied != null && !lastCopied.isBefore(month)) return;
    final current = await _budgets.fetchForMonth(month);
    if (current.isNotEmpty) return;
    final previous = await _budgets.fetchForMonth(AppDates.firstOfPreviousMonth(month));
    if (previous.isEmpty) return;
    // With automatic budgets on, only the student's own budgets are copied;
    // automatic ones are recalculated for the new month.
    final autoOn = await _profiles.fetchAutoBudget();
    for (final b in previous) {
      if (autoOn && b.isAuto) continue;
      await _budgets.insert(month: month, categoryId: b.categoryId, limitCents: b.limitCents, isAuto: b.isAuto);
    }
    await _profiles.setBudgetCopyMonth(month);
  }

  /// Creates or updates this month's automatic overall budget. Budgets the
  /// student set or edited (isAuto false) are never changed. Automatic
  /// category budgets from Phase 5.1 are removed (only the overall budget is
  /// automatic since 03/12/2026). Returns true when something was written.
  Future<bool> _syncAutoBudgets(DateTime today, List<MonthlyBudget> existing, AutoBudgetResult auto) async {
    final month = AppDates.firstOfMonth(today);
    final targets = <String?, int>{null: auto.spendableCents}; // null = overall
    var changed = false;
    for (final t in targets.entries) {
      final row = existing.where((b) => b.categoryId == t.key).firstOrNull;
      if (row == null) {
        await _budgets.insertAuto(month: month, categoryId: t.key, limitCents: t.value);
        changed = true;
      } else if (row.isAuto && row.limitCents != t.value) {
        await _budgets.updateLimit(row.id, t.value);
        changed = true;
      }
    }
    for (final row in existing) {
      if (row.isAuto && !targets.containsKey(row.categoryId)) {
        await _budgets.delete(row.id);
        changed = true;
      }
    }
    return changed;
  }

  /// Records occurrences of recurring items that are due today or earlier.
  Future<void> _recordDueRecurring(DateTime today) async {
    final due = await _recurring.fetchDue(today);
    for (final item in due) {
      final result = dueOccurrences(item, today);
      if (result.dates.isEmpty) continue;
      await _transactions.insertRecurringOccurrences([
        for (final date in result.dates)
          TransactionRecord.insertMap(
            type: item.type,
            categoryId: item.categoryId,
            amountCents: item.amountCents,
            title: item.title,
            note: item.note,
            date: date,
            recurringId: item.id,
          ),
      ]);
      await _recurring.setNextDueDate(item.id!, result.nextDueDate);
    }
  }

  _Calculated _calculate(
    DateTime today,
    AllowancePeriod? allowance,
    SemesterPlan? plan,
    List<SavingsGoal> goals,
    List<TransactionRecord> transactions,
    List<MonthlyBudget> budgets,
    Set<String> allowanceIncomeIds,
  ) {
    final allowanceSummary = allowance == null
        ? null
        : calculateAllowance(period: allowance, transactions: transactions, today: today);
    final semesterSummary = plan == null
        ? null
        : calculateSemester(
            plan: plan,
            transactions: transactions,
            today: today,
            allowanceMonthlyCents: allowance == null ? 0 : monthlySpendableCents(allowance),
            hasAllowanceRecord: allowance != null,
            allowanceIncomeIds: allowanceIncomeIds,
          );

    // Survival Mode uses the current allowance when there is one, otherwise
    // the semester plan while the semester is running.
    SurvivalAssessment? survival;
    SurvivalSource? source;
    CategoryTotal? suggestion;
    String? periodId;
    if (allowance != null && allowanceSummary != null && !allowanceSummary.isOverdue) {
      source = SurvivalSource.allowance;
      periodId = 'allowance-${allowance.id}';
      survival = assessSurvival(
        remainingCents: allowanceSummary.remainingCents,
        dailyLimitCents: allowanceSummary.dailyLimitCents,
        plannedDailyCents: allowanceSummary.plannedDailyCents,
        daysRemaining: allowanceSummary.daysRemaining,
      );
      suggestion = topNonEssentialCategory(transactions: transactions, from: allowance.receivedDate, to: today);
    } else if (plan != null && semesterSummary != null && semesterSummary.status == SemesterStatus.ongoing) {
      source = SurvivalSource.semester;
      periodId = 'semester-${plan.id}';
      survival = assessSurvival(
        remainingCents: semesterSummary.remainingCents,
        dailyLimitCents: semesterSummary.dailyLimitCents,
        plannedDailyCents: semesterSummary.plannedDailyCents,
        daysRemaining: semesterSummary.daysRemaining,
      );
      suggestion = topNonEssentialCategory(transactions: transactions, from: plan.startDate, to: today);
    }

    final monthStart = AppDates.firstOfMonth(today);
    final lastMonthStart = AppDates.firstOfPreviousMonth(today);
    final lastMonthEnd = AppDates.lastOfMonth(lastMonthStart);
    final thisMonthTx = transactions.where((t) => AppDates.isWithin(t.date, monthStart, today)).toList();
    final lastMonthTx =
        transactions.where((t) => AppDates.isWithin(t.date, lastMonthStart, lastMonthEnd)).toList();

    final budgetStatuses = calculateBudgetStatuses(
      budgets: budgets,
      transactions: thisMonthTx,
      month: today,
      excludeFromOverall: overallBudgetExcludedKeys(plan, today),
    );

    final alerts = buildAlerts(
      today: today,
      budgets: budgetStatuses,
      survival: survival,
      survivalSourceLabel: source == SurvivalSource.allowance ? S.current.allowanceLower : S.current.semesterBudgetLower,
      survivalPeriodId: periodId,
      goals: goals,
      semesterPlan: plan,
      semesterSummary: semesterSummary,
    );

    return _Calculated(
      allowanceSummary: allowanceSummary,
      semesterSummary: semesterSummary,
      survival: survival,
      source: source,
      suggestion: suggestion,
      thisMonth: totalsBetween(transactions, monthStart, today),
      groups: groupSpending(thisMonthTx),
      insight: buildSpendingInsight(thisMonth: thisMonthTx, lastMonth: lastMonthTx),
      budgetStatuses: budgetStatuses,
      alerts: alerts,
    );
  }

  // -------------------------------------------------------------------
  // Actions used by the screens. Each throws on failure so the screen can
  // show the error, and reloads the dashboard on success.
  // -------------------------------------------------------------------

  /// Makes sure the category list is available for the forms.
  Future<void> ensureCategories({bool force = false}) async {
    if (_categoryList.isNotEmpty && !force) return;
    _categoryList = await _categories.fetchAll();
    notifyListeners();
  }

  /// Adds a transaction. With [repeat], a recurring item starting on
  /// [date] is created instead, and its first occurrence is recorded by
  /// the scheduler (so it is never recorded twice).
  /// Returns the id of the new transaction (null when a recurring item was
  /// created instead), so the screen can offer "Undo".
  Future<String?> addTransaction({
    required String type,
    required String categoryId,
    required int amountCents,
    required String title,
    String? note,
    required DateTime date,
    RecurringFrequency? repeat,
  }) async {
    String? newId;
    if (repeat != null) {
      await _recurring.insert(RecurringTransaction(
        type: type,
        categoryId: categoryId,
        amountCents: amountCents,
        title: title,
        note: note,
        frequency: repeat,
        startDate: date,
        nextDueDate: date,
      ));
    } else {
      newId = await _transactions.insert(TransactionRecord.insertMap(
        type: type,
        categoryId: categoryId,
        amountCents: amountCents,
        title: title,
        note: note,
        date: date,
      ));
    }
    await refresh();
    return newId;
  }

  Future<void> updateTransaction({
    required String id,
    required String type,
    required String categoryId,
    required int amountCents,
    required String title,
    String? note,
    required DateTime date,
  }) async {
    await _transactions.update(
      id,
      TransactionRecord.updateMap(
        type: type,
        categoryId: categoryId,
        amountCents: amountCents,
        title: title,
        note: note,
        date: date,
      ),
    );
    await refresh();
  }

  Future<void> deleteTransaction(String id) async {
    await _transactions.delete(id);
    await refresh();
  }

  /// Creates a category owned by the student and returns it.
  Future<TransactionCategory> createCustomCategory({
    required String name,
    required String type,
    required String icon,
    required bool isEssential,
  }) async {
    final category = await _categories.createCustom(
      name: name,
      type: type,
      icon: icon,
      isEssential: isEssential,
    );
    _categoryList = [..._categoryList, category];
    notifyListeners();
    return category;
  }

  /// Saves an allowance. For a new allowance, [recordAsIncome] also creates
  /// a linked income transaction so it appears in income history and
  /// reports, without being counted twice.
  Future<void> saveAllowance(AllowancePeriod period, {bool recordAsIncome = false}) async {
    if (period.id == null) {
      String? incomeId;
      if (recordAsIncome) {
        incomeId = await _createIncomeForAllowance(period);
      }
      try {
        await _allowances.insert(period.copyWith(incomeTransactionId: incomeId));
      } catch (_) {
        // Undo the income record so no orphan transaction is left behind.
        if (incomeId != null) {
          try {
            await _transactions.delete(incomeId);
          } catch (_) {
            // Ignore: the original error below is more useful to the user.
          }
        }
        rethrow;
      }
    } else {
      await _allowances.update(period);
      // Keep the linked income record in step with the allowance.
      final linkedId = period.incomeTransactionId;
      if (linkedId != null) {
        await _transactions.update(linkedId, {
          'amount': Money.toDb(period.amountCents),
          'transaction_date': AppDates.toDb(period.receivedDate),
        });
      }
    }
    await refresh();
  }

  Future<String> _createIncomeForAllowance(AllowancePeriod period) async {
    await ensureCategories();
    final key = incomeCategoryKeyForSource(period.source);
    final incomeCategories = categoriesOfType('income');
    if (incomeCategories.isEmpty) {
      throw StateError('Income categories are missing. Please run the database migration.');
    }
    final category = incomeCategories.firstWhere(
      (c) => c.key == key,
      orElse: () => incomeCategories.last,
    );
    return _transactions.insert(TransactionRecord.insertMap(
      type: 'income',
      categoryId: category.id,
      amountCents: period.amountCents,
      title: category.name,
      note: S.current.noteFromAllowance,
      date: period.receivedDate,
    ));
  }

  /// Deletes an allowance. Returns true when auto-renew was turned off on
  /// the remaining allowances.
  Future<bool> deleteAllowance(String id, {required bool deleteIncome}) async {
    final turnedOff = await _allowances.deletePeriod(id, deleteIncome: deleteIncome);
    await refresh();
    return turnedOff;
  }

  /// Saves one quiz attempt, then reloads so Home and Learn show it.
  Future<void> saveQuizResult({required String quizKey, required int score, required int total}) async {
    await _quizzes.insert(quizKey: quizKey, score: score, total: total);
    await refresh();
  }

  Future<void> deleteSemesterPlan(String id) async {
    await _semesters.delete(id);
    await refresh();
  }

  /// Returns false when the category is still used and was not deleted.
  Future<bool> deleteCustomCategory(String id) async {
    final deleted = await _categories.deleteCustom(id);
    if (!deleted) return false;
    _categoryList = _categoryList.where((c) => c.id != id).toList();
    await refresh(); // its budgets were removed too
    return true;
  }

  /// Deletes every record of the student (account and profile are kept),
  /// then reloads so the setup wizard is offered again.
  Future<void> resetAllData() async {
    await _profiles.resetMyData();
    _categoryList = const [];
    await refresh();
  }

  Future<void> saveSemesterPlan(SemesterPlan plan) async {
    if (plan.id == null) {
      await _semesters.createActive(plan);
    } else {
      await _semesters.update(plan);
    }
    await refresh();
  }

  Future<void> createSavingsGoal({
    required String name,
    String? templateKey,
    required int targetCents,
    DateTime? targetDate,
  }) async {
    await _savings.createGoal(
      name: name,
      templateKey: templateKey,
      targetCents: targetCents,
      targetDate: targetDate,
    );
    await refresh();
  }

  /// Adds money to a goal and marks it completed once the target is reached.
  Future<void> addSavingsContribution({
    required SavingsGoal goal,
    required int amountCents,
    required DateTime date,
    String? note,
  }) async {
    await _savings.addContribution(goalId: goal.id, amountCents: amountCents, date: date, note: note);
    if (goal.savedCents + amountCents >= goal.targetCents && !goal.isCompleted) {
      await _savings.setCompleted(goal.id, true);
    }
    await refresh();
  }

  // ---- Savings goals: full screens (Phase 4.5 group 2) ----

  Future<List<SavingsContribution>> fetchContributions(String goalId) => _savings.fetchContributions(goalId);

  /// Edits a goal. Completed is re-checked against the new target.
  Future<void> updateSavingsGoal({
    required SavingsGoal goal,
    required String name,
    required int targetCents,
    DateTime? targetDate,
  }) async {
    await _savings.updateGoal(
      goalId: goal.id,
      name: name,
      targetCents: targetCents,
      targetDate: targetDate,
      completed: goal.savedCents >= targetCents,
    );
    await refresh();
  }

  Future<void> setSavingsGoalCompleted(SavingsGoal goal, bool completed) async {
    await _savings.setCompleted(goal.id, completed);
    await refresh();
  }

  Future<void> deleteSavingsGoal(String goalId) async {
    await _savings.deleteGoal(goalId);
    await refresh();
  }

  /// Removes one contribution; a completed goal is reopened if it drops
  /// below its target.
  Future<void> deleteContribution(SavingsGoal goal, SavingsContribution c) async {
    await _savings.deleteContribution(c.id);
    if (goal.isCompleted && goal.savedCents - c.amountCents < goal.targetCents) {
      await _savings.setCompleted(goal.id, false);
    }
    await refresh();
  }

  // ---- Allowance history (Phase 4.5 group 2) ----

  Future<List<AllowancePeriod>> fetchAllowanceHistory() => _allowances.fetchHistory();

  // ---- Monthly budgets ----

  Future<void> saveBudget({
    String? id,
    required DateTime month,
    String? categoryId,
    required int limitCents,
  }) async {
    if (id == null) {
      await _budgets.insert(month: month, categoryId: categoryId, limitCents: limitCents);
    } else {
      await _budgets.updateLimit(id, limitCents, isAuto: false); // the student's own amount now
    }
    await refresh();
  }

  /// Lets SemSaver manage this budget again (amount updated on reload).
  Future<void> resetBudgetToAuto(String id) async {
    await _budgets.setAuto(id, true);
    await refresh();
  }

  /// Marks all budgets of [month] as automatic.
  Future<void> resetMonthBudgetsToAuto(DateTime month) async {
    await _budgets.markMonthAuto(month);
    await refresh();
  }

  /// Monthly savings target; null = follow SemSaver's suggestion.
  Future<void> setSavingsTarget(int? cents) async {
    await _profiles.setSavingsTarget(cents);
    await refresh();
  }

  Future<void> setAutoBudgetEnabled(bool enabled) async {
    await _profiles.setAutoBudget(enabled);
    await refresh();
  }

  Future<void> deleteBudget(String id) async {
    await _budgets.delete(id);
    await refresh();
  }

  /// Copies last month's budgets into [month], skipping budgets that
  /// already exist. Returns how many were copied.
  Future<int> copyBudgetsFromPreviousMonth(DateTime month) async {
    final previous = await _budgets.fetchForMonth(AppDates.firstOfPreviousMonth(month));
    final current = await _budgets.fetchForMonth(month);
    final existing = current.map((b) => b.categoryId ?? 'overall').toSet();
    var copied = 0;
    for (final b in previous) {
      if (existing.contains(b.categoryId ?? 'overall')) continue;
      await _budgets.insert(month: month, categoryId: b.categoryId, limitCents: b.limitCents);
      copied++;
    }
    await refresh();
    return copied;
  }

  // ---- Recurring ----

  Future<void> saveRecurring(RecurringTransaction item) async {
    if (item.id == null) {
      await _recurring.insert(item);
    } else {
      await _recurring.update(item);
    }
    await refresh();
  }

  Future<void> setRecurringActive(RecurringTransaction item, bool active) async {
    await _recurring.setActive(item.id!, active);
    // When resuming, skip dates that passed while paused.
    if (active && item.nextDueDate.isBefore(AppDates.today())) {
      var next = item.nextDueDate;
      final today = AppDates.today();
      while (next.isBefore(today)) {
        next = nextOccurrence(current: next, start: item.startDate, frequency: item.frequency);
      }
      await _recurring.setNextDueDate(item.id!, next);
    }
    await refresh();
  }

  /// Deletes the recurring item. Records already created are kept.
  Future<void> deleteRecurring(String id) async {
    await _recurring.delete(id);
    await refresh();
  }

  /// Turns a detected pattern into a monthly recurring expense starting
  /// next month on the same day (this month may already be paid).
  Future<void> acceptSuggestion(RecurringSuggestion s) async {
    final today = AppDates.today();
    final lastDay = DateTime(today.year, today.month + 2, 0).day;
    final start = DateTime(today.year, today.month + 1, s.dayOfMonth > lastDay ? lastDay : s.dayOfMonth);
    _dismissedSuggestions.add(s.key);
    await saveRecurring(RecurringTransaction(
      type: 'expense',
      categoryId: s.categoryId,
      amountCents: s.amountCents,
      title: s.title,
      frequency: RecurringFrequency.monthly,
      startDate: start,
      nextDueDate: start,
    ));
  }

  void dismissSuggestion(RecurringSuggestion s) {
    _dismissedSuggestions.add(s.key);
    notifyListeners();
  }

  // ---- Notifications ----

  Future<void> markNotificationRead(String id) async {
    await _notifications.markRead(id);
    await _reloadNotifications();
  }

  Future<void> markAllNotificationsRead() async {
    await _notifications.markAllRead();
    await _reloadNotifications();
  }

  Future<void> _reloadNotifications() async {
    final current = _data;
    if (current == null) return;
    final list = await _notifications.fetchRecent();
    _data = DashboardData(
      allowance: current.allowance,
      allowanceSummary: current.allowanceSummary,
      semesterPlan: current.semesterPlan,
      semesterSummary: current.semesterSummary,
      survival: current.survival,
      survivalSource: current.survivalSource,
      cutBackSuggestion: current.cutBackSuggestion,
      thisMonth: current.thisMonth,
      spendingGroups: current.spendingGroups,
      insight: current.insight,
      goals: current.goals,
      recent: current.recent,
      budgetStatuses: current.budgetStatuses,
      notifications: list,
      recurring: current.recurring,
      recurringSuggestions: current.recurringSuggestions,
      periodTransactions: current.periodTransactions,
      shortcuts: current.shortcuts,
    );
    notifyListeners();
  }

  // ---- Setup wizard (Phase 4.5) ----

  /// Saves everything from the setup wizard, then reloads once.
  ///  - [allowance]: optional, recorded as income when [recordAsIncome]
  ///  - [plan]: optional semester plan
  ///  - [overallBudgetCents] and [categoryBudgets] (category key -> sen)
  ///    for the current month; existing budgets are not replaced.
  ///  - [autoBudget]: automatic budgets on/off (Phase 5.1). When on, pass
  ///    no budgets: the reload creates them.
  Future<void> completeSetup({
    AllowancePeriod? allowance,
    bool recordAsIncome = true,
    SemesterPlan? plan,
    int? overallBudgetCents,
    Map<String, int> categoryBudgets = const {},
    bool autoBudget = true,
  }) async {
    await _profiles.setAutoBudget(autoBudget);
    if (allowance != null) {
      String? incomeId;
      if (recordAsIncome) incomeId = await _createIncomeForAllowance(allowance);
      await _allowances.insert(allowance.copyWith(incomeTransactionId: incomeId));
    }
    if (plan != null) {
      await _semesters.createActive(plan);
    }
    if (overallBudgetCents != null || categoryBudgets.isNotEmpty) {
      final month = AppDates.firstOfMonth(AppDates.today());
      await ensureCategories();
      final existing = await _budgets.fetchForMonth(month);
      final taken = existing.map((b) => b.categoryId ?? 'overall').toSet();
      if (overallBudgetCents != null && overallBudgetCents > 0 && !taken.contains('overall')) {
        await _budgets.insert(month: month, limitCents: overallBudgetCents);
      }
      for (final entry in categoryBudgets.entries) {
        if (entry.value <= 0) continue;
        final matches = categoriesOfType('expense').where((c) => c.key == entry.key);
        if (matches.isEmpty || taken.contains(matches.first.id)) continue;
        await _budgets.insert(month: month, categoryId: matches.first.id, limitCents: entry.value);
      }
    }
    await refresh();
  }

  // ---- Notification settings (Phase 4) ----

  Future<void> saveNotificationSettings(NotificationSettings settings) async {
    await _profiles.updateNotificationSettings(settings);
    _settings = settings;
    notifyListeners();
    final d = _data;
    await _syncPhoneNotifications(
      newAlerts: const [],
      recurring: d?.recurring ?? const [],
      goals: d?.goals ?? const [],
      plan: d?.semesterPlan,
    );
  }

  // ---- Shared Expense Calculator (Phase 4) ----

  Future<List<SharedExpense>> fetchSharedExpenses() => _sharedExpenses.fetchAll();

  /// Saves a calculation. With [myShareCategoryId], the student's share is
  /// also recorded as an expense, linked so it can never be saved twice.
  Future<void> saveSharedExpense({
    required String description,
    required String expenseType,
    required int totalCents,
    required int participants,
    required int shareCents,
    String? myShareCategoryId,
    DateTime? date,
  }) async {
    final id = await _sharedExpenses.insert(
      description: description,
      expenseType: expenseType,
      totalCents: totalCents,
      participants: participants,
      shareCents: shareCents,
    );
    if (myShareCategoryId != null) {
      await _insertMyShare(
        sharedExpenseId: id,
        description: description,
        categoryId: myShareCategoryId,
        shareCents: shareCents,
        date: date ?? AppDates.today(),
      );
    }
    await refresh();
  }

  /// Records "my share" for a calculation saved earlier.
  Future<void> addMyShare(SharedExpense item, {required String categoryId, DateTime? date}) async {
    await _insertMyShare(
      sharedExpenseId: item.id,
      description: item.description,
      categoryId: categoryId,
      shareCents: item.shareCents,
      date: date ?? AppDates.today(),
    );
    await refresh();
  }

  Future<void> _insertMyShare({
    required String sharedExpenseId,
    required String description,
    required String categoryId,
    required int shareCents,
    required DateTime date,
  }) async {
    await _transactions.insert(TransactionRecord.insertMap(
      type: 'expense',
      categoryId: categoryId,
      amountCents: shareCents,
      title: S.current.myShareTitle(description),
      note: S.current.noteFromShared,
      date: date,
      sharedExpenseId: sharedExpenseId,
    ));
  }

  /// Deletes a saved calculation. An expense already recorded from it is kept.
  Future<void> deleteSharedExpense(String id) async {
    await _sharedExpenses.delete(id);
    await refresh();
  }

  /// Called on logout so the next user never sees old data.
  void clear() {
    _generation++;
    _settings = const NotificationSettings();
    // No reminders for a signed-out user.
    _local.cancelAll().catchError((Object e) => debugPrint('Cancel reminders failed: $e'));
    _data = null;
    _categoryList = const [];
    _dismissedSuggestions.clear();
    _error = null;
    _isLoading = false;
    _loadedUserId = null;
    notifyListeners();
  }
}

/// Internal bundle of calculated values.
class _Calculated {
  final AllowanceSummary? allowanceSummary;
  final SemesterSummary? semesterSummary;
  final SurvivalAssessment? survival;
  final SurvivalSource? source;
  final CategoryTotal? suggestion;
  final PeriodTotals thisMonth;
  final List<GroupTotal> groups;
  final String? insight;
  final List<BudgetStatus> budgetStatuses;
  final List<NotificationDraft> alerts;

  const _Calculated({
    required this.allowanceSummary,
    required this.semesterSummary,
    required this.survival,
    required this.source,
    required this.suggestion,
    required this.thisMonth,
    required this.groups,
    required this.insight,
    required this.budgetStatuses,
    required this.alerts,
  });
}
