import 'package:flutter/material.dart';

import '../constants/category_icons.dart';
import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/auto_budget.dart';
import '../utils/budget_calculator.dart';
import '../utils/money.dart';
import 'design_a.dart';

// Building blocks of the Budget tab (refined design, 25/12/2026).

Color budgetColor(BudgetLevel level) {
  switch (level) {
    case BudgetLevel.ok:
      return AppColors.teal;
    case BudgetLevel.near:
      return AppColors.orange;
    case BudgetLevel.reached:
    case BudgetLevel.exceeded:
      return AppColors.red;
  }
}

String budgetStatusText(BudgetStatus s) {
  switch (s.level) {
    case BudgetLevel.exceeded:
      return S.current.amountOver(Money.format(-s.remainingCents));
    case BudgetLevel.reached:
      return S.current.fullyUsed;
    case BudgetLevel.near:
    case BudgetLevel.ok:
      return S.current.amountLeft(Money.format(s.remainingCents));
  }
}

const _muted = TextStyle(fontSize: AppText.small, color: AppColors.gray600, height: 1.4);
const _amount = TextStyle(
  fontSize: AppText.body,
  fontWeight: FontWeight.w700,
  color: AppColors.ink,
  fontFeatures: AppText.tabular,
);

/// Small "Auto" label: the amount is kept up to date by SemSaver.
class AutoChip extends StatelessWidget {
  const AutoChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: AppColors.green100, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, size: 12, color: AppColors.gold),
          const SizedBox(width: 4),
          Text(context.s.autoBadge,
              style: const TextStyle(fontSize: AppText.tiny, fontWeight: FontWeight.w700, color: AppColors.gold)),
        ],
      ),
    );
  }
}

/// Progress bar with an optional white line at [marker] (0–1).
class _MarkedBar extends StatelessWidget {
  final double value;
  final Color color;
  final double height;
  final double? marker;
  const _MarkedBar({required this.value, required this.color, this.height = 14, this.marker});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height + 8,
      child: LayoutBuilder(
        builder: (context, box) => Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              height: height,
              decoration: BoxDecoration(color: AppColors.track, borderRadius: BorderRadius.circular(99)),
            ),
            Container(
              height: height,
              width: box.maxWidth * value.clamp(0.0, 1.0),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)),
            ),
            if (marker != null)
              Positioned(
                left: (box.maxWidth - 3) * marker!.clamp(0.0, 1.0),
                top: 0,
                bottom: 0,
                child: Container(
                  width: 3,
                  decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(2)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The month's overall budget: what is left, a bar, and where today is in
/// the month. Tap to edit.
class OverallBudgetCard extends StatelessWidget {
  final BudgetStatus status;
  final bool showAuto;

  /// Share of the month that has passed, 0–1 (null for other months).
  final double? monthPassed;
  final VoidCallback onTap;

  const OverallBudgetCard({
    super.key,
    required this.status,
    required this.showAuto,
    this.monthPassed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = status;
    final t = context.s;
    final over = s.level == BudgetLevel.exceeded;
    final color = budgetColor(s.level);
    final passed = monthPassed;
    return Semantics(
      button: true,
      label: '${t.overallMonthlyBudget}. ${over ? t.overBy : t.leftToSpend} ${Money.format(s.remainingCents.abs())}. '
          '${t.spentOfLimitShort(Money.format(s.spentCents), Money.format(s.limitCents))}. ${t.edit}',
      excludeSemantics: true,
      onTap: onTap,
      child: GlowCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(over ? t.overBy : t.leftToSpend, style: _muted)),
                if (showAuto) ...[const AutoChip(), const SizedBox(width: 10)],
                const Icon(Icons.edit_outlined, size: 20, color: AppColors.gray600),
              ],
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                Money.format(s.remainingCents.abs()),
                style: TextStyle(
                  fontSize: AppText.figure,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.7,
                  color: over ? AppColors.red : AppColors.ink,
                  fontFeatures: AppText.tabular,
                ),
              ),
            ),
            const SizedBox(height: 10),
            _MarkedBar(value: s.percent / 100, color: color, marker: passed),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(t.spentOfLimitShort(Money.format(s.spentCents), Money.format(s.limitCents)), style: _muted),
                ),
                const SizedBox(width: 12),
                Text('${s.percent.round()}%',
                    style: TextStyle(fontSize: AppText.small, fontWeight: FontWeight.w700, color: color, height: 1.4)),
              ],
            ),
            if (passed != null) ...[
              const SizedBox(height: 2),
              Text(t.todayMarkerHint((passed * 100).round()),
                  style: const TextStyle(fontSize: AppText.tiny, color: AppColors.gray600, height: 1.4)),
            ],
          ],
        ),
      ),
    );
  }
}

/// One category budget: name, amount left, bar. Tap to edit.
class CategoryBudgetRow extends StatelessWidget {
  final BudgetStatus status;
  final bool showAuto;
  final VoidCallback onTap;
  const CategoryBudgetRow({super.key, required this.status, required this.showAuto, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = status;
    final color = budgetColor(s.level);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(color: AppColors.surfaceHigh, shape: BoxShape.circle),
              child: Icon(categoryIcon(s.budget.categoryIcon ?? 'more_horiz'), size: 21, color: AppColors.gold),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(s.budget.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: AppText.body, fontWeight: FontWeight.w500, color: AppColors.ink)),
                      ),
                      if (showAuto) ...[const SizedBox(width: 8), const AutoChip()],
                    ],
                  ),
                  const SizedBox(height: 4),
                  _MarkedBar(value: s.percent / 100, color: color, height: 10),
                  const SizedBox(height: 4),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 12,
                    children: [
                      Text(context.s.amountOfLimitShort(Money.format(s.spentCents), Money.format(s.limitCents)),
                          style: _muted),
                      Text(budgetStatusText(s),
                          style: TextStyle(
                              fontSize: AppText.small, fontWeight: FontWeight.w700, color: color, height: 1.4)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Automatic budget: an on/off switch, how this month's money is split
/// between spending and savings, and (when opened) the calculation.
class AutoBudgetCard extends StatefulWidget {
  final bool enabled;
  final AutoBudgetResult? result;

  /// Budgets this month the student set by hand.
  final int manualCount;
  final bool busy;
  final ValueChanged<bool> onToggle;
  final VoidCallback onResetAll;

  const AutoBudgetCard({
    super.key,
    required this.enabled,
    required this.result,
    required this.manualCount,
    required this.busy,
    required this.onToggle,
    required this.onResetAll,
  });

  @override
  State<AutoBudgetCard> createState() => _AutoBudgetCardState();
}

class _AutoBudgetCardState extends State<AutoBudgetCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final t = context.s;
    final r = widget.result;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MergeSemantics(
            child: Row(
              children: [
                RoundIcon(Icons.auto_awesome, color: widget.enabled ? AppColors.gold : AppColors.gray600),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.automaticBudget,
                          style: const TextStyle(
                              fontSize: AppText.section, fontWeight: FontWeight.w700, color: AppColors.ink)),
                      Text(widget.enabled ? t.autoUpdatedMonthly : t.autoIsOff, style: _muted),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Switch(value: widget.enabled, onChanged: widget.busy ? null : widget.onToggle),
              ],
            ),
          ),
          if (!widget.enabled) ...[
            const SizedBox(height: 12),
            Text(t.autoBudgetFrom, style: _muted),
          ] else if (r == null) ...[
            const SizedBox(height: 14),
            NoteBox(t.addAllowanceForBudget),
          ] else if (r.spendableCents == 0) ...[
            const SizedBox(height: 14),
            NoteBox(t.commitmentsUseAll, kind: NoteKind.error),
          ] else ...[
            const SizedBox(height: 18),
            _split(r),
            if (r.goalsCapped) ...[
              const SizedBox(height: 14),
              NoteBox(t.goalsCapped(Money.format(r.goalSavingsNeededCents, withDecimals: false)),
                  kind: NoteKind.warning),
            ],
            const SizedBox(height: 6),
            _toggleDetails(),
            if (_open) ..._details(r),
            if (widget.manualCount > 0) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: widget.busy ? null : widget.onResetAll,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: const BorderSide(color: AppColors.outline, width: 1.5),
                  minimumSize: const Size(0, 48),
                  shape: appButtonShape,
                ),
                icon: const Icon(Icons.autorenew, size: 19),
                label: Text(t.resetAllToAuto(widget.manualCount),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: AppText.small, fontWeight: FontWeight.w700)),
              ),
            ],
          ],
        ],
      ),
    );
  }

  /// "Money this month RM 837.50" and one bar cut into spend and save.
  Widget _split(AutoBudgetResult r) {
    final t = context.s;
    final total = r.spendableCents + r.savingsCents;
    // Keep a very small part visible.
    final spend = (r.spendableCents * 1000 / total).round().clamp(40, 1000);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          children: [
            Text(t.moneyThisMonth, style: _muted),
            Text(Money.format(r.moneyMonthlyCents), style: _amount),
          ],
        ),
        const SizedBox(height: 10),
        ExcludeSemantics(
          child: Row(
            children: [
              Expanded(flex: spend, child: _bar(AppColors.gold)),
              if (r.savingsCents > 0) ...[
                const SizedBox(width: 4),
                Expanded(flex: (1000 - spend).clamp(40, 1000), child: _bar(AppColors.teal)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _SplitTile(color: AppColors.gold, label: t.toSpend, cents: r.spendableCents)),
              if (r.savingsCents > 0) ...[
                const SizedBox(width: 10),
                Expanded(child: _SplitTile(color: AppColors.teal, label: t.toSave, cents: r.savingsCents)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _bar(Color color) =>
      Container(height: 16, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)));

  Widget _toggleDetails() {
    return Semantics(
      expanded: _open,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _open = !_open),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              Expanded(
                child: Text(context.s.howCalculated,
                    style: const TextStyle(
                        fontSize: AppText.body, fontWeight: FontWeight.w700, color: AppColors.gold)),
              ),
              Icon(_open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: AppColors.gold),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _details(AutoBudgetResult r) {
    final t = context.s;
    return [
      if (r.allowanceMonthlyCents != 0) _line(t.allowancePerMonth, r.allowanceMonthlyCents),
      if (r.semesterMonthlyCents != 0)
        _line(r.semesterMonthlyCents < 0 ? t.semesterPlanPerMonth : t.semesterMoneyPerMonth, r.semesterMonthlyCents),
      if (r.extraIncomeCents > 0) _line(t.extraIncomeThisMonth, r.extraIncomeCents),
      if (r.savingsCents > 0)
        _line(
          r.goalsExceedTarget ? t.savingsForGoals : (r.isCustomTarget ? t.savingsYourTarget : t.savingsSuggested),
          -r.savingsCents,
        ),
      if (r.savingsCents > 0)
        for (final g in r.goalSavings)
          Padding(
            padding: const EdgeInsets.only(left: 14, bottom: 4),
            child: Row(
              children: [
                const Icon(Icons.flag_outlined, size: 15, color: AppColors.teal),
                const SizedBox(width: 6),
                Expanded(child: Text(g.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _muted)),
                const SizedBox(width: 12),
                Text(Money.format(g.monthlyCents, withDecimals: false), style: _muted),
              ],
            ),
          ),
      const Divider(height: 20),
      _line(t.budgetForSpending, r.spendableCents, total: true),
      const SizedBox(height: 6),
      Text(t.overallLimitExplained, style: _muted),
    ];
  }

  Widget _line(String label, int cents, {bool total = false}) {
    final sign = total ? '' : (cents < 0 ? '−' : '+');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label,
                style: total
                    ? _amount
                    : const TextStyle(fontSize: AppText.small, color: AppColors.gray700, height: 1.4)),
          ),
          const SizedBox(width: 12),
          Text('$sign${Money.format(cents.abs())}',
              style: total
                  ? _amount.copyWith(color: AppColors.gold)
                  : _amount.copyWith(fontSize: AppText.small, height: 1.4)),
        ],
      ),
    );
  }
}

class _SplitTile extends StatelessWidget {
  final Color color;
  final String label;
  final int cents;
  const _SplitTile({required this.color, required this.label, required this.cents});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surfaceHigh, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 7),
              Expanded(child: Text(label, style: _muted)),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(Money.format(cents), style: _amount.copyWith(fontSize: AppText.section)),
          ),
        ],
      ),
    );
  }
}
