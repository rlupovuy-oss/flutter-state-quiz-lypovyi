import 'package:flutter/material.dart';
import '../models/questions.dart';
import '../state/quiz_session.dart';
import '../widgets/quiz_result.dart';

class QuizContent extends StatefulWidget {
  const QuizContent(
      {super.key,
      required this.session,
      required this.onConfirm,
      required this.onNext,
      required this.onRestart});
  final QuizSession session;
  final ValueChanged<int> onConfirm;
  final VoidCallback onNext;
  final VoidCallback onRestart;

  @override
  State<QuizContent> createState() => _QuizContentState();
}

class _QuizContentState extends State<QuizContent> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizContent');
    final session = widget.session;
    if (session.finished) {
      return QuizResult(
          session: session,
          onRestart: () {
            setState(() => _selected = null);
            widget.onRestart();
          });
    }

    final q = questions[session.currentIndex];
    final colors = Theme.of(context).colorScheme;
    final reviewing = session.reviewing;
    return ListView(
      key: ValueKey('question-${session.currentIndex}'),
      padding: const EdgeInsets.all(20),
      children: [
        Text('STATE MANAGEMENT • ПРАКТИЧНА 6.1',
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.3,
                color: colors.primary)),
        const SizedBox(height: 14),
        LinearProgressIndicator(
            value: session.answers.length / session.total,
            borderRadius: BorderRadius.circular(8),
            minHeight: 7),
        const SizedBox(height: 20),
        Text(q.prompt,
            key: const Key('question-text'),
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        for (var i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Semantics(
              selected: _selected == i,
              child: OutlinedButton(
                key: Key('option-$i'),
                onPressed:
                    reviewing ? null : () => setState(() => _selected = i),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  alignment: Alignment.centerLeft,
                  backgroundColor: reviewing && i == q.correctIndex
                      ? colors.primaryContainer
                      : _selected == i
                          ? colors.secondaryContainer
                          : colors.surface,
                  foregroundColor: colors.onSurface,
                  side: BorderSide(
                      color: _selected == i
                          ? colors.primary
                          : colors.outlineVariant,
                      width: _selected == i ? 2 : 1),
                ),
                child: Row(children: [
                  Icon(
                      reviewing && i == q.correctIndex
                          ? Icons.check_circle_outline
                          : _selected == i
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                      color: reviewing && i == q.correctIndex
                          ? colors.primary
                          : colors.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Expanded(child: Text(q.options[i])),
                ]),
              ),
            ),
          ),
        const SizedBox(height: 8),
        if (reviewing)
          Card(
            color: colors.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        _selected == q.correctIndex
                            ? 'Правильно!'
                            : 'Не зовсім.',
                        key: const Key('feedback'),
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('Правильна відповідь: ${q.options[q.correctIndex]}'),
                    Text(q.explanation),
                  ]),
            ),
          ),
        const SizedBox(height: 8),
        FilledButton(
          key: Key(reviewing ? 'next' : 'confirm'),
          onPressed: reviewing
              ? () {
                  setState(() => _selected = null);
                  widget.onNext();
                }
              : _selected == null
                  ? null
                  : () => widget.onConfirm(_selected!),
          child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 13),
              child: Text(reviewing
                  ? (session.answers.length == session.total
                      ? 'Переглянути результат'
                      : 'Наступне питання')
                  : 'Підтвердити')),
        ),
      ],
    );
  }
}
