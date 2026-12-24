import 'package:flutter/foundation.dart';
import 'quiz_session.dart';

class QuizModel extends ChangeNotifier {
  QuizSession _session = const QuizSession.initial();
  QuizSession get session => _session;

  void confirm(int selected) {
    _session = _session.confirm(selected);
    notifyListeners();
  }

  void next() {
    if (!_session.reviewing) return;
    _session = _session.next();
    notifyListeners();
  }

  void restart() {
    _session = const QuizSession.initial();
    notifyListeners();
  }
}
