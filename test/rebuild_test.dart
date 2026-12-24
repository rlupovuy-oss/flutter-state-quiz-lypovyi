import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:state_management_lab/main.dart';
import 'package:state_management_lab/state/quiz_model.dart';

void main() {
  test('model only notifies on state-changing operations', () {
    final model = QuizModel();
    var calls = 0;
    model.addListener(() => calls++);
    model.next();
    expect(calls, 0);
    model.confirm(0);
    expect(calls, 1);
    model.next();
    expect(calls, 2);
    model.restart();
    expect(calls, 3);
    expect(model.session.correctCount, 0);
    model.dispose();
  });

  testWidgets('stage 2 local selection and inherited targeted rebuild evidence',
      (tester) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final log = <String>[];
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null && message.startsWith('build:')) log.add(message);
      original(message, wrapWidth: wrapWidth);
    };
    try {
      await tester.pumpWidget(const QuizApp());
      await tester.pumpAndSettle();
      expect(log, contains('build: AppShell'));
      expect(log, contains('build: QuizProgressBadge'));
      log.clear();
      original('=== ACTION: select option before confirmation ===');
      await tester.tap(find.byKey(const Key('option-0')));
      await tester.pumpAndSettle();
      expect(log, contains('build: QuizContent'));
      expect(log, isNot(contains('build: AppShell')));
      expect(log, isNot(contains('build: QuizProgressBadge')));
      expect(log, isNot(contains('build: QuizApp')));
      log.clear();
      original('=== ACTION: confirm answer ===');
      await tester.tap(find.byKey(const Key('confirm')));
      await tester.pumpAndSettle();
      expect(log, contains('build: QuizProgressBadge'));
      expect(log, contains('build: QuizContent'));
      expect(log, isNot(contains('build: AppShell')));
      expect(log, isNot(contains('build: QuizApp')));
      log.clear();
      original('=== ACTION: next question ===');
      await tester.ensureVisible(find.byKey(const Key('next')));
      await tester.tap(find.byKey(const Key('next')));
      await tester.pumpAndSettle();
      expect(log, contains('build: QuizContent'));
      expect(log, contains('build: QuizProgressBadge'));
      expect(log, isNot(contains('build: AppShell')));
      original('=== END REBUILD EVIDENCE ===');
    } finally {
      debugPrint = original;
    }
  });
}
