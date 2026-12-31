import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';

/// Puts the "Powered by META" credit under every screen of the app.
///
/// Used once, in `MaterialApp.builder` (see main.dart), so no screen has to
/// add it by itself. The credit hides while the keyboard is open, to leave
/// more room for forms.
class MetaCreditFrame extends StatelessWidget {
  final Widget child;

  const MetaCreditFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final showCredit = media.viewInsets.bottom == 0;
    final used = MetaCreditBar.height + media.padding.bottom;

    // The bar already covers the phone's bottom safe area, so the screens
    // above it must not leave that space a second time.
    final childMedia = showCredit
        ? media
            .removePadding(removeBottom: true)
            .copyWith(size: Size(media.size.width, math.max(0, media.size.height - used)))
        : media;

    return Column(
      children: [
        Expanded(child: MediaQuery(data: childMedia, child: child)),
        if (showCredit) const MetaCreditBar(),
      ],
    );
  }
}

/// Thin bar: "Powered by META" and the logo of UPSI's Faculty of Computing
/// and Meta-Technology. The logo keeps its own colours, so it sits on a
/// white tile to stay readable on the dark theme.
class MetaCreditBar extends StatelessWidget {
  /// Height without the phone's bottom safe area.
  static const double height = 40;

  const MetaCreditBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.navBar,
      child: SafeArea(
        top: false,
        child: Container(
          height: height,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: FittedBox(
            fit: BoxFit.scaleDown, // never wider than the phone
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.s.poweredByMeta,
                  // Fixed-height bar: limit very large phone fonts.
                  textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4),
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.muted),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(7)),
                  child: Image.asset(
                    'assets/images/meta_logo.png',
                    height: 24,
                    filterQuality: FilterQuality.medium,
                    excludeFromSemantics: true, // the text already says it
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
