import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mybudget_flutter/widgets/meta_credit.dart';

// 30/12/2026: "Powered by META" credit under every screen.

Widget _app(Widget home) => MaterialApp(
      builder: (context, child) => MetaCreditFrame(child: child!),
      home: home,
    );

void _phone(WidgetTester tester, {double safeBottom = 0, double keyboard = 0}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(320, 640);
  tester.view.padding = FakeViewPadding(bottom: safeBottom);
  tester.view.viewPadding = FakeViewPadding(bottom: safeBottom);
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('credit and logo stay when another screen opens', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(Builder(
      builder: (context) => Scaffold(
        body: TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('second'))),
          ),
          child: const Text('open'),
        ),
      ),
    )));
    expect(find.text('Powered by META'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('second'), findsOneWidget);
    expect(find.text('Powered by META'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('screen ends above the credit and safe area is used once', (tester) async {
    _phone(tester, safeBottom: 24);
    late MediaQueryData inner;
    await tester.pumpWidget(_app(Builder(builder: (context) {
      inner = MediaQuery.of(context);
      return const Scaffold();
    })));
    const screenHeight = 640 - 24 - MetaCreditBar.height;
    expect(tester.getSize(find.byType(Scaffold)).height, screenHeight);
    expect(inner.size.height, screenHeight);
    expect(inner.padding.bottom, 0);
    expect(tester.getSize(find.byType(MetaCreditBar)).width, 320);
  });

  testWidgets('credit hides for the keyboard and typed text is kept', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(const Scaffold(body: TextField())));
    await tester.enterText(find.byType(TextField), '12.50');

    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await tester.pumpAndSettle();
    expect(find.byType(MetaCreditBar), findsNothing);
    expect(find.text('12.50'), findsOneWidget);

    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    expect(find.byType(MetaCreditBar), findsOneWidget);
    expect(find.text('12.50'), findsOneWidget);
  });

  testWidgets('fits a small phone with very large text', (tester) async {
    _phone(tester);
    tester.platformDispatcher.textScaleFactorTestValue = 3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(_app(const Scaffold()));
    expect(tester.takeException(), isNull);
  });
}
