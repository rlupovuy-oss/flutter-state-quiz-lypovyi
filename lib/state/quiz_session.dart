import '../models/questions.dart';
import '../models/quiz_answer.dart';

class QuizSession {
  const QuizSession._(this.answers, this.reviewing);
  const QuizSession.initial() : this._(const [], false);

  final List<QuizAnswer> answers;
  final bool reviewing;

  int get total => questions.length;
  bool get finished => answers.length == total && !reviewing;
  int get currentIndex => reviewing ? answers.length - 1 : answers.length;
  int get progressNumber => finished ? total : currentIndex + 1;
  int get correctCount => answers
      .where((a) => questions[a.questionIndex].correctIndex == a.selectedIndex)
      .length;
  int get percentage => (correctCount * 100 / total).round();
  List<QuizAnswer> get mistakes => List.unmodifiable(answers.where(
      (a) => questions[a.questionIndex].correctIndex != a.selectedIndex));

  QuizSession confirm(int selected) {
    if (finished || reviewing) {
      throw StateError('Питання вже підтверджено або вікторину завершено.');
    }
    if (selected < 0 || selected >= questions[currentIndex].options.length) {
      throw RangeError.index(selected, questions[currentIndex].options);
    }
    return QuizSession._(
        List.unmodifiable([...answers, QuizAnswer(currentIndex, selected)]),
        true);
  }

  QuizSession next() {
    if (!reviewing) return this;
    return QuizSession._(answers, false);
  }
}
