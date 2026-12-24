import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:state_management_lab/main.dart';
import 'package:state_management_lab/models/questions.dart';
import 'package:state_management_lab/state/quiz_session.dart';

void main() {
  test('immutable session validates selection and derives score', () {
    const initial = QuizSession.initial();
    expect(() => initial.confirm(-1), throwsRangeError);
    final a = initial.confirm(0);
    expect(initial.answers, isEmpty);
    expect(a.correctCount, 1);
    expect(a.reviewing, isTrue);
    expect(() => a.confirm(0), throwsStateError);
    expect(() => a.answers.clear(), throwsUnsupportedError);
    final b = a.next().confirm(0);
    expect(b.correctCount, 1);
    expect(b.mistakes.length, 1);
  });

  testWidgets('selection, confirmation, score, mistakes and restart',
      (tester) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const QuizApp());
    expect(find.text('Рахунок: 0'), findsOneWidget);
    final confirm = find.byKey(const Key('confirm'));
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    await tester.tap(find.byKey(const Key('option-0')));
    await tester.pumpAndSettle();
    expect(find.text('Рахунок: 0'), findsOneWidget);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.text('Правильно!'), findsOneWidget);
    expect(find.text('Рахунок: 1'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('next')));
    await tester.tap(find.byKey(const Key('next')));
    await tester.pumpAndSettle();
    for (var i = 1; i < questions.length; i++) {
      final option = i == 1 ? 0 : questions[i].correctIndex;
      await tester.ensureVisible(find.byKey(Key('option-$option')));
      await tester.tap(find.byKey(Key('option-$option')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(confirm);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      if (i == 1) expect(find.text('Не зовсім.'), findsOneWidget);
      await tester.ensureVisible(find.byKey(const Key('next')));
      await tester.tap(find.byKey(const Key('next')));
      await tester.pumpAndSettle();
    }
    expect(find.text('7 / 8'), findsOneWidget);
    expect(find.text('88%'), findsOneWidget);
    expect(find.text('Помилки (1)'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('restart')));
    await tester.tap(find.byKey(const Key('restart')));
    await tester.pumpAndSettle();
    expect(find.text('Питання 1 з 8'), findsOneWidget);
    expect(find.text('Рахунок: 0'), findsOneWidget);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
  });
}
