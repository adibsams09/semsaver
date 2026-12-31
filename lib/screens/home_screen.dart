import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../models/student_profile.dart';
import '../providers/dashboard_provider.dart';
import '../providers/profile_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/finance_calculator.dart';
import '../widgets/dashboard/learn_card.dart';
import '../widgets/dashboard/recent_transactions_card.dart';
import '../widgets/dashboard/semester_overview_card.dart';
import '../widgets/dashboard/semester_ring_hero.dart';
import '../widgets/dashboard/survival_mode_banner.dart';
import '../widgets/design_a.dart';
import '../widgets/form_fields.dart';
import '../widgets/semsaver_logo.dart';
import '../widgets/profile_avatar.dart';
import 'article_screen.dart';
import 'notifications_screen.dart';
import 'quick_add_sheet.dart';
import 'learn_screen.dart';
import 'semester_detail_screen.dart';
import 'semester_plan_form_screen.dart';
import 'setup_wizard_screen.dart';
import 'shared_expense_screen.dart';
import 'survival_detail_screen.dart';
import 'transaction_form_screen.dart';

/// Student Financial Dashboard. Every number here comes from Supabase.
class HomeScreen extends StatelessWidget {
  final void Function(int) onGoToTab;
  const HomeScreen({super.key, required this.onGoToTab});

  static String _greeting(S s) {
    final hour = DateTime.now().hour;
    if (hour < 12) return s.goodMorning;
    if (hour < 18) return s.goodAfternoon;
    return s.goodEvening;
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  /// The "+" button: one place to add anything.
  void _openAddMenu(BuildContext context) {
    showAppSheet<void>(
      context,
      builder: (sheetContext) {
        void go(VoidCallback action) {
          Navigator.of(sheetContext).pop();
          action();
        }

        return AppSheet(
          title: sheetContext.s.add,
          children: [
            NavRow(
              icon: Icons.remove,
              title: context.s.addExpense,
              subtitle: context.s.addExpenseHint,
              onTap: () => go(() => showQuickAddSheet(context)),
            ),
            NavRow(
              icon: Icons.add,
              iconColor: AppColors.teal,
              title: context.s.addIncome,
              subtitle: context.s.addIncomeHint,
              onTap: () => go(() => showQuickAddSheet(context, isExpense: false)),
            ),
            NavRow(
              icon: Icons.call_split,
              iconColor: const Color(0xFFB7A6FF),
              title: context.s.splitBill,
              subtitle: context.s.splitBillHint,
              onTap: () => go(() => _push(context, const SharedExpenseScreen())),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final dashboard = context.watch<DashboardProvider>();
    final profile = profileProvider.profile;
    final data = dashboard.data;
    // The semester plan is the main card at the top while the semester runs.
    final showHero = data != null &&
        data.semesterPlan != null &&
        data.semesterSummary != null &&
        data.semesterSummary!.status != SemesterStatus.ended;
    final warning = data?.survival != null && data!.survivalSource != null && data.survival!.showBanner
        ? _SpendingWarning(data: data, onOpen: () => _push(context, const SurvivalDetailScreen()))
        : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: data == null
          ? null
          : FloatingActionButton.extended(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.onPrimary,
              tooltip: context.s.add,
              onPressed: () => _openAddMenu(context),
              icon: const Icon(Icons.add, size: 24),
              label: Text(context.s.add),
            ),
      body: DecoratedBox(
        // Soft indigo light behind the ring.
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.55),
            radius: 0.95,
            colors: [AppColors.glow, AppColors.background],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: AppColors.green700,
            onRefresh: () async {
              await Future.wait([dashboard.refresh(), profileProvider.refresh()]);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
              children: [
                _Header(
                  greeting: _greeting(context.s),
                  profile: profile,
                  unreadCount: data?.unreadCount ?? 0,
                  onProfileTap: () => onGoToTab(4),
                  onBellTap: () => _push(context, const NotificationsScreen()),
                ),
                const SizedBox(height: 16),
                if (data == null) ...[
                  if (dashboard.error != null)
                    _LoadError(message: dashboard.error!, onRetry: dashboard.refresh)
                  else
                    const _LoadingPlaceholder(),
                ] else ...[
                  if (dashboard.error != null) ...[
                    ErrorBanner(context.s.couldNotRefresh('${dashboard.error}')),
                    const SizedBox(height: 12),
                  ],
                  if (data.needsSetup) ...[
                    _SetupCard(onTap: () => _push(context, const SetupWizardScreen())),
                    const SizedBox(height: 14),
                  ],
                  if (showHero) ...[
                    // Refined design C1: double ring + one spending panel.
                    SemesterRingHero(
                      plan: data.semesterPlan!,
                      summary: data.semesterSummary!,
                      onOpen: () => _push(context, const SemesterDetailScreen()),
                      notice: warning,
                    ),
                    const SizedBox(height: 22),
                  ],
                  if (!showHero) ...[
                    if (warning != null) ...[warning, const SizedBox(height: 16)],
                    // A new user starts with the setup card above instead.
                    if (!data.needsSetup) ...[
                      SemesterOverviewCard(
                        plan: data.semesterPlan,
                        summary: data.semesterSummary,
                        onCreate: () => _push(context, const SemesterPlanFormScreen()),
                        onEdit: () => _push(context, SemesterPlanFormScreen(existing: data.semesterPlan)),
                        onOpen: () => _push(context, const SemesterDetailScreen()),
                        projectedSavingsCents: data.savingsProjection?.projectedTotalCents,
                      ),
                      const SizedBox(height: 14),
                    ],
                  ],
                  // 21/12/2026: Home keeps only the semester card, recent
                  // transactions and Learn. Allowance, budget, month summary,
                  // insights and savings are in Profile, Budget and Reports.
                  RecentTransactionsCard(
                    transactions: data.recent,
                    onAdd: () => showQuickAddSheet(context),
                    onTapTransaction: (t) => _push(context, TransactionFormScreen(existing: t)),
                    onSeeAll: () => onGoToTab(1),
                  ),
                  const SizedBox(height: 18),
                  LearnCard(
                    data: data,
                    onOpen: () => _push(context, const LearnScreen()),
                    onOpenTopic: (key) => _push(context, ArticleScreen(topicKey: key)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The spending warning with a button to its details.
class _SpendingWarning extends StatelessWidget {
  final DashboardData data;
  final VoidCallback onOpen;
  const _SpendingWarning({required this.data, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          onTap: onOpen,
          child: SurvivalModeBanner(
            assessment: data.survival!,
            source: data.survivalSource!,
            cutBack: data.cutBackSuggestion,
          ),
        ),
        const SizedBox(height: 12),
        SecondaryButton(label: context.s.viewDetails, onPressed: onOpen),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final String greeting;
  final StudentProfile? profile;
  final int unreadCount;
  final VoidCallback onProfileTap;
  final VoidCallback onBellTap;
  const _Header({
    required this.greeting,
    required this.profile,
    required this.unreadCount,
    required this.onProfileTap,
    required this.onBellTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = profile;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: const TextStyle(fontSize: AppText.small, color: AppColors.gray600)),
              const SizedBox(height: 2),
              Text(
                p?.firstName ?? context.s.studentFallbackName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontFamily: AppFonts.display,
                    fontSize: AppText.title,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        _Bell(count: unreadCount, onTap: onBellTap),
        const SizedBox(width: 10),
        Semantics(
          button: true,
          label: context.s.navProfile,
          excludeSemantics: true,
          onTap: onProfileTap,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onProfileTap,
            child: ProfileAvatar(profile: p, photo: context.watch<ProfileProvider>().photo, size: 48),
          ),
        ),
      ],
    );
  }
}

class _SetupCard extends StatelessWidget {
  final VoidCallback onTap;
  const _SetupCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SemSaverLogo(size: 56),
          const SizedBox(height: 14),
          Text(context.s.setupTitle,
              style: const TextStyle(fontSize: AppText.section, fontWeight: FontWeight.w700, color: AppColors.ink)),
          const SizedBox(height: 8),
          Text(context.s.setupSubtitle,
              style: const TextStyle(fontSize: AppText.small, color: AppColors.gray600, height: 1.4)),
          const SizedBox(height: 14),
          PrimaryButton(label: context.s.setupStart, onPressed: onTap),
        ],
      ),
    );
  }
}


class _Bell extends StatelessWidget {
  final int count;
  final VoidCallback onTap;
  const _Bell({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceHigh,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.notifications_outlined, size: 23, color: AppColors.ink,
                  semanticLabel: count > 0 ? context.s.unreadNotifications(count) : context.s.notifications),
              if (count > 0)
                Positioned(
                  top: 7,
                  right: 7,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    constraints: const BoxConstraints(minWidth: 16),
                    decoration: BoxDecoration(color: AppColors.red, borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      count > 9 ? '9+' : '$count',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.onRed),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingPlaceholder extends StatelessWidget {
  const _LoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(24)),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: AppColors.green700),
          const SizedBox(height: 12),
          Text(context.s.loadingBudget, style: const TextStyle(fontSize: AppText.small, color: AppColors.gray600)),
        ],
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;
  const _LoadError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ErrorBanner(message),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh, size: 18, color: AppColors.green700),
            label: Text(context.s.tryAgain, style: const TextStyle(color: AppColors.green700, fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }
}
