import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// SemSaver logo (chosen by the developer 30/12/2026): a coin going into a
/// graduation cap that sits on a wallet, on a rounded gold tile.
/// Drawn in code (no image file), so it stays sharp at any size.
class SemSaverLogo extends StatelessWidget {
  final double size;

  /// false = draw only the mark (in gold), without the tile behind it.
  final bool withTile;

  const SemSaverLogo({super.key, this.size = 64, this.withTile = true});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'SemSaver logo',
      image: true,
      child: CustomPaint(
        size: Size.square(size),
        painter: SemSaverLogoPainter(
          tile: withTile ? AppColors.gold : null,
          mark: withTile ? AppColors.onPrimary : AppColors.gold,
        ),
      ),
    );
  }
}

/// Draws the logo on a 512 x 512 design grid. Also used by
/// `tool/generate_app_icons.dart` to make the Android launcher icons.
class SemSaverLogoPainter extends CustomPainter {
  /// Colour of the rounded tile (null = no tile).
  final Color? tile;
  final Color mark;

  /// Size of the design grid compared with the canvas, 1 = fills it.
  final double scale;

  const SemSaverLogoPainter({this.tile, required this.mark, this.scale = 1});

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 512 * scale;
    canvas.save();
    canvas.translate((size.width - 512 * s) / 2, (size.height - 512 * s) / 2);
    canvas.scale(s);
    final t = tile;
    if (t != null) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(0, 0, 512, 512), const Radius.circular(116)),
        Paint()..color = t,
      );
    }
    // The mark has its own layer, so the gaps can be cut out of it.
    canvas.saveLayer(const Rect.fromLTWH(0, 0, 512, 512), Paint());
    canvas.translate(0, -2);
    final fill = Paint()..color = mark;
    final cut = Paint()..blendMode = BlendMode.clear;
    RRect box(double x, double y, double w, double h, double r) =>
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r));

    // Graduation cap.
    final top = Path()
      ..moveTo(256, 140)
      ..lineTo(424, 208)
      ..lineTo(256, 276)
      ..lineTo(88, 208)
      ..close();
    canvas.drawPath(top, fill);
    canvas.drawPath(
      top,
      Paint()
        ..color = mark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 16
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(
      Path()
        ..moveTo(150, 254)
        ..lineTo(256, 297)
        ..lineTo(362, 254)
        ..lineTo(362, 290)
        ..quadraticBezierTo(256, 340, 150, 290)
        ..close(),
      fill,
    );

    // Coin slot and coin.
    canvas.drawRRect(box(196, 180, 120, 16, 8), cut);
    canvas.drawCircle(const Offset(256, 120), 55, cut);
    canvas.drawCircle(const Offset(256, 120), 41, fill);
    canvas.drawCircle(
      const Offset(256, 120),
      24,
      Paint()
        ..blendMode = BlendMode.clear
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10,
    );

    // Wallet with its strap.
    canvas.drawRRect(box(124, 328, 264, 116, 34), fill);
    canvas.drawRRect(box(302, 354, 106, 64, 32), cut);
    canvas.drawRRect(box(314, 366, 82, 40, 20), fill);
    canvas.drawCircle(const Offset(336, 386), 10, cut);

    canvas.restore();
    canvas.restore();
  }

  @override
  bool shouldRepaint(SemSaverLogoPainter oldDelegate) =>
      oldDelegate.tile != tile || oldDelegate.mark != mark || oldDelegate.scale != scale;
}
