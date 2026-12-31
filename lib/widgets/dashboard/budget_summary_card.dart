import 'package:flutter/material.dart';

import '../../constants/category_icons.dart';
import '../../theme/app_colors.dart';
import '../../utils/budget_calculator.dart';
import '../../utils/money.dart';
import 'dashboard_card.dart';

/// This month's budgets at a glance. Tapping opens the Budget tab.
class BudgetSummaryCard extends StatelessWidget {
  final List<BudgetStatus> statuses; // overall first, as returned by calculateBudgetStatuses
  final VoidCallback onOpen;

  const BudgetSummaryCard({super.key, required this.statuses, required this.onOpen});

  static Color colorFor(BudgetLevel level) {
    switch (level) {
      case BudgetLevel.ok:
        return AppColors.green600;
      case BudgetLevel.near:
        return AppColors.amber;
      case BudgetLevel.reached:
      case BudgetLevel.exceeded:
        return AppColors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (statuses.isEmpty) {
      return DashboardCard(
        title: 'Budget This Month',
        icon: Icons.account_balance_wallet_outlined,
        child: EmptyStateContent(
          icon: Icons.tune,
          title: 'No budget yet',
          message: 'Add your allowance or semester plan and SemSaver will set your monthly budget '
              'automatically, or set one yourself.',
          buttonLabel: 'Open Budget',
          onPressed: onOpen,
        ),
      );
    }

    final overall = statuses.where((s) => s.budget.isOverall).firstOrNull;
    final categories = statuses.where((s) => !s.budget.isOverall).toList()
      ..sort((a, b) => b.percent.compareTo(a.percent));
    final shown = categories.take(3).toList();
    final warnings = statuses.where((s) => s.level != BudgetLevel.ok).length;

    return DashboardCard(
      title: 'Budget This Month',
      icon: Icons.account_balance_wallet_outlined,
      onTap: onOpen,
      tapHint: 'Manage budgets',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (overall != null) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${Money.format(overall.spentCents)} of ${Money.format(overall.limitCents)}',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.ink),
                  ),
                ),
                Text(
                  overall.remainingCents < 0
                      ? '${Money.format(-overall.remainingCents)} over'
                      : '${Money.format(overall.remainingCents)} left',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: colorFor(overall.level)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            RoundedProgressBar(value: overall.percent / 100, color: colorFor(overall.level), height: 9),
            if (shown.isNotEmpty) const SizedBox(height: 14),
          ],
          for (final s in shown)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Icon(categoryIcon(s.budget.categoryIcon ?? ''), size: 16, color: AppColors.gray600),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 92,
                    child: Text(s.budget.displayName,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: AppColors.gray700)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RoundedProgressBar(value: s.percent / 100, color: colorFor(s.level), height: 7),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 40,
                    child: Text('${s.percent.round()}%',
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: colorFor(s.level))),
                  ),
                ],
              ),
            ),
          if (categories.length > shown.length)
            Text('+${categories.length - shown.length} more category budgets',
                style: const TextStyle(fontSize: 11.5, color: AppColors.gray600)),
          if (warnings > 0) ...[
            const SizedBox(height: 4),
            Text(
              warnings == 1 ? '1 budget needs attention' : '$warnings budgets need attention',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.amber),
            ),
          ],
        ],
      ),
    );
  }
}
