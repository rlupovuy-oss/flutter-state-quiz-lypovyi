import 'package:flutter/material.dart';
import 'screens/quiz_content.dart';
import 'state/quiz_session.dart';
import 'widgets/quiz_progress.dart';

void main() => runApp(const QuizApp());

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});
  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizApp');
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Quiz',
      theme: ThemeData(
          useMaterial3: true, colorSchemeSeed: const Color(0xff265f70)),
      home: const LiftedQuizScreen(),
    );
  }
}

class LiftedQuizScreen extends StatefulWidget {
  const LiftedQuizScreen({super.key});
  @override
  State<LiftedQuizScreen> createState() => _LiftedQuizScreenState();
}

class _LiftedQuizScreenState extends State<LiftedQuizScreen> {
  QuizSession _session = const QuizSession.initial();

  @override
  Widget build(BuildContext context) {
    debugPrint('build: AppShell');
    return Scaffold(
      appBar: AppBar(
          title: const Text('Вікторина'),
          actions: [QuizProgressBadge(session: _session)]),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: QuizContent(
              session: _session,
              onConfirm: (selected) =>
                  setState(() => _session = _session.confirm(selected)),
              onNext: () => setState(() => _session = _session.next()),
              onRestart: () =>
                  setState(() => _session = const QuizSession.initial()),
            ),
          ),
        ),
      ),
    );
  }
}
