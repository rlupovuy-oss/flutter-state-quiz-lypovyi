import 'package:flutter/material.dart';
import '../models/questions.dart';
import '../state/quiz_session.dart';

class QuizResult extends StatelessWidget {
  const QuizResult({super.key, required this.session, required this.onRestart});
  final QuizSession session;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizResult');
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                Icon(Icons.emoji_events_outlined,
                    size: 48, color: colors.primary),
                const Text('Результат',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text('${session.correctCount} / ${session.total}',
                    key: const Key('result-score'),
                    style: const TextStyle(
                        fontSize: 48, fontWeight: FontWeight.bold)),
                Text('${session.percentage}%',
                    key: const Key('result-percent')),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text('Помилки (${session.mistakes.length})',
            style: Theme.of(context).textTheme.titleLarge),
        if (session.mistakes.isEmpty)
          const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('Усі відповіді правильні!')),
        for (final a in session.mistakes)
          Card(
            child: ListTile(
              title: Text(questions[a.questionIndex].prompt),
              subtitle: Text(
                  'Твоя відповідь: ${questions[a.questionIndex].options[a.selectedIndex]}\n'
                  'Правильно: ${questions[a.questionIndex].options[questions[a.questionIndex].correctIndex]}'),
            ),
          ),
        const SizedBox(height: 16),
        FilledButton.icon(
          key: const Key('restart'),
          onPressed: onRestart,
          icon: const Icon(Icons.restart_alt),
          label: const Text('Пройти ще раз'),
        ),
      ],
    );
  }
}
