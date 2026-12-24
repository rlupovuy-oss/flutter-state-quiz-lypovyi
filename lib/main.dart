import 'package:flutter/material.dart';
import 'screens/quiz_content.dart';
import 'state/quiz_model.dart';
import 'state/quiz_scope.dart';
import 'widgets/quiz_progress.dart';

void main() => runApp(const QuizApp());

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  final QuizModel _model = QuizModel();

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizApp');
    return QuizScope(
      model: _model,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Quiz',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xff265f70),
        ),
        home: const QuizShell(),
      ),
    );
  }
}

class QuizShell extends StatelessWidget {
  const QuizShell({super.key});
  @override
  Widget build(BuildContext context) {
    debugPrint('build: AppShell');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вікторина'),
        actions: const [QuizProgressBadge()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: const QuizContent(),
          ),
        ),
      ),
    );
  }
}
