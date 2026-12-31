import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mybudget_flutter/theme/app_colors.dart';
import 'package:mybudget_flutter/widgets/semsaver_logo.dart';

// Draws the Android launcher icons from the logo in the app, so the two are
// always the same. Run it only after the logo changes:
//   flutter test tool/generate_app_icons.dart

const _res = 'android/app/src/main/res';
const _densities = {'mdpi': 1.0, 'hdpi': 1.5, 'xhdpi': 2.0, 'xxhdpi': 3.0, 'xxxhdpi': 4.0};

Future<void> _save(String path, int pixels, SemSaverLogoPainter painter) async {
  final recorder = ui.PictureRecorder();
  painter.paint(Canvas(recorder), Size.square(pixels.toDouble()));
  final image = await recorder.endRecording().toImage(pixels, pixels);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  File(path).writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  testWidgets('write launcher icons', (tester) async {
    await tester.runAsync(() async {
      for (final MapEntry(key: name, value: d) in _densities.entries) {
        // Older phones: the whole tile, 48 dp.
        await _save('$_res/mipmap-$name/ic_launcher.png', (48 * d).round(),
            const SemSaverLogoPainter(tile: AppColors.gold, mark: AppColors.onPrimary));
        // Android 8+: only the mark on 108 dp; the phone shows the middle 72 dp.
        await _save('$_res/mipmap-$name/ic_launcher_foreground.png', (108 * d).round(),
            const SemSaverLogoPainter(mark: AppColors.onPrimary, scale: 72 / 108));
      }
    });
  });
}
