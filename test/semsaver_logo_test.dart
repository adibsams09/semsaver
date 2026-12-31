import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mybudget_flutter/widgets/semsaver_logo.dart';

// 30/12/2026: app renamed to SemSaver with a new logo drawn in code.

void main() {
  testWidgets('logo draws at the requested size with an accessible label', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: SemSaverLogo(size: 64))),
    ));
    expect(find.bySemanticsLabel('SemSaver logo'), findsOneWidget);
    expect(tester.getSize(find.byType(SemSaverLogo)), const Size(64, 64));
  });

  testWidgets('logo without tile still draws the mark', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: SemSaverLogo(size: 40, withTile: false))),
    ));
    expect(find.descendant(of: find.byType(SemSaverLogo), matching: find.byType(CustomPaint)), findsWidgets);
    expect(tester.getSize(find.byType(SemSaverLogo)), const Size(40, 40));
  });
}
