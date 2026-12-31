import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/form_fields.dart';
import '../widgets/language_picker.dart';
import '../widgets/semsaver_logo.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// First screen for signed-out users.
///
/// Simplified 25/12/2026 at the developer's request: a big logo in the
/// middle, the app name, one short line and three short points, with the
/// same two buttons at the bottom.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        // A soft indigo light behind the logo.
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.3),
            radius: 0.8,
            colors: [AppColors.glow, AppColors.background],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: ConstrainedBox(
                // Fill the screen on tall phones, scroll on short ones.
                constraints: BoxConstraints(minHeight: (box.maxHeight - 36).clamp(0.0, double.infinity)),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Spacer(),
                      const Center(child: SemSaverLogo(size: 132)),
                      const SizedBox(height: 20),
                      const Text.rich(
                        TextSpan(
                          text: 'Sem',
                          children: [TextSpan(text: 'Saver', style: TextStyle(color: AppColors.gold))],
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: AppFonts.display,
                          fontSize: AppText.figure,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.s.welcomeTagline,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: AppText.section, color: AppColors.gray600, height: 1.35),
                      ),
                      const SizedBox(height: 22),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _Point(icon: Icons.calendar_month_outlined, label: context.s.welcomePointPlan),
                          _Point(icon: Icons.schedule, label: context.s.welcomePointDaily),
                          _Point(icon: Icons.menu_book_outlined, label: context.s.welcomePointTips),
                        ],
                      ),
                      const Spacer(),
                      const SizedBox(height: 28),
                      PrimaryButton(
                        label: context.s.createStudentAccount,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const RegisterScreen()),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SecondaryButton(
                        label: context.s.alreadyHaveAccountButton,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const LanguageButton(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A short point under the tagline, e.g. "Daily limit".
class _Point extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Point({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: AppColors.gold),
          const SizedBox(width: 7),
          Text(label, style: const TextStyle(fontSize: AppText.small, color: AppColors.ink)),
        ],
      ),
    );
  }
}
