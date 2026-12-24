import 'package:flutter/material.dart';
import '../state/quiz_session.dart';

class QuizProgressBadge extends StatelessWidget {
  const QuizProgressBadge({super.key, required this.session});
  final QuizSession session;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizProgressBadge');
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('Питання ${session.progressNumber} з ${session.total}',
              key: const Key('progress-label')),
          Text('Рахунок: ${session.correctCount}',
              key: const Key('score-label'),
              style: TextStyle(color: Theme.of(context).colorScheme.primary)),
        ],
      ),
    );
  }
}
