import 'package:flutter/material.dart';
import 'quiz_model.dart';

class QuizScope extends InheritedNotifier<QuizModel> {
  const QuizScope({super.key, required QuizModel model, required super.child})
      : super(notifier: model);

  static QuizModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<QuizScope>();
    assert(scope != null, 'QuizScope must be placed above the consumer');
    return scope!.notifier!;
  }
}
