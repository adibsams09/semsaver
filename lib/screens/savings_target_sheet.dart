import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../providers/dashboard_provider.dart';
import '../utils/auto_budget.dart';
import '../utils/error_messages.dart';
import '../utils/money.dart';
import '../widgets/design_a.dart';
import '../widgets/form_fields.dart';

/// Lets the student choose how much to save each month, with SemSaver's
/// suggestion and a warning when the amount is not reasonable.
Future<void> showSavingsTargetSheet(BuildContext context, AutoBudgetResult result) {
  return showAppSheet<void>(
    context,
    builder: (_) => _SavingsTargetForm(result: result),
  );
}

class _SavingsTargetForm extends StatefulWidget {
  final AutoBudgetResult result;
  const _SavingsTargetForm({required this.result});

  @override
  State<_SavingsTargetForm> createState() => _SavingsTargetFormState();
}

class _SavingsTargetFormState extends State<_SavingsTargetForm> {
  late final _controller = TextEditingController(
    text: Money.toInputText(widget.result.savingsTargetCents),
  );
  bool _isSaving = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save(int? cents) async {
    setState(() {
      _isSaving = true;
      _error = null;
    });
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context.read<DashboardProvider>().setSavingsTarget(cents);
      navigator.pop();
      showAppSnackBarOn(
        messenger,
        cents == null
            ? S.current.willSuggestSavings
            : S.current.savingsTargetSet(Money.format(cents, withDecimals: false)),
      );
    } catch (e) {
      if (mounted) setState(() => _error = friendlyErrorMessage(e));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    final a = r.advice;
    final amount = Money.parseInput(_controller.text);
    final reasonable = amount == null || a.isReasonable(amount);
    final leftForSpending = amount == null ? null : r.moneyMonthlyCents - amount;
    String rm(int cents) => Money.format(cents, withDecimals: false);

    return AppSheet(
      title: context.s.monthlySavingsTarget,
      subtitle: context.s.suggestedAndReasonable(rm(a.suggestedCents), rm(a.maxReasonableCents)),
      children: [
        Text(keepAmounts(context.s.moneyPerMonth(rm(r.moneyMonthlyCents))), style: mutedText),
        const SizedBox(height: 4),
        Text(keepAmounts(context.s.essentialsAbout(rm(a.essentialsCents), a.essentialsFromRecords)), style: mutedText),
        const SizedBox(height: 14),
        if (_error != null) ...[
          ErrorBanner(_error!),
          const SizedBox(height: 16),
        ],
        MoneyField(
          label: context.s.iWantToSave,
          controller: _controller,
          enabled: !_isSaving,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        if (amount != null)
          reasonable
              ? NoteBox(context.s.goodLeftForSpending(rm(leftForSpending!)), kind: NoteKind.good)
              : NoteBox(
                  context.s.leavesTooLittle(rm(leftForSpending! < 0 ? 0 : leftForSpending), rm(a.essentialsCents),
                      rm(a.maxReasonableCents)),
                  kind: NoteKind.warning),
        const SizedBox(height: 20),
        if (reasonable)
          PrimaryButton(
            label: context.s.saveMyTarget,
            isLoading: _isSaving,
            onPressed: amount == null ? null : () => _save(amount),
          )
        else ...[
          PrimaryButton(
            label: context.s.useInstead(rm(a.maxReasonableCents)),
            isLoading: _isSaving,
            onPressed: () => setState(() => _controller.text = Money.toInputText(a.maxReasonableCents)),
          ),
          const SizedBox(height: 12),
          SecondaryButton(label: context.s.saveAnyway, onPressed: _isSaving ? null : () => _save(amount)),
        ],
        const SizedBox(height: 4),
        QuietButton(
          label: context.s.followSuggestion(rm(a.suggestedCents)),
          onPressed: _isSaving ? null : () => _save(null),
        ),
      ],
    );
  }
}
