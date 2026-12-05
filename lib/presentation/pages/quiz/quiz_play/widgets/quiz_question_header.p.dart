part of '../quiz_play_page.dart';

class _QuizQuestionHeader extends ConsumerWidget
    with QuizPlayState, QuizPlayEvent {
  const _QuizQuestionHeader({required this.quiz});
  final QuizEntity quiz;

  @override
  Widget build(BuildContext context, WidgetRef ref) => QuizToolbar(
    current: quizSession(ref).index + 1,
    total: quiz.questions.length,
    onBack: () => onBackTapped(context),
  );
}
