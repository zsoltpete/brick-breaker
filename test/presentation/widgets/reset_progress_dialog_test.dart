import 'package:brick_breaker/presentation/widgets/reset_progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSubject() {
    return const MaterialApp(
      home: Scaffold(
        body: ResetProgressDialog(),
      ),
    );
  }

  group('ResetProgressDialog', () {
    testWidgets(
      'given dialog is shown, when rendered, then CANCEL button is visible',
      (WidgetTester tester) async {
        await tester.pumpWidget(buildSubject());
        expect(find.text('CANCEL'), findsOneWidget);
      },
    );

    testWidgets(
      'given dialog is shown, when rendered, then CONFIRM button is visible',
      (WidgetTester tester) async {
        await tester.pumpWidget(buildSubject());
        expect(find.text('CONFIRM'), findsOneWidget);
      },
    );

    testWidgets(
      'given dialog is shown, when rendered, then title text is visible',
      (WidgetTester tester) async {
        await tester.pumpWidget(buildSubject());
        expect(find.text('RESET PROGRESS?'), findsOneWidget);
      },
    );

    testWidgets(
      'given dialog is shown, when rendered, '
      'then body text is visible',
      (WidgetTester tester) async {
        await tester.pumpWidget(buildSubject());
        expect(
          find.text('All level progress will be lost.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'given dialog is shown, when CANCEL is tapped, '
      'then Navigator.pop is called with false',
      (WidgetTester tester) async {
        bool? poppedValue;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    poppedValue = await showDialog<bool>(
                      context: context,
                      builder: (_) => const ResetProgressDialog(),
                    );
                  },
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('CANCEL'));
        await tester.pumpAndSettle();

        expect(poppedValue, isFalse);
      },
    );

    testWidgets(
      'given dialog is shown, when CONFIRM is tapped, '
      'then Navigator.pop is called with true',
      (WidgetTester tester) async {
        bool? poppedValue;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    poppedValue = await showDialog<bool>(
                      context: context,
                      builder: (_) => const ResetProgressDialog(),
                    );
                  },
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('CONFIRM'));
        await tester.pumpAndSettle();

        expect(poppedValue, isTrue);
      },
    );
  });
}
