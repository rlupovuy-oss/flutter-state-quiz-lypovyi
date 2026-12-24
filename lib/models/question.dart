class Question {
  const Question({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  }) : assert(correctIndex >= 0);

  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
