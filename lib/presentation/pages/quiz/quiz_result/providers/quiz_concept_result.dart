final class QuizConceptResult {
  const QuizConceptResult({
    required this.name,
    required this.questionCount,
    required this.pages,
    required this.wrong,
    required this.unchecked,
  });

  final String name;
  final int questionCount;
  final List<int> pages;
  final int wrong;
  final int unchecked;
}
